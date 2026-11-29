import Foundation

/// The desk the user picked in Settings.
public struct ChosenDesk: Codable, Equatable, Sendable {
    /// The identifier macOS gives this desk; stable on one Mac.
    public var identifier: UUID
    public var name: String
    public var kind: DeskKind

    public init(identifier: UUID, name: String, kind: DeskKind) {
        self.identifier = identifier
        self.name = name
        self.kind = kind
    }
}

public enum SettingsError: Error, Equatable, Sendable {
    case standHeightOutOfRange(ClosedRange<Int>)
    case sitHeightOutOfRange(ClosedRange<Int>)
    case sitNotBelowStand
    case durationNotPositive
    case negativeWarning
}

public struct DeskRiseSettings: Codable, Equatable, Sendable {
    public var desk: ChosenDesk?
    public var autoRaise = true
    public var standHeightCM = 120
    /// Where "Sit Down Now" takes the desk; always below the standing height.
    public var sitHeightCM = 75
    public var sitMinutes: Double = 60
    public var warningSeconds: Double = 30
    public var snoozeMinutes: Double = 10
    public var awayAfterMinutes: Double = 10
    /// Ask GitHub once a day whether a newer DeskRise is out.
    public var checkForUpdates = true

    public init() {}

    /// Missing keys keep their default, so settings saved by an older version survive an update.
    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let defaults = DeskRiseSettings()
        desk = try c.decodeIfPresent(ChosenDesk.self, forKey: .desk)
        autoRaise = try c.decodeIfPresent(Bool.self, forKey: .autoRaise) ?? defaults.autoRaise
        standHeightCM = try c.decodeIfPresent(Int.self, forKey: .standHeightCM) ?? defaults.standHeightCM
        sitHeightCM = try c.decodeIfPresent(Int.self, forKey: .sitHeightCM)
            ?? min(defaults.sitHeightCM, standHeightCM - 1)
        sitMinutes = try c.decodeIfPresent(Double.self, forKey: .sitMinutes) ?? defaults.sitMinutes
        warningSeconds = try c.decodeIfPresent(Double.self, forKey: .warningSeconds) ?? defaults.warningSeconds
        snoozeMinutes = try c.decodeIfPresent(Double.self, forKey: .snoozeMinutes) ?? defaults.snoozeMinutes
        awayAfterMinutes = try c.decodeIfPresent(Double.self, forKey: .awayAfterMinutes) ?? defaults.awayAfterMinutes
        checkForUpdates = try c.decodeIfPresent(Bool.self, forKey: .checkForUpdates) ?? defaults.checkForUpdates
    }

    /// Heights the chosen desk can go to; every supported desk's range when none is chosen.
    public var heightRange: ClosedRange<Int> {
        desk?.kind.heightRange ?? 50...150
    }

    /// Heights below this count as sitting: the midpoint between sitting and standing height,
    /// so whichever of the two the desk is closer to wins.
    public var sitBelowCM: Int {
        (sitHeightCM + standHeightCM + 1) / 2
    }

    public func validate() throws(SettingsError) {
        guard heightRange.contains(standHeightCM) else { throw .standHeightOutOfRange(heightRange) }
        guard heightRange.contains(sitHeightCM) else { throw .sitHeightOutOfRange(heightRange) }
        guard sitHeightCM < standHeightCM else { throw .sitNotBelowStand }
        guard sitMinutes > 0, snoozeMinutes > 0, awayAfterMinutes > 0 else { throw .durationNotPositive }
        guard warningSeconds >= 0 else { throw .negativeWarning }
    }

    public var schedulerSettings: SchedulerSettings {
        SchedulerSettings(
            sitSeconds: sitMinutes * 60,
            warningSeconds: warningSeconds,
            snoozeSeconds: snoozeMinutes * 60,
            awayAfterSeconds: awayAfterMinutes * 60,
            sitBelowCM: sitBelowCM
        )
    }

    /// Use `desk`, keeping the heights within what it can reach.
    public mutating func choose(_ desk: ChosenDesk) {
        self.desk = desk
        let range = desk.kind.heightRange
        standHeightCM = min(max(standHeightCM, range.lowerBound + 1), range.upperBound)
        sitHeightCM = min(max(sitHeightCM, range.lowerBound), standHeightCM - 1)
    }
}

/// Keeps the settings in UserDefaults as JSON.
public final class SettingsStore: @unchecked Sendable {
    private let defaults: UserDefaults
    private let key: String

    public init(defaults: UserDefaults = .standard, key: String = "settings") {
        self.defaults = defaults
        self.key = key
    }

    public func load() -> DeskRiseSettings {
        guard let data = defaults.data(forKey: key),
              let settings = try? JSONDecoder().decode(DeskRiseSettings.self, from: data)
        else { return DeskRiseSettings() }
        return settings
    }

    public func save(_ settings: DeskRiseSettings) {
        if let data = try? JSONEncoder().encode(settings) {
            defaults.set(data, forKey: key)
        }
    }
}
