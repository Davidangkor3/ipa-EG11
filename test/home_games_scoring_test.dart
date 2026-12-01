import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/main.dart'
    show
        AudioBingoGameScreen,
        GameDifficulty,
        ScrambledWordGameScreen,
        WordSpellingGameScreen;
import 'package:vocab_teacher_app/models/vocab_models.dart';

void main() {
  List<VocabCategory> buildTestCategories() {
    return [
      VocabCategory(
        id: 'cat-home-games',
        name: 'Home Quick Play',
        words: [
          VocabWord(id: 'w1', word: 'cake', imagePaths: []),
          VocabWord(id: 'w2', word: 'lamp', imagePaths: []),
          VocabWord(id: 'w3', word: 'frog', imagePaths: []),
          VocabWord(id: 'w4', word: 'bird', imagePaths: []),
        ],
      ),
    ];
  }

  group('Home quick-play games: 1st-attempt scoring & 3-attempt auto-reveal',
      () {
    testWidgets(
      'WordSpellingGameScreen awards +1 on 1st attempt only, retries 1-2 without revealing letters, 0 pts on 2nd attempt, and reveals answer on 3rd wrong attempt',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(1280, 900));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await tester.pumpWidget(
          MaterialApp(
            home: WordSpellingGameScreen(
              categories: buildTestCategories(),
              difficulty: GameDifficulty.medium,
              studentName: 'Dara',
              backgroundColor: Colors.white,
              onRoundCompleted: (_, __) {},
              debugDisableShuffle: true,
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Word 1 ("cake"): 1st attempt right -> +1 pt
        expect(find.textContaining('Word 1 of 10'), findsOneWidget);
        expect(find.textContaining('Score: 0 / 10'), findsOneWidget);
        expect(find.text('_'), findsNWidgets(2));

        await tester.enterText(find.byType(TextField), 'cake');
        await tester.tap(find.text('Tick ✓'));
        await tester.pump();

        expect(find.text('✓ Correct! "cake" (+1 pt)'), findsOneWidget);
        expect(find.textContaining('Score: 1 / 10'), findsOneWidget);
        expect(find.text('Next'), findsOneWidget);

        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();

        // Word 2 ("lamp"): wrong attempt #1 & #2 keep word editable & letters hidden,
        // then solving on attempt #3 awards 0 pts.
        expect(find.textContaining('Word 2 of 10'), findsOneWidget);
        expect(find.textContaining('Score: 1 / 10'), findsOneWidget);
        expect(find.text('_'), findsNWidgets(2));

        await tester.enterText(find.byType(TextField), 'lapm');
        await tester.tap(find.text('Tick ✓'));
        await tester.pump();

        expect(
          find.text(
            '✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)',
          ),
          findsOneWidget,
        );
        expect(find.textContaining('✗ Answer:'), findsNothing);
        expect(find.text('_'), findsNWidgets(2));
        expect(find.byType(TextField), findsOneWidget);
        expect(find.textContaining('Score: 1 / 10'), findsOneWidget);

        await tester.enterText(find.byType(TextField), 'lamp');
        await tester.tap(find.text('Tick ✓'));
        await tester.pump();

        expect(
          find.text('✓ Correct! (0 pts — 1st attempt only)'),
          findsOneWidget,
        );
        expect(find.textContaining('Score: 1 / 10'), findsOneWidget);
        expect(find.text('Next'), findsOneWidget);

        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();

        // Word 3 ("frog"): 3 wrong attempts -> auto-reveal answer with 0 pts
        expect(find.textContaining('Word 3 of 10'), findsOneWidget);
        expect(find.text('_'), findsNWidgets(2));

        await tester.enterText(find.byType(TextField), 'fogr');
        await tester.tap(find.text('Tick ✓'));
        await tester.pump();
        expect(
          find.text(
            '✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)',
          ),
          findsOneWidget,
        );
        expect(find.textContaining('✗ Answer:'), findsNothing);

        await tester.enterText(find.byType(TextField), 'frgo');
        await tester.tap(find.text('Tick ✓'));
        await tester.pump();
        expect(
          find.text(
            '✗ Incorrect (Attempt 2/3) — Try again! (0 pts on retry)',
          ),
          findsOneWidget,
        );
        expect(find.textContaining('✗ Answer:'), findsNothing);
        expect(find.text('_'), findsNWidgets(2));

        await tester.enterText(find.byType(TextField), 'forq');
        await tester.tap(find.text('Tick ✓'));
        await tester.pump();

        expect(find.text('✗ Answer: "frog"'), findsOneWidget);
        expect(find.text('_'), findsNothing);
        expect(find.textContaining('Score: 1 / 10'), findsOneWidget);
        expect(find.text('Next'), findsOneWidget);
      },
    );

    testWidgets(
      'AudioBingoGameScreen awards +1 on 1st attempt only, retries 1-2 without revealing answer, 0 pts on 2nd attempt, and reveals answer on 3rd wrong attempt',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(1280, 900));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await tester.pumpWidget(
          MaterialApp(
            home: AudioBingoGameScreen(
              categories: buildTestCategories(),
              difficulty: GameDifficulty.medium,
              studentName: 'Dara',
              backgroundColor: Colors.white,
              onRoundCompleted: (_, __) {},
              debugDisableShuffle: true,
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Word 1 ("cake"): 1st attempt right -> +1 pt
        expect(find.textContaining('Word 1 of 10'), findsOneWidget);
        expect(find.textContaining('Score: 0 / 10'), findsOneWidget);

        await tester.tap(find.text('cake'));
        await tester.pump();

        expect(find.text('✓ Correct! "cake" (+1 pt)'), findsOneWidget);
        expect(find.textContaining('Score: 1 / 10'), findsOneWidget);
        expect(find.text('Next'), findsOneWidget);

        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();

        // Word 2 ("lamp"): wrong #1 -> retry, then right on 2nd attempt -> 0 pts
        expect(find.textContaining('Word 2 of 10'), findsOneWidget);
        await tester.tap(find.text('cake'));
        await tester.pump();

        expect(
          find.text(
            '✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)',
          ),
          findsOneWidget,
        );
        expect(find.textContaining('✗ Answer:'), findsNothing);
        expect(find.textContaining('Score: 1 / 10'), findsOneWidget);

        await tester.tap(find.text('lamp'));
        await tester.pump();

        expect(
          find.text('✓ Correct! (0 pts — 1st attempt only)'),
          findsOneWidget,
        );
        expect(find.textContaining('Score: 1 / 10'), findsOneWidget);

        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();

        // Word 3 ("frog"): 3 wrong attempts -> auto-reveal with 0 pts
        expect(find.textContaining('Word 3 of 10'), findsOneWidget);
        await tester.tap(find.text('cake'));
        await tester.pump();
        expect(
          find.text(
            '✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)',
          ),
          findsOneWidget,
        );
        expect(find.textContaining('✗ Answer:'), findsNothing);

        await tester.tap(find.text('lamp'));
        await tester.pump();
        expect(
          find.text(
            '✗ Incorrect (Attempt 2/3) — Try again! (0 pts on retry)',
          ),
          findsOneWidget,
        );
        expect(find.textContaining('✗ Answer:'), findsNothing);

        await tester.tap(find.text('bird'));
        await tester.pump();
        expect(find.text('✗ Answer: "frog"'), findsOneWidget);
        expect(find.textContaining('Score: 1 / 10'), findsOneWidget);
        expect(find.text('Next'), findsOneWidget);
      },
    );

    testWidgets(
      'ScrambledWordGameScreen awards +1 on 1st attempt only, retries 1-2 without revealing answer, 0 pts on 2nd attempt, and reveals answer on 3rd wrong attempt',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(1280, 900));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        Future<void> tapLetters(String letters) async {
          final tilesWrap = find.byKey(const ValueKey('scrambled_tiles_wrap'));
          for (final ch in letters.split('')) {
            await tester.tap(
              find.descendant(of: tilesWrap, matching: find.text(ch)),
            );
            await tester.pump();
          }
        }

        await tester.pumpWidget(
          MaterialApp(
            home: ScrambledWordGameScreen(
              categories: buildTestCategories(),
              difficulty: GameDifficulty.medium,
              studentName: 'Dara',
              backgroundColor: Colors.white,
              onRoundCompleted: (_, __) {},
              debugDisableShuffle: true,
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Word 1 ("cake"): 1st attempt right -> +1 pt
        expect(find.textContaining('Word 1 of 10'), findsOneWidget);
        expect(find.textContaining('Score: 0 / 10'), findsOneWidget);

        await tapLetters('cake');
        expect(find.text('✓ Correct! "cake" (+1 pt)'), findsOneWidget);
        expect(find.textContaining('Score: 1 / 10'), findsOneWidget);
        expect(find.text('Next'), findsOneWidget);

        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();

        // Word 2 ("lamp"): wrong #1 -> retry, then solve on 2nd attempt -> 0 pts
        expect(find.textContaining('Word 2 of 10'), findsOneWidget);
        await tapLetters('lapm');
        expect(
          find.text(
            '✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)',
          ),
          findsOneWidget,
        );
        expect(find.textContaining('✗ Answer:'), findsNothing);
        expect(find.textContaining('Score: 1 / 10'), findsOneWidget);

        await tester.tap(find.text('Reset Tiles'));
        await tester.pump();
        await tapLetters('lamp');

        expect(
          find.text('✓ Correct! (0 pts — 1st attempt only)'),
          findsOneWidget,
        );
        expect(find.textContaining('Score: 1 / 10'), findsOneWidget);

        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();

        // Word 3 ("frog"): 3 wrong attempts -> auto-reveal with 0 pts
        expect(find.textContaining('Word 3 of 10'), findsOneWidget);
        await tapLetters('forq'.replaceAll('q', 'g')); // 'forg'
        expect(
          find.text(
            '✗ Incorrect (Attempt 1/3) — Try again! (0 pts on retry)',
          ),
          findsOneWidget,
        );
        expect(find.textContaining('✗ Answer:'), findsNothing);

        await tester.tap(find.text('Reset Tiles'));
        await tester.pump();
        await tapLetters('frgo');
        expect(
          find.text(
            '✗ Incorrect (Attempt 2/3) — Try again! (0 pts on retry)',
          ),
          findsOneWidget,
        );
        expect(find.textContaining('✗ Answer:'), findsNothing);

        await tester.tap(find.text('Reset Tiles'));
        await tester.pump();
        await tapLetters('fogr');
        expect(find.text('✗ Answer: "frog"'), findsOneWidget);
        expect(find.textContaining('Score: 1 / 10'), findsOneWidget);
        expect(find.text('Next'), findsOneWidget);
      },
    );
  });
}
