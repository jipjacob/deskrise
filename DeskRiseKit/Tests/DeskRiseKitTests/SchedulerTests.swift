import Foundation
import Testing
@testable import DeskRiseKit

private let SIT: TimeInterval = 3600
private let WARN: TimeInterval = 30
private let SNOOZE: TimeInterval = 600
private let AWAY: TimeInterval = 600
private let LOW = 75
private let HIGH = 120

private let amsterdam: Calendar = {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "Europe/Amsterdam")!
    return calendar
}()

private func timestamp(_ year: Int, _ month: Int, _ day: Int, _ hour: Int, _ minute: Int) -> TimeInterval {
    amsterdam.date(from: DateComponents(year: year, month: month, day: day, hour: hour, minute: minute))!
        .timeIntervalSince1970
}

private func makeScheduler() -> Scheduler {
    var scheduler = Scheduler(
        settings: SchedulerSettings(
            sitSeconds: SIT, warningSeconds: WARN, snoozeSeconds: SNOOZE, awayAfterSeconds: AWAY, sitBelowCM: 80
        ),
        calendar: amsterdam
    )
    scheduler.onConnection(true, now: 0)
    return scheduler
}

/// Tick every `step` seconds from start to end and collect all actions.
private func run(
    _ s: inout Scheduler, _ start: TimeInterval, _ end: TimeInterval, idle: TimeInterval = 0, step: TimeInterval = 1
) -> [SchedulerAction] {
    var actions: [SchedulerAction] = []
    var t = start
    while t <= end {
        actions += s.tick(now: t, idleSeconds: idle)
        t += step
    }
    return actions
}

@Suite struct SchedulerTests {
    @Test("timer starts when desk is low")
    func timerStarts() {
        var s = makeScheduler()
        #expect(s.phase == .unknown)
        _ = s.onHeight(LOW, now: 0)
        #expect(s.phase == .sitting)
        #expect(s.secondsUntilUp(now: 0) == SIT)
    }

    @Test("full cycle: warn, move, stand and restart when lowered")
    func fullCycle() {
        var s = makeScheduler()
        _ = s.onHeight(LOW, now: 0)
        let r1 = run(&s, 0, SIT - 1)
        #expect(r1 == [])
        let r2 = run(&s, SIT, SIT)
        #expect(r2 == [.warn])
        #expect(s.phase == .warning)
        let r3 = run(&s, SIT + 1, SIT + WARN)
        #expect(r3 == [.moveUp])
        #expect(s.phase == .moving)

        _ = s.onHeight(HIGH, now: SIT + WARN + 10)
        let r4 = s.moveFinished(success: true, now: SIT + WARN + 10)
        #expect(r4 == [])
        #expect(s.phase == .standing)

        // Standing for a long time does nothing
        let r5 = run(&s, SIT + WARN + 11, 3 * SIT, step: 60)
        #expect(r5 == [])

        // Lowering the desk restarts the timer
        _ = s.onHeight(LOW, now: 4 * SIT)
        #expect(s.phase == .sitting)
        #expect(s.sitSince == 4 * SIT)
    }

    @Test("raising desk by hand stops timer and cancels warning")
    func raiseByHand() {
        var s = makeScheduler()
        _ = s.onHeight(LOW, now: 0)
        _ = run(&s, 0, SIT)
        #expect(s.phase == .warning)
        _ = s.onHeight(HIGH, now: SIT + 5)
        #expect(s.phase == .standing)
        let r6 = run(&s, SIT + 6, SIT + 100)
        #expect(r6 == [])
    }

    @Test("heights during move do not restart timer")
    func heightsDuringMove() {
        var s = makeScheduler()
        _ = s.onHeight(LOW, now: 0)
        let r7 = s.standNow()
        #expect(r7 == [.moveUp])
        _ = s.onHeight(LOW + 3, now: 1)
        #expect(s.phase == .moving)
    }

    @Test("being away freezes timer")
    func awayFreezes() {
        var s = makeScheduler()
        _ = s.onHeight(LOW, now: 0)
        _ = run(&s, 0, 1800)
        _ = run(&s, 1801, 2400, idle: AWAY)  // away from the keyboard
        #expect(s.away)
        #expect(s.secondsUntilUp(now: 2400) == SIT - 1800)
        _ = run(&s, 2401, 2401)
        #expect(!s.away)
        #expect(s.secondsUntilUp(now: 2401) == SIT - 1801)
    }

    @Test("locked screen freezes timer until unlocked")
    func lockedScreen() {
        var s = makeScheduler()
        _ = s.onHeight(LOW, now: 0)
        _ = run(&s, 0, 1800)
        var t: TimeInterval = 1801
        while t < 1801 + 2 * SIT {
            let r8 = s.tick(now: t, idleSeconds: 0, locked: true)
            #expect(r8 == [])
            t += 1
        }
        #expect(s.away)
        #expect(s.phase == .sitting)
        _ = s.tick(now: t, idleSeconds: 0)
        #expect(!s.away)
        #expect(s.secondsUntilUp(now: t) == SIT - 1801)
    }

