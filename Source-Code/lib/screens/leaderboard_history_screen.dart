import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';
import '../widgets/common_widgets.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key, required this.appState});
  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Leaderboard',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Daily'),
              Tab(text: 'Weekly'),
              Tab(text: 'All-Time'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _RankList(entries: appState.leaderboardForPeriod('daily')),
            _RankList(entries: appState.leaderboardForPeriod('weekly')),
            _RankList(entries: appState.leaderboardForPeriod('all')),
          ],
        ),
      ),
    );
  }
}

class _RankList extends StatelessWidget {
  const _RankList({required this.entries});
  final List entries;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: entries.length,
      itemBuilder: (context, i) {
        final e = entries[i];
        final rank = i + 1;
        final medal = rank == 1
            ? '🥇'
            : rank == 2
                ? '🥈'
                : rank == 3
                    ? '🥉'
                    : '#$rank';
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          color: e.isCurrentUser ? cs.primaryContainer.withValues(alpha: 0.6) : null,
          child: ListTile(
            leading: SizedBox(
              width: 64,
              child: Row(
                children: [
                  SizedBox(
                    width: 26,
                    child: Text(
                      medal,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(e.avatar, style: const TextStyle(fontSize: 22)),
                ],
              ),
            ),
            title: Text(
              e.name,
              style: TextStyle(
                fontWeight: e.isCurrentUser ? FontWeight.w900 : FontWeight.w700,
              ),
            ),
            subtitle: Text('${e.wpm} WPM · ${e.accuracy}% accuracy'),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: cs.primary.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${e.score}',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: cs.primary,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class SessionHistoryScreen extends StatelessWidget {
  const SessionHistoryScreen({super.key, required this.appState});
  final AppState appState;

  String _formatDate(DateTime dt) {
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '${months[dt.month - 1]} ${dt.day}, ${dt.year} · $h:$m';
  }

  @override
  Widget build(BuildContext context) {
    final sessions = appState.sessions;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Session History',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          if (sessions.isNotEmpty)
            IconButton(
              tooltip: 'Clear history',
              onPressed: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Clear all history?'),
                    content: const Text(
                      'This removes all saved reading sessions from this device.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(false),
                        child: const Text('Cancel'),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.of(ctx).pop(true),
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                );
                if (ok == true) await appState.clearHistory();
              },
              icon: const Icon(Icons.delete_sweep_outlined),
            ),
        ],
      ),
      body: sessions.isEmpty
          ? const EmptyStateView(
              icon: Icons.history_rounded,
              title: 'No reading history yet',
              message:
                  'Complete a passage and quiz to view detailed scores, dates, and duration here.',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: sessions.length,
              itemBuilder: (context, i) {
                final s = sessions[i];
                final mins = s.durationSeconds ~/ 60;
                final secs = s.durationSeconds % 60;
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                s.passageTitle,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            DifficultyBadge(difficulty: s.difficulty),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _formatDate(s.timestamp),
                          style: TextStyle(
                            fontSize: 12,
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            _Pill(label: '${s.wpm} WPM'),
                            _Pill(label: 'Score ${s.performanceScore}'),
                            _Pill(label: '${s.accuracyPercent.round()}% Acc'),
                            _Pill(label: '${mins}m ${secs}s'),
                            _Pill(label: s.mode.label),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
      ),
    );
  }
}
