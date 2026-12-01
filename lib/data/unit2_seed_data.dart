import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import '../screens/unit_games_screens.dart';

/// Complete seed bundle for Unit 2A (PDF Pages 1–3, Book Pages 7–9)
/// and Unit 2B (PDF Pages 4–6, Book Pages 10–12): "CATCHING UP".
final UnitSeedBundle kUnit2SeedBundle = UnitSeedBundle(
  units: [
    BookUnitConfig(
      unitId: '2A',
      title: 'Unit 2A — Catching Up',
      subtitle:
          'Lesson A (PDF Pages 1–3, Book Pages 7–9): Common verbs, Vicki\'s family holiday in the UK & London, regular vs. irregular past simple verbs, /t/ /d/ /id/ pronunciation, and Richard & Vicki\'s day in London.',
      pdfPageRange: 'PDF Pages 1–3',
      coverImagePath: 'assets/starter_images/unit2a_cover.jpg',
      aims: [
        'Identify which past simple verbs are regular (-d, -ed, -ied) and which are irregular.',
        'Pronounce and sort regular past simple verbs by ending sound: /t/, /d/, and /id/.',
        'Use positive past simple sentences to talk about past holidays and daily events.',
      ],
    ),
    BookUnitConfig(
      unitId: '2B',
      title: 'Unit 2B — Catching Up',
      subtitle:
          'Lesson B (PDF Pages 4–6, Book Pages 10–12): Weekend activities, Channy & Kosal\'s school holiday (C/K/B), negative past simple (did not / didn\'t, wasn\'t), Our Weekend Trip to Kep, and past simple questions with did.',
      pdfPageRange: 'PDF Pages 4–6',
      coverImagePath: 'assets/starter_images/unit2b_cover.jpg',
      aims: [
        'Use negative past simple tense (did not / didn\'t + base verb, and wasn\'t / weren\'t) accurately.',
        'Ask and answer past simple questions using did + base verb (except verb to be).',
        'Describe past holidays and weekend trips using regular and irregular past simple verbs.',
      ],
    ),
  ],
  categories: [
    // =========================================================================
    // UNIT 2A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-2a-common-verbs',
      name: '2A: Common & Past Simple Verbs',
      bookName: 'Unit 2A',
      description:
          'Unit 2A (Pages 7–8, Activities 1 & 3B): Box 1 everyday verbs and their Past Simple forms.',
      coverImagePath: 'assets/starter_images/u2_verbs.jpg',
      accessCode: '2111',
      words: [
        VocabWord(
          id: 'w-2a-1',
          word: 'talk',
          phoneticHint: 'talk → talked (/t/, regular)',
          imagePaths: ['assets/starter_images/u2_verbs.jpg'],
        ),
        VocabWord(
          id: 'w-2a-2',
          word: 'go',
          phoneticHint: 'go → went (irregular)',
          imagePaths: ['assets/starter_images/u2_verbs.jpg'],
        ),
        VocabWord(
          id: 'w-2a-3',
          word: 'play',
          phoneticHint: 'play → played (/d/, regular)',
          imagePaths: ['assets/starter_images/u2_verbs.jpg'],
        ),
        VocabWord(
          id: 'w-2a-4',
          word: 'stay',
          phoneticHint: 'stay → stayed (/d/, regular)',
          imagePaths: ['assets/starter_images/u2_verbs.jpg'],
        ),
        VocabWord(
          id: 'w-2a-5',
          word: 'clean',
          phoneticHint: 'clean → cleaned (/d/, regular)',
          imagePaths: ['assets/starter_images/u2_verbs.jpg'],
        ),
        VocabWord(
          id: 'w-2a-6',
          word: 'read',
          phoneticHint: 'read → read (/red/, irregular)',
          imagePaths: ['assets/starter_images/u2_verbs.jpg'],
        ),
        VocabWord(
          id: 'w-2a-7',
          word: 'visit',
          phoneticHint: 'visit → visited (/id/, regular)',
          imagePaths: ['assets/starter_images/u2_verbs.jpg'],
        ),
        VocabWord(
          id: 'w-2a-8',
          word: 'swim',
          phoneticHint: 'swim → swam (irregular)',
          imagePaths: ['assets/starter_images/u2_verbs.jpg'],
        ),
        VocabWord(
          id: 'w-2a-9',
          word: 'see',
          phoneticHint: 'see → saw (irregular)',
          imagePaths: ['assets/starter_images/u2_verbs.jpg'],
        ),
        VocabWord(
          id: 'w-2a-10',
          word: 'have',
          phoneticHint: 'have → had (irregular)',
          imagePaths: ['assets/starter_images/u2_verbs.jpg'],
        ),
        VocabWord(
          id: 'w-2a-11',
          word: 'eat',
          phoneticHint: 'eat → ate (irregular)',
          imagePaths: ['assets/starter_images/u2_verbs.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-2a-holiday-london',
      name: '2A: UK Holiday & London',
      bookName: 'Unit 2A',
      description:
          'Unit 2A (Pages 8–9, Activities 3A & 6): Holiday places, family, and London outing words.',
      coverImagePath: 'assets/starter_images/u2_holiday.jpg',
      accessCode: '2112',
      words: [
        VocabWord(
          id: 'w-2a-12',
          word: 'countryside',
          phoneticHint: 'Area outside cities (grandparents\' house)',
          imagePaths: ['assets/starter_images/u2_holiday.jpg'],
        ),
        VocabWord(
          id: 'w-2a-13',
          word: 'beach',
          phoneticHint: 'Sandy shore by the sea',
          imagePaths: ['assets/starter_images/u2_holiday.jpg'],
        ),
        VocabWord(
          id: 'w-2a-14',
          word: 'parents-in-law',
          phoneticHint: 'Richard\'s parents (Vicki\'s in-laws)',
          imagePaths: ['assets/starter_images/u2_holiday.jpg'],
        ),
        VocabWord(
          id: 'w-2a-15',
          word: 'seafood',
          phoneticHint: 'Food from the sea (fish, crab, squid)',
          imagePaths: ['assets/starter_images/u2_holiday.jpg'],
        ),
        VocabWord(
          id: 'w-2a-16',
          word: 'grandparents',
          phoneticHint: 'Tim and Lynn\'s grandmother and grandfather',
          imagePaths: ['assets/starter_images/u2_holiday.jpg'],
        ),
        VocabWord(
          id: 'w-2a-17',
          word: 'bicycles',
          phoneticHint: 'rode bicycles near the beach',
          imagePaths: ['assets/starter_images/u2_holiday.jpg'],
        ),
        VocabWord(
          id: 'w-2a-18',
          word: 'museum',
          phoneticHint: 'London Children\'s Museum (11:00 am)',
          imagePaths: ['assets/starter_images/u2_holiday.jpg'],
        ),
        VocabWord(
          id: 'w-2a-19',
          word: 'show',
          phoneticHint: 'Saw a show together at 3:00 pm',
          imagePaths: ['assets/starter_images/u2_holiday.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 2B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-2b-weekend-activities',
      name: '2B: Weekend & Holiday Activities',
      bookName: 'Unit 2B',
      description:
          'Unit 2B (Page 10, Activities 1 & 2): Weekend checklist and Channy & Kosal\'s holiday words.',
      coverImagePath: 'assets/starter_images/u2_weekend.jpg',
      accessCode: '2211',
      words: [
        VocabWord(
          id: 'w-2b-1',
          word: 'football',
          phoneticHint: 'played football last weekend',
          imagePaths: ['assets/starter_images/u2_weekend.jpg'],
        ),
        VocabWord(
          id: 'w-2b-2',
          word: 'bedroom',
          phoneticHint: 'cleaned my bedroom',
          imagePaths: ['assets/starter_images/u2_weekend.jpg'],
        ),
        VocabWord(
          id: 'w-2b-3',
          word: 'homework',
          phoneticHint: 'did homework',
          imagePaths: ['assets/starter_images/u2_weekend.jpg'],
        ),
        VocabWord(
          id: 'w-2b-4',
          word: 'market',
          phoneticHint: 'went to the market',
          imagePaths: ['assets/starter_images/u2_weekend.jpg'],
        ),
        VocabWord(
          id: 'w-2b-5',
          word: 'dessert',
          phoneticHint: 'Channy learnt how to cook some dessert',
          imagePaths: ['assets/starter_images/u2_weekend.jpg'],
        ),
        VocabWord(
          id: 'w-2b-6',
          word: 'relatives',
          phoneticHint: 'visited and met some relatives',
          imagePaths: ['assets/starter_images/u2_weekend.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-2b-kep-trip',
      name: '2B: Weekend Trip to Kep',
      bookName: 'Unit 2B',
      description:
          'Unit 2B (Page 11, Activity 3): Our Weekend Trip to Kep reading and seaside vocabulary.',
      coverImagePath: 'assets/starter_images/u2_kep.jpg',
      accessCode: '2212',
      words: [
        VocabWord(
          id: 'w-2b-7',
          word: 'sunrise',
          phoneticHint: 'got up early to see the sunrise',
          imagePaths: ['assets/starter_images/u2_kep.jpg'],
        ),
        VocabWord(
          id: 'w-2b-8',
          word: 'hotel',
          phoneticHint: 'stayed at a nice quiet hotel near the beach',
          imagePaths: ['assets/starter_images/u2_kep.jpg'],
        ),
        VocabWord(
          id: 'w-2b-9',
          word: 'crab market',
          phoneticHint: 'went to the crab market in Kep',
          imagePaths: ['assets/starter_images/u2_kep.jpg'],
        ),
        VocabWord(
          id: 'w-2b-10',
          word: 'breakfast',
          phoneticHint: 'slept until breakfast time',
          imagePaths: ['assets/starter_images/u2_kep.jpg'],
        ),
        VocabWord(
          id: 'w-2b-11',
          word: 'delicious',
          phoneticHint: 'ate delicious food',
          imagePaths: ['assets/starter_images/u2_kep.jpg'],
        ),
        VocabWord(
          id: 'w-2b-12',
          word: 'wonderful',
          phoneticHint: 'The weather was wonderful',
          imagePaths: ['assets/starter_images/u2_kep.jpg'],
        ),
      ],
    ),
  ],
  games: const [
    // =========================================================================
    // UNIT 2A GAMES (5)
    // =========================================================================
    UnitGameDefinition(
      id: 'game_2a_1',
      unitId: '2A',
      gameNumber: 1,
      title: 'Game 2A-1: -ed Ending Sound Sorter (/t/, /d/, /id/)',
      pdfReference: 'Unit 2A • PDF Page 3, Activity 5A, 5B & Look Box',
      description:
          'Listen and sort the 12 regular Past Simple verbs (talked, looked, played, stayed, visited, wanted, cleaned, hated, liked, asked, cried, tried) into /t/, /d/, or /id/!',
      icon: Icons.graphic_eq_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    UnitGameDefinition(
      id: 'game_2a_2',
      unitId: '2A',
      gameNumber: 2,
      title: 'Game 2A-2: Vicki\'s UK Holiday & London Timeline Detective',
      pdfReference: 'Unit 2A • PDF Pages 1–3, Activities 2A, 3A & 6A',
      description:
          'Solve 10 reading and timeline clues about Vicki\'s UK holiday, Present vs. Past Simple tables, and Richard & Vicki\'s day in London (b 7:30 → c → f 11:00am → a 3:00 → d → e 11:00pm)!',
      icon: Icons.schedule_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    UnitGameDefinition(
      id: 'game_2a_3',
      unitId: '2A',
      gameNumber: 3,
      title: 'Game 2A-3: Grammar Extension (Past Simple Builder)',
      pdfReference: 'Unit 2A • Grammar Extension',
      description:
          'Build fresh Past Simple sentences with regular/irregular verbs and time expressions!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    UnitGameDefinition(
      id: 'game_2a_4',
      unitId: '2A',
      gameNumber: 4,
      title: 'Game 2A-4: Vocabulary Extension (Travel Scramble)',
      pdfReference: 'Unit 2A • Vocabulary Extension',
      description:
          'Unscramble 8 brand-new holiday and travel words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    UnitGameDefinition(
      id: 'game_2a_5',
      unitId: '2A',
      gameNumber: 5,
      title: 'Game 2A-5: Read-Along Voice Accuracy (Vicki\'s UK & London Holiday)',
      pdfReference: 'Unit 2A • PDF Page 2, Activity 3A (2 Passages • Accuracy % + 10 pts)',
      description:
          'Read Vicki\'s UK countryside and London holiday passages aloud! Voice recognition checks your reading accuracy (%) and awards up to 10 points.',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 2B GAMES (5)
    // =========================================================================
    UnitGameDefinition(
      id: 'game_2b_1',
      unitId: '2B',
      gameNumber: 1,
      title: 'Game 2B-1: Positive vs. Negative Past Simple Sorter',
      pdfReference: 'Unit 2B • PDF Page 4, Activity 2A, 2B & Look Box',
      description:
          'Sort sentences from Channy & Kosal\'s school holiday and Kep trip into Positive Past Simple or Negative Past Simple (did not / didn\'t)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    UnitGameDefinition(
      id: 'game_2b_2',
      unitId: '2B',
      gameNumber: 2,
      title: 'Game 2B-2: Our Weekend Trip to Kep (Story Cloze)',
      pdfReference: 'Unit 2B • PDF Page 5, Activity 3',
      description:
          'Complete all 12 Past Simple gaps in "Our Weekend Trip to Kep" (didn\'t want, took, was, wasn\'t, drove, stayed, didn\'t go, slept, went, bought, spent, swam, enjoyed)!',
      icon: Icons.beach_access_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    UnitGameDefinition(
      id: 'game_2b_3',
      unitId: '2B',
      gameNumber: 3,
      title: 'Game 2B-3: Grammar Extension (Questions & Negatives)',
      pdfReference: 'Unit 2B • Grammar Extension',
      description:
          'Build fresh Past Simple questions and fix negative verb mistakes in real-life scenarios!',
      icon: Icons.help_outline_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    UnitGameDefinition(
      id: 'game_2b_4',
      unitId: '2B',
      gameNumber: 4,
      title: 'Game 2B-4: Vocabulary Extension (Trip Scramble)',
      pdfReference: 'Unit 2B • Vocabulary Extension',
      description:
          'Unscramble 8 new weekend trip and outdoor adventure words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    UnitGameDefinition(
      id: 'game_2b_5',
      unitId: '2B',
      gameNumber: 5,
      title: 'Game 2B-5: Read-Along Voice Accuracy (Kep Trip & Channy\'s Holiday)',
      pdfReference: 'Unit 2B • PDF Pages 4–5, Activities 2A & 3 (Accuracy % + 10 pts)',
      description:
          'Read the complete "Our Weekend Trip to Kep" story and Channy\'s holiday passage aloud! Voice recognition checks your accuracy (%) and awards up to 10 points.',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),
  ],
  gameSpecsById: {
    // -------------------------------------------------------------------------
    // GAME 2A-1: /t/, /d/, /id/ ENDING SOUND SORTER
    // -------------------------------------------------------------------------
    'game_2a_1': const SorterGameSpec(
      title: 'Game 2A-1: -ed Ending Sound Sorter',
      subtitle: 'Unit 2A • PDF Page 3, Activity 5A, 5B & Look Box',
      instructions:
          'Tap the correct ending sound column (/t/, /d/, or /id/) for each regular Past Simple verb.',
      completionTitle: 'Pronunciation Master!',
      completionSubtitle:
          'You sorted all 12 regular Past Simple verbs into /t/, /d/, and /id/!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'sound_t',
          label: 'Ending /t/',
          colorHex: '#2563EB',
          iconName: 'volume',
        ),
        SorterCategory(
          id: 'sound_d',
          label: 'Ending /d/',
          colorHex: '#059669',
          iconName: 'sound',
        ),
        SorterCategory(
          id: 'sound_id',
          label: 'Ending /id/',
          colorHex: '#D97706',
          iconName: 'graphic_eq',
        ),
      ],
      items: [
        SorterItem(
          text: 'talked',
          spokenText: 'talked',
          hint: 'Regular (+ed): talk → talked. Voiceless /k/ + -ed sounds like /t/.',
          correctCategoryId: 'sound_t',
        ),
        SorterItem(
          text: 'looked',
          spokenText: 'looked',
          hint: 'Regular (+ed): look → looked. Voiceless /k/ + -ed sounds like /t/.',
          correctCategoryId: 'sound_t',
        ),
        SorterItem(
          text: 'liked',
          spokenText: 'liked',
          hint: 'Regular (+d): like → liked. Ends with /k/ sound before -ed → /t/.',
          correctCategoryId: 'sound_t',
        ),
        SorterItem(
          text: 'asked',
          spokenText: 'asked',
          hint: 'Regular (+ed): ask → asked. Voiceless /k/ + -ed sounds like /t/.',
          correctCategoryId: 'sound_t',
        ),
        SorterItem(
          text: 'played',
          spokenText: 'played',
          hint: 'Regular (+ed): play → played. Vowel sound + -ed sounds like /d/.',
          correctCategoryId: 'sound_d',
        ),
        SorterItem(
          text: 'stayed',
          spokenText: 'stayed',
          hint: 'Regular (+ed): stay → stayed. Vowel sound + -ed sounds like /d/.',
          correctCategoryId: 'sound_d',
        ),
        SorterItem(
          text: 'cleaned',
          spokenText: 'cleaned',
          hint: 'Regular (+ed): clean → cleaned. Voiced /n/ + -ed sounds like /d/.',
          correctCategoryId: 'sound_d',
        ),
        SorterItem(
          text: 'cried',
          spokenText: 'cried',
          hint: 'Regular (+ied): cry → cried (consonant + y). Vowel + -ed sounds like /d/.',
          correctCategoryId: 'sound_d',
        ),
        SorterItem(
          text: 'tried',
          spokenText: 'tried',
          hint: 'Regular (+ied): try → tried (consonant + y). Vowel + -ed sounds like /d/.',
          correctCategoryId: 'sound_d',
        ),
        SorterItem(
          text: 'visited',
          spokenText: 'visited',
          hint: 'Regular (+ed): visit → visited. Verbs ending in t or d sound like /id/.',
          correctCategoryId: 'sound_id',
        ),
        SorterItem(
          text: 'wanted',
          spokenText: 'wanted',
          hint: 'Regular (+ed): want → wanted. Verbs ending in t or d sound like /id/.',
          correctCategoryId: 'sound_id',
        ),
        SorterItem(
          text: 'hated',
          spokenText: 'hated',
          hint: 'Regular (+d): hate → hated. Ends with /t/ sound before -d → /id/.',
          correctCategoryId: 'sound_id',
        ),
      ],
    ),

    // -------------------------------------------------------------------------
    // GAME 2A-2: VICKI'S UK HOLIDAY & LONDON TIMELINE DETECTIVE
    // -------------------------------------------------------------------------
    'game_2a_2': const QuizDetectiveGameSpec(
      title: 'Game 2A-2: Vicki\'s Holiday & London Timeline',
      subtitle: 'Unit 2A • PDF Pages 1–3, Activities 2A, 3A & 6A',
      instructions:
          'Read each clue about Vicki\'s UK family holiday, Richard & Vicki\'s day in London, and Present vs. Past Simple tables.',
      referenceBannerText:
          'London Picture Timeline (6A): b (7:30am) → c (breakfast) → f (11:00am museum) → a (3:00pm show) → d (dinner) → e (11:00pm sleep)',
      completionTitle: 'Holiday Detective Complete!',
      completionSubtitle:
          'You mastered Vicki\'s UK reading, the London picture timeline, and Past Simple forms!',
      items: [
        QuizDetectiveItem(
          clueText:
              '"Last August, we had a long family holiday. We visited our family in the U.K because my parents-in-law really wanted to see Tim and Lynn."',
          question: '1. Where did Vicki\'s family go for their holiday last August?',
          choices: [
            'To the UK to visit Richard\'s parents and brother',
            'To Kep Beach in Cambodia',
            'To Siem Reap for Pchum Ben',
            'To India for Mother\'s Day',
          ],
          correctIndex: 0,
          explanation:
              'Page 8 Activity 3A: They visited their family in the UK (countryside near the beach and London).',
        ),
        QuizDetectiveItem(
          clueText:
              '"During our holiday, we stayed with them for about two weeks and we spent one week with Richard\'s brother who lives in London."',
          question:
              '2. How long did the family stay in the countryside, and how long in London?',
          choices: [
            'One week in the countryside and two weeks in London',
            'Two weeks with the grandparents and one week in London',
            'Three days in the countryside and three days in London',
            'One month in London only',
          ],
          correctIndex: 1,
          explanation:
              'They stayed with Tim and Lynn\'s grandparents for about two weeks and spent one week in London.',
        ),
        QuizDetectiveItem(
          clueText:
              '"When we were at our parents\' house, Tim and Lynn did a lot of fun things with their grandparents."',
          question:
              '3. Which things did Tim and Lynn do at their grandparents\' house near the beach?',
          choices: [
            'Cleaned their bedrooms and did homework',
            'Swam at the beach, played games, rode bicycles, and ate seafood',
            'Visited London Children\'s Museum and watched TV',
            'Cooked dessert and went to the crab market',
          ],
          correctIndex: 1,
          explanation:
              'Page 8 Reading: "They swam at the nearby beach, played games, rode bicycles, and ate so much seafood!"',
        ),
        QuizDetectiveItem(
          clueText:
              '"The children had a great time with their uncle. He took them to London Children\'s Museum and they even saw a show together there."',
          question: '4. Where did Richard\'s brother take Tim and Lynn in London?',
          choices: [
            'To the countryside beach',
            'To London Children\'s Museum and a show',
            'To a football club',
            'To the crab market',
          ],
          correctIndex: 1,
          explanation:
              'Their uncle took them to London Children\'s Museum and they saw a show together there.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6A: Check the clocks on Richard and Vicki\'s London pictures.',
          question: '5. Which picture shows the FIRST event of their day in London (7:30 am)?',
          choices: [
            'Picture b — Richard and Vicki got up at 7:30 am',
            'Picture a — They saw a show at 3:00 pm',
            'Picture e — They went to bed at 11:00 pm',
            'Picture f — They went to the museum at 11:00 am',
          ],
          correctIndex: 0,
          explanation:
              'Page 9 Activity 6B Example: "Picture b – Richard and Vicki got up at 7:30."',
        ),
        QuizDetectiveItem(
          clueText:
              'Picture b is 7:30 am (waking up) and Picture f is 11:00 am (museum).',
          question:
              '6. Which picture happens BETWEEN waking up (b) and visiting the museum (f)?',
          choices: [
            'Picture e (sleeping at 11:00 pm)',
            'Picture a (concert show at 3:00 pm)',
            'Picture c (having coffee and breakfast)',
            'Picture d (having dinner with friends)',
          ],
          correctIndex: 2,
          explanation:
              'Teacher\'s Guide Page 9: Picture c shows them having coffee for breakfast before going to the museum at 11:00 am.',
        ),
        QuizDetectiveItem(
          clueText: 'Look at all six London pictures (a, b, c, d, e, f) in Activity 6A.',
          question:
              '7. What is the correct chronological order of Richard and Vicki\'s day in London?',
          choices: [
            'a → b → c → d → e → f',
            'b → c → f → a → d → e',
            'b → f → c → a → e → d',
            'c → b → f → d → a → e',
          ],
          correctIndex: 1,
          explanation:
              'Teacher\'s Guide Page 9: b (7:30 am wake up) → c (breakfast) → f (11:00 am museum) → a (3:00 pm show) → d (dinner with friends) → e (11:00 pm bed).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6A clocks: Picture a says 03:00 pm and Picture e says 11:00 pm.',
          question: '8. What did Richard and Vicki do at 3:00 pm (a) and 11:00 pm (e)?',
          choices: [
            'They had breakfast at 3:00 pm and visited a museum at 11:00 pm',
            'They saw a show together at 3:00 pm and went to bed at 11:00 pm',
            'They got up at 3:00 pm and had dinner at 11:00 pm',
            'They rode bicycles at 3:00 pm and swam at 11:00 pm',
          ],
          correctIndex: 1,
          explanation:
              'Picture a: "They saw a show together at 3:00 pm." Picture e: "They went to bed at 11:00 pm."',
        ),
        QuizDetectiveItem(
          clueText:
              'Activity 2A Table — Everyday: "They usually have dinner at 7:00 pm and play games for 20 minutes."',
          question: '9. Which verbs in the "Everyday" column are in the Present Simple tense?',
          choices: [
            'had and played',
            'have and play',
            'dinner and games',
            'usually and minutes',
          ],
          correctIndex: 1,
          explanation:
              'Page 7 Activity 2A Answer #1: "have" and "play" are Present Simple tense.',
        ),
        QuizDetectiveItem(
          clueText:
              'Activity 2A Table — Yesterday: "They had dinner at 6:30 pm and played games for 30 minutes."',
          question:
              '10. Which verbs in the "Yesterday" column are Past Simple (already happened)?',
          choices: [
            'have and play',
            'had and played',
            'yesterday and dinner',
            '6:30 and 30',
          ],
          correctIndex: 1,
          explanation:
              'Page 7 Activity 2A Answer #2: "had" (irregular) and "played" (regular) are Past Simple tense.',
        ),
      ],
    ),

    // -------------------------------------------------------------------------
    // GAME 2A-3: GRAMMAR EXTENSION (PAST SIMPLE)
    // -------------------------------------------------------------------------
    'game_2a_3': const SentenceBuilderGameSpec(
      title: 'Game 2A-3: Grammar Extension',
      subtitle: 'Unit 2A • Extension Practice',
      instructions:
          'Tap word tiles in order or choose the accurate Past Simple verb pair in these brand-new holiday and weekend sentences!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered Past Simple time markers, irregular verbs, and spelling rules!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a Past Simple sentence about a morning train trip:',
          wordTiles: ['We', 'caught', 'the', 'early', 'train', 'two', 'days', 'ago', '.'],
          answerSentence: 'We caught the early train two days ago.',
          audioHint: 'We caught the early train two days ago.',
          explanation: 'Irregular Past Simple of "catch" is "caught"; "ago" signals Past Simple.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Past Simple sentence about an afternoon at the river:',
          wordTiles: ['Dara', 'carried', 'his', 'backpack', 'along', 'the', 'river', 'yesterday', '.'],
          answerSentence: 'Dara carried his backpack along the river yesterday.',
          audioHint: 'Dara carried his backpack along the river yesterday.',
          explanation: 'Consonant + y changes to -ied in Past Simple: carry → carried.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Past Simple question about a friend\'s trip:',
          wordTiles: ['How', 'long', 'did', 'your', 'cousin', 'stay', 'in', 'Kampot', '?'],
          answerSentence: 'How long did your cousin stay in Kampot?',
          audioHint: 'How long did your cousin stay in Kampot?',
          explanation: 'Past Simple question: How long + did + subject + base verb (stay).',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Past Simple sentence about photography:',
          wordTiles: ['My', 'aunt', 'lent', 'me', 'her', 'camera', 'last', 'winter', '.'],
          answerSentence: 'My aunt lent me her camera last winter.',
          audioHint: 'My aunt lent me her camera last winter.',
          explanation: 'Irregular Past Simple of "lend" is "lent".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the correct Past Simple verbs: "Before the rain _______, the hikers _______ a small café."',
          choiceOptions: [
            'start / find',
            'started / found',
            'started / finded',
            'starts / finds',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Before the rain started, the hikers found a small café.',
          explanation: 'Regular "start → started" and irregular "find → found".',
        ),
        SentenceBuilderItem(
          prompt: 'Contrast habit vs. past event: "Sophy usually _______ tea, but yesterday she _______ fresh coconut juice."',
          choiceOptions: [
            'drank / drinks',
            'drinks / drinked',
            'drinks / drank',
            'drink / drank',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Sophy usually drinks tea, but yesterday she drank fresh coconut juice.',
          explanation: '"usually" takes Present Simple ("drinks"); "yesterday" takes Past Simple ("drank").',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate irregular verbs: "Vannak _______ his keys on the bench and _______ back to look for them."',
          choiceOptions: [
            'left / ran',
            'leaved / runned',
            'leaves / ran',
            'left / run',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Vannak left his keys on the bench and ran back to look for them.',
          explanation: 'Irregular Past Simple: leave → left, run → ran.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the correct regular spelling: "The students _______ their seats and _______ quietly for the guide."',
          choiceOptions: [
            'chosen / waited',
            'chose / wait',
            'chose / waited',
            'chosed / waitted',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'The students chose their seats and waited quietly for the guide.',
          explanation: 'Irregular "choose → chose" and regular "wait → waited".',
        ),
      ],
    ),

    // -------------------------------------------------------------------------
    // GAME 2A-4: VOCABULARY EXTENSION (HOLIDAY & TRAVEL)
    // -------------------------------------------------------------------------
    'game_2a_4': const WordScrambleGameSpec(
      title: 'Game 2A-4: Vocabulary Extension',
      subtitle: 'Unit 2A • Extension Practice',
      instructions:
          'Unscramble 8 brand-new holiday and travel words!',
      completionTitle: 'Vocabulary Extension Star!',
      completionSubtitle:
          'You spelled all 8 extended holiday and travel words!',
      items: [
        WordScrambleItem(
          targetWord: 'luggage',
          clue: 'Bags and suitcases that travellers carry on a trip',
          meaning: 'Travellers\' bags and suitcases',
          imageAsset: 'assets/starter_images/u2_holiday.jpg',
          hint: '7 letters: l_g_a_e',
        ),
        WordScrambleItem(
          targetWord: 'journey',
          clue: 'Travelling from one town or country to another',
          meaning: 'A trip or act of travelling from place to place',
          imageAsset: 'assets/starter_images/u2_holiday.jpg',
          hint: '7 letters: j_u_n_y',
        ),
        WordScrambleItem(
          targetWord: 'souvenir',
          clue: 'A small gift you buy on holiday to remember the place',
          meaning: 'Keepsake bought while travelling',
          imageAsset: 'assets/starter_images/u2_holiday.jpg',
          hint: '8 letters: s_u_e_i_',
        ),
        WordScrambleItem(
          targetWord: 'postcard',
          clue: 'A picture card you write and send to friends from a trip',
          meaning: 'Illustrated card sent by mail from holiday',
          imageAsset: 'assets/starter_images/u2_holiday.jpg',
          hint: '8 letters: p_s_c_r_',
        ),
        WordScrambleItem(
          targetWord: 'packed',
          clue: 'Past Simple: Put clothes and toothbrushes into a bag before leaving',
          meaning: 'Filled a bag for travel',
          imageAsset: 'assets/starter_images/u2_verbs.jpg',
          hint: '6 letters (/t/ ending): p_c_e_',
        ),
        WordScrambleItem(
          targetWord: 'arrived',
          clue: 'Past Simple: Reached the station or hotel at the end of a trip',
          meaning: 'Reached a destination',
          imageAsset: 'assets/starter_images/u2_verbs.jpg',
          hint: '7 letters (/d/ ending): a_r_v_d',
        ),
        WordScrambleItem(
          targetWord: 'booked',
          clue: 'Past Simple: Reserved train seats or hotel rooms early',
          meaning: 'Reserved tickets or accommodation',
          imageAsset: 'assets/starter_images/u2_verbs.jpg',
          hint: '6 letters (/t/ ending): b_o_e_',
        ),
        WordScrambleItem(
          targetWord: 'explored',
          clue: 'Past Simple: Walked around a new town to discover interesting streets',
          meaning: 'Travelled through an unfamiliar area to learn about it',
          imageAsset: 'assets/starter_images/u2_verbs.jpg',
          hint: '8 letters (/d/ ending): e_p_o_e_',
        ),
      ],
    ),

    // -------------------------------------------------------------------------
    // GAME 2B-1: POSITIVE VS NEGATIVE PAST SIMPLE SORTER (CHANNY & KOSAL)
    // -------------------------------------------------------------------------
    'game_2b_1': const SorterGameSpec(
      title: 'Game 2B-1: Positive vs. Negative Past Simple Sorter',
      subtitle: 'Unit 2B • PDF Page 4, Activities 2A, 2B & Look Box',
      instructions:
          'Read each sentence from Channy & Kosal\'s holiday and sort it into Positive Past Simple or Negative Past Simple (did not / didn\'t).',
      completionTitle: 'Positive & Negative Master!',
      completionSubtitle:
          'You correctly sorted all 12 Past Simple sentences from Unit 2B!',
      autoSpeakOnShow: false,
      categories: [
        SorterCategory(
          id: 'positive_past',
          label: 'Positive Past Simple',
          colorHex: '#059669',
          iconName: 'thumb_up',
        ),
        SorterCategory(
          id: 'negative_past',
          label: 'Negative (did not / didn\'t)',
          colorHex: '#DC2626',
          iconName: 'block',
        ),
      ],
      items: [
        SorterItem(
          text: 'They did not have a family holiday with their parents.',
          spokenText: 'They did not have a family holiday with their parents.',
          hint: 'Activity 2A Example (Both — B): "did not + have" is Negative Past Simple.',
          correctCategoryId: 'negative_past',
        ),
        SorterItem(
          text: 'They went to grandparents\' house.',
          spokenText: 'They went to grandparents\' house.',
          hint: 'Activity 2A #1 (Both — B): "went" is Positive Past Simple.',
          correctCategoryId: 'positive_past',
        ),
        SorterItem(
          text: 'They were happy to see the grandparents.',
          spokenText: 'They were happy to see the grandparents.',
          hint: 'Activity 2A #2 (Both — B): "were" is Positive Past Simple of "be".',
          correctCategoryId: 'positive_past',
        ),
        SorterItem(
          text: 'Channy went to the market.',
          spokenText: 'Channy went to the market.',
          hint: 'Activity 2A #3 (Channy — C): "went" is Positive Past Simple.',
          correctCategoryId: 'positive_past',
        ),
        SorterItem(
          text: 'Channy helped with the cooking.',
          spokenText: 'Channy helped with the cooking.',
          hint: 'Activity 2A #4 (Channy — C): "helped" is Positive Past Simple.',
          correctCategoryId: 'positive_past',
        ),
        SorterItem(
          text: 'Kosal did not help with the cooking.',
          spokenText: 'Kosal did not help with the cooking.',
          hint: 'Activity 2A #5 (Kosal — K): "did not + base verb (help)" is Negative.',
          correctCategoryId: 'negative_past',
        ),
        SorterItem(
          text: 'Kosal rode a bicycle around the village.',
          spokenText: 'Kosal rode a bicycle around the village.',
          hint: 'Activity 2A #6 (Kosal — K): "rode" is Positive Past Simple.',
          correctCategoryId: 'positive_past',
        ),
        SorterItem(
          text: 'Channy did not swim with the grandfather.',
          spokenText: 'Channy did not swim with the grandfather.',
          hint: 'Activity 2A #7 (Channy — C): "did not + base verb (swim)" is Negative.',
          correctCategoryId: 'negative_past',
        ),
        SorterItem(
          text: 'They visited and met some relatives.',
          spokenText: 'They visited and met some relatives.',
          hint: 'Activity 2A #8 (Both — B): "visited" and "met" are Positive Past Simple.',
          correctCategoryId: 'positive_past',
        ),
        SorterItem(
          text: 'Channy learnt how to cook some dessert.',
          spokenText: 'Channy learnt how to cook some dessert.',
          hint: 'Activity 2A #9 (Channy — C): "learnt" is Positive Past Simple.',
          correctCategoryId: 'positive_past',
        ),
        SorterItem(
          text: 'We didn\'t want to stay at home last weekend.',
          spokenText: 'We didn\'t want to stay at home last weekend.',
          hint: 'Activity 3 Example: "didn\'t + want" is Negative Past Simple.',
          correctCategoryId: 'negative_past',
        ),
        SorterItem(
          text: 'My father and brother didn\'t go to see the sunrise.',
          spokenText: 'My father and brother didn\'t go to see the sunrise.',
          hint: 'Activity 3 #6: "didn\'t + go" is Negative Past Simple.',
          correctCategoryId: 'negative_past',
        ),
      ],
    ),

    // -------------------------------------------------------------------------
    // GAME 2B-2: OUR WEEKEND TRIP TO KEP (ACTIVITY 3 CLOZE)
    // -------------------------------------------------------------------------
    'game_2b_2': const QuizDetectiveGameSpec(
      title: 'Game 2B-2: Our Weekend Trip to Kep',
      subtitle: 'Unit 2B • PDF Page 5, Activity 3',
      instructions:
          'Choose the correct Past Simple positive or negative verb to complete each sentence of the Kep holiday story.',
      referenceBannerText:
          'Remember: Negative Past Simple uses did not (didn\'t) + base verb, EXCEPT verb to be (wasn\'t / weren\'t)!',
      completionTitle: 'Kep Story Complete!',
      completionSubtitle:
          'You completed all 12 Past Simple gaps in "Our Weekend Trip to Kep"!',
      items: [
        QuizDetectiveItem(
          clueText: 'Opening sentence of "Our Weekend Trip to Kep" (Example):',
          question: '1. Last weekend, we _______ (not want) to stay at home.',
          choices: ['didn\'t want', 'didn\'t wanted', 'not wanted', 'wasn\'t want'],
          correctIndex: 0,
          explanation: 'Negative Past Simple: didn\'t + base verb ("didn\'t want").',
        ),
        QuizDetectiveItem(
          clueText: 'Gap 1 — Positive Past Simple of "take":',
          question: '2. ...so our parents _______ (take) us to Kep.',
          choices: ['taked', 'take', 'took', 'taken'],
          correctIndex: 2,
          explanation: 'Activity 3 #1: Irregular Past Simple of "take" is "took".',
        ),
        QuizDetectiveItem(
          clueText: 'Gap 2 — Positive Past Simple of "be" (singular subject "The weather"):',
          question: '3. The weather _______ (be) wonderful...',
          choices: ['were', 'was', 'is', 'did be'],
          correctIndex: 1,
          explanation: 'Activity 3 #2: Singular subject "The weather" takes "was".',
        ),
        QuizDetectiveItem(
          clueText: 'Gap 3 — Negative Past Simple of "be" (it):',
          question: '4. ...because it _______ (not be) very hot.',
          choices: ['didn\'t be', 'wasn\'t', 'weren\'t', 'not was'],
          correctIndex: 1,
          explanation:
              'Activity 3 #3 & Teacher\'s Guide Focus: Do NOT say "didn\'t be" — use "wasn\'t"!',
        ),
        QuizDetectiveItem(
          clueText: 'Gap 4 — Positive Past Simple of "drive":',
          question: '5. My father _______ (drive) for three hours to get there.',
          choices: ['drived', 'driven', 'drove', 'drive'],
          correctIndex: 2,
          explanation: 'Activity 3 #4: Irregular Past Simple of "drive" is "drove".',
        ),
        QuizDetectiveItem(
          clueText: 'Gap 5 — Regular Past Simple of "stay":',
          question: '6. We _______ (stay) at a nice quiet hotel near the beach.',
          choices: ['stayed', 'staied', 'stay', 'staying'],
          correctIndex: 0,
          explanation: 'Activity 3 #5: Regular verb "stay" adds -ed → "stayed".',
        ),
        QuizDetectiveItem(
          clueText: 'Gap 6 — Negative Past Simple of "go":',
          question:
              '7. In the morning, my mother and I got up early to see the sunrise, but my father and brother _______ (not go) with us.',
          choices: ['didn\'t went', 'wasn\'t go', 'didn\'t go', 'not went'],
          correctIndex: 2,
          explanation: 'Activity 3 #6: Negative Past Simple uses didn\'t + base verb ("didn\'t go").',
        ),
        QuizDetectiveItem(
          clueText: 'Gap 7 — Irregular Past Simple of "sleep":',
          question: '8. They _______ (sleep) until breakfast time!',
          choices: ['sleeped', 'slept', 'sleeping', 'sleep'],
          correctIndex: 1,
          explanation: 'Activity 3 #7: Irregular Past Simple of "sleep" is "slept".',
        ),
        QuizDetectiveItem(
          clueText: 'Gaps 8 & 9 — Irregular Past Simple of "go" and "buy":',
          question:
              '9. After breakfast, we all _______ (go) to the crab market and _______ (buy) some seafood.',
          choices: [
            'went / bought',
            'goed / buyed',
            'went / buy',
            'go / bought',
          ],
          correctIndex: 0,
          explanation: 'Activity 3 #8 & #9: "go → went" and "buy → bought".',
        ),
        QuizDetectiveItem(
          clueText: 'Gap 10 — Irregular Past Simple of "spend":',
          question: '10. Then we _______ (spend) our day at the beach.',
          choices: ['spended', 'spend', 'spent', 'spending'],
          correctIndex: 2,
          explanation: 'Activity 3 #10: Irregular Past Simple of "spend" is "spent".',
        ),
        QuizDetectiveItem(
          clueText: 'Gap 11 — Irregular Past Simple of "swim":',
          question: '11. We all _______ (swim) except my mother.',
          choices: ['swimmed', 'swam', 'swim', 'swum'],
          correctIndex: 1,
          explanation: 'Activity 3 #11: Irregular Past Simple of "swim" is "swam".',
        ),
        QuizDetectiveItem(
          clueText: 'Gap 12 — Regular Past Simple of "enjoy":',
          question:
              '12. Even though it was just for two days, we all _______ (enjoy) our time in Kep.',
          choices: ['enjoyed', 'enjoied', 'enjoy', 'did enjoyed'],
          correctIndex: 0,
          explanation: 'Activity 3 #12: Vowel + y keeps the y and adds -ed → "enjoyed".',
        ),
      ],
    ),

    // -------------------------------------------------------------------------
    // GAME 2B-3: GRAMMAR EXTENSION (QUESTIONS & NEGATIVES)
    // -------------------------------------------------------------------------
    'game_2b_3': const SentenceBuilderGameSpec(
      title: 'Game 2B-3: Grammar Extension',
      subtitle: 'Unit 2B • Extension Practice',
      instructions:
          'Build fresh Past Simple questions and fix negative verb errors in everyday situations!',
      completionTitle: 'Questions & Negatives Master!',
      completionSubtitle:
          'You mastered Past Simple negatives (didn\'t / wasn\'t / weren\'t) and questions!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a negative sentence about a weekend boat ride:',
          wordTiles: ['The', 'ferry', 'did', 'not', 'leave', 'on', 'time', '.'],
          answerSentence: 'The ferry did not leave on time.',
          audioHint: 'The ferry did not leave on time.',
          explanation: 'Negative Past Simple: did not + base verb ("leave", NOT "left").',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Past Simple question with "Why":',
          wordTiles: ['Why', 'did', 'you', 'bring', 'two', 'jackets', '?'],
          answerSentence: 'Why did you bring two jackets?',
          audioHint: 'Why did you bring two jackets?',
          explanation: 'Wh-question: Why + did + subject + base verb ("bring").',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Past Simple question using "were":',
          wordTiles: ['Were', 'your', 'friends', 'tired', 'after', 'the', 'hike', '?'],
          answerSentence: 'Were your friends tired after the hike?',
          audioHint: 'Were your friends tired after the hike?',
          explanation: 'With adjectives ("tired"), use Was/Were + subject (not "Did").',
        ),
        SentenceBuilderItem(
          prompt: 'Build a negative sentence with "weren\'t":',
          wordTiles: ['The', 'train', 'tickets', 'weren\'t', 'very', 'expensive', '.'],
          answerSentence: 'The train tickets weren\'t very expensive.',
          audioHint: 'The train tickets weren\'t very expensive.',
          explanation: 'Plural subject "tickets" + adjective takes "weren\'t" (not "didn\'t be").',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the common mistake: "We _______ any snacks because the shop was closed."',
          choiceOptions: [
            'didn\'t bought',
            'didn\'t buy',
            'wasn\'t buy',
            'not bought',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'We didn\'t buy any snacks because the shop was closed.',
          explanation: 'Always use the base verb after didn\'t: "didn\'t buy".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the correct question: "_______ Nary at the library on Friday afternoon?"',
          choiceOptions: [
            'Did',
            'Were',
            'Was',
            'Does',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Was Nary at the library on Friday afternoon?',
          explanation: 'No main action verb here ("at the library"), so use "Was" for singular subject Nary.',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the error: "Rithy _______ happy because his bus broke down."',
          choiceOptions: [
            'didn\'t be',
            'weren\'t',
            'wasn\'t',
            'didn\'t was',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Rithy wasn\'t happy because his bus broke down.',
          explanation: 'Never say "didn\'t be" — use "wasn\'t" with singular subjects.',
        ),
        SentenceBuilderItem(
          prompt: 'Complete the dialogue: "Did Sokha enjoy the concert?" — "No, she _______."',
          choiceOptions: [
            'didn\'t',
            'wasn\'t',
            'didn\'t enjoyed',
            'doesn\'t',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'No, she didn\'t.',
          explanation: 'Questions starting with "Did" take short answers with "did" or "didn\'t".',
        ),
      ],
    ),

    // -------------------------------------------------------------------------
    // GAME 2B-4: VOCABULARY EXTENSION (TRIP & ADVENTURE)
    // -------------------------------------------------------------------------
    'game_2b_4': const WordScrambleGameSpec(
      title: 'Game 2B-4: Vocabulary Extension',
      subtitle: 'Unit 2B • Extension Practice',
      instructions:
          'Unscramble 8 brand-new weekend trip and outdoor adventure words!',
      completionTitle: 'Trip Vocabulary Champion!',
      completionSubtitle:
          'You unscrambled all 8 extended trip and outdoor adventure words!',
      items: [
        WordScrambleItem(
          targetWord: 'backpack',
          clue: 'A bag carried on your shoulders during a hike or weekend trip',
          meaning: 'Shoulder bag for travellers or hikers',
          imageAsset: 'assets/starter_images/u2_weekend.jpg',
          hint: '8 letters: b_c_p_c_',
        ),
        WordScrambleItem(
          targetWord: 'campsite',
          clue: 'An outdoor field where people put up tents for the night',
          meaning: 'Area for pitching tents',
          imageAsset: 'assets/starter_images/u2_kep.jpg',
          hint: '8 letters: c_m_s_t_',
        ),
        WordScrambleItem(
          targetWord: 'ferry',
          clue: 'A boat that carries passengers across a river or to an island',
          meaning: 'Passenger boat for short crossings',
          imageAsset: 'assets/starter_images/u2_kep.jpg',
          hint: '5 letters: f_r_y',
        ),
        WordScrambleItem(
          targetWord: 'guidebook',
          clue: 'A book giving tourists useful maps and information about a town',
          meaning: 'Travel information book',
          imageAsset: 'assets/starter_images/u2_holiday.jpg',
          hint: '9 letters: g_i_e_o_k',
        ),
        WordScrambleItem(
          targetWord: 'lantern',
          clue: 'A portable lamp you carry outside at night when camping',
          meaning: 'Portable light with a handle',
          imageAsset: 'assets/starter_images/u2_weekend.jpg',
          hint: '7 letters: l_n_e_n',
        ),
        WordScrambleItem(
          targetWord: 'picnic',
          clue: 'An outdoor meal eaten on a blanket in a park or by the sea',
          meaning: 'Meal eaten outdoors',
          imageAsset: 'assets/starter_images/u2_weekend.jpg',
          hint: '6 letters: p_c_i_',
        ),
        WordScrambleItem(
          targetWord: 'seaside',
          clue: 'A coastal town or sandy area right next to the ocean',
          meaning: 'Area by the sea',
          imageAsset: 'assets/starter_images/u2_kep.jpg',
          hint: '7 letters: s_a_i_e',
        ),
        WordScrambleItem(
          targetWord: 'suitcase',
          clue: 'A hard rectangular travel bag with a handle and wheels',
          meaning: 'Large case for packing clothes',
          imageAsset: 'assets/starter_images/u2_holiday.jpg',
          hint: '8 letters: s_i_c_s_',
        ),
      ],
    ),
  },

  // ===========================================================================
  // READ-ALONG PASSAGES (UNIT 2A & UNIT 2B)
  // ===========================================================================
  readAlongPassages: [
    ReadAlongPassageModel(
      id: 'read_2a_vicki_uk',
      unitId: '2A',
      title: 'Unit 2A Reading 1: Vicki\'s Family Holiday in the UK (Page 8 Activity 3A)',
      characterName: 'Vicki (Countryside)',
      passageText:
          'Last August, we had a long family holiday. We visited our family in the UK because my parents-in-law really wanted to see Tim and Lynn. '
          'Their house is in the countryside near the beach, so it is very beautiful. '
          'During our holiday, we stayed with them for about two weeks. '
          'When we were at our parents\' house, Tim and Lynn did a lot of fun things with their grandparents. '
          'They swam at the nearby beach, played games, rode bicycles, and ate so much seafood!',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_2a_vicki_london',
      unitId: '2A',
      title: 'Unit 2A Reading 2: Vicki\'s Holiday in London (Page 8 Activity 3A)',
      characterName: 'Vicki (London)',
      passageText:
          'Then we went to London and stayed with Richard\'s brother for one week. '
          'The children had a great time with their uncle. '
          'He took them to London Children\'s Museum and they even saw a show together there. '
          'They also played games. Richard and I met some of our old friends and had a wonderful time together.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_2b_kep_trip',
      unitId: '2B',
      title: 'Unit 2B Reading 1: Our Weekend Trip to Kep (Page 11 Activity 3)',
      characterName: 'Kep Holiday',
      passageText:
          'Last weekend, we didn\'t want to stay at home, so our parents took us to Kep. '
          'The weather was wonderful because it wasn\'t very hot. '
          'My father drove for three hours to get there. '
          'We stayed at a nice quiet hotel near the beach. '
          'In the morning, my mother and I got up early to see the sunrise, but my father and brother didn\'t go with us. '
          'They slept until breakfast time! '
          'After breakfast, we all went to the crab market and bought some seafood. '
          'Then we spent our day at the beach. We all swam except my mother. '
          'Even though it was just for two days, we all enjoyed our time in Kep.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_2b_channy_holiday',
      unitId: '2B',
      title: 'Unit 2B Reading 2: Channy\'s School Holiday (Page 10 Activity 2A)',
      characterName: 'Channy',
      passageText:
          'Kosal and I had a long holiday from school in September. '
          'We did not really have any family holiday because our father had to work. '
          'But it was still a fun holiday because we spent two weeks with our grandparents! '
          'I went to the market with my grandmother and helped with the cooking, but Kosal didn\'t help at all. '
          'He rode his bicycle around the village and swam with our grandfather. '
          'We also visited and met some of our relatives, and I learnt how to cook some dessert!',
      maxPoints: 10,
    ),
  ],

  // ===========================================================================
  // UNIT TESTS (2 PARENT-UNIT TESTS — 10G + 10V + 5P = 25 ITEMS / 50 PTS EACH)
  // ===========================================================================
  unitTests: [
    // -------------------------------------------------------------------------
    // UNIT 2 — TEST 1
    // -------------------------------------------------------------------------
    UnitTestModel(
      id: 'test_unit_2_1',
      unitId: '2',
      title: 'Unit 2 — Test 1',
      description:
          'Covers Unit 2A & 2B textbook pages (Pages 7–12): Past Simple regular (-d/-ed/-ied) & irregular verbs, negative past simple (didn\'t / wasn\'t), past questions with did, Vicki\'s UK & London holiday, Channy & Kosal\'s holiday, and Our Weekend Trip to Kep.',
      accessCode: '2011',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_2_1_1',
          prompt:
              '1. Yesterday, Tim and Lynn _______ dinner at 6:30 pm and _______ games for 30 minutes.',
          options: [
            'have / play',
            'had / played',
            'has / plays',
            'having / playing',
          ],
          correctAnswer: 'had / played',
          correctIndex: 1,
          explanation:
              'Unit 2A Page 7 Activity 2A: "Yesterday" takes Past Simple ("had" and "played").',
        ),
        TestQuestionItem(
          id: 'g_2_1_2',
          prompt: '2. How do we form the Past Simple of regular verbs ending in consonant + y (like "cry" and "try")?',
          options: [
            'Add -d only (cryd, tryd)',
            'Change y to i and add -ed (cried, tried)',
            'Keep y and add -ed (cryed, tryed)',
            'Add -es (cries, tries)',
          ],
          correctAnswer: 'Change y to i and add -ed (cried, tried)',
          correctIndex: 1,
          explanation:
              'Unit 2A Page 9 Look Box: Verbs ending in consonant + y drop y and add -ied.',
        ),
        TestQuestionItem(
          id: 'g_2_1_3',
          prompt: '3. Which group contains ONLY regular Past Simple verbs from Vicki\'s story (Activity 3B)?',
          options: [
            'wanted, visited, played, stayed',
            'had, did, went, met',
            'spent, ate, were, saw',
            'rode, swam, took, visited',
          ],
          correctAnswer: 'wanted, visited, played, stayed',
          correctIndex: 0,
          explanation:
              'Unit 2A Page 8 Activity 4: Regular verbs in 3B are wanted, visited, played, stayed.',
        ),
        TestQuestionItem(
          id: 'g_2_1_4',
          prompt: '4. Channy usually _______ at home on Saturdays, but last Saturday she _______ her grandmother.',
          options: [
            'stayed / visits',
            'stays / visited',
            'stay / visit',
            'staying / visited',
          ],
          correctAnswer: 'stays / visited',
          correctIndex: 1,
          explanation:
              'Unit 2A Page 9: "usually ... on Saturdays" uses Present Simple ("stays"); "last Saturday" uses Past Simple ("visited").',
        ),
        TestQuestionItem(
          id: 'g_2_1_5',
          prompt: '5. Richard\'s brother _______ Tim and Lynn to London Children\'s Museum and they _______ a show.',
          options: [
            'take / see',
            'taked / seed',
            'took / saw',
            'taken / saw',
          ],
          correctAnswer: 'took / saw',
          correctIndex: 2,
          explanation:
              'Unit 2A Page 8 Reading: Irregular Past Simple forms "take → took" and "see → saw".',
        ),
        TestQuestionItem(
          id: 'g_2_1_6',
          prompt: '6. In Unit 2B, which negative sentence is grammatically CORRECT for the verb "to be"?',
          options: [
            'The weather didn\'t be very hot.',
            'The weather wasn\'t very hot.',
            'The weather not was very hot.',
            'The weather didn\'t was very hot.',
          ],
          correctAnswer: 'The weather wasn\'t very hot.',
          correctIndex: 1,
          explanation:
              'Unit 2B Page 11: Never say "didn\'t be"; use "wasn\'t" or "weren\'t".',
        ),
        TestQuestionItem(
          id: 'g_2_1_7',
          prompt: '7. Complete Channy\'s holiday sentence: "Kosal _______ with the cooking."',
          options: [
            'did not help',
            'did not helped',
            'was not help',
            'not helped',
          ],
          correctAnswer: 'did not help',
          correctIndex: 0,
          explanation:
              'Unit 2B Page 10 Look Box: Negative Past Simple uses did not (didn\'t) + base verb.',
        ),
        TestQuestionItem(
          id: 'g_2_1_8',
          prompt: '8. Choose the correct Past Simple question from Unit 2B Look Box:',
          options: [
            'What did she bought?',
            'What she did buy?',
            'What did she buy?',
            'Did what she buy?',
          ],
          correctAnswer: 'What did she buy?',
          correctIndex: 2,
          explanation:
              'Unit 2B Page 11 Look Box: Past Simple questions use did + subject + base verb ("buy").',
        ),
        TestQuestionItem(
          id: 'g_2_1_9',
          prompt: '9. Complete the Kep story: "My father _______ for three hours, and they _______ until breakfast time!"',
          options: [
            'drive / sleep',
            'drived / sleeped',
            'drove / slept',
            'driven / slept',
          ],
          correctAnswer: 'drove / slept',
          correctIndex: 2,
          explanation:
              'Unit 2B Page 11 Activity 3: Irregular Past Simple forms "drive → drove" and "sleep → slept".',
        ),
        TestQuestionItem(
          id: 'g_2_1_10',
          prompt: '10. "Did you come to school by yourself today?" — "Yes, _______."',
          options: ['I came', 'I did', 'I do', 'I was'],
          correctAnswer: 'I did',
          correctIndex: 1,
          explanation:
              'Unit 2B Page 11 Look Box: Short answers to "Did you...?" are "Yes, I did." or "No, I didn\'t."',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_2_1_1',
          prompt: '1. Complete Unit 2A Activity 1 #1: "I usually _______ to my mum when I _______ problems."',
          options: ['talk / have', 'clean / read', 'swim / see', 'visit / stay'],
          correctAnswer: 'talk / have',
          correctIndex: 0,
          explanation:
              'Unit 2A Page 7 Activity 1 #1: "I usually talk to my mum when I have problems."',
        ),
        TestQuestionItem(
          id: 'v_2_1_2',
          prompt: '2. In Vicki\'s UK story (Page 8), who are her "parents-in-law"?',
          options: [
            'Her friends in London',
            'Her husband Richard\'s parents',
            'Her brother\'s children',
            'Her neighbours near the school',
          ],
          correctAnswer: 'Her husband Richard\'s parents',
          correctIndex: 1,
          explanation:
              'Page 8 Reading: Richard\'s parents are Vicki\'s parents-in-law and Tim & Lynn\'s grandparents.',
        ),
        TestQuestionItem(
          id: 'v_2_1_3',
          prompt: '3. Where did Tim and Lynn\'s grandparents live in the UK?',
          options: [
            'In the centre of London',
            'In the countryside near the beach',
            'Next to a football club',
            'Inside a museum',
          ],
          correctAnswer: 'In the countryside near the beach',
          correctIndex: 1,
          explanation:
              'Page 8 Reading: "Their house is in the countryside near the beach..."',
        ),
        TestQuestionItem(
          id: 'v_2_1_4',
          prompt: '4. Which regular Past Simple verb in Unit 2A Activity 5 has the /id/ ending sound?',
          options: ['cleaned', 'enjoyed', 'tried', 'hated'],
          correctAnswer: 'hated',
          correctIndex: 3,
          explanation:
              'Page 9 Activity 5B: Verbs ending in /t/ or /d/ sound (like hate, visit, want) take /id/.',
        ),
        TestQuestionItem(
          id: 'v_2_1_5',
          prompt: '5. In Activity 6 (Page 9), what did Richard and Vicki do at 11:00 am in London (Picture f)?',
          options: [
            'They got up',
            'They went to the museum',
            'They saw a show',
            'They went to bed',
          ],
          correctAnswer: 'They went to the museum',
          correctIndex: 1,
          explanation:
              'Page 9 Activity 6B: Picture f (11:00 am) shows them visiting the museum.',
        ),
        TestQuestionItem(
          id: 'v_2_1_6',
          prompt: '6. In Unit 2B Activity 2A, who learnt how to cook some dessert with grandmother?',
          options: [
            'Channy',
            'Kosal',
            'Their father',
            'Richard',
          ],
          correctAnswer: 'Channy',
          correctIndex: 0,
          explanation:
              'Page 10 Activity 2A: Channy went to the market, helped cook, and learnt how to cook dessert.',
        ),
        TestQuestionItem(
          id: 'v_2_1_7',
          prompt: '7. In Unit 2B Activity 2A, what did Kosal do with their grandfather?',
          options: [
            'Cleaned his bedroom',
            'Swam with him',
            'Cooked dessert',
            'Went to the cinema',
          ],
          correctAnswer: 'Swam with him',
          correctIndex: 1,
          explanation:
              'Page 10 Activity 2A: Kosal rode his bicycle around the village and swam with their grandfather.',
        ),
        TestQuestionItem(
          id: 'v_2_1_8',
          prompt: '8. In "Our Weekend Trip to Kep" (Page 11), why did the narrator and her mother get up early?',
          options: [
            'To clean the hotel room',
            'To drive home early',
            'To see the sunrise',
            'To do homework',
          ],
          correctAnswer: 'To see the sunrise',
          correctIndex: 2,
          explanation:
              'Page 11 Activity 3: "In the morning, my mother and I got up early to see the sunrise..."',
        ),
        TestQuestionItem(
          id: 'v_2_1_9',
          prompt: '9. After breakfast in Kep, where did the family go to buy seafood?',
          options: [
            'To the crab market',
            'To the football club',
            'To London Children\'s Museum',
            'To the post office',
          ],
          correctAnswer: 'To the crab market',
          correctIndex: 0,
          explanation:
              'Page 11 Activity 3: "...we all went to the crab market and bought some seafood."',
        ),
        TestQuestionItem(
          id: 'v_2_1_10',
          prompt: '10. Which word describes the weather in Kep because it wasn\'t very hot?',
          options: ['wonderful', 'terrible', 'noisy', 'cold'],
          correctAnswer: 'wonderful',
          correctIndex: 0,
          explanation:
              'Page 11 Activity 3: "The weather was wonderful because it wasn\'t very hot."',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_2_1_1',
          word: 'holiday',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u2_holiday.jpg'],
        ),
        VocabWord(
          id: 'p_2_1_2',
          word: 'beach',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u2_kep.jpg'],
        ),
        VocabWord(
          id: 'p_2_1_3',
          word: 'weekend',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u2_weekend.jpg'],
        ),
        VocabWord(
          id: 'p_2_1_4',
          word: 'seafood',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u2_kep.jpg'],
        ),
        VocabWord(
          id: 'p_2_1_5',
          word: 'market',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/unit2a_cover.jpg'],
        ),
      ],
    ),

    // -------------------------------------------------------------------------
    // UNIT 2 — TEST 2
    // -------------------------------------------------------------------------
    UnitTestModel(
      id: 'test_unit_2_2',
      unitId: '2',
      title: 'Unit 2 — Test 2',
      description:
          'Extension test for Unit 2: Past Simple regular/irregular verbs, tense contrast, negatives & questions in fresh situations, and extended holiday & travel vocabulary.',
      accessCode: '2021',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_2_2_1',
          prompt: '1. Choose the sentence that is 100% grammatically CORRECT:',
          options: [
            'Where did your sister went during the break?',
            'She didn\'t took her umbrella to the station.',
            'Why weren\'t your classmates at the museum yesterday?',
            'Did you stayed at a guesthouse near the river?',
          ],
          correctAnswer: 'Why weren\'t your classmates at the museum yesterday?',
          correctIndex: 2,
          explanation:
              'Plural subject "classmates" with a place uses "weren\'t"; questions/negatives with "did/didn\'t" require the base verb.',
        ),
        TestQuestionItem(
          id: 'g_2_2_2',
          prompt: '2. Every Sunday, Piseth _______ his bike to the market, but last Sunday he _______ the bus because it rained.',
          options: [
            'rides / took',
            'rode / takes',
            'rides / taked',
            'ride / took',
          ],
          correctAnswer: 'rides / took',
          correctIndex: 0,
          explanation:
              '"Every Sunday" describes a habit (Present Simple: "rides"); "last Sunday" is a finished event (Past Simple: "took").',
        ),
        TestQuestionItem(
          id: 'g_2_2_3',
          prompt: '3. Which pair of Past Simple irregular verbs is spelled CORRECTLY?',
          options: [
            'teach → teached / feel → feeled',
            'teach → taught / feel → felt',
            'teach → tought / feel → fell',
            'teach → taught / feel → feeled',
          ],
          correctAnswer: 'teach → taught / feel → felt',
          correctIndex: 1,
          explanation:
              'Common irregular verbs: "teach → taught" and "feel → felt" ("fell" is from "fall").',
        ),
        TestQuestionItem(
          id: 'g_2_2_4',
          prompt: '4. "How much _______ the boat tickets cost?" — "They _______ very cheap, only five dollars each."',
          options: [
            'were / did',
            'did / were',
            'did / was',
            'was / were',
          ],
          correctAnswer: 'did / were',
          correctIndex: 1,
          explanation:
              'Main verb "cost" needs "did" in the question; plural "They" + adjective "cheap" needs "were".',
        ),
        TestQuestionItem(
          id: 'g_2_2_5',
          prompt: '5. Which regular Past Simple verb is pronounced with an extra /id/ syllable at the end?',
          options: ['washed', 'carried', 'decided', 'walked'],
          correctAnswer: 'decided',
          correctIndex: 2,
          explanation:
              '"decide" ends in a /d/ sound, so adding -d gives an extra /id/ syllable: /dɪˈsaɪdɪd/.',
        ),
        TestQuestionItem(
          id: 'g_2_2_6',
          prompt: '6. Bopha _______ a postcard to her grandmother, then she _______ to the post office before noon.',
          options: [
            'wrote / hurried',
            'writed / hurryed',
            'wrote / hurryed',
            'written / hurried',
          ],
          correctAnswer: 'wrote / hurried',
          correctIndex: 0,
          explanation:
              'Irregular "write → wrote"; consonant + y verb "hurry → hurried".',
        ),
        TestQuestionItem(
          id: 'g_2_2_7',
          prompt: '7. "Did Makara enjoy the mountain hike?" — "Not really. He _______ the right shoes, so his feet _______ sore."',
          options: [
            'didn\'t wore / was',
            'wasn\'t wear / were',
            'didn\'t wear / were',
            'didn\'t wear / was',
          ],
          correctAnswer: 'didn\'t wear / were',
          correctIndex: 2,
          explanation:
              'Negative Past Simple uses "didn\'t + base verb" ("didn\'t wear"), and plural "feet" takes "were".',
        ),
        TestQuestionItem(
          id: 'g_2_2_8',
          prompt: '8. Which question correctly asks about the person who organised the trip?',
          options: [
            'Who did organise the weekend trip?',
            'Who organised the weekend trip?',
            'Who did organised the weekend trip?',
            'Who was organise the weekend trip?',
          ],
          correctAnswer: 'Who organised the weekend trip?',
          correctIndex: 1,
          explanation:
              'Subject questions ("Who + V2...?") do not use "did" when "Who" is the subject.',
        ),
        TestQuestionItem(
          id: 'g_2_2_9',
          prompt: '9. Complete the sentence: "We _______ to buy fresh fruit on the way home, so we _______ at a roadside stall."',
          options: [
            'stopped / wanted',
            'wanted / stoped',
            'wanted / stopped',
            'want / stopped',
          ],
          correctAnswer: 'wanted / stopped',
          correctIndex: 2,
          explanation:
              '"want → wanted"; one-syllable CVC verb "stop" doubles the final "p": "stopped".',
        ),
        TestQuestionItem(
          id: 'g_2_2_10',
          prompt: '10. Spot and fix the mistake: "Last month, my uncle didn\'t forgot to bring his passport to the airport."',
          options: [
            'Change "didn\'t forgot" to "didn\'t forget"',
            'Change "didn\'t forgot" to "wasn\'t forgot"',
            'Change "didn\'t forgot" to "not forgot"',
            'No change needed',
          ],
          correctAnswer: 'Change "didn\'t forgot" to "didn\'t forget"',
          correctIndex: 0,
          explanation:
              'After "didn\'t", always use the base form of the verb ("forget", not "forgot").',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_2_2_1',
          prompt: '1. During the mid-term break, Dara\'s cousins drove out of the noisy city to spend a quiet week in the _______.',
          options: ['homework', 'countryside', 'breakfast', 'dessert'],
          correctAnswer: 'countryside',
          correctIndex: 1,
          explanation:
              '"countryside" (Unit 2A) refers to rural land and villages outside busy towns and cities.',
        ),
        TestQuestionItem(
          id: 'v_2_2_2',
          prompt: '2. When Sophea married Virak, Virak\'s mother and father became Sophea\'s _______.',
          options: ['grandparents', 'classmates', 'parents-in-law', 'neighbours'],
          correctAnswer: 'parents-in-law',
          correctIndex: 2,
          explanation:
              'Your spouse\'s parents are your "parents-in-law" (Unit 2A).',
        ),
        TestQuestionItem(
          id: 'v_2_2_3',
          prompt: '3. We set our alarm clocks for 5:15 am because we wanted to sit on the rocks and watch the _______ over the sea.',
          options: ['sunrise', 'bedroom', 'museum', 'market'],
          correctAnswer: 'sunrise',
          correctIndex: 0,
          explanation:
              '"sunrise" (Unit 2B) is the time in the early morning when the sun first appears in the sky.',
        ),
        TestQuestionItem(
          id: 'v_2_2_4',
          prompt: '4. At the family reunion in Battambang, we met several aunts, uncles, and other _______ whom we rarely see.',
          options: ['bicycles', 'hotels', 'shows', 'relatives'],
          correctAnswer: 'relatives',
          correctIndex: 3,
          explanation:
              '"relatives" (Unit 2B) are members of your extended family.',
        ),
        TestQuestionItem(
          id: 'v_2_2_5',
          prompt: '5. After we finished our main course of grilled fish and rice, my grandmother served sweet mango sticky rice for _______.',
          options: ['seafood', 'dessert', 'sunrise', 'breakfast'],
          correctAnswer: 'dessert',
          correctIndex: 1,
          explanation:
              '"dessert" (Unit 2B) is the sweet course eaten at the end of a meal.',
        ),
        TestQuestionItem(
          id: 'v_2_2_6',
          prompt: '6. Because the coastal town is right next to the ocean, the local restaurants are famous for fresh _______ like prawns and squid.',
          options: ['homework', 'furniture', 'seafood', 'luggage'],
          correctAnswer: 'seafood',
          correctIndex: 2,
          explanation:
              '"seafood" (Unit 2A/2B) refers to fish and shellfish from the sea eaten as food.',
        ),
        TestQuestionItem(
          id: 'v_2_2_7',
          prompt: '7. Instead of staying with friends, the tourists booked a comfortable room at a seaside _______ for three nights.',
          options: ['hotel', 'market', 'museum', 'show'],
          correctAnswer: 'hotel',
          correctIndex: 0,
          explanation:
              'A "hotel" (Unit 2B) is a building that provides rooms and meals for travellers.',
        ),
        TestQuestionItem(
          id: 'v_2_2_8',
          prompt: '8. Before our trip to Siem Reap, we checked the bus _______ to see the exact departure and arrival times.',
          options: ['souvenir', 'pillow', 'dessert', 'schedule'],
          correctAnswer: 'schedule',
          correctIndex: 3,
          explanation:
              'A "schedule" (timetable) lists the planned times when transport leaves and arrives.',
        ),
        TestQuestionItem(
          id: 'v_2_2_9',
          prompt: '9. After cycling twelve kilometres against the wind, the teenagers felt completely _______ and rested under a tree.',
          options: ['delicious', 'exhausted', 'coastal', 'crowded'],
          correctAnswer: 'exhausted',
          correctIndex: 1,
          explanation:
              '"exhausted" means extremely tired.',
        ),
        TestQuestionItem(
          id: 'v_2_2_10',
          prompt: '10. Everyone clapped loudly at the theatre because the evening music _______ was so exciting.',
          options: ['beach', 'bedroom', 'show', 'sunrise'],
          correctAnswer: 'show',
          correctIndex: 2,
          explanation:
              'A "show" (Unit 2A) is a live performance in a theatre or hall.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_2_2_1',
          word: 'schedule',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u2_holiday.jpg'],
        ),
        VocabWord(
          id: 'p_2_2_2',
          word: 'scenery',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u2_kep.jpg'],
        ),
        VocabWord(
          id: 'p_2_2_3',
          word: 'island',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u2_kep.jpg'],
        ),
        VocabWord(
          id: 'p_2_2_4',
          word: 'journey',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/unit2a_cover.jpg'],
        ),
        VocabWord(
          id: 'p_2_2_5',
          word: 'coast',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/unit2b_cover.jpg'],
        ),
      ],
    ),
  ],
);
