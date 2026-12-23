import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../models/models.dart';
import '../state/app_state.dart';
import 'results_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.appState,
    required this.passage,
    required this.mode,
    required this.wpm,
    required this.durationSeconds,
    this.isDailyChallenge = false,
  });

  final AppState appState;
  final Passage passage;
  final ReadingMode mode;
  final int wpm;
  final int durationSeconds;
  final bool isDailyChallenge;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  late final List<int?> _selected;

  @override
  void initState() {
    super.initState();
    _selected = List<int?>.filled(widget.passage.questions.length, null);
  }

  void _selectOption(int optionIdx) {
    HapticFeedback.selectionClick();
    setState(() => _selected[_index] = optionIdx);
  }

  void _next() {
    if (_index < widget.passage.questions.length - 1) {
      setState(() => _index++);
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => ResultsScreen(
            appState: widget.appState,
            passage: widget.passage,
            mode: widget.mode,
            wpm: widget.wpm,
            durationSeconds: widget.durationSeconds,
            selectedAnswers: _selected,
            isDailyChallenge: widget.isDailyChallenge,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final questions = widget.passage.questions;
    final q = questions[_index];
    final picked = _selected[_index];
    final progress = (_index + 1) / questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Comprehension Quiz',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '${_index + 1} / ${questions.length}',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: cs.primary,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: progress),
                  duration: const Duration(milliseconds: 280),
                  builder: (_, val, _) => LinearProgressIndicator(
                    value: val,
                    minHeight: 8,
                    backgroundColor: cs.surfaceContainerHighest,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, anim) => FadeTransition(
                    opacity: anim,
                    child: SlideTransition(
                      position: Tween(
                        begin: const Offset(0.06, 0),
                        end: Offset.zero,
                      ).animate(anim),
                      child: child,
                    ),
                  ),
                  child: ListView(
                    key: ValueKey(q.id),
                    children: [
                      Text(
                        q.prompt,
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w700, height: 1.3),
                      ),
                      const SizedBox(height: 24),
                      ...List.generate(q.options.length, (optIdx) {
                        final isSelected = picked == optIdx;
                        final label = String.fromCharCode(65 + optIdx);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: () => _selectOption(optIdx),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? cs.primaryContainer
                                    : Theme.of(context).cardTheme.color,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: isSelected
                                      ? cs.primary
                                      : cs.outlineVariant.withValues(alpha: 0.6),
                                  width: isSelected ? 2 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 16,
                                    backgroundColor: isSelected
                                        ? cs.primary
                                        : cs.surfaceContainerHighest,
                                    child: Text(
                                      label,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                        color: isSelected
                                            ? cs.onPrimary
                                            : cs.onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      q.options[optIdx],
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: isSelected
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  if (_index > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => setState(() => _index--),
                        child: const Text('Previous'),
                      ),
                    ),
                  if (_index > 0) const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton.icon(
                      onPressed: picked == null ? null : _next,
                      icon: Icon(
                        _index == questions.length - 1
                            ? Icons.check_circle_rounded
                            : Icons.arrow_forward_rounded,
                      ),
                      label: Text(
                        _index == questions.length - 1
                            ? 'See Results'
                            : 'Next Question',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
