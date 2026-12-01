import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import '../screens/unit_games_screens.dart';

/// Complete seed bundle for Unit 4A & Unit 4B ("YOU MUSTN'T BREAK THE RULES!"),
/// covering PDF Pages 13–18 (Book Pages 19–24).
final UnitSeedBundle kUnit4SeedBundle = UnitSeedBundle(
  units: [
    BookUnitConfig(
      unitId: '4A',
      title: 'Unit 4A — You Mustn\'t Break The Rules!',
      subtitle:
          'Lesson A (PDF Pages 13–15): School rules vocabulary, Kosal\'s school rules (can / must / mustn\'t / can\'t), asking about rules (Can you...? / Do you have to...?), and Sarah\'s Montessori School email.',
      pdfPageRange: 'PDF Pages 13–15',
      coverImagePath: 'assets/starter_images/unit4a_cover.jpg',
      aims: [
        'Talk about school rules using must, mustn\'t, can, can\'t, have to, and don\'t have to.',
        'Ask about permission and obligation using "Can you...?" and "Do you have to...?".',
        'Read Sarah\'s email about the Montessori School in England and compare rules.',
      ],
    ),
    BookUnitConfig(
      unitId: '4B',
      title: 'Unit 4B — You Mustn\'t Break The Rules!',
      subtitle:
          'Lesson B (PDF Pages 16–18): Channy\'s history trip to Phnom Penh, trip vocabulary matching, unjumbling questions, National Museum & Royal Palace signs, and museum rules.',
      pdfPageRange: 'PDF Pages 16–18',
      coverImagePath: 'assets/starter_images/unit4b_cover.jpg',
      aims: [
        'Understand trip instructions and vocabulary for Channy\'s history trip to Phnom Penh.',
        'Ask and answer rule questions using "Can we...?" and "Do we have to...?".',
        'Interpret public signs at the National Museum and Royal Palace and write clear rules.',
      ],
    ),
  ],
  categories: [
    VocabCategory(
      id: 'cat-4a-school-rules',
      name: '4A: School Rules & Habits',
      bookName: 'Unit 4A',
      description:
          'Unit 4A (PDF Page 13, Activity 1): The 8 school rule items from Lynn and Kosal\'s conversation.',
      coverImagePath: 'assets/starter_images/u4_school_rules.jpg',
      accessCode: '4111',
      words: [
        VocabWord(
          id: 'w-4a-1',
          word: 'crash helmet',
          phoneticHint: 'Must wear when riding a scooter to school',
          imagePaths: ['assets/starter_images/u4_school_rules.jpg'],
        ),
        VocabWord(
          id: 'w-4a-2',
          word: 'mobile phone',
          phoneticHint: 'Can you use your mobile phone in class?',
          imagePaths: ['assets/starter_images/u4_school_rules.jpg'],
        ),
        VocabWord(
          id: 'w-4a-3',
          word: 'cap',
          phoneticHint: 'You can\'t / mustn\'t wear a cap in class at school',
          imagePaths: ['assets/starter_images/u4_school_rules.jpg'],
        ),
        VocabWord(
          id: 'w-4a-4',
          word: 'uniform',
          phoneticHint: 'Do you have to wear a school uniform?',
          imagePaths: ['assets/starter_images/u4_school_rules.jpg'],
        ),
        VocabWord(
          id: 'w-4a-5',
          word: 'cheat',
          phoneticHint: 'You mustn\'t cheat during a test or exam',
          imagePaths: ['assets/starter_images/u4_school_rules.jpg'],
        ),
        VocabWord(
          id: 'w-4a-6',
          word: 'put your hand up',
          phoneticHint: 'You must put your hand up before speaking in class',
          imagePaths: ['assets/starter_images/u4_school_rules.jpg'],
        ),
        VocabWord(
          id: 'w-4a-7',
          word: 'chew gum',
          phoneticHint: 'You mustn\'t chew gum in the classroom',
          imagePaths: ['assets/starter_images/u4_school_rules.jpg'],
        ),
        VocabWord(
          id: 'w-4a-8',
          word: 'wear jewellery',
          phoneticHint: 'At Kosal\'s school, girls can wear small, nice jewellery',
          imagePaths: ['assets/starter_images/u4_school_rules.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-4a-montessori-rules',
      name: '4A: Montessori School & Rule Verbs',
      bookName: 'Unit 4A',
      description:
          'Unit 4A (PDF Pages 14–15, Activities 4 & 5): Key words from Sarah\'s Montessori School email and the Look box.',
      coverImagePath: 'assets/starter_images/u4_montessori.jpg',
      accessCode: '4112',
      words: [
        VocabWord(
          id: 'w-4a-9',
          word: 'disturb',
          phoneticHint: 'You mustn\'t disturb other kids when they\'re working',
          imagePaths: ['assets/starter_images/u4_montessori.jpg'],
        ),
        VocabWord(
          id: 'w-4a-10',
          word: 'polite',
          phoneticHint: 'All the kids have to be polite to each other',
          imagePaths: ['assets/starter_images/u4_montessori.jpg'],
        ),
        VocabWord(
          id: 'w-4a-11',
          word: 'shout',
          phoneticHint: 'You mustn\'t shout or get angry in class',
          imagePaths: ['assets/starter_images/u4_montessori.jpg'],
        ),
        VocabWord(
          id: 'w-4a-12',
          word: 'tidy up',
          phoneticHint: 'Put things back and clean up after yourself',
          imagePaths: ['assets/starter_images/u4_montessori.jpg'],
        ),
        VocabWord(
          id: 'w-4a-13',
          word: 'mess',
          phoneticHint: 'If you make a mess, you must clean it up yourself',
          imagePaths: ['assets/starter_images/u4_montessori.jpg'],
        ),
        VocabWord(
          id: 'w-4a-14',
          word: 'Montessori',
          phoneticHint: 'Sarah\'s new school in England where students choose work',
          imagePaths: ['assets/starter_images/u4_montessori.jpg'],
        ),
        VocabWord(
          id: 'w-4a-15',
          word: 'choice',
          phoneticHint: 'Students can choose what they want to do in class',
          imagePaths: ['assets/starter_images/u4_montessori.jpg'],
        ),
        VocabWord(
          id: 'w-4a-16',
          word: 'modal rule',
          phoneticHint: 'must, mustn\'t, can, can\'t, have to, don\'t have to',
          imagePaths: ['assets/starter_images/u4_montessori.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-4b-trip-vocab',
      name: '4B: History Trip Vocabulary',
      bookName: 'Unit 4B',
      description:
          'Unit 4B (PDF Page 16, Activity 1B): Exact 10 words and phrases from Channy\'s history trip message.',
      coverImagePath: 'assets/starter_images/u4_trip_vocab.jpg',
      accessCode: '4211',
      words: [
        VocabWord(
          id: 'w-4b-1',
          word: 'bus station',
          phoneticHint: 'The place in town where the buses leave from',
          imagePaths: ['assets/starter_images/u4_trip_vocab.jpg'],
        ),
        VocabWord(
          id: 'w-4b-2',
          word: 'packed lunch',
          phoneticHint: 'Lunch you prepare at home and put in a box to take out',
          imagePaths: ['assets/starter_images/u4_trip_vocab.jpg'],
        ),
        VocabWord(
          id: 'w-4b-3',
          word: 'provided',
          phoneticHint: 'Arranged for you or given to you',
          imagePaths: ['assets/starter_images/u4_trip_vocab.jpg'],
        ),
        VocabWord(
          id: 'w-4b-4',
          word: 'necessary',
          phoneticHint: 'Describes something that you have to do, or need to do',
          imagePaths: ['assets/starter_images/u4_trip_vocab.jpg'],
        ),
        VocabWord(
          id: 'w-4b-5',
          word: 'in advance',
          phoneticHint: 'When you do something before the time that you need to',
          imagePaths: ['assets/starter_images/u4_trip_vocab.jpg'],
        ),
        VocabWord(
          id: 'w-4b-6',
          word: 'contact details',
          phoneticHint: 'Telephone number, street address, email address etc.',
          imagePaths: ['assets/starter_images/u4_trip_vocab.jpg'],
        ),
        VocabWord(
          id: 'w-4b-7',
          word: 'alcohol',
          phoneticHint: 'Drinks such as beer and wine',
          imagePaths: ['assets/starter_images/u4_trip_vocab.jpg'],
        ),
        VocabWord(
          id: 'w-4b-8',
          word: 'represent',
          phoneticHint: 'Speak or act for the whole university',
          imagePaths: ['assets/starter_images/u4_trip_vocab.jpg'],
        ),
        VocabWord(
          id: 'w-4b-9',
          word: 'rude',
          phoneticHint: 'Not polite',
          imagePaths: ['assets/starter_images/u4_trip_vocab.jpg'],
        ),
        VocabWord(
          id: 'w-4b-10',
          word: 'cause trouble',
          phoneticHint: 'Make problems by being rude, or making someone angry',
          imagePaths: ['assets/starter_images/u4_trip_vocab.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-4b-museum-signs',
      name: '4B: Museum & Palace Signs',
      bookName: 'Unit 4B',
      description:
          'Unit 4B (PDF Pages 17–18, Activities 4–6): Signs and rules for the National Museum and Royal Palace.',
      coverImagePath: 'assets/starter_images/u4_museum_signs.jpg',
      accessCode: '4212',
      words: [
        VocabWord(
          id: 'w-4b-11',
          word: 'keep out',
          phoneticHint: 'You must stay out of this room',
          imagePaths: ['assets/starter_images/u4_museum_signs.jpg'],
        ),
        VocabWord(
          id: 'w-4b-12',
          word: 'one way',
          phoneticHint: 'You must move only in this direction',
          imagePaths: ['assets/starter_images/u4_museum_signs.jpg'],
        ),
        VocabWord(
          id: 'w-4b-13',
          word: 'silent',
          phoneticHint: 'You must put your phone on silent and be quiet',
          imagePaths: ['assets/starter_images/u4_museum_signs.jpg'],
        ),
        VocabWord(
          id: 'w-4b-14',
          word: 'leaflet',
          phoneticHint: 'You can take an information leaflet ("PLEASE TAKE ONE")',
          imagePaths: ['assets/starter_images/u4_museum_signs.jpg'],
        ),
        VocabWord(
          id: 'w-4b-15',
          word: 'donation',
          phoneticHint: 'You can make a donation to support the museum',
          imagePaths: ['assets/starter_images/u4_museum_signs.jpg'],
        ),
        VocabWord(
          id: 'w-4b-16',
          word: 'valuable',
          phoneticHint: 'Museum rules help protect the valuable objects',
          imagePaths: ['assets/starter_images/u4_museum_signs.jpg'],
        ),
        VocabWord(
          id: 'w-4b-17',
          word: 'protect',
          phoneticHint: 'Keep museum objects safe from damage',
          imagePaths: ['assets/starter_images/u4_museum_signs.jpg'],
        ),
        VocabWord(
          id: 'w-4b-18',
          word: 'camera',
          phoneticHint: 'You can take photos with a camera where permitted',
          imagePaths: ['assets/starter_images/u4_museum_signs.jpg'],
        ),
      ],
    ),
  ],
  games: const [
    // Unit 4A Games (5)
    UnitGameDefinition(
      id: 'game_4a_1',
      unitId: '4A',
      gameNumber: 1,
      title: 'Game 4A-1: Kosal\'s School Rules Sorter',
      pdfReference: 'Unit 4A • PDF Pages 13–15, Activities 1, 2 & 4',
      description:
          'Sort each school and Montessori classroom rule into CAN, MUST, MUSTN\'T / CAN\'T, or DON\'T HAVE TO!',
      icon: Icons.rule_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    UnitGameDefinition(
      id: 'game_4a_2',
      unitId: '4A',
      gameNumber: 2,
      title: 'Game 4A-2: Classroom Rules & Modals Quiz',
      pdfReference: 'Unit 4A • PDF Pages 14–15, Activity 4 & Look Box',
      description:
          'Practice can, can\'t, must, mustn\'t, and have to with classroom rule scenarios!',
      icon: Icons.mark_email_read_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    UnitGameDefinition(
      id: 'game_4a_3',
      unitId: '4A',
      gameNumber: 3,
      title: 'Game 4A-3: Grammar Extension (School & Club Rules)',
      pdfReference: 'Unit 4A • Grammar Extension',
      description:
          'Build fresh school and club rule sentences with must, mustn\'t, have to, don\'t have to, and can!',
      icon: Icons.construction_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    UnitGameDefinition(
      id: 'game_4a_4',
      unitId: '4A',
      gameNumber: 4,
      title: 'Game 4A-4: Vocabulary Extension (School Rules)',
      pdfReference: 'Unit 4A • Vocabulary Extension',
      description:
          'Unscramble 8 new school rule and behaviour vocabulary words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    UnitGameDefinition(
      id: 'game_4a_5',
      unitId: '4A',
      gameNumber: 5,
      title: 'Game 4A-5: Read-Along — Sarah\'s Montessori Email',
      pdfReference: 'Unit 4A • PDF Page 14, Activity 4A (Accuracy % + 10 pts)',
      description:
          'Read Sarah\'s email from England aloud with voice recognition to earn accuracy points!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // Unit 4B Games (5)
    UnitGameDefinition(
      id: 'game_4b_1',
      unitId: '4B',
      gameNumber: 1,
      title: 'Game 4B-1: History Trip & Museum Signs Sorter',
      pdfReference: 'Unit 4B • PDF Page 17, Activities 2 & 4',
      description:
          'Classify trip items and museum signs into Must Do, Can Do, Mustn\'t / Can\'t Do, or Don\'t Have To Do!',
      icon: Icons.directions_bus_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    UnitGameDefinition(
      id: 'game_4b_2',
      unitId: '4B',
      gameNumber: 2,
      title: 'Game 4B-2: Trip Vocab & Royal Palace Guard Rules',
      pdfReference: 'Unit 4B • PDF Pages 16 & 18, Activities 1B & 5',
      description:
          'Match trip vocabulary meanings and complete Channy\'s Royal Palace rules with must, mustn\'t/can\'t, can, or don\'t have to!',
      icon: Icons.temple_buddhist_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    UnitGameDefinition(
      id: 'game_4b_3',
      unitId: '4B',
      gameNumber: 3,
      title: 'Game 4B-3: Grammar Extension (Excursion Rules)',
      pdfReference: 'Unit 4B • Grammar Extension',
      description:
          'Build fresh excursion questions and public rule sentences!',
      icon: Icons.help_outline_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    UnitGameDefinition(
      id: 'game_4b_4',
      unitId: '4B',
      gameNumber: 4,
      title: 'Game 4B-4: Vocabulary Extension (Gallery & Trip)',
      pdfReference: 'Unit 4B • Vocabulary Extension',
      description:
          'Unscramble 8 new museum, gallery, and trip rule words!',
      icon: Icons.museum_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    UnitGameDefinition(
      id: 'game_4b_5',
      unitId: '4B',
      gameNumber: 5,
      title: 'Game 4B-5: Read-Along — History Trip & Museum Rules',
      pdfReference: 'Unit 4B • PDF Pages 16 & 18 (Accuracy % + 10 pts)',
      description:
          'Read the Phnom Penh History Trip message and National Museum Rules aloud for voice accuracy!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),
  ],
  gameSpecsById: {
    'game_4a_1': const SorterGameSpec(
      title: 'Kosal\'s School Rules Sorter',
      subtitle: 'Unit 4A • School & Montessori Rules',
      instructions:
          'Sort each rule into CAN, MUST, MUSTN\'T / CAN\'T, or DON\'T HAVE TO.',
      completionTitle: 'Rule Sorter Complete!',
      completionSubtitle:
          'You classified all 12 school and Montessori rules!',
      categories: [
        SorterCategory(
          id: 'can',
          label: 'CAN',
          colorHex: '#2563EB',
          iconName: 'can',
        ),
        SorterCategory(
          id: 'must',
          label: 'MUST',
          colorHex: '#059669',
          iconName: 'must',
        ),
        SorterCategory(
          id: 'mustnt',
          label: 'MUSTN\'T / CAN\'T',
          colorHex: '#DC2626',
          iconName: 'mustnt',
        ),
        SorterCategory(
          id: 'dont_have_to',
          label: 'DON\'T HAVE TO',
          colorHex: '#D97706',
          iconName: 'school',
        ),
      ],
      items: [
        SorterItem(
          text: 'Wear a crash helmet when riding a scooter to school',
          correctCategoryId: 'must',
          hint: 'Page 20 Example: You must wear your crash helmet if you ride a scooter to school.',
        ),
        SorterItem(
          text: 'Cheat in a test or exam',
          correctCategoryId: 'mustnt',
          hint: 'Cheating is strictly against school rules.',
        ),
        SorterItem(
          text: 'Chew gum in the classroom',
          correctCategoryId: 'mustnt',
          hint: 'Students mustn\'t / can\'t chew gum in class.',
        ),
        SorterItem(
          text: 'Use your mobile phone during class',
          correctCategoryId: 'mustnt',
          hint: 'At Kosal\'s school, you can\'t use a mobile phone in class.',
        ),
        SorterItem(
          text: 'Put your hand up before you speak',
          correctCategoryId: 'must',
          hint: 'You must put your hand up to ask or answer a question.',
        ),
        SorterItem(
          text: 'Wear a school uniform at Kosal\'s school',
          correctCategoryId: 'must',
          hint: 'Students have to / must wear a uniform at school.',
        ),
        SorterItem(
          text: 'Wear a cap inside the classroom',
          correctCategoryId: 'mustnt',
          hint: 'Page 20 Example: No, you can\'t / mustn\'t wear a cap in class at school.',
        ),
        SorterItem(
          text: 'Wear small, nice jewellery (for girls at Kosal\'s school)',
          correctCategoryId: 'can',
          hint: 'Kosal says: "Girls can wear some jewellery, but only if it\'s small and looks nice."',
        ),
        SorterItem(
          text: 'Choose what you want to do (Montessori School)',
          correctCategoryId: 'can',
          hint: 'Sarah says: "You can choose what you want to do in the classroom."',
        ),
        SorterItem(
          text: 'Take a rest if you like (Montessori School)',
          correctCategoryId: 'can',
          hint: 'Sarah says: "...you can take a rest if you like."',
        ),
        SorterItem(
          text: 'Sit in the same place all the time (Montessori)',
          correctCategoryId: 'dont_have_to',
          hint: 'Sarah says: "You don\'t have to sit in the same place all the time."',
        ),
        SorterItem(
          text: 'Tidy up your mess at the end',
          correctCategoryId: 'must',
          hint: 'Sarah says: "If you make a mess, ... you must clean it up by yourself."',
        ),
      ],
    ),
    'game_4a_2': const QuizDetectiveGameSpec(
      title: 'Classroom Rules & Modals Quiz',
      subtitle: 'Unit 4A • Can, Must & Have To Rules',
      instructions:
          'Choose the right modal verb (can / must / mustn\'t / have to) for each classroom rule.',
      referenceBannerText:
          'Classroom Modals: Choose your work (can), respect others (mustn\'t / can\'t), and clean up your mess (must / have to)!',
      completionTitle: 'Classroom Modals Complete!',
      completionSubtitle:
          'You mastered modal verbs for classroom and school rules!',
      items: [
        QuizDetectiveItem(
          clueText: 'Classroom Modals #1 (can / mustn\'t)',
          question:
              '1. In a free-choice class, students _______ choose what kind of work they want to do.',
          choices: ['can', 'mustn\'t', 'can\'t', 'have to'],
          correctIndex: 0,
          explanation: 'Use "can" to talk about permission or choice.',
        ),
        QuizDetectiveItem(
          clueText: 'Classroom Modals #2 (don\'t have to / must)',
          question:
              '2. During break time, you _______ keep studying if you want to rest.',
          choices: ['don\'t have to', 'mustn\'t', 'must', 'have to'],
          correctIndex: 0,
          explanation: 'Use "don\'t have to" when something is not required.',
        ),
        QuizDetectiveItem(
          clueText: 'Classroom Modals #3 (mustn\'t / can)',
          question:
              '3. When your classmates are reading quietly, you _______ disturb them.',
          choices: ['mustn\'t', 'can', 'have to', 'don\'t have to'],
          correctIndex: 0,
          explanation: 'Use "mustn\'t" for a strict rule against doing something.',
        ),
        QuizDetectiveItem(
          clueText: 'Classroom Modals #4 (mustn\'t / don\'t have to)',
          question:
              '4. You can talk together in group work, but you _______ shout in class.',
          choices: ['mustn\'t', 'can', 'have to', 'don\'t have to'],
          correctIndex: 0,
          explanation: '"mustn\'t" means it is very important that you do NOT shout.',
        ),
        QuizDetectiveItem(
          clueText: 'Classroom Modals #5 (can\'t / must)',
          question:
              '5. You _______ take another student\'s things without asking first.',
          choices: ['can\'t', 'can', 'have to', 'don\'t have to'],
          correctIndex: 0,
          explanation: 'Use "can\'t" or "mustn\'t" when something is not allowed.',
        ),
        QuizDetectiveItem(
          clueText: 'Classroom Modals #6 (don\'t have to / mustn\'t)',
          question:
              '6. In an open classroom, you _______ sit in the same seat every day.',
          choices: ['don\'t have to', 'must', 'have to', 'mustn\'t'],
          correctIndex: 0,
          explanation:
              '"don\'t have to" means there is no rule forcing you to sit in one seat.',
        ),
        QuizDetectiveItem(
          clueText: 'Classroom Modals #7 (have to / mustn\'t)',
          question:
              '7. When you finish using classroom materials, you _______ put them back.',
          choices: ['have to', 'mustn\'t', 'can\'t', 'don\'t have to'],
          correctIndex: 0,
          explanation:
              'Use "have to" or "must" to state a rule you are required to follow.',
        ),
        QuizDetectiveItem(
          clueText: 'Classroom Modals #8 (must / can\'t)',
          question:
              '8. If you make a mess on your desk, you _______ clean it up yourself.',
          choices: ['must', 'mustn\'t', 'can\'t', 'don\'t have to'],
          correctIndex: 0,
          explanation: '"must" expresses an important responsibility or rule.',
        ),
        QuizDetectiveItem(
          clueText: 'Look Box — Verbs to Give Rules (PDF Page 15)',
          question:
              '9. Which verb phrase means "it is not a rule; it\'s ok not to do it, if you don\'t want to"?',
          choices: ['must', 'mustn\'t', 'have to', 'don\'t have to'],
          correctIndex: 3,
          explanation:
              '"don\'t have to" means there is no rule requiring you to do it.',
        ),
        QuizDetectiveItem(
          clueText: 'Look Box — Verbs to Give Rules (PDF Page 15)',
          question:
              '10. Which pair means "it\'s very important that you do it" and "it\'s very important that you don\'t do it"?',
          choices: [
            'can / can\'t',
            'must / mustn\'t',
            'have to / don\'t have to',
            'can / mustn\'t',
          ],
          correctIndex: 1,
          explanation:
              'In the Look box: "must" = it\'s very important that you do it; "mustn\'t" = it\'s very important that you don\'t do it.',
        ),
      ],
    ),
    'game_4a_3': const SentenceBuilderGameSpec(
      title: 'Game 4A-3: Grammar Extension',
      subtitle: 'Unit 4A • Extension Practice',
      instructions:
          'Tap the word tiles in order or choose the correct rule modal in these brand-new school and club scenarios!',
      completionTitle: 'Rule Grammar Extension Complete!',
      completionSubtitle:
          'You mastered must, mustn\'t, have to, don\'t have to, and can!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a science lab safety rule using "must":',
          wordTiles: ['Students', 'must', 'wear', 'safety', 'glasses', 'in', 'the', 'lab.'],
          answerSentence: 'Students must wear safety glasses in the lab.',
          explanation: 'Use "must + base verb" for an important safety rule.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a library rule using "mustn\'t":',
          wordTiles: ['You', 'mustn\'t', 'write', 'inside', 'the', 'library', 'books.'],
          answerSentence: 'You mustn\'t write inside the library books.',
          explanation: 'Use "mustn\'t + base verb" for something strictly forbidden.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a weekend club sentence using "don\'t have to":',
          wordTiles: ['Members', 'don\'t', 'have', 'to', 'bring', 'their', 'own', 'rackets.'],
          answerSentence: 'Members don\'t have to bring their own rackets.',
          explanation: '"don\'t have to" means it is optional (not necessary).',
        ),
        SentenceBuilderItem(
          prompt: 'Build a question about a school computer room:',
          wordTiles: ['Can', 'we', 'print', 'our', 'science', 'projects', 'here?'],
          answerSentence: 'Can we print our science projects here?',
          explanation: 'Use "Can we + base verb...?" to ask if something is allowed.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a question about Saturday classes:',
          wordTiles: ['Do', 'you', 'have', 'to', 'attend', 'school', 'on', 'Saturdays?'],
          answerSentence: 'Do you have to attend school on Saturdays?',
          explanation: 'Use "Do you have to + base verb...?" to ask about an obligation.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate 3rd-person obligation question: "_______ her sports kit every Tuesday?"',
          choiceOptions: [
            'Do Nary have to bring',
            'Does Nary have to bring',
            'Does Nary has to bring',
            'Is Nary have to bring',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Does Nary have to bring her sports kit every Tuesday?',
          explanation: 'With singular subject "Nary", use "Does + subject + have to + base verb?".',
        ),
        SentenceBuilderItem(
          prompt: 'Contrast prohibition vs. no obligation: "Entrance to the school concert is free, so you _______ pay for a ticket."',
          choiceOptions: ['mustn\'t', 'can\'t', 'don\'t have to', 'have to'],
          correctChoiceIndex: 2,
          answerSentence: 'Entrance to the school concert is free, so you don\'t have to pay for a ticket.',
          explanation: '"don\'t have to" means there is no need to pay.',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the common modal error: "Cyclists _______ their bicycles inside the school gate."',
          choiceOptions: [
            'must to push',
            'must pushes',
            'must push',
            'must pushing',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Cyclists must push their bicycles inside the school gate.',
          explanation: 'After "must", always use the base verb without "to" or "-es".',
        ),
      ],
    ),
    'game_4a_4': const WordScrambleGameSpec(
      title: 'Game 4A-4: Vocabulary Extension',
      subtitle: 'Unit 4A • Extension Practice',
      instructions:
          'Unscramble 8 brand-new school rule and classroom behaviour words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle: 'You unscrambled all 8 extended school rule words!',
      items: [
        WordScrambleItem(
          targetWord: 'badge',
          clue: 'A small student ID card or emblem worn on your shirt at school.',
          meaning: 'Small identification pin or card worn on clothing',
          imageAsset: 'assets/starter_images/u4_school_rules.jpg',
          hint: '5 letters, starts with b.',
        ),
        WordScrambleItem(
          targetWord: 'corridor',
          clue: 'A long indoor hallway between classrooms where students mustn\'t run.',
          meaning: 'Hallway connecting rooms in a school',
          imageAsset: 'assets/starter_images/u4_school_rules.jpg',
          hint: '8 letters, starts with c.',
        ),
        WordScrambleItem(
          targetWord: 'detention',
          clue: 'A school punishment where a student must stay in class after lessons.',
          meaning: 'Staying after school as a penalty for breaking rules',
          imageAsset: 'assets/starter_images/u4_school_rules.jpg',
          hint: '9 letters, starts with d.',
        ),
        WordScrambleItem(
          targetWord: 'locker',
          clue: 'A small metal cupboard with a key where students keep books and bags.',
          meaning: 'Personal storage cupboard at school',
          imageAsset: 'assets/starter_images/u4_montessori.jpg',
          hint: '6 letters, starts with l.',
        ),
        WordScrambleItem(
          targetWord: 'principal',
          clue: 'The head teacher who is in charge of the whole school.',
          meaning: 'Head of a school',
          imageAsset: 'assets/starter_images/u4_school_rules.jpg',
          hint: '9 letters, starts with p.',
        ),
        WordScrambleItem(
          targetWord: 'punctual',
          clue: 'Arriving at school or class on time, never late.',
          meaning: 'On time',
          imageAsset: 'assets/starter_images/u4_montessori.jpg',
          hint: '8 letters, starts with p.',
        ),
        WordScrambleItem(
          targetWord: 'respectful',
          clue: 'Showing polite behaviour and care toward teachers and classmates.',
          meaning: 'Polite and considerate toward others',
          imageAsset: 'assets/starter_images/u4_montessori.jpg',
          hint: '10 letters, starts with r.',
        ),
        WordScrambleItem(
          targetWord: 'whisper',
          clue: 'Speak very softly in the library so you don\'t disturb others.',
          meaning: 'Speak very quietly using breath',
          imageAsset: 'assets/starter_images/u4_montessori.jpg',
          hint: '7 letters, starts with w.',
        ),
      ],
    ),
    'game_4b_1': const SorterGameSpec(
      title: 'History Trip & Museum Signs Sorter',
      subtitle: 'Unit 4B • Trip Rules & Public Signs',
      instructions:
          'Sort each trip instruction or museum sign into Must Do, Can Do, Mustn\'t / Can\'t Do, or Don\'t Have To Do.',
      completionTitle: 'Trip & Museum Sorter Complete!',
      completionSubtitle:
          'You are ready for Channy\'s history trip to Phnom Penh!',
      categories: [
        SorterCategory(
          id: 'must',
          label: 'Must Do',
          colorHex: '#059669',
          iconName: 'must',
        ),
        SorterCategory(
          id: 'can',
          label: 'Can Do',
          colorHex: '#2563EB',
          iconName: 'can',
        ),
        SorterCategory(
          id: 'mustnt',
          label: 'Mustn\'t / Can\'t Do',
          colorHex: '#DC2626',
          iconName: 'mustnt',
        ),
        SorterCategory(
          id: 'dont_have_to',
          label: 'Don\'t Have To Do',
          colorHex: '#D97706',
          iconName: 'bus',
        ),
      ],
      items: [
        SorterItem(
          text: 'Arrive at least 20 minutes early for the bus',
          correctCategoryId: 'must',
          hint: 'The bus leaves at 8:00 am and won\'t wait if you\'re late.',
        ),
        SorterItem(
          text: 'Book a guesthouse yourself',
          correctCategoryId: 'dont_have_to',
          hint: 'The teachers have already booked the guesthouse.',
        ),
        SorterItem(
          text: 'Bring a packed lunch',
          correctCategoryId: 'dont_have_to',
          hint: 'Lunch on the way is provided, so there is no need.',
        ),
        SorterItem(
          text: 'Buy museum tickets in advance',
          correctCategoryId: 'dont_have_to',
          hint: 'The museum tickets have already been arranged in advance.',
        ),
        SorterItem(
          text: 'Bring a notebook and pens',
          correctCategoryId: 'must',
          hint: '"Please make sure that you bring a notebook and pens."',
        ),
        SorterItem(
          text: 'Bring a camera or smartphone',
          correctCategoryId: 'can',
          hint: 'You can bring one if you like, or not take photos if you don\'t have one.',
        ),
        SorterItem(
          text: 'Drink alcohol in Phnom Penh',
          correctCategoryId: 'mustnt',
          hint: 'Rule: "please don\'t drink alcohol".',
        ),
        SorterItem(
          text: 'Stay out later than 11pm',
          correctCategoryId: 'mustnt',
          hint: 'Rule: "don\'t stay out later than 11pm".',
        ),
        SorterItem(
          text: 'Be rude or cause trouble',
          correctCategoryId: 'mustnt',
          hint: 'You represent the university, so never be rude or cause trouble.',
        ),
        SorterItem(
          text: 'Go into a room marked "KEEP OUT"',
          correctCategoryId: 'mustnt',
          hint: 'The KEEP OUT sign means you must stay out of this room.',
        ),
        SorterItem(
          text: 'Put your phone on silent and be quiet',
          correctCategoryId: 'must',
          hint: 'Museum and Royal Palace signs require quiet and silent phones.',
        ),
        SorterItem(
          text: 'Make a donation at the museum',
          correctCategoryId: 'can',
          hint: 'The DONATIONS sign shows you can make a donation if you want.',
        ),
      ],
    ),
    'game_4b_2': const QuizDetectiveGameSpec(
      title: 'Trip Vocab & Royal Palace Guard Rules',
      subtitle: 'Unit 4B • Meanings (p. 16) & Royal Palace (p. 18)',
      instructions:
          'Match the trip vocabulary meanings and choose the right rule verb for the Royal Palace.',
      referenceBannerText:
          'Royal Palace & Trip Rules: Check the meaning or choose must, mustn\'t / can\'t, or can.',
      completionTitle: 'Trip & Palace Detective Complete!',
      completionSubtitle:
          'Great work on Unit 4B vocabulary and Royal Palace rules!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1B — History Trip Vocabulary',
          question:
              '1. Which phrase means "the place in town where the buses leave from"?',
          choices: [
            'bus station',
            'packed lunch',
            'contact details',
            'in advance',
          ],
          correctIndex: 0,
          explanation: 'bus station = the place in town where the buses leave from.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1B — History Trip Vocabulary',
          question:
              '2. What does "packed lunch" mean?',
          choices: [
            'Drinks such as beer and wine',
            'Arranged for you or given to you',
            'Lunch you prepare at home and put in a box to take out',
            'Speak or act for the whole university',
          ],
          correctIndex: 2,
          explanation:
              'packed lunch = lunch you prepare at home and put in a box to take out.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1B — History Trip Vocabulary',
          question:
              '3. Which word means "arranged for you or given to you"?',
          choices: ['necessary', 'provided', 'rude', 'alcohol'],
          correctIndex: 1,
          explanation: 'provided = arranged for you or given to you.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1B — History Trip Vocabulary',
          question:
              '4. Which word means "describes something that you have to do, or need to do"?',
          choices: ['in advance', 'rude', 'necessary', 'represent'],
          correctIndex: 2,
          explanation:
              'necessary = describes something that you have to do, or need to do.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1B — History Trip Vocabulary',
          question:
              '5. What does "in advance" mean?',
          choices: [
            'When you do something before the time that you need to',
            'Telephone number, street address, email address etc.',
            'Make problems by being rude',
            'Not polite',
          ],
          correctIndex: 0,
          explanation:
              'in advance = when you do something before the time that you need to.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1B — History Trip Vocabulary',
          question:
              '6. Which phrase means "speak or act for the whole university"?',
          choices: [
            'cause trouble',
            'contact details',
            'represent the university',
            'bus station',
          ],
          correctIndex: 2,
          explanation:
              'represent the university = speak or act for the whole university.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 — Royal Palace Rules #1 & #7',
          question:
              '7. "You _______ eat or drink in the palace." / "You _______ bring dogs into the palace."',
          choices: ['must', 'can', 'mustn\'t / can\'t', 'don\'t have to'],
          correctIndex: 2,
          explanation:
              'Guard: Food, drinks, and dogs are not allowed inside the Royal Palace.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 — Royal Palace Rule #2',
          question: '8. "You _______ put your phone on silent."',
          choices: ['must', 'can', 'mustn\'t / can\'t', 'don\'t have to'],
          correctIndex: 0,
          explanation:
              'Guard: "Yes, all phones have to be on silent when you visit the palace."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 — Royal Palace Rule #3',
          question:
              '9. "You _______ take information leaflets at the Royal Palace."',
          choices: ['must', 'can\'t', 'can', 'have to'],
          correctIndex: 1,
          explanation:
              'Guard: "No, there aren\'t any free leaflets in the palace."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 — Royal Palace Rule #4',
          question:
              '10. "You _______ ask questions to the people who work there."',
          choices: ['can', 'must', 'mustn\'t / can\'t', 'don\'t have to'],
          correctIndex: 0,
          explanation:
              'Guard: "Yes, there are guides and they can answer any questions that you have."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 — Royal Palace Rules #5, #6 & #8',
          question:
              '11. "You _______ be quiet inside / show your ticket again / make a donation."',
          choices: ['must', 'can\'t', 'mustn\'t', 'don\'t have to'],
          correctIndex: 3,
          explanation:
              'Guard: You can talk normally, buy your ticket at the door without showing it again, and a donation isn\'t necessary.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 — Royal Palace Rule #9',
          question:
              '12. "You _______ post pictures of the inside on social media."',
          choices: ['must', 'mustn\'t / can\'t', 'can', 'don\'t have to'],
          correctIndex: 1,
          explanation:
              'Guard: "No, posting pictures of the inside on social media isn\'t allowed."',
        ),
      ],
    ),
    'game_4b_3': const SentenceBuilderGameSpec(
      title: 'Game 4B-3: Grammar Extension',
      subtitle: 'Unit 4B • Extension Practice',
      instructions:
          'Put the words in order or choose the accurate rule form for excursions, galleries, and nature parks!',
      completionTitle: 'Excursion Grammar Complete!',
      completionSubtitle:
          'You mastered excursion questions and public sign rules!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a gallery rule about camera flashes:',
          wordTiles: ['Visitors', 'mustn\'t', 'use', 'flash', 'photography', 'inside', 'the', 'gallery.'],
          answerSentence: 'Visitors mustn\'t use flash photography inside the gallery.',
          explanation: 'Bright camera flashes can damage old paintings, so visitors mustn\'t use them.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a question about booking camp tents:',
          wordTiles: ['Do', 'we', 'have', 'to', 'reserve', 'our', 'tents', 'before', 'Friday?'],
          answerSentence: 'Do we have to reserve our tents before Friday?',
          explanation: 'Use "Do we have to + base verb...?" to ask if advance booking is required.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a permission sentence about the botanical garden:',
          wordTiles: ['You', 'can', 'sketch', 'the', 'flowers', 'in', 'your', 'notebook.'],
          answerSentence: 'You can sketch the flowers in your notebook.',
          explanation: 'Use "can + base verb" to state what visitors are allowed to do.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a rule for luggage at the exhibition entrance:',
          wordTiles: ['Guests', 'have', 'to', 'leave', 'large', 'backpacks', 'at', 'the', 'counter.'],
          answerSentence: 'Guests have to leave large backpacks at the counter.',
          explanation: 'Use "have to + base verb" for a required visitor rule.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a question asking about audio guides:',
          wordTiles: ['Can', 'students', 'borrow', 'an', 'audio', 'guide', 'for', 'free?'],
          answerSentence: 'Can students borrow an audio guide for free?',
          explanation: 'Question order: Can + subject + base verb.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right modal for a sign reading "STAFF ONLY — DO NOT ENTER":',
          choiceOptions: [
            'Visitors don\'t have to enter this room.',
            'Visitors mustn\'t enter this room.',
            'Visitors can enter this room quietly.',
            'Visitors have to enter this room.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Visitors mustn\'t enter this room.',
          explanation: '"STAFF ONLY — DO NOT ENTER" means visitors are strictly prohibited ("mustn\'t").',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right modal for a sign reading "FREE MAP — TAKE ONE IF YOU WISH":',
          choiceOptions: [
            'You must take a map.',
            'You mustn\'t take a map.',
            'You can take a map, but you don\'t have to.',
            'You can\'t take a map.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'You can take a map, but you don\'t have to.',
          explanation: '"TAKE ONE IF YOU WISH" means it is allowed ("can") and optional ("don\'t have to").',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the grammatically correct sentence:',
          choiceOptions: [
            'Every passenger have to fasten their seatbelt on the coach.',
            'Every passenger has to fasten their seatbelt on the coach.',
            'Every passenger must to fasten their seatbelt on the coach.',
            'Every passenger can\'t to fasten their seatbelt on the coach.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Every passenger has to fasten their seatbelt on the coach.',
          explanation: 'Singular subject "Every passenger" takes "has to + base verb".',
        ),
      ],
    ),
    'game_4b_4': const WordScrambleGameSpec(
      title: 'Game 4B-4: Vocabulary Extension',
      subtitle: 'Unit 4B • Extension Practice',
      instructions:
          'Unscramble 8 brand-new gallery, museum, and excursion words!',
      completionTitle: 'Unit 4B Extension Complete!',
      completionSubtitle: 'You unscrambled all 8 extended gallery and trip words!',
      items: [
        WordScrambleItem(
          targetWord: 'brochure',
          clue: 'A small magazine or booklet with pictures and details about a place.',
          meaning: 'Illustrated information booklet',
          imageAsset: 'assets/starter_images/u4_museum_signs.jpg',
          hint: '8 letters, starts with b.',
        ),
        WordScrambleItem(
          targetWord: 'curator',
          clue: 'The museum expert who looks after the historical objects and exhibitions.',
          meaning: 'Keeper of a museum collection',
          imageAsset: 'assets/starter_images/u4_museum_signs.jpg',
          hint: '7 letters, starts with c.',
        ),
        WordScrambleItem(
          targetWord: 'exhibit',
          clue: 'An historical object or painting put on display for the public to see.',
          meaning: 'Object displayed in a museum or gallery',
          imageAsset: 'assets/starter_images/u4_museum_signs.jpg',
          hint: '7 letters, starts with e.',
        ),
        WordScrambleItem(
          targetWord: 'forbidden',
          clue: 'Not allowed at all by the rules (strictly prohibited).',
          meaning: 'Banned or not permitted by rules',
          imageAsset: 'assets/starter_images/u4_museum_signs.jpg',
          hint: '9 letters, starts with f.',
        ),
        WordScrambleItem(
          targetWord: 'gallery',
          clue: 'A room or building that displays paintings, sculptures, and art.',
          meaning: 'Room or building for displaying art',
          imageAsset: 'assets/starter_images/u4_museum_signs.jpg',
          hint: '7 letters, starts with g.',
        ),
        WordScrambleItem(
          targetWord: 'optional',
          clue: 'Left to your own choice; not required by any rule.',
          meaning: 'Not compulsory; up to you',
          imageAsset: 'assets/starter_images/u4_trip_vocab.jpg',
          hint: '8 letters, starts with o.',
        ),
        WordScrambleItem(
          targetWord: 'permit',
          clue: 'An official written pass that gives you permission to film or enter.',
          meaning: 'Official document giving permission',
          imageAsset: 'assets/starter_images/u4_trip_vocab.jpg',
          hint: '6 letters, starts with p.',
        ),
        WordScrambleItem(
          targetWord: 'security',
          clue: 'Guards and safety checks that protect a palace or museum from danger.',
          meaning: 'Protection and safety staff at a building',
          imageAsset: 'assets/starter_images/u4_museum_signs.jpg',
          hint: '8 letters, starts with s.',
        ),
      ],
    ),
  },
  readAlongPassages: [
    ReadAlongPassageModel(
      id: 'read_4a_sarah_1',
      unitId: '4A',
      title: 'Unit 4A Reading 1: Sarah\'s Montessori School (Part 1)',
      characterName: 'Sarah',
      passageText:
          'Hi Lynn! I have just started my new school in England. It is called the Montessori School, and it is amazing! '
          'The rules here are not like normal school. You can choose what you want to do in the classroom and you do not have to work with the other kids if you want to do something by yourself. '
          'You can take a rest if you like, but you must not disturb the other kids when they are working.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_4a_sarah_2',
      unitId: '4A',
      title: 'Unit 4A Reading 2: Sarah\'s Montessori School (Part 2)',
      characterName: 'Sarah',
      passageText:
          'All the kids have to be polite to each other and you can talk together in class, but you must not shout or get angry. '
          'You must not touch other kids without asking and you cannot take any of their things. '
          'You do not have to sit in the same place all the time. You have to put your things back again at the end, and if you make a mess, you must clean it up by yourself.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_4b_trip',
      unitId: '4B',
      title: 'Unit 4B Reading 1: History Trip to Phnom Penh (Page 16)',
      characterName: 'Channy\'s Group',
      passageText:
          'Welcome to this year\'s history class trip to the National Museum in Phnom Penh. '
          'The bus will leave from the bus station at eight o\'clock on Sunday morning, so you must be there at least twenty minutes early. '
          'Lunch on the way is provided, and we have already booked the guesthouse and museum tickets in advance. '
          'Please bring a notebook and pens, do not drink alcohol or stay out later than eleven p.m., and never be rude or cause trouble.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_4b_museum',
      unitId: '4B',
      title: 'Unit 4B Reading 2: National Museum Rules (Page 18)',
      characterName: 'Museum Guide',
      passageText:
          'When you visit our museum, we want everyone to have a good time and also to protect the valuable objects that you can see. '
          'You must show your ticket, move only in one way, put your phone on silent, and stay out of keep out rooms. '
          'You must not touch things, run, eat or drink, or bring dogs inside. '
          'However, you can take photos, ask questions, take an information leaflet, and make a donation.',
      maxPoints: 10,
    ),
  ],
  unitTests: [
    // ==========================================
    // UNIT 4 — TEST 1
    // ==========================================
    UnitTestModel(
      id: 'test_unit_4_1',
      unitId: '4',
      title: 'Unit 4 — Test 1',
      description:
          'Covers Unit 4A & 4B textbook pages (Pages 19–24): School & Montessori rules (must, mustn\'t, can, can\'t, have to, don\'t have to), asking about rules, Channy\'s Phnom Penh history trip, and National Museum & Royal Palace signs.',
      accessCode: '4011',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_4_1_1',
          prompt:
              '1. Complete Unit 4A Activity 2 Example: "You _______ wear your crash helmet if you ride a scooter to school."',
          options: ['must', 'mustn\'t', 'can\'t', 'don\'t have to'],
          correctAnswer: 'must',
          correctIndex: 0,
          explanation:
              'Unit 4A Page 20 Example: "You must wear your crash helmet if you ride a scooter to school."',
        ),
        TestQuestionItem(
          id: 'g_4_1_2',
          prompt:
              '2. Complete Unit 4A Activity 3B Example: "Can you wear a cap in class at school?" — "No, you _______ wear a cap in class."',
          options: ['have to', 'can', 'mustn\'t / can\'t', 'don\'t have to'],
          correctAnswer: 'mustn\'t / can\'t',
          correctIndex: 2,
          explanation:
              'Unit 4A Page 20 Activity 3B Example: "No, you can\'t / mustn\'t wear a cap in class at school."',
        ),
        TestQuestionItem(
          id: 'g_4_1_3',
          prompt:
              '3. In Unit 4A Activity 3A, which words do we use to ask if you must do something (if it is a rule)?',
          options: [
            'Can you ...?',
            'Do you have to ...?',
            'Are you liking ...?',
            'Did you ...?',
          ],
          correctAnswer: 'Do you have to ...?',
          correctIndex: 1,
          explanation:
              'Unit 4A Page 20 Activity 3A #3–4: "Do you have to wear a uniform?" asks if something is required.',
        ),
        TestQuestionItem(
          id: 'g_4_1_4',
          prompt:
              '4. At Sarah\'s Montessori School, you _______ sit in the same place all the time.',
          options: ['must', 'have to', 'can\'t', 'don\'t have to'],
          correctAnswer: 'don\'t have to',
          correctIndex: 3,
          explanation:
              'Sarah\'s email (Page 20): "You don\'t have to sit in the same place all the time."',
        ),
        TestQuestionItem(
          id: 'g_4_1_5',
          prompt:
              '5. In Sarah\'s email, if you make a mess in the classroom, you _______ clean it up by yourself.',
          options: ['must', 'mustn\'t', 'can\'t', 'don\'t have to'],
          correctAnswer: 'must',
          correctIndex: 0,
          explanation:
              'Sarah\'s email: "If you make a mess, the teacher doesn\'t get angry but you must clean it up by yourself."',
        ),
        TestQuestionItem(
          id: 'g_4_1_6',
          prompt:
              '6. On Channy\'s history trip (Unit 4B), lunch on the way is provided, so students _______ bring a packed lunch.',
          options: ['must', 'have to', 'don\'t have to', 'mustn\'t'],
          correctAnswer: 'don\'t have to',
          correctIndex: 2,
          explanation:
              'Unit 4B Page 22: "...so there is no need to bring a packed lunch."',
        ),
        TestQuestionItem(
          id: 'g_4_1_7',
          prompt:
              '7. On the Phnom Penh trip, students _______ drink alcohol or stay out later than 11pm.',
          options: ['can', 'have to', 'don\'t have to', 'mustn\'t'],
          correctAnswer: 'mustn\'t',
          correctIndex: 3,
          explanation:
              'Unit 4B Page 22: "However, please don\'t drink alcohol or stay out later than 11pm."',
        ),
        TestQuestionItem(
          id: 'g_4_1_8',
          prompt:
              '8. Rearrange Unit 4B Activity 3 #2: guesthouse? / have / a / book / Do / to / we',
          options: [
            'Do we have to book a guesthouse?',
            'We do have to book a guesthouse?',
            'Do have we to book a guesthouse?',
            'Have we do to book a guesthouse?',
          ],
          correctAnswer: 'Do we have to book a guesthouse?',
          correctIndex: 0,
          explanation:
              'Unit 4B Page 23 Activity 3 #2: "Do we have to book a guesthouse?"',
        ),
        TestQuestionItem(
          id: 'g_4_1_9',
          prompt:
              '9. National Museum sign (Activity 4B Example): You _______ touch things in the museum.',
          options: ['must', 'can', 'mustn\'t', 'don\'t have to'],
          correctAnswer: 'mustn\'t',
          correctIndex: 2,
          explanation:
              'Unit 4B Page 24 Activity 4B Example: "You mustn\'t touch things in the museum."',
        ),
        TestQuestionItem(
          id: 'g_4_1_10',
          prompt:
              '10. Royal Palace rule (Activity 5 #2): You _______ put your phone on silent.',
          options: ['must', 'can\'t', 'mustn\'t', 'don\'t have to'],
          correctAnswer: 'must',
          correctIndex: 0,
          explanation:
              'Unit 4B Page 24 Activity 5 #2: "You must put your phone on silent."',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_4_1_1',
          prompt:
              '1. What should you do before asking or answering a question in class (Unit 4A Activity 1)?',
          options: [
            'chew gum',
            'put your hand up',
            'cheat',
            'shout',
          ],
          correctAnswer: 'put your hand up',
          correctIndex: 1,
          explanation: 'Unit 4A Activity 1 #5: "put your hand up".',
        ),
        TestQuestionItem(
          id: 'v_4_1_2',
          prompt:
              '2. Which verb in Unit 4A Activity 1 means copying a classmate\'s answers dishonestly during a test?',
          options: ['tidy up', 'choose', 'cheat', 'disturb'],
          correctAnswer: 'cheat',
          correctIndex: 2,
          explanation: 'Students mustn\'t cheat in tests.',
        ),
        TestQuestionItem(
          id: 'v_4_1_3',
          prompt:
              '3. Which word from Sarah\'s email means "bother or interrupt someone who is working"?',
          options: ['polite', 'disturb', 'choose', 'rest'],
          correctAnswer: 'disturb',
          correctIndex: 1,
          explanation: '"...you mustn\'t disturb the other kids when they\'re working."',
        ),
        TestQuestionItem(
          id: 'v_4_1_4',
          prompt:
              '4. In Unit 4A Activity 5, what do students at BOTH Sarah\'s school and our school have to do?',
          options: [
            'disturb other students',
            'tidy up their mess',
            'chew gum in class',
            'shout at each other',
          ],
          correctAnswer: 'tidy up their mess',
          correctIndex: 1,
          explanation:
              'Activity 5 speech bubble: "At Sarah\'s school and at our school you have to tidy up your mess."',
        ),
        TestQuestionItem(
          id: 'v_4_1_5',
          prompt:
              '5. Which classroom habit in Unit 4A Activity 1 involves bubble gum in your mouth?',
          options: ['chew gum', 'put your hand up', 'wear a cap', 'take a rest'],
          correctAnswer: 'chew gum',
          correctIndex: 0,
          explanation: 'Activity 1 #6: "chew gum".',
        ),
        TestQuestionItem(
          id: 'v_4_1_6',
          prompt: '6. In Unit 4B Activity 1B, what does "provided" mean?',
          options: [
            'Not polite',
            'Arranged for you or given to you',
            'Drinks such as beer and wine',
            'Make someone angry',
          ],
          correctAnswer: 'Arranged for you or given to you',
          correctIndex: 1,
          explanation: 'Unit 4B Page 22 Activity 1B: provided = arranged for you or given to you.',
        ),
        TestQuestionItem(
          id: 'v_4_1_7',
          prompt: '7. In Unit 4B Activity 1B, what are "contact details"?',
          options: [
            'Museum tickets bought early',
            'Telephone number, street address, email address etc.',
            'Photos posted on social media',
            'Donations for a museum',
          ],
          correctAnswer: 'Telephone number, street address, email address etc.',
          correctIndex: 1,
          explanation: 'Unit 4B Page 22 Activity 1B: contact details = telephone number, address, email.',
        ),
        TestQuestionItem(
          id: 'v_4_1_8',
          prompt: '8. What does "cause trouble" mean in Channy\'s history trip text?',
          options: [
            'Speak or act for the whole university',
            'Do something before the time you need to',
            'Make problems by being rude, or making someone angry',
            'Move only in one direction',
          ],
          correctAnswer: 'Make problems by being rude, or making someone angry',
          correctIndex: 2,
          explanation: 'Unit 4B Page 22 Activity 1B: cause trouble = make problems by being rude.',
        ),
        TestQuestionItem(
          id: 'v_4_1_9',
          prompt: '9. What does the "ONE WAY →" sign at the museum tell visitors to do?',
          options: [
            'Sit down here',
            'Move only in this direction',
            'Ask questions here',
            'Put your phone on silent',
          ],
          correctAnswer: 'Move only in this direction',
          correctIndex: 1,
          explanation: 'Unit 4B Activity 4: ONE WAY = move only in this direction.',
        ),
        TestQuestionItem(
          id: 'v_4_1_10',
          prompt:
              '10. In Unit 4B Activity 6 ("Museum Rules"), why do museums ask everyone to follow the rules?',
          options: [
            'To protect the valuable objects',
            'To sell packed lunches',
            'To book a guesthouse',
            'To arrive late for the bus',
          ],
          correctAnswer: 'To protect the valuable objects',
          correctIndex: 0,
          explanation:
              'Unit 4B Page 24 Activity 6: "...to protect the valuable objects that you can see."',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_4_1_1',
          word: 'uniform',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u4_school_rules.jpg'],
        ),
        VocabWord(
          id: 'p_4_1_2',
          word: 'jewellery',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u4_school_rules.jpg'],
        ),
        VocabWord(
          id: 'p_4_1_3',
          word: 'classroom',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/unit4a_cover.jpg'],
        ),
        VocabWord(
          id: 'p_4_1_4',
          word: 'museum',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u4_museum_signs.jpg'],
        ),
        VocabWord(
          id: 'p_4_1_5',
          word: 'donation',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u4_museum_signs.jpg'],
        ),
      ],
    ),

    // ==========================================
    // UNIT 4 — TEST 2
    // ==========================================
    UnitTestModel(
      id: 'test_unit_4_2',
      unitId: '4',
      title: 'Unit 4 — Test 2',
      description:
          'Extension test for Unit 4: Contrasting mustn\'t vs don\'t/doesn\'t have to, 3rd-person obligation (has to / Does ... have to), rule modals in fresh scenarios, and Unit 4 vocabulary in new contexts.',
      accessCode: '4021',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_4_2_1',
          prompt: '1. Tomorrow is a public holiday, so students _______ go to school, but they _______ forget to finish their science project.',
          options: [
            'mustn\'t / don\'t have to',
            'don\'t have to / mustn\'t',
            'can\'t / have to',
            'have to / must',
          ],
          correctAnswer: 'don\'t have to / mustn\'t',
          correctIndex: 1,
          explanation:
              '"don\'t have to" means no obligation (school is closed); "mustn\'t" means it is important NOT to forget.',
        ),
        TestQuestionItem(
          id: 'g_4_2_2',
          prompt: '2. Choose the sentence that is 100% grammatically CORRECT:',
          options: [
            'Sophal have to wear a helmet on his motorbike.',
            'Sophal has to wears a helmet on his motorbike.',
            'Sophal has to wear a helmet on his motorbike.',
            'Sophal must to wear a helmet on his motorbike.',
          ],
          correctAnswer: 'Sophal has to wear a helmet on his motorbike.',
          correctIndex: 2,
          explanation:
              'Third-person singular "Sophal" takes "has to + base verb" ("has to wear").',
        ),
        TestQuestionItem(
          id: 'g_4_2_3',
          prompt: '3. "_______ your sister _______ wear a uniform at her new college?" — "No, she _______."',
          options: [
            'Does / have to / doesn\'t',
            'Do / have to / don\'t',
            'Does / has to / doesn\'t',
            'Must / to / mustn\'t',
          ],
          correctAnswer: 'Does / have to / doesn\'t',
          correctIndex: 0,
          explanation:
              'Singular subject "your sister" uses "Does ... have to...?" and short answer "No, she doesn\'t."',
        ),
        TestQuestionItem(
          id: 'g_4_2_4',
          prompt: '4. You _______ touch that red button on the machine! It\'s an emergency alarm.',
          options: [
            'don\'t have to',
            'doesn\'t have to',
            'must',
            'mustn\'t',
          ],
          correctAnswer: 'mustn\'t',
          correctIndex: 3,
          explanation:
              'Use "mustn\'t" when an action is dangerous or strictly prohibited.',
        ),
        TestQuestionItem(
          id: 'g_4_2_5',
          prompt: '5. At the art workshop, brushes and paint are provided, so you _______ buy any, though you _______ bring your own apron if you want.',
          options: [
            'mustn\'t / have to',
            'don\'t have to / can',
            'have to / can\'t',
            'can\'t / must',
          ],
          correctAnswer: 'don\'t have to / can',
          correctIndex: 1,
          explanation:
              '"don\'t have to" = not necessary; "can" = allowed if you want.',
        ),
        TestQuestionItem(
          id: 'g_4_2_6',
          prompt: '6. Which question correctly asks for permission to sit by the window on the excursion coach?',
          options: [
            'Do we have to sit by the window?',
            'Can we sit by the window?',
            'Can we sitting by the window?',
            'Must we to sit by the window?',
          ],
          correctAnswer: 'Can we sit by the window?',
          correctIndex: 1,
          explanation:
              'Use "Can we + base verb?" to ask if something is allowed.',
        ),
        TestQuestionItem(
          id: 'g_4_2_7',
          prompt: '7. A sign outside the swimming pool says: "SHOWER BEFORE ENTERING THE WATER." What does this mean?',
          options: [
            'Swimmers don\'t have to take a shower first.',
            'Swimmers mustn\'t take a shower first.',
            'Swimmers must take a shower before entering the pool.',
            'Swimmers can\'t use the shower.',
          ],
          correctAnswer: 'Swimmers must take a shower before entering the pool.',
          correctIndex: 2,
          explanation:
              'An imperative rule sign ("SHOWER BEFORE ENTERING") expresses an obligation ("must").',
        ),
        TestQuestionItem(
          id: 'g_4_2_8',
          prompt: '8. Spot and fix the mistake: "Students don\'t must use a dictionary during the final spelling test."',
          options: [
            'Change "don\'t must" to "mustn\'t"',
            'Change "don\'t must" to "don\'t have to"',
            'Change "use" to "using"',
            'Change "don\'t must" to "not must"',
          ],
          correctAnswer: 'Change "don\'t must" to "mustn\'t"',
          correctIndex: 0,
          explanation:
              'The negative of "must" is "must not / mustn\'t" (never "don\'t must").',
        ),
        TestQuestionItem(
          id: 'g_4_2_9',
          prompt: '9. Dara lives right next to the school gate, so he _______ take the school bus every morning.',
          options: [
            'mustn\'t',
            'don\'t have to',
            'doesn\'t have to',
            'can\'t to',
          ],
          correctAnswer: 'doesn\'t have to',
          correctIndex: 2,
          explanation:
              'Third-person singular "he" uses "doesn\'t have to" to show there is no need.',
        ),
        TestQuestionItem(
          id: 'g_4_2_10',
          prompt: '10. Visitors _______ take photos in the garden, but they _______ use a tripod inside the narrow temple halls.',
          options: [
            'can / can\'t',
            'mustn\'t / can',
            'can\'t / have to',
            'don\'t have to / must',
          ],
          correctAnswer: 'can / can\'t',
          correctIndex: 0,
          explanation:
              '"can" shows what is permitted outdoors; "can\'t" shows what is not permitted indoors.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_4_2_1',
          prompt: '1. Because the train to Sihanoukville is very popular on holidays, you should buy your tickets a week _______.',
          options: ['keep out', 'in advance', 'one way', 'tidy up'],
          correctAnswer: 'in advance',
          correctIndex: 1,
          explanation:
              '"in advance" (Unit 4B) means beforehand, ahead of the time you travel.',
        ),
        TestQuestionItem(
          id: 'v_4_2_2',
          prompt: '2. When our Debate Club travels to another province, we wear our school badges because we _______ our high school.',
          options: ['disturb', 'cheat', 'represent', 'chew'],
          correctAnswer: 'represent',
          correctIndex: 2,
          explanation:
              '"represent" (Unit 4B) means to act or speak on behalf of your school or university.',
        ),
        TestQuestionItem(
          id: 'v_4_2_3',
          prompt: '3. The gold crown inside the glass case is extremely _______, so security guards watch it day and night.',
          options: ['valuable', 'rude', 'silent', 'polite'],
          correctAnswer: 'valuable',
          correctIndex: 0,
          explanation:
              '"valuable" (Unit 4B) describes an object that is worth a lot of money or historical importance.',
        ),
        TestQuestionItem(
          id: 'v_4_2_4',
          prompt: '4. At the entrance desk, each visitor picked up a printed _______ showing a map of the exhibition rooms.',
          options: ['crash helmet', 'alcohol', 'packed lunch', 'leaflet'],
          correctAnswer: 'leaflet',
          correctIndex: 3,
          explanation:
              'A "leaflet" (Unit 4B) is a folded printed sheet giving free information to visitors.',
        ),
        TestQuestionItem(
          id: 'v_4_2_5',
          prompt: '5. Before the concert started, the announcer asked the audience to switch their mobile phones to _______.',
          options: ['rude', 'silent', 'necessary', 'provided'],
          correctAnswer: 'silent',
          correctIndex: 1,
          explanation:
              'Putting a phone on "silent" (Unit 4B) stops it from ringing and disturbing others.',
        ),
        TestQuestionItem(
          id: 'v_4_2_6',
          prompt: '6. Pushing to the front of a queue without waiting your turn is considered very _______.',
          options: ['polite', 'valuable', 'rude', 'necessary'],
          correctAnswer: 'rude',
          correctIndex: 2,
          explanation:
              '"rude" (Unit 4B) means impolite or showing bad manners.',
        ),
        TestQuestionItem(
          id: 'v_4_2_7',
          prompt: '7. My mother prepared sandwiches, boiled eggs, and fruit in a box so I could take a _______ on the nature walk.',
          options: ['packed lunch', 'bus station', 'donation', 'crash helmet'],
          correctAnswer: 'packed lunch',
          correctIndex: 0,
          explanation:
              'A "packed lunch" (Unit 4B) is a meal made at home and carried in a container.',
        ),
        TestQuestionItem(
          id: 'v_4_2_8',
          prompt: '8. A tall metal fence around the electrical building had a bright red sign saying "DANGER — _______".',
          options: ['PLEASE TAKE ONE', 'ONE WAY', 'DONATIONS', 'KEEP OUT'],
          correctAnswer: 'KEEP OUT',
          correctIndex: 3,
          explanation:
              '"KEEP OUT" (Unit 4B) warns people that they must not enter a dangerous or private area.',
        ),
        TestQuestionItem(
          id: 'v_4_2_9',
          prompt: '9. Instead of staying at a big five-star hotel, the backpackers rented rooms at a friendly family _______.',
          options: ['uniform', 'guesthouse', 'leaflet', 'camera'],
          correctAnswer: 'guesthouse',
          correctIndex: 1,
          explanation:
              'A "guesthouse" (Unit 4B) is a small, affordable lodging place for travellers.',
        ),
        TestQuestionItem(
          id: 'v_4_2_10',
          prompt: '10. At the science museum, students had a _______ of three workshops: robotics, astronomy, or plant biology.',
          options: ['mess', 'cap', 'choice', 'cheat'],
          correctAnswer: 'choice',
          correctIndex: 2,
          explanation:
              'A "choice" (Unit 4A) is the right or opportunity to select between different options.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_4_2_1',
          word: 'student',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u4_montessori.jpg'],
        ),
        VocabWord(
          id: 'p_4_2_2',
          word: 'teacher',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u4_montessori.jpg'],
        ),
        VocabWord(
          id: 'p_4_2_3',
          word: 'leaflet',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u4_museum_signs.jpg'],
        ),
        VocabWord(
          id: 'p_4_2_4',
          word: 'exhibition',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u4_museum_signs.jpg'],
        ),
        VocabWord(
          id: 'p_4_2_5',
          word: 'guesthouse',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/unit4b_cover.jpg'],
        ),
      ],
    ),
  ],
);
