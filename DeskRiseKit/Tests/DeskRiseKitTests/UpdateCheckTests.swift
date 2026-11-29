import Foundation
import Testing
@testable import DeskRiseKit

private func release(_ tag: String, url: String = "https://github.com/jipjacob/deskrise/releases/tag/v1.1.0") -> Data {
    Data(#"{"tag_name":"\#(tag)","html_url":"\#(url)","draft":false,"prerelease":false}"#.utf8)
}

@Suite struct AppVersionTests {
    @Test("versions parse with or without a leading v")
    func parse() {
        #expect(AppVersion("v1.2.3")?.parts == [1, 2, 3])
        #expect(AppVersion("1.0")?.parts == [1, 0])
        #expect(AppVersion("2")?.parts == [2])
        #expect(AppVersion("abc") == nil)
        #expect(AppVersion("") == nil)
        #expect(AppVersion("v") == nil)
        #expect(AppVersion("1..2") == nil)
        #expect(AppVersion("1.0-beta") == nil)
    }

    @Test("versions compare number by number")
    func compare() throws {
        let v = { (s: String) in AppVersion(s)! }
        #expect(v("1.0.0") < v("1.0.1"))
        #expect(v("1.9") < v("1.10"))
        #expect(v("1.9.9") < v("2"))
        #expect(v("1.0") == v("1.0.0"))
        #expect(!(v("1.0") < v("1.0.0")))
        #expect(v("1.2.0").description == "1.2.0")
    }

    @Test("the latest release is read from GitHub's answer")
    func parseRelease() throws {
        let r = try #require(parseLatestRelease(release("v1.1.0")))
        #expect(r.version == AppVersion("1.1.0"))
        #expect(r.url.absoluteString == "https://github.com/jipjacob/deskrise/releases/tag/v1.1.0")
    }

    @Test("answers that aren't a GitHub release are ignored")
    func badRelease() {
        #expect(parseLatestRelease(release("v1.1.0", url: "https://example.com/evil")) == nil)
        #expect(parseLatestRelease(release("v1.1.0", url: "http://github.com/jipjacob/deskrise")) == nil)
        #expect(parseLatestRelease(release("latest")) == nil)
        #expect(parseLatestRelease(Data(#"{"message":"Not Found"}"#.utf8)) == nil)
        #expect(parseLatestRelease(Data("<html>".utf8)) == nil)
    }
}

@MainActor
private final class UpdateHarness {
    var answer: Result<Data, Error> = .success(release("v1.1.0"))
    var fetches = 0
    var notified: [AppVersion] = []
    var enabled = true
    var time: TimeInterval = 1_000_000
    let defaults = UserDefaults(suiteName: "deskrise-tests-\(UUID())")!
    lazy var checker = makeChecker()

    func makeChecker(current: String = "1.0.0") -> UpdateChecker {
        UpdateChecker(
            currentVersion: current,
            defaults: defaults,
            isEnabled: { [unowned self] in enabled },
            fetch: { [unowned self] in
                fetches += 1
                return try answer.get()
            },
            notify: { [unowned self] in notified.append($0) },
            now: { [unowned self] in time }
        )
    }

    func tick() async { await checker.tick()?.value }
}

@MainActor
@Suite struct UpdateCheckerTests {
    @Test("a newer release is offered and announced once")
    func newer() async {
        let h = UpdateHarness()
        await h.tick()
        #expect(h.checker.available?.version == AppVersion("1.1.0"))
        #expect(h.notified == [AppVersion("1.1.0")!])
    }

    @Test("the same or an older release isn't offered")
    func notNewer() async {
        let h = UpdateHarness()
        h.answer = .success(release("v1.0.0"))
        await h.tick()
        #expect(h.checker.available == nil)
        #expect(h.notified.isEmpty)
    }

    @Test("a release is announced only once, also after a restart")
    func announcedOnce() async {
        let h = UpdateHarness()
        await h.tick()
        h.time += 25 * 3600
        await h.tick()
        let restarted = h.makeChecker()
        await restarted.tick()?.value
        #expect(h.fetches == 3)
        #expect(restarted.available?.version == AppVersion("1.1.0"))
        #expect(h.notified.count == 1)
    }

    @Test("checks once a day")
    func daily() async {
        let h = UpdateHarness()
        await h.tick()
        h.time += 23 * 3600
        await h.tick()
        #expect(h.fetches == 1)
        h.time += 3600
        await h.tick()
        #expect(h.fetches == 2)
    }

    @Test("a failed check is tried again after an hour")
    func retry() async {
        let h = UpdateHarness()
        h.answer = .failure(URLError(.notConnectedToInternet))
        await h.tick()
        h.time += 59 * 60
        await h.tick()
        #expect(h.fetches == 1)
        h.answer = .success(release("v1.1.0"))
        h.time += 60
        await h.tick()
        #expect(h.fetches == 2)
        #expect(h.checker.available != nil)
    }

    @Test("no release yet (GitHub answers Not Found) offers nothing")
    func noRelease() async {
        let h = UpdateHarness()
        h.answer = .success(Data(#"{"message":"Not Found"}"#.utf8))
        await h.tick()
        #expect(h.checker.available == nil)
        #expect(h.notified.isEmpty)
    }

    @Test("turned off, it doesn't check and hides what it found")
    func disabled() async {
        let h = UpdateHarness()
        await h.tick()
        h.enabled = false
        h.time += 25 * 3600
        await h.tick()
        #expect(h.fetches == 1)
        #expect(h.checker.available == nil)
    }

    @Test("ticks while a check runs don't start another")
    func oneAtATime() async {
        let h = UpdateHarness()
        let first = h.checker.tick()
        #expect(h.checker.tick() == nil)
        await first?.value
        #expect(h.fetches == 1)
    }
}
