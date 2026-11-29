import Foundation

/// Linak Bluetooth protocol, as used by the IKEA IDÅSEN.
///
/// Documented by the open source projects `idasen` and `linak-controller`.
/// All UUIDs share the base 99faXXXX-338a-1024-8a49-009c0215f78a.
///
/// - Position (read + notify): `<position uint16 LE> <speed int16 LE>`; position is in
///   0.1 mm above the desk's lowest position, speed is 0 when still.
/// - Control (write): two-byte commands: up, down, stop, wake up.
/// - Reference input (write): `<position uint16 LE>`. Writing it repeatedly drives the
///   desk to that position; it stops shortly after the writes stop.
public enum Linak {
    private static func uuid(_ short: String) -> String { "99fa\(short)-338a-1024-8a49-009c0215f78a" }

    public static let controlService = uuid("0001")
    public static let controlChar = uuid("0002")
    public static let positionService = uuid("0020")
    public static let positionChar = uuid("0021")
    public static let referenceService = uuid("0030")
    public static let referenceChar = uuid("0031")

    public static let up = Data([0x47, 0x00])
    public static let down = Data([0x46, 0x00])
    public static let stop = Data([0xFF, 0x00])
    public static let wake = Data([0xFE, 0x00])

    /// Height of the desk top at its lowest position.
    public static let baseHeightMM = 620
    public static let heightRange = 62...127

    /// Decode a position value, or nil if it is too short.
    public static func parseStatus(_ data: Data) -> DeskStatus? {
        let bytes = [UInt8](data)
        guard bytes.count >= 4 else { return nil }
        let position = Int(UInt16(bytes[0]) | UInt16(bytes[1]) << 8)
        let speed = Int(Int16(bitPattern: UInt16(bytes[2]) | UInt16(bytes[3]) << 8))
        let above = Int((Double(position) / 10).rounded(.toNearestOrEven))
        return DeskStatus(heightMM: baseHeightMM + above, movement: speed)
    }

    public static func targetCommand(cm: Int) throws(DeskError) -> Data {
        let position = (cm * 10 - baseHeightMM) * 10
        guard heightRange.contains(cm), position >= 0 else {
            throw .outOfRange(cm: cm, range: heightRange)
        }
        return Data([UInt8(position & 0xFF), UInt8(position >> 8)])
    }
}
