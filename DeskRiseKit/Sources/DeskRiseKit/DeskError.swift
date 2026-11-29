public enum DeskError: Error, Equatable, Sendable {
    case outOfRange(cm: Int, range: ClosedRange<Int>)
    case notConnected
    case heightUnknown
}
