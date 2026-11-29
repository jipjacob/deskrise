import Foundation
import Observation
import os

public enum LinkProblem: Equatable, Sendable {
    case bluetoothOff
    case bluetoothDenied
    case deskNotFound
}

/// The connection to the chosen desk, as the controller sees it.
@MainActor
public protocol DeskLink: AnyObject {
    var isConnected: Bool { get }
    var status: DeskStatus? { get }
    var problem: LinkProblem? { get }
    var onStatus: (@MainActor (DeskStatus) -> Void)? { get set }
    var onConnection: (@MainActor (Bool) -> Void)? { get set }
    /// The desk was found under this identifier and turned out to be this type.
    var onDeskIdentified: (@MainActor (UUID, DeskKind) -> Void)? { get set }
    /// Drive the desk to `cm`; true once it arrives.
    func move(toCM cm: Int) async throws -> Bool
    /// Connect to `desk` from now on, or to nothing.
    func use(_ desk: ChosenDesk?)
}

public enum DeskNotification: Equatable, Sendable {
    case warning(seconds: Int)
    case notConnected
    case moveFailed
    case updateAvailable(version: String)
}

/// What the controller needs from the Mac.
@MainActor
public protocol SystemSignals: AnyObject {
    /// Seconds since the last keyboard or mouse input.
    func idleSeconds() -> TimeInterval
    func screenLocked() -> Bool
    func notify(_ notification: DeskNotification)
}

private let log = Logger(subsystem: "io.github.jipjacob.deskrise", category: "controller")

/// Runs the sit timer against the desk and the Mac. Call `tick()` every second.
@MainActor
@Observable
public final class DeskController {
    public private(set) var settings: DeskRiseSettings
    public private(set) var activeTask: Task<Void, Never>?
    private var scheduler: Scheduler
    private var time: TimeInterval
    private var problem: LinkProblem?
    private var lowering = false

    @ObservationIgnored private let link: DeskLink
    @ObservationIgnored private let signals: SystemSignals
    @ObservationIgnored private let save: @MainActor (DeskRiseSettings) -> Void
    @ObservationIgnored private let now: () -> TimeInterval

    public init(
        settings: DeskRiseSettings,
        link: DeskLink,
        signals: SystemSignals,
        save: @escaping @MainActor (DeskRiseSettings) -> Void,
        now: @escaping () -> TimeInterval = { Date().timeIntervalSince1970 }
    ) {
        self.settings = settings
        self.link = link
        self.signals = signals
        self.save = save
        self.now = now
        time = now()
        scheduler = Scheduler(settings: settings.schedulerSettings)
        scheduler.setPaused(!settings.autoRaise, now: time)
        scheduler.onConnection(link.isConnected, now: time)
        if let status = link.status {
            _ = scheduler.onHeight(status.heightCM, now: time)
        }
        link.onStatus = { [weak self] status in self?.statusChanged(status) }
        link.onConnection = { [weak self] connected in self?.connectionChanged(connected) }
        link.onDeskIdentified = { [weak self] identifier, kind in self?.deskIdentified(identifier, kind: kind) }
        link.use(settings.desk)
    }

    // MARK: State for the UI

    public var snapshot: Snapshot {
        Snapshot(
            phase: scheduler.phase,
            connected: scheduler.connected,
            paused: scheduler.paused,
            away: scheduler.away,
            deskChosen: settings.desk != nil,
            problem: problem,
            heightCM: scheduler.heightCM,
            standHeightCM: settings.standHeightCM,
            sitHeightCM: settings.sitHeightCM,
            secondsUntilUp: scheduler.secondsUntilUp(now: time),
            sittingSeconds: scheduler.phase == .sitting ? time - scheduler.sitSince : nil
        )
    }

    // MARK: Input

    public func tick() {
        time = now()
        problem = link.problem
        perform(scheduler.tick(now: time, idleSeconds: signals.idleSeconds(), locked: signals.screenLocked()))
    }

    private func statusChanged(_ status: DeskStatus) {
        perform(scheduler.onHeight(status.heightCM, now: now()))
    }

    private func connectionChanged(_ connected: Bool) {
        scheduler.onConnection(connected, now: now())
    }

    /// Remember where the desk was found, so the next connection goes straight there.
    /// The link is already connected to it, so it isn't told to switch.
    private func deskIdentified(_ identifier: UUID, kind: DeskKind) {
        guard var desk = settings.desk, desk.identifier != identifier || desk.kind != kind else { return }
        desk.identifier = identifier
        desk.kind = kind
        settings.choose(desk)
        save(settings)
        scheduler.settings = settings.schedulerSettings
    }

    // MARK: User actions

    public func standNow() {
        if lowering { return }
        let actions = scheduler.standNow()
        if !scheduler.connected { signals.notify(.notConnected) }
        perform(actions)
    }

    /// Take the desk down to the sitting height; the timer starts once it's low.
    public func sitDownNow() {
        if !scheduler.connected {
            signals.notify(.notConnected)
            return
        }
        guard !lowering, scheduler.phase != .moving else { return }
        lowering = true
        let target = settings.sitHeightCM
        activeTask = Task {
            do {
                _ = try await link.move(toCM: target)
            } catch {
                log.warning("Lowering the desk failed: \(String(describing: error), privacy: .public)")
            }
            lowering = false
        }
    }

    public func snooze() { scheduler.snooze(now: now()) }

    public func restartTimer() { scheduler.skip(now: now()) }

    /// Turn raising the desk after sitting on or off. Manual moves keep working.
    public func setAutoRaise(_ on: Bool) {
        settings.autoRaise = on
        save(settings)
        scheduler.setPaused(!on, now: now())
    }

    public func useCurrentHeightAsStanding() -> Result<Int, StandingHeightError> {
        let result = standingHeight(current: scheduler.heightCM, settings: settings)
        if case .success(let height) = result {
            settings.standHeightCM = height
            save(settings)
        }
        return result
    }

    public func useCurrentHeightAsSitting() -> Result<Int, SittingHeightError> {
        let result = sittingHeight(current: scheduler.heightCM, settings: settings)
        if case .success(let height) = result {
            settings.sitHeightCM = height
            save(settings)
        }
        return result
    }

    /// Apply new settings right away. Throws, and keeps the old ones, if they aren't valid.
    public func update(_ new: DeskRiseSettings) throws(SettingsError) {
        try new.validate()
        let old = settings
        settings = new
        save(new)
        scheduler.settings = new.schedulerSettings
        if new.autoRaise != old.autoRaise {
            scheduler.setPaused(!new.autoRaise, now: now())
        }
        if new.sitBelowCM != old.sitBelowCM, let height = scheduler.heightCM {
            // New heights move the midpoint: the desk may now count as sitting (or standing) without moving.
            perform(scheduler.onHeight(height, now: now()))
        }
        if new.desk != old.desk {
            link.use(new.desk)
        }
    }

    // MARK: Actions

    private func perform(_ actions: [SchedulerAction]) {
        for action in actions {
            switch action {
            case .warn:
                signals.notify(.warning(seconds: Int(settings.warningSeconds)))
            case .moveUp:
                let target = settings.standHeightCM
                activeTask = Task { await moveUp(to: target) }
            case .moveFailed:
                signals.notify(.moveFailed)
            }
        }
    }

    private func moveUp(to target: Int) async {
        var success = false
        do {
            success = try await link.move(toCM: target)
        } catch {
            log.warning("Raising the desk failed: \(String(describing: error), privacy: .public)")
        }
        perform(scheduler.moveFinished(success: success, now: now()))
    }
}
