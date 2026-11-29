import Foundation
import Testing
@testable import DeskRiseKit

@Suite struct TimotionTests {
    @Test("up and down commands match captured app traffic")
    func upDown() {
        #expect(Timotion.up == Data(hex: "d9ff01633c"))
        #expect(Timotion.down == Data(hex: "d9ff02603a"))
    }

    @Test("target command matches captured app traffic", arguments: [(80, "d9ff04502c"), (90, "d9ff045a36")])
    func target(cm: Int, frame: String) throws {
        #expect(try Timotion.targetCommand(cm: cm) == Data(hex: frame))
    }

    @Test("target command rejects out of range heights", arguments: [49, 151])
    func targetOutOfRange(cm: Int) {
        #expect(throws: DeskError.outOfRange(cm: cm, range: 50...150)) {
            try Timotion.targetCommand(cm: cm)
        }
    }

    @Test("parse captured status frames", arguments: [("994201603c", 1), ("994101603b", -1), ("994001734d", 0)])
    func parseCaptured(frame: String, movement: Int) {
        let status = Timotion.parseStatus(Data(hex: frame))
        let heightCM = Int(frame.dropFirst(6).prefix(2), radix: 16)!
        #expect(status == DeskStatus(heightMM: heightCM * 10, movement: movement))
    }

    @Test("parse rejects bad checksum")
    func badChecksum() {
        #expect(Timotion.parseStatus(Data(hex: "994001734e")) == nil)
    }

    @Test("parse finds frame inside longer packet and keeps last")
    func lastFrameWins() {
        let status = Timotion.parseStatus(Data(hex: "00 994201603c 994001734d ff"))
        #expect(status == DeskStatus(heightMM: 0x73 * 10, movement: 0))
    }

    @Test("parse unknown motion byte")
    func unknownMotion() {
        let body: [UInt8] = [0x99, 0x50, 0x01, 100]
        let status = Timotion.parseStatus(Data(body + [Timotion.checksum(body)]))
        #expect(status?.heightCM == 100)
        #expect(status?.isMoving == false)
    }

    @Test("wake is five zero bytes")
    func wake() {
        #expect(Timotion.wake == Data(count: 5))
    }
}
