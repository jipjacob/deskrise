import Foundation

/// Everything the menu shows, at one moment.
public struct Snapshot: Equatable, Sendable {
    public var phase: Phase
    public var connected: Bool
    public var paused: Bool
    public var away: Bool
    public var deskChosen: Bool
    public var problem: LinkProblem?
    public var heightCM: Int?
    public var standHeightCM: Int
    public var sitHeightCM: Int
    public var secondsUntilUp: TimeInterval?
    public var sittingSeconds: TimeInterval?

    public init(
        phase: Phase, connected: Bool, paused: Bool, away: Bool, deskChosen: Bool, problem: LinkProblem?,
        heightCM: Int?, standHeightCM: Int, sitHeightCM: Int, secondsUntilUp: TimeInterval?, sittingSeconds: TimeInterval?
    ) {
        self.phase = phase
        self.connected = connected
        self.paused = paused
        self.away = away
        self.deskChosen = deskChosen
        self.problem = problem
        self.heightCM = heightCM
        self.standHeightCM = standHeightCM
        self.sitHeightCM = sitHeightCM
        self.secondsUntilUp = secondsUntilUp
        self.sittingSeconds = sittingSeconds
    }
}

/// What the menu bar icon shows.
public enum MenuBarState: Equatable, Sendable {
    case noDesk, disconnected, paused
    case sitting(countdown: String)
    case away
    case warning(seconds: Int)
    case moving, standing
}

/// The status line at the top of the menu.
public enum StatusLine: Equatable, Sendable {
    case noDesk
    case problem(LinkProblem)
    case searching, paused, waitingForHeight, away
    case sitting(sittingMinutes: Int, upInMinutes: Int)
    case warning(seconds: Int)
    case moving, standing
}

extension Snapshot {
    /// "Stand Up Now" is pointless when the desk is already at the standing height.
    public var showsStandUp: Bool { !isAt(standHeightCM) }

    /// "Sit Down Now" is pointless when the desk is already at the sitting height.
    public var showsSitDown: Bool { !isAt(sitHeightCM) }

    private func isAt(_ target: Int) -> Bool {
        heightCM.map { abs($0 - target) <= 1 } ?? false
    }

    public var menuBarState: MenuBarState {
        if !deskChosen { return .noDesk }
        if paused { return .paused }
        if phase == .unknown || (!connected && phase != .sitting) { return .disconnected }
        switch phase {
        case .sitting: return away ? .away : .sitting(countdown: formatCountdown(secondsUntilUp ?? 0))
        case .warning: return .warning(seconds: Int(secondsUntilUp ?? 0))
        case .moving: return .moving
        case .standing, .unknown: return .standing
        }
    }

    public var statusLine: StatusLine {
        if !deskChosen { return .noDesk }
        if paused { return .paused }
        if let problem { return .problem(problem) }
        if !connected { return .searching }
        switch phase {
        case .unknown: return .waitingForHeight
        case .sitting:
            if away { return .away }
            return .sitting(sittingMinutes: minutes(sittingSeconds), upInMinutes: minutes(secondsUntilUp))
        case .warning: return .warning(seconds: Int(secondsUntilUp ?? 0))
        case .moving: return .moving
        case .standing: return .standing
        }
    }

    private func minutes(_ seconds: TimeInterval?) -> Int { Int((seconds ?? 0) / 60) }
}

/// "42:10" under an hour, "1h05" from an hour.
public func formatCountdown(_ seconds: TimeInterval) -> String {
    let total = Int(max(0, seconds))
    let minutes = total / 60
    if minutes < 60 {
        return String(format: "%d:%02d", minutes, total % 60)
    }
    return String(format: "%dh%02d", minutes / 60, minutes % 60)
}
