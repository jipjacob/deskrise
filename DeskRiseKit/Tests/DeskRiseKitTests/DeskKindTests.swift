import Testing
@testable import DeskRiseKit

@Suite struct DeskKindTests {
    @Test("Linak by advertised control service")
    func linakByService() {
        #expect(DeskKind.detect(serviceUUIDs: ["99FA0001-338A-1024-8A49-009C0215F78A"], name: nil) == .linak)
    }

    @Test("Linak by Desk name")
    func linakByName() {
        #expect(DeskKind.detect(serviceUUIDs: [], name: "Desk 7179") == .linak)
    }

    @Test("TiMOTION by advertised UART service")
    func timotion() {
        #expect(DeskKind.detect(serviceUUIDs: ["6E400001-B5A3-F393-E0A9-E50E24DCCA9E"], name: "stand UP- 5505") == .timotion)
    }

    @Test("other devices are not desks")
    func other() {
        #expect(DeskKind.detect(serviceUUIDs: [], name: "AirPods") == nil)
        #expect(DeskKind.detect(serviceUUIDs: [], name: nil) == nil)
    }

    @Test("height ranges")
    func ranges() {
        #expect(DeskKind.linak.heightRange == 62...127)
        #expect(DeskKind.timotion.heightRange == 50...150)
    }
}
