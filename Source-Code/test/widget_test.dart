import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speedread_trainer/app.dart';
import 'package:speedread_trainer/data/seed_passages.dart';
import 'package:speedread_trainer/models/models.dart';
import 'package:speedread_trainer/state/app_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Seed library covers all 4 difficulties with 3-5 quiz questions', () {
    for (final diff in Difficulty.values) {
      final list = kSeedPassages.where((p) => p.difficulty == diff).toList();
      expect(list.length, greaterThanOrEqualTo(3));
      for (final p in list) {
        expect(p.questions.length, inInclusiveRange(3, 5));
      }
    }
  });

  test('ReadingSession calculates accuracy, effective WPM, and performance score', () {
    final s = ReadingSession(
      id: 't1',
      passageId: 'p1',
      passageTitle: 'Test',
      difficulty: Difficulty.intermediate,
      timestamp: DateTime.now(),
      mode: ReadingMode.focusWindow,
      wpm: 400,
      durationSeconds: 30,
      wordCount: 200,
      correctCount: 3,
      totalQuestions: 4,
    );
    expect(s.accuracyPercent, closeTo(75.0, 0.01));
    expect(s.effectiveWpm, 300);
    expect(s.performanceScore, inInclusiveRange(1, 100));
  });

  testWidgets('Onboarding transitions to dashboard shell', (tester) async {
    final state = AppState();
    await state.init();

    await tester.pumpWidget(SpeedReadApp(appState: state));
    await tester.pumpAndSettle();

    expect(find.text('Skip'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('SpeedRead Trainer'), findsOneWidget);
    expect(find.text('DAILY CHALLENGE'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('7-Day Progress'), 200);
    expect(find.text('7-Day Progress'), findsOneWidget);
  });
}
