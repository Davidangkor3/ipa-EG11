import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import '../screens/unit_games_screens.dart';

/// Complete seed bundle for:
/// - Unit 9A (PDF Pages 41–43, Book Pages 47–49): "ENVIRONMENTAL PROBLEMS"
/// - Unit 9B (PDF Pages 44–46, Book Pages 50–52): "ENVIRONMENTAL PROBLEMS"
/// - Unit 10A (PDF Pages 47–49, Book Pages 53–55): "NATURAL DISASTERS"
/// - Unit 10B (PDF Pages 50–52, Book Pages 56–58): "NATURAL DISASTERS"
final UnitSeedBundle kUnit9To10SeedBundle = UnitSeedBundle(
  units: [
    BookUnitConfig(
      unitId: '9A',
      title: 'Unit 9A — Environmental Problems',
      subtitle:
          'Lesson A (PDF Pages 41–43, Book Pages 47–49): Environmental problems (deforestation, overfishing, overpopulation, air & water pollution), rainforests, and -ed vs -ing adjectives.',
      pdfPageRange: 'PDF Pages 41–43',
      coverImagePath: 'assets/starter_images/unit9a_cover.jpg',
      aims: [
        'Identify major environmental problems: deforestation, overfishing, overpopulation, air pollution, and water pollution.',
        'Understand how environmental problems are interconnected and why rainforests like the Amazon matter.',
        'Distinguish -ed adjectives (how people feel) from -ing adjectives (how something or someone makes people feel).',
      ],
    ),
    BookUnitConfig(
      unitId: '9B',
      title: 'Unit 9B — Environmental Problems',
      subtitle:
          'Lesson B (PDF Pages 44–46, Book Pages 50–52): Are you eco-friendly?, Earth Day (22 April 1970) & Earth Hour (Australia 2007), and positive vs negative -ed/-ing adjectives.',
      pdfPageRange: 'PDF Pages 44–46',
      coverImagePath: 'assets/starter_images/unit9b_cover.jpg',
      aims: [
        'Talk about eco-friendly daily habits such as recycling, using reusable bags, saving water, and riding a bike.',
        'Read and answer questions about global environmental movements: Earth Day and Earth Hour.',
        'Classify and use positive and negative -ed and -ing adjectives to share opinions about the environment.',
      ],
    ),
    BookUnitConfig(
      unitId: '10A',
      title: 'Unit 10A — Natural Disasters',
      subtitle:
          'Lesson A (PDF Pages 47–49, Book Pages 53–55): Natural disasters (flood, drought, forest fire, earthquake, tornado, tsunami) and changing direct speech into reported speech.',
      pdfPageRange: 'PDF Pages 47–49',
      coverImagePath: 'assets/starter_images/unit10a_cover.jpg',
      aims: [
        'Identify six natural disasters: forest fire, flood, earthquake, tsunami, drought, and tornado.',
        'Distinguish direct speech from reported speech when sharing news about disasters.',
        'Change present simple and present continuous verbs one tense backward into reported speech.',
      ],
    ),
    BookUnitConfig(
      unitId: '10B',
      title: 'Unit 10B — Natural Disasters',
      subtitle:
          'Lesson B (PDF Pages 50–52, Book Pages 56–58): Newspaper headlines, tornado & Kompongchhnang flood news articles, and reporting what witnesses and reporters said.',
      pdfPageRange: 'PDF Pages 50–52',
      coverImagePath: 'assets/starter_images/unit10b_cover.jpg',
      aims: [
        'Match newspaper headlines to natural disasters and read local news reports for key details.',
        'Report what witnesses, police officers, and news reporters said using reported speech.',
        'Choose correct verb tenses in both direct speech quotes and reported speech sentences.',
      ],
    ),
  ],
  categories: [
    // =========================================================================
    // UNIT 9A CATEGORIES (2)
    // =========================================================================
    VocabCategory(
      id: 'cat-9a-problems',
      name: '9A: Environmental Problems',
      bookName: 'Unit 9A',
      description:
          'Unit 9A (Pages 47–49): Key nouns for environmental problems, rainforests, and pollution.',
      coverImagePath: 'assets/starter_images/u9a_1.jpg',
      accessCode: '9101',
      words: [
        VocabWord(
          id: 'w-9a-1',
          word: 'rainforest',
          phoneticHint: 'The largest rainforest in the world is the Amazon',
          imagePaths: ['assets/starter_images/u9a_1.jpg'],
        ),
        VocabWord(
          id: 'w-9a-2',
          word: 'environment',
          phoneticHint: 'The natural world around us (trees, water, air, animals)',
          imagePaths: ['assets/starter_images/unit9a_cover.jpg'],
        ),
        VocabWord(
          id: 'w-9a-3',
          word: 'deforestation',
          phoneticHint: 'Cutting down a lot of trees in a forest (Activity 2A d)',
          imagePaths: ['assets/starter_images/u9a_1.jpg'],
        ),
        VocabWord(
          id: 'w-9a-4',
          word: 'overfishing',
          phoneticHint: 'Catching too many fish from rivers and seas (Activity 2A b)',
          imagePaths: ['assets/starter_images/u9a_1.jpg'],
        ),
        VocabWord(
          id: 'w-9a-5',
          word: 'overpopulation',
          phoneticHint: 'Too many people living in one area (Activity 2A c)',
          imagePaths: ['assets/starter_images/u9a_1.jpg'],
        ),
        VocabWord(
          id: 'w-9a-6',
          word: 'air pollution',
          phoneticHint: 'Dirty smoke from factories and cars in the air (Activity 2A e)',
          imagePaths: ['assets/starter_images/u9a_2.jpg'],
        ),
        VocabWord(
          id: 'w-9a-7',
          word: 'water pollution',
          phoneticHint: 'Rubbish and waste thrown into rivers and seas (Activity 2A a)',
          imagePaths: ['assets/starter_images/u9a_2.jpg'],
        ),
        VocabWord(
          id: 'w-9a-8',
          word: 'rubbish',
          phoneticHint: 'Trash people throw into rivers instead of bins',
          imagePaths: ['assets/starter_images/u9a_2.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-9a-feelings',
      name: '9A: Feelings & -ed / -ing Adjectives',
      bookName: 'Unit 9A',
      description:
          'Unit 9A (Pages 48–49): Adjectives describing how people feel (-ed) and what causes feelings (-ing).',
      coverImagePath: 'assets/starter_images/u9a_2.jpg',
      accessCode: '9102',
      words: [
        VocabWord(
          id: 'w-9a-9',
          word: 'worried',
          phoneticHint: 'Feeling uneasy because you are thinking of a problem',
          imagePaths: ['assets/starter_images/u9a_2.jpg'],
        ),
        VocabWord(
          id: 'w-9a-10',
          word: 'frustrated',
          phoneticHint: 'Feeling bad because you didn\'t get what you wanted',
          imagePaths: ['assets/starter_images/u9a_2.jpg'],
        ),
        VocabWord(
          id: 'w-9a-11',
          word: 'frightening',
          phoneticHint: 'Making you feel scared (e.g. losing trees that make oxygen)',
          imagePaths: ['assets/starter_images/unit9a_cover.jpg'],
        ),
        VocabWord(
          id: 'w-9a-12',
          word: 'embarrassing',
          phoneticHint: 'Making you feel ashamed or shy',
          imagePaths: ['assets/starter_images/u9a_2.jpg'],
        ),
        VocabWord(
          id: 'w-9a-13',
          word: 'tiring',
          phoneticHint: 'Making you want to sleep',
          imagePaths: ['assets/starter_images/u9a_2.jpg'],
        ),
        VocabWord(
          id: 'w-9a-14',
          word: 'depressing',
          phoneticHint: 'Making you feel really sad (e.g. cutting down trees)',
          imagePaths: ['assets/starter_images/u9a_1.jpg'],
        ),
        VocabWord(
          id: 'w-9a-15',
          word: 'frightened',
          phoneticHint: 'Feeling really scared (-ed form)',
          imagePaths: ['assets/starter_images/u9a_2.jpg'],
        ),
        VocabWord(
          id: 'w-9a-16',
          word: 'exhausted',
          phoneticHint: 'Feeling too tired (-ed form)',
          imagePaths: ['assets/starter_images/u9a_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 9B CATEGORIES (2)
    // =========================================================================
    VocabCategory(
      id: 'cat-9b-ecofriendly',
      name: '9B: Eco-Friendly Living & Movements',
      bookName: 'Unit 9B',
      description:
          'Unit 9B (Pages 50–51): Green habits, recycling, Earth Day, and Earth Hour vocabulary.',
      coverImagePath: 'assets/starter_images/u9b_1.jpg',
      accessCode: '9201',
      words: [
        VocabWord(
          id: 'w-9b-1',
          word: 'eco-friendly',
          phoneticHint: 'Good for the environment; taking care of nature',
          imagePaths: ['assets/starter_images/u9b_1.jpg'],
        ),
        VocabWord(
          id: 'w-9b-2',
          word: 'reusable',
          phoneticHint: 'Can be used again (e.g. a reusable shopping bag)',
          imagePaths: ['assets/starter_images/u9b_1.jpg'],
        ),
        VocabWord(
          id: 'w-9b-3',
          word: 'recycle',
          phoneticHint: 'Turn glass bottles, newspapers, and plastic bags into new items',
          imagePaths: ['assets/starter_images/u9b_1.jpg'],
        ),
        VocabWord(
          id: 'w-9b-4',
          word: 'electricity',
          phoneticHint: 'Power turned off for 60 minutes during Earth Hour',
          imagePaths: ['assets/starter_images/u9b_2.jpg'],
        ),
        VocabWord(
          id: 'w-9b-5',
          word: 'Earth Day',
          phoneticHint: 'Celebrated since 22 April 1970 to learn about our world',
          imagePaths: ['assets/starter_images/unit9b_cover.jpg'],
        ),
        VocabWord(
          id: 'w-9b-6',
          word: 'Earth Hour',
          phoneticHint: 'Started in Australia in 2007; lights off on last Saturday of March',
          imagePaths: ['assets/starter_images/u9b_2.jpg'],
        ),
        VocabWord(
          id: 'w-9b-7',
          word: 'environmentalist',
          phoneticHint: 'Person who cares a lot for and protects the environment',
          imagePaths: ['assets/starter_images/unit9b_cover.jpg'],
        ),
        VocabWord(
          id: 'w-9b-8',
          word: 'plant trees',
          phoneticHint: 'Activity students sometimes do on Earth Day',
          imagePaths: ['assets/starter_images/u9b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-9b-adjectives',
      name: '9B: Positive -ed / -ing Adjectives',
      bookName: 'Unit 9B',
      description:
          'Unit 9B (Pages 51–52): Positive adjectives from the Earth Day & Earth Hour texts and Activity 4–5.',
      coverImagePath: 'assets/starter_images/u9b_2.jpg',
      accessCode: '9202',
      words: [
        VocabWord(
          id: 'w-9b-9',
          word: 'entertaining',
          phoneticHint: 'Fun and enjoyable (e.g. painting walls on Earth Day)',
          imagePaths: ['assets/starter_images/u9b_2.jpg'],
        ),
        VocabWord(
          id: 'w-9b-10',
          word: 'pleased',
          phoneticHint: 'Happy with how things work out',
          imagePaths: ['assets/starter_images/u9b_2.jpg'],
        ),
        VocabWord(
          id: 'w-9b-11',
          word: 'inspiring',
          phoneticHint: 'Making you want to do something good (inspiring speeches)',
          imagePaths: ['assets/starter_images/u9b_2.jpg'],
        ),
        VocabWord(
          id: 'w-9b-12',
          word: 'amazed',
          phoneticHint: 'Feeling surprised (e.g. amazed how much energy is saved)',
          imagePaths: ['assets/starter_images/u9b_2.jpg'],
        ),
        VocabWord(
          id: 'w-9b-13',
          word: 'encouraging',
          phoneticHint: 'Giving hope and support (seeing students planting trees)',
          imagePaths: ['assets/starter_images/u9b_1.jpg'],
        ),
        VocabWord(
          id: 'w-9b-14',
          word: 'fascinated',
          phoneticHint: 'Feeling really interested about something',
          imagePaths: ['assets/starter_images/u9b_2.jpg'],
        ),
        VocabWord(
          id: 'w-9b-15',
          word: 'amazing',
          phoneticHint: 'Very surprising in a wonderful way (-ing form)',
          imagePaths: ['assets/starter_images/unit9b_cover.jpg'],
        ),
        VocabWord(
          id: 'w-9b-16',
          word: 'encouraged',
          phoneticHint: 'Supported by friends and family when you want to do something',
          imagePaths: ['assets/starter_images/u9b_1.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 10A CATEGORIES (2)
    // =========================================================================
    VocabCategory(
      id: 'cat-10a-disasters',
      name: '10A: Natural Disasters',
      bookName: 'Unit 10A',
      description:
          'Unit 10A (Pages 53–55): Six major natural disasters and weather words from Activity 1–4.',
      coverImagePath: 'assets/starter_images/u10a_1.jpg',
      accessCode: '1011',
      words: [
        VocabWord(
          id: 'w-10a-1',
          word: 'flood',
          phoneticHint: 'Too much water covering streets, homes, and farms',
          imagePaths: ['assets/starter_images/u10a_1.jpg'],
        ),
        VocabWord(
          id: 'w-10a-2',
          word: 'drought',
          phoneticHint: 'Long time with no rain; dry cracked land (Battambang)',
          imagePaths: ['assets/starter_images/u10a_1.jpg'],
        ),
        VocabWord(
          id: 'w-10a-3',
          word: 'forest fire',
          phoneticHint: 'Uncontrolled fire burning thousands of trees (Prey Veng)',
          imagePaths: ['assets/starter_images/unit10a_cover.jpg'],
        ),
        VocabWord(
          id: 'w-10a-4',
          word: 'earthquake',
          phoneticHint: 'Sudden shaking of the ground that cracks roads and buildings',
          imagePaths: ['assets/starter_images/u10a_1.jpg'],
        ),
        VocabWord(
          id: 'w-10a-5',
          word: 'tornado',
          phoneticHint: 'Violent spinning column of strong wind damaging houses',
          imagePaths: ['assets/starter_images/u10a_1.jpg'],
        ),
        VocabWord(
          id: 'w-10a-6',
          word: 'tsunami',
          phoneticHint: 'Giant ocean wave crashing onto land',
          imagePaths: ['assets/starter_images/unit10a_cover.jpg'],
        ),
        VocabWord(
          id: 'w-10a-7',
          word: 'natural disaster',
          phoneticHint: 'Dangerous event in nature like a flood or earthquake',
          imagePaths: ['assets/starter_images/u10a_1.jpg'],
        ),
        VocabWord(
          id: 'w-10a-8',
          word: 'heavy rain',
          phoneticHint: 'Strong rainfall (e.g. heavy rain in Mondulkiri)',
          imagePaths: ['assets/starter_images/u10a_2.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-10a-reported',
      name: '10A: Reporting Disaster News',
      bookName: 'Unit 10A',
      description:
          'Unit 10A (Pages 54–55): Grammar and reporting vocabulary for direct and reported speech.',
      coverImagePath: 'assets/starter_images/u10a_2.jpg',
      accessCode: '1012',
      words: [
        VocabWord(
          id: 'w-10a-9',
          word: 'direct speech',
          phoneticHint: 'Exact words someone says (e.g. "You look worried, Mum.")',
          imagePaths: ['assets/starter_images/u10a_2.jpg'],
        ),
        VocabWord(
          id: 'w-10a-10',
          word: 'reported speech',
          phoneticHint: 'Telling others what someone said (verb shifts one tense back)',
          imagePaths: ['assets/starter_images/u10a_2.jpg'],
        ),
        VocabWord(
          id: 'w-10a-11',
          word: 'suffering',
          phoneticHint: 'Experiencing hardship (The whole province is suffering from floods)',
          imagePaths: ['assets/starter_images/u10a_2.jpg'],
        ),
        VocabWord(
          id: 'w-10a-12',
          word: 'damaging',
          phoneticHint: 'Causing harm or destruction to houses',
          imagePaths: ['assets/starter_images/u10a_1.jpg'],
        ),
        VocabWord(
          id: 'w-10a-13',
          word: 'dying',
          phoneticHint: 'Losing life (animals were dying because of the drought)',
          imagePaths: ['assets/starter_images/u10a_2.jpg'],
        ),
        VocabWord(
          id: 'w-10a-14',
          word: 'safety',
          phoneticHint: 'Being protected from danger (leaving villages for safety)',
          imagePaths: ['assets/starter_images/unit10a_cover.jpg'],
        ),
        VocabWord(
          id: 'w-10a-15',
          word: 'province',
          phoneticHint: 'Region of a country (e.g. Battambang, Mondulkiri, Prey Veng)',
          imagePaths: ['assets/starter_images/u10a_2.jpg'],
        ),
        VocabWord(
          id: 'w-10a-16',
          word: 'village',
          phoneticHint: 'Small rural community where families live',
          imagePaths: ['assets/starter_images/u10a_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 10B CATEGORIES (2)
    // =========================================================================
    VocabCategory(
      id: 'cat-10b-news',
      name: '10B: News Articles & Headlines',
      bookName: 'Unit 10B',
      description:
          'Unit 10B (Pages 56–57): Newspaper vocabulary from the Tornado and Kompongchhnang Flood articles.',
      coverImagePath: 'assets/starter_images/u10b_1.jpg',
      accessCode: '1021',
      words: [
        VocabWord(
          id: 'w-10b-1',
          word: 'headline',
          phoneticHint: 'Short title at the top of a newspaper article',
          imagePaths: ['assets/starter_images/u10b_1.jpg'],
        ),
        VocabWord(
          id: 'w-10b-2',
          word: 'news reporter',
          phoneticHint: 'Person who gathers and reports news (e.g. Ms. Linda)',
          imagePaths: ['assets/starter_images/u10b_1.jpg'],
        ),
        VocabWord(
          id: 'w-10b-3',
          word: 'victims',
          phoneticHint: 'People hurt or affected by a tornado or flood',
          imagePaths: ['assets/starter_images/u10b_1.jpg'],
        ),
        VocabWord(
          id: 'w-10b-4',
          word: 'shelter',
          phoneticHint: 'Safe place to stay when homes are destroyed or flooded',
          imagePaths: ['assets/starter_images/unit10b_cover.jpg'],
        ),
        VocabWord(
          id: 'w-10b-5',
          word: 'missing',
          phoneticHint: 'Cannot be found yet after a disaster (police help find them)',
          imagePaths: ['assets/starter_images/u10b_1.jpg'],
        ),
        VocabWord(
          id: 'w-10b-6',
          word: 'rice fields',
          phoneticHint: 'Farmland flooded in Kompongchhnang (Mrs. Nareoun\'s fields)',
          imagePaths: ['assets/starter_images/u10b_2.jpg'],
        ),
        VocabWord(
          id: 'w-10b-7',
          word: 'clean water',
          phoneticHint: 'Safe drinking water delivered to flood victims by car and boat',
          imagePaths: ['assets/starter_images/u10b_2.jpg'],
        ),
        VocabWord(
          id: 'w-10b-8',
          word: 'condition',
          phoneticHint: 'State of repair (a few houses were in a really bad condition)',
          imagePaths: ['assets/starter_images/u10b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-10b-relief',
      name: '10B: Emergency Response & Witnesses',
      bookName: 'Unit 10B',
      description:
          'Unit 10B (Pages 57–58): Words used by witnesses, firefighters, and helpers in disaster reports.',
      coverImagePath: 'assets/starter_images/u10b_2.jpg',
      accessCode: '1022',
      words: [
        VocabWord(
          id: 'w-10b-9',
          word: 'firefighters',
          phoneticHint: 'Brave workers who work day and night to put out forest fires',
          imagePaths: ['assets/starter_images/u10b_2.jpg'],
        ),
        VocabWord(
          id: 'w-10b-10',
          word: 'collapsed',
          phoneticHint: 'Fell down suddenly because of an earthquake',
          imagePaths: ['assets/starter_images/u10b_2.jpg'],
        ),
        VocabWord(
          id: 'w-10b-11',
          word: 'tsunami warning',
          phoneticHint: 'Alert telling coastal residents to leave for safety',
          imagePaths: ['assets/starter_images/unit10b_cover.jpg'],
        ),
        VocabWord(
          id: 'w-10b-12',
          word: 'fruit trees',
          phoneticHint: 'Trees dying because there is no rain during a drought',
          imagePaths: ['assets/starter_images/u10b_2.jpg'],
        ),
        VocabWord(
          id: 'w-10b-13',
          word: 'police officer',
          phoneticHint: 'Helper like Mr. Roth searching for missing people',
          imagePaths: ['assets/starter_images/u10b_1.jpg'],
        ),
        VocabWord(
          id: 'w-10b-14',
          word: 'boat',
          phoneticHint: 'Water transport used to deliver food and water during floods',
          imagePaths: ['assets/starter_images/u10b_2.jpg'],
        ),
        VocabWord(
          id: 'w-10b-15',
          word: 'cut off',
          phoneticHint: 'Blocked so people cannot pass (the flood cut off the road)',
          imagePaths: ['assets/starter_images/u10b_2.jpg'],
        ),
        VocabWord(
          id: 'w-10b-16',
          word: 'afraid',
          phoneticHint: 'Scared (What natural disaster are you most afraid of?)',
          imagePaths: ['assets/starter_images/unit10b_cover.jpg'],
        ),
      ],
    ),
  ],
  games: [
    // =========================================================================
    // UNIT 9A GAMES (5)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_9a_1',
      unitId: '9A',
      gameNumber: 1,
      title: 'Game 9A-1: -ed vs -ing Adjectives Sorter',
      pdfReference: 'Unit 9A • PDF Pages 42–43, Activities 4B, 5 & 6',
      description:
          'Sort each Unit 9A adjective into "-ed (How I feel)" or "-ing (How something makes me feel)"!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_9a_2',
      unitId: '9A',
      gameNumber: 2,
      title: 'Game 9A-2: Environmental Problems Detective',
      pdfReference: 'Unit 9A • PDF Pages 41–42, Activities 2A, 3B & 4A',
      description:
          'Match the 5 environmental pictures, practice environmental vocabulary, and solve -ed/-ing adjective sentences!',
      icon: Icons.eco_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_9a_3',
      unitId: '9A',
      gameNumber: 3,
      title: 'Game 9A-3: Grammar Extension',
      pdfReference: 'Grammar Extension (Unit 9A: -ed vs -ing Adjectives)',
      description:
          'Build brand-new sentences using -ed and -ing adjectives in everyday environmental situations!',
      icon: Icons.construction_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_9a_4',
      unitId: '9A',
      gameNumber: 4,
      title: 'Game 9A-4: Vocabulary Extension',
      pdfReference: 'Vocabulary Extension (Unit 9A: Nature & Pollution)',
      description:
          'Unscramble 8 fresh words about wildlife, habitats, and protecting nature!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_9a_5',
      unitId: '9A',
      gameNumber: 5,
      title: 'Game 9A-5: Read-Along Voice Accuracy (Environmental Problems)',
      pdfReference: 'Unit 9A • PDF Pages 41–42 (2 Readings • Accuracy % + pts)',
      description:
          'Read aloud about our interconnected environmental problems and how pollution makes us feel to earn voice accuracy points!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 9B GAMES (5)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_9b_1',
      unitId: '9B',
      gameNumber: 1,
      title: 'Game 9B-1: Positive vs Negative Adjectives Sorter',
      pdfReference: 'Unit 9B • PDF Page 46, Activity 5',
      description:
          'Sort the Unit 9B adjectives from Activity 5 into Positive Adjectives or Negative Adjectives!',
      icon: Icons.thumbs_up_down_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_9b_2',
      unitId: '9B',
      gameNumber: 2,
      title: 'Game 9B-2: Earth Day & Earth Hour Detective',
      pdfReference: 'Unit 9B • PDF Pages 44–45, Activities 1B, 2A, 2B & 4A',
      description:
          'Answer reading comprehension questions about Earth Day (1970), Earth Hour (2007), and the eco-friendly score box!',
      icon: Icons.public_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_9b_3',
      unitId: '9B',
      gameNumber: 3,
      title: 'Game 9B-3: Grammar Extension',
      pdfReference: 'Grammar Extension (Unit 9B: -ed vs -ing Opinions)',
      description:
          'Build and fix fresh opinion sentences about green habits and community projects!',
      icon: Icons.recycling_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_9b_4',
      unitId: '9B',
      gameNumber: 4,
      title: 'Game 9B-4: Vocabulary Extension',
      pdfReference: 'Vocabulary Extension (Unit 9B: Green Living & Energy)',
      description:
          'Unscramble 8 fresh words about clean energy, repairing, and caring for nature!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_9b_5',
      unitId: '9B',
      gameNumber: 5,
      title: 'Game 9B-5: Read-Along Voice Accuracy (Earth Day & Earth Hour)',
      pdfReference: 'Unit 9B • PDF Page 45, Activity 2A (2 Readings • Accuracy % + pts)',
      description:
          'Read the authentic Earth Day and Earth Hour passages aloud for voice accuracy points!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 10A GAMES (5)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_10a_1',
      unitId: '10A',
      gameNumber: 1,
      title: 'Game 10A-1: Direct Speech vs Reported Speech Sorter',
      pdfReference: 'Unit 10A • PDF Page 48, Activities 3 & 4',
      description:
          'Sort each sentence from Activity 4 into Direct Speech (D) or Reported Speech (R)!',
      icon: Icons.compare_arrows_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_10a_2',
      unitId: '10A',
      gameNumber: 2,
      title: 'Game 10A-2: Natural Disasters & Tense Shift Detective',
      pdfReference: 'Unit 10A • PDF Pages 47–49, Activities 1, 3 & 5',
      description:
          'Identify all 6 natural disasters from Activity 1 and apply the reported speech tense-shift rules!',
      icon: Icons.thunderstorm_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_10a_3',
      unitId: '10A',
      gameNumber: 3,
      title: 'Game 10A-3: Grammar Extension',
      pdfReference: 'Grammar Extension (Unit 10A: Reported Speech Tense Shifts)',
      description:
          'Transform brand-new weather and disaster statements into accurate reported speech!',
      icon: Icons.record_voice_over_outlined,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_10a_4',
      unitId: '10A',
      gameNumber: 4,
      title: 'Game 10A-4: Vocabulary Extension',
      pdfReference: 'Vocabulary Extension (Unit 10A: Severe Weather & Warnings)',
      description:
          'Unscramble 8 fresh words for storms, warnings, and disaster rescue!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_10a_5',
      unitId: '10A',
      gameNumber: 5,
      title: 'Game 10A-5: Read-Along Voice Accuracy (Disaster Reports)',
      pdfReference: 'Unit 10A • PDF Pages 48–49 (2 Readings • Accuracy % + pts)',
      description:
          'Read aloud the Battambang drought dialogue report and the Prey Veng forest fire report!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 10B GAMES (5)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_10b_1',
      unitId: '10B',
      gameNumber: 1,
      title: 'Game 10B-1: Newspaper Headlines & Disasters Sorter',
      pdfReference: 'Unit 10B • PDF Page 50, Activities 1 & 2A',
      description:
          'Sort the Activity 1 newspaper headlines and news facts into Flood, Drought, Tornado, or Fire & Tsunami!',
      icon: Icons.newspaper_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_10b_2',
      unitId: '10B',
      gameNumber: 2,
      title: 'Game 10B-2: Breaking News & Verb Tense Detective',
      pdfReference: 'Unit 10B • PDF Pages 50–52, Activities 2A, 2B & 5',
      description:
          'Answer comprehension questions about the Tornado and Kompongchhnang Flood articles and pick the right verb tenses!',
      icon: Icons.fact_check_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_10b_3',
      unitId: '10B',
      gameNumber: 3,
      title: 'Game 10B-3: Grammar Extension',
      pdfReference: 'Grammar Extension (Unit 10B: Reporting Witnesses & News)',
      description:
          'Build and fix fresh newsroom sentences reporting what witnesses and helpers said!',
      icon: Icons.edit_note_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_10b_4',
      unitId: '10B',
      gameNumber: 4,
      title: 'Game 10B-4: Vocabulary Extension',
      pdfReference: 'Vocabulary Extension (Unit 10B: Newsroom & Relief Aid)',
      description:
          'Unscramble 8 fresh words about journalism, witnesses, and emergency supplies!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_10b_5',
      unitId: '10B',
      gameNumber: 5,
      title: 'Game 10B-5: Read-Along Voice Accuracy (News Articles 1 & 2)',
      pdfReference: 'Unit 10B • PDF Page 50, Activity 2A (2 Articles • Accuracy % + pts)',
      description:
          'Read the two newspaper articles ("First Tornado in 25 Years" & "Flood in Kompongchhnang Continues") aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),
  ],
  gameSpecsById: {
    // =========================================================================
    // UNIT 9A SPECS (Games 1–4)
    // =========================================================================
    'game_9a_1': const SorterGameSpec(
      title: '-ed vs -ing Adjectives Sorter',
      subtitle: 'Unit 9A • Activities 4B, 5A & 6 (Pages 48–49)',
      instructions:
          'Sort each adjective or sentence clue: -ed tells how I feel; -ing tells how something or someone makes me feel.',
      completionTitle: 'Unit 9A Grammar Master!',
      completionSubtitle:
          'You sorted all 10 -ed and -ing adjective cards accurately!',
      categories: [
        SorterCategory(
          id: 'ed_feel',
          label: '-ed: How I feel',
          colorHex: '#2563EB',
          iconName: 'person',
        ),
        SorterCategory(
          id: 'ing_cause',
          label: '-ing: How it makes me feel',
          colorHex: '#EA580C',
          iconName: 'warning',
        ),
      ],
      items: [
        SorterItem(
          text: 'worried ("I am really ___ about air pollution.")',
          spokenText: 'I am really worried just thinking about air pollution.',
          hint: 'Activity 4A #2: Describes how the speaker feels.',
          correctCategoryId: 'ed_feel',
        ),
        SorterItem(
          text: 'frustrated ("I feel ___ telling people not to litter.")',
          spokenText:
              'Sometimes, I feel frustrated just telling people not to throw their rubbish in the river.',
          hint: 'Activity 4A #4: How do I feel?',
          correctCategoryId: 'ed_feel',
        ),
        SorterItem(
          text: 'frightened ("feeling really scared")',
          spokenText: 'frightened',
          hint: 'Activity 5A #6: -ed adjective for how a person feels.',
          correctCategoryId: 'ed_feel',
        ),
        SorterItem(
          text: 'exhausted ("feeling too tired")',
          spokenText: 'exhausted',
          hint: 'Activity 5A #8: -ed adjective for how a person feels.',
          correctCategoryId: 'ed_feel',
        ),
        SorterItem(
          text: 'This picture makes me feel ___ (-ed)',
          spokenText: 'This picture makes me feel worried.',
          hint: 'Activity 6 speech bubble: "makes me feel + -ed adjective".',
          correctCategoryId: 'ed_feel',
        ),
        SorterItem(
          text: 'frightening ("This is ___ because trees make oxygen.")',
          spokenText:
              'This is frightening because trees produce the air we breathe, oxygen.',
          hint: 'Activity 4A #1: Describes how the situation makes us feel.',
          correctCategoryId: 'ing_cause',
        ),
        SorterItem(
          text: 'embarrassing ("Overpopulation is ___.")',
          spokenText:
              'Overpopulation is embarrassing because other living things die because of us.',
          hint: 'Activity 4A #3: Describes how the problem makes us feel.',
          correctCategoryId: 'ing_cause',
        ),
        SorterItem(
          text: 'depressing ("Cutting down trees is really ___.")',
          spokenText: 'Cutting down a lot of trees is really depressing.',
          hint: 'Activity 5B example: Describes the effect of cutting trees.',
          correctCategoryId: 'ing_cause',
        ),
        SorterItem(
          text: 'tiring ("making you want to sleep")',
          spokenText: 'tiring',
          hint: 'Activity 5A #1: -ing adjective for what causes tiredness.',
          correctCategoryId: 'ing_cause',
        ),
        SorterItem(
          text: 'interesting ("not boring")',
          spokenText: 'interesting',
          hint: 'Activity 5A #3: -ing adjective for something that holds interest.',
          correctCategoryId: 'ing_cause',
        ),
      ],
    ),
    'game_9a_2': const QuizDetectiveGameSpec(
      title: 'Environmental Problems Detective',
      subtitle: 'Unit 9A • Activities 2A, 3B & 4A (Pages 47–48)',
      instructions:
          'Match the Activity 2A pictures, complete environmental vocabulary clues, and choose -ed/-ing adjectives.',
      completionTitle: 'Eco-Detective Badge Earned!',
      completionSubtitle:
          'You solved all 9 Unit 9A environmental challenges!',
      referenceBannerText:
          'Unit 9A Focus: deforestation • overfishing • overpopulation • air pollution • water pollution',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A — Picture a',
          promptImageAsset: 'assets/starter_images/u9a_1.jpg',
          question:
              'Rubbish and dirty waste are filling the river next to houses. Which environmental problem is this?',
          choices: [
            'water pollution',
            'air pollution',
            'deforestation',
            'overfishing',
          ],
          correctIndex: 0,
          explanation:
              'Picture a shows rubbish and waste dumped into the river: water pollution.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A — Picture b',
          promptImageAsset: 'assets/starter_images/u9a_1.jpg',
          question:
              'Crowded boats are using big nets and catching too many fish. Which problem is this?',
          choices: [
            'overpopulation',
            'overfishing',
            'air pollution',
            'deforestation',
          ],
          correctIndex: 1,
          explanation:
              'Picture b shows catching too many fish: overfishing.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A — Picture c',
          promptImageAsset: 'assets/starter_images/u9a_1.jpg',
          question:
              'Too many people are squeezed together in a small space. Which problem is this?',
          choices: [
            'water pollution',
            'deforestation',
            'overpopulation',
            'overfishing',
          ],
          correctIndex: 2,
          explanation:
              'Picture c shows too many people crowded together: overpopulation.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A — Picture d',
          promptImageAsset: 'assets/starter_images/u9a_1.jpg',
          question:
              'Trees in the forest have been cut down, leaving stumps behind. Which problem is this?',
          choices: [
            'deforestation',
            'air pollution',
            'water pollution',
            'overpopulation',
          ],
          correctIndex: 0,
          explanation:
              'Picture d shows cut-down trees: deforestation.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A — Picture e',
          promptImageAsset: 'assets/starter_images/u9a_1.jpg',
          question:
              'Factories and cars are releasing thick smoke into the sky. Which problem is this?',
          choices: [
            'overfishing',
            'water pollution',
            'air pollution',
            'deforestation',
          ],
          correctIndex: 2,
          explanation:
              'Picture e shows factory chimneys and car exhaust: air pollution.',
        ),
        QuizDetectiveItem(
          clueText: 'Environmental Vocabulary #1',
          question:
              'Trees produce _______, the clean gas in the air that humans and animals breathe.',
          choices: ['oxygen', 'rubbish', 'smoke', 'plastic'],
          correctIndex: 0,
          explanation:
              'Forests and trees produce oxygen, which we need to breathe.',
        ),
        QuizDetectiveItem(
          clueText: 'Environmental Vocabulary #2',
          question:
              'Factory smoke and car exhaust cause _______, making the air unhealthy to breathe.',
          choices: [
            'air pollution',
            'overfishing',
            'reforestation',
            'recycling',
          ],
          correctIndex: 0,
          explanation:
              'Harmful smoke and exhaust gases pollute the air (air pollution).',
        ),
        QuizDetectiveItem(
          clueText: 'Environmental Vocabulary #3',
          question:
              'Throwing plastic and waste into rivers causes _______ because rubbish does not disappear.',
          choices: [
            'water pollution',
            'overpopulation',
            'oxygen',
            'conservation',
          ],
          correctIndex: 0,
          explanation:
              'Rubbish dumped in rivers and seas stays there and causes water pollution.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A #1',
          question:
              'Complete the sentence: "This is _______ because trees produce the air we breathe - oxygen."',
          choices: ['frightening', 'worried', 'frustrated', 'exhausted'],
          correctIndex: 0,
          explanation:
              'Activity 4A #1 uses the -ing adjective "frightening" to describe how losing trees makes us feel.',
        ),
      ],
    ),
    'game_9a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 9A • -ed vs -ing Adjectives',
      instructions:
          'Build or fix brand-new sentences using -ed (how people feel) and -ing (what causes the feeling).',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered all 8 ed and -ing sentences for Unit 9A!',
      items: [
        SentenceBuilderItem(
          prompt: '1. Describe how plastic waste on a beach looks (-ing):',
          wordTiles: [
            'Plastic',
            'waste',
            'on',
            'the',
            'beach',
            'is',
            'really',
            'shocking.',
          ],
          answerSentence: 'Plastic waste on the beach is really shocking.',
          explanation: 'Use "shocking" (-ing) to describe the situation that causes shock.',
        ),
        SentenceBuilderItem(
          prompt: '2. Describe how local students felt about smoky air (-ed):',
          wordTiles: [
            'Local',
            'students',
            'felt',
            'disappointed',
            'by',
            'the',
            'smoky',
            'air.',
          ],
          answerSentence: 'Local students felt disappointed by the smoky air.',
          explanation: 'Use "disappointed" (-ed) to describe how the students felt.',
        ),
        SentenceBuilderItem(
          prompt: '3. Describe loud traffic noise near schools (-ing):',
          wordTiles: [
            'Loud',
            'traffic',
            'noise',
            'near',
            'schools',
            'is',
            'very',
            'annoying.',
          ],
          answerSentence: 'Loud traffic noise near schools is very annoying.',
          explanation: 'Use "annoying" (-ing) for the thing that annoys people.',
        ),
        SentenceBuilderItem(
          prompt: '4. Describe how green park trees make people feel (-ed):',
          wordTiles: [
            'Green',
            'trees',
            'in',
            'the',
            'park',
            'make',
            'people',
            'feel',
            'relaxed.',
          ],
          answerSentence: 'Green trees in the park make people feel relaxed.',
          explanation: 'After "make people feel", use an -ed adjective ("relaxed").',
        ),
        SentenceBuilderItem(
          prompt: '5. Describe a wildlife documentary (-ing):',
          wordTiles: [
            'The',
            'wildlife',
            'film',
            'was',
            'surprising',
            'and',
            'clear.',
          ],
          answerSentence: 'The wildlife film was surprising and clear.',
          explanation: 'Use "surprising" (-ing) to describe the film.',
        ),
        SentenceBuilderItem(
          prompt: '6. Choose the grammatically correct sentence:',
          choiceOptions: [
            'Many tourists were shocked by the polluted lake.',
            'Many tourists were shocking by the polluted lake.',
            'The polluted lake was shocked to many tourists.',
            'Many tourists felt shocking about the lake.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Many tourists were shocked by the polluted lake.',
          explanation: 'People (tourists) feel "shocked" (-ed) by a situation.',
        ),
        SentenceBuilderItem(
          prompt: '7. Fix the mistake: "The new sorting rules are very confused for visitors."',
          choiceOptions: [
            'The new sorting rules are very confusing for visitors.',
            'The new sorting rules feel very confused for visitors.',
            'The new sorting rules are very confuse for visitors.',
            'Visitors are very confusing by the new sorting rules.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The new sorting rules are very confusing for visitors.',
          explanation: 'Rules cause confusion, so they are "confusing" (-ing).',
        ),
        SentenceBuilderItem(
          prompt: '8. Choose the correct sentence about sea turtles:',
          choiceOptions: [
            'We felt excited to see sea turtles swimming safely.',
            'We felt exciting to see sea turtles swimming safely.',
            'Sea turtles made us feel exciting at the coast.',
            'Seeing sea turtles was very excite for the class.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'We felt excited to see sea turtles swimming safely.',
          explanation: '"We felt excited" (-ed) describes our feeling.',
        ),
      ],
    ),
    'game_9a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 9A • Nature & Pollution Words',
      instructions:
          'Unscramble 8 fresh words connected to nature, habitats, and pollution!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 8 environmental words for Unit 9A!',
      items: [
        WordScrambleItem(
          targetWord: 'wildlife',
          clue: 'Wild animals, birds, and fish living naturally in forests and oceans.',
          meaning: 'Wild animals in nature',
          imageAsset: 'assets/starter_images/u9a_1.jpg',
          iconName: 'globe',
          hint: '8 letters: w _ l _ l _ f e',
        ),
        WordScrambleItem(
          targetWord: 'plastic',
          clue: 'Light material used for bottles and bags that pollutes seas if not binned.',
          meaning: 'Synthetic material in bottles/bags',
          imageAsset: 'assets/starter_images/u9a_2.jpg',
          iconName: 'warning',
          hint: '7 letters: p _ a _ t _ c',
        ),
        WordScrambleItem(
          targetWord: 'factory',
          clue: 'Large building where machines make products and chimneys may release smoke.',
          meaning: 'Industrial plant',
          imageAsset: 'assets/starter_images/u9a_2.jpg',
          iconName: 'warning',
          hint: '7 letters: f _ c _ o _ y',
        ),
        WordScrambleItem(
          targetWord: 'habitat',
          clue: 'The natural home where a wild animal or plant normally lives.',
          meaning: 'Natural living environment',
          imageAsset: 'assets/starter_images/u9a_1.jpg',
          iconName: 'globe',
          hint: '7 letters: h _ b _ t _ t',
        ),
        WordScrambleItem(
          targetWord: 'litter',
          clue: 'Small pieces of paper, cans, or wrappers dropped carelessly on the ground.',
          meaning: 'Trash left in public places',
          imageAsset: 'assets/starter_images/u9a_2.jpg',
          iconName: 'block',
          hint: '6 letters: l _ t _ e r',
        ),
        WordScrambleItem(
          targetWord: 'exhaust',
          clue: 'Waste gas and fumes that come out of the back of cars and buses.',
          meaning: 'Engine waste gas',
          imageAsset: 'assets/starter_images/u9a_2.jpg',
          iconName: 'warning',
          hint: '7 letters: e _ h _ u _ t',
        ),
        WordScrambleItem(
          targetWord: 'protect',
          clue: 'To keep forests, rivers, and animals safe from harm or danger.',
          meaning: 'Keep safe from damage',
          imageAsset: 'assets/starter_images/unit9a_cover.jpg',
          iconName: 'shield',
          hint: '7 letters: p _ o _ e _ t',
        ),
        WordScrambleItem(
          targetWord: 'harmful',
          clue: 'Adjective meaning able to hurt people\'s health or damage nature.',
          meaning: 'Causing harm or damage',
          imageAsset: 'assets/starter_images/u9a_2.jpg',
          iconName: 'alert',
          hint: '7 letters: h _ r _ f _ l',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 9B SPECS (Games 1–4)
    // =========================================================================
    'game_9b_1': const SorterGameSpec(
      title: 'Positive vs Negative Adjectives Sorter',
      subtitle: 'Unit 9B • Activity 5 (Page 52)',
      instructions:
          'Sort the 10 adjectives from Unit 9B Activity 5 into Positive Adjectives or Negative Adjectives.',
      completionTitle: 'Adjective Classifier Pro!',
      completionSubtitle:
          'You sorted all 10 positive and negative adjectives from Activity 5!',
      categories: [
        SorterCategory(
          id: 'positive',
          label: 'Positive Adjectives',
          colorHex: '#16A34A',
          iconName: 'thumb_up',
        ),
        SorterCategory(
          id: 'negative',
          label: 'Negative Adjectives',
          colorHex: '#DC2626',
          iconName: 'thumb_down',
        ),
      ],
      items: [
        SorterItem(
          text: 'encouraging',
          spokenText: 'encouraging',
          hint: 'Seeing students plant trees on Earth Day is encouraging.',
          correctCategoryId: 'positive',
        ),
        SorterItem(
          text: 'entertained',
          spokenText: 'entertained',
          hint: 'Feeling like you have fun and really enjoy something.',
          correctCategoryId: 'positive',
        ),
        SorterItem(
          text: 'pleased',
          spokenText: 'pleased',
          hint: 'Feeling happy with how things work out.',
          correctCategoryId: 'positive',
        ),
        SorterItem(
          text: 'inspiring',
          spokenText: 'inspiring',
          hint: 'Environmentalists give inspiring speeches during Earth Hour.',
          correctCategoryId: 'positive',
        ),
        SorterItem(
          text: 'fascinated',
          spokenText: 'fascinated',
          hint: 'Feeling really interested about something.',
          correctCategoryId: 'positive',
        ),
        SorterItem(
          text: 'worried',
          spokenText: 'worried',
          hint: 'Feeling uneasy about environmental problems.',
          correctCategoryId: 'negative',
        ),
        SorterItem(
          text: 'depressing',
          spokenText: 'depressing',
          hint: 'Having more parking lots than parks is depressing.',
          correctCategoryId: 'negative',
        ),
        SorterItem(
          text: 'frightened',
          spokenText: 'frightened',
          hint: 'Feeling really scared.',
          correctCategoryId: 'negative',
        ),
        SorterItem(
          text: 'frustrated',
          spokenText: 'frustrated',
          hint: 'Feeling upset when few people reuse bottles and newspapers.',
          correctCategoryId: 'negative',
        ),
        SorterItem(
          text: 'embarrassing',
          spokenText: 'embarrassing',
          hint: 'Making you feel ashamed or shy.',
          correctCategoryId: 'negative',
        ),
      ],
    ),
    'game_9b_2': const QuizDetectiveGameSpec(
      title: 'Earth Day & Earth Hour Detective',
      subtitle: 'Unit 9B • Activities 1B, 2A, 2B & 4A (Pages 50–51)',
      instructions:
          'Read carefully about Earth Day, Earth Hour, and eco-friendly habits to choose the best answer!',
      completionTitle: 'Earth Champion!',
      completionSubtitle:
          'You answered all 9 Unit 9B reading & vocabulary questions!',
      referenceBannerText:
          'Earth Day: 22 April 1970 • Earth Hour: Australia 2007, last Saturday of March (60 minutes)',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A & 2B #1',
          question: 'When did people celebrate the first ever Earth Day?',
          choices: [
            '22 April 1970',
            '22 March 2007',
            '1 January 1990',
            '30 April 2010',
          ],
          correctIndex: 0,
          explanation:
              'Activity 2A: "The first ever Earth Day was on 22 April 1970."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A & 2B #2',
          question: 'What encouraging activity do students sometimes do on Earth Day?',
          choices: [
            'Plant trees',
            'Drive big cars',
            'Leave lights on all night',
            'Throw rubbish in rivers',
          ],
          correctIndex: 0,
          explanation:
              'Activity 2A: "It is also encouraging to see some students planting trees on this day."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A & 2B #3',
          question:
              'On Earth Day, instead of driving their cars to work, what might people use?',
          choices: ['Bikes', 'Airplanes', 'Speedboats', 'Motorbikes only'],
          correctIndex: 0,
          explanation:
              'Activity 2A: "For example, instead of driving their cars to work, they might use bikes instead."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A & 2B #4',
          question: 'Where did the Earth Hour movement start in 2007?',
          choices: ['Australia', 'Cambodia', 'Japan', 'Germany'],
          correctIndex: 0,
          explanation:
              'Activity 2A: "It started in Australia in 2007."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A & 2B #5',
          question: 'When does Earth Hour take place every year?',
          choices: [
            'On the last Saturday of March',
            'On 22 April',
            'On the first Monday of June',
            'Every Sunday morning',
          ],
          correctIndex: 0,
          explanation:
              'Activity 2A: "Earth Hour is on the last Saturday of March."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A & 2B #6',
          question: 'What do people do during Earth Hour for 60 minutes?',
          choices: [
            'Switch off their lights and close businesses',
            'Turn on all computers and TVs',
            'Wash their cars twice',
            'Cut down trees in parks',
          ],
          correctIndex: 0,
          explanation:
              'Activity 2A: "...switch off their lights and close their businesses for one hour."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A & 2B #7',
          question:
              'How much energy is saved just by switching off lights for one hour?',
          choices: ['A lot!', 'None at all', 'Only a tiny drop', 'Too little to measure'],
          correctIndex: 0,
          explanation:
              'Activity 2A: "People are often amazed just how much energy is saved... a lot!"',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1B Score Box',
          question:
              'In Activity 1B, what does a score between 25 and 30 points mean?',
          choices: [
            'You are eco-friendly! Good job on taking care of the environment!',
            'Oops! You need to think more about the environment.',
            'You are not ready yet.',
            'You should buy more plastic bags.',
          ],
          correctIndex: 0,
          explanation:
              'Green box (Page 50): "Between 25–30 – You are eco-friendly! Good job on taking care of the environment!"',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A #3',
          question: 'Which adjective means "You feel this when you are surprised"?',
          choices: ['amazed', 'pleased', 'entertained', 'encouraged'],
          correctIndex: 0,
          explanation: 'Activity 4A #3: "amazed" (surprised).',
        ),
      ],
    ),
    'game_9b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 9B • Positive & Negative -ed/-ing Opinions',
      instructions:
          'Arrange the tiles or fix the sentence to share opinions about eco-friendly projects.',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered all 8 opinion sentences for Unit 9B!',
      items: [
        SentenceBuilderItem(
          prompt: '1. Share a positive opinion about a school vegetable garden (-ing):',
          wordTiles: [
            'Growing',
            'fresh',
            'vegetables',
            'at',
            'school',
            'is',
            'very',
            'rewarding.',
          ],
          answerSentence: 'Growing fresh vegetables at school is very rewarding.',
          explanation: 'Use "rewarding" (-ing) to describe an activity that brings good results.',
        ),
        SentenceBuilderItem(
          prompt: '2. Describe how neighbours felt after cleaning the canal (-ed):',
          wordTiles: [
            'Our',
            'neighbours',
            'felt',
            'thrilled',
            'about',
            'the',
            'clean',
            'canal.',
          ],
          answerSentence: 'Our neighbours felt thrilled about the clean canal.',
          explanation: 'Use "thrilled" (-ed) to describe how people felt.',
        ),
        SentenceBuilderItem(
          prompt: '3. Describe fixing old bicycles instead of buying new ones (-ing):',
          wordTiles: [
            'Fixing',
            'broken',
            'bicycles',
            'saves',
            'money',
            'and',
            'is',
            'satisfying.',
          ],
          answerSentence: 'Fixing broken bicycles saves money and is satisfying.',
          explanation: 'Use "satisfying" (-ing) to describe the activity.',
        ),
        SentenceBuilderItem(
          prompt: '4. Share a negative opinion about wasting drinking water (-ing):',
          wordTiles: [
            'Wasting',
            'clean',
            'drinking',
            'water',
            'is',
            'really',
            'concerning.',
          ],
          answerSentence: 'Wasting clean drinking water is really concerning.',
          explanation: 'Use "concerning" (-ing) when a problem causes concern.',
        ),
        SentenceBuilderItem(
          prompt: '5. Describe how students felt after the solar energy talk (-ed):',
          wordTiles: [
            'Students',
            'felt',
            'motivated',
            'after',
            'the',
            'solar',
            'energy',
            'talk.',
          ],
          answerSentence: 'Students felt motivated after the solar energy talk.',
          explanation: 'Use "motivated" (-ed) for how the students felt.',
        ),
        SentenceBuilderItem(
          prompt: '6. Choose the correct positive opinion sentence:',
          choiceOptions: [
            'Villagers were delighted when the town built safe bike lanes.',
            'Villagers were delighting when the town built safe bike lanes.',
            'The new bike lanes were delighted for the whole town.',
            'Villagers felt delighting about the new bike lanes.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Villagers were delighted when the town built safe bike lanes.',
          explanation: 'People feel "delighted" (-ed).',
        ),
        SentenceBuilderItem(
          prompt: '7. Fix the mistake: "The children\'s song about saving forests was very touched."',
          choiceOptions: [
            'The children\'s song about saving forests was very touching.',
            'The children\'s song about saving forests felt very touched.',
            'The children\'s song about saving forests was very touch.',
            'The audience was very touching by the children\'s song.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The children\'s song about saving forests was very touching.',
          explanation: 'The song caused the emotion, so it was "touching" (-ing).',
        ),
        SentenceBuilderItem(
          prompt: '8. Choose the correct negative -ed sentence:',
          choiceOptions: [
            'Shoppers were annoyed when the store ran out of cloth bags.',
            'Shoppers were annoying when the store ran out of cloth bags.',
            'Running out of cloth bags was very annoyed.',
            'Shoppers felt annoy about the plastic wrappers.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Shoppers were annoyed when the store ran out of cloth bags.',
          explanation: 'Shoppers (people) felt "annoyed" (-ed).',
        ),
      ],
    ),
    'game_9b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 9B • Green Habits & Energy',
      instructions:
          'Unscramble 8 fresh words about saving resources, clean energy, and green living!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 8 eco-living words for Unit 9B!',
      items: [
        WordScrambleItem(
          targetWord: 'solar',
          clue: 'Clean energy that comes directly from the sun\'s light and heat.',
          meaning: 'Powered by sunlight',
          imageAsset: 'assets/starter_images/u9b_2.jpg',
          iconName: 'bolt',
          hint: '5 letters: s _ l _ r',
        ),
        WordScrambleItem(
          targetWord: 'compost',
          clue: 'Natural plant food made from dead leaves and vegetable peelings.',
          meaning: 'Natural soil fertilizer',
          imageAsset: 'assets/starter_images/u9b_1.jpg',
          iconName: 'globe',
          hint: '7 letters: c _ m _ o _ t',
        ),
        WordScrambleItem(
          targetWord: 'reduce',
          clue: 'To make the amount of waste, water, or power you use smaller.',
          meaning: 'Use less of something',
          imageAsset: 'assets/starter_images/u9b_1.jpg',
          iconName: 'check',
          hint: '6 letters: r _ d _ c e',
        ),
        WordScrambleItem(
          targetWord: 'repair',
          clue: 'To fix broken clothes, bikes, or tools instead of throwing them out.',
          meaning: 'Fix something broken',
          imageAsset: 'assets/starter_images/u9b_1.jpg',
          iconName: 'check',
          hint: '6 letters: r _ p _ i r',
        ),
        WordScrambleItem(
          targetWord: 'donate',
          clue: 'To give old books or clothes to people who can still use them.',
          meaning: 'Give to help others',
          imageAsset: 'assets/starter_images/u9b_2.jpg',
          iconName: 'handshake',
          hint: '6 letters: d _ n _ t e',
        ),
        WordScrambleItem(
          targetWord: 'nature',
          clue: 'All the plants, animals, rivers, and mountains not made by humans.',
          meaning: 'The natural world',
          imageAsset: 'assets/starter_images/unit9b_cover.jpg',
          iconName: 'globe',
          hint: '6 letters: n _ t _ r e',
        ),
        WordScrambleItem(
          targetWord: 'garden',
          clue: 'Piece of land by a house or school where flowers and vegetables grow.',
          meaning: 'Place for growing plants',
          imageAsset: 'assets/starter_images/u9b_1.jpg',
          iconName: 'star',
          hint: '6 letters: g _ r _ e n',
        ),
        WordScrambleItem(
          targetWord: 'conserve',
          clue: 'To use water, fuel, or forests carefully so they last a long time.',
          meaning: 'Save and protect resources',
          imageAsset: 'assets/starter_images/u9b_2.jpg',
          iconName: 'shield',
          hint: '8 letters: c _ n _ e _ v e',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 10A SPECS (Games 1–4)
    // =========================================================================
    'game_10a_1': const SorterGameSpec(
      title: 'Direct Speech vs Reported Speech Sorter',
      subtitle: 'Unit 10A • Activities 3 & 4 (Page 54)',
      instructions:
          'Decide whether each sentence is Direct Speech (D) or Reported Speech (R)!',
      completionTitle: 'Speech Sorter Champion!',
      completionSubtitle:
          'You classified all 10 Direct and Reported Speech sentences!',
      categories: [
        SorterCategory(
          id: 'direct',
          label: 'Direct Speech (D)',
          colorHex: '#0284C7',
          iconName: 'volume',
        ),
        SorterCategory(
          id: 'reported',
          label: 'Reported Speech (R)',
          colorHex: '#7C3AED',
          iconName: 'history',
        ),
      ],
      items: [
        SorterItem(
          text: 'There is a heavy rain in Mondulkiri this week.',
          spokenText: 'There is a heavy rain in Mondulkiri this week.',
          hint: 'Activity 4 Example: Present simple direct statement (D).',
          correctCategoryId: 'direct',
        ),
        SorterItem(
          text: 'Bora said there was a heavy rain this week.',
          spokenText: 'Bora said there was a heavy rain this week.',
          hint: 'Activity 4 #1: "Bora said there was..." reports what Bora said (R).',
          correctCategoryId: 'reported',
        ),
        SorterItem(
          text: 'Thida told me that a tornado hit her city.',
          spokenText: 'Thida told me that a tornado hit her city.',
          hint: 'Activity 4 #2: "Thida told me that..." is reported speech (R).',
          correctCategoryId: 'reported',
        ),
        SorterItem(
          text: 'The tornado is damaging many houses.',
          spokenText: 'The tornado is damaging many houses.',
          hint: 'Activity 4 #3: Present continuous direct statement (D).',
          correctCategoryId: 'direct',
        ),
        SorterItem(
          text: 'My friend said that her grandmother\'s town was having a bad flood.',
          spokenText:
              'My friend said that her grandmother\'s town was having a bad flood.',
          hint: 'Activity 4 #4: "My friend said that... was having" (R).',
          correctCategoryId: 'reported',
        ),
        SorterItem(
          text: 'The whole province is suffering from floods.',
          spokenText: 'The whole province is suffering from floods.',
          hint: 'Activity 4 #5: Present continuous direct statement (D).',
          correctCategoryId: 'direct',
        ),
        SorterItem(
          text: 'The trees are dying because of the drought.',
          spokenText: 'The trees are dying because of the drought.',
          hint: 'Activity 4 #6: Present continuous direct statement (D).',
          correctCategoryId: 'direct',
        ),
        SorterItem(
          text: 'The teacher said that some forest fires were natural disasters.',
          spokenText:
              'The teacher said that some forest fires were natural disasters.',
          hint: 'Activity 4 #7: "The teacher said that... were" (R).',
          correctCategoryId: 'reported',
        ),
        SorterItem(
          text: 'You look worried mum.',
          spokenText: 'You look worried mum.',
          hint: 'Activity 3 Table: Channy\'s exact direct words (D).',
          correctCategoryId: 'direct',
        ),
        SorterItem(
          text: 'People at the market said that there was a drought in Battambang.',
          spokenText:
              'People at the market said that there was a drought in Battambang.',
          hint: 'Activity 3 Speech Bubble: Reporting what market people said (R).',
          correctCategoryId: 'reported',
        ),
      ],
    ),
    'game_10a_2': const QuizDetectiveGameSpec(
      title: 'Natural Disasters & Tense Shift Detective',
      subtitle: 'Unit 10A • Activities 1, 3 & 5 (Pages 53–55)',
      instructions:
          'Match the 6 natural disasters from Activity 1 and apply the reported speech tense-shift rule!',
      completionTitle: 'Disaster Expert!',
      completionSubtitle:
          'You aced all 9 Unit 10A disaster and reported speech questions!',
      referenceBannerText:
          'Reported Speech Rule: Change one tense backward (is -> was, are -> were, can -> could, present -> past).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1 — Example Picture',
          question:
              'Deep water covers a city street while cars try to drive through. What disaster is this?',
          choices: ['flood', 'drought', 'tornado', 'earthquake'],
          correctIndex: 0,
          explanation: 'Activity 1 Example: flood.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1 — Picture 1',
          question:
              'The soil is completely dry and cracked because there has been no rain. What disaster is this?',
          choices: ['tsunami', 'drought', 'forest fire', 'flood'],
          correctIndex: 1,
          explanation: 'Activity 1 #1: drought.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1 — Picture 2',
          question:
              'Bright flames are burning tall trees in the woods. What disaster is this?',
          choices: ['forest fire', 'earthquake', 'tornado', 'drought'],
          correctIndex: 0,
          explanation: 'Activity 1 #2: forest fire.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1 — Picture 3',
          question:
              'A paved road has split apart and collapsed from shaking ground. What disaster is this?',
          choices: ['tornado', 'flood', 'earthquake', 'tsunami'],
          correctIndex: 2,
          explanation: 'Activity 1 #3: earthquake.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1 — Picture 4',
          question:
              'A giant spinning cloud funnel reaches down from dark storm clouds. What disaster is this?',
          choices: ['tsunami', 'drought', 'forest fire', 'tornado'],
          correctIndex: 3,
          explanation: 'Activity 1 #4: tornado.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1 — Picture 5',
          question:
              'A huge ocean wave towers above coastal apartment buildings. What disaster is this?',
          choices: ['tsunami', 'earthquake', 'flood', 'tornado'],
          correctIndex: 0,
          explanation: 'Activity 1 #5: tsunami.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B & Activity 3 (Pages 53–54)',
          question:
              'According to Activity 3, what did people at the market say was happening in Battambang?',
          choices: [
            'There was a drought in Battambang.',
            'There was a tsunami in Battambang.',
            'There was a tornado in Battambang.',
            'There was an earthquake in Battambang.',
          ],
          correctIndex: 0,
          explanation:
              'Page 54 speech bubble: "People at the market said that there was a drought in Battambang." (So Activity 2B #1 "flood" is False.)',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 Look Box (Page 54)',
          question:
              'When you want to use reported speech, how do you change the verb tense from direct speech?',
          choices: [
            'Change one tense backward',
            'Change to future tense',
            'Always keep present continuous',
            'Remove every verb',
          ],
          correctIndex: 0,
          explanation:
              'Look Box (Page 54): "When you want to use reported speech, you change one tense backward from the direct speech."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 #6 (Page 55)',
          question:
              'Change into reported speech: "People cannot farm because of the drought."',
          choices: [
            'He said that people could not farm because of the drought.',
            'He said that people cannot farm because of the drought.',
            'He said that people are not farming because of the drought.',
            'He said that people will not farm because of the drought.',
          ],
          correctIndex: 0,
          explanation:
              'In reported speech, "cannot" changes one tense backward to "could not".',
        ),
      ],
    ),
    'game_10a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 10A • Reported Speech Tense Shifts',
      instructions:
          'Put the word tiles in order or fix the sentence to report fresh weather and disaster statements.',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered all 8 reported speech transformations for Unit 10A!',
      items: [
        SentenceBuilderItem(
          prompt: '1. Report: Farmer: "The river is rising quickly."',
          wordTiles: [
            'The',
            'farmer',
            'said',
            'that',
            'the',
            'river',
            'was',
            'rising',
            'quickly.',
          ],
          answerSentence: 'The farmer said that the river was rising quickly.',
          explanation: 'Present continuous "is rising" shifts back to "was rising".',
        ),
        SentenceBuilderItem(
          prompt: '2. Report: Cousin: "Dark storm clouds are forming."',
          wordTiles: [
            'My',
            'cousin',
            'told',
            'me',
            'that',
            'dark',
            'clouds',
            'were',
            'forming.',
          ],
          answerSentence: 'My cousin told me that dark clouds were forming.',
          explanation: 'Present continuous "are forming" shifts back to "were forming".',
        ),
        SentenceBuilderItem(
          prompt: '3. Report: Radio host: "Heavy storms can hit the coast."',
          wordTiles: [
            'The',
            'host',
            'said',
            'that',
            'heavy',
            'storms',
            'could',
            'hit',
            'the',
            'coast.',
          ],
          answerSentence: 'The host said that heavy storms could hit the coast.',
          explanation: 'Modal "can" shifts one tense backward to "could".',
        ),
        SentenceBuilderItem(
          prompt: '4. Report: Villagers: "We need clean drinking water."',
          wordTiles: [
            'Villagers',
            'said',
            'that',
            'they',
            'needed',
            'clean',
            'drinking',
            'water.',
          ],
          answerSentence: 'Villagers said that they needed clean drinking water.',
          explanation: '"We need" shifts to "they needed".',
        ),
        SentenceBuilderItem(
          prompt: '5. Report: Teacher: "Students have to stay inside."',
          wordTiles: [
            'The',
            'teacher',
            'said',
            'that',
            'students',
            'had',
            'to',
            'stay',
            'inside.',
          ],
          answerSentence: 'The teacher said that students had to stay inside.',
          explanation: '"have to" shifts one tense backward to "had to".',
        ),
        SentenceBuilderItem(
          prompt: '6. Choose the correct reported speech for: "We are waiting for the rain to stop," the drivers said.',
          choiceOptions: [
            'The drivers said that they were waiting for the rain to stop.',
            'The drivers said that they are waiting for the rain to stop.',
            'The drivers said that we were waiting for the rain to stop.',
            'The drivers said that they was waiting for the rain to stop.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The drivers said that they were waiting for the rain to stop.',
          explanation: '"We are waiting" shifts to "they were waiting".',
        ),
        SentenceBuilderItem(
          prompt: '7. Fix the mistake: "Nadia said that she can hear loud thunder outside."',
          choiceOptions: [
            'Nadia said that she could hear loud thunder outside.',
            'Nadia said that she cans hear loud thunder outside.',
            'Nadia said that she could heard loud thunder outside.',
            'Nadia said that I could hear loud thunder outside.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Nadia said that she could hear loud thunder outside.',
          explanation: 'In reported speech after "said", "can" shifts to "could" + base verb.',
        ),
        SentenceBuilderItem(
          prompt: '8. Choose the correct reported speech for: "My garden soil is very dry," my aunt said.',
          choiceOptions: [
            'My aunt said that her garden soil was very dry.',
            'My aunt said that my garden soil is very dry.',
            'My aunt said that her garden soil were very dry.',
            'My aunt said that her garden soil will be very dry.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'My aunt said that her garden soil was very dry.',
          explanation: '"My ... is" shifts to "her ... was".',
        ),
      ],
    ),
    'game_10a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 10A • Severe Weather & Warnings',
      instructions:
          'Unscramble 8 fresh words for storms, warnings, and disaster rescue!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 8 weather and disaster words for Unit 10A!',
      items: [
        WordScrambleItem(
          targetWord: 'storm',
          clue: 'Severe weather with strong wind, dark clouds, and heavy rain.',
          meaning: 'Violent weather with wind and rain',
          imageAsset: 'assets/starter_images/u10a_2.jpg',
          iconName: 'bolt',
          hint: '5 letters: s _ o _ m',
        ),
        WordScrambleItem(
          targetWord: 'lightning',
          clue: 'Bright flash of electricity in the sky during a heavy storm.',
          meaning: 'Electric flash in the sky',
          imageAsset: 'assets/starter_images/u10a_2.jpg',
          iconName: 'bolt',
          hint: '9 letters: l _ g _ t _ i _ g',
        ),
        WordScrambleItem(
          targetWord: 'forecast',
          clue: 'Radio or TV report telling what the weather will be like tomorrow.',
          meaning: 'Weather prediction report',
          imageAsset: 'assets/starter_images/u10a_2.jpg',
          iconName: 'globe',
          hint: '8 letters: f _ r _ c _ s t',
        ),
        WordScrambleItem(
          targetWord: 'damage',
          clue: 'Physical harm caused to roofs, bridges, or crops by a disaster.',
          meaning: 'Harm or destruction',
          imageAsset: 'assets/starter_images/u10a_1.jpg',
          iconName: 'warning',
          hint: '6 letters: d _ m _ g e',
        ),
        WordScrambleItem(
          targetWord: 'warning',
          clue: 'Early alert message telling residents that danger is coming.',
          meaning: 'Advance notice of danger',
          imageAsset: 'assets/starter_images/unit10a_cover.jpg',
          iconName: 'alert',
          hint: '7 letters: w _ r _ i _ g',
        ),
        WordScrambleItem(
          targetWord: 'rescue',
          clue: 'To save people or animals from a dangerous flood or fire.',
          meaning: 'Save from danger',
          imageAsset: 'assets/starter_images/u10a_2.jpg',
          iconName: 'shield',
          hint: '6 letters: r _ s _ u e',
        ),
        WordScrambleItem(
          targetWord: 'coast',
          clue: 'The land and towns right next to the sea or ocean.',
          meaning: 'Seashore land',
          imageAsset: 'assets/starter_images/unit10a_cover.jpg',
          iconName: 'map',
          hint: '5 letters: c _ a _ t',
        ),
        WordScrambleItem(
          targetWord: 'crack',
          clue: 'Narrow split in dry earth or in a wall after an earthquake.',
          meaning: 'Thin break or split',
          imageAsset: 'assets/starter_images/u10a_1.jpg',
          iconName: 'warning',
          hint: '5 letters: c _ a _ k',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 10B SPECS (Games 1–4)
    // =========================================================================
    'game_10b_1': const SorterGameSpec(
      title: 'Newspaper Headlines & Disasters Sorter',
      subtitle: 'Unit 10B • Activities 1 & 2A (Page 56)',
      instructions:
          'Sort each Activity 1 newspaper headline and news detail into the matching natural disaster column!',
      completionTitle: 'News Editor Badge Earned!',
      completionSubtitle:
          'You matched all 10 headlines and news clues to the right disasters!',
      categories: [
        SorterCategory(
          id: 'flood',
          label: 'Flood',
          colorHex: '#0284C7',
          iconName: 'globe',
        ),
        SorterCategory(
          id: 'drought',
          label: 'Drought',
          colorHex: '#D97706',
          iconName: 'warning',
        ),
        SorterCategory(
          id: 'tornado',
          label: 'Tornado',
          colorHex: '#7C3AED',
          iconName: 'bolt',
        ),
        SorterCategory(
          id: 'fire_tsunami',
          label: 'Fire & Tsunami',
          colorHex: '#DC2626',
          iconName: 'alert',
        ),
      ],
      items: [
        SorterItem(
          text: 'Headline: "Rain Continues for Many Days"',
          spokenText: 'Rain Continues for Many Days',
          hint: 'Continuous heavy rain causes flooding.',
          correctCategoryId: 'flood',
        ),
        SorterItem(
          text: 'Headline: "Flood in Kompongchhnang Continues"',
          spokenText: 'Flood in Kompongchhnang Continues',
          hint: 'Article 2 headline on page 56.',
          correctCategoryId: 'flood',
        ),
        SorterItem(
          text: 'Mrs. Nareoun: "Our rice fields are gone and water is everywhere."',
          spokenText:
              'I feel very sad because our rice fields are gone and there is water everywhere.',
          hint: 'From Article 2 about the Kompongchhnang flood.',
          correctCategoryId: 'flood',
        ),
        SorterItem(
          text: 'Clean drinking water and food delivered by car and boat.',
          spokenText:
              'Clean drinking water, food, and clothes were delivered by car and boat.',
          hint: 'How helpers aided flood victims in Article 2.',
          correctCategoryId: 'flood',
        ),
        SorterItem(
          text: 'Headline: "No Rain for 5 Months"',
          spokenText: 'No Rain for 5 Months',
          hint: 'Five months without rain is a severe drought.',
          correctCategoryId: 'drought',
        ),
        SorterItem(
          text: 'Activity 3A: "My fruit trees are dying because there is no rain."',
          spokenText: 'My fruit trees are dying because there is no rain.',
          hint: 'No rain = drought.',
          correctCategoryId: 'drought',
        ),
        SorterItem(
          text: 'Headline: "First Tornado in 25 Years"',
          spokenText: 'First Tornado in 25 Years',
          hint: 'Article 1 headline on page 56.',
          correctCategoryId: 'tornado',
        ),
        SorterItem(
          text: 'Hit northern part of the city; people hid in safe places fast.',
          spokenText:
              'Yesterday a tornado hit the northern part of our city.',
          hint: 'From Article 1 on page 56.',
          correctCategoryId: 'tornado',
        ),
        SorterItem(
          text: 'Headline: "Fire Destroys 100 Houses"',
          spokenText: 'Fire Destroys 100 Houses',
          hint: 'Fire disaster headline from Activity 1.',
          correctCategoryId: 'fire_tsunami',
        ),
        SorterItem(
          text: 'Headline: "Giant waves kill hundreds of people"',
          spokenText: 'Giant waves kill hundreds of people',
          hint: 'Giant ocean waves = tsunami.',
          correctCategoryId: 'fire_tsunami',
        ),
      ],
    ),
    'game_10b_2': const QuizDetectiveGameSpec(
      title: 'Breaking News & Verb Tense Detective',
      subtitle: 'Unit 10B • Activities 2A, 2B & 5 (Pages 56–58)',
      instructions:
          'Check details from the Tornado and Kompongchhnang Flood articles and choose the right verb forms!',
      completionTitle: 'Top News Reporter!',
      completionSubtitle:
          'You solved all 9 Unit 10B newsroom and grammar questions!',
      referenceBannerText:
          'Article 1: Mr. Roth (police officer) • Article 2: Ms. Linda (reporter) & Mrs. Nareoun',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2B Example (Page 57)',
          question: 'Which part of the city did the tornado hit?',
          choices: [
            'The northern part',
            'The southern part',
            'The eastern beach',
            'The central market',
          ],
          correctIndex: 0,
          explanation:
              'Article 1: "Yesterday a tornado hit the northern part of our city."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #1 (Page 57)',
          question: 'What did people try to do when the tornado hit?',
          choices: [
            'Hide in safe places as fast as they could',
            'Drive boats down the street',
            'Plant fruit trees outside',
            'Go swimming in the river',
          ],
          correctIndex: 0,
          explanation:
              'Article 1: "They tried to hide in safe places as fast as they could."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #2 (Page 57)',
          question: 'According to police officer Mr. Roth, were any people missing?',
          choices: [
            'Yes, some people were still missing, though nobody was hurt.',
            'No, everyone was found immediately.',
            'Yes, hundreds of people were hurt.',
            'No tornado happened at all.',
          ],
          correctIndex: 0,
          explanation:
              'Article 1: "Mr. Roth said that some people were still missing... but luckily nobody was hurt."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #4 (Page 57)',
          question: 'How long had the flooding in Kompongchhnang continued?',
          choices: [
            'For over 5 days',
            'For only 2 hours',
            'For 25 years',
            'For 5 months',
          ],
          correctIndex: 0,
          explanation:
              'Article 2: "For over 5 days, the flooding in Kompongchhnang hasn\'t stopped."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #5 (Page 57)',
          question: 'How did people help the victims of the flood in Kompongchhnang?',
          choices: [
            'Delivering clean drinking water, food, and clothes by car and boat',
            'Sending only newspapers',
            'Building new factories',
            'Turning off street lights for an hour',
          ],
          correctIndex: 0,
          explanation:
              'Article 2: "...delivering clean drinking water, food, and clean clothes by both car and boat."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #6 (Page 57)',
          question: 'What is the name of the news reporter in Article 2?',
          choices: ['Ms. Linda', 'Mrs. Nareoun', 'Mr. Roth', 'Channy'],
          correctIndex: 0,
          explanation:
              'Article 2: "The news reporter, Ms. Linda, said that the biggest issue was..."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #7 (Page 57)',
          question: 'Why did Mrs. Nareoun feel sad?',
          choices: [
            'Their rice fields were gone, water was everywhere, and they were living in shelters.',
            'She missed her bus to school.',
            'A forest fire burned her boat.',
            'It had not rained for five months.',
          ],
          correctIndex: 0,
          explanation:
              'Mrs. Nareoun: "I feel very sad because our rice fields are gone and there is water everywhere."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 #1 (Page 58)',
          question:
              'Choose the correct verb: "The reporter said that the flood was so bad that many people _______ leaving."',
          choices: ['were', 'are', 'is', 'will'],
          correctIndex: 0,
          explanation:
              'Reported speech shifts present continuous "are leaving" to past continuous "were leaving".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 #4 (Page 58)',
          question:
              'Choose the correct verb in direct quotes: \'My uncle called my mother and said "My trees _______ dying and the water isn\'t going down."\'',
          choices: ['are', 'were', 'was', 'had'],
          correctIndex: 0,
          explanation:
              'Inside quotation marks ("..."), it is direct speech, matching "isn\'t going down": "are dying".',
        ),
      ],
    ),
    'game_10b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 10B • Newsroom & Witness Reporting',
      instructions:
          'Put the word tiles in order or fix the sentence to report what witnesses and relief workers said.',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You built all 8 witness reports in reported speech for Unit 10B!',
      items: [
        SentenceBuilderItem(
          prompt: '1. Report: Pilot: "The storm is moving towards the east."',
          wordTiles: [
            'The',
            'pilot',
            'said',
            'that',
            'the',
            'storm',
            'was',
            'moving',
            'east.',
          ],
          answerSentence: 'The pilot said that the storm was moving east.',
          explanation: '"is moving" shifts back to "was moving".',
        ),
        SentenceBuilderItem(
          prompt: '2. Report: Nurse: "All the patients are resting safely."',
          wordTiles: [
            'The',
            'nurse',
            'said',
            'that',
            'all',
            'the',
            'patients',
            'were',
            'resting.',
          ],
          answerSentence: 'The nurse said that all the patients were resting.',
          explanation: '"are resting" shifts back to "were resting".',
        ),
        SentenceBuilderItem(
          prompt: '3. Report: Volunteers: "We bring warm meals every evening."',
          wordTiles: [
            'Volunteers',
            'said',
            'that',
            'they',
            'brought',
            'warm',
            'meals',
            'every',
            'evening.',
          ],
          answerSentence:
              'Volunteers said that they brought warm meals every evening.',
          explanation: 'Present simple "bring" shifts to past simple "brought".',
        ),
        SentenceBuilderItem(
          prompt: '4. Report: Guard: "Drivers do not know how deep the water is."',
          wordTiles: [
            'The',
            'guard',
            'said',
            'drivers',
            'did',
            'not',
            'know',
            'the',
            'depth.',
          ],
          answerSentence: 'The guard said drivers did not know the depth.',
          explanation: '"do not know" shifts back to "did not know".',
        ),
        SentenceBuilderItem(
          prompt: '5. Report: Shopkeeper: "The shaking ground broke two glass doors."',
          wordTiles: [
            'The',
            'shopkeeper',
            'said',
            'the',
            'shaking',
            'ground',
            'broke',
            'two',
            'doors.',
          ],
          answerSentence:
              'The shopkeeper said the shaking ground broke two doors.',
          explanation: 'Reported statement describing past earthquake damage.',
        ),
        SentenceBuilderItem(
          prompt: '6. Choose the correct reported speech for: Mayor: "Our town doesn\'t have enough tents."',
          choiceOptions: [
            'The mayor said that their town didn\'t have enough tents.',
            'The mayor said that our town doesn\'t have enough tents.',
            'The mayor said that their town don\'t have enough tents.',
            'The mayor said that their town didn\'t had enough tents.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The mayor said that their town didn\'t have enough tents.',
          explanation: '"Our ... doesn\'t have" shifts to "their ... didn\'t have".',
        ),
        SentenceBuilderItem(
          prompt: '7. Fix the mistake: "The captain told us that his rescue boat is ready."',
          choiceOptions: [
            'The captain told us that his rescue boat was ready.',
            'The captain told us that his rescue boat were ready.',
            'The captain said us that his rescue boat was ready.',
            'The captain told us that my rescue boat is ready.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The captain told us that his rescue boat was ready.',
          explanation: 'After "told us that", present "is" shifts back to "was".',
        ),
        SentenceBuilderItem(
          prompt: '8. Choose the sentence that uses direct speech punctuation and tense accurately:',
          choiceOptions: [
            'The doctor called and said, "The clinic needs more clean bandages now."',
            'The doctor called and said, "The clinic needed more clean bandages yesterday."',
            'The doctor called and said that "the clinic needing bandages."',
            'The doctor told that "the clinic needs more bandages."',
          ],
          correctChoiceIndex: 0,
          answerSentence:
              'The doctor called and said, "The clinic needs more clean bandages now."',
          explanation: 'Inside quotation marks with "now", present simple "needs" is used.',
        ),
      ],
    ),
    'game_10b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 10B • Newsroom & Emergency Aid',
      instructions:
          'Unscramble 8 fresh words about news reporting, witnesses, and relief supplies!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 8 newsroom and relief words for Unit 10B!',
      items: [
        WordScrambleItem(
          targetWord: 'blanket',
          clue: 'Warm cloth cover given to families sleeping in a storm shelter.',
          meaning: 'Warm bed covering',
          imageAsset: 'assets/starter_images/u10b_2.jpg',
          iconName: 'shield',
          hint: '7 letters: b _ a _ k _ t',
        ),
        WordScrambleItem(
          targetWord: 'witness',
          clue: 'Person who saw a disaster happen with their own eyes and tells reporters.',
          meaning: 'Observer of an event',
          imageAsset: 'assets/starter_images/u10b_1.jpg',
          iconName: 'person',
          hint: '7 letters: w _ t _ e _ s',
        ),
        WordScrambleItem(
          targetWord: 'journalist',
          clue: 'Person whose job is writing articles for newspapers or TV news.',
          meaning: 'News writer / reporter',
          imageAsset: 'assets/starter_images/u10b_1.jpg',
          iconName: 'book',
          hint: '10 letters: j _ u _ n _ l _ s t',
        ),
        WordScrambleItem(
          targetWord: 'emergency',
          clue: 'Sudden serious situation requiring immediate help from police or medics.',
          meaning: 'Urgent crisis',
          imageAsset: 'assets/starter_images/unit10b_cover.jpg',
          iconName: 'alert',
          hint: '9 letters: e _ e _ g _ n _ y',
        ),
        WordScrambleItem(
          targetWord: 'volunteer',
          clue: 'Helper who delivers food and water to flood victims without asking for pay.',
          meaning: 'Unpaid community helper',
          imageAsset: 'assets/starter_images/u10b_2.jpg',
          iconName: 'people',
          hint: '9 letters: v _ l _ n _ e _ r',
        ),
        WordScrambleItem(
          targetWord: 'supplies',
          clue: 'Essential items like food, clean water, and medicine brought to a village.',
          meaning: 'Needed provisions',
          imageAsset: 'assets/starter_images/u10b_2.jpg',
          iconName: 'check',
          hint: '8 letters: s _ p _ l _ e s',
        ),
        WordScrambleItem(
          targetWord: 'evacuate',
          clue: 'To move people away from a flooded or burning town to a safe place.',
          meaning: 'Leave a dangerous area',
          imageAsset: 'assets/starter_images/u10b_1.jpg',
          iconName: 'warning',
          hint: '8 letters: e _ a _ u _ t e',
        ),
        WordScrambleItem(
          targetWord: 'survivor',
          clue: 'Person who stays alive through a dangerous earthquake, flood, or storm.',
          meaning: 'Person who survives a disaster',
          imageAsset: 'assets/starter_images/unit10b_cover.jpg',
          iconName: 'person',
          hint: '8 letters: s _ r _ i _ o r',
        ),
      ],
    ),
  },
  readAlongPassages: [
    // =========================================================================
    // UNIT 9A READ-ALONG PASSAGES (2)
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_9a_problems',
      unitId: '9A',
      title: 'Unit 9A Reading 1: Our Interconnected Environment (Page 47)',
      characterName: 'Environmental Facts',
      passageText:
          'Each of our environmental problems is interconnected. '
          'The largest rainforest in the world is the Amazon, and trees produce the air we breathe, oxygen. '
          'Deforestation destroys those forests, while air pollution from factories and cars makes our air unsafe. '
          'At the same time, water pollution harms rivers and seas when rubbish does not disappear there, and overfishing leaves too few fish.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_9a_feelings',
      unitId: '9A',
      title: 'Unit 9A Reading 2: How Environmental Problems Make Us Feel (Pages 48–49)',
      characterName: 'Student Reflection',
      passageText:
          'Cutting down a lot of trees is really depressing, and losing the trees that make oxygen is frightening. '
          'I am really worried just thinking about air pollution. '
          'Overpopulation is embarrassing because other living things die because of us. '
          'Sometimes, I feel frustrated just telling people not to throw their rubbish in the river.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 9B READ-ALONG PASSAGES (2)
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_9b_earth_day',
      unitId: '9B',
      title: 'Unit 9B Reading 1: Earth Day (Page 51)',
      characterName: 'Earth Day',
      passageText:
          'The first ever Earth Day was on 22 April 1970. '
          'On this day, people who care a lot for the environment, the environmentalists or environmental activists, do a lot of activities to help us learn more about the world we live in. '
          'Some of these activities are really entertaining, like painting the walls of buildings. '
          'It is also encouraging to see some students planting trees on this day. '
          'Most people are pleased to do their daily tasks differently. For example, instead of driving their cars to work, they might use bikes instead.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_9b_earth_hour',
      unitId: '9B',
      title: 'Unit 9B Reading 2: Earth Hour (Page 51)',
      characterName: 'Earth Hour',
      passageText:
          'Earth Hour is also an environmental movement like Earth Day. It started in Australia in 2007. '
          'Earth Hour is on the last Saturday of March. The idea is for us to help our environment and make it a good place to live again. '
          'During Earth Hour, many people from different countries switch off their lights and close their businesses for one hour. '
          'Some people do not use electricity at all for sixty minutes. '
          'It is fascinating to see a lot of people participate, and people are often amazed just how much energy is saved.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 10A READ-ALONG PASSAGES (2)
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_10a_battambang',
      unitId: '10A',
      title: 'Unit 10A Reading 1: Drought in Battambang (Pages 53–54)',
      characterName: 'Leakhana & Channy',
      passageText:
          'Channy told her mum that she looked worried. '
          'Leakhana said that she was worried about Channy\'s uncle in Battambang, who had just started growing new fruit trees to sell. '
          'People at the market said that there was a serious drought in Battambang. '
          'Channy also heard on the radio that a lot of trees died, rice fields were dry, and chickens and cows would die if there was no rain soon.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_10a_preyveng',
      unitId: '10A',
      title: 'Unit 10A Reading 2: Forest Fire in Prey Veng (Page 55)',
      characterName: 'Group Report',
      passageText:
          'I heard from my parents that there is a forest fire in Prey Veng. '
          'My father said that the forest fire was happening for many days. '
          'He said that many people had to leave their villages for safety. '
          'A man also said that the strong wind was blowing towards the north.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 10B READ-ALONG PASSAGES (2)
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_10b_tornado',
      unitId: '10B',
      title: 'Unit 10B Reading 1: First Tornado in 25 Years (Page 56)',
      characterName: 'News Article 1',
      passageText:
          'Yesterday a tornado hit the northern part of our city. '
          'There have been no tornadoes in this area in the last 25 years, so many people were scared. '
          'They tried to hide in safe places as fast as they could. '
          'Unfortunately, police officer Mr. Roth said that some people were still missing and a few houses were in a really bad condition, but luckily nobody was hurt. '
          'For now, the officers are helping the victims to fix their houses and find shelter.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_10b_flood',
      unitId: '10B',
      title: 'Unit 10B Reading 2: Flood in Kompongchhnang Continues (Page 56)',
      characterName: 'News Article 2',
      passageText:
          'For over 5 days, the flooding in Kompongchhnang has not stopped. '
          'Many people have helped the flood victims by delivering clean drinking water, food, and clean clothes by both car and boat. '
          'The news reporter, Ms. Linda, said that the biggest issue was that many of those affected did not have access to clean drinking water. '
          'Mrs. Nareoun said she felt very sad because their rice fields were gone and they were living in shelters.',
      maxPoints: 10,
    ),
  ],
  unitTests: [
    // =========================================================================
    // UNIT 9 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_9_1',
      unitId: '9',
      title: 'Unit 9 — Test 1',
      description:
          'Covers Unit 9A & 9B (Book Pages 47–52): -ed vs -ing adjectives, positive & negative adjectives, environmental problems, the Amazon rainforest, Earth Day (1970), and Earth Hour (2007).',
      accessCode: '9011',
      grammarQuestions: [
        TestQuestionItem(
          id: 'u9_t1_g1',
          prompt: '1. Which type of adjective tells us "How do I feel?" (Unit 9A Activity 4B)?',
          options: ['-ed adjectives', '-ing adjectives', 'plural nouns', 'past verbs'],
          correctAnswer: '-ed adjectives',
          correctIndex: 0,
          explanation: 'Unit 9A Activity 4B: -ed adjectives (e.g. worried, frustrated) tell how a person feels.',
        ),
        TestQuestionItem(
          id: 'u9_t1_g2',
          prompt: '2. Which type of adjective tells us "How does something or someone make me feel?" (Unit 9A Activity 4B)?',
          options: ['-ing adjectives', '-ed adjectives', 'adverbs of time', 'pronouns'],
          correctAnswer: '-ing adjectives',
          correctIndex: 0,
          explanation: 'Unit 9A Activity 4B: -ing adjectives (e.g. frightening, embarrassing) describe what causes the feeling.',
        ),
        TestQuestionItem(
          id: 'u9_t1_g3',
          prompt: '3. This is _______ because trees produce the air we breathe - oxygen. (Unit 9A Activity 4A #1)',
          options: ['frightening', 'frightened', 'worried', 'frustrated'],
          correctAnswer: 'frightening',
          correctIndex: 0,
          explanation: 'Activity 4A #1: "This is frightening because trees produce the air we breathe - oxygen."',
        ),
        TestQuestionItem(
          id: 'u9_t1_g4',
          prompt: '4. I am really _______ just thinking about air pollution. (Unit 9A Activity 4A #2)',
          options: ['worried', 'worrying', 'frightening', 'embarrassing'],
          correctAnswer: 'worried',
          correctIndex: 0,
          explanation: 'Activity 4A #2: "I am really worried just thinking about air pollution."',
        ),
        TestQuestionItem(
          id: 'u9_t1_g5',
          prompt: '5. Cutting down a lot of trees is really _______. (Unit 9A Activity 5B)',
          options: ['depressing', 'depressed', 'exhausted', 'frightened'],
          correctAnswer: 'depressing',
          correctIndex: 0,
          explanation: 'Activity 5B example: "Cutting down a lot of trees is really depressing."',
        ),
        TestQuestionItem(
          id: 'u9_t1_g6',
          prompt: '6. Earth Hour is _______! (Unit 9B Activity 6A Example)',
          options: ['fascinating', 'fascinated', 'worried', 'pleased'],
          correctAnswer: 'fascinating',
          correctIndex: 0,
          explanation: 'Unit 9B Activity 6A Example: "Earth Hour is fascinating!" (-ing describes Earth Hour).',
        ),
        TestQuestionItem(
          id: 'u9_t1_g7',
          prompt: '7. It seems that we have more parking lots than parks now. It\'s _______. (Unit 9B Activity 6A #3)',
          options: ['depressing', 'depressed', 'pleased', 'encouraged'],
          correctAnswer: 'depressing',
          correctIndex: 0,
          explanation: 'Unit 9B Activity 6A #3: Use -ing ("depressing") to describe the situation.',
        ),
        TestQuestionItem(
          id: 'u9_t1_g8',
          prompt: '8. I am _______ — a lot of students signed up for our tree planting project! (Unit 9B Activity 6A #4)',
          options: ['pleased', 'pleasing', 'inspiring', 'entertaining'],
          correctAnswer: 'pleased',
          correctIndex: 0,
          explanation: 'Unit 9B Activity 6A #4: "I am pleased" (-ed adjective for feeling happy).',
        ),
        TestQuestionItem(
          id: 'u9_t1_g9',
          prompt: '9. It seems only few people reuse their newspapers and bottles. I\'m _______. (Unit 9B Activity 6A #5)',
          options: ['frustrated', 'frustrating', 'amazing', 'encouraging'],
          correctAnswer: 'frustrated',
          correctIndex: 0,
          explanation: 'Unit 9B Activity 6A #5: "I\'m frustrated" (-ed adjective for how you feel).',
        ),
        TestQuestionItem(
          id: 'u9_t1_g10',
          prompt: '10. People are often _______ just how much energy is saved during Earth Hour. (Unit 9B Activity 2A)',
          options: ['amazed', 'amazing', 'inspiring', 'entertaining'],
          correctAnswer: 'amazed',
          correctIndex: 0,
          explanation: 'Unit 9B Activity 2A: "People are often amazed..." (-ed describes how people feel).',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'u9_t1_v1',
          prompt: '1. What environmental problem means "cutting down a lot of trees"? (Unit 9A)',
          options: ['deforestation', 'overfishing', 'overpopulation', 'water pollution'],
          correctAnswer: 'deforestation',
          correctIndex: 0,
          explanation: 'Unit 9A Activity 2A d: Cutting down trees is deforestation.',
        ),
        TestQuestionItem(
          id: 'u9_t1_v2',
          prompt: '2. What problem means "catching too many fish"? (Unit 9A)',
          options: ['overfishing', 'deforestation', 'air pollution', 'overpopulation'],
          correctAnswer: 'overfishing',
          correctIndex: 0,
          explanation: 'Unit 9A Activity 2A b & 3B #6: Catching too many fish is overfishing.',
        ),
        TestQuestionItem(
          id: 'u9_t1_v3',
          prompt: '3. What is the largest rainforest in the world? (Unit 9A Activity 3B #1)',
          options: ['the Amazon', 'the Sahara', 'the Mekong', 'the Alps'],
          correctAnswer: 'the Amazon',
          correctIndex: 0,
          explanation: 'Unit 9A Activity 3B #1: "The largest rainforest in the world is the Amazon."',
        ),
        TestQuestionItem(
          id: 'u9_t1_v4',
          prompt: '4. What gas do trees produce that we breathe? (Unit 9A Activity 4A #1)',
          options: ['oxygen', 'smoke', 'rubbish', 'iron'],
          correctAnswer: 'oxygen',
          correctIndex: 0,
          explanation: 'Unit 9A Activity 4A #1: "...trees produce the air we breathe - oxygen."',
        ),
        TestQuestionItem(
          id: 'u9_t1_v5',
          prompt: '5. In Unit 9A Activity 5A, what does "embarrassing" mean?',
          options: [
            'making you feel ashamed or shy',
            'making you want to sleep',
            'feeling really scared',
            'not boring',
          ],
          correctAnswer: 'making you feel ashamed or shy',
          correctIndex: 0,
          explanation: 'Unit 9A Activity 5A (7–c): embarrassing = making you feel ashamed or shy.',
        ),
        TestQuestionItem(
          id: 'u9_t1_v6',
          prompt: '6. What do people celebrate on 22 April (started in 1970)? (Unit 9B)',
          options: ['Earth Day', 'Earth Hour', 'Khmer New Year', 'Mother\'s Day'],
          correctAnswer: 'Earth Day',
          correctIndex: 0,
          explanation: 'Unit 9B Activity 2A: "The first ever Earth Day was on 22 April 1970."',
        ),
        TestQuestionItem(
          id: 'u9_t1_v7',
          prompt: '7. Where did Earth Hour start in 2007, and when does it take place? (Unit 9B)',
          options: [
            'Australia; on the last Saturday of March',
            'Cambodia; on 22 April',
            'the UK; every Monday morning',
            'Korea; on the first Friday of May',
          ],
          correctAnswer: 'Australia; on the last Saturday of March',
          correctIndex: 0,
          explanation: 'Unit 9B Activity 2A: Earth Hour started in Australia in 2007 and is on the last Saturday of March.',
        ),
        TestQuestionItem(
          id: 'u9_t1_v8',
          prompt: '8. For how many minutes do people turn off their lights during Earth Hour? (Unit 9B)',
          options: ['60 minutes (one hour)', '10 minutes', '5 minutes', '24 hours'],
          correctAnswer: '60 minutes (one hour)',
          correctIndex: 0,
          explanation: 'Unit 9B Activity 2A: "...turning off lights for 60 minutes..."',
        ),
        TestQuestionItem(
          id: 'u9_t1_v9',
          prompt: '9. What are people called who care a lot for the environment? (Unit 9B Activity 2A)',
          options: [
            'environmentalists / environmental activists',
            'news reporters',
            'tourists',
            'firefighters',
          ],
          correctAnswer: 'environmentalists / environmental activists',
          correctIndex: 0,
          explanation: 'Unit 9B Activity 2A: "...the environmentalists or environmental activists..."',
        ),
        TestQuestionItem(
          id: 'u9_t1_v10',
          prompt: '10. Which items are mentioned in Unit 9B Activity 1B #5 for recycling?',
          options: [
            'glass bottles, newspapers and plastic bags',
            'cars and motorcycles',
            'parking lots and parks',
            'towels and toothbrushes',
          ],
          correctAnswer: 'glass bottles, newspapers and plastic bags',
          correctIndex: 0,
          explanation: 'Unit 9B Activity 1B #5: "I recycle glass bottles, newspapers and plastic bags."',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'u9_t1_p1',
          word: 'environment',
          phoneticHint: '4 syllables: en-VI-ron-ment',
          imagePaths: ['assets/starter_images/unit9a_cover.jpg'],
        ),
        VocabWord(
          id: 'u9_t1_p2',
          word: 'deforestation',
          phoneticHint: '5 syllables: de-for-es-TA-tion',
          imagePaths: ['assets/starter_images/u9a_1.jpg'],
        ),
        VocabWord(
          id: 'u9_t1_p3',
          word: 'recycle',
          phoneticHint: '3 syllables: re-CY-cle',
          imagePaths: ['assets/starter_images/u9b_1.jpg'],
        ),
        VocabWord(
          id: 'u9_t1_p4',
          word: 'electricity',
          phoneticHint: '5 syllables: e-lec-TRIC-i-ty',
          imagePaths: ['assets/starter_images/u9b_2.jpg'],
        ),
        VocabWord(
          id: 'u9_t1_p5',
          word: 'inspiring',
          phoneticHint: '3 syllables: in-SPIR-ing',
          imagePaths: ['assets/starter_images/u9b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 9 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_9_2',
      unitId: '9',
      title: 'Unit 9 — Test 2',
      description:
          'Extension test for Unit 9: tests Unit 9 grammar (-ed vs -ing adjectives in two-clause and cause-effect contexts) and environmental vocabulary in 100% fresh scenarios.',
      accessCode: '9021',
      grammarQuestions: [
        TestQuestionItem(
          id: 'u9_t2_g1',
          prompt: '1. Climbing up the steep hill to plant saplings was _______, so all the volunteers felt _______ by sunset.',
          options: [
            'tiring / exhausted',
            'tired / exhausting',
            'tiring / exhausting',
            'exhausted / tiring',
          ],
          correctAnswer: 'tiring / exhausted',
          correctIndex: 0,
          explanation: 'The activity (climbing) was "tiring" (-ing), and the people (volunteers) felt "exhausted" (-ed).',
        ),
        TestQuestionItem(
          id: 'u9_t2_g2',
          prompt: '2. Dr. Sokha gave an _______ presentation about river dolphins, and the students were _______ by her photos.',
          options: [
            'inspiring / fascinated',
            'inspired / fascinating',
            'inspiring / fascinating',
            'fascinated / inspired',
          ],
          correctAnswer: 'inspiring / fascinated',
          correctIndex: 0,
          explanation: 'The presentation was "inspiring" (-ing); the students felt "fascinated" (-ed).',
        ),
        TestQuestionItem(
          id: 'u9_t2_g3',
          prompt: '3. Why is the speaker using an -ed adjective in "I felt embarrassed when my plastic cup fell into the stream"?',
          options: [
            'Because it describes how the speaker felt inside',
            'Because the speaker is an object, not a person',
            'Because "-ed" always means the past tense verb here',
            'Because "embarrassed" describes the stream',
          ],
          correctAnswer: 'Because it describes how the speaker felt inside',
          correctIndex: 0,
          explanation: '-ed adjectives describe a person\'s internal feeling or emotion.',
        ),
        TestQuestionItem(
          id: 'u9_t2_g4',
          prompt: '4. Seeing hundreds of dead fish floating near the factory pipe was _______, and the villagers were deeply _______.',
          options: [
            'frightening / worried',
            'frightened / worrying',
            'worried / frightening',
            'frightened / worried',
          ],
          correctAnswer: 'frightening / worried',
          correctIndex: 0,
          explanation: 'The sight was "frightening" (-ing); the villagers were "worried" (-ed).',
        ),
        TestQuestionItem(
          id: 'u9_t2_g5',
          prompt: '5. Which sentence contains a grammar mistake with -ed / -ing adjectives?',
          options: [
            'Our teacher was very encouraging when we started the recycling club.',
            'Cleaning the muddy riverbank all morning was really exhausted.',
            'Are you interested in joining our Saturday bike ride?',
            'The thick black smoke from the old lorry is worrying.',
          ],
          correctAnswer: 'Cleaning the muddy riverbank all morning was really exhausted.',
          correctIndex: 1,
          explanation: 'Cleaning the riverbank is an activity (thing), so it should be "exhausting" (-ing), not "exhausted".',
        ),
        TestQuestionItem(
          id: 'u9_t2_g6',
          prompt: '6. My grandfather is _______ with how clean our village pond looks this month.',
          options: ['pleased', 'pleasing', 'amusing', 'encouraging'],
          correctAnswer: 'pleased',
          correctIndex: 0,
          explanation: '"is pleased with" (-ed) describes how my grandfather feels.',
        ),
        TestQuestionItem(
          id: 'u9_t2_g7',
          prompt: '7. It is _______ to see that more cafés in town now offer bamboo straws instead of plastic ones.',
          options: ['encouraging', 'encouraged', 'frightened', 'frustrated'],
          correctAnswer: 'encouraging',
          correctIndex: 0,
          explanation: 'In "It is + adjective + to see...", the situation is described with an -ing adjective ("encouraging").',
        ),
        TestQuestionItem(
          id: 'u9_t2_g8',
          prompt: '8. Even though the eco-quiz show was _______, we learned serious facts about saving electricity.',
          options: ['entertaining', 'entertained', 'amazed', 'pleased'],
          correctAnswer: 'entertaining',
          correctIndex: 0,
          explanation: 'The quiz show (a thing) was "entertaining" (-ing).',
        ),
        TestQuestionItem(
          id: 'u9_t2_g9',
          prompt: '9. Which pair of adjectives from Unit 9 are BOTH positive in meaning?',
          options: [
            'inspiring and pleased',
            'depressing and amazed',
            'frustrated and entertaining',
            'embarrassing and encouraged',
          ],
          correctAnswer: 'inspiring and pleased',
          correctIndex: 0,
          explanation: 'Both "inspiring" and "pleased" express positive feelings/qualities.',
        ),
        TestQuestionItem(
          id: 'u9_t2_g10',
          prompt: '10. Choose the best way to complete: "The report about disappearing forests made everyone feel _______."',
          options: ['depressed', 'depressing', 'frightening', 'tiring'],
          correctAnswer: 'depressed',
          correctIndex: 0,
          explanation: 'After "made everyone feel...", use an -ed adjective ("depressed") to show how people felt.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'u9_t2_v1',
          prompt: '1. When trawler boats use giant nets every day and leave almost no young fish in the sea, what problem does this cause?',
          options: ['overfishing', 'deforestation', 'air pollution', 'overpopulation'],
          correctAnswer: 'overfishing',
          correctIndex: 0,
          explanation: 'Taking too many fish from the sea so fish populations cannot recover is overfishing.',
        ),
        TestQuestionItem(
          id: 'u9_t2_v2',
          prompt: '2. Why does severe deforestation make air quality worse for living things?',
          options: [
            'Because fewer trees remain to produce oxygen and clean the air',
            'Because trees throw plastic rubbish into rivers',
            'Because forests use up all the electricity in cities',
            'Because trees cause traffic jams on highways',
          ],
          correctAnswer: 'Because fewer trees remain to produce oxygen and clean the air',
          correctIndex: 0,
          explanation: 'Trees produce oxygen and absorb smoke/carbon, so losing forests harms the air we breathe.',
        ),
        TestQuestionItem(
          id: 'u9_t2_v3',
          prompt: '3. Which daily habit is the MOST eco-friendly choice when buying fruit at the market?',
          options: [
            'Bringing your own reusable cloth bag from home',
            'Asking for a separate plastic bag for every apple',
            'Leaving your motorbike engine running while you shop',
            'Throwing fruit peels into the nearest canal',
          ],
          correctAnswer: 'Bringing your own reusable cloth bag from home',
          correctIndex: 0,
          explanation: 'Using a reusable bag prevents single-use plastic waste.',
        ),
        TestQuestionItem(
          id: 'u9_t2_v4',
          prompt: '4. When a city grows so fast that housing, roads, and water supplies cannot support all the residents, it suffers from _______.',
          options: ['overpopulation', 'overfishing', 'Earth Hour', 'recycling'],
          correctAnswer: 'overpopulation',
          correctIndex: 0,
          explanation: 'Overpopulation happens when too many people live in one area for its resources.',
        ),
        TestQuestionItem(
          id: 'u9_t2_v5',
          prompt: '5. Which action directly reduces household electricity use in the evening?',
          options: [
            'Switching off lamps and fans whenever you leave a room',
            'Keeping the television on all night while sleeping',
            'Using new plastic bottles every afternoon',
            'Planting flowers in a clay pot outside',
          ],
          correctAnswer: 'Switching off lamps and fans whenever you leave a room',
          correctIndex: 0,
          explanation: 'Turning off lights and appliances when not in use saves electricity.',
        ),
        TestQuestionItem(
          id: 'u9_t2_v6',
          prompt: '6. Chemical waste from a dyeing mill leaked into the stream and killed the frogs. This is an example of _______.',
          options: ['water pollution', 'air pollution', 'overfishing', 'reusable energy'],
          correctAnswer: 'water pollution',
          correctIndex: 0,
          explanation: 'Harmful waste entering streams, rivers, or seas is water pollution.',
        ),
        TestQuestionItem(
          id: 'u9_t2_v7',
          prompt: '7. Instead of throwing old glass jars and newspapers into the rubbish bin, our family separates them to _______ them.',
          options: ['recycle', 'pollute', 'exhaust', 'frighten'],
          correctAnswer: 'recycle',
          correctIndex: 0,
          explanation: 'Sorting glass and paper so they can be processed and used again is recycling.',
        ),
        TestQuestionItem(
          id: 'u9_t2_v8',
          prompt: '8. Why do environmental activists organize public events like tree-planting days and lights-off hours?',
          options: [
            'To raise awareness and encourage people to protect the planet',
            'To sell more petrol and plastic bottles to drivers',
            'To replace all city parks with concrete parking lots',
            'To make students feel exhausted before exams',
          ],
          correctAnswer: 'To raise awareness and encourage people to protect the planet',
          correctIndex: 0,
          explanation: 'Environmentalists organize these movements to educate and inspire people to care for nature.',
        ),
        TestQuestionItem(
          id: 'u9_t2_v9',
          prompt: '9. After trying three times to stop picnickers from leaving plastic bottles on the grass, the park ranger felt _______.',
          options: ['frustrated', 'entertained', 'pleased', 'fascinated'],
          correctAnswer: 'frustrated',
          correctIndex: 0,
          explanation: 'You feel "frustrated" when your efforts to fix a problem are ignored.',
        ),
        TestQuestionItem(
          id: 'u9_t2_v10',
          prompt: '10. What does it mean when scientists say environmental problems are "interconnected"?',
          options: [
            'Each problem is linked to and affects the others',
            'Each problem happens in only one small village',
            'Environmental problems disappear by themselves in winter',
            'Only factories in the Amazon cause pollution',
          ],
          correctAnswer: 'Each problem is linked to and affects the others',
          correctIndex: 0,
          explanation: '"Interconnected" means connected with each other so one problem affects another.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'u9_t2_p1',
          word: 'overpopulation',
          phoneticHint: '6 syllables: o-ver-pop-u-LA-tion',
          imagePaths: ['assets/starter_images/u9a_1.jpg'],
        ),
        VocabWord(
          id: 'u9_t2_p2',
          word: 'eco-friendly',
          phoneticHint: '4 syllables: E-co-FRIEND-ly',
          imagePaths: ['assets/starter_images/u9b_1.jpg'],
        ),
        VocabWord(
          id: 'u9_t2_p3',
          word: 'fascinated',
          phoneticHint: '4 syllables: FAS-ci-na-ted',
          imagePaths: ['assets/starter_images/unit9b_cover.jpg'],
        ),
        VocabWord(
          id: 'u9_t2_p4',
          word: 'encouraging',
          phoneticHint: '4 syllables: en-COUR-a-ging',
          imagePaths: ['assets/starter_images/u9b_1.jpg'],
        ),
        VocabWord(
          id: 'u9_t2_p5',
          word: 'entertaining',
          phoneticHint: '4 syllables: en-ter-TAIN-ing',
          imagePaths: ['assets/starter_images/u9b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 10 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_10_1',
      unitId: '10',
      title: 'Unit 10 — Test 1',
      description:
          'Covers Unit 10A & 10B (Book Pages 53–58): Direct vs Reported Speech, tense-backshift rules, six natural disasters, newspaper headlines, and the Tornado & Kompongchhnang Flood articles.',
      accessCode: '1001',
      grammarQuestions: [
        TestQuestionItem(
          id: 'u10_t1_g1',
          prompt: '1. Which sentence is REPORTED speech? (Unit 10A Activity 4)',
          options: [
            'Bora said there was a heavy rain this week.',
            'There is a heavy rain in Mondulkiri this week.',
            'The tornado is damaging many houses.',
            'The trees are dying because of the drought.',
          ],
          correctAnswer: 'Bora said there was a heavy rain this week.',
          correctIndex: 0,
          explanation: 'Unit 10A Activity 4 #1: "Bora said there was..." reports what Bora said (R).',
        ),
        TestQuestionItem(
          id: 'u10_t1_g2',
          prompt: '2. Change to reported speech: Channy: "You look worried mum." (Unit 10A Activity 3)',
          options: [
            'Channy said that her mum looked worried.',
            'Channy said that her mum looks worried.',
            'Channy said that her mum is looking worried.',
            'Channy said that her mum will look worried.',
          ],
          correctAnswer: 'Channy said that her mum looked worried.',
          correctIndex: 0,
          explanation: 'Unit 10A Activity 3 Table: Present simple "look" shifts back to past simple "looked".',
        ),
        TestQuestionItem(
          id: 'u10_t1_g3',
          prompt: '3. Change to reported speech: Woman on the radio: "The animals are dying because of the drought." (Unit 10A)',
          options: [
            'The woman on the radio said that the animals were dying because of the drought.',
            'The woman on the radio said that the animals are dying because of the drought.',
            'The woman on the radio said that the animals is dying because of the drought.',
            'The woman on the radio said that the animals die because of the drought.',
          ],
          correctAnswer: 'The woman on the radio said that the animals were dying because of the drought.',
          correctIndex: 0,
          explanation: 'Unit 10A Activity 3 Table: Present continuous "are dying" -> past continuous "were dying".',
        ),
        TestQuestionItem(
          id: 'u10_t1_g4',
          prompt: '4. Change to reported speech: "People have to travel by boats because of the flood." (Unit 10A Activity 5 #3)',
          options: [
            'He said that people had to travel by boats because of the flood.',
            'He said that people have to travel by boats because of the flood.',
            'He said that people has to travel by boats because of the flood.',
            'He said that people having to travel by boats because of the flood.',
          ],
          correctAnswer: 'He said that people had to travel by boats because of the flood.',
          correctIndex: 0,
          explanation: 'Unit 10A Activity 5 #3: "have to" shifts back to "had to".',
        ),
        TestQuestionItem(
          id: 'u10_t1_g5',
          prompt: '5. Change to reported speech: "The strong wind is blowing towards the north." (Unit 10A Activity 5 #7)',
          options: [
            'She said that the strong wind was blowing towards the north.',
            'She said that the strong wind is blowing towards the north.',
            'She said that the strong wind were blowing towards the north.',
            'She said that the strong wind blows towards the north.',
          ],
          correctAnswer: 'She said that the strong wind was blowing towards the north.',
          correctIndex: 0,
          explanation: 'Unit 10A Activity 5 #7: "is blowing" shifts back to "was blowing".',
        ),
        TestQuestionItem(
          id: 'u10_t1_g6',
          prompt: '6. The reporter said that the flood was so bad that many people _______ leaving. (Unit 10B Activity 5 #1)',
          options: ['were', 'are', 'is', 'be'],
          correctAnswer: 'were',
          correctIndex: 0,
          explanation: 'Unit 10B Activity 5 #1: Reported speech uses past continuous "were leaving".',
        ),
        TestQuestionItem(
          id: 'u10_t1_g7',
          prompt: '7. My uncle called my mother and said "My trees _______ dying and the water isn\'t going down." (Unit 10B Activity 5 #4)',
          options: ['are', 'were', 'was', 'had'],
          correctAnswer: 'are',
          correctIndex: 0,
          explanation: 'Unit 10B Activity 5 #4: Inside quotation marks, direct speech keeps present "are".',
        ),
        TestQuestionItem(
          id: 'u10_t1_g8',
          prompt: '8. People at the market said that they _______ not know where to live when there was a flood. (Unit 10B Activity 5 #5)',
          options: ['did', 'do', 'does', 'are'],
          correctAnswer: 'did',
          correctIndex: 0,
          explanation: 'Unit 10B Activity 5 #5: Reported speech shifts "do not know" to "did not know".',
        ),
        TestQuestionItem(
          id: 'u10_t1_g9',
          prompt: '9. Report what the man said: "The firefighters work day and night to put out the forest fire." (Unit 10B Activity 3A #5)',
          options: [
            'He said that the firefighters worked day and night to put out the forest fire.',
            'He said that the firefighters work day and night to put out the forest fire.',
            'He said that the firefighters working day and night to put out the forest fire.',
            'He said that the firefighters works day and night to put out the forest fire.',
          ],
          correctAnswer: 'He said that the firefighters worked day and night to put out the forest fire.',
          correctIndex: 0,
          explanation: 'Unit 10B Activity 3A #5: Present simple "work" -> past simple "worked".',
        ),
        TestQuestionItem(
          id: 'u10_t1_g10',
          prompt: '10. Report what the man said: "We teach our children what to do when there is an earthquake." (Unit 10B Activity 3A #6)',
          options: [
            'He said that they taught their children what to do when there was an earthquake.',
            'He said that we teach our children what to do when there is an earthquake.',
            'He said that they teached their children what to do when there was an earthquake.',
            'He said that he teach his children what to do when there is an earthquake.',
          ],
          correctAnswer: 'He said that they taught their children what to do when there was an earthquake.',
          correctIndex: 0,
          explanation: 'Unit 10B Activity 3A #6: "We teach our" -> "they taught their", and "there is" -> "there was".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'u10_t1_v1',
          prompt: '1. Which natural disaster happens when there is no rain for a long time and the earth cracks? (Unit 10A)',
          options: ['drought', 'tsunami', 'tornado', 'flood'],
          correctAnswer: 'drought',
          correctIndex: 0,
          explanation: 'Unit 10A Activity 1 #1: drought.',
        ),
        TestQuestionItem(
          id: 'u10_t1_v2',
          prompt: '2. Which natural disaster is a fast-spinning funnel of strong wind? (Unit 10A)',
          options: ['tornado', 'tsunami', 'drought', 'forest fire'],
          correctAnswer: 'tornado',
          correctIndex: 0,
          explanation: 'Unit 10A Activity 1 #4: tornado.',
        ),
        TestQuestionItem(
          id: 'u10_t1_v3',
          prompt: '3. Which natural disaster is a giant ocean wave crashing onto coastal cities? (Unit 10A)',
          options: ['tsunami', 'drought', 'earthquake', 'tornado'],
          correctAnswer: 'tsunami',
          correctIndex: 0,
          explanation: 'Unit 10A Activity 1 #5: tsunami.',
        ),
        TestQuestionItem(
          id: 'u10_t1_v4',
          prompt: '4. In Unit 10A Activity 3, what disaster did people at the market say was in Battambang?',
          options: ['a drought', 'a tsunami', 'a tornado', 'a forest fire'],
          correctAnswer: 'a drought',
          correctIndex: 0,
          explanation: 'Page 54 speech bubble: "People at the market said that there was a drought in Battambang."',
        ),
        TestQuestionItem(
          id: 'u10_t1_v5',
          prompt: '5. In Unit 10A Activity 6A, why did many people in Prey Veng have to leave their villages during the forest fire?',
          options: ['for safety', 'for shopping', 'for fishing', 'for a festival'],
          correctAnswer: 'for safety',
          correctIndex: 0,
          explanation: 'Unit 10A Activity 6A: "He said that many people had to leave their villages for safety."',
        ),
        TestQuestionItem(
          id: 'u10_t1_v6',
          prompt: '6. Which newspaper headline in Unit 10B Activity 1 is about a DROUGHT?',
          options: [
            'No Rain for 5 Months',
            'Giant waves kill hundreds of people',
            'First Tornado in 25 Years',
            'Rain Continues for Many Days',
          ],
          correctAnswer: 'No Rain for 5 Months',
          correctIndex: 0,
          explanation: 'Unit 10B Activity 1: "No Rain for 5 Months" describes a drought.',
        ),
        TestQuestionItem(
          id: 'u10_t1_v7',
          prompt: '7. In Unit 10B Article 1 ("First Tornado in 25 Years"), who is Mr. Roth?',
          options: ['a police officer', 'a news reporter', 'a firefighter', 'a farmer'],
          correctAnswer: 'a police officer',
          correctIndex: 0,
          explanation: 'Article 1: "Unfortunately, police officer, Mr. Roth, said that some people were still missing..."',
        ),
        TestQuestionItem(
          id: 'u10_t1_v8',
          prompt: '8. In Unit 10B Article 1, what are the officers helping people whose homes were destroyed to find?',
          options: ['shelter', 'rice fields', 'boats', 'fruit trees'],
          correctAnswer: 'shelter',
          correctIndex: 0,
          explanation: 'Article 1: "...fix their houses and find shelter for people whose homes were destroyed."',
        ),
        TestQuestionItem(
          id: 'u10_t1_v9',
          prompt: '9. In Unit 10B Article 2, what did helpers deliver to flood victims in Kompongchhnang by car and boat?',
          options: [
            'clean drinking water, food, and clean clothes',
            'cars and motorcycles',
            'newspapers and books',
            'towels and shopping bags',
          ],
          correctAnswer: 'clean drinking water, food, and clean clothes',
          correctIndex: 0,
          explanation: 'Article 2: "...delivering clean drinking water, food, and clean clothes by both car and boat."',
        ),
        TestQuestionItem(
          id: 'u10_t1_v10',
          prompt: '10. In Unit 10B Activity 3A #3, why couldn\'t the boy and his sister go to school?',
          options: [
            'The flood cut off the road.',
            'A forest fire burned the bus.',
            'There was a tsunami warning.',
            'Their cows were sick.',
          ],
          correctAnswer: 'The flood cut off the road.',
          correctIndex: 0,
          explanation: 'Unit 10B Activity 3A #3: "My sister and I can\'t go to school because the flood cut off the road."',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'u10_t1_p1',
          word: 'drought',
          phoneticHint: '1 syllable: /draʊt/ (rhymes with out)',
          imagePaths: ['assets/starter_images/u10a_1.jpg'],
        ),
        VocabWord(
          id: 'u10_t1_p2',
          word: 'earthquake',
          phoneticHint: '2 syllables: EARTH-quake',
          imagePaths: ['assets/starter_images/u10a_1.jpg'],
        ),
        VocabWord(
          id: 'u10_t1_p3',
          word: 'tornado',
          phoneticHint: '3 syllables: tor-NA-do',
          imagePaths: ['assets/starter_images/u10a_1.jpg'],
        ),
        VocabWord(
          id: 'u10_t1_p4',
          word: 'tsunami',
          phoneticHint: '3 syllables: tsu-NA-mi (silent t)',
          imagePaths: ['assets/starter_images/unit10a_cover.jpg'],
        ),
        VocabWord(
          id: 'u10_t1_p5',
          word: 'headline',
          phoneticHint: '2 syllables: HEAD-line',
          imagePaths: ['assets/starter_images/u10b_1.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 10 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_10_2',
      unitId: '10',
      title: 'Unit 10 — Test 2',
      description:
          'Extension test for Unit 10: tests Unit 10 reported speech (tense backshift, pronoun shifts, say vs tell, direct vs reported) and disaster/newsroom vocabulary in 100% fresh scenarios.',
      accessCode: '1002',
      grammarQuestions: [
        TestQuestionItem(
          id: 'u10_t2_g1',
          prompt: '1. Direct: "We cannot cross the bridge because the river is too high," the driver said. -> Reported:',
          options: [
            'The driver said that they could not cross the bridge because the river was too high.',
            'The driver said that we cannot cross the bridge because the river is too high.',
            'The driver said that they can not crossed the bridge because the river were too high.',
            'The driver told that they could not cross the bridge because the river was too high.',
          ],
          correctAnswer: 'The driver said that they could not cross the bridge because the river was too high.',
          correctIndex: 0,
          explanation: '"We cannot ... is" shifts back to "they could not ... was" in reported speech.',
        ),
        TestQuestionItem(
          id: 'u10_t2_g2',
          prompt: '2. Choose the correct reporting verb: "The village chief _______ the reporters that everyone was safe in the school hall."',
          options: ['told', 'said', 'spoke', 'talked'],
          correctAnswer: 'told',
          correctIndex: 0,
          explanation: 'When a person object ("the reporters") follows immediately without "to", we use "told" ("told the reporters that...").',
        ),
        TestQuestionItem(
          id: 'u10_t2_g3',
          prompt: '3. Direct: "I don\'t have any clean water in my house," Mr. Sok said. -> Reported:',
          options: [
            'Mr. Sok said that he didn\'t have any clean water in his house.',
            'Mr. Sok said that he doesn\'t have any clean water in his house.',
            'Mr. Sok said that I didn\'t have any clean water in my house.',
            'Mr. Sok said that he didn\'t had any clean water in his house.',
          ],
          correctAnswer: 'Mr. Sok said that he didn\'t have any clean water in his house.',
          correctIndex: 0,
          explanation: '"I don\'t have ... my" shifts to "he didn\'t have ... his".',
        ),
        TestQuestionItem(
          id: 'u10_t2_g4',
          prompt: '4. Which sentence is written in DIRECT speech?',
          options: [
            'The rescue worker shouted, "Move to the school roof immediately!"',
            'The rescue worker said that the boats were arriving soon.',
            'My neighbour told me that the wind damaged his fence.',
            'Reporters said that the road to the coast was closed.',
          ],
          correctAnswer: 'The rescue worker shouted, "Move to the school roof immediately!"',
          correctIndex: 0,
          explanation: 'Direct speech gives the speaker\'s exact words inside quotation marks.',
        ),
        TestQuestionItem(
          id: 'u10_t2_g5',
          prompt: '5. Direct: "Our team is setting up medical tents near the market," Dr. Chenda said. -> Reported:',
          options: [
            'Dr. Chenda said that their team was setting up medical tents near the market.',
            'Dr. Chenda said that our team is setting up medical tents near the market.',
            'Dr. Chenda said that their team were setting up medical tents near the market.',
            'Dr. Chenda said that their team sets up medical tents near the market.',
          ],
          correctAnswer: 'Dr. Chenda said that their team was setting up medical tents near the market.',
          correctIndex: 0,
          explanation: '"Our team is setting up" shifts to "their team was setting up" (singular collective noun "team").',
        ),
        TestQuestionItem(
          id: 'u10_t2_g6',
          prompt: '6. If a reporter writes: Sophea said, "The floodwater _______ rising and our boats _______ ready," which verbs fit inside the quotation marks?',
          options: [
            'is / are',
            'was / were',
            'were / was',
            'had / been',
          ],
          correctAnswer: 'is / are',
          correctIndex: 0,
          explanation: 'Inside quotation marks is direct speech, so present tense "is" (floodwater) and "are" (boats) fit.',
        ),
        TestQuestionItem(
          id: 'u10_t2_g7',
          prompt: '7. Direct: "Many families have to sleep in the pagoda," the monk said. -> Reported:',
          options: [
            'The monk said that many families had to sleep in the pagoda.',
            'The monk said that many families have to sleep in the pagoda.',
            'The monk said that many families musted sleep in the pagoda.',
            'The monk said that many families having to sleep in the pagoda.',
          ],
          correctAnswer: 'The monk said that many families had to sleep in the pagoda.',
          correctIndex: 0,
          explanation: '"have to" shifts one tense backward to "had to".',
        ),
        TestQuestionItem(
          id: 'u10_t2_g8',
          prompt: '8. Which reported sentence contains a grammar error?',
          options: [
            'The farmer said that his cows were hungry.',
            'She told me that the strong wind blew off the roof.',
            'They said that there are a big earthquake last night.',
            'He said that he knew how to swim safely.',
          ],
          correctAnswer: 'They said that there are a big earthquake last night.',
          correctIndex: 2,
          explanation: 'In reported speech (and with singular "a big earthquake"), it should be "there was", not "there are".',
        ),
        TestQuestionItem(
          id: 'u10_t2_g9',
          prompt: '9. Direct: "There are three missing fishing boats near the island," the officer said. -> Reported:',
          options: [
            'The officer said that there were three missing fishing boats near the island.',
            'The officer said that there are three missing fishing boats near the island.',
            'The officer said that there was three missing fishing boats near the island.',
            'The officer said that they were three missing fishing boats near the island.',
          ],
          correctAnswer: 'The officer said that there were three missing fishing boats near the island.',
          correctIndex: 0,
          explanation: '"There are" shifts one tense back to "there were".',
        ),
        TestQuestionItem(
          id: 'u10_t2_g10',
          prompt: '10. Convert Reported Speech back to Direct Speech: Dara said that he was fixing his grandmother\'s roof.',
          options: [
            'Dara said, "I am fixing my grandmother\'s roof."',
            'Dara said, "He was fixing his grandmother\'s roof."',
            'Dara said, "I fixed my grandmother\'s roof yesterday."',
            'Dara said, "You are fixing your grandmother\'s roof."',
          ],
          correctAnswer: 'Dara said, "I am fixing my grandmother\'s roof."',
          correctIndex: 0,
          explanation: 'Reversing "he was fixing his..." back to Dara\'s exact words gives "I am fixing my...".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'u10_t2_v1',
          prompt: '1. After the river overflowed its banks, the main highway was completely _______, so no trucks could reach the town.',
          options: ['cut off', 'recycled', 'entertained', 'inhaled'],
          correctAnswer: 'cut off',
          correctIndex: 0,
          explanation: 'When floodwater blocks a road so nobody can pass, the road is "cut off".',
        ),
        TestQuestionItem(
          id: 'u10_t2_v2',
          prompt: '2. Because the old wooden bridge was in a very bad _______ after the storm, police closed it for repairs.',
          options: ['condition', 'headline', 'province', 'drought'],
          correctAnswer: 'condition',
          correctIndex: 0,
          explanation: '"In a bad condition" means damaged and unsafe.',
        ),
        TestQuestionItem(
          id: 'u10_t2_v3',
          prompt: '3. When the ground shook violently during the earthquake, two old brick walls _______.',
          options: ['collapsed', 'flooded', 'whispered', 'floated'],
          correctAnswer: 'collapsed',
          correctIndex: 0,
          explanation: '"Collapsed" means fell down suddenly.',
        ),
        TestQuestionItem(
          id: 'u10_t2_v4',
          prompt: '4. Which newspaper headline matches a report about a severe FOREST FIRE?',
          options: [
            'Dry Winds Push Flames Across 500 Hectares of Pine Woods',
            'Heavy Monsoon Rains Cover Low-Lying Rice Fields',
            'Coastal Towns Hear Tsunami Sirens After Sea Quake',
            'Zero Rainfall Leaves Village Wells Completely Dry',
          ],
          correctAnswer: 'Dry Winds Push Flames Across 500 Hectares of Pine Woods',
          correctIndex: 0,
          explanation: 'Flames spreading through woods describes a forest fire.',
        ),
        TestQuestionItem(
          id: 'u10_t2_v5',
          prompt: '5. People who lose their homes in a tornado or flood and need emergency food and water are called disaster _______.',
          options: ['victims', 'reporters', 'officers', 'headlines'],
          correctAnswer: 'victims',
          correctIndex: 0,
          explanation: 'People harmed or left homeless by a disaster are called victims.',
        ),
        TestQuestionItem(
          id: 'u10_t2_v6',
          prompt: '6. When a coastal earthquake happens under the ocean, authorities immediately send out a _______ so beach residents move to higher ground.',
          options: ['tsunami warning', 'drought report', 'forest fire drill', 'newspaper headline'],
          correctAnswer: 'tsunami warning',
          correctIndex: 0,
          explanation: 'An undersea earthquake can trigger giant waves, requiring a tsunami warning.',
        ),
        TestQuestionItem(
          id: 'u10_t2_v7',
          prompt: '7. After the storm passed, search teams used boats and dogs to look for three fishermen who were still _______.',
          options: ['missing', 'collapsed', 'exhausted', 'pleased'],
          correctAnswer: 'missing',
          correctIndex: 0,
          explanation: 'People who have not yet been found after an emergency are "missing".',
        ),
        TestQuestionItem(
          id: 'u10_t2_v8',
          prompt: '8. Why is access to clean drinking water often the biggest issue during a major flood?',
          options: [
            'Because dirty floodwater mixes with wells and pipes, making water unsafe to drink',
            'Because there is no water anywhere on the ground during a flood',
            'Because boats cannot float on rainwater',
            'Because a flood only happens after five months without rain',
          ],
          correctAnswer: 'Because dirty floodwater mixes with wells and pipes, making water unsafe to drink',
          correctIndex: 0,
          explanation: 'Floodwater contaminates local water sources, so clean drinking water must be delivered.',
        ),
        TestQuestionItem(
          id: 'u10_t2_v9',
          prompt: '9. Families whose roofs were blown away by the tornado spent the night in a temporary _______ at the high school.',
          options: ['shelter', 'headline', 'drought', 'condition'],
          correctAnswer: 'shelter',
          correctIndex: 0,
          explanation: 'A safe building where displaced people stay temporarily is a shelter.',
        ),
        TestQuestionItem(
          id: 'u10_t2_v10',
          prompt: '10. A _______ interviewed eyewitnesses at the flooded market and wrote the front-page story for the morning paper.',
          options: ['news reporter', 'firefighter', 'police officer', 'farmer'],
          correctAnswer: 'news reporter',
          correctIndex: 0,
          explanation: 'A news reporter gathers facts and interviews witnesses for news articles.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'u10_t2_p1',
          word: 'disaster',
          phoneticHint: '3 syllables: di-SAS-ter',
          imagePaths: ['assets/starter_images/u10a_2.jpg'],
        ),
        VocabWord(
          id: 'u10_t2_p2',
          word: 'shelter',
          phoneticHint: '2 syllables: SHEL-ter',
          imagePaths: ['assets/starter_images/unit10b_cover.jpg'],
        ),
        VocabWord(
          id: 'u10_t2_p3',
          word: 'victims',
          phoneticHint: '2 syllables: VIC-tims',
          imagePaths: ['assets/starter_images/u10b_1.jpg'],
        ),
        VocabWord(
          id: 'u10_t2_p4',
          word: 'firefighters',
          phoneticHint: '4 syllables: FIRE-fight-ers',
          imagePaths: ['assets/starter_images/u10b_2.jpg'],
        ),
        VocabWord(
          id: 'u10_t2_p5',
          word: 'collapsed',
          phoneticHint: '2 syllables: col-LAPSED (/t/ ending)',
          imagePaths: ['assets/starter_images/u10b_2.jpg'],
        ),
      ],
    ),
  ],
);
