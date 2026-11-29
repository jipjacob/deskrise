import Foundation
import Testing
@testable import DeskRiseKit

private func desk(_ kind: DeskKind) -> ChosenDesk {
    ChosenDesk(identifier: UUID(), name: kind == .linak ? "Desk 7179" : "stand UP- 5505", kind: kind)
}

@Suite struct SettingsTests {
    @Test("defaults match the Python app")
    func defaults() throws {
        let s = DeskRiseSettings()
        #expect(s.desk == nil)
        #expect(s.autoRaise)
        #expect(s.standHeightCM == 120)
        #expect(s.sitMinutes == 60)
        #expect(s.warningSeconds == 30)
        #expect(s.snoozeMinutes == 10)
        #expect(s.awayAfterMinutes == 10)
        #expect(s.sitHeightCM == 75)
        #expect(s.sitBelowCM == 98)
        #expect(s.checkForUpdates)
        try s.validate()
    }

    @Test("stand height outside desk range is rejected", arguments: [61, 128])
    func outsideRange(cm: Int) {
        var s = DeskRiseSettings()
        s.choose(desk(.linak))
        s.standHeightCM = cm
        #expect(throws: SettingsError.standHeightOutOfRange(62...127)) { try s.validate() }
    }

    @Test("TiMOTION allows up to 150 cm")
    func timotionRange() throws {
        var s = DeskRiseSettings()
        s.choose(desk(.timotion))
        s.standHeightCM = 150
        try s.validate()
    }

    @Test("sitting height must be below standing height", arguments: [100, 101])
    func sitNotBelowStand(sit: Int) {
        var s = DeskRiseSettings()
        s.standHeightCM = 100
        s.sitHeightCM = sit
        #expect(throws: SettingsError.sitNotBelowStand) { try s.validate() }
    }

    @Test("sitting counts up to the midpoint between sitting and standing height")
    func midpoint() {
        var s = DeskRiseSettings()
        s.sitHeightCM = 78
        s.standHeightCM = 127
        #expect(s.sitBelowCM == 103)
        s.sitHeightCM = 80
        s.standHeightCM = 120
        #expect(s.sitBelowCM == 100)
    }

    @Test("sitting height outside desk range is rejected")
    func sitHeightRange() {
        var s = DeskRiseSettings()
        s.choose(desk(.linak))
        s.sitHeightCM = 61
        #expect(throws: SettingsError.sitHeightOutOfRange(62...127)) { try s.validate() }
    }

    @Test("choosing a desk keeps the sitting height reachable")
    func clampSitHeight() throws {
        var s = DeskRiseSettings()
        s.choose(desk(.timotion))
        s.sitHeightCM = 55
        s.choose(desk(.linak))
        #expect(s.sitHeightCM == 62)
        try s.validate()
    }

    @Test("zero sit or snooze minutes is rejected")
    func zeroDurations() {
        var s = DeskRiseSettings()
        s.sitMinutes = 0
        #expect(throws: SettingsError.durationNotPositive) { try s.validate() }
        s = DeskRiseSettings()
        s.snoozeMinutes = 0
        #expect(throws: SettingsError.durationNotPositive) { try s.validate() }
        s = DeskRiseSettings()
        s.awayAfterMinutes = 0
        #expect(throws: SettingsError.durationNotPositive) { try s.validate() }
    }

    @Test("negative warning is rejected, zero is fine")
    func warning() throws {
        var s = DeskRiseSettings()
        s.warningSeconds = 0
        try s.validate()
        s.warningSeconds = -1
        #expect(throws: SettingsError.negativeWarning) { try s.validate() }
    }

    @Test("choosing a desk clamps stand height")
    func clamp() throws {
        var s = DeskRiseSettings()
        s.choose(desk(.timotion))
        s.standHeightCM = 140
        s.choose(desk(.linak))
        #expect(s.standHeightCM == 127)
        try s.validate()
    }

    @Test("store round-trips settings")
    func roundTrip() {
        let defaults = UserDefaults(suiteName: "deskrise-tests-\(UUID())")!
        let store = SettingsStore(defaults: defaults)
        var s = DeskRiseSettings()
        s.choose(desk(.linak))
        s.standHeightCM = 124
        s.autoRaise = false
        store.save(s)
        #expect(SettingsStore(defaults: defaults).load() == s)
    }

