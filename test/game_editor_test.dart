import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/book_content_seed.dart';
import 'package:vocab_teacher_app/main.dart' show VoiceRecognitionMode;
import 'package:vocab_teacher_app/models/vocab_models.dart';
import 'package:vocab_teacher_app/screens/teacher_game_editor_dialog.dart';
import 'package:vocab_teacher_app/screens/unit_data_games.dart';
import 'package:vocab_teacher_app/screens/unit_games_screens.dart';

void main() {
  group('DataUnitGameSpec JSON serialization round-trip', () {
    test('SorterGameSpec round-trips cleanly', () {
      const original = SorterGameSpec(
        title: 'Tense Sorter',
        subtitle: 'Sort present and past verbs',
        instructions: 'Drag or tap each verb into the matching column.',
        completionTitle: 'Great Job!',
        completionSubtitle: 'You sorted every verb.',
        autoSpeakOnShow: true,
        shuffleItems: false,
        categories: [
          SorterCategory(
            id: 'present',
            label: 'Present Simple',
            colorHex: '#10B981',
            iconName: 'today',
          ),
          SorterCategory(
            id: 'past',
            label: 'Past Simple',
            colorHex: '#6366F1',
            iconName: 'history',
          ),
        ],
        items: [
          SorterItem(
            text: 'walked',
            spokenText: 'walked yesterday',
            hint: 'Ends in -ed',
            correctCategoryId: 'past',
            alternateCategoryIds: [],
          ),
          SorterItem(
            text: 'goes',
            correctCategoryId: 'present',
          ),
        ],
      );

      final jsonMap =
          jsonDecode(jsonEncode(original.toJson())) as Map<String, dynamic>;
      final restored = DataUnitGameSpec.fromJson(jsonMap);

      expect(restored, isA<SorterGameSpec>());
      final s = restored as SorterGameSpec;
      expect(s.title, original.title);
      expect(s.subtitle, original.subtitle);
      expect(s.instructions, original.instructions);
      expect(s.completionTitle, original.completionTitle);
      expect(s.completionSubtitle, original.completionSubtitle);
      expect(s.autoSpeakOnShow, isTrue);
      expect(s.shuffleItems, isFalse);
      expect(s.categories.length, 2);
      expect(s.categories[0].id, 'present');
      expect(s.categories[0].label, 'Present Simple');
      expect(s.categories[0].colorHex, '#10B981');
      expect(s.items.length, 2);
      expect(s.items[0].text, 'walked');
      expect(s.items[0].spokenText, 'walked yesterday');
      expect(s.items[0].hint, 'Ends in -ed');
      expect(s.items[0].correctCategoryId, 'past');
    });

    test('QuizDetectiveGameSpec round-trips cleanly', () {
      const original = QuizDetectiveGameSpec(
        title: 'Grammar Detective',
        subtitle: 'Choose the best answer',
        instructions: 'Read the clue carefully.',
        referenceBannerText: 'Unit 2A Grammar Rule',
        items: [
          QuizDetectiveItem(
            clueText: 'Action happening right now',
            question: 'She ___ to school at the moment.',
            choices: ['walks', 'is walking', 'walked', 'walk'],
            correctIndex: 1,
            explanation: 'Use present continuous for actions right now.',
            spokenText: 'She is walking to school at the moment.',
            voiceGender: 'female',
          ),
        ],
      );

      final jsonMap =
          jsonDecode(jsonEncode(original.toJson())) as Map<String, dynamic>;
      final restored = DataUnitGameSpec.fromJson(jsonMap);

      expect(restored, isA<QuizDetectiveGameSpec>());
      final q = restored as QuizDetectiveGameSpec;
      expect(q.title, original.title);
      expect(q.referenceBannerText, 'Unit 2A Grammar Rule');
      expect(q.items.length, 1);
      expect(q.items[0].clueText, 'Action happening right now');
      expect(q.items[0].question, 'She ___ to school at the moment.');
      expect(q.items[0].choices, ['walks', 'is walking', 'walked', 'walk']);
      expect(q.items[0].correctIndex, 1);
      expect(q.items[0].explanation,
          'Use present continuous for actions right now.');
      expect(q.items[0].voiceGender, 'female');
    });

    test('SentenceBuilderGameSpec round-trips cleanly (tiles & choice mode)',
        () {
      const original = SentenceBuilderGameSpec(
        title: 'Sentence Builder',
        subtitle: 'Arrange the words',
        instructions: 'Tap tiles in the right order.',
        items: [
          SentenceBuilderItem(
            prompt: 'Build a daily routine sentence:',
            wordTiles: ['I', 'wake up', 'at six.'],
            answerSentence: 'I wake up at six.',
            explanation: 'Subject + verb + time.',
            shuffleTiles: true,
          ),
          SentenceBuilderItem(
            prompt: 'Pick the correct correction:',
            choiceOptions: ['He go home.', 'He goes home.'],
            correctChoiceIndex: 1,
            answerSentence: 'He goes home.',
            explanation: 'Third-person singular takes -es.',
          ),
        ],
      );

      final jsonMap =
          jsonDecode(jsonEncode(original.toJson())) as Map<String, dynamic>;
      final restored = DataUnitGameSpec.fromJson(jsonMap);

      expect(restored, isA<SentenceBuilderGameSpec>());
      final sb = restored as SentenceBuilderGameSpec;
      expect(sb.title, original.title);
      expect(sb.items.length, 2);
      expect(sb.items[0].wordTiles, ['I', 'wake up', 'at six.']);
      expect(sb.items[0].answerSentence, 'I wake up at six.');
      expect(sb.items[0].isChoiceMode, isFalse);
      expect(sb.items[1].isChoiceMode, isTrue);
      expect(sb.items[1].choiceOptions, ['He go home.', 'He goes home.']);
      expect(sb.items[1].correctChoiceIndex, 1);
    });

    test('WordScrambleGameSpec round-trips cleanly', () {
      const original = WordScrambleGameSpec(
        title: 'Word Decoder',
        subtitle: 'Unscramble the vocabulary word',
        instructions: 'Use the clue to spell the word.',
        items: [
          WordScrambleItem(
            targetWord: 'pagoda',
            scrambledLetters: 'AGODPA',
            clue: 'A Cambodian Buddhist temple',
            meaning: 'Culture & Places',
            showFirstLetterCue: true,
            hint: 'Starts with P',
          ),
        ],
      );

      final jsonMap =
          jsonDecode(jsonEncode(original.toJson())) as Map<String, dynamic>;
      final restored = DataUnitGameSpec.fromJson(jsonMap);

      expect(restored, isA<WordScrambleGameSpec>());
      final ws = restored as WordScrambleGameSpec;
      expect(ws.title, original.title);
      expect(ws.items.length, 1);
      expect(ws.items[0].targetWord, 'pagoda');
      expect(ws.items[0].scrambledLetters, 'AGODPA');
      expect(ws.items[0].clue, 'A Cambodian Buddhist temple');
      expect(ws.items[0].meaning, 'Culture & Places');
      expect(ws.items[0].hint, 'Starts with P');
      expect(ws.items[0].showFirstLetterCue, isTrue);
    });

    test('All seeded BookContentSeed game specs round-trip via JSON', () {
      var checkedCount = 0;
      for (final g in BookContentSeed.allGames()) {
        final spec = BookContentSeed.gameSpecForId(g.id);
        if (spec == null) continue;
        checkedCount++;
        final roundTripped = DataUnitGameSpec.fromJson(
          jsonDecode(jsonEncode(spec.toJson())) as Map<String, dynamic>,
        );
        expect(roundTripped.runtimeType, spec.runtimeType);
        expect(roundTripped.title, spec.title);
        expect(roundTripped.subtitle, spec.subtitle);
      }
      expect(checkedCount, greaterThan(100));
    });
  });

  group('TeacherGameEditorDialog widget editing & saving', () {
    Future<void> openEditor(
      WidgetTester tester, {
      required String gameId,
      required UnitDataGameSpec initialSpec,
      UnitDataGameSpec? defaultSpec,
      required ValueChanged<UnitDataGameSpec> onSaved,
      VoidCallback? onResetToDefault,
    }) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => Center(
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => TeacherGameEditorDialog(
                        gameId: gameId,
                        initialSpec: initialSpec,
                        defaultSpec: defaultSpec,
                        onSaved: onSaved,
                        onResetToDefault: onResetToDefault,
                      ),
                    );
                  },
                  child: const Text('Open Editor'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open Editor'));
      await tester.pumpAndSettle();
    }

    testWidgets('edits SorterGameSpec title, adds item & category, and saves',
        (tester) async {
      UnitDataGameSpec? saved;
      const spec = SorterGameSpec(
        title: 'Original Sorter',
        subtitle: 'Original Sub',
        instructions: 'Sort these.',
        categories: [
          SorterCategory(id: 'c1', label: 'Nouns'),
          SorterCategory(id: 'c2', label: 'Verbs'),
        ],
        items: [
          SorterItem(text: 'book', correctCategoryId: 'c1'),
          SorterItem(text: 'run', correctCategoryId: 'c2'),
        ],
      );

      await openEditor(
        tester,
        gameId: 'game_2a_1',
        initialSpec: spec,
        onSaved: (s) => saved = s,
      );

      await tester.enterText(
        find.widgetWithText(TextField, 'Game Title'),
        'Updated Sorter Title',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Subtitle'),
        'Updated Sub',
      );

      // Delete the first item ('book')
      await tester.tap(find.byTooltip('Delete Item').first);
      await tester.pumpAndSettle();
      expect(find.text('book'), findsNothing);

      // Add a new item
      await tester.tap(find.text('Add Sorter Item'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Item Text'),
        'study',
      );
      await tester.tap(find.text('Save Item'));
      await tester.pumpAndSettle();
      expect(find.text('study'), findsOneWidget);

      // Switch to Categories tab and add a category
      await tester.tap(find.text('Categories (2)'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add Category'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Category Label'),
        'Adjectives',
      );
      await tester.tap(find.text('Save Category'));
      await tester.pumpAndSettle();

      // Save & Sync
      await tester.tap(find.text('Save & Sync Game'));
      await tester.pumpAndSettle();

      expect(saved, isA<SorterGameSpec>());
      final updated = saved as SorterGameSpec;
      expect(updated.title, 'Updated Sorter Title');
      expect(updated.subtitle, 'Updated Sub');
      expect(updated.categories.length, 3);
      expect(updated.categories.last.label, 'Adjectives');
      expect(updated.items.map((e) => e.text).toList(), ['run', 'study']);
    });

    testWidgets('edits QuizDetectiveGameSpec and adds a question',
        (tester) async {
      UnitDataGameSpec? saved;
      const spec = QuizDetectiveGameSpec(
        title: 'Quiz Game',
        subtitle: 'Pick best option',
        items: [
          QuizDetectiveItem(
            question: 'Q1?',
            choices: ['A1', 'B1'],
            correctIndex: 0,
            explanation: 'Exp 1',
          ),
        ],
      );

      await openEditor(
        tester,
        gameId: 'game_2a_2',
        initialSpec: spec,
        onSaved: (s) => saved = s,
      );

      await tester.tap(find.text('Add Question'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Question Prompt'),
        'Where is Angkor Wat?',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Option A (Correct Answer)'),
        'Siem Reap',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Option B'),
        'Kampot',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Explanation (Optional)'),
        'Angkor Wat is in Siem Reap.',
      );
      await tester.tap(find.text('Save Question'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save & Sync Game'));
      await tester.pumpAndSettle();

      expect(saved, isA<QuizDetectiveGameSpec>());
      final updated = saved as QuizDetectiveGameSpec;
      expect(updated.items.length, 2);
      expect(updated.items[1].question, 'Where is Angkor Wat?');
      expect(updated.items[1].choices, ['Siem Reap', 'Kampot']);
      expect(updated.items[1].explanation, 'Angkor Wat is in Siem Reap.');
    });

    testWidgets('edits SentenceBuilderGameSpec and adds a sentence',
        (tester) async {
      UnitDataGameSpec? saved;
      const spec = SentenceBuilderGameSpec(
        title: 'Sentence Game',
        subtitle: 'Build sentences',
        items: [],
      );

      await openEditor(
        tester,
        gameId: 'game_2a_3',
        initialSpec: spec,
        onSaved: (s) => saved = s,
      );

      await tester.tap(find.text('Add Sentence'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Prompt / Question'),
        'Order the words:',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Target Answer Sentence'),
        'Dara reads every morning.',
      );
      await tester.tap(find.text('Split Answer into Tiles'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Explanation (Optional)'),
        'Present simple routine.',
      );
      await tester.tap(find.text('Save Sentence'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save & Sync Game'));
      await tester.pumpAndSettle();

      expect(saved, isA<SentenceBuilderGameSpec>());
      final updated = saved as SentenceBuilderGameSpec;
      expect(updated.items.length, 1);
      expect(updated.items[0].answerSentence, 'Dara reads every morning.');
      expect(
        updated.items[0].wordTiles,
        ['Dara', 'reads', 'every', 'morning.'],
      );
      expect(updated.items[0].explanation, 'Present simple routine.');
    });

    testWidgets('edits WordScrambleGameSpec and Reset to Default works',
        (tester) async {
      UnitDataGameSpec? saved;
      bool resetCalled = false;

      const defaultSpec = WordScrambleGameSpec(
        title: 'Default Scramble',
        subtitle: 'Unscramble words',
        items: [
          WordScrambleItem(
            targetWord: 'temple',
            clue: 'Sacred building',
            hint: 'Starts with T',
          ),
        ],
      );
      const customSpec = WordScrambleGameSpec(
        title: 'Custom Scramble',
        subtitle: 'Custom Sub',
        items: [],
      );

      // First verify adding a word and saving
      await openEditor(
        tester,
        gameId: 'game_2a_4',
        initialSpec: customSpec,
        defaultSpec: defaultSpec,
        onSaved: (s) => saved = s,
        onResetToDefault: () => resetCalled = true,
      );

      await tester.tap(find.text('Add Word'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Target Word'),
        'library',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Clue / Definition'),
        'Place with books',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Hint (Optional)'),
        'Starts with L',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Category / Meaning Note (Optional)'),
        'School Places',
      );
      await tester.tap(find.text('Save Word'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save & Sync Game'));
      await tester.pumpAndSettle();

      expect(saved, isA<WordScrambleGameSpec>());
      final ws = saved as WordScrambleGameSpec;
      expect(ws.items.length, 1);
      expect(ws.items[0].targetWord, 'library');
      expect(ws.items[0].hint, 'Starts with L');
      expect(ws.items[0].meaning, 'School Places');
      expect(resetCalled, isFalse);

      // Re-open and test Reset to Default
      await tester.tap(find.text('Open Editor'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reset to Default'));
      await tester.pumpAndSettle();
      expect(
        find.widgetWithText(TextField, 'Default Scramble'),
        findsOneWidget,
      );
      expect(find.text('1. temple'), findsOneWidget);

      await tester.tap(find.text('Save & Sync Game'));
      await tester.pumpAndSettle();
      expect(resetCalled, isTrue);
    });
  });

  group('Immediate ✓ Correct! feedback + Next button flow', () {
    testWidgets(
        'DataQuizDetectiveGameScreen scores 1st attempt only, retries up to 3 attempts, and reveals Answer on 3rd wrong',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      int? finalScore;
      const spec = QuizDetectiveGameSpec(
        title: 'Quiz Flow Test',
        subtitle: 'Sub',
        referenceBannerText: 'Should Not Render Banner',
        items: [
          QuizDetectiveItem(
            question: 'Question One?',
            choices: ['Right One', 'Wrong One'],
            correctIndex: 0,
            explanation: 'Explanation One',
          ),
          QuizDetectiveItem(
            question: 'Question Two?',
            choices: ['Wrong Two', 'Right Two'],
            correctIndex: 1,
            explanation: 'Explanation Two',
          ),
          QuizDetectiveItem(
            question: 'Question Three?',
            choices: ['Right Three', 'Wrong Three'],
            correctIndex: 0,
            explanation: 'Explanation Three',
          ),
        ],
      );

      // game_2a_2 uses buzzerGridArena (not match board)
      await tester.pumpWidget(
        MaterialApp(
          home: DataQuizDetectiveGameScreen(
            gameId: 'game_2a_2',
            spec: spec,
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (s, m) => finalScore = s,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Yellow referenceBannerText box should be omitted
      expect(find.text('Should Not Render Banner'), findsNothing);

      // 1. Question 1: Wrong 1st try -> Retry 1/3, answer hidden, NOT locked; solve on 2nd try -> 0 pts
      expect(find.text('Question One?'), findsOneWidget);
      await tester.tap(find.text('Wrong One'));
      await tester.pump();
      expect(
        find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
        findsOneWidget,
      );
      expect(find.text('✗ Answer: Right One'), findsNothing);
      expect(find.text('Next Question'), findsNothing);
      expect(find.text('Score: 0'), findsOneWidget);

      await tester.tap(find.text('Right One'));
      await tester.pump();
      expect(find.text('✓ Correct! (0 pts — 1st attempt only)'), findsOneWidget);
      expect(find.text('Explanation One'), findsOneWidget);
      expect(find.text('Score: 0'), findsOneWidget);
      expect(find.text('Next Question'), findsOneWidget);

      await tester.tap(find.text('Next Question'));
      await tester.pump();
      expect(find.text('Question Two?'), findsOneWidget);

      // 2. Question 2: Correct on 1st try -> +1 score & ✓ Correct!
      await tester.tap(find.text('Right Two'));
      await tester.pump();
      expect(find.text('✓ Correct!'), findsOneWidget);
      expect(find.text('Explanation Two'), findsOneWidget);
      expect(find.text('Score: 1'), findsOneWidget);
      expect(find.text('Next Question'), findsOneWidget);

      await tester.tap(find.text('Next Question'));
      await tester.pump();
      expect(find.text('Question Three?'), findsOneWidget);

      // 3. Question 3: 3 wrong attempts -> 1/3, 2/3 retries then auto-reveal on 3rd wrong with 0 pts
      await tester.tap(find.text('Wrong Three'));
      await tester.pump();
      expect(
        find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
        findsOneWidget,
      );
      expect(find.text('✗ Answer: Right Three'), findsNothing);
      expect(find.text('See Final Score'), findsNothing);

      await tester.tap(find.text('Wrong Three'));
      await tester.pump();
      expect(
        find.text('✗ Incorrect (Attempt 2/3) — Try again! (0 pts on retry)'),
        findsOneWidget,
      );
      expect(find.text('✗ Answer: Right Three'), findsNothing);
      expect(find.text('See Final Score'), findsNothing);

      await tester.tap(find.text('Wrong Three'));
      await tester.pump();
      expect(find.text('✗ Answer: Right Three'), findsOneWidget);
      expect(find.text('Explanation Three'), findsOneWidget);
      expect(find.text('Score: 1'), findsOneWidget);
      expect(find.text('See Final Score'), findsOneWidget);
      expect(finalScore, isNull);

      await tester.tap(find.text('See Final Score'));
      await tester.pumpAndSettle();
      expect(finalScore, 1);
    });

    testWidgets(
        'DataSentenceBuilderGameScreen scores 1st attempt only, retries up to 3 attempts, and reveals Target Sentence on 3rd wrong',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      int? finalScore;
      const spec = SentenceBuilderGameSpec(
        title: 'Sentence Flow Test',
        subtitle: 'Sub',
        items: [
          SentenceBuilderItem(
            prompt: 'Prompt 1',
            choiceOptions: ['She goes home.', 'She go home.'],
            correctChoiceIndex: 0,
            answerSentence: 'She goes home.',
            explanation: 'Use -es for she.',
          ),
          SentenceBuilderItem(
            prompt: 'Prompt 2',
            choiceOptions: ['They plays.', 'They play.'],
            correctChoiceIndex: 1,
            answerSentence: 'They play.',
            explanation: 'Plural takes base verb.',
          ),
          SentenceBuilderItem(
            prompt: 'Prompt 3',
            choiceOptions: ['We walk.', 'We walks.'],
            correctChoiceIndex: 0,
            answerSentence: 'We walk.',
            explanation: 'We takes base verb.',
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp(
          home: DataSentenceBuilderGameScreen(
            gameId: 'game_2a_3',
            spec: spec,
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (s, m) => finalScore = s,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // 1. Prompt 1: Wrong 1st try -> Retry 1/3, Listen hidden, score 0; solve 2nd try -> 0 pts
      expect(find.text('Prompt 1'), findsOneWidget);
      await tester.tap(find.text('She go home.'));
      await tester.pump();
      expect(
        find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
        findsOneWidget,
      );
      expect(find.text('Target Sentence: "She goes home."'), findsNothing);
      expect(find.text('Next Sentence'), findsNothing);
      expect(find.text('Listen'), findsNothing);
      expect(find.text('Score: 0'), findsOneWidget);

      await tester.tap(find.text('She goes home.'));
      await tester.pump();
      expect(
        find.text('✓ Correct! "She goes home." (0 pts — 1st attempt only)'),
        findsOneWidget,
      );
      expect(find.text('Score: 0'), findsOneWidget);
      expect(find.text('Listen'), findsOneWidget);
      expect(find.text('Next Sentence'), findsOneWidget);

      await tester.tap(find.text('Next Sentence'));
      await tester.pump();
      expect(find.text('Prompt 2'), findsOneWidget);

      // 2. Prompt 2: Correct on 1st try -> +1 score & ✓ Correct!
      await tester.tap(find.text('They play.'));
      await tester.pump();
      expect(find.text('✓ Correct! "They play."'), findsOneWidget);
      expect(find.text('Score: 1'), findsOneWidget);
      expect(find.text('Next Sentence'), findsOneWidget);

      await tester.tap(find.text('Next Sentence'));
      await tester.pump();
      expect(find.text('Prompt 3'), findsOneWidget);

      // 3. Prompt 3: 3 wrong attempts -> 1/3, 2/3 retries then Target Sentence revealed on 3rd wrong
      await tester.tap(find.text('We walks.'));
      await tester.pump();
      expect(
        find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
        findsOneWidget,
      );
      expect(find.text('Target Sentence: "We walk."'), findsNothing);
      expect(find.text('See Final Score'), findsNothing);

      await tester.tap(find.text('We walks.'));
      await tester.pump();
      expect(
        find.text('✗ Incorrect (Attempt 2/3) — Try again! (0 pts on retry)'),
        findsOneWidget,
      );
      expect(find.text('Target Sentence: "We walk."'), findsNothing);
      expect(find.text('See Final Score'), findsNothing);

      await tester.tap(find.text('We walks.'));
      await tester.pump();
      expect(find.text('Target Sentence: "We walk."'), findsOneWidget);
      expect(find.text('We takes base verb.'), findsOneWidget);
      expect(find.text('Score: 1'), findsOneWidget);
      expect(find.text('See Final Score'), findsOneWidget);
      expect(finalScore, isNull);

      await tester.tap(find.text('See Final Score'));
      await tester.pumpAndSettle();
      expect(finalScore, 1);
    });

    testWidgets(
        'DataSorterGameScreen scores 1st attempt only, retries up to 3 attempts, and reveals category on 3rd wrong',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      int? finalScore;
      const spec = SorterGameSpec(
        title: 'Sorter Flow Test',
        subtitle: 'Sub',
        shuffleItems: false,
        categories: [
          SorterCategory(id: 'noun', label: 'Noun'),
          SorterCategory(id: 'verb', label: 'Verb'),
        ],
        items: [
          SorterItem(text: 'apple', correctCategoryId: 'noun'),
          SorterItem(
            text: 'jump',
            correctCategoryId: 'verb',
            hint: 'An action word',
          ),
          SorterItem(text: 'table', correctCategoryId: 'noun'),
        ],
      );

      await tester.pumpWidget(
        MaterialApp(
          home: DataSorterGameScreen(
            gameId: 'game_2a_1',
            spec: spec,
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (s, m) => finalScore = s,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // 1. Item 1 ('apple'): Wrong 1st try -> Retry 1/3, score 0; solve 2nd try -> 0 pts
      await tester.tap(find.text('Verb'));
      await tester.pump();
      expect(
        find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
        findsOneWidget,
      );
      expect(find.text('✗ "apple" belongs in NOUN'), findsNothing);
      expect(find.text('Next Word'), findsNothing);
      expect(find.text('Score: 0'), findsOneWidget);

      await tester.tap(find.text('Noun'));
      await tester.pump();
      expect(
        find.text('✓ Correct! "apple" → Noun (0 pts — 1st attempt only)'),
        findsOneWidget,
      );
      expect(find.text('Score: 0'), findsOneWidget);
      expect(find.text('Next Word'), findsOneWidget);

      await tester.tap(find.text('Next Word'));
      await tester.pump();
      expect(find.text('jump'), findsOneWidget);

      // 2. Item 2 ('jump'): Correct on 1st try -> +1 score & ✓ Correct!
      await tester.tap(find.text('Verb'));
      await tester.pump();
      expect(find.text('✓ Correct! "jump" → Verb'), findsOneWidget);
      expect(find.text('Score: 1'), findsOneWidget);
      expect(find.text('Next Word'), findsOneWidget);

      await tester.tap(find.text('Next Word'));
      await tester.pump();
      expect(find.text('table'), findsOneWidget);

      // 3. Item 3 ('table'): 3 wrong attempts -> 1/3, 2/3 retries then reveals category on 3rd wrong
      await tester.tap(find.text('Verb'));
      await tester.pump();
      expect(
        find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
        findsOneWidget,
      );
      expect(find.text('✗ "table" belongs in NOUN'), findsNothing);
      expect(find.text('See Final Score'), findsNothing);

      await tester.tap(find.text('Verb'));
      await tester.pump();
      expect(
        find.text('✗ Incorrect (Attempt 2/3) — Try again! (0 pts on retry)'),
        findsOneWidget,
      );
      expect(find.text('✗ "table" belongs in NOUN'), findsNothing);
      expect(find.text('See Final Score'), findsNothing);

      await tester.tap(find.text('Verb'));
      await tester.pump();
      expect(find.text('✗ "table" belongs in NOUN'), findsOneWidget);
      expect(find.text('Score: 1'), findsOneWidget);
      expect(find.text('See Final Score'), findsOneWidget);
      expect(finalScore, isNull);

      await tester.tap(find.text('See Final Score'));
      await tester.pumpAndSettle();
      expect(finalScore, 1);
    });

    testWidgets(
        'Unit1BPresentSimpleVerbGameScreen scores 1st attempt only, retries up to 3 attempts, and reveals Correct verb on 3rd wrong',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        MaterialApp(
          home: Unit1BPresentSimpleVerbGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (s, m) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Item 1: answer 's-form', wrong 'base form' -> wrong 1st, solved 2nd -> 0 pts
      expect(find.textContaining('1/8 • Score: 0'), findsOneWidget);
      await tester.tap(find.text('base form'));
      await tester.pump();
      expect(
        find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
        findsOneWidget,
      );
      expect(find.text('✗ Correct verb: "s-form"'), findsNothing);
      expect(find.text('Next Question'), findsNothing);
      expect(find.textContaining('1/8 • Score: 0'), findsOneWidget);

      await tester.tap(find.text('s-form'));
      await tester.pump();
      expect(
        find.text('✓ Correct! (0 pts — 1st attempt only) "s-form"'),
        findsOneWidget,
      );
      expect(find.textContaining('1/8 • Score: 0'), findsOneWidget);
      expect(find.text('Next Question'), findsOneWidget);

      await tester.tap(find.text('Next Question'));
      await tester.pump();
      expect(find.textContaining('2/8 • Score: 0'), findsOneWidget);

      // Item 2: answer 'base form', wrong 's-form' -> 3 wrong taps reveal answer with 0 pts
      await tester.tap(find.text('s-form'));
      await tester.pump();
      expect(
        find.text('✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)'),
        findsOneWidget,
      );
      expect(find.text('✗ Correct verb: "base form"'), findsNothing);
      expect(find.text('Next Question'), findsNothing);

      await tester.tap(find.text('s-form'));
      await tester.pump();
      expect(
        find.text('✗ Incorrect (Attempt 2/3) — Try again! (0 pts on retry)'),
        findsOneWidget,
      );
      expect(find.text('✗ Correct verb: "base form"'), findsNothing);
      expect(find.text('Next Question'), findsNothing);

      await tester.tap(find.text('s-form'));
      await tester.pump();
      expect(find.text('✗ Correct verb: "base form"'), findsOneWidget);
      expect(find.textContaining('2/8 • Score: 0'), findsOneWidget);
      expect(find.text('Next Question'), findsOneWidget);

      await tester.tap(find.text('Next Question'));
      await tester.pump();
      expect(find.textContaining('3/8 • Score: 0'), findsOneWidget);

      // Item 3: answer 'organises' -> correct on 1st attempt -> +1 score
      await tester.tap(find.text('organises'));
      await tester.pump();
      expect(find.text('✓ Correct! "organises"'), findsOneWidget);
      expect(find.textContaining('3/8 • Score: 1'), findsOneWidget);
      expect(find.text('Next Question'), findsOneWidget);

      await tester.tap(find.text('Next Question'));
      await tester.pump();
      expect(find.textContaining('4/8 • Score: 1'), findsOneWidget);
    });
  });

  group('Read-Along 10-point scoring & proper-name exceptions', () {
    testWidgets(
        'awards up to 10 points max and shows / 10 Bonus Points UI (#284)',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      expect(ReadAlongPassageGameScreenState.kReadAlongMaxPoints, 10);
      expect(ReadAlongPassageGameScreenState.computePointsForAccuracy(0), 0);
      expect(ReadAlongPassageGameScreenState.computePointsForAccuracy(50), 5);
      expect(ReadAlongPassageGameScreenState.computePointsForAccuracy(100), 10);

      int? submittedScore;
      int? submittedMax;
      final passages = [
        ReadAlongPassageModel(
          id: 'test_p1',
          unitId: 'unit1a',
          characterName: 'Dara',
          title: 'Daily Routine',
          passageText: 'I read a book every day at school.',
          maxPoints: 10,
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: ReadAlongPassageGameScreen(
            unitId: 'unit1a',
            passages: passages,
            studentName: 'Test Student',
            voiceMode: VoiceRecognitionMode.offline,
            backgroundColor: Colors.white,
            isTeacherEditable: false,
            onCompleted: (score, maxScore, accuracy, passageTitle) {
              submittedScore = score;
              submittedMax = maxScore;
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('/ 10 PTS'), findsOneWidget);
      expect(find.textContaining('/ 10 pts'), findsOneWidget);

      final state = tester.state<ReadAlongPassageGameScreenState>(
        find.byType(ReadAlongPassageGameScreen),
      );

      // Partial read: 4 of 8 words -> 50% -> 5 points
      state.debugSimulateRecognizedSpeech('i read a book', isFinal: true);
      await tester.pump();
      expect(state.accuracyPercent, 50);
      expect(state.earnedPointsForTest, 5);
      expect(find.textContaining('50%  •  +5 / 10 PTS'), findsOneWidget);

      // Finish remaining words -> 100% -> 10 points
      state.debugSimulateRecognizedSpeech('every day at school', isFinal: true);
      await tester.pump();
      expect(state.accuracyPercent, 100);
      expect(state.earnedPointsForTest, 10);
      expect(find.textContaining('100% • +10 / 10 pts'), findsOneWidget);

      await tester.tap(find.textContaining('Finish Reading'));
      await tester.pump();
      expect(find.textContaining('/ 10 Bonus Points!'), findsOneWidget);
      expect(submittedScore, 10);
      expect(submittedMax, 10);
    });

    testWidgets(
        'treats Khmer Unicode and foreign/Khmer proper names as accuracy & cadence exceptions (#285/#286)',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final passages = [
        ReadAlongPassageModel(
          id: 'test_khmer_names',
          unitId: 'unit1a',
          characterName: 'Sokha',
          title: 'From Siem Reap to Kyoto',
          passageText:
              'Hi, I am កុសល and Sokha lives in Siem Reap near Kyoto.',
          maxPoints: 10,
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: ReadAlongPassageGameScreen(
            unitId: 'unit1a',
            passages: passages,
            studentName: 'Test Student',
            voiceMode: VoiceRecognitionMode.offline,
            backgroundColor: Colors.white,
            isTeacherEditable: false,
            onCompleted: (s, m, a, t) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      final state = tester.state<ReadAlongPassageGameScreenState>(
        find.byType(ReadAlongPassageGameScreen),
      );
      // Before reading anything, accuracy and points must still be 0
      expect(state.activeCursor, 0);
      expect(state.accuracyPercent, 0);
      expect(state.earnedPointsForTest, 0);

      // Contraction "im" expands over 2 targets ("I" "am") and bridges Khmer
      // Unicode token "កុសល", then matches "and", stopping BEFORE "Sokha"
      // (names are never pre-marked before reaching them).
      state.debugSimulateRecognizedSpeech('hi im and', isFinal: false);
      await tester.pump();
      expect(state.activeCursor, 5); // pointing at "Sokha"

      // Mispronounce "Sokha" as "soccer", match "lives in", mispronounce
      // "Siem Reap" as "seem rip", match "near", mispronounce "Kyoto" as "koto".
      state.debugSimulateRecognizedSpeech(
        'hi im and soccer lives in seem rip near koto',
        isFinal: true,
      );
      await tester.pump();

      expect(state.matchedCount, state.totalWordCount);
      expect(state.accuracyPercent, 100);
      expect(state.earnedPointsForTest, 10);
    });

    testWidgets(
        'gives 100% accuracy and 10 / 10 pts when Khmer Unicode & romanized proper names are skipped (#286)',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final passages = [
        ReadAlongPassageModel(
          id: 'test_skip_names',
          unitId: 'unit1a',
          characterName: 'Dara',
          title: 'My Friend',
          passageText: 'My friend កុសល is from Battambang.',
          maxPoints: 10,
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: ReadAlongPassageGameScreen(
            unitId: 'unit1a',
            passages: passages,
            studentName: 'Test Student',
            voiceMode: VoiceRecognitionMode.offline,
            backgroundColor: Colors.white,
            isTeacherEditable: false,
            onCompleted: (s, m, a, t) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      final state = tester.state<ReadAlongPassageGameScreenState>(
        find.byType(ReadAlongPassageGameScreen),
      );
      state.debugSimulateRecognizedSpeech('my friend is from', isFinal: true);
      await tester.pump();

      // Only "My", "friend", "is", "from" are scorable; "កុសល" and
      // "Battambang." are exception proper names, so accuracy is 100% / 10 pts.
      expect(state.accuracyPercent, 100);
      expect(state.earnedPointsForTest, 10);
    });
  });
}
