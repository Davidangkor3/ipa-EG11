import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/models/vocab_models.dart';
import 'package:vocab_teacher_app/screens/early_exit_penalty_guard.dart';
import 'package:vocab_teacher_app/screens/unit_data_games.dart';
import 'package:vocab_teacher_app/screens/unit_test_screen.dart';

UnitTestModel _buildSampleUnitTest() {
  return UnitTestModel(
    id: 'test_1a_sample',
    unitId: '1A',
    title: 'Unit 1A Sample Test',
    description: 'Sample unit test for exit penalty verification',
    grammarQuestions: [
      TestQuestionItem(
        id: 'g1',
        prompt: 'She ___ to school every day.',
        options: ['go', 'goes', 'going', 'gone'],
        correctAnswer: 'goes',
        explanation: 'Use third-person singular -es.',
      ),
    ],
    vocabularyQuestions: [
      TestQuestionItem(
        id: 'v1',
        prompt: 'What does "friendly" mean?',
        options: ['Kind and pleasant', 'Angry', 'Quiet', 'Late'],
        correctAnswer: 'Kind and pleasant',
      ),
    ],
    pronunciationWords: const [],
  );
}

SorterGameSpec _buildSampleSorterSpec() {
  return const SorterGameSpec(
    title: 'Sample Tense Sorter',
    subtitle: 'Sort present and past verbs',
    instructions: 'Choose the matching category.',
    categories: [
      SorterCategory(
        id: 'present',
        label: 'Present',
        colorHex: '#10B981',
        iconName: 'today',
      ),
      SorterCategory(
        id: 'past',
        label: 'Past',
        colorHex: '#6366F1',
        iconName: 'history',
      ),
    ],
    items: [
      SorterItem(text: 'walked', correctCategoryId: 'past'),
      SorterItem(text: 'plays', correctCategoryId: 'present'),
    ],
  );
}

