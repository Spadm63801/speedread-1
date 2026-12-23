import 'dart:math';

import '../models/models.dart';

class AiPassageGenerator {
  static const List<String> topics = [
    'Science',
    'Business',
    'History',
    'Technology',
    'Psychology',
    'Space',
    'Health',
  ];

  static Passage generate({
    required String topic,
    required Difficulty difficulty,
  }) {
    final seed = DateTime.now().millisecondsSinceEpoch;
    final rng = Random(seed);
    final id = 'ai-${topic.toLowerCase()}-$seed';

    switch (topic) {
      case 'Science':
        return _build(
          id: id,
          topic: topic,
          difficulty: difficulty,
          title: 'Bioluminescent Signaling in Nature (${difficulty.label})',
          body:
              'Across pitch-black ocean trenches and humid forest floors, living organisms generate cold light through precise enzymatic reactions. '
              'In most species, a molecule called luciferin oxidizes rapidly when catalyzed by luciferase, releasing nearly all energy as visible photons rather than heat. '
              'Fireflies choreograph synchronized flashes to locate compatible mates, while midwater squid deploy counter-illumination to vanish against faint moonlight overhead. '
              'By studying these luminous pathways, bioengineers now craft sensitive cellular markers that illuminate disease progression in real time. '
              'Nature’s quiet chemistry continues to inspire instruments far cleaner than conventional synthetic dyes.',
          vocab: const [
            VocabWord(
              word: 'catalyzed',
              partOfSpeech: 'verb',
              definition: 'Accelerated in a chemical reaction by an enzyme or catalyst.',
            ),
            VocabWord(
              word: 'synchronized',
              partOfSpeech: 'adjective',
              definition: 'Occurring together at the same rate or exact time.',
            ),
          ],
          questions: [
            QuizQuestion(
              id: '$id-1',
              prompt: 'Which molecule oxidizes to produce biological light?',
              options: ['Luciferin', 'Hemoglobin', 'Glucose', 'Keratin'],
              correctIndex: 0,
              explanation: 'Luciferin reacts with oxygen and luciferase to emit photons.',
            ),
            QuizQuestion(
              id: '$id-2',
              prompt: 'Why do midwater squid use counter-illumination?',
              options: [
                'To warm their tentacles',
                'To blend against faint moonlight from above',
                'To burn predators',
                'To navigate by magnetism',
              ],
              correctIndex: 1,
              explanation: 'Matching overhead brightness conceals their silhouette.',
            ),
            QuizQuestion(
              id: '$id-3',
              prompt: 'How do bioengineers apply bioluminescent pathways?',
              options: [
                'As sensitive cellular markers',
                'As concrete reinforcement',
                'As rocket propellant',
                'As acoustic speakers',
              ],
              correctIndex: 0,
              explanation: 'Luminous markers track biological processes inside cells.',
            ),
          ],
        );

      case 'Business':
        return _build(
          id: id,
          topic: topic,
          difficulty: difficulty,
          title: 'Designing Resilient Product Loops (${difficulty.label})',
          body:
              'High-performing teams rarely rely on one-off marketing spikes to sustain long-term momentum. '
              'Instead, they architect compounding feedback loops where every completed user action naturally improves the next experience. '
              'Clear onboarding trims early friction so newcomers reach their first meaningful milestone within minutes instead of days. '
              'Weekly cohorts reveal whether updates genuinely deepen retention or merely shift surface clicks around the interface. '
              'Organizations that pair rapid experimentation with disciplined listening consistently earn trust while competitors chase fleeting trends.',
          vocab: const [
            VocabWord(
              word: 'cohorts',
              partOfSpeech: 'noun',
              definition: 'Groups of users sharing a common starting period or trait.',
            ),
            VocabWord(
              word: 'retention',
              partOfSpeech: 'noun',
              definition: 'The continued use of a product or service over time.',
            ),
          ],
          questions: [
            QuizQuestion(
              id: '$id-1',
              prompt: 'What do high-performing teams build instead of relying only on spikes?',
              options: [
                'Compounding feedback loops',
                'Larger print billboards',
                'Longer waiting lists',
                'Complex legal menus',
              ],
              correctIndex: 0,
              explanation: 'Feedback loops make each user action strengthen the experience.',
            ),
            QuizQuestion(
              id: '$id-2',
              prompt: 'What is the purpose of clear onboarding?',
              options: [
                'Increase passwords required',
                'Help newcomers reach a first milestone quickly',
                'Hide core features completely',
                'Delay usage for a week',
              ],
              correctIndex: 1,
              explanation: 'Reducing friction accelerates early value discovery.',
            ),
            QuizQuestion(
              id: '$id-3',
              prompt: 'What do weekly cohorts help measure?',
              options: [
                'Office chair height',
                'Whether updates deepen real retention',
                'Shipping container color',
                'Keyboard brightness',
              ],
              correctIndex: 1,
              explanation: 'Cohorts separate lasting retention gains from temporary spikes.',
            ),
          ],
        );

      case 'History':
        return _build(
          id: id,
          topic: topic,
          difficulty: difficulty,
          title: 'The Library That Mapped the Sky (${difficulty.label})',
          body:
              'Centuries before modern telescopes existed, scholars gathered in bustling Mediterranean observatories to catalog constellations and calculate planetary motion. '
              'Copying manuscripts by hand required extraordinary patience, yet each translation preserved mathematical tables and geometric proofs for future generations. '
              'Astronomers combined brass astrolabes with naked-eye sightings to refine calendars essential for agriculture and ocean voyages. '
              'When coastal cities exchanged scholars and instruments, measurement accuracy improved steadily across kingdoms and languages. '
              'Durable institutions of learning transformed fragile individual discoveries into shared human knowledge.',
          vocab: const [
            VocabWord(
              word: 'astrolabes',
              partOfSpeech: 'noun',
              definition: 'Historical instruments used to measure the altitude of stars.',
            ),
            VocabWord(
              word: 'manuscripts',
              partOfSpeech: 'noun',
              definition: 'Documents written by hand before printing became widespread.',
            ),
          ],
          questions: [
            QuizQuestion(
              id: '$id-1',
              prompt: 'Why were refined calendars essential in ancient societies?',
              options: [
                'Agriculture and ocean voyages',
                'Video streaming schedules',
                'Airplane boarding times',
                'Stock tickers',
              ],
              correctIndex: 0,
              explanation: 'Accurate calendars guided planting seasons and maritime travel.',
            ),
            QuizQuestion(
              id: '$id-2',
              prompt: 'What instrument did astronomers pair with naked-eye sightings?',
              options: ['Microscopes', 'Brass astrolabes', 'Laser pointers', 'Barometers'],
              correctIndex: 1,
              explanation: 'Brass astrolabes measured angles of celestial bodies.',
            ),
            QuizQuestion(
              id: '$id-3',
              prompt: 'How did discoveries survive across generations?',
              options: [
                'By hand-copied manuscripts and translation',
                'Through rumor alone',
                'By locking books in vaults',
                'Through weather forecasts',
              ],
              correctIndex: 0,
              explanation: 'Scribes and translators preserved and spread mathematical records.',
            ),
          ],
        );

      default:
        final variant = rng.nextInt(100);
        return _build(
          id: id,
          topic: topic,
          difficulty: difficulty,
          title: 'Frontiers of $topic #$variant',
          body:
              'Modern breakthroughs in $topic emerge when curious practitioners combine careful observation with disciplined experimentation. '
              'Rather than treating textbooks as final verdicts, researchers test small hypotheses against real-world evidence and refine their mental models continuously. '
              'Visual thinking, structured summaries, and rapid reading allow professionals to survey emerging literature without losing nuance. '
              'When teams collaborate across backgrounds, overlooked patterns surface quickly and guide smarter long-term decisions. '
              'Sustained mastery in $topic grows out of daily practice, reflective questioning, and transparent feedback.',
          vocab: const [
            VocabWord(
              word: 'hypotheses',
              partOfSpeech: 'noun',
              definition: 'Proposed explanations made on limited evidence as a starting point for investigation.',
            ),
            VocabWord(
              word: 'nuance',
              partOfSpeech: 'noun',
              definition: 'A subtle distinction in meaning, tone, or detail.',
            ),
          ],
          questions: [
            QuizQuestion(
              id: '$id-1',
              prompt: 'How do researchers improve their mental models?',
              options: [
                'Testing small hypotheses against real evidence',
                'Avoiding all feedback',
                'Memorizing headlines only',
                'Guessing without data',
              ],
              correctIndex: 0,
              explanation: 'Empirical testing continuously refines understanding.',
            ),
            QuizQuestion(
              id: '$id-2',
              prompt: 'What happens when diverse teams collaborate?',
              options: [
                'Progress stops completely',
                'Overlooked patterns surface quickly',
                'Data disappears',
                'All goals shrink',
              ],
              correctIndex: 1,
              explanation: 'Varied perspectives reveal insights missed by single viewpoints.',
            ),
            QuizQuestion(
              id: '$id-3',
              prompt: 'What sustains mastery over time?',
              options: [
                'Daily practice, questioning, and feedback',
                'A single afternoon workshop',
                'Ignoring mistakes',
                'Avoiding reading',
              ],
              correctIndex: 0,
              explanation: 'Consistent reflection and practice drive durable expertise.',
            ),
          ],
        );
    }
  }

  static Passage _build({
    required String id,
    required String topic,
    required Difficulty difficulty,
    required String title,
    required String body,
    required List<VocabWord> vocab,
    required List<QuizQuestion> questions,
  }) {
    return Passage(
      id: id,
      title: title,
      category: topic,
      difficulty: difficulty,
      body: body,
      vocabulary: vocab,
      questions: questions,
      isCustom: true,
      isAiGenerated: true,
    );
  }
}
