import 'data/unit11_to_13_seed_data.dart';
import 'data/unit14_to_15_seed_data.dart';
import 'data/unit16_to_20_seed_data.dart';
import 'data/unit21_to_23_seed_data.dart';
import 'data/unit24_to_25_seed_data.dart';
import 'data/unit26_to_28_seed_data.dart';
import 'data/unit29_to_30_seed_data.dart';
import 'data/unit2_seed_data.dart';
import 'data/unit31_to_35_seed_data.dart';
import 'data/unit3_seed_data.dart';
import 'data/unit4_seed_data.dart';
import 'data/unit5_seed_data.dart';
import 'data/unit6_to_8_seed_data.dart';
import 'data/unit9_to_10_seed_data.dart';
import 'models/unit_seed_bundle.dart';
import 'models/vocab_models.dart';
import 'screens/unit_games_screens.dart';

class BookContentSeed {
  static final List<UnitSeedBundle> extraSeedBundles = [
    kUnit2SeedBundle,
    kUnit3SeedBundle,
    kUnit4SeedBundle,
    kUnit5SeedBundle,
    kUnit6To8SeedBundle,
    kUnit9To10SeedBundle,
    kUnit11To13SeedBundle,
    kUnit14To15SeedBundle,
    kUnit16To20SeedBundle,
    kUnit21To23SeedBundle,
    kUnit24To25SeedBundle,
    kUnit26To28SeedBundle,
    kUnit29To30SeedBundle,
    kUnit31To35SeedBundle,
  ];

  static List<UnitGameDefinition> allGames() {
    return [
      ...kUnit1AGames,
      ...kUnit1BGames,
      for (final b in extraSeedBundles) ...b.games,
    ];
  }

  static List<UnitGameDefinition> gamesForUnit(String unitId) {
    final uid = unitId.trim().toUpperCase();
    if (uid == '1A') return kUnit1AGames;
    if (uid == '1B') return kUnit1BGames;
    return [
      for (final b in extraSeedBundles)
        ...b.games.where((g) => g.unitId.trim().toUpperCase() == uid),
    ];
  }

  static UnitDataGameSpec? gameSpecForId(String gameId) {
    for (final b in extraSeedBundles) {
      final spec = b.gameSpecsById[gameId];
      if (spec != null) return spec;
    }
    return null;
  }

  static const Set<String> _fourPageUnits = {
    '6',
    '12',
    '18',
    '19',
    '20',
    '26',
    '32',
    '33',
    '34',
    '35',
  };

  static List<String> bookPageAssetsForUnit(String unitId) {
    final normalized = unitId.trim().toLowerCase();
    final uid = normalized.isEmpty ? '1a' : normalized;
    final pageCount = _fourPageUnits.contains(uid) ? 4 : 3;
    return List.generate(
      pageCount,
      (index) => 'assets/book_pages/unit${uid}_page${index + 1}.png',
    );
  }

  static String resolveUnitIdFromBookName(String bookName) {
    final match = RegExp(r'(\d+[A-Za-z]?)').firstMatch(bookName.trim());
    if (match == null) return '1A';
    return match.group(1)!.toUpperCase();
  }

  /// Maps any sub-unit or parent-unit ID to its parent unit number string
  /// (e.g. `'1A'` -> `'1'`, `'1B'` -> `'1'`, `'6'` -> `'6'`).
  static String parentUnitIdFor(String unitId) {
    final match = RegExp(r'(\d+)').firstMatch(unitId.trim());
    return match?.group(1) ?? unitId.trim().toUpperCase();
  }

  /// Returns all sub-units in [allUnits] belonging to parent [unitNumber] (`1`..`35`).
  static List<BookUnitConfig> subUnitsForParent(
    List<BookUnitConfig> allUnits,
    int unitNumber,
  ) {
    final target = unitNumber.toString();
    return allUnits
        .where((u) => parentUnitIdFor(u.unitId) == target)
        .toList();
  }

  static List<BookUnitConfig> seedUnits() {
    return [
      BookUnitConfig(
        unitId: '1A',
        title: 'Unit 1A — Meeting New Friends',
        subtitle:
            'Lesson A (PDF Pages 1–3): Daily routines, leisure activities, personal profiles (Tim, Channy, Kosal, Lynn), 4-column vocabulary categorizing & question word order.',
        pdfPageRange: 'PDF Pages 1–3',
        coverImagePath: 'assets/starter_images/unit1a_cover.jpg',
        aims: [
          'Give and exchange information about themselves, friends and family members.',
          'Talk about what they like and don\'t like doing (good at / not good at).',
          'Talk about what their friends and family members do every day.',
        ],
      ),
      BookUnitConfig(
        unitId: '1B',
        title: 'Unit 1B — Meeting New Friends',
        subtitle:
            'Lesson B (PDF Pages 4–6): 3×3 Tic-Tac-Toe sentence game, Mother\'s Day in India, UK & Mexico (Rajesh, Anna, Lina), Present Simple tense (\'s-form\' vs base form), and /s/ - /z/ - /iz/ pronunciation.',
        pdfPageRange: 'PDF Pages 4–6',
        coverImagePath: 'assets/starter_images/unit1b_cover.jpg',
        aims: [
          'Talk about what their friends and family members do every day (Present Simple).',
          'Talk about what they do during common celebrations and festivals (Mother\'s Day & Cambodian holidays).',
          'Pronounce and sort Present Simple -s / -es verb endings into /s/, /z/, and /iz/.',
        ],
      ),
      for (final b in extraSeedBundles) ...b.units,
    ];
  }

