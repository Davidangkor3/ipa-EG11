import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/models/vocab_models.dart';
import 'package:vocab_teacher_app/screens/teacher_custom_task_dialog.dart';
import 'package:vocab_teacher_app/services/google_drive_sync_service.dart';
import 'package:vocab_teacher_app/utils/app_logic_helpers.dart';

void main() {
  group('CustomLessonTask model & local persistence', () {
    test('CustomLessonTask serialization round-trip', () {
      final task = CustomLessonTask(
        id: 'task_1a_grammar_101',
        unitId: '1A',
        title: 'Present Simple Practice',
        description: 'Complete all 3 questions on verbs.',
        taskType: 'quiz',
        maxPoints: 30,
        instructions: 'Select the best option for each question.',
        questions: [
          TestQuestionItem(
            id: 'q1',
            prompt: 'He ___ football every Sunday.',
            options: ['plays', 'play', 'playing', 'played'],
            correctAnswer: 'plays',
            explanation: 'Third person singular adds -s.',
          ),
          TestQuestionItem(
            id: 'q2',
            prompt: 'They ___ in Phnom Penh.',
            options: ['live', 'lives', 'living', 'lived'],
            correctAnswer: 'live',
            explanation: 'Plural subject takes base form.',
          ),
        ],
      );

      final json = task.toJson();
      expect(json['id'], 'task_1a_grammar_101');
      expect(json['unitId'], '1A');
      expect(json['taskType'], 'quiz');
      expect(json['maxPoints'], 30);
      expect((json['questions'] as List).length, 2);

      final restored = CustomLessonTask.fromJson(json);
      expect(restored.id, task.id);
      expect(restored.unitId, '1A');
      expect(restored.title, 'Present Simple Practice');
      expect(restored.questions.length, 2);
      expect(restored.questions.first.correctAnswer, 'plays');
      expect(restored.questions.last.correctAnswer, 'live');
    });

    test('GoogleDriveSyncService saves and loads custom lesson tasks', () async {
      final tempDir = await Directory.systemTemp.createTemp('custom_tasks_test_');
      addTearDown(() async {
        try {
          if (await tempDir.exists()) {
            await tempDir.delete(recursive: true);
          }
        } catch (_) {}
      });

      final service = GoogleDriveSyncService(debugDocsDirProvider: () => tempDir);
      final initial = await service.loadCustomTasksLocally();
      expect(initial, isEmpty);

      final testTasks = [
        CustomLessonTask(
          id: 'task_1b_speaking',
          unitId: '1B',
          title: 'Mother\'s Day Speaking',
          description: 'Read the Mother\'s Day passage aloud.',
          taskType: 'reading',
          characterName: 'Rajesh',
          passageText: 'In India, we celebrate Mother\'s Day in May.',
          maxPoints: 20,
        ),
      ];

      await service.saveCustomTasksLocally(testTasks);
      final loaded = await service.loadCustomTasksLocally();

      expect(loaded.length, 1);
      expect(loaded.first.id, 'task_1b_speaking');
      expect(loaded.first.unitId, '1B');
      expect(loaded.first.taskType, 'reading');
      expect(loaded.first.characterName, 'Rajesh');
      expect(loaded.first.passageText, contains('Mother\'s Day in May'));
    });
  });

  group('TeacherCustomTaskEditorDialog', () {
    testWidgets('Teacher can add a new quiz task with custom questions to a lesson', (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      CustomLessonTask? savedTask;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (ctx) => FilledButton(
                onPressed: () {
                  showDialog(
                    context: ctx,
                    builder: (_) => TeacherCustomTaskEditorDialog(
                      unitId: '1A',
                      onSave: (task) {
                        savedTask = task;
                      },
                    ),
                  );
                },
                child: const Text('Open Dialog'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Dialog'));
      await tester.pumpAndSettle();

      expect(find.text('Add New Task to Lesson 1A'), findsOneWidget);
      expect(find.byKey(const Key('custom_task_title_field')), findsOneWidget);

      // Enter task title
      await tester.enterText(
        find.byKey(const Key('custom_task_title_field')),
        'Vocabulary & Sports Challenge',
      );
      // Enter points
      await tester.enterText(
        find.byKey(const Key('custom_task_points_field')),
        '25',
      );
      await tester.pumpAndSettle();

      // Tap save
      await tester.tap(find.byKey(const Key('save_custom_task_btn')));
      await tester.pumpAndSettle();

      expect(savedTask, isNotNull);
      expect(savedTask!.title, 'Vocabulary & Sports Challenge');
      expect(savedTask!.unitId, '1A');
      expect(savedTask!.maxPoints, 25);
      expect(savedTask!.taskType, 'quiz');
      expect(savedTask!.questions.isNotEmpty, isTrue);
    });
  });

  group('Students won\'t minus point if they\'ve already played that game/task before', () {
    testWidgets('CustomTaskRunnerScreen: first attempt exiting early warns and applies penalty', (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      int penaltyCalls = 0;
      int completedCalls = 0;

      final sampleTask = CustomLessonTask(
        id: 'task_sample_1',
        unitId: '1A',
        title: 'Sports Quiz',
        taskType: 'quiz',
        maxPoints: 20,
        questions: [
          TestQuestionItem(
            id: 'q1',
            prompt: 'Which one is a sport?',
            options: ['Football', 'Book', 'Pencil', 'Desk'],
            correctAnswer: 'Football',
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp(
          home: CustomTaskRunnerScreen(
            task: sampleTask,
            studentName: 'Sokha',
            backgroundColor: Colors.white,
            hasPriorAttempt: false, // FIRST ATTEMPT!
            onCompleted: (_, __) => completedCalls++,
            onAbandonedWithPenalty: () => penaltyCalls++,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Tap back button
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();

      // Warning dialog with -5 points is shown
      expect(find.text('Leave Task?'), findsOneWidget);
      expect(
        find.text(
          'If you leave "Sports Quiz" before finishing, you will lose 5 points.\n\nDo you want to leave anyway?',
        ),
        findsOneWidget,
      );
      expect(find.text('Yes, Leave (-5 pts)'), findsOneWidget);

      // Confirm exit
      await tester.tap(find.text('Yes, Leave (-5 pts)'));
      await tester.pumpAndSettle();

      expect(penaltyCalls, 1);
      expect(completedCalls, 0);
    });

    testWidgets('CustomTaskRunnerScreen: REPLAYING (hasPriorAttempt=true) DOES NOT minus points and shows no penalty warning', (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      int penaltyCalls = 0;
      int completedCalls = 0;

      final sampleTask = CustomLessonTask(
        id: 'task_sample_1',
        unitId: '1A',
        title: 'Sports Quiz',
        taskType: 'quiz',
        maxPoints: 20,
        questions: [
          TestQuestionItem(
            id: 'q1',
            prompt: 'Which one is a sport?',
            options: ['Football', 'Book', 'Pencil', 'Desk'],
            correctAnswer: 'Football',
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp(
          home: CustomTaskRunnerScreen(
            task: sampleTask,
            studentName: 'Sokha',
            backgroundColor: Colors.white,
            hasPriorAttempt: true, // ALREADY PLAYED BEFORE!
            onCompleted: (_, __) => completedCalls++,
            onAbandonedWithPenalty: () => penaltyCalls++,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Tap back button
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();

      // Dialog does NOT warn about losing 5 points!
      expect(find.text('Leave Task?'), findsOneWidget);
      expect(find.text('Are you sure you want to leave "Sports Quiz"?'), findsOneWidget);
      expect(find.text('Yes, Leave (-5 pts)'), findsNothing);
      expect(find.text('Yes, Leave'), findsOneWidget);

      // Confirm exit
      await tester.tap(find.text('Yes, Leave'));
      await tester.pumpAndSettle();

      // NO PENALTY DEDUCTED!
      expect(penaltyCalls, 0);
      expect(completedCalls, 0);
    });

    test('hasPriorAttemptForStudentItem returns true after first submission', () {
      final submissions = <StudentSubmissionRecord>[];
      expect(
        hasPriorAttemptForStudentItem(
          submissions,
          studentName: 'Chann',
          itemId: 'game_1a_1',
        ),
        isFalse,
      );

      submissions.add(
        StudentSubmissionRecord(
          id: 'sub_1',
          studentName: 'Chann',
          unitId: '1A',
          itemType: 'game',
          itemId: 'game_1a_1',
          itemTitle: 'Column Sorter',
          totalScore: 10,
          maxScore: 10,
        ),
      );

      expect(
        hasPriorAttemptForStudentItem(
          submissions,
          studentName: 'Chann',
          itemId: 'game_1a_1',
        ),
        isTrue,
      );
      // Different game has no attempt yet
      expect(
        hasPriorAttemptForStudentItem(
          submissions,
          studentName: 'Chann',
          itemId: 'game_1a_2',
        ),
        isFalse,
      );
    });

    test('computeIncrementalHighScoreDelta never decreases points on replay', () {
      // First attempt: earned 15 (previous best 0) -> +15 delta
      final delta1 = computeIncrementalHighScoreDelta(newScore: 15, previousBest: 0);
      expect(delta1, 15);

      // Replay with lower score: earned 10 (previous best 15) -> 0 delta (NO points deducted!)
      final delta2 = computeIncrementalHighScoreDelta(newScore: 10, previousBest: 15);
      expect(delta2, 0);

      // Replay with higher score: earned 20 (previous best 15) -> +5 delta
      final delta3 = computeIncrementalHighScoreDelta(newScore: 20, previousBest: 15);
      expect(delta3, 5);
    });
  });
}
