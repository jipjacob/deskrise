import Foundation
import os

/// The connection a move runs over.
@MainActor
public protocol DeskTransport: AnyObject {
    var status: DeskStatus? { get }
    /// Throws `DeskError.notConnected` when the desk isn't connected.
    func write(_ write: DeskWrite) async throws
}

private let log = Logger(subsystem: "io.github.jipjacob.deskrise", category: "move")

/// Drive the desk to `target` cm. True once it arrives there.
///
/// We give up the moment the desk stops or turns around on its own, so a press on the
/// control panel (or the desk's anti-collision, which backs off a bit) always wins.
/// Throws only for a target the desk can't reach, before anything is sent.
@MainActor
public func moveDesk(
    _ transport: DeskTransport,
    driver: any DeskDriver,
    toCM target: Int,
    timeout: Duration = .seconds(45),
    startTimeout: Duration = .seconds(3),
    repeatInterval: Duration? = nil
) async throws(DeskError) -> Bool {
    let step = try driver.step(toCM: target)
    let interval = repeatInterval ?? driver.repeatInterval
    // 0 when the height is unknown: then only a stop ends the move early.
    let direction = transport.status.map { target * 10 > $0.heightMM ? 1 : -1 } ?? 0

    func arrived() -> Bool {
        guard let status = transport.status else { return false }
        return abs(status.heightMM - target * 10) <= driver.arrivedToleranceMM
    }

    let arrivedThere = await repeatStep(step, transport: transport, interval: interval, direction: direction,
                                        before: driver.beforeMove(), timeout: timeout, startTimeout: startTimeout,
                                        arrived: arrived)
    for write in driver.afterMove() {
        try? await transport.write(write)
    }
    return arrivedThere
}

@MainActor
private func repeatStep(
    _ step: DeskWrite, transport: DeskTransport, interval: Duration, direction: Int, before: [DeskWrite],
    timeout: Duration, startTimeout: Duration, arrived: () -> Bool
) async -> Bool {
    do {
        for write in before { try await transport.write(write) }
        let clock = ContinuousClock()
        let start = clock.now
        var seenMotion = false
        while clock.now - start < timeout {
            if arrived() { return true }
            if let status = transport.status, status.isMoving {
                if status.movement * direction < 0 {
                    log.warning("Desk moves the other way (panel pressed or obstacle?)")
                    return false
                }
                seenMotion = true
            } else if seenMotion {
                log.warning("Desk stopped before the target (panel pressed or obstacle?)")
                return false
            } else if clock.now - start >= startTimeout {
                log.warning("Desk doesn't respond to the move command")
                return false
            }
            try await transport.write(step)
            try await Task.sleep(for: interval)
        }
        return arrived()
    } catch {
        log.warning("Move ended: \(String(describing: error), privacy: .public)")
        return false
    }
}

/// Pause before reconnection attempt `attempt` (0-based): 2, 4, 8, 16, then 30 seconds.
public func reconnectDelay(attempt: Int) -> Duration {
    .seconds(min(2 << min(attempt, 4), 30))
}
