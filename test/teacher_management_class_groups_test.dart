import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/models/vocab_models.dart';
import 'package:vocab_teacher_app/screens/teacher_management_screen.dart';

void main() {
  group('TeacherManagementScreen class cohort grouping', () {
    testWidgets(
      'filters between All Students and class cohorts, toggles Group by Class, and moves student between cohorts',
      (tester) async {
        tester.view.physicalSize = const Size(1400, 950);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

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
          LeaderboardEntry(
            studentName: 'Vanna',
            studentClass: '',
            totalPoints: 40,
            totalStars: 2,
            lessonsCompleted: 1,
          ),
        ];

        final updatedClassCalls = <MapEntry<String, String>>[];

        await tester.pumpWidget(
          MaterialApp(
            home: TeacherManagementScreen(
              unitTests: const [],
              categories: const [],
              homeworks: const [],
              submissions: const [],
              leaderboard: leaderboard,
              classRoster: const ['Dara', 'Sokha', 'Vanna'],
              onAssignHomework: (_) async {},
              onDeleteHomework: (_) async {},
              onUpdateRoster: (_) async {},
              onUpdateStudentClass: (studentName, className) async {
                updatedClassCalls.add(MapEntry(studentName, className));
              },
              onMarkAllSubmissionsSeen: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        // 1. All Students shows Dara, Sokha, Vanna
        expect(find.text('Dara'), findsOneWidget);
        expect(find.text('Sokha'), findsOneWidget);
        expect(find.text('Vanna'), findsOneWidget);
        expect(find.text('All Students (3)'), findsOneWidget);
        expect(find.text('Cambodia 11A (2026) (1)'), findsOneWidget);
        expect(find.text('11A (2027) (1)'), findsOneWidget);
        expect(find.text('Unassigned (No Class) (1)'), findsOneWidget);

        // 2. Filter to Cambodia 11A (2026)
        await tester.tap(find.text('Cambodia 11A (2026) (1)'));
        await tester.pumpAndSettle();
        expect(find.text('Dara'), findsOneWidget);
        expect(find.text('Sokha'), findsNothing);
        expect(find.text('Vanna'), findsNothing);

        // 3. Filter to 11A (2027)
        await tester.tap(find.text('11A (2027) (1)'));
        await tester.pumpAndSettle();
        expect(find.text('Sokha'), findsOneWidget);
        expect(find.text('Dara'), findsNothing);

        // 4. Filter back to All Students and toggle Group by Class
        await tester.tap(find.text('All Students (3)'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Group by Class'));
        await tester.pumpAndSettle();
        expect(find.text('11A (2027) (1)'), findsNWidgets(2));
        expect(find.text('Cambodia 11A (2026) (1)'), findsNWidgets(2));

        // 5. Move Dara from Cambodia 11A (2026) to 11A (2027)
        await tester.tap(find.text('Group by Class'));
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Move / Assign Class').first);
        await tester.pumpAndSettle();

        expect(find.text('Assign / Move Class: Dara'), findsOneWidget);
        await tester.enterText(
          find.widgetWithText(TextField, 'Class / Group'),
          '11A',
        );
        await tester.enterText(
          find.widgetWithText(TextField, 'Year'),
          '2027',
        );
        await tester.pumpAndSettle();

        expect(find.text('Result Cohort: 11A (2027)'), findsOneWidget);

        await tester.tap(find.text('Save Class'));
        await tester.pumpAndSettle();

        expect(updatedClassCalls.length, 1);
        expect(updatedClassCalls.first.key, 'Dara');
        expect(updatedClassCalls.first.value, '11A (2027)');
        expect(find.text('11A (2027) (2)'), findsOneWidget);

        // Verify Dara now appears under 11A (2027) filter
        await tester.tap(find.text('11A (2027) (2)'));
        await tester.pumpAndSettle();
        expect(find.text('Dara'), findsOneWidget);
        expect(find.text('Sokha'), findsOneWidget);
      },
    );

    testWidgets(
      'Add Student dialog supports Class / Group and Year cohort assignment',
      (tester) async {
        tester.view.physicalSize = const Size(1400, 950);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final rosterUpdates = <List<String>>[];
        final classUpdates = <MapEntry<String, String>>[];

        await tester.pumpWidget(
          MaterialApp(
            home: TeacherManagementScreen(
              unitTests: const [],
              categories: const [],
              homeworks: const [],
              submissions: const [],
              leaderboard: const [],
              classRoster: const [],
              onAssignHomework: (_) async {},
              onDeleteHomework: (_) async {},
              onUpdateRoster: (r) async => rosterUpdates.add(r),
              onUpdateStudentClass: (s, c) async =>
                  classUpdates.add(MapEntry(s, c)),
              onMarkAllSubmissionsSeen: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Add Student'));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.widgetWithText(TextField, 'Student Full Name'),
          'Nary Keo',
        );
        await tester.enterText(
          find.widgetWithText(TextField, 'Class / Group (Optional)'),
          'Cambodia 11A',
        );
        await tester.enterText(
          find.widgetWithText(TextField, 'Year'),
          '2026',
        );
        await tester.pumpAndSettle();

        expect(find.text('Cohort Label: Cambodia 11A (2026)'), findsOneWidget);

        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text('Add Student'),
          ),
        );
        await tester.pumpAndSettle();

        expect(rosterUpdates.last, ['Nary Keo']);
        expect(classUpdates.last.key, 'Nary Keo');
        expect(classUpdates.last.value, 'Cambodia 11A (2026)');
        expect(find.text('Cambodia 11A (2026) (1)'), findsOneWidget);
      },
    );

    testWidgets(
      'displays all 7 default classes (11A-11G) and allows editing student name and info',
      (tester) async {
        tester.view.physicalSize = const Size(1400, 950);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final rosterUpdates = <List<String>>[];
        final classUpdates = <MapEntry<String, String>>[];
        Map<String, String?>? lastEditedInfo;

        await tester.pumpWidget(
          MaterialApp(
            home: TeacherManagementScreen(
              unitTests: const [],
              categories: const [],
              homeworks: const [],
              submissions: [
                StudentSubmissionRecord(
                  id: 'sub_1',
                  studentName: 'កាន សុវ៉ាន់រ៉ា',
                  unitId: '1A',
                  itemType: 'test',
                  itemId: 'test_1a_1',
                  itemTitle: 'Unit 1A Test 1',
                  totalScore: 18,
                  maxScore: 20,
                ),
              ],
              leaderboard: [
                LeaderboardEntry(
                  studentName: 'កាន សុវ៉ាន់រ៉ា',
                  studentClass: '11A',
                  dateOfBirth: '2009-01-15',
                  totalPoints: 18,
                  totalStars: 4,
                  lessonsCompleted: 1,
                ),
              ],
              classRoster: const ['កាន សុវ៉ាន់រ៉ា'],
              onAssignHomework: (_) async {},
              onDeleteHomework: (_) async {},
              onUpdateRoster: (r) async => rosterUpdates.add(r),
              onUpdateStudentClass: (s, c) async =>
                  classUpdates.add(MapEntry(s, c)),
              onEditStudentInfo: (
                oldName, {
                required newName,
                required newClass,
                newDob,
                studentId,
                gender,
                academicYear,
              }) async {
                lastEditedInfo = {
                  'oldName': oldName,
                  'newName': newName,
                  'newClass': newClass,
                  'newDob': newDob,
                  'studentId': studentId,
                  'gender': gender,
                  'academicYear': academicYear,
                };
              },
              onMarkAllSubmissionsSeen: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        // All 7 classes (11A-11G) are visible in the Class Cohort filter bar
        expect(find.text('11A (1)'), findsOneWidget);
        for (final cls in ['11B', '11C', '11D', '11E', '11F', '11G']) {
          expect(find.text('$cls (0)'), findsOneWidget);
        }

        // Open Edit Student Information dialog
        await tester.tap(find.byTooltip('Edit Student Name & Info').first);
        await tester.pumpAndSettle();

        expect(find.text('Edit Student Information'), findsOneWidget);

        await tester.enterText(
          find.widgetWithText(TextField, 'Student Name (Khmer / English)'),
          'កាន សុវ៉ាន់រ៉ា (Updated)',
        );
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text('11B'),
          ),
        );
        await tester.enterText(
          find.widgetWithText(TextField, 'Student ID'),
          '112026-B',
        );
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text('ប (Male)'),
          ),
        );
        await tester.enterText(
          find.widgetWithText(TextField, 'Date of Birth'),
          '2009-05-20',
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Save Student Info'));
        await tester.pumpAndSettle();

        expect(find.text('កាន សុវ៉ាន់រ៉ា (Updated)'), findsOneWidget);
        expect(find.text('11B (1)'), findsOneWidget);
        expect(rosterUpdates.last, ['កាន សុវ៉ាន់រ៉ា (Updated)']);
        expect(classUpdates.last.key, 'កាន សុវ៉ាន់រ៉ា (Updated)');
        expect(classUpdates.last.value, '11B');
        expect(lastEditedInfo, isNotNull);
        expect(lastEditedInfo!['oldName'], 'កាន សុវ៉ាន់រ៉ា');
        expect(lastEditedInfo!['newName'], 'កាន សុវ៉ាន់រ៉ា (Updated)');
        expect(lastEditedInfo!['newClass'], '11B');
        expect(lastEditedInfo!['studentId'], '112026-B');
        expect(lastEditedInfo!['gender'], 'ប');
        expect(lastEditedInfo!['newDob'], '2009-05-20');
      },
    );

    testWidgets(
      'filters by Academic Year across students/homeworks and allows editing student year and homework',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 960);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        Map<String, dynamic>? lastEditedInfo;
        final updatedHomeworks = <HomeworkAssignment>[];

        await tester.pumpWidget(
          MaterialApp(
            home: TeacherManagementScreen(
              unitTests: const [],
              categories: const [],
              homeworks: [
                HomeworkAssignment(
                  id: 'hw_2026',
                  unitId: '1A',
                  title: 'Unit 1A Homework',
                  targetType: 'task',
                  targetId: 't_1a',
                  dueDate: 'Tomorrow',
                  academicYear: '2026-2027',
                ),
                HomeworkAssignment(
                  id: 'hw_2027',
                  unitId: '2A',
                  title: 'Unit 2A Homework',
                  targetType: 'task',
                  targetId: 't_2a',
                  dueDate: 'Friday',
                  academicYear: '2027-2028',
                ),
              ],
              submissions: const [],
              leaderboard: [
                LeaderboardEntry(
                  studentName: 'Sokha',
                  studentClass: '11A',
                  academicYear: '2026-2027',
                  totalPoints: 25,
                  totalStars: 5,
                  lessonsCompleted: 2,
                ),
                LeaderboardEntry(
                  studentName: 'Dara',
                  studentClass: '11B',
                  academicYear: '2027-2028',
                  totalPoints: 10,
                  totalStars: 2,
                  lessonsCompleted: 1,
                ),
              ],
              classRoster: const ['Sokha', 'Dara'],
              onAssignHomework: (_) async {},
              onUpdateHomework: (hw) async => updatedHomeworks.add(hw),
              onDeleteHomework: (_) async {},
              onUpdateRoster: (_) async {},
              onEditStudentInfo: (
                oldName, {
                required newName,
                required newClass,
                newDob,
                studentId,
                gender,
                academicYear,
              }) async {
                lastEditedInfo = {
                  'oldName': oldName,
                  'newName': newName,
                  'newClass': newClass,
                  'academicYear': academicYear,
                };
              },
              onMarkAllSubmissionsSeen: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('All Years (2)'), findsOneWidget);
        expect(find.text('2026-2027 (1)'), findsOneWidget);
        expect(find.text('2027-2028 (1)'), findsOneWidget);
        expect(find.text('2028-2029 (0)'), findsOneWidget);

        // Switch to 2027-2028
        await tester.tap(find.byKey(const Key('tm_academic_year_chip_2027-2028')));
        await tester.pumpAndSettle();
        expect(find.text('Dara'), findsWidgets);
        expect(find.text('Sokha'), findsNothing);
        expect(
          find.text('1 Students • 1 Homeworks • 0 Submissions'),
          findsOneWidget,
        );

        // Return to All Years and edit Sokha's Academic Year to 2027-2028
        await tester.tap(find.byKey(const Key('tm_academic_year_chip_ALL')));
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Edit Student Name & Info').first);
        await tester.pumpAndSettle();
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text('2027-2028'),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Save Student Info'));
        await tester.pumpAndSettle();

        expect(lastEditedInfo?['academicYear'], '2027-2028');
        expect(find.text('2027-2028 (2)'), findsOneWidget);
        expect(find.text('2026-2027 (0)'), findsOneWidget);

        // Tab 4: Edit an active homework's title & academic year
        await tester.tap(find.textContaining('4. Analytics'));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byTooltip('Edit Homework').first);
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Edit Homework').first);
        await tester.pumpAndSettle();
        await tester.enterText(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.widgetWithText(TextField, 'Homework Title'),
          ),
          'Updated 2028 Homework',
        );
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text('2028-2029'),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Save Changes'));
        await tester.pumpAndSettle();

        expect(updatedHomeworks.length, 1);
        expect(updatedHomeworks.first.title, 'Updated 2028 Homework');
        expect(updatedHomeworks.first.academicYear, '2028-2029');
      },
    );

    testWidgets(
      'batch imports CSV and Khmer PDF rows into target Class and Academic Year',
      (tester) async {
        final importedEntries = <LeaderboardEntry>[];
        List<String> latestRoster = const [];

        await tester.pumpWidget(
          MaterialApp(
            home: TeacherManagementScreen(
              unitTests: const [],
              categories: const [],
              homeworks: const [],
              submissions: const [],
              leaderboard: const [],
              classRoster: const [],
              onAssignHomework: (_) async {},
              onDeleteHomework: (_) async {},
              onUpdateRoster: (_) async {},
              onBatchImportStudents: (entries, roster) async {
                importedEntries
                  ..clear()
                  ..addAll(entries);
                latestRoster = roster;
              },
              onMarkAllSubmissionsSeen: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Batch Import (CSV / PDF)'));
        await tester.pumpAndSettle();

        expect(
          find.text('Batch Import Roster (CSV / PDF Text / File)'),
          findsOneWidget,
        );

        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text('11C'),
          ),
        );
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text('2027-2028'),
          ),
        );
        await tester.enterText(
          find.widgetWithText(
            TextField,
            'Paste CSV / PDF Rows / Names (1 per line)',
          ),
          '113001,លី តារា,ស,11C,2027-2028\n2 113002 សុខ ចាន់ ប វ.បាកាន',
        );
        await tester.pumpAndSettle();

        expect(find.text('Preview: 2 student(s) detected'), findsOneWidget);

        await tester.tap(find.text('Import (2)'));
        await tester.pumpAndSettle();

        expect(importedEntries.length, 2);
        expect(importedEntries[0].studentId, '113001');
        expect(importedEntries[0].studentName, 'លី តារា');
        expect(importedEntries[0].gender, 'ស');
        expect(importedEntries[0].studentClass, '11C');
        expect(importedEntries[0].academicYear, '2027-2028');
        expect(importedEntries[1].studentId, '113002');
        expect(importedEntries[1].studentName, 'សុខ ចាន់');
        expect(importedEntries[1].gender, 'ប');
        expect(importedEntries[1].studentClass, '11C');
        expect(importedEntries[1].academicYear, '2027-2028');
        expect(latestRoster, containsAll(['លី តារា', 'សុខ ចាន់']));
        expect(find.text('2027-2028 (2)'), findsOneWidget);
      },
    );

    testWidgets(
      '4. Analytics tab replaces Homework & Notices, renders Pie Chart & Bar Graph, tracks Homework/Games/Tests/Exercises across 11A-11G and individual students',
      (tester) async {
        tester.view.physicalSize = const Size(1400, 950);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final homeworks = [
          HomeworkAssignment(
            id: 'hw_u1',
            unitId: '1A',
            title: 'Unit 1A Reading Homework',
            targetType: 'task',
            targetId: 't_u1',
            dueDate: 'Friday',
            academicYear: '2026-2027',
          ),
          HomeworkAssignment(
            id: 'hw_2027',
            unitId: '2A',
            title: 'Unit 2A Future Homework',
            targetType: 'task',
            targetId: 't_u2',
            dueDate: 'Next Week',
            academicYear: '2027-2028',
          ),
        ];

        final unitTests = [
          UnitTestModel(
            id: 'test_unit_1_1',
            unitId: '1',
            title: 'Unit 1 — Test 1',
            description: 'Covers Unit 1A & 1B.',
            grammarQuestions: const [],
            vocabularyQuestions: const [],
            pronunciationWords: const [],
          ),
          UnitTestModel(
            id: 'test_unit_1_2',
            unitId: '1',
            title: 'Unit 1 — Test 2',
            description: 'Extension test for Unit 1.',
            grammarQuestions: const [],
            vocabularyQuestions: const [],
            pronunciationWords: const [],
          ),
        ];

        final categories = [
          VocabCategory(
            id: 'cat_1a_vocab',
            name: 'Unit 1A Vocabulary',
            bookName: 'Unit 1A',
            words: const [],
          ),
        ];

        final leaderboard = [
          LeaderboardEntry(
            studentName: 'កាន សុវ៉ាន់រ៉ា',
            studentId: '112026',
            studentClass: '11A',
            academicYear: '2026-2027',
            totalPoints: 90,
            totalStars: 5,
            lessonsCompleted: 4,
          ),
          LeaderboardEntry(
            studentName: 'ក្រេត រក្សា',
            studentId: '112027',
            studentClass: '11A',
            academicYear: '2026-2027',
            totalPoints: 20,
            totalStars: 1,
            lessonsCompleted: 1,
          ),
          LeaderboardEntry(
            studentName: 'សុខ ចាន់',
            studentId: '112101',
            studentClass: '11B',
            academicYear: '2026-2027',
            totalPoints: 85,
            totalStars: 4,
            lessonsCompleted: 3,
          ),
          LeaderboardEntry(
            studentName: 'លី តារា',
            studentId: '112201',
            studentClass: '11C',
            academicYear: '2026-2027',
            totalPoints: 0,
            totalStars: 0,
            lessonsCompleted: 0,
          ),
          LeaderboardEntry(
            studentName: 'វណ្ណា ២០២៧',
            studentId: '113001',
            studentClass: '11A',
            academicYear: '2027-2028',
            totalPoints: 50,
            totalStars: 3,
            lessonsCompleted: 1,
          ),
        ];

        final submissions = [
          // 11A student 1 finished hw_u1, test_unit_1_1, test_unit_1_2, cat_1a_vocab, and game_1a_1
          StudentSubmissionRecord(
            id: 's1',
            studentName: 'កាន សុវ៉ាន់រ៉ា',
            studentClass: '11A',
            unitId: '1A',
            itemType: 'homework',
            itemId: 't_u1',
            homeworkId: 'hw_u1',
            itemTitle: 'Unit 1A Reading Homework',
            totalScore: 90,
            maxScore: 100,
          ),
          StudentSubmissionRecord(
            id: 's2',
            studentName: 'កាន សុវ៉ាន់រ៉ា',
            studentClass: '11A',
            unitId: '1',
            itemType: 'test',
            itemId: 'test_unit_1_1',
            itemTitle: 'Unit 1 — Test 1',
            totalScore: 45,
            maxScore: 50,
          ),
          StudentSubmissionRecord(
            id: 's3',
            studentName: 'កាន សុវ៉ាន់រ៉ា',
            studentClass: '11A',
            unitId: '1',
            itemType: 'test',
            itemId: 'test_unit_1_2',
            itemTitle: 'Unit 1 — Test 2',
            totalScore: 40,
            maxScore: 50,
          ),
          StudentSubmissionRecord(
            id: 's4',
            studentName: 'កាន សុវ៉ាន់រ៉ា',
            studentClass: '11A',
            unitId: '1A',
            itemType: 'exercise',
            itemId: 'cat_1a_vocab',
            itemTitle: 'Unit 1A Vocabulary',
            totalScore: 10,
            maxScore: 10,
          ),
          StudentSubmissionRecord(
            id: 's5',
            studentName: 'កាន សុវ៉ាន់រ៉ា',
            studentClass: '11A',
            unitId: '1A',
            itemType: 'game',
            itemId: 'game_1a_1',
            itemTitle: 'Game 1A-1',
            totalScore: 10,
            maxScore: 10,
          ),
          // 11B student finished hw_u1
          StudentSubmissionRecord(
            id: 's6',
            studentName: 'សុខ ចាន់',
            studentClass: '11B',
            unitId: '1A',
            itemType: 'homework',
            itemId: 't_u1',
            homeworkId: 'hw_u1',
            itemTitle: 'Unit 1A Reading Homework',
            totalScore: 80,
            maxScore: 100,
          ),
        ];

        await tester.pumpWidget(
          MaterialApp(
            home: TeacherManagementScreen(
              unitTests: unitTests,
              categories: categories,
              homeworks: homeworks,
              submissions: submissions,
              leaderboard: leaderboard,
              classRoster: const [
                'កាន សុវ៉ាន់រ៉ា',
                'ក្រេត រក្សា',
                'សុខ ចាន់',
                'លី តារា',
                'វណ្ណា ២០២៧',
              ],
              initialAcademicYear: '2026-2027',
              onAssignHomework: (_) async {},
              onDeleteHomework: (_) async {},
              onUpdateRoster: (_) async {},
              onMarkAllSubmissionsSeen: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Tab 4 label replaced
        expect(find.text('4. Analytics'), findsOneWidget);
        expect(find.textContaining('4. Homework & Notices'), findsNothing);

        await tester.tap(find.text('4. Analytics'));
        await tester.pumpAndSettle();

        expect(
          find.text(
            'Class & Student Completion Analysis — Homework, Games, Tests & Exercises',
          ),
          findsOneWidget,
        );

        // Both Pie Chart and Bar Graph render by default
        expect(find.byKey(const Key('tm_eval_pie_chart')), findsOneWidget);
        expect(find.byKey(const Key('tm_eval_bar_chart')), findsOneWidget);

        // Toggle chart view: Pie Chart solo -> Graph solo -> Both
        await tester.tap(find.byKey(const Key('tm_eval_chart_mode_PIE')));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('tm_eval_pie_chart')), findsOneWidget);
        expect(find.byKey(const Key('tm_eval_bar_chart')), findsNothing);

        await tester.tap(find.byKey(const Key('tm_eval_chart_mode_BAR')));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('tm_eval_pie_chart')), findsNothing);
        expect(find.byKey(const Key('tm_eval_bar_chart')), findsOneWidget);

        await tester.tap(find.byKey(const Key('tm_eval_chart_mode_BOTH')));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('tm_eval_pie_chart')), findsOneWidget);
        expect(find.byKey(const Key('tm_eval_bar_chart')), findsOneWidget);

        // Class homework percentages across 11A-11G for 2026-2027
        // 11A has 2 students (1 done -> 50%), 11B has 1 (1 done -> 100%), 11C has 1 (0 done -> 0%)
        expect(
          find.descendant(
            of: find.byKey(const Key('tm_eval_class_hw_pct_11A')),
            matching: find.text('Homework: 50%'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const Key('tm_eval_class_hw_pct_11B')),
            matching: find.text('Homework: 100%'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const Key('tm_eval_class_hw_pct_11C')),
            matching: find.text('Homework: 0%'),
          ),
          findsOneWidget,
        );
        for (final cls in ['11D', '11E', '11F', '11G']) {
          expect(
            find.byKey(Key('tm_eval_class_card_$cls')),
            findsOneWidget,
          );
        }

        // Switch category to Homework -> bar badges show 50% for 11A, 100% for 11B
        await tester.tap(find.byKey(const Key('tm_eval_cat_HOMEWORK')));
        await tester.pumpAndSettle();
        expect(find.text('11A: 50% (2)'), findsOneWidget);
        expect(find.text('11B: 100% (1)'), findsOneWidget);

        // Switch category to Tests -> 11A has 2 students x 2 tests = 4, 2 done -> 50%
        await tester.tap(find.byKey(const Key('tm_eval_cat_TESTS')));
        await tester.pumpAndSettle();
        expect(find.text('11A: 50% (2)'), findsOneWidget);
        expect(find.text('11B: 0% (1)'), findsOneWidget);

        // Switch category back to Homework and expand Missing Students for 11A
        await tester.tap(find.byKey(const Key('tm_eval_cat_HOMEWORK')));
        await tester.pumpAndSettle();

        final missingBtn =
            find.byKey(const Key('tm_eval_missing_btn_11A_hw_u1'));
        await tester.ensureVisible(missingBtn);
        await tester.tap(missingBtn);
        await tester.pumpAndSettle();
        expect(find.text('Missing in 11A (1):'), findsOneWidget);
        expect(find.text('ក្រេត រក្សា (112027)'), findsWidgets);

        // Filter to Class 11A only -> 11B card hides, 11A remains
        final class11AChip = find.byKey(const Key('tm_eval_class_11A'));
        await tester.ensureVisible(class11AChip);
        await tester.pumpAndSettle();
        await tester.tap(class11AChip);
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('tm_eval_class_card_11A')), findsOneWidget);
        expect(find.byKey(const Key('tm_eval_class_card_11B')), findsNothing);

        // Individual student evaluation search & badges
        final searchField = find.byKey(const Key('tm_eval_student_search'));
        await tester.ensureVisible(searchField);
        await tester.enterText(searchField, 'កាន សុវ៉ាន់រ៉ា');
        await tester.pumpAndSettle();
        final studentRow =
            find.byKey(const Key('tm_eval_student_row_កាន សុវ៉ាន់រ៉ា'));
        expect(studentRow, findsOneWidget);
        expect(
          find.descendant(
            of: studentRow,
            matching: find.text('Homework: 100% (1/1)'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: studentRow,
            matching: find.text('Tests: 100% (2/2)'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: studentRow,
            matching: find.text('Exercises: 100% (1/1)'),
          ),
          findsOneWidget,
        );

        // Academic Year switch to 2027-2028 updates student & homework counts
        await tester.tap(find.byKey(const Key('tm_academic_year_chip_2027-2028')));
        await tester.pumpAndSettle();
        final allClassesChip = find.byKey(const Key('tm_eval_class_ALL'));
        await tester.ensureVisible(allClassesChip);
        await tester.pumpAndSettle();
        await tester.tap(allClassesChip);
        await tester.pumpAndSettle();
        await tester.ensureVisible(searchField);
        await tester.enterText(searchField, '');
        await tester.pumpAndSettle();
        expect(
          find.byKey(const Key('tm_eval_student_row_វណ្ណា ២០២៧')),
          findsOneWidget,
        );
        expect(
          find.byKey(const Key('tm_eval_student_row_កាន សុវ៉ាន់រ៉ា')),
          findsNothing,
        );
      },
    );

    testWidgets(
      '4. Analytics tab renders without overflow on narrow 320px mobile viewport',
      (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          MaterialApp(
            home: TeacherManagementScreen(
              unitTests: const [],
              categories: const [],
              homeworks: [
                HomeworkAssignment(
                  id: 'hw_mobile',
                  unitId: '1A',
                  title: 'Unit 1A Very Long Homework Title For Narrow Screen',
                  targetType: 'task',
                  targetId: 't_m',
                  dueDate: 'Tomorrow 8:00 AM',
                  academicYear: '2026-2027',
                ),
              ],
              submissions: const [],
              leaderboard: [
                LeaderboardEntry(
                  studentName: 'កាន សុវ៉ាន់រ៉ា',
                  studentId: '112026',
                  studentClass: '11A',
                  academicYear: '2026-2027',
                  totalPoints: 50,
                  totalStars: 3,
                  lessonsCompleted: 1,
                ),
              ],
              classRoster: const ['កាន សុវ៉ាន់រ៉ា'],
              initialTabIndex: 3,
              onAssignHomework: (_) async {},
              onDeleteHomework: (_) async {},
              onUpdateRoster: (_) async {},
              onMarkAllSubmissionsSeen: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('tm_eval_pie_chart')), findsOneWidget);
        expect(find.byKey(const Key('tm_eval_bar_chart')), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
