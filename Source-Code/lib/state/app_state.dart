import 'dart:math';

import 'package:flutter/foundation.dart';

import '../data/ai_passage_generator.dart';
import '../data/seed_passages.dart';
import '../data/storage_service.dart';
import '../models/models.dart';

class AppState extends ChangeNotifier {
  AppState({StorageService? storage}) : _storage = storage ?? StorageService();

  final StorageService _storage;

  AppSettings _settings = const AppSettings();
  List<ReadingSession> _sessions = [];
  List<Passage> _customPassages = [];
  bool _isLoaded = false;

  AppSettings get settings => _settings;
  List<ReadingSession> get sessions => List.unmodifiable(_sessions);
  List<Passage> get customPassages => List.unmodifiable(_customPassages);
  bool get isLoaded => _isLoaded;

  List<Passage> get allPassages => [..._customPassages, ...kSeedPassages];

  Future<void> init() async {
    _settings = await _storage.loadSettings();
    _sessions = await _storage.loadSessions();
    _customPassages = await _storage.loadCustomPassages();
    _isLoaded = true;
    notifyListeners();
  }

  // --- Settings & Onboarding ---
  Future<void> updateSettings(AppSettings updated) async {
    _settings = updated;
    notifyListeners();
    await _storage.saveSettings(updated);
  }

  Future<void> completeOnboarding() async {
    await updateSettings(_settings.copyWith(hasCompletedOnboarding: true));
  }

  Future<void> recordWarmUpCompleted() async {
    await updateSettings(
      _settings.copyWith(warmUpsCompleted: _settings.warmUpsCompleted + 1),
    );
  }

  Future<void> recordVocabReviewed(int count) async {
    await updateSettings(
      _settings.copyWith(vocabWordsLearned: _settings.vocabWordsLearned + count),
    );
  }

  // --- Passages ---
  Future<void> addCustomPassage(Passage passage) async {
    _customPassages = [passage, ..._customPassages];
    notifyListeners();
    await _storage.saveCustomPassages(_customPassages);
  }

  Future<void> deleteCustomPassage(String id) async {
    _customPassages = _customPassages.where((p) => p.id != id).toList();
    notifyListeners();
    await _storage.saveCustomPassages(_customPassages);
  }

  Future<Passage> generateAiPassage({
    required String topic,
    required Difficulty difficulty,
  }) async {
    final passage =
        AiPassageGenerator.generate(topic: topic, difficulty: difficulty);
    await addCustomPassage(passage);
    return passage;
  }

  // --- Sessions ---
  Future<List<Achievement>> addSession(ReadingSession session) async {
    final beforeIds = unlockedAchievements.map((a) => a.id).toSet();
    _sessions = [session, ..._sessions]
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
    notifyListeners();
    await _storage.saveSessions(_sessions);
    return unlockedAchievements
        .where((a) => !beforeIds.contains(a.id))
        .toList();
  }

  Future<void> clearHistory() async {
    _sessions = [];
    notifyListeners();
    await _storage.clearHistory();
  }

  Future<void> resetAll() async {
    _settings = const AppSettings();
    _sessions = [];
    _customPassages = [];
    notifyListeners();
    await _storage.clearAll();
  }

  // --- Derived Metrics ---
  List<ReadingSession> get todaySessions {
    final now = DateTime.now();
    return _sessions.where((s) => _isSameDay(s.timestamp, now)).toList();
  }

  int get todayWpm {
    final list = todaySessions;
    if (list.isEmpty) return averageWpm;
    final total = list.fold<int>(0, (sum, s) => sum + s.wpm);
    return (total / list.length).round();
  }

  int get averageWpm {
    if (_sessions.isEmpty) return 0;
    final total = _sessions.fold<int>(0, (sum, s) => sum + s.wpm);
    return (total / _sessions.length).round();
  }

  int get bestWpm {
    if (_sessions.isEmpty) return 0;
    return _sessions.map((s) => s.wpm).reduce(max);
  }

  double get averageAccuracy {
    if (_sessions.isEmpty) return 0.0;
    final total =
        _sessions.fold<double>(0.0, (sum, s) => sum + s.accuracyPercent);
    return total / _sessions.length;
  }

  double get averagePerformanceScore {
    if (_sessions.isEmpty) return 0.0;
    final total =
        _sessions.fold<int>(0, (sum, s) => sum + s.performanceScore);
    return total / _sessions.length;
  }

  int get completedSessionsCount => _sessions.length;

  int get totalMinutesRead {
    final sec = _sessions.fold<int>(0, (sum, s) => sum + s.durationSeconds);
    return (sec / 60).ceil();
  }