    @Test("walking away during warning cancels move and warns again on return")
    func awayDuringWarning() {
        var s = makeScheduler()
        _ = s.onHeight(LOW, now: 0)
        _ = run(&s, 0, SIT)
        let r9 = run(&s, SIT + 1, SIT + WARN, idle: AWAY)
        #expect(r9 == [])
        #expect(s.phase == .sitting)
        let r10 = run(&s, SIT + WARN + 1, SIT + WARN + 1)
        #expect(r10 == [.warn])
    }

    @Test("mac sleep freezes timer")
    func macSleep() {
        var s = makeScheduler()
        _ = s.onHeight(LOW, now: 0)
        _ = run(&s, 0, 1800)
        // Next tick comes two hours later (laptop was closed)
        let r11 = s.tick(now: 1800 + 7200, idleSeconds: 0)
        #expect(r11 == [])
        #expect(s.phase == .sitting)
        #expect(s.secondsUntilUp(now: 1800 + 7200) == SIT - 1800)
    }

    @Test("short disconnect keeps timer running but long one freezes it")
    func disconnects() {
        var s = makeScheduler()
        _ = s.onHeight(LOW, now: 0)
        _ = run(&s, 0, 100)
        s.onConnection(false, now: 100)
        _ = run(&s, 101, 200)
        #expect(s.sitSince == 0)
        _ = run(&s, 201, 100 + AWAY + 1000)
        #expect(s.secondsUntilUp(now: 100 + AWAY + 1000) == SIT - (100 + AWAY - 1))
    }

    @Test("no warning while disconnected")
    func noWarningDisconnected() {
        var s = makeScheduler()
        _ = s.onHeight(LOW, now: 0)
        _ = run(&s, 0, SIT - 10)
        s.onConnection(false, now: SIT - 10)
        let r12 = run(&s, SIT - 9, SIT + 60)
        #expect(r12 == [])
        s.onConnection(true, now: SIT + 61)
        let r13 = run(&s, SIT + 61, SIT + 61)
        #expect(r13 == [.warn])
    }

    @Test("snooze and skip")
    func snoozeAndSkip() {
        var s = makeScheduler()
        _ = s.onHeight(LOW, now: 0)
        _ = run(&s, 0, SIT)
        s.snooze(now: SIT + 1)
        #expect(s.phase == .sitting)
        #expect(abs(s.secondsUntilUp(now: SIT + 1)! - SNOOZE) < 1e-6)
        s.skip(now: SIT + 2)
        #expect(abs(s.secondsUntilUp(now: SIT + 2)! - SIT) < 1e-6)
    }

    @Test("pause holds timer")
    func pause() {
        var s = makeScheduler()
        _ = s.onHeight(LOW, now: 0)
        _ = run(&s, 0, 100)
        s.setPaused(true, now: 100)
        let r14 = run(&s, 101, 3 * SIT, step: 60)
        #expect(r14 == [])
        s.setPaused(false, now: 3 * SIT)
        #expect(s.secondsUntilUp(now: 3 * SIT) == SIT)
    }

    @Test("failed move retries after snooze")
    func failedMove() {
        var s = makeScheduler()
        _ = s.onHeight(LOW, now: 0)
        _ = s.standNow()
        let r15 = s.moveFinished(success: false, now: 50)
        #expect(r15 == [.moveFailed])
        #expect(s.phase == .sitting)
        #expect(abs(s.secondsUntilUp(now: 50)! - SNOOZE) < 1e-6)
    }

    @Test("stand now requires connection")
    func standNowNeedsConnection() {
        var s = makeScheduler()
        _ = s.onHeight(LOW, now: 0)
        s.onConnection(false, now: 1)
        let r16 = s.standNow()
        #expect(r16 == [])
        #expect(s.phase == .sitting)
    }

    @Test("timer starts fresh on a new day")
    func newDay() {
        var s = makeScheduler()
        let evening = timestamp(2026, 11, 30, 22, 30)
        let morning = timestamp(2026, 12, 1, 8, 0)
        _ = s.onHeight(LOW, now: evening)
        _ = run(&s, evening, evening + 1800)  // sat for half an hour
        s.onConnection(false, now: evening + 1800)  // the desk's power goes off for the night
        _ = run(&s, evening + 1801, evening + 1801 + AWAY, step: 60)
        #expect(s.away)
        s.onConnection(true, now: morning)
        _ = s.tick(now: morning, idleSeconds: 0)  // first tick after the gap still counts as away
        _ = s.tick(now: morning + 1, idleSeconds: 0)
        #expect(!s.away)
        #expect(s.secondsUntilUp(now: morning + 1) == SIT)
    }

    @Test("timer resumes after a break on the same day")
    func sameDay() {
        var s = makeScheduler()
        let start = timestamp(2026, 11, 30, 9, 0)
        _ = s.onHeight(LOW, now: start)
        _ = run(&s, start, start + 1800)
        let lunchEnd = start + 1800 + 3 * 3600
        _ = s.tick(now: lunchEnd, idleSeconds: 0)  // Mac slept over lunch
        _ = s.tick(now: lunchEnd + 1, idleSeconds: 0)
        #expect(s.secondsUntilUp(now: lunchEnd + 1) == SIT - 1800 - 1)
    }
}
