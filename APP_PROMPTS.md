# SpeedRead Trainer — 21 Separate Build Prompts

Copy and send these prompts **one by one** to build **SpeedRead Trainer** inside `Source-Code/`. Each prompt is scoped to be one focused, buildable, commit-ready increment.

---

### Prompt 1 — Core Vision & Moving Focus Window (Your Prompt)
> Create a modern reading speed trainer (`SpeedRead Trainer`) in `Source-Code/` where users read text under a moving focus window. Use premium animations (smooth animated focus band, fluid transitions, tactile micro-interactions, and crisp typography).

### Prompt 2 — Initialize Flutter Project & Clean Architecture
> In `Source-Code/`, initialize the Flutter project (`speedread_trainer`, org `com.example`, platforms `android,web`) if it isn't created yet. Set up the folder skeleton under `lib/` (`theme/`, `models/`, `data/`, `state/`, `screens/`, `widgets/`), add `shared_preferences` to `pubspec.yaml`, and confirm `flutter analyze` passes with zero errors.

### Prompt 3 — Material 3 Light & Dark Design System
> Build `lib/theme/app_theme.dart` with a modern Material 3 light and dark theme, refined indigo/amber accent palette, generous spacing tokens, rounded card shapes, and clean high-contrast reading typography optimized for long sessions.

### Prompt 4 — Animated App Shell & Bottom Navigation
> Build `lib/screens/shell_screen.dart` with a Material 3 `NavigationBar` for **Home**, **Library**, **Progress**, and **Settings**. Use smooth animated tab transitions (`AnimatedSwitcher` / fade+slide) and wire it from `lib/app.dart` and `lib/main.dart`.

### Prompt 5 — Data Models & JSON Serialization
> Create immutable models in `lib/models/`: `Passage`, `QuizQuestion`, `ReadingSession`, and `AppSettings` with `toJson`, `fromJson`, and `copyWith` methods. Include computed helpers for word count, reading accuracy %, and **Effective WPM** (`raw WPM × accuracy`).

### Prompt 6 — Offline Local Storage Service
> Implement `lib/data/storage_service.dart` using `shared_preferences` to load and persist settings, reading session history, and custom user passages under versioned keys (`sr_settings_v1`, `sr_sessions_v1`, `sr_custom_passages_v1`). Make sure it works offline on both Android and Web.

### Prompt 7 — Seeded Curated Passage Library & Quizzes
> Create `lib/data/seed_passages.dart` with 8+ engaging built-in reading passages across **Easy**, **Medium**, and **Hard** difficulties (science, technology, history, psychology, productivity). Give each passage 3–4 well-written multiple-choice comprehension questions with explanations.

### Prompt 8 — Central App State Controller
> Implement `lib/state/app_state.dart` (`ChangeNotifier`) that coordinates settings, passages (built-in + custom), reading sessions, daily goal progress, streak calculation, personal best WPM, and average comprehension accuracy. Wire it into the app root so screens react immediately to updates.

### Prompt 9 — Library Screen with Search, Filters & Motion
> Build `lib/screens/library_screen.dart` featuring a live search bar, animated difficulty filter chips (`All`, `Easy`, `Medium`, `Hard`), staggered card entrance animations, word count & estimated reading time badges, and tap-to-read navigation with smooth page transitions.

### Prompt 10 — Custom Passage Creator
> Build `lib/screens/add_passage_screen.dart` so users can paste or type their own text, choose a title, category, and difficulty, see a live word count and estimated read time, and save or delete custom passages persisted offline in `StorageService`.

### Prompt 11 — Moving Focus Window Engine (Core Reading Widget)
> Build `lib/widgets/focus_window_reader.dart` — the signature reading experience. Display the full passage with a **smoothly gliding focus window** that highlights the active word or chunk (1–3 words), dims surrounding text smoothly for zero distraction, auto-scrolls smoothly as the window moves down the page, and supports subtle glow/blur border styling in both light and dark modes.

### Prompt 12 — RSVP Rapid-Flash Mode Widget
> Build `lib/widgets/rsvp_display.dart` as a secondary reading mode displaying 1–3 word chunks centered in a sleek animated frame with an accented **ORP (Optimal Recognition Point)** focal letter highlight and ultra-smooth cross-fade/scale cadence transitions.

### Prompt 13 — Speed Reader Screen & Live Controls
> Build `lib/screens/reader_screen.dart` combining the **Moving Focus Window** mode and **RSVP** mode with a smooth segmented toggle. Include a live WPM slider (`100–900 WPM`), play/pause button with animated icon morphing, restart, skip backward/forward, live elapsed timer, smooth animated progress bar, and a "Finish & Take Quiz" action.

### Prompt 14 — Interactive Comprehension Quiz Screen
> Build `lib/screens/quiz_screen.dart` with animated question-to-question slide transitions, a sleek progress bar, selectable answer cards with tactile ripple/scale feedback, instant or end-of-quiz answer evaluation, and optional skip for custom free-read passages.

### Prompt 15 — Animated Results & Effective WPM Screen
> Build `lib/screens/results_screen.dart` showcasing animated count-up metrics for **Raw WPM**, **Comprehension %**, and **Effective WPM**, an animated score ring, an expandable answer-by-answer review with explanations, retry button, and automatic persistence of the `ReadingSession`.

### Prompt 16 — Dashboard Home Screen
> Build `lib/screens/home_screen.dart` with a greeting header, animated **Daily Goal Progress Ring**, current reading streak badge, personal best / average WPM stat cards (`lib/widgets/stat_card.dart`), a **Continue Reading / Quick Start** hero card, and recent sessions preview.

### Prompt 17 — Progress Analytics & Custom Trend Charts
> Build `lib/widgets/trend_chart.dart` (pure Flutter `CustomPainter` with smooth animated line drawing and interactive point highlights) and `lib/screens/progress_screen.dart` showing WPM and comprehension accuracy trends over time, personal best cards, and a filterable session history list.

### Prompt 18 — Settings Screen & Reader Personalization
> Build `lib/screens/settings_screen.dart` allowing users to change **Theme Mode** (`System`, `Light`, `Dark`), **Default WPM**, **Focus Window / Chunk Size** (1–3 words), **Reader Font Size**, **Focus Dimming Intensity**, **Daily Goal (minutes)**, and a confirmation dialog to clear history or custom passages.

### Prompt 19 — Premium Animation & Polish Pass
> Audit all screens and add cohesive premium motion: smooth Hero transitions between library cards and reader, animated empty states, subtle haptic feedback (`HapticFeedback.selectionClick`) on key interactions, gentle curve consistency (`Curves.easeOutCubic` / `easeInOutCubic`), and responsive layout spacing for both mobile and web viewports.

### Prompt 20 — Comprehensive Unit & Widget Tests
> Write unit tests (serialization, WPM & Effective WPM math, streak calculation, daily goal calculation) and widget tests (tab navigation, library filtering, focus window playback controls, quiz scoring & results screen, theme switching). Run `flutter analyze` and `flutter test` until everything passes cleanly with zero errors.

### Prompt 21 — Chrome Screenshots, Release Builds & Final Audit
> Verify the app on Chrome (`flutter run -d chrome --web-port=8080`), capture clean screenshots into `assets/screenshots/`, then run `flutter analyze`, `flutter test`, `flutter build apk --release`, and `flutter build appbundle --release`. Copy the artifacts to `apk/speedread_trainer-1.0.0.apk` and `apk/speedread_trainer-1.0.0.aab`, report their sizes (do not commit the large binaries), and summarize the completed project.