  String get readingLevel {
    final score = averageWpm;
    if (score >= 600) return 'Master Reader';
    if (score >= 450) return 'Expert';
    if (score >= 320) return 'Advanced';
    if (score >= 220) return 'Intermediate';
    return 'Beginner';
  }

  int get currentStreak {
    if (_sessions.isEmpty) return 0;
    final uniqueDays = _sessions
        .map((s) => DateTime(s.timestamp.year, s.timestamp.month, s.timestamp.day))
        .toSet()
        .toList()
      ..sort((a, b) => b.compareTo(a));

    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final yesterdayDate = todayDate.subtract(const Duration(days: 1));

    if (uniqueDays.first != todayDate && uniqueDays.first != yesterdayDate) {
      return 0;
    }

    var streak = 1;
    for (var i = 0; i < uniqueDays.length - 1; i++) {
      final diff = uniqueDays[i].difference(uniqueDays[i + 1]).inDays;
      if (diff == 1) {
        streak++;
      } else {
        break;
      }
    }
    return streak;
  }

  /// Last 7 days average WPM (index 0 = 6 days ago, index 6 = today)
  List<double> get sevenDayWpm {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return List.generate(7, (index) {
      final day = today.subtract(Duration(days: 6 - index));
      final matches = _sessions.where((s) => _isSameDay(s.timestamp, day));
      if (matches.isEmpty) return 0.0;
      final sum = matches.fold<int>(0, (acc, s) => acc + s.wpm);
      return sum / matches.length;
    });
  }

  List<double> get sevenDayAccuracy {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return List.generate(7, (index) {
      final day = today.subtract(Duration(days: 6 - index));
      final matches = _sessions.where((s) => _isSameDay(s.timestamp, day));
      if (matches.isEmpty) return 0.0;
      final sum =
          matches.fold<double>(0.0, (acc, s) => acc + s.accuracyPercent);
      return sum / matches.length;
    });
  }

  List<int> get sevenDayCounts {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return List.generate(7, (index) {
      final day = today.subtract(Duration(days: 6 - index));
      return _sessions.where((s) => _isSameDay(s.timestamp, day)).length;
    });
  }

  // --- Daily Challenge ---
  Passage get dailyChallengePassage {
    final dayOfYear = DateTime.now()
        .difference(DateTime(DateTime.now().year, 1, 1))
        .inDays;
    final idx = dayOfYear % kSeedPassages.length;
    return kSeedPassages[idx];
  }

  int get dailyChallengeTargetWpm {
    final base = max(280, averageWpm > 0 ? averageWpm + 30 : 300);
    return ((base / 10).round() * 10).clamp(250, 750);
  }

  bool get dailyChallengeCompletedToday {
    final now = DateTime.now();
    final targetId = dailyChallengePassage.id;
    return _sessions.any(
      (s) =>
          _isSameDay(s.timestamp, now) &&
          (s.isDailyChallenge || s.passageId == targetId),
    );
  }

  // --- Achievements ---
  List<Achievement> get allAchievements {
    final hasFirstQuiz = _sessions.any((s) => s.totalQuestions > 0);
    final has300Wpm = _sessions.any((s) => s.wpm >= 300);
    final has500Wpm = _sessions.any((s) => s.wpm >= 500);
    final has7DayStreak = currentStreak >= 7;
    final has90Comp = _sessions.any(
      (s) => s.totalQuestions > 0 && s.accuracyPercent >= 90.0,
    );
    final has5Sessions = _sessions.length >= 5;
    final hasWarmUp = _settings.warmUpsCompleted >= 1;
    final hasVocab = _settings.vocabWordsLearned >= 5;

    return [
      Achievement(
        id: 'first_quiz',
        title: 'First Quiz',
        description: 'Complete your first comprehension quiz.',
        icon: '🎯',
        isUnlocked: hasFirstQuiz,
        progress: hasFirstQuiz ? 1.0 : 0.0,
      ),
      Achievement(
        id: 'wpm_300',
        title: '300 WPM Club',
        description: 'Finish a reading session at 300 WPM or faster.',
        icon: '⚡',
        isUnlocked: has300Wpm,
        progress: (bestWpm / 300.0).clamp(0.0, 1.0),
      ),
      Achievement(
        id: 'wpm_500',
        title: 'Velocity Master',
        description: 'Reach 500 WPM in any speed-reading mode.',
        icon: '🚀',
        isUnlocked: has500Wpm,
        progress: (bestWpm / 500.0).clamp(0.0, 1.0),
      ),
      Achievement(
        id: 'streak_7',
        title: '7-Day Streak',
        description: 'Train your reading speed 7 days in a row.',
        icon: '🔥',
        isUnlocked: has7DayStreak,
        progress: (currentStreak / 7.0).clamp(0.0, 1.0),
      ),
      Achievement(
        id: 'comp_90',
        title: 'Sharp Mind',
        description: 'Score 90% or higher comprehension on a quiz.',
        icon: '🧠',
        isUnlocked: has90Comp,
        progress: has90Comp
            ? 1.0
            : (_sessions.isEmpty
                ? 0.0
                : (_sessions.map((s) => s.accuracyPercent).reduce(max) / 90.0)
                    .clamp(0.0, 1.0)),
      ),
      Achievement(
        id: 'five_sessions',
        title: 'Consistent Reader',
        description: 'Complete 5 full reading sessions.',
        icon: '📚',
        isUnlocked: has5Sessions,
        progress: (_sessions.length / 5.0).clamp(0.0, 1.0),
      ),
      Achievement(
        id: 'warmup_pro',
        title: 'Focus Sprinter',
        description: 'Complete a fast word-recognition warm-up.',
        icon: '👁️',
        isUnlocked: hasWarmUp,
        progress: hasWarmUp ? 1.0 : 0.0,
      ),
      Achievement(
        id: 'vocab_explorer',
        title: 'Word Collector',
        description: 'Review 5 vocabulary definitions after reading.',
        icon: '✨',
        isUnlocked: hasVocab,
        progress: (_settings.vocabWordsLearned / 5.0).clamp(0.0, 1.0),
      ),
    ];
  }

