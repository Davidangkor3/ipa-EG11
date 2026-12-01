import 'package:flutter/foundation.dart' show FlutterExceptionHandler;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/book_content_seed.dart';
import 'package:vocab_teacher_app/data/unit5_seed_data.dart';
import 'package:vocab_teacher_app/main.dart' show VoiceRecognitionMode;
import 'package:vocab_teacher_app/models/vocab_models.dart';
import 'package:vocab_teacher_app/screens/appearance_settings_screen.dart';
import 'package:vocab_teacher_app/screens/early_exit_penalty_guard.dart';
import 'package:vocab_teacher_app/screens/engagement_features_screen.dart';
import 'package:vocab_teacher_app/screens/reward_wheel_dialog.dart';
import 'package:vocab_teacher_app/screens/settings_screen.dart';
import 'package:vocab_teacher_app/screens/student_profile_screen.dart';
import 'package:vocab_teacher_app/screens/teacher_game_editor_dialog.dart';
import 'package:vocab_teacher_app/screens/teacher_homework_center.dart';
import 'package:vocab_teacher_app/screens/teacher_management_screen.dart';
import 'package:vocab_teacher_app/screens/unit_data_games.dart';
import 'package:vocab_teacher_app/screens/unit_games_screens.dart';
import 'package:vocab_teacher_app/screens/unit_test_screen.dart';
import 'package:vocab_teacher_app/widgets/liquid_glass_ui.dart';

class _ResponsiveViewport {
  final String name;
  final Size size;
  final TextScaler textScaler;

  const _ResponsiveViewport({
    required this.name,
    required this.size,
    this.textScaler = TextScaler.noScaling,
  });

  String get describe =>
      '$name (${size.width.toInt()}x${size.height.toInt()}, scale=${textScaler.scale(14) / 14})';
}

const List<_ResponsiveViewport> _kResponsiveViewports = [
  _ResponsiveViewport(
    name: 'Compact SE Phone',
    size: Size(320, 568),
  ),
  _ResponsiveViewport(
    name: 'Narrow Android Phone 1.3x',
    size: Size(360, 740),
    textScaler: TextScaler.linear(1.3),
  ),
  _ResponsiveViewport(
    name: 'Standard Android Phone',
    size: Size(412, 915),
  ),
  _ResponsiveViewport(
    name: 'Landscape Phone',
    size: Size(844, 390),
  ),
  _ResponsiveViewport(
    name: 'Tablet',
    size: Size(800, 1280),
  ),
];

const List<AppVisualTheme> _kTestedVisualThemes = [
  AppVisualTheme.liquidGlass,
  AppVisualTheme.khmer,
];

Widget _buildThemedApp({
  required Key appKey,
  required AppVisualTheme theme,
  required TextScaler textScaler,
  required Widget home,
}) {
  return MaterialApp(
    key: appKey,
    debugShowCheckedModeBanner: false,
    theme: buildAppTheme(
      theme: theme,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F46E5)),
    ),
    builder: (context, child) {
      return MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: textScaler),
        child: child ?? const SizedBox.shrink(),
      );
    },
    home: home,
  );
}

