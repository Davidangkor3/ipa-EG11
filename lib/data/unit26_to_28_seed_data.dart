import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import '../screens/unit_games_screens.dart';

/// Complete seed bundle for:
/// - Unit 26  (Book Pages 141–144, PDF Pages 1–4): "REVIEW (UNITS 21–25)"
/// - Unit 27A (Book Pages 145–147, PDF Pages 5–7): "HOUSEHOLD CHORES"
/// - Unit 27B (Book Pages 148–150, PDF Pages 8–10): "HOUSEHOLD CHORES"
/// - Unit 28A (Book Pages 151–153, PDF Pages 11–13): "HEALTHY LIVING"
/// - Unit 28B (Book Pages 154–156, PDF Pages 14–16): "HEALTHY LIVING"
final UnitSeedBundle kUnit26To28SeedBundle = UnitSeedBundle(
  units: [
    BookUnitConfig(
      unitId: '26',
      title: 'Unit 26 — Review (Units 21–25)',
      subtitle:
          'Review Unit (Book Pages 141–144): Funan era & Queen Soma, Queen Elizabeth II, past simple & past continuous with "while", indirect questions about famous buildings, passive voice on Angkor temples, modals of probability, and mystery creatures (yetis, ghosts, vampires).',
      pdfPageRange: 'Book Pages 141–144',
      coverImagePath: 'assets/starter_images/unit26_cover.jpg',
      aims: [
        'Talk about historical events and two actions happening at the same time using past simple and past continuous with "while".',
        'Make indirect questions and passive sentences to ask and give information about famous world buildings and the Angkor temples.',
        'Talk about probability with modals (must, may, might, could, can\'t) and describe mystery stories (yetis, ghosts, vampires).',
      ],
    ),
    BookUnitConfig(
      unitId: '27A',
      title: 'Unit 27A — Household Chores',
      subtitle:
          'Lesson A (Book Pages 145–147): Household chore phrases, Channy\'s Sunday chore list from Leakhana, Somnang, Kosal & Pisey, using "make" (focus on result) vs "do" (focus on action), and asking & reporting about chores.',
      pdfPageRange: 'Book Pages 145–147',
      coverImagePath: 'assets/starter_images/unit27a_cover.jpg',
      aims: [
        'Use "do" and "make" accurately with common activities around the house.',
        'Understand Channy\'s Sunday chore requests from Leakhana, Somnang, Kosal, and Pisey.',
        'Ask, answer, and report about household activities using "do" and "make".',
      ],
    ),
    BookUnitConfig(
      unitId: '27B',
      title: 'Unit 27B — Household Chores',
      subtitle:
          'Lesson B (Book Pages 148–150): Sokha & Kosal\'s Sunday chore conversation, differentiating "do" and "make" collocations (dishes, ironing, gardening, decision, phone call, promise), and describing Tim\'s family housework schedule.',
      pdfPageRange: 'Book Pages 148–150',
      coverImagePath: 'assets/starter_images/unit27b_cover.jpg',
      aims: [
        'Differentiate between "make" and "do" and match them to common household tasks.',
        'Understand Sokha and Kosal\'s conversation about Sunday chores and sequence their tasks.',
        'Describe a family housework schedule using time expressions and "do" / "make" collocations.',
      ],
    ),
    BookUnitConfig(
      unitId: '28A',
      title: 'Unit 28A — Healthy Living',
      subtitle:
          'Lesson A (Book Pages 151–153): Healthy nutrients vs unhealthy things in food, parts of the body (heart, brain, muscles, teeth, blood), voice-down tag questions to check information, and skimming & scanning the Food Factsheet.',
      pdfPageRange: 'Book Pages 151–153',
      coverImagePath: 'assets/starter_images/unit28a_cover.jpg',
      aims: [
        'Talk about nutrition (proteins, vitamins, good fats, carbohydrates, trace elements) and what different foods are good or bad for.',
        'Use voice-down tag questions ("doesn\'t it?", "aren\'t they?", "haven\'t we?") to check information you think you know, and give short replies.',
        'Practise skimming and scanning a Food Factsheet to find specific nutrition facts.',
      ],
    ),
    BookUnitConfig(
      unitId: '28B',
      title: 'Unit 28B — Healthy Living',
      subtitle:
          'Lesson B (Book Pages 154–156): Common exercises, cardio (fitness & losing weight) vs resistance training (strength & building muscles), voice-up tag questions when not sure, and skimming & scanning "Improving Fitness" & "Gaining Strength".',
      pdfPageRange: 'Book Pages 154–156',
      coverImagePath: 'assets/starter_images/unit28b_cover.jpg',
      aims: [
        'Identify common exercises and explain the difference between cardio (fitness) and resistance training (strength).',
        'Ask voice-up tag questions ("mustn\'t they?", "couldn\'t it?", "is it?") when you are not sure and want to check.',
        'Skim and scan texts without headings by looking for keywords, and write advice about diet and exercise.',
      ],
    ),
  ],
  categories: [
    // =========================================================================
    // UNIT 26 VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-26-history-buildings',
      name: '26: History & Famous Buildings',
      bookName: 'Unit 26',
      description:
          'Unit 26 (Pages 141–143): Key vocabulary from the Funan era summary, Queen Elizabeth\'s notes, and famous world monuments.',
      coverImagePath: 'assets/starter_images/u26_1.jpg',
      accessCode: '2601',
      words: [
        VocabWord(
          id: 'w-26-1',
          word: 'civilisation',
          phoneticHint: 'An advanced early society (Funan was an early civilisation in Cambodia)',
          imagePaths: ['assets/starter_images/u26_1.jpg'],
        ),
        VocabWord(
          id: 'w-26-2',
          word: 'accounts',
          phoneticHint: 'Written historical records (Chinese accounts of Funan times)',
          imagePaths: ['assets/starter_images/u26_1.jpg'],
        ),
        VocabWord(
          id: 'w-26-3',
          word: 'era',
          phoneticHint: 'A distinct period of history (the Funan era; the Chenla era)',
          imagePaths: ['assets/starter_images/u26_1.jpg'],
        ),
        VocabWord(
          id: 'w-26-4',
          word: 'trade',
          phoneticHint: 'Buying and selling goods between ports (Funan traded with China and India)',
          imagePaths: ['assets/starter_images/u26_1.jpg'],
        ),
        VocabWord(
          id: 'w-26-5',
          word: 'impact',
          phoneticHint: 'A strong effect or influence (India had a big impact on Cambodian culture)',
          imagePaths: ['assets/starter_images/u26_1.jpg'],
        ),
        VocabWord(
          id: 'w-26-6',
          word: 'significant',
          phoneticHint: 'Very important (Queen Soma was one of the most significant people)',
          imagePaths: ['assets/starter_images/u26_1.jpg'],
        ),
        VocabWord(
          id: 'w-26-7',
          word: 'military chief',
          phoneticHint: 'Leader who has control of the army (Queen Soma was also the military chief)',
          imagePaths: ['assets/starter_images/u26_1.jpg'],
        ),
        VocabWord(
          id: 'w-26-8',
          word: 'pharaohs',
          phoneticHint: 'Ancient Egyptian rulers placed inside the Pyramids',
          imagePaths: ['assets/starter_images/u26_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-26-temples-mysteries',
      name: '26: Temples & Mystery Creatures',
      bookName: 'Unit 26',
      description:
          'Unit 26 (Pages 143–144): Angkor temple construction terms and mystery story vocabulary (yetis, ghosts, vampires).',
      coverImagePath: 'assets/starter_images/u26_2.jpg',
      accessCode: '2602',
      words: [
        VocabWord(
          id: 'w-26-9',
          word: 'sandstone',
          phoneticHint: 'Stone type used to build Angkor Wat (large sandstone bricks)',
          imagePaths: ['assets/starter_images/u26_2.jpg'],
        ),
        VocabWord(
          id: 'w-26-10',
          word: 'canals',
          phoneticHint: 'Water channels used for transportation and irrigation at Angkor',
          imagePaths: ['assets/starter_images/u26_2.jpg'],
        ),
        VocabWord(
          id: 'w-26-11',
          word: 'irrigation',
          phoneticHint: 'Supplying water to land and crops via canals',
          imagePaths: ['assets/starter_images/u26_2.jpg'],
        ),
        VocabWord(
          id: 'w-26-12',
          word: 'Buddhism',
          phoneticHint: 'Religion to which Prasat Bayon was originally dedicated',
          imagePaths: ['assets/starter_images/u26_2.jpg'],
        ),
        VocabWord(
          id: 'w-26-13',
          word: 'heir',
          phoneticHint: 'Next person in line to rule (Prince Charles is heir to the throne)',
          imagePaths: ['assets/starter_images/u26_2.jpg'],
        ),
        VocabWord(
          id: 'w-26-14',
          word: 'yeti',
          phoneticHint: 'Large mysterious creature (at least 1.8m tall) said to live in the Himalayas',
          imagePaths: ['assets/starter_images/u26_2.jpg'],
        ),
        VocabWord(
          id: 'w-26-15',
          word: 'ghost',
          phoneticHint: 'Spirit of a dead person; may appear as a white misty figure',
          imagePaths: ['assets/starter_images/u26_2.jpg'],
        ),
        VocabWord(
          id: 'w-26-16',
          word: 'vampire',
          phoneticHint: 'Mythical creature that drinks blood, avoids sunlight, and has no mirror reflection',
          imagePaths: ['assets/starter_images/u26_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 27A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-27a-do-chores',
      name: '27A: Chores with "Do"',
      bookName: 'Unit 27A',
      description:
          'Unit 27A (Pages 145–147): Action-focused household chores using "do" from Activities 1–5.',
      coverImagePath: 'assets/starter_images/u27a_1.jpg',
      accessCode: '2701',
      words: [
        VocabWord(
          id: 'w-27a-1',
          word: 'do homework',
          phoneticHint: 'Study school tasks at home (Channy helps when Kosal does his homework)',
          imagePaths: ['assets/starter_images/u27a_1.jpg'],
        ),
        VocabWord(
          id: 'w-27a-2',
          word: 'do the laundry',
          phoneticHint: 'Wash dirty clothes (Leakhana asks Channy to do the laundry)',
          imagePaths: ['assets/starter_images/u27a_1.jpg'],
        ),
        VocabWord(
          id: 'w-27a-3',
          word: 'do the cleaning',
          phoneticHint: 'Sweep, mop, and tidy the house (Can you do the cleaning for me?)',
          imagePaths: ['assets/starter_images/u27a_1.jpg'],
        ),
        VocabWord(
          id: 'w-27a-4',
          word: 'do the cooking',
          phoneticHint: 'Prepare meals (Look box example for action-focused "do")',
          imagePaths: ['assets/starter_images/u27a_1.jpg'],
        ),
        VocabWord(
          id: 'w-27a-5',
          word: 'do the washing',
          phoneticHint: 'Wash clothes or household items (Activity 5A phrase)',
          imagePaths: ['assets/starter_images/u27a_1.jpg'],
        ),
        VocabWord(
          id: 'w-27a-6',
          word: 'do the shopping',
          phoneticHint: 'Buy food and household goods (Activity 5A phrase)',
          imagePaths: ['assets/starter_images/u27a_1.jpg'],
        ),
        VocabWord(
          id: 'w-27a-7',
          word: 'do housework',
          phoneticHint: 'General cleaning and chores around the home (Activity 5A)',
          imagePaths: ['assets/starter_images/u27a_1.jpg'],
        ),
        VocabWord(
          id: 'w-27a-8',
          word: 'make my bed',
          phoneticHint: 'Tidy sheets and pillows after waking up (I always make my bed)',
          imagePaths: ['assets/starter_images/u27a_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-27a-make-tasks',
      name: '27A: Creating Things with "Make"',
      bookName: 'Unit 27A',
      description:
          'Unit 27A (Pages 145–147): Result-focused "make" tasks from Channy\'s chore list and Activities 2–5.',
      coverImagePath: 'assets/starter_images/u27a_2.jpg',
      accessCode: '2702',
      words: [
        VocabWord(
          id: 'w-27a-9',
          word: 'make a cup of tea',
          phoneticHint: 'Prepare hot tea (Somnang wants Channy to make a cup of tea for Richard)',
          imagePaths: ['assets/starter_images/u27a_2.jpg'],
        ),
        VocabWord(
          id: 'w-27a-10',
          word: 'make a sandwich',
          phoneticHint: 'Put filling between bread (Leakhana asks for two sandwiches)',
          imagePaths: ['assets/starter_images/u27a_2.jpg'],
        ),
        VocabWord(
          id: 'w-27a-11',
          word: 'make a fire',
          phoneticHint: 'Start a cooking fire (Kosal asked Channy to make a fire to grill meat)',
          imagePaths: ['assets/starter_images/u27a_2.jpg'],
        ),
        VocabWord(
          id: 'w-27a-12',
          word: 'make a cake',
          phoneticHint: 'Bake and decorate a sweet cake (Somnang asks for a small cake)',
          imagePaths: ['assets/starter_images/u27a_2.jpg'],
        ),
        VocabWord(
          id: 'w-27a-13',
          word: 'make a plan',
          phoneticHint: 'Organise steps for a trip or holiday (Pisey said to make a Kampot plan)',
          imagePaths: ['assets/starter_images/u27a_2.jpg'],
        ),
        VocabWord(
          id: 'w-27a-14',
          word: 'make a salad',
          phoneticHint: 'Create a dish of fresh vegetables (Look box example for "make")',
          imagePaths: ['assets/starter_images/u27a_2.jpg'],
        ),
        VocabWord(
          id: 'w-27a-15',
          word: 'make cookies',
          phoneticHint: 'Bake small sweet biscuits (Can you make cookies?)',
          imagePaths: ['assets/starter_images/u27a_2.jpg'],
        ),
        VocabWord(
          id: 'w-27a-16',
          word: 'make a glass of juice',
          phoneticHint: 'Prepare fruit juice (I will make a glass of juice for you!)',
          imagePaths: ['assets/starter_images/u27a_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 27B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-27b-daily-chores',
      name: '27B: Daily Chores & "Do" Tasks',
      bookName: 'Unit 27B',
      description:
          'Unit 27B (Pages 148–150): Household tasks with "do" from Sokha & Kosal\'s talk and Activity 3.',
      coverImagePath: 'assets/starter_images/u27b_1.jpg',
      accessCode: '2711',
      words: [
        VocabWord(
          id: 'w-27b-1',
          word: 'do the dishes',
          phoneticHint: 'Wash plates and bowls (At 8 in the morning, Tim does the dishes alone)',
          imagePaths: ['assets/starter_images/u27b_1.jpg'],
        ),
        VocabWord(
          id: 'w-27b-2',
          word: 'do the ironing',
          phoneticHint: 'Press wrinkles out of clothes (Lynn does the ironing at 2:30pm)',
          imagePaths: ['assets/starter_images/u27b_1.jpg'],
        ),
        VocabWord(
          id: 'w-27b-3',
          word: 'do the gardening',
          phoneticHint: 'Care for plants and flowers outside (Kosal enjoys doing the gardening)',
          imagePaths: ['assets/starter_images/u27b_1.jpg'],
        ),
        VocabWord(
          id: 'w-27b-4',
          word: 'do the washing-up',
          phoneticHint: 'Wash dirty kitchenware after meals (Activity 3 #5: do)',
          imagePaths: ['assets/starter_images/u27b_1.jpg'],
        ),
        VocabWord(
          id: 'w-27b-5',
          word: 'do a good job',
          phoneticHint: 'Complete work very well (Activity 3 #2: do)',
          imagePaths: ['assets/starter_images/u27b_1.jpg'],
        ),
        VocabWord(
          id: 'w-27b-6',
          word: 'do a task',
          phoneticHint: 'Carry out an assigned piece of work (Activity 3 #8: do)',
          imagePaths: ['assets/starter_images/u27b_1.jpg'],
        ),
        VocabWord(
          id: 'w-27b-7',
          word: 'do something fun',
          phoneticHint: 'Take part in an enjoyable activity (Activity 3 #10: do)',
          imagePaths: ['assets/starter_images/u27b_1.jpg'],
        ),
        VocabWord(
          id: 'w-27b-8',
          word: 'do the housework',
          phoneticHint: 'Kosal and Sokha always do the housework on Sundays',
          imagePaths: ['assets/starter_images/u27b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-27b-make-expressions',
      name: '27B: Common "Make" Collocations',
      bookName: 'Unit 27B',
      description:
          'Unit 27B (Pages 148–150): Key "make" phrases from Activities 2, 3, and Tim\'s family schedule.',
      coverImagePath: 'assets/starter_images/u27b_2.jpg',
      accessCode: '2712',
      words: [
        VocabWord(
          id: 'w-27b-9',
          word: 'make a decision',
          phoneticHint: 'Choose what to do clearly (Make a clear decision with Sokha\'s brother)',
          imagePaths: ['assets/starter_images/u27b_2.jpg'],
        ),
        VocabWord(
          id: 'w-27b-10',
          word: 'make a phone call',
          phoneticHint: 'Telephone someone (Kosal makes a phone call at the end)',
          imagePaths: ['assets/starter_images/u27b_2.jpg'],
        ),
        VocabWord(
          id: 'w-27b-11',
          word: 'make some bread',
          phoneticHint: 'Bake bread from dough (Activity 3 #1: make)',
          imagePaths: ['assets/starter_images/u27b_2.jpg'],
        ),
        VocabWord(
          id: 'w-27b-12',
          word: 'make a new dress',
          phoneticHint: 'Sew and create clothing (Activity 3 #3: make)',
          imagePaths: ['assets/starter_images/u27b_2.jpg'],
        ),
        VocabWord(
          id: 'w-27b-13',
          word: 'make a note',
          phoneticHint: 'Write down a short reminder (Activity 3 #4: make)',
          imagePaths: ['assets/starter_images/u27b_2.jpg'],
        ),
        VocabWord(
          id: 'w-27b-14',
          word: 'make a change',
          phoneticHint: 'Modify or do something differently (Activity 3 #6: make)',
          imagePaths: ['assets/starter_images/u27b_2.jpg'],
        ),
        VocabWord(
          id: 'w-27b-15',
          word: 'make some orange juice',
          phoneticHint: 'Squeeze fresh oranges (Richard makes some orange juice at 9:25am)',
          imagePaths: ['assets/starter_images/u27b_2.jpg'],
        ),
        VocabWord(
          id: 'w-27b-16',
          word: 'make a promise',
          phoneticHint: 'Say you will definitely do something (Activity 3 #9: make)',
          imagePaths: ['assets/starter_images/u27b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 28A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-28a-nutrition-body',
      name: '28A: Healthy Nutrients & Body',
      bookName: 'Unit 28A',
      description:
          'Unit 28A (Pages 151–153): Good things in food (nutrients) and parts of the body from Channy\'s university class.',
      coverImagePath: 'assets/starter_images/u28a_1.jpg',
      accessCode: '2801',
      words: [
        VocabWord(
          id: 'w-28a-1',
          word: 'nutrition',
          phoneticHint: 'Study of what is in food and why it is good for our bodies',
          imagePaths: ['assets/starter_images/u28a_1.jpg'],
        ),
        VocabWord(
          id: 'w-28a-2',
          word: 'nutrients',
          phoneticHint: 'The good things in food that our bodies need',
          imagePaths: ['assets/starter_images/u28a_1.jpg'],
        ),
        VocabWord(
          id: 'w-28a-3',
          word: 'proteins',
          phoneticHint: 'Help the body repair damage and build muscles',
          imagePaths: ['assets/starter_images/u28a_1.jpg'],
        ),
        VocabWord(
          id: 'w-28a-4',
          word: 'vitamins',
          phoneticHint: 'Keep your body healthy and stop you from getting sick',
          imagePaths: ['assets/starter_images/u28a_1.jpg'],
        ),
        VocabWord(
          id: 'w-28a-5',
          word: 'good fats',
          phoneticHint: 'Nutrients good for your heart, blood, and brain',
          imagePaths: ['assets/starter_images/u28a_1.jpg'],
        ),
        VocabWord(
          id: 'w-28a-6',
          word: 'carbohydrates',
          phoneticHint: 'Found in rice, bread, and potatoes; give energy and help the brain',
          imagePaths: ['assets/starter_images/u28a_1.jpg'],
        ),
        VocabWord(
          id: 'w-28a-7',
          word: 'trace elements',
          phoneticHint: 'Needed in small amounts to help your body work properly',
          imagePaths: ['assets/starter_images/u28a_1.jpg'],
        ),
        VocabWord(
          id: 'w-28a-8',
          word: 'muscles',
          phoneticHint: 'Body tissues strengthened by proteins (with heart, brain, teeth, blood)',
          imagePaths: ['assets/starter_images/u28a_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-28a-food-warnings',
      name: '28A: Unhealthy Things & Food Facts',
      bookName: 'Unit 28A',
      description:
          'Unit 28A (Pages 151–153): Unhealthy food components and Food Factsheet vocabulary.',
      coverImagePath: 'assets/starter_images/u28a_2.jpg',
      accessCode: '2802',
      words: [
        VocabWord(
          id: 'w-28a-9',
          word: 'bad fats',
          phoneticHint: 'Fattening in large amounts; bad for your blood and heart',
          imagePaths: ['assets/starter_images/u28a_2.jpg'],
        ),
        VocabWord(
          id: 'w-28a-10',
          word: 'sugar',
          phoneticHint: 'Very fattening; bad for your teeth and your blood',
          imagePaths: ['assets/starter_images/u28a_2.jpg'],
        ),
        VocabWord(
          id: 'w-28a-11',
          word: 'salt',
          phoneticHint: 'Bad for your blood and your heart in large amounts',
          imagePaths: ['assets/starter_images/u28a_2.jpg'],
        ),
        VocabWord(
          id: 'w-28a-12',
          word: 'MSG',
          phoneticHint: 'White flavouring powder; may give headaches, safety uncertain',
          imagePaths: ['assets/starter_images/u28a_2.jpg'],
        ),
        VocabWord(
          id: 'w-28a-13',
          word: 'fattening',
          phoneticHint: 'Likely to make you gain weight if eaten too much',
          imagePaths: ['assets/starter_images/u28a_2.jpg'],
        ),
        VocabWord(
          id: 'w-28a-14',
          word: 'dairy foods',
          phoneticHint: 'Foods made from milk like butter and cheese (bones and teeth)',
          imagePaths: ['assets/starter_images/u28a_2.jpg'],
        ),
        VocabWord(
          id: 'w-28a-15',
          word: 'fizzy drinks',
          phoneticHint: 'Soft drinks with gas; just water, sugar, and flavours',
          imagePaths: ['assets/starter_images/u28a_2.jpg'],
        ),
        VocabWord(
          id: 'w-28a-16',
          word: 'headaches',
          phoneticHint: 'Pain in the head that some people say MSG gives them',
          imagePaths: ['assets/starter_images/u28a_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 28B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-28b-cardio-fitness',
      name: '28B: Cardio & Fitness Exercises',
      bookName: 'Unit 28B',
      description:
          'Unit 28B (Pages 154–156): Exercises that improve fitness and help you lose weight.',
      coverImagePath: 'assets/starter_images/u28b_1.jpg',
      accessCode: '2811',
      words: [
        VocabWord(
          id: 'w-28b-1',
          word: 'cardio',
          phoneticHint: 'Exercise like running that makes you fitter and helps lose weight',
          imagePaths: ['assets/starter_images/u28b_1.jpg'],
        ),
        VocabWord(
          id: 'w-28b-2',
          word: 'fitness',
          phoneticHint: 'Noun of fit; ability to run and stay active without tiring quickly',
          imagePaths: ['assets/starter_images/u28b_1.jpg'],
        ),
        VocabWord(
          id: 'w-28b-3',
          word: 'running',
          phoneticHint: 'Cardio exercise (Picture 1 in Activity 1)',
          imagePaths: ['assets/starter_images/u28b_1.jpg'],
        ),
        VocabWord(
          id: 'w-28b-4',
          word: 'power walking',
          phoneticHint: 'Walking very fast for cardio fitness (Picture 2)',
          imagePaths: ['assets/starter_images/u28b_1.jpg'],
        ),
        VocabWord(
          id: 'w-28b-5',
          word: 'cycling',
          phoneticHint: 'Riding a bicycle for fitness (Picture 3)',
          imagePaths: ['assets/starter_images/u28b_1.jpg'],
        ),
        VocabWord(
          id: 'w-28b-6',
          word: 'rowing',
          phoneticHint: 'Paddling a boat with oars for cardio (Picture 4)',
          imagePaths: ['assets/starter_images/u28b_1.jpg'],
        ),
        VocabWord(
          id: 'w-28b-7',
          word: 'swimming',
          phoneticHint: 'Moving through water as cardio exercise (Picture 5)',
          imagePaths: ['assets/starter_images/u28b_1.jpg'],
        ),
        VocabWord(
          id: 'w-28b-8',
          word: 'lose weight',
          phoneticHint: 'Become thinner and lose kilos from your body',
          imagePaths: ['assets/starter_images/u28b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-28b-strength-training',
      name: '28B: Strength & Resistance Training',
      bookName: 'Unit 28B',
      description:
          'Unit 28B (Pages 154–156): Resistance exercises and vocabulary for gaining strength.',
      coverImagePath: 'assets/starter_images/u28b_2.jpg',
      accessCode: '2812',
      words: [
        VocabWord(
          id: 'w-28b-9',
          word: 'resistance training',
          phoneticHint: 'Exercise like weight training that builds muscle and strength',
          imagePaths: ['assets/starter_images/u28b_2.jpg'],
        ),
        VocabWord(
          id: 'w-28b-10',
          word: 'strength',
          phoneticHint: 'Noun of strong; power to lift and push heavy things',
          imagePaths: ['assets/starter_images/u28b_2.jpg'],
        ),
        VocabWord(
          id: 'w-28b-11',
          word: 'weight training',
          phoneticHint: 'Lifting weights to get stronger (Picture 6)',
          imagePaths: ['assets/starter_images/u28b_2.jpg'],
        ),
        VocabWord(
          id: 'w-28b-12',
          word: 'press-ups',
          phoneticHint: 'Pushing body up from the floor with arms (Picture 7)',
          imagePaths: ['assets/starter_images/u28b_2.jpg'],
        ),
        VocabWord(
          id: 'w-28b-13',
          word: 'squats',
          phoneticHint: 'Bending knees and standing up to strengthen legs (Picture 8)',
          imagePaths: ['assets/starter_images/u28b_2.jpg'],
        ),
        VocabWord(
          id: 'w-28b-14',
          word: 'build muscles',
          phoneticHint: 'Make your muscles bigger and stronger',
          imagePaths: ['assets/starter_images/u28b_2.jpg'],
        ),
        VocabWord(
          id: 'w-28b-15',
          word: 'in good shape',
          phoneticHint: 'Having a healthy and strong body',
          imagePaths: ['assets/starter_images/u28b_2.jpg'],
        ),
        VocabWord(
          id: 'w-28b-16',
          word: 'gain strength',
          phoneticHint: 'To get stronger through resistance training',
          imagePaths: ['assets/starter_images/u28b_2.jpg'],
        ),
      ],
    ),
  ],
  games: [
    // =========================================================================
    // UNIT 26 GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_26_1',
      unitId: '26',
      gameNumber: 1,
      title: 'Game 26-1: Mystery Creature Sorter (Yetis, Ghosts, Vampires)',
      pdfReference: 'Unit 26 • Book Page 144, Activity 7A',
      description:
          'Sort all 12 mystery clues into Yetis, Ghosts, or Vampires!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_26_2',
      unitId: '26',
      gameNumber: 2,
      title: 'Game 26-2: Units 21–25 History, Temples & Buildings Detective',
      pdfReference: 'Unit 26 • Book Pages 141–144, Activities 1, 2, 4, 5 & 8',
      description:
          'Solve questions on Funan, Queen Elizabeth II, world landmarks, Angkor temples, and Race Against Time!',
      icon: Icons.account_balance_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_26_3',
      unitId: '26',
      gameNumber: 3,
      title: 'Game 26-3: Units 21–25 Grammar Builder',
      pdfReference: 'Unit 26 • Grammar Extension',
      description:
          'Build brand-new review sentences with "while", indirect questions, passive voice, and modals!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_26_4',
      unitId: '26',
      gameNumber: 4,
      title: 'Game 26-4: Review Vocabulary Scramble',
      pdfReference: 'Unit 26 • Vocabulary Extension',
      description:
          'Unscramble 8 Unit 26 review words using brand-new clues!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_26_5',
      unitId: '26',
      gameNumber: 5,
      title: 'Game 26-5: Read-Along Voice Accuracy (Funan & Mystery Texts)',
      pdfReference: 'Unit 26 • Book Pages 141 & 144 (2 Passages • Accuracy % + pts)',
      description:
          'Read the completed Funan history summary and Yeti/Ghost/Vampire paragraphs aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 27A GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_27a_1',
      unitId: '27A',
      gameNumber: 1,
      title: 'Game 27A-1: Do (Action) vs Make (Create Result) Sorter',
      pdfReference: 'Unit 27A • Book Pages 145–147, Activities 2B, 4 & 5A',
      description:
          'Sort household chores into "DO (focus on the action)" or "MAKE (create or produce something)"!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_27a_2',
      unitId: '27A',
      gameNumber: 2,
      title: 'Game 27A-2: Channy\'s Sunday Chore List Detective',
      pdfReference: 'Unit 27A • Book Pages 145–146, Activities 2, 3A, 3B & 4',
      description:
          'Track who asked Channy to do each task (Leakhana, Somnang, Kosal, Pisey) and solve "do vs make" clues!',
      icon: Icons.checklist_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_27a_3',
      unitId: '27A',
      gameNumber: 3,
      title: 'Game 27A-3: Do vs Make Chore Builder',
      pdfReference: 'Unit 27A • Grammar Extension',
      description:
          'Build brand-new household sentences contrasting "do" (action) and "make" (result)!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_27a_4',
      unitId: '27A',
      gameNumber: 4,
      title: 'Game 27A-4: Household Vocabulary Scramble',
      pdfReference: 'Unit 27A • Vocabulary Extension',
      description:
          'Unscramble 8 Unit 27A chore and kitchen words using fresh clues!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_27a_5',
      unitId: '27A',
      gameNumber: 5,
      title: 'Game 27A-5: Read-Along Voice Accuracy (Channy\'s Sunday)',
      pdfReference: 'Unit 27A • Book Page 146 (2 Passages • Accuracy % + pts)',
      description:
          'Read Channy\'s conversations with Leakhana, Somnang, and Kosal aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 27B GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_27b_1',
      unitId: '27B',
      gameNumber: 1,
      title: 'Game 27B-1: Activity 3 Do vs Make Collocation Sorter',
      pdfReference: 'Unit 27B • Book Pages 148–149, Activities 2 & 3',
      description:
          'Sort all 10 Activity 3 phrases plus ironing & decision into DO or MAKE!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_27b_2',
      unitId: '27B',
      gameNumber: 2,
      title: 'Game 27B-2: Sokha, Kosal & Tim\'s Family Schedule Detective',
      pdfReference: 'Unit 27B • Book Pages 148–149, Activities 2A, 2B & 4',
      description:
          'Answer questions on Sokha & Kosal\'s Sunday chores and Tim\'s family clock schedule!',
      icon: Icons.schedule_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_27b_3',
      unitId: '27B',
      gameNumber: 3,
      title: 'Game 27B-3: Daily Collocations Builder',
      pdfReference: 'Unit 27B • Grammar Extension',
      description:
          'Build brand-new sentences with "do" and "make" collocations and daily schedules!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_27b_4',
      unitId: '27B',
      gameNumber: 4,
      title: 'Game 27B-4: Daily Chores Scramble',
      pdfReference: 'Unit 27B • Vocabulary Extension',
      description:
          'Unscramble 8 Unit 27B chore and collocation words with fresh clues!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_27b_5',
      unitId: '27B',
      gameNumber: 5,
      title: 'Game 27B-5: Read-Along Voice Accuracy (Sokha & Tim\'s Family)',
      pdfReference: 'Unit 27B • Book Pages 148–149 (2 Passages • Accuracy % + pts)',
      description:
          'Read Sokha & Kosal\'s chat and Tim\'s family housework paragraph aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 28A GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_28a_1',
      unitId: '28A',
      gameNumber: 1,
      title: 'Game 28A-1: Healthy vs Unhealthy Things in Food Sorter',
      pdfReference: 'Unit 28A • Book Pages 151–153, Activities 2A & 4',
      description:
          'Sort nutrients and food items into "Healthy Things in Food" or "Unhealthy Things in Food"!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_28a_2',
      unitId: '28A',
      gameNumber: 2,
      title: 'Game 28A-2: Nutrition Class & Food Factsheet Detective',
      pdfReference: 'Unit 28A • Book Pages 151–153, Activities 2B, 2C & 4',
      description:
          'Match proteins, vitamins, fats, carbs, trace elements, MSG, and Food Factsheet clues!',
      icon: Icons.restaurant_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_28a_3',
      unitId: '28A',
      gameNumber: 3,
      title: 'Game 28A-3: Checking Tag Questions Builder',
      pdfReference: 'Unit 28A • Grammar Extension',
      description:
          'Build brand-new voice-down tag questions about healthy eating and nutrition!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_28a_4',
      unitId: '28A',
      gameNumber: 4,
      title: 'Game 28A-4: Nutrition Vocabulary Scramble',
      pdfReference: 'Unit 28A • Vocabulary Extension',
      description:
          'Unscramble 8 Unit 28A nutrition and health words using brand-new clues!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_28a_5',
      unitId: '28A',
      gameNumber: 5,
      title: 'Game 28A-5: Read-Along Voice Accuracy (Nutrition Class & Factsheet)',
      pdfReference: 'Unit 28A • Book Pages 151–153 (2 Passages • Accuracy % + pts)',
      description:
          'Read Channy\'s university nutrition class and key Food Factsheet summaries aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 28B GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_28b_1',
      unitId: '28B',
      gameNumber: 1,
      title: 'Game 28B-1: Cardio (Get Fit) vs Resistance Training (Get Strong) Sorter',
      pdfReference: 'Unit 28B • Book Page 154, Activities 1 & 2B',
      description:
          'Sort exercises and fitness benefits into Cardio or Resistance Training!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_28b_2',
      unitId: '28B',
      gameNumber: 2,
      title: 'Game 28B-2: Fitness, Strength & Intonation Detective',
      pdfReference: 'Unit 28B • Book Pages 154–156, Activities 2A, 3 & 4',
      description:
          'Solve clues on fitness vs strength definitions, voice-up vs voice-down tags, and reading texts!',
      icon: Icons.fitness_center_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_28b_3',
      unitId: '28B',
      gameNumber: 3,
      title: 'Game 28B-3: Fitness Tag Questions Builder',
      pdfReference: 'Unit 28B • Grammar Extension',
      description:
          'Build brand-new voice-up tag questions with modals, auxiliaries, and fitness advice!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_28b_4',
      unitId: '28B',
      gameNumber: 4,
      title: 'Game 28B-4: Exercise & Strength Scramble',
      pdfReference: 'Unit 28B • Vocabulary Extension',
      description:
          'Unscramble 8 Unit 28B fitness and strength words using brand-new clues!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_28b_5',
      unitId: '28B',
      gameNumber: 5,
      title: 'Game 28B-5: Read-Along Voice Accuracy (Improving Fitness & Gaining Strength)',
      pdfReference: 'Unit 28B • Book Page 156 (2 Passages • Accuracy % + pts)',
      description:
          'Read "Improving Fitness" and "Gaining Strength" aloud with voice recognition!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),
  ],
  gameSpecsById: {
    // =========================================================================
    // UNIT 26 GAME SPECS
    // =========================================================================
    'game_26_1': const SorterGameSpec(
      title: 'Mystery Creature Sorter',
      subtitle: 'Unit 26 • Book Page 144 (Activity 7A)',
      instructions:
          'Sort all 12 clues from Activity 7A into Yetis, Ghosts, or Vampires!',
      completionTitle: 'Mystery Clues Sorted!',
      completionSubtitle:
          'You classified all 12 clues for Yetis, Ghosts, and Vampires!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'yetis',
          label: 'Yetis',
          colorHex: '#2563EB',
          iconName: 'search',
        ),
        SorterCategory(
          id: 'ghosts',
          label: 'Ghosts',
          colorHex: '#7C3AED',
          iconName: 'warning',
        ),
        SorterCategory(
          id: 'vampires',
          label: 'Vampires',
          colorHex: '#DC2626',
          iconName: 'star',
        ),
      ],
      items: [
        SorterItem(
          text: 'Live for thousands of years',
          hint: 'Activity 7A #1',
          correctCategoryId: 'vampires',
        ),
        SorterItem(
          text: 'Can\'t be out in sunlight',
          hint: 'Activity 7A #2',
          correctCategoryId: 'vampires',
        ),
        SorterItem(
          text: 'May scare people; don\'t usually harm them',
          hint: 'Activity 7A #3',
          correctCategoryId: 'ghosts',
        ),
        SorterItem(
          text: 'Strange, mysterious creature; may live in the Himalayas',
          hint: 'Activity 7A #4',
          correctCategoryId: 'yetis',
        ),
        SorterItem(
          text: 'May be white, misty figures; may wear clothes from their time',
          hint: 'Activity 7A #5',
          correctCategoryId: 'ghosts',
        ),
        SorterItem(
          text: 'Kind of bear? Half human, half ape?',
          hint: 'Activity 7A #6',
          correctCategoryId: 'yetis',
        ),
        SorterItem(
          text: 'Believed to be the spirits of people who have died',
          hint: 'Activity 7A #7',
          correctCategoryId: 'ghosts',
        ),
        SorterItem(
          text: 'A story that adults in the Himalayas tell to keep children close',
          hint: 'Activity 7A #8',
          correctCategoryId: 'yetis',
        ),
        SorterItem(
          text: 'Some Asian cultures pray to them',
          hint: 'Activity 7A #9',
          correctCategoryId: 'ghosts',
        ),
        SorterItem(
          text: 'Big — at least 1.8m tall',
          hint: 'Activity 7A #10',
          correctCategoryId: 'yetis',
        ),
        SorterItem(
          text: 'Drink blood to survive',
          hint: 'Activity 7A #11',
          correctCategoryId: 'vampires',
        ),
        SorterItem(
          text: 'Can\'t see themselves in mirrors',
          hint: 'Activity 7A #12',
          correctCategoryId: 'vampires',
        ),
      ],
    ),
    'game_26_2': const QuizDetectiveGameSpec(
      title: 'Units 21–25 History, Temples & Buildings Detective',
      subtitle: 'Unit 26 • Book Pages 141–144 (Activities 1, 2, 4, 5 & 8)',
      instructions:
          'Use the clues from Unit 26 Review to choose the accurate answer.',
      completionTitle: 'Unit 26 Review Detective Complete!',
      completionSubtitle:
          'You reviewed Funan, Queen Elizabeth II, world landmarks, Angkor temples, and Race Against Time!',
      referenceBannerText:
          'Review Tip: Queen Soma = Neang Keak / Liv Yi; Prasat Bayon = Buddhism & smiling stone faces; Ta Prohm = The Jungle Temple.',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1: "Funan is the Chinese name for it, but it is often used because most of our knowledge comes from Chinese _______ of those times."',
          question: 'Which word completes gap 2 in the Funan summary?',
          choices: ['accounts', 'eras', 'impacts', 'trades'],
          correctIndex: 0,
          explanation: 'TG Activity 1 Answers: 1. civilisation; 2. accounts; 3. era; 4. trade; 5. impact; 6. significant; 7. military chief.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1 #7: Queen Soma was the first female leader of Cambodia and also had control of the army.',
          question: 'What title means she had control of the army?',
          choices: ['military chief', 'heir to the throne', 'pharaoh', 'architect'],
          correctIndex: 0,
          explanation: 'Activity 1 #7: "She was also the military chief, which means that she had control of the army."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2: Notes about Queen Elizabeth of the United Kingdom.',
          question: 'Which fact about Queen Elizabeth is TRUE according to Activity 2?',
          choices: [
            '35 countries have her face on their money, and she travels without a passport',
            'She was born on 6th February 1952 and has 3 children',
            'She carries a passport and driving licence everywhere',
            'She speaks on TV only on 21st April',
          ],
          correctIndex: 0,
          explanation: 'Activity 2 notes: born 21/04/1926, 4 children, 35 countries have her face on their money, travels & drives without passport/licence.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4B #2 & #3: Famous buildings around the world.',
          question: 'When was the Sydney Opera House built, and how old are the Pyramids?',
          choices: [
            'Between 1959 and 1973; over 4,500 years old',
            'Between 1926 and 1953; over 830 years old',
            'In the 12th century; 20,000 years old',
            'Between 1959 and 1973; over 4 million years old',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4B: Sydney Opera House was built between 1959 and 1973 (h); Pyramids are over 4500 years old (g).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4B #4, #5 & #6: Taj Mahal, Burj Khalifa, Eiffel Tower.',
          question: 'Which match is completely accurate?',
          choices: [
            'Taj Mahal: 20,000 craftsmen; Burj Khalifa: 830m tall; Eiffel Tower: made of iron',
            'Taj Mahal: 4 million craftsmen; Burj Khalifa: 450m tall; Eiffel Tower: made of sandstone',
            'Taj Mahal: in Dubai; Burj Khalifa: in Rome; Eiffel Tower: in Egypt',
            'Taj Mahal: pharaohs; Burj Khalifa: 1959–1973; Eiffel Tower: 830m',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4B: e. 20,000 craftsmen (Taj Mahal); d. 830m (Burj Khalifa); c. iron (Eiffel Tower).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 #1–3: Building Angkor Wat in the 12th century.',
          question: 'How were Angkor Wat\'s building materials transported, and what were the canals used for?',
          choices: [
            'Transported along natural waterways and canals; used for transportation and irrigation',
            'Carried by trains; used only for swimming',
            'Transported from Dubai; used for electricity',
            'Carried by elephants only; used for fishing only',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 5 Answers 2 & 3: Transported along natural waterways and canals; used for transportation and irrigation.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 #4–5: Prasat Bayon at Angkor.',
          question: 'What is Prasat Bayon famous for, and what was it originally dedicated to?',
          choices: [
            'Its smiling stone faces; dedicated to Buddhism',
            'Its big-rooted trees; dedicated to Queen Elizabeth',
            'Its iron tower; dedicated to pharaohs',
            'Its waterfall; dedicated to Hinduism only',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 5 Answers 4–5 & Activity 8 #4: Bayon is famous for its smiling stone faces and was originally dedicated to Buddhism.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 #6–8: Ta Prohm temple.',
          question: 'What is Ta Prohm unofficially known as, and what movie featured it?',
          choices: [
            'The Jungle Temple; Tomb Raider',
            'The Smiling Temple; Funan Era',
            'The Sandstone Palace; Queen Soma',
            'The Water Temple; Angkor Rising',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 5 Answers 7–8: Known as The Jungle Temple and featured in Tomb Raider.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 8 Race Against Time #1 & #2 (Units 21 & 22).',
          question: 'What were Queen Soma\'s two other names, and when was King Sihanouk\'s statue built?',
          choices: [
            'Neang Keak and Liv Yi; in 2013',
            'Leakhana and Pisey; in 1953',
            'Channy and Lynn; in 1973',
            'Soma II and Chenla; in 2003',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 8 Answers 1 & 2: Queen Soma\'s other names were Neang Keak and Liv Yi; King Sihanouk\'s statue was built in 2013.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 8 Race Against Time #3 & #5 (Units 23 & 25).',
          question: 'Who designed the Burj Khalifa, and when is the Hungry Ghost Festival celebrated?',
          choices: [
            'Adrian Smith; 7th month of the lunar calendar (August or September)',
            'Prince Philip; 1st month of the lunar calendar (January)',
            'King Sihanouk; December 25th',
            'Adrian Smith; April 21st',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 8 Answers 3 & 5: Architect Adrian Smith; 7th month of the lunar calendar (August or September).',
        ),
      ],
    ),
    'game_26_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension: Units 21–25 Review Builder',
      subtitle: 'Unit 26 • Extension Practice',
      instructions:
          'Build brand-new sentences combining past continuous + while, indirect questions, passive voice, and modals of deduction.',
      completionTitle: 'Unit 26 Grammar Mastered!',
      completionSubtitle:
          'You built all 8 review sentences!',
      items: [
        SentenceBuilderItem(
          prompt: 'Past continuous + while: Combine two actions at a museum visit.',
          wordTiles: ['While', 'we', 'were', 'exploring', 'the', 'museum,', 'the', 'guide', 'explained', 'the', 'maps', '.'],
          answerSentence: 'While we were exploring the museum, the guide explained the maps.',
          explanation: 'Use past continuous ("were exploring") after "While" for the background action and past simple ("explained") for the event.',
        ),
        SentenceBuilderItem(
          prompt: 'Past continuous + while: Choose the accurate sentence about an expedition.',
          choiceOptions: [
            'While the team climbed the hill, heavy clouds were gather.',
            'While the team was climbing the hill, dark clouds covered the valley.',
            'While the team climbing the hill, dark clouds covered the valley.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'While the team was climbing the hill, dark clouds covered the valley.',
          explanation: 'Singular collective "team" takes "was climbing" after "While", interrupted by past simple "covered".',
        ),
        SentenceBuilderItem(
          prompt: 'Indirect question: Turn "Where was the bronze statue found?" into a polite question.',
          wordTiles: ['Could', 'you', 'tell', 'me', 'where', 'the', 'bronze', 'statue', 'was', 'found', '?'],
          answerSentence: 'Could you tell me where the bronze statue was found?',
          explanation: 'Statement word order in indirect questions puts "the bronze statue" before "was found".',
        ),
        SentenceBuilderItem(
          prompt: 'Indirect question: Choose the grammatically correct polite question.',
          choiceOptions: [
            'Do you know how old this stone bridge is?',
            'Do you know how old is this stone bridge?',
            'Do you know how does old this stone bridge?',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Do you know how old this stone bridge is?',
          explanation: 'Put "is" at the end after the subject "this stone bridge".',
        ),
        SentenceBuilderItem(
          prompt: 'Passive voice: Build a past simple passive sentence about ancient traders.',
          wordTiles: ['Spices', 'and', 'silk', 'were', 'carried', 'across', 'the', 'ocean', 'by', 'traders', '.'],
          answerSentence: 'Spices and silk were carried across the ocean by traders.',
          explanation: 'Plural subject "Spices and silk" takes "were carried" + do-er "by traders".',
        ),
        SentenceBuilderItem(
          prompt: 'Passive voice: Choose the accurate passive description of an old palace.',
          choiceOptions: [
            'The royal palace decorated with silver lamps two centuries ago.',
            'The royal palace were decorated with silver lamps two centuries ago.',
            'The royal palace was decorated with silver lamps two centuries ago.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'The royal palace was decorated with silver lamps two centuries ago.',
          explanation: 'Singular "The royal palace" + past simple passive "was decorated".',
        ),
        SentenceBuilderItem(
          prompt: 'Modals of probability: Clue — "His suitcase is still packed and his ticket is on the desk."',
          wordTiles: ['He', 'can\'t', 'have', 'a', 'flight', 'tonight,', 'he', 'must', 'leave', 'tomorrow', '.'],
          answerSentence: 'He can\'t have a flight tonight, he must leave tomorrow.',
          explanation: 'Use "can\'t" when sure something is untrue and "must" when very sure.',
        ),
        SentenceBuilderItem(
          prompt: 'Modals of possibility: Choose the logical deduction about a foggy harbour.',
          choiceOptions: [
            'The ferry might be delayed because of the thick fog.',
            'The ferry mustn\'t be delayed because of the thick fog.',
            'The ferry might being delayed because of the thick fog.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The ferry might be delayed because of the thick fog.',
          explanation: '"might + bare infinitive (be)" expresses a realistic possibility.',
        ),
      ],
    ),
    'game_26_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension: History & Mysteries',
      subtitle: 'Unit 26 • Extension Practice',
      instructions:
          'Unscramble 8 fresh words linked to world history, monuments, and mysteries!',
      completionTitle: 'Unit 26 Spelling Master!',
      completionSubtitle:
          'You unscrambled all 8 review vocabulary words!',
      items: [
        WordScrambleItem(
          targetWord: 'kingdom',
          clue: 'A country or territory ruled by a king or queen.',
          meaning: 'Nation ruled by a monarch',
          imageAsset: 'assets/starter_images/u26_1.jpg',
          hint: '7 letters: k _ n g _ o m',
        ),
        WordScrambleItem(
          targetWord: 'merchant',
          clue: 'A trader who buys and sells goods between distant ports.',
          meaning: 'Goods trader',
          imageAsset: 'assets/starter_images/u26_1.jpg',
          hint: '8 letters: m _ r c _ a n t',
        ),
        WordScrambleItem(
          targetWord: 'fortress',
          clue: 'A strong stone building designed to protect a city or army.',
          meaning: 'Strong defensive castle',
          imageAsset: 'assets/starter_images/u26_1.jpg',
          hint: '8 letters: f _ r t _ e s s',
        ),
        WordScrambleItem(
          targetWord: 'emperor',
          clue: 'The supreme ruler of a large group of territories or empire.',
          meaning: 'Ruler of an empire',
          imageAsset: 'assets/starter_images/u26_1.jpg',
          hint: '7 letters: e _ p _ r o r',
        ),
        WordScrambleItem(
          targetWord: 'compass',
          clue: 'An instrument with a needle that points north for travellers.',
          meaning: 'Direction-finding tool',
          imageAsset: 'assets/starter_images/u26_2.jpg',
          hint: '7 letters: c _ m p _ s s',
        ),
        WordScrambleItem(
          targetWord: 'chronicle',
          clue: 'A written record of historical events arranged in time order.',
          meaning: 'Historical timeline record',
          imageAsset: 'assets/starter_images/u26_1.jpg',
          hint: '9 letters: c h _ o n _ c l e',
        ),
        WordScrambleItem(
          targetWord: 'shadowy',
          clue: 'Dark, unclear, and slightly mysterious in appearance.',
          meaning: 'Dark and hard to see',
          imageAsset: 'assets/starter_images/u26_2.jpg',
          hint: '7 letters: s _ a d _ w y',
        ),
        WordScrambleItem(
          targetWord: 'century',
          clue: 'A period of one hundred years in history.',
          meaning: 'One hundred years',
          imageAsset: 'assets/starter_images/u26_2.jpg',
          hint: '7 letters: c _ n t _ r y',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 27A GAME SPECS
    // =========================================================================
    'game_27a_1': const SorterGameSpec(
      title: 'Do (Action) vs Make (Create Result)',
      subtitle: 'Unit 27A • Book Pages 145–147 (Activities 2B, Look Box, 4 & 5A)',
      instructions:
          'Sort each household chore into DO (focus on the action) or MAKE (create or produce something).',
      completionTitle: 'Do vs Make Sorter Complete!',
      completionSubtitle:
          'You sorted all 12 Unit 27A phrases correctly!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'do',
          label: 'DO (Focus on Action)',
          colorHex: '#2563EB',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'make',
          label: 'MAKE (Create / Result)',
          colorHex: '#10B981',
          iconName: 'star',
        ),
      ],
      items: [
        SorterItem(
          text: 'the cleaning',
          hint: 'Activity 4 #1: Can you do the cleaning for me?',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'the laundry',
          hint: 'Activity 4 #4: Let\'s do the laundry together.',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'homework',
          hint: 'Activity 4 #8: I have to do my maths homework.',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'the cooking',
          hint: 'Look Box: We use "do" to refer to the action — do the cooking.',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'the washing',
          hint: 'Activity 5A: do the washing',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'the shopping',
          hint: 'Activity 5A: do the shopping',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'a cup of tea',
          hint: 'Activity 2B: make a cup of tea (produces a drink)',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'a sandwich',
          hint: 'Activity 2B: make a sandwich (produces food)',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'a plan',
          hint: 'Activity 4 #3: I\'ll make a plan for our holiday.',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'a fire',
          hint: 'Activity 4 #6: He told me to make a fire.',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'a cake',
          hint: 'Activity 4 #7: Did you make this cake?',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'a salad',
          hint: 'Look Box: We use "make" to create or produce something — make a salad.',
          correctCategoryId: 'make',
        ),
      ],
    ),
    'game_27a_2': const QuizDetectiveGameSpec(
      title: 'Channy\'s Sunday Chore List Detective',
      subtitle: 'Unit 27A • Book Pages 145–146 (Activities 2B, 3A, 3B & 4)',
      instructions:
          'Use Channy\'s Sunday listening and the Look box to choose the accurate answer.',
      completionTitle: 'Unit 27A Chore Detective Complete!',
      completionSubtitle:
          'You tracked all of Channy\'s Sunday chores and mastered do vs make!',
      referenceBannerText:
          'Remember: Leakhana, Somnang, and Kosal spoke to Channy (3 people); Pisey called Kosal an hour earlier.',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 3A: "Listen and complete Channy\'s lists of what she has to do this Sunday. How many people talk to her?"',
          question: 'How many people talk to Channy directly in the recording?',
          choices: [
            'Three people: Leakhana, Somnang, and Kosal',
            'Four people: Leakhana, Somnang, Kosal, and Pisey',
            'Two people: Leakhana and Somnang',
            'One person: Pisey',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3A #2: Three people talk to Channy (Leakhana, Somnang, and Kosal). Pisey called an hour ago and Kosal passed on her message.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A Morning list: Leakhana is leaving in five minutes.',
          question: 'Which chores must Channy do in the morning for Leakhana?',
          choices: [
            'Make two sandwiches, do the cleaning, and do the laundry',
            'Make a small cake, make coffee, and make a cup of tea',
            'Make a fire, make a plan, and help Kosal with homework',
            'Do the shopping and make cookies',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3A & 3B: Leakhana asks Channy to make two sandwiches, do the cleaning, and do the laundry.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A & 3B Afternoon list: Somnang talks to Channy.',
          question: 'What does Somnang ask Channy to make in the afternoon?',
          choices: [
            'A small cake, some coffee for dad, and a cup of tea for Richard',
            'Two sandwiches and a salad for Kosal',
            'A fire to grill meat and a plan for Kampot',
            'Pineapple juice and a pizza',
          ],
          correctIndex: 0,
          explanation: 'TG Audioscript & Answers: Somnang asks for a small cake, coffee for dad, and a cup of tea for Richard.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A & 3B Evening list: Kosal wants to watch football on TV.',
          question: 'Why does Kosal ask Channy to make a fire?',
          choices: [
            'Because mum told him to make a fire to grill meat, and the football match is starting',
            'Because he wants to bake cookies for Pisey',
            'Because they are going camping in Mondulkiri tonight',
            'Because Leakhana is cold',
          ],
          correctIndex: 0,
          explanation: 'TG Audioscript: Kosal says, "Mum told me to make a fire for her to grill some meat, but the football match is starting on TV!"',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3B: "By the way, Pisey called an hour ago..."',
          question: 'What task did Pisey ask Channy to do?',
          choices: [
            'Make a plan for their trip to Kampot',
            'Do the laundry before evening',
            'Help Kosal do his maths homework',
            'Make a cup of tea for Richard',
          ],
          correctIndex: 0,
          explanation: 'TG Audioscript & 3B Answers: Pisey said Channy needs to make a plan for her trip to Kampot.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 #2: "Do you _______ lunch every day?"',
          question: 'Which verb fits Activity 4 #2?',
          choices: ['make', 'do', 'does', 'making'],
          correctIndex: 0,
          explanation: 'TG Activity 4 Answer #2: make ("Do you make lunch every day?").',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 #5 & #6: "I will _______ a glass of juice for you!" and "He told me to _______ a fire."',
          question: 'Which option completes BOTH sentences correctly?',
          choices: [
            'make / make',
            'do / do',
            'make / do',
            'do / make',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4 Answers #5 & #6: Both use "make" (produce juice, create a fire).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B Picture 4 shows family members thinking about cleaning, cooking, and relaxing.',
          question: 'Which phrase from Activity 2B matches Picture 4?',
          choices: [
            'make a plan',
            'do the laundry',
            'make a sandwich',
            'make a fire',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2B Answers: 1. make a cup of tea; 2. do the laundry; 3. make a sandwich; 4. make a plan; 5. make a fire; 6. make a cake; 7. do the cleaning; 8. do homework.',
        ),
      ],
    ),
    'game_27a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension: Do vs Make Builder',
      subtitle: 'Unit 27A • Extension Practice',
      instructions:
          'Arrange the tiles or pick the accurate sentence contrasting action-focused "do" and result-focused "make" in fresh home situations.',
      completionTitle: 'Do vs Make Mastered!',
      completionSubtitle:
          'You built all 8 "do" and "make" sentences!',
      items: [
        SentenceBuilderItem(
          prompt: 'Weekend chores: Arrange the tiles for a polite request.',
          wordTiles: ['Could', 'you', 'do', 'the', 'sweeping', 'before', 'dinner', '?'],
          answerSentence: 'Could you do the sweeping before dinner?',
          explanation: 'Use "do" for general cleaning actions like sweeping.',
        ),
        SentenceBuilderItem(
          prompt: 'Kitchen task: Build a sentence about preparing a fruit drink.',
          wordTiles: ['Let\'s', 'make', 'some', 'fresh', 'mango', 'smoothies', 'now', '.'],
          answerSentence: 'Let\'s make some fresh mango smoothies now.',
          explanation: 'We use "make" because smoothies are a new result you create.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the grammatically accurate sentence about evening study:',
          choiceOptions: [
            'My younger brother always makes his English exercises after school.',
            'My younger brother always does his English exercises after school.',
            'My younger brother always do his English exercises after school.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'My younger brother always does his English exercises after school.',
          explanation: 'Study tasks take "do/does" ("does his English exercises").',
        ),
        SentenceBuilderItem(
          prompt: 'Weekend trip prep: Order the tiles.',
          wordTiles: ['We', 'should', 'make', 'a', 'packing', 'list', 'tonight', '.'],
          answerSentence: 'We should make a packing list tonight.',
          explanation: 'Creating a written list takes "make".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right question about Sunday morning chores:',
          choiceOptions: [
            'Did everyone do their beds before leaving the house?',
            'Did everyone made their beds before leaving the house?',
            'Did everyone make their beds before leaving the house?',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Did everyone make their beds before leaving the house?',
          explanation: 'After "Did", use base verb "make" with "their beds".',
        ),
        SentenceBuilderItem(
          prompt: 'After-school snack: Arrange the tiles.',
          wordTiles: ['Nary', 'made', 'warm', 'noodle', 'soup', 'for', 'her', 'grandmother', '.'],
          answerSentence: 'Nary made warm noodle soup for her grandmother.',
          explanation: 'Cooking a specific dish takes past simple "made".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate sentence about helping neighbours:',
          choiceOptions: [
            'Our neighbours do their grocery shopping every Saturday morning.',
            'Our neighbours make their grocery shopping every Saturday morning.',
            'Our neighbours does their grocery shopping every Saturday morning.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Our neighbours do their grocery shopping every Saturday morning.',
          explanation: 'Shopping is an activity -> "do their grocery shopping".',
        ),
        SentenceBuilderItem(
          prompt: 'Family picnic: Arrange the tiles.',
          wordTiles: ['Who', 'will', 'make', 'the', 'fruit', 'salad', 'for', 'Sunday', '?'],
          answerSentence: 'Who will make the fruit salad for Sunday?',
          explanation: 'Preparing a dish ("fruit salad") uses "make".',
        ),
      ],
    ),
    'game_27a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension: Home & Kitchen Tasks',
      subtitle: 'Unit 27A • Extension Practice',
      instructions:
          'Unscramble 8 fresh words about home chores, kitchen tools, and daily routines!',
      completionTitle: 'Unit 27A Spelling Master!',
      completionSubtitle:
          'You unscrambled all 8 household words!',
      items: [
        WordScrambleItem(
          targetWord: 'groceries',
          clue: 'Food and household items bought regularly from a market or shop.',
          meaning: 'Food bought for home',
          imageAsset: 'assets/starter_images/u27a_1.jpg',
          hint: '9 letters: g r _ c _ r i e s',
        ),
        WordScrambleItem(
          targetWord: 'kitchen',
          clue: 'The room in a home where meals are cooked and prepared.',
          meaning: 'Cooking room',
          imageAsset: 'assets/starter_images/u27a_2.jpg',
          hint: '7 letters: k _ t c _ e n',
        ),
        WordScrambleItem(
          targetWord: 'sweeping',
          clue: 'Using a broom to clear dust and dirt off the floor.',
          meaning: 'Cleaning floor with a broom',
          imageAsset: 'assets/starter_images/u27a_1.jpg',
          hint: '8 letters: s w _ e p _ n g',
        ),
        WordScrambleItem(
          targetWord: 'breakfast',
          clue: 'The first meal of the day eaten in the morning.',
          meaning: 'Morning meal',
          imageAsset: 'assets/starter_images/u27a_2.jpg',
          hint: '9 letters: b r _ a k _ a s t',
        ),
        WordScrambleItem(
          targetWord: 'blanket',
          clue: 'A warm woven cover placed on a bed when you make it.',
          meaning: 'Warm bed cover',
          imageAsset: 'assets/starter_images/u27a_1.jpg',
          hint: '7 letters: b l _ n _ e t',
        ),
        WordScrambleItem(
          targetWord: 'apron',
          clue: 'Clothing tied around your waist to keep your shirt clean while cooking.',
          meaning: 'Protective cooking garment',
          imageAsset: 'assets/starter_images/u27a_2.jpg',
          hint: '5 letters: a _ r _ n',
        ),
        WordScrambleItem(
          targetWord: 'broom',
          clue: 'A long-handled brush used for sweeping the floor.',
          meaning: 'Floor-sweeping brush',
          imageAsset: 'assets/starter_images/u27a_1.jpg',
          hint: '5 letters: b _ o _ m',
        ),
        WordScrambleItem(
          targetWord: 'recipe',
          clue: 'Step-by-step instructions and ingredients for making a dish.',
          meaning: 'Cooking instructions',
          imageAsset: 'assets/starter_images/u27a_2.jpg',
          hint: '6 letters: r _ c _ p e',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 27B GAME SPECS
    // =========================================================================
    'game_27b_1': const SorterGameSpec(
      title: 'Activity 3 Do vs Make Collocation Sorter',
      subtitle: 'Unit 27B • Book Page 148 (Activities 2 & 3)',
      instructions:
          'Sort all 10 phrases from Activity 3 plus ironing & decision into DO or MAKE!',
      completionTitle: 'Unit 27B Collocations Sorted!',
      completionSubtitle:
          'You mastered all 12 "do" and "make" collocations from Unit 27B!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'do',
          label: 'DO',
          colorHex: '#2563EB',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'make',
          label: 'MAKE',
          colorHex: '#10B981',
          iconName: 'star',
        ),
      ],
      items: [
        SorterItem(
          text: 'some bread',
          hint: 'Activity 3 #1: make some bread',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'a good job',
          hint: 'Activity 3 #2: do a good job',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'a new dress',
          hint: 'Activity 3 #3: make a new dress',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'a note',
          hint: 'Activity 3 #4: make a note',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'the washing-up',
          hint: 'Activity 3 #5: do the washing-up',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'a change',
          hint: 'Activity 3 #6: make a change',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'some orange juice',
          hint: 'Activity 3 #7: make some orange juice',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'a task',
          hint: 'Activity 3 #8: do a task',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'a promise',
          hint: 'Activity 3 #9: make a promise',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'something fun',
          hint: 'Activity 3 #10: do something fun',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'the ironing',
          hint: 'Activity 2A & 4: do the ironing',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'a decision',
          hint: 'Activity 2A: make a decision',
          correctCategoryId: 'make',
        ),
      ],
    ),
    'game_27b_2': const QuizDetectiveGameSpec(
      title: 'Sokha, Kosal & Tim\'s Family Schedule Detective',
      subtitle: 'Unit 27B • Book Pages 148–149 (Activities 2A, 2B & 4)',
      instructions:
          'Read each clue from Sokha & Kosal\'s talk or Tim\'s family schedule and pick the right answer.',
      completionTitle: 'Unit 27B Detective Complete!',
      completionSubtitle:
          'You mastered Sokha & Kosal\'s conversation and Tim\'s family housework schedule!',
      referenceBannerText:
          'Schedule: 8:00am Tim (dishes) • 9:25am Richard (orange juice) • 10:10am Vicki (shopping) • 1:00pm Tim & Lynn (cake) • 2:30pm Lynn (ironing) • 5:00pm Family (cooking).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2B #1: Sokha and Kosal both talk about Sunday mornings.',
          question: 'Who always does the housework on Sundays?',
          choices: [
            'Both Kosal and Sokha',
            'Only Kosal',
            'Only Sokha',
            'Sokha\'s brother',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2B #1: C. Both — "Kosal and Sokha always do the housework on Sundays."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #2: Kosal says, "My mom does the cooking for us." Sokha says, "I have to also do the cooking in the afternoon too!"',
          question: 'Who does the cooking for the family?',
          choices: [
            'Sokha (does)',
            'Kosal (does)',
            'Both Kosal and Sokha',
            'Sokha\'s brother',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2B #2: B. Sokha — "Sokha does the cooking for the family."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #3: "I always do the gardening, but I\'m not complaining because it\'s fun."',
          question: 'Who does the gardening and enjoys it?',
          choices: [
            'Kosal (does)',
            'Sokha (does)',
            'Both Kosal and Sokha',
            'Richard',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2B #3: A. Kosal — "Kosal does the gardening and enjoys it." Sokha does not like gardening, so her brother does it.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #4: Sokha\'s brother promised to make a birthday cake last week, but he didn\'t.',
          question: 'Who actually made the cake for Sokha\'s birthday?',
          choices: [
            'Sokha (made)',
            'Sokha\'s brother (made)',
            'Kosal (made)',
            'Both Kosal and Sokha',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2B #4: B. Sokha — "Sokha made a cake for a birthday." ("in the end, I was the one that made it!")',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #5: At the end of the conversation, someone says, "Talk to you later."',
          question: 'Who makes a phone call at the end?',
          choices: [
            'Kosal (makes)',
            'Sokha (makes)',
            'Both',
            'Tim',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2B #5: A. Kosal — "Kosal makes a phone call at the end."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A: What is the FIRST task mentioned and the LAST task mentioned in Sokha & Kosal\'s dialogue?',
          question: 'Which tasks are #1 and #11 in Activity 2A?',
          choices: [
            '#1 do the housework; #11 make a phone call',
            '#1 make the bed; #11 do the dishes',
            '#1 do the washing; #11 make a cake',
            '#1 do the cooking; #11 make a decision',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A Order: 1. do the housework, 2. do the washing, 3. do the ironing, 4. make the bed, 5. do the cooking, 6. do the shopping, 7. do the gardening, 8. make a cake, 9. do the dishes, 10. make a decision, 11. make a phone call.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Picture 1 (8:00 AM) and Picture 2 (9:25 AM).',
          question: 'What do Tim and Richard do at 8:00 am and 9:25 am?',
          choices: [
            'Tim does the dishes at 8 am; Richard makes some orange juice at 9:25 am',
            'Tim makes a cake at 8 am; Richard does the shopping at 9:25 am',
            'Tim does the ironing at 8 am; Richard does the dishes at 9:25 am',
            'Richard makes breakfast at 8 am; Tim makes tea at 9:25 am',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4 Suggested Answers: At 8 in the morning, Tim does the dishes alone. Next, Richard makes some orange juice at 9:25am.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Picture 3 (10:10 AM) and Picture 4 (1:00 PM).',
          question: 'What happens at 10:10 am and 1:00 pm in Tim\'s house?',
          choices: [
            'Vicki does the shopping at 10:10 am; Tim and Lynn make a cake at 1 pm',
            'Lynn does the ironing at 10:10 am; Vicki makes bread at 1 pm',
            'Richard does the shopping at 10:10 am; Tim does homework at 1 pm',
            'Tim and Lynn do the dishes at 10:10 am; Vicki makes juice at 1 pm',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4: Vicki does the shopping at 10:10am. After lunch, Tim and Lynn make a cake at 1pm.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Picture 5 (2:30 PM) and Picture 6 (5:00 PM).',
          question: 'What happens at 2:30 pm and 5:00 pm?',
          choices: [
            'Lynn does the ironing at 2:30 pm; the whole family does the cooking at 5 pm',
            'Tim does the ironing at 2:30 pm; Vicki makes a phone call at 5 pm',
            'Vicki does the gardening at 2:30 pm; Lynn makes a sandwich at 5 pm',
            'Richard makes a cake at 2:30 pm; Tim does the laundry at 5 pm',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4: Lynn does the ironing at 2:30pm. Finally, the whole family does the cooking / makes dinner together at 5pm.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A: Kosal advises Sokha about her forgetful brother.',
          question: 'What does Kosal advise Sokha to do with her brother?',
          choices: [
            'Sit down with him and make a clear decision and plan of what he needs to do',
            'Do all his chores for him every Sunday',
            'Tell him never to make a phone call',
            'Make him do the shopping at 10:10 am',
          ],
          correctIndex: 0,
          explanation: 'TG Audioscript: "You should sit down with him and make a clear decision and plan of what he needs to do."',
        ),
      ],
    ),
    'game_27b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension: Daily Collocations Builder',
      subtitle: 'Unit 27B • Extension Practice',
      instructions:
          'Build brand-new sentences using "do" and "make" collocations and time expressions.',
      completionTitle: 'Unit 27B Grammar Mastered!',
      completionSubtitle:
          'You built all 8 collocation sentences!',
      items: [
        SentenceBuilderItem(
          prompt: 'Morning routine: Arrange the tiles for a collocation with "do".',
          wordTiles: ['Every', 'morning,', 'Dara', 'does', 'a', 'quick', 'job', 'tidying', 'the', 'yard', '.'],
          answerSentence: 'Every morning, Dara does a quick job tidying the yard.',
          explanation: 'We say "do a (good/quick) job" with third-person singular "does".',
        ),
        SentenceBuilderItem(
          prompt: 'Making an agreement: Order the tiles.',
          wordTiles: ['The', 'two', 'sisters', 'made', 'a', 'promise', 'to', 'share', 'chores', 'fairly', '.'],
          answerSentence: 'The two sisters made a promise to share chores fairly.',
          explanation: 'Past tense of "make a promise" is "made a promise".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate collocation sentence for writing down a reminder:',
          choiceOptions: [
            'Please do a note of the meeting time on the fridge.',
            'Please make a note of the meeting time on the fridge.',
            'Please making a note of the meeting time on the fridge.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Please make a note of the meeting time on the fridge.',
          explanation: 'Imperative collocation: "make a note".',
        ),
        SentenceBuilderItem(
          prompt: 'Improving the schedule: Arrange the tiles.',
          wordTiles: ['We', 'need', 'to', 'make', 'a', 'change', 'to', 'our', 'Sunday', 'routine', '.'],
          answerSentence: 'We need to make a change to our Sunday routine.',
          explanation: 'Collocation: "make a change".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the grammatically accurate sentence about a sewing project:',
          choiceOptions: [
            'Aunt Bopha is doing a colourful dress for the festival.',
            'Aunt Bopha are making a colourful dress for the festival.',
            'Aunt Bopha is making a colourful dress for the festival.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Aunt Bopha is making a colourful dress for the festival.',
          explanation: 'Singular "Aunt Bopha" + "is making" (creating a dress).',
        ),
        SentenceBuilderItem(
          prompt: 'After dinner: Order the tiles.',
          wordTiles: ['After', 'supper,', 'Pich', 'always', 'does', 'the', 'washing-up', 'with', 'music', 'on', '.'],
          answerSentence: 'After supper, Pich always does the washing-up with music on.',
          explanation: 'Singular "Pich" + "does the washing-up".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right sentence about weekend relaxation:',
          choiceOptions: [
            'Let\'s do something fun together once all the tasks are finished.',
            'Let\'s make something fun together once all the tasks are finished.',
            'Let\'s does something fun together once all the tasks are finished.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Let\'s do something fun together once all the tasks are finished.',
          explanation: 'Indefinite pronouns like "something fun" take "do".',
        ),
        SentenceBuilderItem(
          prompt: 'Afternoon chore: Order the tiles.',
          wordTiles: ['At', '4:15', 'pm,', 'my', 'grandfather', 'usually', 'waters', 'and', 'does', 'the', 'gardening', '.'],
          answerSentence: 'At 4:15 pm, my grandfather usually waters and does the gardening.',
          explanation: 'Use "does the gardening" for a singular subject.',
        ),
      ],
    ),
    'game_27b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension: Daily Chores & Routine',
      subtitle: 'Unit 27B • Extension Practice',
      instructions:
          'Unscramble 8 fresh words about family schedules, chores, and teamwork!',
      completionTitle: 'Unit 27B Spelling Master!',
      completionSubtitle:
          'You unscrambled all 8 routine and chore words!',
      items: [
        WordScrambleItem(
          targetWord: 'schedule',
          clue: 'A written timetable showing when each task should happen.',
          meaning: 'Planned timetable',
          imageAsset: 'assets/starter_images/u27b_1.jpg',
          hint: '8 letters: s c _ e d _ l e',
        ),
        WordScrambleItem(
          targetWord: 'tidy',
          clue: 'Clean and neatly arranged, with everything in its proper place.',
          meaning: 'Neat and clean',
          imageAsset: 'assets/starter_images/u27b_1.jpg',
          hint: '4 letters: t _ d _',
        ),
        WordScrambleItem(
          targetWord: 'dusting',
          clue: 'Wiping dry powder and dirt off shelves and tables.',
          meaning: 'Wiping away dust',
          imageAsset: 'assets/starter_images/u27b_1.jpg',
          hint: '7 letters: d _ s t _ n g',
        ),
        WordScrambleItem(
          targetWord: 'folding',
          clue: 'Bending clean shirts and trousers neatly after ironing them.',
          meaning: 'Neatly creasing clothes',
          imageAsset: 'assets/starter_images/u27b_2.jpg',
          hint: '7 letters: f _ l d _ n g',
        ),
        WordScrambleItem(
          targetWord: 'errand',
          clue: 'A short trip away from home to buy something or deliver a message.',
          meaning: 'Short household task outside',
          imageAsset: 'assets/starter_images/u27b_2.jpg',
          hint: '6 letters: e _ r _ n d',
        ),
        WordScrambleItem(
          targetWord: 'routine',
          clue: 'The usual order of things you do every day or every week.',
          meaning: 'Regular daily pattern',
          imageAsset: 'assets/starter_images/u27b_1.jpg',
          hint: '7 letters: r _ u t _ n e',
        ),
        WordScrambleItem(
          targetWord: 'responsible',
          clue: 'Reliable and trusted to finish the chores you promised to do.',
          meaning: 'Dependable and trustworthy',
          imageAsset: 'assets/starter_images/u27b_2.jpg',
          hint: '11 letters: r e s _ o n _ i b l e',
        ),
        WordScrambleItem(
          targetWord: 'supper',
          clue: 'An evening meal shared by the whole family at home.',
          meaning: 'Evening family meal',
          imageAsset: 'assets/starter_images/u27b_2.jpg',
          hint: '6 letters: s _ p _ e r',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 28A GAME SPECS
    // =========================================================================
    'game_28a_1': const SorterGameSpec(
      title: 'Healthy vs Unhealthy Things in Food',
      subtitle: 'Unit 28A • Book Pages 151–153 (Activities 2A & 4)',
      instructions:
          'Sort each food component or item into "Healthy Things in Food" or "Unhealthy Things in Food".',
      completionTitle: 'Nutrition Lists Sorted!',
      completionSubtitle:
          'You sorted all 12 food items and nutrients accurately!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'healthy',
          label: 'Healthy Things in Food',
          colorHex: '#10B981',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'unhealthy',
          label: 'Unhealthy Things in Food',
          colorHex: '#EF4444',
          iconName: 'warning',
        ),
      ],
      items: [
        SorterItem(
          text: 'vitamins',
          hint: 'Activity 2A: Keep your body healthy and stop you from getting sick.',
          correctCategoryId: 'healthy',
        ),
        SorterItem(
          text: 'carbohydrates',
          hint: 'Activity 2A: Give you energy and are good for your brain.',
          correctCategoryId: 'healthy',
        ),
        SorterItem(
          text: 'good fats',
          hint: 'Activity 2A: Good for your heart, blood, and brain.',
          correctCategoryId: 'healthy',
        ),
        SorterItem(
          text: 'proteins',
          hint: 'Activity 2A: Help your body repair damage and build muscles.',
          correctCategoryId: 'healthy',
        ),
        SorterItem(
          text: 'trace elements',
          hint: 'Activity 2A: Help your body work properly in small amounts.',
          correctCategoryId: 'healthy',
        ),
        SorterItem(
          text: 'vegetables',
          hint: 'Activity 4 Food Factsheet: Low in fat, sugar and calories; rich in vitamins.',
          correctCategoryId: 'healthy',
        ),
        SorterItem(
          text: 'dark chocolate',
          hint: 'Activity 4 Food Factsheet: Quite healthy; good for heart, blood and teeth.',
          correctCategoryId: 'healthy',
        ),
        SorterItem(
          text: 'MSG',
          hint: 'Activity 2A: Unhealthy list; may give some people headaches.',
          correctCategoryId: 'unhealthy',
        ),
        SorterItem(
          text: 'salt',
          hint: 'Activity 2A: Bad for your blood and heart in large amounts.',
          correctCategoryId: 'unhealthy',
        ),
        SorterItem(
          text: 'sugar',
          hint: 'Activity 2A: Very fattening; bad for teeth and blood.',
          correctCategoryId: 'unhealthy',
        ),
        SorterItem(
          text: 'bad fats',
          hint: 'Activity 2A: Fattening in large amounts; bad for blood and heart.',
          correctCategoryId: 'unhealthy',
        ),
        SorterItem(
          text: 'fizzy drinks',
          hint: 'Activity 4 Food Factsheet: No nutrition; just water, sugar and flavours.',
          correctCategoryId: 'unhealthy',
        ),
      ],
    ),
    'game_28a_2': const QuizDetectiveGameSpec(
      title: 'Nutrition Class & Food Factsheet Detective',
      subtitle: 'Unit 28A • Book Pages 151–153 (Activities 2C & 4)',
      instructions:
          'Match the nutrients, body parts, and Food Factsheet details accurately.',
      completionTitle: 'Unit 28A Nutrition Detective Complete!',
      completionSubtitle:
          'You mastered all nutrients, body effects, and Food Factsheet facts!',
      referenceBannerText:
          'Tip: Skim first for the general idea, then scan for keywords like numbers, headings, or bold words!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2C #1: "Your body needs _______ to repair damage and to build muscles."',
          question: 'Which nutrient repairs body damage and builds muscles?',
          choices: ['proteins', 'sugar', 'salt', 'MSG'],
          correctIndex: 0,
          explanation: 'TG Activity 2C Answer 1c: proteins help the body to repair damage and build muscles.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2C #2: Found in fruits and vegetables.',
          question: 'What do vitamins do for your body?',
          choices: [
            'Keep your body healthy and stop you from getting sick',
            'Give some people headaches',
            'Make your teeth decay in large amounts',
            'Have no nutrition at all',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2C Answer 2f: vitamins keep your body healthy and stop you from getting sick.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2C #3 & #4: Good fats vs carbohydrates.',
          question: 'Which statement matches Activity 2C?',
          choices: [
            'Good fats help heart, blood & brain; carbohydrates give energy & are good for your brain',
            'Good fats cause headaches; carbohydrates are bad for your brain',
            'Both have no nutrition and are only water and sugar',
            'Carbohydrates are only metals needed in small amounts',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2C Answers 3b & 4a: good fats (heart, blood, brain); carbohydrates (energy, good for brain).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2C #5: Teacher says, "These are things like metals that you need in very small amounts..."',
          question: 'What help your body work properly in only small amounts?',
          choices: ['trace elements', 'bad fats', 'fizzy drinks', 'milk chocolate'],
          correctIndex: 0,
          explanation: 'TG Activity 2C Answer 5g: trace elements help your body to work properly; we need only small amounts.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2C #6 & #7: Salt and sugar.',
          question: 'How does sugar differ from salt in Activity 2C?',
          choices: [
            'Sugar is very fattening and bad for your teeth and blood; salt is bad for blood and heart in large amounts',
            'Salt is sweet and damages teeth; sugar is a white powder with no calories',
            'Sugar is good for teeth; salt gives energy to the brain',
            'Both are essential vitamins found in fruit',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2C Answers 6i & 7d.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2C #9: Channy asks, "You\'ve mentioned something called MSG, haven\'t you? What is that?"',
          question: 'What does the teacher say about MSG?',
          choices: [
            'It may give some people headaches, may be safe, we are not sure',
            'It is definitely a healthy vitamin for muscles',
            'It is a type of protein from fish',
            'It builds strong bones and teeth',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2C Answer 9e: MSG may give some people headaches, may be safe, we are not sure.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Food Factsheet — Fruits & Dairy foods.',
          question: 'Why does the Food Factsheet warn us not to eat too much fruit or dairy?',
          choices: [
            'Fruits contain a lot of sugar (bad for teeth); dairy foods also contain bad fats',
            'Fruits have no vitamins; dairy has no protein',
            'Fruits contain MSG; dairy is just water and gas',
            'Both contain dangerous chemicals from the sea',
          ],
          correctIndex: 0,
          explanation: 'Food Factsheet (Page 153): Fruits contain a lot of sugar; dairy foods contain bad fats so you shouldn\'t eat them too much.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Food Factsheet — Fish.',
          question: 'Fish is high in protein and good fats, so why shouldn\'t you eat it every day?',
          choices: [
            'Some fish may contain small amounts of dangerous chemicals from the sea',
            'Fish is full of sugar and fizzy gas',
            'Fish has no protein or good fats',
            'Fish is always bad for your heart',
          ],
          correctIndex: 0,
          explanation: 'Food Factsheet (Page 153): "some fish may contain small amounts of chemicals from the sea that are dangerous for people and you shouldn\'t eat it every day."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Food Factsheet — Dark vs Milk chocolate.',
          question: 'Which kind of chocolate is good for your heart, blood, and teeth?',
          choices: [
            'Dark chocolate',
            'Milk chocolate',
            'White chocolate with extra sugar',
            'Fizzy chocolate',
          ],
          correctIndex: 0,
          explanation: 'Food Factsheet (Page 153): Dark chocolate is quite healthy (good for heart, blood, teeth); milk chocolate is full of sugar and bad fats.',
        ),
        QuizDetectiveItem(
          clueText: 'TG Page 153 Focus on answering negative tag questions: "Dark chocolate isn\'t healthy, is it?"',
          question: 'How do you disagree with a negative statement to say dark chocolate IS healthy?',
          choices: [
            'Yes, it is. (Yes, dark chocolate is healthy.)',
            'No, it is.',
            'Yes, it isn\'t.',
            'No, it doesn\'t.',
          ],
          correctIndex: 0,
          explanation: 'TG Page 153: "Yes" always goes with a grammatically positive sentence ("Yes, it is") to disagree with a negative question.',
        ),
      ],
    ),
    'game_28a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension: Checking Tag Questions',
      subtitle: 'Unit 28A • Extension Practice',
      instructions:
          'Build brand-new tag questions about balanced diets and healthy food habits!',
      completionTitle: 'Unit 28A Tag Questions Mastered!',
      completionSubtitle:
          'You built all 8 checking tag questions!',
      items: [
        SentenceBuilderItem(
          prompt: 'Checking a fact about water (present simple):',
          wordTiles: ['Drinking', 'water', 'helps', 'your', 'brain,', 'doesn\'t', 'it', '?'],
          answerSentence: 'Drinking water helps your brain, doesn\'t it?',
          explanation: 'Singular gerund subject ("Drinking water") + "helps" -> "doesn\'t it?".',
        ),
        SentenceBuilderItem(
          prompt: 'Checking about fresh bananas (plural subject):',
          wordTiles: ['Bananas', 'give', 'us', 'quick', 'energy,', 'don\'t', 'they', '?'],
          answerSentence: 'Bananas give us quick energy, don\'t they?',
          explanation: 'Plural "Bananas" + "give" -> "don\'t they?".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right tag question for a negative statement about snacks:',
          choiceOptions: [
            'Too much fried food isn\'t healthy, isn\'t it?',
            'Too much fried food isn\'t healthy, is it?',
            'Too much fried food isn\'t healthy, does it?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Too much fried food isn\'t healthy, is it?',
          explanation: 'Negative verb "isn\'t" takes positive tag "is it?".',
        ),
        SentenceBuilderItem(
          prompt: 'Present perfect tag question about cooking:',
          wordTiles: ['Sophea', 'has', 'packed', 'her', 'lunch,', 'hasn\'t', 'she', '?'],
          answerSentence: 'Sophea has packed her lunch, hasn\'t she?',
          explanation: 'Present perfect "has packed" -> negative tag "hasn\'t she?".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate tag question with "never" (negative meaning):',
          choiceOptions: [
            'Rith never skips breakfast, doesn\'t he?',
            'Rith never skips breakfast, isn\'t he?',
            'Rith never skips breakfast, does he?',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Rith never skips breakfast, does he?',
          explanation: '"never" makes the statement negative, so the tag must be positive ("does he?").',
        ),
        SentenceBuilderItem(
          prompt: 'Past simple tag question about dinner:',
          wordTiles: ['You', 'tried', 'the', 'green', 'salad,', 'didn\'t', 'you', '?'],
          answerSentence: 'You tried the green salad, didn\'t you?',
          explanation: 'Past simple "tried" takes negative tag "didn\'t you?".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right tag question with "There is":',
          choiceOptions: [
            'There is calcium in yoghurt, isn\'t there?',
            'There is calcium in yoghurt, isn\'t it?',
            'There is calcium in yoghurt, doesn\'t there?',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'There is calcium in yoghurt, isn\'t there?',
          explanation: '"There is..." always keeps "there" in the tag: "isn\'t there?".',
        ),
        SentenceBuilderItem(
          prompt: 'Modal "should" tag question about vegetables:',
          wordTiles: ['Children', 'should', 'eat', 'fresh', 'greens,', 'shouldn\'t', 'they', '?'],
          answerSentence: 'Children should eat fresh greens, shouldn\'t they?',
          explanation: 'Positive modal "should" -> negative tag "shouldn\'t they?".',
        ),
      ],
    ),
    'game_28a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension: Nutrition & Diet',
      subtitle: 'Unit 28A • Extension Practice',
      instructions:
          'Unscramble 8 fresh words about balanced meals, food labels, and healthy bodies!',
      completionTitle: 'Unit 28A Spelling Master!',
      completionSubtitle:
          'You unscrambled all 8 nutrition words!',
      items: [
        WordScrambleItem(
          targetWord: 'balanced',
          clue: 'Including the right amounts of all healthy food groups.',
          meaning: 'Well-proportioned diet',
          imageAsset: 'assets/starter_images/u28a_1.jpg',
          hint: '8 letters: b a _ a n _ e d',
        ),
        WordScrambleItem(
          targetWord: 'calcium',
          clue: 'A mineral in milk and leafy greens that keeps teeth and bones strong.',
          meaning: 'Bone-building mineral',
          imageAsset: 'assets/starter_images/u28a_1.jpg',
          hint: '7 letters: c a _ c _ u m',
        ),
        WordScrambleItem(
          targetWord: 'fibre',
          clue: 'Plant material in whole grains and fruit that aids digestion.',
          meaning: 'Digestive plant nutrient',
          imageAsset: 'assets/starter_images/u28a_1.jpg',
          hint: '5 letters: f _ b _ e',
        ),
        WordScrambleItem(
          targetWord: 'snack',
          clue: 'A small portion of food eaten between main meals.',
          meaning: 'Small between-meal food',
          imageAsset: 'assets/starter_images/u28a_2.jpg',
          hint: '5 letters: s _ a _ k',
        ),
        WordScrambleItem(
          targetWord: 'appetite',
          clue: 'The natural feeling of wanting to eat food.',
          meaning: 'Desire for food',
          imageAsset: 'assets/starter_images/u28a_2.jpg',
          hint: '8 letters: a p _ e t _ t e',
        ),
        WordScrambleItem(
          targetWord: 'ingredient',
          clue: 'One of the foods mixed together to make a particular dish.',
          meaning: 'Single item in a dish',
          imageAsset: 'assets/starter_images/u28a_1.jpg',
          hint: '10 letters: i n g _ e d _ e n t',
        ),
        WordScrambleItem(
          targetWord: 'mineral',
          clue: 'A natural substance like iron or zinc that the body needs to stay well.',
          meaning: 'Essential body element',
          imageAsset: 'assets/starter_images/u28a_1.jpg',
          hint: '7 letters: m _ n _ r a l',
        ),
        WordScrambleItem(
          targetWord: 'organic',
          clue: 'Grown naturally without artificial chemicals.',
          meaning: 'Naturally grown food',
          imageAsset: 'assets/starter_images/u28a_2.jpg',
          hint: '7 letters: o r _ a _ i c',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 28B GAME SPECS
    // =========================================================================
    'game_28b_1': const SorterGameSpec(
      title: 'Cardio vs Resistance Training Sorter',
      subtitle: 'Unit 28B • Book Page 154 (Activities 1 & 2B)',
      instructions:
          'Sort each exercise or benefit into Cardio (fitness & losing weight) or Resistance Training (strength & building muscles).',
      completionTitle: 'Exercise Types Sorted!',
      completionSubtitle:
          'You sorted all 12 cardio and resistance training items!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'cardio',
          label: 'Cardio (Get Fit)',
          colorHex: '#2563EB',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'resistance',
          label: 'Resistance Training (Get Strong)',
          colorHex: '#F59E0B',
          iconName: 'star',
        ),
      ],
      items: [
        SorterItem(
          text: 'running',
          hint: 'Activity 1 #1 & 2B: Cardio example',
          correctCategoryId: 'cardio',
        ),
        SorterItem(
          text: 'power walking',
          hint: 'Activity 1 #2 & 2B: Walking very fast',
          correctCategoryId: 'cardio',
        ),
        SorterItem(
          text: 'cycling',
          hint: 'Activity 1 #3 & 2B: Cardio example',
          correctCategoryId: 'cardio',
        ),
        SorterItem(
          text: 'rowing',
          hint: 'Activity 1 #4 & 2B: Cardio example',
          correctCategoryId: 'cardio',
        ),
        SorterItem(
          text: 'swimming',
          hint: 'Activity 1 #5 & 2B: Cardio example',
          correctCategoryId: 'cardio',
        ),
        SorterItem(
          text: 'lose weight',
          hint: 'Activity 2B: Cardio helps you lose weight',
          correctCategoryId: 'cardio',
        ),
        SorterItem(
          text: 'improve fitness',
          hint: 'Activity 2B: Cardio is good for fitness',
          correctCategoryId: 'cardio',
        ),
        SorterItem(
          text: 'weight training',
          hint: 'Activity 1 #6 & 2B: Using weights',
          correctCategoryId: 'resistance',
        ),
        SorterItem(
          text: 'press-ups',
          hint: 'Activity 1 #7 & 2B: Resistance training example',
          correctCategoryId: 'resistance',
        ),
        SorterItem(
          text: 'squats',
          hint: 'Activity 1 #8 & 2B: Resistance training example',
          correctCategoryId: 'resistance',
        ),
        SorterItem(
          text: 'build muscles',
          hint: 'Activity 2B: Resistance training helps build muscle',
          correctCategoryId: 'resistance',
        ),
        SorterItem(
          text: 'gain strength',
          hint: 'Activity 2B: Resistance training is good for strength',
          correctCategoryId: 'resistance',
        ),
      ],
    ),
    'game_28b_2': const QuizDetectiveGameSpec(
      title: 'Fitness, Strength & Intonation Detective',
      subtitle: 'Unit 28B • Book Pages 154–156 (Activities 2, 3 & 4)',
      instructions:
          'Solve clues on exercise vocabulary, voice-up vs voice-down intonation, and the two reading texts.',
      completionTitle: 'Unit 28B Detective Complete!',
      completionSubtitle:
          'You mastered fitness vs strength, tag question intonation, and scanning strategies!',
      referenceBannerText:
          'Rule: Voice goes DOWN when you think you know and just check; voice goes UP when you are NOT sure and want to ask!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A #2 & #3: Definitions from the exercise trainer.',
          question: 'What do "in good shape" and "fitness" mean in Activity 2A?',
          choices: [
            'in good shape = having a healthy and strong body; fitness = noun of fit',
            'in good shape = losing kilos; fitness = noun of strong',
            'in good shape = using weights; fitness = lifting heavy things',
            'in good shape = eating sugar; fitness = sleeping all day',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A: 2. a (having a healthy and strong body); 3. f (noun of fit).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #4 & #9: "strength" and "lose weight".',
          question: 'Which pair of definitions matches Activity 2A?',
          choices: [
            'strength = noun of strong; lose weight = become thinner, lose kilos from your body',
            'strength = noun of fit; lose weight = get bigger muscles',
            'strength = cardio exercise; lose weight = gain strength',
            'strength = running for hours; lose weight = eating more rice',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A: 4. e (noun of strong); 9. b (become thinner, lose kilos from your body).',
        ),
        QuizDetectiveItem(
          clueText: 'TG Note Page 154: Difference between being "fit" and being "strong".',
          question: 'What is the difference between being fit and being strong?',
          choices: [
            'Fit = run and play sports a long time without getting tired; Strong = lift and push heavy things',
            'Fit = lift heavy weights; Strong = run slowly without weights',
            'They mean the exact same thing',
            'Strong = lose weight; Fit = eat only protein',
          ],
          correctIndex: 0,
          explanation: 'TG Page 154 Note & Boy\'s line: Fit = running/jumping for a long time; Strong = lifting and pushing heavy things.',
        ),
        QuizDetectiveItem(
          clueText: 'Audioscript: Tim asks, "So, we have to choose which type of exercise to do, don\'t we?"',
          question: 'What does the trainer advise Tim and Kosal to do each week?',
          choices: [
            'Do a mix of both cardio and resistance training each week',
            'Do only cardio and never lift weights',
            'Do only press-ups and squats every day',
            'Stop playing football and only swim',
          ],
          correctIndex: 0,
          explanation: 'TG Audioscript: "Yes, but you should do a mix of both... so each week, try to do some of each kind of exercise."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A Look Box (Page 155): Intonation in tag questions.',
          question: 'When does our voice go UP at the end of a tag question?',
          choices: [
            'When we are NOT sure and want to ask if we are correct or not',
            'When we are 100% sure and just checking',
            'Only when the sentence has "not" in it',
            'Never — tag questions always go down',
          ],
          correctIndex: 0,
          explanation: 'Page 155 Look Box: Voice down = think we are correct and want to check; Voice up = not sure and want to ask if correct.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 "Improving Fitness" (Page 156): Who should try to keep fit?',
          question: 'According to "Improving Fitness", why should everyone keep fit?',
          choices: [
            'You will feel healthier, have more energy, feel better, and won\'t get sick as often',
            'Only sports players need to keep fit',
            'It helps you gain weight quickly',
            'It stops you from needing any food',
          ],
          correctIndex: 0,
          explanation: 'Page 156 "Improving Fitness": It is for everyone of any age; you feel healthier, have more energy, and won\'t get sick as often.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 "Improving Fitness": Eating carbohydrates like rice, potatoes, fruits, and vegetables.',
          question: 'What happens if you eat too many carbohydrates and don\'t use all the energy when exercising?',
          choices: [
            'You\'ll gain weight because they are fattening',
            'You\'ll immediately build big arm muscles',
            'You\'ll lose weight faster',
            'You\'ll never feel hungry again',
          ],
          correctIndex: 0,
          explanation: 'Page 156: "don\'t eat too much of these foods because they are fattening and if you don\'t use all the energy when you exercise, you\'ll gain weight!"',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 "Gaining Strength": Benefits of being strong.',
          question: 'Which statement is TRUE in "Gaining Strength"?',
          choices: [
            'Being strong makes it harder to damage your body and helps you stay in good shape when older',
            'All strong people are automatically very fit',
            'You should eat ONLY protein foods like meat and never eat carbohydrates',
            'Swimming and cycling are the main examples of resistance training',
          ],
          correctIndex: 0,
          explanation: 'Page 156 "Gaining Strength": Harder to damage your body, helps in older age; some people are strong but not fit; you still need carbs, fruits & vegetables.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 "Gaining Strength": Foods needed for strength training.',
          question: 'Why shouldn\'t you eat ONLY protein-rich foods like meat, fish, and dairy?',
          choices: [
            'You also need carbohydrates for energy and fruits/vegetables for vitamins and trace elements',
            'Protein foods have no effect on muscles',
            'Carbohydrates build muscles better than protein',
            'Vegetables contain dangerous sea chemicals',
          ],
          correctIndex: 0,
          explanation: 'Page 156: You also need some carbohydrates for energy and fruits and vegetables for vitamins and trace elements.',
        ),
        QuizDetectiveItem(
          clueText: 'TG Page 156 Tip! Scanning for keywords.',
          question: 'When scanning a text without headings for specific information, what helps most?',
          choices: [
            'Skim first for a general sense, then look for keywords, numbers, capitals, or unusual letters (q, x, z)',
            'Read every single word aloud from the last page backward',
            'Skip reading the text and guess from the pictures only',
            'Memorise the entire dictionary first',
          ],
          correctIndex: 0,
          explanation: 'TG Page 156 Tip: Skim first, then scan for headings, numbers, dates, capitals, or rare letters like q, x, z.',
        ),
      ],
    ),
    'game_28b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension: Voice-Up Tag Questions',
      subtitle: 'Unit 28B • Extension Practice',
      instructions:
          'Build brand-new tag questions for checking exercise advice when you are not sure!',
      completionTitle: 'Unit 28B Tag Questions Mastered!',
      completionSubtitle:
          'You built all 8 fitness tag questions!',
      items: [
        SentenceBuilderItem(
          prompt: 'Asking a coach about warm-ups (present simple):',
          wordTiles: ['Stretching', 'prevents', 'sore', 'legs,', 'doesn\'t', 'it', '?'],
          answerSentence: 'Stretching prevents sore legs, doesn\'t it?',
          explanation: 'Singular subject "Stretching" + "prevents" -> "doesn\'t it?".',
        ),
        SentenceBuilderItem(
          prompt: 'Asking about gym hours (modal "can"):',
          wordTiles: ['Beginners', 'can', 'join', 'this', 'class,', 'can\'t', 'they', '?'],
          answerSentence: 'Beginners can join this class, can\'t they?',
          explanation: 'Modal "can" -> negative tag "can\'t they?".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right voice-up tag question with a negative stem:',
          choiceOptions: [
            'Lifting heavy boxes isn\'t safe without warming up, isn\'t it?',
            'Lifting heavy boxes isn\'t safe without warming up, is it?',
            'Lifting heavy boxes isn\'t safe without warming up, does it?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Lifting heavy boxes isn\'t safe without warming up, is it?',
          explanation: 'Negative "isn\'t" takes positive tag "is it?".',
        ),
        SentenceBuilderItem(
          prompt: 'Asking about rest days (modal "should"):',
          wordTiles: ['Athletes', 'should', 'rest', 'between', 'hard', 'workouts,', 'shouldn\'t', 'they', '?'],
          answerSentence: 'Athletes should rest between hard workouts, shouldn\'t they?',
          explanation: 'Positive "should" takes negative tag "shouldn\'t they?".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate tag question with "will":',
          choiceOptions: [
            'Regular walking will boost my stamina, won\'t it?',
            'Regular walking will boost my stamina, willn\'t it?',
            'Regular walking will boost my stamina, doesn\'t it?',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Regular walking will boost my stamina, won\'t it?',
          explanation: 'Future "will" takes negative tag "won\'t it?".',
        ),
        SentenceBuilderItem(
          prompt: 'Asking about yesterday\'s training session:',
          wordTiles: ['The', 'coach', 'timed', 'our', 'laps,', 'didn\'t', 'he', '?'],
          answerSentence: 'The coach timed our laps, didn\'t he?',
          explanation: 'Past simple "timed" -> negative tag "didn\'t he?".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right tag question with "don\'t have to":',
          choiceOptions: [
            'We don\'t have to run fast every day, haven\'t we?',
            'We don\'t have to run fast every day, are we?',
            'We don\'t have to run fast every day, do we?',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'We don\'t have to run fast every day, do we?',
          explanation: 'Negative "don\'t have to" takes positive tag "do we?".',
        ),
        SentenceBuilderItem(
          prompt: 'Asking a friend about sports equipment:',
          wordTiles: ['Your', 'brother', 'owns', 'a', 'jump', 'rope,', 'doesn\'t', 'he', '?'],
          answerSentence: 'Your brother owns a jump rope, doesn\'t he?',
          explanation: 'Third-person singular "owns" -> "doesn\'t he?".',
        ),
      ],
    ),
    'game_28b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension: Exercise & Fitness',
      subtitle: 'Unit 28B • Extension Practice',
      instructions:
          'Unscramble 8 fresh words about sports training, stamina, and physical health!',
      completionTitle: 'Unit 28B Spelling Master!',
      completionSubtitle:
          'You unscrambled all 8 exercise words!',
      items: [
        WordScrambleItem(
          targetWord: 'stamina',
          clue: 'The physical energy that lets you keep exercising for a long time.',
          meaning: 'Long-lasting energy',
          imageAsset: 'assets/starter_images/u28b_1.jpg',
          hint: '7 letters: s t _ m _ n a',
        ),
        WordScrambleItem(
          targetWord: 'stretch',
          clue: 'To reach out your arms and legs gently before or after sport.',
          meaning: 'Lengthen muscles gently',
          imageAsset: 'assets/starter_images/u28b_1.jpg',
          hint: '7 letters: s t r _ t _ h',
        ),
        WordScrambleItem(
          targetWord: 'posture',
          clue: 'The way you hold your back and shoulders when standing or sitting.',
          meaning: 'Body position',
          imageAsset: 'assets/starter_images/u28b_2.jpg',
          hint: '7 letters: p o s _ _ r e',
        ),
        WordScrambleItem(
          targetWord: 'jogging',
          clue: 'Running at a steady, gentle pace for daily fitness.',
          meaning: 'Slow steady running',
          imageAsset: 'assets/starter_images/u28b_1.jpg',
          hint: '7 letters: j o _ _ i n g',
        ),
        WordScrambleItem(
          targetWord: 'athlete',
          clue: 'A person who trains regularly and competes in sports.',
          meaning: 'Trained sports person',
          imageAsset: 'assets/starter_images/u28b_2.jpg',
          hint: '7 letters: a t h _ _ t e',
        ),
        WordScrambleItem(
          targetWord: 'endurance',
          clue: 'The ability to continue difficult physical exercise without quitting.',
          meaning: 'Staying power',
          imageAsset: 'assets/starter_images/u28b_1.jpg',
          hint: '9 letters: e n d _ r _ n c e',
        ),
        WordScrambleItem(
          targetWord: 'workout',
          clue: 'A session of physical exercise to stay fit and strong.',
          meaning: 'Exercise session',
          imageAsset: 'assets/starter_images/u28b_2.jpg',
          hint: '7 letters: w o _ k _ u t',
        ),
        WordScrambleItem(
          targetWord: 'trainer',
          clue: 'A fitness coach who teaches people how to exercise safely.',
          meaning: 'Fitness coach',
          imageAsset: 'assets/starter_images/u28b_2.jpg',
          hint: '7 letters: t r a _ _ e r',
        ),
      ],
    ),
  },
  readAlongPassages: [
    // =========================================================================
    // UNIT 26 READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_26_funan',
      unitId: '26',
      title: 'Unit 26 Reading 1: The Funan Era in Cambodia (Page 141)',
      characterName: 'Cambodian History Summary',
      passageText:
          'Funan is the name of an early civilisation in Cambodia that existed between the 1st and 6th centuries AD. '
          'Funan is the Chinese name for it, but it is often used because most of our knowledge comes from Chinese accounts of those times. '
          'Cambodia was a useful port, and it did a lot of trade with both China and India, which was good for the economy. '
          'During the Funan era, India had a big impact on the culture in Cambodia and changed it a lot. '
          'Later, Asian countries started meeting in Indonesia and Funan lost its money and power. '
          'One of the most significant people that we know about from Funan times is Queen Soma. '
          'She is important because she was the first female leader of Cambodia. '
          'She had a lot of power because she was also the military chief, which means that she had control of the army.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_26_mysteries',
      unitId: '26',
      title: 'Unit 26 Reading 2: Yetis, Ghosts & Vampires (Page 144)',
      characterName: 'Mystery Stories',
      passageText:
          'Yetis are strange, mysterious creatures that may live in the Himalayas. '
          'They may be a kind of bear, or they may be half human and half ape. '
          'Yetis are big. They are at least 1.8 metres tall. '
          'Some people believe that they could be just a story that the adults in the Himalayas tell to keep their children close to them. '
          'Ghosts are believed to be the spirits of people who have died. '
          'They may be white, misty figures, or they may wear clothes from their time. '
          'Ghosts may scare people, but they don\'t usually harm them. Some Asian cultures pray to ghosts. '
          'Vampires can live for thousands of years. They have to drink blood to survive. '
          'They can\'t go out in sunlight and they can\'t see themselves in mirrors.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 27A READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_27a_morning',
      unitId: '27A',
      title: 'Unit 27A Reading 1: Leakhana & Somnang Ask Channy (Page 146)',
      characterName: 'Leakhana, Somnang & Channy',
      passageText:
          'Leakhana says, "Listen, I\'m leaving in five minutes, and I won\'t be home until this evening. '
          'First, I need you to make two sandwiches for your dad and Kosal. '
          'Next, I want you to do the cleaning around the house. '
          'Lastly, we have so many dirty clothes." Channy answers, "Okay, I\'ll do the laundry as well." '
          'Later, Somnang asks, "Channy! Can you make a small cake for me?" '
          'Channy replies, "Okay, I\'ll make it now, and you can have it tomorrow. '
          'Do you want me to make some coffee as well?" '
          'Somnang says, "Oh, yes, please! Also, make a cup of tea too. I want to give it to Richard."',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_27a_evening',
      unitId: '27A',
      title: 'Unit 27A Reading 2: Kosal\'s Requests & Pisey\'s Message (Page 146)',
      characterName: 'Kosal & Channy',
      passageText:
          'Channy asks, "Kosal? What\'s wrong?" '
          'Kosal answers, "Mum told me to make a fire for her to grill some meat, but the football match is starting on TV!" '
          'Channy says, "Oh, you. Go ahead. I\'ll do it." '
          'Kosal replies, "Really? Thank you, dear sister! By the way, Pisey called an hour ago, she said you need to make a plan for your trip to Kampot." '
          'Channy asks, "Okay, anything else?" '
          'Kosal says, "I need some help with my homework, so..." '
          'Channy promises, "All right. I\'ll help you when you do your homework."',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 27B READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_27b_sokha_kosal',
      unitId: '27B',
      title: 'Unit 27B Reading 1: Sokha & Kosal\'s Sunday Chores (Page 148)',
      characterName: 'Sokha & Kosal',
      passageText:
          'Sokha says she is sick of her chores on Sunday and doesn\'t want to do the housework. '
          'Kosal has to do the washing and ironing for everyone in the morning. '
          'After making the bed, Sokha also needs to do the laundry and do the cooking in the afternoon. '
          'Kosal only needs to do the shopping, and his mom does the cooking. He always does the gardening because it\'s fun. '
          'Sokha\'s brother does the gardening, but apart from that he is lazy. '
          'Last week he said he would make a cake for her birthday, but Sokha was the one who made it, and he didn\'t even do the dishes. '
          'Kosal suggests she sit down with him and make a clear decision and plan, before saying he needs to make a phone call.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_27b_tim_family',
      unitId: '27B',
      title: 'Unit 27B Reading 2: Tim\'s Family Housework Schedule (Page 149)',
      characterName: 'Tim\'s Family',
      passageText:
          'At 8 in the morning, Tim does the dishes alone. '
          'Next, Richard makes some orange juice at 9:25 am. '
          'Then, Vicki does the shopping at 10:10 am. '
          'After lunch, the two siblings, Tim and Lynn, make a cake at 1 pm. '
          'Lynn does the ironing at 2:30 pm. '
          'Finally, the whole family does the cooking and makes dinner together at 5 pm.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 28A READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_28a_class',
      unitId: '28A',
      title: 'Unit 28A Reading 1: Channy\'s Nutrition Class (Pages 151–152)',
      characterName: 'Teacher & Channy',
      passageText:
          'In today\'s class, we are going to learn about nutrition. The good things in food, which our bodies need, are called nutrients. '
          'Your body needs proteins to repair damage and to build muscles. Vitamins are necessary to keep you healthy and to stop you from getting sick. '
          'Good fats contain nutrients and help keep your brain healthy, while bad fats are bad for your blood and your heart. '
          'Carbohydrates in rice, bread, and potatoes give you energy and are good for your brain, while trace elements help your body work properly in small amounts. '
          'Food also contains sugar, salt, and MSG. Too much salt is bad for your blood and heart, sugar is fattening and bad for your teeth, and MSG may give some people headaches.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_28a_factsheet',
      unitId: '28A',
      title: 'Unit 28A Reading 2: Food Factsheet Highlights (Page 153)',
      characterName: 'Food Factsheet',
      passageText:
          'Vegetables are low in fat, sugar and calories, and have lots of vitamins and trace elements. '
          'Fruits are high in vitamins, though they contain a lot of sugar which is bad for your teeth. '
          'Dairy foods like butter and cheese are good for bones and teeth, but also contain bad fats. '
          'Fish is high in protein and good fats, which is good for your heart and blood, though you shouldn\'t eat it every day. '
          'Dark chocolate is quite healthy for your heart, blood and teeth, whereas milk chocolate is full of sugar and bad fats. '
          'Fizzy drinks have no nutrition at all and are really just water and sugar with flavours.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 28B READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_28b_fitness',
      unitId: '28B',
      title: 'Unit 28B Reading 1: Improving Fitness (Page 156)',
      characterName: 'Fitness Guide',
      passageText:
          'It\'s a good idea for everyone to try to keep fit. If you keep fit, you will feel healthier and you will have more energy. '
          'It isn\'t only people who play sports who should try to keep fit. It really is for everyone, of any age. '
          'If you are fit, you will feel better, your body will be healthier and you won\'t get sick as often. '
          'To keep fit, you should think about the kinds of exercise that you do, and also the food that you eat. '
          'Cardio exercise like running, cycling and swimming are good for keeping fit. '
          'If you want to do these activities well, you should eat food that gives you energy, but not unhealthy things that are full of sugar. '
          'Foods rich in carbohydrates, such as fruits and vegetables, rice and potatoes will give you the energy you need, '
          'but don\'t eat too much of these foods because they are fattening and if you don\'t use all the energy when you exercise, you\'ll gain weight!',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_28b_strength',
      unitId: '28B',
      title: 'Unit 28B Reading 2: Gaining Strength (Page 156)',
      characterName: 'Strength Guide',
      passageText:
          'It\'s a good idea to keep your body strong. If you are strong, it\'s harder to damage your body and it\'s easier to do physical activities. '
          'It\'s easier to exercise and keep fit if you are strong, but it isn\'t the same thing. Some people are strong but not fit. '
          'Being strong also helps you to stay in good shape when you are older. '
          'To be strong, you should think about the kinds of exercise that you do, and also the food that you eat. '
          'Resistance training, like weightlifting, press-ups and squats are good for strength. '
          'If you want to do these activities well, you should eat food that builds your muscles. '
          'Foods rich in protein will help you, such as meat, fish and dairy products, '
          'but don\'t eat only these because you also need some carbohydrates to give you the energy you need to exercise, and live your daily life. '
          'You\'ll also need fruits and vegetables for vitamins and trace elements.',
      maxPoints: 10,
    ),
  ],
  unitTests: [
    // =========================================================================
    // UNIT 26 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_26_1',
      unitId: '26',
      title: 'Unit 26 — Test 1',
      description:
          'Covers Unit 26 (Book Pages 141–144): past simple & past continuous with "while", indirect questions, passive voice, modals of probability, Funan & Queen Elizabeth facts, and mystery creatures.',
      accessCode: '2621',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_26_1_1',
          prompt: '1. Activity 3 #1: "While the Chinese _______ in Funan, they heard about the Queen."',
          options: ['were staying', 'stayed', 'stay', 'are staying'],
          correctAnswer: 'were staying',
          correctIndex: 0,
          explanation: 'TG Activity 3 #1: Use past continuous ("were staying") after "While" for the ongoing background action.',
        ),
        TestQuestionItem(
          id: 'g_26_1_2',
          prompt: '2. Activity 3 #4: "While the two Chenla kingdoms were fighting each other, the kingdoms _______ apart."',
          options: ['were falling', 'fell', 'fall', 'have fall'],
          correctAnswer: 'fell',
          correctIndex: 1,
          explanation: 'TG Activity 3 #4: "While the two Chenla kingdoms were fighting each other, the kingdoms fell apart."',
        ),
        TestQuestionItem(
          id: 'g_26_1_3',
          prompt: '3. Activity 3 #6: "While Queen Elizabeth was travelling in Kenya, her father _______."',
          options: ['was dying', 'dies', 'died', 'did died'],
          correctAnswer: 'died',
          correctIndex: 2,
          explanation: 'TG Activity 3 #6: "While Queen Elizabeth was travelling in Kenya, her father died."',
        ),
        TestQuestionItem(
          id: 'g_26_1_4',
          prompt: '4. Choose the correct indirect question from Activity 4B #5:',
          options: [
            'Do you know how tall is the Burj Khalifa?',
            'Do you know how is tall the Burj Khalifa?',
            'Do you know how tall does the Burj Khalifa?',
            'Do you know how tall the Burj Khalifa is?',
          ],
          correctAnswer: 'Do you know how tall the Burj Khalifa is?',
          correctIndex: 3,
          explanation: 'TG Activity 4B #5: Indirect questions use statement word order ("how tall the Burj Khalifa is").',
        ),
        TestQuestionItem(
          id: 'g_26_1_5',
          prompt: '5. Activity 4B #2: "Can you tell me when the Sydney Opera House _______ built?"',
          options: ['was', 'were', 'did', 'is been'],
          correctAnswer: 'was',
          correctIndex: 0,
          explanation: 'TG Activity 4B #2: Singular subject in past passive uses "was built".',
        ),
        TestQuestionItem(
          id: 'g_26_1_6',
          prompt: '6. Activity 4B #7: "Would you mind telling me what kind of people _______ placed inside the Pyramids?"',
          options: ['was', 'were', 'are', 'did'],
          correctAnswer: 'were',
          correctIndex: 1,
          explanation: 'TG Activity 4B #7: Plural subject "people" in past passive uses "were placed".',
        ),
        TestQuestionItem(
          id: 'g_26_1_7',
          prompt: '7. Activity 5 #5: "What _______ Prasat Bayon dedicated to?" — "It was dedicated to Buddhism."',
          options: ['were', 'did', 'was', 'has'],
          correctAnswer: 'was',
          correctIndex: 2,
          explanation: 'TG Activity 5 #5: "What was Prasat Bayon dedicated to?"',
        ),
        TestQuestionItem(
          id: 'g_26_1_8',
          prompt: '8. Activity 5 #8: "What movie _______ Ta Prohm featured in?" — "Ta Prohm is featured in Tomb Raider."',
          options: ['did', 'were', 'be', 'is'],
          correctAnswer: 'is',
          correctIndex: 3,
          explanation: 'TG Activity 5 #8: Present passive question uses "is" + past participle ("featured").',
        ),
        TestQuestionItem(
          id: 'g_26_1_9',
          prompt: '9. Activity 6 #6: "It\'s the most famous tourist attraction in Cambodia. It _______ be Angkor Wat." (Very sure)',
          options: ['must', 'can\'t', 'might not', 'didn\'t'],
          correctAnswer: 'must',
          correctIndex: 0,
          explanation: 'TG Activity 6 #6: Use "must" when you feel sure something is the right answer.',
        ),
        TestQuestionItem(
          id: 'g_26_1_10',
          prompt: '10. Activity 6 #4: "It\'s a tall modern building in Dubai. It _______ be the Eiffel Tower; it must be the Burj Khalifa."',
          options: ['must', 'can\'t', 'may', 'could'],
          correctAnswer: 'can\'t',
          correctIndex: 1,
          explanation: 'TG Activity 6 #4: Use "can\'t" when you are sure it isn\'t correct.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_26_1_1',
          prompt: '1. Activity 1 #4: Cambodia was a useful port and did a lot of _______ with China and India.',
          options: ['trade', 'accounts', 'impact', 'civilisation'],
          correctAnswer: 'trade',
          correctIndex: 0,
          explanation: 'TG Activity 1 #4: "did a lot of trade with both China and India".',
        ),
        TestQuestionItem(
          id: 'v_26_1_2',
          prompt: '2. Activity 1 #5: India had a big _______ on the culture in Cambodia.',
          options: ['era', 'impact', 'chief', 'account'],
          correctAnswer: 'impact',
          correctIndex: 1,
          explanation: 'TG Activity 1 #5: "India had a big impact on the culture in Cambodia".',
        ),
        TestQuestionItem(
          id: 'v_26_1_3',
          prompt: '3. Activity 2: What is Queen Elizabeth II\'s most famous home?',
          options: [
            'The Taj Mahal, India',
            'The Sydney Opera House, Australia',
            'Buckingham Palace, London',
            'The Colosseum, Rome',
          ],
          correctAnswer: 'Buckingham Palace, London',
          correctIndex: 2,
          explanation: 'Activity 2 notes: "most famous home: Buckingham Palace, London".',
        ),
        TestQuestionItem(
          id: 'v_26_1_4',
          prompt: '4. Activity 4B #4: How many craftsmen worked on the Taj Mahal?',
          options: ['830', '4,500', '4 million', '20,000'],
          correctAnswer: '20,000',
          correctIndex: 3,
          explanation: 'TG Activity 4B #4: "20,000 craftsmen worked on it (e)."',
        ),
        TestQuestionItem(
          id: 'v_26_1_5',
          prompt: '5. Activity 4B #8: How many people visit the Colosseum each year?',
          options: ['over 4 million', '20,000', '830', '4,500'],
          correctAnswer: 'over 4 million',
          correctIndex: 0,
          explanation: 'TG Activity 4B #8: "It\'s visited by over 4 million people each year (a)."',
        ),
        TestQuestionItem(
          id: 'v_26_1_6',
          prompt: '6. Activity 5 #6: What is Ta Prohm famous for?',
          options: [
            'its smiling stone faces',
            'its big-rooted trees',
            'its iron tower',
            'its pharaoh tombs',
          ],
          correctAnswer: 'its big-rooted trees',
          correctIndex: 1,
          explanation: 'TG Activity 5 #6: "It\'s famous for its big-rooted trees."',
        ),
        TestQuestionItem(
          id: 'v_26_1_7',
          prompt: '7. Activity 7A #10 & #4: Which creature is at least 1.8m tall and may live in the Himalayas?',
          options: ['ghost', 'vampire', 'yeti', 'pharaoh'],
          correctAnswer: 'yeti',
          correctIndex: 2,
          explanation: 'TG Activity 7A Answers: Yetis (4, 6, 8, 10).',
        ),
        TestQuestionItem(
          id: 'v_26_1_8',
          prompt: '8. Activity 7A #5 & #9: Which creatures may be white, misty figures that some Asian cultures pray to?',
          options: ['yetis', 'vampires', 'elephants', 'ghosts'],
          correctAnswer: 'ghosts',
          correctIndex: 3,
          explanation: 'TG Activity 7A Answers: Ghosts (3, 5, 7, 9).',
        ),
        TestQuestionItem(
          id: 'v_26_1_9',
          prompt: '9. Activity 7A #2 & #12: Which creatures cannot go out in sunlight and cannot see themselves in mirrors?',
          options: ['vampires', 'ghosts', 'yetis', 'bears'],
          correctAnswer: 'vampires',
          correctIndex: 0,
          explanation: 'TG Activity 7A Answers: Vampires (1, 2, 11, 12).',
        ),
        TestQuestionItem(
          id: 'v_26_1_10',
          prompt: '10. Activity 8 Race Against Time #1 & #3: Queen Soma\'s other names and the Burj Khalifa\'s architect are:',
          options: [
            'Vicki and Lynn; Prince Charles',
            'Neang Keak and Liv Yi; Adrian Smith',
            'Leakhana and Pisey; King Sihanouk',
            'Channy and Sokha; Tomb Raider',
          ],
          correctAnswer: 'Neang Keak and Liv Yi; Adrian Smith',
          correctIndex: 1,
          explanation: 'TG Activity 8 Answers #1 & #3: Neang Keak and Liv Yi; Adrian Smith.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_26_1_1',
          word: 'civilisation',
          phoneticHint: '5 syllables: civ-i-li-SA-tion',
          imagePaths: ['assets/starter_images/u26_1.jpg'],
        ),
        VocabWord(
          id: 'p_26_1_2',
          word: 'significant',
          phoneticHint: '4 syllables: sig-NIF-i-cant',
          imagePaths: ['assets/starter_images/u26_1.jpg'],
        ),
        VocabWord(
          id: 'p_26_1_3',
          word: 'pharaohs',
          phoneticHint: '2 syllables: PHAR-aohs (/ˈfeərəʊz/)',
          imagePaths: ['assets/starter_images/u26_1.jpg'],
        ),
        VocabWord(
          id: 'p_26_1_4',
          word: 'irrigation',
          phoneticHint: '4 syllables: ir-ri-GA-tion',
          imagePaths: ['assets/starter_images/u26_2.jpg'],
        ),
        VocabWord(
          id: 'p_26_1_5',
          word: 'Buddhism',
          phoneticHint: '2 syllables: BUD-dhism (/ˈbʊdɪzəm/)',
          imagePaths: ['assets/starter_images/u26_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 26 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_26_2',
      unitId: '26',
      title: 'Unit 26 — Test 2',
      description:
          'Brand-new review questions on past continuous + while, polite indirect questions, passive voice, modals of probability, and historical/mystery vocabulary.',
      accessCode: '2622',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_26_2_1',
          prompt: '1. "While the archaeologists _______ the old harbour, they uncovered three stone anchors."',
          options: ['were excavating', 'excavated', 'excavate', 'are excavating'],
          correctAnswer: 'were excavating',
          correctIndex: 0,
          explanation: 'Ongoing background action after "While" uses past continuous ("were excavating").',
        ),
        TestQuestionItem(
          id: 'g_26_2_2',
          prompt: '2. "While the tour bus _______ along the coast road, a heavy rainstorm suddenly began."',
          options: ['drove', 'was driving', 'drives', 'has driven'],
          correctAnswer: 'was driving',
          correctIndex: 1,
          explanation: 'Longer action in progress ("was driving") interrupted by past simple ("began").',
        ),
        TestQuestionItem(
          id: 'g_26_2_3',
          prompt: '3. Which indirect question is grammatically accurate?',
          options: [
            'Could you tell me when was this town hall built?',
            'Could you tell me when did this town hall build?',
            'Could you tell me when this town hall was built?',
            'Could you tell me when built this town hall was?',
          ],
          correctAnswer: 'Could you tell me when this town hall was built?',
          correctIndex: 2,
          explanation: 'Indirect questions keep statement order: subject ("this town hall") before verb ("was built").',
        ),
        TestQuestionItem(
          id: 'g_26_2_4',
          prompt: '4. "Do you have any idea how many languages the palace guide _______?"',
          options: ['does speak', 'is speak', 'speaking', 'speaks'],
          correctAnswer: 'speaks',
          correctIndex: 3,
          explanation: 'Remove "does" and use present simple third-person singular "speaks".',
        ),
        TestQuestionItem(
          id: 'g_26_2_5',
          prompt: '5. "These wooden river boats _______ by skilled carpenters in Kampot fifty years ago."',
          options: ['were built', 'was built', 'built', 'are building'],
          correctAnswer: 'were built',
          correctIndex: 0,
          explanation: 'Plural "river boats" + past time ("fifty years ago") -> "were built".',
        ),
        TestQuestionItem(
          id: 'g_26_2_6',
          prompt: '6. Rewrite "Thousands of students visit the National Museum every month." in present simple passive:',
          options: [
            'The National Museum visited by thousands of students every month.',
            'The National Museum is visited by thousands of students every month.',
            'The National Museum was visited by thousands of students every month.',
            'Thousands of students are visited by the National Museum every month.',
          ],
          correctAnswer: 'The National Museum is visited by thousands of students every month.',
          correctIndex: 1,
          explanation: 'Present simple passive for singular subject: "is visited by...".',
        ),
        TestQuestionItem(
          id: 'g_26_2_7',
          prompt: '7. "The lantern inside the guardhouse is still glowing. Someone _______ be on duty tonight."',
          options: ['can\'t', 'might not', 'must', 'mustn\'t'],
          correctAnswer: 'must',
          correctIndex: 2,
          explanation: 'Visible light inside gives strong evidence -> "must be".',
        ),
        TestQuestionItem(
          id: 'g_26_2_8',
          prompt: '8. "That silver coin has the date 2020 on it, so it _______ be an ancient Roman coin!"',
          options: ['must', 'might', 'could', 'can\'t'],
          correctAnswer: 'can\'t',
          correctIndex: 3,
          explanation: 'Logically impossible -> "can\'t be".',
        ),
        TestQuestionItem(
          id: 'g_26_2_9',
          prompt: '9. "Wait — I hear thunder far away. We _______ need our raincoats later."',
          options: ['might', 'can\'t', 'mustn\'t', 'are'],
          correctAnswer: 'might',
          correctIndex: 0,
          explanation: 'Distant thunder indicates a possibility -> "might need".',
        ),
        TestQuestionItem(
          id: 'g_26_2_10',
          prompt: '10. Choose the sentence that mixes active and passive voice correctly:',
          options: [
            'The bridge was designed by a young engineer, and builders finished it in 1962.',
            'The bridge designed by a young engineer, and builders were finished it in 1962.',
            'The bridge was design by a young engineer, and builders finished it in 1962.',
            'A young engineer was designed the bridge, and builders finished it in 1962.',
          ],
          correctAnswer: 'The bridge was designed by a young engineer, and builders finished it in 1962.',
          correctIndex: 0,
          explanation: 'First clause is passive ("was designed by..."), second is active ("builders finished it").',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_26_2_1',
          prompt: '1. An advanced society with cities, writing, laws, and trade is a _______.',
          options: ['civilisation', 'headline', 'compass', 'lantern'],
          correctAnswer: 'civilisation',
          correctIndex: 0,
          explanation: 'Civilisation = a developed human society with government, cities, and culture.',
        ),
        TestQuestionItem(
          id: 'v_26_2_2',
          prompt: '2. Historians often study written _______ left behind by early travellers and officials.',
          options: ['canals', 'accounts', 'stairs', 'mirrors'],
          correctAnswer: 'accounts',
          correctIndex: 1,
          explanation: 'Accounts = written reports or descriptions of past events.',
        ),
        TestQuestionItem(
          id: 'v_26_2_3',
          prompt: '3. New sea routes had a huge _______ on how fast cities grew along the coast.',
          options: ['heir', 'ghost', 'impact', 'era'],
          correctAnswer: 'impact',
          correctIndex: 2,
          explanation: 'Impact = a strong influence or effect on something.',
        ),
        TestQuestionItem(
          id: 'v_26_2_4',
          prompt: '4. Discovering a royal seal at the dig site was a very _______ moment for the team.',
          options: ['misty', 'forgetful', 'cloudy', 'significant'],
          correctAnswer: 'significant',
          correctIndex: 3,
          explanation: 'Significant = important and meaningful.',
        ),
        TestQuestionItem(
          id: 'v_26_2_5',
          prompt: '5. The oldest daughter became the _______ to the throne when the king retired.',
          options: ['heir', 'chief', 'merchant', 'visitor'],
          correctAnswer: 'heir',
          correctIndex: 0,
          explanation: 'Heir = the person legally next in line to receive a title or throne.',
        ),
        TestQuestionItem(
          id: 'v_26_2_6',
          prompt: '6. Ships carried silk, pepper, and spices for busy _______ between Asian ports.',
          options: ['dreams', 'trade', 'shadows', 'legends'],
          correctAnswer: 'trade',
          correctIndex: 1,
          explanation: 'Trade = buying, selling, or exchanging goods between places.',
        ),
        TestQuestionItem(
          id: 'v_26_2_7',
          prompt: '7. Farmers dug long _______ to bring river water straight to their dry rice fields.',
          options: ['accounts', 'fortresses', 'canals', 'footprints'],
          correctAnswer: 'canals',
          correctIndex: 2,
          explanation: 'Canals = man-made waterways used for transport or watering crops.',
        ),
        TestQuestionItem(
          id: 'v_26_2_8',
          prompt: '8. The museum guide pointed out _______ blocks cut cleanly from golden rock.',
          options: ['iron', 'plastic', 'paper', 'sandstone'],
          correctAnswer: 'sandstone',
          correctIndex: 3,
          explanation: 'Sandstone = sedimentary rock commonly used in temple construction.',
        ),
        TestQuestionItem(
          id: 'v_26_2_9',
          prompt: '9. The 1960s marked an exciting _______ in space travel and early computing.',
          options: ['era', 'ritual', 'craftsman', 'passport'],
          correctAnswer: 'era',
          correctIndex: 0,
          explanation: 'Era = a distinct historical period of time.',
        ),
        TestQuestionItem(
          id: 'v_26_2_10',
          prompt: '10. A leader who commands all soldiers in battle is known as the _______.',
          options: ['architect', 'military chief', 'photographer', 'tourist guide'],
          correctAnswer: 'military chief',
          correctIndex: 1,
          explanation: 'Military chief = commander in control of the army.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_26_2_1',
          word: 'pyramid',
          phoneticHint: '3 syllables: PYR-a-mid',
          imagePaths: ['assets/starter_images/u26_1.jpg'],
        ),
        VocabWord(
          id: 'p_26_2_2',
          word: 'historian',
          phoneticHint: '4 syllables: his-TO-ri-an',
          imagePaths: ['assets/starter_images/u26_1.jpg'],
        ),
        VocabWord(
          id: 'p_26_2_3',
          word: 'expedition',
          phoneticHint: '4 syllables: ex-pe-DI-tion',
          imagePaths: ['assets/starter_images/u26_2.jpg'],
        ),
        VocabWord(
          id: 'p_26_2_4',
          word: 'tradition',
          phoneticHint: '3 syllables: tra-DI-tion',
          imagePaths: ['assets/starter_images/u26_2.jpg'],
        ),
        VocabWord(
          id: 'p_26_2_5',
          word: 'chronology',
          phoneticHint: '4 syllables: chro-NOL-o-gy',
          imagePaths: ['assets/starter_images/u26_1.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 27 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_27_1',
      unitId: '27',
      title: 'Unit 27 — Test 1',
      description:
          'Covers Unit 27A & 27B (Book Pages 145–150): using "make" vs "do", Channy\'s Sunday chores, Activity 3 collocations, Sokha & Kosal\'s talk, and Tim\'s family housework schedule.',
      accessCode: '2721',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_27_1_1',
          prompt: '1. Look Box (Page 146): When do we use "make" instead of "do"?',
          options: [
            'To create or produce something (focus on the result, not the action)',
            'To refer only to the action without creating anything',
            'Only in past tense sentences',
            'Only with school homework',
          ],
          correctAnswer: 'To create or produce something (focus on the result, not the action)',
          correctIndex: 0,
          explanation: 'Page 146 Look Box: "We use make to create or produce something. The meaning focuses on the result not the action."',
        ),
        TestQuestionItem(
          id: 'g_27_1_2',
          prompt: '2. Activity 4 #1 & #3 (27A): "Can you _______ the cleaning for me?" and "I\'ll _______ a plan for our holiday."',
          options: ['make / do', 'do / make', 'do / do', 'make / make'],
          correctAnswer: 'do / make',
          correctIndex: 1,
          explanation: 'TG Activity 4 #1 & #3: do the cleaning; make a plan.',
        ),
        TestQuestionItem(
          id: 'g_27_1_3',
          prompt: '3. Activity 4 #7 & #8 (27A): "Did you _______ this cake?" and "I have to _______ my maths homework."',
          options: ['do / make', 'made / do', 'make / do', 'make / make'],
          correctAnswer: 'make / do',
          correctIndex: 2,
          explanation: 'TG Activity 4 #7 & #8: make this cake; do my maths homework.',
        ),
        TestQuestionItem(
          id: 'g_27_1_4',
          prompt: '4. Choose the accurate pair from Activity 5A (27A):',
          options: [
            'make housework / do a cupcake',
            'do a pizza / make the washing',
            'make the shopping / do cookies',
            'do housework / make a cupcake',
          ],
          correctAnswer: 'do housework / make a cupcake',
          correctIndex: 3,
          explanation: 'Activity 5A: do housework; make a cupcake.',
        ),
        TestQuestionItem(
          id: 'g_27_1_5',
          prompt: '5. Activity 3 #1 & #2 (27B): "_______ some bread" and "_______ a good job":',
          options: ['make / do', 'do / make', 'make / make', 'do / do'],
          correctAnswer: 'make / do',
          correctIndex: 0,
          explanation: 'TG Activity 3 Answers: 1. make (some bread); 2. do (a good job).',
        ),
        TestQuestionItem(
          id: 'g_27_1_6',
          prompt: '6. Activity 3 #3 & #4 (27B): "_______ a new dress" and "_______ a note":',
          options: ['do / do', 'make / make', 'make / do', 'do / make'],
          correctAnswer: 'make / make',
          correctIndex: 1,
          explanation: 'TG Activity 3 Answers: 3. make (a new dress); 4. make (a note).',
        ),
        TestQuestionItem(
          id: 'g_27_1_7',
          prompt: '7. Activity 3 #5 & #8 (27B): "_______ the washing-up" and "_______ a task":',
          options: ['make / make', 'make / do', 'do / do', 'do / make'],
          correctAnswer: 'do / do',
          correctIndex: 2,
          explanation: 'TG Activity 3 Answers: 5. do (the washing-up); 8. do (a task).',
        ),
        TestQuestionItem(
          id: 'g_27_1_8',
          prompt: '8. Activity 3 #9 & #10 (27B): "_______ a promise" and "_______ something fun":',
          options: ['do / make', 'make / make', 'do / do', 'make / do'],
          correctAnswer: 'make / do',
          correctIndex: 3,
          explanation: 'TG Activity 3 Answers: 9. make (a promise); 10. do (something fun).',
        ),
        TestQuestionItem(
          id: 'g_27_1_9',
          prompt: '9. Activity 2B #2 (27B): "Sokha _______ the cooking for the family."',
          options: ['does', 'do', 'make', 'makes'],
          correctAnswer: 'does',
          correctIndex: 0,
          explanation: 'TG Activity 2B #2: Singular subject "Sokha" uses "does the cooking".',
        ),
        TestQuestionItem(
          id: 'g_27_1_10',
          prompt: '10. Activity 2B #4 (27B): "Last week, Sokha _______ a cake for a birthday."',
          options: ['make', 'made', 'did', 'do'],
          correctAnswer: 'made',
          correctIndex: 1,
          explanation: 'TG Activity 2B #4: Past event ("Last week") uses "made".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_27_1_1',
          prompt: '1. Unit 27A Activity 1: "I always _______ after I wake up."',
          options: ['make my bed', 'do my fire', 'make my laundry', 'do a cake'],
          correctAnswer: 'make my bed',
          correctIndex: 0,
          explanation: 'Page 145 Activity 1: "I always make my bed after I wake up."',
        ),
        TestQuestionItem(
          id: 'v_27_1_2',
          prompt: '2. Unit 27A Activity 3A Morning: Besides making two sandwiches, what must Channy do for Leakhana?',
          options: [
            'make a small cake and make a cup of tea',
            'do the cleaning and do the laundry',
            'make a fire and make a plan',
            'make pineapple juice and do the shopping',
          ],
          correctAnswer: 'do the cleaning and do the laundry',
          correctIndex: 1,
          explanation: 'TG Activity 3A Morning Answers: do the cleaning, do the laundry.',
        ),
        TestQuestionItem(
          id: 'v_27_1_3',
          prompt: '3. Unit 27A Activity 3B: Who wants Channy to make a cup of tea for Richard in the afternoon?',
          options: ['Leakhana', 'Pisey', 'Somnang', 'Kosal'],
          correctAnswer: 'Somnang',
          correctIndex: 2,
          explanation: 'TG Audioscript: Somnang says, "Also, make a cup of tea too. I want to give it to Richard."',
        ),
        TestQuestionItem(
          id: 'v_27_1_4',
          prompt: '4. Unit 27A Activity 3B: Who called an hour ago asking Channy to make a plan for their trip to Kampot?',
          options: ['Leakhana', 'Somnang', 'Richard', 'Pisey'],
          correctAnswer: 'Pisey',
          correctIndex: 3,
          explanation: 'TG Activity 3B Answers: Pisey -> make a plan (for their trip to Kampot).',
        ),
        TestQuestionItem(
          id: 'v_27_1_5',
          prompt: '5. Unit 27A Activity 3B: Why did Kosal ask Channy to make a fire in the evening?',
          options: [
            'Because a football match is starting on TV',
            'Because he is doing his maths homework',
            'Because he is going to Kampot',
            'Because he is making a cake',
          ],
          correctAnswer: 'Because a football match is starting on TV',
          correctIndex: 0,
          explanation: 'TG Audioscript: Kosal says mum told him to make a fire to grill meat, "but the football match is starting on TV!"',
        ),
        TestQuestionItem(
          id: 'v_27_1_6',
          prompt: '6. Unit 27B Activity 2A: What does Kosal have to do in the morning for everyone?',
          options: [
            'do the cooking and dishes',
            'do the washing and ironing',
            'make a cake and a dress',
            'make a phone call and a note',
          ],
          correctAnswer: 'do the washing and ironing',
          correctIndex: 1,
          explanation: 'TG Audioscript: Kosal says, "In the morning, I have to do the washing and ironing for everyone!"',
        ),
        TestQuestionItem(
          id: 'v_27_1_7',
          prompt: '7. Unit 27B Activity 2A: What is the FIRST thing Sokha does before doing the laundry?',
          options: [
            'doing the gardening',
            'making a phone call',
            'making the bed',
            'doing the shopping',
          ],
          correctAnswer: 'making the bed',
          correctIndex: 2,
          explanation: 'TG Audioscript: "After making the bed, I also need to do the laundry..."',
        ),
        TestQuestionItem(
          id: 'v_27_1_8',
          prompt: '8. Unit 27B Activity 4: What chore does Tim do alone at 8:00 in the morning?',
          options: [
            'makes some orange juice',
            'does the shopping',
            'does the ironing',
            'does the dishes',
          ],
          correctAnswer: 'does the dishes',
          correctIndex: 3,
          explanation: 'TG Activity 4: "At 8 in the morning, Tim does the dishes alone."',
        ),
        TestQuestionItem(
          id: 'v_27_1_9',
          prompt: '9. Unit 27B Activity 4: Who makes some orange juice at 9:25 am, and who does the shopping at 10:10 am?',
          options: [
            'Richard and Vicki',
            'Tim and Lynn',
            'Sokha and Kosal',
            'Channy and Pisey',
          ],
          correctAnswer: 'Richard and Vicki',
          correctIndex: 0,
          explanation: 'TG Activity 4: Richard makes orange juice at 9:25am; Vicki does the shopping at 10:10am.',
        ),
        TestQuestionItem(
          id: 'v_27_1_10',
          prompt: '10. Unit 27B Activity 4: What do Tim and Lynn make at 1:00 pm, and what does Lynn do at 2:30 pm?',
          options: [
            'make bread; does the shopping',
            'make a cake; does the ironing',
            'do the dishes; makes a phone call',
            'do the cooking; does the gardening',
          ],
          correctAnswer: 'make a cake; does the ironing',
          correctIndex: 1,
          explanation: 'TG Activity 4: Tim and Lynn make a cake at 1pm; Lynn does the ironing at 2:30pm.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_27_1_1',
          word: 'laundry',
          phoneticHint: '2 syllables: LAUN-dry (/ˈlɔːndri/)',
          imagePaths: ['assets/starter_images/u27a_1.jpg'],
        ),
        VocabWord(
          id: 'p_27_1_2',
          word: 'sandwich',
          phoneticHint: '2 syllables: SAND-wich (/ˈsænwɪtʃ/)',
          imagePaths: ['assets/starter_images/u27a_2.jpg'],
        ),
        VocabWord(
          id: 'p_27_1_3',
          word: 'ironing',
          phoneticHint: '3 syllables: I-on-ing (/ˈaɪənɪŋ/)',
          imagePaths: ['assets/starter_images/u27b_1.jpg'],
        ),
        VocabWord(
          id: 'p_27_1_4',
          word: 'gardening',
          phoneticHint: '3 syllables: GAR-den-ing',
          imagePaths: ['assets/starter_images/u27b_1.jpg'],
        ),
        VocabWord(
          id: 'p_27_1_5',
          word: 'decision',
          phoneticHint: '3 syllables: de-CI-sion (/dɪˈsɪʒən/)',
          imagePaths: ['assets/starter_images/u27b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 27 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_27_2',
      unitId: '27',
      title: 'Unit 27 — Test 2',
      description:
          'Brand-new grammar items contrasting "do" and "make" across tenses and collocations, plus extended household routine vocabulary.',
      accessCode: '2722',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_27_2_1',
          prompt: '1. "Have you _______ the beds yet, or should I help you before Grandma arrives?"',
          options: ['made', 'done', 'making', 'do'],
          correctAnswer: 'made',
          correctIndex: 0,
          explanation: 'Present perfect ("Have you...") + past participle of "make" -> "made the beds".',
        ),
        TestQuestionItem(
          id: 'g_27_2_2',
          prompt: '2. "Before we paint the kitchen wall, we need to _______ a clear decision about the colour."',
          options: ['do', 'make', 'made', 'doing'],
          correctAnswer: 'make',
          correctIndex: 1,
          explanation: 'Collocation: "make a decision" (after "need to", use base verb "make").',
        ),
        TestQuestionItem(
          id: 'g_27_2_3',
          prompt: '3. "Yesterday afternoon, my sister _______ all the ironing while listening to podcasts."',
          options: ['made', 'does', 'did', 'do'],
          correctAnswer: 'did',
          correctIndex: 2,
          explanation: 'Past time "Yesterday afternoon" + "the ironing" -> past simple "did".',
        ),
        TestQuestionItem(
          id: 'g_27_2_4',
          prompt: '4. Which sentence uses BOTH "do" and "make" accurately?',
          options: [
            'First make the washing-up, then do some green tea.',
            'First do a cake, then make the housework.',
            'First make your maths homework, then do a phone call.',
            'First do the shopping, then make a fresh vegetable soup.',
          ],
          correctAnswer: 'First do the shopping, then make a fresh vegetable soup.',
          correctIndex: 3,
          explanation: '"do the shopping" (activity) and "make vegetable soup" (create food).',
        ),
        TestQuestionItem(
          id: 'g_27_2_5',
          prompt: '5. "Don\'t worry if you _______ a mistake on the shopping list; we can fix it easily."',
          options: ['make', 'do', 'did', 'making'],
          correctAnswer: 'make',
          correctIndex: 0,
          explanation: 'Standard collocation: "make a mistake".',
        ),
        TestQuestionItem(
          id: 'g_27_2_6',
          prompt: '6. "Who usually _______ the gardening in your family when the weekend rains stop?"',
          options: ['do', 'does', 'make', 'makes'],
          correctAnswer: 'does',
          correctIndex: 1,
          explanation: '"Who" as singular subject in present simple takes "does" + "the gardening".',
        ),
        TestQuestionItem(
          id: 'g_27_2_7',
          prompt: '7. "Our class _______ a good job cleaning up the school garden last Friday."',
          options: ['made', 'make', 'did', 'does'],
          correctAnswer: 'did',
          correctIndex: 2,
          explanation: 'Collocation "do a good job" in past simple ("last Friday") -> "did a good job".',
        ),
        TestQuestionItem(
          id: 'g_27_2_8',
          prompt: '8. "Wait a moment — I have to _______ an urgent phone call to the repair shop."',
          options: ['do', 'doing', 'made', 'make'],
          correctAnswer: 'make',
          correctIndex: 3,
          explanation: 'Collocation: "make a phone call".',
        ),
        TestQuestionItem(
          id: 'g_27_2_9',
          prompt: '9. Choose the correctly reported sentence about a household task:',
          options: [
            'My uncle asked me to do the dishes while he made some fresh bread.',
            'My uncle asked me to make the dishes while he did some fresh bread.',
            'My uncle asked me doing the dishes while he made some fresh bread.',
            'My uncle asked me to do the dishes while he make some fresh bread.',
          ],
          correctAnswer: 'My uncle asked me to do the dishes while he made some fresh bread.',
          correctIndex: 0,
          explanation: '"do the dishes" + past simple "made some fresh bread".',
        ),
        TestQuestionItem(
          id: 'g_27_2_10',
          prompt: '10. "If everyone _______ one small task each day, the house stays tidy all week."',
          options: ['makes', 'does', 'do', 'make'],
          correctAnswer: 'does',
          correctIndex: 1,
          explanation: '"everyone" takes a singular verb ("does") + "a task".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_27_2_1',
          prompt: '1. Before cooking dinner, my father checks what food is still in the _______ so it stays cold.',
          options: ['refrigerator', 'broom', 'blanket', 'poster'],
          correctAnswer: 'refrigerator',
          correctIndex: 0,
          explanation: 'A refrigerator keeps food and drinks cold and fresh.',
        ),
        TestQuestionItem(
          id: 'v_27_2_2',
          prompt: '2. If a kitchen sink pipe leaks, you should call a _______ to repair it.',
          options: ['sibling', 'plumber', 'gardener', 'chef'],
          correctAnswer: 'plumber',
          correctIndex: 1,
          explanation: 'A plumber fits and repairs water pipes, taps, and sinks.',
        ),
        TestQuestionItem(
          id: 'v_27_2_3',
          prompt: '3. Putting clean clothes away neatly inside a _______ keeps your bedroom organised.',
          options: ['frying pan', 'washing-up', 'wardrobe', 'pillow'],
          correctAnswer: 'wardrobe',
          correctIndex: 2,
          explanation: 'A wardrobe is a tall cupboard for hanging and storing clothes.',
        ),
        TestQuestionItem(
          id: 'v_27_2_4',
          prompt: '4. Please hang the wet towels outside on the _______ so the afternoon sun can dry them.',
          options: ['ironing board', 'bookshelf', 'recipe book', 'clothesline'],
          correctAnswer: 'clothesline',
          correctIndex: 3,
          explanation: 'A clothesline is a rope or wire where wet laundry is hung to dry.',
        ),
        TestQuestionItem(
          id: 'v_27_2_5',
          prompt: '5. Whenever we finish eating, we wipe the dining table clean with a damp _______.',
          options: ['cloth', 'fork', 'sandwich', 'decision'],
          correctAnswer: 'cloth',
          correctIndex: 0,
          explanation: 'A cloth is a small piece of fabric used for wiping or cleaning surfaces.',
        ),
        TestQuestionItem(
          id: 'v_27_2_6',
          prompt: '6. My brother forgot to take out the _______ bin, so the kitchen smelled terrible.',
          options: ['flour', 'rubbish', 'promise', 'juice'],
          correctAnswer: 'rubbish',
          correctIndex: 1,
          explanation: 'Rubbish bin = the container where household waste is thrown away.',
        ),
        TestQuestionItem(
          id: 'v_27_2_7',
          prompt: '7. To make sure everyone helps fairly, our family writes a weekly chore _______ on Sunday night.',
          options: ['complaint', 'fire', 'roster', 'apron'],
          correctAnswer: 'roster',
          correctIndex: 2,
          explanation: 'A roster is a list showing who is responsible for each duty and when.',
        ),
        TestQuestionItem(
          id: 'v_27_2_8',
          prompt: '8. After sweeping the living room floor, we used a _______ and bucket of soapy water.',
          options: ['kettle', 'ladle', 'pillow', 'mop'],
          correctAnswer: 'mop',
          correctIndex: 3,
          explanation: 'A mop is a long-handled tool with a sponge or yarn head for washing floors.',
        ),
        TestQuestionItem(
          id: 'v_27_2_9',
          prompt: '9. Let\'s _______ the vegetables cleanly on the wooden board before turning on the stove.',
          options: ['chop', 'iron', 'fold', 'dust'],
          correctAnswer: 'chop',
          correctIndex: 0,
          explanation: 'Chop = cut food into smaller pieces with a knife.',
        ),
        TestQuestionItem(
          id: 'v_27_2_10',
          prompt: '10. Always _______ the stove and unplug the iron as soon as you finish your housework.',
          options: ['turn up', 'switch off', 'put on', 'pick up'],
          correctAnswer: 'switch off',
          correctIndex: 1,
          explanation: 'Switch off = turn off an electrical device or gas stove for safety.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_27_2_1',
          word: 'preparation',
          phoneticHint: '4 syllables: prep-a-RA-tion',
          imagePaths: ['assets/starter_images/u27a_1.jpg'],
        ),
        VocabWord(
          id: 'p_27_2_2',
          word: 'appliance',
          phoneticHint: '3 syllables: ap-PLI-ance',
          imagePaths: ['assets/starter_images/u27a_2.jpg'],
        ),
        VocabWord(
          id: 'p_27_2_3',
          word: 'furniture',
          phoneticHint: '3 syllables: FUR-ni-ture',
          imagePaths: ['assets/starter_images/u27b_1.jpg'],
        ),
        VocabWord(
          id: 'p_27_2_4',
          word: 'housekeeper',
          phoneticHint: '3 syllables: HOUSE-keep-er',
          imagePaths: ['assets/starter_images/u27b_2.jpg'],
        ),
        VocabWord(
          id: 'p_27_2_5',
          word: 'appointment',
          phoneticHint: '3 syllables: ap-POINT-ment',
          imagePaths: ['assets/starter_images/u27b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 28 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_28_1',
      unitId: '28',
      title: 'Unit 28 — Test 1',
      description:
          'Covers Unit 28A & 28B (Book Pages 151–156): voice-down & voice-up tag questions, nutrients vs unhealthy components, the Food Factsheet, cardio vs resistance training, and reading texts.',
      accessCode: '2821',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_28_1_1',
          prompt: '1. Unit 28A Activity 3B #1: "You need to eat fat, _______?"',
          options: ['don\'t you', 'aren\'t you', 'haven\'t you', 'doesn\'t it'],
          correctAnswer: 'don\'t you',
          correctIndex: 0,
          explanation: 'TG Activity 3B #1: Present simple "You need" -> "don\'t you?".',
        ),
        TestQuestionItem(
          id: 'g_28_1_2',
          prompt: '2. Unit 28A Activity 3B #2: "There are other nutrients, _______?"',
          options: ['aren\'t they', 'aren\'t there', 'don\'t there', 'haven\'t there'],
          correctAnswer: 'aren\'t there',
          correctIndex: 1,
          explanation: 'TG Activity 3B #2: "There are..." uses "aren\'t there?".',
        ),
        TestQuestionItem(
          id: 'g_28_1_3',
          prompt: '3. Unit 28A Activity 3B #3: "But food contains some bad things too, _______?"',
          options: ['don\'t it', 'isn\'t it', 'doesn\'t it', 'hasn\'t it'],
          correctAnswer: 'doesn\'t it',
          correctIndex: 2,
          explanation: 'TG Activity 3B #3: "food contains" -> "doesn\'t it?".',
        ),
        TestQuestionItem(
          id: 'g_28_1_4',
          prompt: '4. Unit 28A TG Session 2: "Tim has never eaten durian, _______?"',
          options: ['hasn\'t he', 'does he', 'did he', 'has he'],
          correctAnswer: 'has he',
          correctIndex: 3,
          explanation: 'TG Page 152: "never" makes the statement negative, so the tag is positive: "has he?".',
        ),
        TestQuestionItem(
          id: 'g_28_1_5',
          prompt: '5. Unit 28A TG Page 153 #3: "People shouldn\'t drink fizzy drinks, _______?"',
          options: ['should they', 'shouldn\'t they', 'don\'t they', 'aren\'t they'],
          correctAnswer: 'should they',
          correctIndex: 0,
          explanation: 'TG Activity 4 Answer #3: Negative "shouldn\'t" takes positive tag "should they?".',
        ),
        TestQuestionItem(
          id: 'g_28_1_6',
          prompt: '6. Unit 28B Activity 3B #2: "They must be different, _______?"',
          options: ['aren\'t they', 'mustn\'t they', 'don\'t they', 'must they'],
          correctAnswer: 'mustn\'t they',
          correctIndex: 1,
          explanation: 'TG Activity 3B #2: "They must be different, mustn\'t they?"',
        ),
        TestQuestionItem(
          id: 'g_28_1_7',
          prompt: '7. Unit 28B Activity 3B #3: "That could be cardio, _______?"',
          options: ['isn\'t it', 'doesn\'t it', 'couldn\'t it', 'could it'],
          correctAnswer: 'couldn\'t it',
          correctIndex: 2,
          explanation: 'TG Activity 3B #3: "That could be cardio, couldn\'t it?"',
        ),
        TestQuestionItem(
          id: 'g_28_1_8',
          prompt: '8. Unit 28B Activity 3B #4: "Cardio isn\'t good for that, _______?"',
          options: ['isn\'t it', 'does it', 'can it', 'is it'],
          correctAnswer: 'is it',
          correctIndex: 3,
          explanation: 'TG Activity 3B #4: Negative "isn\'t" takes positive tag "is it?".',
        ),
        TestQuestionItem(
          id: 'g_28_1_9',
          prompt: '9. Unit 28B Activity 3B #5: "That means using weights, _______?"',
          options: ['doesn\'t it', 'isn\'t it', 'don\'t it', 'does it'],
          correctAnswer: 'doesn\'t it',
          correctIndex: 0,
          explanation: 'TG Activity 3B #5: "That means using weights, doesn\'t it?"',
        ),
        TestQuestionItem(
          id: 'g_28_1_10',
          prompt: '10. Look Box (Page 155): Why did Tim and Kosal make their voice go UP at the end of their tag questions?',
          options: [
            'Because they were 100% sure and only checking',
            'Because they were not sure and wanted to ask if they were correct',
            'Because they were angry with the trainer',
            'Because they were reading a list',
          ],
          correctAnswer: 'Because they were not sure and wanted to ask if they were correct',
          correctIndex: 1,
          explanation: 'Page 155 Look Box: Voice up = not sure and want to ask if we are correct.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_28_1_1',
          prompt: '1. Unit 28A Activity 2A: Which list contains ONLY healthy things in food?',
          options: [
            'vitamins, carbohydrates, good fats, proteins, trace elements',
            'vitamins, MSG, salt, sugar, proteins',
            'good fats, bad fats, carbohydrates, salt',
            'proteins, sugar, trace elements, MSG',
          ],
          correctAnswer: 'vitamins, carbohydrates, good fats, proteins, trace elements',
          correctIndex: 0,
          explanation: 'TG Activity 2A Answers: Healthy = vitamins, carbohydrates, good fats, proteins, trace elements.',
        ),
        TestQuestionItem(
          id: 'v_28_1_2',
          prompt: '2. Unit 28A Activity 2C #1: Which nutrients help the body repair damage and build muscles?',
          options: ['vitamins', 'proteins', 'salt', 'MSG'],
          correctAnswer: 'proteins',
          correctIndex: 1,
          explanation: 'TG Activity 2C #1: proteins help the body to repair damage and build muscles.',
        ),
        TestQuestionItem(
          id: 'v_28_1_3',
          prompt: '3. Unit 28A Activity 2C #4: Which nutrients give you energy and are good for your brain (in rice, bread, potatoes)?',
          options: ['trace elements', 'MSG', 'carbohydrates', 'bad fats'],
          correctAnswer: 'carbohydrates',
          correctIndex: 2,
          explanation: 'TG Activity 2C #4: carbohydrates give you energy and are good for your brain.',
        ),
        TestQuestionItem(
          id: 'v_28_1_4',
          prompt: '4. Unit 28A Food Factsheet: Which food can make you sick if it isn\'t cooked properly?',
          options: ['dark chocolate', 'vegetables', 'nuts', 'white meat'],
          correctAnswer: 'white meat',
          correctIndex: 3,
          explanation: 'Food Factsheet (Page 153): "White meat ... can make you sick if it isn\'t cooked properly".',
        ),
        TestQuestionItem(
          id: 'v_28_1_5',
          prompt: '5. Unit 28A Food Factsheet: Which drinks have no nutrition at all and are really just water and sugar with flavours?',
          options: ['fizzy drinks', 'dairy drinks', 'orange juice', 'green tea'],
          correctAnswer: 'fizzy drinks',
          correctIndex: 0,
          explanation: 'Food Factsheet (Page 153): "Fizzy drinks are soft drinks with gas. They have no nutrition at all..."',
        ),
        TestQuestionItem(
          id: 'v_28_1_6',
          prompt: '6. Unit 28B Activity 2B: Which 5 exercises are examples of CARDIO?',
          options: [
            'weight training, press-ups, squats, rowing, cycling',
            'running, power walking, cycling, rowing, and swimming',
            'running, press-ups, and weight training',
            'squats, cycling, and press-ups',
          ],
          correctAnswer: 'running, power walking, cycling, rowing, and swimming',
          correctIndex: 1,
          explanation: 'TG Activity 2B Notes: Cardio = running, power walking, cycling, rowing, and swimming.',
        ),
        TestQuestionItem(
          id: 'v_28_1_7',
          prompt: '7. Unit 28B Activity 2B: Which 3 exercises are examples of RESISTANCE TRAINING?',
          options: [
            'running, cycling, and swimming',
            'power walking, rowing, and running',
            'weight training, press-ups, and squats',
            'swimming, squats, and cycling',
          ],
          correctAnswer: 'weight training, press-ups, and squats',
          correctIndex: 2,
          explanation: 'TG Activity 2B Notes: Resistance training = weight training, press-ups, and squats.',
        ),
        TestQuestionItem(
          id: 'v_28_1_8',
          prompt: '8. Unit 28B Activity 2A #2: What does "in good shape" mean?',
          options: [
            'becoming thinner',
            'noun of fit',
            'noun of strong',
            'having a healthy and strong body',
          ],
          correctAnswer: 'having a healthy and strong body',
          correctIndex: 3,
          explanation: 'TG Activity 2A #2: a. having a healthy and strong body.',
        ),
        TestQuestionItem(
          id: 'v_28_1_9',
          prompt: '9. Unit 28B Activity 2A #9: What does "lose weight" mean?',
          options: [
            'become thinner, lose kilos from your body',
            'make your muscles bigger and stronger',
            'lift and push heavy things',
            'eat foods full of sugar',
          ],
          correctAnswer: 'become thinner, lose kilos from your body',
          correctIndex: 0,
          explanation: 'TG Activity 2A #9: b. become thinner, lose kilos from your body.',
        ),
        TestQuestionItem(
          id: 'v_28_1_10',
          prompt: '10. Unit 28B Activity 4 ("Gaining Strength"): Which foods rich in protein help build muscles?',
          options: [
            'rice and potatoes only',
            'meat, fish and dairy products',
            'fizzy drinks and sugar',
            'salt and water',
          ],
          correctAnswer: 'meat, fish and dairy products',
          correctIndex: 1,
          explanation: 'Page 156: "Foods rich in protein will help you, such as meat, fish and dairy products".',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_28_1_1',
          word: 'proteins',
          phoneticHint: '2 syllables: PRO-teins (/ˈprəʊtiːnz/)',
          imagePaths: ['assets/starter_images/u28a_1.jpg'],
        ),
        VocabWord(
          id: 'p_28_1_2',
          word: 'vitamins',
          phoneticHint: '3 syllables: VI-ta-mins',
          imagePaths: ['assets/starter_images/u28a_1.jpg'],
        ),
        VocabWord(
          id: 'p_28_1_3',
          word: 'carbohydrates',
          phoneticHint: '4 syllables: car-bo-HY-drates',
          imagePaths: ['assets/starter_images/u28a_1.jpg'],
        ),
        VocabWord(
          id: 'p_28_1_4',
          word: 'muscles',
          phoneticHint: '2 syllables: MUS-cles (silent c: /ˈmʌsəlz/)',
          imagePaths: ['assets/starter_images/u28b_2.jpg'],
        ),
        VocabWord(
          id: 'p_28_1_5',
          word: 'strength',
          phoneticHint: '1 syllable: /streŋθ/',
          imagePaths: ['assets/starter_images/u28b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 28 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_28_2',
      unitId: '28',
      title: 'Unit 28 — Test 2',
      description:
          'Brand-new tag questions across tenses, modals, negative stems, and short answers, plus extended nutrition and fitness vocabulary.',
      accessCode: '2822',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_28_2_1',
          prompt: '1. "Fresh oranges give us plenty of vitamin C, _______?"',
          options: ['don\'t they', 'doesn\'t it', 'aren\'t they', 'haven\'t they'],
          correctAnswer: 'don\'t they',
          correctIndex: 0,
          explanation: 'Plural "Fresh oranges" + present simple "give" -> "don\'t they?".',
        ),
        TestQuestionItem(
          id: 'g_28_2_2',
          prompt: '2. "Sovann hasn\'t started his morning jogging routine yet, _______?"',
          options: ['hasn\'t he', 'has he', 'did he', 'is he'],
          correctAnswer: 'has he',
          correctIndex: 1,
          explanation: 'Negative present perfect ("hasn\'t started") takes positive tag "has he?".',
        ),
        TestQuestionItem(
          id: 'g_28_2_3',
          prompt: '3. "Swimming three times a week will improve our fitness, _______?"',
          options: ['will it', 'isn\'t it', 'won\'t it', 'doesn\'t it'],
          correctAnswer: 'won\'t it',
          correctIndex: 2,
          explanation: 'Future "will" takes negative tag "won\'t it?" (with gerund subject "Swimming..." -> "it").',
        ),
        TestQuestionItem(
          id: 'g_28_2_4',
          prompt: '4. "You can\'t build strong muscles without eating enough protein, _______?"',
          options: ['can\'t you', 'do you', 'aren\'t you', 'can you'],
          correctAnswer: 'can you',
          correctIndex: 3,
          explanation: 'Negative modal "can\'t" takes positive tag "can you?".',
        ),
        TestQuestionItem(
          id: 'g_28_2_5',
          prompt: '5. "There weren\'t many sugary snacks in the school canteen yesterday, _______?"',
          options: ['were there', 'were they', 'weren\'t there', 'did there'],
          correctAnswer: 'were there',
          correctIndex: 0,
          explanation: '"There weren\'t..." keeps "there" and uses positive "were there?".',
        ),
        TestQuestionItem(
          id: 'g_28_2_6',
          prompt: '6. "Moly hardly ever drinks sweet iced tea, _______?"',
          options: ['doesn\'t she', 'does she', 'is she', 'has she'],
          correctAnswer: 'does she',
          correctIndex: 1,
          explanation: '"hardly ever" has a negative meaning, so the question tag must be positive ("does she?").',
        ),
        TestQuestionItem(
          id: 'g_28_2_7',
          prompt: '7. "Coach, I\'m doing the squats properly now, _______?"',
          options: ['am I not', 'isn\'t I', 'aren\'t I', 'don\'t I'],
          correctAnswer: 'aren\'t I',
          correctIndex: 2,
          explanation: 'Standard English tag for positive "I am" is "aren\'t I?".',
        ),
        TestQuestionItem(
          id: 'g_28_2_8',
          prompt: '8. Your friend asks: "Cycling isn\'t bad for your knees, is it?" You want to agree that cycling IS safe (not bad). What do you say?',
          options: [
            'Yes, it isn\'t.',
            'No, it is.',
            'Yes, it does.',
            'No, it isn\'t.',
          ],
          correctAnswer: 'No, it isn\'t.',
          correctIndex: 3,
          explanation: 'Use "No" + negative verb ("No, it isn\'t.") to confirm a negative statement.',
        ),
        TestQuestionItem(
          id: 'g_28_2_9',
          prompt: '9. "Nobody skipped the warm-up stretches before the football match, _______?"',
          options: ['did they', 'didn\'t they', 'did he', 'weren\'t they'],
          correctAnswer: 'did they',
          correctIndex: 0,
          explanation: '"Nobody" is negative and takes pronoun "they" in tags -> "did they?".',
        ),
        TestQuestionItem(
          id: 'g_28_2_10',
          prompt: '10. Choose the tag question where BOTH verb tense and pronoun match the main clause:',
          options: [
            'The students drank water after the race, don\'t they?',
            'The students drank water after the race, didn\'t they?',
            'The students drank water after the race, weren\'t they?',
            'The students drank water after the race, didn\'t it?',
          ],
          correctAnswer: 'The students drank water after the race, didn\'t they?',
          correctIndex: 1,
          explanation: 'Past simple "drank" + plural "The students" -> "didn\'t they?".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_28_2_1',
          prompt: '1. Drinking plain water throughout the day prevents _______ during hot weather.',
          options: ['dehydration', 'digestion', 'muscles', 'strength'],
          correctAnswer: 'dehydration',
          correctIndex: 0,
          explanation: 'Dehydration happens when your body loses too much water.',
        ),
        TestQuestionItem(
          id: 'v_28_2_2',
          prompt: '2. Always check the nutrition _______ on a packaged snack to see how much sugar and salt it has.',
          options: ['posture', 'label', 'calorie', 'exercise'],
          correctAnswer: 'label',
          correctIndex: 1,
          explanation: 'A food label lists ingredients, calories, sugar, fat, and salt.',
        ),
        TestQuestionItem(
          id: 'v_28_2_3',
          prompt: '3. Eating slowly helps your stomach with healthy _______ after a meal.',
          options: ['stamina', 'hydration', 'digestion', 'endurance'],
          correctAnswer: 'digestion',
          correctIndex: 2,
          explanation: 'Digestion is the body\'s process of breaking down food for energy and nutrients.',
        ),
        TestQuestionItem(
          id: 'v_28_2_4',
          prompt: '4. Taking ten minutes to stretch your arms and legs improves your body\'s _______.',
          options: ['appetite', 'headache', 'sodium', 'flexibility'],
          correctAnswer: 'flexibility',
          correctIndex: 3,
          explanation: 'Flexibility = the ability to bend and move muscles and joints easily.',
        ),
        TestQuestionItem(
          id: 'v_28_2_5',
          prompt: '5. A balanced _______ of rice, vegetables, fish, and fruit gives you steady energy all day.',
          options: ['diet', 'sprint', 'weight', 'workout'],
          correctAnswer: 'diet',
          correctIndex: 0,
          explanation: 'Diet = the kinds of food a person regularly eats.',
        ),
        TestQuestionItem(
          id: 'v_28_2_6',
          prompt: '6. Getting eight hours of sleep helps sore muscles _______ after hard resistance training.',
          options: ['skip', 'recover', 'gain', 'fry'],
          correctAnswer: 'recover',
          correctIndex: 1,
          explanation: 'Recover = rest and return to full strength after exercise or illness.',
        ),
        TestQuestionItem(
          id: 'v_28_2_7',
          prompt: '7. Instead of frying chicken in deep oil, try steaming or _______ it for a healthier meal.',
          options: ['sweetening', 'salting', 'grilling', 'freezing'],
          correctAnswer: 'grilling',
          correctIndex: 2,
          explanation: 'Grilling cooks food with dry heat and needs much less fat than deep-frying.',
        ),
        TestQuestionItem(
          id: 'v_28_2_8',
          prompt: '8. A quick five-minute _______ before running wakes up your joints and stops injuries.',
          options: ['dessert', 'nap', 'snack', 'warm-up'],
          correctAnswer: 'warm-up',
          correctIndex: 3,
          explanation: 'A warm-up is gentle exercise done right before sport to prepare the body.',
        ),
        TestQuestionItem(
          id: 'v_28_2_9',
          prompt: '9. Watching your serving _______ helps prevent eating too much sugar or fat in one sitting.',
          options: ['portions', 'weights', 'bicycles', 'lunches'],
          correctAnswer: 'portions',
          correctIndex: 0,
          explanation: 'Portions = the amounts of food served for one person at a meal.',
        ),
        TestQuestionItem(
          id: 'v_28_2_10',
          prompt: '10. Doctors recommend staying _______ every day by walking, cycling, or playing team sports.',
          options: ['sugary', 'active', 'sleepy', 'salty'],
          correctAnswer: 'active',
          correctIndex: 1,
          explanation: 'Active = moving your body regularly rather than sitting still all day.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_28_2_1',
          word: 'nutritionist',
          phoneticHint: '4 syllables: nu-TRI-tion-ist',
          imagePaths: ['assets/starter_images/u28a_1.jpg'],
        ),
        VocabWord(
          id: 'p_28_2_2',
          word: 'vegetables',
          phoneticHint: '3 syllables: VEG-e-tables (/ˈvedʒtəbəlz/)',
          imagePaths: ['assets/starter_images/u28a_1.jpg'],
        ),
        VocabWord(
          id: 'p_28_2_3',
          word: 'digestion',
          phoneticHint: '3 syllables: di-GES-tion',
          imagePaths: ['assets/starter_images/u28a_2.jpg'],
        ),
        VocabWord(
          id: 'p_28_2_4',
          word: 'recreation',
          phoneticHint: '4 syllables: rec-re-A-tion',
          imagePaths: ['assets/starter_images/u28b_1.jpg'],
        ),
        VocabWord(
          id: 'p_28_2_5',
          word: 'energetic',
          phoneticHint: '4 syllables: en-er-GET-ic',
          imagePaths: ['assets/starter_images/u28b_2.jpg'],
        ),
      ],
    ),
  ],
);