  List<Achievement> get unlockedAchievements =>
      allAchievements.where((a) => a.isUnlocked).toList();

  // --- Leaderboard ---
  List<LeaderboardEntry> leaderboardForPeriod(String period) {
    final userWpm = period == 'daily'
        ? (todayWpm > 0 ? todayWpm : 220)
        : (period == 'weekly' ? averageWpm : bestWpm);
    final userAcc = averageAccuracy.round().clamp(0, 100);
    final userScore = averagePerformanceScore.round();

    final base = switch (period) {
      'daily' => const [
          LeaderboardEntry(
              name: 'Ananya K.', avatar: '🦊', wpm: 540, accuracy: 95, score: 92),
          LeaderboardEntry(
              name: 'Marcus T.', avatar: '🐼', wpm: 485, accuracy: 90, score: 86),
          LeaderboardEntry(
              name: 'Elena R.', avatar: '🦉', wpm: 420, accuracy: 92, score: 83),
          LeaderboardEntry(
              name: 'Dev P.', avatar: '🐯', wpm: 360, accuracy: 88, score: 77),
          LeaderboardEntry(
              name: 'Maya L.', avatar: '🐬', wpm: 310, accuracy: 94, score: 75),
        ],
      'weekly' => const [
          LeaderboardEntry(
              name: 'Soren B.', avatar: '🦅', wpm: 590, accuracy: 94, score: 94),
          LeaderboardEntry(
              name: 'Ananya K.', avatar: '🦊', wpm: 525, accuracy: 93, score: 90),
          LeaderboardEntry(
              name: 'Priya S.', avatar: '🦋', wpm: 470, accuracy: 91, score: 85),
          LeaderboardEntry(
              name: 'Liam O.', avatar: '🐺', wpm: 410, accuracy: 89, score: 80),
          LeaderboardEntry(
              name: 'Hana M.', avatar: '🐱', wpm: 355, accuracy: 95, score: 78),
        ],
      _ => const [
          LeaderboardEntry(
              name: 'Soren B.', avatar: '🦅', wpm: 720, accuracy: 96, score: 97),
          LeaderboardEntry(
              name: 'Nadia V.', avatar: '🦁', wpm: 680, accuracy: 95, score: 95),
          LeaderboardEntry(
              name: 'Kenji W.', avatar: '🐉', wpm: 640, accuracy: 93, score: 92),
          LeaderboardEntry(
              name: 'Ananya K.', avatar: '🦊', wpm: 580, accuracy: 94, score: 90),
          LeaderboardEntry(
              name: 'Marcus T.', avatar: '🐼', wpm: 515, accuracy: 90, score: 86),
        ],
    };

    final userEntry = LeaderboardEntry(
      name: '${_settings.displayName} (You)',
      avatar: _settings.avatarEmoji,
      wpm: userWpm,
      accuracy: userAcc,
      score: userScore,
      isCurrentUser: true,
    );

    final merged = [...base, userEntry]
      ..sort((a, b) => b.score.compareTo(a.score));
    return merged;
  }

  static bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