void _assertNoLayoutDefects(
  WidgetTester tester, {
  required String screenLabel,
  required _ResponsiveViewport viewport,
  required AppVisualTheme theme,
  required List<FlutterErrorDetails> capturedErrors,
  required String phase,
}) {
  final prefix =
      '[$screenLabel | ${viewport.describe} | ${appVisualThemeLabel(theme)} | $phase]';

  final dynamic takenException = tester.takeException();
  expect(
    takenException,
    isNull,
    reason: '$prefix Uncaught exception: $takenException',
  );

  if (capturedErrors.isNotEmpty) {
    final formatted = capturedErrors
        .map((e) => e.exceptionAsString())
        .join('\n---\n');
    fail('$prefix FlutterError(s) captured:\n$formatted');
  }

  final rootElements = find.byType(MaterialApp).evaluate();
  if (rootElements.isEmpty) return;

  final double maxW = viewport.size.width;
  final double maxH = viewport.size.height;
  const double eps = 1.0;

  bool hasPositiveFiniteSize(RenderBox box) {
    if (!box.hasSize) return false;
    final s = box.size;
    return s.width.isFinite &&
        s.height.isFinite &&
        s.width >= 0 &&
        s.height >= 0;
  }

  void walk(
    Element element, {
    required bool inHorizontalScrollable,
    Rect? activeAppBarRect,
    Rect? activeInputDecoratorRect,
  }) {
    final widget = element.widget;

    if (widget is Offstage && widget.offstage) {
      return;
    }
    if (widget is Visibility && !widget.visible && !widget.maintainSize) {
      return;
    }

    bool nextInHorizontalScrollable = inHorizontalScrollable;
    if (widget is Scrollable &&
        (widget.axisDirection == AxisDirection.left ||
            widget.axisDirection == AxisDirection.right)) {
      nextInHorizontalScrollable = true;
    }

    Rect? nextAppBarRect = activeAppBarRect;
    Rect? nextInputDecoratorRect = activeInputDecoratorRect;
    final renderObject = element.renderObject;

    if (renderObject is RenderBox && renderObject.attached && renderObject.hasSize) {
      expect(
        hasPositiveFiniteSize(renderObject),
        isTrue,
        reason:
            '$prefix Negative or non-finite RenderBox size ${renderObject.size} on ${widget.runtimeType}',
      );

      final Offset origin = renderObject.localToGlobal(Offset.zero);
      expect(
        origin.dx.isFinite && origin.dy.isFinite,
        isTrue,
        reason:
            '$prefix Non-finite RenderBox offset $origin on ${widget.runtimeType}',
      );

      final Rect rect = MatrixUtils.transformRect(
        renderObject.getTransformTo(null),
        Offset.zero & renderObject.size,
      );

      // Full-screen scaffolds and modal dialogs must remain inside viewport bounds.
      if (widget is Scaffold || widget is Dialog || widget is AlertDialog) {
        expect(
          rect.width > 0 && rect.height > 0,
          isTrue,
          reason: '$prefix ${widget.runtimeType} collapsed to $rect',
        );
        expect(
          rect.left >= -eps &&
              rect.top >= -eps &&
              rect.right <= maxW + eps &&
              rect.bottom <= maxH + eps,
          isTrue,
          reason:
              '$prefix ${widget.runtimeType} clipped outside viewport $maxW x $maxH: $rect',
        );
      }

      if (widget is AppBar) {
        expect(
          rect.width > 0 && rect.height > 0,
          isTrue,
          reason: '$prefix AppBar collapsed to $rect',
        );
        expect(
          rect.left >= -eps && rect.right <= maxW + eps,
          isTrue,
          reason: '$prefix AppBar extends outside width $maxW: $rect',
        );
        nextAppBarRect = rect;
      }

      if (widget is InputDecorator) {
        if (!nextInHorizontalScrollable) {
          expect(
            rect.left >= -eps && rect.right <= maxW + eps,
            isTrue,
            reason:
                '$prefix InputDecorator overflows horizontal bounds [0..$maxW]: $rect',
          );
        }
        nextInputDecoratorRect = rect;
      }

      if (widget is LiquidGlassBackdrop ||
          widget is LiquidGlassContainer ||
          widget is LiquidGlassCardSurface) {
        if (!nextInHorizontalScrollable) {
          expect(
            rect.left >= -eps && rect.right <= maxW + eps,
            isTrue,
            reason:
                '$prefix ${widget.runtimeType} overflows horizontal bounds [0..$maxW]: $rect',
          );
        }
      }

      // Check AppBar children remain contained inside the AppBar rect.
      if (activeAppBarRect != null &&
          !nextInHorizontalScrollable &&
          (widget is IconButton ||
              widget is Text ||
              widget is FilledButton ||
              widget is ElevatedButton ||
              widget is OutlinedButton ||
              widget is TextButton) &&
          rect.width > 0 &&
          rect.height > 0) {
        expect(
          rect.left >= activeAppBarRect.left - eps &&
              rect.right <= activeAppBarRect.right + eps &&
              rect.top >= activeAppBarRect.top - eps &&
              rect.bottom <= activeAppBarRect.bottom + eps,
          isTrue,
          reason:
              '$prefix AppBar child ${widget.runtimeType} clipped outside AppBar $activeAppBarRect: $rect',
        );
      }

      // Visible interactive controls (outside horizontal scrollables) must not crush to 0px or clip horizontally.
      if (!nextInHorizontalScrollable &&
          (widget is FilledButton ||
              widget is ElevatedButton ||
              widget is OutlinedButton ||
              widget is TextButton ||
              widget is IconButton)) {
        expect(
          rect.width >= 1.0 && rect.height >= 1.0,
          isTrue,
          reason:
              '$prefix Button ${widget.runtimeType} crushed to zero/tiny size: $rect',
        );
        expect(
          rect.left >= -eps && rect.right <= maxW + eps,
          isTrue,
          reason:
              '$prefix Button ${widget.runtimeType} clips horizontally outside [0..$maxW]: $rect',
        );
      }

      // Rendered text paragraphs outside horizontal scrollables must not extend outside the viewport width.
      if (!nextInHorizontalScrollable &&
          renderObject is RenderParagraph &&
          rect.width > 0 &&
          rect.height > 0) {
        final bool isInputLabelWithinDecorator =
            activeInputDecoratorRect != null &&
                rect.width <= activeInputDecoratorRect.width + eps &&
                renderObject.getMaxIntrinsicWidth(double.infinity) * 0.75 <=
                    activeInputDecoratorRect.width + eps;
        if (!isInputLabelWithinDecorator) {
          expect(
            rect.left >= -eps && rect.right <= maxW + eps,
            isTrue,
            reason:
                '$prefix Text "${renderObject.text.toPlainText()}" overflows horizontal viewport [0..$maxW]: $rect',
          );
        }
      }
    }

    element.visitChildren((child) {
      walk(
        child,
        inHorizontalScrollable: nextInHorizontalScrollable,
        activeAppBarRect: nextAppBarRect,
        activeInputDecoratorRect: nextInputDecoratorRect,
      );
    });
  }

  walk(
    rootElements.first,
    inHorizontalScrollable: false,
    activeAppBarRect: null,
    activeInputDecoratorRect: null,
  );
}

