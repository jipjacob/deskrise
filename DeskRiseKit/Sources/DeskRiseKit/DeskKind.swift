/// The desk brands DeskRise can talk to.
public enum DeskKind: String, Codable, Sendable, CaseIterable {
    case linak
    case timotion

    public var heightRange: ClosedRange<Int> {
        switch self {
        case .linak: Linak.heightRange
        case .timotion: Timotion.heightRange
        }
    }

    public var displayName: String {
        switch self {
        case .linak: "IKEA IDÅSEN / Linak"
        case .timotion: "TiMOTION (TWD1)"
        }
    }

    /// The service that identifies this desk type.
    public var serviceUUID: String {
        switch self {
        case .linak: Linak.controlService
        case .timotion: Timotion.service
        }
    }

    /// The desk type a Bluetooth device looks like, from what it advertises.
    public static func detect(serviceUUIDs: [String], name: String?) -> DeskKind? {
        let services = Set(serviceUUIDs.map { $0.lowercased() })
        if services.contains(Linak.controlService) || name?.lowercased().hasPrefix("desk") == true {
            return .linak
        }
        if services.contains(Timotion.service) {
            return .timotion
        }
        return nil
    }
}
