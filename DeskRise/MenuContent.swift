import AppKit
import DeskRiseKit
import SwiftUI

struct MenuBarLabel: View {
    let controller: DeskController

    var body: some View {
        let label = Strings.label(controller.snapshot.menuBarState)
        HStack(spacing: 3) {
            Image(systemName: label.systemImage)
            if !label.text.isEmpty {
                Text(label.text).monospacedDigit()
            }
        }
    }
}

struct MenuContent: View {
    let controller: DeskController
    let updates: UpdateChecker
    let openSettings: () -> Void

    var body: some View {
        let snapshot = controller.snapshot
        if let release = updates.available {
            Button("DeskRise \(release.version.description) Is Available…", systemImage: "arrow.down.circle") {
                NSWorkspace.shared.open(release.url)
            }
            Divider()
        }
        Text(Strings.text(snapshot.statusLine))
        Text(Strings.height(snapshot))
        Divider()
        if snapshot.showsStandUp {
            Button("Stand Up Now", systemImage: "figure.stand") { controller.standNow() }
        }
        if snapshot.showsSitDown {
            Button("Sit Down Now", systemImage: "chair") { controller.sitDownNow() }
        }
        Button("Snooze \(Int(controller.settings.snoozeMinutes)) min") { controller.snooze() }
        Button("Restart Timer") { controller.restartTimer() }
        Toggle("Automatically Raise", isOn: Binding(
            get: { controller.settings.autoRaise },
            set: { controller.setAutoRaise($0) }
        ))
        Divider()
        Button("Use Current Height as Standing Height") { useCurrentHeight() }
        Button("Settings…", action: openSettings)
        .keyboardShortcut(",")
        Divider()
        Button("Quit DeskRise") { NSApp.terminate(nil) }
            .keyboardShortcut("q")
    }

    private func useCurrentHeight() {
        let text = Strings.standingHeightAlert(controller.useCurrentHeightAsStanding())
        let alert = NSAlert()
        alert.messageText = text.title
        alert.informativeText = text.body
        NSApp.activate(ignoringOtherApps: true)
        alert.runModal()
    }
}
