import CoreBluetooth
import DeskRiseKit
import os

private let log = Logger(subsystem: "io.github.jipjacob.deskrise", category: "bluetooth")

/// Keeps a connection to the chosen desk and reconnects whenever it drops.
///
/// Finding the desk, in order:
/// 1. A connection macOS still holds (after sleep, macOS can keep the connection while we
///    were told it was lost; the desk doesn't advertise then, so scanning would never find it).
/// 2. The identifier macOS gave the desk: a pending connect that completes whenever the
///    desk is in range and powered, so a desk without power at night reconnects by itself.
/// 3. A scan for exactly the same name, for when macOS forgot the identifier.
@MainActor
final class BluetoothDeskLink: NSObject, DeskLink, DeskTransport {
    private(set) var isConnected = false
    private(set) var status: DeskStatus?
    private(set) var problem: LinkProblem?
    var onStatus: (@MainActor (DeskStatus) -> Void)?
    var onConnection: (@MainActor (Bool) -> Void)?
    var onDeskIdentified: (@MainActor (UUID, DeskKind) -> Void)?

    private var central: CBCentralManager!
    private var desk: ChosenDesk?
    private var driver: (any DeskDriver)?
    private var peripheral: CBPeripheral?
    private var characteristics: [String: CBCharacteristic] = [:]
    private var attempt = 0
    private var retryTask: Task<Void, Never>?
    private var scanTask: Task<Void, Never>?
    private var keepAliveTask: Task<Void, Never>?
    private var moving = false

    override init() {
        super.init()
        central = CBCentralManager(delegate: self, queue: .main)
    }

    // MARK: DeskLink

    func use(_ desk: ChosenDesk?) {
        guard desk != self.desk || peripheral == nil else { return }
        disconnect()
        self.desk = desk
        driver = desk?.kind.driver
        status = nil
        problem = nil
        attempt = 0
        find()
    }

    func move(toCM cm: Int) async throws -> Bool {
        guard let driver, isConnected else { throw DeskError.notConnected }
        guard !moving else { return false }
        moving = true
        defer { moving = false }
        return try await moveDesk(self, driver: driver, toCM: cm)
    }

    // MARK: DeskTransport

    func write(_ write: DeskWrite) async throws {
        guard isConnected, let peripheral, let characteristic = characteristics[write.characteristic] else {
            throw DeskError.notConnected
        }
        let type: CBCharacteristicWriteType =
            characteristic.properties.contains(.writeWithoutResponse) ? .withoutResponse : .withResponse
        peripheral.writeValue(write.data, for: characteristic, type: type)
    }

    // MARK: Finding and connecting

    private func find() {
        retryTask?.cancel()
        guard let desk, central.state == .poweredOn else { return }
        let service = CBUUID(string: desk.kind.serviceUUID)
        if let held = central.retrieveConnectedPeripherals(withServices: [service]).first(where: { isChosen($0) }) {
            log.info("Desk is still connected to the Mac; taking that connection over")
            connect(held)
        } else if let known = central.retrievePeripherals(withIdentifiers: [desk.identifier]).first {
            connect(known)
        } else {
            scanByName()
        }
    }

    private func isChosen(_ peripheral: CBPeripheral) -> Bool {
        guard let desk else { return false }
        return peripheral.identifier == desk.identifier || isSameDeskName(peripheral.name ?? "", desk.name)
    }

    private func connect(_ peripheral: CBPeripheral) {
        self.peripheral = peripheral
        peripheral.delegate = self
        central.connect(peripheral)
    }

    private func scanByName() {
        guard let desk else { return }
        log.info("Desk not known to macOS; looking for \(desk.name, privacy: .public)")
        central.scanForPeripherals(withServices: nil)
        scanTask?.cancel()
        scanTask = Task { [weak self] in
            try? await Task.sleep(for: .seconds(15))
            guard let self, !Task.isCancelled, self.central.isScanning else { return }
            self.central.stopScan()
            self.problem = .deskNotFound
            self.retryLater()
        }
    }

    private func retryLater() {
        let delay = reconnectDelay(attempt: attempt)
        attempt += 1
        retryTask?.cancel()
        retryTask = Task { [weak self] in
            try? await Task.sleep(for: delay)
            guard !Task.isCancelled else { return }
            self?.find()
        }
    }

    private func disconnect() {
        retryTask?.cancel()
        scanTask?.cancel()
        if central.isScanning { central.stopScan() }
        if let peripheral { central.cancelPeripheralConnection(peripheral) }
        lost()
        peripheral = nil
    }

    /// Forget the connection state and tell the controller, if we were connected.
    private func lost() {
        keepAliveTask?.cancel()
        characteristics = [:]
        if isConnected {
            isConnected = false
            onConnection?(false)
        }
    }

    private func discovered(_ peripheral: CBPeripheral) {
        guard let services = peripheral.services, !services.isEmpty else { return }
        // The services decide the type; Linak wins if a desk somehow has both.
        let uuids = Set(services.map { $0.uuid.uuidString.lowercased() })
        let kind: DeskKind = uuids.contains(Linak.controlService) ? .linak : .timotion
        if kind != driver?.kind {
            log.info("Desk turned out to be \(kind.rawValue, privacy: .public)")
            driver = kind.driver
        }
        for service in services {
            peripheral.discoverCharacteristics(nil, for: service)
        }
    }

