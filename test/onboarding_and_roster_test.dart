import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/data/class_11a_roster_seed.dart';
import 'package:vocab_teacher_app/main.dart' show FirstTimeStudentOnboardingGate;
import 'package:vocab_teacher_app/models/vocab_models.dart';

void main() {
  group('LeaderboardEntry school field & 377-student Bakan Grade 11 seed', () {
    test('LeaderboardEntry round-trips school via JSON and copyWith with backward-compatible default', () {
      final legacy = LeaderboardEntry.fromJson({
        'studentName': 'Dara',
        'studentClass': '11A',
      });
      expect(legacy.school, '');

      final entry = LeaderboardEntry(
        studentName: 'កាន សុវ៉ាន់រ៉ា',
        studentClass: '11A',
        academicYear: '2026-2027',
        studentId: '112026',
        gender: 'ប',
        school: 'វិទ្យាល័យបាកាន',
        dateOfBirth: '15/08/2009',
      );
      final restored = LeaderboardEntry.fromJson(entry.toJson());
      expect(restored.school, 'វិទ្យាល័យបាកាន');
      expect(restored.studentId, '112026');
      expect(restored.gender, 'ប');
      expect(restored.academicYear, '2026-2027');

      final copied = restored.copyWith(school: 'Other High School', studentClass: '11Z');
      expect(copied.school, 'Other High School');
      expect(copied.studentClass, '11Z');
      expect(copied.studentName, 'កាន សុវ៉ាន់រ៉ា');
    });

    test('kAllBakanGrade11Students contains all 377 students across 11A-11G', () {
      expect(kAllBakanGrade11Students.length, 377);
      expect(studentsForBakanClass('11A').length, 60);
      expect(studentsForBakanClass('11B').length, 55);
      expect(studentsForBakanClass('11C').length, 53);
      expect(studentsForBakanClass('11D').length, 52);
      expect(studentsForBakanClass('11E').length, 53);
      expect(studentsForBakanClass('11F').length, 52);
      expect(studentsForBakanClass('11G').length, 52);
      expect(kAllBakanRosterNames.length, 377);

      for (final s in kAllBakanGrade11Students) {
        expect(s.name.trim(), isNotEmpty);
        expect(s.studentId.trim(), isNotEmpty);
        expect(['ប', 'ស'], contains(s.gender));
        expect(kDefaultSevenClasses, contains(s.className));
        expect(s.school, 'វិទ្យាល័យបាកាន');
      }
    });
  });

  group('FirstTimeStudentOnboardingGate Widget Tests', () {
    testWidgets(
      'Bakan High School flow: choose Bakan -> pick class 11B -> search & tap student -> validate & submit DOB',
      (tester) async {
        tester.view.physicalSize = const Size(1000, 950);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        Map<String, String>? completedPayload;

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
              }) async {
                completedPayload = {
                  'studentName': studentName,
                  'studentClass': studentClass,
                  'school': school,
                  'studentId': studentId,
                  'gender': gender,
                  'dateOfBirth': dateOfBirth,
                };
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Submitting before choosing school shows error
        final submitBtn = find.byKey(const Key('onboarding_submit_btn'));
        await tester.ensureVisible(submitBtn);
        await tester.tap(submitBtn);
        await tester.pumpAndSettle();
        expect(find.text('Please choose your school first'), findsOneWidget);
        expect(completedPayload, isNull);

        // Choose Bakan High School
        final bakanBtn = find.byKey(const Key('onboarding_school_bakan'));
        await tester.ensureVisible(bakanBtn);
        await tester.tap(bakanBtn);
        await tester.pumpAndSettle();

        // All 7 classes 11A-11G appear
        for (final cls in kDefaultSevenClasses) {
          expect(find.byKey(Key('onboarding_class_$cls')), findsOneWidget);
        }

        // Select Class 11B
        final class11BChip = find.byKey(const Key('onboarding_class_11B'));
        await tester.ensureVisible(class11BChip);
        await tester.tap(class11BChip);
        await tester.pumpAndSettle();

        // Student picker list appears immediately with 11B students
        expect(find.byKey(const Key('onboarding_student_picker_list')), findsOneWidget);
        final first11B = studentsForBakanClass('11B').first;
        final target11B = studentsForBakanClass('11B')[5];

        // Search by student ID for target11B
        await tester.enterText(
          find.byKey(const Key('onboarding_student_search')),
          target11B.studentId,
        );
        await tester.pumpAndSettle();
        expect(find.text(target11B.name), findsOneWidget);
        expect(find.text(first11B.name), findsNothing);

        // Tap the student item
        final itemFinder = find.byKey(
          Key('onboarding_student_item_11B_${target11B.order}_${target11B.studentId}'),
        );
        await tester.tap(itemFinder);
        await tester.pumpAndSettle();

        // Confirmation banner appears
        expect(find.byKey(const Key('onboarding_selected_student_banner')), findsOneWidget);

        // Submitting without DOB shows DOB validation error
        await tester.ensureVisible(submitBtn);
        await tester.tap(submitBtn);
        await tester.pumpAndSettle();
        expect(
          find.text('Please enter or pick Date of Birth (DD/MM/YYYY)'),
          findsOneWidget,
        );
        expect(completedPayload, isNull);

        // Enter DOB and submit
        final dobField = find.byKey(const Key('onboarding_dob_field'));
        await tester.ensureVisible(dobField);
        await tester.enterText(dobField, '15/08/2009');
        await tester.pumpAndSettle();

        await tester.ensureVisible(submitBtn);
        await tester.tap(submitBtn);
        await tester.pumpAndSettle();

        expect(completedPayload, isNotNull);
        expect(completedPayload!['studentName'], target11B.name);
        expect(completedPayload!['studentClass'], '11B');
        expect(completedPayload!['school'], 'វិទ្យាល័យបាកាន');
        expect(completedPayload!['studentId'], target11B.studentId);
        expect(completedPayload!['gender'], target11B.gender);
        expect(completedPayload!['dateOfBirth'], '15/08/2009');
      },
    );

    testWidgets(
      'Other School flow: manual entry of school, class, name, sex/gender, and DOB',
      (tester) async {
        tester.view.physicalSize = const Size(1000, 950);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        Map<String, String>? completedPayload;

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
              }) async {
                completedPayload = {
                  'studentName': studentName,
                  'studentClass': studentClass,
                  'school': school,
                  'studentId': studentId,
                  'gender': gender,
                  'dateOfBirth': dateOfBirth,
                };
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Choose Other
        await tester.tap(find.byKey(const Key('onboarding_school_other')));
        await tester.pumpAndSettle();

        // Submit empty -> validation errors shown
        final submitBtn = find.byKey(const Key('onboarding_submit_btn'));
        await tester.ensureVisible(submitBtn);
        await tester.tap(submitBtn);
        await tester.pumpAndSettle();
        expect(find.text('Please enter your School Name'), findsOneWidget);
        expect(find.text('Please enter your Class (e.g. 11A)'), findsOneWidget);
        expect(find.text('Please enter your Student Name'), findsOneWidget);
        expect(find.text('Please select your Sex / Gender'), findsOneWidget);
        expect(
          find.text('Please enter or pick Date of Birth (DD/MM/YYYY)'),
          findsOneWidget,
        );
        expect(completedPayload, isNull);

        // Fill all fields manually
        await tester.enterText(
          find.byKey(const Key('onboarding_other_school_field')),
          'Sisowath High School',
        );
        await tester.enterText(
          find.byKey(const Key('onboarding_other_class_field')),
          '11Z',
        );
        await tester.enterText(
          find.byKey(const Key('onboarding_other_name_field')),
          'Sok Dara',
        );
        await tester.tap(find.byKey(const Key('onboarding_gender_male')));
        await tester.enterText(
          find.byKey(const Key('onboarding_dob_field')),
          '02/03/2009',
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(submitBtn);
        await tester.tap(submitBtn);
        await tester.pumpAndSettle();

        expect(completedPayload, isNotNull);
        expect(completedPayload!['school'], 'Sisowath High School');
        expect(completedPayload!['studentClass'], '11Z');
        expect(completedPayload!['studentName'], 'Sok Dara');
        expect(completedPayload!['gender'], 'ប');
        expect(completedPayload!['studentId'], '');
        expect(completedPayload!['dateOfBirth'], '02/03/2009');
      },
    );

    testWidgets(
      'Compact/narrow viewports (320x568 and 360x740 @1.3x) render without overflow in both branches',
      (tester) async {
        final viewports = <(Size, TextScaler)>[
          (const Size(320, 568), TextScaler.noScaling),
          (const Size(360, 740), const TextScaler.linear(1.3)),
        ];

        for (final vp in viewports) {
          tester.view.physicalSize = vp.$1;
          tester.view.devicePixelRatio = 1.0;

          final capturedErrors = <FlutterErrorDetails>[];
          final prevOnError = FlutterError.onError;
          FlutterError.onError = (details) {
            capturedErrors.add(details);
          };

          try {
            await tester.pumpWidget(
              MediaQuery(
                data: MediaQueryData(size: vp.$1, textScaler: vp.$2),
                child: MaterialApp(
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
              ),
            );
            await tester.pumpAndSettle();

            // Bakan branch + 11A list
            await tester.tap(find.byKey(const Key('onboarding_school_bakan')));
            await tester.pumpAndSettle();
            await tester.tap(find.byKey(const Key('onboarding_class_11A')));
            await tester.pumpAndSettle();

            // Other branch
            await tester.tap(find.byKey(const Key('onboarding_school_other')));
            await tester.pumpAndSettle();

            final overflowErrors = capturedErrors.where(
              (e) => e.exceptionAsString().contains('overflowed'),
            );
            expect(
              overflowErrors,
              isEmpty,
              reason: 'Overflow detected at viewport ${vp.$1} with ${vp.$2}',
            );
          } finally {
            FlutterError.onError = prevOnError;
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          }
        }
      },
    );
  });
}
