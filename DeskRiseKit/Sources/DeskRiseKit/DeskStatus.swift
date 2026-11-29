/// Height and movement of a desk, independent of its brand.
public struct DeskStatus: Equatable, Sendable {
    /// Height of the desk top in millimetres.
    public var heightMM: Int
    /// Greater than 0 while going up, less than 0 while going down, 0 when still.
    public var movement: Int

    public init(heightMM: Int, movement: Int) {
        self.heightMM = heightMM
        self.movement = movement
    }

    public var heightCM: Int {
        Int((Double(heightMM) / 10).rounded(.toNearestOrEven))
    }

    public var isMoving: Bool { movement != 0 }
}
