import DeskRiseKit
import SwiftUI

struct SettingsView: View {
    let controller: DeskController
    let signals: MacSignals
    @State private var choosingDesk = false
    @State private var error: String?
    @State private var heightMessage: String?
    @State private var startAtLogin = LoginItem.isEnabled
    @State private var loginNeedsApproval = false

    var body: some View {
        WholePoints {
            Form {
                deskSection
                heightsSection
                timerSection
                generalSection
            }
            .formStyle(.grouped)
            .frame(width: 480)
            .fixedSize(horizontal: false, vertical: true)
        }
    }

    // MARK: Desk

    @ViewBuilder private var deskSection: some View {
        let snapshot = controller.snapshot
        Section("Desk") {
            if let desk = controller.settings.desk, !choosingDesk {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(desk.name)
                        Text(desk.kind.displayName).font(.caption).foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text(connectionText(snapshot)).foregroundStyle(.secondary)
                    Button("Change…") { choosingDesk = true }
                }
            } else {
                DeskPickerView(controller: controller, canCancel: controller.settings.desk != nil) {
                    choosingDesk = false
                }
            }
            Text("First time? Hold the pairing button on the desk until its light blinks, and close the desk's app on your phone.")
                .font(.caption).foregroundStyle(.secondary)
            if snapshot.problem == .bluetoothDenied {
                warning(Strings.text(.problem(.bluetoothDenied)), button: "Open Bluetooth Settings",
                        url: "x-apple.systempreferences:com.apple.preference.security?Privacy_Bluetooth")
            }
            if !signals.notificationsAllowed {
                warning(String(localized: "Notifications are off, so you won't see a warning before the desk goes up."),
                        button: "Open Notification Settings",
                        url: "x-apple.systempreferences:com.apple.Notifications-Settings.extension")
            }
        }
    }

    private func connectionText(_ snapshot: Snapshot) -> String {
        if snapshot.connected {
            if let height = snapshot.heightCM { return String(localized: "Connected · \(height) cm") }
            return String(localized: "Connected")
        }
        return Strings.text(snapshot.problem.map(StatusLine.problem) ?? .searching)
    }

    private func warning(_ text: String, button: LocalizedStringKey, url: String) -> some View {
        HStack {
            Label(text, systemImage: "exclamationmark.triangle").foregroundStyle(.orange)
            Spacer()
            Button(button) { NSWorkspace.shared.open(URL(string: url)!) }
        }
    }

    // MARK: Heights

    @ViewBuilder private var heightsSection: some View {
        let settings = controller.settings
        Section {
            HStack {
                Stepper("Standing height: \(settings.standHeightCM) cm", value: binding(\.standHeightCM),
                        in: min(settings.sitHeightCM + 1, settings.heightRange.upperBound)...settings.heightRange.upperBound)
                Spacer()
                Button("Use Current Height") {
                    heightMessage = Strings.standingHeightAlert(controller.useCurrentHeightAsStanding()).body
                }
            }
            HStack {
                Stepper("Sitting height: \(settings.sitHeightCM) cm", value: binding(\.sitHeightCM),
                        in: settings.heightRange.lowerBound...max(settings.heightRange.lowerBound, settings.standHeightCM - 1))
                Spacer()
                Button("Use Current Height") {
                    heightMessage = Strings.sittingHeightMessage(controller.useCurrentHeightAsSitting())
                }
            }
            Text("Below \(settings.sitBelowCM) cm, halfway between the two, the desk counts as sitting and the timer runs.")
                .font(.caption).foregroundStyle(.secondary)
            if let message = heightMessage ?? error {
                Text(message).font(.caption).foregroundStyle(.secondary)
            }
        } header: {
            Text("Heights")
        }
    }

    // MARK: Timer

    private var timerSection: some View {
        let settings = controller.settings
        return Section("Timer") {
            Stepper("Raise after sitting: \(Int(settings.sitMinutes)) min", value: whole(\.sitMinutes),
                    in: 5...240, step: 5)
            Stepper("Warn \(Int(settings.warningSeconds)) s before", value: whole(\.warningSeconds),
                    in: 0...300, step: 5)
            Stepper("Snooze: \(Int(settings.snoozeMinutes)) min", value: whole(\.snoozeMinutes), in: 1...60)
            Stepper("Pause timer after \(Int(settings.awayAfterMinutes)) min without activity",
                    value: whole(\.awayAfterMinutes), in: 1...60)
        }
    }

    // MARK: General

    private var generalSection: some View {
        Section("General") {
            Toggle("Start at login", isOn: Binding(get: { startAtLogin }, set: setStartAtLogin))
            if loginNeedsApproval {
                HStack {
                    Text("Add DeskRise in System Settings → General → Login Items.")
                        .font(.caption).foregroundStyle(.secondary)
                    Spacer()
                    Button("Open Login Items") { LoginItem.openSystemSettings() }
                }
            }
            Toggle("Check for updates automatically", isOn: binding(\.checkForUpdates))
        }
    }

    private func setStartAtLogin(_ on: Bool) {
        do {
            try LoginItem.set(on)
            loginNeedsApproval = LoginItem.status == .requiresApproval
        } catch {
            loginNeedsApproval = on
        }
        startAtLogin = LoginItem.isEnabled
    }

    // MARK: Bindings

    private func binding<Value>(_ keyPath: WritableKeyPath<DeskRiseSettings, Value>) -> Binding<Value> {
        Binding(
            get: { controller.settings[keyPath: keyPath] },
            set: { value in
                var settings = controller.settings
                settings[keyPath: keyPath] = value
                apply(settings)
            }
        )
    }

    private func whole(_ keyPath: WritableKeyPath<DeskRiseSettings, Double>) -> Binding<Int> {
        Binding(
            get: { Int(controller.settings[keyPath: keyPath]) },
            set: { value in
                var settings = controller.settings
                settings[keyPath: keyPath] = Double(value)
                apply(settings)
            }
        )
    }

    private func apply(_ settings: DeskRiseSettings) {
        heightMessage = nil
        do {
            try controller.update(settings)
            error = nil
        } catch {
            self.error = Strings.text(error)
        }
    }
}

/// Rounds its content's size up to whole points. The window takes its size from the
/// settings form, and a fractional height such as 663.5 can't be shown on a 1x display:
/// the window flips between 663 and 664 until AppKit gives up and terminates the app.
private struct WholePoints: Layout {
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let size = subviews.first?.sizeThatFits(proposal) ?? .zero
        return CGSize(width: size.width.rounded(.up), height: size.height.rounded(.up))
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        subviews.first?.place(at: bounds.origin, anchor: .topLeading, proposal: ProposedViewSize(bounds.size))
    }
}