    private func characteristicsFound(_ peripheral: CBPeripheral, service: CBService) {
        for characteristic in service.characteristics ?? [] {
            characteristics[characteristic.uuid.uuidString.lowercased()] = characteristic
        }
        guard !isConnected, let driver, let notify = characteristics[driver.notifyCharacteristic] else { return }
        // Wait until every characteristic the driver writes to is known.
        let needed = Set((driver.beforeMove() + driver.connectWrites + driver.afterMove()).map(\.characteristic))
            .union([(try? driver.step(toCM: driver.kind.heightRange.lowerBound))?.characteristic].compactMap { $0 })
        guard needed.allSatisfy({ characteristics[$0] != nil }) else { return }

        peripheral.setNotifyValue(true, for: notify)
        if driver.readsStatusOnConnect { peripheral.readValue(for: notify) }
        isConnected = true
        problem = nil
        attempt = 0
        log.info("Connected to desk \(peripheral.name ?? "?", privacy: .public)")
        if var desk, desk.identifier != peripheral.identifier || desk.kind != driver.kind {
            // Found by name, or a different type than it advertised: connect straight here next time.
            desk.identifier = peripheral.identifier
            desk.kind = driver.kind
            self.desk = desk
            onDeskIdentified?(peripheral.identifier, driver.kind)
        }
        onConnection?(true)
        startKeepAlive(driver)
    }

    /// Notifications are on: only now can a wake-up's status reply reach us.
    private func notificationsStarted(_ characteristic: CBCharacteristic, error: Error?) {
        guard let driver, characteristic.uuid.uuidString.lowercased() == driver.notifyCharacteristic else { return }
        if let error {
            log.error("Couldn't start height notifications: \(error.localizedDescription, privacy: .public)")
            if let peripheral { central.cancelPeripheralConnection(peripheral) }
            return
        }
        Task {
            for write in driver.connectWrites { try? await self.write(write) }
        }
    }

    private func startKeepAlive(_ driver: any DeskDriver) {
        keepAliveTask?.cancel()
        guard let interval = driver.keepAliveInterval else { return }
        keepAliveTask = Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(for: interval)
                guard let self, !Task.isCancelled else { return }
                if !self.moving {
                    for write in driver.keepAliveWrites { try? await self.write(write) }
                }
            }
        }
    }

    private func received(_ data: Data) {
        guard let status = driver?.parseStatus(data) else {
            log.debug("Unknown notification: \(data.map { String(format: "%02x", $0) }.joined(), privacy: .public)")
            return
        }
        self.status = status
        onStatus?(status)
    }
}

extension BluetoothDeskLink: @preconcurrency CBCentralManagerDelegate {
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        let state = central.state
        switch state {
        case .poweredOn:
            problem = nil
            find()
        case .poweredOff:
            problem = .bluetoothOff
            lost()
        case .unauthorized:
            problem = .bluetoothDenied
            lost()
        default:
            lost()
        }
    }

    func centralManager(
        _ central: CBCentralManager, didDiscover peripheral: CBPeripheral,
        advertisementData: [String: Any], rssi RSSI: NSNumber
    ) {
        let name = advertisementData[CBAdvertisementDataLocalNameKey] as? String ?? peripheral.name ?? ""
        guard let desk, isSameDeskName(name, desk.name) else { return }
        central.stopScan()
        scanTask?.cancel()
        connect(peripheral)
    }

    func centralManager(_ central: CBCentralManager, didConnect peripheral: CBPeripheral) {
        guard peripheral == self.peripheral else { return }
        // Ask for the services of every brand; the ones the desk has decide its type.
        let services = [Linak.controlService, Linak.positionService, Linak.referenceService, Timotion.service]
        peripheral.discoverServices(services.map { CBUUID(string: $0) })
    }

    func centralManager(
        _ central: CBCentralManager, didFailToConnect peripheral: CBPeripheral, error: Error?
    ) {
        guard peripheral == self.peripheral else { return }
        log.info("Connecting failed: \(String(describing: error), privacy: .public)")
        lost()
        retryLater()
    }

    func centralManager(
        _ central: CBCentralManager, didDisconnectPeripheral peripheral: CBPeripheral, error: Error?
    ) {
        guard peripheral == self.peripheral else { return }
        log.info("Connection to desk lost")
        lost()
        retryLater()
    }
}

extension BluetoothDeskLink: @preconcurrency CBPeripheralDelegate {
    func peripheral(_ peripheral: CBPeripheral, didDiscoverServices error: Error?) {
        guard peripheral == self.peripheral else { return }
        guard error == nil, !(peripheral.services?.isEmpty ?? true) else {
            log.warning("No desk services found on \(peripheral.name ?? "?", privacy: .public)")
            central.cancelPeripheralConnection(peripheral)
            return
        }
        discovered(peripheral)
    }

    func peripheral(
        _ peripheral: CBPeripheral, didDiscoverCharacteristicsFor service: CBService, error: Error?
    ) {
        guard peripheral == self.peripheral else { return }
        characteristicsFound(peripheral, service: service)
    }

    func peripheral(
        _ peripheral: CBPeripheral, didUpdateNotificationStateFor characteristic: CBCharacteristic, error: Error?
    ) {
        guard peripheral == self.peripheral else { return }
        notificationsStarted(characteristic, error: error)
    }

    func peripheral(
        _ peripheral: CBPeripheral, didUpdateValueFor characteristic: CBCharacteristic, error: Error?
    ) {
        let data = characteristic.value
        guard peripheral == self.peripheral, error == nil, let data else { return }
        received(data)
    }
}
