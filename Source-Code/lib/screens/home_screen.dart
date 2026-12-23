import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../state/app_state.dart';
import '../widgets/charts.dart';
import '../widgets/common_widgets.dart';
import 'reader_screen.dart';
import 'warmup_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.appState,
    required this.onGoToLibrary,
    required this.onOpenAiGenerator,
    required this.onOpenHistory,
  });

  final AppState appState;
  final VoidCallback onGoToLibrary;
  final VoidCallback onOpenAiGenerator;
  final VoidCallback onOpenHistory;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final s = appState.settings;
    final dailyPassage = appState.dailyChallengePassage;
    final targetWpm = appState.dailyChallengeTargetWpm;
    final doneToday = appState.dailyChallengeCompletedToday;
    final streak = appState.currentStreak;
    final recent = appState.sessions.take(3).toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: cs.primaryContainer,
              child: Text(s.avatarEmoji, style: const TextStyle(fontSize: 18)),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello, ${s.displayName}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'SpeedRead Trainer',
                    style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🔥', style: TextStyle(fontSize: 14)),
                const SizedBox(width: 4),
                Text(
                  '$streak d',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                    color: Colors.orange.shade800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          // Top KPI cards
          Row(
            children: [
              Expanded(
                child: StatCard(
                  label: "Today's WPM",
                  value: '${appState.todayWpm}',
                  icon: Icons.speed_rounded,
                  subtitle: 'Best ${appState.bestWpm}',
                  accent: cs.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatCard(
                  label: 'Reading Level',
                  value: appState.readingLevel,
                  icon: Icons.workspace_premium_rounded,
                  accent: const Color(0xFF0D9488),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Completed Sessions',
                  value: '${appState.completedSessionsCount}',
                  icon: Icons.task_alt_rounded,
                  subtitle: 'Goal ${s.dailyGoalSessions}/day',
                  accent: const Color(0xFF7C3AED),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatCard(
                  label: 'Avg Comprehension',
                  value: '${appState.averageAccuracy.round()}%',
                  icon: Icons.psychology_rounded,
                  subtitle: 'Score ${appState.averagePerformanceScore.round()}',
                  accent: const Color(0xFFD97706),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Daily reading challenge card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  cs.primary,
                  cs.tertiary,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: cs.primary.withValues(alpha: 0.25),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        'DAILY CHALLENGE',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (doneToday)
                      const Icon(Icons.verified_rounded, color: Colors.white),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  dailyPassage.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Target: $targetWpm WPM · ${dailyPassage.wordCount} words · $streak-day streak',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: cs.primary,
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ReaderScreen(
                          appState: appState,
                          passage: dailyPassage,
                          initialMode: ReadingMode.focusWindow,
                          initialWpm: targetWpm,
                          isDailyChallenge: true,
                        ),
                      ),
                    );
                  },
                  icon: Icon(
                    doneToday ? Icons.replay_rounded : Icons.play_arrow_rounded,
                  ),
                  label: Text(
                    doneToday ? 'Replay Challenge' : 'Start Challenge',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // 7-Day Progress Chart
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        '7-Day Progress',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'WPM / day',
                        style: TextStyle(
                          fontSize: 12,
                          color: cs.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SevenDayBarChart(
                    values: appState.sevenDayWpm,
                    color: cs.primary,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Quick Training Actions
          const Text(
            'Quick Training',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _QuickActionTile(
                  icon: Icons.fullscreen_rounded,
                  label: 'Focus Mode',
                  color: cs.primary,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ReaderScreen(
                          appState: appState,
                          passage: dailyPassage,
                          startInFocusMode: true,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickActionTile(
                  icon: Icons.visibility_rounded,
                  label: 'Warm-Up',
                  color: const Color(0xFF0D9488),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => WarmUpScreen(appState: appState),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickActionTile(
                  icon: Icons.auto_awesome_rounded,
                  label: 'AI Passage',
                  color: const Color(0xFFD97706),
                  onTap: onOpenAiGenerator,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Recent sessions
          Row(
            children: [
              const Text(
                'Recent Sessions',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              TextButton(
                onPressed: onOpenHistory,
                child: const Text('See All'),
              ),
            ],
          ),
          if (recent.isEmpty)
            Card(
              child: EmptyStateView(
                icon: Icons.menu_book_rounded,
                title: 'No sessions yet',
                message: 'Pick a passage from the Library to start training your speed and comprehension.',
                actionLabel: 'Browse Library',
                onAction: onGoToLibrary,
              ),
            )
          else
            ...recent.map(
              (sess) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: cs.primaryContainer,
                    child: Text(
                      '${sess.performanceScore}',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                        color: cs.onPrimaryContainer,
                      ),
                    ),
                  ),
                  title: Text(
                    sess.passageTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    '${sess.wpm} WPM · ${sess.accuracyPercent.round()}% acc · ${sess.mode.label}',
                    style: const TextStyle(fontSize: 12),
                  ),
                  trailing: DifficultyBadge(difficulty: sess.difficulty),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
