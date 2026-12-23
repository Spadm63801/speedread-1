import 'package:material_ui/material_ui.dart';

/// Signature Moving Focus Window Widget:
/// Displays the full passage with a smoothly animated highlight window gliding
/// across the active word(s), dimming surrounding text for deep focus.
class FocusWindowReader extends StatelessWidget {
  const FocusWindowReader({
    super.key,
    required this.words,
    required this.currentIndex,
    required this.chunkSize,
    required this.fontSize,
    required this.wordHighlighting,
    required this.vocabSet,
    required this.vocabularyMode,
    required this.scrollController,
  });

  final List<String> words;
  final int currentIndex;
  final int chunkSize;
  final double fontSize;
  final bool wordHighlighting;
  final Set<String> vocabSet;
  final bool vocabularyMode;
  final ScrollController scrollController;

  String _clean(String w) =>
      w.toLowerCase().replaceAll(RegExp(r'[^a-z]'), '');

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final endIndex = (currentIndex + chunkSize).clamp(0, words.length);

    return SingleChildScrollView(
      controller: scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Wrap(
        spacing: 6,
        runSpacing: 12,
        children: List.generate(words.length, (i) {
          final isActive = i >= currentIndex && i < endIndex;
          final isPast = i < currentIndex;
          final isVocab = vocabularyMode && vocabSet.contains(_clean(words[i]));

          final Color bgColor;
          if (isActive && wordHighlighting) {
            bgColor = cs.primaryContainer;
          } else if (isVocab) {
            bgColor = Colors.amber.withValues(alpha: 0.28);
          } else {
            bgColor = Colors.transparent;
          }

          final Color textColor;
          if (isActive) {
            textColor = wordHighlighting ? cs.onPrimaryContainer : cs.primary;
          } else if (isVocab) {
            textColor = cs.onSurface;
          } else if (isPast) {
            textColor = cs.onSurface.withValues(alpha: 0.34);
          } else {
            textColor = cs.onSurface.withValues(alpha: 0.56);
          }

          return AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            curve: Curves.easeOutCubic,
            padding: EdgeInsets.symmetric(
              horizontal: isActive ? 8 : 2,
              vertical: isActive ? 4 : 2,
            ),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
              border: isActive && wordHighlighting
                  ? Border.all(
                      color: cs.primary.withValues(alpha: 0.55),
                      width: 1.5,
                    )
                  : isVocab
                      ? Border.all(color: Colors.amber.shade600, width: 1)
                      : null,
              boxShadow: isActive && wordHighlighting
                  ? [
                      BoxShadow(
                        color: cs.primary.withValues(alpha: 0.22),
                        blurRadius: 14,
                        spreadRadius: 1,
                      ),
                    ]
                  : null,
            ),
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 120),
              style: TextStyle(
                fontSize: isActive ? fontSize + 1.5 : fontSize,
                height: 1.45,
                fontWeight: isActive
                    ? FontWeight.w700
                    : (isVocab ? FontWeight.w600 : FontWeight.w400),
                color: textColor,
              ),
              child: Text(words[i]),
            ),
          );
        }),
      ),
    );
  }
}

/// RSVP Reader displaying one word (or short chunk) with adjustable focus
/// position and highlighted ORP (Optimal Recognition Point) focal letter.
class RsvpDisplay extends StatelessWidget {
  const RsvpDisplay({
    super.key,
    required this.word,
    required this.fontSize,
    required this.focusPosition,
    required this.highlightWord,
  });

  final String word;
  final double fontSize;
  final double focusPosition;
  final bool highlightWord;

  int _orpIndex(String text) {
    final len = text.length;
    if (len <= 1) return 0;
    if (len <= 5) return 1;
    if (len <= 9) return 2;
    if (len <= 13) return 3;
    return 4;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final clean = word.trim();
    final idx = _orpIndex(clean);
    final before = clean.isEmpty ? '' : clean.substring(0, idx);
    final focus = clean.isEmpty ? '' : clean[idx];
    final after = clean.length > idx + 1 ? clean.substring(idx + 1) : '';
    final alignmentX = (focusPosition - 0.5) * 2.0;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 44),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: cs.primary.withValues(alpha: 0.35),
          width: 1.8,
        ),
        boxShadow: [
          BoxShadow(
            color: cs.primary.withValues(alpha: 0.12),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top focus reticle guide
          Align(
            alignment: Alignment(alignmentX, 0),
            child: Container(
              width: 3,
              height: 16,
              decoration: BoxDecoration(
                color: cs.error,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: fontSize * 2.3,
            width: double.infinity,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 70),
              child: Align(
                key: ValueKey(clean),
                alignment: Alignment(alignmentX, 0),
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: fontSize + 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.4,
                      color: cs.onSurface,
                    ),
                    children: [
                      TextSpan(text: before),
                      TextSpan(
                        text: focus,
                        style: TextStyle(
                          color: highlightWord ? cs.error : cs.primary,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      TextSpan(text: after),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          // Bottom focus reticle guide
          Align(
            alignment: Alignment(alignmentX, 0),
            child: Container(
              width: 3,
              height: 16,
              decoration: BoxDecoration(
                color: cs.error,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
