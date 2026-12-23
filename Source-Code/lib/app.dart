import 'package:material_ui/material_ui.dart';

import 'models/models.dart';
import 'screens/onboarding_screen.dart';
import 'screens/shell_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

class SpeedReadApp extends StatelessWidget {
  const SpeedReadApp({super.key, required this.appState});
  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final s = appState.settings;
        final mode = switch (s.themePreference) {
          AppThemePreference.light => ThemeMode.light,
          AppThemePreference.dark => ThemeMode.dark,
          AppThemePreference.system => ThemeMode.system,
        };

        return MaterialApp(
          title: 'SpeedRead Trainer',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(s.accentKey),
          darkTheme: AppTheme.dark(s.accentKey),
          themeMode: mode,
          home: s.hasCompletedOnboarding
              ? ShellScreen(appState: appState)
              : OnboardingScreen(
                  onComplete: () => appState.completeOnboarding(),
                ),
        );
      },
    );
  }
}
