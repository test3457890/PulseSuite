#Requires AutoHotkey v2.0

; Adapted from GetNextScheduleTime in the recovered PulseClick.ahk.
; Public preview uses one-shot local schedules only.
GetNextScheduleTime(baseTime, scheduleTime) {
    if !RegExMatch(scheduleTime, "^(?:[01]\d|2[0-3]):[0-5]\d$")
        throw ValueError("Use HH:mm in 24-hour format.")
    hhmm := StrReplace(scheduleTime, ":")
    todayTarget := FormatTime(baseTime, "yyyyMMdd") hhmm "00"
    return todayTarget <= baseTime ? DateAdd(todayTarget, 1, "Days") : todayTarget
}

; Consume a schedule at most once, even if a timer fires again.
class OneShot {
    Armed := false
    Due := ""
    ArmedAt := ""
    Arm(due, armedAt := "") {
        if this.Armed
            throw Error("Cancel the existing schedule first.")
        if !RegExMatch(due, "^\d{14}$")
            throw ValueError("Schedule timestamp must be 14 digits (yyyyMMddHHmmss).")
        this.Due := due
        this.ArmedAt := armedAt
        this.Armed := true
    }
    Cancel() {
        this.Armed := false
        this.Due := ""
        this.ArmedAt := ""
    }
    RemainingSeconds(now) {
        if !this.Armed
            return 0
        diff := DateDiff(this.Due, now, "Seconds")
        return diff > 0 ? diff : 0
    }
    Poll(now) {
        if !this.Armed
            return "waiting"
        if this.ArmedAt != "" && DateDiff(now, this.ArmedAt, "Seconds") < -60 {
            this.Cancel()
            return "expired"
        }
        if now < this.Due
            return "waiting"
        late := DateDiff(now, this.Due, "Seconds")
        this.Cancel()
        return late > 5 ? "expired" : "ready"
    }
}

; Verify the target is exclusively the active, owned, bundled test edit control.
EvaluateTargetSafety(capturedHwnd, expectedWindowHwnd, activeHwnd, targetPid, currentPid, focusedCtrlHwnd, expectedEditHwnd) {
    if !capturedHwnd
        return "Target not captured."
    if capturedHwnd != expectedWindowHwnd
        return "Bundled test target mismatch."
    if activeHwnd != capturedHwnd
        return "Target not active."
    if targetPid != currentPid
        return "Target process changed."
    if focusedCtrlHwnd != expectedEditHwnd
        return "Test text box not focused."
    return "ok"
}

; Always prefix status messages with mode so screen readers do not rely on checkbox state alone.
FormatScheduleStatus(state, modeDryRun := true, detail := "") {
    prefix := modeDryRun ? "[Dry run] " : "[Live key] "
    if detail != ""
        return prefix state " " detail
    return prefix state
}
