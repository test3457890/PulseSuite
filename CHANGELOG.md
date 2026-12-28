# Changelog

The public preview does not yet have an assigned software version or official compiled release. The entries below identify merged development milestones rather than published release tags.

## Unreleased (2026-12-26)

- Added malformed-timestamp validation, `RemainingSeconds`, and clock-rollback (`> 60 s`) expiration in `src/Schedule.ahk`.
- Added `EvaluateTargetSafety(...)` and `FormatScheduleStatus(...)` (`[Dry run]` / `[Live key]` prefixes) and wired live mode-change announcements in `src/PulseClick.ahk` while keeping automation strictly restricted to the bundled local test window with zero third-party targets or persistent input logs.
- Expanded `tests/Schedule.Tests.ahk` from 11 to 26 assertions and updated `docs/VALIDATION.md` and `docs/AI-HANDOFF.md`.

## 2026-11-29 (Arizona local date)

- [PR #3](https://github.com/test3457890/PulseSuite/pull/3): Added six real Windows application screenshots, screenshot capture script and workflow, README gallery and validation notes. Windows screenshot and validation jobs succeeded.
- [PR #2](https://github.com/test3457890/PulseSuite/pull/2): Added the limited PulseClick source preview, one-shot scheduler, regression tests, CI workflow and run instructions. The source excludes the historical gaming and broader external-target modules.
- [PR #1](https://github.com/test3457890/PulseSuite/pull/1): Replaced the placeholder README and added security/publication requirements. The repository was subsequently renamed from Auto-Clicker to PulseSuite.

## Unreleased documentation

- Expanded user, architecture, developer, troubleshooting, privacy, contribution, release and roadmap documentation.
- Recorded screenshot provenance and remaining manual acceptance gates.

No compiled installer, public license grant or real-key delivery certification is implied by these entries.
