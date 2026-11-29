import Foundation
import Observation
import os

/// A version number such as 1.2.3, compared number by number (1.10 is newer than 1.9).
public struct AppVersion: Comparable, Sendable, CustomStringConvertible {
    public let parts: [Int]

    /// Reads "1.2.3" or "v1.2.3"; anything else, such as "1.0-beta", isn't a version.
    public init?(_ text: String) {
        let digits = text.hasPrefix("v") || text.hasPrefix("V") ? text.dropFirst() : Substring(text)
        let parts = digits.split(separator: ".", omittingEmptySubsequences: false).map { Int($0) }
        guard !parts.isEmpty, parts.allSatisfy({ $0 != nil && $0! >= 0 }) else { return nil }
        self.parts = parts.map { $0! }
    }

    public var description: String { parts.map(String.init).joined(separator: ".") }

    /// Both versions padded with zeros to the same length, so 1.0 equals 1.0.0.
    private static func padded(_ a: AppVersion, _ b: AppVersion) -> ([Int], [Int]) {
        let count = max(a.parts.count, b.parts.count)
        let pad = { (v: AppVersion) in v.parts + Array(repeating: 0, count: count - v.parts.count) }
        return (pad(a), pad(b))
    }

    public static func == (a: AppVersion, b: AppVersion) -> Bool {
        let (x, y) = padded(a, b)
        return x == y
    }

    public static func < (a: AppVersion, b: AppVersion) -> Bool {
        let (x, y) = padded(a, b)
        return x.lexicographicallyPrecedes(y)
    }
}

public struct Release: Equatable, Sendable {
    public let version: AppVersion
    /// The release's page on GitHub, where the zip can be downloaded.
    public let url: URL
}

/// Reads GitHub's answer for the latest release. Only a version tag with a page on
/// github.com counts; anything else (no release yet, an error page) gives nil.
public func parseLatestRelease(_ data: Data) -> Release? {
    struct Answer: Decodable {
        let tag_name: String
        let html_url: String
    }
    guard let answer = try? JSONDecoder().decode(Answer.self, from: data),
          let version = AppVersion(answer.tag_name),
          let url = URL(string: answer.html_url),
          url.scheme == "https", url.host == "github.com"
    else { return nil }
    return Release(version: version, url: url)
}

private let log = Logger(subsystem: "io.github.jipjacob.deskrise", category: "updates")

/// Asks GitHub for the latest release once a day and offers it when it's newer than
/// this app. Call `tick()` regularly; it checks only when one is due.
@MainActor
@Observable
public final class UpdateChecker {
    /// A newer version, while checking is turned on.
    public private(set) var available: Release?

    static let interval: TimeInterval = 24 * 3600
    static let retryInterval: TimeInterval = 3600
    static let notifiedKey = "notifiedUpdateVersion"

    @ObservationIgnored private let current: AppVersion?
    @ObservationIgnored private let defaults: UserDefaults
    @ObservationIgnored private let isEnabled: @MainActor () -> Bool
    @ObservationIgnored private let fetch: @MainActor () async throws -> Data
    @ObservationIgnored private let notify: @MainActor (AppVersion) -> Void
    @ObservationIgnored private let now: () -> TimeInterval
    @ObservationIgnored private var nextCheck: TimeInterval = 0
    @ObservationIgnored private var checking = false

    public init(
        currentVersion: String,
        defaults: UserDefaults = .standard,
        isEnabled: @escaping @MainActor () -> Bool,
        fetch: @escaping @MainActor () async throws -> Data,
        notify: @escaping @MainActor (AppVersion) -> Void,
        now: @escaping () -> TimeInterval = { Date().timeIntervalSince1970 }
    ) {
        current = AppVersion(currentVersion)
        self.defaults = defaults
        self.isEnabled = isEnabled
        self.fetch = fetch
        self.notify = notify
        self.now = now
    }

    /// Starts a check when one is due, and returns it; nil when none started.
    @discardableResult
    public func tick() -> Task<Void, Never>? {
        guard isEnabled() else {
            available = nil
            return nil
        }
        guard !checking, now() >= nextCheck else { return nil }
        checking = true
        return Task { await check() }
    }

    private func check() async {
        defer { checking = false }
        let release: Release?
        do {
            release = parseLatestRelease(try await fetch())
            nextCheck = now() + Self.interval
        } catch {
            log.info("Update check failed: \(error.localizedDescription, privacy: .public)")
            nextCheck = now() + Self.retryInterval
            return
        }
        guard let release, let current, current < release.version else {
            available = nil
            return
        }
        available = release
        let version = release.version.description
        if defaults.string(forKey: Self.notifiedKey) != version {
            defaults.set(version, forKey: Self.notifiedKey)
            notify(release.version)
        }
    }
}
