import Foundation

/// TiMOTION TWD1 Bluetooth protocol.
///
/// The TWD1 dongle exposes a Nordic UART Service (NUS). The desk sends status
/// frames as notifications and accepts 5-byte command frames. Reverse engineered by
/// https://github.com/duchu-net/esphome-timotion-desk-controller
///
/// - Status frame (notification): `99 <motion> <??> <height_cm> <checksum>`
/// - Command frame (write): `d9 ff <command> <value> <checksum>`
///
/// Reading the status is not permitted. The dongle streams status frames (~10/s)
/// only during and shortly after activity; `wake` restarts the stream without
/// moving the desk. The checksum is the sum of the preceding four bytes, truncated
/// to one byte.
public enum Timotion {
    public static let service = "6e400001-b5a3-f393-e0a9-e50e24dcca9e"
    public static let writeChar = "6e400002-b5a3-f393-e0a9-e50e24dcca9e"
    public static let notifyChar = "6e400003-b5a3-f393-e0a9-e50e24dcca9e"

    public static let heightRange = 50...150

    /// All zeros: ignored as a command, but wakes the control box so it reports its status.
    public static let wake = Data(count: frameLength)

    private static let frameLength = 5
    private static let statusHeader: UInt8 = 0x99
    private static let commandUp: UInt8 = 0x01
    private static let commandDown: UInt8 = 0x02
    private static let commandTarget: UInt8 = 0x04
    // The desk accepts any "last height" byte in up/down commands as long as the
    // checksum matches; these are the values the Android app sends.
    private static let upValue: UInt8 = 0x63
    private static let downValue: UInt8 = 0x60

    public static func checksum<S: Sequence>(_ bytes: S) -> UInt8 where S.Element == UInt8 {
        bytes.reduce(0, &+)
    }

    static func command(_ command: UInt8, value: UInt8) -> Data {
        let body: [UInt8] = [0xD9, 0xFF, command, value]
        return Data(body + [checksum(body)])
    }

    public static var up: Data { command(commandUp, value: upValue) }
    public static var down: Data { command(commandDown, value: downValue) }

    public static func targetCommand(cm: Int) throws(DeskError) -> Data {
        guard heightRange.contains(cm) else { throw .outOfRange(cm: cm, range: heightRange) }
        return command(commandTarget, value: UInt8(cm))
    }

    /// The last valid status frame in `data`, or nil if there is none.
    public static func parseStatus(_ data: Data) -> DeskStatus? {
        let bytes = [UInt8](data)
        guard bytes.count >= frameLength else { return nil }
        var status: DeskStatus?
        for start in 0...(bytes.count - frameLength) {
            let frame = bytes[start..<start + frameLength]
            let first = frame.startIndex
            guard frame[first] == statusHeader, checksum(frame.prefix(4)) == frame[first + 4] else { continue }
            let movement = switch frame[first + 1] {
            case 0x42: 1
            case 0x41: -1
            default: 0  // 0x40 idle, or a motion byte we don't know
            }
            status = DeskStatus(heightMM: Int(frame[first + 3]) * 10, movement: movement)
        }
        return status
    }
}
