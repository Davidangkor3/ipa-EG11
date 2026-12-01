import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/screens/unit_games_screens.dart';

void main() {
  void expectGreenFeedbackContainer(WidgetTester tester, String prefix) {
    final textFinder = find.textContaining(prefix);
    expect(textFinder, findsOneWidget);
    final textWidget = tester.widget<Text>(textFinder);
    expect(textWidget.style?.color, Colors.green.shade900);

    final containerFinder = find.ancestor(
      of: textFinder,
      matching: find.byWidgetPredicate(
        (w) =>
            w is Container &&
            w.decoration is BoxDecoration &&
            (w.decoration as BoxDecoration).color == Colors.green.shade100,
      ),
    );
    expect(containerFinder, findsOneWidget);
  }

  group('Unit 1 immediate green ✓ Correct confirmation', () {
    testWidgets(
        'Unit1BPresentSimpleVerbGameScreen shows green ✓ Correct! and Next Question before advancing',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        MaterialApp(
          home: Unit1BPresentSimpleVerbGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Present Simple'), findsOneWidget);
      expect(find.textContaining('1/8'), findsOneWidget);

      await tester.tap(find.text('s-form'));
      await tester.pump();

      expect(find.textContaining('1/8'), findsOneWidget);
      expectGreenFeedbackContainer(tester, '✓ Correct! "s-form"');
      expect(find.text('Next Question'), findsOneWidget);

      await tester.tap(find.text('Next Question'));
      await tester.pump();
      expect(find.textContaining('2/8'), findsOneWidget);
    });

    testWidgets(
        'Unit1AColumnSorterGameScreen shows green ✓ Correct! and Next Word before advancing',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      const wordToCol = {
        'read a book': 'leisure activities',
        'basketball': 'sports',
        'take a shower': 'daily activities',
        'swimming': 'sports',
        'geography': 'subjects',
        'go to school': 'daily activities',
        'badminton': 'sports',
        'science': 'subjects',
        'tennis': 'sports',
        'maths': 'subjects',
        'do homework': 'daily activities',
        'go for a walk': 'leisure activities',
        'play computer games': 'leisure activities',
      };

      await tester.pumpWidget(
        MaterialApp(
          home: Unit1AColumnSorterGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('1/13'), findsOneWidget);

      String? activeWord;
      String? targetCol;
      for (final entry in wordToCol.entries) {
        if (find.text(entry.key).evaluate().isNotEmpty) {
          activeWord = entry.key;
          targetCol = entry.value;
          break;
        }
      }
      expect(activeWord, isNotNull);
      expect(targetCol, isNotNull);

      await tester.tap(find.text(targetCol!));
      await tester.pump();

      expect(find.textContaining('1/13'), findsOneWidget);
      expectGreenFeedbackContainer(tester, '✓ Correct! "$activeWord"');
      expect(find.text('Next Word'), findsOneWidget);

      await tester.tap(find.text('Next Word'));
      await tester.pump();
      expect(find.textContaining('2/13'), findsOneWidget);
    });

    testWidgets(
        'Unit1AScrambledAnagramGameScreen shows green ✓ Correct! and Next Word before advancing',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        MaterialApp(
          home: Unit1AScrambledAnagramGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('1/8'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'history');
      await tester.tap(find.text('Tick ✓'));
      await tester.pump();

      expect(find.textContaining('1/8'), findsOneWidget);
      expectGreenFeedbackContainer(tester, '✓ Correct! "history"');
      expect(find.text('Next Word'), findsOneWidget);

      await tester.tap(find.text('Next Word'));
      await tester.pump();
      expect(find.textContaining('2/8'), findsOneWidget);
    });

    testWidgets(
        'Unit1AQuestionRearrangeGameScreen shows topic clue, green ✓ Correct!, and Next Question before advancing',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        MaterialApp(
          home: Unit1AQuestionRearrangeGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Questions / Word Order'), findsOneWidget);
      expect(find.textContaining('1/8'), findsOneWidget);

      const tokens = [
        'Which',
        'after-school',
        'club',
        'are',
        'you',
        'keen',
        'on',
        'joining',
        '?',
      ];
      for (final token in tokens) {
        await tester.tap(find.widgetWithText(ActionChip, token));
        await tester.pump();
      }

      await tester.tap(find.text('Check Question ✓'));
      await tester.pump();

      expect(find.textContaining('1/8'), findsOneWidget);
      expectGreenFeedbackContainer(
        tester,
        '✓ Correct! "Which after-school club are you keen on joining?"',
      );
      expect(find.text('Next Question'), findsOneWidget);

      await tester.tap(find.text('Next Question'));
      await tester.pump();
      expect(find.textContaining('2/8'), findsOneWidget);
    });

    testWidgets(
        'Unit1BSoundEndingSorterGameScreen shows topic clue, green ✓ Correct!, and Next Word before advancing',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      const wordToSound = {
        'laughs': '/s/',
        'cooks': '/s/',
        'writes': '/s/',
        'helps': '/s/',
        'cleans': '/z/',
        'travels': '/z/',
        'arrives': '/z/',
        'studies': '/z/',
        'finishes': '/iz/',
        'teaches': '/iz/',
        'relaxes': '/iz/',
        'dances': '/iz/',
      };

      await tester.pumpWidget(
        MaterialApp(
          home: Unit1BSoundEndingSorterGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('/s/ /z/ /ɪz/ Endings'), findsOneWidget);
      expect(find.textContaining('1/12'), findsOneWidget);

      String? activeWord;
      String? targetSound;
      for (final entry in wordToSound.entries) {
        if (find.text(entry.key).evaluate().isNotEmpty) {
          activeWord = entry.key;
          targetSound = entry.value;
          break;
        }
      }
      expect(activeWord, isNotNull);
      expect(targetSound, isNotNull);

      await tester.tap(find.text(targetSound!));
      await tester.pump();

      expect(find.textContaining('1/12'), findsOneWidget);
      expectGreenFeedbackContainer(tester, '✓ Correct! "$activeWord"');
      expect(find.text('Next Word'), findsOneWidget);

      await tester.tap(find.text('Next Word'));
      await tester.pump();
      expect(find.textContaining('2/12'), findsOneWidget);
    });
  });

  group('Unit 1 first-attempt scoring & 3-attempt auto-reveal', () {
    testWidgets(
        'Unit1BPresentSimpleVerbGameScreen awards +1 on 1st try, 0 pts on retry, and reveals after 3 wrong',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        MaterialApp(
          home: Unit1BPresentSimpleVerbGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Item 1: 1st-attempt right -> +1 score
      await tester.tap(find.text('s-form'));
      await tester.pump();
      expect(find.textContaining('Score: 1'), findsOneWidget);
      expectGreenFeedbackContainer(tester, '✓ Correct! "s-form"');
      await tester.tap(find.text('Next Question'));
      await tester.pump();

      // Item 2 (answer: 'base form'): 1st wrong -> Attempt 1/3, not locked
      await tester.tap(find.text('s-form'));
      await tester.pump();
      expect(find.textContaining('Attempt 1/3'), findsOneWidget);
      expect(find.text('✗ Correct verb: "base form"'), findsNothing);
      expect(find.text('Next Question'), findsNothing);
      expect(find.textContaining('Score: 1'), findsOneWidget);

      // Item 2: solved on 2nd attempt -> 0 pts added, green retry-correct banner
      await tester.tap(find.text('base form'));
      await tester.pump();
      expectGreenFeedbackContainer(tester, '✓ Correct! (0 pts — 1st attempt only)');
      expect(find.textContaining('Score: 1'), findsOneWidget);
      expect(find.text('Next Question'), findsOneWidget);
      await tester.tap(find.text('Next Question'));
      await tester.pump();

      // Item 3 (answer: 'organises'): 3 wrong attempts -> reveals exact answer, 0 pts
      await tester.tap(find.text('organise'));
      await tester.pump();
      expect(find.textContaining('Attempt 1/3'), findsOneWidget);
      expect(find.text('✗ Correct verb: "organises"'), findsNothing);

      await tester.tap(find.text('organise'));
      await tester.pump();
      expect(find.textContaining('Attempt 2/3'), findsOneWidget);
      expect(find.text('✗ Correct verb: "organises"'), findsNothing);

      await tester.tap(find.text('organise'));
      await tester.pump();
      expect(find.text('✗ Correct verb: "organises"'), findsOneWidget);
      expect(find.textContaining('Score: 1'), findsOneWidget);
      expect(find.text('Next Question'), findsOneWidget);
    });

    testWidgets(
        'Unit1AScrambledAnagramGameScreen retries on 1/3 & 2/3, 0 pts on 2nd try, reveals on 3rd wrong',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        MaterialApp(
          home: Unit1AScrambledAnagramGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Word 1 ('history'): 1st attempt right -> Score: 1
      await tester.enterText(find.byType(TextField), 'history');
      await tester.tap(find.text('Tick ✓'));
      await tester.pump();
      expect(find.textContaining('Score: 1'), findsOneWidget);
      await tester.tap(find.text('Next Word'));
      await tester.pump();

      // Word 2 ('physics'): 1st wrong -> Attempt 1/3, answer hidden, then solve on 2nd try -> 0 pts
      await tester.enterText(find.byType(TextField), 'wrong');
      await tester.tap(find.text('Tick ✓'));
      await tester.pump();
      expect(find.textContaining('Attempt 1/3'), findsOneWidget);
      expect(find.text('✗ Answer: "physics"'), findsNothing);
      expect(find.text('Next Word'), findsNothing);

      await tester.enterText(find.byType(TextField), 'physics');
      await tester.tap(find.text('Tick ✓'));
      await tester.pump();
      expectGreenFeedbackContainer(tester, '✓ Correct! (0 pts — 1st attempt only)');
      expect(find.textContaining('Score: 1'), findsOneWidget);
      await tester.tap(find.text('Next Word'));
      await tester.pump();

      // Word 3 ('picnic'): 3 wrong attempts -> reveals '✗ Answer: "picnic"' with 0 pts
      for (final attempt in ['bad1', 'bad2', 'bad3']) {
        await tester.enterText(find.byType(TextField), attempt);
        await tester.tap(find.text('Tick ✓'));
        await tester.pump();
      }
      expect(find.text('✗ Answer: "picnic"'), findsOneWidget);
      expect(find.textContaining('Score: 1'), findsOneWidget);
      expect(find.text('Next Word'), findsOneWidget);
    });

    testWidgets(
        'Unit1AColumnSorterGameScreen retries on 1/3 & 2/3, 0 pts on 2nd try, reveals on 3rd wrong',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      const wordToCols = {
        'read a book': ['leisure activities'],
        'basketball': ['sports'],
        'take a shower': ['daily activities'],
        'swimming': ['leisure activities', 'sports'],
        'geography': ['subjects'],
        'go to school': ['daily activities'],
        'badminton': ['sports'],
        'science': ['subjects'],
        'tennis': ['sports'],
        'maths': ['subjects'],
        'do homework': ['daily activities'],
        'go for a walk': ['leisure activities'],
        'play computer games': ['leisure activities'],
      };
      const allCols = [
        'subjects',
        'leisure activities',
        'daily activities',
        'sports',
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Unit1AColumnSorterGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      MapEntry<String, List<String>> activeEntry() {
        final headerInk = find.byType(Ink);
        for (final e in wordToCols.entries) {
          if (find
              .descendant(of: headerInk, matching: find.text(e.key))
              .evaluate()
              .isNotEmpty) {
            return e;
          }
        }
        throw StateError('No active sorter word found');
      }

      // Word 1: 1st wrong -> Attempt 1/3, then solve on 2nd -> 0 pts
      final w1 = activeEntry();
      final wrongCol1 = allCols.firstWhere((c) => !w1.value.contains(c));
      await tester.tap(find.text(wrongCol1));
      await tester.pump();
      expect(find.textContaining('Attempt 1/3'), findsOneWidget);
      expect(find.text('Next Word'), findsNothing);

      await tester.tap(find.text(w1.value.first));
      await tester.pump();
      expectGreenFeedbackContainer(tester, '✓ Correct! (0 pts — 1st attempt only)');
      expect(find.textContaining('Score: 0'), findsOneWidget);
      await tester.tap(find.text('Next Word'));
      await tester.pump();

      // Word 2: 3 wrong attempts -> reveals 'belongs in' with Score still 0
      final w2 = activeEntry();
      final wrongCol2 = allCols.firstWhere((c) => !w2.value.contains(c));
      await tester.tap(find.text(wrongCol2));
      await tester.pump();
      expect(find.textContaining('Attempt 1/3'), findsOneWidget);
      await tester.tap(find.text(wrongCol2));
      await tester.pump();
      expect(find.textContaining('Attempt 2/3'), findsOneWidget);
      await tester.tap(find.text(wrongCol2));
      await tester.pump();
      expect(find.textContaining('belongs in'), findsOneWidget);
      expect(find.textContaining('Score: 0'), findsOneWidget);
      expect(find.text('Next Word'), findsOneWidget);
    });

    testWidgets(
        'Unit1BSoundEndingSorterGameScreen retries on 1/3 & 2/3, 0 pts on 2nd try, reveals on 3rd wrong',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      const wordToSound = {
        'laughs': '/s/',
        'cooks': '/s/',
        'writes': '/s/',
        'helps': '/s/',
        'cleans': '/z/',
        'travels': '/z/',
        'arrives': '/z/',
        'studies': '/z/',
        'finishes': '/iz/',
        'teaches': '/iz/',
        'relaxes': '/iz/',
        'dances': '/iz/',
      };
      const allSounds = ['/s/', '/z/', '/iz/'];

      await tester.pumpWidget(
        MaterialApp(
          home: Unit1BSoundEndingSorterGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      MapEntry<String, String> activeEntry() {
        final headerCard = find.byWidgetPredicate(
          (w) =>
              w is Container &&
              w.decoration is BoxDecoration &&
              (w.decoration as BoxDecoration).color == Colors.indigo.shade900,
        );
        for (final e in wordToSound.entries) {
          if (find
              .descendant(of: headerCard, matching: find.text(e.key))
              .evaluate()
              .isNotEmpty) {
            return e;
          }
        }
        throw StateError('No active sound word found');
      }

      // Word 1: 1st wrong -> Attempt 1/3, then solve on 2nd -> 0 pts
      final w1 = activeEntry();
      final wrong1 = allSounds.firstWhere((s) => s != w1.value);
      await tester.tap(find.text(wrong1));
      await tester.pump();
      expect(find.textContaining('Attempt 1/3'), findsOneWidget);
      expect(find.text('Next Word'), findsNothing);

      await tester.tap(find.text(w1.value));
      await tester.pump();
      expectGreenFeedbackContainer(tester, '✓ Correct! (0 pts — 1st attempt only)');
      expect(find.textContaining('Score: 0'), findsOneWidget);
      await tester.tap(find.text('Next Word'));
      await tester.pump();

      // Word 2: 3 wrong attempts -> reveals 'ends with' with Score still 0
      final w2 = activeEntry();
      final wrong2 = allSounds.firstWhere((s) => s != w2.value);
      await tester.tap(find.text(wrong2));
      await tester.pump();
      expect(find.textContaining('Attempt 1/3'), findsOneWidget);
      await tester.tap(find.text(wrong2));
      await tester.pump();
      expect(find.textContaining('Attempt 2/3'), findsOneWidget);
      await tester.tap(find.text(wrong2));
      await tester.pump();
      expect(find.textContaining('✗ "${w2.key}" ends with ${w2.value}!'), findsOneWidget);
      expect(find.textContaining('Score: 0'), findsOneWidget);
      expect(find.text('Next Word'), findsOneWidget);
    });

    testWidgets(
        'Unit1AProfileDetectiveGameScreen & Unit1BMothersDayQuizGameScreen enforce 1st-attempt scoring and 3-wrong reveal',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      // Profile Detective Q1 answer is 'Tim'
      await tester.pumpWidget(
        MaterialApp(
          home: Unit1AProfileDetectiveGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Channy'));
      await tester.pump();
      expect(find.textContaining('Attempt 1/3'), findsOneWidget);
      expect(find.textContaining('✗ Answer:'), findsNothing);
      expect(find.text('Next Question'), findsNothing);

      await tester.tap(find.text('Tim'));
      await tester.pump();
      expectGreenFeedbackContainer(tester, '✓ Correct! (0 pts — 1st attempt only)');
      expect(find.textContaining('Score: 0'), findsOneWidget);
      await tester.tap(find.text('Next Question'));
      await tester.pump();

      // Q2 answer is 'Channy': 3 wrong attempts -> reveals '✗ Answer: Channy'
      for (int i = 0; i < 3; i++) {
        await tester.tap(find.text('Tim'));
        await tester.pump();
      }
      expect(find.textContaining('✗ Answer: Channy'), findsOneWidget);
      expect(find.textContaining('Score: 0'), findsOneWidget);
      expect(find.text('Next Question'), findsOneWidget);

      // Mother's Day Quiz Q1 answer is 'R (Rajesh)'
      await tester.pumpWidget(
        MaterialApp(
          home: Unit1BMothersDayQuizGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('A (Anna)'));
      await tester.pump();
      expect(find.textContaining('Attempt 1/3'), findsOneWidget);
      expect(find.text('Next Question'), findsNothing);

      await tester.tap(find.text('R (Rajesh)'));
      await tester.pump();
      expectGreenFeedbackContainer(tester, '✓ Correct! (0 pts — 1st attempt only)');
      expect(find.textContaining('Score: 0'), findsOneWidget);
      await tester.tap(find.text('Next Question'));
      await tester.pump();

      // Q2 valid answers are R / A / Both R & A; 'L (Lina)' is wrong
      await tester.tap(find.text('L (Lina)'));
      await tester.pump();
      expect(find.textContaining('Attempt 1/3'), findsOneWidget);
      await tester.tap(find.text('L (Lina)'));
      await tester.pump();
      expect(find.textContaining('Attempt 2/3'), findsOneWidget);
      await tester.tap(find.text('L (Lina)'));
      await tester.pump();
      expect(find.textContaining('✗ Answer:'), findsOneWidget);
      expect(find.textContaining('Score: 0'), findsOneWidget);
    });

    testWidgets(
        'Unit1AQuestionRearrangeGameScreen & Unit1BTicTacToeGameScreen enforce 1st-attempt scoring and 3-wrong reveal',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1280, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        MaterialApp(
          home: Unit1AQuestionRearrangeGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Q1 wrong order (just tap '?') -> Attempt 1/3, Attempt 2/3, then 3rd wrong reveals
      await tester.tap(find.widgetWithText(ActionChip, '?'));
      await tester.pump();
      await tester.tap(find.text('Check Question ✓'));
      await tester.pump();
      expect(find.textContaining('Attempt 1/3'), findsOneWidget);
      expect(find.text('Next Question'), findsNothing);

      await tester.tap(find.text('Check Question ✓'));
      await tester.pump();
      expect(find.textContaining('Attempt 2/3'), findsOneWidget);
      expect(find.text('Next Question'), findsNothing);

      await tester.tap(find.text('Check Question ✓'));
      await tester.pump();
      expect(
        find.text('✗ Right Question: "Which after-school club are you keen on joining?"'),
        findsOneWidget,
      );
      expect(find.textContaining('Score: 0'), findsOneWidget);
      expect(find.text('Next Question'), findsOneWidget);

      // Next Question (Q2) -> solve with 1 wrong then Reset Words + right order -> 0 pts
      await tester.tap(find.text('Next Question'));
      await tester.pump();
      await tester.tap(find.widgetWithText(ActionChip, '?'));
      await tester.pump();
      await tester.tap(find.text('Check Question ✓'));
      await tester.pump();
      expect(find.textContaining('Attempt 1/3'), findsOneWidget);

      await tester.tap(find.text('Reset Words'));
      await tester.pump();
      const q2Tokens = [
        'How',
        'often',
        'does',
        'your',
        'elder',
        'brother',
        'practise',
        'the',
        'guitar',
        '?',
      ];
      for (final token in q2Tokens) {
        await tester.tap(find.widgetWithText(ActionChip, token));
        await tester.pump();
      }
      await tester.tap(find.text('Check Question ✓'));
      await tester.pump();
      expectGreenFeedbackContainer(tester, '✓ Correct! (0 pts — 1st attempt only)');
      expect(find.textContaining('Score: 0'), findsOneWidget);

      // Tic-Tac-Toe: tap cell 0 ('good at /\ngeography'), pick wrong sentence twice then right
      await tester.pumpWidget(
        MaterialApp(
          home: Unit1BTicTacToeGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Cell 1 ('mother /\nFrench'): 3 wrong attempts -> locks cell with '—' & reveals answer
      await tester.tap(find.text('mother /\nFrench'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('My mother speak French every day.'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Attempt 1/3'), findsOneWidget);

      await tester.tap(find.text('mother /\nFrench'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('My mother speak French every day.'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Attempt 2/3'), findsOneWidget);

      await tester.tap(find.text('mother /\nFrench'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('My mother speak French every day.'));
      await tester.pumpAndSettle();
      expect(
        find.text('✗ Answer: "My mother speaks French every day."'),
        findsOneWidget,
      );

      // Cell 0 ('good at /\ngeography'): 1 wrong then right -> 0 pts on retry
      await tester.tap(find.text('good at /\ngeography'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Tim is good geography at.'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Attempt 1/3'), findsOneWidget);

      await tester.tap(find.text('good at /\ngeography'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Tim is very good at geography.'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.textContaining('✓ Correct! (0 pts — 1st attempt only)'), findsOneWidget);
    });
  });
}
