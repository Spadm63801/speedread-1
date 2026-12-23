import 'dart:math';

enum Difficulty {
  beginner('Beginner'),
  intermediate('Intermediate'),
  advanced('Advanced'),
  expert('Expert');

  const Difficulty(this.label);
  final String label;

  static Difficulty fromString(String? value) {
    return Difficulty.values.firstWhere(
      (d) => d.name == value,
      orElse: () => Difficulty.beginner,
    );
  }
}

enum ReadingMode {
  focusWindow('Focus Window'),
  rsvp('RSVP'),
  timedParagraph('Timed Scroll');

  const ReadingMode(this.label);
  final String label;

  static ReadingMode fromString(String? value) {
    return ReadingMode.values.firstWhere(
      (m) => m.name == value,
      orElse: () => ReadingMode.focusWindow,
    );
  }
}

enum AppThemePreference {
  system('System'),
  light('Light'),
  dark('Dark');

  const AppThemePreference(this.label);
  final String label;

  static AppThemePreference fromString(String? value) {
    return AppThemePreference.values.firstWhere(
      (t) => t.name == value,
      orElse: () => AppThemePreference.system,
    );
  }
}

class VocabWord {
  const VocabWord({
    required this.word,
    required this.definition,
    required this.partOfSpeech,
  });

  final String word;
  final String definition;
  final String partOfSpeech;

  Map<String, dynamic> toJson() => {
        'word': word,
        'definition': definition,
        'partOfSpeech': partOfSpeech,
      };

  factory VocabWord.fromJson(Map<String, dynamic> json) => VocabWord(
        word: json['word'] as String? ?? '',
        definition: json['definition'] as String? ?? '',
        partOfSpeech: json['partOfSpeech'] as String? ?? 'noun',
      );
}

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  Map<String, dynamic> toJson() => {
        'id': id,
        'prompt': prompt,
        'options': options,
        'correctIndex': correctIndex,
        'explanation': explanation,
      };

  factory QuizQuestion.fromJson(Map<String, dynamic> json) => QuizQuestion(
        id: json['id'] as String? ?? '',
        prompt: json['prompt'] as String? ?? '',
        options: (json['options'] as List<dynamic>? ?? [])
            .map((e) => e.toString())
            .toList(),
        correctIndex: json['correctIndex'] as int? ?? 0,
        explanation: json['explanation'] as String? ?? '',
      );
}

class Passage {
  const Passage({
    required this.id,
    required this.title,
    required this.category,
    required this.difficulty,
    required this.body,
    required this.questions,
    this.vocabulary = const [],
    this.isCustom = false,
    this.isAiGenerated = false,
  });

  final String id;
  final String title;
  final String category;
  final Difficulty difficulty;
  final String body;
  final List<QuizQuestion> questions;
  final List<VocabWord> vocabulary;
  final bool isCustom;
  final bool isAiGenerated;

  List<String> get words => body
      .trim()
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .toList();

  int get wordCount => words.length;

  int estimatedSecondsAt(int wpm) {
    if (wpm <= 0) return 60;
    return max(10, ((wordCount / wpm) * 60).round());
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'difficulty': difficulty.name,
        'body': body,
        'questions': questions.map((q) => q.toJson()).toList(),
        'vocabulary': vocabulary.map((v) => v.toJson()).toList(),
        'isCustom': isCustom,
        'isAiGenerated': isAiGenerated,
      };

  factory Passage.fromJson(Map<String, dynamic> json) => Passage(
        id: json['id'] as String? ?? '',
        title: json['title'] as String? ?? 'Untitled',
        category: json['category'] as String? ?? 'General',
        difficulty: Difficulty.fromString(json['difficulty'] as String?),
        body: json['body'] as String? ?? '',
        questions: (json['questions'] as List<dynamic>? ?? [])
            .map((e) => QuizQuestion.fromJson(e as Map<String, dynamic>))
            .toList(),
        vocabulary: (json['vocabulary'] as List<dynamic>? ?? [])
            .map((e) => VocabWord.fromJson(e as Map<String, dynamic>))
            .toList(),
        isCustom: json['isCustom'] as bool? ?? false,
        isAiGenerated: json['isAiGenerated'] as bool? ?? false,
      );
}

class ReadingSession {
  const ReadingSession({
    required this.id,
    required this.passageId,
    required this.passageTitle,
    required this.difficulty,
    required this.timestamp,
    required this.mode,
    required this.wpm,
    required this.durationSeconds,
    required this.wordCount,
    required this.correctCount,
    required this.totalQuestions,
    this.isDailyChallenge = false,
  });

  final String id;
  final String passageId;
  final String passageTitle;
  final Difficulty difficulty;
  final DateTime timestamp;
  final ReadingMode mode;
  final int wpm;
  final int durationSeconds;
  final int wordCount;
  final int correctCount;
  final int totalQuestions;
  final bool isDailyChallenge;

  double get accuracyPercent {
    if (totalQuestions <= 0) return 100.0;
    return (correctCount / totalQuestions) * 100.0;
  }

