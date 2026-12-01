import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/main.dart'
    show FirstTimeStudentOnboardingGate, VoiceRecognitionMode;
import 'package:vocab_teacher_app/models/vocab_models.dart';
import 'package:vocab_teacher_app/screens/homework_screen.dart';
import 'package:vocab_teacher_app/screens/settings_screen.dart';
import 'package:vocab_teacher_app/screens/student_profile_screen.dart';
import 'package:vocab_teacher_app/services/google_drive_sync_service.dart';

void main() {
  group('Student-only APK read-only / no-delete enforcement', () {
    testWidgets(
      'HomeworkScreen in student mode with allowModeSwitch false hides Teacher toggle, create, edit, and delete controls',
      (tester) async {
        final homeworks = [
          HomeworkAssignment(
            id: 'hw_1',
            unitId: '1A',
            title: 'Unit 1A Vocabulary Homework',
            targetType: 'vocabulary',
            targetId: 'cat_1',
            dueDate: '2027-01-20',
            assignedClasses: const ['11A'],
          ),
        ];

        await tester.pumpWidget(
          MaterialApp(
            home: HomeworkScreen(
              homeworks: homeworks,
              submissions: const [],
              isTeacherMode: false,
              allowModeSwitch: false,
              currentStudentName: 'កាន សុវ៉ាន់រ៉ា',
              currentStudentClass: '11A',
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Teacher Mode'), findsNothing);
        expect(find.text('Student Mode'), findsNothing);
        expect(find.byTooltip('Edit Homework Settings'), findsNothing);
        expect(find.byTooltip('Delete Homework'), findsNothing);
        expect(find.text('Assign Homework'), findsNothing);
      },
    );

    testWidgets(
      'StudentProfileScreen in student-only mode hides Delete My Profile, Delete All Accounts, and Unlink Google Account even when callbacks are supplied',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: StudentProfileScreen(
              isStudentOnlyDevice: true,
              teacherSignedIn: false,
              hasProfilesToDelete: true,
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
              totalPoints: 200,
              totalStars: 8,
              streakDays: 3,
              lessonsCompleted: 5,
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
              onSignOutGmail: () async {},
              onDeleteMyProfile: (_) async => true,
              onDeleteAllProfiles: () async => true,
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Delete My Profile'), findsNothing);
        expect(find.text('Delete All Accounts'), findsNothing);
        expect(find.text('Unlink Google Account'), findsNothing);
      },
    );

    testWidgets(
      'SettingsScreen in student-only mode hides Teacher Security and makes Active Student Name read-only',
      (tester) async {
        var nameUpdates = 0;
        await tester.pumpWidget(
          MaterialApp(
            home: SettingsScreen(
              isStudentOnlyDevice: true,
              currentStudentName: 'Dara',
              linkedGoogleAccount: 'Not signed in',
              profileAvatar: const CircleAvatar(child: Text('D')),
              teacherModePassword: 'secret',
              isSyncing: false,
              syncStatus: 'Ready',
              hapticsEnabled: true,
              screenTransitionsEnabled: true,
              voiceMode: VoiceRecognitionMode.combined,
              uiFontStyle: 'Default',
              bgColorIndex: 0,
              customBgImagePath: '',
              aboutPhotoPath: 'assets/logo.png',
              onSwitchStudentProfile: () {},
              onLinkGmailProfile: () {},
              onStudentNameChanged: (_) => nameUpdates++,
              onSyncNow: () async => 'OK',
              onOpenLeaderboard: () {},
              onTeacherPasswordChanged: (_) {},
              onSaveAndSyncTeacherPassword: (_) async {},
              onHapticsChanged: (_) {},
              onScreenTransitionsChanged: (_) {},
              onVoiceModeChanged: (_) {},
              onFontStyleChanged: (_) {},
              onBgColorChanged: (_) {},
              onPickCustomWallpaper: () async => null,
              onClearCustomWallpaper: () {},
              onViewAboutDetails: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Teacher Security'), findsNothing);
        final nameField = tester.widget<TextField>(
          find.widgetWithText(TextField, 'Active Student Name'),
        );
        expect(nameField.readOnly, isTrue);
        expect(nameUpdates, 0);
      },
    );
  });

  group('Onboarding Google Account Lock enforcement', () {
    testWidgets(
      'Choosing an already-linked 11A student and attempting a different Gmail pops up No alert and blocks entry; matching Gmail succeeds',
      (tester) async {
        tester.view.physicalSize = const Size(1000, 1000);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final tempDir =
            Directory.systemTemp.createTempSync('onboarding_lock_test_');
        addTearDown(() {
          if (tempDir.existsSync()) {
            tempDir.deleteSync(recursive: true);
          }
        });

        final syncService = GoogleDriveSyncService(
          debugDocsDirProvider: () => tempDir,
        );
        var nextMockEmail = 'attacker@gmail.com';
        syncService.debugBrowserOAuthHandler = (
          Uri authUri, {
          required bool includeDriveScopes,
        }) async =>
            (
              email: nextMockEmail,
              displayName: 'Student',
              photoUrl: null,
              error: null,
            );

        String? completedEmail;
        String? completedName;

        await tester.pumpWidget(
          MaterialApp(
            home: FirstTimeStudentOnboardingGate(
              syncService: syncService,
              enableCloudLookup: false,
              existingLeaderboard: [
                LeaderboardEntry(
                  studentName: 'កាន សុវ៉ាន់រ៉ា',
                  studentClass: '11A',
                  linkedGoogleAccount: 'real.sovannra@gmail.com',
                  totalPoints: 400,
                ),
              ],
              onComplete: ({
                required String studentName,
                required String studentClass,
                required String school,
                required String studentId,
                required String gender,
                required String dateOfBirth,
                required String avatarEmoji,
                required String profilePhotoPath,
                required String profileAvatarBase64,
                required String gmailPhotoUrl,
                required String linkedGoogleAccount,
              }) async {
                completedName = studentName;
                completedEmail = linkedGoogleAccount;
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Select Bakan High School -> Class 11A -> កាន សុវ៉ាន់រ៉ា
        await tester.ensureVisible(find.byKey(const Key('onboarding_school_bakan')));
        await tester.tap(find.byKey(const Key('onboarding_school_bakan')));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byKey(const Key('onboarding_class_11A')));
        await tester.tap(find.byKey(const Key('onboarding_class_11A')));
        await tester.pumpAndSettle();
        final studentTile = find.text('កាន សុវ៉ាន់រ៉ា').first;
        await tester.ensureVisible(studentTile);
        await tester.tap(studentTile);
        await tester.pumpAndSettle();

        final dobField = find.byKey(const Key('onboarding_dob_field'));
        await tester.ensureVisible(dobField);
        await tester.enterText(dobField, '01/05/2009');
        await tester.pumpAndSettle();

        // 1. Attempt linking with DIFFERENT Google account -> shows 'No — Google Account Locked' alert
        final signInBtn = find.text('Sign in with Google');
        await tester.ensureVisible(signInBtn);
        await tester.tap(signInBtn);
        await tester.pumpAndSettle();

        expect(find.byType(AlertDialog), findsOneWidget);
        expect(find.text('No — Google Account Locked'), findsOneWidget);
        expect(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.textContaining('already linked to another Google account'),
          ),
          findsOneWidget,
        );
        await tester.tap(find.text('OK'));
        await tester.pumpAndSettle();
        expect(completedName, isNull);

        // 2. Attempt bypassing with 'Sign in Later (Use Without Gmail)' -> also blocked with AlertDialog
        final laterChip = find.text('Sign in Later (Use Without Gmail)');
        await tester.ensureVisible(laterChip);
        await tester.tap(laterChip);
        await tester.pumpAndSettle();
        final submitBtn = find.byKey(const Key('onboarding_submit_btn'));
        await tester.ensureVisible(submitBtn);
        await tester.tap(submitBtn);
        await tester.pumpAndSettle();

        expect(find.text('No — Google Account Locked'), findsOneWidget);
        await tester.tap(find.text('OK'));
        await tester.pumpAndSettle();
        expect(completedName, isNull);

        // 3. Sign in with the SAME Google account -> succeeds!
        nextMockEmail = 'real.sovannra@gmail.com';
        await tester.ensureVisible(find.text('Sign in with Google'));
        await tester.tap(find.text('Sign in with Google'));
        await tester.pumpAndSettle();
        expect(find.text('No — Google Account Locked'), findsNothing);

        await tester.ensureVisible(find.byKey(const Key('onboarding_submit_btn')));
        await tester.tap(find.byKey(const Key('onboarding_submit_btn')));
        await tester.pumpAndSettle();

        expect(completedName, 'កាន សុវ៉ាន់រ៉ា');
        expect(completedEmail, 'real.sovannra@gmail.com');
      },
    );
  });
}
