import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../models/models.dart';
import '../state/app_state.dart';
import '../widgets/common_widgets.dart';
import '../widgets/reader_widgets.dart';
import 'quiz_screen.dart';
import 'results_screen.dart';

class ReaderScreen extends StatefulWidget {
  const ReaderScreen({
    super.key,
    required this.appState,
    required this.passage,
    this.initialMode = ReadingMode.focusWindow,
    this.initialWpm,
    this.isDailyChallenge = false,
    this.startInFocusMode = false,
  });

  final AppState appState;
  final Passage passage;
  final ReadingMode initialMode;
  final int? initialWpm;
  final bool isDailyChallenge;
  final bool startInFocusMode;

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  late ReadingMode _mode;
  late int _wpm;
  late int _chunkSize;
  late double _fontSize;
  late double _rsvpFocus;
  late bool _wordHighlighting;
  late bool _timedPauses;
  late bool _vocabularyMode;
  late bool _isFullscreenFocus;

  late final List<String> _words;
  late final Set<String> _vocabSet;
  final ScrollController _scrollController = ScrollController();

  int _wordIndex = 0;
  bool _isPlaying = false;
  int _elapsedSeconds = 0;
  Timer? _wordTimer;
  Timer? _clockTimer;

  @override
  void initState() {
    super.initState();
    final s = widget.appState.settings;
    _mode = widget.initialMode;
    _wpm = (widget.initialWpm ?? s.defaultWpm).clamp(100, 1000);
    _chunkSize = s.chunkSize;
    _fontSize = s.fontSize;
    _rsvpFocus = s.rsvpFocusPosition;
    _wordHighlighting = s.wordHighlighting;
    _timedPauses = s.timedPauses;
    _vocabularyMode = s.vocabularyMode;
    _isFullscreenFocus = widget.startInFocusMode;

    _words = widget.passage.words;
    _vocabSet = widget.passage.vocabulary
        .map((v) => v.word.toLowerCase().replaceAll(RegExp(r'[^a-z]'), ''))
        .toSet();

    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_isPlaying || _mode == ReadingMode.timedParagraph) {
        setState(() => _elapsedSeconds++);
      }
    });
  }

  @override
  void dispose() {
    _wordTimer?.cancel();
    _clockTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  void _togglePlay() {
    HapticFeedback.selectionClick();
    if (_isPlaying) {
      _pause();
    } else {
      if (_wordIndex >= _words.length - 1) {
        _wordIndex = 0;
      }
      _start();
    }
  }

  void _start() {
    if (_mode == ReadingMode.timedParagraph) {
      setState(() => _isPlaying = true);
      return;
    }
    setState(() => _isPlaying = true);
    _scheduleNextTick();
  }

  void _pause() {
    _wordTimer?.cancel();
    setState(() => _isPlaying = false);
  }

  void _restart() {
    _wordTimer?.cancel();
    setState(() {
      _wordIndex = 0;
      _elapsedSeconds = 0;
      _isPlaying = false;
    });
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _stepBy(int delta) {
    setState(() {
      _wordIndex = (_wordIndex + delta).clamp(0, (_words.length - 1).clamp(0, _words.length));
    });
  }

  void _scheduleNextTick() {
    _wordTimer?.cancel();
    if (!_isPlaying || !mounted) return;

    final step = _mode == ReadingMode.rsvp ? 1 : _chunkSize;
    final currentWord = _words.isEmpty ? '' : _words[_wordIndex.clamp(0, _words.length - 1)];

    double multiplier = step.toDouble();
    if (_timedPauses) {
      if (currentWord.endsWith('.') ||
          currentWord.endsWith('!') ||
          currentWord.endsWith('?')) {
        multiplier += 0.9;
      } else if (currentWord.endsWith(',') ||
          currentWord.endsWith(';') ||
          currentWord.endsWith(':')) {
        multiplier += 0.45;
      }
    }

    final ms = ((60000.0 / _wpm) * multiplier).round().clamp(45, 2200);
    _wordTimer = Timer(Duration(milliseconds: ms), () {
      if (!mounted || !_isPlaying) return;
      final next = _wordIndex + step;
      if (next >= _words.length) {
        _pause();
        setState(() => _wordIndex = _words.length - 1);
        _finishReading();
        return;
      }
      setState(() => _wordIndex = next);
      _autoScrollIfNeeded();
      _scheduleNextTick();
    });
  }

  void _autoScrollIfNeeded() {
    if (_mode != ReadingMode.focusWindow || !_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    if (maxScroll <= 0 || _words.isEmpty) return;
    final ratio = _wordIndex / _words.length;
    final target = (maxScroll * ratio).clamp(0.0, maxScroll);
    _scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
    );
  }

  int get _effectiveSessionWpm {
    if (_mode == ReadingMode.timedParagraph) {
      final sec = _elapsedSeconds < 3 ? 3 : _elapsedSeconds;
      return ((_words.length / sec) * 60).round().clamp(60, 1200);
    }
    return _wpm;
  }

  void _finishReading() {
    _pause();
    final measuredWpm = _effectiveSessionWpm;
    final duration = _elapsedSeconds < 5 ? 5 : _elapsedSeconds;

    if (widget.passage.questions.isEmpty) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => ResultsScreen(
            appState: widget.appState,
            passage: widget.passage,
            mode: _mode,
            wpm: measuredWpm,
            durationSeconds: duration,
            selectedAnswers: const [],
            isDailyChallenge: widget.isDailyChallenge,
          ),
        ),
      );
      return;
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => QuizScreen(
          appState: widget.appState,
          passage: widget.passage,
          mode: _mode,
          wpm: measuredWpm,
          durationSeconds: duration,
          isDailyChallenge: widget.isDailyChallenge,
        ),
      ),
    );
  }

  String _formatTime(int sec) {
    final m = (sec ~/ 60).toString().padLeft(2, '0');
    final s = (sec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final progress = _words.isEmpty ? 0.0 : (_wordIndex + 1) / _words.length;

    return Scaffold(
      appBar: _isFullscreenFocus
          ? null
          : AppBar(
              title: Text(
                widget.passage.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
              ),
              actions: [
                IconButton(
                  tooltip: 'Vocabulary highlight',
                  onPressed: () =>
                      setState(() => _vocabularyMode = !_vocabularyMode),
                  icon: Icon(
                    Icons.auto_stories_rounded,
                    color: _vocabularyMode ? Colors.amber.shade700 : null,
                  ),
                ),
                IconButton(
                  tooltip: 'Fullscreen Focus Mode',
                  onPressed: () => setState(() => _isFullscreenFocus = true),
                  icon: const Icon(Icons.fullscreen_rounded),
                ),
              ],
            ),
      body: SafeArea(
        child: Column(
          children: [
            if (_isFullscreenFocus)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 12, 0),
                child: Row(
                  children: [
                    DifficultyBadge(difficulty: widget.passage.difficulty),
                    const SizedBox(width: 8),
                    Text(
                      '$_wpm WPM · ${_formatTime(_elapsedSeconds)}',
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                    ),
                    const Spacer(),
                    IconButton(
                      tooltip: 'Exit Focus Mode',
                      onPressed: () => setState(() => _isFullscreenFocus = false),
                      icon: const Icon(Icons.fullscreen_exit_rounded),
                    ),
                  ],
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                child: SegmentedButton<ReadingMode>(
                  segments: const [
                    ButtonSegment(
                      value: ReadingMode.focusWindow,
                      label: Text('Focus'),
                      icon: Icon(Icons.center_focus_strong_rounded, size: 17),
                    ),
                    ButtonSegment(
                      value: ReadingMode.rsvp,
                      label: Text('RSVP'),
                      icon: Icon(Icons.flash_on_rounded, size: 17),
                    ),
                    ButtonSegment(
                      value: ReadingMode.timedParagraph,
                      label: Text('Scroll'),
                      icon: Icon(Icons.timer_outlined, size: 17),
                    ),
                  ],
                  selected: {_mode},
                  onSelectionChanged: (sel) {
                    _pause();
                    setState(() => _mode = sel.first);
                  },
                ),
              ),

            // Progress bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: progress),
                  duration: const Duration(milliseconds: 180),
                  builder: (_, val, _) => LinearProgressIndicator(
                    value: _mode == ReadingMode.timedParagraph ? null : val,
                    minHeight: 6,
                    backgroundColor: cs.surfaceContainerHighest,
                  ),
                ),
              ),
            ),

            // Main reader canvas
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: switch (_mode) {
                  ReadingMode.focusWindow => FocusWindowReader(
                      key: const ValueKey('focus'),
                      words: _words,
                      currentIndex: _wordIndex,
                      chunkSize: _chunkSize,
                      fontSize: _fontSize,
                      wordHighlighting: _wordHighlighting,
                      vocabSet: _vocabSet,
                      vocabularyMode: _vocabularyMode,
                      scrollController: _scrollController,
                    ),
                  ReadingMode.rsvp => Center(
                      key: const ValueKey('rsvp'),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          RsvpDisplay(
                            word: _words.isEmpty
                                ? ''
                                : _words[_wordIndex.clamp(0, _words.length - 1)],
                            fontSize: _fontSize,
                            focusPosition: _rsvpFocus,
                            highlightWord: _wordHighlighting,
                          ),
                          const SizedBox(height: 18),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 32),
                            child: Row(
                              children: [
                                Text(
                                  'Focus Position',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                Expanded(
                                  child: Slider(
                                    value: _rsvpFocus,
                                    min: 0.2,
                                    max: 0.5,
                                    onChanged: (v) =>
                                        setState(() => _rsvpFocus = v),
                                  ),
                                ),
                                Text('${(_rsvpFocus * 100).round()}%'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ReadingMode.timedParagraph => SingleChildScrollView(
                      key: const ValueKey('timed'),
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: cs.primaryContainer.withValues(alpha: 0.5),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.timer_rounded,
                                    size: 18, color: cs.primary),
                                const SizedBox(width: 8),
                                Text(
                                  'Elapsed: ${_formatTime(_elapsedSeconds)} · Live ~$_effectiveSessionWpm WPM',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w700, fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          _buildTimedText(cs),
                        ],
                      ),
                    ),
                },
              ),
            ),

            // Control dock
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                border: Border(
                  top: BorderSide(
                    color: cs.outlineVariant.withValues(alpha: 0.45),
                  ),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_mode != ReadingMode.timedParagraph) ...[
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: cs.primaryContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '$_wpm WPM',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: cs.onPrimaryContainer,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Slider(
                            value: _wpm.toDouble(),
                            min: 100,
                            max: 1000,
                            divisions: 90,
                            label: '$_wpm WPM',
                            onChanged: (v) {
                              setState(() => _wpm = v.round());
                              if (_isPlaying) _scheduleNextTick();
                            },
                          ),
                        ),
                        Text(
                          '${_wordIndex + 1}/${_words.length}',
                          style: TextStyle(
                            fontSize: 12,
                            color: cs.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                  ],
                  Row(
                    children: [
                      if (_mode != ReadingMode.timedParagraph) ...[
                        IconButton.filledTonal(
                          tooltip: 'Restart',
                          onPressed: _restart,
                          icon: const Icon(Icons.replay_rounded),
                        ),
                        const SizedBox(width: 6),
                        IconButton.filledTonal(
                          tooltip: 'Back 5 words',
                          onPressed: () => _stepBy(-5),
                          icon: const Icon(Icons.fast_rewind_rounded),
                        ),
                        const SizedBox(width: 8),
                        FilledButton.icon(
                          onPressed: _togglePlay,
                          icon: Icon(
                            _isPlaying
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                          ),
                          label: Text(_isPlaying ? 'Pause' : 'Start'),
                        ),
                        const SizedBox(width: 8),
                        IconButton.filledTonal(
                          tooltip: 'Forward 5 words',
                          onPressed: () => _stepBy(5),
                          icon: const Icon(Icons.fast_forward_rounded),
                        ),
                      ] else ...[
                        Text(
                          '${widget.passage.wordCount} words',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                      const Spacer(),
                      FilledButton.tonalIcon(
                        onPressed: _finishReading,
                        icon: const Icon(Icons.quiz_rounded, size: 18),
                        label: Text(
                          widget.passage.questions.isEmpty ? 'Finish' : 'Quiz',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimedText(ColorScheme cs) {
    if (!_vocabularyMode) {
      return Text(
        widget.passage.body,
        style: TextStyle(fontSize: _fontSize, height: 1.65),
      );
    }
    final words = widget.passage.words;
    return Wrap(
      spacing: 6,
      runSpacing: 8,
      children: words.map((w) {
        final clean = w.toLowerCase().replaceAll(RegExp(r'[^a-z]'), '');
        final isVocab = _vocabSet.contains(clean);
        return Container(
          padding: EdgeInsets.symmetric(horizontal: isVocab ? 5 : 0, vertical: 1),
          decoration: isVocab
              ? BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(6),
                )
              : null,
          child: Text(
            w,
            style: TextStyle(
              fontSize: _fontSize,
              height: 1.5,
              fontWeight: isVocab ? FontWeight.w700 : FontWeight.w400,
              color: cs.onSurface,
            ),
          ),
        );
      }).toList(),
    );
  }
}
