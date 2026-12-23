import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.appState,
    required this.onOpenHistory,
  });

  final AppState appState;
  final VoidCallback onOpenHistory;

  static const _avatars = ['🚀', '🦊', '🦉', '🐼', '🧠', '⚡', '📚', '🌟'];

  @override
  Widget build(BuildContext context) {
    final s = appState.settings;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profile & Settings',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          // Profile & Avatar card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: cs.primaryContainer,
                        child: Text(s.avatarEmoji,
                            style: const TextStyle(fontSize: 28)),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.displayName,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              'Level: ${appState.readingLevel} · ${appState.completedSessionsCount} sessions',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: cs.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Edit name',
                        onPressed: () => _editName(context, s),
                        icon: const Icon(Icons.edit_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Choose Avatar',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _avatars.map((emoji) {
                      final selected = s.avatarEmoji == emoji;
                      return ChoiceChip(
                        label: Text(emoji, style: const TextStyle(fontSize: 18)),
                        selected: selected,
                        onSelected: (_) =>
                            appState.updateSettings(s.copyWith(avatarEmoji: emoji)),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Reading Goals & Difficulty
          const _SectionHeader('Goals & Difficulty'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.flag_rounded),
                  title: const Text('Daily Session Goal'),
                  trailing: Text(
                    '${s.dailyGoalSessions} sessions',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Slider(
                    value: s.dailyGoalSessions.toDouble(),
                    min: 1,
                    max: 10,
                    divisions: 9,
                    onChanged: (v) => appState.updateSettings(
                      s.copyWith(dailyGoalSessions: v.round()),
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.bar_chart_rounded),
                  title: const Text('Preferred Difficulty'),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: Difficulty.values.map((d) {
                        return ChoiceChip(
                          label: Text(d.label, style: const TextStyle(fontSize: 12)),
                          selected: s.preferredDifficulty == d,
                          onSelected: (_) => appState.updateSettings(
                            s.copyWith(preferredDifficulty: d),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Reading Preferences
          const _SectionHeader('Reading Preferences'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.speed_rounded),
                  title: const Text('Default Speed'),
                  trailing: Text(
                    '${s.defaultWpm} WPM',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Slider(
                    value: s.defaultWpm.toDouble(),
                    min: 100,
                    max: 1000,
                    divisions: 90,
                    onChanged: (v) => appState.updateSettings(
                      s.copyWith(defaultWpm: v.round()),
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.text_fields_rounded),
                  title: const Text('Font Size'),
                  trailing: Text(
                    '${s.fontSize.round()} pt',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Slider(
                    value: s.fontSize,
                    min: 14,
                    max: 32,
                    divisions: 18,
                    onChanged: (v) => appState.updateSettings(
                      s.copyWith(fontSize: v),
                    ),
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.highlight_rounded),
                  title: const Text('Word Highlighting'),
                  subtitle: const Text('Highlight active word & focal letter'),
                  value: s.wordHighlighting,
                  onChanged: (v) => appState.updateSettings(
                    s.copyWith(wordHighlighting: v),
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.pause_circle_outline_rounded),
                  title: const Text('Timed Punctuation Pauses'),
                  subtitle: const Text('Brief pauses at commas and periods'),
                  value: s.timedPauses,
                  onChanged: (v) => appState.updateSettings(
                    s.copyWith(timedPauses: v),
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.auto_stories_rounded),
                  title: const Text('Vocabulary Mode'),
                  subtitle: const Text('Highlight new words while reading'),
                  value: s.vocabularyMode,
                  onChanged: (v) => appState.updateSettings(
                    s.copyWith(vocabularyMode: v),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Appearance
          const _SectionHeader('Theme & Appearance'),
          Card(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: SegmentedButton<AppThemePreference>(
                    segments: const [
                      ButtonSegment(
                        value: AppThemePreference.system,
                        label: Text('System'),
                        icon: Icon(Icons.brightness_auto_rounded, size: 17),
                      ),
                      ButtonSegment(
                        value: AppThemePreference.light,
                        label: Text('Light'),
                        icon: Icon(Icons.light_mode_rounded, size: 17),
                      ),
                      ButtonSegment(
                        value: AppThemePreference.dark,
                        label: Text('Dark'),
                        icon: Icon(Icons.dark_mode_rounded, size: 17),
                      ),
                    ],
                    selected: {s.themePreference},
                    onSelectionChanged: (sel) => appState.updateSettings(
                      s.copyWith(themePreference: sel.first),
                    ),
                  ),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      const Text(
                        'Accent',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const Spacer(),
                      ...AppTheme.accentOptions.entries.map((e) {
                        final selected = s.accentKey == e.key;
                        return GestureDetector(
                          onTap: () => appState.updateSettings(
                            s.copyWith(accentKey: e.key),
                          ),
                          child: Container(
                            margin: const EdgeInsets.only(left: 8),
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: e.value,
                              shape: BoxShape.circle,
                              border: selected
                                  ? Border.all(color: cs.onSurface, width: 2.5)
                                  : null,
                            ),
                            child: selected
                                ? const Icon(Icons.check,
                                    size: 16, color: Colors.white)
                                : null,
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Notifications
          const _SectionHeader('Notifications'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(Icons.notifications_active_rounded),
                  title: const Text('Enable Notifications'),
                  value: s.notificationsEnabled,
                  onChanged: (v) => appState.updateSettings(
                    s.copyWith(notificationsEnabled: v),
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.local_fire_department_rounded),
                  title: const Text('Streak Reminders'),
                  value: s.streakReminders && s.notificationsEnabled,
                  onChanged: s.notificationsEnabled
                      ? (v) => appState.updateSettings(
                            s.copyWith(streakReminders: v),
                          )
                      : null,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.bolt_rounded),
                  title: const Text('Daily Challenge Alerts'),
                  value: s.dailyChallengeAlerts && s.notificationsEnabled,
                  onChanged: s.notificationsEnabled
                      ? (v) => appState.updateSettings(
                            s.copyWith(dailyChallengeAlerts: v),
                          )
                      : null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Data & History
          const _SectionHeader('Data'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.history_rounded),
                  title: const Text('Detailed Session History'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: onOpenHistory,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.restart_alt_rounded, color: cs.error),
                  title: Text(
                    'Reset All Local Data',
                    style: TextStyle(color: cs.error),
                  ),
                  onTap: () => _confirmReset(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _editName(BuildContext context, AppSettings s) async {
    final controller = TextEditingController(text: s.displayName);
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Display Name'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Enter your name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (result != null && result.isNotEmpty) {
      await appState.updateSettings(s.copyWith(displayName: result));
    }
  }

  Future<void> _confirmReset(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset all data?'),
        content: const Text(
          'This clears your sessions, custom passages, and preferences.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (ok == true) await appState.resetAll();
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.9,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
