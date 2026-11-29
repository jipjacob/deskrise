import Foundation
import Testing
@testable import DeskRiseKit

@MainActor
final class Harness {
    var time: TimeInterval = 0
    let link: FakeLink
    let signals = FakeSignals()
    var saved: [DeskRiseSettings] = []
    var controller: DeskController!

    init(heightCM: Int? = 75, connected: Bool = true, settings: DeskRiseSettings? = nil) {
        link = FakeLink(heightCM: heightCM, connected: connected)
        var s = settings ?? DeskRiseSettings()
        if s.desk == nil {
            s.choose(ChosenDesk(identifier: UUID(), name: "Desk 7179", kind: .linak))
        }
        controller = DeskController(
            settings: s, link: link, signals: signals, save: { [unowned self] in self.saved.append($0) },
            now: { [unowned self] in self.time }
        )
    }

    /// Tick every second up to and including `end`.
    func tick(until end: TimeInterval) {
        while time <= end {
            controller.tick()
            time += 1
        }
        time = end
    }

    func settle() async {
        await controller.activeTask?.value
    }
}

@MainActor
@Suite struct DeskControllerTests {
    @Test("auto raise off pauses timer from start")
    func autoRaiseOff() {
        var s = DeskRiseSettings()
        s.autoRaise = false
        let h = Harness(settings: s)
        #expect(h.controller.snapshot.paused)
        h.tick(until: 7200)
        #expect(h.signals.notifications.isEmpty)
    }

    @Test("set auto raise updates settings, saves and scheduler")
    func setAutoRaise() {
        let h = Harness()
        h.controller.setAutoRaise(false)
        #expect(!h.controller.settings.autoRaise)
        #expect(h.controller.snapshot.paused)
        #expect(h.saved.last?.autoRaise == false)
        h.controller.setAutoRaise(true)
        #expect(!h.controller.snapshot.paused)
    }

    @Test("full raise: warns, moves to stand height, stands")
    func fullRaise() async {
        let h = Harness()
        h.tick(until: 3600)
        #expect(h.signals.notifications == [.warning(seconds: 30)])
        h.tick(until: 3630)
        await h.settle()
        #expect(h.link.moves == [120])
        #expect(h.controller.snapshot.phase == .standing)
    }

    @Test("failed move notifies and retries after snooze")
    func failedMove() async {
        let h = Harness()
        h.link.results = [false]
        h.controller.standNow()
        await h.settle()
        #expect(h.signals.notifications == [.moveFailed])
        #expect(h.controller.snapshot.phase == .sitting)
        #expect(abs((h.controller.snapshot.secondsUntilUp ?? 0) - 600) < 1)
    }

    @Test("a thrown move error counts as a failed move")
    func thrownMove() async {
        let h = Harness()
        h.link.error = DeskError.notConnected
        h.controller.standNow()
        await h.settle()
        #expect(h.signals.notifications == [.moveFailed])
    }

    @Test("lowering sit minutes warns on next tick")
    func lowerSitMinutes() throws {
        let h = Harness()
        h.tick(until: 2400)
        var s = h.controller.settings
        s.sitMinutes = 30
        try h.controller.update(s)
        h.time += 1
        h.controller.tick()
        #expect(h.signals.notifications == [.warning(seconds: 30)])
    }

    @Test("changing settings does not restart the timer")
    func updateKeepsTimer() throws {
        let h = Harness()
        h.tick(until: 600)
        var s = h.controller.settings
        s.snoozeMinutes = 5
        try h.controller.update(s)
        #expect(abs((h.controller.snapshot.secondsUntilUp ?? 0) - 3000) < 1)
    }

    @Test("stand now when disconnected notifies")
    func standNowDisconnected() async {
        let h = Harness(connected: false)
        h.controller.standNow()
        await h.settle()
        #expect(h.signals.notifications == [.notConnected])
        #expect(h.link.moves.isEmpty)
    }

    @Test("stand now during a raise is ignored")
    func standNowDuringRaise() async {
        let h = Harness()
        h.controller.standNow()
        h.controller.standNow()
        await h.settle()
        #expect(h.link.moves == [120])
    }

    @Test("use current height saves a reachable standing height")
    func useCurrentHeight() {
        let h = Harness(heightCM: 126)
        #expect(h.controller.useCurrentHeightAsStanding() == .success(126))
        #expect(h.controller.settings.standHeightCM == 126)
        #expect(h.saved.last?.standHeightCM == 126)
    }

