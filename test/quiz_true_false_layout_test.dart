import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/data/unit2_seed_data.dart';
import 'package:vocab_teacher_app/data/unit3_seed_data.dart';
import 'package:vocab_teacher_app/data/unit4_seed_data.dart';
import 'package:vocab_teacher_app/data/unit5_seed_data.dart';
import 'package:vocab_teacher_app/data/unit6_to_8_seed_data.dart';
import 'package:vocab_teacher_app/data/unit9_to_10_seed_data.dart';
import 'package:vocab_teacher_app/data/unit11_to_13_seed_data.dart';
import 'package:vocab_teacher_app/data/unit14_to_15_seed_data.dart';
import 'package:vocab_teacher_app/data/unit16_to_20_seed_data.dart';
import 'package:vocab_teacher_app/data/unit21_to_23_seed_data.dart';
import 'package:vocab_teacher_app/data/unit24_to_25_seed_data.dart';
import 'package:vocab_teacher_app/data/unit26_to_28_seed_data.dart';
import 'package:vocab_teacher_app/data/unit29_to_30_seed_data.dart';
import 'package:vocab_teacher_app/data/unit31_to_35_seed_data.dart';
import 'package:vocab_teacher_app/screens/unit_data_games.dart';

Widget _wrapScreen(Widget child) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: child,
  );
}

Future<void> _tapTextAndPump(WidgetTester tester, String text) async {
  final finder = find.text(text);
  expect(finder, findsOneWidget);
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pump();
}

