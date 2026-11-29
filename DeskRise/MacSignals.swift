import AppKit
import CoreGraphics
import DeskRiseKit
import Observation
import UserNotifications

/// Idle time, screen lock and notifications from the Mac.
@MainActor
@Observable
final class MacSignals: NSObject, SystemSignals {
    private(set) var notificationsAllowed = true
    @ObservationIgnored private let center = UNUserNotificationCenter.current()

    override init() {
        super.init()
        center.delegate = self
        center.requestAuthorization(options: [.alert, .sound]) { _, _ in }
        refreshNotificationPermission()
    }

    func idleSeconds() -> TimeInterval {
        CGEventSource.secondsSinceLastEventType(.combinedSessionState, eventType: CGEventType(rawValue: ~0)!)
    }

    func screenLocked() -> Bool {
        let session = CGSessionCopyCurrentDictionary() as? [String: Any]
        return session?["CGSSessionScreenIsLocked"] as? Bool ?? false
    }

    func notify(_ notification: DeskNotification) {
        let text = Strings.text(notification)
        let content = UNMutableNotificationContent()
        content.title = text.title
        content.body = text.body
        if case .warning = notification { content.sound = .default }
        center.add(UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: nil))
    }

    func refreshNotificationPermission() {
        center.getNotificationSettings { settings in
            let allowed = settings.authorizationStatus != .denied
            Task { @MainActor in self.notificationsAllowed = allowed }
        }
    }
}

extension MacSignals: @preconcurrency UNUserNotificationCenterDelegate {
    /// Show notifications even though DeskRise counts as the active app.
    func userNotificationCenter(
        _ center: UNUserNotificationCenter, willPresent notification: UNNotification,
        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        completionHandler([.banner, .sound])
    }
}
