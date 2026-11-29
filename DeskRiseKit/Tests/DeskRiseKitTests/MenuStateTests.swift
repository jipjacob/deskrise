import Testing
@testable import DeskRiseKit

private func snap(
    _ phase: Phase = .sitting, connected: Bool = true, paused: Bool = false, away: Bool = false,
    deskChosen: Bool = true, problem: LinkProblem? = nil, secondsUntilUp: Double? = 2530, sitting: Double? = 1070,
    heightCM: Int? = 75
) -> Snapshot {
    Snapshot(
        phase: phase, connected: connected, paused: paused, away: away, deskChosen: deskChosen, problem: problem,
        heightCM: heightCM, standHeightCM: 120, sitHeightCM: 75, secondsUntilUp: secondsUntilUp, sittingSeconds: sitting
    )
}

@Suite struct MenuStateTests {
    @Test("menu bar states")
    func menuBar() {
        #expect(snap(deskChosen: false).menuBarState == .noDesk)
        #expect(snap(paused: true).menuBarState == .paused)
        #expect(snap(.unknown).menuBarState == .disconnected)
        #expect(snap(.standing, connected: false).menuBarState == .disconnected)
        #expect(snap(connected: false).menuBarState == .sitting(countdown: "42:10"))
        #expect(snap(away: true).menuBarState == .away)
        #expect(snap(.warning, secondsUntilUp: 25.4).menuBarState == .warning(seconds: 25))
        #expect(snap(.moving).menuBarState == .moving)
        #expect(snap(.standing).menuBarState == .standing)
    }

    @Test("status lines")
    func statusLines() {
        #expect(snap(deskChosen: false).statusLine == .noDesk)
        #expect(snap(paused: true, problem: .deskNotFound).statusLine == .paused)
        #expect(snap(connected: false, problem: .deskNotFound).statusLine == .problem(.deskNotFound))
        #expect(snap(connected: false).statusLine == .searching)
        #expect(snap(.unknown).statusLine == .waitingForHeight)
        #expect(snap(away: true).statusLine == .away)
        #expect(snap().statusLine == .sitting(sittingMinutes: 17, upInMinutes: 42))
        #expect(snap(.warning, secondsUntilUp: 25.4).statusLine == .warning(seconds: 25))
        #expect(snap(.moving).statusLine == .moving)
        #expect(snap(.standing).statusLine == .standing)
    }

    @Test("move buttons hide when the desk is already there")
    func moveButtons() {
        #expect(snap(heightCM: 75).showsStandUp)
        #expect(!snap(heightCM: 75).showsSitDown)
        #expect(!snap(heightCM: 76).showsSitDown)
        #expect(snap(heightCM: 77).showsSitDown)
        #expect(!snap(heightCM: 119).showsStandUp)
        #expect(snap(heightCM: 118).showsStandUp)
        #expect(snap(heightCM: 120).showsSitDown)
        #expect(snap(heightCM: nil).showsStandUp)
        #expect(snap(heightCM: nil).showsSitDown)
    }

    @Test("countdown format")
    func countdown() {
        #expect(formatCountdown(2530) == "42:10")
        #expect(formatCountdown(59) == "0:59")
        #expect(formatCountdown(3900) == "1h05")
    }
}
