import 'dart:async';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/monthly_test_model.dart';
import '../models/vocab_models.dart';
import '../utils/io_compat.dart';

/// Monthly Test Management & Exam Screen:
/// - **Windows Teacher EXE**: Auto-design 50-minute tests from Unit content,
///   edit every question/passage/title/points, toggle student visibility
///   (default HIDDEN), and print A4 Exam Paper & Answer Key in 1 click.
/// - **Student Mode**: Only ever shows tests where `isVisibleToStudents == true`.
class MonthlyTestScreen extends StatefulWidget {
  final List<MonthlyTestModel> monthlyTests;
  final List<StudentSubmissionRecord> submissions;
  final List<BookUnitConfig> units;
  final List<VocabCategory> categories;
  final List<UnitTestModel> unitTests;
  final List<ReadAlongPassageModel> readAlongPassages;
  final bool isTeacherMode;
  final String currentStudentName;
  final String currentStudentClass;
  final Future<void> Function(List<MonthlyTestModel> updatedTests)?
      onSaveMonthlyTests;
  final Future<void> Function(StudentSubmissionRecord submission)?
      onStudentSubmitMonthlyTest;

  const MonthlyTestScreen({
    super.key,
    required this.monthlyTests,
    this.submissions = const [],
    required this.units,
    required this.categories,
    required this.unitTests,
    required this.readAlongPassages,
    required this.isTeacherMode,
    this.currentStudentName = '',
    this.currentStudentClass = '',
    this.onSaveMonthlyTests,
    this.onStudentSubmitMonthlyTest,
  });

  @override
  State<MonthlyTestScreen> createState() => _MonthlyTestScreenState();
}

class _MonthlyTestScreenState extends State<MonthlyTestScreen> {
  late List<MonthlyTestModel> _tests;

  @override
  void initState() {
    super.initState();
    _tests = widget.monthlyTests.map((t) => t.copyWith()).toList();
  }

  Future<void> _persistTests() async {
    await widget.onSaveMonthlyTests?.call(_tests);
  }

