import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/book_content_seed.dart';
import 'package:vocab_teacher_app/main.dart'
    show CategoryDashboardScreen, VoiceRecognitionMode;
import 'package:vocab_teacher_app/models/vocab_models.dart';
import 'package:vocab_teacher_app/screens/settings_screen.dart';
import 'package:vocab_teacher_app/screens/student_profile_screen.dart';
import 'package:vocab_teacher_app/services/google_drive_sync_service.dart';
import 'package:vocab_teacher_app/utils/app_logic_helpers.dart';

void main() {
  group('Unit hide/show model & helpers', () {
    test('BookUnitConfig persists isHidden in JSON with default false', () {
      final defaultUnit = BookUnitConfig.fromJson({
        'unitId': '2A',
        'title': 'Unit 2A — Daily Life',
      });
      expect(defaultUnit.isHidden, isFalse);
      expect(defaultUnit.toJson()['isHidden'], isFalse);

      final hiddenUnit = BookUnitConfig(
        unitId: '3A',
        title: 'Unit 3A — School',
        subtitle: '',
        pdfPageRange: 'PDF Pages 1–3',
        aims: const [],
        isHidden: true,
      );
      final restored = BookUnitConfig.fromJson(hiddenUnit.toJson());
      expect(restored.isHidden, isTrue);
      expect(restored.unitId, '3A');
    });

    test(
      'visibleUnitsForDevice hides hidden units only on student-only devices',
      () {
        final units = [
          BookUnitConfig(
            unitId: '1A',
            title: 'Unit 1A',
            subtitle: '',
            pdfPageRange: '',
            aims: const [],
            isHidden: true,
          ),
          BookUnitConfig(
            unitId: '1B',
            title: 'Unit 1B',
            subtitle: '',
            pdfPageRange: '',
            aims: const [],
            isHidden: true,
          ),
          BookUnitConfig(
            unitId: '2A',
            title: 'Unit 2A',
            subtitle: '',
            pdfPageRange: '',
            aims: const [],
            isHidden: false,
          ),
        ];

        final studentVisible = visibleUnitsForDevice(
          units,
          isStudentOnlyDevice: true,
        );
        expect(studentVisible.map((u) => u.unitId).toList(), ['2A']);
        expect(
          isUnitVisibleForDevice(units.first, isStudentOnlyDevice: true),
          isFalse,
        );

        final teacherVisible = visibleUnitsForDevice(
          units,
          isStudentOnlyDevice: false,
        );
        expect(teacherVisible.map((u) => u.unitId).toList(), ['1A', '1B', '2A']);
        expect(areAllSubUnitsHidden(units.sublist(0, 2)), isTrue);
        expect(areAllSubUnitsHidden(units), isFalse);
      },
    );
  });

  group('Teacher Profile labels & zero Teacher Mode on APK', () {
    testWidgets(
      'Windows Teacher EXE shows Teacher Profile instead of Student Profile in Settings & Profile screen',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: SettingsScreen(
              isStudentOnlyDevice: false,
              currentStudentName: 'Mr. Pal',
              linkedGoogleAccount: 'teacher@gmail.com',
              profileAvatar: const CircleAvatar(child: Text('T')),
              teacherModePassword: '123',
              isSyncing: false,
              syncStatus: 'Synced',
              hapticsEnabled: true,
              screenTransitionsEnabled: false,
              voiceMode: VoiceRecognitionMode.combined,
              uiFontStyle: 'Default',
              bgColorIndex: 0,
              customBgImagePath: '',
              aboutPhotoPath: 'assets/logo.png',
              onSwitchStudentProfile: () {},
              onLinkGmailProfile: () {},
              onStudentNameChanged: (_) {},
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

        expect(find.text('Teacher Profile'), findsOneWidget);
        expect(find.text('Student Profile'), findsNothing);

        await tester.pumpWidget(
          MaterialApp(
            home: StudentProfileScreen(
              isStudentOnlyDevice: false,
              teacherSignedIn: true,
              hasProfilesToDelete: false,
              initialName: 'Mr. Pal',
              initialClass: '',
              initialDob: '',
              joinedAtLabel: '18 Nov 2026',
              initialLinkedGoogleAccount: 'teacher@gmail.com',
              initialAvatarEmoji: '🦁',
              initialPhotoPath: '',
              initialAvatarBase64: '',
              initialGmailPhotoUrl: '',
              rankLabel: '#1',
              totalPoints: 0,
              totalStars: 0,
              streakDays: 0,
              lessonsCompleted: 0,
              backgroundColor: Colors.white,
              customBgImagePath: '',
              avatarBuilder: ({
                double radius = 32,
                String? avatarEmojiOverride,
                String? photoPathOverride,
                String? avatarBase64Override,
                String? gmailPhotoUrlOverride,
              }) =>
                  CircleAvatar(radius: radius, child: const Text('T')),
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
              onLockTeacher: () async {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.widgetWithText(AppBar, 'Teacher Profile'), findsOneWidget);
        expect(find.text('Teacher Name (Shown on Top Bar)'), findsOneWidget);
        expect(find.text('Save Teacher Profile'), findsOneWidget);
        expect(find.text('Student Profile'), findsNothing);
        expect(find.text('Save Student Profile'), findsNothing);
      },
    );

    testWidgets(
      'Student APK keeps Student Profile and removes Lock / Sign Out Teacher & Teacher Mode controls',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: StudentProfileScreen(
              isStudentOnlyDevice: true,
              teacherSignedIn: true,
              hasProfilesToDelete: true,
              initialName: 'Dara',
              initialClass: '11A',
              initialDob: '01/01/2009',
              joinedAtLabel: '18 Nov 2026',
              initialLinkedGoogleAccount: 'dara@gmail.com',
              initialAvatarEmoji: '🦊',
              initialPhotoPath: '',
              initialAvatarBase64: '',
              initialGmailPhotoUrl: '',
              rankLabel: '#1',
              totalPoints: 100,
              totalStars: 5,
              streakDays: 2,
              lessonsCompleted: 3,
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
              onLockTeacher: () async {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.widgetWithText(AppBar, 'Student Profile'), findsOneWidget);
        expect(find.text('Save Student Profile'), findsOneWidget);
        expect(find.text('Lock / Sign Out Teacher'), findsNothing);
        expect(find.text('Teacher Mode'), findsNothing);
      },
    );
  });

  group('Dashboard Hide / Show Unit & role enforcement', () {
    Future<void> pumpConfiguredDashboard(
      WidgetTester tester, {
      required Directory tempDir,
      required bool isStudentOnly,
    }) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final bankDir = Directory('${tempDir.path}/unit1_book_bank');
      bankDir.createSync(recursive: true);
      File('${bankDir.path}/settings.json').writeAsStringSync(
        jsonEncode({
          'profileSetupCompleted': true,
          'studentName': isStudentOnly ? 'Dara' : '',
          'studentClass': isStudentOnly ? '11A' : '',
          'teacherSignedIn': true,
          'teacherDisplayName': 'Teacher Pal',
          'isUnitGridView': false,
          'screenTransitionsEnabled': false,
        }),
      );
      final seeded = BookContentSeed.seedUnits();
      for (final u in seeded) {
        if (u.unitId == '1A' || u.unitId == '1B') {
          u.isHidden = true;
        }
      }
      File('${bankDir.path}/${GoogleDriveSyncService.unitsConfigFileName}')
          .writeAsStringSync(
        jsonEncode(seeded.map((u) => u.toJson()).toList()),
      );

      final syncService = GoogleDriveSyncService(
        debugDocsDirProvider: () => tempDir,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: CategoryDashboardScreen(
            key: ValueKey<String>('${tempDir.path}_$isStudentOnly'),
            syncService: syncService,
            isStudentOnlyDeviceOverride: isStudentOnly,
            enableBackgroundNetwork: false,
          ),
        ),
      );

      for (int i = 0; i < 60; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pump();
        if (find
            .byKey(const ValueKey('hub_view_mode_toggle'))
            .evaluate()
            .isNotEmpty) {
          break;
        }
      }
      expect(find.byKey(const ValueKey('hub_view_mode_toggle')), findsOneWidget);
      await tester.pumpAndSettle();
    }

    testWidgets(
      'Student APK completely hides hidden units and shows no Teacher Mode or Hide buttons',
      (tester) async {
        final tempDir =
            Directory.systemTemp.createTempSync('student_hidden_units_test_');
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 100)),
          );
          if (tempDir.existsSync()) {
            try {
              tempDir.deleteSync(recursive: true);
            } catch (_) {}
          }
        });

        await pumpConfiguredDashboard(
          tester,
          tempDir: tempDir,
          isStudentOnly: true,
        );

        expect(
          find.byKey(const ValueKey<String>('parent_unit_card_1')),
          findsNothing,
        );
        expect(
          find.byKey(const ValueKey<String>('parent_unit_card_2')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey<String>('toggle_hide_parent_unit_2')),
          findsNothing,
        );
        expect(find.text('Teacher Mode'), findsNothing);
      },
    );

    testWidgets(
      'Teacher Windows EXE shows hidden unit with badge, shows Teacher: pill instead of No Active Student Profile, and toggles hide/show anytime',
      skip: !Platform.isWindows,
      (tester) async {
        final tempDir =
            Directory.systemTemp.createTempSync('teacher_hidden_units_test_');
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 150)),
          );
          if (tempDir.existsSync()) {
            try {
              tempDir.deleteSync(recursive: true);
            } catch (_) {}
          }
        });

        await pumpConfiguredDashboard(
          tester,
          tempDir: tempDir,
          isStudentOnly: false,
        );

        expect(find.text('Teacher: Teacher Pal'), findsOneWidget);
        expect(find.text('No Active Student Profile'), findsNothing);
        expect(
          find.byKey(const ValueKey<String>('parent_unit_card_1')),
          findsOneWidget,
        );
        expect(find.text('Hidden from Students'), findsOneWidget);
        expect(find.byTooltip('Teacher Profile (Teacher Pal)'), findsOneWidget);

        final unitsFile = File(
          '${tempDir.path}/unit1_book_bank/${GoogleDriveSyncService.unitsConfigFileName}',
        );

        Future<void> waitForSavedUnitsState(
          Map<String, bool> expectedByUnitId,
        ) async {
          var matched = false;
          for (int i = 0; i < 60; i++) {
            await tester.runAsync(
              () => Future<void>.delayed(const Duration(milliseconds: 80)),
            );
            await tester.pump();
            if (!unitsFile.existsSync()) continue;
            try {
              final raw = unitsFile.readAsStringSync();
              if (raw.trim().isEmpty) continue;
              final list = (jsonDecode(raw) as List<dynamic>)
                  .cast<Map<String, dynamic>>();
              final byId = <String, Map<String, dynamic>>{
                for (final item in list)
                  (item['unitId']?.toString() ?? ''): item,
              };
              final allMatch = expectedByUnitId.entries.every(
                (e) => byId[e.key]?['isHidden'] == e.value,
              );
              if (allMatch) {
                matched = true;
                break;
              }
            } catch (_) {}
          }
          expect(matched, isTrue);
        }

        // Toggle Unit 1 from hidden -> shown on Standard view
        await tester.tap(
          find.byKey(const ValueKey<String>('toggle_hide_parent_unit_1')),
        );
        await tester.pump();
        await waitForSavedUnitsState({'1A': false, '1B': false});
        await tester.pumpAndSettle();

        expect(find.text('Hidden from Students'), findsNothing);

        // Toggle Unit 1 from shown -> hidden again on Standard view
        await tester.tap(
          find.byKey(const ValueKey<String>('toggle_hide_parent_unit_1')),
        );
        await tester.pump();
        await waitForSavedUnitsState({'1A': true, '1B': true});
        await tester.pumpAndSettle();

        expect(find.text('Hidden from Students'), findsOneWidget);

        // Verify Grid View also exposes Hide/Show toggle and shows 'Hidden'
        await tester.tap(find.byKey(const ValueKey('hub_view_mode_toggle')));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey<String>('grid_toggle_hide_parent_unit_1')),
          findsOneWidget,
        );
        await tester.tap(
          find.byKey(const ValueKey<String>('grid_toggle_hide_parent_unit_1')),
        );
        await tester.pump();
        await waitForSavedUnitsState({'1A': false, '1B': false});
        await tester.pumpAndSettle();

        // Open Unit 1 -> Screen 2 and toggle Sub-unit 1A visibility
        await tester.tap(
          find.byKey(const ValueKey<String>('unit_grid_tile_1')),
        );
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey<String>('toggle_hide_sub_unit_1A')),
          findsOneWidget,
        );
        await tester.tap(
          find.byKey(const ValueKey<String>('toggle_hide_sub_unit_1A')),
        );
        await tester.pump();
        await waitForSavedUnitsState({'1A': true, '1B': false});
        await tester.pumpAndSettle();
        expect(find.text('Hidden'), findsOneWidget);
      },
    );
  });
}
