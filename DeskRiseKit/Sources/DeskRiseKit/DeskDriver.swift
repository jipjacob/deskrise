import Foundation

/// One write to a characteristic of the desk.
public struct DeskWrite: Equatable, Sendable {
    public var data: Data
    public var characteristic: String

    public init(data: Data, characteristic: String) {
        self.data = data
        self.characteristic = characteristic
    }
}

/// What differs between desk brands. Adding a brand means adding a driver.
public protocol DeskDriver: Sendable {
    var kind: DeskKind { get }
    /// The characteristic that reports the height.
    var notifyCharacteristic: String { get }
    /// Whether the height can be read right after connecting.
    var readsStatusOnConnect: Bool { get }
    /// Writes sent right after connecting.
    var connectWrites: [DeskWrite] { get }
    /// How often to send `keepAliveWrites` while not moving, if at all.
    var keepAliveInterval: Duration? { get }
    var keepAliveWrites: [DeskWrite] { get }
    /// How often a move command is repeated; the desk stops shortly after the last one.
    var repeatInterval: Duration { get }
    /// The desk counts as arrived within this many millimetres of the target.
    var arrivedToleranceMM: Int { get }

    func parseStatus(_ data: Data) -> DeskStatus?
    func beforeMove() -> [DeskWrite]
    /// One repeat of the command that drives the desk to `cm`.
    func step(toCM cm: Int) throws(DeskError) -> DeskWrite
    func afterMove() -> [DeskWrite]
}

public struct LinakDriver: DeskDriver {
    public init() {}
    public var kind: DeskKind { .linak }
    public var notifyCharacteristic: String { Linak.positionChar }
    public var readsStatusOnConnect: Bool { true }
    public var connectWrites: [DeskWrite] { [] }
    public var keepAliveInterval: Duration? { nil }
    public var keepAliveWrites: [DeskWrite] { [] }
    public var repeatInterval: Duration { .milliseconds(200) }
    public var arrivedToleranceMM: Int { 5 }

    public func parseStatus(_ data: Data) -> DeskStatus? { Linak.parseStatus(data) }

    /// The reference input only works once the control box is awake and idle.
    public func beforeMove() -> [DeskWrite] { [control(Linak.wake), control(Linak.stop)] }

    public func step(toCM cm: Int) throws(DeskError) -> DeskWrite {
        DeskWrite(data: try Linak.targetCommand(cm: cm), characteristic: Linak.referenceChar)
    }

    public func afterMove() -> [DeskWrite] { [control(Linak.stop)] }

    private func control(_ data: Data) -> DeskWrite { DeskWrite(data: data, characteristic: Linak.controlChar) }
}

public struct TimotionDriver: DeskDriver {
    public init() {}
    public var kind: DeskKind { .timotion }
    public var notifyCharacteristic: String { Timotion.notifyChar }
    /// The status can't be read; waking the control box makes it send one.
    public var readsStatusOnConnect: Bool { false }
    public var connectWrites: [DeskWrite] { [wake] }
    /// Wake now and then, so a missed status frame can't leave us with a stale height.
    public var keepAliveInterval: Duration? { .seconds(300) }
    public var keepAliveWrites: [DeskWrite] { [wake] }
    public var repeatInterval: Duration { .milliseconds(300) }
    public var arrivedToleranceMM: Int { 10 }

    public func parseStatus(_ data: Data) -> DeskStatus? { Timotion.parseStatus(data) }
    public func beforeMove() -> [DeskWrite] { [] }

    public func step(toCM cm: Int) throws(DeskError) -> DeskWrite {
        DeskWrite(data: try Timotion.targetCommand(cm: cm), characteristic: Timotion.writeChar)
    }

    /// There is no stop command: the desk stops about a second after the last command.
    public func afterMove() -> [DeskWrite] { [] }

    private var wake: DeskWrite { DeskWrite(data: Timotion.wake, characteristic: Timotion.writeChar) }
}

extension DeskKind {
    public var driver: any DeskDriver {
        switch self {
        case .linak: LinakDriver()
        case .timotion: TimotionDriver()
        }
    }
}