  static List<VocabCategory> seedCategories() {
    return [
      VocabCategory(
        id: 'cat-1a-subjects-sports',
        name: '1A: Subjects & Sports',
        bookName: 'Unit 1A',
        description:
            'Unit 1A (Pages 1–2): School subjects and sports from Tim, Channy, Kosal, and Lynn\'s profiles.',
        coverImagePath: 'assets/starter_images/geography.jpg',
        accessCode: '1111',
        words: [
          VocabWord(
            id: 'w-1a-1',
            word: 'geography',
            phoneticHint: 'Subject (Tim\'s favourite)',
            imagePaths: ['assets/starter_images/geography.jpg'],
          ),
          VocabWord(
            id: 'w-1a-2',
            word: 'science',
            phoneticHint: 'Subject (scceein)',
            imagePaths: ['assets/starter_images/science.jpg'],
          ),
          VocabWord(
            id: 'w-1a-3',
            word: 'maths',
            phoneticHint: 'Subject (Channy & Kosal\'s favourite)',
            imagePaths: ['assets/starter_images/maths.jpg'],
          ),
          VocabWord(
            id: 'w-1a-4',
            word: 'basketball',
            phoneticHint: 'Sport (ktealbasbl)',
            imagePaths: ['assets/starter_images/basketball.jpg'],
          ),
          VocabWord(
            id: 'w-1a-5',
            word: 'badminton',
            phoneticHint: 'Sport (Activity 4 column)',
            imagePaths: ['assets/starter_images/badminton.jpg'],
          ),
          VocabWord(
            id: 'w-1a-6',
            word: 'tennis',
            phoneticHint: 'Sport (Activity 4 column)',
            imagePaths: ['assets/starter_images/tennis.jpg'],
          ),
          VocabWord(
            id: 'w-1a-7',
            word: 'swimming',
            phoneticHint: 'Sport & Leisure Activity',
            imagePaths: ['assets/starter_images/swimming.jpg'],
          ),
        ],
      ),
      VocabCategory(
        id: 'cat-1a-daily-leisure',
        name: '1A: Daily & Leisure Activities',
        bookName: 'Unit 1A',
        description:
            'Unit 1A (Pages 2–3): Leisure activities and daily routines from Activity 4 & 6.',
        coverImagePath: 'assets/starter_images/read_book.jpg',
        accessCode: '1112',
        words: [
          VocabWord(
            id: 'w-1a-8',
            word: 'homework',
            phoneticHint: 'Daily activity (do homework)',
            imagePaths: ['assets/starter_images/homework.jpg'],
          ),
          VocabWord(
            id: 'w-1a-9',
            word: 'read a book',
            phoneticHint: 'Leisure activity',
            imagePaths: ['assets/starter_images/read_book.jpg'],
          ),
          VocabWord(
            id: 'w-1a-10',
            word: 'take a shower',
            phoneticHint: 'Daily activity',
            imagePaths: ['assets/starter_images/take_shower.jpg'],
          ),
          VocabWord(
            id: 'w-1a-11',
            word: 'go to school',
            phoneticHint: 'Daily activity',
            imagePaths: ['assets/starter_images/go_to_school.jpg'],
          ),
          VocabWord(
            id: 'w-1a-12',
            word: 'go for a walk',
            phoneticHint: 'Leisure activity (Channy & Lynn like this)',
            imagePaths: ['assets/starter_images/go_for_walk.jpg'],
          ),
          VocabWord(
            id: 'w-1a-13',
            word: 'play computer games',
            phoneticHint: 'Leisure activity',
            imagePaths: ['assets/starter_images/computer_games.jpg'],
          ),
        ],
      ),
      VocabCategory(
        id: 'cat-1b-pronunciation-verbs',
        name: '1B: /s/, /z/, /iz/ Action Verbs',
        bookName: 'Unit 1B',
        description:
            'Unit 1B (Page 5 Activity 5): Present Simple 3rd-person singular verbs sorted into /s/, /z/, and /iz/ sounds.',
        coverImagePath: 'assets/starter_images/sings.jpg',
        accessCode: '1211',
        words: [
          VocabWord(
            id: 'w-1b-1',
            word: 'sleeps',
            phoneticHint: '/s/ ending sound',
            imagePaths: ['assets/starter_images/sleeps.jpg'],
          ),
          VocabWord(
            id: 'w-1b-2',
            word: 'works',
            phoneticHint: '/s/ ending sound',
            imagePaths: ['assets/starter_images/works.jpg'],
          ),
          VocabWord(
            id: 'w-1b-3',
            word: 'plays',
            phoneticHint: '/z/ ending sound',
            imagePaths: ['assets/starter_images/basketball.jpg'],
          ),
          VocabWord(
            id: 'w-1b-4',
            word: 'remembers',
            phoneticHint: '/z/ ending sound',
            imagePaths: ['assets/starter_images/read_book.jpg'],
          ),
          VocabWord(
            id: 'w-1b-5',
            word: 'drives',
            phoneticHint: '/z/ ending sound',
            imagePaths: ['assets/starter_images/drives.jpg'],
          ),
          VocabWord(
            id: 'w-1b-6',
            word: 'sings',
            phoneticHint: '/z/ ending sound',
            imagePaths: ['assets/starter_images/sings.jpg'],
          ),
          VocabWord(
            id: 'w-1b-7',
            word: 'enjoys',
            phoneticHint: '/z/ ending sound',
            imagePaths: ['assets/starter_images/mothers_day.jpg'],
          ),
          VocabWord(
            id: 'w-1b-8',
            word: 'brushes',
            phoneticHint: '/iz/ ending sound',
            imagePaths: ['assets/starter_images/brushes.jpg'],
          ),
          VocabWord(
            id: 'w-1b-9',
            word: 'watches',
            phoneticHint: '/iz/ ending sound',
            imagePaths: ['assets/starter_images/watches.jpg'],
          ),
          VocabWord(
            id: 'w-1b-10',
            word: 'catches',
            phoneticHint: '/iz/ ending sound',
            imagePaths: ['assets/starter_images/catches.jpg'],
          ),
        ],
      ),
      VocabCategory(
        id: 'cat-1b-celebrations',
        name: '1B: Mother\'s Day & Family Routines',
        bookName: 'Unit 1B',
        description:
            'Unit 1B (Pages 4 & 6): Celebrations, family routines, and Cambodian holidays vocabulary.',
        coverImagePath: 'assets/starter_images/mothers_day.jpg',
        accessCode: '1212',
        words: [
          VocabWord(
            id: 'w-1b-11',
            word: 'flowers',
            phoneticHint: 'Mother\'s Day gift (Rajesh & Anna)',
            imagePaths: ['assets/starter_images/flowers.jpg'],
          ),
          VocabWord(
            id: 'w-1b-12',
            word: 'special cards',
            phoneticHint: 'Lina makes these in Mexico',
            imagePaths: ['assets/starter_images/special_cards.jpg'],
          ),
          VocabWord(
            id: 'w-1b-13',
            word: 'cinema',
            phoneticHint: 'Rajesh goes here after dinner',
            imagePaths: ['assets/starter_images/cinema.jpg'],
          ),
          VocabWord(
            id: 'w-1b-14',
            word: 'exercises',
            phoneticHint: 'My aunt exercises every evening',
            imagePaths: ['assets/starter_images/jogging.jpg'],
          ),
          VocabWord(
            id: 'w-1b-15',
            word: 'jogging',
            phoneticHint: 'Unit 1B Tic-Tac-Toe grid (hate / jogging)',
            imagePaths: ['assets/starter_images/jogging.jpg'],
          ),
        ],
      ),
      for (final b in extraSeedBundles) ...b.categories,
    ];
  }

