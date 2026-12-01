import 'dart:convert';
import 'dart:io';
import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/models/vocab_models.dart';
import 'package:vocab_teacher_app/services/google_drive_sync_service.dart';
import 'package:vocab_teacher_app/utils/app_logic_helpers.dart';

void main() {
  group('Pending homework badge & completion logic', () {
    final hwTest = HomeworkAssignment(
      id: 'HW_1',
      unitId: '1A',
      title: 'Unit 1A Test 1',
      targetType: 'test',
      targetId: 'test_1a_1',
    );
    final hwGame = HomeworkAssignment(
      id: 'HW_2',
      unitId: '1A',
      title: 'Unit 1A Game 1',
      targetType: 'game',
      targetId: 'game_1a_1',
    );
    final hwTask = HomeworkAssignment(
      id: 'HW_3',
      unitId: '1B',
      title: 'Unit 1B Custom Task',
      targetType: 'task',
      targetId: '',
    );
    final announcement = HomeworkAssignment(
      id: 'ANN_1',
      unitId: 'ALL',
      title: 'Class Notice',
      targetType: 'announcement',
      targetId: '',
    );
    final otherStudentHw = HomeworkAssignment(
      id: 'HW_4',
      unitId: '1A',
      title: 'Extra Practice',
      targetType: 'exercise',
      targetId: 'ex_1a_1',
      assignedStudents: ['Sokha'],
    );

    final allHomeworks = [hwTest, hwGame, hwTask, announcement, otherStudentHw];

    test('counts 3 pending homeworks before completion (ignoring announcements & other students)', () {
      expect(
        countPendingHomeworksForStudent(allHomeworks, 'Dara', const []),
        3,
      );
    });

    test('decrements 3 -> 2 -> 1 -> 0 as test, game, and task are completed (case-insensitive)', () {
      final subs = <StudentSubmissionRecord>[];

      // Complete test (matched by targetId with mixed case)
      subs.add(
        StudentSubmissionRecord(
          id: 's1',
          studentName: '  dara ',
          unitId: '1A',
          itemType: 'test',
          itemId: 'TEST_1A_1',
          itemTitle: 'Unit 1A Test 1',
          homeworkId: '',
          totalScore: 40,
          maxScore: 50,
        ),
      );
      expect(countPendingHomeworksForStudent(allHomeworks, 'Dara', subs), 2);

      // Complete game (matched by homeworkId)
      subs.add(
        StudentSubmissionRecord(
          id: 's2',
          studentName: 'Dara',
          unitId: '1A',
          itemType: 'game',
          itemId: 'game_1a_1',
          itemTitle: 'Unit 1A Game 1',
          homeworkId: 'hw_2',
          totalScore: 8,
          maxScore: 10,
        ),
      );
      expect(countPendingHomeworksForStudent(allHomeworks, 'Dara', subs), 1);

      // Complete custom task (matched by hw.id as itemId)
      subs.add(
        StudentSubmissionRecord(
          id: 's3',
          studentName: 'Dara',
          unitId: '1B',
          itemType: 'task',
          itemId: 'hw_3',
          itemTitle: 'Unit 1B Custom Task',
          homeworkId: 'HW_3',
          totalScore: 10,
          maxScore: 10,
        ),
      );
      expect(countPendingHomeworksForStudent(allHomeworks, 'Dara', subs), 0);
    });

    test('isHomeworkDoneByStudent returns false when studentName is empty', () {
      final subs = [
        StudentSubmissionRecord(
          id: 's1',
          studentName: '',
          unitId: '1A',
          itemType: 'test',
          itemId: 'test_1a_1',
          itemTitle: 'Test 1',
          homeworkId: 'HW_1',
          totalScore: 10,
          maxScore: 10,
        ),
      ];
      expect(isHomeworkDoneByStudent(hwTest, '', subs), isFalse);
      expect(isHomeworkDoneByStudent(hwTest, '   ', subs), isFalse);
    });
  });

  group('Unit layout homework filtering', () {
    final hw1AFirst = HomeworkAssignment(
      id: 'hw_1a_1',
      unitId: '1A',
      title: '1A Game',
      targetType: 'game',
      targetId: 'game_1a_1',
    );
    final hw1ASecond = HomeworkAssignment(
      id: 'hw_1a_2',
      unitId: '1A',
      title: '1A Exercise',
      targetType: 'exercise',
      targetId: 'ex_1a_1',
    );
    final hw1B = HomeworkAssignment(
      id: 'hw_1b_1',
      unitId: '1B',
      title: '1B Test',
      targetType: 'test',
      targetId: 'test_1b_1',
    );

    final homeworks = [hw1AFirst, hw1ASecond, hw1B];

    test('shows pending unit homework and returns null once all unit homeworks are completed', () {
      final subs = <StudentSubmissionRecord>[];

      // Initially Unit 1A shows first pending homework
      expect(
        firstPendingUnitHomeworkForStudent(
          homeworks,
          unitId: '1A',
          studentName: 'Lina',
          submissions: subs,
        )?.id,
        'hw_1a_1',
      );

      // Complete first 1A homework -> unit layout advances to second pending 1A homework
      subs.add(
        StudentSubmissionRecord(
          id: 's1',
          studentName: 'Lina',
          unitId: '1A',
          itemType: 'game',
          itemId: 'game_1a_1',
          itemTitle: '1A Game',
          homeworkId: 'hw_1a_1',
          totalScore: 9,
          maxScore: 10,
        ),
      );
      expect(
        firstPendingUnitHomeworkForStudent(
          homeworks,
          unitId: '1A',
          studentName: 'Lina',
          submissions: subs,
        )?.id,
        'hw_1a_2',
      );

      // Complete second 1A homework -> Unit 1A returns null (disappears completely)
      subs.add(
        StudentSubmissionRecord(
          id: 's2',
          studentName: 'Lina',
          unitId: '1A',
          itemType: 'exercise',
          itemId: 'ex_1a_1',
          itemTitle: '1A Exercise',
          homeworkId: 'hw_1a_2',
          totalScore: 10,
          maxScore: 10,
        ),
      );
      expect(
        firstPendingUnitHomeworkForStudent(
          homeworks,
          unitId: '1A',
          studentName: 'Lina',
          submissions: subs,
        ),
        isNull,
      );

      // Unit 1B is still pending for Lina
      expect(
        firstPendingUnitHomeworkForStudent(
          homeworks,
          unitId: '1B',
          studentName: 'Lina',
          submissions: subs,
        )?.id,
        'hw_1b_1',
      );
    });
  });

  group('High-score improvement-delta rule', () {
    test('awards only positive delta over personal best across attempts', () {
      final subs = <StudentSubmissionRecord>[];
      int totalPoints = 0;
      int totalStars = 0;

      // Try 1: 7/10 -> +7 (total 7)
      final prev1 = previousBestScoreForStudentItem(
        subs,
        studentName: 'Kosal',
        itemId: 'practice_spelling_1A',
      );
      final delta1 = computeIncrementalHighScoreDelta(
        newScore: 7,
        previousBest: prev1,
      );
      final stars1 = computeStarsForScore(7, 10);
      final prevStars1 = previousBestStarsForStudentItem(
        subs,
        studentName: 'Kosal',
        itemId: 'practice_spelling_1A',
      );
      expect(delta1, 7);
      totalPoints += delta1;
      totalStars += computeIncrementalStarsDelta(
        newStars: stars1,
        previousBestStars: prevStars1,
      );
      subs.add(
        StudentSubmissionRecord(
          id: 'r1',
          studentName: 'Kosal',
          unitId: '1A',
          itemType: 'exercise',
          itemId: 'practice_spelling_1A',
          itemTitle: 'Word Spelling Challenge',
          totalScore: 7,
          maxScore: 10,
        ),
      );
      expect(totalPoints, 7);
      expect(totalStars, 3); // 70% = 3 stars

      // Try 2: 8/10 -> +1 (total 8)
      final prev2 = previousBestScoreForStudentItem(
        subs,
        studentName: 'kosal',
        itemId: 'PRACTICE_SPELLING_1A',
      );
      final delta2 = computeIncrementalHighScoreDelta(
        newScore: 8,
        previousBest: prev2,
      );
      final stars2 = computeStarsForScore(8, 10);
      final prevStars2 = previousBestStarsForStudentItem(
        subs,
        studentName: 'kosal',
        itemId: 'PRACTICE_SPELLING_1A',
      );
      expect(prev2, 7);
      expect(delta2, 1);
      totalPoints += delta2;
      totalStars += computeIncrementalStarsDelta(
        newStars: stars2,
        previousBestStars: prevStars2,
      );
      subs.add(
        StudentSubmissionRecord(
          id: 'r2',
          studentName: 'Kosal',
          unitId: '1A',
          itemType: 'exercise',
          itemId: 'practice_spelling_1A',
          itemTitle: 'Word Spelling Challenge',
          totalScore: 8,
          maxScore: 10,
        ),
      );
      expect(totalPoints, 8);
      expect(totalStars, 4); // 80% = 4 stars (+1 star)

      // Try 3: 6/10 -> +0 (total stays 8)
      final prev3 = previousBestScoreForStudentItem(
        subs,
        studentName: 'Kosal',
        itemId: 'practice_spelling_1A',
      );
      final delta3 = computeIncrementalHighScoreDelta(
        newScore: 6,
        previousBest: prev3,
      );
      expect(prev3, 8);
      expect(delta3, 0);
      totalPoints += delta3;
      expect(totalPoints, 8);

      // Try 4: 9/10 -> +1 (total 9)
      final prev4 = previousBestScoreForStudentItem(
        subs,
        studentName: 'Kosal',
        itemId: 'practice_spelling_1A',
      );
      final delta4 = computeIncrementalHighScoreDelta(
        newScore: 9,
        previousBest: prev4,
      );
      final stars4 = computeStarsForScore(9, 10);
      final prevStars4 = previousBestStarsForStudentItem(
        subs,
        studentName: 'Kosal',
        itemId: 'practice_spelling_1A',
      );
      expect(delta4, 1);
      totalPoints += delta4;
      totalStars += computeIncrementalStarsDelta(
        newStars: stars4,
        previousBestStars: prevStars4,
      );
      expect(totalPoints, 9);
      expect(totalStars, 5); // 90% = 5 stars (+1 star)

      // Different itemId tracks its own independent personal best
      final otherGamePrev = previousBestScoreForStudentItem(
        subs,
        studentName: 'Kosal',
        itemId: 'practice_speed_quiz_1A',
      );
      expect(otherGamePrev, 0);
      expect(
        hasPriorAttemptForStudentItem(
          subs,
          studentName: 'Kosal',
          itemId: 'practice_speed_quiz_1A',
        ),
        isFalse,
      );
      expect(
        computeIncrementalHighScoreDelta(newScore: 9, previousBest: 7),
        2,
      );
    });
  });

  group('Google Desktop OAuth defaults', () {
    test('built-in client ID and secret defaults are populated', () {
      expect(
        kDefaultGoogleDesktopClientId,
        '867123169750-obltr3df50pt3i930h7f3oepjec7r8us.apps.googleusercontent.com',
      );
      expect(
        kDefaultGoogleDesktopClientSecret,
        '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',
      );
      final service = GoogleDriveSyncService();
      expect(service.desktopOAuthClientId, kDefaultGoogleDesktopClientId);
      expect(
        service.desktopOAuthClientSecret,
        kDefaultGoogleDesktopClientSecret,
      );
    });
  });

  group('Google Account Lock & Cross-Device Score Isolation', () {
    test('validateStudentGoogleAccountLink allows unlinked or exact same Gmail and rejects different or skipped accounts', () {
      final board = [
        LeaderboardEntry(
          studentName: 'កាន សុវ៉ាន់រ៉ា',
          studentClass: '11A',
          linkedGoogleAccount: 'Sovannra.11A@gmail.com',
          totalPoints: 350,
          deviceId: 'dev_original',
        ),
        LeaderboardEntry(
          studentName: 'Unlinked Student',
          studentClass: '11A',
          linkedGoogleAccount: '',
          totalPoints: 120,
          deviceId: 'dev_original',
        ),
      ];

      // Different Gmail for locked student -> rejected with 'No — ...'
      final mismatchErr = validateStudentGoogleAccountLink(
        leaderboard: board,
        studentName: 'កាន សុវ៉ាន់រ៉ា',
        attemptedGoogleAccount: 'other.student@gmail.com',
      );
      expect(mismatchErr, isNotNull);
      expect(mismatchErr, startsWith('No —'));

      // Skipping Gmail on reinstall when locked -> rejected if requireExistingMatchIfLocked
      final skippedErr = validateStudentGoogleAccountLink(
        leaderboard: board,
        studentName: 'កាន សុវ៉ាន់រ៉ា',
        attemptedGoogleAccount: 'Not signed in',
        requireExistingMatchIfLocked: true,
      );
      expect(skippedErr, isNotNull);
      expect(skippedErr, startsWith('No —'));

      // Exact same Gmail (case-insensitive) -> allowed
      expect(
        validateStudentGoogleAccountLink(
          leaderboard: board,
          studentName: 'កាន សុវ៉ាន់រ៉ា',
          attemptedGoogleAccount: 'sovannra.11a@gmail.com',
          requireExistingMatchIfLocked: true,
        ),
        isNull,
      );

      // Unlinked student -> allowed
      expect(
        validateStudentGoogleAccountLink(
          leaderboard: board,
          studentName: 'Unlinked Student',
          attemptedGoogleAccount: 'brandnew@gmail.com',
        ),
        isNull,
      );
    });

    test('reconcileIncomingLeaderboardForDevice isolates unlinked or mismatched-device scores while syncing matching Google account', () {
      final incomingCloud = [
        LeaderboardEntry(
          studentName: 'Dara',
          studentClass: '11A',
          linkedGoogleAccount: '',
          totalPoints: 500,
          totalStars: 15,
          lessonsCompleted: 8,
          streakDays: 5,
          unlockedBadges: const ['first_step', 'pts_500'],
          deviceId: 'dev_phone_1',
        ),
        LeaderboardEntry(
          studentName: 'Sokha',
          studentClass: '11A',
          linkedGoogleAccount: 'sokha@gmail.com',
          totalPoints: 620,
          totalStars: 18,
          lessonsCompleted: 10,
          streakDays: 7,
          unlockedBadges: const ['streak_7'],
          deviceId: 'dev_phone_sokha_1',
        ),
      ];

      // Different/reinstalled device picking unlinked name 'Dara' -> starts at 0 pts, no Phone 1 score leakage
      final isolatedUnlinked = reconcileIncomingLeaderboardForDevice(
        isStudentOnlyDevice: true,
        currentStudentName: 'Dara',
        localGoogleAccount: 'Not signed in',
        localDeviceId: 'dev_phone_2_reinstall',
        localLeaderboard: const [],
        incomingLeaderboard: incomingCloud,
      );
      final daraIsolated =
          isolatedUnlinked.firstWhere((e) => e.studentName == 'Dara');
      expect(daraIsolated.totalPoints, 0);
      expect(daraIsolated.totalStars, 0);
      expect(daraIsolated.lessonsCompleted, 0);
      expect(daraIsolated.deviceId, 'dev_phone_2_reinstall');

      // Different/reinstalled device signing in with SAME Google account 'sokha@gmail.com' -> syncs 620 pts!
      final syncedSameGoogle = reconcileIncomingLeaderboardForDevice(
        isStudentOnlyDevice: true,
        currentStudentName: 'Sokha',
        localGoogleAccount: 'sokha@gmail.com',
        localDeviceId: 'dev_phone_sokha_2',
        localLeaderboard: const [],
        incomingLeaderboard: incomingCloud,
      );
      final sokhaSynced =
          syncedSameGoogle.firstWhere((e) => e.studentName == 'Sokha');
      expect(sokhaSynced.totalPoints, 620);
      expect(sokhaSynced.totalStars, 18);
      expect(sokhaSynced.lessonsCompleted, 10);
      expect(sokhaSynced.streakDays, 7);
      expect(sokhaSynced.unlockedBadges, contains('streak_7'));
    });

    test('mergeLeaderboards prevents unlinked 0-pt shadow stub from overwriting original device metadata', () {
      final syncService = GoogleDriveSyncService();
      final original = LeaderboardEntry(
        studentName: 'Dara',
        studentClass: '11A',
        dateOfBirth: '01/02/2009',
        linkedGoogleAccount: 'dara@gmail.com',
        totalPoints: 450,
        deviceId: 'dev_1',
        updatedAt: DateTime(2026, 11, 16, 10, 0),
      );
      final shadowStub = LeaderboardEntry(
        studentName: 'Dara',
        studentClass: '11A',
        dateOfBirth: '09/09/2009',
        linkedGoogleAccount: '',
        totalPoints: 0,
        deviceId: 'dev_2',
        updatedAt: DateTime(2026, 11, 17, 10, 0),
      );
      final merged = syncService.mergeLeaderboards([original], [shadowStub]);
      expect(merged.single.totalPoints, 450);
      expect(merged.single.linkedGoogleAccount, 'dara@gmail.com');
      expect(merged.single.dateOfBirth, '01/02/2009');
      expect(merged.single.deviceId, 'dev_1');
    });
  });

  group('Profile & settings persistence across sync/updates', () {
    test('restoreFromSyncBundle preserves student profile keys when bundle omits them', () async {
      final tempDir =
          Directory.systemTemp.createTempSync('vocab_profile_sync_test_');
      addTearDown(() => tempDir.deleteSync(recursive: true));
      final service = GoogleDriveSyncService(
        debugDocsDirProvider: () => tempDir,
      );

      await service.saveSettingsLocally({
        'studentName': 'Sokha',
        'studentClass': '11A (2026)',
        'studentDob': '14/05/2009',
        'studentAvatarEmoji': '🦁',
        'profileSetupCompleted': true,
        'bgColorIndex': 2,
      });

      final archive = Archive();
      final teacherSettingsBytes = utf8.encode(jsonEncode({
        'books': ['Unit 1A', 'Unit 1B'],
        'aboutDescription': 'Updated notice from teacher',
        'teacherModePassword': '999',
      }));
      archive.addFile(ArchiveFile(
        GoogleDriveSyncService.settingsFileName,
        teacherSettingsBytes.length,
        teacherSettingsBytes,
      ));
      final emptyListBytes = utf8.encode('[]');
      for (final fileName in [
        GoogleDriveSyncService.manifestFileName,
        GoogleDriveSyncService.unitTestsFileName,
        GoogleDriveSyncService.homeworksFileName,
        GoogleDriveSyncService.submissionsFileName,
        GoogleDriveSyncService.leaderboardFileName,
        GoogleDriveSyncService.rosterFileName,
      ]) {
        archive.addFile(
          ArchiveFile(fileName, emptyListBytes.length, emptyListBytes),
        );
      }

      final zipFile = File('${tempDir.path}/teacher_bundle.zip');
      await zipFile.writeAsBytes(ZipEncoder().encode(archive)!);

      await service.restoreFromSyncBundle(zipFile, syncLiveCloud: false);
      final loaded = await service.loadSettingsLocally();
      expect(loaded['studentName'], 'Sokha');
      expect(loaded['studentClass'], '11A (2026)');
      expect(loaded['studentDob'], '14/05/2009');
      expect(loaded['studentAvatarEmoji'], '🦁');
      expect(loaded['profileSetupCompleted'], isTrue);
      expect(loaded['aboutDescription'], 'Updated notice from teacher');
    });

    test('loadSettingsLocally recovers blanked student profile from backup file', () async {
      final tempDir =
          Directory.systemTemp.createTempSync('vocab_profile_backup_test_');
      addTearDown(() => tempDir.deleteSync(recursive: true));
      final service = GoogleDriveSyncService(
        debugDocsDirProvider: () => tempDir,
      );

      await service.saveSettingsLocally({
        'studentName': 'Dara',
        'studentClass': '11B',
        'studentDob': '01/02/2009',
        'profileSetupCompleted': true,
      });

      final primaryFile = File(
        '${tempDir.path}/unit1_book_bank/${GoogleDriveSyncService.settingsFileName}',
      );
      await primaryFile.writeAsString(jsonEncode({
        'studentName': '',
        'profileSetupCompleted': false,
        'bgColorIndex': 4,
      }));

      final recovered = await service.loadSettingsLocally();
      expect(recovered['studentName'], 'Dara');
      expect(recovered['studentClass'], '11B');
      expect(recovered['studentDob'], '01/02/2009');
      expect(recovered['profileSetupCompleted'], isTrue);
      expect(recovered['bgColorIndex'], 4);
    });
  });
}
