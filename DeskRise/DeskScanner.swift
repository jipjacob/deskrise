import CoreBluetooth
import DeskRiseKit
import Observation

/// A desk found nearby, for the desk picker.
struct FoundDesk: Identifiable, Equatable {
    let id: UUID
    let name: String
    let kind: DeskKind
    /// Signal strength in dB; 127 means unknown (for example, already connected).
    let rssi: Int
}

/// Looks for desks nearby while the desk picker is open.
@MainActor
@Observable
final class DeskScanner: NSObject {
    private(set) var found: [FoundDesk] = []
    private(set) var isScanning = false

    @ObservationIgnored private var central: CBCentralManager?
    @ObservationIgnored private var stopTask: Task<Void, Never>?
    @ObservationIgnored private var wantsScan = false
    @ObservationIgnored private var seconds: TimeInterval = 10

    func start(seconds: TimeInterval = 10) {
        self.seconds = seconds
        wantsScan = true
        found = []
        if let central {
            if central.state == .poweredOn { begin(central) }
        } else {
            central = CBCentralManager(delegate: self, queue: .main)
        }
    }

    func stop() {
        wantsScan = false
        stopTask?.cancel()
        central?.stopScan()
        isScanning = false
    }

    private func begin(_ central: CBCentralManager) {
        // Desks already connected to this Mac don't advertise; ask macOS for them.
        for kind in DeskKind.allCases {
            for peripheral in central.retrieveConnectedPeripherals(withServices: [CBUUID(string: kind.serviceUUID)]) {
                add(FoundDesk(id: peripheral.identifier, name: peripheral.name ?? "?", kind: kind, rssi: 127))
            }
        }
        central.scanForPeripherals(withServices: nil)
        isScanning = true
        stopTask?.cancel()
        stopTask = Task { [weak self] in
            try? await Task.sleep(for: .seconds(self?.seconds ?? 10))
            guard !Task.isCancelled else { return }
            self?.stop()
        }
    }

    private func add(_ desk: FoundDesk) {
        found.removeAll { $0.id == desk.id }
        found.append(desk)
        // Strongest signal first; unknown (127) last.
        found.sort { ($0.rssi < 0 ? $0.rssi : -999) > ($1.rssi < 0 ? $1.rssi : -999) }
    }
}

extension DeskScanner: @preconcurrency CBCentralManagerDelegate {
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        let poweredOn = central.state == .poweredOn
        if poweredOn && wantsScan { begin(central) }
    }

    func centralManager(
        _ central: CBCentralManager, didDiscover peripheral: CBPeripheral,
        advertisementData: [String: Any], rssi RSSI: NSNumber
    ) {
        let name = advertisementData[CBAdvertisementDataLocalNameKey] as? String ?? peripheral.name
        let services = (advertisementData[CBAdvertisementDataServiceUUIDsKey] as? [CBUUID] ?? []).map(\.uuidString)
        let id = peripheral.identifier
        let rssi = RSSI.intValue
        guard let kind = DeskKind.detect(serviceUUIDs: services, name: name) else { return }
        add(FoundDesk(id: id, name: name ?? "?", kind: kind, rssi: rssi))
    }
}
