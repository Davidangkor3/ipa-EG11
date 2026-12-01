import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/data/class_11a_roster_seed.dart';
import 'package:vocab_teacher_app/models/vocab_models.dart';
import 'package:vocab_teacher_app/screens/homework_screen.dart';

void main() {
  group('Class 11A Roster Seed & Extended Homework Models', () {
    test('kDefaultSevenClasses has 11A..11G and kClass11AStudents has 60 students (37 ស, 23 ប)', () {
      expect(
        kDefaultSevenClasses,
        equals(['11A', '11B', '11C', '11D', '11E', '11F', '11G']),
      );
      expect(kClass11AStudents.length, 60);
      expect(kClass11ARosterNames.length, 60);
      expect(kClass11AStudents.first.name, 'កាន សុវ៉ាន់រ៉ា');
      expect(kClass11AStudents.first.studentId, '112026');
      expect(kClass11AStudents.last.name, 'អឿន វិច្ឆិកា');
      expect(kClass11AStudents.last.studentId, '112081');

      final femaleCount = kClass11AStudents.where((s) => s.isFemale).length;
      final maleCount = kClass11AStudents.where((s) => s.isMale).length;
      expect(femaleCount, 37);
      expect(maleCount, 23);
    });

    test('HomeworkAssignment and StudentSubmissionRecord round-trip new Google Classroom fields via JSON', () {
      final expiry = DateTime(2027, 5, 20, 17, 30);
      final hw = HomeworkAssignment(
        id: 'hw_doc_1',
        unitId: '1A',
        title: 'Unit 1A Google Docs Essay',
        targetType: 'google_doc',
        targetId: 'doc_target_1',
        instructions: 'Write 50 words about your daily routine.',
        dueDate: '2027-05-19 17:00',
        assignedClasses: const ['11A', '11B'],
        assignedStudents: const ['កាន សុវ៉ាន់រ៉ា'],
        maxScore: 20.0,
        expiryDate: expiry,
        readingPassageText: 'Hello my name is Dara.',
        googleDocTemplateUrl: 'https://docs.google.com/document/d/1AbCdEfGhIjKlMnOpQrStUvWxYz123456/edit',
        gradingRubricOrKey: 'routine, school, breakfast, homework',
      );

      final restoredHw = HomeworkAssignment.fromJson(hw.toJson());
      expect(restoredHw.id, 'hw_doc_1');
      expect(restoredHw.maxScore, 20.0);
      expect(restoredHw.expiryDate, expiry);
      expect(restoredHw.assignedClasses, equals(['11A', '11B']));
      expect(restoredHw.googleDocTemplateUrl, contains('1AbCdEfGhIjKlMnOpQrStUvWxYz123456'));
      expect(restoredHw.gradingRubricOrKey, 'routine, school, breakfast, homework');

      final sub = StudentSubmissionRecord(
        id: 'sub_1',
        studentName: 'កាន សុវ៉ាន់រ៉ា',
        studentClass: '11A',
        unitId: '1A',
        itemType: 'google_doc',
        itemId: 'doc_target_1',
        itemTitle: 'Unit 1A Google Docs Essay',
        homeworkId: 'hw_doc_1',
        totalScore: 19,
        maxScore: 20,
        googleDocUrl: 'https://docs.google.com/document/d/1AbCdEfGhIjKlMnOpQrStUvWxYz123456/edit',
        submittedText: 'My daily routine includes breakfast, school, and homework.',
        voiceRecordingPath: 'voice_recordings/hw_doc_1.m4a',
        voiceDurationSeconds: 14,
        aiSuggestedScore: 18.5,
        gradedByTeacher: true,
        teacherFeedback: 'Excellent essay structure!',
        isLate: false,
      );

      final restoredSub = StudentSubmissionRecord.fromJson(sub.toJson());
      expect(restoredSub.studentName, 'កាន សុវ៉ាន់រ៉ា');
      expect(restoredSub.studentClass, '11A');
      expect(restoredSub.totalScore, 19);
      expect(restoredSub.maxScore, 20);
      expect(restoredSub.aiSuggestedScore, 18.5);
      expect(restoredSub.gradedByTeacher, isTrue);
      expect(restoredSub.teacherFeedback, 'Excellent essay structure!');
      expect(restoredSub.voiceDurationSeconds, 14);
    });

    test('extractGoogleDocId, buildGoogleDocExportTxtUrl, and computeAutoGradeForSubmission work accurately', () {
      const url = 'https://docs.google.com/document/d/1AbCdEfGhIjKlMnOpQrStUvWxYz987654/edit?usp=sharing';
      expect(extractGoogleDocId(url), '1AbCdEfGhIjKlMnOpQrStUvWxYz987654');
      expect(
        buildGoogleDocExportTxtUrl(url),
        'https://docs.google.com/document/d/1AbCdEfGhIjKlMnOpQrStUvWxYz987654/export?format=txt',
      );

      final docGrade = computeAutoGradeForSubmission(
        submittedText:
            'Every morning I eat breakfast with my family before going to school. '
            'In the afternoon I play football and finish my English homework on time. '
            'On the weekend we visit our grandparents in the countryside and read books together happily.',
        rubricOrKey: 'breakfast, family, school, football, homework',
        maxScore: 20.0,
        targetType: 'google_doc',
      );
      expect(docGrade.matchedKeywords.length, 5);
      expect(docGrade.missingKeywords, isEmpty);
      expect(docGrade.suggestedScore, 20.0);

      final voiceGrade = computeAutoGradeForSubmission(
        submittedText: 'Good morning everyone my favourite subject at school is English and science',
        rubricOrKey: 'favourite, subject, English',
        maxScore: 50.0,
        readingPassageText: 'Good morning everyone my favourite subject at school is English and science',
        voiceDurationSeconds: 10,
        targetType: 'voice_reading',
      );
      expect(voiceGrade.suggestedScore, greaterThanOrEqualTo(45.0));
      expect(voiceGrade.suggestedScore, lessThanOrEqualTo(50.0));
    });
  });

  group('HomeworkScreen Widget Tests (Teacher & Student Modes)', () {
    testWidgets(
      'Teacher Mode displays 7 classes (11A-11G), Done vs Not Done tracker for 60 Class 11A students, creates custom-score homework, and auto-grades Google Doc',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final homeworks = <HomeworkAssignment>[
          HomeworkAssignment(
            id: 'hw_11a_doc',
            unitId: '1A',
            title: 'Unit 1A Family Essay (Google Doc)',
            targetType: 'google_doc',
            targetId: 'doc_1',
            instructions: 'Write about your family and favourite subject.',
            dueDate: 'Tomorrow 5:00 PM',
            assignedClasses: const ['11A'],
            maxScore: 20.0,
            expiryDate: DateTime.now().add(const Duration(days: 2)),
            gradingRubricOrKey: 'family, school, favourite, English',
          ),
        ];

        final submissions = <StudentSubmissionRecord>[
          StudentSubmissionRecord(
            id: 'sub_kan',
            studentName: 'កាន សុវ៉ាន់រ៉ា',
            studentClass: '11A',
            unitId: '1A',
            itemType: 'google_doc',
            itemId: 'doc_1',
            itemTitle: 'Unit 1A Family Essay (Google Doc)',
            homeworkId: 'hw_11a_doc',
            totalScore: 15,
            maxScore: 20,
            googleDocUrl:
                'https://docs.google.com/document/d/1TestDocId1234567890/edit',
            submittedText: 'Initial draft text.',
          ),
        ];

        HomeworkAssignment? assignedCallbackHw;
        StudentSubmissionRecord? gradedCallbackSub;

        await tester.pumpWidget(
          MaterialApp(
            home: HomeworkScreen(
              homeworks: homeworks,
              submissions: submissions,
              isTeacherMode: true,
              initialClassFilter: '11A',
              onAssignHomework: (hw) async {
                assignedCallbackHw = hw;
              },
              onUpdateSubmission: (sub) async {
                gradedCallbackSub = sub;
              },
              googleDocTextFetcher: (url) async {
                return 'I love my family very much and at school my favourite subject is English because we learn new vocabulary and practice speaking with friends every single day in class happily.';
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Verify all 7 class chips are rendered
        for (final cls in kDefaultSevenClasses) {
          expect(find.byKey(Key('class_chip_$cls')), findsOneWidget);
        }

        // Verify Done vs. Not Done Student Tracker for Class 11A (1 Done, 59 Not Done = 60 students)
        expect(
          find.textContaining('✅ Done (Submitted/Graded) (1)'),
          findsWidgets,
        );
        expect(
          find.textContaining('⏳ Not Done (Missing) (59)'),
          findsWidgets,
        );
        expect(find.textContaining('កាន សុវ៉ាន់រ៉ា (11A)'), findsWidgets);
        expect(find.textContaining('ក្រេត រក្សា (11A)'), findsWidgets);

        // Open Grade Student Work dialog for កាន សុវ៉ាន់រ៉ា
        final gradeBtn =
            find.byKey(const Key('grade_submission_btn_hw_11a_doc_កាន សុវ៉ាន់រ៉ា'));
        expect(gradeBtn, findsOneWidget);
        await tester.ensureVisible(gradeBtn);
        await tester.pumpAndSettle();
        await tester.tap(gradeBtn);
        await tester.pumpAndSettle();

        // Click Fetch & Auto-Grade Google Doc
        await tester.tap(find.byKey(const Key('fetch_auto_grade_doc_btn')));
        await tester.pumpAndSettle();

        expect(find.textContaining('🤖 AI Suggested Score:'), findsOneWidget);

        // Teacher overrides score to 19 out of 20 and adds feedback
        await tester.enterText(
          find.byKey(const Key('teacher_final_score_input')),
          '19',
        );
        await tester.enterText(
          find.byKey(const Key('teacher_feedback_input')),
          'Great work on your Google Doc!',
        );
        await tester.tap(find.byKey(const Key('save_teacher_grade_btn')));
        await tester.pumpAndSettle();

        expect(gradedCallbackSub, isNotNull);
        expect(gradedCallbackSub!.totalScore, 19);
        expect(gradedCallbackSub!.maxScore, 20);
        expect(gradedCallbackSub!.gradedByTeacher, isTrue);
        expect(gradedCallbackSub!.teacherFeedback, 'Great work on your Google Doc!');

        // Create a new Voice Reading Homework with 50 pts Max Score
        await tester.tap(find.byKey(const Key('create_homework_fab_button')));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('hw_type_chip_voice_reading')));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('max_score_chip_50')));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('save_assign_homework_btn')));
        await tester.pumpAndSettle();

        expect(assignedCallbackHw, isNotNull);
        expect(assignedCallbackHw!.targetType, 'voice_reading');
        expect(assignedCallbackHw!.maxScore, 50.0);
      },
    );

    testWidgets(
      'Student Mode allows turning in Google Doc homework and recording Voice Reading passage',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final homeworks = <HomeworkAssignment>[
          HomeworkAssignment(
            id: 'hw_doc_student',
            unitId: '1A',
            title: 'Google Docs Writing Task',
            targetType: 'google_doc',
            targetId: 'doc_s1',
            instructions: 'Submit your Google Doc link and paragraph.',
            dueDate: 'Friday 5:00 PM',
            assignedClasses: const ['11A'],
            maxScore: 20.0,
            gradingRubricOrKey: 'family, school',
          ),
          HomeworkAssignment(
            id: 'hw_voice_student',
            unitId: '1B',
            title: 'Voice Reading Passage 1B',
            targetType: 'voice_reading',
            targetId: 'voice_s1',
            instructions: 'Read the passage aloud clearly.',
            dueDate: 'Saturday 5:00 PM',
            assignedClasses: const ['11A'],
            maxScore: 10.0,
            readingPassageText: 'Hello everyone, I study in Class 11A at Bakan High School.',
          ),
        ];

        final submittedRecords = <StudentSubmissionRecord>[];

        await tester.pumpWidget(
          MaterialApp(
            home: HomeworkScreen(
              homeworks: homeworks,
              submissions: const [],
              isTeacherMode: false,
              currentStudentName: 'ខុម វ៉ាឌី',
              currentStudentClass: '11A',
              onSubmitHomework: (sub) async {
                submittedRecords.add(sub);
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.textContaining('Student: ខុម វ៉ាឌី (Class 11A)'), findsOneWidget);

        // 1. Submit Google Doc Homework
        await tester.tap(
          find.byKey(const Key('student_open_google_doc_btn_hw_doc_student')),
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const Key('student_google_doc_url_input')),
          'https://docs.google.com/document/d/1StudentDocId999999999/edit',
        );
        await tester.enterText(
          find.byKey(const Key('student_google_doc_text_input')),
          'My family supports my studies at school every day and we enjoy learning English together.',
        );
        await tester.tap(find.byKey(const Key('student_preview_autocheck_btn')));
        await tester.pumpAndSettle();
        expect(find.textContaining('Auto-Check Preview:'), findsOneWidget);

        await tester.tap(find.byKey(const Key('turn_in_google_doc_btn')));
        await tester.pumpAndSettle();

        expect(submittedRecords.length, 1);
        expect(submittedRecords.first.studentName, 'ខុម វ៉ាឌី');
        expect(submittedRecords.first.maxScore, 20);
        expect(
          submittedRecords.first.googleDocUrl,
          'https://docs.google.com/document/d/1StudentDocId999999999/edit',
        );

        // 2. Submit Voice Recording Homework
        await tester.tap(
          find.byKey(const Key('student_open_voice_reading_btn_hw_voice_student')),
        );
        await tester.pumpAndSettle();

        expect(
          find.textContaining('Hello everyone, I study in Class 11A at Bakan High School.'),
          findsWidgets,
        );

        // Start & stop recording
        await tester.tap(find.byKey(const Key('record_voice_while_reading_btn')));
        await tester.pump(const Duration(seconds: 2));
        await tester.tap(find.byKey(const Key('record_voice_while_reading_btn')));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('send_voice_recording_btn')));
        await tester.pumpAndSettle();

        expect(submittedRecords.length, 2);
        expect(submittedRecords.last.itemType, 'voice_reading');
        expect(submittedRecords.last.voiceDurationSeconds, greaterThan(0));
        expect(submittedRecords.last.voiceRecordingPath, contains('voice_recordings/'));
      },
    );

    testWidgets(
      'Teacher Mode filters homeworks by Academic Year and edits existing homework & submission student attribution',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 1400);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final updatedHomeworks = <HomeworkAssignment>[];
        final updatedSubmissions = <StudentSubmissionRecord>[];

        final hw2026 = HomeworkAssignment(
          id: 'hw_yr_2026',
          unitId: '1A',
          title: 'Year 2026 Task',
          targetType: 'task',
          targetId: 't_yr_2026',
          instructions: 'Complete unit 1A.',
          dueDate: '2026-10-01',
          academicYear: '2026-2027',
          maxScore: 20,
        );
        final hw2027 = HomeworkAssignment(
          id: 'hw_yr_2027',
          unitId: '2A',
          title: 'Year 2027 Task',
          targetType: 'task',
          targetId: 't_yr_2027',
          instructions: 'Complete unit 2A.',
          dueDate: '2027-10-01',
          academicYear: '2027-2028',
          maxScore: 50,
        );
        final sub2026 = StudentSubmissionRecord(
          id: 'sub_yr_1',
          homeworkId: hw2026.id,
          studentName: 'កាន សុវ៉ាន់រ៉ា',
          studentClass: '11A',
          unitId: '1A',
          itemType: 'task',
          itemId: hw2026.targetId,
          itemTitle: hw2026.title,
          totalScore: 15,
          maxScore: 20,
        );

        await tester.pumpWidget(
          MaterialApp(
            home: HomeworkScreen(
              isTeacherMode: true,
              homeworks: [hw2026, hw2027],
              submissions: [sub2026],
              onUpdateHomework: (hw) async => updatedHomeworks.add(hw),
              onUpdateSubmission: (sub) async => updatedSubmissions.add(sub),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Year 2026 Task'), findsOneWidget);
        expect(find.text('Year 2027 Task'), findsOneWidget);

        // Filter by 2027-2028
        await tester.tap(
          find.byKey(const Key('hw_academic_year_chip_2027-2028')),
        );
        await tester.pumpAndSettle();
        expect(find.text('Year 2027 Task'), findsOneWidget);
        expect(find.text('Year 2026 Task'), findsNothing);

        // Return to All Years and edit Year 2026 Task -> Year 2028-2029
        await tester.tap(find.byKey(const Key('hw_academic_year_chip_ALL')));
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Edit Homework Settings').first);
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const Key('hw_title_input')),
          'Edited Homework 2028',
        );
        await tester.ensureVisible(
          find.byKey(const Key('dialog_hw_year_chip_2028-2029')),
        );
        await tester.tap(
          find.byKey(const Key('dialog_hw_year_chip_2028-2029')),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Save Changes'));
        await tester.pumpAndSettle();

        expect(updatedHomeworks.length, 1);
        expect(updatedHomeworks.first.title, 'Edited Homework 2028');
        expect(updatedHomeworks.first.academicYear, '2028-2029');

        // Tracker auto-expands on save; edit submission's student name, class, and score in Grade Student Work
        await tester.ensureVisible(
          find.byKey(Key('grade_submission_btn_${hw2026.id}_កាន សុវ៉ាន់រ៉ា')),
        );
        await tester.tap(
          find.byKey(Key('grade_submission_btn_${hw2026.id}_កាន សុវ៉ាន់រ៉ា')),
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const Key('grade_student_name_input')),
          'កាន សុវ៉ាន់រ៉ា (កែប្រែ)',
        );
        await tester.enterText(
          find.byKey(const Key('grade_student_class_input')),
          '11D',
        );
        await tester.enterText(
          find.byKey(const Key('teacher_final_score_input')),
          '19',
        );
        await tester.tap(find.text('Save Grade'));
        await tester.pumpAndSettle();

        expect(updatedSubmissions.length, 1);
        expect(
          updatedSubmissions.first.studentName,
          'កាន សុវ៉ាន់រ៉ា (កែប្រែ)',
        );
        expect(updatedSubmissions.first.studentClass, '11D');
        expect(updatedSubmissions.first.totalScore, 19);
      },
    );
  });
}