  /// 2 Parent-Unit Tests per Parent Unit (Units 1–35):
  /// - Unit N — Test 1
  /// - Unit N — Test 2
  /// Each test has 10 Grammar + 10 Vocabulary + 5 Pronunciation = 25 items (50 pts max).
  static List<UnitTestModel> seedUnitTests() {
    return [
      // ==========================================
      // UNIT 1 — TEST 1
      // ==========================================
      UnitTestModel(
        id: 'test_unit_1_1',
        unitId: '1',
        title: 'Unit 1 — Test 1',
        description:
            'Covers Unit 1A & 1B text(Pages 1–6): profiles (Tim, Channy, Kosal, Lynn), good at / not good at + -ing, 4-column vocabulary, Mother\'s Day readings (Rajesh, Anna, Lina), Present Simple, and /s/ - /z/ - /iz/ pronunciation.',
        accessCode: '1011',
        grammarQuestions: [
          TestQuestionItem(
            id: 'g_u1_1_1',
            prompt:
                '1. Kosal likes _______ football with his friends after school. (Page 2 Activity 3)',
            options: ['play', 'plays', 'playing', 'played'],
            correctAnswer: 'playing',
            explanation:
                'After "like / love / hate / good at", we use the -ing form ("playing").',
          ),
          TestQuestionItem(
            id: 'g_u1_1_2',
            prompt:
                '2. What _______ you like doing in your free time? (Page 3 Activity 6B)',
            options: ['do', 'does', 'are', 'is'],
            correctAnswer: 'do',
            explanation:
                'With "you" and a main verb ("like"), Present Simple questions use "do".',
          ),
          TestQuestionItem(
            id: 'g_u1_1_3',
            prompt:
                '3. Rearrange the Page 3 question: sport / good / what / at / are / you / ?',
            options: [
              'What sport are you good at?',
              'What are you sport good at?',
              'Are you what sport good at?',
              'What good sport at are you?'
            ],
            correctAnswer: 'What sport are you good at?',
            explanation:
                'Page 3 Activity 6B #1: "What sport are you good at?"',
          ),
          TestQuestionItem(
            id: 'g_u1_1_4',
            prompt:
                '4. What _______ your mum do every day? (Page 3 Activity 6B #5)',
            options: ['do', 'does', 'is', 'are'],
            correctAnswer: 'does',
            explanation:
                'Activity 6B #5: "What does your mum do every day?" ("your mum" is singular).',
          ),
          TestQuestionItem(
            id: 'g_u1_1_5',
            prompt:
                '5. "Are you good at playing football?" — "No, I _______." (Page 3 Activity 5)',
            options: ['am not', 'don\'t', 'doesn\'t', 'isn\'t'],
            correctAnswer: 'am not',
            explanation:
                'Page 3 Activity 5 speech bubble: "Are you good at playing football?" -> "No, I\'m not."',
          ),
          TestQuestionItem(
            id: 'g_u1_1_6',
            prompt:
                '6. Page 5 Activity 3 Rule: She / He / It / Singular subjects take the _______ of the verb.',
            options: ['s-form', 'base form', '-ing form', 'past form'],
            correctAnswer: 's-form',
            explanation:
                'Page 5 Activity 3: She / He / It / Singular subjects take the "s-form" of the verb.',
          ),
          TestQuestionItem(
            id: 'g_u1_1_7',
            prompt:
                '7. She _______ listening to music in her free time. (Page 5 Activity 4 #1)',
            options: ['enjoys', 'enjoy', 'enjoying', 'to enjoy'],
            correctAnswer: 'enjoys',
            explanation:
                '"She" is a 3rd-person singular subject, so we use "enjoys".',
          ),
          TestQuestionItem(
            id: 'g_u1_1_8',
            prompt:
                '8. His parents _______ eating out in restaurants on weekends. (Page 5 Activity 4 #2)',
            options: ['like', 'likes', 'liking', 'is liking'],
            correctAnswer: 'like',
            explanation:
                '"His parents" is plural, so it takes the base form "like".',
          ),
          TestQuestionItem(
            id: 'g_u1_1_9',
            prompt:
                '9. My aunt _______ every evening to stay healthy. (Page 5 Activity 4 #3)',
            options: ['exercises', 'exercise', 'exercising', 'to exercise'],
            correctAnswer: 'exercises',
            explanation:
                '"My aunt" is singular (She), so it takes "exercises".',
          ),
          TestQuestionItem(
            id: 'g_u1_1_10',
            prompt:
                '10. I _______ my teeth three times a day. (Page 5 Activity 4 #4)',
            options: ['brush', 'brushes', 'brushing', 'brushed'],
            correctAnswer: 'brush',
            explanation:
                'They / We / I / You take the base form of the verb ("brush").',
          ),
        ],
        vocabularyQuestions: [
          TestQuestionItem(
            id: 'v_u1_1_1',
            prompt:
                '1. In Unit 1A Activity 4, which column do "geography", "science", and "maths" belong to?',
            options: [
              'subjects',
              'leisure activities',
              'daily activities',
              'sports'
            ],
            correctAnswer: 'subjects',
            explanation:
                'Page 2 Activity 4: Geography, science, and maths are school subjects.',
          ),
          TestQuestionItem(
            id: 'v_u1_1_2',
            prompt:
                '2. Which word appears in BOTH "leisure activities" and "sports" in Unit 1A Activity 4?',
            options: ['swimming', 'tennis', 'take a shower', 'homework'],
            correctAnswer: 'swimming',
            explanation:
                'Page 2 Activity 4 answer table: "swimming" appears in both leisure activities and sports.',
          ),
          TestQuestionItem(
            id: 'v_u1_1_3',
            prompt:
                '3. Which two Unit 1A sports from Activity 4 are played with a racket?',
            options: [
              'badminton and tennis',
              'basketball and football',
              'swimming and chess',
              'jogging and cycling'
            ],
            correctAnswer: 'badminton and tennis',
            explanation:
                'Page 2 Activity 4 sports column includes badminton and tennis.',
          ),
          TestQuestionItem(
            id: 'v_u1_1_4',
            prompt:
                '4. Which phrase from Unit 1A Activity 4 belongs in the "daily activities" column?',
            options: [
              'take a shower',
              'play computer games',
              'go for a walk',
              'read a book'
            ],
            correctAnswer: 'take a shower',
            explanation:
                'Page 2 Activity 4: "take a shower", "go to school", and "do homework" are daily activities.',
          ),
          TestQuestionItem(
            id: 'v_u1_1_5',
            prompt:
                '5. In Unit 1A (Page 3 Session 2), which word is formed by unscrambling "s c c e e i n"?',
            options: ['science', 'swimming', 'subjects', 'studies'],
            correctAnswer: 'science',
            explanation:
                'Page 3 Session 2 warm-up: "scceein" unscrambles to "science".',
          ),
          TestQuestionItem(
            id: 'v_u1_1_6',
            prompt:
                '6. In Rajesh\'s Mother\'s Day reading (Page 4), where do he and his dad go to buy the ingredients for dinner?',
            options: [
              'to the market',
              'to the cinema',
              'to school',
              'to the park'
            ],
            correctAnswer: 'to the market',
            explanation:
                'Page 4 Reading (Rajesh): "Then my dad and I go to the market to buy the ingredients."',
          ),
          TestQuestionItem(
            id: 'v_u1_1_7',
            prompt:
                '7. When does Anna\'s family celebrate Mother\'s Day in the UK? (Page 4)',
            options: [
              'On the fourth Sunday of March',
              'On May 10th',
              'On the second Sunday of May',
              'During Khmer New Year'
            ],
            correctAnswer: 'On the fourth Sunday of March',
            explanation:
                'Page 4 Reading (Anna): "...in the UK, we celebrate on the fourth Sunday of March."',
          ),
          TestQuestionItem(
            id: 'v_u1_1_8',
            prompt:
                '8. In Rajesh\'s Mother\'s Day reading (Page 4), who chooses the special dish for dinner?',
            options: [
              'his mum',
              'his dad',
              'his little brother',
              'his grandma'
            ],
            correctAnswer: 'his mum',
            explanation:
                'Page 4 Reading (Rajesh): "Then we cook them a delicious meal. My mum chooses the dish."',
          ),
          TestQuestionItem(
            id: 'v_u1_1_9',
            prompt:
                '9. Which ending sound column (/s/, /z/, or /iz/) do "brushes", "watches", and "catches" belong to? (Page 5 Activity 5)',
            options: ['/iz/', '/s/', '/z/', '/t/'],
            correctAnswer: '/iz/',
            explanation:
                'Page 5 Activity 5 Audioscript: /iz/ — brushes, watches, catches.',
          ),
          TestQuestionItem(
            id: 'v_u1_1_10',
            prompt:
                '10. Which Cambodian holiday is used in the Page 6 Activity 6A example: "My grandpa sleeps all day during _______"?',
            options: [
              'Khmer New Year',
              'Halloween',
              'Thanksgiving',
              'Mother\'s Day'
            ],
            correctAnswer: 'Khmer New Year',
            explanation:
                'Page 6 Activity 6A Example: "My grandpa sleeps all day during Khmer New Year."',
          ),
        ],
        pronunciationWords: [
          VocabWord(
            id: 'p_u1_1_1',
            word: 'geography',
            phoneticHint: 'School subject (Unit 1A Pages 1–2)',
            imagePaths: ['assets/starter_images/geography.jpg'],
          ),
          VocabWord(
            id: 'p_u1_1_2',
            word: 'swimming',
            phoneticHint: 'Sport & leisure activity (Unit 1A Page 2)',
            imagePaths: ['assets/starter_images/swimming.jpg'],
          ),
          VocabWord(
            id: 'p_u1_1_3',
            word: 'sleeps',
            phoneticHint: 'Pronounce with /s/ ending (Unit 1B Page 5)',
            imagePaths: ['assets/starter_images/sleeps.jpg'],
          ),
          VocabWord(
            id: 'p_u1_1_4',
            word: 'brushes',
            phoneticHint: 'Pronounce with /iz/ ending (Unit 1B Page 5)',
            imagePaths: ['assets/starter_images/brushes.jpg'],
          ),
          VocabWord(
            id: 'p_u1_1_5',
            word: 'drives',
            phoneticHint: 'Pronounce with /z/ ending (Unit 1B Page 5)',
            imagePaths: ['assets/starter_images/drives.jpg'],
          ),
        ],
      ),

      // ==========================================
      // UNIT 1 — TEST 2
      // ==========================================
      UnitTestModel(
        id: 'test_unit_1_2',
        unitId: '1',
        title: 'Unit 1 — Test 2',
        description:
            'Extension test for Unit 1: tests Unit 1 grammar (good at / enjoy + -ing, Wh-questions, Present Simple -s/-es) and Unit 1 vocabulary in 100% fresh non-book sentences and contexts.',
        accessCode: '1021',
        grammarQuestions: [
          TestQuestionItem(
            id: 'g_u1_2_1',
            prompt:
                '1. Although Piseth practises every weekend, he still isn\'t very good at _______ chess against his older cousin.',
            options: ['play', 'plays', 'playing', 'played'],
            correctAnswer: 'playing',
            explanation:
                'After "good at / not good at", we always use the -ing form of the verb ("playing").',
          ),
          TestQuestionItem(
            id: 'g_u1_2_2',
            prompt:
                '2. Choose the grammatically correct Wh-question to ask a new classmate about their family\'s daily routine:',
            options: [
              'What time does your elder brother leave for school?',
              'What time your elder brother leaves for school?',
              'Does what time your elder brother leave for school?',
              'What time do your elder brother leaves for school?'
            ],
            correctAnswer:
                'What time does your elder brother leave for school?',
            explanation:
                'Present Simple Wh-question order: Question phrase + does + singular subject + base verb.',
          ),
          TestQuestionItem(
            id: 'g_u1_2_3',
            prompt:
                '3. Sreyneang really enjoys _______ science books, even though she is not good at _______ lab experiments.',
            options: [
              'read / do',
              'reading / doing',
              'reading / do',
              'to read / doing'
            ],
            correctAnswer: 'reading / doing',
            explanation:
                'Both "enjoy" and "good at / not good at" are followed by the -ing form ("reading / doing").',
          ),
          TestQuestionItem(
            id: 'g_u1_2_4',
            prompt:
                '4. Every weekday, my cousin Dara _______ the morning bus, while his sisters _______ their bicycles to school.',
            options: [
              'catch / rides',
              'catches / ride',
              'catches / rides',
              'catching / riding'
            ],
            correctAnswer: 'catches / ride',
            explanation:
                'Singular subject "Dara" takes the -es form ("catches"), while plural "his sisters" takes the base form ("ride").',
          ),
          TestQuestionItem(
            id: 'g_u1_2_5',
            prompt:
                '5. My uncle Bora _______ like eating hamburgers or French fries because he prefers healthy home-cooked meals.',
            options: ['don\'t', 'isn\'t', 'doesn\'t', 'not'],
            correctAnswer: 'doesn\'t',
            explanation:
                'With a 3rd-person singular subject ("My uncle Bora") and base verb ("like"), Present Simple negative uses "doesn\'t".',
          ),
          TestQuestionItem(
            id: 'g_u1_2_6',
            prompt:
                '6. Rearrange into a correct question: subjects / school / which / good / sister / is / your / at / ?',
            options: [
              'Which school subjects is your sister good at?',
              'Which is your sister school subjects good at?',
              'Is your sister which school subjects good at?',
              'Which school subjects your sister is good at?'
            ],
            correctAnswer: 'Which school subjects is your sister good at?',
            explanation:
                'Question phrase ("Which school subjects") + is + subject ("your sister") + good at?',
          ),
          TestQuestionItem(
            id: 'g_u1_2_7',
            prompt:
                '7. Choose the sentence with the correct Present Simple verb forms:',
            options: [
              'Vicheka always brushes his teeth and takes a shower before breakfast.',
              'Vicheka always brush his teeth and take a shower before breakfast.',
              'Vicheka always brushs his teeth and takes a shower before breakfast.',
              'Vicheka always brushing his teeth and taking a shower before breakfast.'
            ],
            correctAnswer:
                'Vicheka always brushes his teeth and takes a shower before breakfast.',
            explanation:
                'Singular subject "Vicheka" requires the 3rd-person singular forms "brushes" (-sh + -es) and "takes".',
          ),
          TestQuestionItem(
            id: 'g_u1_2_8',
            prompt:
                '8. Both of my neighbours hate _______ in the rain, so they exercise indoors during the wet season.',
            options: ['jog', 'jogs', 'jogged', 'jogging'],
            correctAnswer: 'jogging',
            explanation:
                'After "hate / like / love / don\'t like", we use the -ing form ("jogging").',
          ),
          TestQuestionItem(
            id: 'g_u1_2_9',
            prompt:
                '9. During national holidays, my grandparents _______ in the countryside and _______ our whole family for dinner.',
            options: [
              'stays / invites',
              'stay / invites',
              'stay / invite',
              'staying / inviting'
            ],
            correctAnswer: 'stay / invite',
            explanation:
                'Plural subject "my grandparents" (They) takes the base form for both verbs ("stay / invite").',
          ),
          TestQuestionItem(
            id: 'g_u1_2_10',
            prompt:
                '10. "Does your best friend play badminton at the sports centre on Saturdays?" — "Yes, she _______; we often play doubles together."',
            options: ['does', 'is', 'do', 'has'],
            correctAnswer: 'does',
            explanation:
                'A Present Simple question beginning with "Does she..." takes the short positive answer "Yes, she does."',
          ),
        ],
        vocabularyQuestions: [
          TestQuestionItem(
            id: 'v_u1_2_1',
            prompt:
                '1. Borey loves studying maps, rivers, and how people live in different countries. Which school subject is he most interested in?',
            options: ['geography', 'maths', 'physics', 'chess'],
            correctAnswer: 'geography',
            explanation:
                'Geography is the school subject that studies countries, maps, rivers, and people around the world.',
          ),
          TestQuestionItem(
            id: 'v_u1_2_2',
            prompt:
                '2. After finishing two hours of difficult _______ in the evening, Sophea relaxes by reading a novel.',
            options: ['homework', 'badminton', 'picnic', 'cinema'],
            correctAnswer: 'homework',
            explanation:
                'Students do "homework" in the evening after school.',
          ),
          TestQuestionItem(
            id: 'v_u1_2_3',
            prompt:
                '3. When our family has a seaside picnic in Kep, we always buy fresh seafood to make _______ over a charcoal fire.',
            options: [
              'grilled squid',
              'French fries',
              'special cards',
              'computer games'
            ],
            correctAnswer: 'grilled squid',
            explanation:
                '"Grilled squid" is a popular seafood dish enjoyed at a picnic or after swimming.',
          ),
          TestQuestionItem(
            id: 'v_u1_2_4',
            prompt:
                '4. Every Sunday morning, my parents put on their running shoes and go _______ around the park for forty minutes.',
            options: ['jogging', 'swimming', 'cooking', 'sleeping'],
            correctAnswer: 'jogging',
            explanation:
                'Running at a steady, gentle pace for exercise in a park is called "jogging".',
          ),
          TestQuestionItem(
            id: 'v_u1_2_5',
            prompt:
                '5. Before the school festival begins, the students practise their songs and dances so their _______ on stage will go smoothly.',
            options: [
              'performances',
              'ingredients',
              'subjects',
              'vegetables'
            ],
            correctAnswer: 'performances',
            explanation:
                'Singing and dancing shows presented on stage for an audience are "performances".',
          ),
          TestQuestionItem(
            id: 'v_u1_2_6',
            prompt:
                '6. Before cooking a special meal for a family celebration, my father goes to the morning market to buy fresh _______.',
            options: ['ingredients', 'presents', 'rackets', 'timetables'],
            correctAnswer: 'ingredients',
            explanation:
                '"Ingredients" are the different food items needed to cook a dish.',
          ),
          TestQuestionItem(
            id: 'v_u1_2_7',
            prompt:
                '7. Which leisure activity is a quiet two-player board game where you move kings, queens, and knights across sixty-four squares?',
            options: [
              'playing chess',
              'playing tennis',
              'playing basketball',
              'going swimming'
            ],
            correctAnswer: 'playing chess',
            explanation:
                '"Playing chess" is a two-player strategy board game.',
          ),
          TestQuestionItem(
            id: 'v_u1_2_8',
            prompt:
                '8. In the sentence "My elder brother watches a movie and catches the last bus home," which ending sound do both verbs share?',
            options: ['/iz/', '/s/', '/z/', '/t/'],
            correctAnswer: '/iz/',
            explanation:
                'Both "watches" (-ch + -es) and "catches" (-ch + -es) end with the /iz/ sound.',
          ),
          TestQuestionItem(
            id: 'v_u1_2_9',
            prompt:
                '9. In the sentence "Grandpa remembers old stories and sings traditional songs," which ending sound do "remembers" and "sings" share?',
            options: ['/z/', '/s/', '/iz/', '/d/'],
            correctAnswer: '/z/',
            explanation:
                'Both "remembers" and "sings" end in voiced sounds and belong to the /z/ pronunciation group.',
          ),
          TestQuestionItem(
            id: 'v_u1_2_10',
            prompt:
                '10. Instead of buying a gift at a shop, Nary folded colourful paper and wrote a warm message to make _______ for her mother.',
            options: [
              'special cards',
              'computer games',
              'school subjects',
              'fried dishes'
            ],
            correctAnswer: 'special cards',
            explanation:
                'Handmade greeting cards for Mother\'s Day or birthdays are "special cards".',
          ),
        ],
        pronunciationWords: [
          VocabWord(
            id: 'p_u1_2_1',
            word: 'science',
            phoneticHint: 'School subject (Unit 1A)',
            imagePaths: ['assets/starter_images/science.jpg'],
          ),
          VocabWord(
            id: 'p_u1_2_2',
            word: 'basketball',
            phoneticHint: 'Team sport (Unit 1A)',
            imagePaths: ['assets/starter_images/basketball.jpg'],
          ),
          VocabWord(
            id: 'p_u1_2_3',
            word: 'works',
            phoneticHint: 'Pronounce with /s/ ending (Unit 1B)',
            imagePaths: ['assets/starter_images/works.jpg'],
          ),
          VocabWord(
            id: 'p_u1_2_4',
            word: 'watches',
            phoneticHint: 'Pronounce with /iz/ ending (Unit 1B)',
            imagePaths: ['assets/starter_images/watches.jpg'],
          ),
          VocabWord(
            id: 'p_u1_2_5',
            word: 'remembers',
            phoneticHint: 'Pronounce with /z/ ending (Unit 1B)',
            imagePaths: ['assets/starter_images/read_book.jpg'],
          ),
        ],
      ),
      for (final b in extraSeedBundles) ...b.unitTests,
    ];
  }