  int get comprehensionScore => accuracyPercent.round();

  int get effectiveWpm => (wpm * (accuracyPercent / 100.0)).round();

  /// Combined Reading Performance Score (0 - 100) using:
  /// - WPM (normalized against 600 WPM target, 30%)
  /// - Accuracy (30%)
  /// - Completion time efficiency (15%)
  /// - Comprehension score (25%)
  int get performanceScore => calculatePerformanceScore(
        wpm: wpm,
        accuracyPercent: accuracyPercent,
        durationSeconds: durationSeconds,
        wordCount: wordCount,
        comprehensionScore: comprehensionScore,
      );

  static int calculatePerformanceScore({
    required int wpm,
    required double accuracyPercent,
    required int durationSeconds,
    required int wordCount,
    required int comprehensionScore,
  }) {
    final wpmScore = (wpm / 600.0).clamp(0.0, 1.0) * 100.0;
    final expectedSeconds = max(1, (wordCount / 300.0) * 60.0);
    final timeRatio = expectedSeconds / max(1, durationSeconds);
    final timeScore = (timeRatio * 75.0).clamp(20.0, 100.0);
    final combined = (wpmScore * 0.30) +
        (accuracyPercent * 0.30) +
        (timeScore * 0.15) +
        (comprehensionScore * 0.25);
    return combined.round().clamp(0, 100);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'passageId': passageId,
        'passageTitle': passageTitle,
        'difficulty': difficulty.name,
        'timestamp': timestamp.toIso8601String(),
        'mode': mode.name,
        'wpm': wpm,
        'durationSeconds': durationSeconds,
        'wordCount': wordCount,
        'correctCount': correctCount,
        'totalQuestions': totalQuestions,
        'isDailyChallenge': isDailyChallenge,
      };

  factory ReadingSession.fromJson(Map<String, dynamic> json) => ReadingSession(
        id: json['id'] as String? ?? '',
        passageId: json['passageId'] as String? ?? '',
        passageTitle: json['passageTitle'] as String? ?? 'Passage',
        difficulty: Difficulty.fromString(json['difficulty'] as String?),
        timestamp: DateTime.tryParse(json['timestamp'] as String? ?? '') ??
            DateTime.now(),
        mode: ReadingMode.fromString(json['mode'] as String?),
        wpm: json['wpm'] as int? ?? 250,
        durationSeconds: json['durationSeconds'] as int? ?? 30,
        wordCount: json['wordCount'] as int? ?? 120,
        correctCount: json['correctCount'] as int? ?? 0,
        totalQuestions: json['totalQuestions'] as int? ?? 0,
        isDailyChallenge: json['isDailyChallenge'] as bool? ?? false,
      );
}

class Achievement {
  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.isUnlocked,
    this.progress = 0.0,
  });

  final String id;
  final String title;
  final String description;
  final String icon;
  final bool isUnlocked;
  final double progress;
}

class LeaderboardEntry {
  const LeaderboardEntry({
    required this.name,
    required this.avatar,
    required this.wpm,
    required this.accuracy,
    required this.score,
    this.isCurrentUser = false,
  });

  final String name;
  final String avatar;
  final int wpm;
  final int accuracy;
  final int score;
  final bool isCurrentUser;
}

class AppSettings {
  const AppSettings({
    this.displayName = 'Reader',
    this.avatarEmoji = '🚀',
    this.themePreference = AppThemePreference.system,
    this.accentKey = 'indigo',
    this.defaultWpm = 300,
    this.chunkSize = 1,
    this.fontSize = 20.0,
    this.rsvpFocusPosition = 0.35,
    this.wordHighlighting = true,
    this.timedPauses = true,
    this.vocabularyMode = false,
    this.dailyGoalSessions = 3,
    this.dailyGoalMinutes = 15,
    this.preferredDifficulty = Difficulty.beginner,
    this.notificationsEnabled = true,
    this.streakReminders = true,
    this.dailyChallengeAlerts = true,
    this.reminderHour = 19,
    this.hasCompletedOnboarding = false,
    this.warmUpsCompleted = 0,
    this.vocabWordsLearned = 0,
  });

  final String displayName;
  final String avatarEmoji;
  final AppThemePreference themePreference;
  final String accentKey;
  final int defaultWpm;
  final int chunkSize;
  final double fontSize;
  final double rsvpFocusPosition;
  final bool wordHighlighting;
  final bool timedPauses;
  final bool vocabularyMode;
  final int dailyGoalSessions;
  final int dailyGoalMinutes;
  final Difficulty preferredDifficulty;
  final bool notificationsEnabled;
  final bool streakReminders;
  final bool dailyChallengeAlerts;
  final int reminderHour;
  final bool hasCompletedOnboarding;
  final int warmUpsCompleted;
  final int vocabWordsLearned;

