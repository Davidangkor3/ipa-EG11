import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/book_content_seed.dart';
import 'package:vocab_teacher_app/models/monthly_test_model.dart';
import 'package:vocab_teacher_app/models/vocab_models.dart';

void main() {
  test('MonthlyTestModel auto-generates 50-min hidden exam with Parts I-IV and prints A4 + Graded PDF', () {
    final model = MonthlyTestModel.generateFromUnits(
      title: 'Monthly Test — November 2026',
      monthLabel: 'November 2026',
      unitIds: const ['1A', '1B'],
      categories: BookContentSeed.seedCategories(),
      unitTests: BookContentSeed.seedUnitTests(),
      passages: BookContentSeed.seedReadAlongPassages(),
      useTrueFalseReading: true,
      includeWritingSection: true,
    );

    expect(model.durationMinutes, 50);
    expect(model.isVisibleToStudents, isFalse);
    expect(model.questions.any((q) => q.section == 'reading'), isTrue);
    expect(model.questions.any((q) => q.section == 'grammar'), isTrue);
    expect(model.questions.any((q) => q.section == 'vocabulary'), isTrue);
    expect(model.questions.any((q) => q.section == 'writing'), isTrue);

    // Verify JSON round-trip preserves visibility & edits
    final restored = MonthlyTestModel.fromJson(model.toJson());
    expect(restored.title, model.title);
    expect(restored.isVisibleToStudents, isFalse);
    expect(restored.questions.length, model.questions.length);

    // Verify printable A4 exam paper and answer key HTML
    final examHtml = model.buildPrintableHtml(includeAnswerKey: false);
    expect(examHtml, contains('ក្រសួងអប់រំ យុវជន និងកីឡា'));
    expect(examHtml, contains('Part 1. Reading'));
    expect(examHtml, contains('Part 2. Grammar'));
    expect(examHtml, contains('Part 3. Vocabulary'));
    expect(examHtml, contains('Part 4. Writing'));
    expect(examHtml, contains('A4 portrait'));

    final keyHtml = model.buildPrintableHtml(includeAnswerKey: true);
    expect(keyHtml, contains('TEACHER ANSWER KEY'));

    // Verify graded students PDF HTML
    final gradedHtml = model.buildGradedStudentsPrintHtml([
      StudentSubmissionRecord(
        id: 'sub_1',
        studentName: 'Sokha Dara',
        studentClass: '11A',
        unitId: '1A',
        itemType: 'test',
        itemId: model.id,
        itemTitle: model.title,
        totalScore: 45,
        maxScore: model.totalPoints,
        submittedText: '${model.questions.first.id}: True',
        submittedAt: DateTime(2026, 11, 23),
      ),
    ]);
    expect(gradedHtml, contains('Sokha Dara'));
    expect(gradedHtml, contains('CORRECTED PAPER'));
  });

  test('MonthlyTestModel allows deleting/omitting Part IV Writing section', () {
    final model = MonthlyTestModel.generateFromUnits(
      title: 'Monthly Test (No Writing)',
      monthLabel: 'December 2026',
      unitIds: const ['1A'],
      categories: BookContentSeed.seedCategories(),
      unitTests: BookContentSeed.seedUnitTests(),
      passages: BookContentSeed.seedReadAlongPassages(),
      useTrueFalseReading: false,
      includeWritingSection: false,
    );
    expect(model.questions.any((q) => q.section == 'writing'), isFalse);
    expect(model.buildPrintableHtml(), isNot(contains('Part 4. Writing')));
  });
}
