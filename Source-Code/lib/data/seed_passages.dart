import '../models/models.dart';

const List<Passage> kSeedPassages = [
  // BEGINNER (3)
  Passage(
    id: 'beg-morning-habit',
    title: 'The Power of Morning Habits',
    category: 'Lifestyle',
    difficulty: Difficulty.beginner,
    body:
        'Starting the day with a calm routine shapes how you think and feel for hours. '
        'Instead of checking messages right away, try drinking a glass of water and taking five slow breaths. '
        'Short reading sessions in the morning wake up the mind gently without creating stress. '
        'Even ten minutes of focused reading helps build vocabulary, sharpen memory, and improve patience. '
        'Over a full month, those quiet minutes add up to several finished chapters and a clearer daily rhythm. '
        'Small, repeatable actions matter far more than rare bursts of extreme effort.',
    vocabulary: [
      VocabWord(
        word: 'routine',
        partOfSpeech: 'noun',
        definition: 'A sequence of actions regularly followed.',
      ),
      VocabWord(
        word: 'patience',
        partOfSpeech: 'noun',
        definition: 'The capacity to accept delay or effort without frustration.',
      ),
      VocabWord(
        word: 'rhythm',
        partOfSpeech: 'noun',
        definition: 'A regular, repeated pattern of movement or activity.',
      ),
    ],
    questions: [
      QuizQuestion(
        id: 'bmh-1',
        prompt: 'What does the passage suggest instead of checking messages first?',
        options: [
          'Drinking water and taking slow breaths',
          'Running five miles immediately',
          'Writing a long email to friends',
          'Skipping breakfast to save time',
        ],
        correctIndex: 0,
        explanation:
            'The passage recommends drinking a glass of water and taking five slow breaths.',
      ),
      QuizQuestion(
        id: 'bmh-2',
        prompt: 'How many minutes of focused reading are suggested as a good start?',
        options: ['Two minutes', 'Ten minutes', 'Forty-five minutes', 'Two hours'],
        correctIndex: 1,
        explanation: 'It notes that even ten minutes of focused reading builds key skills.',
      ),
      QuizQuestion(
        id: 'bmh-3',
        prompt: 'What matters more than rare bursts of extreme effort?',
        options: [
          'Expensive equipment',
          'Small, repeatable actions',
          'Reading only on weekends',
          'Speed without understanding',
        ],
        correctIndex: 1,
        explanation:
            'Consistency through small, repeatable actions produces lasting results.',
      ),
    ],
  ),
  Passage(
    id: 'beg-ocean-light',
    title: 'Sunlight Beneath the Waves',
    category: 'Science',
    difficulty: Difficulty.beginner,
    body:
        'When sunlight hits the ocean surface, different colors travel to different depths. '
        'Red light disappears first, often within the top ten meters of water. '
        'Orange and yellow fade next, leaving only blue and green to shine deeper below. '
        'Because blue light travels the farthest, the open sea looks bright blue from above and from underwater. '
        'Many deep-sea fish are actually bright red, which looks completely dark and invisible in deep water. '
        'Nature uses physics in clever ways to help creatures hide and survive.',
    vocabulary: [
      VocabWord(
        word: 'surface',
        partOfSpeech: 'noun',
        definition: 'The uppermost layer of a body of water or object.',
      ),
      VocabWord(
        word: 'invisible',
        partOfSpeech: 'adjective',
        definition: 'Unable to be seen by the eye.',
      ),
    ],
    questions: [
      QuizQuestion(
        id: 'bol-1',
        prompt: 'Which color of light disappears first underwater?',
        options: ['Blue', 'Green', 'Red', 'Violet'],
        correctIndex: 2,
        explanation: 'Red light is absorbed first within the top ten meters.',
      ),
      QuizQuestion(
        id: 'bol-2',
        prompt: 'Why does the ocean look blue?',
        options: [
          'Blue paint dissolves in salt water',
          'Blue light travels farthest into the sea',
          'Fish reflect only blue light',
          'Clouds dye the water blue',
        ],
        correctIndex: 1,
        explanation: 'Blue light penetrates deeper than other visible colors.',
      ),
      QuizQuestion(
        id: 'bol-3',
        prompt: 'Why are many deep-sea fish bright red?',
        options: [
          'To attract tourists',
          'To stay warm near vents',
          'Red looks dark and hidden in deep water',
          'To glow brightly in the dark',
        ],
        correctIndex: 2,
        explanation: 'Without red wavelengths present, red fish appear dark and camouflaged.',
      ),
    ],
  ),
  Passage(
    id: 'beg-honeybees',
    title: 'How Bees Map Flowers',
    category: 'Nature',
    difficulty: Difficulty.beginner,
    body:
        'Honeybees do not wander randomly when they leave the hive in search of nectar. '
        'When a scout bee discovers a rich patch of flowers, it flies straight back home to share the news. '
        'Inside the dark hive, the bee performs a careful figure-eight pattern called the waggle dance. '
        'The angle of the dance tells other bees the direction of the flowers relative to the sun. '
        'The duration of the waggle shows how far away the food source is located. '
        'Working together as a team lets the entire colony gather food efficiently every sunny day.',
    vocabulary: [
      VocabWord(
        word: 'nectar',
        partOfSpeech: 'noun',
        definition: 'A sugary fluid produced by flowers that attracts insects.',
      ),
      VocabWord(
        word: 'colony',
        partOfSpeech: 'noun',
        definition: 'A group of organisms of the same species living closely together.',
      ),
      VocabWord(
        word: 'efficiently',
        partOfSpeech: 'adverb',
        definition: 'In a way that achieves maximum output with minimal wasted effort.',
      ),
    ],
    questions: [
      QuizQuestion(
        id: 'bhb-1',
        prompt: 'What is the figure-eight pattern bees perform called?',
        options: ['Circle spin', 'Waggle dance', 'Hive march', 'Sun jump'],
        correctIndex: 1,
        explanation: 'Scout bees perform the waggle dance to communicate flower locations.',
      ),
      QuizQuestion(
        id: 'bhb-2',
        prompt: 'What does the angle of the dance communicate?',
        options: [
          'How sweet the nectar tastes',
          'Direction relative to the sun',
          'The temperature outside',
          'How many bees are awake',
        ],
        correctIndex: 1,
        explanation: 'The dance angle points toward the food relative to the sun.',
      ),
      QuizQuestion(
        id: 'bhb-3',
        prompt: 'What does the duration of the waggle show?',
        options: [
          'Distance to the flowers',
          'Size of the hive',
          'Color of the petals',
          'Age of the queen',
        ],
        correctIndex: 0,
        explanation: 'Longer waggles indicate greater distance from the hive.',
      ),
    ],
  ),

  // INTERMEDIATE (3)
  Passage(
    id: 'int-subvocalization',
    title: 'Moving Beyond Subvocalization',
    category: 'Reading Science',
    difficulty: Difficulty.intermediate,
    body:
        'Most adults silently pronounce every word in their mind while reading, a habit known as subvocalization. '
        'Because inner speech moves at roughly the same pace as spoken conversation, it caps reading speed near 250 words per minute. '
        'Yet the human visual system can recognize whole word shapes and phrases much faster than the mouth can form sounds. '
        'Speed-reading trainers use moving focus windows and rhythmic pacing to encourage the eyes to glide across clusters of words instead of stalling on syllables. '
        'The goal is not to erase comprehension, but to quiet unnecessary vocal rehearsal on familiar words. '
        'When a dense technical phrase appears, skilled readers smoothly slow down, absorb the meaning, and then accelerate again.',
    vocabulary: [
      VocabWord(
        word: 'subvocalization',
        partOfSpeech: 'noun',
        definition: 'The internal speech habit of silently sounding out words while reading.',
      ),
      VocabWord(
        word: 'rhythmic',
        partOfSpeech: 'adjective',
        definition: 'Having a steady, regular beat or recurring tempo.',
      ),
      VocabWord(
        word: 'accelerate',
        partOfSpeech: 'verb',
        definition: 'To increase in speed or rate of progress.',
      ),
    ],
    questions: [
      QuizQuestion(
        id: 'isv-1',
        prompt: 'Where does subvocalization typically cap reading speed?',
        options: ['100 WPM', '250 WPM', '600 WPM', '950 WPM'],
        correctIndex: 1,
        explanation: 'Inner speech keeps pace with spoken conversation, near 250 WPM.',
      ),
      QuizQuestion(
        id: 'isv-2',
        prompt: 'What do moving focus windows encourage the eyes to do?',
        options: [
          'Re-read every sentence twice',
          'Spell out words letter by letter',
          'Glide across clusters of words smoothly',
          'Close briefly between paragraphs',
        ],
        correctIndex: 2,
        explanation: 'Pacing tools train the eyes to sweep smoothly across word groups.',
      ),
      QuizQuestion(
        id: 'isv-3',
        prompt: 'How do skilled readers handle dense technical phrases?',
        options: [
          'They skip them completely',
          'They slow down briefly, understand, and speed back up',
          'They read them backwards',
          'They maintain 1,000 WPM regardless',
        ],
        correctIndex: 1,
        explanation: 'Flexible pacing is a hallmark of strong reading comprehension.',
      ),
      QuizQuestion(
        id: 'isv-4',
        prompt: 'Why can reading move faster than speech?',
        options: [
          'The visual system recognizes word shapes rapidly',
          'Spoken words have extra letters',
          'Eyes skip all vowels automatically',
          'Memory ignores grammar rules',
        ],
        correctIndex: 0,
        explanation: 'Visual recognition operates significantly faster than vocal rehearsal.',
      ),
    ],
  ),
  Passage(
    id: 'int-compound-learning',
    title: 'Compounding Knowledge Over Time',
    category: 'Business',
    difficulty: Difficulty.intermediate,
    body:
        'Financial investors praise compound interest because small gains generate future gains on top of themselves. '
        'Knowledge behaves in a remarkably similar manner when ideas from different fields begin to intersect. '
        'Reading about psychology strengthens your grasp of marketing, while understanding history sharpens your judgment about modern technology cycles. '
        'Every core concept acts like a mental hook that makes the next related fact far easier to retain and recall. '
        'Professionals who cultivate a disciplined daily reading habit often discover unconventional solutions precisely because their mental library spans multiple disciplines. '
        'Over five years, consistent curiosity creates a durable advantage that hurried cramming can never replicate.',
    vocabulary: [
      VocabWord(
        word: 'intersect',
        partOfSpeech: 'verb',
        definition: 'To meet, cross, or overlap with one another.',
      ),
      VocabWord(
        word: 'unconventional',
        partOfSpeech: 'adjective',
        definition: 'Not bound by standard or traditional patterns.',
      ),
      VocabWord(
        word: 'durable',
        partOfSpeech: 'adjective',
        definition: 'Able to withstand time and pressure; long-lasting.',
      ),
    ],
    questions: [
      QuizQuestion(
        id: 'icl-1',
        prompt: 'What financial idea is knowledge compared to in the passage?',
        options: ['Inflation', 'Compound interest', 'Tax deductions', 'Short selling'],
        correctIndex: 1,
        explanation: 'The author compares compounding knowledge directly to compound interest.',
      ),
      QuizQuestion(
        id: 'icl-2',
        prompt: 'Why does cross-disciplinary reading help solve problems?',
        options: [
          'It creates mental hooks and unconventional solutions',
          'It reduces the need for sleep',
          'It eliminates all uncertainty',
          'It memorizes exact page numbers',
        ],
        correctIndex: 0,
        explanation: 'Connecting ideas across fields generates creative and durable insights.',
      ),
      QuizQuestion(
        id: 'icl-3',
        prompt: 'What can hurried cramming never replicate?',
        options: [
          'Short-term test anxiety',
          'A durable five-year advantage from curiosity',
          'Typing speed on keyboards',
          'Highlighting every line in yellow',
        ],
        correctIndex: 1,
        explanation: 'Long-term consistent reading builds lasting knowledge structures.',
      ),
    ],
  ),
  Passage(
    id: 'int-silk-road',
    title: 'Networks of the Ancient Silk Road',
    category: 'History',
    difficulty: Difficulty.intermediate,
    body:
        'The Silk Road was never a single paved highway stretching across Eurasia; it was a shifting web of caravan trails, desert oases, and maritime ports. '
        'Merchants carried far more than bolts of shimmering silk and aromatic spices between East Asia and the Mediterranean. '
        'Along those same routes traveled papermaking methods, astronomical tables, architectural motifs, and philosophical traditions. '
        'Few individual traders ever completed the entire journey from end to end, relying instead on regional relays of middlemen and translators. '
        'Cities located at key crossroads thrived because they offered fresh water, secure warehouses, and vibrant marketplaces. '
        'In many ways, these ancient trade corridors functioned as an early precursor to our interconnected global economy.',
    vocabulary: [
      VocabWord(
        word: 'maritime',
        partOfSpeech: 'adjective',
        definition: 'Connected with the sea, navigation, or ocean trade.',
      ),
      VocabWord(
        word: 'vibrant',
        partOfSpeech: 'adjective',
        definition: 'Full of energy, activity, and life.',
      ),
      VocabWord(
        word: 'precursor',
        partOfSpeech: 'noun',
        definition: 'A forerunner that comes before and leads to a later development.',
      ),
    ],
    questions: [
      QuizQuestion(
        id: 'isr-1',
        prompt: 'How does the passage describe the structure of the Silk Road?',
        options: [
          'A single stone highway',
          'A shifting web of trails, oases, and ports',
          'An underground tunnel network',
          'A canal built by one empire',
        ],
        correctIndex: 1,
        explanation: 'It consisted of interconnected caravan routes and sea ports.',
      ),
      QuizQuestion(
        id: 'isr-2',
        prompt: 'Aside from goods, what else moved along these routes?',
        options: [
          'Only gold coins',
          'Ideas, papermaking, astronomy, and philosophy',
          'Modern locomotives',
          'Nothing beyond spices',
        ],
        correctIndex: 1,
        explanation: 'Technology, science, and culture traveled alongside trade goods.',
      ),
      QuizQuestion(
        id: 'isr-3',
        prompt: 'How did most merchants complete trade across Eurasia?',
        options: [
          'Flying non-stop',
          'Using regional relays of middlemen',
          'Traveling completely alone for decades',
          'Only trading during winter storms',
        ],
        correctIndex: 1,
        explanation: 'Very few traders traveled the entire length; relays bridged regions.',
      ),
    ],
  ),

  // ADVANCED (3)
  Passage(
    id: 'adv-cognitive-load',
    title: 'Managing Cognitive Load in Deep Work',
    category: 'Psychology',
    difficulty: Difficulty.advanced,
    body:
        'Working memory serves as the brain’s temporary scratchpad, yet experimental studies consistently demonstrate its remarkably narrow capacity. '
        'Cognitive load theory distinguishes between intrinsic load, which reflects the inherent complexity of the material, and extraneous load, which stems from poor presentation or environmental interruptions. '
        'When a digital interface bombards readers with flashing badges, fragmented columns, and competing alerts, extraneous load quickly crowds out genuine synthesis. '
        'Distraction-free focus modes counter this bottleneck by stripping away peripheral clutter so mental bandwidth converges strictly on semantic integration. '
        'Furthermore, pairing deliberate reading intervals with brief active recall consolidates fragile working-memory traces into resilient long-term schemas. '
        'High-speed comprehension therefore emerges less from frantic eye velocity and more from disciplined orchestration of attention.',
    vocabulary: [
      VocabWord(
        word: 'intrinsic',
        partOfSpeech: 'adjective',
        definition: 'Belonging naturally to the essential nature of something.',
      ),
      VocabWord(
        word: 'extraneous',
        partOfSpeech: 'adjective',
        definition: 'Irrelevant or unrelated to the subject being dealt with.',
      ),
      VocabWord(
        word: 'synthesis',
        partOfSpeech: 'noun',
        definition: 'Combining separate ideas into a coherent whole.',
      ),
    ],
    questions: [
      QuizQuestion(
        id: 'acl-1',
        prompt: 'What causes extraneous cognitive load?',
        options: [
          'The core difficulty of the topic',
          'Poor presentation and environmental interruptions',
          'Sufficient sleep before studying',
          'Taking structured breaks',
        ],
        correctIndex: 1,
        explanation: 'Extraneous load comes from unnecessary distractions and cluttered design.',
      ),
      QuizQuestion(
        id: 'acl-2',
        prompt: 'How do distraction-free focus modes help comprehension?',
        options: [
          'They triple the font weight randomly',
          'They strip peripheral clutter so attention focuses on meaning',
          'They remove every verb from sentences',
          'They replace reading with background music',
        ],
        correctIndex: 1,
        explanation: 'Removing clutter preserves working memory for semantic integration.',
      ),
      QuizQuestion(
        id: 'acl-3',
        prompt: 'What strengthens fragile working-memory traces into long-term schemas?',
        options: [
          'Passive highlighting',
          'Brief active recall paired with reading',
          'Constant tab switching',
          'Reading in loud crowds',
        ],
        correctIndex: 1,
        explanation: 'Active recall consolidates newly read information into durable memory.',
      ),
      QuizQuestion(
        id: 'acl-4',
        prompt: 'According to the author, high-speed comprehension depends mainly on what?',
        options: [
          'Frantic eye velocity alone',
          'Disciplined orchestration of attention',
          'Ignoring punctuation completely',
          'Memorizing dictionary order',
        ],
        correctIndex: 1,
        explanation: 'Managing attention cleanly drives both speed and understanding.',
      ),
    ],
  ),
  Passage(
    id: 'adv-quantum-sensing',
    title: 'Precision Measurement with Quantum Sensors',
    category: 'Technology',
    difficulty: Difficulty.advanced,
    body:
        'While quantum computing dominates popular headlines, quantum sensing represents one of the earliest practical breakthroughs of second-generation quantum engineering. '
        'By exploiting delicate properties such as superposition and entanglement, atomic magnetometers and optical lattice clocks measure magnetic fields, gravity, and time with unprecedented fidelity. '
        'An optical clock can run for billions of years without drifting by even a single second, enabling tighter synchronization across satellite navigation and telecommunications networks. '
        'In medicine, compact quantum magnetometers detect faint neural currents without requiring bulky cryogenic cooling, opening doors to wearable brain imaging. '
        'Geologists similarly deploy quantum gravimeters to map subterranean aquifers, volcanic magma chambers, and buried infrastructure with remarkable spatial resolution. '
        'As fabrication costs decline, these instruments promise to render previously imperceptible physical phenomena routinely observable.',
    vocabulary: [
      VocabWord(
        word: 'fidelity',
        partOfSpeech: 'noun',
        definition: 'The degree of exactness and accuracy with which something is measured or reproduced.',
      ),
      VocabWord(
        word: 'subterranean',
        partOfSpeech: 'adjective',
        definition: 'Existing or occurring beneath the Earth’s surface.',
      ),
      VocabWord(
        word: 'imperceptible',
        partOfSpeech: 'adjective',
        definition: 'So slight or subtle as to be impossible to detect normally.',
      ),
    ],
    questions: [
      QuizQuestion(
        id: 'aqs-1',
        prompt: 'Which quantum properties do these sensors exploit?',
        options: [
          'Friction and buoyancy',
          'Superposition and entanglement',
          'Conduction and convection',
          'Erosion and deposition',
        ],
        correctIndex: 1,
        explanation: 'Quantum sensors leverage superposition and entanglement for precision.',
      ),
      QuizQuestion(
        id: 'aqs-2',
        prompt: 'What medical advantage do compact quantum magnetometers offer?',
        options: [
          'They cure broken bones directly',
          'They detect faint neural currents without bulky cooling',
          'They eliminate all surgical training',
          'They replace every blood test',
        ],
        correctIndex: 1,
        explanation: 'They measure subtle brain signals without requiring cryogenic equipment.',
      ),
      QuizQuestion(
        id: 'aqs-3',
        prompt: 'What do geologists map using quantum gravimeters?',
        options: [
          'Ocean tides on Mars',
          'Subterranean aquifers and magma chambers',
          'Tree leaf pigments',
          'Radio station playlists',
        ],
        correctIndex: 1,
        explanation: 'Tiny gravity variations reveal underground water and geological formations.',
      ),
    ],
  ),
  Passage(
    id: 'adv-urban-microclimate',
    title: 'Redesigning Cities Against Urban Heat',
    category: 'Environment',
    difficulty: Difficulty.advanced,
    body:
        'Rapidly expanding metropolises frequently experience the urban heat island effect, where dense asphalt, dark rooftops, and waste heat elevate local temperatures several degrees above surrounding countryside. '
        'This thermal disparity intensifies peak electricity demand, degrades air quality, and disproportionately burdens vulnerable neighborhoods lacking tree canopy. '
        'Progressive urban planners now combine passive architectural remedies with living infrastructure to rebalance municipal microclimates. '
        'Reflective cool pavements, vegetated green roofs, and shaded pedestrian corridors interrupt heat absorption while slowing stormwater runoff during severe cloudbursts. '
        'Crucially, orienting new street canyons to capture prevailing evening breezes flushes trapped warmth naturally without incurring additional carbon emissions. '
        'Designing cooler cities thus exemplifies how ecological literacy and pragmatic engineering reinforce one another.',
    vocabulary: [
      VocabWord(
        word: 'disparity',
        partOfSpeech: 'noun',
        definition: 'A noticeable difference or inequality between two conditions.',
      ),
      VocabWord(
        word: 'microclimate',
        partOfSpeech: 'noun',
        definition: 'The localized climate conditions of a small, specific area.',
      ),
      VocabWord(
        word: 'pragmatic',
        partOfSpeech: 'adjective',
        definition: 'Dealing with problems sensibly and realistically.',
      ),
    ],
    questions: [
      QuizQuestion(
        id: 'aum-1',
        prompt: 'What drives the urban heat island effect?',
        options: [
          'Excessive park fountains',
          'Dense asphalt, dark roofs, and waste heat',
          'Overuse of bicycles',
          'Deep underground subways alone',
        ],
        correctIndex: 1,
        explanation: 'Heat-absorbing materials and waste heat trap warmth inside cities.',
      ),
      QuizQuestion(
        id: 'aum-2',
        prompt: 'Besides cooling, what benefit do vegetated roofs provide?',
        options: [
          'They speed up highway traffic',
          'They slow stormwater runoff during heavy rain',
          'They block sunlight from reaching solar farms',
          'They increase asphalt density',
        ],
        correctIndex: 1,
        explanation: 'Green roofs absorb water and mitigate cloudburst runoff.',
      ),
      QuizQuestion(
        id: 'aum-3',
        prompt: 'Why orient street canyons toward prevailing evening breezes?',
        options: [
          'To flush trapped heat naturally with zero extra emissions',
          'To create louder echoes',
          'To dry paint faster',
          'To eliminate pedestrian crosswalks',
        ],
        correctIndex: 0,
        explanation: 'Natural airflow dissipates accumulated urban heat passively.',
      ),
    ],
  ),

  // EXPERT (3)
  Passage(
    id: 'exp-epistemic-humility',
    title: 'Epistemic Humility in Complex Systems',
    category: 'Philosophy',
    difficulty: Difficulty.expert,
    body:
        'Decision-makers confronting tightly coupled socioeconomic or ecological systems routinely underestimate non-linear feedback loops and second-order consequences. '
        'Linear extrapolation feels intuitively reassuring, yet complex adaptive systems exhibit tipping points where marginal perturbations precipitate abrupt structural regime shifts. '
        'Epistemic humility therefore demands differentiating rigorously between empirical evidence, probabilistic forecasts, and untested theoretical assumptions. '
        'Rather than pursuing brittle optimization predicated on a single canonical projection, resilient institutions cultivate optionality through modular experiments, rapid falsification, and diversified redundancies. '
        'Updating one’s priors transparently when anomalous observations accumulate is not an admission of incompetence, but the indispensable discipline of intellectual honesty under uncertainty. '
        'In turbulent environments, calibrated doubt consistently outperforms overconfident certainty across extended time horizons.',
    vocabulary: [
      VocabWord(
        word: 'perturbation',
        partOfSpeech: 'noun',
        definition: 'A deviation or disturbance in a system from its normal state.',
      ),
      VocabWord(
        word: 'brittle',
        partOfSpeech: 'adjective',
        definition: 'Rigid and prone to sudden failure under unexpected stress.',
      ),
      VocabWord(
        word: 'falsification',
        partOfSpeech: 'noun',
        definition: 'Testing a hypothesis by actively searching for evidence that disproves it.',
      ),
    ],
    questions: [
      QuizQuestion(
        id: 'eeh-1',
        prompt: 'Why is linear extrapolation risky in complex adaptive systems?',
        options: [
          'Systems contain tipping points and non-linear feedback loops',
          'Numbers never change over time',
          'Humans cannot draw straight lines',
          'All variables remain completely independent',
        ],
        correctIndex: 0,
        explanation: 'Small perturbations can trigger abrupt regime shifts near tipping points.',
      ),
      QuizQuestion(
        id: 'eeh-2',
        prompt: 'How do resilient institutions avoid brittle optimization?',
        options: [
          'By ignoring all anomalous data',
          'Through modular experiments, rapid falsification, and redundancies',
          'By trusting a single canonical projection forever',
          'By prohibiting internal debate',
        ],
        correctIndex: 1,
        explanation: 'Optionality and testing protect against unforeseen shocks.',
      ),
      QuizQuestion(
        id: 'eeh-3',
        prompt: 'How does the passage characterize updating priors transparently?',
        options: [
          'An admission of total incompetence',
          'The indispensable discipline of intellectual honesty',
          'A wasteful bureaucratic ritual',
          'Useful only in pure mathematics',
        ],
        correctIndex: 1,
        explanation: 'Revising beliefs in light of evidence reflects rigorous honesty.',
      ),
      QuizQuestion(
        id: 'eeh-4',
        prompt: 'What consistently outperforms overconfident certainty in turbulent environments?',
        options: [
          'Calibrated doubt',
          'Blind optimism',
          'Rigid dogma',
          'Unquestioned tradition',
        ],
        correctIndex: 0,
        explanation: 'Calibrated doubt keeps strategies adaptable across time horizons.',
      ),
    ],
  ),
  Passage(
    id: 'exp-neuromorphic',
    title: 'Neuromorphic Silicon and Event-Driven AI',
    category: 'Technology',
    difficulty: Difficulty.expert,
    body:
        'Conventional von Neumann architectures expend substantial energy shuffling tensors back and forth between physically separated memory banks and arithmetic logic units. '
        'By contrast, neuromorphic processors emulate biological neocortical circuits by co-locating synaptic weights and leaky integrate-and-fire neurons directly on the same silicon substrate. '
        'Rather than polling every pixel synchronously at rigid clock intervals, event-driven neuromorphic chips transmit sparse electrical spikes exclusively when meaningful environmental changes occur. '
        'This asynchronous sparsity slashes dynamic power consumption by orders of magnitude, rendering continuous on-device inference feasible for autonomous micro-drones, prosthetic limbs, and edge robotics. '
        'Nevertheless, mainstream adoption still confronts formidable software hurdles, including non-differentiable spike training algorithms and immature compiler toolchains. '
        'Bridging computational neuroscience with automated hardware synthesis may ultimately inaugurate a far more sustainable paradigm for machine intelligence.',
    vocabulary: [
      VocabWord(
        word: 'asynchronous',
        partOfSpeech: 'adjective',
        definition: 'Not occurring at the same time or driven by a fixed global clock.',
      ),
      VocabWord(
        word: 'sparsity',
        partOfSpeech: 'noun',
        definition: 'The quality of having very few active elements relative to total capacity.',
      ),
      VocabWord(
        word: 'paradigm',
        partOfSpeech: 'noun',
        definition: 'A foundational model or framework guiding a scientific field.',
      ),
    ],
    questions: [
      QuizQuestion(
        id: 'enm-1',
        prompt: 'What causes heavy energy waste in conventional von Neumann architectures?',
        options: [
          'Using too few transistors',
          'Shuffling data between separated memory and logic units',
          'Operating strictly in outer space',
          'Refusing to run arithmetic operations',
        ],
        correctIndex: 1,
        explanation: 'Data movement between memory and compute consumes significant power.',
      ),
      QuizQuestion(
        id: 'enm-2',
        prompt: 'When do event-driven neuromorphic chips transmit spikes?',
        options: [
          'On every rigid global clock tick',
          'Only when meaningful environmental changes occur',
          'Exclusively once per hour',
          'Only during charging cycles',
        ],
        correctIndex: 1,
        explanation: 'Sparse, event-driven signaling cuts dynamic power dramatically.',
      ),
      QuizQuestion(
        id: 'enm-3',
        prompt: 'What remains a major hurdle for mainstream neuromorphic adoption?',
        options: [
          'Excessive screen brightness',
          'Non-differentiable spike training and immature compilers',
          'Lack of electricity globally',
          'Incompatibility with metal wires',
        ],
        correctIndex: 1,
        explanation: 'Software toolchains and spike-based training remain active research challenges.',
      ),
    ],
  ),
  Passage(
    id: 'exp-exoplanet-biosignatures',
    title: 'Atmospheric Biosignatures on Distant Worlds',
    category: 'Space',
    difficulty: Difficulty.expert,
    body:
        'Detecting life across interstellar distances hinges on transmission spectroscopy, a technique that deciphers starlight filtering through a transiting exoplanet’s tenuous atmosphere. '
        'Researchers scrutinize absorption bands for gases such as molecular oxygen, methane, and nitrous oxide, paying acute attention to chemical disequilibrium that geological processes alone struggle to sustain. '
        'Yet false positives remain a vexing hazard: ultraviolet photolysis on arid worlds orbiting active red dwarf stars can accumulate abundant abiotic oxygen without any biosphere present. '
        'Accordingly, astrobiologists advocate multi-gas contextual frameworks that cross-reference planetary irradiance, surface temperature, cloud albedo, and trace volatile ratios before issuing extraordinary claims. '
        'Next-generation spaceborne coronagraphs will progressively suppress dazzling host-star glare, isolating Earth-sized pale blue dots for direct spectral interrogation. '
        'Even an unambiguous negative result refines planetary habitability models and illuminates how rare—or resilient—living worlds truly are.',
    vocabulary: [
      VocabWord(
        word: 'disequilibrium',
        partOfSpeech: 'noun',
        definition: 'A state where opposing forces or chemicals are not in stable balance.',
      ),
      VocabWord(
        word: 'abiotic',
        partOfSpeech: 'adjective',
        definition: 'Derived from non-living physical or chemical processes.',
      ),
      VocabWord(
        word: 'albedo',
        partOfSpeech: 'noun',
        definition: 'The fraction of incoming light reflected by a planetary surface or cloud layer.',
      ),
    ],
    questions: [
      QuizQuestion(
        id: 'eeb-1',
        prompt: 'Which method deciphers starlight passing through an exoplanet atmosphere?',
        options: [
          'Seismic tomography',
          'Transmission spectroscopy',
          'Radar altimetry',
          'Carbon dating',
        ],
        correctIndex: 1,
        explanation: 'Transmission spectroscopy measures absorption lines in filtered starlight.',
      ),
      QuizQuestion(
        id: 'eeb-2',
        prompt: 'Why is detecting oxygen alone insufficient proof of life?',
        options: [
          'Oxygen never absorbs light',
          'Abiotic photolysis can build up oxygen without life',
          'Oxygen only exists inside stars',
          'Biospheres only produce iron',
        ],
        correctIndex: 1,
        explanation: 'UV photolysis around active red dwarfs can create abiotic oxygen false positives.',
      ),
      QuizQuestion(
        id: 'eeb-3',
        prompt: 'What is the function of next-generation spaceborne coronagraphs?',
        options: [
          'Suppress host-star glare to view planets directly',
          'Launch astronauts faster than light',
          'Mine asteroids for lithium',
          'Broadcast radio music to Mars',
        ],
        correctIndex: 0,
        explanation: 'Coronagraphs block overwhelming starlight so faint planets can be studied.',
      ),
    ],
  ),
];
