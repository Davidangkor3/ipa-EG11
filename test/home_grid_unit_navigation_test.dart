import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/main.dart'
    show
        CategoryDashboardScreen,
        FirstTimeStudentOnboardingGate,
        debugExternalUriLauncherOverride;
import 'package:vocab_teacher_app/screens/appearance_settings_screen.dart'
    show AppearanceSettingsScreen;
import 'package:vocab_teacher_app/screens/settings_screen.dart'
    show SettingsScreen;
import 'package:vocab_teacher_app/screens/unit_games_screens.dart'
    show Unit1AColumnSorterGameScreen;
import 'package:vocab_teacher_app/services/google_drive_sync_service.dart';
import 'package:vocab_teacher_app/widgets/liquid_glass_ui.dart';

void main() {
  Future<void> pumpDashboard(
    WidgetTester tester, {
    required Directory tempDir,
    required AppVisualTheme theme,
    required bool isStudentOnly,
    required Size viewportSize,
    bool screenTransitionsEnabled = false,
  }) async {
    appVisualThemeNotifier.value = theme;
    tester.view.physicalSize = viewportSize;
    tester.view.devicePixelRatio = 1.0;

    final bankDir = Directory('${tempDir.path}/unit1_book_bank');
    if (!bankDir.existsSync()) {
      bankDir.createSync(recursive: true);
    }
    File('${bankDir.path}/settings.json').writeAsStringSync(
      jsonEncode({
        'profileSetupCompleted': true,
        'studentName': 'Dara',
        'studentClass': '11A',
        'teacherSignedIn': true,
        'teacherDisplayName': 'Teacher Pal',
        'uiTheme': theme.name,
        'isUnitGridView': false,
        'screenTransitionsEnabled': screenTransitionsEnabled,
      }),
    );

    final syncService = GoogleDriveSyncService(
      debugDocsDirProvider: () => tempDir,
    );

    await tester.pumpWidget(
      ValueListenableBuilder<AppVisualTheme>(
        valueListenable: appVisualThemeNotifier,
        builder: (context, activeTheme, _) {
          return MaterialApp(
            theme: buildAppTheme(
              theme: activeTheme,
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF4F46E5),
              ),
            ),
            home: CategoryDashboardScreen(
              key: ValueKey<String>(tempDir.path),
              syncService: syncService,
              isStudentOnlyDeviceOverride: isStudentOnly,
              enableBackgroundNetwork: false,
            ),
          );
        },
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
    expect(
      find.byKey(const ValueKey('hub_view_mode_toggle')),
      findsOneWidget,
      reason: 'Dashboard failed to finish _loadData() within timeout',
    );
    await tester.pumpAndSettle();
  }

  Future<void> triggerSystemBack(WidgetTester tester) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      SystemChannels.navigation.name,
      SystemChannels.navigation.codec.encodeMethodCall(
        const MethodCall('popRoute'),
      ),
      (_) {},
    );
    await tester.pumpAndSettle();
  }

  void deleteTempDirSafely(Directory dir) {
    try {
      if (dir.existsSync()) {
        dir.deleteSync(recursive: true);
      }
    } catch (_) {}
  }

  for (final isStudentOnly in [true, false]) {
    final roleLabel = isStudentOnly ? 'Student mode' : 'Teacher mode';

    for (final theme in [
      AppVisualTheme.liquidGlass,
      AppVisualTheme.khmer,
      AppVisualTheme.classic,
    ]) {
      testWidgets(
        '3-Screen Unit 1–35 hierarchy: Home (Units 1–35) -> Unit Detail Grid (1A, 1B, Test 1, Test 2) -> Sub-Unit Games & dedicated game screen ($roleLabel | ${appVisualThemeLabel(theme)})',
        (tester) async {
          final tempDir =
              Directory.systemTemp.createTempSync('unit1_grid_nav_test_');
          addTearDown(() {
            appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
            deleteTempDirSafely(tempDir);
          });

          await pumpDashboard(
            tester,
            tempDir: tempDir,
            theme: theme,
            isStudentOnly: isStudentOnly,
            viewportSize: const Size(412, 915),
          );

          // Screen 1 Standard mode shows Parent Unit 1 card with sub-unit pill and 2 Tests badge
          expect(find.text('Unit 1 — Meeting New Friends'), findsOneWidget);
          expect(find.text('1A • 1B'), findsOneWidget);
          expect(find.text('2 Tests'), findsWidgets);

          // Switch Home Hub to Grid mode and verify all 35 parent units exist
          final toggleFinder =
              find.byKey(const ValueKey('hub_view_mode_toggle'));
          expect(toggleFinder, findsOneWidget);
          expect(find.text('Standard'), findsOneWidget);
          await tester.tap(toggleFinder);
          await tester.pumpAndSettle();
          expect(find.text('Grid'), findsOneWidget);

          for (int n = 1; n <= 35; n++) {
            expect(
              find.byKey(ValueKey<String>('unit_grid_tile_$n')),
              findsOneWidget,
              reason: 'Expected parent unit grid tile Unit $n on Home screen',
            );
          }

          // Verify unit group filter chip 31–35 filters cleanly, then restore ALL
          final filter3135 = find.text('31–35');
          await tester.ensureVisible(filter3135);
          await tester.pumpAndSettle();
          await tester.tap(filter3135);
          await tester.pumpAndSettle();
          expect(
            find.byKey(const ValueKey<String>('unit_grid_tile_35')),
            findsOneWidget,
          );
          expect(
            find.byKey(const ValueKey<String>('unit_grid_tile_1')),
            findsNothing,
          );
          final filterAll = find.text('ALL');
          await tester.ensureVisible(filterAll);
          await tester.pumpAndSettle();
          await tester.tap(filterAll);
          await tester.pumpAndSettle();
          expect(
            find.byKey(const ValueKey<String>('unit_grid_tile_1')),
            findsOneWidget,
          );

          // Tap Unit 1 tile on Screen 1 -> opens Screen 2 (Unit 1 Detail Grid)
          final unit1Tile =
              find.byKey(const ValueKey<String>('unit_grid_tile_1'));
          await tester.ensureVisible(unit1Tile);
          await tester.pumpAndSettle();
          await tester.tapAt(tester.getRect(unit1Tile).center);
          await tester.pumpAndSettle();

          expect(
            find.byKey(const ValueKey<String>('parent_unit_1')),
            findsOneWidget,
          );
          if (isStudentOnly) {
            expect(find.text('⬅️ Back to All Units'), findsNothing);
            expect(find.text('Unit 1'), findsNothing);
          } else {
            expect(find.text('⬅️ Back to All Units'), findsOneWidget);
            expect(find.text('Unit 1'), findsOneWidget);
          }
          expect(
            find.byKey(const ValueKey<String>('unit_detail_sub_card_1A')),
            findsOneWidget,
          );
          expect(
            find.byKey(const ValueKey<String>('unit_detail_sub_card_1B')),
            findsOneWidget,
          );
          expect(
            find.text('5 Interactive Games & Read-Along'),
            findsNWidgets(2),
          );
          expect(find.textContaining('Choose a lesson card'), findsNothing);
          expect(find.textContaining('Book Text'), findsNothing);
          expect(find.textContaining('Beyond the Book'), findsNothing);
          expect(find.text('Test 1'), findsOneWidget);
          expect(find.text('Test 2'), findsOneWidget);
          expect(find.text('50 pts • 25 Questions'), findsNWidgets(2));

          // Tap Unit 1A on Screen 2 -> opens Screen 3 directly on Games tab (_activeMainSection = 1)!
          final card1A =
              find.byKey(const ValueKey<String>('unit_detail_sub_card_1A'));
          await tester.ensureVisible(card1A);
          await tester.pumpAndSettle();
          await tester.tap(card1A);
          await tester.pumpAndSettle();

          expect(
            find.byKey(const ValueKey<String>('tab_1A_1')),
            findsOneWidget,
            reason:
                'Tapping Unit 1A on Screen 2 must open Screen 3 directly on the Games tab',
          );
          expect(find.text('⬅️ Back to Unit 1'), findsOneWidget);

          final segmentedFinder = find.byType(SegmentedButton<int>);
          expect(segmentedFinder, findsOneWidget);
          final gameTabLabel =
              isStudentOnly ? 'Unit Game' : '5 Unit Games & Read-Along';
          final bookTabLabel =
              isStudentOnly ? 'Book Page' : 'Book Section (3 PDF Pages)';
          final gameTabFinder = find.descendant(
            of: segmentedFinder,
            matching: find.text(gameTabLabel),
          );
          final bookTabFinder = find.descendant(
            of: segmentedFinder,
            matching: find.text(bookTabLabel),
          );
          expect(gameTabFinder, findsOneWidget);
          expect(bookTabFinder, findsOneWidget);
          expect(
            tester.getCenter(gameTabFinder).dx,
            lessThan(tester.getCenter(bookTabFinder).dx),
            reason:
                '$gameTabLabel must appear to the left of $bookTabLabel ($roleLabel, ${theme.name})',
          );
          expect(find.text('Unit Test'), findsNothing);
          expect(find.text('2 Unit Tests'), findsNothing);
          expect(find.byKey(const ValueKey<String>('tab_1A_2')), findsNothing);

          expect(
            find.text('⚡ Word Blitz & Flashcards (Unit 1A)'),
            findsOneWidget,
          );
          expect(find.text('Game 1'), findsOneWidget);

          // Tapping a game opens that game on its own dedicated screen
          final playGameButtons = find.text('Play Game');
          expect(playGameButtons, findsWidgets);
          await tester.ensureVisible(playGameButtons.first);
          await tester.pumpAndSettle();
          await tester.tap(playGameButtons.first);
          await tester.pumpAndSettle();
          expect(find.byType(Unit1AColumnSorterGameScreen), findsOneWidget);

          // Pop dedicated game screen (confirming early-exit guard if prompted)
          Navigator.of(
            tester.element(find.byType(Unit1AColumnSorterGameScreen)),
          ).pop();
          await tester.pumpAndSettle();
          if (find.text('Leave Game?').evaluate().isNotEmpty) {
            await tester.tap(find.text('Cancel'));
            await tester.pumpAndSettle();
          }

          // Scroll back to top of Games section so collapsible top bar restores cleanly
          final gamesSectionHeader = find
              .text(
                isStudentOnly
                    ? 'Unit Game'
                    : '5 Interactive Games & Read-Along Task',
              )
              .last;
          await tester.ensureVisible(gamesSectionHeader);
          await tester.pumpAndSettle();

          // Switch to Book Page (tab 0) on Screen 3 (no Tests tab on Screen 3)
          tester.view.physicalSize = const Size(1280, 800);
          await tester.pumpAndSettle();
          await tester.drag(
            find.byType(SingleChildScrollView).last,
            const Offset(0, 300),
          );
          await tester.pumpAndSettle();

          await tester.tap(
            find.descendant(
              of: find.byType(SegmentedButton<int>),
              matching: find.text(bookTabLabel),
            ),
          );
          await tester.pumpAndSettle();
          expect(
            find.byKey(const ValueKey<String>('tab_1A_0')),
            findsOneWidget,
          );
          expect(find.byKey(const ValueKey<String>('tab_1A_2')), findsNothing);

          // Back to Unit 1 returns from Screen 3 -> Screen 2 Grid Mode
          await tester.tap(find.text('⬅️ Back to Unit 1'));
          await tester.pumpAndSettle();
          expect(
            find.byKey(const ValueKey<String>('parent_unit_1')),
            findsOneWidget,
          );

          // Tapping Unit 1B on Screen 2 also opens Screen 3 directly on Games tab (_activeMainSection = 1)
          final card1B =
              find.byKey(const ValueKey<String>('unit_detail_sub_card_1B'));
          await tester.ensureVisible(card1B);
          await tester.pumpAndSettle();
          await tester.tap(card1B);
          await tester.pumpAndSettle();
          expect(
            find.byKey(const ValueKey<String>('tab_1B_1')),
            findsOneWidget,
            reason:
                'Tapping Unit 1B on Screen 2 must open Screen 3 directly on the Games tab',
          );
          expect(find.byKey(const ValueKey<String>('tab_1B_2')), findsNothing);

          // Back to Unit 1 returns from Screen 3 (1B) -> Screen 2 Grid Mode
          await tester.tap(find.text('⬅️ Back to Unit 1'));
          await tester.pumpAndSettle();
          expect(
            find.byKey(const ValueKey<String>('parent_unit_1')),
            findsOneWidget,
          );

          // Returning from Screen 2 -> Screen 1 Home Hub (system back in Student mode, Back button in Teacher mode)
          if (isStudentOnly) {
            await triggerSystemBack(tester);
          } else {
            await tester.tap(find.text('⬅️ Back to All Units'));
            await tester.pumpAndSettle();
          }
          expect(
            find.byKey(const ValueKey<String>('all_units_hub')),
            findsOneWidget,
          );

          // Also verify right-side tap on wide desktop grid tile for Unit 2
          final wide2Tile =
              find.byKey(const ValueKey<String>('unit_grid_tile_2'));
          await tester.ensureVisible(wide2Tile);
          await tester.pumpAndSettle();
          final wideRect = tester.getRect(wide2Tile);
          final wideInkWell = find.descendant(
            of: wide2Tile,
            matching: find.byType(InkWell),
          );
          final inkRect = tester.getRect(wideInkWell);
          expect(
            inkRect.width,
            closeTo(wideRect.width, 1.0),
            reason:
                'InkWell hit area must span full card width ($roleLabel, ${theme.name})',
          );
          await tester.tapAt(
            Offset(wideRect.left + wideRect.width * 0.78, wideRect.center.dy),
          );
          await tester.pumpAndSettle();
          expect(
            find.byKey(const ValueKey<String>('parent_unit_2')),
            findsOneWidget,
          );

          await triggerSystemBack(tester);
          expect(
            find.byKey(const ValueKey<String>('all_units_hub')),
            findsOneWidget,
          );

          await tester.pumpWidget(const SizedBox.shrink());
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 100)),
          );
        },
      );
    }
  }

  testWidgets(
    'Compact 320x568 and 360x740 APK viewports render Screen 3 games 2-per-row, SegmentedButton order, and Test Unlock dialog cleanly without overflow',
    (tester) async {
      for (final viewportSize in [
        const Size(320, 568),
        const Size(360, 740),
      ]) {
        for (final theme in [
          AppVisualTheme.liquidGlass,
          AppVisualTheme.khmer,
          AppVisualTheme.classic,
        ]) {
          final tempDir =
              Directory.systemTemp.createTempSync('unit1_compact_grid_test_');
          try {
            await pumpDashboard(
              tester,
              tempDir: tempDir,
              theme: theme,
              isStudentOnly: true,
              viewportSize: viewportSize,
            );

            // Screen 1 Standard mode shows Title-Case parent unit 1
            expect(find.text('Unit 1 — Meeting New Friends'), findsOneWidget);
            expect(find.text('UNIT 1A — MEETING NEW FRIENDS'), findsNothing);

            // Open Unit 1 from Standard mode -> Screen 2 Grid Mode
            final openUnit1 = find.text('Open Unit 1 →');
            await tester.ensureVisible(openUnit1);
            await tester.pumpAndSettle();
            await tester.tap(openUnit1);
            await tester.pumpAndSettle();
            expect(
              find.byKey(const ValueKey<String>('parent_unit_1')),
              findsOneWidget,
            );
            expect(find.text('⬅️ Back to All Units'), findsNothing);
            expect(find.text('Unit 1'), findsNothing);
            expect(tester.takeException(), isNull);

            // Tap locked Test 1 card on Screen 2 -> verify compact Unlock Unit 1 Test 1 dialog
            final test1Card = find.byKey(
              const ValueKey<String>('unit_detail_test_card_test_unit_1_1'),
            );
            await tester.ensureVisible(test1Card);
            await tester.pumpAndSettle();
            await tester.tap(find.text('Start Test 1 →'));
            await tester.pumpAndSettle();

            final unlockDialog = find.byType(AlertDialog);
            expect(unlockDialog, findsOneWidget);
            expect(
              find.descendant(
                of: unlockDialog,
                matching: find.text('Unlock Unit 1 Test 1'),
              ),
              findsOneWidget,
            );
            expect(
              find.descendant(
                of: unlockDialog,
                matching: find.textContaining('Meeting New Friends'),
              ),
              findsNothing,
            );
            expect(find.text('Student Name'), findsOneWidget);
            expect(find.text('Unlock Code'), findsOneWidget);
            expect(find.text('Unlock & Start'), findsOneWidget);
            expect(find.textContaining('Your Student Name'), findsNothing);
            expect(
              find.textContaining('for rankings & teacher score'),
              findsNothing,
            );
            expect(find.text('Teacher Test Unlock Code'), findsNothing);
            expect(find.text('Unlock & Start Unit Test'), findsNothing);

            final dialogTextFields = tester
                .widgetList<TextField>(
                  find.descendant(
                    of: unlockDialog,
                    matching: find.byType(TextField),
                  ),
                )
                .toList();
            expect(dialogTextFields.length, equals(2));
            expect(
              dialogTextFields[0].decoration?.labelText,
              equals('Student Name'),
            );
            expect(dialogTextFields[0].decoration?.helperText, isNull);
            expect(
              dialogTextFields[0].decoration?.border,
              isA<OutlineInputBorder>(),
            );
            expect(
              dialogTextFields[1].decoration?.labelText,
              equals('Unlock Code'),
            );
            expect(
              dialogTextFields[1].decoration?.hintText,
              equals('Enter code'),
            );
            expect(
              dialogTextFields[1].decoration?.border,
              isA<OutlineInputBorder>(),
            );

            final dialogRect = tester.getRect(unlockDialog);
            expect(
              dialogRect.left >= 0 && dialogRect.right <= viewportSize.width,
              isTrue,
              reason:
                  'Unlock dialog overflowed ${viewportSize.width}px in ${theme.name}: $dialogRect',
            );
            expect(tester.takeException(), isNull);

            // Cancel unlock dialog cleanly
            await tester.tap(find.text('Cancel'));
            await tester.pumpAndSettle();
            expect(find.byType(AlertDialog), findsNothing);

            // Tap Unit 1A on Screen 2 -> Screen 3 Games tab on compact phone width
            final card1A =
                find.byKey(const ValueKey<String>('unit_detail_sub_card_1A'));
            await tester.ensureVisible(card1A);
            await tester.pumpAndSettle();
            await tester.tap(card1A);
            await tester.pumpAndSettle();
            expect(
              find.byKey(const ValueKey<String>('tab_1A_1')),
              findsOneWidget,
            );

            // Verify SegmentedButton order: Unit Game (left) -> Book Page (right), no Tests
            final segmentedFinder = find.byType(SegmentedButton<int>);
            final unitGameTab = find.descendant(
              of: segmentedFinder,
              matching: find.text('Unit Game'),
            );
            final bookPageTab = find.descendant(
              of: segmentedFinder,
              matching: find.text('Book Page'),
            );
            expect(unitGameTab, findsOneWidget);
            expect(bookPageTab, findsOneWidget);
            expect(
              tester.getCenter(unitGameTab).dx,
              lessThan(tester.getCenter(bookPageTab).dx),
            );
            expect(find.text('Unit Test'), findsNothing);
            expect(find.text('2 Unit Tests'), findsNothing);
            expect(find.byKey(const ValueKey<String>('tab_1A_2')), findsNothing);

            // Verify Game 1 and Game 2 render side-by-side on the same row without overflow
            final game1Finder = find.text('Game 1');
            final game2Finder = find.text('Game 2');
            expect(game1Finder, findsOneWidget);
            expect(game2Finder, findsOneWidget);
            await tester.ensureVisible(game1Finder);
            await tester.pumpAndSettle();

            final game1Rect = tester.getRect(game1Finder);
            final game2Rect = tester.getRect(game2Finder);
            expect(
              (game1Rect.top - game2Rect.top).abs(),
              lessThan(4.0),
              reason:
                  'Game 1 and Game 2 must sit on the same row at ${viewportSize.width}px (${theme.name})',
            );
            expect(
              game1Rect.right,
              lessThan(game2Rect.left),
              reason:
                  'Game 1 must sit left of Game 2 at ${viewportSize.width}px (${theme.name})',
            );
            expect(
              game2Rect.right <= viewportSize.width,
              isTrue,
              reason:
                  'Game 2 exceeded ${viewportSize.width}px width in ${theme.name}: $game2Rect',
            );
            expect(tester.takeException(), isNull);

            // System back: Screen 3 -> Screen 2 -> Screen 1
            await triggerSystemBack(tester);
            expect(
              find.byKey(const ValueKey<String>('parent_unit_1')),
              findsOneWidget,
            );
            await triggerSystemBack(tester);
            expect(
              find.byKey(const ValueKey<String>('all_units_hub')),
              findsOneWidget,
            );

            // Switch Screen 1 to Grid mode on compact viewport
            if (viewportSize.width == 320 &&
                theme != AppVisualTheme.classic) {
              final toggleFinder =
                  find.byKey(const ValueKey('hub_view_mode_toggle'));
              await tester.ensureVisible(toggleFinder);
              await tester.pumpAndSettle();
              await tester.tap(toggleFinder);
              await tester.pumpAndSettle();
              await tester.runAsync(
                () => Future<void>.delayed(const Duration(milliseconds: 120)),
              );
              expect(find.text('Grid'), findsOneWidget);
              expect(tester.takeException(), isNull);

              for (final parentNum in [1, 2]) {
                final tileFinder = find.byKey(
                  ValueKey<String>('unit_grid_tile_$parentNum'),
                );
                expect(tileFinder, findsOneWidget);
                await tester.ensureVisible(tileFinder);
                await tester.pumpAndSettle();

                final rect = tester.getRect(tileFinder);
                await tester.tapAt(
                  Offset(rect.left + rect.width * 0.72, rect.center.dy),
                );
                await tester.pumpAndSettle();
                expect(
                  find.byKey(ValueKey<String>('parent_unit_$parentNum')),
                  findsOneWidget,
                );
                expect(tester.takeException(), isNull);

                await triggerSystemBack(tester);
                expect(
                  find.byKey(const ValueKey<String>('all_units_hub')),
                  findsOneWidget,
                );
              }
            }
          } finally {
            await tester.pumpWidget(const SizedBox.shrink());
            await tester.runAsync(
              () => Future<void>.delayed(const Duration(milliseconds: 200)),
            );
            appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
            deleteTempDirSafely(tempDir);
          }
        }
      }
    },
  );

  testWidgets(
    'Persisted ALL-CAPS unit titles normalize to Parent Unit Title Case, legacy cached test IDs migrate cleanly, and About dialog links invoke expected URIs',
    (tester) async {
      final tempDir =
          Directory.systemTemp.createTempSync('unit1_titles_about_test_');
      final launchedUris = <String>[];
      debugExternalUriLauncherOverride = (uri) async {
        launchedUris.add(uri);
        return true;
      };
      addTearDown(() {
        debugExternalUriLauncherOverride = null;
        appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        deleteTempDirSafely(tempDir);
      });

      final bankDir = Directory('${tempDir.path}/unit1_book_bank');
      bankDir.createSync(recursive: true);
      File('${bankDir.path}/units_config.json').writeAsStringSync(
        jsonEncode([
          {
            'unitId': '1A',
            'title': 'UNIT 1A — MEETING NEW FRIENDS',
            'subtitle': '',
            'pdfPageRange': '3 Textbook Pages',
            'aims': [],
            'coverImagePath': 'assets/logo.png',
          },
          {
            'unitId': '12',
            'title': 'UNIT 12 — REVIEW (UNITS 7–11)',
            'subtitle': '',
            'pdfPageRange': '4 Textbook Pages',
            'aims': [],
            'coverImagePath': 'assets/logo.png',
          },
          {
            'unitId': '14A',
            'title': "UNIT 14A — LET'S GO CAMPING!",
            'subtitle': '',
            'pdfPageRange': '3 Textbook Pages',
            'aims': [],
            'coverImagePath': 'assets/logo.png',
          },
          {
            'unitId': '15A',
            'title': "UNIT 15A — I'LL HELP YOU!",
            'subtitle': '',
            'pdfPageRange': '3 Textbook Pages',
            'aims': [],
            'coverImagePath': 'assets/logo.png',
          },
        ]),
      );

      // Write legacy sub-unit test IDs plus a custom teacher test to verify migration
      File('${bankDir.path}/unit_tests.json').writeAsStringSync(
        jsonEncode([
          {
            'id': 'test_1a_1',
            'unitId': '1A',
            'title': 'Legacy 1A Test',
            'description': '',
            'accessCode': '1111',
            'unlockedForStudents': [],
            'grammarQuestions': [],
            'vocabularyQuestions': [],
            'pronunciationWords': [],
          },
          {
            'id': 'test_unit_2_1',
            'unitId': '2',
            'title': 'Unit 2 — Test 1: Book Material (Catching Up)',
            'description': 'Book Material',
            'accessCode': '2011',
            'unlockedForStudents': [],
            'grammarQuestions': [],
            'vocabularyQuestions': [],
            'pronunciationWords': [],
          },
          {
            'id': 'test_unit_2_2',
            'unitId': '2',
            'title': 'Unit 2 — Test 2: Beyond the Book (Pre-Intermediate Challenge)',
            'description': 'Beyond-the-textbook extension',
            'accessCode': '2021',
            'unlockedForStudents': [],
            'grammarQuestions': [],
            'vocabularyQuestions': [],
            'pronunciationWords': [],
          },
          {
            'id': 'custom_teacher_test_1',
            'unitId': '1',
            'title': 'Custom Teacher Bonus Test',
            'description': '',
            'accessCode': '9999',
            'unlockedForStudents': [],
            'grammarQuestions': [],
            'vocabularyQuestions': [],
            'pronunciationWords': [],
          },
        ]),
      );

      await pumpDashboard(
        tester,
        tempDir: tempDir,
        theme: AppVisualTheme.liquidGlass,
        isStudentOnly: true,
        viewportSize: const Size(800, 1280),
      );

      expect(find.text('Unit 1 — Meeting New Friends'), findsOneWidget);
      expect(find.text('Unit 12 — Review (Units 7–11)'), findsOneWidget);
      expect(find.text("Unit 14 — Let's Go Camping!"), findsOneWidget);
      expect(find.text("Unit 15 — I'll Help You!"), findsOneWidget);

      // Verify legacy test_1a_1 was stripped, deprecated labels on cached test_unit_2_1/2 were cleaned, and custom_teacher_test_1 remains
      final migratedJson = jsonDecode(
        File('${bankDir.path}/unit_tests.json').readAsStringSync(),
      ) as List<dynamic>;
      final migratedIds =
          migratedJson.map((e) => (e as Map<String, dynamic>)['id']).toSet();
      expect(migratedIds.contains('test_1a_1'), isFalse);
      expect(migratedIds.contains('test_unit_1_1'), isTrue);
      expect(migratedIds.contains('test_unit_1_2'), isTrue);
      expect(migratedIds.contains('custom_teacher_test_1'), isTrue);
      final migrated2_1 = migratedJson
          .cast<Map<String, dynamic>>()
          .firstWhere((e) => e['id'] == 'test_unit_2_1');
      final migrated2_2 = migratedJson
          .cast<Map<String, dynamic>>()
          .firstWhere((e) => e['id'] == 'test_unit_2_2');
      expect(migrated2_1['title'], 'Unit 2 — Test 1');
      expect(migrated2_2['title'], 'Unit 2 — Test 2');
      expect(
        (migrated2_1['description'] as String).toLowerCase(),
        isNot(contains('book material')),
      );
      expect(
        (migrated2_2['description'] as String).toLowerCase(),
        isNot(contains('beyond-the-textbook')),
      );

      // Open Settings -> About dialog and tap phone & both email links
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();

      final aboutTile = find.text('About');
      await tester.scrollUntilVisible(
        aboutTile,
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(aboutTile);
      await tester.pumpAndSettle();

      expect(find.text('About English Grade 11'), findsOneWidget);

      await tester.tap(find.text('Tel: 010 57 67 56'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('davidephakdiy@gmail.com'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('teacherphakdiy.kh@gmail.com'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Telegram: t.me/David_Phakdiy'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Facebook: Teacher.PHAKDIY'));
      await tester.pumpAndSettle();

      expect(
        launchedUris,
        equals([
          'tel:010576756',
          'mailto:davidephakdiy@gmail.com',
          'mailto:teacherphakdiy.kh@gmail.com',
          'https://t.me/David_Phakdiy',
          'https://web.facebook.com/Teacher.PHAKDIY',
        ]),
      );
    },
  );

  testWidgets(
    'Windows Teacher mode supports parent unit switcher (1–35) on Screen 2 and sub-unit switcher (1A–35) on Screen 3 without overflow on narrow viewports',
    skip: !Platform.isWindows,
    (tester) async {
      for (final screenTransitions in [false, true]) {
        final tempDir =
            Directory.systemTemp.createTempSync('unit1_win_unit_nav_test_');
        try {
          await pumpDashboard(
            tester,
            tempDir: tempDir,
            theme: AppVisualTheme.liquidGlass,
            isStudentOnly: false,
            viewportSize: const Size(1280, 800),
            screenTransitionsEnabled: screenTransitions,
          );

          // Screen 1 -> Screen 2 (Parent Unit 1)
          final openUnit1 = find.text('Open Unit 1 →');
          await tester.ensureVisible(openUnit1);
          await tester.pumpAndSettle();
          await tester.tap(openUnit1);
          await tester.pumpAndSettle();

          expect(
            find.byKey(const ValueKey<String>('parent_unit_1')),
            findsOneWidget,
          );
          expect(find.text('⬅️ Back to All Units'), findsOneWidget);
          expect(find.text('Unit 1'), findsOneWidget);
          expect(find.byTooltip('Switch Unit (1–35)'), findsOneWidget);
          expect(find.byTooltip('Previous Unit'), findsOneWidget);
          expect(find.byTooltip('Next Unit'), findsOneWidget);

          // Screen 2 -> Screen 3 (Sub-Unit 1A, opens on Games tab 1)
          final card1A =
              find.byKey(const ValueKey<String>('unit_detail_sub_card_1A'));
          await tester.ensureVisible(card1A);
          await tester.pumpAndSettle();
          await tester.tap(card1A);
          await tester.pumpAndSettle();

          expect(
            find.byKey(const ValueKey<String>('tab_1A_1')),
            findsOneWidget,
          );
          expect(find.text('⬅️ Back to Unit 1'), findsOneWidget);
          expect(find.text('⬅️ Back to All Units'), findsOneWidget);
          expect(find.byTooltip('Switch Unit (1A–35)'), findsOneWidget);
          expect(find.byTooltip('Previous Unit'), findsOneWidget);
          expect(find.byTooltip('Next Unit'), findsOneWidget);
          expect(find.text('Unit 1A'), findsOneWidget);
          expect(find.byType(SegmentedButton<int>), findsOneWidget);

          // Next Unit advances 1A -> 1B on Screen 3 (staying on Games tab 1)
          await tester.tap(find.byTooltip('Next Unit'));
          await tester.pumpAndSettle();
          expect(
            find.byKey(const ValueKey<String>('tab_1B_1')),
            findsOneWidget,
          );
          expect(find.text('Unit 1B'), findsOneWidget);

          // Previous Unit goes back 1B -> 1A
          await tester.tap(find.byTooltip('Previous Unit'));
          await tester.pumpAndSettle();
          expect(
            find.byKey(const ValueKey<String>('tab_1A_1')),
            findsOneWidget,
          );

          // Dropdown Switch Unit (1A–35) switches to 2A
          await tester.tap(find.byTooltip('Switch Unit (1A–35)'));
          await tester.pumpAndSettle();
          expect(find.text('Unit 1A — Meeting New Friends'), findsOneWidget);
          final item2A = find.text('Unit 2A — Catching Up');
          expect(item2A, findsOneWidget);
          await tester.tap(item2A);
          await tester.pumpAndSettle();
          expect(
            find.byKey(const ValueKey<String>('tab_2A_1')),
            findsOneWidget,
          );
          expect(find.text('⬅️ Back to Unit 2'), findsOneWidget);

          // Back to All Units returns directly to Screen 1 Home Hub
          await tester.tap(find.text('⬅️ Back to All Units'));
          await tester.pumpAndSettle();
          expect(
            find.byKey(const ValueKey<String>('all_units_hub')),
            findsOneWidget,
          );
          expect(tester.takeException(), isNull);
        } finally {
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 100)),
          );
          appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
          deleteTempDirSafely(tempDir);
        }
      }

      // Compact / narrow viewport overflow safety across all 3 visual themes.
      for (final theme in [
        AppVisualTheme.liquidGlass,
        AppVisualTheme.khmer,
        AppVisualTheme.classic,
      ]) {
        final tempDir =
            Directory.systemTemp.createTempSync('unit1_win_compact_nav_');
        try {
          const compactViewport = Size(412, 915);
          await pumpDashboard(
            tester,
            tempDir: tempDir,
            theme: theme,
            isStudentOnly: false,
            viewportSize: compactViewport,
          );

          final openUnit1 = find.text('Open Unit 1 →');
          await tester.ensureVisible(openUnit1);
          await tester.pumpAndSettle();
          await tester.tap(openUnit1);
          await tester.pumpAndSettle();

          final card1A =
              find.byKey(const ValueKey<String>('unit_detail_sub_card_1A'));
          await tester.ensureVisible(card1A);
          await tester.pumpAndSettle();
          await tester.tap(card1A);
          await tester.pumpAndSettle();

          expect(
            find.byKey(const ValueKey<String>('tab_1A_1')),
            findsOneWidget,
          );

          const ultraNarrowViewport = Size(320, 568);
          tester.view.physicalSize = ultraNarrowViewport;
          await tester.pumpAndSettle();

          for (final finder in [
            find.text('⬅️ Back to Unit 1'),
            find.text('⬅️ Back to All Units'),
            find.byTooltip('Switch Unit (1A–35)'),
            find.byTooltip('Next Unit'),
            find.byType(SegmentedButton<int>),
          ]) {
            final rect = tester.getRect(finder);
            expect(
              rect.left >= -0.5 &&
                  rect.right <= ultraNarrowViewport.width + 0.5,
              isTrue,
              reason:
                  'Top bar control overflowed ${ultraNarrowViewport.width}px width in ${theme.name}: $rect',
            );
          }
          expect(tester.takeException(), isNull);
        } finally {
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 100)),
          );
          appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
          deleteTempDirSafely(tempDir);
        }
      }
    },
  );

  testWidgets(
    'Step-by-step system Back navigation from Dashboard -> Settings -> About / Leaderboard / Appearance / Switch Profile always lands back on SettingsScreen before returning to Home',
    (tester) async {
      final tempDir =
          Directory.systemTemp.createTempSync('unit1_settings_back_nav_test_');
      try {
        await pumpDashboard(
          tester,
          tempDir: tempDir,
          theme: AppVisualTheme.liquidGlass,
          isStudentOnly: true,
          viewportSize: const Size(800, 1200),
        );

        expect(
          find.byKey(const ValueKey<String>('all_units_hub')),
          findsOneWidget,
        );

        Future<void> openSettingsFromHome() async {
          await tester.tap(find.byTooltip('Settings'));
          await tester.pumpAndSettle();
          expect(find.byType(SettingsScreen), findsOneWidget);
        }

        // 1. Home -> Settings -> About -> Back -> Settings -> Back -> Home
        await openSettingsFromHome();
        final aboutTile = find.text('About');
        await tester.scrollUntilVisible(
          aboutTile,
          250,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(aboutTile);
        await tester.pumpAndSettle();
        expect(find.text('About English Grade 11'), findsOneWidget);

        await triggerSystemBack(tester);
        expect(find.text('About English Grade 11'), findsNothing);
        expect(
          find.byType(SettingsScreen),
          findsOneWidget,
          reason: 'Back from About must land on SettingsScreen, not Home',
        );

        await triggerSystemBack(tester);
        expect(find.byType(SettingsScreen), findsNothing);
        expect(
          find.byKey(const ValueKey<String>('all_units_hub')),
          findsOneWidget,
        );

        // 2. Home -> Settings -> Student Leaderboard -> Back -> Settings -> Back -> Home
        await openSettingsFromHome();
        final leaderboardBtn = find.text('Student Leaderboard');
        await tester.ensureVisible(leaderboardBtn);
        await tester.pumpAndSettle();
        await tester.tap(leaderboardBtn);
        await tester.pumpAndSettle();
        expect(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text('Student Leaderboard'),
          ),
          findsOneWidget,
        );

        await triggerSystemBack(tester);
        expect(find.byType(AlertDialog), findsNothing);
        expect(
          find.byType(SettingsScreen),
          findsOneWidget,
          reason:
              'Back from Student Leaderboard must land on SettingsScreen, not Home',
        );

        await triggerSystemBack(tester);
        expect(find.byType(SettingsScreen), findsNothing);
        expect(
          find.byKey(const ValueKey<String>('all_units_hub')),
          findsOneWidget,
        );

        // 3. Home -> Settings -> Appearance -> Back -> Settings -> Back -> Home
        await openSettingsFromHome();
        final appearanceTile =
            find.byKey(const ValueKey('settings_appearance_tile'));
        await tester.scrollUntilVisible(
          appearanceTile,
          250,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.ensureVisible(appearanceTile);
        await tester.pumpAndSettle();
        await tester.tap(appearanceTile);
        await tester.pumpAndSettle();
        expect(find.byType(AppearanceSettingsScreen), findsOneWidget);

        await triggerSystemBack(tester);
        expect(find.byType(AppearanceSettingsScreen), findsNothing);
        expect(find.byType(SettingsScreen), findsOneWidget);

        await triggerSystemBack(tester);
        expect(find.byType(SettingsScreen), findsNothing);
        expect(
          find.byKey(const ValueKey<String>('all_units_hub')),
          findsOneWidget,
        );

        // 4. Home -> Settings -> Switch Student Profile -> Back -> Settings -> Back -> Home
        await openSettingsFromHome();
        final switchTile = find.text('Switch Student Profile');
        await tester.ensureVisible(switchTile);
        await tester.pumpAndSettle();
        await tester.tap(switchTile);
        await tester.pumpAndSettle();
        expect(
          find.text('Join / Switch Student & Passwords'),
          findsOneWidget,
        );

        await triggerSystemBack(tester);
        expect(
          find.text('Join / Switch Student & Passwords'),
          findsNothing,
        );
        expect(
          find.byType(SettingsScreen),
          findsOneWidget,
          reason:
              'Back from Switch Student Profile must land on SettingsScreen, not Home',
        );

        await triggerSystemBack(tester);
        expect(find.byType(SettingsScreen), findsNothing);
        expect(
          find.byKey(const ValueKey<String>('all_units_hub')),
          findsOneWidget,
        );
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 100)),
        );
        appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        deleteTempDirSafely(tempDir);
      }
    },
  );

  testWidgets(
    'Step-by-step system Back navigation: Home -> Unit 1 -> Unit 1A -> Game 1 -> Back -> Unit 1A -> Back -> Unit 1 -> Back -> Home',
    (tester) async {
      final tempDir =
          Directory.systemTemp.createTempSync('unit1_4level_back_nav_test_');
      try {
        await pumpDashboard(
          tester,
          tempDir: tempDir,
          theme: AppVisualTheme.liquidGlass,
          isStudentOnly: true,
          viewportSize: const Size(800, 1200),
        );

        // Screen 1 -> Screen 2 (Unit 1)
        final openUnit1 = find.text('Open Unit 1 →');
        await tester.ensureVisible(openUnit1);
        await tester.pumpAndSettle();
        await tester.tap(openUnit1);
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey<String>('parent_unit_1')),
          findsOneWidget,
        );

        // Screen 2 -> Screen 3 (Unit 1A)
        final card1A =
            find.byKey(const ValueKey<String>('unit_detail_sub_card_1A'));
        await tester.ensureVisible(card1A);
        await tester.pumpAndSettle();
        await tester.tap(card1A);
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey<String>('tab_1A_1')),
          findsOneWidget,
        );

        // Screen 3 -> Screen 4 (Game 1)
        final playGameBtn = find.text('Play Game').first;
        await tester.ensureVisible(playGameBtn);
        await tester.pumpAndSettle();
        await tester.tap(playGameBtn);
        await tester.pumpAndSettle();
        expect(find.byType(Unit1AColumnSorterGameScreen), findsOneWidget);

        // System Back on Game 1 -> Leave Game? guard -> confirm -> Screen 3 (Unit 1A)
        await triggerSystemBack(tester);
        expect(find.text('Leave Game?'), findsOneWidget);
        await tester.tap(find.text('Yes, Leave (-5 pts)'));
        await tester.pumpAndSettle();
        expect(find.byType(Unit1AColumnSorterGameScreen), findsNothing);
        expect(
          find.byKey(const ValueKey<String>('tab_1A_1')),
          findsOneWidget,
        );

        // System Back on Screen 3 (Unit 1A) -> Screen 2 (Unit 1)
        await triggerSystemBack(tester);
        expect(
          find.byKey(const ValueKey<String>('parent_unit_1')),
          findsOneWidget,
        );

        // System Back on Screen 2 (Unit 1) -> Screen 1 (Home)
        await triggerSystemBack(tester);
        expect(
          find.byKey(const ValueKey<String>('all_units_hub')),
          findsOneWidget,
        );
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 100)),
        );
        appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        deleteTempDirSafely(tempDir);
      }
    },
  );

  testWidgets(
    'FirstTimeStudentOnboardingGate PopScope steps Back from Step 3 -> Step 2 -> Step 1 School Choice without stalling',
    (tester) async {
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        MaterialApp(
          home: FirstTimeStudentOnboardingGate(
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
            }) async {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Choose Bakan High School -> Step 2 (Class 11A-11G)
      await tester.tap(find.byKey(const Key('onboarding_school_bakan')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('onboarding_class_11A')), findsOneWidget);

      // Choose Class 11A -> Step 3 (Student list)
      await tester.tap(find.byKey(const Key('onboarding_class_11A')));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('onboarding_student_picker_list')),
        findsOneWidget,
      );

      // System Back on Step 3 -> Step 2 Class Choice
      await triggerSystemBack(tester);
      expect(
        find.byKey(const Key('onboarding_student_picker_list')),
        findsNothing,
      );
      expect(find.byKey(const Key('onboarding_class_11A')), findsOneWidget);

      // System Back on Step 2 -> Step 1 School Choice
      await triggerSystemBack(tester);
      expect(find.byKey(const Key('onboarding_class_11A')), findsNothing);
      expect(find.text('Step 1: Choose Your School *'), findsOneWidget);

      // Choose Other -> Step 2 Other School form -> System Back -> Step 1 School Choice
      await tester.tap(find.byKey(const Key('onboarding_school_other')));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('onboarding_other_school_field')),
        findsOneWidget,
      );

      await triggerSystemBack(tester);
      expect(
        find.byKey(const Key('onboarding_other_school_field')),
        findsNothing,
      );
      expect(find.text('Step 1: Choose Your School *'), findsOneWidget);
      expect(find.byType(FirstTimeStudentOnboardingGate), findsOneWidget);
    },
  );
}
