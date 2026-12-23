import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../state/app_state.dart';

class WarmUpScreen extends StatefulWidget {
  const WarmUpScreen({super.key, required this.appState});
  final AppState appState;

  @override
  State<WarmUpScreen> createState() => _WarmUpScreenState();
}

class _WarmUpScreenState extends State<WarmUpScreen> {
  static const _wordPool = [
    'FOCUS', 'SPARK', 'GLIDE', 'RAPID', 'CLEAR', 'LIGHT', 'BRAIN', 'SHARP',
    'SWIFT', 'FLOW', 'DEPTH', 'PRIME', 'PULSE', 'INDEX', 'SCOPE', 'TRACE',
    'VISION', 'RHYTHM', 'ENERGY', 'MEMORY', 'VECTOR', 'SPRINT', 'PRISM',
    'ANCHOR', 'SIGNAL', 'FILTER', 'BRIGHT', 'STREAM', 'ORBIT', 'MOTION',
  ];

  final _rng = Random();
  final int _totalRounds = 6;
  int _round = 0;
  int _hits = 0;
  bool _started = false;
  bool _showingFlash = false;
  bool _finished = false;
  String _target = '';
  List<String> _options = [];
  Timer? _flashTimer;
  final Stopwatch _sw = Stopwatch();

  @override
  void dispose() {
    _flashTimer?.cancel();
    super.dispose();
  }

  void _startGame() {
    _sw.reset();
    _sw.start();
    setState(() {
      _started = true;
      _finished = false;
      _round = 0;
      _hits = 0;
    });
    _nextRound();
  }

  void _nextRound() {
    final target = _wordPool[_rng.nextInt(_wordPool.length)];
    final choices = <String>{target};
    while (choices.length < 4) {
      choices.add(_wordPool[_rng.nextInt(_wordPool.length)]);
    }
    final list = choices.toList()..shuffle(_rng);

    setState(() {
      _target = target;
      _options = list;
      _showingFlash = true;
    });

    _flashTimer?.cancel();
    _flashTimer = Timer(const Duration(milliseconds: 520), () {
      if (!mounted) return;
      setState(() => _showingFlash = false);
    });
  }

  void _pick(String choice) {
    HapticFeedback.selectionClick();
    if (choice == _target) _hits++;
    if (_round + 1 >= _totalRounds) {
      _sw.stop();
      widget.appState.recordWarmUpCompleted();
      setState(() => _finished = true);
    } else {
      setState(() => _round++);
      _nextRound();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Attention Warm-Up',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: !_started
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: cs.primaryContainer.withValues(alpha: 0.6),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.visibility_rounded,
                          size: 52, color: cs.primary),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Rapid Word Recognition',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w800),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'A target word flashes for half a second. Tap the exact match as quickly as possible to prime your visual cortex before speed reading.',
                      style: TextStyle(
                        color: cs.onSurfaceVariant,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 28),
                    FilledButton.icon(
                      onPressed: _startGame,
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Start 6-Round Warm-Up'),
                    ),
                  ],
                )
              : _finished
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('⚡', style: TextStyle(fontSize: 54)),
                        const SizedBox(height: 14),
                        Text(
                          'Warm-Up Complete!',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Matched $_hits / $_totalRounds words in ${(_sw.elapsedMilliseconds / 1000).toStringAsFixed(1)}s',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: cs.primary,
                          ),
                        ),
                        const SizedBox(height: 28),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            OutlinedButton(
                              onPressed: _startGame,
                              child: const Text('Play Again'),
                            ),
                            const SizedBox(width: 12),
                            FilledButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: const Text('Done'),
                            ),
                          ],
                        ),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Round ${_round + 1} of $_totalRounds',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          height: 150,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardTheme.color,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: cs.primary.withValues(alpha: 0.4),
                              width: 1.5,
                            ),
                          ),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 120),
                            child: _showingFlash
                                ? Text(
                                    _target,
                                    key: ValueKey('t-$_round'),
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 3,
                                          color: cs.primary,
                                        ),
                                  )
                                : Text(
                                    'Which word flashed?',
                                    key: const ValueKey('ask'),
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: cs.onSurfaceVariant,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 28),
                        if (!_showingFlash)
                          GridView.count(
                            shrinkWrap: true,
                            crossAxisCount: 2,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 2.3,
                            children: _options.map((opt) {
                              return FilledButton.tonal(
                                onPressed: () => _pick(opt),
                                child: Text(
                                  opt,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                      ],
                    ),
        ),
      ),
    );
  }
}