Future<void> _verifyScrollPositions(
  WidgetTester tester, {
  required String screenLabel,
  required _ResponsiveViewport viewport,
  required AppVisualTheme theme,
  required List<FlutterErrorDetails> capturedErrors,
}) async {
  final scrollableElements = find.byType(Scrollable).evaluate().toList();
  for (int i = 0; i < scrollableElements.length; i++) {
    final el = scrollableElements[i];
    if (!el.mounted) continue;
    final statefulEl = el as StatefulElement;
    final state = statefulEl.state;
    if (state is! ScrollableState) continue;
    final dir = state.widget.axisDirection;
    if (dir != AxisDirection.down && dir != AxisDirection.up) continue;
    final pos = state.position;
    if (!pos.hasPixels || !pos.hasContentDimensions || pos.maxScrollExtent <= 0) {
      continue;
    }

    final double maxExtent = pos.maxScrollExtent;
    for (final factor in [0.5, 1.0]) {
      if (!pos.hasPixels) break;
      pos.jumpTo(maxExtent * factor);
      await tester.pump();
      _assertNoLayoutDefects(
        tester,
        screenLabel: screenLabel,
        viewport: viewport,
        theme: theme,
        capturedErrors: capturedErrors,
        phase: 'scroll#$i@${(factor * 100).round()}%',
      );
    }
    if (pos.hasPixels) {
      pos.jumpTo(0.0);
      await tester.pump();
    }
  }
}

Future<void> _runResponsiveMatrix(
  WidgetTester tester, {
  required String screenLabel,
  required Widget Function(_ResponsiveViewport vp, AppVisualTheme theme) builder,
  Future<void> Function(
    WidgetTester tester,
    _ResponsiveViewport vp,
    AppVisualTheme theme,
    List<FlutterErrorDetails> capturedErrors,
  )? onAfterPump,
  bool settle = true,
  bool scrollVertical = true,
  bool disposeWithEmptyAfterEach = false,
}) async {
  appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
  addTearDown(() {
    appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  for (final theme in _kTestedVisualThemes) {
    for (final vp in _kResponsiveViewports) {
      appVisualThemeNotifier.value = theme;
      tester.view.physicalSize = vp.size;
      tester.view.devicePixelRatio = 1.0;

      final capturedErrors = <FlutterErrorDetails>[];
      final FlutterExceptionHandler? prevOnError = FlutterError.onError;
      FlutterError.onError = (FlutterErrorDetails details) {
        capturedErrors.add(details);
      };

      try {
        await tester.pumpWidget(
          _buildThemedApp(
            appKey: ValueKey('app_${theme.name}_${vp.name}'),
            theme: theme,
            textScaler: vp.textScaler,
            home: builder(vp, theme),
          ),
        );
        if (settle) {
          await tester.pumpAndSettle();
        } else {
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 50));
        }

        _assertNoLayoutDefects(
          tester,
          screenLabel: screenLabel,
          viewport: vp,
          theme: theme,
          capturedErrors: capturedErrors,
          phase: 'initial',
        );

        if (onAfterPump != null) {
          await onAfterPump(tester, vp, theme, capturedErrors);
        }

        if (scrollVertical) {
          await _verifyScrollPositions(
            tester,
            screenLabel: screenLabel,
            viewport: vp,
            theme: theme,
            capturedErrors: capturedErrors,
          );
        }

        if (disposeWithEmptyAfterEach) {
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.pump();
        }
      } finally {
        FlutterError.onError = prevOnError;
      }
    }
  }
}

UnitTestModel _sampleUnitTest() {
  return UnitTestModel(
    id: 'resp_test_1a',
    unitId: '1A',
    title: 'Unit 1A Responsive Layout Test & Checkpoint',
    description: 'Grammar, vocabulary, and pronunciation verification.',
    grammarQuestions: [
      TestQuestionItem(
        id: 'rg1',
        prompt:
            'Tim ___ football very well, and his friends enjoy playing with him after school.',
        options: ['play', 'plays', 'playing', 'played yesterday'],
        correctAnswer: 'plays',
        correctIndex: 1,
        explanation: 'Use third-person singular -s in Present Simple.',
      ),
    ],
    vocabularyQuestions: [
      TestQuestionItem(
        id: 'rv1',
        prompt: 'Which activity means studying school tasks at home?',
        options: [
          'Do homework',
          'Go for a walk',
          'Play computer games',
          'Take a shower',
        ],
        correctAnswer: 'Do homework',
        correctIndex: 0,
      ),
    ],
    pronunciationWords: [
      VocabWord(
        id: 'rp1',
        word: 'Geography',
        phoneticHint: 'School subject',
        imagePaths: const [],
      ),
    ],
  );
}

