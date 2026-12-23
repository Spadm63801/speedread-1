import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';
import '../widgets/charts.dart';
import '../widgets/common_widgets.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({
    super.key,
    required this.appState,
    required this.onOpenHistory,
  });

  final AppState appState;
  final VoidCallback onOpenHistory;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final achievements = appState.allAchievements;
    final unlockedCount = achievements.where((a) => a.isUnlocked).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Progress & Badges',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          TextButton.icon(
            onPressed: onOpenHistory,
            icon: const Icon(Icons.history_rounded, size: 18),
            label: const Text('History'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Avg WPM',
                  value: '${appState.averageWpm}',
                  icon: Icons.speed_rounded,
                  subtitle: 'Best ${appState.bestWpm}',
                  accent: cs.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatCard(
                  label: 'Streak',
                  value: '${appState.currentStreak}d',
                  icon: Icons.local_fire_department_rounded,
                  subtitle: '${appState.totalMinutesRead} min total',
                  accent: const Color(0xFFEA580C),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'WPM Growth (7 Days)',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                  ),
                  const SizedBox(height: 12),
                  SmoothTrendChart(
                    values: appState.sevenDayWpm,
                    color: cs.primary,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Comprehension Improvement (%)',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                  ),
                  const SizedBox(height: 12),
                  SmoothTrendChart(
                    values: appState.sevenDayAccuracy,
                    color: const Color(0xFF16A34A),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Reading Consistency (Sessions / Day)',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                  ),
                  const SizedBox(height: 12),
                  SevenDayBarChart(
                    values: appState.sevenDayCounts
                        .map((c) => c.toDouble())
                        .toList(),
                    color: const Color(0xFF0D9488),
                    unit: 'sessions',
                    height: 120,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),

          Row(
            children: [
              const Text(
                'Achievements',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              Text(
                '$unlockedCount / ${achievements.length} unlocked',
                style: TextStyle(
                  fontSize: 12,
                  color: cs.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: achievements.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.18,
            ),
            itemBuilder: (context, i) {
              final a = achievements[i];
              return Card(
                color: a.isUnlocked
                    ? cs.primaryContainer.withValues(alpha: 0.4)
                    : null,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            a.icon,
                            style: TextStyle(
                              fontSize: 24,
                              color: a.isUnlocked ? null : Colors.grey,
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            a.isUnlocked
                                ? Icons.verified_rounded
                                : Icons.lock_outline_rounded,
                            size: 18,
                            color: a.isUnlocked
                                ? cs.primary
                                : cs.onSurfaceVariant.withValues(alpha: 0.5),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        a.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        a.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: LinearProgressIndicator(
                          value: a.progress,
                          minHeight: 4,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
