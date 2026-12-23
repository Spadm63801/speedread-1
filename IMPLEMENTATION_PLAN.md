# SpeedRead Trainer — Implementation Plan

## 1. Goal
**SpeedRead Trainer** is an offline-first Flutter application (Android & Web) designed to help users **train reading speed with comprehension quizzes**. Its signature experience is a **modern moving focus window** gliding smoothly across full-text passages with **premium animations** (smooth highlight band, background dimming, auto-scroll, micro-interactions, animated score rings, and fluid page transitions), paired with an optional RSVP mode. After reading, users take a multiple-choice comprehension quiz to measure **Effective WPM** (`raw WPM × comprehension accuracy`) and track progress over time.

- **Working folder**: `Source-Code/`
- **Project / Package ID**: `speedread_trainer` / `com.example.speedread_trainer`
- **Target Git Remote**: `https://github.com/Spadm63801/speedread-1.git` (default branch: `main`)
- **Authentication**: None required (fully offline-first)

---

## 2. Screens & Navigation

### Bottom Navigation (`NavigationBar` — 4 items)
1. **Home** (`home_screen.dart`) — Dashboard with quick stats, daily goal ring, streak, recent sessions, and quick-start training cards.
2. **Library** (`library_screen.dart`) — Curated built-in passages filtered by difficulty/topic, search bar, and button to add custom passages.
3. **Progress** (`progress_screen.dart`) — WPM & comprehension accuracy trend charts, personal bests, and chronological session history.
4. **Settings** (`settings_screen.dart`) — Theme mode (light/dark/system), default WPM, RSVP chunk size (1–3 words), reader font size, daily session goal, and data reset.

### Secondary (Pushed) Screens
- **Add Passage** (`add_passage_screen.dart`) — Form to create/delete custom reading passages (with optional quiz questions or auto-tracked free-read mode).
- **Reader** (`reader_screen.dart`) — Speed reader supporting RSVP mode (ORP focal-letter highlight) and Paced Full-Text mode, live WPM slider (100–900), play/pause/restart, elapsed timer, and progress bar.
- **Quiz** (`quiz_screen.dart`) — Step-by-step multiple-choice comprehension quiz tied to the passage just read.
- **Results** (`results_screen.dart`) — Displays raw WPM, comprehension score %, **Effective WPM**, answer-by-answer review, retry, and save confirmation.

---

## 3. Data Model & Offline Persistence

All data is stored locally using `shared_preferences` (JSON serialization), which works identically on Android and Chrome/Web with zero native DB setup.

- **`Passage`**: `id`, `title`, `category`, `difficulty` (`easy` | `medium` | `hard`), `body`, `wordCount`, `questions` (`List<QuizQuestion>`), `isCustom`
- **`QuizQuestion`**: `id`, `prompt`, `options` (`List<String>`), `correctIndex`, `explanation`
- **`ReadingSession`**: `id`, `passageId`, `passageTitle`, `timestamp`, `mode` (`rsvp` | `paced`), `wpm`, `durationSeconds`, `correctCount`, `totalQuestions`, `accuracy` (`double`), `effectiveWpm` (`int`)
- **`AppSettings`**: `themeMode` (`system` | `light` | `dark`), `defaultWpm` (default `300`), `chunkSize` (`1`–`3`, default `1`), `fontSize` (`16`–`32`, default `24`), `dailyGoalMinutes` (default `15`)

Storage service (`lib/data/storage_service.dart`) loads/saves settings, session history, and custom passages under versioned keys (`sr_settings_v1`, `sr_sessions_v1`, `sr_custom_passages_v1`).

---

## 4. Theme & Folder Structure

### Theme (`Material 3`, Light + Dark)
- Seed color: Deep Indigo / Slate Blue (`#3F51B5`) with crisp high-contrast surfaces and clear reading typography.
- Dedicated dark theme surface hierarchy for comfortable evening reading.
- ORP (Optimal Recognition Point) focal letter highlighted in an accent coral/amber for instant eye anchoring in RSVP mode.

