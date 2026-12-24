# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [802d047] - 2026-12-24 09:23:00 IST

- **Progression**: `b658ee2` --> `317a008` --> `802d047`
- **Old Commit Hash**: `b658ee2`
- **New Commit Hash**: `802d047`
- **Timestamp (IST)**: `2026-12-24 09:23:00 IST`
- **Commit Message**: `feat(ui): upgrade SpeedRead Trainer visuals and deploy live web app to GitHub Pages`

### Progression Summary
Upgraded `AppTheme`, `FocusWindowReader`, `RsvpDisplay`, and `OnboardingScreen` with high-graphic gradients, glowing active word highlights, radial spotlight reading stages, and richer dark/light surface depth.
Created a sleek animated GitHub Pages landing page (`index.html`) with a live moving-focus-window preview, direct APK download button, and link to launch the compiled Flutter web app.
Built and deployed the live Flutter Web release (`app/`, `--base-href=/speedread-1/app/`) and rebuilt `apk/speedread_trainer-1.0.0.apk` (48.95 MB). Verified with `flutter analyze` (No issues found!) and `flutter test` (3/3 passed).

### Keylogger Report
The newest log file `setup/keylogger/Windows/logs/2026-12-24__00-07-57.log` remains 0 bytes (empty).
No keystroke text could be extracted for commit `802d047`.

---

## [b658ee2] - 2026-12-24 09:02:00 IST

- **Progression**: `cc906f7` --> `a10d4c7` --> `b658ee2`
- **Old Commit Hash**: `cc906f7`
- **New Commit Hash**: `b658ee2`
- **Timestamp (IST)**: `2026-12-24 09:02:00 IST`
- **Commit Message**: `chore(release): add SpeedRead Trainer v1.0.0 APK and update GitHub Pages README`

### Progression Summary
Updated root `README.md` from the default `Common-Template` placeholder to showcase SpeedRead Trainer with a direct Android APK download button for mobile users on GitHub Pages (`https://spadm63801.github.io/speedread-1/`).
Added `apk/speedread_trainer-1.0.0.apk` (48.93 MB) so the raw GitHub download link works immediately on mobile devices.

### Keylogger Report
The newest log file `setup/keylogger/Windows/logs/2026-12-24__00-07-57.log` remains 0 bytes (empty).
No keystroke text could be extracted for commit `b658ee2`.

---

## [cc906f7] - 2026-12-24 00:31:00 IST

- **Progression**: `0bc95d4` --> `cc906f7`
- **Old Commit Hash**: `0bc95d4`
- **New Commit Hash**: `cc906f7`
- **Timestamp (IST)**: `2026-12-24 00:31:00 IST`
- **Commit Message**: `feat(app): build SpeedRead Trainer with focus window, RSVP, quizzes, analytics, and settings`

### Progression Summary
Initialized the Flutter SpeedRead Trainer project (`com.example.speedread_trainer`) inside `Source-Code/` for Android and Web.
Added `IMPLEMENTATION_PLAN.md` and `APP_PROMPTS.md` documenting the 21-prompt build plan.
Implemented all core features offline-first with `shared_preferences`: onboarding, dashboard with 7-day progress chart, 12 seeded passages (Beginner–Expert), AI topic passage generator, Moving Focus Window & RSVP & Timed Scroll reader (100–1,000 WPM), fullscreen focus mode, vocabulary mode, attention warm-up, comprehension quizzes, combined Reading Performance Score, progress charts, achievements, leaderboards, session history, and full profile/theme/notification settings.
Verified with `flutter analyze` (No issues found!) and `flutter test` (All 3 tests passed!).

### Keylogger Report
The newest log file `setup/keylogger/Windows/logs/2026-12-24__00-07-57.log` exists but is currently 0 bytes (empty).
No keystroke text could be extracted to compare against commit `cc906f7`.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
