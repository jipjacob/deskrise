import Foundation
import Testing
@testable import DeskRiseKit

@Suite struct LinakTests {
    @Test("parse height and speed")
    func parseHeightAndSpeed() {
        // position 0x0bb8 = 3000 (300.0 mm above the lowest position), speed 0
        let status = Linak.parseStatus(Data(hex: "b80b0000"))
        #expect(status == DeskStatus(heightMM: 920, movement: 0))
        #expect(status?.heightCM == 92)
        #expect(status?.isMoving == false)
    }

    @Test("negative speed means moving down")
    func negativeSpeed() {
        let status = Linak.parseStatus(Data(hex: "b80b9cff"))  // speed -100
        #expect(status?.movement == -100)
        #expect(status?.isMoving == true)
    }

    @Test("height cm rounds to nearest centimetre")
    func rounding() {
        #expect(DeskStatus(heightMM: 924, movement: 0).heightCM == 92)
        #expect(DeskStatus(heightMM: 926, movement: 0).heightCM == 93)
    }

    @Test("too short returns nil", arguments: ["", "b80b", "b80b00"])
    func tooShort(hex: String) {
        #expect(Linak.parseStatus(Data(hex: hex)) == nil)
    }

    @Test("extra bytes are ignored")
    func extraBytes() {
        #expect(Linak.parseStatus(Data(hex: "b80b0000ffff"))?.heightMM == 920)
    }

    @Test("target command encodes position above lowest")
    func targetCommand() throws {
        #expect(try Linak.targetCommand(cm: 92) == Data([0xB8, 0x0B]))
        #expect(try Linak.targetCommand(cm: 62) == Data([0, 0]))
    }

    @Test("target command rejects out of range heights", arguments: [61, 128])
    func targetOutOfRange(cm: Int) {
        #expect(throws: DeskError.outOfRange(cm: cm, range: 62...127)) {
            try Linak.targetCommand(cm: cm)
        }
    }

    @Test("commands")
    func commands() {
        #expect(Linak.up == Data(hex: "4700"))
        #expect(Linak.down == Data(hex: "4600"))
        #expect(Linak.stop == Data(hex: "ff00"))
        #expect(Linak.wake == Data(hex: "fe00"))
    }
}
