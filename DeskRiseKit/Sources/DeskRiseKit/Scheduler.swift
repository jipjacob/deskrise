import Foundation

/// Where the sit timer is.
public enum Phase: Sendable {
    case unknown  // no height received yet
    case sitting  // desk is low, sit timer running
    case warning  // timer expired, counting down before moving
    case moving  // we sent the desk up and wait for it to arrive
    case standing  // desk is high, waiting for it to be lowered
}

public enum SchedulerAction: Equatable, Sendable {
    case warn  // tell the user the desk is about to go up
    case moveUp  // raise the desk to the standing height
    case moveFailed  // tell the user the desk didn't go up
}

public struct SchedulerSettings: Equatable, Sendable {
    public var sitSeconds: TimeInterval
    public var warningSeconds: TimeInterval
    public var snoozeSeconds: TimeInterval
    public var awayAfterSeconds: TimeInterval
    /// Heights below this count as sitting.
    public var sitBelowCM: Int
    /// A gap between ticks longer than this means the Mac was asleep.
    public var sleepGapSeconds: TimeInterval

    public init(
        sitSeconds: TimeInterval, warningSeconds: TimeInterval, snoozeSeconds: TimeInterval,
        awayAfterSeconds: TimeInterval, sitBelowCM: Int, sleepGapSeconds: TimeInterval = 60
    ) {
        self.sitSeconds = sitSeconds
        self.warningSeconds = warningSeconds
        self.snoozeSeconds = snoozeSeconds
        self.awayAfterSeconds = awayAfterSeconds
        self.sitBelowCM = sitBelowCM
        self.sleepGapSeconds = sleepGapSeconds
    }
}

/// Decides when the desk should go up.
///
/// The sit timer only runs while the desk is low. Once the desk is raised (by us or
/// by hand) the timer stops; it restarts as soon as the desk is lowered again.
/// Time away from the Mac (screen locked, asleep, idle, desk out of range) doesn't
/// count: the timer freezes and carries on where it was once you are back. Back on a
/// new day, the timer starts over.
///
/// The scheduler is pure: callers pass in the current time (seconds since 1970) and
/// get back the actions to perform, which keeps it free of Bluetooth and easy to test.
public struct Scheduler: Sendable {
    public var settings: SchedulerSettings
    public private(set) var phase: Phase = .unknown
    public private(set) var heightCM: Int?
    public private(set) var connected = false
    public private(set) var paused = false
    public private(set) var away = false
    public private(set) var sitSince: TimeInterval = 0
    public private(set) var warnUntil: TimeInterval = 0

    private let calendar: Calendar
    private var disconnectedSince: TimeInterval?
    private var lastTick: TimeInterval?
    private var lastPresent: TimeInterval?  // last tick at which you were not away

    public init(settings: SchedulerSettings, calendar: Calendar = .current) {
        self.settings = settings
        self.calendar = calendar
    }

    // MARK: Inputs

    public mutating func onHeight(_ heightCM: Int, now: TimeInterval) -> [SchedulerAction] {
        self.heightCM = heightCM
        if heightCM >= settings.sitBelowCM {
            phase = .standing
        } else if phase == .unknown || phase == .standing {
            startSitting(now)
        }
        return []
    }

    public mutating func onConnection(_ connected: Bool, now: TimeInterval) {
        self.connected = connected
        disconnectedSince = connected ? nil : now
    }

    public mutating func tick(now: TimeInterval, idleSeconds: TimeInterval, locked: Bool = false) -> [SchedulerAction] {
        let sinceLastTick = lastTick.map { now - $0 } ?? 0
        let slept = sinceLastTick > settings.sleepGapSeconds
        lastTick = now

        let disconnectedLong = disconnectedSince.map { now - $0 >= settings.awayAfterSeconds } ?? false
        away = locked || slept || idleSeconds >= settings.awayAfterSeconds || disconnectedLong
        if !away {
            let newDay = lastPresent.map { !sameDay($0, now) } ?? false
            lastPresent = now
            if newDay && (phase == .sitting || phase == .warning) {
                startSitting(now)
                return []
            }
        }

        switch phase {
        case .sitting:
            if paused {
                sitSince = now
            } else if away {
                // Freeze: the time since the last tick doesn't count as sitting.
                sitSince += sinceLastTick
            } else if connected && now - sitSince >= settings.sitSeconds {
                phase = .warning
                warnUntil = now + settings.warningSeconds
                return [.warn]
            }
        case .warning:
            if paused {
                startSitting(now)
            } else if away {
                // Hold the timer just before the warning, so it warns again once you are back.
                startSitting(now - settings.sitSeconds)
            } else if now >= warnUntil && connected {
                phase = .moving
                return [.moveUp]
            }
        default:
            break
        }
        return []
    }

    // MARK: User actions

    public mutating func standNow() -> [SchedulerAction] {
        if !connected || phase == .moving { return [] }
        phase = .moving
        return [.moveUp]
    }

    /// Restart the full sit timer.
    public mutating func skip(now: TimeInterval) {
        if phase == .sitting || phase == .warning { startSitting(now) }
    }

    /// Go up after the snooze time instead of now.
    public mutating func snooze(now: TimeInterval) {
        if phase == .sitting || phase == .warning {
            startSitting(now - settings.sitSeconds + settings.snoozeSeconds)
        }
    }

    public mutating func setPaused(_ paused: Bool, now: TimeInterval) {
        self.paused = paused
        if !paused && phase == .sitting { sitSince = now }
    }

    public mutating func moveFinished(success: Bool, now: TimeInterval) -> [SchedulerAction] {
        guard phase == .moving else { return [] }
        if let heightCM, heightCM >= settings.sitBelowCM {
            phase = .standing
            return []
        }
        // Didn't make it up: try again after the snooze time.
        startSitting(now - settings.sitSeconds + settings.snoozeSeconds)
        return success ? [] : [.moveFailed]
    }

    // MARK: Queries

    public func secondsUntilUp(now: TimeInterval) -> TimeInterval? {
        switch phase {
        case .sitting: max(0, sitSince + settings.sitSeconds - now)
        case .warning: max(0, warnUntil - now)
        default: nil
        }
    }

    private mutating func startSitting(_ since: TimeInterval) {
        phase = .sitting
        sitSince = since
    }

    private func sameDay(_ a: TimeInterval, _ b: TimeInterval) -> Bool {
        calendar.isDate(Date(timeIntervalSince1970: a), inSameDayAs: Date(timeIntervalSince1970: b))
    }
}
