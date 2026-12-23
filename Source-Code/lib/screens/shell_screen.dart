import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';
import 'home_screen.dart';
import 'leaderboard_history_screen.dart';
import 'library_screen.dart';
import 'progress_screen.dart';
import 'settings_screen.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key, required this.appState});
  final AppState appState;

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _tab = 0;

  void _openHistory() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SessionHistoryScreen(appState: widget.appState),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        appState: widget.appState,
        onGoToLibrary: () => setState(() => _tab = 1),
        onOpenAiGenerator: () => setState(() => _tab = 1),
        onOpenHistory: _openHistory,
      ),
      LibraryScreen(appState: widget.appState),
      ProgressScreen(
        appState: widget.appState,
        onOpenHistory: _openHistory,
      ),
      LeaderboardScreen(appState: widget.appState),
      SettingsScreen(
        appState: widget.appState,
        onOpenHistory: _openHistory,
      ),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        child: KeyedSubtree(
          key: ValueKey(_tab),
          child: pages[_tab],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Library',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.emoji_events_outlined),
            selectedIcon: Icon(Icons.emoji_events_rounded),
            label: 'Ranks',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings_rounded),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
