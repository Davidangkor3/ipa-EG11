import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/data/unit2_seed_data.dart';
import 'package:vocab_teacher_app/data/vocab_khmer_glossary.dart';
import 'package:vocab_teacher_app/models/vocab_models.dart';
import 'package:vocab_teacher_app/screens/engagement_features_screen.dart';
import 'package:vocab_teacher_app/widgets/liquid_glass_ui.dart';

const String _kPlaceholder = 'វាក្យសព្ទ';
const Color _kDarkText = Color(0xFF0F172A);

VocabWord _w(String id, String word, String hint) => VocabWord(
      id: id,
      word: word,
      phoneticHint: hint,
      imagePaths: const [],
    );

List<VocabWord> _unit2aVerbs() {
  final cat = kUnit2SeedBundle.categories
      .firstWhere((c) => c.id == 'cat-2a-common-verbs');
  return cat.words;
}

Future<void> _pump(
  WidgetTester tester, {
  required List<VocabWord> words,
  AppVisualTheme theme = AppVisualTheme.liquidGlass,
  Color backgroundColor = Colors.white,
  String unitId = '2A',
  Size size = const Size(800, 1280),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  appVisualThemeNotifier.value = theme;
  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(
        theme: theme,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F46E5)),
      ),
      home: WordBlitzAndFlashcardsScreen(
        key: ValueKey('${unitId}_${words.map((w) => w.id).join(",")}'),
        unitId: unitId,
        unitTitle: 'Unit $unitId',
        words: words,
        backgroundColor: backgroundColor,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _tapFlip(WidgetTester tester) async {
  await tester.runAsync(() async {});
  await tester.tap(find.text('Flip Card'));
  await tester.pumpAndSettle();
}

Future<void> _tapNext(WidgetTester tester) async {
  await tester.tap(find.text('Next'));
  await tester.pumpAndSettle();
}

Finder _frontCard() => find.byWidgetPredicate(
      (w) =>
          w is Card &&
          w.key is ValueKey<String> &&
          (w.key! as ValueKey<String>).value.startsWith('front_'),
    );

Finder _backCard() => find.byWidgetPredicate(
      (w) =>
          w is Card &&
          w.key is ValueKey<String> &&
          (w.key! as ValueKey<String>).value.startsWith('back_'),
    );

Finder _inFront(Finder f) => find.descendant(of: _frontCard(), matching: f);
Finder _inBack(Finder f) => find.descendant(of: _backCard(), matching: f);

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

Color? _resolve(WidgetStateProperty<Color?>? p) => p?.resolve(<WidgetState>{});

void _expectNoClutter(WidgetTester tester, String where) {
  expect(find.textContaining(_kPlaceholder), findsNothing,
      reason: 'Placeholder Khmer text leaked at: $where');
  expect(find.textContaining('FRONT •'), findsNothing,
      reason: 'FRONT badge leaked at: $where');
  expect(find.textContaining('BACK •'), findsNothing,
      reason: 'BACK badge leaked at: $where');
  expect(find.text('Meaning'), findsNothing,
      reason: 'Meaning label leaked at: $where');
  expect(find.text('Definition'), findsNothing,
      reason: 'Definition label leaked at: $where');
  expect(find.text('Example'), findsNothing,
      reason: 'Example label leaked at: $where');
}

void _expectPortraitCard(WidgetTester tester, Finder cardFinder, String where) {
  final box = tester.renderObject<RenderBox>(cardFinder);
  expect(
    box.size.height,
    greaterThan(box.size.width * 1.25),
    reason: 'Card at $where must be tall portrait rectangle, got ${box.size}',
  );
}

void main() {
  test('source and 831-word glossary contain zero placeholder or clutter', () {
    final src =
        File('lib/screens/engagement_features_screen.dart').readAsStringSync();
    expect(src.contains(_kPlaceholder), isFalse);

    expect(kAllVocabFlashcardGlossary.length, 831);
    final englishBracket = RegExp(r'\([^)]*[A-Za-z][^)]*\)');
    for (final e in kAllVocabFlashcardGlossary.entries) {
      expect(e.key, equals(e.key.trim().toLowerCase()));
      expect(e.value.khmer.trim(), isNotEmpty, reason: 'empty khmer: ${e.key}');
      expect(e.value.khmer.contains(_kPlaceholder), isFalse,
          reason: 'placeholder in ${e.key}');
      expect(englishBracket.hasMatch(e.value.khmer), isFalse,
          reason: 'English brackets in khmer for ${e.key}: ${e.value.khmer}');
      if (e.value.isGrammar) {
        expect(e.value.grammarExample.trim(), isNotEmpty,
            reason: 'missing grammarExample for ${e.key}');
      } else {
        expect(e.value.definition.trim(), isNotEmpty,
            reason: 'missing definition for ${e.key}');
      }
    }

    // Verify Unit 2A Past Simple verbs never prepend fake 'បាន' in Khmer.
    for (final verb in [
      'talk',
      'go',
      'play',
      'stay',
      'clean',
      'read',
      'visit',
      'swim',
      'see',
      'have',
      'eat',
    ]) {
      final entry = kAllVocabFlashcardGlossary[verb]!;
      expect(entry.khmer.startsWith('បាន'), isFalse,
          reason: 'Unit 2A verb $verb should not start with បាន');
    }
  });

  group('Portrait geometry & varied consecutive card themes', () {
    testWidgets('Vocabulary & Grammar cards keep portrait aspectRatio ~0.67',
        (tester) async {
      await _pump(tester, words: [
        _w('p1', 'homework', 'did homework'),
        _w('p2', 'go', 'go → went (irregular)'),
      ]);
      _expectPortraitCard(tester, _frontCard(), 'vocab front');
      await _tapFlip(tester);
      _expectPortraitCard(tester, _backCard(), 'vocab back');

      await _tapNext(tester);
      _expectPortraitCard(tester, _frontCard(), 'grammar front');
      await _tapFlip(tester);
      _expectPortraitCard(tester, _backCard(), 'grammar back');

      // Compact landscape phone (844x390) still shrinks cleanly as portrait.
      await _pump(
        tester,
        words: [_w('p3', 'homework', 'did homework')],
        size: const Size(844, 390),
      );
      _expectPortraitCard(tester, _frontCard(), 'landscape vocab front');
    });

    testWidgets(
        'Consecutive cards 0..5 cycle distinct colors/borders for Vocab & Grammar',
        (tester) async {
      // 6 consecutive Vocabulary cards
      await _pump(tester, words: [
        _w('v0', 'homework', ''),
        _w('v1', 'jar', ''),
        _w('v2', 'history', ''),
        _w('v3', 'beach', ''),
        _w('v4', 'countryside', ''),
        _w('v5', 'seafood', ''),
      ]);
      final vocabCardColors = <Color>{};
      final vocabBorderColors = <Color>{};
      for (var i = 0; i < 6; i++) {
        final card = tester.widget<Card>(_frontCard());
        vocabCardColors.add(card.color!);
        final shape = card.shape! as RoundedRectangleBorder;
        vocabBorderColors.add(shape.side.color);
        if (i < 5) await _tapNext(tester);
      }
      expect(vocabCardColors.length, 6);
      expect(vocabBorderColors.length, 6);

      // 6 consecutive Grammar cards
      await _pump(tester, words: _unit2aVerbs().take(6).toList());
      final grammarBorderColors = <Color>{};
      for (var i = 0; i < 6; i++) {
        final card = tester.widget<Card>(_frontCard());
        expect(card.color, Colors.white);
        final shape = card.shape! as RoundedRectangleBorder;
        grammarBorderColors.add(shape.side.color);
        if (i < 5) await _tapNext(tester);
      }
      expect(grammarBorderColors.length, 6);
    });

    testWidgets(
        '3D flip animates Matrix4.rotationY and speaker icon does not flip card',
        (tester) async {
      await _pump(tester, words: [_w('f1', 'homework', '')]);
      await tester.runAsync(() async {});
      await tester.tap(find.text('Flip Card'));
      // Mid-animation at 120ms: Transform should hold a non-identity 3D matrix.
      await tester.pump(const Duration(milliseconds: 120));
      final transforms = tester
          .widgetList<Transform>(find.byType(Transform))
          .where((t) => t.transform != Matrix4.identity())
          .toList();
      expect(transforms, isNotEmpty);

      await tester.pumpAndSettle();
      expect(_backCard(), findsOneWidget);

      // Tapping the subtle top-right speaker IconButton inside the back card
      // must keep the card on the back face.
      await tester.tap(_inBack(find.byIcon(Icons.volume_up_rounded)));
      await tester.pumpAndSettle();
      expect(_backCard(), findsOneWidget);
    });
  });

  group('Unit 2A Grammar cards (Decorative Printed Frame)', () {
    testWidgets("'go' and 'play' show target + clean Khmer + example (no def)",
        (tester) async {
      await _pump(tester, words: [
        _w('t1', 'go', 'go → went (irregular)'),
        _w('t2', 'play', 'play → played (/d/, regular)'),
      ]);

      expect(_inFront(find.text('go')), findsOneWidget);
      expect(find.text('went'), findsNothing);
      expect(_inFront(find.textContaining('→')), findsNothing);
      expect(_inFront(find.textContaining('irregular')), findsNothing);
      _expectNoClutter(tester, 'go front');

      await _tapFlip(tester);

      final back = _backCard();
      expect(back, findsOneWidget);
      expect(
          find.descendant(
              of: back, matching: find.byKey(const ValueKey('flashcard_back_answer'))),
          findsOneWidget);
      expect(_inBack(find.text('went')), findsOneWidget);
      expect(_inBack(find.text('ទៅ')), findsOneWidget);
      expect(_inBack(find.textContaining('បាន')), findsNothing);
      expect(
          _inBack(find.text(kAllVocabFlashcardGlossary['go']!.grammarExample)),
          findsOneWidget);
      // No English definition and no repeated base word on Grammar back
      expect(
          _inBack(find.text(kAllVocabFlashcardGlossary['go']!.definition)),
          findsNothing);
      expect(_inBack(find.text('go')), findsNothing);
      expect(_inBack(find.textContaining('gone')), findsNothing);
      expect(_inBack(find.textContaining('irregular')), findsNothing);
      expect(_inBack(find.textContaining('→')), findsNothing);
      _expectNoClutter(tester, 'go back');

      // Next card: play → played
      await _tapNext(tester);
      expect(_inFront(find.text('play')), findsOneWidget);
      expect(find.text('played'), findsNothing);
      await _tapFlip(tester);
      expect(_inBack(find.text('played')), findsOneWidget);
      expect(_inBack(find.text('លេង')), findsOneWidget);
      expect(_inBack(find.textContaining('បាន')), findsNothing);
      expect(
          _inBack(find.text(kAllVocabFlashcardGlossary['play']!.grammarExample)),
          findsOneWidget);
      expect(
          _inBack(find.text(kAllVocabFlashcardGlossary['play']!.definition)),
          findsNothing);
      expect(_inBack(find.text('play')), findsNothing);
      expect(_inBack(find.textContaining('regular')), findsNothing);
      _expectNoClutter(tester, 'play back');
    });

    testWidgets('every Unit 2A verb flips cleanly without clutter',
        (tester) async {
      final verbs = _unit2aVerbs();
      expect(verbs, isNotEmpty);
      await _pump(tester, words: verbs);

      final expected = <String, String>{
        'talk': 'talked',
        'go': 'went',
        'play': 'played',
        'stay': 'stayed',
        'clean': 'cleaned',
        'read': 'read',
        'visit': 'visited',
        'swim': 'swam',
        'see': 'saw',
        'have': 'had',
        'eat': 'ate',
      };

      for (final v in verbs) {
        final answer = expected[v.word]!;
        expect(_inFront(find.text(v.word)), findsOneWidget,
            reason: 'front of ${v.word}');
        await _tapFlip(tester);

        if (answer.toLowerCase() == v.word.toLowerCase()) {
          // e.g. 'read': never repeat 'read' on the back card
          expect(_inBack(find.byKey(const ValueKey('flashcard_back_answer'))),
              findsNothing);
          expect(_inBack(find.text(v.word)), findsNothing);
        } else {
          final answerFinder =
              _inBack(find.byKey(const ValueKey('flashcard_back_answer')));
          expect(answerFinder, findsOneWidget);
          expect(tester.widget<Text>(answerFinder).data, answer,
              reason: 'back of ${v.word}');
          expect(_inBack(find.text(v.word)), findsNothing);
        }

        final entry = kAllVocabFlashcardGlossary[v.word]!;
        expect(_inBack(find.text(entry.khmer)), findsOneWidget);
        expect(_inBack(find.text(entry.grammarExample)), findsOneWidget);
        expect(_inBack(find.text(entry.definition)), findsNothing);
        expect(_inBack(find.textContaining('(')), findsNothing,
            reason: 'notes clutter on back of ${v.word}');
        expect(_inBack(find.textContaining('→')), findsNothing);
        _expectNoClutter(tester, 'back of ${v.word}');
        await _tapNext(tester);
      }
    });
  });

  group('Regular Vocabulary cards (Ring-Bound Fanned Pastel Deck)', () {
    testWidgets(
        'homework, jar, history, beach show Khmer ON TOP + definition BELOW',
        (tester) async {
      await _pump(tester, words: [
        _w('n1', 'homework', 'did homework'),
        _w('n2', 'jar', 'A container for rice or water'),
        _w('n3', 'history', ''),
        _w('n4', 'beach', 'Sandy shore by the sea'),
        _w('n5', 'mystery', ''),
      ]);

      // 1. homework (Unit 2B)
      expect(_inFront(find.text('homework')), findsOneWidget);
      await _tapFlip(tester);
      final hwKhmer = _inBack(find.text('កិច្ចការផ្ទះ'));
      final hwDef =
          _inBack(find.text(kAllVocabFlashcardGlossary['homework']!.definition));
      expect(hwKhmer, findsOneWidget);
      expect(hwDef, findsOneWidget);
      expect(tester.getTopLeft(hwKhmer).dy,
          lessThan(tester.getTopLeft(hwDef).dy));
      expect(_inBack(find.text('homework')), findsNothing);
      _expectNoClutter(tester, 'homework back');

      // 2. jar (Unit 5B)
      await _tapNext(tester);
      expect(_inFront(find.text('jar')), findsOneWidget);
      await _tapFlip(tester);
      final jarKhmer = _inBack(find.text('កែវក្រឡ'));
      final jarDef =
          _inBack(find.text(kAllVocabFlashcardGlossary['jar']!.definition));
      expect(jarKhmer, findsOneWidget);
      expect(jarDef, findsOneWidget);
      expect(tester.getTopLeft(jarKhmer).dy,
          lessThan(tester.getTopLeft(jarDef).dy));
      expect(_inBack(find.text('jar')), findsNothing);
      _expectNoClutter(tester, 'jar back');

      // 3. history (Unit 1A)
      await _tapNext(tester);
      expect(_inFront(find.text('history')), findsOneWidget);
      await _tapFlip(tester);
      expect(_inBack(find.text('ប្រវត្តិវិទ្យា')), findsOneWidget);
      expect(_inBack(find.textContaining('(History)')), findsNothing);
      expect(_inBack(find.text('history')), findsNothing);
      _expectNoClutter(tester, 'history back');

      // 4. beach (Unit 2A)
      await _tapNext(tester);
      expect(_inFront(find.text('beach')), findsOneWidget);
      expect(_inFront(find.text('/beach/')), findsNothing);
      await _tapFlip(tester);
      expect(
          _inBack(find.text(kAllVocabFlashcardGlossary['beach']!.khmer)),
          findsOneWidget);
      expect(
          _inBack(find.text(kAllVocabFlashcardGlossary['beach']!.definition)),
          findsOneWidget);
      expect(_inBack(find.text('beach')), findsNothing);
      _expectNoClutter(tester, 'beach back');

      // 5. unknown synthetic word 'mystery'
      await _tapNext(tester);
      expect(_inFront(find.text('mystery')), findsOneWidget);
      await _tapFlip(tester);
      expect(_inBack(find.text('mystery')), findsNothing);
      _expectNoClutter(tester, 'mystery back');
    });

    for (final unit in ['1A', '1B', '2A', '9Z']) {
      testWidgets('fallback words for unit $unit never show placeholder/clutter',
          (tester) async {
        await _pump(tester, words: const [], unitId: unit);
        for (var i = 0; i < 6; i++) {
          _expectNoClutter(tester, 'fallback $unit front #$i');
          await _tapFlip(tester);
          _expectNoClutter(tester, 'fallback $unit back #$i');
          await _tapNext(tester);
        }
      });
    }
  });

  group('Word Blitz', () {
    testWidgets('never shows the placeholder, incl. transformation words',
        (tester) async {
      await _pump(tester, words: [
        ..._unit2aVerbs(),
        _w('b1', 'beach', 'Sandy shore by the sea'),
        _w('b2', 'history', ''),
        _w('b3', 'mystery', ''),
      ], unitId: '2A');
      await tester.tap(find.byType(Tab).at(1));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Start 60-Second Blitz!'));
      await tester.pump(const Duration(milliseconds: 300));
      for (var i = 0; i < 6; i++) {
        _expectNoClutter(tester, 'blitz question #$i');
        expect(find.textContaining('→ went'), findsNothing);
        expect(find.textContaining('irregular'), findsNothing);
        final opts = find.descendant(
          of: find.byType(InkWell),
          matching: find.byType(Text),
        );
        expect(opts, findsWidgets);
        await tester.pump(const Duration(seconds: 2));
      }
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });

  group('High-contrast surfaces (no white-on-white)', () {
    for (final theme in AppVisualTheme.values) {
      testWidgets(
          'front/back/buttons/AppBar are high-contrast in ${theme.name} theme',
          (tester) async {
        await _pump(
          tester,
          words: [
            _w('c1', 'go', 'go → went (irregular)'),
            _w('c2', 'homework', 'did homework'),
          ],
          theme: theme,
          backgroundColor: Colors.white,
        );

        // --- AppBar
        final appBar = tester.widget<AppBar>(find.byType(AppBar));
        expect(appBar.foregroundColor, _kDarkText);
        final title = tester.widget<Text>(
            find.textContaining('Flashcards & Word Blitz'));
        expect(title.style?.color, _kDarkText);
        expect(_contrast(_kDarkText, Colors.white), greaterThanOrEqualTo(4.5));

        // --- Grammar Front card (white interior)
        final front = tester.widget<Card>(_frontCard());
        expect(front.color, Colors.white);
        final frontWord = tester.widget<Text>(_inFront(find.text('go')));
        expect(frontWord.style?.color, _kDarkText);
        expect(_contrast(frontWord.style!.color!, Colors.white),
            greaterThanOrEqualTo(4.5));

        // --- Buttons
        final flipBtn = tester.widget<FilledButton>(find.byWidgetPredicate(
            (w) =>
                w is FilledButton &&
                _resolve(w.style?.backgroundColor) == const Color(0xFF4338CA)));
        expect(_resolve(flipBtn.style?.foregroundColor), Colors.white);
        expect(
            _contrast(const Color(0xFF4338CA), Colors.white),
            greaterThanOrEqualTo(4.5));

        final outlined = tester
            .widgetList<OutlinedButton>(find.byType(OutlinedButton))
            .toList();
        expect(outlined.length, 2);
        for (final b in outlined) {
          expect(_resolve(b.style?.foregroundColor), const Color(0xFF1E293B));
          expect(_resolve(b.style?.backgroundColor), Colors.white);
        }

        final tonal = tester.widget<FilledButton>(find.byWidgetPredicate(
            (w) =>
                w is FilledButton &&
                _resolve(w.style?.backgroundColor) == const Color(0xFFE0E7FF)));
        expect(_resolve(tonal.style?.foregroundColor), const Color(0xFF312E81));
        expect(
            _contrast(const Color(0xFF312E81), const Color(0xFFE0E7FF)),
            greaterThanOrEqualTo(4.5));

        // --- Grammar Back card (white interior)
        await _tapFlip(tester);
        final back = tester.widget<Card>(_backCard());
        expect(back.color, Colors.white);
        for (final t in tester.widgetList<Text>(_inBack(find.byType(Text)))) {
          final c = t.style?.color;
          if (c != null) {
            expect(_contrast(c, Colors.white), greaterThanOrEqualTo(4.5),
                reason: 'low contrast grammar text "${t.data}" in ${theme.name}');
          }
        }

        // --- Regular Vocab Front (white window) & Back (warm ivory #FFFDF7)
        await _tapNext(tester);
        final vocabFrontWord =
            tester.widget<Text>(_inFront(find.text('homework')));
        expect(_contrast(vocabFrontWord.style!.color!, Colors.white),
            greaterThanOrEqualTo(4.5));

        await _tapFlip(tester);
        const ivory = Color(0xFFFFFDF7);
        for (final t in tester.widgetList<Text>(_inBack(find.byType(Text)))) {
          final c = t.style?.color;
          if (c != null) {
            expect(_contrast(c, ivory), greaterThanOrEqualTo(4.5),
                reason: 'low contrast vocab text "${t.data}" in ${theme.name}');
          }
        }
      });
    }

    testWidgets('Blitz start card is white with dark text and solid button',
        (tester) async {
      await _pump(
        tester,
        words: [_w('d1', 'beach', 'Sandy shore by the sea')],
        theme: AppVisualTheme.classic,
        backgroundColor: Colors.white,
      );
      await tester.tap(find.byType(Tab).at(1));
      await tester.pumpAndSettle();
      final heading = tester.widget<Text>(find.text('⚡ 60-Second Word Blitz!'));
      expect(heading.style?.color, _kDarkText);
      final startCard = tester.widget<Card>(find.ancestor(
          of: find.text('⚡ 60-Second Word Blitz!'),
          matching: find.byType(Card)));
      expect(startCard.color, Colors.white);
      final start = tester.widget<FilledButton>(find.byWidgetPredicate((w) =>
          w is FilledButton &&
          _resolve(w.style?.backgroundColor) == const Color(0xFFC2410C)));
      expect(_resolve(start.style?.foregroundColor), Colors.white);
      expect(_contrast(const Color(0xFFC2410C), Colors.white),
          greaterThanOrEqualTo(4.5));
    });
  });
}
