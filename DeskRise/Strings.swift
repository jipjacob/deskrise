import DeskRiseKit
import Foundation

/// The text for everything the Kit reports, in the Mac's language.
enum Strings {
    static func text(_ line: StatusLine) -> String {
        switch line {
        case .noDesk: String(localized: "No desk chosen. Open Settings to pick one.")
        case .problem(.bluetoothOff): String(localized: "Bluetooth is off")
        case .problem(.bluetoothDenied): String(localized: "DeskRise may not use Bluetooth. Allow it in Settings.")
        case .problem(.deskNotFound): String(localized: "Desk not found. Open Settings to pick it again.")
        case .searching: String(localized: "Looking for your desk…")
        case .paused: String(localized: "Automatically raise is off")
        case .waitingForHeight: String(localized: "Connected, waiting for height (move the desk a bit)")
        case .away: String(localized: "You're away, the timer continues when you're back")
        case .sitting(let sat, let upIn): String(localized: "Sitting for \(sat) min, up in \(upIn) min")
        case .warning(let seconds): String(localized: "Desk goes up in \(seconds) s")
        case .moving: String(localized: "Raising desk…")
        case .standing: String(localized: "You're standing, the timer starts when the desk goes down")
        }
    }

    static func label(_ state: MenuBarState) -> (systemImage: String, text: String) {
        switch state {
        case .noDesk, .disconnected: ("powerplug", "")
        case .paused: ("pause.circle", "")
        case .sitting(let countdown): ("chair", countdown)
        case .away: ("chair", String(localized: "away"))
        case .warning(let seconds): ("exclamationmark.triangle", "\(seconds)s")
        case .moving: ("arrow.up", "")
        case .standing: ("figure.stand", "")
        }
    }

    static func height(_ snapshot: Snapshot) -> String {
        let height = snapshot.heightCM.map { "\($0) cm" } ?? String(localized: "unknown")
        return String(localized: "Height: \(height) (standing height \(snapshot.standHeightCM) cm)")
    }

    static func text(_ notification: DeskNotification) -> (title: String, body: String) {
        switch notification {
        case .warning(let seconds):
            (String(localized: "Time to stand up!"),
             String(localized: "Your desk goes up in \(seconds) seconds. Snooze from the menu bar icon."))
        case .notConnected:
            ("DeskRise", String(localized: "Not connected to the desk."))
        case .moveFailed:
            (String(localized: "Desk didn't go up"), String(localized: "I'll try again later."))
        case .updateAvailable(let version):
            (String(localized: "DeskRise \(version) is available"),
             String(localized: "Choose it in the DeskRise menu to download it."))
        }
    }

    static func standingHeightAlert(_ result: Result<Int, StandingHeightError>) -> (title: String, body: String) {
        switch result {
        case .success(let height):
            (String(localized: "Standing height saved"), String(localized: "The desk now goes up to \(height) cm."))
        case .failure(.heightUnknown):
            (String(localized: "Height unknown"),
             String(localized: "Move the desk a bit first, so DeskRise can read its height."))
        case .failure(.notAboveSitting(let sitHeight)):
            (String(localized: "Too low for standing"),
             String(localized: "The standing height must be above your sitting height of \(sitHeight) cm. Put the desk at your standing height first."))
        case .failure(.outOfRange(let range)):
            (String(localized: "Can't use this height"),
             String(localized: "Your desk goes from \(range.lowerBound) to \(range.upperBound) cm."))
        }
    }

    static func text(_ error: SettingsError) -> String {
        switch error {
        case .standHeightOutOfRange(let range):
            String(localized: "Your desk goes from \(range.lowerBound) to \(range.upperBound) cm.")
        case .sitHeightOutOfRange(let range):
            String(localized: "Your desk goes from \(range.lowerBound) to \(range.upperBound) cm.")
        case .sitNotBelowStand:
            String(localized: "The sitting height must be lower than the standing height.")
        case .durationNotPositive:
            String(localized: "Times must be longer than 0.")
        case .negativeWarning:
            String(localized: "The warning can't be negative.")
        }
    }

    static func sittingHeightMessage(_ result: Result<Int, SittingHeightError>) -> String {
        switch result {
        case .success(let height):
            String(localized: "Sit Down Now takes the desk to \(height) cm.")
        case .failure(.heightUnknown):
            String(localized: "Move the desk a bit first, so DeskRise can read its height.")
        case .failure(.notBelowStanding(let standHeight)):
            String(localized: "The sitting height must be below your standing height of \(standHeight) cm.")
        case .failure(.outOfRange(let range)):
            String(localized: "Your desk goes from \(range.lowerBound) to \(range.upperBound) cm.")
        }
    }
}