  static List<String> seedClassRoster() {
    return const [];
  }

  /// Read-Along Reading Passages from the PDF book:
  /// - Unit 1A (Page 2 Activity 3): The two readings about Kosal and Lynn
  /// - Unit 1B (Page 4 Activity 2A): Mother's Day readings about Rajesh, Anna, and Lina
  static List<ReadAlongPassageModel> seedReadAlongPassages() {
    return [
      ReadAlongPassageModel(
        id: 'read_1a_kosal',
        unitId: '1A',
        title: 'Unit 1A Reading 1: Kosal (Page 2 Activity 3)',
        characterName: 'Kosal',
        passageText:
            'Hi! I\'m Kosal. My favourite subject is Maths, but honestly, I enjoy studying all subjects. '
            'I like being in school. I also like playing football but my friend Tim is much better than me. '
            'I play chess with my sister whenever we are free. I like cooking too. '
            'I often help my mum cook our dinner. Sometimes, I prepare breakfast for the entire family.',
        maxPoints: 10,
      ),
      ReadAlongPassageModel(
        id: 'read_1a_lynn',
        unitId: '1A',
        title: 'Unit 1A Reading 2: Lynn (Page 2 Activity 3)',
        characterName: 'Lynn',
        passageText:
            'Hello! My name\'s Lynn. I like going for a walk with my mum and dad. '
            'My favourite food is grilled squid. I love having it especially when we have a picnic or go swimming. '
            'I like history. I enjoy learning about great people and past events. '
            'I like football and basketball but I can\'t play either.',
        maxPoints: 10,
      ),
      ReadAlongPassageModel(
        id: 'read_1b_rajesh',
        unitId: '1B',
        title: 'Unit 1B Reading 1: Rajesh from India (Page 4 Activity 2A)',
        characterName: 'Rajesh',
        passageText:
            'Hi! I\'m Rajesh! I come from India. On Mother\'s Day, we usually give our mothers cards and flowers. '
            'Then we cook them a delicious meal. My mum chooses the dish. '
            'Then my dad and I go to the market to buy the ingredients. Sometimes my little brother helps us cook too. '
            'Then after dinner, we go to the cinema. There\'s always a good movie to watch and my mum likes going to the cinema too.',
        maxPoints: 10,
      ),
      ReadAlongPassageModel(
        id: 'read_1b_anna',
        unitId: '1B',
        title: 'Unit 1B Reading 2: Anna from the UK (Page 4 Activity 2A)',
        characterName: 'Anna',
        passageText:
            'Hi! I\'m Anna from the UK. Mother\'s Day is often celebrated on the second Sunday of May, '
            'but in the UK, we celebrate on the fourth Sunday of March. '
            'We also buy our mums flowers and cards. Sometimes, we buy them presents too. '
            'I always get my mum a present. My brother and I save money to buy her favourite books.',
        maxPoints: 10,
      ),
      ReadAlongPassageModel(
        id: 'read_1b_lina',
        unitId: '1B',
        title: 'Unit 1B Reading 3: Lina from Mexico (Page 4 Activity 2A)',
        characterName: 'Lina',
        passageText:
            'Hello! I\'m Lina from Mexico. On Mother\'s Day in Mexico, we make special cards for our mums. '
            'Our school organizes performances and invites our mothers to see us perform. '
            'We often sing and dance with our mums. It\'s always a fun day!',
        maxPoints: 10,
      ),
      for (final b in extraSeedBundles) ...b.readAlongPassages,
    ];
  }
}
