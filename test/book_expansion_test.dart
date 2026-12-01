import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/book_content_seed.dart';
import 'package:vocab_teacher_app/models/unit_seed_bundle.dart';
import 'package:vocab_teacher_app/screens/unit_test_screen.dart'
    show kPointsPerTestItem;

void main() {
  const expectedUnitOrder = [
    '1A',
    '1B',
    '2A',
    '2B',
    '3A',
    '3B',
    '4A',
    '4B',
    '5A',
    '5B',
    '6',
    '7A',
    '7B',
    '8A',
    '8B',
    '9A',
    '9B',
    '10A',
    '10B',
    '11A',
    '11B',
    '12',
    '13A',
    '13B',
    '14A',
    '14B',
    '15A',
    '15B',
    '16A',
    '16B',
    '17A',
    '17B',
    '18',
    '19',
    '20',
    '21A',
    '21B',
    '22A',
    '22B',
    '23A',
    '23B',
    '24A',
    '24B',
    '25A',
    '25B',
    '26',
    '27A',
    '27B',
    '28A',
    '28B',
    '29A',
    '29B',
    '30A',
    '30B',
    '31A',
    '31B',
    '32',
    '33',
    '34',
    '35',
  ];

  const fourPageReviewUnits = {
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

  void expectNonEmptyAssetFile(String assetPath, String contextLabel) {
    final trimmed = assetPath.trim();
    expect(
      trimmed,
      isNotEmpty,
      reason: 'Empty asset path for $contextLabel',
    );
    final file = File(trimmed);
    expect(
      file.existsSync(),
      isTrue,
      reason: 'Missing asset file "$trimmed" ($contextLabel)',
    );
    expect(
      file.lengthSync(),
      greaterThan(0),
      reason: 'Zero-byte asset file "$trimmed" ($contextLabel)',
    );
  }

  group('Full 60-unit book expansion seed verification (1A..35)', () {
    test('seedUnits() returns all 60 distinct unit IDs in expected order', () {
      final units = BookContentSeed.seedUnits();
      final unitIds = units.map((u) => u.unitId).toList();
      expect(unitIds, equals(expectedUnitOrder));
      expect(unitIds.toSet().length, equals(60));
    });

    test('every NA/NB unit pair shares the exact same topic suffix after —', () {
      final units = BookContentSeed.seedUnits();
      final byId = {for (final u in units) u.unitId.trim().toUpperCase(): u};
      for (final u in units) {
        final uid = u.unitId.trim().toUpperCase();
        final match = RegExp(r'^(\d+)A$').firstMatch(uid);
        if (match == null) continue;
        final bId = '${match.group(1)!}B';
        final unitB = byId[bId];
        expect(unitB, isNotNull, reason: 'Missing sibling unit $bId for $uid');
        expect(u.title, contains('—'), reason: '${u.unitId} title missing —');
        expect(
          unitB!.title,
          contains('—'),
          reason: '${unitB.unitId} title missing —',
        );
        final aTopic = u.title.split('—').sublist(1).join('—').trim();
        final bTopic = unitB.title.split('—').sublist(1).join('—').trim();
        expect(aTopic, isNotEmpty, reason: '${u.unitId} empty topic suffix');
        expect(
          bTopic,
          equals(aTopic),
          reason:
              'Unit pair $uid / $bId topic mismatch: "${u.title}" vs "${unitB.title}"',
        );
      }
    });

    test(
      'every unit has 5 games (300 total), unique IDs, valid specs for 2A..35 games 1-4, and >=1 read-along passage',
      () {
        final units = BookContentSeed.seedUnits();
        final allGameIds = <String>{};
        final passages = BookContentSeed.seedReadAlongPassages();
        final passageIds = <String>{};
        for (final p in passages) {
          expect(
            passageIds.add(p.id),
            isTrue,
            reason: 'Duplicate read-along passage ID "${p.id}"',
          );
        }
        var totalGames = 0;

        for (final u in units) {
          final unitGames = BookContentSeed.gamesForUnit(u.unitId);
          expect(
            unitGames.length,
            equals(5),
            reason: 'Unit ${u.unitId} should have exactly 5 games',
          );
          totalGames += unitGames.length;

          for (final g in unitGames) {
            expect(
              allGameIds.add(g.id),
              isTrue,
              reason: 'Duplicate game ID "${g.id}"',
            );
            if (u.unitId != '1A' && u.unitId != '1B' && g.gameNumber <= 4) {
              final spec = BookContentSeed.gameSpecForId(g.id);
              expect(
                spec,
                isNotNull,
                reason: 'Missing gameSpecForId("${g.id}") for unit ${u.unitId}',
              );
              switch (spec!) {
                case SorterGameSpec s:
                  expect(s.categories, isNotEmpty, reason: '${g.id} categories');
                  expect(s.items, isNotEmpty, reason: '${g.id} items');
                  final catIds = s.categories.map((c) => c.id).toSet();
                  for (final item in s.items) {
                    expect(
                      catIds.contains(item.correctCategoryId),
                      isTrue,
                      reason:
                          '${g.id} item "${item.text}" references unknown category "${item.correctCategoryId}"',
                    );
                  }
                case QuizDetectiveGameSpec q:
                  expect(q.items, isNotEmpty, reason: '${g.id} items');
                  for (final item in q.items) {
                    expect(
                      item.choices.length,
                      greaterThanOrEqualTo(2),
                      reason: '${g.id} question "${item.question}" choices',
                    );
                    expect(
                      item.correctIndex,
                      inInclusiveRange(0, item.choices.length - 1),
                      reason: '${g.id} question "${item.question}" correctIndex',
                    );
                  }
                case SentenceBuilderGameSpec sb:
                  expect(sb.items, isNotEmpty, reason: '${g.id} items');
                  for (final item in sb.items) {
                    expect(
                      item.wordTiles.isNotEmpty || item.choiceOptions.isNotEmpty,
                      isTrue,
                      reason: '${g.id} item "${item.prompt}" has no tiles/choices',
                    );
                  }
                case WordScrambleGameSpec ws:
                  expect(ws.items, isNotEmpty, reason: '${g.id} items');
                  for (final item in ws.items) {
                    expect(
                      item.targetWord.trim(),
                      isNotEmpty,
                      reason: '${g.id} empty targetWord',
                    );
                  }
              }
            }
          }

          final unitPassages = passages
              .where(
                (p) => p.unitId.trim().toUpperCase() == u.unitId.toUpperCase(),
              )
              .toList();
          expect(
            unitPassages.length,
            greaterThanOrEqualTo(1),
            reason: 'Unit ${u.unitId} should have at least 1 read-along passage',
          );
        }

        expect(totalGames, equals(300));
        expect(BookContentSeed.allGames().length, equals(300));
      },
    );

    test(
      'every parent unit (1..35) has exactly 2 UnitTestModels (70 total) with 10G + 10V + 5P = 25 items (50 pts max), unique IDs/accessCodes, and zero repetition across Games 1–4 and Tests 1–2',
      () {
        final units = BookContentSeed.seedUnits();
        final categories = BookContentSeed.seedCategories();
        final tests = BookContentSeed.seedUnitTests();

        expect(tests.length, equals(70), reason: 'Expected 70 parent-unit tests');

        final catIds = <String>{};
        final codesByParentUnit = <String, Set<String>>{};
        for (final cat in categories) {
          expect(
            catIds.add(cat.id),
            isTrue,
            reason: 'Duplicate category ID "${cat.id}"',
          );
          final code = cat.accessCode.trim();
          expect(code, isNotEmpty, reason: 'Empty accessCode on ${cat.id}');
          final uid = BookContentSeed.resolveUnitIdFromBookName(cat.bookName);
          expect(
            codesByParentUnit.putIfAbsent(uid, () => <String>{}).add(code),
            isTrue,
            reason: 'Duplicate accessCode "$code" within Unit $uid (${cat.id})',
          );
        }

        final testIds = <String>{};
        final testCodesByParent = <String, Set<String>>{};
        for (final t in tests) {
          expect(
            testIds.add(t.id),
            isTrue,
            reason: 'Duplicate test ID "${t.id}"',
          );
          final code = t.accessCode.trim();
          expect(code, isNotEmpty, reason: 'Empty accessCode on ${t.id}');
          final uid = t.unitId.trim().toUpperCase();
          expect(
            testCodesByParent.putIfAbsent(uid, () => <String>{}).add(code),
            isTrue,
            reason: 'Duplicate test accessCode "$code" within Parent Unit $uid (${t.id})',
          );
          expect(
            t.grammarQuestions.length,
            equals(10),
            reason: '${t.id} grammarQuestions length',
          );
          expect(
            t.vocabularyQuestions.length,
            equals(10),
            reason: '${t.id} vocabularyQuestions length',
          );
          expect(
            t.pronunciationWords.length,
            equals(5),
            reason: '${t.id} pronunciationWords length',
          );
          final totalItems = t.grammarQuestions.length +
              t.vocabularyQuestions.length +
              t.pronunciationWords.length;
          expect(totalItems, equals(25), reason: '${t.id} total items');
          expect(
            t.totalPossiblePoints * kPointsPerTestItem,
            equals(50),
            reason: '${t.id} max points',
          );
          for (final q in [...t.grammarQuestions, ...t.vocabularyQuestions]) {
            expect(
              q.correctIndex,
              inInclusiveRange(0, q.options.length - 1),
              reason: '${t.id} question "${q.prompt}" invalid correctIndex',
            );
            if (q.correctAnswer.trim().isNotEmpty) {
              expect(
                q.options[q.correctIndex].trim(),
                equals(q.correctAnswer.trim()),
                reason: '${t.id} question "${q.prompt}" options[correctIndex] != correctAnswer',
              );
            }
          }
        }

        int groupedSubUnitCount = 0;
        for (int n = 1; n <= 35; n++) {
          final subs = BookContentSeed.subUnitsForParent(units, n);
          expect(
            subs,
            isNotEmpty,
            reason: 'Parent Unit $n has no sub-units in seedUnits()',
          );
          groupedSubUnitCount += subs.length;

          final parentTests = tests
              .where(
                (t) =>
                    BookContentSeed.parentUnitIdFor(t.unitId) == '$n' &&
                    t.unitId.trim() == '$n',
              )
              .toList();
          expect(
            parentTests.length,
            equals(2),
            reason: 'Parent Unit $n should have exactly 2 tests (Test 1 & Test 2)',
          );
          expect(
            parentTests.any((t) => t.id == 'test_unit_${n}_1'),
            isTrue,
            reason: 'Missing test_unit_${n}_1 for Parent Unit $n',
          );
          expect(
            parentTests.any((t) => t.id == 'test_unit_${n}_2'),
            isTrue,
            reason: 'Missing test_unit_${n}_2 for Parent Unit $n',
          );

          // Zero-repetition check across Test 1 & Test 2, and between Games 1–4 and Tests 1–2
          final seenTestPrompts = <String>{};
          final seenGameSignatures = <String>{};
          String norm(String raw) =>
              raw.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

          for (final t in parentTests) {
            for (final q in [...t.grammarQuestions, ...t.vocabularyQuestions]) {
              final key = norm(q.prompt);
              expect(
                seenTestPrompts.add(key),
                isTrue,
                reason: 'Duplicate question prompt in Parent Unit $n (${t.id}): "${q.prompt}"',
              );
            }
          }

          for (final sub in subs) {
            for (final g in BookContentSeed.gamesForUnit(sub.unitId)) {
              if (g.gameNumber > 4) continue;
              final spec = BookContentSeed.gameSpecForId(g.id);
              if (spec == null) continue;
              switch (spec) {
                case SorterGameSpec _:
                case WordScrambleGameSpec _:
                  break;
                case QuizDetectiveGameSpec qd:
                  for (final item in qd.items) {
                    final qKey = norm(item.question);
                    final sigKey =
                        '${norm(item.clueText)}|$qKey|${item.choices.map(norm).join('|')}';
                    expect(
                      seenGameSignatures.add(sigKey),
                      isTrue,
                      reason: 'Duplicate QuizDetective item in Unit $n (${g.id}): "${item.question}"',
                    );
                    expect(
                      seenTestPrompts.contains(qKey),
                      isFalse,
                      reason: 'Repeated prompt between Games 1–4 and Tests 1–2 in Unit $n (${g.id}): "${item.question}"',
                    );
                  }
                case SentenceBuilderGameSpec sb:
                  for (final item in sb.items) {
                    final pKey = norm(item.prompt);
                    final sigKey = '$pKey|${norm(item.answerSentence)}';
                    expect(
                      seenGameSignatures.add(sigKey),
                      isTrue,
                      reason: 'Duplicate SentenceBuilder item in Unit $n (${g.id}): "${item.prompt}"',
                    );
                    expect(
                      seenTestPrompts.contains(pKey),
                      isFalse,
                      reason: 'Repeated prompt between Games 1–4 and Tests 1–2 in Unit $n (${g.id}): "${item.prompt}"',
                    );
                  }
              }
            }
          }
        }
        expect(groupedSubUnitCount, equals(60));
      },
    );

    test(
      'every referenced image asset in units, categories, tests, book pages, and game covers exists and is non-empty',
      () {
        final units = BookContentSeed.seedUnits();
        for (final u in units) {
          expectNonEmptyAssetFile(u.coverImagePath, 'unit cover ${u.unitId}');

          final pageAssets = BookContentSeed.bookPageAssetsForUnit(u.unitId);
          final expectedPages =
              fourPageReviewUnits.contains(u.unitId.trim()) ? 4 : 3;
          expect(
            pageAssets.length,
            equals(expectedPages),
            reason: 'book page count for ${u.unitId}',
          );
          for (final pageAsset in pageAssets) {
            expectNonEmptyAssetFile(pageAsset, 'book page for ${u.unitId}');
          }

          for (final g in BookContentSeed.gamesForUnit(u.unitId)) {
            expectNonEmptyAssetFile(
              'assets/game_covers/${g.id}.jpg',
              'game cover ${g.id}',
            );
          }
        }

        for (final cat in BookContentSeed.seedCategories()) {
          if (cat.coverImagePath.trim().isNotEmpty) {
            expectNonEmptyAssetFile(
              cat.coverImagePath,
              'category cover ${cat.id}',
            );
          }
          for (final w in cat.words) {
            for (final img in w.imagePaths) {
              expectNonEmptyAssetFile(
                img,
                'category ${cat.id} word "${w.word}"',
              );
            }
          }
        }

        for (final t in BookContentSeed.seedUnitTests()) {
          for (final pw in t.pronunciationWords) {
            for (final img in pw.imagePaths) {
              expectNonEmptyAssetFile(
                img,
                'test ${t.id} pronunciation word "${pw.word}"',
              );
            }
          }
        }
      },
    );
  });
}