  Future<void> _printExamHtml(
    MonthlyTestModel test, {
    required bool includeAnswerKey,
  }) async {
    if (!Platform.isWindows) return;
    try {
      final exportDir = Directory(r'C:\AI\unit1_book_app\exports');
      if (!await exportDir.exists()) {
        await exportDir.create(recursive: true);
      }
      final safeName = test.title
          .replaceAll(RegExp(r'[^a-zA-Z0-9_-]+'), '_')
          .replaceAll(RegExp(r'_+'), '_');
      final suffix = includeAnswerKey ? '_AnswerKey' : '_ExamPaper';
      final outPath = '${exportDir.path}\\${safeName}$suffix.html';
      final html = test.buildPrintableHtml(includeAnswerKey: includeAnswerKey);
      await File(outPath).writeAsString(html, flush: true);

      final safePath = outPath.replaceAll("'", "''");
      await Process.start(
        'powershell',
        [
          '-NoProfile',
          '-NonInteractive',
          '-WindowStyle',
          'Hidden',
          '-Command',
          "Start-Process -FilePath '$safePath'",
        ],
        runInShell: false,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFF15803D),
            content: Text(
              '🖨️ Opened printable A4 ${includeAnswerKey ? "Answer Key" : "Exam Paper"} in browser! Click Print or press Ctrl+P.',
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open print sheet: $e')),
        );
      }
    }
  }

  Future<void> _sendResultsToTelegram(MonthlyTestModel test) async {
    if (!Platform.isWindows) return;
    final matching = widget.submissions
        .where((s) => s.itemId == test.id)
        .toList()
      ..sort((a, b) => b.totalScore.compareTo(a.totalScore));
    final sb = StringBuffer();
    sb.writeln('📊 ${test.title} (${test.durationMinutes} min)');
    if (matching.isEmpty) {
      sb.writeln('Exam ready for students (${test.totalPoints} pts).');
    } else {
      for (int i = 0; i < matching.length && i < 20; i++) {
        final s = matching[i];
        final pct =
            s.maxScore > 0 ? ((s.totalScore / s.maxScore) * 100).round() : 0;
        sb.writeln(
            '${i + 1}. ${s.studentName}${s.studentClass.isNotEmpty ? " (${s.studentClass})" : ""} — ${s.totalScore}/${s.maxScore} ($pct%)');
      }
    }
    final shareUrl = Uri.https('t.me', '/share/url', {
      'url': 'https://t.me',
      'text': sb.toString().trim(),
    }).toString();
    final safeUrl = shareUrl.replaceAll("'", "''");
    try {
      await Process.start(
        'powershell',
        [
          '-NoProfile',
          '-NonInteractive',
          '-WindowStyle',
          'Hidden',
          '-Command',
          "Start-Process -FilePath '$safeUrl'",
        ],
        runInShell: false,
      );
    } catch (_) {}
  }

  Future<void> _printGradedStudentsPdf(MonthlyTestModel test) async {
    if (!Platform.isWindows) return;
    final matching = widget.submissions
        .where((s) => s.itemId == test.id)
        .toList()
      ..sort((a, b) => a.studentName.compareTo(b.studentName));
    try {
      final exportDir = Directory(r'C:\AI\unit1_book_app\exports');
      if (!await exportDir.exists()) {
        await exportDir.create(recursive: true);
      }
      final safeName = test.title
          .replaceAll(RegExp(r'[^a-zA-Z0-9_-]+'), '_')
          .replaceAll(RegExp(r'_+'), '_');
      final outPath = '${exportDir.path}\\${safeName}_Graded_PDF.html';
      await File(outPath).writeAsString(
        test.buildGradedStudentsPrintHtml(matching),
        flush: true,
      );
      final safePath = outPath.replaceAll("'", "''");
      await Process.start(
        'powershell',
        [
          '-NoProfile',
          '-NonInteractive',
          '-WindowStyle',
          'Hidden',
          '-Command',
          "Start-Process -FilePath '$safePath'",
        ],
        runInShell: false,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFF15803D),
            content: Text(
              '📄 Opened corrected papers for ${matching.length} student(s) — Print or Save as PDF for Telegram!',
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open graded papers: $e')),
        );
      }
    }
  }

  Future<void> _openCreateAutoMonthlyTestDialog() async {
    String selectedMonth = kAcademicMonthlyTestMonths.first;
    final titleCtrl = TextEditingController(
      text: 'Monthly Test — $selectedMonth',
    );
    final geminiKeyCtrl = TextEditingController();
    final customPromptCtrl = TextEditingController();
    final allUnitIds = widget.units.isNotEmpty
        ? widget.units.map((u) => u.unitId).toList()
        : <String>['1A', '1B', '2', '3'];
    final selectedUnits = <String>{
      if (allUnitIds.isNotEmpty) allUnitIds.first,
      if (allUnitIds.length > 1) allUnitIds[1],
    };
    bool semesterSelectByMonths = false;
    final selectedSemesterMonths = <String>{};
    bool useTrueFalseReading = true;
    bool includeWriting = true;
    bool isGenerating = false;

    List<String> monthsForSemester(String period) {
      if (period == 'Semester 1') {
        return const ['December', 'January', 'February', 'March'];
      }
      if (period == 'Semester 2') {
        return const ['May', 'June', 'July', 'August'];
      }
      return const [];
    }

    List<String> resolveUnitsForGeneration() {
      if ((selectedMonth == 'Semester 1' || selectedMonth == 'Semester 2') &&
          semesterSelectByMonths &&
          selectedSemesterMonths.isNotEmpty) {
        final fromMonths = <String>{};
        for (final t in _tests) {
          if (selectedSemesterMonths.contains(t.monthLabel.trim())) {
            fromMonths.addAll(t.coveredUnits);
          }
        }
        if (fromMonths.isNotEmpty) return fromMonths.toList();
      }
      return selectedUnits.toList();
    }

    final created = await showDialog<MonthlyTestModel>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.auto_awesome_rounded, color: Color(0xFF1D4ED8)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Design 50-Minute Monthly Test',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17),
                ),
              ),
            ],
          ),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SizedBox(
              width: double.maxFinite,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Builds a 1-page A4, 50-minute exam (Parts I–IV) from your selected units. Academic calendar: Dec–Aug (no April test). Starts HIDDEN from students until you turn visibility ON.',
                      style: TextStyle(fontSize: 12.5, color: Color(0xFF475569)),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      key: const Key('monthly_test_month_dropdown'),
                      initialValue: selectedMonth,
                      decoration: const InputDecoration(
                        labelText: 'Exam Period (Dec–Aug excl. April, Semester 1 & 2)',
                        isDense: true,
                      ),
                      items: kAcademicMonthlyTestMonths
                          .map((m) => DropdownMenuItem(
                                value: m,
                                child: Text(m),
                              ))
                          .toList(),
                      onChanged: isGenerating
                          ? null
                          : (val) {
                              if (val == null) return;
                              setDialogState(() {
                                selectedMonth = val;
                                titleCtrl.text = (val == 'Semester 1' ||
                                        val == 'Semester 2')
                                    ? '$val Exam'
                                    : 'Monthly Test — $val';
                                final semMonths = monthsForSemester(val);
                                if (semMonths.isNotEmpty) {
                                  selectedSemesterMonths
                                    ..clear()
                                    ..addAll(semMonths);
                                } else {
                                  semesterSelectByMonths = false;
                                }
                              });
                            },
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      key: const Key('monthly_test_title_input'),
                      controller: titleCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Monthly Test Title',
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      key: const Key('monthly_test_gemini_key_input'),
                      controller: geminiKeyCtrl,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Gemini API Key (Optional — for fresh AI questions)',
                        hintText: 'Leave blank for instant offline unit builder',
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      key: const Key('monthly_test_custom_prompt_input'),
                      controller: customPromptCtrl,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Custom Prompt for Gemini (Optional)',
                        hintText:
                            'e.g. Make reading about flooding in Cambodia, focus on reported speech...',
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (selectedMonth == 'Semester 1' ||
                        selectedMonth == 'Semester 2') ...[
                      Wrap(
                        spacing: 8,
                        children: [
                          ChoiceChip(
                            key: const Key('semester_source_units_chip'),
                            label: const Text('Select by Units'),
                            selected: !semesterSelectByMonths,
                            onSelected: (_) => setDialogState(
                                () => semesterSelectByMonths = false),
                          ),
                          ChoiceChip(
                            key: const Key('semester_source_months_chip'),
                            label: const Text('Select by Months'),
                            selected: semesterSelectByMonths,
                            onSelected: (_) => setDialogState(
                                () => semesterSelectByMonths = true),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],
                    if ((selectedMonth == 'Semester 1' ||
                            selectedMonth == 'Semester 2') &&
                        semesterSelectByMonths) ...[
                      Text(
                        'Select Months for $selectedMonth:',
                        style: const TextStyle(
                            fontWeight: FontWeight.w800, fontSize: 13),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: monthsForSemester(selectedMonth).map((m) {
                          final isSel = selectedSemesterMonths.contains(m);
                          return FilterChip(
                            label: Text(m),
                            selected: isSel,
                            onSelected: (v) {
                              setDialogState(() {
                                if (v) {
                                  selectedSemesterMonths.add(m);
                                } else {
                                  selectedSemesterMonths.remove(m);
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ] else ...[
                      const Text(
                        'Select Units to Include:',
                        style: TextStyle(
                            fontWeight: FontWeight.w800, fontSize: 13),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: allUnitIds.take(16).map((uid) {
                          final isSel = selectedUnits.contains(uid);
                          return FilterChip(
                            label: Text('Unit $uid'),
                            selected: isSel,
                            onSelected: (v) {
                              setDialogState(() {
                                if (v) {
                                  selectedUnits.add(uid);
                                } else {
                                  selectedUnits.remove(uid);
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ],
                    const SizedBox(height: 10),
                    SwitchListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        'Part I Reading: True / False Statements',
                        style: TextStyle(
                            fontSize: 12.5, fontWeight: FontWeight.w700),
                      ),
                      subtitle: const Text(
                        'Turn OFF for Reading Comprehension short-answer style',
                        style: TextStyle(fontSize: 11),
                      ),
                      value: useTrueFalseReading,
                      onChanged: (v) =>
                          setDialogState(() => useTrueFalseReading = v),
                    ),
                    SwitchListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        'Include Part IV: Writing Section (Optional)',
                        style: TextStyle(
                            fontSize: 12.5, fontWeight: FontWeight.w700),
                      ),
                      value: includeWriting,
                      onChanged: (v) =>
                          setDialogState(() => includeWriting = v),
                    ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton.icon(
              key: const Key('monthly_test_generate_confirm_btn'),
              icon: isGenerating
                  ? const SizedBox(
                      width: 15,
                      height: 15,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.auto_awesome_rounded, size: 18),
              label: Text(
                isGenerating ? 'Generating...' : 'Generate 50-Min Test',
              ),
              onPressed: isGenerating
                  ? null
                  : () async {
                      setDialogState(() => isGenerating = true);
                      final model = await MonthlyTestModel.generateWithGemini(
                        apiKey: geminiKeyCtrl.text.trim(),
                        title: titleCtrl.text.trim(),
                        monthLabel: selectedMonth,
                        unitIds: resolveUnitsForGeneration(),
                        categories: widget.categories,
                        unitTests: widget.unitTests,
                        passages: widget.readAlongPassages,
                        useTrueFalseReading: useTrueFalseReading,
                        includeWritingSection: includeWriting,
                        customTeacherPrompt: customPromptCtrl.text.trim(),
                      );
                      if (ctx.mounted) Navigator.pop(ctx, model);
                    },
            ),
          ],
        ),
      ),
    );
    final enteredGeminiKey = geminiKeyCtrl.text.trim();
    titleCtrl.dispose();
    geminiKeyCtrl.dispose();
    customPromptCtrl.dispose();

    if (created != null && mounted) {
      setState(() => _tests.insert(0, created));
      await _persistTests();
      if (mounted) {
        await _openFullEditor(created, initialGeminiKey: enteredGeminiKey);
      }
    }
  }

  Future<void> _openFullEditor(
    MonthlyTestModel original, {
    String initialGeminiKey = '',
  }) async {
    final List<MonthlyTestModel> versionHistory = [original.copyWith()];
    int versionIndex = 0;
    MonthlyTestModel working = versionHistory[0];
    bool isRegenerating = false;

    final titleCtrl = TextEditingController(text: working.title);
    final schoolCtrl = TextEditingController(text: working.schoolName);
    final durationCtrl =
        TextEditingController(text: '${working.durationMinutes}');
    final passageTitleCtrl =
        TextEditingController(text: working.readingPassageTitle);
    final passageTextCtrl =
        TextEditingController(text: working.readingPassageText);
    final editorGeminiKeyCtrl = TextEditingController(text: initialGeminiKey);

    void loadVersionIntoControllers(MonthlyTestModel v) {
      working = v;
      titleCtrl.text = v.title;
      schoolCtrl.text = v.schoolName;
      durationCtrl.text = '${v.durationMinutes}';
      passageTitleCtrl.text = v.readingPassageTitle;
      passageTextCtrl.text = v.readingPassageText;
    }

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setEditorState) => AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.edit_document, color: Color(0xFF1D4ED8)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Edit Exam (${working.totalPoints} pts) • Gen ${versionIndex + 1}/${versionHistory.length}',
                  style: const TextStyle(
                      fontWeight: FontWeight.w900, fontSize: 16),
                ),
              ),
              IconButton(
                key: const Key('monthly_editor_prev_version_btn'),
                tooltip: 'Previous Generated Version',
                icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 17),
                onPressed: versionIndex > 0 && !isRegenerating
                    ? () {
                        setEditorState(() {
                          versionIndex--;
                          loadVersionIntoControllers(
                              versionHistory[versionIndex]);
                        });
                      }
                    : null,
              ),
              IconButton(
                key: const Key('monthly_editor_next_version_btn'),
                tooltip: 'Next Generated Version',
                icon: const Icon(Icons.arrow_forward_ios_rounded, size: 17),
                onPressed:
                    versionIndex < versionHistory.length - 1 && !isRegenerating
                        ? () {
                            setEditorState(() {
                              versionIndex++;
                              loadVersionIntoControllers(
                                  versionHistory[versionIndex]);
                            });
                          }
                        : null,
              ),
            ],
          ),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: SizedBox(
              width: double.maxFinite,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Gemini Re-Generate + Version Browser Bar
                    Container(
                      padding: const EdgeInsets.all(8),
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEFF6FF),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFBFDBFE)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: editorGeminiKeyCtrl,
                              obscureText: true,
                              decoration: const InputDecoration(
                                hintText: 'Gemini API Key (optional)',
                                isDense: true,
                                filled: true,
                                fillColor: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          FilledButton.icon(
                            key: const Key('monthly_editor_regenerate_btn'),
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFF1D4ED8),
                            ),
                            icon: isRegenerating
                                ? const SizedBox(
                                    width: 14,
                                    height: 14,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Icon(Icons.auto_awesome_rounded,
                                    size: 16),
                            label: Text(
                              isRegenerating
                                  ? 'Generating...'
                                  : 'Generate Again',
                            ),
                            onPressed: isRegenerating
                                ? null
                                : () async {
                                    setEditorState(() => isRegenerating = true);
                                    final hasWriting = working.questions
                                        .any((q) => q.section == 'writing');
                                    final isTf = working.questions
                                        .where((q) => q.section == 'reading')
                                        .any((q) => q.options.contains('True'));
                                    final fresh = await MonthlyTestModel
                                        .generateWithGemini(
                                      apiKey: editorGeminiKeyCtrl.text.trim(),
                                      title: titleCtrl.text.trim(),
                                      monthLabel: working.monthLabel,
                                      unitIds: working.coveredUnits,
                                      categories: widget.categories,
                                      unitTests: widget.unitTests,
                                      passages: widget.readAlongPassages,
                                      useTrueFalseReading: isTf,
                                      includeWritingSection: hasWriting,
                                    );
                                    final versioned =
                                        fresh.copyWith(id: working.id);
                                    setEditorState(() {
                                      isRegenerating = false;
                                      versionHistory.add(versioned);
                                      versionIndex = versionHistory.length - 1;
                                      loadVersionIntoControllers(versioned);
                                    });
                                  },
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: TextField(
                            controller: titleCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Exam Title',
                              isDense: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 1,
                          child: TextField(
                            controller: durationCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Minutes',
                              isDense: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: schoolCtrl,
                      decoration: const InputDecoration(
                        labelText: 'School Header (for A4 Print)',
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        OutlinedButton.icon(
                          icon: const Icon(Icons.image_rounded, size: 17),
                          label: Text(
                            working.headerImagePath.isNotEmpty
                                ? 'Change Online Header Picture'
                                : 'Add Online Header Picture (Optional)',
                          ),
                          onPressed: () async {
                            final picked = await ImagePicker()
                                .pickImage(source: ImageSource.gallery);
                            if (picked != null) {
                              setEditorState(
                                () => working.headerImagePath = picked.path,
                              );
                            }
                          },
                        ),
                        if (working.headerImagePath.isNotEmpty) ...[
                          const SizedBox(width: 6),
                          IconButton(
                            tooltip: 'Remove header picture',
                            icon: const Icon(Icons.close, size: 18),
                            onPressed: () => setEditorState(
                              () => working.headerImagePath = '',
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 10),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        working.isVisibleToStudents
                            ? 'Visible to Students 👁️'
                            : 'Hidden from Students 🔒 (Default)',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13.5,
                        ),
                      ),
                      subtitle: const Text(
                        'Turn OFF to completely hide this exam from student devices.',
                        style: TextStyle(fontSize: 11.5),
                      ),
                      value: working.isVisibleToStudents,
                      onChanged: (val) => setEditorState(
                          () => working.isVisibleToStudents = val),
                    ),
                    const Divider(),
                    TextField(
                      controller: passageTitleCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Reading Section Title',
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: passageTextCtrl,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Reading Passage Text',
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Questions (${working.questions.length} items • ${working.totalPoints} pts)',
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 13.5,
                          ),
                        ),
                        OutlinedButton.icon(
                          icon: const Icon(Icons.add, size: 17),
                          label: const Text('Add Question'),
                          onPressed: () {
                            setEditorState(() {
                              working.questions.add(
                                MonthlyTestQuestion(
                                  id: 'mq_${DateTime.now().microsecondsSinceEpoch}',
                                  section: 'grammar',
                                  prompt: 'New question...',
                                  options: ['Option A', 'Option B', 'Option C', 'Option D'],
                                  correctAnswer: 'Option A',
                                  points: 2,
                                ),
                              );
                            });
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ...working.questions.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final q = entry.value;
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'Q${idx + 1}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF1D4ED8),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  DropdownButton<String>(
                                    value: q.section,
                                    isDense: true,
                                    items: const [
                                      DropdownMenuItem(
                                          value: 'vocabulary',
                                          child: Text('Vocabulary')),
                                      DropdownMenuItem(
                                          value: 'grammar',
                                          child: Text('Grammar')),
                                      DropdownMenuItem(
                                          value: 'reading',
                                          child: Text('Reading')),
                                      DropdownMenuItem(
                                          value: 'writing',
                                          child: Text('Writing')),
                                    ],
                                    onChanged: (v) {
                                      if (v != null) {
                                        setEditorState(() => q.section = v);
                                      }
                                    },
                                  ),
                                  const Spacer(),
                                  SizedBox(
                                    width: 72,
                                    child: TextFormField(
                                      initialValue: '${q.points}',
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        labelText: 'Pts',
                                        isDense: true,
                                      ),
                                      onChanged: (v) {
                                        final p = int.tryParse(v.trim());
                                        if (p != null && p >= 0) {
                                          setEditorState(() => q.points = p);
                                        }
                                      },
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Delete question',
                                    icon: const Icon(Icons.delete_outline,
                                        color: Colors.red, size: 20),
                                    onPressed: () {
                                      setEditorState(
                                          () => working.questions.removeAt(idx));
                                    },
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                initialValue: q.prompt,
                                maxLines: 2,
                                decoration: const InputDecoration(
                                  labelText: 'Question Prompt',
                                  isDense: true,
                                ),
                                onChanged: (v) => q.prompt = v,
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                initialValue: q.options.join(' | '),
                                decoration: const InputDecoration(
                                  labelText:
                                      'Choices separated by | (leave blank for open/writing)',
                                  isDense: true,
                                ),
                                onChanged: (v) {
                                  final parts = v
                                      .split('|')
                                      .map((e) => e.trim())
                                      .where((e) => e.isNotEmpty)
                                      .toList();
                                  q.options = parts;
                                },
                              ),
                              const SizedBox(height: 6),
                              TextFormField(
                                initialValue: q.correctAnswer,
                                decoration: const InputDecoration(
                                  labelText: 'Correct Answer / Rubric',
                                  isDense: true,
                                ),
                                onChanged: (v) => q.correctAnswer = v,
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  TextButton.icon(
                                    icon: const Icon(Icons.add_photo_alternate_outlined, size: 16),
                                    label: Text(
                                      q.imagePath.isNotEmpty
                                          ? 'Change Question Picture'
                                          : 'Add Picture to Question (Optional)',
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    onPressed: () async {
                                      final picked = await ImagePicker()
                                          .pickImage(source: ImageSource.gallery);
                                      if (picked != null) {
                                        setEditorState(
                                            () => q.imagePath = picked.path);
                                      }
                                    },
                                  ),
                                  if (q.imagePath.isNotEmpty)
                                    IconButton(
                                      tooltip: 'Remove picture',
                                      icon: const Icon(Icons.close, size: 16),
                                      onPressed: () => setEditorState(
                                          () => q.imagePath = ''),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton.icon(
              key: const Key('monthly_test_save_btn'),
              icon: const Icon(Icons.save_rounded, size: 18),
              label: const Text('Save Changes'),
              onPressed: () => Navigator.pop(ctx, true),
            ),
          ],
        ),
      ),
    );

    if (saved == true && mounted) {
      working.title = titleCtrl.text.trim().isEmpty
          ? working.title
          : titleCtrl.text.trim();
      working.schoolName = schoolCtrl.text.trim();
      working.durationMinutes =
          int.tryParse(durationCtrl.text.trim()) ?? working.durationMinutes;
      working.readingPassageTitle = passageTitleCtrl.text.trim();
      working.readingPassageText = passageTextCtrl.text.trim();
      setState(() {
        final idx = _tests.indexWhere((t) => t.id == working.id);
        if (idx >= 0) {
          _tests[idx] = working;
        }
      });
      await _persistTests();
    }

    titleCtrl.dispose();
    schoolCtrl.dispose();
    durationCtrl.dispose();
    passageTitleCtrl.dispose();
    passageTextCtrl.dispose();
    editorGeminiKeyCtrl.dispose();
  }

  String _defaultMonthLabel() {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    final now = DateTime.now();
    return '${months[now.month - 1]} ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    final visibleList = widget.isTeacherMode
        ? _tests
        : _tests.where((t) => t.isVisibleToStudents).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF111827),
        foregroundColor: Colors.white,
        title: Text(
          widget.isTeacherMode
              ? 'Monthly & Semester Tests (50-Min Builder & Print)'
              : 'Monthly & Semester Tests',
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
        actions: [
          if (widget.isTeacherMode && Platform.isWindows)
            Padding(
              padding: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
              child: FilledButton.icon(
                key: const Key('monthly_test_create_btn'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF1D4ED8),
                ),
                icon: const Icon(Icons.auto_awesome_rounded, size: 18),
                label: const Text('New 50-Min Monthly Test'),
                onPressed: _openCreateAutoMonthlyTestDialog,
              ),
            ),
        ],
      ),
      body: visibleList.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.assignment_outlined,
                        size: 56, color: Color(0xFF94A3B8)),
                    const SizedBox(height: 12),
                    Text(
                      widget.isTeacherMode
                          ? 'No Monthly Tests yet.\nClick "New 50-Min Monthly Test" to auto-design an editable, printable exam from your Units.'
                          : 'No Monthly Tests are currently open.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF475569),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: visibleList.length,
              itemBuilder: (ctx, idx) {
                final t = visibleList[idx];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: t.isVisibleToStudents
                          ? const Color(0xFF15803D)
                          : const Color(0xFFCBD5E1),
                      width: t.isVisibleToStudents ? 1.8 : 1,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    t.title,
                                    style: const TextStyle(
                                      fontSize: 16.5,
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF111827),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Units: ${t.coveredUnits.isEmpty ? "General" : t.coveredUnits.join(", ")} • ${t.durationMinutes} min • ${t.questions.length} questions • ${t.totalPoints} pts',
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: Color(0xFF475569),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (widget.isTeacherMode)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: t.isVisibleToStudents
                                      ? const Color(0xFFDCFCE7)
                                      : const Color(0xFFF1F5F9),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  t.isVisibleToStudents
                                      ? '👁️ Visible to Students'
                                      : '🔒 Hidden from Students',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w800,
                                    color: t.isVisibleToStudents
                                        ? const Color(0xFF166534)
                                        : const Color(0xFF475569),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        if (widget.isTeacherMode)
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              OutlinedButton.icon(
                                key: Key('monthly_toggle_vis_${t.id}'),
                                icon: Icon(
                                  t.isVisibleToStudents
                                      ? Icons.visibility_off_rounded
                                      : Icons.visibility_rounded,
                                  size: 17,
                                ),
                                label: Text(
                                  t.isVisibleToStudents
                                      ? 'Hide from Students'
                                      : 'Show to Students',
                                ),
                                onPressed: () async {
                                  setState(() {
                                    t.isVisibleToStudents =
                                        !t.isVisibleToStudents;
                                  });
                                  await _persistTests();
                                },
                              ),
                              OutlinedButton.icon(
                                key: Key('monthly_edit_btn_${t.id}'),
                                icon: const Icon(Icons.edit_rounded, size: 17),
                                label: const Text('Edit Test'),
                                onPressed: () => _openFullEditor(t),
                              ),
                              if (Platform.isWindows) ...[
                                FilledButton.icon(
                                  key: Key('monthly_print_paper_${t.id}'),
                                  style: FilledButton.styleFrom(
                                    backgroundColor: const Color(0xFF1D4ED8),
                                  ),
                                  icon:
                                      const Icon(Icons.print_rounded, size: 17),
                                  label: const Text('Print A4 Exam'),
                                  onPressed: () => _printExamHtml(
                                    t,
                                    includeAnswerKey: false,
                                  ),
                                ),
                                OutlinedButton.icon(
                                  key: Key('monthly_print_key_${t.id}'),
                                  icon: const Icon(Icons.key_rounded, size: 17),
                                  label: const Text('Print Answer Key'),
                                  onPressed: () => _printExamHtml(
                                    t,
                                    includeAnswerKey: true,
                                  ),
                                ),
                                OutlinedButton.icon(
                                  key: Key('monthly_print_graded_pdf_${t.id}'),
                                  icon: const Icon(
                                    Icons.picture_as_pdf_rounded,
                                    size: 17,
                                    color: Color(0xFFDC2626),
                                  ),
                                  label: const Text('Print / PDF Graded'),
                                  onPressed: () => _printGradedStudentsPdf(t),
                                ),
                                OutlinedButton.icon(
                                  key: Key('monthly_send_telegram_${t.id}'),
                                  icon: const Icon(
                                    Icons.send_rounded,
                                    size: 17,
                                    color: Color(0xFF0284C7),
                                  ),
                                  label: const Text('Send to Telegram'),
                                  onPressed: () => _sendResultsToTelegram(t),
                                ),
                              ],
                              IconButton(
                                tooltip: 'Delete Monthly Test',
                                icon: const Icon(Icons.delete_outline,
                                    color: Colors.red),
                                onPressed: () async {
                                  setState(() => _tests
                                      .removeWhere((item) => item.id == t.id));
                                  await _persistTests();
                                },
                              ),
                            ],
                          )
                        else
                          Align(
                            alignment: Alignment.centerRight,
                            child: FilledButton.icon(
                              icon: const Icon(Icons.play_arrow_rounded),
                              label: const Text('Start 50-Min Monthly Test'),
                              onPressed: () => _openStudentExamRunner(t),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Future<void> _openStudentExamRunner(MonthlyTestModel test) async {
    final answers = <String, String>{};

    // Build ordered non-empty pages (one page per section with unlimited scroll inside each page)
    final sectionDefs = <({String key, String label, List<MonthlyTestQuestion> qs})>[
      (
        key: 'reading',
        label: 'Part 1: Reading',
        qs: test.questions.where((q) => q.section == 'reading').toList(),
      ),
      (
        key: 'grammar',
        label: 'Part 2: Grammar',
        qs: test.questions.where((q) => q.section == 'grammar').toList(),
      ),
      (
        key: 'vocabulary',
        label: 'Part 3: Vocabulary',
        qs: test.questions.where((q) => q.section == 'vocabulary').toList(),
      ),
      (
        key: 'writing',
        label: 'Part 4: Writing',
        qs: test.questions.where((q) => q.section == 'writing').toList(),
      ),
    ].where((s) => s.qs.isNotEmpty || (s.key == 'reading' && test.readingPassageText.trim().isNotEmpty)).toList();

    if (sectionDefs.isEmpty) return;

    int pageIdx = 0;
    final submitted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setRunState) {
          final currentSection = sectionDefs[pageIdx];
          final isLastPage = pageIdx == sectionDefs.length - 1;
          return AlertDialog(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${test.title} (${test.durationMinutes} min)',
                  style: const TextStyle(
                      fontWeight: FontWeight.w900, fontSize: 16),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: sectionDefs.asMap().entries.map((entry) {
                    final i = entry.key;
                    final sec = entry.value;
                    final active = i == pageIdx;
                    return ChoiceChip(
                      key: Key('online_exam_tab_${sec.key}'),
                      label: Text(
                        sec.label,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          color: active ? Colors.white : null,
                        ),
                      ),
                      selected: active,
                      selectedColor: const Color(0xFF1D4ED8),
                      onSelected: (_) => setRunState(() => pageIdx = i),
                    );
                  }).toList(),
                ),
              ],
            ),
            content: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620, maxHeight: 500),
              child: Container(
                width: double.maxFinite,
                color: const Color(0xFFF3E8FF).withValues(alpha: 0.35),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Google Forms–style top banner card with optional header picture
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFDDD6FE)),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(height: 7, color: const Color(0xFF6D28D9)),
                            if (test.headerImagePath.isNotEmpty &&
                                File(test.headerImagePath).existsSync())
                              SizedBox(
                                height: 120,
                                child: buildLocalFileImage(
                                  test.headerImagePath,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Page ${pageIdx + 1} of ${sectionDefs.length} • ${currentSection.label}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 15,
                                      color: Color(0xFF4C1D95),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${test.schoolName} • ${test.durationMinutes} min • ${test.totalPoints} pts',
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      color: Color(0xFF64748B),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (currentSection.key == 'reading' &&
                          test.readingPassageText.trim().isNotEmpty) ...[
                        Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFBFDBFE)),
                          ),
                          child: Text(
                            '${test.readingPassageTitle.isNotEmpty ? "${test.readingPassageTitle}\n\n" : ""}${test.readingPassageText}',
                            style: const TextStyle(fontSize: 13, height: 1.45),
                          ),
                        ),
                      ],
                      ...currentSection.qs.asMap().entries.map((entry) {
                        final idx = entry.key;
                        final q = entry.value;
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${idx + 1}. ${q.prompt} (${q.points} pts)',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13.5,
                                ),
                              ),
                              if (q.imagePath.isNotEmpty &&
                                  File(q.imagePath).existsSync()) ...[
                                const SizedBox(height: 8),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: SizedBox(
                                    height: 130,
                                    width: double.infinity,
                                    child: buildLocalFileImage(
                                      q.imagePath,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ],
                              const SizedBox(height: 8),
                              if (q.options.isNotEmpty)
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 6,
                                  children: q.options.map((opt) {
                                    final selected = answers[q.id] == opt;
                                    return ChoiceChip(
                                      label: Text(opt),
                                      selected: selected,
                                      selectedColor: const Color(0xFFEDE9FE),
                                      onSelected: (_) => setRunState(
                                          () => answers[q.id] = opt),
                                    );
                                  }).toList(),
                                )
                              else
                                TextFormField(
                                  key: ValueKey('ans_${q.id}_$pageIdx'),
                                  initialValue: answers[q.id] ?? '',
                                  maxLines: q.section == 'writing' ? 5 : 2,
                                  decoration: const InputDecoration(
                                    hintText: 'Your answer...',
                                    isDense: true,
                                  ),
                                  onChanged: (v) => answers[q.id] = v,
                                ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancel'),
              ),
              if (pageIdx > 0)
                OutlinedButton.icon(
                  key: const Key('online_exam_prev_page_btn'),
                  icon: const Icon(Icons.arrow_back_rounded, size: 17),
                  label: const Text('Previous Section'),
                  onPressed: () => setRunState(() => pageIdx--),
                ),
              if (!isLastPage)
                FilledButton.icon(
                  key: const Key('online_exam_next_page_btn'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF1D4ED8),
                  ),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 17),
                  label: Text('Next: ${sectionDefs[pageIdx + 1].label}'),
                  onPressed: () => setRunState(() => pageIdx++),
                )
              else
                FilledButton.icon(
                  key: const Key('online_exam_submit_btn'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF15803D),
                  ),
                  icon: const Icon(Icons.check_circle_rounded, size: 18),
                  label: const Text('Submit Exam'),
                  onPressed: () => Navigator.pop(ctx, true),
                ),
            ],
          );
        },
      ),
    );

    if (submitted == true && mounted) {
      int earned = 0;
      for (final q in test.questions) {
        final ans = (answers[q.id] ?? '').trim();
        if (q.options.isNotEmpty) {
          if (ans.toLowerCase() == q.correctAnswer.trim().toLowerCase()) {
            earned += q.points;
          }
        } else if (ans.length >= 15) {
          earned += q.points;
        }
      }
      final record = StudentSubmissionRecord(
        id: 'monthly_sub_${test.id}_${DateTime.now().millisecondsSinceEpoch}',
        studentName: widget.currentStudentName.isNotEmpty
            ? widget.currentStudentName
            : 'Student',
        studentClass: widget.currentStudentClass,
        unitId: test.coveredUnits.isNotEmpty ? test.coveredUnits.first : 'ALL',
        itemType: 'test',
        itemId: test.id,
        itemTitle: test.title,
        totalScore: earned,
        maxScore: test.totalPoints,
        submittedText: answers.entries
            .map((e) => '${e.key}: ${e.value}')
            .join('\n'),
        submittedAt: DateTime.now(),
        seenByTeacher: false,
      );
      await widget.onStudentSubmitMonthlyTest?.call(record);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFF15803D),
            content: Text(
              '✅ Submitted ${test.title}! Score: $earned / ${test.totalPoints}',
            ),
          ),
        );
      }
    }
  }
}