### `Source-Code/lib/` Structure
```text
lib/
  main.dart
  app.dart
  theme/
    app_theme.dart
  models/
    passage.dart
    quiz_question.dart
    reading_session.dart
    app_settings.dart
  data/
    seed_passages.dart
    storage_service.dart
  state/
    app_state.dart
  screens/
    shell_screen.dart
    home_screen.dart
    library_screen.dart
    reader_screen.dart
    quiz_screen.dart
    results_screen.dart
    progress_screen.dart
    settings_screen.dart
    add_passage_screen.dart
  widgets/
    stat_card.dart
    wpm_slider.dart
    focus_window_reader.dart
    rsvp_display.dart
    trend_chart.dart
```

---

## 5. Milestones (M1 – M6)

| Milestone | Scope / Deliverable | Screenshot | Verification |
|---|---|---|---|
| **M1** | App shell, Material 3 light & dark themes, `NavigationBar` with 4 tabs (Home, Library, Progress, Settings) | `assets/screenshots/01-home-shell.png` | `flutter analyze`, `flutter test` |
| **M2** | Models, `StorageService` (`shared_preferences`), 8+ seeded passages with quizzes, `LibraryScreen` (search & difficulty filter), `AddPassageScreen` | `assets/screenshots/02-library.png` | `flutter analyze`, `flutter test` |
| **M3** | `ReaderScreen` with RSVP (ORP focal highlight, 1–3 word chunks) & Paced Full-Text mode, live WPM slider, play/pause/restart, timer & progress bar | `assets/screenshots/03-reader.png` | `flutter analyze`, `flutter test` |
| **M4** | `QuizScreen` (MCQ comprehension flow) & `ResultsScreen` (raw WPM, accuracy %, effective WPM, answer review, persists `ReadingSession`) | `assets/screenshots/04-quiz-results.png` | `flutter analyze`, `flutter test` |
| **M5** | Live `HomeScreen` dashboard (avg/best WPM, daily goal ring, streak, recent sessions, quick start) & `ProgressScreen` (`CustomPainter` trend charts + history list) | `assets/screenshots/05-progress.png` | `flutter analyze`, `flutter test` |
| **M6** | `SettingsScreen` (theme toggle, default WPM, chunk size, font size, daily goal, clear history), dark mode polish, comprehensive unit & widget tests | `assets/screenshots/06-settings-dark.png` | `flutter analyze`, `flutter test` |

---

## 6. Commit & Screenshot Cadence

Following the 2-commit checkpoint workflow (primary commit + `docs(changelog): record progression for <hash>`):
- Step 2 (`IMPLEMENTATION_PLAN.md`): 2 commits
- Step 3 (file skeleton + first push): 2 commits
- Milestones M1–M6 (6 × 2 commits + 6 screenshots): 12 commits
- Step 5 (release artifacts check & final report): 2 commits
- **Projected total**: 18–20 commits (note: since Step 1 had no changes to commit, we will split any substantial milestone naturally if it improves reviewability — never padding with empty commits).

---

## 7. Verification Strategy
- At **every** milestone:
  - `flutter analyze` → **0 errors**
  - `flutter test` → **all tests pass** (unit tests for WPM/effective-WPM/streak/serialization logic + widget smoke tests for screens and navigation)
- Real Chrome screenshot captured via PowerShell after verifying the running web app on `http://localhost:8080`.
- Step 5 final verification: `flutter build apk --release` and `flutter build appbundle --release`, copied to `apk/speedread_trainer-1.0.0.apk` and `apk/speedread_trainer-1.0.0.aab` (not committed).

---

## 8. Risks & Open Questions
1. **Git remote & branch**: `origin` currently points to `https://github.com/SOCS-Elite-WR-2027/Common-Template.git` on branch `main`. We will update `origin` to `https://github.com/Spadm63801/speedread-1.git` in Step 3 before pushing (confirming with you first).
2. **Python unavailable**: `python.exe` is only a Windows Store alias on this machine, so `update_changelog.py` cannot be invoked directly. We will prepend `CHANGELOG.md` entries in the exact same format directly during each commit checkpoint.
3. **Sandbox & Flutter CLI**: Running `flutter --version` inside the sandbox hung earlier; `flutter` commands may need to run outside the sandbox when executing `create`, `analyze`, `test`, `run`, and `build`.
4. **Keylogger check**: Will be verified in Step 5 via `setup\keylogger\Windows\check.ps1`; if not built, we will report that honestly without fabricating logs.
5. **Custom passages quiz**: Custom passages created by the user can be read in speed-reading mode immediately (free-read tracks WPM without requiring mandatory quiz authoring).
