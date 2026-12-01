import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import '../screens/unit_games_screens.dart';

/// Complete seed bundle for **Unit 3A & Unit 3B: Around Town**
/// (PDF Pages 7–12 / Book Pages 13–18).
final UnitSeedBundle kUnit3SeedBundle = UnitSeedBundle(
  units: [
    BookUnitConfig(
      unitId: '3A',
      title: 'Unit 3A — Around Town',
      subtitle:
          'Lesson A (PDF Pages 7–9, Book Pages 13–15): Town places (night market, bus station, hospital, museum, pagoda, swimming pool, shopping mall, post office, railway station, supermarket), map direction phrases, polite direction questions & Tourist town map route.',
      pdfPageRange: 'PDF Pages 7–9',
      coverImagePath: 'assets/starter_images/unit3a_cover.jpg',
      aims: [
        'Identify and spell 10 common places in a Cambodian town (night market to supermarket).',
        'Match and use 11 map direction words and road features (turn left/right, go straight on, go past, turn around, take the third right, traffic lights, roundabout, crossing, bridge, central reservation).',
        'Ask politely for directions and guide a tourist across a town map.',
      ],
    ),
    BookUnitConfig(
      unitId: '3B',
      title: 'Unit 3B — Around Town',
      subtitle:
          'Lesson B (PDF Pages 10–12, Book Pages 16–18): Matching items and people to town places, making and asking for suggestions with should / shouldn\'t, fixing common should mistakes, and positive vs negative responses.',
      pdfPageRange: 'PDF Pages 10–12',
      coverImagePath: 'assets/starter_images/unit3b_cover.jpg',
      aims: [
        'Connect everyday objects, people, and services (statue, train, monk, medicine, pharmacy, envelope, street food) to places in town.',
        'Ask for and make suggestions using should and shouldn\'t + base verb.',
        'Respond politely to suggestions using positive and negative expressions.',
      ],
    ),
  ],
  categories: [
    VocabCategory(
      id: 'cat-3a-town-places',
      name: '3A: Places in Town',
      bookName: 'Unit 3A',
      description:
          'Unit 3A (Page 13, Activity 1): Ten common places around town.',
      coverImagePath: 'assets/starter_images/u3_places.jpg',
      accessCode: '3111',
      words: [
        VocabWord(
          id: 'w-3a-1',
          word: 'night market',
          phoneticHint: 'Example — Evening market with cheap clothes and street food',
          imagePaths: ['assets/starter_images/u3_places.jpg'],
        ),
        VocabWord(
          id: 'w-3a-2',
          word: 'bus station',
          phoneticHint: 'Picture 1 — Place where buses arrive and depart',
          imagePaths: ['assets/starter_images/u3_places.jpg'],
        ),
        VocabWord(
          id: 'w-3a-3',
          word: 'hospital',
          phoneticHint: 'Picture 2 — Medical centre with doctors and nurses',
          imagePaths: ['assets/starter_images/u3_places.jpg'],
        ),
        VocabWord(
          id: 'w-3a-4',
          word: 'museum',
          phoneticHint: 'Picture 3 — Building displaying statues and history',
          imagePaths: ['assets/starter_images/u3_places.jpg'],
        ),
        VocabWord(
          id: 'w-3a-5',
          word: 'pagoda',
          phoneticHint: 'Picture 4 — Buddhist temple where monks live',
          imagePaths: ['assets/starter_images/u3_places.jpg'],
        ),
        VocabWord(
          id: 'w-3a-6',
          word: 'swimming pool',
          phoneticHint: 'Picture 5 — Place for swimming and diving',
          imagePaths: ['assets/starter_images/u3_places.jpg'],
        ),
        VocabWord(
          id: 'w-3a-7',
          word: 'supermarket',
          phoneticHint: 'Picture 6 (s__________) — Large shop for food and groceries',
          imagePaths: ['assets/starter_images/u3_places.jpg'],
        ),
        VocabWord(
          id: 'w-3a-8',
          word: 'post office',
          phoneticHint: 'Picture 7 — Place to mail letters and envelopes',
          imagePaths: ['assets/starter_images/u3_places.jpg'],
        ),
        VocabWord(
          id: 'w-3a-9',
          word: 'railway station',
          phoneticHint: 'Picture 8 — Platform where trains pick up passengers',
          imagePaths: ['assets/starter_images/u3_places.jpg'],
        ),
        VocabWord(
          id: 'w-3a-10',
          word: 'shopping mall',
          phoneticHint: 'Picture 9 (s______ m___) — Centre with many shops',
          imagePaths: ['assets/starter_images/u3_places.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-3a-directions',
      name: '3A: Map Directions & Road Features',
      bookName: 'Unit 3A',
      description:
          'Unit 3A (Page 13, Activity 2): Eleven direction actions and road features on the town map.',
      coverImagePath: 'assets/starter_images/u3_directions.jpg',
      accessCode: '3112',
      words: [
        VocabWord(
          id: 'w-3a-11',
          word: 'turn left',
          phoneticHint: 'Map #1 — Direction action turning to the left side',
          imagePaths: ['assets/starter_images/u3_directions.jpg'],
        ),
        VocabWord(
          id: 'w-3a-12',
          word: 'traffic lights',
          phoneticHint: 'Map #2 — Red, amber, and green street signals',
          imagePaths: ['assets/starter_images/u3_directions.jpg'],
        ),
        VocabWord(
          id: 'w-3a-13',
          word: 'turn right',
          phoneticHint: 'Map #3 — Direction action turning to the right side',
          imagePaths: ['assets/starter_images/u3_directions.jpg'],
        ),
        VocabWord(
          id: 'w-3a-14',
          word: 'go past',
          phoneticHint: 'Map #4 — Keep moving beyond the side streets',
          imagePaths: ['assets/starter_images/u3_directions.jpg'],
        ),
        VocabWord(
          id: 'w-3a-15',
          word: 'take the third right',
          phoneticHint: 'Map #5 — Pass two side streets and turn on the third right',
          imagePaths: ['assets/starter_images/u3_directions.jpg'],
        ),
        VocabWord(
          id: 'w-3a-16',
          word: 'bridge',
          phoneticHint: 'Map #6 — Road structure crossing over a river or gap',
          imagePaths: ['assets/starter_images/u3_directions.jpg'],
        ),
        VocabWord(
          id: 'w-3a-17',
          word: 'go straight on',
          phoneticHint: 'Map #7 — Continue straight ahead along the road',
          imagePaths: ['assets/starter_images/u3_directions.jpg'],
        ),
        VocabWord(
          id: 'w-3a-18',
          word: 'central reservation',
          phoneticHint: 'Map #8 — Strip dividing opposite lanes on a road',
          imagePaths: ['assets/starter_images/u3_directions.jpg'],
        ),
        VocabWord(
          id: 'w-3a-19',
          word: 'turn around',
          phoneticHint: 'Map #9 — Make a U-turn and go the opposite way',
          imagePaths: ['assets/starter_images/u3_directions.jpg'],
        ),
        VocabWord(
          id: 'w-3a-20',
          word: 'crossing',
          phoneticHint: 'Map #10 — White zebra stripes for crossing the road',
          imagePaths: ['assets/starter_images/u3_directions.jpg'],
        ),
        VocabWord(
          id: 'w-3a-21',
          word: 'roundabout',
          phoneticHint: 'Map #11 — Circular junction where roads meet',
          imagePaths: ['assets/starter_images/u3_directions.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-3b-place-items',
      name: '3B: Things, People & Town Services',
      bookName: 'Unit 3B',
      description:
          'Unit 3B (Pages 16–18): Nouns and town services connected to places around town.',
      coverImagePath: 'assets/starter_images/u3_around_town.jpg',
      accessCode: '3211',
      words: [
        VocabWord(
          id: 'w-3b-1',
          word: 'statue',
          phoneticHint: 'Found inside a museum (Page 16, Picture 1)',
          imagePaths: ['assets/starter_images/u3_around_town.jpg'],
        ),
        VocabWord(
          id: 'w-3b-2',
          word: 'train',
          phoneticHint: 'Arrives at a railway station (Page 16, Picture 2)',
          imagePaths: ['assets/starter_images/u3_around_town.jpg'],
        ),
        VocabWord(
          id: 'w-3b-3',
          word: 'monk',
          phoneticHint: 'Lives and prays at a pagoda (Page 16, Picture 3)',
          imagePaths: ['assets/starter_images/u3_around_town.jpg'],
        ),
        VocabWord(
          id: 'w-3b-4',
          word: 'medicine',
          phoneticHint: 'Bought at a pharmacy or hospital (Page 18, Activity 6)',
          imagePaths: ['assets/starter_images/u3_around_town.jpg'],
        ),
        VocabWord(
          id: 'w-3b-5',
          word: 'pharmacy',
          phoneticHint: 'Shop that sells medicine (Page 18, Activity 6)',
          imagePaths: ['assets/starter_images/u3_around_town.jpg'],
        ),
        VocabWord(
          id: 'w-3b-6',
          word: 'street food',
          phoneticHint: 'Sold with cheap clothes at the night market',
          imagePaths: ['assets/starter_images/u3_around_town.jpg'],
        ),
        VocabWord(
          id: 'w-3b-7',
          word: 'envelope',
          phoneticHint: 'Mailed at a post office (Page 16, Picture 9)',
          imagePaths: ['assets/starter_images/u3_around_town.jpg'],
        ),
        VocabWord(
          id: 'w-3b-8',
          word: 'snack',
          phoneticHint: 'Small food item bought before dinner (Activity 2 #3)',
          imagePaths: ['assets/starter_images/u3_around_town.jpg'],
        ),
        VocabWord(
          id: 'w-3b-9',
          word: 'bookstore',
          phoneticHint: 'Shop in the shopping mall for books and gifts',
          imagePaths: ['assets/starter_images/u3_around_town.jpg'],
        ),
        VocabWord(
          id: 'w-3b-10',
          word: 'dentist',
          phoneticHint: 'Doctor who checks and cares for your teeth',
          imagePaths: ['assets/starter_images/u3_around_town.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-3b-suggestions',
      name: '3B: Suggestions & Polite Responses',
      bookName: 'Unit 3B',
      description:
          'Unit 3B (Pages 16–18): Key words and polite expressions for giving and answering suggestions.',
      coverImagePath: 'assets/starter_images/u3_suggestions.jpg',
      accessCode: '3212',
      words: [
        VocabWord(
          id: 'w-3b-11',
          word: 'should',
          phoneticHint: 'Modal verb used to give good advice or make suggestions',
          imagePaths: ['assets/starter_images/u3_suggestions.jpg'],
        ),
        VocabWord(
          id: 'w-3b-12',
          word: 'shouldn\'t',
          phoneticHint: 'Negative modal verb (should not) to advise against something',
          imagePaths: ['assets/starter_images/u3_suggestions.jpg'],
        ),
        VocabWord(
          id: 'w-3b-13',
          word: 'suggestion',
          phoneticHint: 'An idea offered to help someone decide what to do',
          imagePaths: ['assets/starter_images/u3_suggestions.jpg'],
        ),
        VocabWord(
          id: 'w-3b-14',
          word: 'rest',
          phoneticHint: 'Relax at home to feel better (Richard in Activity 2 #1)',
          imagePaths: ['assets/starter_images/u3_suggestions.jpg'],
        ),
        VocabWord(
          id: 'w-3b-15',
          word: 'return',
          phoneticHint: 'Go back to a place such as home',
          imagePaths: ['assets/starter_images/u3_suggestions.jpg'],
        ),
        VocabWord(
          id: 'w-3b-16',
          word: 'countryside',
          phoneticHint: 'Quiet villages and fields outside the city',
          imagePaths: ['assets/starter_images/u3_suggestions.jpg'],
        ),
      ],
    ),
  ],
  games: [
    // ==========================================
    // UNIT 3A GAMES (5 GAMES)
    // ==========================================
    const UnitGameDefinition(
      id: 'game_3a_1',
      unitId: '3A',
      gameNumber: 1,
      title: 'Game 3A-1: Town Places vs Road & Direction Sorter',
      pdfReference: 'Unit 3A • PDF Page 7 (Page 13), Activities 1 & 2',
      description:
          'Sort each card into Places in Town, Direction Actions, or Road Features!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_3a_2',
      unitId: '3A',
      gameNumber: 2,
      title: 'Game 3A-2: Map Number & Tourist Directions Detective',
      pdfReference: 'Unit 3A • PDF Pages 7–9 (Pages 13–15), Activities 2 & 4',
      description:
          'Inspect the book maps to identify map numbers (1–11) and trace the tourist\'s route to the bank!',
      icon: Icons.map_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_3a_3',
      unitId: '3A',
      gameNumber: 3,
      title: 'Game 3A-3: Grammar Extension (Polite Directions)',
      pdfReference: 'Unit 3A • Grammar Extension',
      description:
          'Build fresh indirect direction questions and clear route instructions!',
      icon: Icons.help_outline_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_3a_4',
      unitId: '3A',
      gameNumber: 4,
      title: 'Game 3A-4: Vocabulary Extension (City Features)',
      pdfReference: 'Unit 3A • Vocabulary Extension',
      description:
          'Unscramble 8 new town and street vocabulary words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_3a_5',
      unitId: '3A',
      gameNumber: 5,
      title:
          'Game 3A-5: Read-Along Town Directions Dialogue (Channy & Tourist • Accuracy % + 10 pts)',
      pdfReference: 'Unit 3A • PDF Pages 8–9 (Pages 14–15), Activity 4',
      description:
          'Read aloud the Unit 3A town directions dialogues helping a tourist find the bus station, swimming pool, shopping mall, roundabout, and bank!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // ==========================================
    // UNIT 3B GAMES (5 GAMES)
    // ==========================================
    const UnitGameDefinition(
      id: 'game_3b_1',
      unitId: '3B',
      gameNumber: 1,
      title: 'Game 3B-1: Suggestion Responses & Town Matches Sorter',
      pdfReference: 'Unit 3B • PDF Pages 10–11 (Pages 16–17), Activities 1 & 5B',
      description:
          'Sort Activity 5B expressions into Positive vs Negative responses, plus match what goes where in town!',
      icon: Icons.thumbs_up_down_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_3b_2',
      unitId: '3B',
      gameNumber: 2,
      title: 'Game 3B-2: Place-Guesser & Should Dialogue Detective',
      pdfReference: 'Unit 3B • PDF Page 10 (Page 16), Activities 1 & 2',
      description:
          'Match the 10 picture clues to town places and fill the should / shouldn\'t gaps in Activity 2!',
      icon: Icons.psychology_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_3b_3',
      unitId: '3B',
      gameNumber: 3,
      title: 'Game 3B-3: Grammar Extension (Should & Advice)',
      pdfReference: 'Unit 3B • Grammar Extension',
      description:
          'Build fresh suggestion questions, polite advice, and error-free should/shouldn\'t sentences!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_3b_4',
      unitId: '3B',
      gameNumber: 4,
      title: 'Game 3B-4: Vocabulary Extension (Town Services)',
      pdfReference: 'Unit 3B • Vocabulary Extension',
      description:
          'Unscramble 8 new town errand and service words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_3b_5',
      unitId: '3B',
      gameNumber: 5,
      title:
          'Game 3B-5: Read-Along Pharmacy & Neighbourhood Suggestions (Accuracy % + 10 pts)',
      pdfReference: 'Unit 3B • PDF Pages 10–12 (Pages 16–18), Activities 2 & 6',
      description:
          'Read aloud the Unit 3B dialogues about buying medicine, visiting the hospital, and choosing a birthday gift!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),
  ],
  gameSpecsById: {
    // ==========================================
    // GAME 3A-1: SORTER
    // ==========================================
    'game_3a_1': const SorterGameSpec(
      title: 'Game 3A-1: Town Places vs Road & Direction Sorter',
      subtitle: 'Unit 3A • PDF Page 7 (Page 13), Activities 1 & 2',
      instructions:
          'Tap the right column for each card: Places in Town, Direction Actions, or Road Features.',
      completionTitle: 'Town & Directions Sorter Complete!',
      completionSubtitle:
          'Great job separating town places, direction actions, and road features!',
      categories: [
        SorterCategory(
          id: 'places',
          label: 'Places in Town',
          colorHex: '#2563EB',
          iconName: 'museum',
        ),
        SorterCategory(
          id: 'actions',
          label: 'Direction Actions',
          colorHex: '#059669',
          iconName: 'directions',
        ),
        SorterCategory(
          id: 'features',
          label: 'Road Features',
          colorHex: '#D97706',
          iconName: 'map',
        ),
      ],
      items: [
        SorterItem(
          text: 'night market',
          hint: 'Activity 1 Example: A place to shop and eat in the evening.',
          correctCategoryId: 'places',
        ),
        SorterItem(
          text: 'bus station',
          hint: 'Activity 1 #1: A place where buses pick up passengers.',
          correctCategoryId: 'places',
        ),
        SorterItem(
          text: 'hospital',
          hint: 'Activity 1 #2: A place where doctors treat patients.',
          correctCategoryId: 'places',
        ),
        SorterItem(
          text: 'post office',
          hint: 'Activity 1 #7: A place to send letters and parcels.',
          correctCategoryId: 'places',
        ),
        SorterItem(
          text: 'railway station',
          hint: 'Activity 1 #8: A place where trains stop.',
          correctCategoryId: 'places',
        ),
        SorterItem(
          text: 'turn left',
          hint: 'Activity 2 #1: An action showing which way to turn.',
          correctCategoryId: 'actions',
        ),
        SorterItem(
          text: 'go straight on',
          hint: 'Activity 2 #7: An action meaning continue forward.',
          correctCategoryId: 'actions',
        ),
        SorterItem(
          text: 'take the third right',
          hint: 'Activity 2 #5: An action telling you which side street to turn into.',
          correctCategoryId: 'actions',
        ),
        SorterItem(
          text: 'go past',
          hint: 'Activity 2 #4: An action meaning walk or drive beyond a spot.',
          correctCategoryId: 'actions',
        ),
        SorterItem(
          text: 'turn around',
          hint: 'Activity 2 #9: An action meaning make a U-turn.',
          correctCategoryId: 'actions',
        ),
        SorterItem(
          text: 'traffic lights',
          hint: 'Activity 2 #2: Red, yellow, and green lights on the street.',
          correctCategoryId: 'features',
        ),
        SorterItem(
          text: 'bridge',
          hint: 'Activity 2 #6: A road structure over water or a gap.',
          correctCategoryId: 'features',
        ),
        SorterItem(
          text: 'central reservation',
          hint: 'Activity 2 #8: A strip dividing opposite road lanes.',
          correctCategoryId: 'features',
        ),
        SorterItem(
          text: 'crossing',
          hint: 'Activity 2 #10: White stripes across a street for walkers.',
          correctCategoryId: 'features',
        ),
        SorterItem(
          text: 'roundabout',
          hint: 'Activity 2 #11: A circular road junction.',
          correctCategoryId: 'features',
        ),
      ],
    ),

    // ==========================================
    // GAME 3A-2: QUIZ DETECTIVE (MAP & TOURIST)
    // ==========================================
    'game_3a_2': const QuizDetectiveGameSpec(
      title: 'Game 3A-2: Map Number & Tourist Directions Detective',
      subtitle: 'Unit 3A • PDF Pages 7–9 (Pages 13–15), Activities 2 & 4',
      instructions:
          'Tap the map image to zoom in, then choose the matching direction phrase or town location!',
      completionTitle: 'Map Detective Complete!',
      completionSubtitle: 'You read both Unit 3A town maps accurately!',
      items: [
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3a_page1.png',
          clueText:
              'Look at the yellow arrow from START on the Page 13 map at number 1.',
          question: 'Which direction phrase matches number 1 on the map?',
          choices: ['turn left', 'turn right', 'turn around', 'go past'],
          correctIndex: 0,
          explanation:
              'Moving east from START and heading up onto the vertical street is "turn left".',
        ),
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3a_page1.png',
          clueText:
              'Look at number 2 on the Page 13 map with red, yellow, and green lights.',
          question: 'What road feature is number 2 on the map?',
          choices: ['crossing', 'roundabout', 'traffic lights', 'bridge'],
          correctIndex: 2,
          explanation: 'Number 2 points directly to the "traffic lights".',
        ),
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3a_page1.png',
          clueText:
              'Look at number 4 on the Page 13 map as the yellow arrow passes the side streets.',
          question: 'Which phrase matches number 4 on the map?',
          choices: [
            'go past',
            'turn around',
            'take the (third) right',
            'turn left',
          ],
          correctIndex: 0,
          explanation:
              'Activity 2A #4 is "go past" (going past the two side streets).',
        ),
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3a_page1.png',
          clueText:
              'After passing two side streets marked with orange X\'s, look at the yellow turn at number 5.',
          question: 'Which direction instruction matches number 5?',
          choices: [
            'turn left',
            'take the (third) right',
            'go straight on',
            'turn around',
          ],
          correctIndex: 1,
          explanation:
              'You skip the first two streets (X, X) and turn into the third right: "take the (third) right".',
        ),
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3a_page1.png',
          clueText:
              'Look at number 6 on the vertical road and number 7 continuing straight ahead.',
          question: 'What are number 6 and number 7 on the map?',
          choices: [
            '6 = crossing, 7 = roundabout',
            '6 = bridge, 7 = go straight on',
            '6 = roundabout, 7 = traffic lights',
            '6 = bridge, 7 = turn around',
          ],
          correctIndex: 1,
          explanation:
              'Activity 2A: #6 is "bridge" and #7 is "go straight on".',
        ),
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3a_page1.png',
          clueText:
              'Look at number 8 (the lane divider), number 9 (blue U-turn arrow), number 10 (white stripes), and number 11 (circle).',
          question: 'Which pair matches number 8 and number 11?',
          choices: [
            '8 = central reservation, 11 = roundabout',
            '8 = crossing, 11 = bridge',
            '8 = turn around, 11 = traffic lights',
            '8 = bridge, 11 = central reservation',
          ],
          correctIndex: 0,
          explanation:
              'Activity 2A: #8 is "central reservation", #9 is "turn around", #10 is "crossing", and #11 is "roundabout".',
        ),
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3a_page3.png',
          clueText:
              'Listen/read Activity 4: Kosal helps a tourist who wants to go to the bank.',
          question:
              'On the Page 15 map, where is the tourist\'s starting point?',
          choices: [
            'night market',
            'post office',
            'railway station',
            'cinema',
          ],
          correctIndex: 0,
          explanation:
              'Activity 4B: Starting from the night market, the tourist goes around the central reservation and turns right at the swimming pool.',
        ),
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3a_page3.png',
          clueText:
              'Follow the tourist\'s route past the swimming pool and shopping mall on the Page 15 map.',
          question:
              'What does the tourist see just before the roundabout?',
          choices: ['A bridge', 'A crossing', 'A pagoda', 'A railway'],
          correctIndex: 1,
          explanation:
              'Activity 4A #6: The tourist sees a "crossing" before the roundabout.',
        ),
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3a_page3.png',
          clueText:
              'The tourist asks: "Wait a minute, do I have to turn around at the roundabout?"',
          question: 'What should the tourist do at the roundabout?',
          choices: [
            'Turn around',
            'Go straight on',
            'Turn left toward the hospital',
            'Go back to the night market',
          ],
          correctIndex: 1,
          explanation:
              'Activity 4A #7: "No. Just go straight on" at the roundabout.',
        ),
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3a_page3.png',
          clueText:
              'After going straight through the roundabout toward the bank on the Page 15 map:',
          question: 'Which side is the bank on?',
          choices: [
            'On his right',
            'On his left',
            'Behind the post office',
            'Next to the night market',
          ],
          correctIndex: 0,
          explanation:
              'Activity 4A #8: "Go straight on and the bank will be on your right."',
        ),
      ],
    ),

    // ==========================================
    // GAME 3A-3: GRAMMAR EXTENSION (POLITE DIRECTIONS)
    // ==========================================
    'game_3a_3': const SentenceBuilderGameSpec(
      title: 'Game 3A-3: Grammar Extension',
      subtitle: 'Unit 3A • Extension Practice',
      instructions:
          'Put the tiles in order or choose the accurate indirect direction question and route instruction!',
      completionTitle: 'Directions Extension Complete!',
      completionSubtitle:
          'You mastered polite indirect questions and direction phrases!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a polite indirect question asking for the public library:',
          wordTiles: ['Could', 'you', 'tell', 'me', 'where', 'the', 'library', 'is', '?'],
          answerSentence: 'Could you tell me where the library is?',
          explanation: 'Indirect question word order: subject ("the library") comes BEFORE "is".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a polite request using "Do you mind + -ing":',
          wordTiles: ['Do', 'you', 'mind', 'showing', 'me', 'the', 'way', 'on', 'this', 'map', '?'],
          answerSentence: 'Do you mind showing me the way on this map?',
          explanation: 'After "Do you mind", always use the -ing verb form ("showing").',
        ),
        SentenceBuilderItem(
          prompt: 'Build a clear route instruction across a river:',
          wordTiles: ['Walk', 'across', 'the', 'bridge', 'and', 'turn', 'right', '.'],
          answerSentence: 'Walk across the bridge and turn right.',
          explanation: 'Use "across" when crossing from one side of a bridge to the other.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a question asking about a nearby bakery:',
          wordTiles: ['Do', 'you', 'know', 'if', 'there', 'is', 'a', 'bakery', 'near', 'here', '?'],
          answerSentence: 'Do you know if there is a bakery near here?',
          explanation: 'Use "Do you know if there is..." for polite Yes/No location questions.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a step-by-step direction using a side street:',
          wordTiles: ['Go', 'past', 'the', 'stadium', 'and', 'take', 'the', 'second', 'left', '.'],
          answerSentence: 'Go past the stadium and take the second left.',
          explanation: '"Go past" means continue beyond; "take the second left" specifies which turning.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the grammatically accurate indirect question:',
          choiceOptions: [
            'Do you know what time does the ferry leave?',
            'Do you know what time the ferry leaves?',
            'Do you know what time leave the ferry?',
            'Do you know when is leaving the ferry?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Do you know what time the ferry leaves?',
          explanation: 'Indirect questions use statement order ("the ferry leaves"), without "does".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the correct preposition: "The new café is right _______ the corner from the clinic."',
          choiceOptions: ['around', 'between', 'under', 'into'],
          correctChoiceIndex: 0,
          answerSentence: 'The new café is right around the corner from the clinic.',
          explanation: '"around the corner" means very close by on the next street.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the polite reply: "Excuse me, could you help me _______ the harbour?"',
          choiceOptions: ['finding', 'found', 'find', 'to finding'],
          correctChoiceIndex: 2,
          answerSentence: 'Excuse me, could you help me find the harbour?',
          explanation: 'Use "help + object + base verb" ("help me find").',
        ),
      ],
    ),

    // ==========================================
    // GAME 3A-4: VOCABULARY EXTENSION (CITY FEATURES)
    // ==========================================
    'game_3a_4': const WordScrambleGameSpec(
      title: 'Game 3A-4: Vocabulary Extension',
      subtitle: 'Unit 3A • Extension Practice',
      instructions:
          'Unscramble 8 brand-new town places and street features!',
      completionTitle: 'City Vocabulary Champion!',
      completionSubtitle:
          'You spelled all 8 extended town and street feature words!',
      items: [
        WordScrambleItem(
          targetWord: 'avenue',
          clue: 'A wide city street often lined with trees on both sides',
          meaning: 'Wide main city street',
          hint: '6 letters: a _ e _ u e',
          iconName: 'map',
        ),
        WordScrambleItem(
          targetWord: 'bakery',
          clue: 'A shop where fresh bread, croissants, and cakes are made and sold',
          meaning: 'Bread and pastry shop',
          hint: '6 letters: b _ k _ r y',
          iconName: 'food',
        ),
        WordScrambleItem(
          targetWord: 'crosswalk',
          clue: 'Painted stripes on a road where people on foot can cross safely',
          meaning: 'Marked pedestrian crossing',
          hint: '9 letters: c _ o _ s _ a _ k',
          iconName: 'directions',
        ),
        WordScrambleItem(
          targetWord: 'harbour',
          clue: 'A sheltered area of water where boats and ferries dock safely',
          meaning: 'Port for boats and ships',
          hint: '7 letters: h _ r _ o _ r',
          iconName: 'beach',
        ),
        WordScrambleItem(
          targetWord: 'intersection',
          clue: 'A place where two or more streets cross each other',
          meaning: 'Point where roads meet and cross',
          hint: '12 letters: i _ t _ r _ e _ t _ o n',
          iconName: 'map',
        ),
        WordScrambleItem(
          targetWord: 'library',
          clue: 'A quiet public building where you can borrow books to read at home',
          meaning: 'Public book-lending building',
          hint: '7 letters: l _ b _ a _ y',
          iconName: 'book',
        ),
        WordScrambleItem(
          targetWord: 'pavement',
          clue: 'The raised stone path beside a road where people walk safely',
          meaning: 'Sidewalk for people on foot',
          hint: '8 letters: p _ v _ m _ n t',
          iconName: 'directions',
        ),
        WordScrambleItem(
          targetWord: 'stadium',
          clue: 'A large open-air arena with seats for football matches and sports',
          meaning: 'Large sports arena',
          hint: '7 letters: s _ a _ i _ m',
          iconName: 'star',
        ),
      ],
    ),

    // ==========================================
    // GAME 3B-1: SORTER (RESPONSES & TOWN MATCHES)
    // ==========================================
    'game_3b_1': const SorterGameSpec(
      title: 'Game 3B-1: Suggestion Responses & Town Matches Sorter',
      subtitle:
          'Unit 3B • PDF Pages 10–11 (Pages 16–17), Activity 5B & Activity 1',
      instructions:
          'Sort each card into Positive Suggestion Response, Negative Suggestion Response, or What Goes Where in Town!',
      completionTitle: 'Suggestion Responses Mastered!',
      completionSubtitle:
          'You can now accept or politely refuse suggestions and match town services!',
      categories: [
        SorterCategory(
          id: 'positive',
          label: 'Positive Response',
          colorHex: '#059669',
          iconName: 'thumb_up',
        ),
        SorterCategory(
          id: 'negative',
          label: 'Negative Response',
          colorHex: '#DC2626',
          iconName: 'thumb_down',
        ),
        SorterCategory(
          id: 'town_match',
          label: 'What Goes Where in Town',
          colorHex: '#2563EB',
          iconName: 'map',
        ),
      ],
      items: [
        SorterItem(
          text: 'Ok, I will do that.',
          hint: 'Activity 5B #1: Agrees to follow the suggestion.',
          correctCategoryId: 'positive',
        ),
        SorterItem(
          text: 'That\'s a great idea.',
          hint: 'Activity 5B #6: Enthusiastically accepts the suggestion.',
          correctCategoryId: 'positive',
        ),
        SorterItem(
          text: 'I know that. Don\'t worry.',
          hint: 'Activity 5B #4: Reassuring positive response.',
          correctCategoryId: 'positive',
        ),
        SorterItem(
          text: 'Ok, I\'ll do that. Thanks!',
          hint: 'Activity 6B: Accepts the suggestion politely.',
          correctCategoryId: 'positive',
        ),
        SorterItem(
          text: 'No, thank you.',
          hint: 'Activity 5B #2: Polite refusal.',
          correctCategoryId: 'negative',
        ),
        SorterItem(
          text: 'I don\'t think that\'s a good idea.',
          hint: 'Activity 5B #3: Polite disagreement with a suggestion.',
          correctCategoryId: 'negative',
        ),
        SorterItem(
          text: 'I don\'t feel like it.',
          hint: 'Activity 5B #5: Expresses not wanting to do the suggestion.',
          correctCategoryId: 'negative',
        ),
        SorterItem(
          text: 'No, thanks. I should return home and rest.',
          hint: 'Activity 2 #1: Richard politely refuses going to the hospital.',
          correctCategoryId: 'negative',
        ),
        SorterItem(
          text: 'statue → museum',
          hint: 'Page 16 Picture 1: Statues belong in a museum.',
          correctCategoryId: 'town_match',
        ),
        SorterItem(
          text: 'monk → pagoda',
          hint: 'Page 16 Picture 3: Monks live at a pagoda.',
          correctCategoryId: 'town_match',
        ),
        SorterItem(
          text: 'envelope → post office',
          hint: 'Page 16 Picture 9: Envelopes are sent at a post office.',
          correctCategoryId: 'town_match',
        ),
        SorterItem(
          text: 'medicine → pharmacy / hospital',
          hint: 'Page 18 Activity 6: Buy medicine at a pharmacy or hospital.',
          correctCategoryId: 'town_match',
        ),
      ],
    ),

    // ==========================================
    // GAME 3B-2: QUIZ DETECTIVE (3B ACT 1 & 2)
    // ==========================================
    'game_3b_2': const QuizDetectiveGameSpec(
      title: 'Game 3B-2: Place-Guesser & Should Dialogue Detective',
      subtitle: 'Unit 3B • PDF Page 10 (Page 16), Activities 1 & 2',
      instructions:
          'Guess the town place from the Page 16 pictures and complete the Activity 2 dialogues with should or shouldn\'t!',
      completionTitle: 'Unit 3B Detective Complete!',
      completionSubtitle:
          'You mastered town place clues and should / shouldn\'t dialogues!',
      items: [
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3b_page1.png',
          clueText: 'Activity 1A Picture 2 shows a "ROYAL" passenger train.',
          question: 'Which place does Picture 2 belong to?',
          choices: [
            'bus station',
            'railway station',
            'post office',
            'shopping mall',
          ],
          correctIndex: 1,
          explanation: 'A train belongs to the "railway station".',
        ),
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3b_page1.png',
          clueText:
              'Activity 1A Picture 3 shows a Buddhist monk, and Picture 7 shows a doctor with a stethoscope.',
          question: 'Which places match Picture 3 and Picture 7?',
          choices: [
            '3 = pagoda, 7 = hospital',
            '3 = museum, 7 = post office',
            '3 = supermarket, 7 = bus station',
            '3 = pagoda, 7 = swimming pool',
          ],
          correctIndex: 0,
          explanation: 'Picture 3 (monk) = pagoda; Picture 7 (doctor) = hospital.',
        ),
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3b_page1.png',
          clueText: 'Activity 1A Picture 9 shows a stamped paper envelope.',
          question: 'Which place does Picture 9 belong to?',
          choices: [
            'night market',
            'supermarket',
            'post office',
            'museum',
          ],
          correctIndex: 2,
          explanation: 'You post letters and envelopes at the "post office".',
        ),
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3b_page1.png',
          clueText:
              'Activity 1A Picture 10 shows clothing stores ("PETA") and mannequins inside a plaza.',
          question: 'Which place does Picture 10 belong to?',
          choices: [
            'shopping mall',
            'swimming pool',
            'pagoda',
            'hospital',
          ],
          correctIndex: 0,
          explanation: 'Picture 10 shows shops inside a "shopping mall".',
        ),
        QuizDetectiveItem(
          promptImageAsset: 'assets/book_pages/unit3b_page1.png',
          clueText:
              'Activity 1A Picture 4 shows evening stalls and Picture 5 shows fresh fruit baskets.',
          question: 'Which places match Picture 4 and Picture 5?',
          choices: [
            '4 = night market, 5 = supermarket',
            '4 = museum, 5 = post office',
            '4 = bus station, 5 = hospital',
            '4 = shopping mall, 5 = pagoda',
          ],
          correctIndex: 0,
          explanation: 'Picture 4 = night market; Picture 5 = supermarket.',
        ),
        QuizDetectiveItem(
          clueText:
              'Activity 2 #1 — Somnang: "You don\'t look well. _______ I take you to the hospital?"',
          question: 'Choose the correct word to ask for a suggestion/offer:',
          choices: ['Should', 'Shouldn\'t', 'Do', 'Am'],
          correctIndex: 0,
          explanation:
              'Question form: "Should + subject + base verb?" -> "Should I take you...?"',
        ),
        QuizDetectiveItem(
          clueText:
              'Activity 2 #1 — Richard: "No, thank you, but I _______ return home and rest."',
          question: 'Complete Richard\'s sentence:',
          choices: ['should', 'shouldn\'t', 'should to', 'returning'],
          correctIndex: 0,
          explanation: 'Positive form: "I should return home and rest."',
        ),
        QuizDetectiveItem(
          clueText:
              'Activity 2 #2 — Customer: "I want to buy some cheap clothes and street food. Where should I go?"\nLeakhana: "You _______ shop at the night market or the supermarket."',
          question: 'Complete Leakhana\'s suggestion:',
          choices: ['should', 'shouldn\'t', 'mustn\'t', 'are'],
          correctIndex: 0,
          explanation:
              '"You should shop at the night market or the supermarket."',
        ),
        QuizDetectiveItem(
          clueText:
              'Activity 2 #3 — Tim: "Lynn, are you hungry? Should we buy some snacks?"\nLynn: "It\'s almost dinner. Dad said we _______ eat anything."',
          question: 'Choose the negative advice:',
          choices: ['should', 'shouldn\'t', 'should not to', 'don\'t should'],
          correctIndex: 1,
          explanation:
              'Negative form: "we shouldn\'t eat anything" (should not + base verb).',
        ),
        QuizDetectiveItem(
          clueText:
              'Activity 2 #4 — Tim: "What _______ I do? It\'s almost Lynn\'s birthday, but I don\'t know what to get her."\nKosal: "First, you should check what she likes nowadays."',
          question: 'Fill the gap in Tim\'s question:',
          choices: ['should', 'shouldn\'t', 'does', 'am'],
          correctIndex: 0,
          explanation: 'Wh-question form: "What should I do?"',
        ),
      ],
    ),

    // ==========================================
    // GAME 3B-3: GRAMMAR EXTENSION (SHOULD / SHOULDN'T)
    // ==========================================
    'game_3b_3': const SentenceBuilderGameSpec(
      title: 'Game 3B-3: Grammar Extension',
      subtitle: 'Unit 3B • Extension Practice',
      instructions:
          'Build fresh suggestion sentences and fix modal verb errors in everyday town situations!',
      completionTitle: 'Advice & Suggestions Pro!',
      completionSubtitle:
          'You mastered should / shouldn\'t word order and error correction!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a question asking for travel advice:',
          wordTiles: ['Should', 'we', 'book', 'our', 'train', 'tickets', 'early', '?'],
          answerSentence: 'Should we book our train tickets early?',
          explanation: 'Yes/No suggestion question: Should + subject + base verb.',
        ),
        SentenceBuilderItem(
          prompt: 'Build practical advice for a rainy evening:',
          wordTiles: ['You', 'should', 'carry', 'a', 'flashlight', 'on', 'dark', 'streets', '.'],
          answerSentence: 'You should carry a flashlight on dark streets.',
          explanation: 'Positive advice: Subject + should + base verb ("carry").',
        ),
        SentenceBuilderItem(
          prompt: 'Build negative advice about leaving bags unattended:',
          wordTiles: ['Tourists', 'shouldn\'t', 'leave', 'their', 'bags', 'outside', 'the', 'café', '.'],
          answerSentence: 'Tourists shouldn\'t leave their bags outside the café.',
          explanation: 'Negative advice: Subject + shouldn\'t + base verb ("leave").',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Wh-question asking where to buy fresh fruit:',
          wordTiles: ['Which', 'market', 'should', 'we', 'visit', 'this', 'morning', '?'],
          answerSentence: 'Which market should we visit this morning?',
          explanation: 'Wh-question: Wh-phrase + should + subject + base verb.',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the modal verb error: "My cousin _______ before crossing the busy intersection."',
          choiceOptions: [
            'should looks both ways',
            'should to look both ways',
            'should look both ways',
            'should looking both ways',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'My cousin should look both ways before crossing the busy intersection.',
          explanation: 'Never put "to" or "-s" after "should"; always use the base verb ("look").',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the question word order: "_______ when we visit the riverside clinic?"',
          choiceOptions: [
            'What time we should arrive',
            'What time should we arrive',
            'Should what time we arrive',
            'What time do we should arrive',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'What time should we arrive when we visit the riverside clinic?',
          explanation: 'In questions, "should" always comes before the subject ("should we arrive").',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate negative form: "You _______ fast near a school crosswalk."',
          choiceOptions: [
            'not should drive',
            'shouldn\'t drove',
            'shouldn\'t drive',
            'shouldn\'t to drive',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'You shouldn\'t drive fast near a school crosswalk.',
          explanation: 'Negative modal: shouldn\'t + base verb ("drive").',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the polite negative response: "Should we walk in this heavy rain?" — "_______"',
          choiceOptions: [
            'No, I don\'t think that\'s a good idea.',
            'Yes, you shouldn\'t.',
            'No, we should.',
            'I am feel like it.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'No, I don\'t think that\'s a good idea.',
          explanation: '"I don\'t think that\'s a good idea" is a polite way to refuse a suggestion.',
        ),
      ],
    ),

    // ==========================================
    // GAME 3B-4: VOCABULARY EXTENSION (TOWN SERVICES)
    // ==========================================
    'game_3b_4': const WordScrambleGameSpec(
      title: 'Game 3B-4: Vocabulary Extension',
      subtitle: 'Unit 3B • Extension Practice',
      instructions:
          'Unscramble 8 brand-new town service and errand words!',
      completionTitle: 'Town Services Master!',
      completionSubtitle:
          'You unscrambled all 8 extended town service and errand words!',
      items: [
        WordScrambleItem(
          targetWord: 'clinic',
          clue: 'A smaller local medical centre where you see a doctor or nurse',
          meaning: 'Local health centre',
          hint: '6 letters: c _ i _ i c',
          iconName: 'shield',
        ),
        WordScrambleItem(
          targetWord: 'laundry',
          clue: 'A service shop where clothes and blankets are washed and ironed',
          meaning: 'Clothes-washing shop or service',
          hint: '7 letters: l _ u _ d _ y',
          iconName: 'check',
        ),
        WordScrambleItem(
          targetWord: 'parcel',
          clue: 'A wrapped box or package sent through the post office',
          meaning: 'Wrapped package sent by mail',
          hint: '6 letters: p _ r _ e l',
          iconName: 'book',
        ),
        WordScrambleItem(
          targetWord: 'receipt',
          clue: 'The paper slip a cashier gives you to prove you paid for items',
          meaning: 'Printed proof of payment',
          hint: '7 letters (silent p): r _ c _ i _ t',
          iconName: 'check',
        ),
        WordScrambleItem(
          targetWord: 'stationery',
          clue: 'Notebooks, pens, rulers, and envelopes sold for school or office',
          meaning: 'Writing and office supplies',
          hint: '10 letters: s _ a _ i _ n _ r y',
          iconName: 'school',
        ),
        WordScrambleItem(
          targetWord: 'groceries',
          clue: 'Food and household goods you buy regularly at a supermarket',
          meaning: 'Everyday food and home supplies',
          hint: '9 letters: g _ o _ e _ i _ s',
          iconName: 'food',
        ),
        WordScrambleItem(
          targetWord: 'florist',
          clue: 'A shopkeeper or store that arranges and sells fresh flowers',
          meaning: 'Flower shop',
          hint: '7 letters: f _ o _ i _ t',
          iconName: 'star',
        ),
        WordScrambleItem(
          targetWord: 'barber',
          clue: 'A person whose shop cuts men\'s and boys\' hair in town',
          meaning: 'Hairdresser for short haircuts',
          hint: '6 letters: b _ r _ e r',
          iconName: 'person',
        ),
      ],
    ),
  },
  readAlongPassages: [
    ReadAlongPassageModel(
      id: 'read_3a_tourist_ask',
      unitId: '3A',
      title: 'Unit 3A Reading 1: Asking for Town Directions (Channy & Tourist)',
      characterName: 'Tourist',
      passageText:
          'Excuse me. Can you help me find the bank? It is my first time visiting Siem Reap. '
          'I just walked from the bus station near the night market, and I need directions. '
          'Should I go past the swimming pool and the shopping mall before the roundabout?',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_3a_channy_route',
      unitId: '3A',
      title: 'Unit 3A Reading 2: Giving Directions to the Bank (Pages 14–15)',
      characterName: 'Channy',
      passageText:
          'Sure! First, go around the central reservation and turn right when you see the swimming pool. '
          'Next, turn left at the corner and go straight along that road. You will see the shopping mall on your left and another road next to it. '
          'Just go past them. Then you will see a crossing and a roundabout in front of it. Go straight on and the bank will be on your right.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_3b_pharmacy',
      unitId: '3B',
      title: 'Unit 3B Reading 1: Medicine & Pharmacy Advice (Page 18, Activity 6)',
      characterName: 'Channy & Richard',
      passageText:
          'I want to buy some medicine, but the pharmacy is closed today. Where should I go? '
          'You should go to the hospital. First, go out of the school and turn right past the post office. '
          'Ok, I will do that. Thanks! You are very helpful.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_3b_birthday_advice',
      unitId: '3B',
      title: 'Unit 3B Reading 2: Birthday Gift & Shopping Mall Advice (Pages 16–17)',
      characterName: 'Kosal & Tim',
      passageText:
          'What should I do? It is almost Lynn\'s birthday, but I do not know what to get her. '
          'First, you should check what she likes nowadays. You shouldn\'t buy a teddy bear because she reads a lot. '
          'You should check the bookshop in the shopping mall. That is a great idea!',
      maxPoints: 10,
    ),
  ],
  unitTests: [
    // ==========================================
    // UNIT 3 — TEST 1
    // ==========================================
    UnitTestModel(
      id: 'test_unit_3_1',
      unitId: '3',
      title: 'Unit 3 — Test 1',
      description:
          'Covers Unit 3A & 3B textbook pages (Pages 13–18): Town places, map direction phrases & road features, polite direction questions, making and responding to suggestions with should/shouldn\'t, and town service nouns.',
      accessCode: '3011',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_3_1_1',
          prompt: '1. Rearrange Unit 3A Activity 3A #1: get / do / how / to / I / pagoda / the / ?',
          options: [
            'How I do get to the pagoda?',
            'How do I get to the pagoda?',
            'Do how I get to the pagoda?',
            'How get I do to the pagoda?',
          ],
          correctAnswer: 'How do I get to the pagoda?',
          correctIndex: 1,
          explanation: 'Unit 3A Page 14 Activity 3A #1: "How do I get to the pagoda?"',
        ),
        TestQuestionItem(
          id: 'g_3_1_2',
          prompt: '2. Complete Unit 3A Activity 3A #3: "Do you know where the hospital _______?"',
          options: ['are', 'is', 'do', 'does'],
          correctAnswer: 'is',
          correctIndex: 1,
          explanation:
              'In an indirect question, the verb "is" goes at the end: "Do you know where the hospital is?"',
        ),
        TestQuestionItem(
          id: 'g_3_1_3',
          prompt: '3. Complete Unit 3A Activity 3A #2: "Do you mind _______ me the way to the railway station, please?"',
          options: ['tell', 'tells', 'telling', 'told'],
          correctAnswer: 'telling',
          correctIndex: 2,
          explanation:
              'After "Do you mind", use verb + -ing ("telling").',
        ),
        TestQuestionItem(
          id: 'g_3_1_4',
          prompt: '4. Complete Unit 3A Activity 3A #5: "Can you help me _______ the museum?"',
          options: ['find', 'finding', 'found', 'finds'],
          correctAnswer: 'find',
          correctIndex: 0,
          explanation:
              'Activity 3A #5: "Can you help me find the museum?" (base verb after help me).',
        ),
        TestQuestionItem(
          id: 'g_3_1_5',
          prompt: '5. Complete the direction reply from Page 14: "Go straight _______ this road and you\'ll see the bus station _______ your right."',
          options: [
            'on / on',
            'at / in',
            'in / under',
            'between / into',
          ],
          correctAnswer: 'on / on',
          correctIndex: 0,
          explanation:
              'Activity 3B Example: "Go straight on this road ... on your right."',
        ),
        TestQuestionItem(
          id: 'g_3_1_6',
          prompt: '6. Correct the mistake from Unit 3B Activity 4 #1: "Where we should go?"',
          options: [
            'Where should we go?',
            'Where we goes should?',
            'Should where we go?',
            'Where do should we go?',
          ],
          correctAnswer: 'Where should we go?',
          correctIndex: 0,
          explanation: 'Activity 4 #1: Wh-word + should + subject + base verb.',
        ),
        TestQuestionItem(
          id: 'g_3_1_7',
          prompt: '7. Correct the mistake from Unit 3B Activity 4 #2: "Cheata should drink not coffee. It\'s midnight!"',
          options: [
            'Cheata not should drink coffee.',
            'Cheata shouldn\'t drink coffee.',
            'Cheata shouldn\'t drinks coffee.',
            'Cheata should doesn\'t drink coffee.',
          ],
          correctAnswer: 'Cheata shouldn\'t drink coffee.',
          correctIndex: 1,
          explanation:
              'Activity 4 #2: Negative is "shouldn\'t (should not) + base verb".',
        ),
        TestQuestionItem(
          id: 'g_3_1_8',
          prompt: '8. Complete Unit 3B Activity 4 #3: "Bora shouldn\'t _______ his motorbike to his hometown because it\'s too far."',
          options: ['rode', 'rides', 'ride', 'riding'],
          correctAnswer: 'ride',
          correctIndex: 2,
          explanation:
              'Activity 4 #3: Always use the base verb ("ride") after "shouldn\'t".',
        ),
        TestQuestionItem(
          id: 'g_3_1_9',
          prompt: '9. Complete Unit 3B Activity 4 #4: "Should she _______ swimming every day?"',
          options: ['goes', 'go', 'going', 'went'],
          correctAnswer: 'go',
          correctIndex: 1,
          explanation:
              'Activity 4 #4: Never add -s after "should" -> "Should she go swimming every day?"',
        ),
        TestQuestionItem(
          id: 'g_3_1_10',
          prompt: '10. Which expression in Unit 3B Activity 5B is a POSITIVE response to a suggestion?',
          options: [
            'No, thank you.',
            'I don\'t feel like it.',
            'That\'s a great idea.',
            'I don\'t think that\'s a good idea.',
          ],
          correctAnswer: 'That\'s a great idea.',
          correctIndex: 2,
          explanation:
              'Activity 5B positive responses include "Ok, I will do that.", "I know that. Don\'t worry.", and "That\'s a great idea."',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_3_1_1',
          prompt: '1. Which place on Page 13 has cheap clothes stalls and street food in the evening?',
          options: [
            'night market',
            'post office',
            'railway station',
            'hospital',
          ],
          correctAnswer: 'night market',
          correctIndex: 0,
          explanation: 'Unit 3A Page 13 Example & 3B Activity 2 #2: "night market".',
        ),
        TestQuestionItem(
          id: 'v_3_1_2',
          prompt: '2. Where do trains arrive and pick up passengers (Page 13 #8)?',
          options: [
            'bus station',
            'railway station',
            'supermarket',
            'shopping mall',
          ],
          correctAnswer: 'railway station',
          correctIndex: 1,
          explanation: 'Unit 3A Page 13 #8 & 3B Page 16 #2: "railway station".',
        ),
        TestQuestionItem(
          id: 'v_3_1_3',
          prompt: '3. On the Page 13 map, what do we call the circular road junction at #11?',
          options: ['bridge', 'crossing', 'roundabout', 'turn around'],
          correctAnswer: 'roundabout',
          correctIndex: 2,
          explanation: 'Unit 3A Page 13 Activity 2A #11: "roundabout".',
        ),
        TestQuestionItem(
          id: 'v_3_1_4',
          prompt: '4. What is the divider strip down the middle of the road at #8 on the Page 13 map called?',
          options: [
            'roundabout',
            'central reservation',
            'bridge',
            'traffic lights',
          ],
          correctAnswer: 'central reservation',
          correctIndex: 1,
          explanation: 'Unit 3A Page 13 Activity 2A #8: "central reservation".',
        ),
        TestQuestionItem(
          id: 'v_3_1_5',
          prompt: '5. What are the white stripes painted across the road at #10 on the Page 13 map called?',
          options: ['crossing', 'bridge', 'traffic lights', 'go past'],
          correctAnswer: 'crossing',
          correctIndex: 0,
          explanation: 'Unit 3A Page 13 Activity 2A #10: "crossing".',
        ),
        TestQuestionItem(
          id: 'v_3_1_6',
          prompt: '6. On Page 16 Picture 1, which place in town does a "statue" belong to?',
          options: ['museum', 'post office', 'pharmacy', 'bus station'],
          correctAnswer: 'museum',
          correctIndex: 0,
          explanation: 'Unit 3B Page 16 Activity 1A Example: statue → museum.',
        ),
        TestQuestionItem(
          id: 'v_3_1_7',
          prompt: '7. On Page 16 Picture 9, which place in town does an "envelope" belong to?',
          options: [
            'post office',
            'railway station',
            'swimming pool',
            'night market',
          ],
          correctAnswer: 'post office',
          correctIndex: 0,
          explanation: 'Unit 3B Page 16 Picture 9: envelope → post office.',
        ),
        TestQuestionItem(
          id: 'v_3_1_8',
          prompt: '8. Complete Unit 3B Activity 6B: "I want to buy some _______, but the pharmacy is closed."',
          options: ['medicine', 'statues', 'envelopes', 'tickets'],
          correctAnswer: 'medicine',
          correctIndex: 0,
          explanation: 'Unit 3B Page 18 Activity 6B: You buy medicine at a pharmacy or hospital.',
        ),
        TestQuestionItem(
          id: 'v_3_1_9',
          prompt: '9. In Unit 3B Activity 2 #1, Richard feels unwell, so he says: "I should _______ home and rest."',
          options: ['return', 'buy', 'swim', 'drive'],
          correctAnswer: 'return',
          correctIndex: 0,
          explanation: 'Unit 3B Page 16 Activity 2 #1: "I should return home and rest."',
        ),
        TestQuestionItem(
          id: 'v_3_1_10',
          prompt: '10. Which expression in Unit 3B Activity 5B means you do NOT want to do a suggestion?',
          options: [
            'Ok, I will do that.',
            'I don\'t feel like it.',
            'That\'s a great idea.',
            'I know that. Don\'t worry.',
          ],
          correctAnswer: 'I don\'t feel like it.',
          correctIndex: 1,
          explanation: '"I don\'t feel like it." is a negative suggestion response.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_3_1_1',
          word: 'roundabout',
          phoneticHint: 'Map #11 — Circular road junction',
          imagePaths: ['assets/starter_images/u3_directions.jpg'],
        ),
        VocabWord(
          id: 'p_3_1_2',
          word: 'supermarket',
          phoneticHint: 'Town place — Large grocery shop',
          imagePaths: ['assets/starter_images/u3_places.jpg'],
        ),
        VocabWord(
          id: 'p_3_1_3',
          word: 'pharmacy',
          phoneticHint: 'Shop where you buy medicine',
          imagePaths: ['assets/starter_images/u3_around_town.jpg'],
        ),
        VocabWord(
          id: 'p_3_1_4',
          word: 'medicine',
          phoneticHint: 'Bought when you are unwell',
          imagePaths: ['assets/starter_images/u3_around_town.jpg'],
        ),
        VocabWord(
          id: 'p_3_1_5',
          word: 'suggestion',
          phoneticHint: 'An idea made using should',
          imagePaths: ['assets/starter_images/u3_suggestions.jpg'],
        ),
      ],
    ),

    // ==========================================
    // UNIT 3 — TEST 2
    // ==========================================
    UnitTestModel(
      id: 'test_unit_3_2',
      unitId: '3',
      title: 'Unit 3 — Test 2',
      description:
          'Extension test for Unit 3: Indirect direction questions, route prepositions, should/shouldn\'t advice in fresh scenarios, and extended town & street vocabulary.',
      accessCode: '3021',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_3_2_1',
          prompt: '1. Choose the indirect question that is 100% grammatically CORRECT:',
          options: [
            'Could you tell me where is the nearest ATM?',
            'Could you tell me where the nearest ATM is?',
            'Could you tell me where does the nearest ATM be?',
            'Could you telling me where the nearest ATM is?',
          ],
          correctAnswer: 'Could you tell me where the nearest ATM is?',
          correctIndex: 1,
          explanation:
              'In indirect questions ("Could you tell me..."), the subject ("the nearest ATM") comes before the verb ("is").',
        ),
        TestQuestionItem(
          id: 'g_3_2_2',
          prompt: '2. "Excuse me, do you mind _______ me how to get to the riverfront?"',
          options: ['show', 'to show', 'showing', 'showed'],
          correctAnswer: 'showing',
          correctIndex: 2,
          explanation:
              'The polite phrase "Do you mind..." is always followed by verb + -ing ("showing").',
        ),
        TestQuestionItem(
          id: 'g_3_2_3',
          prompt: '3. Walk _______ the main avenue until you reach the traffic lights, then walk _______ the footbridge.',
          options: [
            'along / across',
            'under / between',
            'into / among',
            'from / during',
          ],
          correctAnswer: 'along / across',
          correctIndex: 0,
          explanation:
              '"Walk along" means follow the length of a street; "walk across" means go from one side of a bridge to the other.',
        ),
        TestQuestionItem(
          id: 'g_3_2_4',
          prompt: '4. "Do you know what time _______ on Sundays?"',
          options: [
            'does the city library open',
            'the city library opens',
            'opens the city library',
            'is opening the city library',
          ],
          correctAnswer: 'the city library opens',
          correctIndex: 1,
          explanation:
              'Indirect questions drop "does" and use normal statement word order with 3rd-person -s ("the city library opens").',
        ),
        TestQuestionItem(
          id: 'g_3_2_5',
          prompt: '5. Which sentence gives advice using "should" or "shouldn\'t" WITHOUT any grammar mistake?',
          options: [
            'Cyclists should to wear bright clothes at night.',
            'Cyclists shouldn\'t rides on the narrow pavement.',
            'Cyclists should check their brakes before riding in traffic.',
            'Should cyclists checking their brakes every week?',
          ],
          correctAnswer: 'Cyclists should check their brakes before riding in traffic.',
          correctIndex: 2,
          explanation:
              '"should" and "shouldn\'t" are followed directly by the base verb ("check"), without "to", "-s", or "-ing".',
        ),
        TestQuestionItem(
          id: 'g_3_2_6',
          prompt: '6. "I have a terrible toothache." — "You _______ eat sweet snacks, and you _______ see a dentist today."',
          options: [
            'should / shouldn\'t',
            'shouldn\'t / should',
            'shouldn\'t to / should',
            'don\'t should / should',
          ],
          correctAnswer: 'shouldn\'t / should',
          correctIndex: 1,
          explanation:
              'Use "shouldn\'t" to advise against eating sweets, and "should" to recommend seeing a dentist.',
        ),
        TestQuestionItem(
          id: 'g_3_2_7',
          prompt: '7. Complete the question: "Which bus _______ to get to the national stadium?"',
          options: [
            'we should take',
            'should we take',
            'should we taking',
            'do we should take',
          ],
          correctAnswer: 'should we take',
          correctIndex: 1,
          explanation:
              'Question word order with modals: Wh-phrase + should + subject + base verb ("Which bus should we take?").',
        ),
        TestQuestionItem(
          id: 'g_3_2_8',
          prompt: '8. When you exit the station, don\'t turn left; go _______ past the bakery and take the _______ turning on your right.',
          options: [
            'straight / second',
            'straightly / two',
            'around / twice',
            'right / two',
          ],
          correctAnswer: 'straight / second',
          correctIndex: 0,
          explanation:
              '"Go straight past..." and ordinal numbers ("the first/second/third turning") are used in directions.',
        ),
        TestQuestionItem(
          id: 'g_3_2_9',
          prompt: '9. "Should we take a taxi in this heavy traffic?" — "_______ It\'s much faster to walk across the park."',
          options: [
            'That\'s a great idea!',
            'Ok, I will do that.',
            'I don\'t think that\'s a good idea.',
            'Yes, we should take.',
          ],
          correctAnswer: 'I don\'t think that\'s a good idea.',
          correctIndex: 2,
          explanation:
              'Since walking is faster than sitting in traffic, the speaker politely disagrees with taking a taxi.',
        ),
        TestQuestionItem(
          id: 'g_3_2_10',
          prompt: '10. Spot the error: "Can you tell me how far is the harbour from the town square?"',
          options: [
            'Change "is the harbour" to "the harbour is"',
            'Change "tell me" to "telling me"',
            'Change "how far" to "what far"',
            'No error',
          ],
          correctAnswer: 'Change "is the harbour" to "the harbour is"',
          correctIndex: 0,
          explanation:
              'After "Can you tell me...", use indirect question word order: "how far the harbour is".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_3_2_1',
          prompt: '1. If you miss the last coach at the _______, you will have to wait until tomorrow morning to travel to Kampong Cham.',
          options: ['swimming pool', 'bus station', 'post office', 'pharmacy'],
          correctAnswer: 'bus station',
          correctIndex: 1,
          explanation:
              'Long-distance buses and coaches depart from the "bus station" (Unit 3A).',
        ),
        TestQuestionItem(
          id: 'v_3_2_2',
          prompt: '2. When you drive into the circular _______, slow down and give way to cars before taking your exit road.',
          options: ['bridge', 'crossing', 'roundabout', 'envelope'],
          correctAnswer: 'roundabout',
          correctIndex: 2,
          explanation:
              'A "roundabout" (Unit 3A) is a circular road junction where traffic moves in one direction around a central island.',
        ),
        TestQuestionItem(
          id: 'v_3_2_3',
          prompt: '3. Because you drove too far and passed the cinema, you need to _______ and go back the opposite way.',
          options: ['turn around', 'go straight on', 'take the third right', 'rest'],
          correctAnswer: 'turn around',
          correctIndex: 0,
          explanation:
              '"turn around" (Unit 3A) means reverse direction and go back the way you came.',
        ),
        TestQuestionItem(
          id: 'v_3_2_4',
          prompt: '4. There is a grassy _______ down the middle of the boulevard, so cars cannot cross directly into the opposite lane.',
          options: ['traffic light', 'shopping mall', 'night market', 'central reservation'],
          correctAnswer: 'central reservation',
          correctIndex: 3,
          explanation:
              'A "central reservation" (Unit 3A) is the strip separating opposite lanes of traffic.',
        ),
        TestQuestionItem(
          id: 'v_3_2_5',
          prompt: '5. Before putting the birthday card into the postbox, remember to write the address clearly on the front of the _______.',
          options: ['statue', 'envelope', 'medicine', 'snack'],
          correctAnswer: 'envelope',
          correctIndex: 1,
          explanation:
              'An "envelope" (Unit 3B) holds a letter or card sent through the post office.',
        ),
        TestQuestionItem(
          id: 'v_3_2_6',
          prompt: '6. My younger brother has a painful cavity in his back tooth, so my mother took him to see the _______.',
          options: ['monk', 'tourist', 'dentist', 'baker'],
          correctAnswer: 'dentist',
          correctIndex: 2,
          explanation:
              'A "dentist" (Unit 3B) is a doctor who examines and treats teeth.',
        ),
        TestQuestionItem(
          id: 'v_3_2_7',
          prompt: '7. A person who is walking along the street rather than driving a car or riding a motorbike is a _______.',
          options: ['pedestrian', 'pharmacist', 'passenger', 'mechanic'],
          correctAnswer: 'pedestrian',
          correctIndex: 0,
          explanation:
              'A "pedestrian" is someone travelling on foot along a pavement or crosswalk.',
        ),
        TestQuestionItem(
          id: 'v_3_2_8',
          prompt: '8. If we walk through the narrow lane behind the school instead of the main road, it is a five-minute _______.',
          options: ['roundabout', 'pavement', 'junction', 'shortcut'],
          correctAnswer: 'shortcut',
          correctIndex: 3,
          explanation:
              'A "shortcut" is a quicker, shorter way of getting to a place.',
        ),
        TestQuestionItem(
          id: 'v_3_2_9',
          prompt: '9. The doctor wrote a _______ so that I could collect the right cough syrup from the local pharmacy.',
          options: ['direction', 'prescription', 'suggestion', 'reservation'],
          correctAnswer: 'prescription',
          correctIndex: 1,
          explanation:
              'A "prescription" is an official note from a doctor authorising medicine at a pharmacy.',
        ),
        TestQuestionItem(
          id: 'v_3_2_10',
          prompt: '10. The ancient stone _______ in the national exhibition hall was carved more than eight hundred years ago.',
          options: ['train', 'snack', 'statue', 'envelope'],
          correctAnswer: 'statue',
          correctIndex: 2,
          explanation:
              'A "statue" (Unit 3B) is a carved or sculpted figure displayed in a museum or temple.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_3_2_1',
          word: 'pedestrian',
          phoneticHint: '4 syllables: pe-DES-tri-an (person walking)',
          imagePaths: ['assets/starter_images/u3_directions.jpg'],
        ),
        VocabWord(
          id: 'p_3_2_2',
          word: 'destination',
          phoneticHint: '4 syllables: des-ti-NA-tion',
          imagePaths: ['assets/starter_images/u3_places.jpg'],
        ),
        VocabWord(
          id: 'p_3_2_3',
          word: 'neighbourhood',
          phoneticHint: '3 syllables: NEIGH-bour-hood',
          imagePaths: ['assets/starter_images/u3_around_town.jpg'],
        ),
        VocabWord(
          id: 'p_3_2_4',
          word: 'landmark',
          phoneticHint: '2 syllables: LAND-mark',
          imagePaths: ['assets/starter_images/unit3a_cover.jpg'],
        ),
        VocabWord(
          id: 'p_3_2_5',
          word: 'appointment',
          phoneticHint: '3 syllables: ap-POINT-ment',
          imagePaths: ['assets/starter_images/unit3b_cover.jpg'],
        ),
      ],
    ),
  ],
);
