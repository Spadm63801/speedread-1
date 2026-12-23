import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../state/app_state.dart';
import '../widgets/common_widgets.dart';
import 'reader_screen.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({
    super.key,
    required this.appState,
    required this.passage,
    required this.mode,
    required this.wpm,
    required this.durationSeconds,
    required this.selectedAnswers,
    this.isDailyChallenge = false,
  });

  final AppState appState;
  final Passage passage;
  final ReadingMode mode;
  final int wpm;
  final int durationSeconds;
  final List<int?> selectedAnswers;
  final bool isDailyChallenge;

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  late final int _correctCount;
  late final int _totalQuestions;
  late final ReadingSession _session;
  List<Achievement> _newlyUnlocked = [];

  @override
  void initState() {
    super.initState();
    _totalQuestions = widget.passage.questions.length;
    var correct = 0;
    for (var i = 0; i < _totalQuestions; i++) {
      if (i < widget.selectedAnswers.length &&
          widget.selectedAnswers[i] ==
              widget.passage.questions[i].correctIndex) {
        correct++;
      }
    }
    _correctCount = correct;
    _session = ReadingSession(
      id: 'sess-${DateTime.now().millisecondsSinceEpoch}',
      passageId: widget.passage.id,
      passageTitle: widget.passage.title,
      difficulty: widget.passage.difficulty,
      timestamp: DateTime.now(),
      mode: widget.mode,
      wpm: widget.wpm,
      durationSeconds: widget.durationSeconds,
      wordCount: widget.passage.wordCount,
      correctCount: _correctCount,
      totalQuestions: _totalQuestions,
      isDailyChallenge: widget.isDailyChallenge,
    );
    _persist();
  }

  Future<void> _persist() async {
    final unlocked = await widget.appState.addSession(_session);
    if (widget.passage.vocabulary.isNotEmpty) {
      await widget.appState.recordVocabReviewed(widget.passage.vocabulary.length);
    }
    if (!mounted) return;
    setState(() => _newlyUnlocked = unlocked);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final mistakes = _totalQuestions - _correctCount;
    final accuracy = _session.accuracyPercent.round();
    final perfScore = _session.performanceScore;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Session Results',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Hero performance card
            Card(
              color: cs.primaryContainer.withValues(alpha: 0.45),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    AnimatedScoreRing(
                      progress: perfScore / 100.0,
                      centerText: '$perfScore',
                      subtitle: 'PERF SCORE',
                      size: 132,
                      strokeWidth: 12,
                      color: cs.primary,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      perfScore >= 85
                          ? 'Outstanding Performance!'
                          : perfScore >= 65
                              ? 'Great Momentum!'
                              : 'Solid Practice Run!',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${widget.passage.title} · ${widget.mode.label}',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: cs.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Metric grid
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    label: 'Speed',
                    value: '${widget.wpm} WPM',
                    icon: Icons.speed_rounded,
                    accent: cs.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(
                    label: 'Accuracy',
                    value: '$accuracy%',
                    icon: Icons.verified_rounded,
                    accent: const Color(0xFF16A34A),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    label: 'Correct / Mistakes',
                    value: '$_correctCount / $mistakes',
                    icon: Icons.check_circle_outline_rounded,
                    accent: const Color(0xFF0D9488),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(
                    label: 'Effective WPM',
                    value: '${_session.effectiveWpm}',
                    icon: Icons.bolt_rounded,
                    accent: const Color(0xFFD97706),
                  ),
                ),
              ],
            ),

            if (_newlyUnlocked.isNotEmpty) ...[
              const SizedBox(height: 18),
              Card(
                color: Colors.amber.withValues(alpha: 0.16),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Achievements Unlocked!',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 8),
                      ..._newlyUnlocked.map(
                        (a) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text('${a.icon}  ${a.title} — ${a.description}'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            if (widget.passage.vocabulary.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text(
                'Vocabulary Definitions',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              ...widget.passage.vocabulary.map(
                (v) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.auto_stories_rounded, size: 18),
                    ),
                    title: Text(
                      '${v.word} (${v.partOfSpeech})',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(v.definition),
                  ),
                ),
              ),
            ],

            if (_totalQuestions > 0) ...[
              const SizedBox(height: 20),
              Text(
                'Answer Review',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              ...List.generate(_totalQuestions, (i) {
                final q = widget.passage.questions[i];
                final picked = i < widget.selectedAnswers.length
                    ? widget.selectedAnswers[i]
                    : null;
                final isRight = picked == q.correctIndex;
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              isRight
                                  ? Icons.check_circle_rounded
                                  : Icons.cancel_rounded,
                              color: isRight
                                  ? const Color(0xFF16A34A)
                                  : cs.error,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                q.prompt,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (!isRight && picked != null)
                          Text(
                            'Your answer: ${q.options[picked]}',
                            style: TextStyle(color: cs.error, fontSize: 13),
                          ),
                        Text(
                          'Correct: ${q.options[q.correctIndex]}',
                          style: const TextStyle(
                            color: Color(0xFF16A34A),
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          q.explanation,
                          style: TextStyle(
                            color: cs.onSurfaceVariant,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],

            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => ReaderScreen(
                            appState: widget.appState,
                            passage: widget.passage,
                            initialMode: widget.mode,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.replay_rounded),
                    label: const Text('Read Again'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () =>
                        Navigator.of(context).popUntil((r) => r.isFirst),
                    icon: const Icon(Icons.home_rounded),
                    label: const Text('Dashboard'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
