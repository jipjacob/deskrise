public enum StandingHeightError: Error, Equatable, Sendable {
    case heightUnknown
    case notAboveSitting(sitHeightCM: Int)
    case outOfRange(ClosedRange<Int>)
}

/// The current height as the new standing height, or why it can't be.
public func standingHeight(current: Int?, settings: DeskRiseSettings) -> Result<Int, StandingHeightError> {
    guard let current else { return .failure(.heightUnknown) }
    guard current > settings.sitHeightCM else { return .failure(.notAboveSitting(sitHeightCM: settings.sitHeightCM)) }
    guard settings.heightRange.contains(current) else { return .failure(.outOfRange(settings.heightRange)) }
    return .success(current)
}

public enum SittingHeightError: Error, Equatable, Sendable {
    case heightUnknown
    case notBelowStanding(standHeightCM: Int)
    case outOfRange(ClosedRange<Int>)
}

/// The current height as the new sitting height, or why it can't be.
public func sittingHeight(current: Int?, settings: DeskRiseSettings) -> Result<Int, SittingHeightError> {
    guard let current else { return .failure(.heightUnknown) }
    guard current < settings.standHeightCM else {
        return .failure(.notBelowStanding(standHeightCM: settings.standHeightCM))
    }
    guard settings.heightRange.contains(current) else { return .failure(.outOfRange(settings.heightRange)) }
    return .success(current)
}
