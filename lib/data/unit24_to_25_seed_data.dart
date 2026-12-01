import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import '../screens/unit_games_screens.dart';

/// Complete seed bundle for Units 24A–25B:
/// - Unit 24A (Book Pages 129–131, PDF pp. 19–21): "ANGKOR WAT TEMPLES"
/// - Unit 24B (Book Pages 132–134, PDF pp. 22–24): "ANGKOR WAT TEMPLES"
/// - Unit 25A (Book Pages 135–137, PDF pp. 25–27): "MYSTERIES"
/// - Unit 25B (Book Pages 138–140, PDF pp. 28–30): "MYSTERIES"
final UnitSeedBundle kUnit24To25SeedBundle = UnitSeedBundle(
  units: [
    BookUnitConfig(
      unitId: '24A',
      title: 'Unit 24A — Angkor Wat Temples',
      subtitle:
          'Lesson A (Book Pages 129–131): Cambodia\'s Jewel (Angkor Wat) & The Temple of Smiles (Prasat Bayon), temple vocabulary, past simple passive vs active voice with do-ers, and writing a Prasat Ta Prohm guidebook entry.',
      pdfPageRange: 'Book Pages 129–131',
      coverImagePath: 'assets/starter_images/unit24a_cover.jpg',
      aims: [
        'Identify meanings of key vocabulary in reading context about Angkor Wat, Prasat Bayon, and Prasat Ta Prohm (empire, ancient, canals, irrigation, mysterious, impressive, unique, dedicated to, modified).',
        'Identify and form past simple passive sentences (was/were + V3) and recognize when the do-er is included with "by".',
        'Change past simple passive sentences with do-ers into active sentences and vice versa.',
      ],
    ),
    BookUnitConfig(
      unitId: '24B',
      title: 'Unit 24B — Angkor Wat Temples',
      subtitle:
          'Lesson B (Book Pages 132–134): Siem Reap tour guide questions, Somnang, Kosal & Andy\'s tuktuk trip to Angkor Wat, and making polite indirect questions.',
      pdfPageRange: 'Book Pages 132–134',
      coverImagePath: 'assets/starter_images/unit24b_cover.jpg',
      aims: [
        'Form common direct questions using Wh-question words (How, When, How many, What, Who).',
        'Use polite indirect question phrases ("Do you know...?", "Do you have any idea...?", "Can you tell me...?", "Would you mind telling me...?") with statement word order.',
        'Change direct questions into indirect questions and spot and fix word-order / auxiliary mistakes.',
      ],
    ),
    BookUnitConfig(
      unitId: '25A',
      title: 'Unit 25A — Mysteries',
      subtitle:
          'Lesson A (Book Pages 135–137): Channy\'s school report on the legend of the Yeti, mystery vocabulary, modals of probability & possibility (must, could, may, might, may not, might not, can\'t), and picture deductions.',
      pdfPageRange: 'Book Pages 135–137',
      coverImagePath: 'assets/starter_images/unit25a_cover.jpg',
      aims: [
        'Understand and use mystery vocabulary (footprint, mysterious, legend, hybrid, evidence, ape).',
        'Use modals of probability and possibility (must, could, may, might, may not, might not, can\'t + infinitive) to express different degrees of certainty.',
        'Draw conclusions and deduce information from sentence and picture prompts.',
      ],
    ),
    BookUnitConfig(
      unitId: '25B',
      title: 'Unit 25B — Mysteries',
      subtitle:
          'Lesson B (Book Pages 138–140): "Are ghosts real?" reading & Hungry Ghost Festival, ghost-story vocabulary, vampire legend facts, and responding to strange situations with modals.',
      pdfPageRange: 'Book Pages 138–140',
      coverImagePath: 'assets/starter_images/unit25b_cover.jpg',
      aims: [
        'Talk about mysterious stories, ghost legends, and the Hungry Ghost Festival using key nouns, verbs, and adjectives (unfinished business, misty, provoke, appease, rituals, the living, haunt).',
        'Identify and use modal verbs of probability and possibility in reading texts and vampire legends.',
        'Respond to strange everyday situations using appropriate modals (can\'t, might not, could, must).',
      ],
    ),
  ],
  categories: [
    // =========================================================================
    // UNIT 24A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-24a-angkor-vocabulary',
      name: '24A: Angkor Temples Vocabulary',
      bookName: 'Unit 24A',
      description:
          'Unit 24A (Pages 129–130): Core definitions from Activity 2A ("Cambodia\'s Jewel" & "The Temple of Smiles").',
      coverImagePath: 'assets/starter_images/u24a_1.jpg',
      accessCode: '2401',
      words: [
        VocabWord(
          id: 'w-24a-1',
          word: 'annually',
          phoneticHint: 'Every year (Annually, there are millions of tourists visiting Angkor Wat)',
          imagePaths: ['assets/starter_images/u24a_1.jpg'],
        ),
        VocabWord(
          id: 'w-24a-2',
          word: 'empire',
          phoneticHint: 'Similar to kingdom (the history and greatness of Khmer Empire)',
          imagePaths: ['assets/starter_images/u24a_1.jpg'],
        ),
        VocabWord(
          id: 'w-24a-3',
          word: 'ancient',
          phoneticHint: 'Belonging to the past (this ancient wonder was started in the early 12th century)',
          imagePaths: ['assets/starter_images/u24a_1.jpg'],
        ),
        VocabWord(
          id: 'w-24a-4',
          word: 'canals',
          phoneticHint: 'Non-natural waterways created by humans for transport and water',
          imagePaths: ['assets/starter_images/u24a_1.jpg'],
        ),
        VocabWord(
          id: 'w-24a-5',
          word: 'irrigation',
          phoneticHint: 'A system that supplies water to trees and crops such as rice',
          imagePaths: ['assets/starter_images/u24a_1.jpg'],
        ),
        VocabWord(
          id: 'w-24a-6',
          word: 'mysterious',
          phoneticHint: 'Hard to understand or explain (Bayon\'s over 200 smiling stone faces)',
          imagePaths: ['assets/starter_images/u24a_1.jpg'],
        ),
        VocabWord(
          id: 'w-24a-7',
          word: 'impressive',
          phoneticHint: 'Amazing and spectacular',
          imagePaths: ['assets/starter_images/u24a_1.jpg'],
        ),
        VocabWord(
          id: 'w-24a-8',
          word: 'unique',
          phoneticHint: 'One of its kind, unlike anything else',
          imagePaths: ['assets/starter_images/u24a_1.jpg'],
        ),
        VocabWord(
          id: 'w-24a-9',
          word: 'dedicated to',
          phoneticHint: 'Offered to (Prasat Bayon was originally dedicated to Buddhism)',
          imagePaths: ['assets/starter_images/u24a_1.jpg'],
        ),
        VocabWord(
          id: 'w-24a-10',
          word: 'modified',
          phoneticHint: 'Changed (the original dedication was later modified by different monarchs)',
          imagePaths: ['assets/starter_images/u24a_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-24a-temple-architecture',
      name: '24A: Temple Architecture & Passive Verbs',
      bookName: 'Unit 24A',
      description:
          'Unit 24A (Pages 129–131): Materials, historical terms, Prasat Ta Prohm, and Activity 4A passive verbs.',
      coverImagePath: 'assets/starter_images/u24a_2.jpg',
      accessCode: '2402',
      words: [
        VocabWord(
          id: 'w-24a-11',
          word: 'sandstone',
          phoneticHint: 'Large sandstone bricks used to build Angkor Wat',
          imagePaths: ['assets/starter_images/u24a_2.jpg'],
        ),
        VocabWord(
          id: 'w-24a-12',
          word: 'reservoirs',
          phoneticHint: 'Man-made water bodies (barays in Khmer) such as Baray Teuk Tla',
          imagePaths: ['assets/starter_images/u24a_2.jpg'],
        ),
        VocabWord(
          id: 'w-24a-13',
          word: 'monarchs',
          phoneticHint: 'Kings or rulers who modified Prasat Bayon\'s dedication',
          imagePaths: ['assets/starter_images/u24a_2.jpg'],
        ),
        VocabWord(
          id: 'w-24a-14',
          word: 'renovations',
          phoneticHint: 'Repairs and restoration work (some areas are temporarily closed for renovations)',
          imagePaths: ['assets/starter_images/u24a_2.jpg'],
        ),
        VocabWord(
          id: 'w-24a-15',
          word: 'stele',
          phoneticHint: 'Stone slab with inscriptions (the stone stele from Prasat Ta Prohm)',
          imagePaths: ['assets/starter_images/u24a_2.jpg'],
        ),
        VocabWord(
          id: 'w-24a-16',
          word: 'monastery',
          phoneticHint: 'Prasat Ta Prohm was founded by King Jayavarman VII as the Royal Monastery',
          imagePaths: ['assets/starter_images/u24a_2.jpg'],
        ),
        VocabWord(
          id: 'w-24a-17',
          word: 'transported',
          phoneticHint: 'Moved from one place to another (heavy sandstone bricks were transported by elephants)',
          imagePaths: ['assets/starter_images/u24a_2.jpg'],
        ),
        VocabWord(
          id: 'w-24a-18',
          word: 'decorated',
          phoneticHint: 'Made more beautiful (Angkor Wat was decorated with stone carving on the walls)',
          imagePaths: ['assets/starter_images/u24a_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 24B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-24b-polite-questions',
      name: '24B: Indirect Question Phrases',
      bookName: 'Unit 24B',
      description:
          'Unit 24B (Pages 133–134): Polite question starters and tourism words from Kosal & Andy\'s conversation.',
      coverImagePath: 'assets/starter_images/u24b_1.jpg',
      accessCode: '2411',
      words: [
        VocabWord(
          id: 'w-24b-1',
          word: 'do you know',
          phoneticHint: 'Polite indirect question phrase (Do you know where Siem Reap is?)',
          imagePaths: ['assets/starter_images/u24b_1.jpg'],
        ),
        VocabWord(
          id: 'w-24b-2',
          word: 'do you have any idea',
          phoneticHint: 'Polite indirect question phrase (Do you have any idea how much it costs?)',
          imagePaths: ['assets/starter_images/u24b_1.jpg'],
        ),
        VocabWord(
          id: 'w-24b-3',
          word: 'can you tell me',
          phoneticHint: 'Polite indirect question phrase (Can you tell me when Angkor Wat was built?)',
          imagePaths: ['assets/starter_images/u24b_1.jpg'],
        ),
        VocabWord(
          id: 'w-24b-4',
          word: 'would you mind telling me',
          phoneticHint: 'Very polite indirect question phrase (Would you mind telling me which state you\'re from?)',
          imagePaths: ['assets/starter_images/u24b_1.jpg'],
        ),
        VocabWord(
          id: 'w-24b-5',
          word: 'tour guide',
          phoneticHint: 'Local person who shows visitors around famous temples',
          imagePaths: ['assets/starter_images/u24b_1.jpg'],
        ),
        VocabWord(
          id: 'w-24b-6',
          word: 'tuktuk',
          phoneticHint: 'The three-wheeled vehicle Somnang booked for Andy and Kosal',
          imagePaths: ['assets/starter_images/u24b_1.jpg'],
        ),
        VocabWord(
          id: 'w-24b-7',
          word: 'one-day pass',
          phoneticHint: 'The temple ticket Andy will buy to see three temples today',
          imagePaths: ['assets/starter_images/u24b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-24b-siem-reap-tour',
      name: '24B: Siem Reap Tour & Listening Words',
      bookName: 'Unit 24B',
      description:
          'Unit 24B (Pages 132–134): Key vocabulary from Activity 1–3 audioscript and tour prompts.',
      coverImagePath: 'assets/starter_images/u24b_2.jpg',
      accessCode: '2412',
      words: [
        VocabWord(
          id: 'w-24b-8',
          word: 'foreigner',
          phoneticHint: 'Visitor from another country (Andy is an American visiting Siem Reap)',
          imagePaths: ['assets/starter_images/u24b_2.jpg'],
        ),
        VocabWord(
          id: 'w-24b-9',
          word: 'accompany',
          phoneticHint: 'Go somewhere with someone (Somnang asks Kosal to accompany Andy)',
          imagePaths: ['assets/starter_images/u24b_2.jpg'],
        ),
        VocabWord(
          id: 'w-24b-10',
          word: 'transportation',
          phoneticHint: 'Way of travelling from place to place (e.g., tuktuk)',
          imagePaths: ['assets/starter_images/u24b_2.jpg'],
        ),
        VocabWord(
          id: 'w-24b-11',
          word: 'northwestern',
          phoneticHint: 'Compass direction (Siem Reap is in northwestern Cambodia)',
          imagePaths: ['assets/starter_images/u24b_2.jpg'],
        ),
        VocabWord(
          id: 'w-24b-12',
          word: 'Hawaii',
          phoneticHint: 'US state in the Pacific islands where Andy comes from',
          imagePaths: ['assets/starter_images/u24b_2.jpg'],
        ),
        VocabWord(
          id: 'w-24b-13',
          word: 'ticket centre',
          phoneticHint: 'Place where foreign visitors stop to buy an Angkor pass',
          imagePaths: ['assets/starter_images/u24b_2.jpg'],
        ),
        VocabWord(
          id: 'w-24b-14',
          word: 'national treasure',
          phoneticHint: 'Something precious to a country (Andy calls Angkor Wat a national treasure)',
          imagePaths: ['assets/starter_images/u24b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 25A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-25a-yeti-vocabulary',
      name: '25A: Yeti Legend & Mystery Words',
      bookName: 'Unit 25A',
      description:
          'Unit 25A (Pages 135–136): Vocabulary from Activity 2A and Channy\'s school report about the Yeti.',
      coverImagePath: 'assets/starter_images/u25a_1.jpg',
      accessCode: '2501',
      words: [
        VocabWord(
          id: 'w-25a-1',
          word: 'footprint',
          phoneticHint: 'The mark made by a person or animal\'s foot (found by Charles Howard Bury in 1921)',
          imagePaths: ['assets/starter_images/u25a_1.jpg'],
        ),
        VocabWord(
          id: 'w-25a-2',
          word: 'mysterious',
          phoneticHint: 'Difficult or impossible to understand (The Yeti is a strange mysterious creature)',
          imagePaths: ['assets/starter_images/u25a_1.jpg'],
        ),
        VocabWord(
          id: 'w-25a-3',
          word: 'legend',
          phoneticHint: 'A traditional story that may be historical but not proven',
          imagePaths: ['assets/starter_images/u25a_1.jpg'],
        ),
        VocabWord(
          id: 'w-25a-4',
          word: 'hybrid',
          phoneticHint: 'Anything that is a mixture of 2 or more things (polar bear and brown bear)',
          imagePaths: ['assets/starter_images/u25a_1.jpg'],
        ),
        VocabWord(
          id: 'w-25a-5',
          word: 'evidence',
          phoneticHint: 'Reasons for believing that something is or isn\'t true',
          imagePaths: ['assets/starter_images/u25a_1.jpg'],
        ),
        VocabWord(
          id: 'w-25a-6',
          word: 'ape',
          phoneticHint: 'Large primates such as gorillas, chimpanzees and orangutans',
          imagePaths: ['assets/starter_images/u25a_1.jpg'],
        ),
        VocabWord(
          id: 'w-25a-7',
          word: 'Himalayas',
          phoneticHint: 'High mountains where some people believe the Yeti lives',
          imagePaths: ['assets/starter_images/u25a_1.jpg'],
        ),
        VocabWord(
          id: 'w-25a-8',
          word: 'Sherpa',
          phoneticHint: 'People living high in Nepal\'s mountains who tell Yeti stories so children stay close',
          imagePaths: ['assets/starter_images/u25a_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-25a-modals-certainty',
      name: '25A: Modals of Certainty & Deduction',
      bookName: 'Unit 25A',
      description:
          'Unit 25A (Pages 136–137): Modals of probability and possibility plus deduction clues.',
      coverImagePath: 'assets/starter_images/u25a_2.jpg',
      accessCode: '2502',
      words: [
        VocabWord(
          id: 'w-25a-9',
          word: 'must',
          phoneticHint: 'Positive — very sure (The parents must be worried / She must be hungry)',
          imagePaths: ['assets/starter_images/u25a_2.jpg'],
        ),
        VocabWord(
          id: 'w-25a-10',
          word: 'could',
          phoneticHint: 'Positive — possible (The Yeti could be a hybrid / She could be sick today)',
          imagePaths: ['assets/starter_images/u25a_2.jpg'],
        ),
        VocabWord(
          id: 'w-25a-11',
          word: 'may',
          phoneticHint: 'Positive — not sure (The Yeti may be half human, half ape)',
          imagePaths: ['assets/starter_images/u25a_2.jpg'],
        ),
        VocabWord(
          id: 'w-25a-12',
          word: 'might',
          phoneticHint: 'Positive — not sure (Some people think the Yeti might be a bear)',
          imagePaths: ['assets/starter_images/u25a_2.jpg'],
        ),
        VocabWord(
          id: 'w-25a-13',
          word: 'might not',
          phoneticHint: 'Negative — not sure (They might not be working)',
          imagePaths: ['assets/starter_images/u25a_2.jpg'],
        ),
        VocabWord(
          id: 'w-25a-14',
          word: 'can\'t',
          phoneticHint: 'Negative — very sure (Others think the Yeti can\'t exist / It can\'t be small)',
          imagePaths: ['assets/starter_images/u25a_2.jpg'],
        ),
        VocabWord(
          id: 'w-25a-15',
          word: 'DNA analysis',
          phoneticHint: 'Scientific test on hair samples (used to check polar bear vs brown bear)',
          imagePaths: ['assets/starter_images/u25a_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 25B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-25b-ghost-vocabulary',
      name: '25B: Ghost Story Vocabulary',
      bookName: 'Unit 25B',
      description:
          'Unit 25B (Pages 138–139): Key words and definitions from Activity 2A ("Are ghosts real?").',
      coverImagePath: 'assets/starter_images/u25b_1.jpg',
      accessCode: '2511',
      words: [
        VocabWord(
          id: 'w-25b-1',
          word: 'unfinished business',
          phoneticHint: 'Noun: Something that hasn\'t been done yet',
          imagePaths: ['assets/starter_images/u25b_1.jpg'],
        ),
        VocabWord(
          id: 'w-25b-2',
          word: 'misty',
          phoneticHint: 'Adjective: Blurry or fuzzy (misty white figures)',
          imagePaths: ['assets/starter_images/u25b_1.jpg'],
        ),
        VocabWord(
          id: 'w-25b-3',
          word: 'provoke',
          phoneticHint: 'Verb: To try to make a person or animal angry',
          imagePaths: ['assets/starter_images/u25b_1.jpg'],
        ),
        VocabWord(
          id: 'w-25b-4',
          word: 'appease',
          phoneticHint: 'Verb: To make somebody less angry by giving or doing what they want',
          imagePaths: ['assets/starter_images/u25b_1.jpg'],
        ),
        VocabWord(
          id: 'w-25b-5',
          word: 'rituals',
          phoneticHint: 'Noun: Actions or words performed regularly, often as part of a ceremony',
          imagePaths: ['assets/starter_images/u25b_1.jpg'],
        ),
        VocabWord(
          id: 'w-25b-6',
          word: 'the living',
          phoneticHint: 'Noun: All the people who are still alive',
          imagePaths: ['assets/starter_images/u25b_1.jpg'],
        ),
        VocabWord(
          id: 'w-25b-7',
          word: 'haunt',
          phoneticHint: 'Verb: To appear to someone in the form of a ghost',
          imagePaths: ['assets/starter_images/u25b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-25b-festivals-vampires',
      name: '25B: Hungry Ghost Festival & Vampires',
      bookName: 'Unit 25B',
      description:
          'Unit 25B (Pages 138–140): Cultural terms from "Are ghosts real?" and vampire legend words from Activity 5.',
      coverImagePath: 'assets/starter_images/u25b_2.jpg',
      accessCode: '2512',
      words: [
        VocabWord(
          id: 'w-25b-8',
          word: 'Hungry Ghost Festival',
          phoneticHint: 'Celebrated on the 7th month of the lunar calendar (August–September)',
          imagePaths: ['assets/starter_images/u25b_2.jpg'],
        ),
        VocabWord(
          id: 'w-25b-9',
          word: 'offerings',
          phoneticHint: 'Presents or food offered at the pagoda to appease ghosts',
          imagePaths: ['assets/starter_images/u25b_2.jpg'],
        ),
        VocabWord(
          id: 'w-25b-10',
          word: 'spirits',
          phoneticHint: 'Ghosts are believed to be the spirits of people who have died',
          imagePaths: ['assets/starter_images/u25b_2.jpg'],
        ),
        VocabWord(
          id: 'w-25b-11',
          word: 'vampire',
          phoneticHint: 'Monster in stories (such as Dracula) said to drink blood to survive',
          imagePaths: ['assets/starter_images/u25b_2.jpg'],
        ),
        VocabWord(
          id: 'w-25b-12',
          word: 'sunlight',
          phoneticHint: 'Daylight from the sun (Vampires can\'t be out in sunlight)',
          imagePaths: ['assets/starter_images/u25b_2.jpg'],
        ),
        VocabWord(
          id: 'w-25b-13',
          word: 'mirrors',
          phoneticHint: 'Vampires can\'t see themselves in glass or mirrors',
          imagePaths: ['assets/starter_images/u25b_2.jpg'],
        ),
        VocabWord(
          id: 'w-25b-14',
          word: 'garlic',
          phoneticHint: 'Strong-smelling plant hung from doors to protect from vampires',
          imagePaths: ['assets/starter_images/u25b_2.jpg'],
        ),
      ],
    ),
  ],
  games: [
    // =========================================================================
    // UNIT 24A GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_24a_1',
      unitId: '24A',
      gameNumber: 1,
      title: 'Game 24A-1: Passive (Do-er vs No Do-er) & Active Sorter',
      pdfReference: 'Unit 24A • Book Pages 129–131, Activities 3, 4 & 5',
      description:
          'Sort temple sentences into Passive WITH Do-er, Passive WITHOUT Do-er, or Active Voice!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_24a_2',
      unitId: '24A',
      gameNumber: 2,
      title: 'Game 24A-2: Angkor Wat, Bayon & Ta Prohm Detective',
      pdfReference: 'Unit 24A • Book Pages 129–131, Activities 2 & 6',
      description:
          'Match tourist guidebook vocabulary meanings and answer reading clues about Cambodia\'s ancient temples!',
      icon: Icons.temple_buddhist_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_24a_3',
      unitId: '24A',
      gameNumber: 3,
      title: 'Game 24A-3: Heritage Passive Rewriter',
      pdfReference: 'Unit 24A • Grammar Extension',
      description:
          'Build and rewrite brand-new passive & active sentences about world landmarks and heritage!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_24a_4',
      unitId: '24A',
      gameNumber: 4,
      title: 'Game 24A-4: Heritage Vocabulary Scramble',
      pdfReference: 'Unit 24A • Vocabulary Extension',
      description:
          'Unscramble 10 fresh words about ancient architecture, landmarks, and preservation!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_24a_5',
      unitId: '24A',
      gameNumber: 5,
      title: 'Game 24A-5: Read-Along Voice Accuracy (Angkor Wat & Bayon)',
      pdfReference: 'Unit 24A • Book Page 129, Activity 2A (2 Passages • Accuracy % + pts)',
      description:
          'Read "Cambodia\'s Jewel" and "The Temple of Smiles" aloud with voice recognition!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 24B GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_24b_1',
      unitId: '24B',
      gameNumber: 1,
      title: 'Game 24B-1: Direct vs Indirect vs Mistake Sorter',
      pdfReference: 'Unit 24B • Book Pages 133–134, Activities 3B, 4 & 5B',
      description:
          'Sort questions into Direct Questions, Polite Indirect Questions, or Sentences Needing Correction!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_24b_2',
      unitId: '24B',
      gameNumber: 2,
      title: 'Game 24B-2: Andy & Kosal\'s Siem Reap Tour Detective',
      pdfReference: 'Unit 24B • Book Pages 132–134, Activities 3, 4 & 5B',
      description:
          'Solve listening clues from Andy and Kosal\'s tuktuk ride and spot polite indirect questions!',
      icon: Icons.directions_car_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_24b_3',
      unitId: '24B',
      gameNumber: 3,
      title: 'Game 24B-3: Polite Travel Question Builder',
      pdfReference: 'Unit 24B • Grammar Extension',
      description:
          'Build brand-new polite indirect questions for hotels, museums, airports, and city tours!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_24b_4',
      unitId: '24B',
      gameNumber: 4,
      title: 'Game 24B-4: Travel & Tourism Scramble',
      pdfReference: 'Unit 24B • Vocabulary Extension',
      description:
          'Unscramble 10 fresh travel, booking, and hospitality words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_24b_5',
      unitId: '24B',
      gameNumber: 5,
      title: 'Game 24B-5: Read-Along Voice Accuracy (Andy & Kosal)',
      pdfReference: 'Unit 24B • Book Pages 132–133, Activity 3 (2 Passages • Accuracy % + pts)',
      description:
          'Read Somnang, Kosal & Andy\'s Siem Reap tuktuk dialogue aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 25A GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_25a_1',
      unitId: '25A',
      gameNumber: 1,
      title: 'Game 25A-1: Degrees of Certainty Modal Sorter',
      pdfReference: 'Unit 25A • Book Pages 136–137, Activities 4B, 5 & 6',
      description:
          'Sort modal sentences by certainty: Must (Very Sure +), Could/May/Might (Possible +), Can\'t (Very Sure -), or Might Not (-)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_25a_2',
      unitId: '25A',
      gameNumber: 2,
      title: 'Game 25A-2: Legend of the Yeti & Clue Detective',
      pdfReference: 'Unit 25A • Book Pages 135–137, Activities 2, 3 & 4',
      description:
          'Match mystery vocabulary and solve clues from Channy\'s school report on the Yeti!',
      icon: Icons.search_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_25a_3',
      unitId: '25A',
      gameNumber: 3,
      title: 'Game 25A-3: Mystery Deduction Builder',
      pdfReference: 'Unit 25A • Grammar Extension',
      description:
          'Build brand-new deductions using must, could, may, might, and can\'t for everyday clues!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_25a_4',
      unitId: '25A',
      gameNumber: 4,
      title: 'Game 25A-4: Investigation Word Scramble',
      pdfReference: 'Unit 25A • Vocabulary Extension',
      description:
          'Unscramble 10 fresh mystery and investigation words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_25a_5',
      unitId: '25A',
      gameNumber: 5,
      title: 'Game 25A-5: Read-Along Voice Accuracy (Channy\'s Yeti Report)',
      pdfReference: 'Unit 25A • Book Pages 135–136, Activity 3 (2 Passages • Accuracy % + pts)',
      description:
          'Read Channy\'s school presentation on the legend of the Yeti aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 25B GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_25b_1',
      unitId: '25B',
      gameNumber: 1,
      title: 'Game 25B-1: Ghost Vocabulary Word Class Sorter',
      pdfReference: 'Unit 25B • Book Pages 138–140, Activity 2 & TG Extension',
      description:
          'Sort Unit 25B mystery words into Nouns, Verbs, or Adjectives!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_25b_2',
      unitId: '25B',
      gameNumber: 2,
      title: 'Game 25B-2: Ghosts, Festivals & Vampires Detective',
      pdfReference: 'Unit 25B • Book Pages 138–140, Activities 2, 3 & 5',
      description:
          'Match ghost-story vocabulary, Hungry Ghost Festival facts, and vampire legend modals!',
      icon: Icons.nights_stay_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_25b_3',
      unitId: '25B',
      gameNumber: 3,
      title: 'Game 25B-3: World Legends Modal Builder',
      pdfReference: 'Unit 25B • Grammar Extension',
      description:
          'Build brand-new modal deductions about world legends and strange midnight situations!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_25b_4',
      unitId: '25B',
      gameNumber: 4,
      title: 'Game 25B-4: Folklore Vocabulary Scramble',
      pdfReference: 'Unit 25B • Vocabulary Extension',
      description:
          'Unscramble 10 fresh folklore, ceremony, and legend words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_25b_5',
      unitId: '25B',
      gameNumber: 5,
      title: 'Game 25B-5: Read-Along Voice Accuracy (Are Ghosts Real?)',
      pdfReference: 'Unit 25B • Book Page 138, Activity 2A (2 Passages • Accuracy % + pts)',
      description:
          'Read "Are ghosts real?" including the Hungry Ghost Festival section aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),
  ],
  gameSpecsById: {
    // =========================================================================
    // UNIT 24A GAME SPECS
    // =========================================================================
    'game_24a_1': const SorterGameSpec(
      title: 'Passive (Do-er vs No Do-er) & Active Sorter',
      subtitle: 'Unit 24A • Book Pages 129–131 (Activities 3, 4 & 5)',
      instructions:
          'Sort each sentence into Passive WITH Do-er (by ...), Passive WITHOUT Do-er, or Active Voice.',
      completionTitle: 'Passive & Active Voice Sorted!',
      completionSubtitle:
          'You mastered identifying past simple passive, do-ers, and active rewrites!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'passive_doer',
          label: 'Passive WITH Do-er',
          colorHex: '#4F46E5',
          iconName: 'person',
        ),
        SorterCategory(
          id: 'passive_no_doer',
          label: 'Passive WITHOUT Do-er',
          colorHex: '#0EA5E9',
          iconName: 'temple',
        ),
        SorterCategory(
          id: 'active',
          label: 'Active Voice',
          colorHex: '#10B981',
          iconName: 'bolt',
        ),
      ],
      items: [
        SorterItem(
          text: 'Angkor Wat construction was started in the early 12th century by King Suryavarman II.',
          hint: 'Activity 4A Example: "was started" + do-er "by King Suryavarman II".',
          correctCategoryId: 'passive_doer',
        ),
        SorterItem(
          text: 'Baray Teuk Tla is an artificial water body that was built by people in Angkor era.',
          hint: 'Activity 4A #1 & 4B #1: Do-er = people in Angkor era.',
          correctCategoryId: 'passive_doer',
        ),
        SorterItem(
          text: 'Angkor Wat was decorated with amazing stone carving on the walls.',
          hint: 'Activity 4A #2 & 4B #2: Passive "was decorated", no do-er in this sentence.',
          correctCategoryId: 'passive_no_doer',
        ),
        SorterItem(
          text: 'Angkor was known to be the capital city of Khmer Empire by archaeologists and historians.',
          hint: 'Activity 4A #3 & 4B #3: Do-er = archaeologists and historians.',
          correctCategoryId: 'passive_doer',
        ),
        SorterItem(
          text: 'In 2013, Angkor Wat was visited by over two million foreign tourists.',
          hint: 'Activity 4A #4 & 4B #4: Do-er = over two million foreign tourists.',
          correctCategoryId: 'passive_doer',
        ),
        SorterItem(
          text: 'Some heavy sandstone bricks were transported by elephants.',
          hint: 'Activity 4A #5 & 4B #5: Do-er = elephants.',
          correctCategoryId: 'passive_doer',
        ),
        SorterItem(
          text: 'The man-made water reservoir was considered an important source of water for growing the crops.',
          hint: 'Activity 4A #6 & 4B #6: Passive "was considered", no do-er in this sentence.',
          correctCategoryId: 'passive_no_doer',
        ),
        SorterItem(
          text: 'This statue was dedicated to the soldiers battling in the war by the villagers.',
          hint: 'Activity 4A #7 & 4B #7: Do-er = the villagers.',
          correctCategoryId: 'passive_doer',
        ),
        SorterItem(
          text: 'Prasat Bayon was initially built as a Mahayana Buddhist shrine.',
          hint: 'Activity 2A & 3: Passive "was initially built", no do-er stated.',
          correctCategoryId: 'passive_no_doer',
        ),
        SorterItem(
          text: 'King Suryavarman II started Angkor Wat construction in the early 12th century.',
          hint: 'Activity 5 Example: The do-er (King Suryavarman II) is the subject.',
          correctCategoryId: 'active',
        ),
        SorterItem(
          text: 'Elephants transported some heavy sandstone bricks.',
          hint: 'Activity 5 #5: Active voice — elephants did the action.',
          correctCategoryId: 'active',
        ),
        SorterItem(
          text: 'The villagers dedicated this statue to the soldiers battling in the war.',
          hint: 'Activity 5 #7: Active voice — the villagers did the action.',
          correctCategoryId: 'active',
        ),
      ],
    ),
    'game_24a_2': const QuizDetectiveGameSpec(
      title: 'Angkor Wat, Bayon & Ta Prohm Detective',
      subtitle: 'Unit 24A • Book Pages 129–131 (Activities 2A, 2B, 3 & 6A)',
      instructions:
          'Use the two guidebook texts ("Cambodia\'s Jewel" and "The Temple of Smiles") and Prasat Ta Prohm facts to answer each clue.',
      completionTitle: 'Angkor Guidebook Case Solved!',
      completionSubtitle:
          'You mastered all 10 Unit 24A reading and vocabulary clues!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A #1 & #2 (Page 130): "it reflects the history and greatness of Khmer Empire... this ancient wonder..."',
          question: 'Which two words in "Cambodia\'s Jewel" mean "similar to kingdom" and "belonging to the past"?',
          choices: [
            'Empire and ancient',
            'canals and irrigation',
            'mysterious and unique',
            'annually and modified',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A: 1. Empire (similar to kingdom); 2. ancient (belonging to the past).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #3 & #4 (Page 130): "Man-made reservoirs, barays in Khmer, and canals were not only used for transportation, but also for irrigation..."',
          question: 'Which word means "a system that supplies water to trees and crops such as rice"?',
          choices: [
            'canals',
            'irrigation',
            'sandstone',
            'renovations',
          ],
          correctIndex: 1,
          explanation: 'TG Activity 2A: 3. canals (non-natural waterway); 4. irrigation (system supplying water to crops).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #5, #6 & #7 (Page 130): "Prasat Bayon is famous for the large smiling stone faces..."',
          question: 'Which words mean "hard to understand", "amazing and spectacular", and "one of its kind"?',
          choices: [
            'mysterious, impressive, unique',
            'ancient, dedicated, modified',
            'annually, empire, canals',
            'famous, incredible, closed',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A: 5. mysterious; 6. impressive; 7. unique.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #8 & #9 (Page 130): "...was dedicated to Buddhism... the original dedication was later modified by different monarchs."',
          question: 'What do "dedicated to" and "modified" mean in the text?',
          choices: [
            '"offered to" and "changed"',
            '"closed for" and "built of"',
            '"every year" and "similar to kingdom"',
            '"transported by" and "visited by"',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A: 8. dedicated to = offered to; 9. modified = changed.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #1 & #2 (Page 130): "Cambodia\'s Jewel"',
          question: 'What does Angkor Wat reflect, and when was its construction started?',
          choices: [
            'History and greatness of Khmer Empire and its architecture; early 12th century',
            'Modern Phnom Penh architecture; 21st century',
            'Only Prasat Bayon\'s smiling faces; 19th century',
            'Thai canals and bridges; 18th century',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2B #1–2: It reflects the history and greatness of Khmer Empire and its architecture; started in the early 12th century.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #3 & #4 (Page 130): "Cambodia\'s Jewel"',
          question: 'What materials were mainly used to build Angkor Wat, and how were some transported?',
          choices: [
            'Wood and bamboo; by trains',
            'Large sandstone bricks with other materials; through natural waterways and man-made canals',
            'Steel and glass; by trucks',
            'Clay tiles only; by boats from China',
          ],
          correctIndex: 1,
          explanation: 'TG Activity 2B #3–4: Sandstone bricks with some other materials; transported through natural waterways and man-made canals.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #5 & #6 (Page 130): "The Temple of Smiles"',
          question: 'Where was Prasat Bayon located, and which religion was it dedicated to originally?',
          choices: [
            'In the centre of Angkor Thom city; originally dedicated to Buddhism',
            'Near Tonle Sap Lake; originally dedicated to Islam',
            'In Kampong Speu; originally dedicated to Christianity',
            'In Phnom Penh; originally dedicated to Hinduism',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2B #5–6: The centre of Angkor Thom city; Buddhism (later modified by monarchs).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 (Page 130 & TG p.130): "How many past simple passive sentences can you see?"',
          question: 'Which list shows the 6 past simple passive verb phrases found in Activity 2A?',
          choices: [
            'was started, was mainly built, were transported, was initially built, was dedicated, was later modified',
            'are visiting, have found, is decorated, are closed, will come, reflect',
            'started, built, transported, dedicated, modified, closed',
            'is famous, are tourists, can explore, should miss, has shown, was living',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3 Answers: 1. was started; 2. was mainly built; 3. were transported; 4. was initially built; 5. was dedicated; 6. was later modified.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6A (Page 131): Facts about Prasat Ta Prohm',
          question: 'Who founded Prasat Ta Prohm as the Royal Monastery, and what is it unofficially known as?',
          choices: [
            'King Suryavarman II; The Temple of Smiles',
            'King Jayavarman VII; the jungle temple (featured in Tomb Raider in 2001)',
            'Somnang and Kosal; Cambodia\'s Jewel',
            'King Jayavarman VII; Baray Teuk Tla',
          ],
          correctIndex: 1,
          explanation: 'Activity 6A: Built in 12th century, founded by King Jayavarman VII as the Royal Monastery, unofficially known as the jungle temple, featured in Tomb Raider in 2001.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A ("The Temple of Smiles"): "...famous for the large smiling stone faces."',
          question: 'How many smiling stone faces decorate Prasat Bayon?',
          choices: [
            'About 20 faces',
            'Exactly 50 faces',
            'Over 200 smiling faces',
            'Over 2,000 faces',
          ],
          correctIndex: 2,
          explanation: 'Text (Page 129): "It is decorated with over 200 smiling faces..."',
        ),
      ],
    ),
    'game_24a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension: Heritage Passive Rewriter',
      subtitle: 'Unit 24A • Extension Practice',
      instructions:
          'Build brand-new past simple passive sentences and rewrite active sentences about historic monuments around the world.',
      completionTitle: 'Passive Voice Mastered!',
      completionSubtitle:
          'You built and rewrote all 10 passive & active sentences!',
      items: [
        SentenceBuilderItem(
          prompt: 'World Heritage (build): Complete the passive sentence about Machu Picchu.',
          wordTiles: ['Machu', 'Picchu', 'was', 'built', 'high', 'in', 'the', 'Andes', 'Mountains', '.'],
          answerSentence: 'Machu Picchu was built high in the Andes Mountains.',
          explanation: 'Past simple passive: singular subject + was + past participle (built).',
        ),
        SentenceBuilderItem(
          prompt: 'World Heritage (carve): Choose the correct passive sentence about Petra in Jordan.',
          choiceOptions: [
            'Petra carved into pink rock by ancient builders.',
            'Petra was carved into pink rock by ancient builders.',
            'Petra were carved into pink rock by ancient builders.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Petra was carved into pink rock by ancient builders.',
          explanation: 'Singular "Petra" + past simple passive "was carved" + do-er "by ancient builders".',
        ),
        SentenceBuilderItem(
          prompt: 'Museum Artefacts (discover): Order the tiles into a passive sentence.',
          wordTiles: ['Hundreds', 'of', 'clay', 'statues', 'were', 'discovered', 'near', 'the', 'river', '.'],
          answerSentence: 'Hundreds of clay statues were discovered near the river.',
          explanation: 'Plural "Hundreds of clay statues" takes "were discovered".',
        ),
        SentenceBuilderItem(
          prompt: 'Cultural Sites (protect): Choose the accurate passive verb for the plural subject.',
          choiceOptions: [
            'Many wooden bridges were protected by local villagers last year.',
            'Many wooden bridges was protected by local villagers last year.',
            'Many wooden bridges protected by local villagers last year.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Many wooden bridges were protected by local villagers last year.',
          explanation: 'Plural "wooden bridges" requires "were protected".',
        ),
        SentenceBuilderItem(
          prompt: 'Passive -> Active: Rewrite "The old palace gate was repaired by skilled workers."',
          wordTiles: ['Skilled', 'workers', 'repaired', 'the', 'old', 'palace', 'gate', '.'],
          answerSentence: 'Skilled workers repaired the old palace gate.',
          explanation: 'Move the do-er ("Skilled workers") to subject position and use past simple "repaired".',
        ),
        SentenceBuilderItem(
          prompt: 'Passive -> Active: Rewrite "Gold coins were found by two farmers in 1998."',
          choiceOptions: [
            'Gold coins found two farmers in 1998.',
            'Two farmers were found gold coins in 1998.',
            'Two farmers found gold coins in 1998.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Two farmers found gold coins in 1998.',
          explanation: 'The do-er "Two farmers" performs the active verb "found".',
        ),
        SentenceBuilderItem(
          prompt: 'Active -> Passive: Rewrite "A Spanish explorer painted this map in 1605."',
          wordTiles: ['This', 'map', 'was', 'painted', 'by', 'a', 'Spanish', 'explorer', 'in', '1605', '.'],
          answerSentence: 'This map was painted by a Spanish explorer in 1605.',
          explanation: 'Object "This map" becomes the passive subject with "was painted by...".',
        ),
        SentenceBuilderItem(
          prompt: 'Passive with Do-er (design): Order the tiles.',
          wordTiles: ['The', 'stone', 'courtyard', 'was', 'designed', 'by', 'royal', 'architects', '.'],
          answerSentence: 'The stone courtyard was designed by royal architects.',
          explanation: 'Passive with do-er: was designed + by royal architects.',
        ),
        SentenceBuilderItem(
          prompt: 'Spot the correct passive sentence WITHOUT a do-er:',
          choiceOptions: [
            'The broken roof tiles were replaced before the rainy season.',
            'The broken roof tiles was replaced before the rainy season.',
            'The broken roof tiles were replace before the rainy season.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The broken roof tiles were replaced before the rainy season.',
          explanation: 'Plural subject "tiles" + "were" + V3 "replaced".',
        ),
        SentenceBuilderItem(
          prompt: 'Active -> Passive: Rewrite "Heavy storms damaged the lighthouse roof."',
          choiceOptions: [
            'Heavy storms were damaged the lighthouse roof.',
            'The lighthouse roof was damaged by heavy storms.',
            'The lighthouse roof damaged by heavy storms.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'The lighthouse roof was damaged by heavy storms.',
          explanation: 'Passive: "The lighthouse roof was damaged by heavy storms."',
        ),
      ],
    ),
    'game_24a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension: Heritage & Architecture',
      subtitle: 'Unit 24A • Extension Practice',
      instructions:
          'Unscramble 10 fresh words about historic sites, architecture, and cultural preservation!',
      completionTitle: 'Heritage Vocabulary Master!',
      completionSubtitle:
          'You unscrambled all 10 heritage vocabulary words!',
      items: [
        WordScrambleItem(
          targetWord: 'monument',
          clue: 'An old structure built to remember an important event or person.',
          meaning: 'Historic memorial structure',
          imageAsset: 'assets/starter_images/u24a_1.jpg',
          hint: '8 letters: m o _ _ m e n t',
        ),
        WordScrambleItem(
          targetWord: 'sculpture',
          clue: 'A piece of art created by carving stone, wood, or metal.',
          meaning: 'Carved stone or metal art',
          imageAsset: 'assets/starter_images/u24a_2.jpg',
          hint: '9 letters: s c u _ _ t u r e',
        ),
        WordScrambleItem(
          targetWord: 'preserve',
          clue: 'To keep an old building or tradition safe from damage.',
          meaning: 'Protect for the future',
          imageAsset: 'assets/starter_images/u24a_1.jpg',
          hint: '8 letters: p r e _ _ r v e',
        ),
        WordScrambleItem(
          targetWord: 'courtyard',
          clue: 'An open square space surrounded by stone walls inside a palace or temple.',
          meaning: 'Open inner square',
          imageAsset: 'assets/starter_images/u24a_2.jpg',
          hint: '9 letters: c o u _ _ y a r d',
        ),
        WordScrambleItem(
          targetWord: 'heritage',
          clue: 'Historic traditions, buildings, and culture passed down to us.',
          meaning: 'Valued cultural history',
          imageAsset: 'assets/starter_images/u24a_1.jpg',
          hint: '8 letters: h e r _ _ a g e',
        ),
        WordScrambleItem(
          targetWord: 'landmark',
          clue: 'A famous building or feature that helps you recognise a place.',
          meaning: 'Famous recognizable site',
          imageAsset: 'assets/starter_images/u24a_1.jpg',
          hint: '8 letters: l a n _ _ a r k',
        ),
        WordScrambleItem(
          targetWord: 'dynasty',
          clue: 'A series of rulers from the same family over many years.',
          meaning: 'Line of royal rulers',
          imageAsset: 'assets/starter_images/u24a_1.jpg',
          hint: '7 letters: d y _ _ s t y',
        ),
        WordScrambleItem(
          targetWord: 'carving',
          clue: 'A decorative shape cut carefully into wood or stone.',
          meaning: 'Cut artistic design',
          imageAsset: 'assets/starter_images/u24a_2.jpg',
          hint: '7 letters: c a r _ _ n g',
        ),
        WordScrambleItem(
          targetWord: 'gallery',
          clue: 'A long hall or room where art and statues are shown.',
          meaning: 'Art or exhibition hall',
          imageAsset: 'assets/starter_images/u24a_2.jpg',
          hint: '7 letters: g a l _ _ r y',
        ),
        WordScrambleItem(
          targetWord: 'pillar',
          clue: 'A tall stone column that holds up the roof of a building.',
          meaning: 'Tall supporting column',
          imageAsset: 'assets/starter_images/u24a_1.jpg',
          hint: '6 letters: p i _ _ a r',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 24B GAME SPECS
    // =========================================================================
    'game_24b_1': const SorterGameSpec(
      title: 'Direct vs Indirect vs Mistake Sorter',
      subtitle: 'Unit 24B • Book Pages 133–134 (Activities 3B, 4 & 5B)',
      instructions:
          'Sort each sentence into Direct Question, Correct Indirect Question, or Indirect Question with a Mistake.',
      completionTitle: 'Question Forms Mastered!',
      completionSubtitle:
          'You spotted every direct question, polite indirect question, and word-order mistake!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'direct',
          label: 'Direct Question',
          colorHex: '#0EA5E9',
          iconName: 'help',
        ),
        SorterCategory(
          id: 'indirect_ok',
          label: 'Polite Indirect (Correct)',
          colorHex: '#10B981',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'indirect_err',
          label: 'Indirect Mistake (Fix Me!)',
          colorHex: '#EF4444',
          iconName: 'warning',
        ),
      ],
      items: [
        SorterItem(
          text: 'How often do you have your football practice?',
          hint: 'Activity 3B #1: Direct question starting with "How often do...".',
          correctCategoryId: 'direct',
        ),
        SorterItem(
          text: 'Which state are you from?',
          hint: 'Activity 3B #4: Direct question with "are you".',
          correctCategoryId: 'direct',
        ),
        SorterItem(
          text: 'When was Angkor Wat built?',
          hint: 'Activity 3B #5: Direct question with "was Angkor Wat".',
          correctCategoryId: 'direct',
        ),
        SorterItem(
          text: 'How much does it cost?',
          hint: 'Activity 3B #8 & Look Box: Direct question with "does it cost".',
          correctCategoryId: 'direct',
        ),
        SorterItem(
          text: 'Can you tell me how often you have your football practice?',
          hint: 'Activity 3B #2: Heard in recording — polite indirect question.',
          correctCategoryId: 'indirect_ok',
        ),
        SorterItem(
          text: 'Would you mind telling me which state you\'re from?',
          hint: 'Activity 3B #3: Heard in recording — polite indirect question.',
          correctCategoryId: 'indirect_ok',
        ),
        SorterItem(
          text: 'Can you tell me when Angkor Wat was built?',
          hint: 'Activity 3B #6: Heard in recording — "Angkor Wat was built" (statement order).',
          correctCategoryId: 'indirect_ok',
        ),
        SorterItem(
          text: 'Do you have any idea how much it costs?',
          hint: 'Activity 3B #7 & Look Box: "does" is deleted -> "it costs".',
          correctCategoryId: 'indirect_ok',
        ),
        SorterItem(
          text: 'Can you tell me how many smiling faces does Prasat Bayon have?',
          hint: 'Activity 5B Example: Error! Should be "...how many smiling faces Prasat Bayon has?"',
          correctCategoryId: 'indirect_err',
        ),
        SorterItem(
          text: 'Do you know which century was this temple built in?',
          hint: 'Activity 5B #1: Error! Should be "...which century this temple was built in?"',
          correctCategoryId: 'indirect_err',
        ),
        SorterItem(
          text: 'Do you have any idea who can you suggest to be my tour guide?',
          hint: 'Activity 5B #2: Error! Should be "...who you can suggest to be my tour guide?"',
          correctCategoryId: 'indirect_err',
        ),
        SorterItem(
          text: 'Would you mind telling me what does irrigation mean?',
          hint: 'Activity 5B #4: Error! Delete "does" -> "...what irrigation means?"',
          correctCategoryId: 'indirect_err',
        ),
      ],
    ),
    'game_24b_2': const QuizDetectiveGameSpec(
      title: 'Andy & Kosal\'s Siem Reap Tour Detective',
      subtitle: 'Unit 24B • Book Pages 132–134 (Activities 3, 4 & 5B)',
      instructions:
          'Use Somnang, Kosal & Andy\'s conversation and the Look Box rules to solve every clue!',
      completionTitle: 'Siem Reap Tour Solved!',
      completionSubtitle:
          'You mastered all 10 Unit 24B listening and indirect question clues!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 3A #1 (Page 133): Somnang says, "I\'ve already booked a ___ to take you around for the whole day."',
          question: 'What transportation do Andy and Kosal use today?',
          choices: [
            'A tuktuk',
            'A bicycle',
            'A bus',
            'A boat',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3A #1: Tuktuk.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A #2 (Page 133): Andy answers Kosal\'s polite question about America.',
          question: 'Which state in America does Andy come from?',
          choices: [
            'California',
            'Hawaii',
            'Texas',
            'Florida',
          ],
          correctIndex: 1,
          explanation: 'TG Activity 3A #2: Hawaii (a group of islands in the Pacific).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A #3 (Page 133): Kosal says, "We\'re going to ___ now and we\'ll spend some time there until lunch."',
          question: 'Where is Kosal taking Andy this morning?',
          choices: [
            'Phnom Penh',
            'Angkor Wat (Prasat Angkor Wat)',
            'Mondulkiri',
            'Tonle Sap Lake',
          ],
          correctIndex: 1,
          explanation: 'TG Activity 3A #3: Angkor Wat.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A #4 & #5 (Page 133): Talking about temple passes at the ticket centre.',
          question: 'Does Kosal know how much the ticket is, and what kind of pass will Andy buy?',
          choices: [
            'Yes, he knows; a seven-day pass',
            'No, he doesn\'t; a one-day pass',
            'No, he doesn\'t; a three-day pass',
            'Yes, it is free for Americans',
          ],
          correctIndex: 1,
          explanation: 'TG Activity 3A #4–5: No, he doesn\'t. Andy will buy a one-day pass (one-day ticket) to see three temples today.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3B & 4 (Page 133): Listen again to Andy & Kosal.',
          question: 'Which 4 questions from Activity 3B were actually heard in the recording (and are indirect)?',
          choices: [
            '1, 4, 5, 8',
            '2, 3, 6, 7',
            '1, 2, 3, 4',
            '5, 6, 7, 8',
          ],
          correctIndex: 1,
          explanation: 'TG Activity 3B & 4: Questions 2, 3, 6, 7 are in the recording and are all indirect questions.',
        ),
        QuizDetectiveItem(
          clueText: 'Look Box (Page 133): Direct: "How much does it cost?" -> Indirect: "Do you have any idea how much it costs?"',
          question: 'Why do we use indirect questions, and what happens to "does" and word order?',
          choices: [
            'To sound more polite; delete "does" and use statement word order (subject + verb)',
            'To sound angry; add "did" before the subject',
            'Only for past actions; put the verb before the subject',
            'To make commands; drop the question mark',
          ],
          correctIndex: 0,
          explanation: 'Look Box: We use indirect questions to sound more polite. The second part is no longer a question by itself, so delete "does" and use statement order.',
        ),
        QuizDetectiveItem(
          clueText: 'Audioscript (TG p.132): Andy asks Kosal about his football club.',
          question: 'How often does Kosal go to his football club?',
          choices: [
            'Every day after school',
            'Once a week on the weekend',
            'Twice a month',
            'Never',
          ],
          correctIndex: 1,
          explanation: 'Audioscript: "I only have time to go to the football club once a week on the weekend."',
        ),
        QuizDetectiveItem(
          clueText: 'Audioscript (TG p.132): Why can\'t Somnang drive Andy and Kosal around today?',
          question: 'What is Somnang doing today?',
          choices: [
            'He is going to Hawaii',
            'He has an important work event to attend',
            'He has football practice',
            'He is working at the ticket centre',
          ],
          correctIndex: 1,
          explanation: 'Audioscript: Somnang says he has an important work event to attend, so he will see them at dinner.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5B #3 (Page 134): "Can you tell me where was the capital city of Khmer Empire located?"',
          question: 'Which corrected sentence fixes the word-order mistake in Activity 5B #3?',
          choices: [
            'Can you tell me where the capital city of Khmer Empire was located?',
            'Can you tell me where did the capital city of Khmer Empire located?',
            'Can you tell me where is was the capital city located?',
            'Can you tell me was where the capital city located?',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 5B #3: "Can you tell me where the capital city of Khmer Empire was located?"',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5B #4 (Page 134): "Would you mind telling me what does irrigation mean?"',
          question: 'Which corrected sentence fixes Activity 5B #4?',
          choices: [
            'Would you mind telling me what irrigation mean?',
            'Would you mind telling me what irrigation means?',
            'Would you mind telling me what is irrigation mean?',
            'Would you mind telling me does what irrigation mean?',
          ],
          correctIndex: 1,
          explanation: 'TG Activity 5B #4: Delete "does" and add -s to "mean" -> "Would you mind telling me what irrigation means?"',
        ),
      ],
    ),
    'game_24b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension: Polite Travel Questions',
      subtitle: 'Unit 24B • Extension Practice',
      instructions:
          'Turn direct travel questions into polite indirect questions with statement word order!',
      completionTitle: 'Polite Questions Mastered!',
      completionSubtitle:
          'You built all 10 indirect questions for travel and daily life!',
      items: [
        SentenceBuilderItem(
          prompt: 'At a museum desk: Turn "What time does the gallery close?" into an indirect question.',
          wordTiles: ['Could', 'you', 'tell', 'me', 'what', 'time', 'the', 'gallery', 'closes', '?'],
          answerSentence: 'Could you tell me what time the gallery closes?',
          explanation: 'Delete "does" and add -s to "close" -> statement order "the gallery closes".',
        ),
        SentenceBuilderItem(
          prompt: 'At a train station: Choose the polite indirect question for "Where is platform four?"',
          choiceOptions: [
            'Do you know where is platform four?',
            'Do you know where platform four is?',
            'Do you know does platform four is?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Do you know where platform four is?',
          explanation: 'Put the verb "is" after the subject "platform four".',
        ),
        SentenceBuilderItem(
          prompt: 'Hotel check-in: Order the words to ask about breakfast.',
          wordTiles: ['Do', 'you', 'have', 'any', 'idea', 'when', 'breakfast', 'starts', '?'],
          answerSentence: 'Do you have any idea when breakfast starts?',
          explanation: 'Statement word order: "when breakfast starts" (no "does").',
        ),
        SentenceBuilderItem(
          prompt: 'City bus stop: Choose the correct indirect question for "How long does the journey take?"',
          choiceOptions: [
            'Would you mind telling me how long the journey takes?',
            'Would you mind telling me how long does the journey take?',
            'Would you mind telling me how long takes the journey?',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Would you mind telling me how long the journey takes?',
          explanation: 'Delete "does" and use singular verb "takes".',
        ),
        SentenceBuilderItem(
          prompt: 'Airport desk: Order the tiles to ask about gate location.',
          wordTiles: ['Can', 'you', 'tell', 'me', 'which', 'gate', 'our', 'flight', 'leaves', 'from', '?'],
          answerSentence: 'Can you tell me which gate our flight leaves from?',
          explanation: 'Statement order: "our flight leaves from".',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the word-order mistake: "Do you know why was the road closed?"',
          choiceOptions: [
            'Do you know why did the road closed?',
            'Do you know why the road closed was?',
            'Do you know why the road was closed?',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Do you know why the road was closed?',
          explanation: 'Subject "the road" comes before "was closed".',
        ),
        SentenceBuilderItem(
          prompt: 'Night market: Order the tiles to ask politely about a souvenir price.',
          wordTiles: ['Do', 'you', 'know', 'how', 'much', 'this', 'scarf', 'costs', '?'],
          answerSentence: 'Do you know how much this scarf costs?',
          explanation: 'Singular "this scarf" takes "costs" without "does".',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the mistake: "Can you tell me where did they buy those tickets?"',
          choiceOptions: [
            'Can you tell me where they bought those tickets?',
            'Can you tell me where bought they those tickets?',
            'Can you tell me where they did bought those tickets?',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Can you tell me where they bought those tickets?',
          explanation: 'Delete "did" and change "buy" to past simple "bought".',
        ),
        SentenceBuilderItem(
          prompt: 'Bike rental shop: Order the tiles to ask who owns the shop.',
          wordTiles: ['Do', 'you', 'have', 'any', 'idea', 'who', 'runs', 'this', 'shop', '?'],
          answerSentence: 'Do you have any idea who runs this shop?',
          explanation: 'When "who" is the subject, keep normal order "who runs this shop".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the polite indirect version of "When can we board the boat?"',
          choiceOptions: [
            'Would you mind telling me when can we board the boat?',
            'Would you mind telling me when we can board the boat?',
            'Would you mind telling me when do we can board the boat?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Would you mind telling me when we can board the boat?',
          explanation: 'Subject "we" comes before modal "can".',
        ),
      ],
    ),
    'game_24b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension: Travel & Hospitality',
      subtitle: 'Unit 24B • Extension Practice',
      instructions:
          'Unscramble 10 fresh words about international travel, hotels, and sightseeing!',
      completionTitle: 'Travel Vocabulary Master!',
      completionSubtitle:
          'You unscrambled all 10 travel words!',
      items: [
        WordScrambleItem(
          targetWord: 'itinerary',
          clue: 'A detailed plan or schedule of places to visit on a trip.',
          meaning: 'Planned travel schedule',
          imageAsset: 'assets/starter_images/u24b_1.jpg',
          hint: '9 letters: i t _ n e r _ r y',
        ),
        WordScrambleItem(
          targetWord: 'brochure',
          clue: 'A thin folded booklet giving tourist information about a site.',
          meaning: 'Tourist info booklet',
          imageAsset: 'assets/starter_images/u24b_1.jpg',
          hint: '8 letters: b r o _ _ u r e',
        ),
        WordScrambleItem(
          targetWord: 'souvenir',
          clue: 'A small gift you buy on holiday to remember a place.',
          meaning: 'Holiday keepsake gift',
          imageAsset: 'assets/starter_images/u24b_2.jpg',
          hint: '8 letters: s o u _ _ n i r',
        ),
        WordScrambleItem(
          targetWord: 'passport',
          clue: 'An official travel document needed when crossing borders.',
          meaning: 'International ID book',
          imageAsset: 'assets/starter_images/u24b_2.jpg',
          hint: '8 letters: p a s _ _ o r t',
        ),
        WordScrambleItem(
          targetWord: 'departure',
          clue: 'The time when a plane, train, or tour bus leaves.',
          meaning: 'Act of leaving',
          imageAsset: 'assets/starter_images/u24b_1.jpg',
          hint: '9 letters: d e p _ _ t u r e',
        ),
        WordScrambleItem(
          targetWord: 'reception',
          clue: 'The front desk at a hotel where guests check in.',
          meaning: 'Hotel front desk',
          imageAsset: 'assets/starter_images/u24b_1.jpg',
          hint: '9 letters: r e c _ _ t i o n',
        ),
        WordScrambleItem(
          targetWord: 'excursion',
          clue: 'A short organized day trip to see an interesting place.',
          meaning: 'Short sightseeing trip',
          imageAsset: 'assets/starter_images/u24b_2.jpg',
          hint: '9 letters: e x c _ _ s i o n',
        ),
        WordScrambleItem(
          targetWord: 'luggage',
          clue: 'Suitcases and bags packed for a journey.',
          meaning: 'Travel bags',
          imageAsset: 'assets/starter_images/u24b_2.jpg',
          hint: '7 letters: l u _ _ a g e',
        ),
        WordScrambleItem(
          targetWord: 'currency',
          clue: 'The money system used in a country, such as riel or dollars.',
          meaning: 'National money',
          imageAsset: 'assets/starter_images/u24b_1.jpg',
          hint: '8 letters: c u r _ _ n c y',
        ),
        WordScrambleItem(
          targetWord: 'destination',
          clue: 'The final city or place that a traveller is going to.',
          meaning: 'Place you travel to',
          imageAsset: 'assets/starter_images/u24b_2.jpg',
          hint: '11 letters: d e s _ i n a _ i o n',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 25A GAME SPECS
    // =========================================================================
    'game_25a_1': const SorterGameSpec(
      title: 'Degrees of Certainty Modal Sorter',
      subtitle: 'Unit 25A • Book Pages 136–137 (Activities 4B, 5 & 6)',
      instructions:
          'Sort each sentence according to the modal\'s certainty level: Positive Very Sure (must), Positive Possible (could/may/might), Negative Very Sure (can\'t), or Negative Not Sure (might not).',
      completionTitle: 'Degrees of Certainty Mastered!',
      completionSubtitle:
          'You sorted all 12 modal sentences accurately!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'pos_sure',
          label: 'Positive: Very Sure (must)',
          colorHex: '#10B981',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'pos_possible',
          label: 'Positive: Possible (could/may/might)',
          colorHex: '#0EA5E9',
          iconName: 'help',
        ),
        SorterCategory(
          id: 'neg_sure',
          label: 'Negative: Very Sure (can\'t)',
          colorHex: '#EF4444',
          iconName: 'block',
        ),
        SorterCategory(
          id: 'neg_unsure',
          label: 'Negative: Not Sure (might/may not)',
          colorHex: '#F59E0B',
          iconName: 'warning',
        ),
      ],
      items: [
        SorterItem(
          text: 'The parents of the Sherpa children must be worried.',
          hint: 'Activity 4A #4: "must" = positive very sure.',
          correctCategoryId: 'pos_sure',
        ),
        SorterItem(
          text: 'They must be watching a scary movie.',
          hint: 'Activity 5 #2 (d): Children are screaming -> very sure positive.',
          correctCategoryId: 'pos_sure',
        ),
        SorterItem(
          text: 'She must be hungry.',
          hint: 'Activity 6 Example: Girl staring at a big cake -> "must".',
          correctCategoryId: 'pos_sure',
        ),
        SorterItem(
          text: 'Some people think the Yeti might be a bear.',
          hint: 'Activity 4A #1: "might" = positive not sure.',
          correctCategoryId: 'pos_possible',
        ),
        SorterItem(
          text: 'The Yeti could be a hybrid of a polar bear and a brown bear.',
          hint: 'Activity 4A #2: "could" = positive possible.',
          correctCategoryId: 'pos_possible',
        ),
        SorterItem(
          text: 'She could be sick today.',
          hint: 'Activity 5 #6 (c): Our teacher isn\'t here today.',
          correctCategoryId: 'pos_possible',
        ),
        SorterItem(
          text: 'He might be happy about the holiday.',
          hint: 'Activity 5 #3 (f): Soksan is smiling a lot today.',
          correctCategoryId: 'pos_possible',
        ),
        SorterItem(
          text: 'Others think the Yeti can\'t exist.',
          hint: 'Activity 4A #3: "can\'t" = negative very sure.',
          correctCategoryId: 'neg_sure',
        ),
        SorterItem(
          text: 'Really? It can\'t be that small.',
          hint: 'Activity 5 #5 (b): "Canada is smaller than Cambodia."',
          correctCategoryId: 'neg_sure',
        ),
        SorterItem(
          text: 'They can\'t be friends.',
          hint: 'Activity 6 #4 (TG p.137): Two men arguing angrily.',
          correctCategoryId: 'neg_sure',
        ),
        SorterItem(
          text: 'They might not be working.',
          hint: 'Activity 6 #2 (TG p.137): Two women laughing at a café.',
          correctCategoryId: 'neg_unsure',
        ),
        SorterItem(
          text: 'The Yeti may not live near warm beaches.',
          hint: '"may not" = negative not sure.',
          correctCategoryId: 'neg_unsure',
        ),
      ],
    ),
    'game_25a_2': const QuizDetectiveGameSpec(
      title: 'Legend of the Yeti & Clue Detective',
      subtitle: 'Unit 25A • Book Pages 135–137 (Activities 2, 3 & 4)',
      instructions:
          'Read the clues from Channy\'s Yeti report and vocabulary definitions to crack every case!',
      completionTitle: 'Yeti Mystery Solved!',
      completionSubtitle:
          'You solved all 10 Unit 25A mystery and modal clues!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A #1 & #2 (Page 135): Matching words with definitions',
          question: 'Which words mean "the mark made by a person or animal\'s foot" and "difficult or impossible to understand"?',
          choices: [
            'footprint and mysterious',
            'legend and hybrid',
            'evidence and ape',
            'Himalayas and Sherpa',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A: 1. footprint (b); 2. mysterious (d).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #3, #4 & #5 (Page 135): Matching words with definitions',
          question: 'What do "legend", "hybrid", and "evidence" mean?',
          choices: [
            'a traditional unproven story; a mixture of 2+ things; reasons for believing something is/isn\'t true',
            'large primates; snowy mountains; a scary movie',
            'a footprint in snow; a dangerous wild animal; a bear',
            'a teacher from China; a hunter; an office worker',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A: 3. legend (a); 4. hybrid (c); 5. evidence (e); Example: ape (f).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A (TG p.135): Channy\'s school presentation on the Yeti',
          question: 'What 3 views were expressed about the Yeti in Channy\'s report?',
          choices: [
            '1) Half man, half bear (bear man); 2) Half man, half ape (ape man); 3) It\'s nothing — it doesn\'t exist',
            '1) A friendly pet; 2) A kind of bird; 3) A robot',
            '1) A ghost; 2) A vampire; 3) A monster under a bed',
            '1) A polar bear in Cambodia; 2) A giant fish; 3) A tree',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3A Answers: 1. bear man; 2. ape man; 3. nothing (doesn\'t exist).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3B #1 & #2 (Page 136): Listening comprehension',
          question: 'Where does the Yeti supposedly live, and when did Charles Howard Bury first find footprints?',
          choices: [
            'In the Yeti mountain; in 1979',
            'In the Himalayas; in 1921',
            'In the North mountains; in 1861',
            'In Siem Reap; in 2013',
          ],
          correctIndex: 1,
          explanation: 'TG Activity 3B #1–2: 1. c (Himalayas); 2. a (1921).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3B #3 (Page 136): DNA analysis study',
          question: 'Based on DNA analysis, some scientists thought the Yeti could be a hybrid between...',
          choices: [
            'a polar bear and an ape',
            'an ape and a brown bear',
            'a polar bear and a brown bear',
            'a gorilla and a wolf',
          ],
          correctIndex: 2,
          explanation: 'TG Activity 3B #3: c (a polar bear and a brown bear) — though later scientists disproved this because the hair DNA was damaged.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3B #4 & #5 (Page 136): Existence & Sherpa stories',
          question: 'Why do skeptics doubt the Yeti, and why do Sherpa people want their children to stay close?',
          choices: [
            'Not enough evidence; there are many dangerous wild animals in the mountains',
            'Too many photographs; children have to care for parents',
            'Not enough footprints; children like staying at home',
            'Too much DNA; it is very hot in Nepal',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3B #4–5: 4. b (evidence); 5. a (many dangerous wild animals in the mountains).',
        ),
        QuizDetectiveItem(
          clueText: 'Audioscript (TG p.135): "Whether the Yeti is a bear man or an ape man, one thing is certain — it can\'t be small."',
          question: 'What average height do some people say the Yeti is?',
          choices: [
            'About 3 feet (0.9 metres)',
            'About 6 feet (1.8 metres)',
            'About 12 feet (3.6 metres)',
            'About 1 foot (0.3 metres)',
          ],
          correctIndex: 1,
          explanation: 'Audioscript: "some people say its average height is about 6 feet (1.8 metres)."',
        ),
        QuizDetectiveItem(
          clueText: 'Look Box (Page 136): "Subject + modals + verb (infinitive form)."',
          question: 'Which sentence follows the Look Box grammar rule correctly?',
          choices: [
            'The Yeti might to be a bear.',
            'The Yeti might being a bear.',
            'The Yeti might be a bear.',
            'The Yeti mights be a bear.',
          ],
          correctIndex: 2,
          explanation: 'Look Box: Modals are always followed by the bare infinitive verb form (be).',
        ),
        QuizDetectiveItem(
          clueText: 'TG Focus Note #1 (p.136): "MUST as a modal of probability doesn\'t have a negative form."',
          question: 'Which sentence is the true negative opposite of "It must be small" (very sure it is NOT small)?',
          choices: [
            'It mustn\'t be small.',
            'It can\'t be small.',
            'It doesn\'t must be small.',
            'It isn\'t must small.',
          ],
          correctIndex: 1,
          explanation: 'TG Focus (p.136): The very sure negative modal is "can\'t" (NOT "mustn\'t").',
        ),
        QuizDetectiveItem(
          clueText: 'TG Focus Note #2 (p.136): General possibility vs specific event',
          question: 'Which sentence uses "can" correctly for a general statement of possibility?',
          choices: [
            'Where\'s Panha? I\'m not sure. He can be at school.',
            'It can get very cold here in the mountains.',
            'That shadow can be a bear right now.',
            'She can being sick today.',
          ],
          correctIndex: 1,
          explanation: 'TG Focus (p.136): Use "can" for general statements ("It can get very cold here."), NOT for specific events ("He might/could be at school.").',
        ),
      ],
    ),
    'game_25a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension: Mystery Deduction Builder',
      subtitle: 'Unit 25A • Extension Practice',
      instructions:
          'Build or choose logical deductions using must, could, may, might, and can\'t + bare infinitive for brand-new clues.',
      completionTitle: 'Deductions Mastered!',
      completionSubtitle:
          'You completed all 10 modal deduction challenges!',
      items: [
        SentenceBuilderItem(
          prompt: 'Clue: Every light is off and the car is gone. (Very sure negative: at home)',
          wordTiles: ['They', 'can\'t', 'be', 'at', 'home', 'right', 'now', '.'],
          answerSentence: 'They can\'t be at home right now.',
          explanation: 'Use "can\'t be" (never "mustn\'t be") when you are very sure something is not true.',
        ),
        SentenceBuilderItem(
          prompt: 'Clue: Nita has won three gold medals in swimming.',
          choiceOptions: [
            'She must to train very hard every week.',
            'She must train very hard every week.',
            'She can\'t train very hard every week.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'She must train very hard every week.',
          explanation: 'Modals take the bare infinitive ("train"), and strong evidence uses "must".',
        ),
        SentenceBuilderItem(
          prompt: 'Clue: The sky is full of grey clouds, though it is dry now. (Possible)',
          wordTiles: ['It', 'might', 'rain', 'later', 'this', 'afternoon', '.'],
          answerSentence: 'It might rain later this afternoon.',
          explanation: '"might + infinitive" expresses a possibility you are not completely sure about.',
        ),
        SentenceBuilderItem(
          prompt: 'Clue: Someone left a white coat and a stethoscope on the chair.',
          choiceOptions: [
            'The owner must be a doctor.',
            'The owner can\'t be a doctor.',
            'The owner might not being a doctor.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The owner must be a doctor.',
          explanation: 'Strong visual evidence supports "must be".',
        ),
        SentenceBuilderItem(
          prompt: 'Clue: You hear footsteps in the hall, though your sister is in Siem Reap.',
          wordTiles: ['That', 'could', 'be', 'our', 'neighbour', 'outside', '.'],
          answerSentence: 'That could be our neighbour outside.',
          explanation: '"could be" offers a reasonable possibility.',
        ),
        SentenceBuilderItem(
          prompt: 'Clue: He looks at the menu for ten minutes without ordering.',
          choiceOptions: [
            'He mustn\'t be hungry.',
            'He can\'t liking the food.',
            'He may not know what to order.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'He may not know what to order.',
          explanation: '"may not + bare infinitive" expresses negative uncertainty.',
        ),
        SentenceBuilderItem(
          prompt: 'Clue: The lock on the old chest is rusty and covered in dust.',
          wordTiles: ['Nobody', 'can', 'open', 'this', 'chest', 'easily', '.'],
          answerSentence: 'Nobody can open this chest easily.',
          explanation: 'General statement / ability: modal + bare infinitive.',
        ),
        SentenceBuilderItem(
          prompt: 'Clue: Look at the wet umbrella by the front door.',
          choiceOptions: [
            'It must be raining outside.',
            'It can\'t be raining outside.',
            'It might not is raining outside.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'It must be raining outside.',
          explanation: 'Wet umbrella = very sure positive deduction ("must be raining").',
        ),
        SentenceBuilderItem(
          prompt: 'Clue: A museum ring is 3,000 years old.',
          wordTiles: ['That', 'gold', 'ring', 'can\'t', 'be', 'modern', '.'],
          answerSentence: 'That gold ring can\'t be modern.',
          explanation: 'Very sure negative deduction uses "can\'t be".',
        ),
        SentenceBuilderItem(
          prompt: 'Clue: A parcel has no name on the box, only a stamp from Japan.',
          choiceOptions: [
            'It mustn\'t come from Cambodia.',
            'It might come from my cousin in Tokyo.',
            'It could coming from Tokyo.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'It might come from my cousin in Tokyo.',
          explanation: 'Possible origin -> "might come".',
        ),
      ],
    ),
    'game_25a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension: Mystery & Investigation',
      subtitle: 'Unit 25A • Extension Practice',
      instructions:
          'Unscramble 10 fresh words about clues, expeditions, and unsolved mysteries!',
      completionTitle: 'Mystery Vocabulary Master!',
      completionSubtitle:
          'You unscrambled all 10 investigation words!',
      items: [
        WordScrambleItem(
          targetWord: 'suspect',
          clue: 'Someone detectives think may have done something wrong.',
          meaning: 'Person under suspicion',
          imageAsset: 'assets/starter_images/u25a_1.jpg',
          hint: '7 letters: s u s _ _ c t',
        ),
        WordScrambleItem(
          targetWord: 'witness',
          clue: 'A person who saw an event happen with their own eyes.',
          meaning: 'Person who saw something',
          imageAsset: 'assets/starter_images/u25a_1.jpg',
          hint: '7 letters: w i t _ _ s s',
        ),
        WordScrambleItem(
          targetWord: 'theory',
          clue: 'An idea used to explain why something strange happened.',
          meaning: 'Possible explanation',
          imageAsset: 'assets/starter_images/u25a_2.jpg',
          hint: '6 letters: t h _ _ r y',
        ),
        WordScrambleItem(
          targetWord: 'shadow',
          clue: 'A dark shape made on the ground when light is blocked.',
          meaning: 'Dark outline shape',
          imageAsset: 'assets/starter_images/u25a_1.jpg',
          hint: '6 letters: s h _ _ o w',
        ),
        WordScrambleItem(
          targetWord: 'expedition',
          clue: 'A long, carefully planned journey to explore mountains or forests.',
          meaning: 'Exploration journey',
          imageAsset: 'assets/starter_images/u25a_1.jpg',
          hint: '10 letters: e x p _ d i t _ o n',
        ),
        WordScrambleItem(
          targetWord: 'clue',
          clue: 'A small fact or object that helps solve a puzzle or mystery.',
          meaning: 'Helpful hint or sign',
          imageAsset: 'assets/starter_images/u25a_2.jpg',
          hint: '4 letters: c _ _ e',
        ),
        WordScrambleItem(
          targetWord: 'phenomenon',
          clue: 'An unusual natural event or fact that people notice and study.',
          meaning: 'Remarkable event',
          imageAsset: 'assets/starter_images/u25a_2.jpg',
          hint: '10 letters: p h e _ o m e _ o n',
        ),
        WordScrambleItem(
          targetWord: 'rumour',
          clue: 'Information passed from person to person that may not be true.',
          meaning: 'Unconfirmed story',
          imageAsset: 'assets/starter_images/u25a_2.jpg',
          hint: '6 letters: r u _ _ u r',
        ),
        WordScrambleItem(
          targetWord: 'vanish',
          clue: 'To disappear suddenly so nobody can see where it went.',
          meaning: 'Disappear suddenly',
          imageAsset: 'assets/starter_images/u25a_1.jpg',
          hint: '6 letters: v a _ _ s h',
        ),
        WordScrambleItem(
          targetWord: 'skeptic',
          clue: 'A person who doubts strange claims until strong proof is shown.',
          meaning: 'Doubting thinker',
          imageAsset: 'assets/starter_images/u25a_2.jpg',
          hint: '7 letters: s k e _ _ i c',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 25B GAME SPECS
    // =========================================================================
    'game_25b_1': const SorterGameSpec(
      title: 'Ghost Vocabulary Word Class Sorter',
      subtitle: 'Unit 25B • Book Pages 138–140 (Activity 2 & TG Extension)',
      instructions:
          'Sort the Unit 25B reading words into Nouns (people/things), Verbs (actions), or Adjectives (describing words).',
      completionTitle: 'Word Classes Sorted!',
      completionSubtitle:
          'You classified all 12 Unit 25B ghost-story vocabulary words!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'nouns',
          label: 'Nouns (Things / People)',
          colorHex: '#4F46E5',
          iconName: 'category',
        ),
        SorterCategory(
          id: 'verbs',
          label: 'Verbs (Actions)',
          colorHex: '#10B981',
          iconName: 'bolt',
        ),
        SorterCategory(
          id: 'adjectives',
          label: 'Adjectives (Describing)',
          colorHex: '#F59E0B',
          iconName: 'style',
        ),
      ],
      items: [
        SorterItem(
          text: 'unfinished business',
          hint: 'TG p.140 Extension: Noun — something that hasn\'t been done yet.',
          correctCategoryId: 'nouns',
        ),
        SorterItem(
          text: 'rituals',
          hint: 'TG p.140 Extension: Noun — actions or words performed regularly in a ceremony.',
          correctCategoryId: 'nouns',
        ),
        SorterItem(
          text: 'the living',
          hint: 'TG p.140 Extension: Noun — all the people who are still alive.',
          correctCategoryId: 'nouns',
        ),
        SorterItem(
          text: 'offerings',
          hint: 'Noun — gifts or food given to appease spirits.',
          correctCategoryId: 'nouns',
        ),
        SorterItem(
          text: 'spirits',
          hint: 'Noun — Ghosts are believed to be the spirits of people who have died.',
          correctCategoryId: 'nouns',
        ),
        SorterItem(
          text: 'provoke',
          hint: 'TG p.140 Extension: Verb — to try to make a person or animal angry.',
          correctCategoryId: 'verbs',
        ),
        SorterItem(
          text: 'appease',
          hint: 'TG p.140 Extension: Verb — to make somebody less angry by giving what they want.',
          correctCategoryId: 'verbs',
        ),
        SorterItem(
          text: 'haunt',
          hint: 'TG p.140 Extension: Verb — to appear to someone in the form of a ghost.',
          correctCategoryId: 'verbs',
        ),
        SorterItem(
          text: 'scare',
          hint: 'Verb — Ghosts don\'t usually harm people, but they may scare them.',
          correctCategoryId: 'verbs',
        ),
        SorterItem(
          text: 'misty',
          hint: 'TG p.140 Extension: Adjective — blurry or fuzzy ("misty white figures").',
          correctCategoryId: 'adjectives',
        ),
        SorterItem(
          text: 'haunted',
          hint: 'Adjective — "people think that house over there is haunted."',
          correctCategoryId: 'adjectives',
        ),
        SorterItem(
          text: 'fuzzy',
          hint: 'Adjective — definition of "misty" (blurry or fuzzy).',
          correctCategoryId: 'adjectives',
        ),
      ],
    ),
    'game_25b_2': const QuizDetectiveGameSpec(
      title: 'Ghosts, Festivals & Vampires Detective',
      subtitle: 'Unit 25B • Book Pages 138–140 (Activities 2, 3 & 5)',
      instructions:
          'Read the clues from "Are ghosts real?" and the vampire legend facts to answer each question.',
      completionTitle: 'Ghost & Vampire Mysteries Solved!',
      completionSubtitle:
          'You mastered all 10 Unit 25B reading and vocabulary clues!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A #1 & #2 (Page 139): Matching definitions',
          question: 'What do "unfinished business" and "misty" mean in the text?',
          choices: [
            '"something that hasn\'t been done yet" and "blurry or fuzzy"',
            '"all living people" and "to scare"',
            '"a ceremony" and "solid"',
            '"a mirror" and "garlic"',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A: 1. unfinished business (c); 2. misty (a).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #3 & #4 (Page 139): "Ghosts might become angry too if they are provoked... They could also be appeased..."',
          question: 'What do "provoke" and "appease" mean?',
          choices: [
            'provoke = to try to make angry; appease = to make less angry by giving or doing what they want',
            'provoke = to feed; appease = to run away',
            'provoke = to appear as a ghost; appease = to hide',
            'provoke = to celebrate; appease = to ignore',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A: 3. provoke (d); 4. appease (b).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #5, #6 & #7 (Page 139): Matching definitions',
          question: 'Which definitions match "rituals", "the living", and "haunt"?',
          choices: [
            'ceremonial actions/words; people who are still alive; to appear as a ghost',
            'angry monsters; dead spirits; to travel abroad',
            'blurry clouds; garlic cloves; to drink blood',
            'modern scientists; pagodas; to win the lottery',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A: 5. rituals (f); 6. the living (e); 7. haunt (g).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #1 & #2 (Page 139): Complete from "Are ghosts real?"',
          question: 'Why do ghosts sometimes haunt people, and what might they do instead of harming them?',
          choices: [
            'Because of unfinished business; they might scare them',
            'Because of sunlight; they might heal them',
            'Because of mirrors; they might bite them',
            'Because of garlic; they might chase them',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3 Answers: 1. unfinished business; 2. scare.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #3 & #4 (Page 139): Asian culture & lunar calendar',
          question: 'How can people make ghosts less angry, and what festival is celebrated on the 7th lunar month?',
          choices: [
            'Through rituals and offerings; the Hungry Ghost Festival',
            'Through loud music; Halloween',
            'Through mirrors; New Year',
            'Through garlic; Water Festival',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3 Answers: 3. rituals and offerings; 4. Hungry Ghost Festival.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #5 (Page 139): Scientific view on ghosts',
          question: 'Why isn\'t the scientific community convinced that ghosts exist?',
          choices: [
            'Scientists think there isn\'t enough evidence to confirm it.',
            'Scientists think ghosts live in the Himalayas.',
            'Scientists never celebrate festivals.',
            'Scientists are afraid of dark pagodas.',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3 #5: evidence ("there must be enough evidence to confirm whether ghosts exist or not").',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A ("Are ghosts real?"): "In China, Malaysia, Singapore, Vietnam, Thailand and Cambodia..."',
          question: 'When does the 7th month of the lunar calendar (Hungry Ghost Festival) usually fall?',
          choices: [
            'Between January and February',
            'Between April and May',
            'Between August and September',
            'Between November and December',
          ],
          correctIndex: 2,
          explanation: 'Text (Page 138): "this usually falls between August and September."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 (Page 139–140): Vampire legends (e.g., Dracula)',
          question: 'According to classic vampire legends in Activity 5, what two things are vampires unable to do?',
          choices: [
            'They can\'t be out in sunlight, and they can\'t see themselves in glass or mirrors.',
            'They can\'t change into bats, and they can\'t live long.',
            'They can\'t drink blood, and they can\'t walk at night.',
            'They can\'t climb stairs, and they can\'t speak.',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 5 #2–3: "They can\'t be out in sunlight." / "They can\'t see themselves in glass or mirrors."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 #4 & #5 (Page 140): Vampire powers in stories',
          question: 'What animals do stories say vampires may/might change into?',
          choices: [
            'Elephants, horses, cows, or pigs',
            'Bats, wolves, cats, or rats',
            'Eagles, fish, frogs, or turtles',
            'Polar bears or gorillas',
          ],
          correctIndex: 1,
          explanation: 'Text (Page 140): "They may/might change to other animals such as bats, wolves, cats or rats."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 #7 (Page 140): Protecting yourself from vampires',
          question: 'What can you put in your room or hang from your doors to protect you from vampires?',
          choices: [
            'Bunches of garlic',
            'Misty white cloth',
            'Bottles of salt',
            'Broken mirrors',
          ],
          correctIndex: 0,
          explanation: 'Activity 5 #7: "To protect you from vampires, you may/might put bunches of garlic in your room or hang them from your doors."',
        ),
      ],
    ),
    'game_25b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension: World Legends Modals',
      subtitle: 'Unit 25B • Extension Practice',
      instructions:
          'Build or choose accurate modal sentences about world legends and unexplained situations.',
      completionTitle: 'Legend Modals Mastered!',
      completionSubtitle:
          'You completed all 10 legend & deduction challenges!',
      items: [
        SentenceBuilderItem(
          prompt: 'Loch Ness Legend (possible): A huge animal in the Scottish lake.',
          wordTiles: ['A', 'large', 'fish', 'could', 'live', 'in', 'the', 'deep', 'lake', '.'],
          answerSentence: 'A large fish could live in the deep lake.',
          explanation: '"could + bare infinitive" expresses a realistic possibility.',
        ),
        SentenceBuilderItem(
          prompt: 'Strange sound at midnight: The cat is asleep beside you.',
          choiceOptions: [
            'The noise mustn\'t be our cat.',
            'The noise can\'t be our cat.',
            'The noise might not is our cat.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'The noise can\'t be our cat.',
          explanation: 'Use "can\'t be" (not "mustn\'t be") when you are sure it is impossible.',
        ),
        SentenceBuilderItem(
          prompt: 'Missing cake: Only Dara had the kitchen key.',
          wordTiles: ['Dara', 'must', 'know', 'who', 'ate', 'the', 'cake', '.'],
          answerSentence: 'Dara must know who ate the cake.',
          explanation: 'Strong deduction -> "must know".',
        ),
        SentenceBuilderItem(
          prompt: 'Old abandoned house: Nobody has opened the windows for twenty years.',
          choiceOptions: [
            'People may not live there any more.',
            'People must to live there now.',
            'People can\'t lived there before.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'People may not live there any more.',
          explanation: '"may not + base verb" shows negative uncertainty.',
        ),
        SentenceBuilderItem(
          prompt: 'Dragon myths: Many ancient cultures tell dragon stories.',
          wordTiles: ['Dragon', 'stories', 'might', 'come', 'from', 'giant', 'bones', '.'],
          answerSentence: 'Dragon stories might come from giant bones.',
          explanation: '"might come" suggests a possible origin.',
        ),
        SentenceBuilderItem(
          prompt: 'Desert lights: Travellers sometimes see glowing lights at night.',
          choiceOptions: [
            'They could to be reflections from cars.',
            'They might being small fires.',
            'They could be reflections from distant cars.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'They could be reflections from distant cars.',
          explanation: 'Modal + bare infinitive ("could be").',
        ),
        SentenceBuilderItem(
          prompt: 'Locked garden gate: There is a ladder lying on the grass.',
          wordTiles: ['Someone', 'must', 'climb', 'over', 'the', 'wall', 'sometimes', '.'],
          answerSentence: 'Someone must climb over the wall sometimes.',
          explanation: 'Strong deduction from clear evidence -> "must climb".',
        ),
        SentenceBuilderItem(
          prompt: 'Deep ocean mystery: Scientists have explored only part of the sea.',
          choiceOptions: [
            'Unknown creatures may live deep under the sea.',
            'Unknown creatures mustn\'t live deep under the sea.',
            'Unknown creatures might living under the sea.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Unknown creatures may live deep under the sea.',
          explanation: '"may live" expresses scientific possibility.',
        ),
        SentenceBuilderItem(
          prompt: 'No electricity: All the streetlamps on our road went dark.',
          wordTiles: ['There', 'must', 'be', 'a', 'power', 'cut', 'tonight', '.'],
          answerSentence: 'There must be a power cut tonight.',
          explanation: 'Clear evidence -> "must be".',
        ),
        SentenceBuilderItem(
          prompt: 'Cold wind inside: The back door is locked, so check the window.',
          choiceOptions: [
            'The back door might be open.',
            'The window might be open.',
            'The window can\'t to be closed.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'The window might be open.',
          explanation: 'Logical possibility -> "The window might be open."',
        ),
      ],
    ),
    'game_25b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension: Folklore & Traditions',
      subtitle: 'Unit 25B • Extension Practice',
      instructions:
          'Unscramble 10 fresh words about folklore, festivals, and mysterious tales!',
      completionTitle: 'Folklore Vocabulary Master!',
      completionSubtitle:
          'You unscrambled all 10 folklore words!',
      items: [
        WordScrambleItem(
          targetWord: 'folklore',
          clue: 'Traditional stories, beliefs, and customs shared by a community.',
          meaning: 'Traditional community stories',
          imageAsset: 'assets/starter_images/u25b_1.jpg',
          hint: '8 letters: f o l _ _ o r e',
        ),
        WordScrambleItem(
          targetWord: 'ceremony',
          clue: 'A formal public or religious event with traditional actions.',
          meaning: 'Formal traditional event',
          imageAsset: 'assets/starter_images/u25b_2.jpg',
          hint: '8 letters: c e r _ _ o n y',
        ),
        WordScrambleItem(
          targetWord: 'lantern',
          clue: 'A lamp with a glass or paper case carried at night festivals.',
          meaning: 'Portable festival lamp',
          imageAsset: 'assets/starter_images/u25b_2.jpg',
          hint: '7 letters: l a n _ _ r n',
        ),
        WordScrambleItem(
          targetWord: 'ancestor',
          clue: 'A family member who lived many generations before you.',
          meaning: 'Forebear in a family',
          imageAsset: 'assets/starter_images/u25b_1.jpg',
          hint: '8 letters: a n c _ _ t o r',
        ),
        WordScrambleItem(
          targetWord: 'midnight',
          clue: 'Twelve o\'clock at night, when many mystery tales take place.',
          meaning: '12:00 AM at night',
          imageAsset: 'assets/starter_images/u25b_1.jpg',
          hint: '8 letters: m i d _ _ g h t',
        ),
        WordScrambleItem(
          targetWord: 'whisper',
          clue: 'To speak very softly so that only someone nearby can hear.',
          meaning: 'Speak very quietly',
          imageAsset: 'assets/starter_images/u25b_1.jpg',
          hint: '7 letters: w h i _ _ e r',
        ),
        WordScrambleItem(
          targetWord: 'graveyard',
          clue: 'A quiet outdoor place where people are buried.',
          meaning: 'Burial ground',
          imageAsset: 'assets/starter_images/u25b_2.jpg',
          hint: '9 letters: g r a _ _ y a r d',
        ),
        WordScrambleItem(
          targetWord: 'illusion',
          clue: 'Something your eyes seem to see that is not really there.',
          meaning: 'Trick of the eyes',
          imageAsset: 'assets/starter_images/u25b_2.jpg',
          hint: '8 letters: i l l _ _ i o n',
        ),
        WordScrambleItem(
          targetWord: 'mythical',
          clue: 'Existing only in ancient legends and imaginary stories.',
          meaning: 'From old myths',
          imageAsset: 'assets/starter_images/u25b_2.jpg',
          hint: '8 letters: m y t _ _ c a l',
        ),
        WordScrambleItem(
          targetWord: 'curious',
          clue: 'Eager to learn more about a secret or strange mystery.',
          meaning: 'Wanting to know more',
          imageAsset: 'assets/starter_images/u25b_1.jpg',
          hint: '7 letters: c u r _ _ u s',
        ),
      ],
    ),
  },
  readAlongPassages: [
    // =========================================================================
    // UNIT 24A READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_24a_cambodias_jewel',
      unitId: '24A',
      title: 'Unit 24A Reading 1: Cambodia\'s Jewel (Angkor Wat, Page 129)',
      characterName: 'Tourist Guidebook — Angkor Wat',
      passageText:
          'If there is one place that visitors shouldn\'t miss, it is the amazing Angkor Wat in Siem Reap. '
          'Annually, there are millions of tourists, both foreigners and locals, visiting Angkor Wat. '
          'Living up to its name, it reflects the history and greatness of Khmer Empire and its architecture. '
          'The construction of this ancient wonder was started in the early 12th century in the era of King Suryavarman II. '
          'Historians and archeologists have found that Angkor Wat was mainly built of large sandstone bricks with other materials. '
          'Some of them were transported at that time through natural waterways and man-made canals. '
          'Man-made reservoirs, barays in Khmer, and canals were not only used for transportation, but also for irrigation to help provide water for the crops such as rice.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_24a_temple_of_smiles',
      unitId: '24A',
      title: 'Unit 24A Reading 2: The Temple of Smiles (Prasat Bayon, Page 129)',
      characterName: 'Tourist Guidebook — Prasat Bayon',
      passageText:
          'Prasat Bayon is famous for the large smiling stone faces. '
          'It is decorated with over 200 smiling faces which some believe to look equally mysterious and impressive. '
          'The temple was once in the centre of Angkor Thom city. '
          'Prasat Bayon is unique in the way that it was initially built as a Mahayana Buddhist shrine and was dedicated to Buddhism, unlike many other temples dedicated to Hinduism. '
          'However, the history shows that the original dedication was later modified by different monarchs. '
          'Even though some areas of Prasat Bayon are temporary closed for renovations and maintenance, many visitors still come and explore this incredible temple.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 24B READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_24b_somnang_andy',
      unitId: '24B',
      title: 'Unit 24B Reading 1: Meeting Andy & Booking the Tuktuk (Page 132)',
      characterName: 'Somnang, Kosal & Andy',
      passageText:
          'Andy, this is my son Kosal. Kosal, this is my friend, Andy, who I told you about. '
          'Today Kosal\'s free and he wants to help showing you around, so he can practise his English. '
          'Hello Andy. Nice to meet you. '
          'Hi Kosal, it\'s lovely to meet you and thank you so much for keeping me company today. I\'m sure we\'ll have a great time. '
          'I\'m really sorry that I can\'t drive you guys around today as I have an important work event to attend. '
          'I\'ve already booked a tuktuk to take you around for the whole day. Have fun and call me if there is any problem! '
          'Thank you for arranging everything Somnang. Have a good day and I\'ll see you at dinner!',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_24b_kosal_andy_angkor',
      unitId: '24B',
      title: 'Unit 24B Reading 2: Kosal & Andy Ride to Angkor Wat (Pages 132–133)',
      characterName: 'Kosal & Andy',
      passageText:
          'Can you tell me how often you have your football practice? '
          'I only have time to go to the football club once a week on the weekend. '
          'Andy, I know you\'re from America, but would you mind telling me which state you\'re from? '
          'Oh no, not at all. I\'m from Hawaii. Do you know where it is in the States? '
          'I do! Hawaii is a group of islands in the Pacific. It\'s got beautiful mountains and beaches. '
          'We\'re going to Prasat Angkor Wat now and we\'ll spend some time there until lunch. '
          'Can you tell me when Angkor Wat was built? '
          'Based on our history lesson, the construction of Angkor Wat was started in the early 12th century in the era of King Suryavarman II. '
          'Do you have any idea how much it costs? '
          'We\'ll stop at the ticket centre on the way. We\'ll see three temples today, so I think it\'s best if you get the one-day pass.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 25A READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_25a_yeti_report_1',
      unitId: '25A',
      title: 'Unit 25A Reading 1: Channy\'s Yeti Report — Bear Man or Hybrid? (Page 135)',
      characterName: 'Channy',
      passageText:
          'Hello, my name is Channy and my report today is about the Yeti. '
          'So, is the Yeti a bear? Is it man? Is it an ape? Maybe a combination of all 3? Who knows? '
          'The Yeti is a strange mysterious creature that some people believe lives in the Himalayas. '
          'Some people think the Yeti might be a bear. In fact, when Charles Howard Bury found some large footprints in 1921, he concluded that the footprints looked something like man-bear snow-man. '
          'Some recent research, based on DNA analysis, have confirmed that the Yeti could be a hybrid of an ancient polar bear and a brown bear. '
          'However, this study was disproven by other scientists who said that the hair they took DNA samples from was damaged and there was no exact match to the polar bear that existed a long time ago.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_25a_yeti_report_2',
      unitId: '25A',
      title: 'Unit 25A Reading 2: Channy\'s Yeti Report — Ape Man or Legend? (Pages 135–136)',
      characterName: 'Channy',
      passageText:
          'Still others believe that the Yeti may be half human, half ape, similar to how humans looked like thousands of years ago. '
          'Some scientists think this because some other species of humans haven\'t been discovered easily and they might go unnoticed for a long time. '
          'Whether the Yeti is a bear man or an ape man, one thing is certain, it can\'t be small. '
          'In fact, some people say its average height is about 6 feet, or 1.8 metres. '
          'Others do not believe in the Yeti at all. They think the Yeti can\'t exist and that there isn\'t enough evidence to prove this. '
          'The Sherpa, the people that live high up in the mountains in Nepal, could be telling the stories so that their children stay close. '
          'It\'s very cold up there and there certainly are a lot of wild animals roaming around. So, the parents must be really worried.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 25B READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_25b_ghosts_part1',
      unitId: '25B',
      title: 'Unit 25B Reading 1: Are Ghosts Real? — Spirits & Offerings (Page 138)',
      characterName: 'Mysteries Reader',
      passageText:
          'Many people think that ghosts are real! They are believed to be the spirits of people who have died. '
          'They like to roam around and haunt people for many reasons. Sometimes, they do this because of unfinished business with friends and family. '
          'Other times, they might simply want to deliver a message. '
          'Although ghosts are often thought of as misty white figures, they could also wear clothes that match the time period they died. '
          'Ghosts don\'t usually harm people, but they may scare them. They might also make strange noises, move household objects and pass through walls. '
          'Ghosts might become angry too if they are provoked, but there\'s no need to worry. They could also be appeased through rituals and offerings.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_25b_ghosts_part2',
      unitId: '25B',
      title: 'Unit 25B Reading 2: Are Ghosts Real? — Hungry Ghost Festival & Science (Page 138)',
      characterName: 'Mysteries Reader',
      passageText:
          'In Asian culture, ghosts could also be asked to help heal relatives, win the lottery or protect someone while travelling pregnant. '
          'In China, Malaysia, Singapore, Vietnam, Thailand and Cambodia, the Hungry Ghost Festival is celebrated on the 7th month of the lunar calendar, this usually falls between August and September. '
          'During this month, ghosts are likely to visit the living. Their relatives might also say a prayer and offer some presents for them at the pagoda. '
          'For a scientist, there must be enough evidence to confirm whether ghosts exist or not, but for now, the scientific community isn\'t convinced this is the case. '
          'Despite what they say, a lot of people continue to believe in ghosts, even in these very modern times. Why do you think this is?',
      maxPoints: 10,
    ),
  ],
  unitTests: [
    // =========================================================================
    // UNIT 24 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_24_1',
      unitId: '24',
      title: 'Unit 24 — Test 1',
      description:
          'Covers Unit 24A & 24B (Book Pages 129–134): Past simple passive vs active voice with do-ers, Angkor Wat & Prasat Bayon reading vocabulary, direct & polite indirect questions, and pronunciation.',
      accessCode: '2421',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_24_1_1',
          prompt: '1. Complete Activity 4A #1: "Baray Teuk Tla is an artificial water body that _______ by people in Angkor era."',
          options: ['was built', 'built', 'were built', 'is building'],
          correctAnswer: 'was built',
          correctIndex: 0,
          explanation: 'Activity 4A #1: Past simple passive for singular subject = "was built".',
        ),
        TestQuestionItem(
          id: 'g_24_1_2',
          prompt: '2. Complete Activity 4A #5: "Some heavy sandstone bricks _______ by elephants."',
          options: ['was transported', 'were transported', 'transported', 'are transport'],
          correctAnswer: 'were transported',
          correctIndex: 1,
          explanation: 'Activity 4A #5: Plural "sandstone bricks" takes "were transported".',
        ),
        TestQuestionItem(
          id: 'g_24_1_3',
          prompt: '3. Which sentence from Activity 4A does NOT include a do-er?',
          options: [
            'In 2013, Angkor Wat was visited by over two million foreign tourists.',
            'Some heavy sandstone bricks were transported by elephants.',
            'Angkor Wat was decorated with amazing stone carving on the walls.',
            'This statue was dedicated to the soldiers by the villagers.',
          ],
          correctAnswer: 'Angkor Wat was decorated with amazing stone carving on the walls.',
          correctIndex: 2,
          explanation: 'TG Activity 4B #2: "was decorated with..." does not mention who did the action.',
        ),
        TestQuestionItem(
          id: 'g_24_1_4',
          prompt: '4. Rewrite "Some heavy sandstone bricks were transported by elephants." in active voice:',
          options: [
            'Some heavy sandstone bricks transported elephants.',
            'Elephants were transported some heavy sandstone bricks.',
            'By elephants transported some heavy sandstone bricks.',
            'Elephants transported some heavy sandstone bricks.',
          ],
          correctAnswer: 'Elephants transported some heavy sandstone bricks.',
          correctIndex: 3,
          explanation: 'TG Activity 5 #5: The do-er ("Elephants") becomes the subject with past simple "transported".',
        ),
        TestQuestionItem(
          id: 'g_24_1_5',
          prompt: '5. Rewrite "This statue was dedicated to the soldiers battling in the war by the villagers." in active voice:',
          options: [
            'The villagers dedicated this statue to the soldiers battling in the war.',
            'The soldiers dedicated this statue to the villagers.',
            'The villagers were dedicated this statue to the soldiers.',
            'This statue dedicated the villagers to the soldiers.',
          ],
          correctAnswer: 'The villagers dedicated this statue to the soldiers battling in the war.',
          correctIndex: 0,
          explanation: 'TG Activity 5 #7: "The villagers dedicated this statue to the soldiers battling in the war."',
        ),
        TestQuestionItem(
          id: 'g_24_1_6',
          prompt: '6. Make a direct question for: "Over two million people visited Angkor Wat in 2013." (Begin with How many)',
          options: [
            'How many did people visit Angkor Wat in 2013?',
            'How many people visited Angkor Wat in 2013?',
            'How many people did visited Angkor Wat in 2013?',
            'How many was Angkor Wat visited in 2013?',
          ],
          correctAnswer: 'How many people visited Angkor Wat in 2013?',
          correctIndex: 1,
          explanation: 'TG Activity 2 #3 (p.132): "How many people visited Angkor Wat in 2013?"',
        ),
        TestQuestionItem(
          id: 'g_24_1_7',
          prompt: '7. Change "Where is Siem Reap?" into a polite indirect question:',
          options: [
            'Do you know where is Siem Reap?',
            'Do you know Siem Reap is where?',
            'Do you know where Siem Reap is?',
            'Do you know does Siem Reap is?',
          ],
          correctAnswer: 'Do you know where Siem Reap is?',
          correctIndex: 2,
          explanation: 'Activity 5A Example (p.134): "Do you know where Siem Reap is?"',
        ),
        TestQuestionItem(
          id: 'g_24_1_8',
          prompt: '8. Change "When was Angkor Thom built?" into an indirect question:',
          options: [
            'Do you have any idea when was Angkor Thom built?',
            'Do you have any idea when did Angkor Thom built?',
            'Do you have any idea Angkor Thom built when?',
            'Do you have any idea when Angkor Thom was built?',
          ],
          correctAnswer: 'Do you have any idea when Angkor Thom was built?',
          correctIndex: 3,
          explanation: 'TG Activity 5A #2: Subject "Angkor Thom" comes before "was built".',
        ),
        TestQuestionItem(
          id: 'g_24_1_9',
          prompt: '9. Correct the mistake in Activity 5B #1: "Do you know which century was this temple built in?"',
          options: [
            'Do you know which century this temple was built in?',
            'Do you know which century did this temple built in?',
            'Do you know which century built this temple in?',
            'Do you know which was century this temple built in?',
          ],
          correctAnswer: 'Do you know which century this temple was built in?',
          correctIndex: 0,
          explanation: 'TG Activity 5B #1: Statement word order -> "this temple was built in".',
        ),
        TestQuestionItem(
          id: 'g_24_1_10',
          prompt: '10. Correct the mistake in Activity 5B #4: "Would you mind telling me what does irrigation mean?"',
          options: [
            'Would you mind telling me what irrigation mean?',
            'Would you mind telling me what irrigation means?',
            'Would you mind telling me what is irrigation mean?',
            'Would you mind telling me what did irrigation means?',
          ],
          correctAnswer: 'Would you mind telling me what irrigation means?',
          correctIndex: 1,
          explanation: 'TG Activity 5B #4: Delete "does" and add -s -> "what irrigation means?".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_24_1_1',
          prompt: '1. Which word in "Cambodia\'s Jewel" (24A) means "every year"?',
          options: ['annually', 'ancient', 'impressive', 'unique'],
          correctAnswer: 'annually',
          correctIndex: 0,
          explanation: 'Activity 2A Example: annually = every year.',
        ),
        TestQuestionItem(
          id: 'v_24_1_2',
          prompt: '2. Which word in 24A means "non-natural waterways that are created by humans"?',
          options: ['monarchs', 'canals', 'sandstone', 'crops'],
          correctAnswer: 'canals',
          correctIndex: 1,
          explanation: 'TG Activity 2A #3: canals.',
        ),
        TestQuestionItem(
          id: 'v_24_1_3',
          prompt: '3. Which word in 24A means "a system that supplies water to trees and crops such as rice"?',
          options: ['architecture', 'renovation', 'irrigation', 'maintenance'],
          correctAnswer: 'irrigation',
          correctIndex: 2,
          explanation: 'TG Activity 2A #4: irrigation.',
        ),
        TestQuestionItem(
          id: 'v_24_1_4',
          prompt: '4. Which word in "The Temple of Smiles" (24A) means "changed"?',
          options: ['dedicated', 'closed', 'decorated', 'modified'],
          correctAnswer: 'modified',
          correctIndex: 3,
          explanation: 'TG Activity 2A #9: modified.',
        ),
        TestQuestionItem(
          id: 'v_24_1_5',
          prompt: '5. In Activity 6A (24A), Prasat Ta Prohm was founded by King Jayavarman VII and is unofficially known as _______.',
          options: [
            'the jungle temple',
            'The Temple of Smiles',
            'Cambodia\'s Jewel',
            'Baray Teuk Tla',
          ],
          correctAnswer: 'the jungle temple',
          correctIndex: 0,
          explanation: 'Activity 6A (Page 131): "Unofficially known as the jungle temple."',
        ),
        TestQuestionItem(
          id: 'v_24_1_6',
          prompt: '6. In Unit 24B Activity 3A, what transportation did Somnang book for Andy and Kosal?',
          options: ['a car', 'a tuktuk', 'a motorbike', 'a bicycle'],
          correctAnswer: 'a tuktuk',
          correctIndex: 1,
          explanation: 'TG Activity 3A #1: Tuktuk.',
        ),
        TestQuestionItem(
          id: 'v_24_1_7',
          prompt: '7. Which US island state in the Pacific does Andy come from (24B)?',
          options: ['Alaska', 'Oregon', 'Hawaii', 'New York'],
          correctAnswer: 'Hawaii',
          correctIndex: 2,
          explanation: 'TG Activity 3A #2: Hawaii.',
        ),
        TestQuestionItem(
          id: 'v_24_1_8',
          prompt: '8. What kind of pass will Andy buy at the Angkor ticket centre today (24B)?',
          options: [
            'a three-day pass',
            'a seven-day pass',
            'a monthly pass',
            'a one-day pass',
          ],
          correctAnswer: 'a one-day pass',
          correctIndex: 3,
          explanation: 'TG Activity 3A #5: one-day pass / one-day ticket.',
        ),
        TestQuestionItem(
          id: 'v_24_1_9',
          prompt: '9. Why does Somnang ask Kosal to accompany Andy around Siem Reap (24B)?',
          options: [
            'Because Kosal is free today and wants to practise his English',
            'So Andy can teach Kosal swimming',
            'Because Somnang is travelling to Hawaii',
            'Because Kosal works at the ticket centre',
          ],
          correctAnswer: 'Because Kosal is free today and wants to practise his English',
          correctIndex: 0,
          explanation: 'Audioscript (p.132): "Today Kosal\'s free and he wants to help showing you around, so he can practise his English."',
        ),
        TestQuestionItem(
          id: 'v_24_1_10',
          prompt: '10. Where is Siem Reap located in Cambodia according to Unit 24B Activity 2?',
          options: [
            'southeastern Cambodia',
            'northwestern Cambodia',
            'southern Cambodia',
            'eastern Cambodia',
          ],
          correctAnswer: 'northwestern Cambodia',
          correctIndex: 1,
          explanation: 'Activity 2 Example (p.132): "Siem Reap is in northwestern Cambodia."',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_24_1_1',
          word: 'architecture',
          phoneticHint: '4 syllables: AR-chi-tec-ture',
          imagePaths: ['assets/starter_images/u24a_1.jpg'],
        ),
        VocabWord(
          id: 'p_24_1_2',
          word: 'irrigation',
          phoneticHint: '4 syllables: ir-ri-GA-tion',
          imagePaths: ['assets/starter_images/u24a_1.jpg'],
        ),
        VocabWord(
          id: 'p_24_1_3',
          word: 'mysterious',
          phoneticHint: '4 syllables: mys-TE-ri-ous',
          imagePaths: ['assets/starter_images/u24a_2.jpg'],
        ),
        VocabWord(
          id: 'p_24_1_4',
          word: 'foreigner',
          phoneticHint: '3 syllables: FOR-eign-er',
          imagePaths: ['assets/starter_images/u24b_1.jpg'],
        ),
        VocabWord(
          id: 'p_24_1_5',
          word: 'accompany',
          phoneticHint: '4 syllables: ac-COM-pa-ny',
          imagePaths: ['assets/starter_images/u24b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 24 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_24_2',
      unitId: '24',
      title: 'Unit 24 — Test 2',
      description:
          'Brand-new past simple passive & active transformations, polite indirect questions in travel scenarios, and extended heritage & tourism vocabulary.',
      accessCode: '2422',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_24_2_1',
          prompt: '1. "The old clock tower in the town square _______ by local engineers in 1924."',
          options: ['was constructed', 'were constructed', 'constructed', 'is construct'],
          correctAnswer: 'was constructed',
          correctIndex: 0,
          explanation: 'Singular "The old clock tower" + past time "in 1924" takes past simple passive "was constructed".',
        ),
        TestQuestionItem(
          id: 'g_24_2_2',
          prompt: '2. "Several ancient pottery jars _______ under the market floor during last month\'s dig."',
          options: ['was uncovered', 'were uncovered', 'uncovered', 'have uncover'],
          correctAnswer: 'were uncovered',
          correctIndex: 1,
          explanation: 'Plural "Several ancient pottery jars" requires "were uncovered".',
        ),
        TestQuestionItem(
          id: 'g_24_2_3',
          prompt: '3. Rewrite "Local weavers wove these silk banners for the royal festival." in the passive voice:',
          options: [
            'Local weavers were woven these silk banners for the royal festival.',
            'These silk banners wove by local weavers for the royal festival.',
            'These silk banners were woven by local weavers for the royal festival.',
            'These silk banners was woven by local weavers for the royal festival.',
          ],
          correctAnswer: 'These silk banners were woven by local weavers for the royal festival.',
          correctIndex: 2,
          explanation: 'Plural "These silk banners" + "were woven" (V3 of weave) + "by local weavers".',
        ),
        TestQuestionItem(
          id: 'g_24_2_4',
          prompt: '4. Rewrite "The national library was opened by the Prime Minister in 2018." in the active voice:',
          options: [
            'The national library opened the Prime Minister in 2018.',
            'The Prime Minister was opened the national library in 2018.',
            'In 2018 was opened the national library by the Prime Minister.',
            'The Prime Minister opened the national library in 2018.',
          ],
          correctAnswer: 'The Prime Minister opened the national library in 2018.',
          correctIndex: 3,
          explanation: 'The do-er ("The Prime Minister") becomes the subject with past simple "opened".',
        ),
        TestQuestionItem(
          id: 'g_24_2_5',
          prompt: '5. Which sentence is a passive sentence WITHOUT a do-er?',
          options: [
            'All wooden shutters were repainted before the festival began.',
            'The stone fountain was carved by master sculptors.',
            'The museum guide showed visitors around the main hall.',
            'This bronze bell was cast by craftsmen in Battambang.',
          ],
          correctAnswer: 'All wooden shutters were repainted before the festival began.',
          correctIndex: 0,
          explanation: '"were repainted" is past passive and does not mention who repainted them.',
        ),
        TestQuestionItem(
          id: 'g_24_2_6',
          prompt: '6. Change "What time does the botanical garden open?" into a polite indirect question:',
          options: [
            'Could you tell me what time does the botanical garden open?',
            'Could you tell me what time the botanical garden opens?',
            'Could you tell me what time opens the botanical garden?',
            'Could you tell me what time the botanical garden open?',
          ],
          correctAnswer: 'Could you tell me what time the botanical garden opens?',
          correctIndex: 1,
          explanation: 'Drop "does" and add -s to the verb -> "what time the botanical garden opens?".',
        ),
        TestQuestionItem(
          id: 'g_24_2_7',
          prompt: '7. Change "When did the last ferry leave the pier?" into a polite indirect question:',
          options: [
            'Do you have any idea when did the last ferry leave the pier?',
            'Do you have any idea when the last ferry leave the pier?',
            'Do you have any idea when the last ferry left the pier?',
            'Do you have any idea when left the last ferry the pier?',
          ],
          correctAnswer: 'Do you have any idea when the last ferry left the pier?',
          correctIndex: 2,
          explanation: 'Drop "did" and change "leave" to past simple "left".',
        ),
        TestQuestionItem(
          id: 'g_24_2_8',
          prompt: '8. Fix the mistake: "Would you mind telling me how much are the audio headsets?"',
          options: [
            'Would you mind telling me how much do the audio headsets?',
            'Would you mind telling me how much the audio headsets is?',
            'Would you mind telling me are how much the audio headsets?',
            'Would you mind telling me how much the audio headsets are?',
          ],
          correctAnswer: 'Would you mind telling me how much the audio headsets are?',
          correctIndex: 3,
          explanation: 'Statement word order puts "are" after the subject "the audio headsets".',
        ),
        TestQuestionItem(
          id: 'g_24_2_9',
          prompt: '9. Fix the mistake: "Do you know where can I exchange foreign money?"',
          options: [
            'Do you know where I can exchange foreign money?',
            'Do you know where can exchange I foreign money?',
            'Do you know where do I exchange foreign money?',
            'Do you know where I exchanging foreign money?',
          ],
          correctAnswer: 'Do you know where I can exchange foreign money?',
          correctIndex: 0,
          explanation: 'In an indirect question, the modal "can" goes after the subject "I".',
        ),
        TestQuestionItem(
          id: 'g_24_2_10',
          prompt: '10. Choose the polite indirect question that is 100% grammatically accurate:',
          options: [
            'Can you tell me why was the exhibition hall closed yesterday?',
            'Can you tell me why the exhibition hall was closed yesterday?',
            'Can you tell me why did the exhibition hall close yesterday?',
            'Can you tell me why closed the exhibition hall yesterday?',
          ],
          correctAnswer: 'Can you tell me why the exhibition hall was closed yesterday?',
          correctIndex: 1,
          explanation: 'Subject "the exhibition hall" precedes "was closed".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_24_2_1',
          prompt: '1. The Roman _______ once ruled lands around the Mediterranean Sea for hundreds of years.',
          options: ['empire', 'canal', 'tuktuk', 'ticket'],
          correctAnswer: 'empire',
          correctIndex: 0,
          explanation: 'Empire = a large group of states or countries ruled by a single monarch or authority.',
        ),
        TestQuestionItem(
          id: 'v_24_2_2',
          prompt: '2. Divers discovered an _______ wooden ship at the bottom of the sea that was over two thousand years old.',
          options: ['annual', 'ancient', 'polite', 'temporary'],
          correctAnswer: 'ancient',
          correctIndex: 1,
          explanation: 'Ancient = belonging to the distant past; very old.',
        ),
        TestQuestionItem(
          id: 'v_24_2_3',
          prompt: '3. Every person\'s fingerprint has a _______ pattern, so no two people share the exact same print.',
          options: ['modified', 'closed', 'unique', 'foreign'],
          correctAnswer: 'unique',
          correctIndex: 2,
          explanation: 'Unique = being the only one of its kind; unlike anything else.',
        ),
        TestQuestionItem(
          id: 'v_24_2_4',
          prompt: '4. The new community library was _______ the teachers who worked in the town for forty years.',
          options: ['transported by', 'closed for', 'accompanied by', 'dedicated to'],
          correctAnswer: 'dedicated to',
          correctIndex: 3,
          explanation: 'Dedicated to = offered or built in honour of someone or something.',
        ),
        TestQuestionItem(
          id: 'v_24_2_5',
          prompt: '5. The old theatre is closed this month for _______ while workers repair the roof and repaint the hall.',
          options: ['renovations', 'monarchs', 'foreigners', 'empires'],
          correctAnswer: 'renovations',
          correctIndex: 0,
          explanation: 'Renovations = repair and restoration work on a building.',
        ),
        TestQuestionItem(
          id: 'v_24_2_6',
          prompt: '6. During the dry summer months, villagers rely on water stored in large man-made _______.',
          options: ['steles', 'reservoirs', 'statues', 'passes'],
          correctAnswer: 'reservoirs',
          correctIndex: 1,
          explanation: 'Reservoirs = artificial lakes or water bodies used to store water.',
        ),
        TestQuestionItem(
          id: 'v_24_2_7',
          prompt: '7. Quietly hidden in the forest, the old Buddhist _______ is a peaceful place where monks study and pray.',
          options: ['transportation', 'irrigation', 'monastery', 'direction'],
          correctAnswer: 'monastery',
          correctIndex: 2,
          explanation: 'Monastery = a building or complex where monks live and worship.',
        ),
        TestQuestionItem(
          id: 'v_24_2_8',
          prompt: '8. Children under twelve cannot climb the tower alone; a parent or adult must _______ them.',
          options: ['modify', 'decorate', 'dedicate', 'accompany'],
          correctAnswer: 'accompany',
          correctIndex: 3,
          explanation: 'Accompany = go somewhere with someone as a companion or guardian.',
        ),
        TestQuestionItem(
          id: 'v_24_2_9',
          prompt: '9. The sunset over the mountain temple was so _______ that all the visitors stopped talking to admire it.',
          options: ['impressive', 'annual', 'temporary', 'northwestern'],
          correctAnswer: 'impressive',
          correctIndex: 0,
          explanation: 'Impressive = amazing, grand, and making a strong impact on viewers.',
        ),
        TestQuestionItem(
          id: 'v_24_2_10',
          prompt: '10. Historians translated the royal laws carved on an ancient stone _______ found near the palace gate.',
          options: ['tuktuk', 'stele', 'canal', 'pass'],
          correctAnswer: 'stele',
          correctIndex: 1,
          explanation: 'Stele = an upright stone slab bearing inscriptions or carvings.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_24_2_1',
          word: 'sandstone',
          phoneticHint: '2 syllables: SAND-stone',
          imagePaths: ['assets/starter_images/u24a_2.jpg'],
        ),
        VocabWord(
          id: 'p_24_2_2',
          word: 'monastery',
          phoneticHint: '4 syllables: MON-as-ter-y',
          imagePaths: ['assets/starter_images/u24a_2.jpg'],
        ),
        VocabWord(
          id: 'p_24_2_3',
          word: 'transportation',
          phoneticHint: '4 syllables: trans-por-TA-tion',
          imagePaths: ['assets/starter_images/u24b_2.jpg'],
        ),
        VocabWord(
          id: 'p_24_2_4',
          word: 'renovations',
          phoneticHint: '4 syllables: ren-o-VA-tions',
          imagePaths: ['assets/starter_images/u24a_2.jpg'],
        ),
        VocabWord(
          id: 'p_24_2_5',
          word: 'northwestern',
          phoneticHint: '3 syllables: north-WES-tern',
          imagePaths: ['assets/starter_images/u24b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 25 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_25_1',
      unitId: '25',
      title: 'Unit 25 — Test 1',
      description:
          'Covers Unit 25A & 25B (Book Pages 135–140): Modals of probability and possibility (must, could, may, might, might not, can\'t), Yeti report, Hungry Ghost Festival, vampire legends, and pronunciation.',
      accessCode: '2521',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_25_1_1',
          prompt: '1. Activity 4A #1 (25A): "Some people think the Yeti _______ be a bear." (not sure, possible)',
          options: ['might', 'mustn\'t', 'can\'t', 'to'],
          correctAnswer: 'might',
          correctIndex: 0,
          explanation: 'TG Activity 4A #1: "Some people think the Yeti might be a bear."',
        ),
        TestQuestionItem(
          id: 'g_25_1_2',
          prompt: '2. Activity 4A #3 (25A): "Others think the Yeti _______ exist." (very sure negative)',
          options: ['must', 'can\'t', 'might', 'could'],
          correctAnswer: 'can\'t',
          correctIndex: 1,
          explanation: 'TG Activity 4A #3: "Others think the Yeti can\'t exist."',
        ),
        TestQuestionItem(
          id: 'g_25_1_3',
          prompt: '3. Activity 4A #4 (25A): "The parents of the Sherpa children _______ be worried." (very sure positive)',
          options: ['can\'t', 'might not', 'must', 'may not'],
          correctAnswer: 'must',
          correctIndex: 2,
          explanation: 'TG Activity 4A #4: "The parents of the Sherpa children must be worried."',
        ),
        TestQuestionItem(
          id: 'g_25_1_4',
          prompt: '4. In Activity 4B (25A), which order goes from VERY SURE to NOT SURE for positive forms?',
          options: [
            'may / might -> could -> must',
            'can\'t -> might not -> must',
            'could -> must -> may',
            'must -> could -> may / might',
          ],
          correctAnswer: 'must -> could -> may / might',
          correctIndex: 3,
          explanation: 'TG Activity 4B: Positive certainty scale: must (very sure) -> could -> may / might (not sure).',
        ),
        TestQuestionItem(
          id: 'g_25_1_5',
          prompt: '5. Look Box (Page 136): Which verb form always follows modals of probability and possibility?',
          options: [
            'infinitive form (base verb, e.g., be, exist)',
            'past participle V3',
            '-ing form only',
            'verb + -s',
          ],
          correctAnswer: 'infinitive form (base verb, e.g., be, exist)',
          correctIndex: 0,
          explanation: 'Look Box (Page 136): "Subject + modals + verb (infinitive form)."',
        ),
        TestQuestionItem(
          id: 'g_25_1_6',
          prompt: '6. Activity 5 #2 (25B): According to vampire legends, "They _______ be out in sunlight."',
          options: ['must', 'can\'t', 'could', 'may'],
          correctAnswer: 'can\'t',
          correctIndex: 1,
          explanation: 'TG Activity 5 #2: "They can\'t be out in sunlight."',
        ),
        TestQuestionItem(
          id: 'g_25_1_7',
          prompt: '7. Activity 5 #5 (25B): According to vampire legends, "They _______ live for thousands of years."',
          options: ['can\'t', 'mustn\'t', 'could', 'aren\'t'],
          correctAnswer: 'could',
          correctIndex: 2,
          explanation: 'TG Activity 5 #5: "They could live for thousands of years."',
        ),
        TestQuestionItem(
          id: 'g_25_1_8',
          prompt: '8. Activity 6 #2 (25B) [might not]: "Sheila doesn\'t like walking by herself at night."',
          options: [
            'She must be brave.',
            'She can\'t walk at day.',
            'She might not is brave.',
            'She might not be brave.',
          ],
          correctAnswer: 'She might not be brave.',
          correctIndex: 3,
          explanation: 'TG Activity 6 #2: "She might not find her way back home. / She might not be brave."',
        ),
        TestQuestionItem(
          id: 'g_25_1_9',
          prompt: '9. Activity 6 #3 (25B) [could]: "The air in this room is cold, even though it\'s 40° outside!"',
          options: [
            'The air conditioning could be on.',
            'The air conditioning can\'t be on.',
            'The air conditioning mustn\'t be on.',
            'The air conditioning is could on.',
          ],
          correctAnswer: 'The air conditioning could be on.',
          correctIndex: 0,
          explanation: 'TG Activity 6 #3: "The air conditioning could be on. / There could be a ghost."',
        ),
        TestQuestionItem(
          id: 'g_25_1_10',
          prompt: '10. Activity 6 #4 (25B) [must]: "My pillow is floating!"',
          options: [
            'There can\'t be a ghost.',
            'There must be a ghost.',
            'There might not be air.',
            'There must to be a ghost.',
          ],
          correctAnswer: 'There must be a ghost.',
          correctIndex: 1,
          explanation: 'TG Activity 6 #4: "There must be a ghost."',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_25_1_1',
          prompt: '1. Which word in Unit 25A means "the mark made by a person or animal\'s foot"?',
          options: ['footprint', 'legend', 'hybrid', 'evidence'],
          correctAnswer: 'footprint',
          correctIndex: 0,
          explanation: 'TG Activity 2A #1: footprint (b).',
        ),
        TestQuestionItem(
          id: 'v_25_1_2',
          prompt: '2. Which word in Unit 25A means "a traditional story that may be historical but not proven"?',
          options: ['evidence', 'legend', 'ape', 'hybrid'],
          correctAnswer: 'legend',
          correctIndex: 1,
          explanation: 'TG Activity 2A #3: legend (a).',
        ),
        TestQuestionItem(
          id: 'v_25_1_3',
          prompt: '3. Which word in Unit 25A means "anything that is a mixture of 2 or more things"?',
          options: ['footprint', 'evidence', 'hybrid', 'mysterious'],
          correctAnswer: 'hybrid',
          correctIndex: 2,
          explanation: 'TG Activity 2A #4: hybrid (c).',
        ),
        TestQuestionItem(
          id: 'v_25_1_4',
          prompt: '4. Where do some people believe the Yeti lives, and when did Charles Howard Bury find footprints (25A)?',
          options: [
            'In the Cardamom mountains in 2001',
            'In the Alps in 1861',
            'In the Andes in 1979',
            'In the Himalayas in 1921',
          ],
          correctAnswer: 'In the Himalayas in 1921',
          correctIndex: 3,
          explanation: 'TG Activity 3B #1–2: Himalayas (c); 1921 (a).',
        ),
        TestQuestionItem(
          id: 'v_25_1_5',
          prompt: '5. Why do the Sherpa people like their children to stay close (Unit 25A Activity 3B #5)?',
          options: [
            'There are many dangerous wild animals in the mountains',
            'They like staying at home all day',
            'They have to go to school at night',
            'They are looking for polar bears',
          ],
          correctAnswer: 'There are many dangerous wild animals in the mountains',
          correctIndex: 0,
          explanation: 'TG Activity 3B #5: a.',
        ),
        TestQuestionItem(
          id: 'v_25_1_6',
          prompt: '6. In Unit 25B Activity 2A, what does "unfinished business" mean?',
          options: [
            'blurry or fuzzy',
            'something that hasn\'t been done yet',
            'all the people who are still alive',
            'a ceremony at a pagoda',
          ],
          correctAnswer: 'something that hasn\'t been done yet',
          correctIndex: 1,
          explanation: 'Activity 2A #1: unfinished business - c.',
        ),
        TestQuestionItem(
          id: 'v_25_1_7',
          prompt: '7. Which verb in Unit 25B means "to try to make a person or animal angry"?',
          options: ['appease', 'haunt', 'provoke', 'roam'],
          correctAnswer: 'provoke',
          correctIndex: 2,
          explanation: 'TG Activity 2A #3: provoke (d).',
        ),
        TestQuestionItem(
          id: 'v_25_1_8',
          prompt: '8. Which verb in Unit 25B means "to make somebody less angry by giving or doing what they want"?',
          options: ['provoke', 'haunt', 'scare', 'appease'],
          correctAnswer: 'appease',
          correctIndex: 3,
          explanation: 'TG Activity 2A #4: appease (b).',
        ),
        TestQuestionItem(
          id: 'v_25_1_9',
          prompt: '9. Activity 3 #4 (25B): "Some countries in Asia celebrate the _______ on the 7th month of the lunar calendar."',
          options: [
            'Hungry Ghost Festival',
            'Water Festival',
            'Khmer New Year',
            'Mother\'s Day',
          ],
          correctAnswer: 'Hungry Ghost Festival',
          correctIndex: 0,
          explanation: 'TG Activity 3 #4: Hungry Ghost Festival.',
        ),
        TestQuestionItem(
          id: 'v_25_1_10',
          prompt: '10. According to Unit 25B Activity 5 #7, what can you put in your room to protect yourself from vampires?',
          options: [
            'mirrors and glass',
            'bunches of garlic',
            'misty white cloth',
            'bowls of water',
          ],
          correctAnswer: 'bunches of garlic',
          correctIndex: 1,
          explanation: 'Activity 5 #7: "put bunches of garlic in your room or hang them from your doors."',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_25_1_1',
          word: 'mysterious',
          phoneticHint: '4 syllables: mys-TE-ri-ous',
          imagePaths: ['assets/starter_images/u25a_1.jpg'],
        ),
        VocabWord(
          id: 'p_25_1_2',
          word: 'footprint',
          phoneticHint: '2 syllables: FOOT-print',
          imagePaths: ['assets/starter_images/u25a_1.jpg'],
        ),
        VocabWord(
          id: 'p_25_1_3',
          word: 'evidence',
          phoneticHint: '3 syllables: EV-i-dence',
          imagePaths: ['assets/starter_images/u25a_2.jpg'],
        ),
        VocabWord(
          id: 'p_25_1_4',
          word: 'appease',
          phoneticHint: '2 syllables: ap-PEASE',
          imagePaths: ['assets/starter_images/u25b_1.jpg'],
        ),
        VocabWord(
          id: 'p_25_1_5',
          word: 'rituals',
          phoneticHint: '3 syllables: RIT-u-als',
          imagePaths: ['assets/starter_images/u25b_1.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 25 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_25_2',
      unitId: '25',
      title: 'Unit 25 — Test 2',
      description:
          'Brand-new deductions with must, could, may, might, might not & can\'t, plus extended mystery, investigation, and folklore vocabulary.',
      accessCode: '2522',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_25_2_1',
          prompt: '1. The teacup on the table is still steaming hot. Someone _______ be in the kitchen right now.',
          options: ['must', 'can\'t', 'might not', 'mustn\'t'],
          correctAnswer: 'must',
          correctIndex: 0,
          explanation: 'Steaming hot tea is strong evidence that someone is nearby -> "must".',
        ),
        TestQuestionItem(
          id: 'g_25_2_2',
          prompt: '2. Sophea just ate two large bowls of noodles ten minutes ago, so she _______ be hungry already!',
          options: ['must', 'can\'t', 'could', 'may'],
          correctAnswer: 'can\'t',
          correctIndex: 1,
          explanation: 'To say we are 100% sure something is impossible now, we use "can\'t" (not "mustn\'t").',
        ),
        TestQuestionItem(
          id: 'g_25_2_3',
          prompt: '3. "I\'m not sure whose jacket this is. It _______ belong to Vanna, or maybe Rith."',
          options: ['must', 'can\'t', 'might', 'mustn\'t'],
          correctAnswer: 'might',
          correctIndex: 2,
          explanation: '"not sure" + possible owner -> "might belong".',
        ),
        TestQuestionItem(
          id: 'g_25_2_4',
          prompt: '4. Which sentence uses a modal of probability with the correct verb form?',
          options: [
            'The old map could to show a secret cave.',
            'The old map might shows a secret cave.',
            'The old map must showing a secret cave.',
            'The old map could show a secret cave.',
          ],
          correctAnswer: 'The old map could show a secret cave.',
          correctIndex: 3,
          explanation: 'Modal verbs are followed directly by the bare infinitive ("show").',
        ),
        TestQuestionItem(
          id: 'g_25_2_5',
          prompt: '5. "Borey hasn\'t replied to my message yet. He _______ have his phone with him during class."',
          options: ['might not', 'must', 'can', 'couldn\'t to'],
          correctAnswer: 'might not',
          correctIndex: 0,
          explanation: '"might not have" expresses a negative possibility when we are not certain.',
        ),
        TestQuestionItem(
          id: 'g_25_2_6',
          prompt: '6. Contrast general possibility vs specific deduction: Which sentence is grammatically natural?',
          options: [
            'Where is Dara? He can be in the library right now.',
            'Mountain weather can change very quickly in winter.',
            'That strange shadow in the photo mustn\'t be a bird.',
            'They might to arrive on the evening train.',
          ],
          correctAnswer: 'Mountain weather can change very quickly in winter.',
          correctIndex: 1,
          explanation: 'We use "can" for general truths ("Mountain weather can change..."), and "could/might/may" for specific present guesses.',
        ),
        TestQuestionItem(
          id: 'g_25_2_7',
          prompt: '7. The bakery shutters are down and the sign says "CLOSED". You _______ buy bread there tonight.',
          options: ['must', 'may', 'can\'t', 'might'],
          correctAnswer: 'can\'t',
          correctIndex: 2,
          explanation: 'The closed sign makes it impossible -> "can\'t".',
        ),
        TestQuestionItem(
          id: 'g_25_2_8',
          prompt: '8. "Listen! Someone is playing the violin beautifully upstairs." — "It _______ be Lina; she practises every evening at seven."',
          options: ['can\'t', 'might not', 'mustn\'t', 'must'],
          correctAnswer: 'must',
          correctIndex: 3,
          explanation: 'Strong habit + clear evidence -> "It must be Lina."',
        ),
        TestQuestionItem(
          id: 'g_25_2_9',
          prompt: '9. "Don\'t touch that strange red berry in the forest — it _______ be poisonous."',
          options: ['could', 'can\'t', 'mustn\'t to', 'may not to'],
          correctAnswer: 'could',
          correctIndex: 0,
          explanation: '"could be poisonous" warns of a real possibility.',
        ),
        TestQuestionItem(
          id: 'g_25_2_10',
          prompt: '10. "The ship disappeared in thick fog, and nobody knows why." Which deduction fits best?',
          options: [
            'It mustn\'t hit a rock in the fog.',
            'It may have hit a hidden rock near the coast, or the compass might be broken.',
            'It can\'t be in the sea.',
            'It must to be a ghost ship.',
          ],
          correctAnswer: 'It may have hit a hidden rock near the coast, or the compass might be broken.',
          correctIndex: 1,
          explanation: 'Uses "may" and "might" accurately to suggest possible explanations.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_25_2_1',
          prompt: '1. The detective could not close the case because there was not enough _______ to prove who took the painting.',
          options: ['evidence', 'sunlight', 'garlic', 'hybrid'],
          correctAnswer: 'evidence',
          correctIndex: 0,
          explanation: 'Evidence = facts, signs, or objects that help prove whether something is true.',
        ),
        TestQuestionItem(
          id: 'v_25_2_2',
          prompt: '2. A _______ letter arrived on the table with no stamp, no address, and no signature.',
          options: ['living', 'mysterious', 'hungry', 'scientific'],
          correctAnswer: 'mysterious',
          correctIndex: 1,
          explanation: 'Mysterious = strange and difficult or impossible to explain.',
        ),
        TestQuestionItem(
          id: 'v_25_2_3',
          prompt: '3. At the forest rescue centre, we watched a clever _______ use a branch to reach bananas.',
          options: ['vampire', 'spirit', 'ape', 'ritual'],
          correctAnswer: 'ape',
          correctIndex: 2,
          explanation: 'Ape = a large primate without a tail, such as a chimpanzee, gorilla, or orangutan.',
        ),
        TestQuestionItem(
          id: 'v_25_2_4',
          prompt: '4. Early in the morning, the lake was covered in _______ grey fog, so we could not see the opposite shore.',
          options: ['angry', 'proven', 'ancient', 'misty'],
          correctAnswer: 'misty',
          correctIndex: 3,
          explanation: 'Misty = blurry, hazy, or filled with mist.',
        ),
        TestQuestionItem(
          id: 'v_25_2_5',
          prompt: '5. Before the New Year festival begins, elders perform traditional _______ at the village temple.',
          options: ['rituals', 'footprints', 'hybrids', 'mirrors'],
          correctAnswer: 'rituals',
          correctIndex: 0,
          explanation: 'Rituals = traditional actions and words performed regularly as part of a ceremony.',
        ),
        TestQuestionItem(
          id: 'v_25_2_6',
          prompt: '6. In many traditional tales, departed ancestors watch over _______ to keep their families safe.',
          options: ['the mirrors', 'the living', 'the footprints', 'the hybrids'],
          correctAnswer: 'the living',
          correctIndex: 1,
          explanation: 'The living = all the people who are currently alive.',
        ),
        TestQuestionItem(
          id: 'v_25_2_7',
          prompt: '7. Sailors told stories that the ghost of an old captain would _______ the empty lighthouse on stormy nights.',
          options: ['appease', 'confirm', 'haunt', 'survive'],
          correctAnswer: 'haunt',
          correctIndex: 2,
          explanation: 'Haunt = appear repeatedly at a place in the form of a ghost.',
        ),
        TestQuestionItem(
          id: 'v_25_2_8',
          prompt: '8. Villagers placed _______ of sweet rice, fruit, and candles on the altar during the ceremony.',
          options: ['footprints', 'legends', 'analyses', 'offerings'],
          correctAnswer: 'offerings',
          correctIndex: 3,
          explanation: 'Offerings = gifts of food or items given during a religious or traditional ceremony.',
        ),
        TestQuestionItem(
          id: 'v_25_2_9',
          prompt: '9. Scientists used _______ in a laboratory to test whether the hair sample came from a bear.',
          options: ['DNA analysis', 'unfinished business', 'a lunar calendar', 'a silver mirror'],
          correctAnswer: 'DNA analysis',
          correctIndex: 0,
          explanation: 'DNA analysis = scientific testing of genetic material from hair, blood, or bone.',
        ),
        TestQuestionItem(
          id: 'v_25_2_10',
          prompt: '10. Never shout at or throw sticks at a wild animal, or you might _______ it into chasing you.',
          options: ['appease', 'provoke', 'haunt', 'confirm'],
          correctAnswer: 'provoke',
          correctIndex: 1,
          explanation: 'Provoke = make a person or animal angry.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_25_2_1',
          word: 'Himalayas',
          phoneticHint: '4 syllables: Hi-ma-LA-yas',
          imagePaths: ['assets/starter_images/u25a_1.jpg'],
        ),
        VocabWord(
          id: 'p_25_2_2',
          word: 'hybrid',
          phoneticHint: '2 syllables: HY-brid',
          imagePaths: ['assets/starter_images/u25a_2.jpg'],
        ),
        VocabWord(
          id: 'p_25_2_3',
          word: 'provoke',
          phoneticHint: '2 syllables: pro-VOKE',
          imagePaths: ['assets/starter_images/u25b_1.jpg'],
        ),
        VocabWord(
          id: 'p_25_2_4',
          word: 'vampire',
          phoneticHint: '2 syllables: VAM-pire',
          imagePaths: ['assets/starter_images/u25b_2.jpg'],
        ),
        VocabWord(
          id: 'p_25_2_5',
          word: 'misty',
          phoneticHint: '2 syllables: MIS-ty',
          imagePaths: ['assets/starter_images/u25b_1.jpg'],
        ),
      ],
    ),
  ],
);
