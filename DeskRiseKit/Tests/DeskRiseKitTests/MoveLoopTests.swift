import Foundation
import Testing
@testable import DeskRiseKit

@MainActor
private func move(_ desk: FakeDesk, to cm: Int) async throws -> Bool {
    try await moveDesk(
        desk, driver: desk.kind.driver, toCM: cm, startTimeout: .milliseconds(50), repeatInterval: .milliseconds(1)
    )
}

private let control = Linak.controlChar

@MainActor
@Suite struct MoveLoopTests {
    @Test("linak: wakes, stops, then sends reference input until arrived")
    func linakTarget() async throws {
        let desk = FakeDesk(.linak, heightCM: 75)
        #expect(try await move(desk, to: 80))
        #expect(desk.status?.heightCM == 80)
        let reference = DeskWrite(data: try Linak.targetCommand(cm: 80), characteristic: Linak.referenceChar)
        #expect(Array(desk.writes.prefix(2)) == [DeskWrite(data: Linak.wake, characteristic: control),
                                                 DeskWrite(data: Linak.stop, characteristic: control)])
        #expect(Array(desk.writes.dropFirst(2).dropLast()) == Array(repeating: reference, count: 5))
        #expect(desk.writes.last == DeskWrite(data: Linak.stop, characteristic: control))
    }

    @Test("timotion: sends target command until arrived, no stop")
    func timotionTarget() async throws {
        let desk = FakeDesk(.timotion, heightCM: 75)
        #expect(try await move(desk, to: 80))
        let target = DeskWrite(data: try Timotion.targetCommand(cm: 80), characteristic: Timotion.writeChar)
        // TiMOTION counts as arrived within 1 cm
        #expect(desk.writes == Array(repeating: target, count: 4))
    }

    @Test("moves down too", arguments: DeskKind.allCases)
    func down(kind: DeskKind) async throws {
        let desk = FakeDesk(kind, heightCM: 80)
        #expect(try await move(desk, to: 78))
        #expect(desk.status?.heightCM == (kind == .linak ? 78 : 79))
        #expect(desk.steps.count == (kind == .linak ? 2 : 1))
    }

    @Test("gives up when desk stops midway", arguments: DeskKind.allCases)
    func stopsMidway(kind: DeskKind) async throws {
        let desk = FakeDesk(kind, heightCM: 75, stopsAt: 78)
        #expect(try await move(desk, to: 110) == false)
        #expect(desk.status?.heightCM == 78)
        #expect(desk.steps.count == 4)
        if kind == .linak {
            #expect(desk.writes.last == DeskWrite(data: Linak.stop, characteristic: control))
        }
    }

    @Test("gives up when desk reverses", arguments: DeskKind.allCases)
    func reverses(kind: DeskKind) async throws {
        let desk = FakeDesk(kind, heightCM: 75, reversesAt: 78)
        #expect(try await move(desk, to: 110) == false)
        #expect(desk.status?.heightCM == 77)  // one step back, then we stopped pushing
        #expect(desk.steps.count == 4)
    }

    @Test("gives up when desk never moves", arguments: DeskKind.allCases)
    func neverMoves(kind: DeskKind) async throws {
        let desk = FakeDesk(kind, heightCM: 75, responds: false)
        #expect(try await move(desk, to: 110) == false)
        if kind == .linak {
            #expect(desk.writes.last == DeskWrite(data: Linak.stop, characteristic: control))
        }
    }

    @Test("out of range target writes nothing")
    func outOfRange() async {
        let desk = FakeDesk(.linak, heightCM: 75)
        await #expect(throws: DeskError.outOfRange(cm: 128, range: 62...127)) {
            try await move(desk, to: 128)
        }
        #expect(desk.writes.isEmpty)
    }

    @Test("write failure mid-move returns false and still tries to stop")
    func disconnectMidMove() async throws {
        let desk = FakeDesk(.linak, heightCM: 75, disconnectsAfter: 4)
        #expect(try await move(desk, to: 110) == false)
        #expect(desk.writes.count == 4)
    }

    @Test("reconnect delay backs off to 30 seconds")
    func backoff() {
        let delays = (0...6).map { reconnectDelay(attempt: $0) }
        #expect(delays == [2, 4, 8, 16, 30, 30, 30].map { Duration.seconds($0) })
    }

    @Test("drivers")
    func drivers() {
        let linak = DeskKind.linak.driver
        #expect(linak.notifyCharacteristic == Linak.positionChar)
        #expect(linak.readsStatusOnConnect)
        #expect(linak.keepAliveInterval == nil)
        let timotion = DeskKind.timotion.driver
        #expect(timotion.notifyCharacteristic == Timotion.notifyChar)
        #expect(!timotion.readsStatusOnConnect)
        #expect(timotion.connectWrites == [DeskWrite(data: Timotion.wake, characteristic: Timotion.writeChar)])
        #expect(timotion.keepAliveInterval == .seconds(300))
        #expect(timotion.repeatInterval == .milliseconds(300))
        #expect(linak.repeatInterval == .milliseconds(200))
    }
}
