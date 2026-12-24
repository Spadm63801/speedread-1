import 'package:material_ui/material_ui.dart';

/// High-graphic Moving Focus Window Widget:
/// Displays the full passage inside a sleek reading stage with a glowing
/// animated focus window gliding across the active word(s).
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final endIndex = (currentIndex + chunkSize).clamp(0, words.length);

    return Container(
      margin: const EdgeInsets.fromLTRB(14, 12, 14, 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF0F172A), const Color(0xFF090E1A)]
              : [Colors.white, const Color(0xFFF4F6FE)],
        ),
        border: Border.all(
          color: cs.primary.withValues(alpha: isDark ? 0.28 : 0.16),
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: cs.primary.withValues(alpha: isDark ? 0.18 : 0.08),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: SingleChildScrollView(
        controller: scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 26),
        child: Wrap(
          spacing: 6,
          runSpacing: 13,
          children: List.generate(words.length, (i) {
            final isActive = i >= currentIndex && i < endIndex;
            final isPast = i < currentIndex;
            final isVocab = vocabularyMode && vocabSet.contains(_clean(words[i]));

            final Gradient? activeGradient = isActive && wordHighlighting
                ? LinearGradient(
                    colors: [cs.primary, cs.tertiary],
                  )
                : null;

            final Color textColor;
            if (isActive) {
              textColor = wordHighlighting ? Colors.white : cs.primary;
            } else if (isVocab) {
              textColor = isDark ? Colors.amber.shade200 : Colors.amber.shade900;
            } else if (isPast) {
              textColor = cs.onSurface.withValues(alpha: 0.28);
            } else {
              textColor = cs.onSurface.withValues(alpha: 0.56);
            }

            return AnimatedContainer(
              duration: const Duration(milliseconds: 140),
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.symmetric(
                horizontal: isActive ? 10 : (isVocab ? 5 : 2),
                vertical: isActive ? 4 : 2,
              ),
              decoration: BoxDecoration(
                gradient: activeGradient,
                color: activeGradient == null
                    ? (isVocab
                        ? Colors.amber.withValues(alpha: 0.22)
                        : Colors.transparent)
                    : null,
                borderRadius: BorderRadius.circular(12),
                border: isVocab && !isActive
                    ? Border.all(
                        color: Colors.amber.withValues(alpha: 0.7), width: 1)
                    : null,
                boxShadow: isActive && wordHighlighting
                    ? [
                        BoxShadow(
                          color: cs.primary.withValues(alpha: 0.48),
                          blurRadius: 18,
                          spreadRadius: 1,
                        ),
                      ]
                    : null,
              ),
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 120),
                style: TextStyle(
                  fontSize: isActive ? fontSize + 2 : fontSize,
                  height: 1.45,
                  fontWeight: isActive
                      ? FontWeight.w800
                      : (isVocab ? FontWeight.w600 : FontWeight.w400),
                  color: textColor,
                ),
                child: Text(words[i]),
              ),
            );
          }),
        ),
      ),
    );
  }
}

/// High-graphic RSVP Reader with luminous focal reticle and smooth animated
/// word display.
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final clean = word.trim();
    final idx = _orpIndex(clean);
    final before = clean.isEmpty ? '' : clean.substring(0, idx);
    final focus = clean.isEmpty ? '' : clean[idx];
    final after = clean.length > idx + 1 ? clean.substring(idx + 1) : '';
    final alignmentX = (focusPosition - 0.5) * 2.0;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 46),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: RadialGradient(
          radius: 1.15,
          colors: isDark
              ? [const Color(0xFF1A2340), const Color(0xFF0A0F1D)]
              : [Colors.white, const Color(0xFFEEF2FF)],
        ),
        border: Border.all(
          color: cs.primary.withValues(alpha: 0.45),
          width: 1.8,
        ),
        boxShadow: [
          BoxShadow(
            color: cs.primary.withValues(alpha: isDark ? 0.34 : 0.16),
            blurRadius: 34,
            spreadRadius: 2,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment(alignmentX, 0),
            child: Container(
              width: 3.5,
              height: 18,
              decoration: BoxDecoration(
                color: cs.error,
                borderRadius: BorderRadius.circular(3),
                boxShadow: [
                  BoxShadow(
                    color: cs.error.withValues(alpha: 0.6),
                    blurRadius: 10,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Divider(color: cs.primary.withValues(alpha: 0.14), height: 1),
          const SizedBox(height: 18),
          SizedBox(
            height: fontSize * 2.35,
            width: double.infinity,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 65),
              child: Align(
                key: ValueKey(clean),
                alignment: Alignment(alignmentX, 0),
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: fontSize + 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.6,
                      color: cs.onSurface,
                    ),
                    children: [
                      TextSpan(text: before),
                      TextSpan(
                        text: focus,
                        style: TextStyle(
                          color: highlightWord ? cs.error : cs.primary,
                          fontWeight: FontWeight.w900,
                          shadows: [
                            Shadow(
                              color: (highlightWord ? cs.error : cs.primary)
                                  .withValues(alpha: 0.55),
                              blurRadius: 12,
                            ),
                          ],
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
          Divider(color: cs.primary.withValues(alpha: 0.14), height: 1),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment(alignmentX, 0),
            child: Container(
              width: 3.5,
              height: 18,
              decoration: BoxDecoration(
                color: cs.error,
                borderRadius: BorderRadius.circular(3),
                boxShadow: [
                  BoxShadow(
                    color: cs.error.withValues(alpha: 0.6),
                    blurRadius: 10,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
