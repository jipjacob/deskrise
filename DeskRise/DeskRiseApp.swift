import DeskRiseKit
import SwiftUI

/// Everything that lives as long as the app.
@MainActor
final class AppModel {
    let store = SettingsStore()
    let link = BluetoothDeskLink()
    let signals = MacSignals()
    let controller: DeskController
    let updates: UpdateChecker
    private var timer: Timer?
    private var settingsWindow: NSWindow?

    init() {
        let store = store
        controller = DeskController(settings: store.load(), link: link, signals: signals, save: { store.save($0) })
        let controller = controller
        let signals = signals
        updates = UpdateChecker(
            currentVersion: Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "",
            isEnabled: { controller.settings.checkForUpdates },
            fetch: fetchLatestRelease,
            notify: { signals.notify(.updateAvailable(version: $0.description)) }
        )
        let updates = updates
        let timer = Timer(timeInterval: 1, repeats: true) { _ in
            MainActor.assumeIsolated {
                controller.tick()
                updates.tick()
            }
        }
        RunLoop.main.add(timer, forMode: .common)
        self.timer = timer
        if controller.settings.desk == nil {
            // First start: go straight to picking a desk.
            Task { @MainActor [weak self] in self?.showSettings() }
        }
    }

    /// Our own window rather than a Settings scene: a menu bar app has no reliable way
    /// to bring that scene to the front, or to open it at launch.
    func showSettings() {
        if settingsWindow == nil {
            let hosting = NSHostingController(rootView: SettingsView(controller: controller, signals: signals))
            hosting.sizingOptions = .preferredContentSize
            let window = NSWindow(contentViewController: hosting)
            window.title = String(localized: "DeskRise Settings")
            window.styleMask = [.titled, .closable]
            window.isReleasedWhenClosed = false
            window.center()
            settingsWindow = window
        }
        signals.refreshNotificationPermission()
        NSApp.activate(ignoringOtherApps: true)
        settingsWindow?.makeKeyAndOrderFront(nil)
    }
}

@main
struct DeskRiseApp: App {
    @State private var model = AppModel()

    var body: some Scene {
        MenuBarExtra {
            MenuContent(controller: model.controller, updates: model.updates, openSettings: model.showSettings)
        } label: {
            MenuBarLabel(controller: model.controller)
        }
        .menuBarExtraStyle(.menu)
    }
}

/// GitHub's answer for DeskRise's latest release. Nothing about the user is sent.
private func fetchLatestRelease() async throws -> Data {
    var request = URLRequest(url: URL(string: "https://api.github.com/repos/jipjacob/deskrise/releases/latest")!)
    request.setValue("application/vnd.github+json", forHTTPHeaderField: "Accept")
    let (data, response) = try await URLSession.shared.data(for: request)
    guard let status = (response as? HTTPURLResponse)?.statusCode, status == 200 || status == 404 else {
        throw URLError(.badServerResponse)
    }
    return data
}