List<VocabWord> _sampleStudyWords() {
  return [
    VocabWord(
      id: 'w1',
      word: 'Geography',
      phoneticHint: 'School subject (Tim\'s favourite)',
      imagePaths: const [],
    ),
    VocabWord(
      id: 'w2',
      word: 'Badminton',
      phoneticHint: 'Racket sport',
      imagePaths: const [],
    ),
    VocabWord(
      id: 'w3',
      word: 'Go for a walk',
      phoneticHint: 'Leisure activity',
      imagePaths: const [],
    ),
    VocabWord(
      id: 'w4',
      word: 'Do homework',
      phoneticHint: 'Daily study routine',
      imagePaths: const [],
    ),
    VocabWord(
      id: 'w5',
      word: 'Swimming',
      phoneticHint: 'Water sport & leisure activity',
      imagePaths: const [],
    ),
  ];
}

void main() {
  group('LiquidGlass UI primitives responsive matrix', () {
    testWidgets(
      'LiquidGlassBackdrop, LiquidGlassAppBarBackground, LiquidGlassContainer, and LiquidGlassCardSurface adapt cleanly',
      (tester) async {
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'LiquidGlassPrimitives',
          builder: (vp, theme) => Scaffold(
            appBar: AppBar(
              flexibleSpace: const LiquidGlassAppBarBackground(),
              title: const Text('Grade 11 Responsive Glass Harness'),
              actions: [
                IconButton(
                  tooltip: 'Settings',
                  onPressed: () {},
                  icon: const Icon(Icons.settings),
                ),
              ],
            ),
            body: LiquidGlassBackdrop(
              baseColor: Colors.white,
              child: SafeArea(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    LiquidGlassContainer(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const Icon(Icons.auto_awesome),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Liquid Glass header container at ${vp.size.width.toInt()}x${vp.size.height.toInt()}',
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const LiquidGlassCardSurface(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'UNIT 1A — MEETING NEW FRIENDS',
                              style: TextStyle(fontWeight: FontWeight.w800),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'Interactive vocabulary, reading passages, unit games, and pronunciation assessment.',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  });

  group('Core student settings & profile responsive matrix', () {
    testWidgets(
      'SettingsScreen renders cleanly across all 5 viewports and both themes',
      (tester) async {
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'SettingsScreen (Student)',
          builder: (vp, theme) => SettingsScreen(
            isStudentOnlyDevice: true,
            currentStudentName: 'Sokha Chanmony',
            linkedGoogleAccount: 'sokha.chanmony.grade11@gmail.com',
            profileAvatar: const CircleAvatar(child: Text('🦁')),
            teacherModePassword: '123',
            isSyncing: false,
            syncStatus: 'Last synced from Teacher PC (192.168.1.42) just now',
            hapticsEnabled: true,
            screenTransitionsEnabled: true,
            notificationVoiceEnabled: true,
            voiceMode: VoiceRecognitionMode.combined,
            uiFontStyle: 'Default',
            uiTheme: theme,
            bgColorIndex: 0,
            customBgImagePath: '',
            aboutPhotoPath: 'assets/creator_photo.jpg',
            onSwitchStudentProfile: () {},
            onLinkGmailProfile: () {},
            onStudentNameChanged: (_) {},
            onSyncNow: () async => 'Synced cleanly',
            onOpenLeaderboard: () {},
            onTeacherPasswordChanged: (_) {},
            onSaveAndSyncTeacherPassword: (_) async {},
            onHapticsChanged: (_) {},
            onScreenTransitionsChanged: (_) {},
            onNotificationVoiceChanged: (_) {},
            onVoiceModeChanged: (_) {},
            onFontStyleChanged: (_) {},
            onThemeChanged: (_) {},
            onBgColorChanged: (_) {},
            onPickCustomWallpaper: () async => null,
            onClearCustomWallpaper: () {},
            onViewAboutDetails: () {},
          ),
        );
      },
    );

    testWidgets(
      'AppearanceSettingsScreen renders cleanly across all 5 viewports and both themes',
      (tester) async {
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'AppearanceSettingsScreen',
          builder: (vp, theme) => AppearanceSettingsScreen(
            uiFontStyle: 'Default',
            uiTheme: theme,
            bgColorIndex: 0,
            customBgImagePath: '',
            onFontStyleChanged: (_) {},
            onThemeChanged: (_) {},
            onBgColorChanged: (_) {},
            onPickCustomWallpaper: () async => null,
            onClearCustomWallpaper: () {},
          ),
        );
      },
    );

    testWidgets(
      'StudentProfileScreen renders cleanly across all 5 viewports and both themes',
      (tester) async {
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'StudentProfileScreen',
          builder: (vp, theme) => StudentProfileScreen(
            isStudentOnlyDevice: true,
            teacherSignedIn: false,
            hasProfilesToDelete: true,
            initialName: 'Sokha Chanmony',
            initialClass: 'Cambodia 11A (2026)',
            initialDob: '15/08/2009',
            joinedAtLabel: '2026-01-12',
            initialLinkedGoogleAccount: 'sokha.chanmony@gmail.com',
            initialAvatarEmoji: '🦁',
            initialPhotoPath: '',
            initialAvatarBase64: '',
            initialGmailPhotoUrl: '',
            rankLabel: '#1 Top Scholar',
            totalPoints: 1250,
            totalStars: 48,
            streakDays: 14,
            lessonsCompleted: 22,
            backgroundColor: Colors.white,
            customBgImagePath: '',
            avatarBuilder: ({
              double radius = 32,
              String? avatarEmojiOverride,
              String? photoPathOverride,
              String? avatarBase64Override,
              String? gmailPhotoUrlOverride,
            }) =>
                CircleAvatar(
              radius: radius,
              child: Text(avatarEmojiOverride ?? '🦁'),
            ),
            characterDropdownBuilder: ({
              required String currentEmoji,
              required bool hasCustomPhoto,
              required String labelText,
              required ValueChanged<String> onChanged,
            }) =>
                DropdownButtonFormField<String>(
              initialValue: currentEmoji,
              decoration: InputDecoration(labelText: labelText),
              items: const [
                DropdownMenuItem(value: '🦁', child: Text('🦁 Lion')),
                DropdownMenuItem(value: '🦊', child: Text('🦊 Fox')),
              ],
              onChanged: (v) {
                if (v != null) onChanged(v);
              },
            ),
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
            onSyncOrRestoreNow: () async => 'Restored 24 records',
            onPublishBackupNow: () async => 'Published backup',
            onExportLocalZip: () async => 'Exported zip',
            onRestoreLocalZip: () async => 'Restored zip',
            onDeleteMyProfile: (_) async => true,
          ),
        );
      },
    );
  });

  group('Engagement & assessment screens responsive matrix', () {
    testWidgets(
      'WordBlitzAndFlashcardsScreen renders both tabs cleanly across all 5 viewports and both themes',
      (tester) async {
        final words = _sampleStudyWords();
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'WordBlitzAndFlashcardsScreen',
          builder: (vp, theme) => WordBlitzAndFlashcardsScreen(
            unitId: '1A',
            unitTitle: 'UNIT 1A — MEETING NEW FRIENDS',
            studentName: 'Dara',
            words: words,
          ),
          onAfterPump: (tester, vp, theme, errors) async {
            final tabFinder = find.byType(Tab);
            if (tabFinder.evaluate().length >= 2) {
              await tester.tap(tabFinder.at(1));
              await tester.pumpAndSettle();
              _assertNoLayoutDefects(
                tester,
                screenLabel: 'WordBlitzAndFlashcardsScreen',
                viewport: vp,
                theme: theme,
                capturedErrors: errors,
                phase: 'tab#1(WordBlitz)',
              );
            }
          },
        );
      },
    );

    testWidgets(
      'MilestoneBadgesAndStickersDialog renders cleanly across all 5 viewports and both themes',
      (tester) async {
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'MilestoneBadgesAndStickersDialog',
          builder: (vp, theme) => Scaffold(
            body: Builder(
              builder: (context) => Center(
                child: ElevatedButton(
                  onPressed: () {
                    showDialog<void>(
                      context: context,
                      builder: (_) => const MilestoneBadgesAndStickersDialog(
                        studentName: 'Sokha Chanmony',
                        streakDays: 7,
                        totalPoints: 1050,
                        unlockedBadges: ['first_step', 'streak_3', 'pts_500'],
                      ),
                    );
                  },
                  child: const Text('Open Badges'),
                ),
              ),
            ),
          ),
          onAfterPump: (tester, vp, theme, errors) async {
            await tester.tap(find.text('Open Badges'));
            await tester.pumpAndSettle();
            _assertNoLayoutDefects(
              tester,
              screenLabel: 'MilestoneBadgesAndStickersDialog',
              viewport: vp,
              theme: theme,
              capturedErrors: errors,
              phase: 'dialogOpen',
            );
          },
        );
      },
    );

    testWidgets(
      'UnitTestRunnerScreen renders cleanly across all 5 viewports and both themes',
      (tester) async {
        final testModel = _sampleUnitTest();
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'UnitTestRunnerScreen',
          builder: (vp, theme) => UnitTestRunnerScreen(
            unitTest: testModel,
            studentName: 'Sokha Chanmony',
            backgroundColor: Colors.white,
            onTestCompleted: (_, __, ___, ____, _____, ______) {},
            onAbandonedWithPenalty: () {},
          ),
        );
      },
    );

    testWidgets(
      'EarlyExitPenaltyDialog and AppSwitchLockoutOverlay render cleanly across all 5 viewports and both themes',
      (tester) async {
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'EarlyExitPenaltyDialog',
          builder: (vp, theme) => Scaffold(
            body: Builder(
              builder: (context) => Center(
                child: ElevatedButton(
                  onPressed: () {
                    showEarlyExitPenaltyDialog(
                      context,
                      title: 'Leave Unit Test?',
                      message:
                          'If you leave the test before finishing, you will lose 5 points.\n\nDo you want to leave anyway?',
                    );
                  },
                  child: const Text('Prompt Exit'),
                ),
              ),
            ),
          ),
          onAfterPump: (tester, vp, theme, errors) async {
            await tester.tap(find.text('Prompt Exit'));
            await tester.pumpAndSettle();
            _assertNoLayoutDefects(
              tester,
              screenLabel: 'EarlyExitPenaltyDialog',
              viewport: vp,
              theme: theme,
              capturedErrors: errors,
              phase: 'dialogOpen',
            );
          },
        );

        await _runResponsiveMatrix(
          tester,
          screenLabel: 'AppSwitchLockoutOverlay',
          settle: false,
          scrollVertical: false,
          disposeWithEmptyAfterEach: true,
          builder: (vp, theme) => AppSwitchLockoutOverlay(
            lockoutUntilMs: 2000000000000,
            nowProvider: () =>
                DateTime.fromMillisecondsSinceEpoch(2000000000000 - 295000),
            child: const Scaffold(
              body: Center(child: Text('Home Content')),
            ),
          ),
        );
      },
    );

    testWidgets(
      'RewardWheelDialog renders cleanly across all 5 viewports and both themes',
      (tester) async {
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'RewardWheelDialog',
          builder: (vp, theme) => Scaffold(
            body: Builder(
              builder: (context) => Center(
                child: ElevatedButton(
                  onPressed: () {
                    showDialog<void>(
                      context: context,
                      builder: (_) => RewardWheelDialog(
                        initialStudentName: 'Dara',
                        studentPointsByNormalizedName: const {
                          'dara': 2400,
                          'sokha': 1150,
                        },
                        studentDisplayNamesByNormalized: const {
                          'dara': 'Dara',
                          'sokha': 'Sokha',
                        },
                        spinsUsedByStudent: const {'dara': 1},
                        rewardHistoryByStudent: const {
                          'dara': [
                            {'reward': '🎁 +50 Bonus Points', 'time': 'Today'},
                          ],
                        },
                        rewardItems: kDefaultRewardWheelItems,
                        pointsPerSpin: 1000,
                        isTeacherMode: false,
                        onSpeakAnnouncement: (_) async {},
                        onSpinCompleted: (_) async {},
                      ),
                    );
                  },
                  child: const Text('Open Wheel'),
                ),
              ),
            ),
          ),
          onAfterPump: (tester, vp, theme, errors) async {
            await tester.tap(find.text('Open Wheel'));
            await tester.pumpAndSettle();
            _assertNoLayoutDefects(
              tester,
              screenLabel: 'RewardWheelDialog',
              viewport: vp,
              theme: theme,
              capturedErrors: errors,
              phase: 'dialogOpen',
            );
          },
        );
      },
    );
  });

  group('UnitData & UnitGames widgets responsive matrix', () {
    testWidgets(
      'DataSorterGameScreen renders cleanly across all 5 viewports and both themes',
      (tester) async {
        const spec = SorterGameSpec(
          title: 'Ending Sound Sorter',
          subtitle: 'Sort regular Past Simple verbs',
          instructions: 'Choose /t/, /d/, or /id/ for each verb.',
          autoSpeakOnShow: false,
          categories: [
            SorterCategory(
              id: 't',
              label: 'Ending /t/',
              colorHex: '#2563EB',
              iconName: 'volume',
            ),
            SorterCategory(
              id: 'd',
              label: 'Ending /d/',
              colorHex: '#059669',
              iconName: 'sound',
            ),
            SorterCategory(
              id: 'id',
              label: 'Ending /id/',
              colorHex: '#D97706',
              iconName: 'graphic_eq',
            ),
          ],
          items: [
            SorterItem(text: 'walked', correctCategoryId: 't', hint: '-ed -> /t/'),
            SorterItem(text: 'played', correctCategoryId: 'd', hint: '-ed -> /d/'),
            SorterItem(text: 'visited', correctCategoryId: 'id', hint: '-ed -> /id/'),
          ],
        );

        await _runResponsiveMatrix(
          tester,
          screenLabel: 'DataSorterGameScreen',
          builder: (vp, theme) => DataSorterGameScreen(
            gameId: 'game_2a_1',
            spec: spec,
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        );
      },
    );

    testWidgets(
      'DataQuizDetectiveGameScreen renders cleanly across all 5 viewports and both themes',
      (tester) async {
        final spec = BookContentSeed.gameSpecForId('game_2a_2')
            as QuizDetectiveGameSpec;
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'DataQuizDetectiveGameScreen',
          builder: (vp, theme) => DataQuizDetectiveGameScreen(
            gameId: 'game_2a_2',
            spec: spec,
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        );
      },
    );

    testWidgets(
      'DataSentenceBuilderGameScreen renders cleanly across all 5 viewports and both themes',
      (tester) async {
        final spec = BookContentSeed.gameSpecForId('game_2a_3')
            as SentenceBuilderGameSpec;
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'DataSentenceBuilderGameScreen',
          builder: (vp, theme) => DataSentenceBuilderGameScreen(
            gameId: 'game_2a_3',
            spec: spec,
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        );
      },
    );

    testWidgets(
      'DataWordScrambleGameScreen renders cleanly across all 5 viewports and both themes',
      (tester) async {
        final spec = BookContentSeed.gameSpecForId('game_2a_4')
            as WordScrambleGameSpec;
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'DataWordScrambleGameScreen',
          builder: (vp, theme) => DataWordScrambleGameScreen(
            gameId: 'game_2a_4',
            spec: spec,
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        );
      },
    );

    testWidgets(
      'Unit1AColumnSorterGameScreen, Unit1BTicTacToeGameScreen, and ReadAlongPassageGameScreen render cleanly',
      (tester) async {
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'Unit1AColumnSorterGameScreen',
          builder: (vp, theme) => Unit1AColumnSorterGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        );

        await _runResponsiveMatrix(
          tester,
          screenLabel: 'Unit1BTicTacToeGameScreen',
          builder: (vp, theme) => Unit1BTicTacToeGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        );

        final passages = BookContentSeed.seedReadAlongPassages()
            .where((p) => p.unitId == '1A')
            .toList();
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'ReadAlongPassageGameScreen',
          builder: (vp, theme) => ReadAlongPassageGameScreen(
            unitId: '1A',
            passages: passages,
            studentName: 'Dara',
            voiceMode: VoiceRecognitionMode.combined,
            backgroundColor: Colors.white,
            isTeacherEditable: false,
            onCompleted: (_, __, ___, ____) {},
          ),
        );

        await _runResponsiveMatrix(
          tester,
          screenLabel: 'Unit1AProfileDetectiveGameScreen',
          builder: (vp, theme) => Unit1AProfileDetectiveGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        );

        await _runResponsiveMatrix(
          tester,
          screenLabel: 'Unit1AQuestionRearrangeGameScreen',
          builder: (vp, theme) => Unit1AQuestionRearrangeGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        );

        await _runResponsiveMatrix(
          tester,
          screenLabel: 'Unit1BPresentSimpleVerbGameScreen',
          builder: (vp, theme) => Unit1BPresentSimpleVerbGameScreen(
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
        );
      },
    );
  });

  group('Teacher & homework screens responsive matrix', () {
    testWidgets(
      'TeacherManagementScreen renders cleanly across all 5 viewports and both themes',
      (tester) async {
        final leaderboard = [
          LeaderboardEntry(
            studentName: 'Dara',
            studentClass: 'Cambodia 11A (2026)',
            totalPoints: 120,
            totalStars: 8,
            lessonsCompleted: 4,
            joinedAt: DateTime(2026, 1, 10),
          ),
          LeaderboardEntry(
            studentName: 'Sokha',
            studentClass: '11A (2027)',
            totalPoints: 95,
            totalStars: 6,
            lessonsCompleted: 3,
            joinedAt: DateTime(2027, 1, 12),
          ),
        ];

        await _runResponsiveMatrix(
          tester,
          screenLabel: 'TeacherManagementScreen',
          builder: (vp, theme) => TeacherManagementScreen(
            unitTests: [_sampleUnitTest()],
            categories: BookContentSeed.seedCategories().take(2).toList(),
            homeworks: [
              HomeworkAssignment(
                id: 'hw1',
                unitId: '1A',
                title: 'Unit 1A Test Checkpoint',
                targetType: 'test',
                targetId: 'resp_test_1a',
                dueDate: 'Tomorrow 8:00 AM',
              ),
            ],
            submissions: [
              StudentSubmissionRecord(
                id: 'sub1',
                studentName: 'Dara',
                unitId: '1A',
                itemType: 'test',
                itemId: 'resp_test_1a',
                itemTitle: 'Unit 1A Test Checkpoint',
                totalScore: 10,
                maxScore: 10,
              ),
            ],
            leaderboard: leaderboard,
            classRoster: const ['Dara', 'Sokha'],
            onAssignHomework: (_) async {},
            onDeleteHomework: (_) async {},
            onUpdateRoster: (_) async {},
            onUpdateStudentClass: (_, __) async {},
            onMarkAllSubmissionsSeen: () {},
          ),
        );
      },
    );

    testWidgets(
      'TeacherHomeworkAndScoresDialog and TeacherGameEditorDialog render cleanly across all 5 viewports and both themes',
      (tester) async {
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'TeacherHomeworkAndScoresDialog',
          builder: (vp, theme) => Scaffold(
            body: Builder(
              builder: (context) => Center(
                child: ElevatedButton(
                  onPressed: () {
                    showDialog<void>(
                      context: context,
                      builder: (_) => TeacherHomeworkAndScoresDialog(
                        unitTests: [_sampleUnitTest()],
                        categories:
                            BookContentSeed.seedCategories().take(2).toList(),
                        homeworks: const [],
                        submissions: const [],
                        leaderboard: const [],
                        classRoster: const ['Dara', 'Sokha'],
                        onAssignHomework: (_) async {},
                        onDeleteHomework: (_) async {},
                        onUpdateRoster: (_) async {},
                        onMarkAllSubmissionsSeen: () {},
                      ),
                    );
                  },
                  child: const Text('Open HW'),
                ),
              ),
            ),
          ),
          onAfterPump: (tester, vp, theme, errors) async {
            await tester.tap(find.text('Open HW'));
            await tester.pumpAndSettle();
            _assertNoLayoutDefects(
              tester,
              screenLabel: 'TeacherHomeworkAndScoresDialog',
              viewport: vp,
              theme: theme,
              capturedErrors: errors,
              phase: 'dialogOpen',
            );
          },
        );

        final spec = BookContentSeed.gameSpecForId('game_2a_2')
            as QuizDetectiveGameSpec;
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'TeacherGameEditorDialog',
          builder: (vp, theme) => Scaffold(
            body: Builder(
              builder: (context) => Center(
                child: ElevatedButton(
                  onPressed: () {
                    showDialog<void>(
                      context: context,
                      builder: (_) => TeacherGameEditorDialog(
                        gameId: 'game_2a_2',
                        initialSpec: spec,
                        defaultSpec: spec,
                        onSaved: (_) {},
                      ),
                    );
                  },
                  child: const Text('Open Editor'),
                ),
              ),
            ),
          ),
          onAfterPump: (tester, vp, theme, errors) async {
            await tester.tap(find.text('Open Editor'));
            await tester.pumpAndSettle();
            _assertNoLayoutDefects(
              tester,
              screenLabel: 'TeacherGameEditorDialog',
              viewport: vp,
              theme: theme,
              capturedErrors: errors,
              phase: 'dialogOpen',
            );
          },
        );

        await _runResponsiveMatrix(
          tester,
          screenLabel: 'StudentHomeworkCenterDialog',
          builder: (vp, theme) => Scaffold(
            body: Builder(
              builder: (context) => Center(
                child: ElevatedButton(
                  onPressed: () {
                    showDialog<void>(
                      context: context,
                      builder: (_) => StudentHomeworkCenterDialog(
                        studentName: 'Sokha Chanmony',
                        homeworks: [
                          HomeworkAssignment(
                            id: 'hw_resp_1',
                            unitId: '1A',
                            title: 'Unit 1A Grammar & Vocabulary Checkpoint',
                            targetType: 'test',
                            targetId: 'resp_test_1a',
                            dueDate: 'Tomorrow 8:00 AM',
                          ),
                        ],
                        submissions: const [],
                        onStartHomework: (_) {},
                      ),
                    );
                  },
                  child: const Text('Open Student HW'),
                ),
              ),
            ),
          ),
          onAfterPump: (tester, vp, theme, errors) async {
            await tester.tap(find.text('Open Student HW'));
            await tester.pumpAndSettle();
            _assertNoLayoutDefects(
              tester,
              screenLabel: 'StudentHomeworkCenterDialog',
              viewport: vp,
              theme: theme,
              capturedErrors: errors,
              phase: 'dialogOpen',
            );
          },
        );

        await _runResponsiveMatrix(
          tester,
          screenLabel: 'TeacherUnitTestEditorDialog',
          builder: (vp, theme) => Scaffold(
            body: Builder(
              builder: (context) => Center(
                child: ElevatedButton(
                  onPressed: () {
                    showDialog<void>(
                      context: context,
                      builder: (_) => TeacherUnitTestEditorDialog(
                        unitTest: _sampleUnitTest(),
                        onSaved: () {},
                      ),
                    );
                  },
                  child: const Text('Open Test Editor'),
                ),
              ),
            ),
          ),
          onAfterPump: (tester, vp, theme, errors) async {
            await tester.tap(find.text('Open Test Editor'));
            await tester.pumpAndSettle();
            _assertNoLayoutDefects(
              tester,
              screenLabel: 'TeacherUnitTestEditorDialog',
              viewport: vp,
              theme: theme,
              capturedErrors: errors,
              phase: 'dialogOpen',
            );
          },
        );
      },
    );

    testWidgets(
      'DataWordScrambleGameScreen (Unit 5A Game 4) keeps guess slot boxes and letter tiles in a single compact horizontal row on narrow phones',
      (tester) async {
        final spec = kUnit5SeedBundle.gameSpecsById['game_5a_4']!
            as WordScrambleGameSpec;
        await _runResponsiveMatrix(
          tester,
          screenLabel: 'Unit5AGame4WordScramble',
          builder: (vp, theme) => DataWordScrambleGameScreen(
            gameId: 'game_5a_4',
            spec: spec,
            studentName: 'Dara',
            backgroundColor: Colors.white,
            onCompleted: (_, __) {},
          ),
          onAfterPump: (tester, vp, theme, errors) async {
            final rowFinders = find.byType(Row);
            final matchedWordSlotRows = rowFinders.evaluate().where((el) {
              final widget = el.widget as Row;
              final sizedSlotCount = widget.children.whereType<Container>().length;
              return sizedSlotCount == spec.items.first.targetWord.length;
            }).toList();
            expect(
              matchedWordSlotRows,
              isNotEmpty,
              reason:
                  'All ${spec.items.first.targetWord.length} guess slot boxes must render inside a single horizontal Row on ${vp.describe}',
            );
            final slotRowBox =
                matchedWordSlotRows.first.renderObject! as RenderBox;
            expect(
              slotRowBox.size.height,
              lessThanOrEqualTo(40),
              reason:
                  'Slot boxes row must stay compact and single-line (${slotRowBox.size}) on ${vp.describe}',
            );
          },
        );
      },
    );
  });
}
