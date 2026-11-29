/// A desk name without spaces and in lower case: the TiMOTION dongle advertises "stand UP- 5505".
public func normalizedDeskName(_ name: String) -> String {
    String(name.filter { !$0.isWhitespace }).lowercased()
}

/// True if both names are the same desk name. Only whole names count, so "5505" never
/// matches a colleague's "stand UP- 5505".
public func isSameDeskName(_ a: String, _ b: String) -> Bool {
    let normalized = normalizedDeskName(a)
    return !normalized.isEmpty && normalized == normalizedDeskName(b)
}