void main() {
  group('UnitTestRunnerScreen early-exit 5-point penalty dialog', () {
    testWidgets(
      'Back button shows Leave Unit Test? dialog; No Stay keeps screen without penalty; Yes Leave calls penalty once and pops',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        int penaltyCalls = 0;

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: FilledButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => UnitTestRunnerScreen(
                            unitTest: _buildSampleUnitTest(),
                            studentName: 'Dara',
                            backgroundColor: const Color(0xFFF8FAFC),
                            onTestCompleted: (_, __, ___, ____, _____, ______) {},
                            onAbandonedWithPenalty: () => penaltyCalls++,
                          ),
                        ),
                      );
                    },
                    child: const Text('Open Test'),
                  ),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open Test'));
        await tester.pumpAndSettle();

        expect(find.byType(UnitTestRunnerScreen), findsOneWidget);
        expect(find.byTooltip('Leave Test'), findsOneWidget);

        // 1. Tap Back -> shows 5-point warning dialog
        await tester.tap(find.byTooltip('Leave Test'));
        await tester.pumpAndSettle();

        expect(find.text('Leave Unit Test?'), findsOneWidget);
        expect(
          find.text(
            'If you leave the test before finishing, you will lose 5 points.\n\nDo you want to leave anyway?',
          ),
          findsOneWidget,
        );
        expect(find.text('No, Stay'), findsOneWidget);
        expect(find.text('Yes, Leave (-5 pts)'), findsOneWidget);

        // 2. Tap No, Stay -> remains on test without penalty
        await tester.tap(find.text('No, Stay'));
        await tester.pumpAndSettle();

        expect(find.byType(UnitTestRunnerScreen), findsOneWidget);
        expect(penaltyCalls, 0);

        // 3. System back (maybePop) -> also shows dialog; Yes, Leave (-5 pts) calls penalty once and pops
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();

        expect(find.text('Leave Unit Test?'), findsOneWidget);
        await tester.tap(find.text('Yes, Leave (-5 pts)'));
        await tester.pumpAndSettle();

        expect(penaltyCalls, 1);
        expect(find.byType(UnitTestRunnerScreen), findsNothing);
        expect(find.text('Open Test'), findsOneWidget);
      },
    );
  });

  group('UnitTestRunnerScreen app-switch 5-minute waiting lockout', () {
    testWidgets(
      'AppLifecycleState.paused triggers 5-minute non-dismissible countdown without point deduction and unlocks when expired',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        var fakeNow = DateTime(2026, 11, 16, 10, 0, 0);
        int penaltyCalls = 0;
        int? triggeredUntilMs;
        int clearedCalls = 0;

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: FilledButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => UnitTestRunnerScreen(
                            unitTest: _buildSampleUnitTest(),
                            studentName: 'Dara',
                            backgroundColor: const Color(0xFFF8FAFC),
                            nowProvider: () => fakeNow,
                            onTestCompleted: (_, __, ___, ____, _____, ______) {},
                            onAbandonedWithPenalty: () => penaltyCalls++,
                            onAppSwitchLockoutTriggered: (untilMs) {
                              triggeredUntilMs = untilMs;
                            },
                            onAppSwitchLockoutCleared: () => clearedCalls++,
                          ),
                        ),
                      );
                    },
                    child: const Text('Open Test'),
                  ),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open Test'));
        await tester.pumpAndSettle();

        // inactive alone (e.g. mic prompt or dialog) must NOT trigger lockout
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
        await tester.pump();
        expect(find.text('App Switch Penalty'), findsNothing);
        expect(triggeredUntilMs, isNull);

        // Switching away to another app (paused) triggers 5-minute lockout, NO point deduction
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
        await tester.pump();
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
        await tester.pump();

        expect(penaltyCalls, 0);
        expect(
          triggeredUntilMs,
          fakeNow.add(const Duration(minutes: 5)).millisecondsSinceEpoch,
        );
        expect(find.text('App Switch Penalty'), findsOneWidget);
        expect(
          find.text(
            'App Switch Penalty — You left the Unit Test screen to go to another app. Please wait 05:00 before using the app again.',
          ),
          findsOneWidget,
        );
        expect(find.text('05:00'), findsOneWidget);

        // System back cannot dismiss the lockout overlay
        await tester.binding.handlePopRoute();
        await tester.pump();
        expect(find.byType(UnitTestRunnerScreen), findsOneWidget);
        expect(find.text('App Switch Penalty'), findsOneWidget);

        // Advance 1 second -> countdown ticks to 04:59
        fakeNow = fakeNow.add(const Duration(seconds: 1));
        await tester.pump(const Duration(seconds: 1));
        expect(find.text('04:59'), findsOneWidget);

        // Advance to 5 minutes -> automatically unlocks
        fakeNow = fakeNow.add(const Duration(minutes: 4, seconds: 59));
        await tester.pump(const Duration(seconds: 1));
        expect(find.text('App Switch Penalty'), findsNothing);
        expect(clearedCalls, 1);
        expect(penaltyCalls, 0);
      },
    );

    testWidgets(
      'AppSwitchLockoutOverlay restores persisted deadline after restart and unlocks on expiry',
      (tester) async {
        var fakeNow = DateTime(2026, 11, 16, 10, 0, 0);
        final persistedUntilMs =
            fakeNow.add(const Duration(minutes: 5)).millisecondsSinceEpoch;
        int expiredCalls = 0;

        await tester.pumpWidget(
          MaterialApp(
            home: AppSwitchLockoutOverlay(
              lockoutUntilMs: persistedUntilMs,
              nowProvider: () => fakeNow,
              onLockoutExpired: () => expiredCalls++,
              child: const Scaffold(
                body: Center(child: Text('Home Content')),
              ),
            ),
          ),
        );

        expect(find.text('App Switch Penalty'), findsOneWidget);
        expect(find.text('05:00'), findsOneWidget);

        fakeNow = fakeNow.add(const Duration(minutes: 5));
        await tester.pump(const Duration(seconds: 1));

        expect(expiredCalls, 1);
        expect(find.text('App Switch Penalty'), findsNothing);
        expect(find.text('Home Content'), findsOneWidget);
      },
    );
  });

  group('Game route EarlyExitPenaltyGuard', () {
    testWidgets(
      'Back button on unfinished DataSorterGameScreen shows Leave Game? dialog and deducts 5 pts only on Yes, Leave (-5 pts)',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        int penaltyCalls = 0;
        final controller = EarlyExitCompletionController();

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: FilledButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => EarlyExitPenaltyGuard(
                            controller: controller,
                            dialogTitle: 'Leave Game?',
                            dialogMessage:
                                'If you leave "Sample Tense Sorter" before finishing, you will lose 5 points.\n\nDo you want to leave anyway?',
                            onAbandonedWithPenalty: () => penaltyCalls++,
                            child: DataSorterGameScreen(
                              gameId: 'test_sorter',
                              spec: _buildSampleSorterSpec(),
                              studentName: 'Dara',
                              backgroundColor: const Color(0xFFF8FAFC),
                              onCompleted: (_, __) {
                                controller.markCompleted();
                              },
                            ),
                          ),
                        ),
                      );
                    },
                    child: const Text('Open Game'),
                  ),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open Game'));
        await tester.pumpAndSettle();

        expect(find.byType(DataSorterGameScreen), findsOneWidget);

        // Tap AppBar BackButton -> triggers PopScope -> shows Leave Game? dialog
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();

        expect(find.text('Leave Game?'), findsOneWidget);
        expect(
          find.text(
            'If you leave "Sample Tense Sorter" before finishing, you will lose 5 points.\n\nDo you want to leave anyway?',
          ),
          findsOneWidget,
        );

        // No, Stay -> keeps game open, 0 penalty
        await tester.tap(find.text('No, Stay'));
        await tester.pumpAndSettle();

        expect(find.byType(DataSorterGameScreen), findsOneWidget);
        expect(penaltyCalls, 0);

        // Tap BackButton again and confirm Yes, Leave (-5 pts)
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Yes, Leave (-5 pts)'));
        await tester.pumpAndSettle();

        expect(penaltyCalls, 1);
        expect(find.byType(DataSorterGameScreen), findsNothing);
        expect(find.text('Open Game'), findsOneWidget);
      },
    );

    testWidgets(
      'Completed game exits cleanly without penalty dialog',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        int penaltyCalls = 0;
        final controller = EarlyExitCompletionController();

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: FilledButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => EarlyExitPenaltyGuard(
                            controller: controller,
                            dialogTitle: 'Leave Game?',
                            dialogMessage:
                                'If you leave "Sample Tense Sorter" before finishing, you will lose 5 points.\n\nDo you want to leave anyway?',
                            onAbandonedWithPenalty: () => penaltyCalls++,
                            child: DataSorterGameScreen(
                              gameId: 'test_sorter',
                              spec: _buildSampleSorterSpec(),
                              studentName: 'Dara',
                              backgroundColor: const Color(0xFFF8FAFC),
                              onCompleted: (_, __) {},
                            ),
                          ),
                        ),
                      );
                    },
                    child: const Text('Open Game'),
                  ),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open Game'));
        await tester.pumpAndSettle();

        controller.markCompleted();
        await tester.pump();

        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();

        expect(penaltyCalls, 0);
        expect(find.text('Leave Game?'), findsNothing);
        expect(find.byType(DataSorterGameScreen), findsNothing);
      },
    );

    testWidgets(
      'showEarlyExitMinusFivePopup shows sad emoji and -5 Points banner then auto-dismisses after 2 seconds',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: FilledButton(
                    onPressed: () {
                      showEarlyExitMinusFivePopup(
                        context,
                        activityTitle: 'Unit 4B Test',
                      );
                    },
                    child: const Text('Trigger Minus 5'),
                  ),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Trigger Minus 5'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 250));

        expect(find.text('😢'), findsOneWidget);
        expect(find.text('-5 Points'), findsOneWidget);
        expect(find.text('You lost 5 points!'), findsOneWidget);
        expect(find.text('Left "Unit 4B Test" early'), findsOneWidget);

        // Still visible before 2 seconds elapse.
        await tester.pump(const Duration(seconds: 1));
        expect(find.text('-5 Points'), findsOneWidget);

        // Auto-dismisses at 2 seconds.
        await tester.pump(const Duration(seconds: 1));
        await tester.pumpAndSettle();
        expect(find.text('-5 Points'), findsNothing);
        expect(find.text('😢'), findsNothing);
      },
    );
  });
}
