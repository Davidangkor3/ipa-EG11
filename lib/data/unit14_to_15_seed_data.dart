import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import '../screens/unit_games_screens.dart';

/// Complete seed bundle for:
/// - Unit 14A (Book Pages 75–77): "LET'S GO CAMPING!"
/// - Unit 14B (Book Pages 78–80): "LET'S GO CAMPING!"
/// - Unit 15A (Book Pages 81–83): "I'LL HELP YOU!"
/// - Unit 15B (Book Pages 84–86): "I'LL HELP YOU!"
final UnitSeedBundle kUnit14To15SeedBundle = UnitSeedBundle(
  units: [
    BookUnitConfig(
      unitId: '14A',
      title: 'Unit 14A — Let\'s Go Camping!',
      subtitle:
          'Lesson A (Book Pages 75–77): Camping equipment vocabulary, Richard & Somnang\'s Mondulkiri camping trip, Channy & Leakhana\'s text messages, "already" vs "not... yet" with have/have got, and offering & accepting help.',
      pdfPageRange: 'Book Pages 75–77',
      coverImagePath: 'assets/starter_images/unit14a_cover.jpg',
      aims: [
        'Identify 10 essential camping items (tent, sleeping bag, gas stove, cooking pots, torch, batteries, mosquito repellent, map, walking boots, pocket knife).',
        'Use "already" and "not ... yet" with "have" and "have got" to talk about what you have or still need.',
        'Use polite phrases to offer help ("Why don\'t I...?", "Do you want me to...?", "Shall I...?") and accept or decline offers.',
      ],
    ),
    BookUnitConfig(
      unitId: '14B',
      title: 'Unit 14B — Let\'s Go Camping!',
      subtitle:
          'Lesson B (Book Pages 78–80): 12 pre-camping preparation jobs, Richard\'s family checklist (Vicki, Tim, Lynn), the present perfect with regular V3 verbs, and choosing between present perfect and past simple.',
      pdfPageRange: 'Book Pages 78–80',
      coverImagePath: 'assets/starter_images/unit14b_cover.jpg',
      aims: [
        'Talk about things people have to do before a camping trip (pack the bags, book a campsite, plan the route, check the car, etc.).',
        'Make positive, negative, and question sentences in the present perfect with have/has + regular verb 3 (V3).',
        'Use the past simple when thinking about a specific past time, and the present perfect when thinking about the result now.',
      ],
    ),
    BookUnitConfig(
      unitId: '15A',
      title: 'Unit 15A — I\'ll Help You!',
      subtitle:
          'Lesson A (Book Pages 81–83): 10 helpful action verbs (pass, get, promise, lend, borrow, help, bring, give, show, buy), verbs with two objects (indirect object + direct object), and rewriting with "to" or "for".',
      pdfPageRange: 'Book Pages 81–83',
      coverImagePath: 'assets/starter_images/unit15a_cover.jpg',
      aims: [
        'Use 10 everyday verbs for sharing and helping (pass, get, promise, lend, borrow, help, bring, give, show, buy).',
        'Build sentences with two objects: verb + indirect object (person) + direct object (thing).',
        'Rewrite two-object sentences using "to" or "for" when the direct object comes before the indirect object.',
      ],
    ),
    BookUnitConfig(
      unitId: '15B',
      title: 'Unit 15B — I\'ll Help You!',
      subtitle:
          'Lesson B (Book Pages 84–86): Matching problems to helpful responses, Mondulkiri trip conversations (Tim, Kosal, Lynn, Richard, Vicki, Leakhana, Somnang), and "will / won\'t" for immediate future decisions.',
      pdfPageRange: 'Book Pages 84–86',
      coverImagePath: 'assets/starter_images/unit15b_cover.jpg',
      aims: [
        'Match everyday problems to helpful responses using verbs with two objects.',
        'Use "will" (\'ll) to express immediate future decisions and offers made at the time of speaking.',
        'Use negative "won\'t" (will not) accurately in positive and negative future responses.',
      ],
    ),
  ],
  categories: [
    // =========================================================================
    // UNIT 14A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-14a-camping-gear',
      name: '14A: Essential Camping Gear',
      bookName: 'Unit 14A',
      description:
          'Unit 14A (Pages 75–77): Core camping items from Activity 1 and Channy & Leakhana\'s packing list.',
      coverImagePath: 'assets/starter_images/u14a_1.jpg',
      accessCode: '1401',
      words: [
        VocabWord(
          id: 'w-14a-1',
          word: 'tent',
          phoneticHint: 'Portable shelter you sleep inside (Your dad\'s already got a tent)',
          imagePaths: ['assets/starter_images/u14a_1.jpg'],
        ),
        VocabWord(
          id: 'w-14a-2',
          word: 'sleeping bag',
          phoneticHint: 'Warm padded bag for sleeping outdoors',
          imagePaths: ['assets/starter_images/u14a_1.jpg'],
        ),
        VocabWord(
          id: 'w-14a-3',
          word: 'gas stove',
          phoneticHint: 'Small portable cooker for making hot food at camp',
          imagePaths: ['assets/starter_images/u14a_1.jpg'],
        ),
        VocabWord(
          id: 'w-14a-4',
          word: 'cooking pots',
          phoneticHint: 'Metal pots used to cook meals on a gas stove',
          imagePaths: ['assets/starter_images/u14a_1.jpg'],
        ),
        VocabWord(
          id: 'w-14a-5',
          word: 'torch',
          phoneticHint: 'Hand-held electric light for seeing at night',
          imagePaths: ['assets/starter_images/u14a_1.jpg'],
        ),
        VocabWord(
          id: 'w-14a-6',
          word: 'batteries',
          phoneticHint: 'Power cells (Oh don\'t buy batteries! We\'ve already got a lot)',
          imagePaths: ['assets/starter_images/u14a_1.jpg'],
        ),
        VocabWord(
          id: 'w-14a-7',
          word: 'mosquito repellent',
          phoneticHint: 'Spray or lotion that keeps mosquitoes away',
          imagePaths: ['assets/starter_images/u14a_1.jpg'],
        ),
        VocabWord(
          id: 'w-14a-8',
          word: 'walking boots',
          phoneticHint: 'Strong shoes for hiking (Channy\'s friend\'s family has a shoe shop)',
          imagePaths: ['assets/starter_images/unit14a_cover.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-14a-trip-planning',
      name: '14A: Trip Tools & Offers',
      bookName: 'Unit 14A',
      description:
          'Unit 14A (Pages 75–77): Navigation tools, "already / yet", and offering to help.',
      coverImagePath: 'assets/starter_images/u14a_2.jpg',
      accessCode: '1402',
      words: [
        VocabWord(
          id: 'w-14a-9',
          word: 'map',
          phoneticHint: 'Drawing of roads and trails (Richard hasn\'t got a map of Mondulkiri yet)',
          imagePaths: ['assets/starter_images/u14a_2.jpg'],
        ),
        VocabWord(
          id: 'w-14a-10',
          word: 'pocket knife',
          phoneticHint: 'Small folding knife useful when camping',
          imagePaths: ['assets/starter_images/u14a_2.jpg'],
        ),
        VocabWord(
          id: 'w-14a-11',
          word: 'already',
          phoneticHint: 'Used to say we have something from before so we don\'t need it now',
          imagePaths: ['assets/starter_images/u14a_2.jpg'],
        ),
        VocabWord(
          id: 'w-14a-12',
          word: 'yet',
          phoneticHint: 'Used in questions and negatives for things we don\'t have now',
          imagePaths: ['assets/starter_images/u14a_2.jpg'],
        ),
        VocabWord(
          id: 'w-14a-13',
          word: 'Mondulkiri',
          phoneticHint: 'Cambodian province where Richard invited Somnang\'s family to camp',
          imagePaths: ['assets/starter_images/unit14a_cover.jpg'],
        ),
        VocabWord(
          id: 'w-14a-14',
          word: 'university',
          phoneticHint: 'Channy offers to buy a torch and map on her way home from here',
          imagePaths: ['assets/starter_images/u14a_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 14B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-14b-car-route',
      name: '14B: Trip & Car Preparations',
      bookName: 'Unit 14B',
      description:
          'Unit 14B (Pages 78–80): Tasks to get the bags, car, and campsite ready before leaving.',
      coverImagePath: 'assets/starter_images/u14b_1.jpg',
      accessCode: '1411',
      words: [
        VocabWord(
          id: 'w-14b-1',
          word: 'pack the bags',
          phoneticHint: 'Put clothes and gear into bags (Mum\'s already packed the bags)',
          imagePaths: ['assets/starter_images/u14b_1.jpg'],
        ),
        VocabWord(
          id: 'w-14b-2',
          word: 'book a campsite',
          phoneticHint: 'Reserve a camping space in advance (booked ten minutes ago)',
          imagePaths: ['assets/starter_images/u14b_1.jpg'],
        ),
        VocabWord(
          id: 'w-14b-3',
          word: 'plan the route',
          phoneticHint: 'Choose the roads and stops on a map (I\'ve planned a route)',
          imagePaths: ['assets/starter_images/u14b_1.jpg'],
        ),
        VocabWord(
          id: 'w-14b-4',
          word: 'check the car',
          phoneticHint: 'Inspect the engine and tyres (Has Tim checked the car yet?)',
          imagePaths: ['assets/starter_images/u14b_1.jpg'],
        ),
        VocabWord(
          id: 'w-14b-5',
          word: 'fill the car up',
          phoneticHint: 'Put petrol/fuel into the car tank before a long drive',
          imagePaths: ['assets/starter_images/u14b_1.jpg'],
        ),
        VocabWord(
          id: 'w-14b-6',
          word: 'load the car',
          phoneticHint: 'Put the packed bags into the car trunk (I haven\'t loaded the car)',
          imagePaths: ['assets/starter_images/unit14b_cover.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-14b-home-checks',
      name: '14B: Home, Phone & Departure',
      bookName: 'Unit 14B',
      description:
          'Unit 14B (Pages 78–80): Checking the house, phone, weather, food, and departure time.',
      coverImagePath: 'assets/starter_images/u14b_2.jpg',
      accessCode: '1412',
      words: [
        VocabWord(
          id: 'w-14b-7',
          word: 'charge the phone',
          phoneticHint: 'Plug phone into power (Lynn hasn\'t charged the phones yet)',
          imagePaths: ['assets/starter_images/u14b_2.jpg'],
        ),
        VocabWord(
          id: 'w-14b-8',
          word: 'weather forecast',
          phoneticHint: 'Report telling if it will rain or be sunny (listen to the weather forecast)',
          imagePaths: ['assets/starter_images/u14b_2.jpg'],
        ),
        VocabWord(
          id: 'w-14b-9',
          word: 'call the neighbours',
          phoneticHint: 'Phone people living next door (Vicki, have you called the neighbours?)',
          imagePaths: ['assets/starter_images/u14b_2.jpg'],
        ),
        VocabWord(
          id: 'w-14b-10',
          word: 'close the windows',
          phoneticHint: 'Shut all house windows safely before going away',
          imagePaths: ['assets/starter_images/u14b_2.jpg'],
        ),
        VocabWord(
          id: 'w-14b-11',
          word: 'prepare lunch',
          phoneticHint: 'Make sandwiches and food to eat on the trip',
          imagePaths: ['assets/starter_images/u14b_2.jpg'],
        ),
        VocabWord(
          id: 'w-14b-12',
          word: 'set off',
          phoneticHint: 'Start a journey (decide what time to set off)',
          imagePaths: ['assets/starter_images/unit14b_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 15A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-15a-word-chain-1',
      name: '15A: Sharing & Lending Verbs',
      bookName: 'Unit 15A',
      description:
          'Unit 15A (Pages 81–83): Verbs from the Activity 1A word chain for sharing and helping.',
      coverImagePath: 'assets/starter_images/u15a_1.jpg',
      accessCode: '1501',
      words: [
        VocabWord(
          id: 'w-15a-1',
          word: 'pass',
          phoneticHint: 'Hand something nearby to someone (Can you pass me some salt please?)',
          imagePaths: ['assets/starter_images/u15a_1.jpg'],
        ),
        VocabWord(
          id: 'w-15a-2',
          word: 'lend',
          phoneticHint: 'Give something temporarily (Leakhana lends Dara some money)',
          imagePaths: ['assets/starter_images/u15a_1.jpg'],
        ),
        VocabWord(
          id: 'w-15a-3',
          word: 'borrow',
          phoneticHint: 'Take and use something for a short time, then return it',
          imagePaths: ['assets/starter_images/u15a_1.jpg'],
        ),
        VocabWord(
          id: 'w-15a-4',
          word: 'promise',
          phoneticHint: 'Say for sure you will do or give something (He promised me a new phone)',
          imagePaths: ['assets/starter_images/u15a_1.jpg'],
        ),
        VocabWord(
          id: 'w-15a-5',
          word: 'show',
          phoneticHint: 'Let someone look at something (Let me show you my new bicycle)',
          imagePaths: ['assets/starter_images/u15a_1.jpg'],
        ),
        VocabWord(
          id: 'w-15a-6',
          word: 'bring',
          phoneticHint: 'Carry something to someone (Tim will bring her a cartoon book)',
          imagePaths: ['assets/starter_images/unit15a_cover.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-15a-word-chain-2',
      name: '15A: Giving & Two Objects',
      bookName: 'Unit 15A',
      description:
          'Unit 15A (Pages 81–83): Remaining word-chain verbs and two-object grammar terms.',
      coverImagePath: 'assets/starter_images/u15a_2.jpg',
      accessCode: '1502',
      words: [
        VocabWord(
          id: 'w-15a-7',
          word: 'give',
          phoneticHint: 'Hand over as a gift or test (The teacher gives students a test)',
          imagePaths: ['assets/starter_images/u15a_2.jpg'],
        ),
        VocabWord(
          id: 'w-15a-8',
          word: 'get',
          phoneticHint: 'Fetch or obtain for someone (Tim gets Lynn a book)',
          imagePaths: ['assets/starter_images/u15a_2.jpg'],
        ),
        VocabWord(
          id: 'w-15a-9',
          word: 'buy',
          phoneticHint: 'Pay money to get something (My grandmother buys me a bicycle)',
          imagePaths: ['assets/starter_images/u15a_2.jpg'],
        ),
        VocabWord(
          id: 'w-15a-10',
          word: 'help',
          phoneticHint: 'Make things easier for someone (My mother always helps me out)',
          imagePaths: ['assets/starter_images/u15a_2.jpg'],
        ),
        VocabWord(
          id: 'w-15a-11',
          word: 'indirect object',
          phoneticHint: 'Usually a person receiving the thing (e.g. Dara, me, him)',
          imagePaths: ['assets/starter_images/u15a_2.jpg'],
        ),
        VocabWord(
          id: 'w-15a-12',
          word: 'direct object',
          phoneticHint: 'Usually an object or thing (e.g. some money, a bicycle, flowers)',
          imagePaths: ['assets/starter_images/unit15a_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 15B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-15b-camping-items',
      name: '15B: Camping Helpers & Gear',
      bookName: 'Unit 15B',
      description:
          'Unit 15B (Pages 84–86): Items from Tim, Kosal, Lynn, Richard, Vicki, Leakhana & Somnang\'s trip.',
      coverImagePath: 'assets/starter_images/u15b_1.jpg',
      accessCode: '1511',
      words: [
        VocabWord(
          id: 'w-15b-1',
          word: 'power bank',
          phoneticHint: 'Portable battery charger (Tim lends Kosal his power bank)',
          imagePaths: ['assets/starter_images/u15b_1.jpg'],
        ),
        VocabWord(
          id: 'w-15b-2',
          word: 'instructions',
          phoneticHint: 'Step-by-step guide (Richard shows Lynn tent instructions)',
          imagePaths: ['assets/starter_images/u15b_1.jpg'],
        ),
        VocabWord(
          id: 'w-15b-3',
          word: 'sunglasses',
          phoneticHint: 'Dark glasses for sunny drives (Somnang asks Leakhana for his)',
          imagePaths: ['assets/starter_images/u15b_1.jpg'],
        ),
        VocabWord(
          id: 'w-15b-4',
          word: 'trunk',
          phoneticHint: 'Storage space at the back of a car where the other bag is',
          imagePaths: ['assets/starter_images/u15b_1.jpg'],
        ),
        VocabWord(
          id: 'w-15b-5',
          word: 'food boxes',
          phoneticHint: 'Containers Leakhana is unpacking at the campsite',
          imagePaths: ['assets/starter_images/u15b_1.jpg'],
        ),
        VocabWord(
          id: 'w-15b-6',
          word: 'bottle of water',
          phoneticHint: 'Drink (Kosal asks his mum to pass them two bottles)',
          imagePaths: ['assets/starter_images/unit15b_cover.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-15b-will-responses',
      name: '15B: Immediate Decisions (Will / Won\'t)',
      bookName: 'Unit 15B',
      description:
          'Unit 15B (Pages 84–86): Words for immediate offers, promises, and Activity 5 gap-fills.',
      coverImagePath: 'assets/starter_images/u15b_2.jpg',
      accessCode: '1512',
      words: [
        VocabWord(
          id: 'w-15b-7',
          word: 'won\'t',
          phoneticHint: 'Short form of "will not" (Okay. I won\'t wake you up early)',
          imagePaths: ['assets/starter_images/u15b_2.jpg'],
        ),
        VocabWord(
          id: 'w-15b-8',
          word: 'disturb',
          phoneticHint: 'Interrupt someone who is busy or studying (I won\'t disturb her)',
          imagePaths: ['assets/starter_images/u15b_2.jpg'],
        ),
        VocabWord(
          id: 'w-15b-9',
          word: 'wake up',
          phoneticHint: 'Stop sleeping (I don\'t have school tomorrow -> I won\'t wake you up)',
          imagePaths: ['assets/starter_images/u15b_2.jpg'],
        ),
        VocabWord(
          id: 'w-15b-10',
          word: 'medicine',
          phoneticHint: 'Remedy for a bad headache (I\'ll get you some medicine)',
          imagePaths: ['assets/starter_images/u15b_2.jpg'],
        ),
        VocabWord(
          id: 'w-15b-11',
          word: 'snacks',
          phoneticHint: 'Light food between meals (I\'m so hungry -> I\'ll bring you some snacks)',
          imagePaths: ['assets/starter_images/u15b_2.jpg'],
        ),
        VocabWord(
          id: 'w-15b-12',
          word: 'take turns',
          phoneticHint: 'Share a job one after another (Richard offers to take turns driving)',
          imagePaths: ['assets/starter_images/unit15b_cover.jpg'],
        ),
      ],
    ),
  ],
  games: [
    // =========================================================================
    // UNIT 14A GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_14a_1',
      unitId: '14A',
      gameNumber: 1,
      title: 'Game 14A-1: Already Got vs Haven\'t Got Yet Sorter',
      pdfReference: 'Unit 14A • Book Pages 75–77, Activities 2C, 4 & 5',
      description:
          'Sort camping sentences into "Already Got ✓ (Don\'t need now)" or "Not Yet ✗ (Still need to get)"!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_14a_2',
      unitId: '14A',
      gameNumber: 2,
      title: 'Game 14A-2: Channy & Somnang Camping Detective',
      pdfReference: 'Unit 14A • Book Pages 75–77, Activities 1, 2 & 4',
      description:
          'Solve clues about camping gear, already vs yet meanings, and Channy & Leakhana\'s offers of help!',
      icon: Icons.hiking_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_14a_3',
      unitId: '14A',
      gameNumber: 3,
      title: 'Game 14A-3: Grammar Extension',
      pdfReference: 'Grammar Extension (Unit 14A: Already, Yet & Polite Offers)',
      description:
          'Build and fix fresh sentences with already/yet and polite offers for outdoor trips!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_14a_4',
      unitId: '14A',
      gameNumber: 4,
      title: 'Game 14A-4: Vocabulary Extension',
      pdfReference: 'Vocabulary Extension (Unit 14A: Outdoor Gear & Hiking)',
      description:
          'Unscramble 8 fresh outdoor and hiking gear words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_14a_5',
      unitId: '14A',
      gameNumber: 5,
      title: 'Game 14A-5: Read-Along Voice Accuracy (Channy & Mum)',
      pdfReference: 'Unit 14A • Book Pages 76–77 (2 Passages • Accuracy % + pts)',
      description:
          'Read Channy & Leakhana\'s camping chat and checklist aloud with voice recognition!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 14B GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_14b_1',
      unitId: '14B',
      gameNumber: 1,
      title: 'Game 14B-1: Present Perfect vs Past Simple Sorter',
      pdfReference: 'Unit 14B • Book Pages 78–80, Activities 3A & 4',
      description:
          'Sort sentences into Present Perfect (focus on now) or Past Simple (focus on past time)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_14b_2',
      unitId: '14B',
      gameNumber: 2,
      title: 'Game 14B-2: Pre-Camping Checklist Detective',
      pdfReference: 'Unit 14B • Book Pages 78–80, Activities 1, 3 & 4',
      description:
          'Match the 12 camping preparation jobs and check Richard\'s family present perfect rules!',
      icon: Icons.directions_car_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_14b_3',
      unitId: '14B',
      gameNumber: 3,
      title: 'Game 14B-3: Grammar Extension',
      pdfReference: 'Grammar Extension (Unit 14B: Present Perfect vs Past Simple)',
      description:
          'Build and fix fresh Present Perfect and Past Simple sentences for trip preparation!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_14b_4',
      unitId: '14B',
      gameNumber: 4,
      title: 'Game 14B-4: Vocabulary Extension',
      pdfReference: 'Vocabulary Extension (Unit 14B: Travel Prep & Regular V3 Verbs)',
      description:
          'Unscramble 8 fresh travel preparation words and regular past participles!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_14b_5',
      unitId: '14B',
      gameNumber: 5,
      title: 'Game 14B-5: Read-Along Voice Accuracy (Richard\'s Family)',
      pdfReference: 'Unit 14B • Book Pages 78–80 (2 Passages • Accuracy % + pts)',
      description:
          'Read Richard\'s family checklist and Past Simple vs Present Perfect dialogues aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 15A GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_15a_1',
      unitId: '15A',
      gameNumber: 1,
      title: 'Game 15A-1: Two-Object Pattern Sorter (Person vs To vs For)',
      pdfReference: 'Unit 15A • Book Pages 82–83, Activities 3, 4 & 5',
      description:
          'Sort two-object sentences into Person First (No to/for), Thing + TO, or Thing + FOR!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_15a_2',
      unitId: '15A',
      gameNumber: 2,
      title: 'Game 15A-2: Verb Chain & Two-Object Detective',
      pdfReference: 'Unit 15A • Book Pages 81–83, Activities 1, 2 & 4',
      description:
          'Complete Activity 1B sentences and identify indirect vs direct objects!',
      icon: Icons.handshake_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_15a_3',
      unitId: '15A',
      gameNumber: 3,
      title: 'Game 15A-3: Grammar Extension',
      pdfReference: 'Grammar Extension (Unit 15A: Two-Object Verbs with To & For)',
      description:
          'Build and fix fresh two-object sentences with indirect objects, to, and for!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_15a_4',
      unitId: '15A',
      gameNumber: 4,
      title: 'Game 15A-4: Vocabulary Extension',
      pdfReference: 'Vocabulary Extension (Unit 15A: Sharing & Everyday Objects)',
      description:
          'Unscramble 8 fresh words for sharing, helping, and everyday items!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_15a_5',
      unitId: '15A',
      gameNumber: 5,
      title: 'Game 15A-5: Read-Along Voice Accuracy (Helping & Sharing)',
      pdfReference: 'Unit 15A • Book Pages 81–83 (2 Passages • Accuracy % + pts)',
      description:
          'Read Unit 15A\'s two-object helping sentences and dialogues aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 15B GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_15b_1',
      unitId: '15B',
      gameNumber: 1,
      title: 'Game 15B-1: Will vs Won\'t vs Problem Sorter',
      pdfReference: 'Unit 15B • Book Pages 84–86, Activities 1, 3 & 5',
      description:
          'Sort statements into Problem, Immediate "Will / \'ll" Offer, or Negative "Won\'t" Decision!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_15b_2',
      unitId: '15B',
      gameNumber: 2,
      title: 'Game 15B-2: Mondulkiri Camping Conversations Detective',
      pdfReference: 'Unit 15B • Book Pages 84–85, Activities 2A, 2B & 3',
      description:
          'Answer comprehension clues from Conversations 1–4 and spot immediate decisions with "will"!',
      icon: Icons.volunteer_activism_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_15b_3',
      unitId: '15B',
      gameNumber: 3,
      title: 'Game 15B-3: Grammar Extension',
      pdfReference: 'Grammar Extension (Unit 15B: Immediate Will & Won\'t Decisions)',
      description:
          'Build and fix fresh immediate offers and negative promises with will and won\'t!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_15b_4',
      unitId: '15B',
      gameNumber: 4,
      title: 'Game 15B-4: Vocabulary Extension',
      pdfReference: 'Vocabulary Extension (Unit 15B: Kindness & Daily Help)',
      description:
          'Unscramble 8 fresh words about helping others, travel bags, and kindness!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_15b_5',
      unitId: '15B',
      gameNumber: 5,
      title: 'Game 15B-5: Read-Along Voice Accuracy (Mondulkiri Trip)',
      pdfReference: 'Unit 15B • Book Page 84, Activity 2A (2 Passages • Accuracy % + pts)',
      description:
          'Read Conversations 1–4 from Tim, Kosal, Lynn, Richard, Vicki, Leakhana & Somnang aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),
  ],
  gameSpecsById: {
    // =========================================================================
    // UNIT 14A GAME SPECS
    // =========================================================================
    'game_14a_1': const SorterGameSpec(
      title: 'Already Got vs Haven\'t Got Yet',
      subtitle: 'Unit 14A • Book Pages 75–77 (Activities 2C, 4 & 5)',
      instructions:
          'Tap whether each sentence means they ALREADY have it (✓) or do NOT have it YET (✗).',
      completionTitle: 'Camping Checklist Sorted!',
      completionSubtitle:
          'You sorted all 10 "already" and "not ... yet" camping sentences!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'already',
          label: 'Already Have (✓)',
          colorHex: '#10B981',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'not_yet',
          label: 'Not Yet — Still Need (✗)',
          colorHex: '#F59E0B',
          iconName: 'warning',
        ),
      ],
      items: [
        SorterItem(
          text: 'We\'ve already got a lot of batteries.',
          hint: 'Somnang tells Richard not to buy batteries (Activity 2C).',
          correctCategoryId: 'already',
        ),
        SorterItem(
          text: 'I haven\'t got a map of Mondulkiri yet.',
          hint: 'Richard says he doesn\'t have the map now (Activity 2C).',
          correctCategoryId: 'not_yet',
        ),
        SorterItem(
          text: 'Your dad\'s already got a tent.',
          hint: 'Channy\'s mum says Dad got the tent before (Activity 4).',
          correctCategoryId: 'already',
        ),
        SorterItem(
          text: 'We haven\'t got walking boots yet.',
          hint: 'Channy offers to ask her friend\'s shoe shop (Activity 4).',
          correctCategoryId: 'not_yet',
        ),
        SorterItem(
          text: 'We already have a cooking pot, a gas stove and a pocket knife.',
          hint: 'Leakhana says they don\'t need to buy these (Activity 4).',
          correctCategoryId: 'already',
        ),
        SorterItem(
          text: 'We haven\'t got a torch and mosquito repellent yet.',
          hint: 'Channy offers to get them on the way home (Activity 4).',
          correctCategoryId: 'not_yet',
        ),
        SorterItem(
          text: 'Yes, we\'ve already got a tent.',
          hint: 'Look Box (Page 77): ✓ positive with have got + already.',
          correctCategoryId: 'already',
        ),
        SorterItem(
          text: 'No, we haven\'t got a sleeping bag yet.',
          hint: 'Activity 5 #2 (✗): No, we don\'t have a sleeping bag yet.',
          correctCategoryId: 'not_yet',
        ),
        SorterItem(
          text: 'Yes, we already have a gas stove.',
          hint: 'Activity 5 #3 (✓): Gas stove is checked!',
          correctCategoryId: 'already',
        ),
        SorterItem(
          text: 'No, we don\'t have a pocket knife yet.',
          hint: 'Activity 5 #10 (✗): Pocket knife has a cross.',
          correctCategoryId: 'not_yet',
        ),
      ],
    ),
    'game_14a_2': const QuizDetectiveGameSpec(
      title: 'Channy & Somnang Camping Detective',
      subtitle: 'Unit 14A • Book Pages 75–77 (Activities 1, 2C & 4)',
      instructions:
          'Read each clue from Unit 14A and choose the accurate answer.',
      completionTitle: 'Unit 14A Detective Complete!',
      completionSubtitle:
          'You mastered camping vocabulary, already/yet rules, and polite offers!',
      referenceBannerText:
          'Tip: Use "already" for things done/owned before; use "yet" in questions & negatives for things not owned/done yet.',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2C: Somnang says, "Oh don\'t buy batteries! We\'ve already got a lot of them."',
          question: 'Why does Somnang use the word "already"?',
          choices: [
            'To say they have batteries from before, so they don\'t need to get them now',
            'To ask a question about batteries',
            'To say they lost all their batteries',
            'To offer to buy new batteries',
          ],
          correctIndex: 0,
          explanation: 'Activity 2C #1: "already" shows we have something from before, so we don\'t need to get it now.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2C: Richard says, "I haven\'t got a map of Mondulkiri yet."',
          question: 'What does "haven\'t ... yet" mean here?',
          choices: [
            'He doesn\'t have a map now, so he needs to get one',
            'He already bought two maps yesterday',
            'He does not want to go to Mondulkiri',
            'He forgot where he packed his tent',
          ],
          correctIndex: 0,
          explanation: 'Activity 2C #2: "not ... yet" means we don\'t have it now so we need to get it.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 (Page 76): Channy texts her mum, Leakhana.',
          question: 'Which camping items does Channy\'s family ALREADY have?',
          choices: [
            'tent, cooking pot, gas stove, pocket knife, batteries, and sleeping bags',
            'walking boots, torch, mosquito repellent, and a map',
            'only walking boots and a torch',
            'only a map and sleeping bags',
          ],
          correctIndex: 0,
          explanation: 'Mum says Dad already got a tent and sleeping bags, and they already have a cooking pot, gas stove, pocket knife, and batteries.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Question 1 (Page 77)',
          question: 'What things do Channy and her mum NOT have yet?',
          choices: [
            'walking boots, a torch, mosquito repellent, and a map',
            'a tent, batteries, and a gas stove',
            'sleeping bags and cooking pots',
            'a pocket knife and batteries',
          ],
          correctIndex: 0,
          explanation: 'Channy offers to ask her friend for walking boots and buy a torch, mosquito repellent, and a map.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Question 3 (Page 77): "Have we got walking boots yet?"',
          question: 'Does Channy say "already" or "yet" when she asks a question?',
          choices: [
            'yet',
            'already',
            'never',
            'before',
          ],
          correctIndex: 0,
          explanation: 'Channy asks: "Have we got everything we need yet?" and "Have we got walking boots yet?"',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Question 4 (Page 77): Offering to help',
          question: 'Which phrase does Channy NOT use to offer to do something to help?',
          choices: [
            'You must buy them yourself!',
            'Why don\'t I ask them if they have walking boots?',
            'Do you want me to get those on the way home from university?',
            'Shall I look for some sleeping bags too?',
          ],
          correctIndex: 0,
          explanation: 'Channy\'s 4 offer phrases are: "Why don\'t I...?", "Do you want me to...?", "I can ... too.", and "Shall I...?".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Question 5 (Page 77): Accepting help',
          question: 'Which phrase does Leakhana use to accept Channy\'s help?',
          choices: [
            'Yes please, if you don\'t mind Channy.',
            'No, that\'s OK thanks Channy.',
            'I haven\'t got it yet.',
            'We don\'t have a tent yet.',
          ],
          correctIndex: 0,
          explanation: 'Leakhana accepts with "Oh that would be great, thanks Channy.", "Yes please, if you don\'t mind Channy.", and "Oh yes, please do Channy!".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Question 6 (Page 77): Declining an offer politely',
          question: 'How does Leakhana say she doesn\'t need Channy to look for sleeping bags?',
          choices: [
            'No, that\'s OK thanks Channy. Your dad\'s already got those.',
            'Oh yes, please do Channy!',
            'Yes please, if you don\'t mind.',
            'Oh that would be great!',
          ],
          correctIndex: 0,
          explanation: 'When Dad already got the sleeping bags, Leakhana says: "No, that\'s OK thanks Channy."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1 Picture 7 (Page 75): A spray bottle with a crossed-out insect.',
          question: 'Which camping item protects you from insect bites at night?',
          choices: [
            'mosquito repellent',
            'gas stove',
            'pocket knife',
            'walking boots',
          ],
          correctIndex: 0,
          explanation: 'Picture 7 is mosquito repellent.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1 Picture 5 & Picture 6 (Page 75)',
          question: 'Which item gives you light in the dark, and what powers it?',
          choices: [
            'a torch and batteries',
            'a map and a tent',
            'a gas stove and cooking pots',
            'walking boots and a sleeping bag',
          ],
          correctIndex: 0,
          explanation: 'Picture 5 is a torch, and Picture 6 shows batteries.',
        ),
      ],
    ),
    'game_14a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 14A • Already, Yet & Polite Offers',
      instructions:
          'Tap the word tiles in order or fix the sentence for fresh outdoor-trip situations.',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered all 8 sentences for Unit 14A!',
      items: [
        SentenceBuilderItem(
          prompt: '1. Positive sentence with "already" for a train trip:',
          wordTiles: ['We\'ve', 'already', 'bought', 'snacks', 'for', 'the', 'train', 'trip.'],
          answerSentence: 'We\'ve already bought snacks for the train trip.',
          explanation: '"already" goes between "have" (\'ve) and the verb.',
        ),
        SentenceBuilderItem(
          prompt: '2. Question with "yet" before a hiking trip:',
          wordTiles: ['Have', 'you', 'packed', 'your', 'rain', 'jacket', 'yet?'],
          answerSentence: 'Have you packed your rain jacket yet?',
          explanation: 'In questions, "yet" goes at the end of the sentence.',
        ),
        SentenceBuilderItem(
          prompt: '3. Negative sentence with "hasn\'t ... yet":',
          wordTiles: ['My', 'brother', 'hasn\'t', 'found', 'his', 'sun', 'hat', 'yet.'],
          answerSentence: 'My brother hasn\'t found his sun hat yet.',
          explanation: 'With "My brother" (he), use "hasn\'t ... yet".',
        ),
        SentenceBuilderItem(
          prompt: '4. Polite offer to carry a heavy bag:',
          wordTiles: ['Do', 'you', 'want', 'me', 'to', 'carry', 'that', 'backpack?'],
          answerSentence: 'Do you want me to carry that backpack?',
          explanation: '"Do you want me to + base verb...?" is a polite offer of help.',
        ),
        SentenceBuilderItem(
          prompt: '5. Polite offer with "Why don\'t I...?":',
          wordTiles: ['Why', 'don\'t', 'I', 'bring', 'extra', 'water', 'bottles', 'tomorrow?'],
          answerSentence: 'Why don\'t I bring extra water bottles tomorrow?',
          explanation: '"Why don\'t I + base verb...?" offers to do a task.',
        ),
        SentenceBuilderItem(
          prompt: '6. Choose the grammatically correct sentence with "already":',
          choiceOptions: [
            'Sora already has a warm coat, so she doesn\'t need another one.',
            'Sora has yet a warm coat, so she doesn\'t need another one.',
            'Sora hasn\'t already got a warm coat yet.',
            'Does Sora already hasn\'t a warm coat?',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Sora already has a warm coat, so she doesn\'t need another one.',
          explanation: 'In positive statements with "have", "already" goes before "has".',
        ),
        SentenceBuilderItem(
          prompt: '7. Fix the mistake: "We don\'t have got a first-aid kit yet."',
          choiceOptions: [
            'We haven\'t got a first-aid kit yet.',
            'We haven\'t got a first-aid kit already.',
            'We don\'t got a first-aid kit yet.',
            'We hasn\'t got a first-aid kit yet.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'We haven\'t got a first-aid kit yet.',
          explanation: 'The negative of "have got" is "haven\'t got ... yet" (not "don\'t have got").',
        ),
        SentenceBuilderItem(
          prompt: '8. Choose the polite way to decline a friend\'s offer to buy a whistle:',
          choiceOptions: [
            'No, that\'s fine thanks. I\'ve already got a whistle.',
            'Yes, I haven\'t got a whistle already.',
            'No, you never buy me anything.',
            'Why don\'t I haven\'t got a whistle yet?',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'No, that\'s fine thanks. I\'ve already got a whistle.',
          explanation: 'Decline politely with "No, that\'s fine thanks" and explain you already have it.',
        ),
      ],
    ),
    'game_14a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 14A • Outdoor Gear & Hiking',
      instructions:
          'Unscramble 8 fresh words for hiking, campfires, and outdoor gear!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 8 outdoor gear words for Unit 14A!',
      items: [
        WordScrambleItem(
          targetWord: 'compass',
          clue: 'Small round tool with a magnetic needle that always points north.',
          meaning: 'Direction-finding tool',
          imageAsset: 'assets/starter_images/u14a_2.jpg',
          hint: '7 letters: c o _ p _ s s',
        ),
        WordScrambleItem(
          targetWord: 'backpack',
          clue: 'Strong canvas bag with two shoulder straps used for carrying gear on hikes.',
          meaning: 'Hiking shoulder bag',
          imageAsset: 'assets/starter_images/unit14a_cover.jpg',
          hint: '8 letters: b a _ k p _ c k',
        ),
        WordScrambleItem(
          targetWord: 'campfire',
          clue: 'Outdoor wood fire built safely at a campsite for warmth and light.',
          meaning: 'Outdoor camp fire',
          imageAsset: 'assets/starter_images/u14a_1.jpg',
          hint: '8 letters: c a _ p f _ r e',
        ),
        WordScrambleItem(
          targetWord: 'trail',
          clue: 'Narrow dirt path through forest trees or up a rocky hill.',
          meaning: 'Walking path in nature',
          imageAsset: 'assets/starter_images/u14a_2.jpg',
          hint: '5 letters: t r _ i l',
        ),
        WordScrambleItem(
          targetWord: 'thermos',
          clue: 'Insulated flask that keeps hot tea hot or cold water cool all day.',
          meaning: 'Insulated drink bottle',
          imageAsset: 'assets/starter_images/u14a_1.jpg',
          hint: '7 letters: t h _ r m _ s',
        ),
        WordScrambleItem(
          targetWord: 'hammock',
          clue: 'Hanging cloth or net bed tied between two shady trees for resting.',
          meaning: 'Swinging tree bed',
          imageAsset: 'assets/starter_images/unit14a_cover.jpg',
          hint: '7 letters: h a _ m _ c k',
        ),
        WordScrambleItem(
          targetWord: 'matches',
          clue: 'Short wooden sticks kept in a dry box to light a camp stove.',
          meaning: 'Fire-lighting sticks',
          imageAsset: 'assets/starter_images/u14a_1.jpg',
          hint: '7 letters: m a _ c h _ s',
        ),
        WordScrambleItem(
          targetWord: 'canteen',
          clue: 'Reusable metal or plastic water bottle carried on a belt or bag.',
          meaning: 'Hiker\'s water bottle',
          imageAsset: 'assets/starter_images/u14a_2.jpg',
          hint: '7 letters: c a _ t _ e n',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 14B GAME SPECS
    // =========================================================================
    'game_14b_1': const SorterGameSpec(
      title: 'Present Perfect vs Past Simple Sorter',
      subtitle: 'Unit 14B • Book Pages 78–80 (Activities 3A, 4A & 4B)',
      instructions:
          'Sort each sentence into Present Perfect (focus on the result now) or Past Simple (focus on when it happened in the past).',
      completionTitle: 'Present Perfect vs Past Simple Mastered!',
      completionSubtitle:
          'You sorted all 10 camping preparation sentences accurately!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'present_perfect',
          label: 'Present Perfect (Result Now)',
          colorHex: '#4F46E5',
          iconName: 'present',
        ),
        SorterCategory(
          id: 'past_simple',
          label: 'Past Simple (Past Time)',
          colorHex: '#0EA5E9',
          iconName: 'past',
        ),
      ],
      items: [
        SorterItem(
          text: 'I have rented a car.',
          hint: 'Look Box (Page 79): The important thing is that I have a car now.',
          correctCategoryId: 'present_perfect',
        ),
        SorterItem(
          text: 'I rented a car last week.',
          hint: 'Look Box (Page 79): Says when ("last week") — thinking about the past.',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'I\'ve planned a route.',
          hint: 'Activity 3A: Uses have (\'ve) + planned (V3).',
          correctCategoryId: 'present_perfect',
        ),
        SorterItem(
          text: 'I checked it this morning.',
          hint: 'Activity 4B Example: Uses past simple "checked" + "this morning".',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'Mum\'s already packed the bags.',
          hint: 'Activity 3A: "Mum\'s" = Mum has + packed (V3).',
          correctCategoryId: 'present_perfect',
        ),
        SorterItem(
          text: 'I booked a campsite ten minutes ago.',
          hint: 'Activity 4B: Specific past time ("ten minutes ago").',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'Has Tim checked the car yet?',
          hint: 'Activity 3A: Present perfect question with Has + V3.',
          correctCategoryId: 'present_perfect',
        ),
        SorterItem(
          text: 'When did you check the car?',
          hint: 'Activity 4B Example: "When did...?" asks about past time.',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'Lynn hasn\'t charged the phones yet.',
          hint: 'Activity 3A: Present perfect negative (hasn\'t + charged).',
          correctCategoryId: 'present_perfect',
        ),
        SorterItem(
          text: 'I prepared lunch half an hour ago.',
          hint: 'Activity 4B: Specific past time ("half an hour ago").',
          correctCategoryId: 'past_simple',
        ),
      ],
    ),
    'game_14b_2': const QuizDetectiveGameSpec(
      title: 'Pre-Camping Checklist Detective',
      subtitle: 'Unit 14B • Book Pages 78–80 (Activities 1, 3 & 4)',
      instructions:
          'Solve each clue about Richard\'s family jobs and Present Perfect vs Past Simple rules!',
      completionTitle: 'Unit 14B Detective Complete!',
      completionSubtitle:
          'You know every pre-camping task and present perfect rule in Unit 14B!',
      referenceBannerText:
          'Present Perfect: have/has + V3 (focus on now). Past Simple: V2 / did + base verb (focus on when in the past).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1 Picture 2 (Page 78): A woman puts petrol into a blue car at a station.',
          question: 'Which pre-camping job does this picture show?',
          choices: [
            'fill the car up',
            'close the windows',
            'book a campsite',
            'pack the bags',
          ],
          correctIndex: 0,
          explanation: 'Putting fuel into the tank is "fill the car up".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1 Picture 3 (Page 78): A man opens the front bonnet to inspect the engine.',
          question: 'Which job is he doing?',
          choices: [
            'check the car',
            'load the car',
            'plan the route',
            'call the neighbours',
          ],
          correctIndex: 0,
          explanation: 'Inspecting the engine before a trip is "check the car".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1 Picture 4 (Page 78): Putting heavy bags into the back of the car.',
          question: 'Which phrase matches putting the luggage into the car?',
          choices: [
            'load the car',
            'fill the car up',
            'charge the phone',
            'prepare lunch',
          ],
          correctIndex: 0,
          explanation: 'Putting the bags into the boot/trunk is "load the car".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1 Picture 12 (Page 78): Checking a wristwatch while planning departure.',
          question: 'Which pre-camping job is shown here?',
          choices: [
            'decide what time to set off',
            'listen to the weather forecast',
            'close the windows',
            'pack the bags',
          ],
          correctIndex: 0,
          explanation: 'Choosing when to start the journey is "decide what time to set off".',
        ),
        QuizDetectiveItem(
          clueText: 'Look Box (Page 79): "The present perfect"',
          question: 'How do we form the present perfect for regular verbs?',
          choices: [
            'have / has + verb 3 (V3, same as -ed past simple for regular verbs)',
            'am / is / are + verb-ing',
            'did + base verb',
            'will + verb-s',
          ],
          correctIndex: 0,
          explanation: 'Look Box p.79: Present perfect = have/has + verb 3 (e.g. call -> called, plan -> planned).',
        ),
        QuizDetectiveItem(
          clueText: 'Look Box (Page 79): Regular V3 spelling examples',
          question: 'Which is the correct V3 (past participle) of "plan"?',
          choices: [
            'planned',
            'planed',
            'plaining',
            'plans',
          ],
          correctIndex: 0,
          explanation: 'Look Box p.79 explicitly shows: "call -> called, plan -> planned...".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A (Page 78): "_____ Tim checked the car yet?"',
          question: 'Which word completes the question for "Tim" (he)?',
          choices: [
            'Has',
            'Have',
            'Did',
            'Is',
          ],
          correctIndex: 0,
          explanation: 'For he, she, it (Tim), present perfect questions start with "Has".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A Look Box (Page 79)',
          question: 'Which tense do we usually use when we say WHEN a past action happened (e.g. "last week")?',
          choices: [
            'Past simple',
            'Present perfect',
            'Present continuous',
            'Future with will',
          ],
          correctIndex: 0,
          explanation: 'Look Box p.79: "We usually use the past simple if we say when things happened."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4B (Page 80): "Have you checked the car?" — "Yes, I\'ve checked it."',
          question: 'What is the follow-up question to ask about the exact time?',
          choices: [
            'When did you check the car?',
            'When have you checked the car?',
            'Has you checked the car?',
            'When will you checked the car?',
          ],
          correctIndex: 0,
          explanation: 'Activity 4B Example: "When did you check the car?" -> "I checked it this morning."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1 Picture 6 & Picture 8 (Page 78)',
          question: 'Which two jobs both use a phone in Activity 1?',
          choices: [
            'charge the phone & listen to the weather forecast',
            'book a campsite & load the car',
            'close the windows & prepare lunch',
            'fill the car up & pack the bags',
          ],
          correctIndex: 0,
          explanation: 'Picture 8 shows charging the phone at a wall socket; Picture 6 shows listening to the weather forecast on a phone.',
        ),
      ],
    ),
    'game_14b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 14B • Present Perfect vs Past Simple',
      instructions:
          'Build or fix fresh sentences choosing between Present Perfect (result now) and Past Simple (past time).',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered all 8 sentences for Unit 14B!',
      items: [
        SentenceBuilderItem(
          prompt: '1. Present Perfect — Focus on clean boots ready NOW:',
          wordTiles: ['I', 'have', 'washed', 'all', 'the', 'hiking', 'boots.'],
          answerSentence: 'I have washed all the hiking boots.',
          explanation: 'Use Present Perfect ("have washed") when the result now is important.',
        ),
        SentenceBuilderItem(
          prompt: '2. Past Simple — Specific past time ("yesterday afternoon"):',
          wordTiles: ['She', 'booked', 'the', 'bus', 'tickets', 'yesterday', 'afternoon.'],
          answerSentence: 'She booked the bus tickets yesterday afternoon.',
          explanation: 'With "yesterday afternoon", use Past Simple ("booked").',
        ),
        SentenceBuilderItem(
          prompt: '3. Present Perfect question for plural subject ("the students"):',
          wordTiles: ['Have', 'the', 'students', 'finished', 'cleaning', 'the', 'yard', 'yet?'],
          answerSentence: 'Have the students finished cleaning the yard yet?',
          explanation: 'Plural "the students" takes "Have ... finished ... yet?".',
        ),
        SentenceBuilderItem(
          prompt: '4. Ask about the exact time in the past:',
          wordTiles: ['When', 'did', 'your', 'uncle', 'repair', 'the', 'bicycle?'],
          answerSentence: 'When did your uncle repair the bicycle?',
          explanation: '"When did...?" always uses Past Simple + base verb ("repair").',
        ),
        SentenceBuilderItem(
          prompt: '5. Negative Present Perfect with "haven\'t ... yet":',
          wordTiles: ['They', 'haven\'t', 'painted', 'the', 'wooden', 'sign', 'yet.'],
          answerSentence: 'They haven\'t painted the wooden sign yet.',
          explanation: 'Negative Present Perfect: haven\'t + V3 ("painted") + yet.',
        ),
        SentenceBuilderItem(
          prompt: '6. Choose the right sentence for a result important RIGHT NOW:',
          choiceOptions: [
            'Look! Someone has locked the gate, so we cannot enter.',
            'Look! Someone has locked the gate last night.',
            'Look! Someone locks the gate yesterday.',
            'Look! Someone locking the gate now.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Look! Someone has locked the gate, so we cannot enter.',
          explanation: 'The gate is locked NOW -> Present Perfect without a past time phrase.',
        ),
        SentenceBuilderItem(
          prompt: '7. Fix the mistake: "Has your sister posted the letter two hours ago?"',
          choiceOptions: [
            'Did your sister post the letter two hours ago?',
            'Have your sister posted the letter two hours ago?',
            'Did your sister posted the letter two hours ago?',
            'Has your sister post the letter two hours ago?',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Did your sister post the letter two hours ago?',
          explanation: 'Because "two hours ago" states when it happened, use Past Simple ("Did ... post").',
        ),
        SentenceBuilderItem(
          prompt: '8. Choose the natural Past Simple reply to "When did you print the map?":',
          choiceOptions: [
            'I printed it before breakfast.',
            'I have printed it before breakfast yesterday.',
            'I print it two days ago.',
            'I has printed it this morning.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'I printed it before breakfast.',
          explanation: 'Answer a "When did...?" question with Past Simple ("printed").',
        ),
      ],
    ),
    'game_14b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 14B • Travel Prep & Regular V3 Verbs',
      instructions:
          'Unscramble 8 fresh travel preparation words and regular V3 past participles!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 8 travel prep words for Unit 14B!',
      items: [
        WordScrambleItem(
          targetWord: 'luggage',
          clue: 'All the suitcases and travel bags a person carries on a journey.',
          meaning: 'Travel bags and suitcases',
          imageAsset: 'assets/starter_images/u14b_1.jpg',
          hint: '7 letters: l u _ g _ g e',
        ),
        WordScrambleItem(
          targetWord: 'passport',
          clue: 'Official government travel booklet needed to cross an international border.',
          meaning: 'Official travel ID book',
          imageAsset: 'assets/starter_images/unit14b_cover.jpg',
          hint: '8 letters: p a _ s p _ r t',
        ),
        WordScrambleItem(
          targetWord: 'ticket',
          clue: 'Printed or digital pass that lets you ride a bus, train, or boat.',
          meaning: 'Travel pass',
          imageAsset: 'assets/starter_images/u14b_1.jpg',
          hint: '6 letters: t i _ k _ t',
        ),
        WordScrambleItem(
          targetWord: 'arrive',
          clue: 'To reach the campsite, station, or destination at the end of a trip.',
          meaning: 'Reach a place',
          imageAsset: 'assets/starter_images/u14b_2.jpg',
          hint: '6 letters: a r _ i _ e',
        ),
        WordScrambleItem(
          targetWord: 'cleaned',
          clue: 'Regular V3 verb: "Have you _____ the mud off your boots yet?"',
          meaning: 'Past participle of clean',
          imageAsset: 'assets/starter_images/u14b_2.jpg',
          hint: '7 letters: c l _ a n _ d',
        ),
        WordScrambleItem(
          targetWord: 'locked',
          clue: 'Regular V3 verb: "Dad has already _____ the front gate safely."',
          meaning: 'Past participle of lock',
          imageAsset: 'assets/starter_images/u14b_2.jpg',
          hint: '6 letters: l o _ k _ d',
        ),
        WordScrambleItem(
          targetWord: 'repaired',
          clue: 'Regular V3 verb: "The mechanic has _____ the broken headlight."',
          meaning: 'Past participle of repair',
          imageAsset: 'assets/starter_images/u14b_1.jpg',
          hint: '8 letters: r e _ a i _ e d',
        ),
        WordScrambleItem(
          targetWord: 'arranged',
          clue: 'Regular V3 verb: "She has _____ transport for the whole class."',
          meaning: 'Past participle of arrange',
          imageAsset: 'assets/starter_images/unit14b_cover.jpg',
          hint: '8 letters: a r _ a n _ e d',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 15A GAME SPECS
    // =========================================================================
    'game_15a_1': const SorterGameSpec(
      title: 'Two-Object Pattern Sorter',
      subtitle: 'Unit 15A • Book Pages 82–83 (Activities 3, 4 & 5)',
      instructions:
          'Sort each sentence by its structure: Person First (no to/for), Thing First + TO, or Thing First + FOR!',
      completionTitle: 'Two-Object Structures Mastered!',
      completionSubtitle:
          'You sorted all 10 two-object sentences by indirect/direct order and to/for!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'person_first',
          label: 'Person First (No to/for)',
          colorHex: '#4F46E5',
          iconName: 'person',
        ),
        SorterCategory(
          id: 'thing_to',
          label: 'Thing First + TO',
          colorHex: '#10B981',
          iconName: 'handshake',
        ),
        SorterCategory(
          id: 'thing_for',
          label: 'Thing First + FOR',
          colorHex: '#F59E0B',
          iconName: 'help',
        ),
      ],
      items: [
        SorterItem(
          text: 'Leakhana lends Dara some money.',
          hint: 'Indirect object (Dara) comes directly after the verb "lends".',
          correctCategoryId: 'person_first',
        ),
        SorterItem(
          text: 'Leakhana lends some money to Dara.',
          hint: 'Direct object (some money) comes first, followed by "to Dara".',
          correctCategoryId: 'thing_to',
        ),
        SorterItem(
          text: 'Tim gets Lynn a book.',
          hint: 'Indirect object (Lynn) comes before direct object (a book).',
          correctCategoryId: 'person_first',
        ),
        SorterItem(
          text: 'Tim gets a book for Lynn.',
          hint: 'Direct object (a book) comes first, followed by "for Lynn".',
          correctCategoryId: 'thing_for',
        ),
        SorterItem(
          text: 'My grandmother buys me a bicycle.',
          hint: 'Look Box (Page 82): buys + me (indirect) + a bicycle (direct).',
          correctCategoryId: 'person_first',
        ),
        SorterItem(
          text: 'I\'ve sent a message to him.',
          hint: 'Activity 5 Example: sent + a message + to him.',
          correctCategoryId: 'thing_to',
        ),
        SorterItem(
          text: 'Kosal, I\'ll lend my English book to you.',
          hint: 'Activity 5 #1: lend + my English book + to you.',
          correctCategoryId: 'thing_to',
        ),
        SorterItem(
          text: 'Richard, don\'t forget to get some bread for the kids.',
          hint: 'Activity 5 #2: get + some bread + for the kids.',
          correctCategoryId: 'thing_for',
        ),
        SorterItem(
          text: 'I\'ve given some flowers to my wife.',
          hint: 'Activity 5 #4: given + some flowers + to my wife.',
          correctCategoryId: 'thing_to',
        ),
        SorterItem(
          text: 'Let me show my new football shoes to you.',
          hint: 'Activity 5 #5: show + my new football shoes + to you.',
          correctCategoryId: 'thing_to',
        ),
      ],
    ),
    'game_15a_2': const QuizDetectiveGameSpec(
      title: 'Verb Chain & Two-Object Detective',
      subtitle: 'Unit 15A • Book Pages 81–83 (Activities 1, 2 & 4)',
      instructions:
          'Choose the right verb from the word chain or identify the indirect and direct objects!',
      completionTitle: 'Unit 15A Detective Complete!',
      completionSubtitle:
          'You mastered all 10 helpful verbs and two-object grammar in Unit 15A!',
      referenceBannerText:
          'Word chain verbs: pass, get, promise, lend, borrow, help, bring, give, show, buy.',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1B Example (Page 81): At the dinner table.',
          question: 'Can you _______ me some salt please?',
          choices: ['pass', 'borrow', 'promise', 'help'],
          correctIndex: 0,
          explanation: 'Activity 1B Example: "Can you pass me some salt please?"',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1B #1 (Page 81): "I\'ll pay you back next week."',
          question: 'Can you _______ me some money please?',
          choices: ['lend', 'borrow', 'show', 'buy'],
          correctIndex: 0,
          explanation: 'You "lend" money to someone; they "borrow" it from you.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1B #2 (Page 81): Supporting someone with difficulties.',
          question: 'My mother always _______ me out when I have problems.',
          choices: ['helps', 'passes', 'lends', 'borrows'],
          correctIndex: 0,
          explanation: 'Activity 1B #2: "My mother always helps me out when I have problems."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1B #3 (Page 81): In the classroom.',
          question: 'The teacher usually _______ students a short quiz at the end of each month.',
          choices: ['gives', 'borrows', 'promises', 'passes'],
          correctIndex: 0,
          explanation: 'Activity 1B #3: "The teacher usually gives students a short quiz..."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1B #4 (Page 81): "You\'re the first person to see it."',
          question: 'Come here! Let me _______ you my new bicycle.',
          choices: ['show', 'borrow', 'lend', 'pass'],
          correctIndex: 0,
          explanation: 'Activity 1B #4: "Let me show you my new bicycle."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1B #5 (Page 81): "You must be hungry."',
          question: 'You must be hungry. Can I _______ you anything to eat?',
          choices: ['get', 'lend', 'promise', 'show'],
          correctIndex: 0,
          explanation: 'Activity 1B #5: Offering food with "get" (or "bring"): "Can I get you anything to eat?"',
        ),
        QuizDetectiveItem(
          clueText: 'Look Box (Page 82): "Leakhana lends Dara some money."',
          question: 'In this sentence, what is "Dara" and what is "some money"?',
          choices: [
            'Dara = indirect object (person); some money = direct object (thing)',
            'Dara = direct object; some money = indirect object',
            'Dara = verb; some money = indirect object',
            'Both are verbs',
          ],
          correctIndex: 0,
          explanation: 'Indirect object usually refers to a person (Dara); direct object usually refers to a thing (some money).',
        ),
        QuizDetectiveItem(
          clueText: 'Look Box (Page 82): "My grandmother buys me a bicycle."',
          question: 'Which word is the indirect object?',
          choices: ['me', 'a bicycle', 'buys', 'My grandmother'],
          correctIndex: 0,
          explanation: '"me" is the person receiving the bicycle, so "me" is the indirect object.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 (Page 82): a. Leakhana lends Dara some money. / b. Leakhana lends some money to Dara.',
          question: 'Do sentence (a) and sentence (b) have the same meaning?',
          choices: [
            'Yes, they have the exact same meaning',
            'No, sentence (b) means Dara lends money to Leakhana',
            'No, sentence (a) is in the past tense',
            'No, sentence (b) is incorrect grammar',
          ],
          correctIndex: 0,
          explanation: 'Activity 4: Both patterns mean the same thing; "to" or "for" is used when the direct object comes first.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #6 (Page 81): "Lynn asked Tim if he could _____ her the book from the library."',
          question: 'Which verb fits getting a book from a library?',
          choices: ['get', 'buy', 'sell', 'spend'],
          correctIndex: 0,
          explanation: 'You borrow or "get" a book from a library, not buy it.',
        ),
      ],
    ),
    'game_15a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 15A • Two-Object Verbs (To vs For)',
      instructions:
          'Put the words in order or choose the accurate rewrite using indirect objects, "to", and "for".',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered all 8 two-object sentences for Unit 15A!',
      items: [
        SentenceBuilderItem(
          prompt: '1. Order (person before thing): waiter / empty / pass / the / our / plates',
          wordTiles: ['Please', 'pass', 'the', 'waiter', 'our', 'empty', 'plates.'],
          answerSentence: 'Please pass the waiter our empty plates.',
          explanation: 'Verb ("pass") + indirect object ("the waiter") + direct object ("our empty plates").',
        ),
        SentenceBuilderItem(
          prompt: '2. Order (thing + TO + person): sent / postcard / his / friend / a / to',
          wordTiles: ['My', 'cousin', 'sent', 'a', 'postcard', 'to', 'his', 'friend.'],
          answerSentence: 'My cousin sent a postcard to his friend.',
          explanation: '"send" uses "to" when the thing ("a postcard") comes before the person.',
        ),
        SentenceBuilderItem(
          prompt: '3. Order (thing + FOR + person): cooked / hot / noodles / for / everyone',
          wordTiles: ['Dad', 'cooked', 'hot', 'noodles', 'for', 'everyone', 'after', 'football.'],
          answerSentence: 'Dad cooked hot noodles for everyone after football.',
          explanation: '"cook" uses "for" when the food comes before the people.',
        ),
        SentenceBuilderItem(
          prompt: '4. Order question (person before thing):',
          wordTiles: ['Can', 'you', 'show', 'the', 'new', 'student', 'the', 'library?'],
          answerSentence: 'Can you show the new student the library?',
          explanation: 'Can you show + indirect object ("the new student") + direct object ("the library")?',
        ),
        SentenceBuilderItem(
          prompt: '5. Order (thing + FOR + person):',
          wordTiles: ['I', 'bought', 'a', 'warm', 'scarf', 'for', 'my', 'grandfather.'],
          answerSentence: 'I bought a warm scarf for my grandfather.',
          explanation: '"buy" uses "for" when the thing ("a warm scarf") comes first.',
        ),
        SentenceBuilderItem(
          prompt: '6. Rewrite "Nora lent her sister a raincoat." with the direct object first:',
          choiceOptions: [
            'Nora lent a raincoat to her sister.',
            'Nora lent a raincoat for her sister.',
            'Nora lent to her sister a raincoat.',
            'Nora lent her sister to a raincoat.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Nora lent a raincoat to her sister.',
          explanation: '"lend" takes "to" when the direct object ("a raincoat") comes first.',
        ),
        SentenceBuilderItem(
          prompt: '7. Fix the mistake: "Bopha made a birthday cake to her little brother."',
          choiceOptions: [
            'Bopha made a birthday cake for her little brother.',
            'Bopha made to her little brother a birthday cake.',
            'Bopha made her little brother for a birthday cake.',
            'Bopha made a birthday cake at her little brother.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Bopha made a birthday cake for her little brother.',
          explanation: '"make" (creating something for someone) uses "for", not "to".',
        ),
        SentenceBuilderItem(
          prompt: '8. Choose the sentence with the correct word order:',
          choiceOptions: [
            'Our coach gave the players fresh oranges.',
            'Our coach gave fresh oranges the players.',
            'Our coach gave to the players fresh oranges.',
            'Our coach gave the players to fresh oranges.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Our coach gave the players fresh oranges.',
          explanation: 'Either "gave the players fresh oranges" OR "gave fresh oranges to the players".',
        ),
      ],
    ),
    'game_15a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 15A • Sharing & Everyday Objects',
      instructions:
          'Unscramble 8 fresh verbs and nouns for sharing, sending, and giving gifts!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 8 sharing words for Unit 15A!',
      items: [
        WordScrambleItem(
          targetWord: 'offer',
          clue: 'To politely ask if someone would like help, tea, or a seat.',
          meaning: 'Propose to give or help',
          imageAsset: 'assets/starter_images/u15a_2.jpg',
          hint: '5 letters: o f _ e r',
        ),
        WordScrambleItem(
          targetWord: 'share',
          clue: 'To divide snacks, books, or umbrellas so a friend can use them too.',
          meaning: 'Use or enjoy together',
          imageAsset: 'assets/starter_images/u15a_1.jpg',
          hint: '5 letters: s h _ r e',
        ),
        WordScrambleItem(
          targetWord: 'return',
          clue: 'To give a borrowed pen or library book back to its owner.',
          meaning: 'Give back',
          imageAsset: 'assets/starter_images/u15a_1.jpg',
          hint: '6 letters: r e _ u r n',
        ),
        WordScrambleItem(
          targetWord: 'deliver',
          clue: 'To carry a parcel, pizza, or letter directly to someone\'s address.',
          meaning: 'Bring to a destination',
          imageAsset: 'assets/starter_images/u15a_2.jpg',
          hint: '7 letters: d e _ i v _ r',
        ),
        WordScrambleItem(
          targetWord: 'postcard',
          clue: 'Small picture card mailed to a friend when visiting another town.',
          meaning: 'Travel picture card',
          imageAsset: 'assets/starter_images/unit15a_cover.jpg',
          hint: '8 letters: p o _ t c _ r d',
        ),
        WordScrambleItem(
          targetWord: 'umbrella',
          clue: 'Folding cloth canopy held over your head to stay dry in the rain.',
          meaning: 'Rain shelter tool',
          imageAsset: 'assets/starter_images/u15a_1.jpg',
          hint: '8 letters: u m _ r e _ l a',
        ),
        WordScrambleItem(
          targetWord: 'notebook',
          clue: 'Lined paper book you lend a classmate who forgot to bring paper.',
          meaning: 'Book for writing notes',
          imageAsset: 'assets/starter_images/u15a_2.jpg',
          hint: '8 letters: n o _ e b _ o k',
        ),
        WordScrambleItem(
          targetWord: 'present',
          clue: 'Wrapped gift given to someone on their birthday or graduation.',
          meaning: 'Gift',
          imageAsset: 'assets/starter_images/unit15a_cover.jpg',
          hint: '7 letters: p r _ s _ n t',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 15B GAME SPECS
    // =========================================================================
    'game_15b_1': const SorterGameSpec(
      title: 'Will vs Won\'t vs Problem Sorter',
      subtitle: 'Unit 15B • Book Pages 84–86 (Activities 1, 3 & 5)',
      instructions:
          'Sort each line into Problem Situation, Immediate "Will / \'ll" Offer, or Negative "Won\'t" Decision.',
      completionTitle: 'Will & Won\'t Sorter Mastered!',
      completionSubtitle:
          'You sorted all 10 problems, immediate offers, and negative promises!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'problem',
          label: 'Problem / Situation',
          colorHex: '#F59E0B',
          iconName: 'warning',
        ),
        SorterCategory(
          id: 'will_offer',
          label: 'Will / \'ll (Immediate Offer)',
          colorHex: '#10B981',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'wont_negative',
          label: 'Won\'t (Negative Decision)',
          colorHex: '#EF4444',
          iconName: 'block',
        ),
      ],
      items: [
        SorterItem(
          text: 'Oh no, my phone\'s dead!',
          hint: 'Kosal\'s problem in Conversation 1 (Page 84).',
          correctCategoryId: 'problem',
        ),
        SorterItem(
          text: 'I\'ll lend you my power bank.',
          hint: 'Tim\'s immediate offer with \'ll (will) in Conversation 1.',
          correctCategoryId: 'will_offer',
        ),
        SorterItem(
          text: 'I won\'t wake you up early.',
          hint: 'Activity 5 Example: negative promise with won\'t (will not).',
          correctCategoryId: 'wont_negative',
        ),
        SorterItem(
          text: 'I\'ll go with you too.',
          hint: 'Look Box (Page 85): Vicki\'s immediate decision at the moment of speaking.',
          correctCategoryId: 'will_offer',
        ),
        SorterItem(
          text: 'Okay. I won\'t disturb her.',
          hint: 'Activity 5 #2: She needs to study, so I won\'t disturb her.',
          correctCategoryId: 'wont_negative',
        ),
        SorterItem(
          text: 'I have a bad headache.',
          hint: 'Activity 5 #1: Speaker A states a problem.',
          correctCategoryId: 'problem',
        ),
        SorterItem(
          text: 'I\'ll get you some medicine.',
          hint: 'Activity 5 #1: Speaker B makes an immediate offer to help.',
          correctCategoryId: 'will_offer',
        ),
        SorterItem(
          text: 'No. I won\'t lend you any money anymore.',
          hint: 'Activity 5 #6: Refusal using won\'t.',
          correctCategoryId: 'wont_negative',
        ),
        SorterItem(
          text: 'Geez, this bag is really heavy.',
          hint: 'Activity 3 #3: A problem before someone offers to help.',
          correctCategoryId: 'problem',
        ),
        SorterItem(
          text: 'I\'ll bring you some water.',
          hint: 'Activity 6B (Page 86): Immediate offer when someone says "I\'m thirsty."',
          correctCategoryId: 'will_offer',
        ),
      ],
    ),
    'game_15b_2': const QuizDetectiveGameSpec(
      title: 'Mondulkiri Camping Conversations Detective',
      subtitle: 'Unit 15B • Book Pages 84–85 (Activities 1, 2 & 3)',
      instructions:
          'Read the clue from Unit 15B and choose the accurate answer.',
      completionTitle: 'Unit 15B Detective Complete!',
      completionSubtitle:
          'You solved all 10 comprehension and grammar clues from Unit 15B!',
      referenceBannerText:
          'Will (\'ll) expresses an immediate future decision made at the time of speaking (no prior planning).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A (Page 84): Compare Conversations 1–4.',
          question: 'Which conversations take place DURING THEIR JOURNEY to Mondulkiri?',
          choices: [
            'Conversations 1 and 4',
            'Conversations 2 and 3',
            'Conversations 1 and 2',
            'Conversations 3 and 4',
          ],
          correctIndex: 0,
          explanation: 'Activity 2A (Page 84): Conversations 1 and 4 take place during their journey to Mondulkiri, while Conversations 2 and 3 take place at the camping site.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #1 (Page 84): Kosal says, "Oh no, my phone\'s dead!"',
          question: 'What will Tim lend to Kosal?',
          choices: [
            'his power bank',
            'his sunglasses',
            'his tent instructions',
            'his new bicycle',
          ],
          correctIndex: 0,
          explanation: 'Tim says: "I\'ll lend you my power bank. Here you go – you can charge your phone."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #2 (Page 84): Kosal asks his mum, Leakhana, for drinks.',
          question: 'What will Leakhana pass to Kosal and Tim?',
          choices: [
            'two bottles of water',
            'some snacks and medicine',
            'two plates of fruit',
            'a map of Mondulkiri',
          ],
          correctIndex: 0,
          explanation: 'Kosal says: "I\'ll ask my mum to pass us two bottles [of water]."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #3 (Page 84): Lynn wants to learn how to put up the tents.',
          question: 'What will Richard show Lynn?',
          choices: [
            'the instructions step by step',
            'the trunk of the car',
            'the road to the market',
            'his new sunglasses',
          ],
          correctIndex: 0,
          explanation: 'Richard says: "I will show you the instructions step by step."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #4 & #5 (Page 84): Leakhana says they didn\'t pack any fruit!',
          question: 'Where will Vicki go with Leakhana, and who will Vicki ask to drive?',
          choices: [
            'to the market; she will ask Richard to drive',
            'to the hospital; she will ask Somnang to drive',
            'to the shoe shop; she will ask Tim to drive',
            'to the library; she will ask Kosal to drive',
          ],
          correctIndex: 0,
          explanation: 'They need fruit from the market, and Vicki asks Richard because Somnang has driven all day.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #6 (Page 84): Leakhana checks the small red bag and the trunk.',
          question: 'What will Leakhana get from the bag in the trunk?',
          choices: [
            'Somnang\'s sunglasses',
            'a power bank',
            'two bottles of water',
            'tent instructions',
          ],
          correctIndex: 0,
          explanation: 'Somnang asks for his sunglasses; Leakhana finds them in the other bag in the trunk.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #1 (Page 85): "I forgot to tell you that I\'m going to the beach for Water Festival. Do you want to go too?"',
          question: 'Which reply shows an immediate decision made right now?',
          choices: [
            'Really? I\'ll go with you too.',
            'Really? I went with you yesterday.',
            'Really? I go with you every day.',
            'Really? I hadn\'t gone yet.',
          ],
          correctIndex: 0,
          explanation: 'Activity 3 #1: Answer a — "Really? I\'ll go with you too." (unplanned immediate decision).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #2 (Page 85): "Your sister doesn\'t know how to use her new computer."',
          question: 'Choose the correct future response with "will":',
          choices: [
            'I know, so I will show her.',
            'I know, so I showed her.',
            'I know, so I am showing yesterday.',
            'I know, so I has shown her.',
          ],
          correctIndex: 0,
          explanation: 'Activity 3 #2: Answer b — "I know, so I will show her."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #3 (Page 85): "Geez, this bag is really heavy."',
          question: 'Choose the best immediate offer to help:',
          choices: [
            'Give me the bag. I\'ll help you.',
            'Give me the bag. I helped you last week.',
            'Give me the bag. I won\'t carried it.',
            'Give me the bag. I going to help you.',
          ],
          correctIndex: 0,
          explanation: 'Activity 3 #3: Answer a — "Give me the bag. I\'ll help you."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1 (Page 84): "I can\'t reach that book. It\'s too far."',
          question: 'Which helpful response matches this problem?',
          choices: [
            'Pass him the book.',
            'Lend her your bike.',
            'Show him the instruction.',
            'Bring him some food.',
          ],
          correctIndex: 0,
          explanation: 'Activity 1 #3 matches (e): "Pass him the book."',
        ),
      ],
    ),
    'game_15b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 15B • Immediate Decisions (Will & Won\'t)',
      instructions:
          'Build or fix fresh immediate offers and promises using "will / \'ll" and "won\'t".',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered all 8 will & won\'t responses for Unit 15B!',
      items: [
        SentenceBuilderItem(
          prompt: '1. Immediate offer when a friend sees rain outside:',
          wordTiles: ['Wait', 'here', 'and', 'I\'ll', 'fetch', 'an', 'umbrella', 'for', 'you.'],
          answerSentence: 'Wait here and I\'ll fetch an umbrella for you.',
          explanation: 'Use "\'ll" + base verb ("fetch") for an immediate decision made right now.',
        ),
        SentenceBuilderItem(
          prompt: '2. Negative promise using "won\'t":',
          wordTiles: ['Don\'t', 'worry,', 'I', 'won\'t', 'tell', 'anyone', 'your', 'secret.'],
          answerSentence: 'Don\'t worry, I won\'t tell anyone your secret.',
          explanation: 'Use "won\'t" (will not) + base verb ("tell") for a negative promise.',
        ),
        SentenceBuilderItem(
          prompt: '3. Immediate offer to lift heavy boxes:',
          wordTiles: ['Those', 'boxes', 'look', 'heavy,', 'so', 'we\'ll', 'carry', 'them', 'upstairs.'],
          answerSentence: 'Those boxes look heavy, so we\'ll carry them upstairs.',
          explanation: 'Spontaneous decision when seeing a problem -> "we\'ll carry".',
        ),
        SentenceBuilderItem(
          prompt: '4. Immediate decision when you realize you forgot your pen:',
          wordTiles: ['I', 'forgot', 'my', 'pen,', 'so', 'I\'ll', 'borrow', 'one', 'now.'],
          answerSentence: 'I forgot my pen, so I\'ll borrow one now.',
          explanation: 'Decision made at the moment of speaking -> "I\'ll borrow".',
        ),
        SentenceBuilderItem(
          prompt: '5. Immediate negative decision because of heavy rain:',
          wordTiles: ['It\'s', 'raining', 'hard,', 'so', 'we', 'won\'t', 'walk', 'through', 'mud.'],
          answerSentence: 'It\'s raining hard, so we won\'t walk through mud.',
          explanation: '"won\'t" + base verb ("walk").',
        ),
        SentenceBuilderItem(
          prompt: '6. Choose the best immediate reply to: "The classroom window is stuck open!"',
          choiceOptions: [
            'Hold on, I\'ll close it for you.',
            'Hold on, I closed it tomorrow.',
            'Hold on, I\'ll closing it for you.',
            'Hold on, I won\'t closed it.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Hold on, I\'ll close it for you.',
          explanation: 'Immediate offer at the moment of speaking uses "\'ll + base verb".',
        ),
        SentenceBuilderItem(
          prompt: '7. Fix the mistake: "Grandma is resting, so I won\'t making any noise."',
          choiceOptions: [
            'Grandma is resting, so I won\'t make any noise.',
            'Grandma is resting, so I willn\'t make any noise.',
            'Grandma is resting, so I won\'t made any noise.',
            'Grandma is resting, so I didn\'t make any noise tomorrow.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Grandma is resting, so I won\'t make any noise.',
          explanation: 'After "won\'t", always use the base verb ("make").',
        ),
        SentenceBuilderItem(
          prompt: '8. Choose the best immediate decision when: "Oh no, the city bus is completely full!"',
          choiceOptions: [
            'Okay, we\'ll wait for the next bus.',
            'Okay, we waited for the next bus.',
            'Okay, we\'ll waits for the next bus.',
            'Okay, we won\'t waited here.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Okay, we\'ll wait for the next bus.',
          explanation: 'Unplanned decision at the moment of speaking -> "we\'ll wait".',
        ),
      ],
    ),
    'game_15b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 15B • Kindness & Daily Help',
      instructions:
          'Unscramble 8 fresh words about helping others, travel bags, and kindness!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 8 helping words for Unit 15B!',
      items: [
        WordScrambleItem(
          targetWord: 'fever',
          clue: 'High body temperature when someone is sick and needs rest and medicine.',
          meaning: 'High body temperature',
          imageAsset: 'assets/starter_images/u15b_2.jpg',
          hint: '5 letters: f e _ e r',
        ),
        WordScrambleItem(
          targetWord: 'suitcase',
          clue: 'Large rectangular travel bag with a handle for packing clothes.',
          meaning: 'Large travel bag',
          imageAsset: 'assets/starter_images/u15b_1.jpg',
          hint: '8 letters: s u _ t c _ s e',
        ),
        WordScrambleItem(
          targetWord: 'charger',
          clue: 'Cable and wall plug used to put power back into a dead phone.',
          meaning: 'Battery power cable',
          imageAsset: 'assets/starter_images/u15b_1.jpg',
          hint: '7 letters: c h _ r g _ r',
        ),
        WordScrambleItem(
          targetWord: 'kindness',
          clue: 'Friendly, generous behaviour that shows you care about helping others.',
          meaning: 'Caring and helpful spirit',
          imageAsset: 'assets/starter_images/u15b_2.jpg',
          hint: '8 letters: k i _ d n _ s s',
        ),
        WordScrambleItem(
          targetWord: 'polite',
          clue: 'Speaking respectfully with words like "please", "thank you", and "if you don\'t mind".',
          meaning: 'Having good manners',
          imageAsset: 'assets/starter_images/u15b_2.jpg',
          hint: '6 letters: p o _ i t e',
        ),
        WordScrambleItem(
          targetWord: 'grateful',
          clue: 'Feeling deeply thankful when someone lends a hand or solves your problem.',
          meaning: 'Thankful',
          imageAsset: 'assets/starter_images/unit15b_cover.jpg',
          hint: '8 letters: g r _ t e _ u l',
        ),
        WordScrambleItem(
          targetWord: 'patient',
          clue: 'Able to wait calmly without getting upset or angry.',
          meaning: 'Calm while waiting',
          imageAsset: 'assets/starter_images/u15b_2.jpg',
          hint: '7 letters: p a _ i e _ t',
        ),
        WordScrambleItem(
          targetWord: 'assist',
          clue: 'To help someone carry heavy bags, finish a chore, or solve a problem.',
          meaning: 'Give help to someone',
          imageAsset: 'assets/starter_images/unit15b_cover.jpg',
          hint: '6 letters: a s _ i s t',
        ),
      ],
    ),
  },
  readAlongPassages: [
    // =========================================================================
    // UNIT 14A READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_14a_channy_mum',
      unitId: '14A',
      title: 'Unit 14A Reading 1: Channy & Leakhana\'s Camping Chat (Page 76)',
      characterName: 'Channy & Leakhana',
      passageText:
          'Hi Mum. I\'m really looking forward to our camping trip! Have we got everything we need yet? '
          'Hey Channy. Your dad\'s already got a tent. And we already have a cooking pot, a gas stove and a pocket knife, so we don\'t need those. '
          'Oh, and we\'ve already got batteries. Have we got walking boots yet? No, we haven\'t got those yet. '
          'OK, my friend\'s family have a shoe shop. Why don\'t I ask them if they have walking boots? Oh that would be great, thanks Channy.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_14a_have_got',
      unitId: '14A',
      title: 'Unit 14A Reading 2: Offering Help & Packing Checklist (Pages 76–77)',
      characterName: 'Channy & Mum',
      passageText:
          'And have we got a torch and mosquito repellent yet? No, not yet. '
          'Do you want me to get those on the way home from university? Yes please, if you don\'t mind Channy. '
          'I can get a map too, from the shop near my university. Oh yes, please do Channy! Then we will have almost everything. '
          'Shall I look for some sleeping bags too? No, that\'s OK thanks Channy. Your dad\'s already got those.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 14B READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_14b_checklist',
      unitId: '14B',
      title: 'Unit 14B Reading 1: Richard\'s Family Checklist (Pages 78–79)',
      characterName: 'Richard, Tim, Vicki & Lynn',
      passageText:
          'Before we leave on our camping trip, we have many jobs to finish. '
          'I\'ve planned a route, and Mum\'s already packed the bags. '
          'Vicki, have you called the neighbours? No, Vicki hasn\'t called them yet, though she has booked a campsite. '
          'Has Tim checked the car yet? No, he hasn\'t loaded the car, and Lynn hasn\'t charged the phones yet. '
          'We will fill the car up, close the windows, prepare lunch, and decide what time to set off.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_14b_when_did',
      unitId: '14B',
      title: 'Unit 14B Reading 2: Present Perfect vs Past Simple (Pages 79–80)',
      characterName: 'Camping Prep Dialogue',
      passageText:
          'In both the past simple and the present perfect, we talk about an action that happened in the past. '
          'I rented a car last week when I thought about last week, and I have rented a car because I have a car now. '
          'Have you checked the car? Yes, I\'ve checked it. When did you check the car? I checked it this morning. '
          'Have you packed your bags? Yes, I\'ve packed my bags. No, I haven\'t packed my bags yet. I\'ll do it later.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 15A READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_15a_helping',
      unitId: '15A',
      title: 'Unit 15A Reading 1: Helpful Verbs in Action (Pages 81–82)',
      characterName: 'Friends & Family',
      passageText:
          'Can you pass me some salt please? Can you lend me some money please? I\'ll pay you back next week. '
          'My mother always helps me out when I have problems. '
          'The teacher usually gives students a short quiz at the end of each month. '
          'Come here! Let me show you my new bicycle. You\'re the first person to see it. '
          'You must be hungry. Can I get you anything to eat?',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_15a_two_objects',
      unitId: '15A',
      title: 'Unit 15A Reading 2: Verbs with Two Objects (Pages 82–83)',
      characterName: 'Two-Object Examples',
      passageText:
          'Leakhana lends Dara some money, and Leakhana lends some money to Dara. '
          'Tim gets Lynn a book, and Tim gets a book for Lynn. '
          'I\'ve sent him a message, and I\'ve sent a message to him. '
          'Kosal, I\'ll lend my English book to you. Richard, don\'t forget to get some bread for the kids. '
          'I\'ve given some flowers to my wife, and let me show my new football shoes to you.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 15B READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_15b_conv1_2',
      unitId: '15B',
      title: 'Unit 15B Reading 1: Conversations 1 & 2 (Page 84)',
      characterName: 'Tim, Kosal, Lynn & Richard',
      passageText:
          'On the journey to Mondulkiri, Tim is excited because it is the first time their families are camping together. '
          'Kosal wants to take pictures of the view, but his phone is dead. Tim says, "I\'ll lend you my power bank. Here you go, you can charge your phone." '
          'Kosal asks his mum to pass them two bottles of water. '
          'At the camping site, Lynn asks her dad, "Can I help you put up the tents too? Can you teach me how to do it?" '
          'Richard answers, "Definitely. Come here Lynn. I will show you the instructions step by step. Let\'s do this together."',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_15b_conv3_4',
      unitId: '15B',
      title: 'Unit 15B Reading 2: Conversations 3 & 4 (Page 84)',
      characterName: 'Vicki, Leakhana, Richard & Somnang',
      passageText:
          'Leakhana is unpacking the food boxes and says she needs to go to the market to get some fruit. '
          'Vicki decides right away, "I\'ll go with you too. I\'ll ask Richard to drive us there because Somnang\'s driven for the whole day already." '
          'Earlier on the way to Mondulkiri, Richard offered to take turns driving with Somnang. '
          'Somnang asked Leakhana for his sunglasses. She looked in the small red bag and then in the trunk at the back, saying, "Park for a minute and I\'ll get you your sunglasses."',
      maxPoints: 10,
    ),
  ],
  unitTests: [
    // =========================================================================
    // UNIT 14 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_14_1',
      unitId: '14',
      title: 'Unit 14 — Test 1',
      description:
          'Covers Unit 14A & 14B (Book Pages 75–80): "already" vs "not... yet" with have & have got, polite offers, Present Perfect vs Past Simple, camping equipment, and 12 pre-camping tasks.',
      accessCode: '1421',
      grammarQuestions: [
        TestQuestionItem(
          id: 'u14_t1_g1',
          prompt: '1. "Oh don\'t buy batteries! We\'ve _______ got a lot of them." (Unit 14A Activity 2C)',
          options: ['already', 'yet', 'before', 'ever'],
          correctAnswer: 'already',
          correctIndex: 0,
          explanation: 'Unit 14A Activity 2C: Use "already" to say we have something from before so we don\'t need to get it now.',
        ),
        TestQuestionItem(
          id: 'u14_t1_g2',
          prompt: '2. "I haven\'t got a map of Mondulkiri _______." (Unit 14A Activity 2C)',
          options: ['always', 'yet', 'already', 'too'],
          correctAnswer: 'yet',
          correctIndex: 1,
          explanation: 'Unit 14A Activity 2C: Use "not ... yet" to say we don\'t have it now so we need to get it.',
        ),
        TestQuestionItem(
          id: 'u14_t1_g3',
          prompt: '3. Choose the correct positive sentence with "have got": (Unit 14A Look Box)',
          options: [
            'Yes, we\'ve got a tent yet.',
            'Yes, we already haven\'t got a tent.',
            'Yes, we\'ve already got a tent.',
            'Yes, we\'re already got a tent.',
          ],
          correctAnswer: 'Yes, we\'ve already got a tent.',
          correctIndex: 2,
          explanation: 'Unit 14A Look Box (Page 77): "Yes, we\'ve already got a tent."',
        ),
        TestQuestionItem(
          id: 'u14_t1_g4',
          prompt: '4. "_______ we have a tent yet?" — "Yes, we already have a tent." (Unit 14A Look Box)',
          options: ['Have', 'Are', 'Does', 'Do'],
          correctAnswer: 'Do',
          correctIndex: 3,
          explanation: 'Unit 14A Look Box (Page 77): With main verb "have", questions start with "Do we have ... yet?".',
        ),
        TestQuestionItem(
          id: 'u14_t1_g5',
          prompt: '5. Choose Channy\'s polite offer phrase: "_______ I look for some sleeping bags too?" (Unit 14A Activity 4)',
          options: ['Shall', 'Already', 'Have', 'Yet'],
          correctAnswer: 'Shall',
          correctIndex: 0,
          explanation: 'Unit 14A Activity 4: Channy asks, "Shall I look for some sleeping bags too?"',
        ),
        TestQuestionItem(
          id: 'u14_t1_g6',
          prompt: '6. Complete the present perfect sentence: "I\'ve _______ a route." (Unit 14B Activity 3A)',
          options: ['plan', 'planned', 'planning', 'plans'],
          correctAnswer: 'planned',
          correctIndex: 1,
          explanation: 'Unit 14B Activity 3A & Look Box: "I\'ve planned a route." (plan -> planned).',
        ),
        TestQuestionItem(
          id: 'u14_t1_g7',
          prompt: '7. "_______ Tim checked the car yet?" (Unit 14B Activity 3A)',
          options: ['Have', 'Did', 'Has', 'Was'],
          correctAnswer: 'Has',
          correctIndex: 2,
          explanation: 'Unit 14B Activity 3A: With he/she/it (Tim), present perfect questions use "Has".',
        ),
        TestQuestionItem(
          id: 'u14_t1_g8',
          prompt: '8. "Lynn _______ charged the phones yet." (Unit 14B Activity 3A)',
          options: ['haven\'t', 'isn\'t', 'didn\'t', 'hasn\'t'],
          correctAnswer: 'hasn\'t',
          correctIndex: 3,
          explanation: 'Unit 14B Activity 3A: Negative present perfect for she/Lynn is "hasn\'t + V3".',
        ),
        TestQuestionItem(
          id: 'u14_t1_g9',
          prompt: '9. Choose the correct sentence when we focus on the RESULT NOW (not when it happened): (Unit 14B Look Box)',
          options: [
            'I have rented a car.',
            'I rented a car last week.',
            'I rent a car yesterday.',
            'I have rented a car last week.',
          ],
          correctAnswer: 'I have rented a car.',
          correctIndex: 0,
          explanation: 'Unit 14B Look Box (Page 79): Present perfect focuses on the result now (I have a car now).',
        ),
        TestQuestionItem(
          id: 'u14_t1_g10',
          prompt: '10. "Have you checked the car?" — "Yes, I\'ve checked it." — "When _______ you check the car?" (Unit 14B Activity 4B)',
          options: ['have', 'did', 'has', 'were'],
          correctAnswer: 'did',
          correctIndex: 1,
          explanation: 'Unit 14B Activity 4B Example: "When did you check the car?" -> "I checked it this morning."',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'u14_t1_v1',
          prompt: '1. Which item is a portable shelter you sleep inside when camping? (Unit 14A Activity 1 #1)',
          options: ['tent', 'torch', 'map', 'gas stove'],
          correctAnswer: 'tent',
          correctIndex: 0,
          explanation: 'Unit 14A Activity 1 #1: A tent is the camping shelter.',
        ),
        TestQuestionItem(
          id: 'u14_t1_v2',
          prompt: '2. What do you need to put inside a torch so it shines? (Unit 14A Activity 1 #5–6)',
          options: ['maps', 'batteries', 'pots', 'boots'],
          correctAnswer: 'batteries',
          correctIndex: 1,
          explanation: 'Unit 14A Activity 1 #5 & #6: A torch needs batteries.',
        ),
        TestQuestionItem(
          id: 'u14_t1_v3',
          prompt: '3. Which item stops mosquitoes from biting you at the campsite? (Unit 14A Activity 1 #7)',
          options: ['pocket knife', 'gas stove', 'mosquito repellent', 'sleeping bag'],
          correctAnswer: 'mosquito repellent',
          correctIndex: 2,
          explanation: 'Unit 14A Activity 1 #7: Mosquito repellent keeps mosquitoes away.',
        ),
        TestQuestionItem(
          id: 'u14_t1_v4',
          prompt: '4. Where did Richard invite Somnang and his family to go camping? (Unit 14A Activity 2)',
          options: ['England', 'Phnom Penh', 'Kep', 'Mondulkiri'],
          correctAnswer: 'Mondulkiri',
          correctIndex: 3,
          explanation: 'Unit 14A Activity 2B & 2C: Richard says, "I haven\'t got a map of Mondulkiri yet."',
        ),
        TestQuestionItem(
          id: 'u14_t1_v5',
          prompt: '5. Channy\'s friend\'s family has a shoe shop, so Channy asks them about _______. (Unit 14A Activity 4)',
          options: ['walking boots', 'cooking pots', 'batteries', 'a gas stove'],
          correctAnswer: 'walking boots',
          correctIndex: 0,
          explanation: 'Unit 14A Activity 4: "my friend\'s family have a shoe shop. Why don\'t I ask them if they have walking boots?"',
        ),
        TestQuestionItem(
          id: 'u14_t1_v6',
          prompt: '6. Which task means reserving a place to pitch your tent before you arrive? (Unit 14B Activity 1)',
          options: ['close the windows', 'book a campsite', 'fill the car up', 'charge the phone'],
          correctAnswer: 'book a campsite',
          correctIndex: 1,
          explanation: 'Unit 14B Activity 1 & 3B #1: "book a campsite".',
        ),
        TestQuestionItem(
          id: 'u14_t1_v7',
          prompt: '7. Which task means putting petrol into the car at a fuel station? (Unit 14B Activity 1 #2)',
          options: ['load the car', 'pack the bags', 'fill the car up', 'plan the route'],
          correctAnswer: 'fill the car up',
          correctIndex: 2,
          explanation: 'Unit 14B Activity 1 Picture 2: "fill the car up".',
        ),
        TestQuestionItem(
          id: 'u14_t1_v8',
          prompt: '8. Who does Vicki phone in Unit 14B Activity 3A to tell them the family is going away?',
          options: ['the weather forecast', 'the campsite', 'the lunch', 'the neighbours'],
          correctAnswer: 'the neighbours',
          correctIndex: 3,
          explanation: 'Unit 14B Activity 3A: "Vicki, have you called the neighbours?"',
        ),
        TestQuestionItem(
          id: 'u14_t1_v9',
          prompt: '9. What does "set off" mean in "decide what time to set off"? (Unit 14B Activity 1 #12)',
          options: [
            'start the journey',
            'turn off the phone',
            'unpack the tent',
            'eat dinner',
          ],
          correctAnswer: 'start the journey',
          correctIndex: 0,
          explanation: 'Unit 14B Activity 1 & 3B #6: "decide what time to set off" = choose when to leave.',
        ),
        TestQuestionItem(
          id: 'u14_t1_v10',
          prompt: '10. Drawing or choosing the road from Start to Finish on a map is "_______". (Unit 14B Activity 1 #9)',
          options: ['load the car', 'plan the route', 'close the windows', 'fill the car up'],
          correctAnswer: 'plan the route',
          correctIndex: 1,
          explanation: 'Unit 14B Activity 1 Picture 9: "plan the route".',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'u14_t1_p1',
          word: 'batteries',
          phoneticHint: '3 syllables: BAT-ter-ies',
          imagePaths: ['assets/starter_images/u14a_1.jpg'],
        ),
        VocabWord(
          id: 'u14_t1_p2',
          word: 'mosquito',
          phoneticHint: '3 syllables: mos-QUI-to',
          imagePaths: ['assets/starter_images/u14a_2.jpg'],
        ),
        VocabWord(
          id: 'u14_t1_p3',
          word: 'campsite',
          phoneticHint: '2 syllables: CAMP-site',
          imagePaths: ['assets/starter_images/unit14b_cover.jpg'],
        ),
        VocabWord(
          id: 'u14_t1_p4',
          word: 'neighbours',
          phoneticHint: '2 syllables: NEIGH-bours',
          imagePaths: ['assets/starter_images/u14b_2.jpg'],
        ),
        VocabWord(
          id: 'u14_t1_p5',
          word: 'forecast',
          phoneticHint: '2 syllables: FORE-cast',
          imagePaths: ['assets/starter_images/u14b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 14 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_14_2',
      unitId: '14',
      title: 'Unit 14 — Test 2',
      description:
          'Extension test for Unit 14: tests have/have got + already/yet, polite offers, and Present Perfect vs Past Simple with time expressions in 100% fresh scenarios.',
      accessCode: '1422',
      grammarQuestions: [
        TestQuestionItem(
          id: 'u14_t2_g1',
          prompt: '1. Choose the sentence that uses "already" and "yet" CORRECTLY in the same dialogue:',
          options: [
            'Have you bought the train tickets yet? — Yes, I\'ve already bought them, and I haven\'t packed my bag yet.',
            'Have you bought the train tickets already? — Yes, I\'ve bought them yet.',
            'Do you have got the train tickets yet? — No, I already haven\'t got them.',
            'Did you already bought the train tickets yet? — Yes, I have.',
          ],
          correctAnswer: 'Have you bought the train tickets yet? — Yes, I\'ve already bought them, and I haven\'t packed my bag yet.',
          correctIndex: 0,
          explanation: 'Use "yet" at the end of questions and negatives, and "already" before the main verb/V3 in positive sentences.',
        ),
        TestQuestionItem(
          id: 'u14_t2_g2',
          prompt: '2. Why is "We have visited Angkor Wat two years ago" grammatically INCORRECT?',
          options: [
            'Because "two years ago" names a finished past time, so we must use Past Simple ("visited"), not Present Perfect',
            'Because "visited" is an irregular verb',
            'Because "ago" can only be used with "already"',
            'Because plural "We" requires "has visited"',
          ],
          correctAnswer: 'Because "two years ago" names a finished past time, so we must use Past Simple ("visited"), not Present Perfect',
          correctIndex: 0,
          explanation: 'Specific finished time markers like "two years ago", "last week", and "yesterday" take Past Simple.',
        ),
        TestQuestionItem(
          id: 'u14_t2_g3',
          prompt: '3. Complete the two-part conversation: "_______ your cousin finished fixing the bicycle?" — "Yes, he _______ it half an hour ago."',
          options: [
            'Have / has fixed',
            'Has / fixed',
            'Did / has fixed',
            'Has / fixes',
          ],
          correctAnswer: 'Has / fixed',
          correctIndex: 1,
          explanation: 'The question asks about the result now ("Has your cousin finished...?"), while "half an hour ago" requires Past Simple ("fixed").',
        ),
        TestQuestionItem(
          id: 'u14_t2_g4',
          prompt: '4. Which is the correct V3 (past participle) spelling for all three regular verbs: tidy, stop, study?',
          options: [
            'tidyed / stoped / studyed',
            'tidied / stopped / studyed',
            'tidied / stopped / studied',
            'tidying / stopping / studying',
          ],
          correctAnswer: 'tidied / stopped / studied',
          correctIndex: 2,
          explanation: 'Consonant + y changes to -ied (tidied, studied), and short vowel + single consonant doubles (stopped).',
        ),
        TestQuestionItem(
          id: 'u14_t2_g5',
          prompt: '5. Spot the sentence that contains a grammar error:',
          options: [
            'I\'ve already washed the cooking pots, so they are clean now.',
            'Has Sophy closed the classroom windows yet?',
            'They haven\'t checked the engine oil yet.',
            'When have you booked the bus seats for Saturday?',
          ],
          correctAnswer: 'When have you booked the bus seats for Saturday?',
          correctIndex: 3,
          explanation: '"When...?" asks about a specific past time, so it requires Past Simple: "When did you book...?"',
        ),
        TestQuestionItem(
          id: 'u14_t2_g6',
          prompt: '6. Compare these two sentences: (A) "I have lost my house keys." vs (B) "I lost my house keys yesterday." Which explains the difference?',
          options: [
            '(A) means I still don\'t have my keys NOW; (B) focuses on WHEN the action happened yesterday',
            '(A) means I found my keys yesterday; (B) means I still have them',
            'Both (A) and (B) are in the Past Simple tense',
            '(B) is wrong because "yesterday" cannot be used with Past Simple',
          ],
          correctAnswer: '(A) means I still don\'t have my keys NOW; (B) focuses on WHEN the action happened yesterday',
          correctIndex: 0,
          explanation: 'Present Perfect connects a past action to its present result; Past Simple focuses on a finished time in the past.',
        ),
        TestQuestionItem(
          id: 'u14_t2_g7',
          prompt: '7. Complete the polite offer and polite refusal: "_______ I bring some cold water for the hikers?" — "No, _______, we\'ve already filled our bottles."',
          options: [
            'Do / I don\'t',
            'Shall / that\'s OK thanks',
            'Have / please do',
            'Already / never mind',
          ],
          correctAnswer: 'Shall / that\'s OK thanks',
          correctIndex: 1,
          explanation: '"Shall I...?" makes a polite offer, and "No, that\'s OK thanks" politely declines it.',
        ),
        TestQuestionItem(
          id: 'u14_t2_g8',
          prompt: '8. Which negative question/statement pair uses main verb "have" (WITHOUT "got") correctly?',
          options: [
            'Have you a spare torch? — No, I haven\'t a spare torch yet.',
            'Do you have got a spare torch? — No, I don\'t have got one.',
            'Do you have a spare torch yet? — No, I don\'t have one yet.',
            'Does she has a spare torch yet? — No, she doesn\'t has one.',
          ],
          correctAnswer: 'Do you have a spare torch yet? — No, I don\'t have one yet.',
          correctIndex: 2,
          explanation: 'Main verb "have" uses "Do/Does ... have ... yet?" and "don\'t/doesn\'t have ... yet".',
        ),
        TestQuestionItem(
          id: 'u14_t2_g9',
          prompt: '9. Complete the dialogue: "Has your uncle _______ the car with petrol yet?" — "Yes, he _______ it up before sunrise."',
          options: [
            'fill / filled',
            'filled / has filled',
            'filling / fills',
            'filled / filled',
          ],
          correctAnswer: 'filled / filled',
          correctIndex: 3,
          explanation: '"Has ... filled" (Present Perfect V3) + "filled it up before sunrise" (Past Simple for past time).',
        ),
        TestQuestionItem(
          id: 'u14_t2_g10',
          prompt: '10. Choose the best polite offer when your classmate says: "I haven\'t got a map of the national park yet, and the shop closes soon."',
          options: [
            'Do you want me to pick one up on my way home?',
            'No, that\'s OK thanks, you already got it.',
            'Have you got a map yesterday?',
            'I didn\'t got a map for you yet.',
          ],
          correctAnswer: 'Do you want me to pick one up on my way home?',
          correctIndex: 0,
          explanation: '"Do you want me to + base verb...?" is a polite, natural offer to help.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'u14_t2_v1',
          prompt: '1. Before hiking into a national park at night, why is it important to check that your torch has fresh batteries?',
          options: [
            'So your light will work safely along dark forest paths',
            'So the batteries can keep mosquitoes away from your tent',
            'So you can cook rice on the batteries',
            'So the batteries can call your neighbours',
          ],
          correctAnswer: 'So your light will work safely along dark forest paths',
          correctIndex: 0,
          explanation: 'A torch relies on batteries to shine in the dark.',
        ),
        TestQuestionItem(
          id: 'u14_t2_v2',
          prompt: '2. A hiker wants to boil water for noodles and soup far away from electricity. Which two items from Unit 14A does she need?',
          options: [
            'a sleeping bag and walking boots',
            'a gas stove and cooking pots',
            'a map and mosquito repellent',
            'a pocket knife and a tent',
          ],
          correctAnswer: 'a gas stove and cooking pots',
          correctIndex: 1,
          explanation: 'A portable gas stove heats food inside cooking pots.',
        ),
        TestQuestionItem(
          id: 'u14_t2_v3',
          prompt: '3. Which camping item protects your feet on steep, muddy, or rocky trails?',
          options: ['sleeping bags', 'cooking pots', 'walking boots', 'batteries'],
          correctAnswer: 'walking boots',
          correctIndex: 2,
          explanation: 'Sturdy walking boots support your feet on rough hiking trails.',
        ),
        TestQuestionItem(
          id: 'u14_t2_v4',
          prompt: '4. Before going away for a three-day weekend, why do families often call their neighbours and close all the windows?',
          options: [
            'To fill the car with petrol',
            'To buy a map of the province',
            'To cook lunch inside the car',
            'To keep their empty house safe and watched while they are gone',
          ],
          correctAnswer: 'To keep their empty house safe and watched while they are gone',
          correctIndex: 3,
          explanation: 'Closing windows and letting neighbours know helps protect the home while you travel.',
        ),
        TestQuestionItem(
          id: 'u14_t2_v5',
          prompt: '5. If the weekend weather forecast predicts heavy thunderstorms in the hills, what should a camping group do?',
          options: [
            'Pack waterproof gear or change their travel plan to stay safe',
            'Leave their tent and sleeping bags at home',
            'Set off without checking the roads or the car',
            'Open all their house windows before leaving',
          ],
          correctAnswer: 'Pack waterproof gear or change their travel plan to stay safe',
          correctIndex: 0,
          explanation: 'Listening to the weather forecast helps travellers prepare safely or adjust plans.',
        ),
        TestQuestionItem(
          id: 'u14_t2_v6',
          prompt: '6. Our school bus driver always _______ the tyres, brakes, and engine oil before a long provincial field trip.',
          options: ['packs', 'checks', 'charges', 'books'],
          correctAnswer: 'checks',
          correctIndex: 1,
          explanation: 'Inspecting the vehicle for safety is "checking" the car/bus.',
        ),
        TestQuestionItem(
          id: 'u14_t2_v7',
          prompt: '7. Once everyone\'s suitcases and tents were packed, Dad helped _______ them neatly into the back of the car.',
          options: ['reserve', 'forecast', 'load', 'charge'],
          correctAnswer: 'load',
          correctIndex: 2,
          explanation: 'Putting packed luggage into a vehicle is "loading" the car.',
        ),
        TestQuestionItem(
          id: 'u14_t2_v8',
          prompt: '8. When we arrived at the mountain river at dusk, we quickly put up our _______ before the mosquitoes came out.',
          options: ['pocket knife', 'weather forecast', 'gas stove', 'tent'],
          correctAnswer: 'tent',
          correctIndex: 3,
          explanation: 'A tent provides shelter for sleeping at the campsite.',
        ),
        TestQuestionItem(
          id: 'u14_t2_v9',
          prompt: '9. Why is it smart to book a campsite in advance during a busy holiday weekend?',
          options: [
            'Because popular campsites can fill up quickly and have no space left',
            'Because you don\'t need a tent if you book a campsite',
            'Because booking a campsite automatically fills the car with petrol',
            'Because maps only work after you book a campsite',
          ],
          correctAnswer: 'Because popular campsites can fill up quickly and have no space left',
          correctIndex: 0,
          explanation: 'Reserving a campsite in advance guarantees a space for your group.',
        ),
        TestQuestionItem(
          id: 'u14_t2_v10',
          prompt: '10. The tour leader looked at her watch and told everyone, "We will _______ at 6:00 a.m. tomorrow so we miss the traffic."',
          options: ['fill up', 'set off', 'close up', 'charge up'],
          correctAnswer: 'set off',
          correctIndex: 1,
          explanation: '"Set off" means to begin a trip or journey.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'u14_t2_p1',
          word: 'already',
          phoneticHint: '3 syllables: al-READ-y',
          imagePaths: ['assets/starter_images/unit14a_cover.jpg'],
        ),
        VocabWord(
          id: 'u14_t2_p2',
          word: 'repellent',
          phoneticHint: '3 syllables: re-PEL-lent',
          imagePaths: ['assets/starter_images/u14a_1.jpg'],
        ),
        VocabWord(
          id: 'u14_t2_p3',
          word: 'university',
          phoneticHint: '5 syllables: u-ni-VER-si-ty',
          imagePaths: ['assets/starter_images/u14a_2.jpg'],
        ),
        VocabWord(
          id: 'u14_t2_p4',
          word: 'prepare',
          phoneticHint: '2 syllables: pre-PARE',
          imagePaths: ['assets/starter_images/u14b_2.jpg'],
        ),
        VocabWord(
          id: 'u14_t2_p5',
          word: 'checked',
          phoneticHint: '1 syllable ending in /t/: /tʃekt/',
          imagePaths: ['assets/starter_images/u14b_1.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 15 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_15_1',
      unitId: '15',
      title: 'Unit 15 — Test 1',
      description:
          'Covers Unit 15A & 15B (Book Pages 81–86): Verbs with two objects (indirect & direct objects, rewriting with "to" or "for"), the 10-verb chain, Mondulkiri camping conversations, and "will / won\'t" for immediate decisions.',
      accessCode: '1521',
      grammarQuestions: [
        TestQuestionItem(
          id: 'u15_t1_g1',
          prompt: '1. In "Leakhana lends Dara some money.", what is "Dara"? (Unit 15A Look Box)',
          options: [
            'the indirect object (a person)',
            'the direct object (a thing)',
            'the main verb',
            'a preposition',
          ],
          correctAnswer: 'the indirect object (a person)',
          correctIndex: 0,
          explanation: 'Unit 15A Look Box (Page 82): Indirect object usually refers to a person and comes before the direct object.',
        ),
        TestQuestionItem(
          id: 'u15_t1_g2',
          prompt: '2. Put the words in the correct order: gave / phone / my / I / number / her (Unit 15A Activity 3)',
          options: [
            'I gave my phone number her.',
            'I gave her my phone number.',
            'Her gave I my phone number.',
            'I my phone number gave her.',
          ],
          correctAnswer: 'I gave her my phone number.',
          correctIndex: 1,
          explanation: 'Unit 15A Activity 3 Example: "I gave her my phone number."',
        ),
        TestQuestionItem(
          id: 'u15_t1_g3',
          prompt: '3. Rewrite "Leakhana lends Dara some money." with the direct object first: (Unit 15A Activity 4)',
          options: [
            'Leakhana lends some money for Dara.',
            'Leakhana lends to Dara some money.',
            'Leakhana lends some money to Dara.',
            'Leakhana lends Dara to some money.',
          ],
          correctAnswer: 'Leakhana lends some money to Dara.',
          correctIndex: 2,
          explanation: 'Unit 15A Activity 4b: "Leakhana lends some money to Dara."',
        ),
        TestQuestionItem(
          id: 'u15_t1_g4',
          prompt: '4. Rewrite "Tim gets Lynn a book." using "to" or "for": (Unit 15A Activity 4)',
          options: [
            'Tim gets a book to Lynn.',
            'Tim gets for Lynn a book.',
            'Tim gets Lynn for a book.',
            'Tim gets a book for Lynn.',
          ],
          correctAnswer: 'Tim gets a book for Lynn.',
          correctIndex: 3,
          explanation: 'Unit 15A Activity 4d: "Tim gets a book for Lynn."',
        ),
        TestQuestionItem(
          id: 'u15_t1_g5',
          prompt: '5. Rewrite "Richard, don\'t forget to get the kids some bread.": (Unit 15A Activity 5 #2)',
          options: [
            'Richard, don\'t forget to get some bread for the kids.',
            'Richard, don\'t forget to get some bread to the kids.',
            'Richard, don\'t forget to get for the kids some bread.',
            'Richard, don\'t forget to get the kids for some bread.',
          ],
          correctAnswer: 'Richard, don\'t forget to get some bread for the kids.',
          correctIndex: 0,
          explanation: 'Unit 15A Activity 5 #2: "get" takes "for" when the direct object comes first.',
        ),
        TestQuestionItem(
          id: 'u15_t1_g6',
          prompt: '6. When do we use "will" according to the Unit 15B Look Box?',
          options: [
            'Only for finished actions last week',
            'To express what we want to do in the future at the time of speaking (no prior planning)',
            'Only for daily habits every morning',
            'To talk about things that happened a year ago',
          ],
          correctAnswer: 'To express what we want to do in the future at the time of speaking (no prior planning)',
          correctIndex: 1,
          explanation: 'Unit 15B Look Box (Page 85): "We can use will to express what we want to do in the future at the time of our speaking. In other words, there is no planning."',
        ),
        TestQuestionItem(
          id: 'u15_t1_g7',
          prompt: '7. "I forgot to tell you that I\'m going to the beach for Water Festival. Do you want to go too?" (Unit 15B Activity 3 #1)',
          options: [
            'Really? I\'m going with you too.',
            'Really? I went with you too.',
            'Really? I\'ll go with you too.',
            'Really? I won\'t went with you.',
          ],
          correctAnswer: 'Really? I\'ll go with you too.',
          correctIndex: 2,
          explanation: 'Unit 15B Activity 3 #1 (a): An immediate decision made right now uses "\'ll" (will).',
        ),
        TestQuestionItem(
          id: 'u15_t1_g8',
          prompt: '8. What is the short form of "will not"? (Unit 15B Look Box)',
          options: ['willn\'t', 'wouldn\'t', 'don\'t', 'won\'t'],
          correctAnswer: 'won\'t',
          correctIndex: 3,
          explanation: 'Unit 15B Look Box (Page 86): "will not = won\'t".',
        ),
        TestQuestionItem(
          id: 'u15_t1_g9',
          prompt: '9. "She needs to study for her exams." — "Okay. I _______ her." (Unit 15B Activity 5 #2)',
          options: ['won\'t disturb', 'will disturb', 'disturbed', 'won\'t disturbing'],
          correctAnswer: 'won\'t disturb',
          correctIndex: 0,
          explanation: 'Unit 15B Activity 5 #2: "Okay. I won\'t disturb her."',
        ),
        TestQuestionItem(
          id: 'u15_t1_g10',
          prompt: '10. Which form of the verb follows "will" or "won\'t"? (Unit 15B Look Box)',
          options: [
            'verb + -ing',
            'base verb (e.g. go, help, bring)',
            'past tense V2',
            'verb + -s',
          ],
          correctAnswer: 'base verb (e.g. go, help, bring)',
          correctIndex: 1,
          explanation: 'Unit 15B Look Box (Page 85): Subject + will / won\'t + base verb.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'u15_t1_v1',
          prompt: '1. "Can you _______ me some salt please?" (Unit 15A Activity 1B Example)',
          options: ['pass', 'promise', 'borrow', 'help'],
          correctAnswer: 'pass',
          correctIndex: 0,
          explanation: 'Unit 15A Activity 1B Example: "Can you pass me some salt please?"',
        ),
        TestQuestionItem(
          id: 'u15_t1_v2',
          prompt: '2. "Can you _______ me some money please? I\'ll pay you back next week." (Unit 15A Activity 1B #1)',
          options: ['borrow', 'lend', 'show', 'buy'],
          correctAnswer: 'lend',
          correctIndex: 1,
          explanation: 'Unit 15A Activity 1B #1: "Can you lend me some money please?"',
        ),
        TestQuestionItem(
          id: 'u15_t1_v3',
          prompt: '3. "My mother always _______ me out when I have problems." (Unit 15A Activity 1B #2)',
          options: ['passes', 'borrows', 'helps', 'lends'],
          correctAnswer: 'helps',
          correctIndex: 2,
          explanation: 'Unit 15A Activity 1B #2: "helps me out".',
        ),
        TestQuestionItem(
          id: 'u15_t1_v4',
          prompt: '4. "Come here! Let me _______ you my new bicycle. You\'re the first person to see it." (Unit 15A Activity 1B #4)',
          options: ['borrow', 'lend', 'pass', 'show'],
          correctAnswer: 'show',
          correctIndex: 3,
          explanation: 'Unit 15A Activity 1B #4: "Let me show you my new bicycle."',
        ),
        TestQuestionItem(
          id: 'u15_t1_v5',
          prompt: '5. "Tim will bring her a _______ book." (Unit 15A Activity 3 #4)',
          options: ['cartoon', 'salt', 'bread', 'quiz'],
          correctAnswer: 'cartoon',
          correctIndex: 0,
          explanation: 'Unit 15A Activity 3 #4: "Tim will bring her a cartoon book."',
        ),
        TestQuestionItem(
          id: 'u15_t1_v6',
          prompt: '6. Kosal\'s phone is dead, so Tim lends him a _______. (Unit 15B Conversation 1)',
          options: ['bottle of water', 'power bank', 'food box', 'tent'],
          correctAnswer: 'power bank',
          correctIndex: 1,
          explanation: 'Unit 15B Conversation 1 (Page 84): "I\'ll lend you my power bank."',
        ),
        TestQuestionItem(
          id: 'u15_t1_v7',
          prompt: '7. Richard says he will show Lynn the tent _______ step by step. (Unit 15B Conversation 2)',
          options: ['sunglasses', 'snacks', 'instructions', 'medicine'],
          correctAnswer: 'instructions',
          correctIndex: 2,
          explanation: 'Unit 15B Conversation 2 (Page 84): "I will show you the instructions step by step."',
        ),
        TestQuestionItem(
          id: 'u15_t1_v8',
          prompt: '8. Where does Leakhana find Somnang\'s sunglasses? (Unit 15B Conversation 4)',
          options: [
            'in the food boxes',
            'at the market',
            'on top of the tent',
            'in the other bag in the trunk at the back',
          ],
          correctAnswer: 'in the other bag in the trunk at the back',
          correctIndex: 3,
          explanation: 'Unit 15B Conversation 4 (Page 84): "I think they\'re in the other bag in the trunk at the back."',
        ),
        TestQuestionItem(
          id: 'u15_t1_v9',
          prompt: '9. "I have a bad headache." — "I\'ll get you some _______." (Unit 15B Activity 5 #1)',
          options: ['medicine', 'sunglasses', 'instructions', 'homework'],
          correctAnswer: 'medicine',
          correctIndex: 0,
          explanation: 'Unit 15B Activity 5 #1: "I\'ll get you some medicine."',
        ),
        TestQuestionItem(
          id: 'u15_t1_v10',
          prompt: '10. In Unit 15B Conversation 4, Richard says to Somnang: "If you\'re tired, I can _______ with you."',
          options: ['wake up', 'take turns', 'disturb', 'unpack'],
          correctAnswer: 'take turns',
          correctIndex: 1,
          explanation: 'Unit 15B Conversation 4 (Page 84): "If you\'re tired, I can take turns with you."',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'u15_t1_p1',
          word: 'promise',
          phoneticHint: '2 syllables: PROM-ise',
          imagePaths: ['assets/starter_images/u15a_1.jpg'],
        ),
        VocabWord(
          id: 'u15_t1_p2',
          word: 'borrow',
          phoneticHint: '2 syllables: BOR-row',
          imagePaths: ['assets/starter_images/u15a_1.jpg'],
        ),
        VocabWord(
          id: 'u15_t1_p3',
          word: 'bicycle',
          phoneticHint: '3 syllables: BI-cy-cle',
          imagePaths: ['assets/starter_images/u15a_2.jpg'],
        ),
        VocabWord(
          id: 'u15_t1_p4',
          word: 'instructions',
          phoneticHint: '3 syllables: in-STRUC-tions',
          imagePaths: ['assets/starter_images/u15b_1.jpg'],
        ),
        VocabWord(
          id: 'u15_t1_p5',
          word: 'medicine',
          phoneticHint: '2–3 syllables: MED-i-cine',
          imagePaths: ['assets/starter_images/u15b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 15 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_15_2',
      unitId: '15',
      title: 'Unit 15 — Test 2',
      description:
          'Extension test for Unit 15: tests two-object verbs with "to" vs "for", lend vs borrow, and spontaneous "will / \'ll / won\'t" decisions in 100% fresh scenarios.',
      accessCode: '1522',
      grammarQuestions: [
        TestQuestionItem(
          id: 'u15_t2_g1',
          prompt: '1. Choose the correct pair of sentences that share the EXACT same meaning:',
          options: [
            'Aunt Malis baked her nephew some cookies. = Aunt Malis baked some cookies for her nephew.',
            'Aunt Malis baked her nephew some cookies. = Aunt Malis baked some cookies to her nephew.',
            'Aunt Malis baked some cookies her nephew. = Aunt Malis baked for her nephew some cookies.',
            'Aunt Malis baked her nephew to some cookies. = Aunt Malis baked some cookies.',
          ],
          correctAnswer: 'Aunt Malis baked her nephew some cookies. = Aunt Malis baked some cookies for her nephew.',
          correctIndex: 0,
          explanation: '"bake" (making something for someone\'s benefit) uses "for" when the direct object comes first.',
        ),
        TestQuestionItem(
          id: 'u15_t2_g2',
          prompt: '2. Which verb in this group normally takes "FOR" (not "to") when the direct object comes before the person?',
          options: ['send', 'buy', 'show', 'lend'],
          correctAnswer: 'buy',
          correctIndex: 1,
          explanation: '"buy something for someone", whereas "send", "show", and "lend" take "to someone".',
        ),
        TestQuestionItem(
          id: 'u15_t2_g3',
          prompt: '3. Identify the indirect object and direct object in: "The librarian handed the visitors a colourful map."',
          options: [
            'indirect object = a colourful map; direct object = the visitors',
            'indirect object = The librarian; direct object = handed',
            'indirect object = the visitors; direct object = a colourful map',
            'indirect object = handed; direct object = the visitors',
          ],
          correctAnswer: 'indirect object = the visitors; direct object = a colourful map',
          correctIndex: 2,
          explanation: 'The person receiving ("the visitors") is the indirect object; the thing ("a colourful map") is the direct object.',
        ),
        TestQuestionItem(
          id: 'u15_t2_g4',
          prompt: '4. Fix the mistake in: "Can you lend to me your dictionary for five minutes?"',
          options: [
            'Can you lend me your dictionary for five minutes?',
            'Can you lend your dictionary me for five minutes?',
            'Can you borrow me your dictionary for five minutes?',
            'Can you lend for me your dictionary for five minutes?',
          ],
          correctAnswer: 'Can you lend me your dictionary for five minutes?',
          correctIndex: 0,
          explanation: 'Either "lend me your dictionary" (no "to") OR "lend your dictionary to me".',
        ),
        TestQuestionItem(
          id: 'u15_t2_g5',
          prompt: '5. Choose the correct sentence using "borrow" or "lend":',
          options: [
            'Could you borrow me your umbrella until tomorrow?',
            'May I borrow your umbrella until tomorrow?',
            'Please lend your umbrella from me until tomorrow.',
            'I can borrow you my spare umbrella.',
          ],
          correctAnswer: 'May I borrow your umbrella until tomorrow?',
          correctIndex: 1,
          explanation: 'You "borrow" something FROM someone; you "lend" something TO someone.',
        ),
        TestQuestionItem(
          id: 'u15_t2_g6',
          prompt: '6. Look at the dialogue: "The classroom projector isn\'t working!" — "Wait a second, _______ the IT teacher right now."',
          options: [
            'I called',
            'I calling',
            'I\'ll call',
            'I won\'t called',
          ],
          correctAnswer: 'I\'ll call',
          correctIndex: 2,
          explanation: 'An immediate helpful decision made at the moment of speaking uses "\'ll + base verb".',
        ),
        TestQuestionItem(
          id: 'u15_t2_g7',
          prompt: '7. Complete both blanks accurately: "This tea is way too hot for the children." — "Okay, I _______ them hot tea; I _______ them cold apple juice instead."',
          options: [
            'will give / won\'t get',
            'won\'t giving / will getting',
            'didn\'t give / gave',
            'won\'t give / will get',
          ],
          correctAnswer: 'won\'t give / will get',
          correctIndex: 3,
          explanation: 'Immediate negative decision ("won\'t give") + immediate positive offer ("will get") + base verbs.',
        ),
        TestQuestionItem(
          id: 'u15_t2_g8',
          prompt: '8. Which sentence has a grammar mistake with "will / won\'t"?',
          options: [
            'Don\'t carry all those textbooks yourself—I\'ll helps you.',
            'We won\'t leave the school gate until your parents arrive.',
            'Will you pass me the scissors, please?',
            'She\'ll send the homework schedule to you tonight.',
          ],
          correctAnswer: 'Don\'t carry all those textbooks yourself—I\'ll helps you.',
          correctIndex: 0,
          explanation: 'After "will / \'ll", always use the base verb ("help"), never "helps".',
        ),
        TestQuestionItem(
          id: 'u15_t2_g9',
          prompt: '9. Complete the rewrite: "Our neighbour gave the hungry stray puppy a bowl of rice." -> "Our neighbour gave a bowl of rice _______."',
          options: [
            'for the hungry stray puppy',
            'to the hungry stray puppy',
            'at the hungry stray puppy',
            'the hungry stray puppy',
          ],
          correctAnswer: 'to the hungry stray puppy',
          correctIndex: 1,
          explanation: '"give" takes the preposition "to" when the direct object comes first.',
        ),
        TestQuestionItem(
          id: 'u15_t2_g10',
          prompt: '10. Why do we use "will" in "Oh, you dropped your folders! I\'ll pick them up for you"?',
          options: [
            'Because it was planned last month on a calendar',
            'Because it is a finished action from yesterday',
            'Because it is a spontaneous offer decided at the moment of speaking',
            'Because "will" always means a negative refusal',
          ],
          correctAnswer: 'Because it is a spontaneous offer decided at the moment of speaking',
          correctIndex: 2,
          explanation: '"will / \'ll" expresses an unplanned, immediate decision or offer made right when speaking.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'u15_t2_v1',
          prompt: '1. At lunch, Nita reaches for the pepper bottle at the far end of the table and says, "Could you _______ me the pepper, please?"',
          options: ['pass', 'borrow', 'promise', 'disturb'],
          correctAnswer: 'pass',
          correctIndex: 0,
          explanation: '"Pass" means to pick up something nearby and hand it across to someone.',
        ),
        TestQuestionItem(
          id: 'u15_t2_v2',
          prompt: '2. Sopheap really wanted to read the new comic, so he _______ it from his friend and promised to return it on Monday.',
          options: ['lent', 'borrowed', 'bought', 'promised'],
          correctAnswer: 'borrowed',
          correctIndex: 1,
          explanation: 'Taking something temporarily from someone and returning it later is "borrow".',
        ),
        TestQuestionItem(
          id: 'u15_t2_v3',
          prompt: '3. When the older brother was too busy studying for his exam, his little sister quietly closed the door so she wouldn\'t _______ him.',
          options: ['promise', 'pass', 'disturb', 'show'],
          correctAnswer: 'disturb',
          correctIndex: 2,
          explanation: '"Disturb" means to interrupt or bother someone who is busy or resting.',
        ),
        TestQuestionItem(
          id: 'u15_t2_v4',
          prompt: '4. On a long three-hour drive across the province, two drivers can _______ every hour so neither person gets too tired.',
          options: ['wake up', 'give up', 'pay back', 'take turns'],
          correctAnswer: 'take turns',
          correctIndex: 3,
          explanation: '"Take turns" means sharing a job one after the other.',
        ),
        TestQuestionItem(
          id: 'u15_t2_v5',
          prompt: '5. Because my classmate didn\'t understand the science project steps, I offered to _______ him the diagram in my notebook.',
          options: ['show', 'borrow', 'disturb', 'wake'],
          correctAnswer: 'show',
          correctIndex: 0,
          explanation: '"Show someone something" means letting them look at it so they understand.',
        ),
        TestQuestionItem(
          id: 'u15_t2_v6',
          prompt: '6. My little sister has a terrible cough and a sore throat, so Mum is going to the pharmacy to buy her some _______.',
          options: ['sunglasses', 'medicine', 'instructions', 'homework'],
          correctAnswer: 'medicine',
          correctIndex: 1,
          explanation: 'Medicine is bought at a pharmacy to help someone recover from illness.',
        ),
        TestQuestionItem(
          id: 'u15_t2_v7',
          prompt: '7. "I\'m freezing out here in the wind!" Which immediate helpful offer fits BEST?',
          options: [
            'I\'ll lend you my extra sweater.',
            'I\'ll get you a glass of ice water.',
            'I won\'t lend you any sunglasses.',
            'I\'ll wake you up early tomorrow.',
          ],
          correctAnswer: 'I\'ll lend you my extra sweater.',
          correctIndex: 0,
          explanation: 'Offering a warm sweater directly solves the problem of feeling cold.',
        ),
        TestQuestionItem(
          id: 'u15_t2_v8',
          prompt: '8. When we reached the flat tyre on our bicycle, my uncle didn\'t just watch—he immediately _______ us out with his repair tools.',
          options: ['borrowed', 'promised', 'helped', 'disturbed'],
          correctAnswer: 'helped',
          correctIndex: 2,
          explanation: '"Help someone out" means assisting them when they face a difficulty.',
        ),
        TestQuestionItem(
          id: 'u15_t2_v9',
          prompt: '9. After hiking for two hours in the hot sun without a drink, everyone in the group felt very _______.',
          options: ['broken', 'noisy', 'distant', 'thirsty'],
          correctAnswer: 'thirsty',
          correctIndex: 3,
          explanation: 'Needing water to drink is feeling "thirsty".',
        ),
        TestQuestionItem(
          id: 'u15_t2_v10',
          prompt: '10. Father put the heavy boxes inside the car _______ at the back before closing it and starting the drive.',
          options: ['trunk', 'power bank', 'snack', 'quiz'],
          correctAnswer: 'trunk',
          correctIndex: 0,
          explanation: 'The storage compartment at the back of a car is the "trunk".',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'u15_t2_p1',
          word: 'sunglasses',
          phoneticHint: '3 syllables: SUN-glass-es',
          imagePaths: ['assets/starter_images/u15b_1.jpg'],
        ),
        VocabWord(
          id: 'u15_t2_p2',
          word: 'disturb',
          phoneticHint: '2 syllables: dis-TURB',
          imagePaths: ['assets/starter_images/u15b_2.jpg'],
        ),
        VocabWord(
          id: 'u15_t2_p3',
          word: 'thirsty',
          phoneticHint: '2 syllables: THIRS-ty',
          imagePaths: ['assets/starter_images/unit15b_cover.jpg'],
        ),
        VocabWord(
          id: 'u15_t2_p4',
          word: 'cartoon',
          phoneticHint: '2 syllables: car-TOON',
          imagePaths: ['assets/starter_images/unit15a_cover.jpg'],
        ),
        VocabWord(
          id: 'u15_t2_p5',
          word: 'message',
          phoneticHint: '2 syllables: MES-sage',
          imagePaths: ['assets/starter_images/u15a_2.jpg'],
        ),
      ],
    ),
  ],
);
