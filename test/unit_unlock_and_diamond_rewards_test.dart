import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/models/vocab_models.dart';
import 'package:vocab_teacher_app/screens/unit_unlock_dialog.dart';
import 'package:vocab_teacher_app/services/google_drive_sync_service.dart';
import 'package:vocab_teacher_app/utils/app_logic_helpers.dart';

void main() {
  group('Unit Unlock Requirements & Rules', () {
    test('Units 1, 2, 3 are unlocked by default; Units 4+ require unlocking', () {
      expect(isParentUnitUnlocked(unitNumber: 1), isTrue);
      expect(isParentUnitUnlocked(unitNumber: 2), isTrue);
      expect(isParentUnitUnlocked(unitNumber: 3), isTrue);

      expect(isParentUnitUnlocked(unitNumber: 4), isFalse);
      expect(isParentUnitUnlocked(unitNumber: 5), isFalse);
      expect(isParentUnitUnlocked(unitNumber: 12), isFalse);
      expect(isParentUnitUnlocked(unitNumber: 35), isFalse);
    });

    test('Teacher mode unlocks all units without restrictions', () {
      for (int u = 1; u <= 35; u++) {
        expect(isParentUnitUnlocked(unitNumber: u, isTeacher: true), isTrue);
      }
    });

    test('Unlocked units list unlocks specific units 4..35', () {
      const unlocked = [1, 2, 3, 4, 10];
      expect(isParentUnitUnlocked(unitNumber: 4, unlockedUnits: unlocked), isTrue);
      expect(isParentUnitUnlocked(unitNumber: 10, unlockedUnits: unlocked), isTrue);
      expect(isParentUnitUnlocked(unitNumber: 5, unlockedUnits: unlocked), isFalse);
    });
  });

  group('Diamond Reward System', () {
    test('Awards 1 diamond for game full score on first attempt', () {
      final diamonds = computeDiamondsForAttempt(
        itemType: 'game',
        score: 100,
        maxScore: 100,
        hasPriorAttempt: false,
      );
      expect(diamonds, equals(1));
    });

    test('Awards 2 diamonds for test full score on first attempt', () {
      final diamonds = computeDiamondsForAttempt(
        itemType: 'test',
        score: 50,
        maxScore: 50,
        hasPriorAttempt: false,
      );
      expect(diamonds, equals(2));
    });

    test('Awards 0 diamonds if score is not full score', () {
      final partialGame = computeDiamondsForAttempt(
        itemType: 'game',
        score: 95,
        maxScore: 100,
        hasPriorAttempt: false,
      );
      expect(partialGame, equals(0));

      final partialTest = computeDiamondsForAttempt(
        itemType: 'test',
        score: 49,
        maxScore: 50,
        hasPriorAttempt: false,
      );
      expect(partialTest, equals(0));
    });

    test('Awards 0 diamonds on replay (hasPriorAttempt == true)', () {
      final replayGame = computeDiamondsForAttempt(
        itemType: 'game',
        score: 100,
        maxScore: 100,
        hasPriorAttempt: true,
      );
      expect(replayGame, equals(0));

      final replayTest = computeDiamondsForAttempt(
        itemType: 'test',
        score: 50,
        maxScore: 50,
        hasPriorAttempt: true,
      );
      expect(replayTest, equals(0));
    });
  });

  group('Deterministic Activation Key Generator (\$1 Payment)', () {
    test('Generates deterministic 8-character mixed alphanumeric key', () {
      final key1 = generateUnitActivationCode(
        unitNumber: 4,
        requestId: 'EG11-U4-DEV1',
      );
      final key2 = generateUnitActivationCode(
        unitNumber: 4,
        requestId: 'EG11-U4-DEV1',
      );

      expect(key1.length, equals(8));
      expect(key1, equals(key2));
      expect(RegExp(r'^[A-Za-z0-9]{8}$').hasMatch(key1), isTrue);
    });

    test('verifyUnitActivationCode validates correct key and rejects invalid', () {
      const unit = 5;
      const reqId = 'EG11-U5-ABCD';
      final validKey = generateUnitActivationCode(
        unitNumber: unit,
        requestId: reqId,
      );

      expect(
        verifyUnitActivationCode(
          unitNumber: unit,
          requestId: reqId,
          enteredCode: validKey,
        ),
        isTrue,
      );

      expect(
        verifyUnitActivationCode(
          unitNumber: unit,
          requestId: reqId,
          enteredCode: 'WRONGKEY',
        ),
        isFalse,
      );

      // Master key bypass
      expect(
        verifyUnitActivationCode(
          unitNumber: unit,
          requestId: reqId,
          enteredCode: 'MASTER-U5',
        ),
        isTrue,
      );
    });
  });

  group('LeaderboardEntry totalDiamonds & unlockedUnits persistence', () {
    test('LeaderboardEntry serializes and deserializes diamonds and unlocked units', () {
      final entry = LeaderboardEntry(
        studentName: 'Sokha',
        totalPoints: 250,
        totalStars: 45,
        totalDiamonds: 7,
        unlockedUnits: [1, 2, 3, 4, 8],
      );

      final json = entry.toJson();
      expect(json['totalDiamonds'], equals(7));
      expect(json['unlockedUnits'], equals([1, 2, 3, 4, 8]));

      final restored = LeaderboardEntry.fromJson(json);
      expect(restored.totalDiamonds, equals(7));
      expect(restored.unlockedUnits, equals([1, 2, 3, 4, 8]));
    });

    test('Local persistence of unlocked units via GoogleDriveSyncService', () async {
      final tempDir = await Directory.systemTemp.createTemp('unlocked_units_test_');
      addTearDown(() async {
        try {
          if (await tempDir.exists()) {
            await tempDir.delete(recursive: true);
          }
        } catch (_) {}
      });

      final service = GoogleDriveSyncService(debugDocsDirProvider: () => tempDir);
      final initial = await service.loadUnlockedUnitsLocally();
      expect(initial, equals([1, 2, 3]));

      await service.saveUnlockedUnitsLocally([1, 2, 3, 4, 5]);
      final updated = await service.loadUnlockedUnitsLocally();
      expect(updated, equals([1, 2, 3, 4, 5]));
    });
  });

  group('UnitUnlockDialog Widget Tests', () {
    testWidgets('Renders all 3 unlock mechanisms: Pay \$1, 100 Stars, 10 Diamonds',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UnitUnlockDialog(
              unitNumber: 4,
              unitTitle: 'Families and Friends',
              currentStars: 150,
              currentDiamonds: 12,
              deviceRequestId: 'EG11-U4-DEVTEST',
              onUnlockWithKey: (key) async => true,
              onUnlockWithStars: () async => true,
              onUnlockWithDiamonds: () async => true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Unlock Unit 4'), findsOneWidget);
      expect(find.text('Pay \$1'), findsOneWidget);
      expect(find.text('100 Stars'), findsOneWidget);
      expect(find.text('10 Diamonds'), findsOneWidget);

      // Verifying payment tab shows request ID
      expect(find.text('EG11-U4-DEVTEST'), findsOneWidget);

      // Switch to Stars tab
      await tester.tap(find.text('100 Stars'));
      await tester.pumpAndSettle();
      expect(find.text('100 Stars = 1 Unit Unlock'), findsOneWidget);
      expect(find.byKey(const Key('unlock_unit_with_stars_btn')), findsOneWidget);

      // Switch to Diamonds tab
      await tester.tap(find.text('10 Diamonds'));
      await tester.pumpAndSettle();
      expect(find.text('10 Diamonds = 1 Unit Unlock'), findsOneWidget);
      expect(find.text('+1 💎 for 100% full score on any game on 1st attempt'), findsOneWidget);
      expect(find.text('+2 💎 for 100% full score on any test on 1st attempt'), findsOneWidget);
      expect(find.byKey(const Key('unlock_unit_with_diamonds_btn')), findsOneWidget);
    });

    testWidgets('TeacherActivationCodeGeneratorDialog generates key for teacher',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TeacherActivationCodeGeneratorDialog(initialUnitNumber: 4),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Unit Activation Key Generator'), findsOneWidget);
      await tester.enterText(
        find.byType(TextField),
        'EG11-U4-ABCD',
      );
      await tester.pumpAndSettle();

      final expectedKey = generateUnitActivationCode(
        unitNumber: 4,
        requestId: 'EG11-U4-ABCD',
      );
      expect(find.text(expectedKey), findsOneWidget);
    });
  });
}