    @Test("use current height refuses heights the desk can't reach")
    func useCurrentHeightTooHigh() {
        let h = Harness(heightCM: 128)
        #expect(h.controller.useCurrentHeightAsStanding() == .failure(.outOfRange(62...127)))
        #expect(h.controller.settings.standHeightCM == 120)
        #expect(h.saved.isEmpty)
    }

    @Test("update with invalid settings throws and keeps old settings")
    func invalidUpdate() {
        let h = Harness()
        var s = h.controller.settings
        s.standHeightCM = 200
        #expect(throws: SettingsError.standHeightOutOfRange(62...127)) { try h.controller.update(s) }
        #expect(h.controller.settings.standHeightCM == 120)
        #expect(h.saved.isEmpty)
    }

    @Test("choosing another desk tells the link")
    func chooseDesk() throws {
        let h = Harness()
        h.link.used = []
        var s = h.controller.settings
        let other = ChosenDesk(identifier: UUID(), name: "stand UP- 5505", kind: .timotion)
        s.choose(other)
        try h.controller.update(s)
        #expect(h.link.used == [other])
        s.sitMinutes = 45
        try h.controller.update(s)
        #expect(h.link.used == [other])
    }

    @Test("follows heights and connection from the link")
    func followsLink() {
        let h = Harness()
        h.link.report(110)
        #expect(h.controller.snapshot.phase == .standing)
        #expect(h.controller.snapshot.heightCM == 110)
        h.link.connect(false)
        #expect(!h.controller.snapshot.connected)
    }

    @Test("snapshot shows the link's problem after a tick")
    func problem() {
        let h = Harness(connected: false)
        h.link.problem = .deskNotFound
        h.controller.tick()
        #expect(h.controller.snapshot.problem == .deskNotFound)
    }

    @Test("changing heights re-checks whether the desk counts as sitting")
    func thresholdChange() throws {
        let h = Harness(heightCM: 95)
        #expect(h.controller.snapshot.phase == .sitting)  // below (75 + 120) / 2
        var s = h.controller.settings
        s.standHeightCM = 110  // midpoint now 93
        try h.controller.update(s)
        #expect(h.controller.snapshot.phase == .standing)
    }

    @Test("a desk found under a new identifier is remembered without reconnecting")
    func deskIdentified() {
        let h = Harness()
        h.link.used = []
        let identifier = UUID()
        h.link.identified(identifier, kind: .linak)
        #expect(h.controller.settings.desk?.identifier == identifier)
        #expect(h.saved.last?.desk?.identifier == identifier)
        #expect(h.link.used.isEmpty)
    }

    @Test("the desk type found after connecting is remembered")
    func deskKindIdentified() {
        let h = Harness()
        let identifier = h.controller.settings.desk!.identifier
        h.link.identified(identifier, kind: .timotion)
        #expect(h.controller.settings.desk?.kind == .timotion)
        #expect(h.controller.settings.heightRange == 50...150)
    }

    @Test("sit down now moves to the sitting height and the timer starts")
    func sitDownNow() async {
        let h = Harness(heightCM: 120)
        #expect(h.controller.snapshot.phase == .standing)
        h.controller.sitDownNow()
        await h.settle()
        #expect(h.link.moves == [75])
        #expect(h.controller.snapshot.phase == .sitting)
        #expect(h.signals.notifications.isEmpty)
    }

    @Test("sit down now when disconnected notifies")
    func sitDownDisconnected() async {
        let h = Harness(heightCM: 120, connected: false)
        h.controller.sitDownNow()
        await h.settle()
        #expect(h.signals.notifications == [.notConnected])
        #expect(h.link.moves.isEmpty)
    }

    @Test("stand up and sit down never run at once")
    func noOverlap() async {
        let h = Harness(heightCM: 120)
        h.controller.sitDownNow()
        h.controller.standNow()
        await h.settle()
        #expect(h.link.moves == [75])
        #expect(h.signals.notifications.isEmpty)

        h.controller.standNow()
        h.controller.sitDownNow()
        await h.settle()
        #expect(h.link.moves == [75, 120])
    }

    @Test("use current height as sitting height")
    func useCurrentSitting() {
        let h = Harness(heightCM: 78)
        #expect(h.controller.useCurrentHeightAsSitting() == .success(78))
        #expect(h.controller.settings.sitHeightCM == 78)
        #expect(h.saved.last?.sitHeightCM == 78)
    }
}
