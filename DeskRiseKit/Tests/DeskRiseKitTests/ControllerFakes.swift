import Foundation
@testable import DeskRiseKit

@MainActor
final class FakeLink: DeskLink {
    var isConnected: Bool
    var status: DeskStatus?
    var problem: LinkProblem?
    var onStatus: (@MainActor (DeskStatus) -> Void)?
    var onConnection: (@MainActor (Bool) -> Void)?
    var onDeskIdentified: (@MainActor (UUID, DeskKind) -> Void)?
    var moves: [Int] = []
    var results: [Bool] = []
    var error: Error?
    var used: [ChosenDesk?] = []

    init(heightCM: Int? = 75, connected: Bool = true) {
        isConnected = connected
        status = heightCM.map { DeskStatus(heightMM: $0 * 10, movement: 0) }
    }

    func move(toCM cm: Int) async throws -> Bool {
        moves.append(cm)
        await Task.yield()
        if let error { throw error }
        let ok = results.isEmpty ? true : results.removeFirst()
        if ok { report(cm) }
        return ok
    }

    func use(_ desk: ChosenDesk?) { used.append(desk) }

    func report(_ cm: Int) {
        status = DeskStatus(heightMM: cm * 10, movement: 0)
        onStatus?(status!)
    }

    func identified(_ identifier: UUID, kind: DeskKind) {
        onDeskIdentified?(identifier, kind)
    }

    func connect(_ connected: Bool) {
        isConnected = connected
        onConnection?(connected)
    }
}

@MainActor
final class FakeSignals: SystemSignals {
    var idle: TimeInterval = 0
    var locked = false
    var notifications: [DeskNotification] = []

    func idleSeconds() -> TimeInterval { idle }
    func screenLocked() -> Bool { locked }
    func notify(_ n: DeskNotification) { notifications.append(n) }
}