void main() {
  test(
      'game_5b_2, game_4a_2, game_9a_2, and game_21b_2 have zero [True, False] reading recall items',
      () {
    for (final spec in [
      kUnit5SeedBundle.gameSpecsById['game_5b_2']! as QuizDetectiveGameSpec,
      kUnit4SeedBundle.gameSpecsById['game_4a_2']! as QuizDetectiveGameSpec,
      kUnit9To10SeedBundle.gameSpecsById['game_9a_2']! as QuizDetectiveGameSpec,
      kUnit21To23SeedBundle.gameSpecsById['game_21b_2']!
          as QuizDetectiveGameSpec,
    ]) {
      expect(spec.referenceImageAsset, isNull);
      for (final item in spec.items) {
        final lowerChoices = item.choices.map((c) => c.trim().toLowerCase());
        final isBareTf = lowerChoices.length == 2 &&
            lowerChoices.contains('true') &&
            lowerChoices.contains('false');
        expect(
          isBareTf,
          isFalse,
          reason:
              'Unexpected bare True/False reading recall item in ${spec.title}: ${item.question}',
        );
        expect(item.question.contains('True or False?'), isFalse);
        expect(item.question.contains('True (✓) or False (✗)'), isFalse);
      }
    }
  });

  testWidgets(
      'Unit 5B game_5b_2 uses should/shouldn\'t pagoda rules and World Etiquette with 0 images',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final spec =
        kUnit5SeedBundle.gameSpecsById['game_5b_2']! as QuizDetectiveGameSpec;

    await tester.pumpWidget(
      _wrapScreen(
        DataQuizDetectiveGameScreen(
          gameId: 'game_5b_2',
          spec: spec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (_, __) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('should / shouldn\'t'), findsOneWidget);
    expect(find.text(spec.instructions!), findsNothing);

    // Q1..Q5 (should / shouldn't pagoda rules, 0 images each)
    for (int i = 0; i < 5; i++) {
      final item = spec.items[i];
      expect(find.text(item.question), findsOneWidget);
      expect(find.byType(Image), findsNothing);
      await _tapTextAndPump(tester, item.choices[item.correctIndex]);
      expect(find.text('✓ Correct!'), findsOneWidget);
      await _tapTextAndPump(tester, 'Next Question');
    }

    // Q6 (World Etiquette — Korea) is pure fill-in-the-blank text with 0 images
    expect(
      find.text('6. In Korea, you _______ someone\'s name with red ink.'),
      findsOneWidget,
    );
    expect(find.byType(Image), findsNothing);
  });

  testWidgets(
      'Unit 4A game_4a_2 renders Classroom Rules & Modals Quiz with 0 images and minimal clue chip',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final spec =
        kUnit4SeedBundle.gameSpecsById['game_4a_2']! as QuizDetectiveGameSpec;

    await tester.pumpWidget(
      _wrapScreen(
        DataQuizDetectiveGameScreen(
          gameId: 'game_4a_2',
          spec: spec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (_, __) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('can / must / have to'), findsOneWidget);
    expect(find.text(spec.instructions!), findsNothing);
    expect(find.text(spec.items.first.question), findsOneWidget);
    expect(find.byType(Image), findsNothing);

    await _tapTextAndPump(
      tester,
      spec.items.first.choices[spec.items.first.correctIndex],
    );
    expect(find.text('✓ Correct!'), findsOneWidget);
    await _tapTextAndPump(tester, 'Next Question');
    expect(find.text(spec.items[1].question), findsOneWidget);
    expect(find.byType(Image), findsNothing);
  });

  testWidgets(
      'Unit 9A game_9a_2 shows 1 image on picture items and 0 images on vocabulary fill-in-the-blank items',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final spec = kUnit9To10SeedBundle.gameSpecsById['game_9a_2']!
        as QuizDetectiveGameSpec;

    await tester.pumpWidget(
      _wrapScreen(
        DataQuizDetectiveGameScreen(
          gameId: 'game_9a_2',
          spec: spec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (_, __) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('-ed / -ing Adjectives'), findsOneWidget);

    // Items 0..4 are picture questions -> 1 image each
    for (int i = 0; i < 5; i++) {
      final item = spec.items[i];
      expect(find.byType(Image), findsOneWidget);
      await _tapTextAndPump(tester, item.choices[item.correctIndex]);
      expect(find.text('✓ Correct!'), findsOneWidget);
      await _tapTextAndPump(tester, 'Next Question');
    }

    // Items 5..7 are self-contained environmental vocabulary items -> 0 images
    for (int i = 5; i < 8; i++) {
      final item = spec.items[i];
      expect(find.text(item.question), findsOneWidget);
      expect(find.byType(Image), findsNothing);
      await _tapTextAndPump(tester, item.choices[item.correctIndex]);
      expect(find.text('✓ Correct!'), findsOneWidget);
      await _tapTextAndPump(tester, 'Next Question');
    }
  });

  testWidgets(
      'Unit 21B game_21b_2 renders Past Simple grammar items cleanly with 0 images',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final spec = kUnit21To23SeedBundle.gameSpecsById['game_21b_2']!
        as QuizDetectiveGameSpec;

    await tester.pumpWidget(
      _wrapScreen(
        DataQuizDetectiveGameScreen(
          gameId: 'game_21b_2',
          spec: spec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (_, __) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Past Simple'), findsOneWidget);
    expect(find.byType(Image), findsNothing);
    await _tapTextAndPump(
      tester,
      spec.items[0].choices[spec.items[0].correctIndex],
    );
    await _tapTextAndPump(tester, 'Next Question');

    expect(find.byType(Image), findsNothing);
    await _tapTextAndPump(
      tester,
      spec.items[1].choices[spec.items[1].correctIndex],
    );
    await _tapTextAndPump(tester, 'Next Question');

    // Item 2 & 3: self-contained Past Simple grammar/vocabulary items, 0 images
    expect(find.text(spec.items[2].question), findsOneWidget);
    expect(find.byType(Image), findsNothing);
    await _tapTextAndPump(
      tester,
      spec.items[2].choices[spec.items[2].correctIndex],
    );
    await _tapTextAndPump(tester, 'Next Question');

    expect(find.text(spec.items[3].question), findsOneWidget);
    expect(find.byType(Image), findsNothing);
  });

  testWidgets(
      'Unit 5B game_5b_3 shows minimal should/shouldn\'t chip, hides Listen before solving, and reveals ✓ Correct! + Listen + Next Sentence after solving',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final spec = kUnit5SeedBundle.gameSpecsById['game_5b_3']!
        as SentenceBuilderGameSpec;

    await tester.pumpWidget(
      _wrapScreen(
        DataSentenceBuilderGameScreen(
          gameId: 'game_5b_3',
          spec: spec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (_, __) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Minimal grammar clue chip only (no verbose instructions paragraph)
    expect(find.text('should / shouldn\'t'), findsOneWidget);
    expect(find.text(spec.instructions!), findsNothing);

    // Listen button must NOT appear before solving
    expect(find.text('Listen'), findsNothing);

    // Tap tiles in exact order for item 0:
    // "You should bow politely when you greet elders."
    final orderedTiles = [
      'You',
      'should',
      'bow',
      'politely',
      'when',
      'you',
      'greet',
      'elders.',
    ];
    for (final tile in orderedTiles) {
      await _tapTextAndPump(tester, tile);
    }

    await _tapTextAndPump(tester, 'Check Sentence ✓');

    expect(
      find.text('✓ Correct! "You should bow politely when you greet elders."'),
      findsOneWidget,
    );
    expect(find.text('Listen'), findsOneWidget);
    expect(find.text('Next Sentence'), findsOneWidget);
  });

  testWidgets(
      'Unit 5B game_5b_4 hides top picture & letter blanks, reveals picture on Hint, supports tappable letter boxes, and shows ✓ Correct! + Next Word',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final spec = kUnit5SeedBundle.gameSpecsById['game_5b_4']!
        as WordScrambleGameSpec;

    await tester.pumpWidget(
      _wrapScreen(
        DataWordScrambleGameScreen(
          gameId: 'game_5b_4',
          spec: spec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (_, __) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Initially no top picture and no letter-blank hint text
    expect(find.byType(Image), findsNothing);
    expect(find.textContaining('a _ c _ s _ o _ s'), findsNothing);
    expect(find.text('Vocabulary'), findsOneWidget);
    expect(find.text(spec.instructions!), findsNothing);

    // Tapping Hint reveals only the picture (no letter-blank text)
    await _tapTextAndPump(tester, 'Hint');
    expect(find.byType(Image), findsOneWidget);
    expect(find.textContaining('a _ c _ s _ o _ s'), findsNothing);

    // Locate the answer slot row (9 letter boxes for 'ancestors')
    final targetLength = spec.items.first.targetWord.length;
    final slotRowFinder = find.byWidgetPredicate((w) {
      return w is Row && w.children.whereType<Container>().length == targetLength;
    });
    expect(slotRowFinder, findsOneWidget);

    final firstSlotContainer = find
        .descendant(of: slotRowFinder, matching: find.byType(Container))
        .first;
    await tester.ensureVisible(firstSlotContainer);
    await tester.tap(firstSlotContainer);
    await tester.pump();

    // TextField now has focus so typing into it updates the boxes & submits
    final textFieldFinder = find.byType(TextField);
    expect(textFieldFinder, findsOneWidget);
    final editableText = tester.widget<EditableText>(
      find.descendant(of: textFieldFinder, matching: find.byType(EditableText)),
    );
    expect(editableText.focusNode.hasFocus, isTrue);

    await tester.enterText(textFieldFinder, 'ab');
    await tester.pump();
    final secondSlotContainer = find
        .descendant(of: slotRowFinder, matching: find.byType(Container))
        .at(1);
    await tester.tap(secondSlotContainer);
    await tester.pump();
    expect(editableText.controller.text, 'a');

    await tester.enterText(textFieldFinder, 'ancestors');
    await tester.pump();
    await _tapTextAndPump(tester, 'Check ✓');

    expect(find.text('✓ Correct! "ancestors"'), findsOneWidget);
    expect(find.text('Next Word'), findsOneWidget);
  });

  testWidgets(
      'Defense-in-depth suppresses duplicate images and strips True/False prefixes/suffixes at runtime',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    const syntheticSpec = QuizDetectiveGameSpec(
      title: 'Synthetic Defense Test',
      subtitle: 'Test',
      referenceImageAsset: 'assets/starter_images/u5_pagoda.jpg',
      items: [
        QuizDetectiveItem(
          clueText: 'Clue 1',
          promptImageAsset: 'assets/starter_images/u5_pagoda.jpg',
          question: '1. True (✓) or False (✗): "Sample pagoda statement."',
          choices: ['✓ True — Yes', '✗ False — No'],
          correctIndex: 0,
          explanation: 'Exp 1',
        ),
        QuizDetectiveItem(
          clueText: 'Clue 2',
          promptImageAsset: 'assets/starter_images/u9a_1.jpg',
          question: 'True or False? "Sample rainforest statement."',
          choices: ['True', 'False'],
          correctIndex: 0,
          explanation: 'Exp 2',
        ),
        QuizDetectiveItem(
          clueText: 'Clue 3',
          promptImageAsset: 'assets/starter_images/u21b_2.jpg',
          question: '"Sample Chenla statement." — True or False?',
          choices: ['False — Correction', 'True — Claim'],
          correctIndex: 0,
          explanation: 'Exp 3',
        ),
        QuizDetectiveItem(
          clueText: 'Clue 4',
          promptImageAsset: 'assets/starter_images/u5_world_customs.jpg',
          question: '4. Regular MCQ with item image and spec reference image.',
          choices: ['Option A', 'Option B'],
          correctIndex: 0,
          explanation: 'Exp 4',
        ),
      ],
    );

    await tester.pumpWidget(
      _wrapScreen(
        DataQuizDetectiveGameScreen(
          gameId: 'game_5b_2',
          spec: syntheticSpec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (_, __) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('1. Sample pagoda statement.'), findsOneWidget);
    expect(find.textContaining('True (✓)'), findsNothing);
    expect(find.byType(Image), findsNothing);
    await _tapTextAndPump(tester, '✓ True — Yes');
    await _tapTextAndPump(tester, 'Next Question');

    expect(find.text('Sample rainforest statement.'), findsOneWidget);
    expect(find.textContaining('True or False?'), findsNothing);
    expect(find.byType(Image), findsNothing);
    await _tapTextAndPump(tester, 'True');
    await _tapTextAndPump(tester, 'Next Question');

    expect(find.text('Sample Chenla statement.'), findsOneWidget);
    expect(find.textContaining('True or False?'), findsNothing);
    expect(find.byType(Image), findsNothing);
    await _tapTextAndPump(tester, 'False — Correction');
    await _tapTextAndPump(tester, 'Next Question');

    // Regular MCQ suppresses spec.referenceImageAsset when promptImageAsset is set -> 1 image!
    expect(
      find.text('4. Regular MCQ with item image and spec reference image.'),
      findsOneWidget,
    );
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets(
      'Unit 4B game_4b_2 has referenceImageAsset == null and renders 0 Image widgets',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final spec =
        kUnit4SeedBundle.gameSpecsById['game_4b_2']! as QuizDetectiveGameSpec;
    expect(spec.referenceImageAsset, isNull);

    await tester.pumpWidget(
      _wrapScreen(
        DataQuizDetectiveGameScreen(
          gameId: 'game_4b_2',
          spec: spec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (_, __) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('bus station'), findsOneWidget);
    expect(find.byType(Image), findsNothing);
  });

  testWidgets(
      'Unit 3A game_3a_2 still renders its matching unit3a_page1.png Image widget',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final spec =
        kUnit3SeedBundle.gameSpecsById['game_3a_2']! as QuizDetectiveGameSpec;

    await tester.pumpWidget(
      _wrapScreen(
        DataQuizDetectiveGameScreen(
          gameId: 'game_3a_2',
          spec: spec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (_, __) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    final imageFinder = find.byType(Image);
    expect(imageFinder, findsOneWidget);
    final imageWidget = tester.widget<Image>(imageFinder);
    expect(
      imageWidget.image,
      isA<AssetImage>().having(
        (img) => img.assetName,
        'assetName',
        'assets/book_pages/unit3a_page1.png',
      ),
    );
  });

  test(
      'All UnitSeedBundle QuizDetectiveGameSpecs across lib/data/ have zero referenceImageAsset banners',
      () {
    final allBundles = [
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

    int quizDetectiveCount = 0;
    int nonNullRefImageCount = 0;

    for (final bundle in allBundles) {
      for (final entry in bundle.gameSpecsById.entries) {
        final spec = entry.value;
        if (spec is QuizDetectiveGameSpec) {
          quizDetectiveCount++;
          if (spec.referenceImageAsset != null) {
            nonNullRefImageCount++;
          }
          expect(
            spec.referenceImageAsset,
            isNull,
            reason:
                '${entry.key} still has referenceImageAsset: ${spec.referenceImageAsset}',
          );
        }
      }
    }

    expect(quizDetectiveCount, greaterThan(0));
    expect(nonNullRefImageCount, 0);
  });

  testWidgets(
      'DataWordScrambleGameScreen Classic Letter Rack scores 1st attempt only, retries 1/3 and 2/3, and reveals on 3rd wrong',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    int? finalScore;
    const spec = WordScrambleGameSpec(
      title: 'Rack Scoring Test',
      subtitle: 'Unscramble',
      items: [
        WordScrambleItem(targetWord: 'cat', clue: 'Feline pet'),
        WordScrambleItem(targetWord: 'dog', clue: 'Canine pet'),
        WordScrambleItem(targetWord: 'sun', clue: 'Bright star'),
      ],
    );

    // game_5b_4 uses classicLetterRack
    await tester.pumpWidget(
      _wrapScreen(
        DataWordScrambleGameScreen(
          gameId: 'game_5b_4',
          spec: spec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (s, m) => finalScore = s,
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Item 1 ('cat'): wrong 1st -> 1/3, solve 2nd -> 0 pts
    await tester.enterText(find.byType(TextField), 'tac');
    await _tapTextAndPump(tester, 'Check ✓');
    expect(
      find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    expect(find.text('✗ Answer: "cat"'), findsNothing);
    expect(find.text('Next Word'), findsNothing);
    expect(find.text('Score: 0'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'cat');
    await _tapTextAndPump(tester, 'Check ✓');
    expect(
      find.text('✓ Correct! "cat" (0 pts — 1st attempt only)'),
      findsOneWidget,
    );
    expect(find.text('Score: 0'), findsOneWidget);
    await _tapTextAndPump(tester, 'Next Word');

    // Item 2 ('dog'): 1st attempt right -> +1 score
    await tester.enterText(find.byType(TextField), 'dog');
    await _tapTextAndPump(tester, 'Check ✓');
    expect(find.text('✓ Correct! "dog"'), findsOneWidget);
    expect(find.text('Score: 1'), findsOneWidget);
    await _tapTextAndPump(tester, 'Next Word');

    // Item 3 ('sun'): 3 wrong attempts -> 1/3, 2/3, then reveal on 3rd wrong
    await tester.enterText(find.byType(TextField), 'nus');
    await _tapTextAndPump(tester, 'Check ✓');
    expect(
      find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    expect(find.text('✗ Answer: "sun"'), findsNothing);

    await tester.enterText(find.byType(TextField), 'uns');
    await _tapTextAndPump(tester, 'Check ✓');
    expect(
      find.text('✗ Incorrect (Attempt 2/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    expect(find.text('✗ Answer: "sun"'), findsNothing);

    await tester.enterText(find.byType(TextField), 'snu');
    await _tapTextAndPump(tester, 'Check ✓');
    expect(find.text('✗ Answer: "sun"'), findsOneWidget);
    expect(find.text('Score: 1'), findsOneWidget);
    expect(find.text('See Final Score'), findsOneWidget);

    await _tapTextAndPump(tester, 'See Final Score');
    await tester.pumpAndSettle();
    expect(finalScore, 1);
  });

  testWidgets(
      'DataWordScrambleGameScreen Safe-Dial (_kMaxVaultStrikes = 3) awards +1 only with 0 wrong letters, 0 pts with 1-2 misses, and reveals on 3 misses',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    int? finalScore;
    const spec = WordScrambleGameSpec(
      title: 'Safe Dial Test',
      subtitle: 'Crack the code',
      items: [
        WordScrambleItem(targetWord: 'cat', clue: 'Meow'),
        WordScrambleItem(targetWord: 'dog', clue: 'Bark'),
        WordScrambleItem(targetWord: 'sun', clue: 'Sky star'),
      ],
    );

    // game_1a_4 uses safeDialCodeGuesser
    await tester.pumpWidget(
      _wrapScreen(
        DataWordScrambleGameScreen(
          gameId: 'game_1a_4',
          spec: spec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (s, m) => finalScore = s,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('VAULT DIAL • 3 tries left'), findsOneWidget);

    // Item 1 ('cat'): 0 wrong letters -> +1 score
    for (final ch in ['c', 'a', 't']) {
      await _tapTextAndPump(tester, ch);
    }
    expect(find.text('✓ Correct! "cat"'), findsOneWidget);
    expect(find.text('Score: 1'), findsOneWidget);
    await _tapTextAndPump(tester, 'Next Word');

    // Item 2 ('dog'): 2 wrong letters then solve -> 0 pts (score stays 1)
    await _tapTextAndPump(tester, 'z');
    expect(find.text('VAULT DIAL • 2 tries left'), findsOneWidget);
    expect(
      find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    await _tapTextAndPump(tester, 'x');
    expect(find.text('VAULT DIAL • 1 try left'), findsOneWidget);
    expect(
      find.text('✗ Incorrect (Attempt 2/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    for (final ch in ['d', 'o', 'g']) {
      await _tapTextAndPump(tester, ch);
    }
    expect(
      find.text('✓ Correct! "dog" (0 pts — 1st attempt only)'),
      findsOneWidget,
    );
    expect(find.text('Score: 1'), findsOneWidget);
    await _tapTextAndPump(tester, 'Next Word');

    // Item 3 ('sun'): 3 wrong letters -> reveals word with 0 pts
    await _tapTextAndPump(tester, 'z');
    await _tapTextAndPump(tester, 'x');
    expect(find.text('✗ Answer: "sun"'), findsNothing);
    await _tapTextAndPump(tester, 'q');
    expect(find.text('VAULT DIAL • 0 tries left'), findsOneWidget);
    expect(find.text('✗ Answer: "sun"'), findsOneWidget);
    expect(find.text('Score: 1'), findsOneWidget);

    await _tapTextAndPump(tester, 'See Final Score');
    await tester.pumpAndSettle();
    expect(finalScore, 1);
  });

  testWidgets(
      'DataWordScrambleGameScreen Missing-Vowels Decoder retries up to 3 wrong attempts and scores 1st attempt only',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    int? finalScore;
    const spec = WordScrambleGameSpec(
      title: 'Decoder Test',
      subtitle: 'Fill vowels',
      items: [
        WordScrambleItem(targetWord: 'cat', clue: 'Meow'),
        WordScrambleItem(targetWord: 'dog', clue: 'Bark'),
      ],
    );

    // game_2a_4 uses missingVowelsFlashDecoder
    await tester.pumpWidget(
      _wrapScreen(
        DataWordScrambleGameScreen(
          gameId: 'game_2a_4',
          spec: spec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (s, m) => finalScore = s,
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Item 1 ('cat'): wrong 1st via typed text -> 1/3, solve 2nd -> 0 pts
    await tester.enterText(find.byType(TextField), 'cot');
    await _tapTextAndPump(tester, 'Check ✓');
    expect(
      find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    expect(find.text('Score: 0'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'cat');
    await _tapTextAndPump(tester, 'Check ✓');
    expect(
      find.text('✓ Correct! "cat" (0 pts — 1st attempt only)'),
      findsOneWidget,
    );
    expect(find.text('Score: 0'), findsOneWidget);
    await _tapTextAndPump(tester, 'Next Word');

    // Item 2 ('dog'): 3 wrong attempts -> reveals Answer with 0 pts
    await tester.enterText(find.byType(TextField), 'dug');
    await _tapTextAndPump(tester, 'Check ✓');
    expect(
      find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    await tester.enterText(find.byType(TextField), 'dig');
    await _tapTextAndPump(tester, 'Check ✓');
    expect(
      find.text('✗ Incorrect (Attempt 2/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    await tester.enterText(find.byType(TextField), 'dag');
    await _tapTextAndPump(tester, 'Check ✓');
    expect(find.text('✗ Answer: "dog"'), findsOneWidget);
    expect(find.text('Score: 0'), findsOneWidget);

    await _tapTextAndPump(tester, 'See Final Score');
    await tester.pumpAndSettle();
    expect(finalScore, 0);
  });

  testWidgets(
      'DataQuizDetectiveGameScreen Match Board tracks wrong attempts per left-hand prompt and reveals after 3 wrong matches',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    int? finalScore;
    const spec = QuizDetectiveGameSpec(
      title: 'Match Board Scoring Test',
      subtitle: 'Match prompts',
      items: [
        QuizDetectiveItem(
          question: 'Capital of Cambodia',
          choices: ['Phnom Penh', 'Tokyo'],
          correctIndex: 0,
          explanation: 'Phnom Penh is the capital.',
        ),
        QuizDetectiveItem(
          question: 'Capital of Japan',
          choices: ['Tokyo', 'Seoul'],
          correctIndex: 0,
          explanation: 'Tokyo is the capital.',
        ),
        QuizDetectiveItem(
          question: 'Capital of Thailand',
          choices: ['Bangkok', 'Hanoi'],
          correctIndex: 0,
          explanation: 'Bangkok is the capital.',
        ),
      ],
    );

    // game_3a_2 uses notebookSplitOrMatch -> Match Board for 3 short unique items
    await tester.pumpWidget(
      _wrapScreen(
        DataQuizDetectiveGameScreen(
          gameId: 'game_3a_2',
          spec: spec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (s, m) => finalScore = s,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Match-Pair Challenge Board'), findsOneWidget);

    // Slot 1 (Capital of Cambodia): tap wrong ('Tokyo') -> 1/3, not locked, score 0
    await _tapTextAndPump(tester, 'Tokyo');
    expect(
      find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    expect(find.text('✗ Correct match: "Phnom Penh"'), findsNothing);
    expect(find.text('Score: 0'), findsOneWidget);

    // Switch to Slot 2 (Capital of Japan): tap wrong ('Bangkok') -> 1/3 for Slot 2
    await _tapTextAndPump(tester, 'Capital of Japan');
    await _tapTextAndPump(tester, 'Bangkok');
    expect(
      find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );

    // Switch back to Slot 1: still remembers Attempt 1/3; fail 2nd & 3rd -> auto-reveal!
    await _tapTextAndPump(tester, 'Capital of Cambodia');
    expect(
      find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    await _tapTextAndPump(tester, 'Tokyo');
    expect(
      find.text('✗ Incorrect (Attempt 2/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    expect(find.text('✗ Correct match: "Phnom Penh"'), findsNothing);

    await _tapTextAndPump(tester, 'Tokyo');
    expect(find.text('✗ Correct match: "Phnom Penh"'), findsOneWidget);
    expect(find.text('Score: 0'), findsOneWidget);

    // Focus moves to Slot 2 (still has 1 prior wrong attempt) -> solve -> 0 pts
    await _tapTextAndPump(tester, 'Tokyo');
    expect(
      find.text('✓ Matched! "Tokyo" (0 pts — 1st attempt only)'),
      findsOneWidget,
    );
    expect(find.text('Score: 0'), findsOneWidget);

    // Slot 3 (Capital of Thailand): solve on 1st attempt -> +1 score
    await _tapTextAndPump(tester, 'Bangkok');
    expect(find.text('✓ Matched! "Bangkok"'), findsOneWidget);
    expect(find.text('Score: 1'), findsOneWidget);
    await _tapTextAndPump(tester, 'See Final Score');
    await tester.pumpAndSettle();
    expect(finalScore, 1);
  });

  testWidgets(
      'DataSorterGameScreen Chip-Pool Matrix tracks wrong attempts per chip and scores 1st attempt only',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    int? finalScore;
    const spec = SorterGameSpec(
      title: 'Chip Pool Sorter Test',
      subtitle: 'Sort chips',
      shuffleItems: false,
      categories: [
        SorterCategory(id: 'noun', label: 'Noun'),
        SorterCategory(id: 'verb', label: 'Verb'),
      ],
      items: [
        SorterItem(text: 'apple', correctCategoryId: 'noun'),
        SorterItem(text: 'run', correctCategoryId: 'verb'),
        SorterItem(text: 'chair', correctCategoryId: 'noun'),
      ],
    );

    // game_1a_1 uses chipPoolMatrix
    await tester.pumpWidget(
      _wrapScreen(
        DataSorterGameScreen(
          gameId: 'game_1a_1',
          spec: spec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (s, m) => finalScore = s,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Chip-Pool Matrix Board'), findsOneWidget);

    // Chip 'apple': tap wrong ('Verb') -> 1/3
    await _tapTextAndPump(tester, 'Verb');
    expect(
      find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );

    // Switch to 'run' chip in pool -> 1st try right -> +1 score
    await _tapTextAndPump(tester, 'run');
    await _tapTextAndPump(tester, 'Verb');
    expect(find.text('✓ Correct! "run" → Verb'), findsOneWidget);
    expect(find.text('Score: 1'), findsOneWidget);
    await _tapTextAndPump(tester, 'Next Word');
    await tester.pumpAndSettle();

    // Back on 'apple' (still remembers Attempt 1/3!) -> solve -> 0 pts
    await _tapTextAndPump(tester, 'apple');
    expect(
      find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    await _tapTextAndPump(tester, 'Noun');
    expect(
      find.text('✓ Correct! "apple" → Noun (0 pts — 1st attempt only)'),
      findsOneWidget,
    );
    expect(find.text('Score: 1'), findsOneWidget);
    await _tapTextAndPump(tester, 'Next Word');
    await tester.pumpAndSettle();

    // Chip 'chair': 3 wrong attempts -> reveals category with 0 pts
    await _tapTextAndPump(tester, 'Verb');
    expect(
      find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    await _tapTextAndPump(tester, 'Verb');
    expect(
      find.text('✗ Incorrect (Attempt 2/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    await _tapTextAndPump(tester, 'Verb');
    expect(find.text('✗ "chair" belongs in NOUN'), findsOneWidget);
    expect(find.text('Score: 1'), findsOneWidget);

    await _tapTextAndPump(tester, 'See Final Score');
    await tester.pumpAndSettle();
    expect(finalScore, 1);
  });

  testWidgets(
      'DataSentenceBuilderGameScreen Tile Mode retries 1/3 and 2/3 without resetting attempts on Reset, and reveals Target Sentence on 3rd wrong',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    int? finalScore;
    const spec = SentenceBuilderGameSpec(
      title: 'Tile Flow Test',
      subtitle: 'Order tiles',
      items: [
        SentenceBuilderItem(
          prompt: 'Build item 1:',
          wordTiles: ['I', 'read.'],
          answerSentence: 'I read.',
          shuffleTiles: false,
        ),
        SentenceBuilderItem(
          prompt: 'Build item 2:',
          wordTiles: ['We', 'play.'],
          answerSentence: 'We play.',
          shuffleTiles: false,
        ),
      ],
    );

    // game_3a_3 uses magneticTileRail
    await tester.pumpWidget(
      _wrapScreen(
        DataSentenceBuilderGameScreen(
          gameId: 'game_3a_3',
          spec: spec,
          studentName: 'Dara',
          backgroundColor: Colors.white,
          onCompleted: (s, m) => finalScore = s,
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Item 1: wrong order -> 1/3, Listen hidden
    await _tapTextAndPump(tester, 'read.');
    await _tapTextAndPump(tester, 'I');
    await _tapTextAndPump(tester, 'Check Sentence ✓');
    expect(
      find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
      findsOneWidget,
    );
    expect(find.text('Listen'), findsNothing);

    // Tapping Reset clears tiles but MUST preserve Attempt 1/3 -> solving next gives 0 pts!
    await _tapTextAndPump(tester, 'Reset');
    await _tapTextAndPump(tester, 'I');
    await _tapTextAndPump(tester, 'read.');
    await _tapTextAndPump(tester, 'Check Sentence ✓');
    expect(
      find.text('✓ Correct! "I read." (0 pts — 1st attempt only)'),
      findsOneWidget,
    );
    expect(find.text('Listen'), findsOneWidget);
    expect(find.text('Score: 0'), findsOneWidget);
    await _tapTextAndPump(tester, 'Next Sentence');

    // Item 2: 3 wrong attempts -> reveals Target Sentence with 0 pts
    for (int attempt = 1; attempt <= 2; attempt++) {
      await _tapTextAndPump(tester, 'Reset');
      await _tapTextAndPump(tester, 'play.');
      await _tapTextAndPump(tester, 'We');
      await _tapTextAndPump(tester, 'Check Sentence ✓');
      expect(
        find.text(
            '✗ Incorrect (Attempt $attempt/3) — Try again! (0 pts on retry)'),
        findsOneWidget,
      );
      expect(find.text('Target Sentence: "We play."'), findsNothing);
    }
    await _tapTextAndPump(tester, 'Reset');
    await _tapTextAndPump(tester, 'play.');
    await _tapTextAndPump(tester, 'We');
    await _tapTextAndPump(tester, 'Check Sentence ✓');
    expect(find.text('Target Sentence: "We play."'), findsOneWidget);
    expect(find.text('Score: 0'), findsOneWidget);

    await _tapTextAndPump(tester, 'See Final Score');
    await tester.pumpAndSettle();
    expect(finalScore, 0);
  });
}
