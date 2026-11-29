import Foundation
@testable import DeskRiseKit

/// A desk whose writes are recorded and which moves 1 cm per move command towards its target.
@MainActor
final class FakeDesk: DeskTransport {
    var status: DeskStatus?
    var writes: [DeskWrite] = []
    let kind: DeskKind
    var stopsAt: Int?
    var reversesAt: Int?
    var responds = true
    var disconnectsAfter: Int?

    init(_ kind: DeskKind, heightCM: Int, stopsAt: Int? = nil, reversesAt: Int? = nil, responds: Bool = true,
         disconnectsAfter: Int? = nil) {
        self.kind = kind
        self.status = DeskStatus(heightMM: heightCM * 10, movement: 0)
        self.stopsAt = stopsAt
        self.reversesAt = reversesAt
        self.responds = responds
        self.disconnectsAfter = disconnectsAfter
    }

    var steps: [DeskWrite] { writes.filter { isStep($0) } }

    func write(_ write: DeskWrite) async throws {
        if let disconnectsAfter, writes.count >= disconnectsAfter { throw DeskError.notConnected }
        writes.append(write)
        let height = status!.heightMM
        if write.data == Linak.stop {
            status = DeskStatus(heightMM: height, movement: 0)
            return
        }
        guard isStep(write), responds else { return }
        if let stopsAt, height >= stopsAt * 10 {
            status = DeskStatus(heightMM: height, movement: 0)  // e.g. someone pressed the panel
            return
        }
        if let reversesAt, height >= reversesAt * 10 {
            status = DeskStatus(heightMM: height - 10, movement: -1)  // anti-collision or the panel's down button
            return
        }
        let step = targetMM(write) > height ? 10 : -10
        status = DeskStatus(heightMM: height + step, movement: step / 10)
    }

    private func isStep(_ write: DeskWrite) -> Bool {
        switch kind {
        case .linak: write.characteristic == Linak.referenceChar
        case .timotion: write.data.count == 5 && write.data[2] == 0x04
        }
    }

    private func targetMM(_ write: DeskWrite) -> Int {
        let bytes = [UInt8](write.data)
        switch kind {
        case .linak: return (Int(bytes[0]) | Int(bytes[1]) << 8) / 10 + Linak.baseHeightMM
        case .timotion: return Int(bytes[3]) * 10
        }
    }
}