  AppSettings copyWith({
    String? displayName,
    String? avatarEmoji,
    AppThemePreference? themePreference,
    String? accentKey,
    int? defaultWpm,
    int? chunkSize,
    double? fontSize,
    double? rsvpFocusPosition,
    bool? wordHighlighting,
    bool? timedPauses,
    bool? vocabularyMode,
    int? dailyGoalSessions,
    int? dailyGoalMinutes,
    Difficulty? preferredDifficulty,
    bool? notificationsEnabled,
    bool? streakReminders,
    bool? dailyChallengeAlerts,
    int? reminderHour,
    bool? hasCompletedOnboarding,
    int? warmUpsCompleted,
    int? vocabWordsLearned,
  }) {
    return AppSettings(
      displayName: displayName ?? this.displayName,
      avatarEmoji: avatarEmoji ?? this.avatarEmoji,
      themePreference: themePreference ?? this.themePreference,
      accentKey: accentKey ?? this.accentKey,
      defaultWpm: defaultWpm ?? this.defaultWpm,
      chunkSize: chunkSize ?? this.chunkSize,
      fontSize: fontSize ?? this.fontSize,
      rsvpFocusPosition: rsvpFocusPosition ?? this.rsvpFocusPosition,
      wordHighlighting: wordHighlighting ?? this.wordHighlighting,
      timedPauses: timedPauses ?? this.timedPauses,
      vocabularyMode: vocabularyMode ?? this.vocabularyMode,
      dailyGoalSessions: dailyGoalSessions ?? this.dailyGoalSessions,
      dailyGoalMinutes: dailyGoalMinutes ?? this.dailyGoalMinutes,
      preferredDifficulty: preferredDifficulty ?? this.preferredDifficulty,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      streakReminders: streakReminders ?? this.streakReminders,
      dailyChallengeAlerts: dailyChallengeAlerts ?? this.dailyChallengeAlerts,
      reminderHour: reminderHour ?? this.reminderHour,
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      warmUpsCompleted: warmUpsCompleted ?? this.warmUpsCompleted,
      vocabWordsLearned: vocabWordsLearned ?? this.vocabWordsLearned,
    );
  }

  Map<String, dynamic> toJson() => {
        'displayName': displayName,
        'avatarEmoji': avatarEmoji,
        'themePreference': themePreference.name,
        'accentKey': accentKey,
        'defaultWpm': defaultWpm,
        'chunkSize': chunkSize,
        'fontSize': fontSize,
        'rsvpFocusPosition': rsvpFocusPosition,
        'wordHighlighting': wordHighlighting,
        'timedPauses': timedPauses,
        'vocabularyMode': vocabularyMode,
        'dailyGoalSessions': dailyGoalSessions,
        'dailyGoalMinutes': dailyGoalMinutes,
        'preferredDifficulty': preferredDifficulty.name,
        'notificationsEnabled': notificationsEnabled,
        'streakReminders': streakReminders,
        'dailyChallengeAlerts': dailyChallengeAlerts,
        'reminderHour': reminderHour,
        'hasCompletedOnboarding': hasCompletedOnboarding,
        'warmUpsCompleted': warmUpsCompleted,
        'vocabWordsLearned': vocabWordsLearned,
      };

  factory AppSettings.fromJson(Map<String, dynamic> json) => AppSettings(
        displayName: json['displayName'] as String? ?? 'Reader',
        avatarEmoji: json['avatarEmoji'] as String? ?? '🚀',
        themePreference:
            AppThemePreference.fromString(json['themePreference'] as String?),
        accentKey: json['accentKey'] as String? ?? 'indigo',
        defaultWpm: (json['defaultWpm'] as int? ?? 300).clamp(100, 1000),
        chunkSize: (json['chunkSize'] as int? ?? 1).clamp(1, 3),
        fontSize: ((json['fontSize'] as num?)?.toDouble() ?? 20.0).clamp(14, 34),
        rsvpFocusPosition:
            ((json['rsvpFocusPosition'] as num?)?.toDouble() ?? 0.35)
                .clamp(0.2, 0.5),
        wordHighlighting: json['wordHighlighting'] as bool? ?? true,
        timedPauses: json['timedPauses'] as bool? ?? true,
        vocabularyMode: json['vocabularyMode'] as bool? ?? false,
        dailyGoalSessions: json['dailyGoalSessions'] as int? ?? 3,
        dailyGoalMinutes: json['dailyGoalMinutes'] as int? ?? 15,
        preferredDifficulty:
            Difficulty.fromString(json['preferredDifficulty'] as String?),
        notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
        streakReminders: json['streakReminders'] as bool? ?? true,
        dailyChallengeAlerts: json['dailyChallengeAlerts'] as bool? ?? true,
        reminderHour: json['reminderHour'] as int? ?? 19,
        hasCompletedOnboarding: json['hasCompletedOnboarding'] as bool? ?? false,
        warmUpsCompleted: json['warmUpsCompleted'] as int? ?? 0,
        vocabWordsLearned: json['vocabWordsLearned'] as int? ?? 0,
      );
}
