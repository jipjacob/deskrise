import DeskRiseKit
import SwiftUI

/// Lists desks nearby and lets the user pick one.
struct DeskPickerView: View {
    let controller: DeskController
    let canCancel: Bool
    let done: () -> Void
    @State private var scanner = DeskScanner()
    @State private var selection: FoundDesk.ID?
    @State private var error: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if scanner.found.isEmpty {
                HStack(spacing: 8) {
                    if scanner.isScanning {
                        ProgressView().controlSize(.small)
                        Text("Searching for desks…")
                    } else {
                        Text("No desks found yet. Is the desk powered, and is its phone app closed?")
                    }
                }
                .foregroundStyle(.secondary)
            } else {
                List(scanner.found, selection: $selection) { desk in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(desk.name)
                            Text(desk.kind.displayName).font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer()
                        Text(desk.rssi < 0 ? "\(desk.rssi) dB" : String(localized: "connected"))
                            .font(.caption).foregroundStyle(.secondary).monospacedDigit()
                    }
                    .tag(desk.id)
                }
                .frame(minHeight: 110, maxHeight: 160)
            }
            if let error {
                Text(error).font(.caption).foregroundStyle(.red)
            }
            HStack {
                Button("Search Again") { scanner.start() }
                    .disabled(scanner.isScanning)
                if scanner.isScanning && !scanner.found.isEmpty {
                    ProgressView().controlSize(.small)
                }
                Spacer()
                if canCancel {
                    Button("Cancel", action: done)
                }
                Button("Use This Desk", action: useSelection)
                    .disabled(selection == nil)
                    .keyboardShortcut(.defaultAction)
            }
        }
        .onAppear { scanner.start() }
        .onDisappear { scanner.stop() }
    }

    private func useSelection() {
        guard let desk = scanner.found.first(where: { $0.id == selection }) else { return }
        var settings = controller.settings
        settings.choose(ChosenDesk(identifier: desk.id, name: desk.name, kind: desk.kind))
        do {
            try controller.update(settings)
            done()
        } catch {
            self.error = Strings.text(error)
        }
    }
}