    @Test("settings saved by an older version keep their values")
    func missingKeys() throws {
        let json = Data(#"{"standHeightCM":124,"autoRaise":false}"#.utf8)
        let s = try JSONDecoder().decode(DeskRiseSettings.self, from: json)
        #expect(s.standHeightCM == 124)
        #expect(!s.autoRaise)
        #expect(s.sitMinutes == 60)
        #expect(s.desk == nil)
        #expect(s.checkForUpdates)
    }

    @Test("settings without a sitting height get one below the standing height")
    func missingSitHeight() throws {
        let s = try JSONDecoder().decode(DeskRiseSettings.self, from: Data(#"{"sitBelowCM":80,"standHeightCM":70}"#.utf8))
        #expect(s.sitHeightCM == 69)
        try s.validate()
    }

    @Test("choosing a desk keeps sitting below standing")
    func clampSitBelowStand() throws {
        var s = DeskRiseSettings()
        s.choose(desk(.timotion))
        s.sitHeightCM = 130
        s.standHeightCM = 140
        s.choose(desk(.linak))
        #expect(s.standHeightCM == 127)
        #expect(s.sitHeightCM == 126)
        try s.validate()
    }

    @Test("store falls back to defaults on garbage")
    func garbage() {
        let defaults = UserDefaults(suiteName: "deskrise-tests-\(UUID())")!
        #expect(SettingsStore(defaults: defaults).load() == DeskRiseSettings())
        defaults.set(Data("nonsense".utf8), forKey: "settings")
        #expect(SettingsStore(defaults: defaults).load() == DeskRiseSettings())
    }

    @Test("scheduler settings convert minutes to seconds")
    func schedulerSettings() {
        let s = DeskRiseSettings().schedulerSettings
        #expect(s.sitSeconds == 3600)
        #expect(s.warningSeconds == 30)
        #expect(s.snoozeSeconds == 600)
        #expect(s.awayAfterSeconds == 600)
        #expect(s.sitBelowCM == 98)
    }
}

@Suite struct StandingHeightTests {
    private func linakSettings() -> DeskRiseSettings {
        var s = DeskRiseSettings()
        s.choose(desk(.linak))
        return s
    }

    @Test("unknown height") func unknown() {
        #expect(standingHeight(current: nil, settings: linakSettings()) == .failure(.heightUnknown))
    }

    @Test("below sitting") func below() {
        #expect(standingHeight(current: 75, settings: linakSettings()) == .failure(.notAboveSitting(sitHeightCM: 75)))
    }

    @Test("above desk range") func above() {
        #expect(standingHeight(current: 128, settings: linakSettings()) == .failure(.outOfRange(62...127)))
    }

    @Test("within range") func within() {
        #expect(standingHeight(current: 126, settings: linakSettings()) == .success(126))
    }
}

@Suite struct SittingHeightTests {
    private func linakSettings() -> DeskRiseSettings {
        var s = DeskRiseSettings()
        s.choose(desk(.linak))
        return s
    }

    @Test("unknown height") func unknown() {
        #expect(sittingHeight(current: nil, settings: linakSettings()) == .failure(.heightUnknown))
    }

    @Test("too high for sitting") func tooHigh() {
        #expect(sittingHeight(current: 120, settings: linakSettings()) == .failure(.notBelowStanding(standHeightCM: 120)))
    }

    @Test("within range") func within() {
        #expect(sittingHeight(current: 78, settings: linakSettings()) == .success(78))
    }
}

@Suite struct DeskNameTests {
    @Test("same desk names", arguments: [("stand UP- 5505", "standup-5505"), ("Desk 7179", "desk7179")])
    func same(a: String, b: String) {
        #expect(isSameDeskName(a, b))
    }

    @Test("different desk names", arguments: [("stand UP- 5505", "5505"), ("Desk 4567", "Desk 1234"), ("", "")])
    func different(a: String, b: String) {
        #expect(!isSameDeskName(a, b))
    }
}
