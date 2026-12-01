import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/main.dart'
    show shouldApplyRestoredPersonalDriveState;
import 'package:vocab_teacher_app/models/vocab_models.dart';
import 'package:vocab_teacher_app/screens/student_profile_screen.dart';
import 'package:vocab_teacher_app/screens/teacher_management_screen.dart';
import 'package:vocab_teacher_app/services/google_drive_sync_service.dart';

void main() {
  group('Google Sign-In OAuth scope selection & Drive guard', () {
    test(
      'signInWithGoogleAccountInfo uses identity-only scopes by default and Drive scopes only when requested',
      () async {
        final tempDir = await Directory.systemTemp.createTemp('auth_scope_test_');
        addTearDown(() async {
          if (await tempDir.exists()) {
            await tempDir.delete(recursive: true);
          }
        });

        final syncService = GoogleDriveSyncService(
          debugDocsDirProvider: () => tempDir,
        );
        final capturedScopes = <String>[];

        syncService.debugBrowserOAuthHandler = (
          Uri authUri, {
          required bool includeDriveScopes,
        }) async {
          capturedScopes.add(authUri.queryParameters['scope'] ?? '');
          return (
            email: 'student@gmail.com',
            displayName: 'Dara',
            photoUrl: null,
            error: null,
          );
        };

        // 1. Default sign-in requests only non-sensitive identity scopes.
        final identityRes = await syncService.signInWithGoogleAccountInfo();
        expect(identityRes.email, 'student@gmail.com');
        expect(identityRes.error, isNull);
        expect(capturedScopes.length, 1);
        expect(capturedScopes[0], 'openid email profile');
        expect(capturedScopes[0], isNot(contains('drive')));

        // 2. Explicit Drive backup/restore sign-in requests Drive scopes too.
        final driveRes = await syncService.signInWithGoogleAccountInfo(
          includeDriveScopes: true,
        );
        expect(driveRes.email, 'student@gmail.com');
        expect(capturedScopes.length, 2);
        expect(capturedScopes[1], contains('openid email profile'));
        expect(
          capturedScopes[1],
          contains('https://www.googleapis.com/auth/drive.appdata'),
        );
        expect(
          capturedScopes[1],
          contains('https://www.googleapis.com/auth/drive.file'),
        );
      },
    );

    test(
      'identity-only stored tokens do not trigger Drive API errors and restorePersonalStateFromGoogleDrive returns null',
      () async {
        final tempDir =
            await Directory.systemTemp.createTemp('auth_drive_optional_');
        addTearDown(() async {
          if (await tempDir.exists()) {
            await tempDir.delete(recursive: true);
          }
        });

        final bankDir = Directory('${tempDir.path}/unit1_book_bank');
        await bankDir.create(recursive: true);
        final tokenFile = File(
          '${bankDir.path}/${GoogleDriveSyncService.googleAuthTokensFileName}',
        );
        await tokenFile.writeAsString(
          jsonEncode({
            'email': 'student@gmail.com',
            'access_token': 'identity-only-token',
            'expires_at_ms':
                DateTime.now().millisecondsSinceEpoch + 3600 * 1000,
            'scope': 'openid email profile',
          }),
        );

        final syncService = GoogleDriveSyncService(
          debugDocsDirProvider: () => tempDir,
        );

        expect(await syncService.getSignedInGoogleDriveEmail(),
            'student@gmail.com');
        expect(await syncService.hasStoredGoogleDriveTokens(), isFalse);
        expect(
          await syncService.restorePersonalStateFromGoogleDrive(
            allowInteractiveSignIn: false,
          ),
          isNull,
        );

        // When Drive scope is present, hasStoredGoogleDriveTokens() returns true.
        await tokenFile.writeAsString(
          jsonEncode({
            'email': 'student@gmail.com',
            'access_token': 'drive-token',
            'expires_at_ms':
                DateTime.now().millisecondsSinceEpoch + 3600 * 1000,
            'scope':
                'openid email profile https://www.googleapis.com/auth/drive.appdata',
          }),
        );
        expect(await syncService.hasStoredGoogleDriveTokens(), isTrue);
      },
    );

    test(
      'shouldApplyRestoredPersonalDriveState blocks cross-student overwrite when preferRemoteIdentity is false',
      () {
        expect(
          shouldApplyRestoredPersonalDriveState(
            localStudentName: 'Dara',
            remoteStudentName: 'Sokha',
            preferRemoteIdentity: false,
          ),
          isFalse,
        );
        expect(
          shouldApplyRestoredPersonalDriveState(
            localStudentName: 'Dara',
            remoteStudentName: 'dara',
            preferRemoteIdentity: false,
          ),
          isTrue,
        );
        expect(
          shouldApplyRestoredPersonalDriveState(
            localStudentName: '',
            remoteStudentName: 'Sokha',
            preferRemoteIdentity: false,
          ),
          isTrue,
        );
        expect(
          shouldApplyRestoredPersonalDriveState(
            localStudentName: 'Dara',
            remoteStudentName: 'Sokha',
            preferRemoteIdentity: true,
          ),
          isTrue,
        );
      },
    );
  });

  group('LeaderboardEntry.linkedGoogleAccount serialization & unlinking', () {
    test(
      'serializes linkedGoogleAccount backward-compatibly and preserves/clears in mergeLeaderboards',
      () {
        final legacy = LeaderboardEntry.fromJson({
          'studentName': 'Dara',
          'studentClass': '11A',
        });
        expect(legacy.linkedGoogleAccount, '');

        final linked = LeaderboardEntry(
          studentName: 'Dara',
          studentClass: '11A',
          linkedGoogleAccount: 'dara@gmail.com',
          totalPoints: 150,
          updatedAt: DateTime(2026, 11, 16, 10, 0),
        );
        final roundTripped = LeaderboardEntry.fromJson(linked.toJson());
        expect(roundTripped.linkedGoogleAccount, 'dara@gmail.com');
        expect(
          roundTripped.copyWith(linkedGoogleAccount: '').linkedGoogleAccount,
          '',
        );

        final syncService = GoogleDriveSyncService();

        // Older unlinked entry should preserve the newer linked account.
        final olderUnlinked = LeaderboardEntry(
          studentName: 'Dara',
          studentClass: '11A',
          linkedGoogleAccount: '',
          totalPoints: 100,
          updatedAt: DateTime(2026, 11, 16, 9, 0),
        );
        final preserved = syncService.mergeLeaderboards(
          [olderUnlinked],
          [linked],
        );
        expect(preserved.single.linkedGoogleAccount, 'dara@gmail.com');

        // Newer unlinked entry (teacher or student unlinked) should clear it.
        final newerUnlinked = LeaderboardEntry(
          studentName: 'Dara',
          studentClass: '11A',
          linkedGoogleAccount: '',
          totalPoints: 150,
          updatedAt: DateTime(2026, 11, 16, 11, 0),
        );
        final cleared = syncService.mergeLeaderboards(
          [linked],
          [newerUnlinked],
        );
        expect(cleared.single.linkedGoogleAccount, '');

        // Reverse argument order should also stay cleared.
        final clearedReverse = syncService.mergeLeaderboards(
          [newerUnlinked],
          [linked],
        );
        expect(clearedReverse.single.linkedGoogleAccount, '');
      },
    );
  });

  group('Student & Teacher Unlink Google Account UI', () {
    testWidgets(
      'StudentProfileScreen in student-only mode hides Unlink & Switch so only Teacher EXE can unlink lost email',
      (tester) async {
        var signOutCalls = 0;

        await tester.pumpWidget(
          MaterialApp(
            home: StudentProfileScreen(
              isStudentOnlyDevice: true,
              teacherSignedIn: false,
              hasProfilesToDelete: false,
              initialName: 'Dara',
              initialClass: '11A',
              initialDob: '01/01/2009',
              joinedAtLabel: '16 Nov 2026',
              initialLinkedGoogleAccount: 'dara@gmail.com',
              initialAvatarEmoji: '🦊',
              initialPhotoPath: '',
              initialAvatarBase64: '',
              initialGmailPhotoUrl: '',
              rankLabel: '#1',
              totalPoints: 120,
              totalStars: 6,
              streakDays: 3,
              lessonsCompleted: 4,
              backgroundColor: Colors.white,
              customBgImagePath: '',
              avatarBuilder: ({
                double radius = 32,
                String? avatarEmojiOverride,
                String? photoPathOverride,
                String? avatarBase64Override,
                String? gmailPhotoUrlOverride,
              }) =>
                  CircleAvatar(radius: radius, child: const Text('D')),
              characterDropdownBuilder: ({
                required String currentEmoji,
                required bool hasCustomPhoto,
                required String labelText,
                required ValueChanged<String> onChanged,
              }) =>
                  const SizedBox.shrink(),
              onSaveProfile: ({
                required String name,
                required String studentClass,
                required String dob,
                required String avatarEmoji,
                required String photoPath,
                required String avatarBase64,
                required String gmailPhotoUrl,
                required bool avatarDirty,
              }) async =>
                  StudentProfileSaveResult(
                saved: true,
                studentName: name,
                studentClass: studentClass,
                studentDob: dob,
                avatarEmoji: avatarEmoji,
                photoPath: photoPath,
                avatarBase64: avatarBase64,
                gmailPhotoUrl: gmailPhotoUrl,
              ),
              onSignInGoogle: () async => (
                email: 'dara@gmail.com',
                displayName: 'Dara',
                photoUrl: null,
                error: null,
              ),
              onSignOutGmail: null,
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Sign Out Gmail'), findsNothing);
        expect(find.text('Unlink Google Account'), findsNothing);
        expect(find.text('Switch Google Account'), findsNothing);
        expect(find.text('dara@gmail.com'), findsOneWidget);
        expect(
          find.textContaining('Only your teacher can unlink this email'),
          findsOneWidget,
        );
        expect(signOutCalls, 0);
      },
    );

    testWidgets(
      'StudentProfileScreen in student-only mode allows Sign in with Google when Not signed in',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: StudentProfileScreen(
              isStudentOnlyDevice: true,
              teacherSignedIn: false,
              hasProfilesToDelete: false,
              initialName: 'Dara',
              initialClass: '11A',
              initialDob: '01/01/2009',
              joinedAtLabel: '16 Nov 2026',
              initialLinkedGoogleAccount: 'Not signed in',
              initialAvatarEmoji: '🦊',
              initialPhotoPath: '',
              initialAvatarBase64: '',
              initialGmailPhotoUrl: '',
              rankLabel: '#1',
              totalPoints: 120,
              totalStars: 6,
              streakDays: 3,
              lessonsCompleted: 4,
              backgroundColor: Colors.white,
              customBgImagePath: '',
              avatarBuilder: ({
                double radius = 32,
                String? avatarEmojiOverride,
                String? photoPathOverride,
                String? avatarBase64Override,
                String? gmailPhotoUrlOverride,
              }) =>
                  CircleAvatar(radius: radius, child: const Text('D')),
              characterDropdownBuilder: ({
                required String currentEmoji,
                required bool hasCustomPhoto,
                required String labelText,
                required ValueChanged<String> onChanged,
              }) =>
                  const SizedBox.shrink(),
              onSaveProfile: ({
                required String name,
                required String studentClass,
                required String dob,
                required String avatarEmoji,
                required String photoPath,
                required String avatarBase64,
                required String gmailPhotoUrl,
                required bool avatarDirty,
              }) async =>
                  StudentProfileSaveResult(
                saved: true,
                studentName: name,
                studentClass: studentClass,
                studentDob: dob,
                avatarEmoji: avatarEmoji,
                photoPath: photoPath,
                avatarBase64: avatarBase64,
                gmailPhotoUrl: gmailPhotoUrl,
              ),
              onSignInGoogle: () async => (
                email: 'dara.new@gmail.com',
                displayName: 'Dara',
                photoUrl: null,
                error: null,
              ),
              onSignOutGmail: null,
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Sign in with Google'), findsOneWidget);
        await tester.ensureVisible(find.text('Sign in with Google'));
        await tester.tap(find.text('Sign in with Google'));
        await tester.pumpAndSettle();

        expect(find.text('dara.new@gmail.com'), findsOneWidget);
        expect(find.text('Unlink Google Account'), findsNothing);
        expect(find.text('Switch Google Account'), findsNothing);
      },
    );

    testWidgets(
      'TeacherManagementScreen displays linked Google badge and Unlink Google Account updates UI and fires callback',
      (tester) async {
        tester.view.physicalSize = const Size(1400, 950);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final unlinkedStudents = <String>[];
        final leaderboard = [
          LeaderboardEntry(
            studentName: 'Dara',
            studentClass: '11A',
            academicYear: '2026-2027',
            linkedGoogleAccount: 'dara@gmail.com',
            totalPoints: 200,
            totalStars: 10,
            lessonsCompleted: 5,
          ),
          LeaderboardEntry(
            studentName: 'Sokha',
            studentClass: '11A',
            academicYear: '2026-2027',
            linkedGoogleAccount: '',
            totalPoints: 100,
            totalStars: 5,
            lessonsCompleted: 2,
          ),
        ];

        await tester.pumpWidget(
          MaterialApp(
            home: TeacherManagementScreen(
              unitTests: const [],
              categories: const [],
              homeworks: const [],
              submissions: const [],
              leaderboard: leaderboard,
              classRoster: const ['Dara', 'Sokha'],
              onAssignHomework: (_) async {},
              onDeleteHomework: (_) async {},
              onUpdateRoster: (_) async {},
              onUnlinkStudentGoogleAccount: (studentName) async {
                unlinkedStudents.add(studentName);
              },
              onMarkAllSubmissionsSeen: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Linked Google badge appears on Dara's row.
        expect(find.text('Google: dara@gmail.com'), findsOneWidget);
        expect(find.byTooltip('Unlink Google Account'), findsOneWidget);

        // Open Dara's student profile dialog.
        await tester.tap(find.text('Dara'));
        await tester.pumpAndSettle();

        // Dialog shows linked Google badge and Unlink Google Account button.
        expect(find.text('Google: dara@gmail.com'), findsNWidgets(2));
        expect(find.text('Unlink Google Account'), findsOneWidget);

        // Tap Unlink Google Account inside the dialog.
        await tester.tap(find.text('Unlink Google Account'));
        await tester.pumpAndSettle();

        expect(unlinkedStudents, ['Dara']);
        expect(leaderboard.first.linkedGoogleAccount, '');
        expect(find.text('Google: dara@gmail.com'), findsNothing);
        expect(find.text('Unlink Google Account'), findsNothing);
      },
    );
  });
}
