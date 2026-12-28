#Requires AutoHotkey v2.0
#Include ../src/Schedule.ahk
#ErrorStdOut
AssertEqual(actual, expected) {
    if actual != expected
        throw Error("Expected " expected ", got " actual)
}
try {
    AssertEqual(GetNextScheduleTime("20261129180000", "18:01"), "20261129180100")
    AssertEqual(GetNextScheduleTime("20261129180000", "18:00"), "20261130180000")
    AssertEqual(GetNextScheduleTime("20261231235959", "00:00"), "20270101000000")
    invalid := false
    try GetNextScheduleTime("20261129180000", "25:00")
    catch ValueError
        invalid := true
    AssertEqual(invalid, true)
    s := OneShot()
    s.Arm("20261129180100")
    AssertEqual(s.Poll("20261129180059"), "waiting")
    AssertEqual(s.Poll("20261129180100"), "ready")
    AssertEqual(s.Poll("20261129180101"), "waiting")
    s.Arm("20261129180100")
    s.Cancel()
    AssertEqual(s.Poll("20261129180100"), "waiting")
    s.Arm("20261129180100")
    AssertEqual(s.Poll("20261129180106"), "expired")
    AssertEqual(s.Armed, false)
    s.Arm("20261129180100")
    duplicate := false
    try s.Arm("20261129180200")
    catch Error
        duplicate := true
    AssertEqual(duplicate, true)
    AssertEqual(s.Armed, true)
    AssertEqual(s.Due, "20261129180100")
    s.Cancel()
    badDue := false
    try s.Arm("bad-timestamp")
    catch ValueError
        badDue := true
    AssertEqual(badDue, true)
    AssertEqual(s.Armed, false)
    s.Cancel()
    s.Arm("20261129180100", "20261129180000")
    AssertEqual(s.RemainingSeconds("20261129180045"), 15)
    AssertEqual(s.RemainingSeconds("20261129180105"), 0)
    ; Clock rollback greater than 60 seconds expires instead of stalling.
    AssertEqual(s.Poll("20261129175859"), "expired")
    AssertEqual(s.Armed, false)
    AssertEqual(s.RemainingSeconds("20261129180000"), 0)
    ; Target safety checks restricted strictly to bundled local test window and control.
    AssertEqual(EvaluateTargetSafety(0, 100, 100, 50, 50, 200, 200), "Target not captured.")
    AssertEqual(EvaluateTargetSafety(99, 100, 99, 50, 50, 200, 200), "Bundled test target mismatch.")
    AssertEqual(EvaluateTargetSafety(100, 100, 999, 50, 50, 200, 200), "Target not active.")
    AssertEqual(EvaluateTargetSafety(100, 100, 100, 51, 50, 200, 200), "Target process changed.")
    AssertEqual(EvaluateTargetSafety(100, 100, 100, 50, 50, 201, 200), "Test text box not focused.")
    AssertEqual(EvaluateTargetSafety(100, 100, 100, 50, 50, 200, 200), "ok")
    ; Accessible status prefixes.
    AssertEqual(FormatScheduleStatus("Ready.", true), "[Dry run] Ready.")
    AssertEqual(FormatScheduleStatus("Armed.", false, "Focus box."), "[Live key] Armed. Focus box.")
    FileAppend("Schedule tests passed (28 assertions).\n", "*")
    ExitApp(0)
} catch as err {
    FileAppend(err.Message "\n", "**")
    ExitApp(1)
}
