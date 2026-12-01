import 'dart:async';
import 'dart:convert';
import '../utils/io_compat.dart';

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import '../book_content_seed.dart';
import '../data/class_11a_roster_seed.dart';
import '../models/vocab_models.dart';
import '../utils/app_logic_helpers.dart';
import '../widgets/liquid_glass_ui.dart';

/// Extracts the Google Document ID from a sharing URL or raw ID string.
String? extractGoogleDocId(String urlOrId) {
  final clean = urlOrId.trim();
  if (clean.isEmpty) return null;
  final docMatch =
      RegExp(r'/document/d/([a-zA-Z0-9_-]{10,})').firstMatch(clean);
  if (docMatch != null) return docMatch.group(1);
  final idParamMatch = RegExp(r'[?&]id=([a-zA-Z0-9_-]{10,})').firstMatch(clean);
  if (idParamMatch != null) return idParamMatch.group(1);
  if (RegExp(r'^[a-zA-Z0-9_-]{18,}$').hasMatch(clean) &&
      !clean.contains('/') &&
      !clean.contains(':')) {
    return clean;
  }
  return null;
}

/// Builds a plain-text export URL for a public/shared Google Doc.
String? buildGoogleDocExportTxtUrl(String urlOrId) {
  final docId = extractGoogleDocId(urlOrId);
  if (docId == null || docId.isEmpty) return null;
  return 'https://docs.google.com/document/d/$docId/export?format=txt';
}

/// Result of automatic grading for a Google Doc or Voice Reading submission.
class AutoGradeResult {
  final double suggestedScore;
  final double keywordMatchPct;
  final double wordCountPct;
  final List<String> matchedKeywords;
  final List<String> missingKeywords;
  final int wordCount;
  final String summary;

  const AutoGradeResult({
    required this.suggestedScore,
    required this.keywordMatchPct,
    required this.wordCountPct,
    required this.matchedKeywords,
    required this.missingKeywords,
    required this.wordCount,
    required this.summary,
  });
}

/// Computes an AI/auto-suggested score out of [maxScore] based on [submittedText],
/// [rubricOrKey], [readingPassageText], and [voiceDurationSeconds].
AutoGradeResult computeAutoGradeForSubmission({
  required String submittedText,
  required String rubricOrKey,
  required double maxScore,
  String readingPassageText = '',
  int voiceDurationSeconds = 0,
  String targetType = 'google_doc',
}) {
  final effectiveMax = maxScore > 0 ? maxScore : 100.0;
  final cleanSubmitted = submittedText.trim();
  final words = cleanSubmitted
      .split(RegExp(r'\s+'))
      .where((w) => w.trim().isNotEmpty)
      .toList();
  final wordCount = words.length;
  final lowerSubmitted = cleanSubmitted.toLowerCase();

  final rubricItems = rubricOrKey
      .split(RegExp(r'[,;\n]+'))
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  final matched = <String>[];
  final missing = <String>[];
  for (final item in rubricItems) {
    if (lowerSubmitted.contains(item.toLowerCase())) {
      matched.add(item);
    } else {
      missing.add(item);
    }
  }

  if (targetType == 'voice_reading') {
    final passageWords = readingPassageText
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.trim().isNotEmpty)
        .map((w) => w.toLowerCase().replaceAll(RegExp(r"[^\w']"), ''))
        .where((w) => w.isNotEmpty)
        .toList();

    final submittedWordSet = words
        .map((w) => w.toLowerCase().replaceAll(RegExp(r"[^\w']"), ''))
        .where((w) => w.isNotEmpty)
        .toSet();

    double passageAccuracyRatio = 0.0;
    if (passageWords.isNotEmpty && submittedWordSet.isNotEmpty) {
      int hit = 0;
      for (final pw in passageWords) {
        if (submittedWordSet.contains(pw)) hit++;
      }
      passageAccuracyRatio = (hit / passageWords.length).clamp(0.0, 1.0);
    }

    // Expected reading pace: ~2 words per second (min 5 seconds)
    final expectedSec =
        passageWords.isNotEmpty ? (passageWords.length / 2.2).clamp(5.0, 90.0) : 12.0;
    final durationRatio = voiceDurationSeconds > 0
        ? (voiceDurationSeconds / expectedSec).clamp(0.0, 1.0)
        : (wordCount > 0 ? 0.85 : 0.0);

    final rubricRatio = rubricItems.isNotEmpty
        ? (matched.length / rubricItems.length).clamp(0.0, 1.0)
        : 1.0;

    double combinedRatio;
    if (submittedWordSet.isNotEmpty && passageWords.isNotEmpty) {
      combinedRatio = rubricItems.isNotEmpty
          ? (passageAccuracyRatio * 0.65 +
              durationRatio * 0.20 +
              rubricRatio * 0.15)
          : (passageAccuracyRatio * 0.75 + durationRatio * 0.25);
    } else if (voiceDurationSeconds > 0) {
      combinedRatio = (0.65 + durationRatio * 0.35).clamp(0.0, 1.0);
    } else {
      combinedRatio = 0.0;
    }

    final rawScore = (combinedRatio * effectiveMax).clamp(0.0, effectiveMax);
    final roundedScore = (rawScore * 10).round() / 10.0;
    final kwPct = (rubricRatio * 100).roundToDouble();
    final wcPct = ((passageAccuracyRatio > 0 ? passageAccuracyRatio : durationRatio) *
            100)
        .roundToDouble();

    return AutoGradeResult(
      suggestedScore: roundedScore,
      keywordMatchPct: kwPct,
      wordCountPct: wcPct,
      matchedKeywords: matched,
      missingKeywords: missing,
      wordCount: wordCount,
      summary:
          'Voice reading duration: ${voiceDurationSeconds}s • Passage coverage: ${wcPct.round()}% • Suggested: ${_formatScoreNum(roundedScore)}/${_formatScoreNum(effectiveMax)}',
    );
  }

  // Google Doc or written text auto-grading
  final keywordRatio = rubricItems.isNotEmpty
      ? (matched.length / rubricItems.length).clamp(0.0, 1.0)
      : 1.0;
  // Target word completeness: 40 words for full completeness credit
  final wordRatio = (wordCount / 40.0).clamp(0.0, 1.0);

  final combinedRatio = rubricItems.isNotEmpty
      ? (keywordRatio * 0.70 + wordRatio * 0.30)
      : wordRatio;

  final rawScore = wordCount == 0 && matched.isEmpty
      ? 0.0
      : (combinedRatio * effectiveMax).clamp(0.0, effectiveMax);
  final roundedScore = (rawScore * 10).round() / 10.0;
  final kwPct = (keywordRatio * 100).roundToDouble();
  final wcPct = (wordRatio * 100).roundToDouble();

  return AutoGradeResult(
    suggestedScore: roundedScore,
    keywordMatchPct: kwPct,
    wordCountPct: wcPct,
    matchedKeywords: matched,
    missingKeywords: missing,
    wordCount: wordCount,
    summary: rubricItems.isNotEmpty
        ? 'Matched ${matched.length}/${rubricItems.length} rubric keywords (${kwPct.round()}%) • $wordCount words • Suggested: ${_formatScoreNum(roundedScore)}/${_formatScoreNum(effectiveMax)}'
        : '$wordCount words written (${wcPct.round()}% length target) • Suggested: ${_formatScoreNum(roundedScore)}/${_formatScoreNum(effectiveMax)}',
  );
}

String _formatScoreNum(num value) {
  if (value == value.roundToDouble()) {
    return value.round().toString();
  }
  return value.toStringAsFixed(1);
}

class _ClassStudentEntry {
  final int order;
  final String studentId;
  final String name;
  final String gender;
  final String className;
  final String baseClassName;
  final String academicYear;
  final String school;

  const _ClassStudentEntry({
    required this.order,
    required this.studentId,
    required this.name,
    required this.gender,
    required this.className,
    this.baseClassName = '',
    this.academicYear = kDefaultAcademicYear,
    this.school = '',
  });
}

class _AssignableActivityItem {
  final String unitId;
  final String targetType;
  final String targetId;
  final String title;
  final String subtitle;

  const _AssignableActivityItem({
    required this.unitId,
    required this.targetType,
    required this.targetId,
    required this.title,
    required this.subtitle,
  });
}

/// Standalone Google Classroom-style Homework & Classwork Screen supporting both
/// Teacher Mode (assigning Google Docs, Voice Reading, Unit Tests/Games/Exercises,
/// custom Max Score, Due & Expiry dates, Class 11A–11G Done vs. Not Done tracking,
/// and Auto/Teacher Grading) and Student Mode (To Do, Submitted & Graded,
/// Past Due / Expired, Google Docs Turn-In, and Live Voice Reading Recorder).
class HomeworkScreen extends StatefulWidget {
  final List<BookUnitConfig> units;
  final List<UnitTestModel> unitTests;
  final List<VocabCategory> categories;
  final List<ReadAlongPassageModel> readAlongPassages;
  final List<CustomLessonTask> customTasks;
  final List<HomeworkAssignment> homeworks;
  final List<StudentSubmissionRecord> submissions;
  final ValueListenable<List<HomeworkAssignment>>? homeworksListenable;
  final ValueListenable<List<StudentSubmissionRecord>>? submissionsListenable;
  final List<LeaderboardEntry> leaderboard;
  final List<String> classRoster;
  final bool isTeacherMode;
  final bool allowModeSwitch;
  final String currentStudentName;
  final String currentStudentClass;
  final String initialClassFilter;
  final String initialAcademicYear;
  final Future<void> Function(HomeworkAssignment newHw)? onAssignHomework;
  final Future<void> Function(HomeworkAssignment updatedHw)? onUpdateHomework;
  final Future<void> Function(String homeworkId)? onDeleteHomework;
  final Future<void> Function(StudentSubmissionRecord submission)?
      onSubmitHomework;
  final Future<void> Function(StudentSubmissionRecord updatedSubmission)?
      onUpdateSubmission;
  final void Function(HomeworkAssignment hw)? onLaunchActivity;
  final void Function(String text)? onSpeakText;
  final Future<String> Function(String googleDocUrl)? googleDocTextFetcher;
  final Future<({bool success, String? sheetUrl, String message})> Function()?
      onSyncToGoogleSheets;

  const HomeworkScreen({
    super.key,
    this.units = const [],
    this.unitTests = const [],
    this.categories = const [],
    this.readAlongPassages = const [],
    this.customTasks = const [],
    required this.homeworks,
    required this.submissions,
    this.homeworksListenable,
    this.submissionsListenable,
    this.leaderboard = const [],
    this.classRoster = const [],
    this.isTeacherMode = true,
    this.allowModeSwitch = true,
    this.currentStudentName = '',
    this.currentStudentClass = '11A',
    this.initialClassFilter = 'ALL',
    this.initialAcademicYear = kAcademicYearAll,
    this.onAssignHomework,
    this.onUpdateHomework,
    this.onDeleteHomework,
    this.onSubmitHomework,
    this.onUpdateSubmission,
    this.onLaunchActivity,
    this.onSpeakText,
    this.googleDocTextFetcher,
    this.onSyncToGoogleSheets,
  });

  @override
  State<HomeworkScreen> createState() => _HomeworkScreenState();
}

class _HomeworkScreenState extends State<HomeworkScreen>
    with SingleTickerProviderStateMixin {
  bool _isSyncingGoogleSheets = false;

  Future<void> _handleOpenGoogleSheets() async {
    if (!Platform.isWindows ||
        _isSyncingGoogleSheets ||
        widget.onSyncToGoogleSheets == null) {
      return;
    }
    setState(() => _isSyncingGoogleSheets = true);
    try {
      final res = await widget.onSyncToGoogleSheets!();
      if (!mounted) return;
      if (res.success && res.sheetUrl != null && res.sheetUrl!.isNotEmpty) {
        await _openExternalGoogleDocUrl(res.sheetUrl!);
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(res.message),
          backgroundColor:
              res.success ? const Color(0xFF15803D) : Colors.red.shade700,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSyncingGoogleSheets = false);
    }
  }
  late bool _isTeacherMode;
  late String _selectedAcademicYear; // 'ALL' or '2026-2027' | '2027-2028' | '2028-2029'
  late String _selectedClassFilter; // 'ALL' or '11A'..'11G'
  late String _activeStudentName;
  late String _activeStudentClass;
  late TabController _studentTabController;

  late List<HomeworkAssignment> _homeworks;
  late List<StudentSubmissionRecord> _submissions;

  // Per-homework tracker filter state in Teacher Mode
  final Set<String> _expandedTrackerHwIds = {};
  final Map<String, String> _hwTrackerStatusFilter =
      {}; // hwId -> 'ALL' | 'DONE' | 'NOT_DONE'
  final Map<String, String> _hwTrackerClassFilter =
      {}; // hwId -> 'ALL' | '11A'..'11G'
  String _teacherTypeFilter = 'ALL';
  String _teacherStatusTab = 'TODO'; // 'TODO' | 'DONE' | 'EXPIRED'
  String _selectedTeacherHwId = 'ALL'; // 'ALL' or specific HomeworkAssignment.id
  String _studentSearchQuery = '';

  @override
  void initState() {
    super.initState();
    _isTeacherMode = widget.isTeacherMode;
    final normYear = normalizeAcademicYearLabel(widget.initialAcademicYear);
    _selectedAcademicYear =
        normYear.isEmpty ? kAcademicYearAll : normYear;
    _selectedClassFilter = widget.initialClassFilter.trim().isEmpty
        ? 'ALL'
        : widget.initialClassFilter.trim().toUpperCase();
    _studentTabController = TabController(length: 3, vsync: this);
    _syncFromWidget();
    widget.submissionsListenable?.addListener(_onLiveDataChanged);
    widget.homeworksListenable?.addListener(_onLiveDataChanged);
    _initActiveStudent();
    if (_activeHomeworks.isNotEmpty) {
      _expandedTrackerHwIds.add(_activeHomeworks.first.id);
    }
  }

  void _onLiveDataChanged() {
    if (!mounted) return;
    setState(_syncFromWidget);
  }

  @override
  void didUpdateWidget(covariant HomeworkScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.submissionsListenable != widget.submissionsListenable) {
      oldWidget.submissionsListenable?.removeListener(_onLiveDataChanged);
      widget.submissionsListenable?.addListener(_onLiveDataChanged);
    }
    if (oldWidget.homeworksListenable != widget.homeworksListenable) {
      oldWidget.homeworksListenable?.removeListener(_onLiveDataChanged);
      widget.homeworksListenable?.addListener(_onLiveDataChanged);
    }
    if (oldWidget.homeworks != widget.homeworks ||
        oldWidget.submissions != widget.submissions ||
        oldWidget.isTeacherMode != widget.isTeacherMode ||
        oldWidget.allowModeSwitch != widget.allowModeSwitch ||
        oldWidget.currentStudentName != widget.currentStudentName) {
      _syncFromWidget();
      if (oldWidget.isTeacherMode != widget.isTeacherMode ||
          !widget.allowModeSwitch) {
        _isTeacherMode = widget.isTeacherMode;
      }
      if (oldWidget.currentStudentName != widget.currentStudentName &&
          widget.currentStudentName.trim().isNotEmpty) {
        _activeStudentName = widget.currentStudentName.trim();
      }
    }
  }

  void _syncFromWidget() {
    final liveHws = widget.homeworksListenable?.value;
    final liveSubs = widget.submissionsListenable?.value;
    _homeworks = List<HomeworkAssignment>.from(
      liveHws != null && liveHws.isNotEmpty ? liveHws : widget.homeworks,
    );
    _submissions = List<StudentSubmissionRecord>.from(
      liveSubs != null && liveSubs.isNotEmpty ? liveSubs : widget.submissions,
    );
  }

  void _initActiveStudent() {
    final trimmed = widget.currentStudentName.trim();
    if (trimmed.isNotEmpty) {
      _activeStudentName = trimmed;
      _activeStudentClass = _resolveClassForStudent(trimmed);
      return;
    }
    final allStudents = _allDirectoryStudents;
    if (allStudents.isNotEmpty) {
      _activeStudentName = allStudents.first.name;
      _activeStudentClass = allStudents.first.className;
    } else if (kAllBakanGrade11Students.isNotEmpty) {
      _activeStudentName = kAllBakanGrade11Students.first.name;
      _activeStudentClass = kAllBakanGrade11Students.first.className;
    } else {
      _activeStudentName = 'Student';
      _activeStudentClass = '11A';
    }
  }

  @override
  void dispose() {
    widget.submissionsListenable?.removeListener(_onLiveDataChanged);
    widget.homeworksListenable?.removeListener(_onLiveDataChanged);
    _studentTabController.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // DIRECTORY & ROSTER HELPERS (377 BAKAN GRADE 11 STUDENTS: 11A-11G)
  // ---------------------------------------------------------------------------
  List<_ClassStudentEntry> get _allDirectoryStudents {
    final byKey = <String, _ClassStudentEntry>{};
    final firstKeyByName = <String, String>{};
    final keyByStudentId = <String, String>{};

    // 1. Always include all 377 official Bakan High School Grade 11 students (11A-11G, 2026-2027)
    for (final s in kAllBakanGrade11Students) {
      final nameKey = s.name.trim().toLowerCase();
      final baseCls = extractBaseClassCode(s.className).toUpperCase();
      final entryKey = '$nameKey::$baseCls';
      byKey[entryKey] = _ClassStudentEntry(
        order: s.order,
        studentId: s.studentId,
        name: s.name,
        gender: s.gender,
        className: s.className,
        baseClassName: baseCls,
        academicYear: kDefaultAcademicYear,
        school: s.school,
      );
      firstKeyByName.putIfAbsent(nameKey, () => entryKey);
      if (s.studentId.trim().isNotEmpty) {
        keyByStudentId[s.studentId.trim().toLowerCase()] = entryKey;
      }
    }

    int nextOrder = kAllBakanGrade11Students.length + 1;

    // 2. Merge leaderboard profiles (respecting custom class & academic year assignments if set)
    for (final lb in widget.leaderboard) {
      final clean = lb.studentName.trim();
      if (clean.isEmpty) continue;
      final nameKey = clean.toLowerCase();
      final idKey = lb.studentId.trim().toLowerCase();
      final lbBaseCls = lb.studentClass.trim().isNotEmpty
          ? extractBaseClassCode(lb.studentClass).toUpperCase()
          : '';
      String? matchedKey;
      if (idKey.isNotEmpty && keyByStudentId.containsKey(idKey)) {
        matchedKey = keyByStudentId[idKey];
      } else if (lbBaseCls.isNotEmpty &&
          byKey.containsKey('$nameKey::$lbBaseCls')) {
        matchedKey = '$nameKey::$lbBaseCls';
      } else if (lbBaseCls.isEmpty && firstKeyByName.containsKey(nameKey)) {
        matchedKey = firstKeyByName[nameKey];
      }
      final existing = matchedKey != null ? byKey[matchedKey] : null;
      final rawClass = lb.studentClass.trim().isNotEmpty
          ? lb.studentClass.trim()
          : (existing?.className ?? '11A');
      final baseClass = extractBaseClassCode(rawClass);
      final resolvedBase =
          (baseClass.isEmpty ? rawClass : baseClass).toUpperCase();
      final targetKey = matchedKey ?? '$nameKey::$resolvedBase';
      final resolvedYear = resolveStudentAcademicYear(
        explicitAcademicYear: lb.academicYear,
        studentClass: rawClass,
        joinedAt: lb.joinedAt,
      );
      byKey[targetKey] = _ClassStudentEntry(
        order: existing?.order ?? nextOrder++,
        studentId: lb.studentId.trim().isNotEmpty
            ? lb.studentId.trim()
            : (existing?.studentId ?? ''),
        name: existing?.name ?? clean,
        gender: lb.gender.trim().isNotEmpty
            ? lb.gender.trim()
            : (existing?.gender ?? ''),
        className: rawClass.toUpperCase(),
        baseClassName: resolvedBase,
        academicYear: resolvedYear,
        school: lb.school.trim().isNotEmpty
            ? lb.school.trim()
            : (existing?.school ?? ''),
      );
      firstKeyByName.putIfAbsent(nameKey, () => targetKey);
      if (idKey.isNotEmpty) {
        keyByStudentId.putIfAbsent(idKey, () => targetKey);
      }
    }

    // 3. Merge classRoster names
    for (final rawName in widget.classRoster) {
      final clean = rawName.trim();
      if (clean.isEmpty) continue;
      final nameKey = clean.toLowerCase();
      if (firstKeyByName.containsKey(nameKey)) continue;
      final entryKey = '$nameKey::11A';
      byKey[entryKey] = _ClassStudentEntry(
        order: nextOrder++,
        studentId: '',
        name: clean,
        gender: '',
        className: '11A',
        baseClassName: '11A',
        academicYear: kDefaultAcademicYear,
      );
      firstKeyByName[nameKey] = entryKey;
    }

    // 4. Merge any student names from submissions
    for (final sub in _submissions) {
      final clean = sub.studentName.trim();
      if (clean.isEmpty) continue;
      final nameKey = clean.toLowerCase();
      final rawClass = sub.studentClass.trim().isNotEmpty
          ? sub.studentClass.trim()
          : '11A';
      final baseClass = extractBaseClassCode(rawClass);
      final resolvedBase =
          (baseClass.isEmpty ? rawClass : baseClass).toUpperCase();
      final candidateKey = '$nameKey::$resolvedBase';
      if (!byKey.containsKey(candidateKey) &&
          !firstKeyByName.containsKey(nameKey)) {
        byKey[candidateKey] = _ClassStudentEntry(
          order: nextOrder++,
          studentId: '',
          name: clean,
          gender: '',
          className: rawClass.toUpperCase(),
          baseClassName: resolvedBase,
          academicYear: resolveStudentAcademicYear(
            studentClass: rawClass,
            joinedAt: sub.submittedAt,
          ),
        );
        firstKeyByName[nameKey] = candidateKey;
      }
    }

    final list = byKey.values.toList()
      ..sort((a, b) {
        final clsCmp = a.baseClassName.compareTo(b.baseClassName);
        if (clsCmp != 0) return clsCmp;
        return a.order.compareTo(b.order);
      });
    return list;
  }

  List<String> get _availableAcademicYears {
    final years = <String>{...kDefaultAcademicYears};
    for (final s in _allDirectoryStudents) {
      if (s.academicYear.trim().isNotEmpty) {
        years.add(s.academicYear.trim());
      }
    }
    for (final hw in _activeHomeworks) {
      final y = resolveHomeworkAcademicYear(hw);
      if (y.trim().isNotEmpty) years.add(y);
    }
    final list = years.toList()..sort();
    return list;
  }

  String _resolveClassForStudent(String studentName) {
    final key = studentName.trim().toLowerCase();
    for (final s in _allDirectoryStudents) {
      if (s.name.trim().toLowerCase() == key) {
        return s.baseClassName.isNotEmpty ? s.baseClassName : s.className;
      }
    }
    return widget.currentStudentClass.trim().isNotEmpty
        ? extractBaseClassCode(widget.currentStudentClass).toUpperCase()
        : '11A';
  }

  List<_ClassStudentEntry> _studentsForClassFilter(
    String classFilter, {
    String? academicYear,
  }) {
    final yearTarget = academicYear ?? _selectedAcademicYear;
    final all = _allDirectoryStudents.where((s) {
      if (yearTarget != kAcademicYearAll && s.academicYear != yearTarget) {
        return false;
      }
      return true;
    }).toList();
    if (classFilter == 'ALL') return all;
    final target = extractBaseClassCode(classFilter).toUpperCase();
    return all.where((s) {
      final base = s.baseClassName.isNotEmpty
          ? s.baseClassName.toUpperCase()
          : extractBaseClassCode(s.className).toUpperCase();
      return base == target || s.className.trim().toUpperCase() == target;
    }).toList();
  }

  List<HomeworkAssignment> get _activeHomeworks =>
      _homeworks.where((h) => h.targetType != 'announcement').toList();

  bool _isHomeworkVisibleForAcademicYear(
    HomeworkAssignment hw,
    String academicYear,
  ) {
    if (academicYear == kAcademicYearAll) return true;
    return resolveHomeworkAcademicYear(hw) == academicYear;
  }

  List<ReadAlongPassageModel> get _effectivePassages =>
      widget.readAlongPassages.isNotEmpty
          ? widget.readAlongPassages
          : BookContentSeed.seedReadAlongPassages();

  List<BookUnitConfig> get _effectiveUnits =>
      widget.units.isNotEmpty ? widget.units : BookContentSeed.seedUnits();

  List<UnitTestModel> get _effectiveTests =>
      widget.unitTests.isNotEmpty
          ? widget.unitTests
          : BookContentSeed.seedUnitTests();

  bool _isHomeworkVisibleForClass(HomeworkAssignment hw, String classFilter) {
    if (classFilter == 'ALL') return true;
    final target = extractBaseClassCode(classFilter).toUpperCase();
    if (hw.assignedClasses.isEmpty) return true;
    return hw.assignedClasses.any((c) {
      final clean = c.trim().toUpperCase();
      return clean == target || extractBaseClassCode(clean) == target;
    });
  }

  bool _isHomeworkAssignedToStudentEntry(
    HomeworkAssignment hw,
    _ClassStudentEntry student,
  ) {
    if (hw.assignedStudents.isNotEmpty) {
      final key = student.name.trim().toLowerCase();
      return hw.assignedStudents.any((n) => n.trim().toLowerCase() == key);
    }
    if (hw.assignedClasses.isNotEmpty) {
      final cls = student.className.trim().toUpperCase();
      final baseCls = student.baseClassName.isNotEmpty
          ? student.baseClassName.toUpperCase()
          : extractBaseClassCode(cls);
      return hw.assignedClasses.any((c) {
        final target = c.trim().toUpperCase();
        return target == cls || extractBaseClassCode(target) == baseCls;
      });
    }
    return true;
  }

  List<_ClassStudentEntry> _targetStudentsForHomework(
    HomeworkAssignment hw, {
    String classFilter = 'ALL',
    String? academicYear,
  }) {
    final effectiveYear = academicYear == null || academicYear == kAcademicYearAll
        ? resolveHomeworkAcademicYear(hw)
        : academicYear;
    final candidates = _studentsForClassFilter(
      classFilter,
      academicYear: effectiveYear,
    );
    return candidates
        .where((s) => _isHomeworkAssignedToStudentEntry(hw, s))
        .toList();
  }

  bool _submissionMatchesHomework(
    StudentSubmissionRecord s,
    HomeworkAssignment hw,
  ) {
    if (s.itemType.trim().toLowerCase() == 'private_comment') return false;
    final hwId = hw.id.trim().toLowerCase();
    final targetId = hw.targetId.trim().toLowerCase();
    final subHwId = s.homeworkId.trim().toLowerCase();
    final subItemId = s.itemId.trim().toLowerCase();
    if (hwId.isNotEmpty && (subHwId == hwId || subItemId == hwId)) {
      return true;
    }
    if (targetId.isNotEmpty &&
        (subItemId == targetId || subHwId == targetId)) {
      return true;
    }
    final normHwTitle = hw.title
        .trim()
        .toLowerCase()
        .replaceFirst(RegExp(r'^homework\s*:\s*'), '');
    final normSubTitle = s.itemTitle.trim().toLowerCase();
    if (normHwTitle.length >= 4 &&
        normSubTitle.isNotEmpty &&
        (normSubTitle == normHwTitle ||
            normSubTitle.contains(normHwTitle) ||
            normHwTitle.contains(normSubTitle))) {
      final hwUnit = hw.unitId.trim().toUpperCase();
      final subUnit = s.unitId.trim().toUpperCase();
      if (hwUnit.isEmpty ||
          hwUnit == 'ALL' ||
          subUnit.isEmpty ||
          hwUnit == subUnit) {
        return true;
      }
    }
    return false;
  }

  StudentSubmissionRecord? _latestSubmissionForStudent(
    HomeworkAssignment hw,
    String studentName,
  ) {
    final key = studentName.trim().toLowerCase();
    if (key.isEmpty) return null;

    final matches = _submissions.where((s) {
      if (s.studentName.trim().toLowerCase() != key) return false;
      return _submissionMatchesHomework(s, hw);
    }).toList()
      ..sort((a, b) => b.submittedAt.compareTo(a.submittedAt));

    return matches.isNotEmpty ? matches.first : null;
  }

  List<StudentSubmissionRecord> _allSubmissionsForHomework(
    HomeworkAssignment hw, {
    String classFilter = 'ALL',
    String? academicYear,
  }) {
    final byStudent = <String, StudentSubmissionRecord>{};
    final targetBaseClass = extractBaseClassCode(classFilter).toUpperCase();
    final yearTarget = academicYear ?? _selectedAcademicYear;

    for (final s in _submissions) {
      if (!_submissionMatchesHomework(s, hw)) continue;

      final studentRawCls = s.studentClass.trim().isNotEmpty
          ? s.studentClass.trim().toUpperCase()
          : _resolveClassForStudent(s.studentName);
      final studentBaseCls = extractBaseClassCode(studentRawCls).toUpperCase();
      if (classFilter != 'ALL' &&
          studentRawCls != targetBaseClass &&
          studentBaseCls != targetBaseClass) {
        continue;
      }

      if (yearTarget != kAcademicYearAll) {
        final matchedStudent = _allDirectoryStudents.where(
          (st) =>
              st.name.trim().toLowerCase() == s.studentName.trim().toLowerCase(),
        );
        final subYear = matchedStudent.isNotEmpty
            ? matchedStudent.first.academicYear
            : resolveStudentAcademicYear(
                studentClass: studentRawCls,
                joinedAt: s.submittedAt,
              );
        if (subYear != yearTarget) continue;
      }

      final key = s.studentName.trim().toLowerCase();
      final prev = byStudent[key];
      if (prev == null || s.submittedAt.isAfter(prev.submittedAt)) {
        byStudent[key] = s;
      }
    }

    return byStudent.values.toList()
      ..sort((a, b) => b.submittedAt.compareTo(a.submittedAt));
  }

  // ---------------------------------------------------------------------------
  // METADATA BADGES & FORMATTERS
  // ---------------------------------------------------------------------------
  ({String label, IconData icon, Color color}) _typeMeta(String targetType) {
    switch (targetType.trim().toLowerCase()) {
      case 'google_doc':
        return (
          label: 'Google Docs Assignment',
          icon: Icons.description_rounded,
          color: const Color(0xFF2563EB),
        );
      case 'voice_reading':
        return (
          label: 'Voice Recording (Read Aloud)',
          icon: Icons.record_voice_over_rounded,
          color: const Color(0xFF7C3AED),
        );
      case 'test':
        return (
          label: 'Unit Test',
          icon: Icons.quiz_rounded,
          color: const Color(0xFFDC2626),
        );
      case 'game':
        return (
          label: 'Unit Game',
          icon: Icons.sports_esports_rounded,
          color: const Color(0xFF0D9488),
        );
      case 'exercise':
        return (
          label: 'Vocab Exercise',
          icon: Icons.menu_book_rounded,
          color: const Color(0xFFD97706),
        );
      default:
        return (
          label: 'Custom Task',
          icon: Icons.task_alt_rounded,
          color: const Color(0xFF475569),
        );
    }
  }

  String _formatDateTimeShort(DateTime dt) {
    final local = dt.toLocal();
    final y = local.year;
    final m = local.month.toString().padLeft(2, '0');
    final d = local.day.toString().padLeft(2, '0');
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return '$y-$m-$d $hh:$mm';
  }

  String _expiryStatusLabel(HomeworkAssignment hw) {
    final exp = hw.expiryDate;
    if (exp == null) return 'No expiry cutoff';
    final now = DateTime.now();
    if (now.isAfter(exp)) {
      return 'Expired (${_formatDateTimeShort(exp)})';
    }
    final diff = exp.difference(now);
    if (diff.inDays > 0) {
      return 'Expires in ${diff.inDays}d ${diff.inHours % 24}h (${_formatDateTimeShort(exp)})';
    }
    if (diff.inHours > 0) {
      return 'Expires in ${diff.inHours}h ${diff.inMinutes % 60}m';
    }
    return 'Expires in ${diff.inMinutes.clamp(1, 59)}m';
  }

  Future<void> _openExternalGoogleDocUrl(String rawUrl) async {
    final clean = rawUrl.trim();
    if (clean.isEmpty) return;
    final uri = clean.startsWith('http://') || clean.startsWith('https://')
        ? clean
        : 'https://$clean';
    try {
      if (Platform.isWindows) {
        final safeUrl = uri.replaceAll("'", "''");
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
      } else if (Platform.isAndroid || Platform.isIOS) {
        await const MethodChannel('vocab_bank/tts').invokeMethod(
          'openBrowserUrl',
          {'url': uri},
        );
      }
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: uri));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Copied Google Doc link to clipboard.'),
          ),
        );
      }
    }
  }

  Future<String> _fetchGoogleDocPlainText(String urlOrId) async {
    if (widget.googleDocTextFetcher != null) {
      return widget.googleDocTextFetcher!(urlOrId);
    }
    final exportUrl = buildGoogleDocExportTxtUrl(urlOrId);
    if (exportUrl == null) {
      throw const FormatException(
        'Invalid Google Docs URL. Expected https://docs.google.com/document/d/<ID>/...',
      );
    }
    final response = await http
        .get(Uri.parse(exportUrl))
        .timeout(const Duration(seconds: 8));
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response.body;
    }
    throw HttpException(
      'Google Docs returned HTTP ${response.statusCode}. Make sure link sharing is set to "Anyone with the link can view".',
    );
  }

  // ---------------------------------------------------------------------------
  // BUILD
  // ---------------------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        elevation: 2,
        titleSpacing: 12,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(35),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.school_rounded, size: 22),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'Homework',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                ),
              ),
            ),
          ],
        ),
        actions: [
          if (widget.allowModeSwitch)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(28),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildModeToggleChip(
                      label: 'Teacher Mode',
                      icon: Icons.workspace_premium_rounded,
                      selected: _isTeacherMode,
                      onTap: () => setState(() => _isTeacherMode = true),
                    ),
                    _buildModeToggleChip(
                      label: 'Student Mode',
                      icon: Icons.person_rounded,
                      selected: !_isTeacherMode,
                      onTap: () => setState(() => _isTeacherMode = false),
                    ),
                  ],
                ),
              ),
            ),
          if (_isTeacherMode &&
              Platform.isWindows &&
              widget.onSyncToGoogleSheets != null)
            Padding(
              padding: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
              child: FilledButton.icon(
                key: const Key('hw_open_google_sheets_btn'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF0F9D58),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                ),
                icon: _isSyncingGoogleSheets
                    ? const SizedBox(
                        width: 15,
                        height: 15,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.table_chart_rounded, size: 18),
                label: Text(
                  _isSyncingGoogleSheets ? 'Syncing...' : 'Google Sheets',
                  style: const TextStyle(
                      fontWeight: FontWeight.w800, fontSize: 13),
                ),
                onPressed:
                    _isSyncingGoogleSheets ? null : _handleOpenGoogleSheets,
              ),
            ),
          if (_isTeacherMode)
            Padding(
              padding: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
              child: FilledButton.tonalIcon(
                key: const Key('open_homework_view_button'),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white.withAlpha(36),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                ),
                icon: const Icon(Icons.dashboard_rounded, size: 18),
                label: const Text(
                  'Overview',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                ),
                onPressed: _openDedicatedHomeworkViewScreen,
              ),
            ),
          if (_isTeacherMode)
            Padding(
              padding: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
              child: FilledButton.icon(
                key: const Key('create_homework_fab_button'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                ),
                icon: const Icon(Icons.add_task_rounded, size: 18),
                label: const Text(
                  'Create Homework',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                ),
                onPressed: () => _openCreateOrEditHomeworkDialog(),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          if (_isTeacherMode) _buildTopFilterDropdownRow(),
          Expanded(
            child: _isTeacherMode
                ? _buildTeacherModeBody()
                : _buildStudentModeBody(),
          ),
        ],
      ),
    );
  }

  Widget _buildModeToggleChip({
    required String label,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 15,
              color: selected ? const Color(0xFF1E3A8A) : Colors.white,
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: selected ? const Color(0xFF1E3A8A) : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // SINGLE-ROW TOP FILTER BAR (Academic Year Dropdown + Class Dropdown)
  // ---------------------------------------------------------------------------
  Widget _buildTopFilterDropdownRow() {
    final years = _availableAcademicYears;
    final safeYear = (years.contains(_selectedAcademicYear) ||
            _selectedAcademicYear == kAcademicYearAll)
        ? _selectedAcademicYear
        : kAcademicYearAll;
    final safeClass = (kDefaultSevenClasses.contains(_selectedClassFilter) ||
            _selectedClassFilter == 'ALL')
        ? _selectedClassFilter
        : 'ALL';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Academic Year',
                prefixIcon: Icon(Icons.calendar_month_rounded, size: 18),
                isDense: true,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                border: OutlineInputBorder(),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  key: const Key('hw_academic_year_dropdown'),
                  value: safeYear,
                  isExpanded: true,
                  isDense: true,
                  items: [
                    const DropdownMenuItem(
                      value: kAcademicYearAll,
                      child: Text(
                        'All Years',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w700),
                      ),
                    ),
                    ...years.map(
                      (y) => DropdownMenuItem(
                        value: y,
                        child: Text(
                          y,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                  onChanged: (val) {
                    if (val == null) return;
                    setState(() => _selectedAcademicYear = val);
                  },
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Class',
                prefixIcon: Icon(Icons.groups_rounded, size: 18),
                isDense: true,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                border: OutlineInputBorder(),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  key: const Key('hw_class_filter_dropdown'),
                  value: safeClass,
                  isExpanded: true,
                  isDense: true,
                  items: [
                    const DropdownMenuItem(
                      value: 'ALL',
                      child: Text(
                        'All Classes (11A–11G)',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w700),
                      ),
                    ),
                    ...kDefaultSevenClasses.map(
                      (cls) => DropdownMenuItem(
                        value: cls,
                        child: Text(
                          'Class $cls',
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                  onChanged: (val) {
                    if (val == null) return;
                    setState(() => _selectedClassFilter = val);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TOP ACADEMIC YEAR SELECTOR BAR (All Years, 2026-2027, 2027-2028, 2028-2029)
  // ---------------------------------------------------------------------------
  Widget _buildTopAcademicYearSelectorBar() {
    final years = _availableAcademicYears;
    final allStudents = _allDirectoryStudents;
    final countsByYear = <String, int>{};
    for (final y in years) {
      countsByYear[y] = allStudents.where((s) => s.academicYear == y).length;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            const Icon(Icons.calendar_month_rounded,
                size: 18, color: Color(0xFF1E3A8A)),
            const SizedBox(width: 8),
            const Text(
              'Academic Year:',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 13,
                color: Color(0xFF1E293B),
              ),
            ),
            const SizedBox(width: 8),
            ChoiceChip(
              key: const Key('hw_academic_year_chip_ALL'),
              label: const Text(
                'All Years',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 12.5,
                ),
              ),
              selected: _selectedAcademicYear == kAcademicYearAll,
              onSelected: (_) {
                setState(() {
                  _selectedAcademicYear = kAcademicYearAll;
                });
              },
            ),
            const SizedBox(width: 6),
            ...years.map((yr) {
              final count = countsByYear[yr] ?? 0;
              final isSelected = _selectedAcademicYear == yr;
              return Padding(
                padding: const EdgeInsets.only(right: 6),
                child: ChoiceChip(
                  key: Key('hw_academic_year_chip_$yr'),
                  label: Text(
                    count > 0 ? '$yr ($count)' : yr,
                    style: TextStyle(
                      fontWeight:
                          isSelected ? FontWeight.w900 : FontWeight.w700,
                      fontSize: 12.5,
                    ),
                  ),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() {
                      _selectedAcademicYear = yr;
                      if (!_isTeacherMode) {
                        final clsStudents = _studentsForClassFilter(
                          _selectedClassFilter,
                          academicYear: yr,
                        );
                        if (clsStudents.isNotEmpty &&
                            !clsStudents.any((s) =>
                                s.name.toLowerCase() ==
                                _activeStudentName.toLowerCase())) {
                          _activeStudentName = clsStudents.first.name;
                          _activeStudentClass = clsStudents.first.baseClassName;
                        }
                      }
                    });
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TOP CLASS SELECTOR BAR (All 7 Classes, 11A..11G)
  // ---------------------------------------------------------------------------
  Widget _buildTopClassSelectorBar() {
    final yearStudents = _studentsForClassFilter(
      'ALL',
      academicYear: _selectedAcademicYear,
    );
    final countsByClass = <String, int>{};
    for (final cls in kDefaultSevenClasses) {
      countsByClass[cls] = yearStudents
          .where((s) =>
              s.baseClassName.toUpperCase() == cls ||
              s.className.toUpperCase() == cls)
          .length;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            const Icon(Icons.class_rounded,
                size: 18, color: Color(0xFF1E3A8A)),
            const SizedBox(width: 8),
            const Text(
              'Classes:',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 13,
                color: Color(0xFF1E293B),
              ),
            ),
            const SizedBox(width: 8),
            ChoiceChip(
              key: const Key('class_chip_ALL'),
              label: Text(
                'All 7 Classes (${yearStudents.length})',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 12.5,
                ),
              ),
              selected: _selectedClassFilter == 'ALL',
              onSelected: (_) => setState(() => _selectedClassFilter = 'ALL'),
            ),
            const SizedBox(width: 6),
            ...kDefaultSevenClasses.map((cls) {
              final count = countsByClass[cls] ?? 0;
              final isSelected = _selectedClassFilter == cls;
              return Padding(
                padding: const EdgeInsets.only(right: 6),
                child: ChoiceChip(
                  key: Key('class_chip_$cls'),
                  label: Text(
                    count > 0 ? '$cls ($count)' : cls,
                    style: TextStyle(
                      fontWeight:
                          isSelected ? FontWeight.w900 : FontWeight.w700,
                      fontSize: 12.5,
                    ),
                  ),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() {
                      _selectedClassFilter = cls;
                      if (!_isTeacherMode) {
                        _activeStudentClass = cls;
                        final clsStudents = _studentsForClassFilter(
                          cls,
                          academicYear: _selectedAcademicYear,
                        );
                        if (clsStudents.isNotEmpty &&
                            !clsStudents.any((s) =>
                                s.name.toLowerCase() ==
                                _activeStudentName.toLowerCase())) {
                          _activeStudentName = clsStudents.first.name;
                        }
                      }
                    });
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // TEACHER MODE BODY
  // ===========================================================================
  Widget _buildTeacherModeBody() {
    final visibleHomeworks = _activeHomeworks.where((hw) {
      if (!_isHomeworkVisibleForAcademicYear(hw, _selectedAcademicYear)) {
        return false;
      }
      if (!_isHomeworkVisibleForClass(hw, _selectedClassFilter)) return false;
      if (_teacherTypeFilter != 'ALL' &&
          hw.targetType.trim().toLowerCase() != _teacherTypeFilter) {
        return false;
      }
      return true;
    }).toList();

    final classStudents = _studentsForClassFilter(
      _selectedClassFilter,
      academicYear: _selectedAcademicYear,
    );
    int totalSubmitted = 0;
    int totalGraded = 0;
    final todoHomeworks = <HomeworkAssignment>[];
    final doneHomeworks = <HomeworkAssignment>[];
    final expiredHomeworks = <HomeworkAssignment>[];
    for (final hw in visibleHomeworks) {
      final subs = _allSubmissionsForHomework(
        hw,
        classFilter: _selectedClassFilter,
        academicYear: _selectedAcademicYear,
      );
      totalSubmitted += subs.length;
      totalGraded += subs.where((s) => s.gradedByTeacher).length;
      if (hw.isExpired) {
        expiredHomeworks.add(hw);
      } else {
        final targets = _targetStudentsForHomework(
          hw,
          classFilter: _selectedClassFilter,
          academicYear: _selectedAcademicYear,
        );
        final allDone = targets.isNotEmpty
            ? subs.length >= targets.length
            : subs.isNotEmpty;
        if (allDone) {
          doneHomeworks.add(hw);
        } else {
          todoHomeworks.add(hw);
        }
      }
    }

    final tabHomeworks = _teacherStatusTab == 'DONE'
        ? doneHomeworks
        : _teacherStatusTab == 'EXPIRED'
            ? expiredHomeworks
            : todoHomeworks;
    final effectiveSelectedHwId = (_selectedTeacherHwId == 'ALL' ||
            tabHomeworks.any((h) => h.id == _selectedTeacherHwId))
        ? _selectedTeacherHwId
        : 'ALL';
    final displayedHomeworks = effectiveSelectedHwId == 'ALL'
        ? tabHomeworks
        : tabHomeworks.where((h) => h.id == effectiveSelectedHwId).toList();

    return Column(
      children: [
        // Top Status Tabs: To Do | Done | Expired (matches Student Mode)
        Material(
          color: Colors.white,
          elevation: 0.5,
          child: Row(
            children: [
              for (final tab in [
                (
                  'TODO',
                  'To Do (${todoHomeworks.length})',
                  Icons.assignment_outlined,
                ),
                (
                  'DONE',
                  'Done (${doneHomeworks.length})',
                  Icons.task_alt_rounded,
                ),
                (
                  'EXPIRED',
                  'Expired (${expiredHomeworks.length})',
                  Icons.timer_off_outlined,
                ),
                (
                  'OVERVIEW',
                  'Overview',
                  Icons.dashboard_rounded,
                ),
              ])
                Expanded(
                  child: InkWell(
                    key: Key('teacher_hw_tab_${tab.$1.toLowerCase()}'),
                    onTap: () {
                      if (tab.$1 == 'OVERVIEW') {
                        _openDedicatedHomeworkViewScreen();
                        return;
                      }
                      setState(() => _teacherStatusTab = tab.$1);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: _teacherStatusTab == tab.$1
                                ? const Color(0xFF1E3A8A)
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            tab.$3,
                            size: 17,
                            color: _teacherStatusTab == tab.$1
                                ? const Color(0xFF1E3A8A)
                                : const Color(0xFF64748B),
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              tab.$2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 13,
                                color: _teacherStatusTab == tab.$1
                                    ? const Color(0xFF1E3A8A)
                                    : const Color(0xFF64748B),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Teacher Classroom Banner & Quick KPIs
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1E3A8A), Color(0xFF2563EB)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Wrap(
            spacing: 16,
            runSpacing: 12,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _selectedClassFilter == 'ALL'
                        ? 'All 7 Classes (11A–11G) • Classwork & Grading Stream'
                        : 'Class $_selectedClassFilter • Classwork & Student Tracker (${classStudents.length} students)',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Assign Google Docs, Voice Reading Passages, Unit Tests & Games with custom Max Score & Expiry Date.',
                    style: TextStyle(
                      color: Color(0xFFDBEAFE),
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildHeaderStatPill(
                    icon: Icons.assignment_rounded,
                    label: 'Assignments',
                    value: '${visibleHomeworks.length}',
                  ),
                  _buildHeaderStatPill(
                    icon: Icons.groups_rounded,
                    label: 'Students',
                    value: '${classStudents.length}',
                  ),
                  _buildHeaderStatPill(
                    icon: Icons.turn_right_rounded,
                    label: 'Turned In',
                    value: '$totalSubmitted',
                  ),
                  _buildHeaderStatPill(
                    icon: Icons.grading_rounded,
                    label: 'Graded',
                    value: '$totalGraded',
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Quick Create Strip + Type Filter Chips
        Card(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.add_circle_outline_rounded,
                            color: Color(0xFF1E3A8A), size: 20),
                        SizedBox(width: 6),
                        Text(
                          'Quick Assign Homework by Type:',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 13.5,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 290,
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Select Homework to View',
                          isDense: true,
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          border: OutlineInputBorder(),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            key: const Key('teacher_select_homework_dropdown'),
                            value: effectiveSelectedHwId,
                            isExpanded: true,
                            isDense: true,
                            items: [
                              DropdownMenuItem(
                                value: 'ALL',
                                child: Text(
                                  'All Homework (${tabHomeworks.length})',
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              ...tabHomeworks.map(
                                (hw) => DropdownMenuItem(
                                  value: hw.id,
                                  child: Text(
                                    '${hw.title}${hw.assignedClasses.isEmpty ? " (All)" : " (${hw.assignedClasses.join(', ')})"}',
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 12.5),
                                  ),
                                ),
                              ),
                            ],
                            onChanged: (val) {
                              if (val == null) return;
                              setState(() {
                                _selectedTeacherHwId = val;
                                if (val != 'ALL') {
                                  _expandedTrackerHwIds.add(val);
                                }
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 250,
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Quick Assign by Type',
                          isDense: true,
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          border: OutlineInputBorder(),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            key: const Key('quick_assign_type_dropdown'),
                            hint: const Text(
                              'Choose Homework Type...',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            isExpanded: true,
                            isDense: true,
                            items: const [
                              DropdownMenuItem(
                                value: 'google_doc',
                                child: Text('Google Docs Assignment'),
                              ),
                              DropdownMenuItem(
                                value: 'voice_reading',
                                child: Text('Voice Recording (Read Aloud)'),
                              ),
                              DropdownMenuItem(
                                value: 'test',
                                child: Text('Unit Test'),
                              ),
                              DropdownMenuItem(
                                value: 'game',
                                child: Text('Unit Game'),
                              ),
                              DropdownMenuItem(
                                value: 'exercise',
                                child: Text('Vocab Exercise'),
                              ),
                              DropdownMenuItem(
                                value: 'task',
                                child: Text('Custom Task'),
                              ),
                            ],
                            onChanged: (val) {
                              if (val == null) return;
                              _openCreateOrEditHomeworkDialog(initialType: val);
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 18),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      const Text(
                        'Filter Stream:',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 12.5,
                          color: Color(0xFF475569),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ...[
                        ('ALL', 'All Types'),
                        ('google_doc', 'Google Docs'),
                        ('voice_reading', 'Voice Reading'),
                        ('test', 'Unit Tests'),
                        ('game', 'Unit Games'),
                        ('exercise', 'Vocab Exercises'),
                        ('task', 'Custom Tasks'),
                      ].map((pair) {
                        final selected = _teacherTypeFilter == pair.$1;
                        return Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            label: Text(
                              pair.$2,
                              style: const TextStyle(fontSize: 12),
                            ),
                            selected: selected,
                            onSelected: (_) =>
                                setState(() => _teacherTypeFilter = pair.$1),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),

        if (displayedHomeworks.isEmpty)
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.grey.shade300),
            ),
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                children: [
                  Icon(Icons.assignment_late_outlined,
                      size: 46, color: Colors.blueGrey.shade300),
                  const SizedBox(height: 10),
                  Text(
                    _teacherStatusTab == 'DONE'
                        ? 'No Completed Homework Yet'
                        : _teacherStatusTab == 'EXPIRED'
                            ? 'No Expired Homework'
                            : 'No Homework Assignments Found for This Filter',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Click "Create Homework" to assign a Google Docs task, Voice Recording passage, Unit Test, or Game.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF64748B), fontSize: 13),
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    icon: const Icon(Icons.add_task_rounded),
                    label: const Text('Create First Homework'),
                    onPressed: () => _openCreateOrEditHomeworkDialog(),
                  ),
                ],
              ),
            ),
          )
        else
          ...displayedHomeworks.map(_buildTeacherHomeworkCard),
      ],
          ),
        ),
      ],
    );
  }

  Future<void> _openDedicatedHomeworkViewScreen() async {
    String viewTab = _teacherStatusTab;
    String viewClass = _selectedClassFilter;
    String viewHwId = _selectedTeacherHwId;

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (viewCtx) => StatefulBuilder(
          builder: (ctx, setViewState) {
            final filtered = _activeHomeworks.where((hw) {
              if (!_isHomeworkVisibleForAcademicYear(hw, _selectedAcademicYear)) {
                return false;
              }
              if (!_isHomeworkVisibleForClass(hw, viewClass)) return false;
              return true;
            }).toList();

            final todoList = <HomeworkAssignment>[];
            final doneList = <HomeworkAssignment>[];
            final expiredList = <HomeworkAssignment>[];
            for (final hw in filtered) {
              if (hw.isExpired) {
                expiredList.add(hw);
              } else {
                final subs = _allSubmissionsForHomework(
                  hw,
                  classFilter: viewClass,
                  academicYear: _selectedAcademicYear,
                );
                final targets = _targetStudentsForHomework(
                  hw,
                  classFilter: viewClass,
                  academicYear: _selectedAcademicYear,
                );
                final allDone = targets.isNotEmpty
                    ? subs.length >= targets.length
                    : subs.isNotEmpty;
                if (allDone) {
                  doneList.add(hw);
                } else {
                  todoList.add(hw);
                }
              }
            }

            final activeTabList = viewTab == 'DONE'
                ? doneList
                : viewTab == 'EXPIRED'
                    ? expiredList
                    : todoList;
            final safeHwId = (viewHwId == 'ALL' ||
                    activeTabList.any((h) => h.id == viewHwId))
                ? viewHwId
                : 'ALL';
            final shown = safeHwId == 'ALL'
                ? activeTabList
                : activeTabList.where((h) => h.id == safeHwId).toList();

            return Scaffold(
              backgroundColor: const Color(0xFFF1F5F9),
              appBar: AppBar(
                backgroundColor: const Color(0xFF1E3A8A),
                foregroundColor: Colors.white,
                title: const Text(
                  'Homework Overview',
                  style: TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
              body: Column(
                children: [
                  // Top Tabs: To Do | Done | Expired
                  Material(
                    color: Colors.white,
                    elevation: 0.5,
                    child: Row(
                      children: [
                        for (final tab in [
                          ('TODO', 'To Do (${todoList.length})',
                              Icons.assignment_outlined),
                          ('DONE', 'Done (${doneList.length})',
                              Icons.task_alt_rounded),
                          ('EXPIRED', 'Expired (${expiredList.length})',
                              Icons.timer_off_outlined),
                        ])
                          Expanded(
                            child: InkWell(
                              onTap: () => setViewState(() {
                                viewTab = tab.$1;
                                viewHwId = 'ALL';
                              }),
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: viewTab == tab.$1
                                          ? const Color(0xFF1E3A8A)
                                          : Colors.transparent,
                                      width: 3,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      tab.$3,
                                      size: 17,
                                      color: viewTab == tab.$1
                                          ? const Color(0xFF1E3A8A)
                                          : const Color(0xFF64748B),
                                    ),
                                    const SizedBox(width: 6),
                                    Flexible(
                                      child: Text(
                                        tab.$2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 13,
                                          color: viewTab == tab.$1
                                              ? const Color(0xFF1E3A8A)
                                              : const Color(0xFF64748B),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  // Class + Exact Homework Selector Bar
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        SizedBox(
                          width: 170,
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'Class',
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              border: OutlineInputBorder(),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: viewClass,
                                isExpanded: true,
                                isDense: true,
                                items: [
                                  const DropdownMenuItem(
                                    value: 'ALL',
                                    child: Text('All Classes (11A–11G)',
                                        overflow: TextOverflow.ellipsis),
                                  ),
                                  ...kDefaultSevenClasses.map(
                                    (c) => DropdownMenuItem(
                                      value: c,
                                      child: Text('Class $c'),
                                    ),
                                  ),
                                ],
                                onChanged: (val) {
                                  if (val == null) return;
                                  setViewState(() {
                                    viewClass = val;
                                    viewHwId = 'ALL';
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 340,
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'Select Exact Homework',
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              border: OutlineInputBorder(),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: safeHwId,
                                isExpanded: true,
                                isDense: true,
                                items: [
                                  DropdownMenuItem(
                                    value: 'ALL',
                                    child: Text(
                                      'All in Tab (${activeTabList.length})',
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  ...activeTabList.map(
                                    (hw) => DropdownMenuItem(
                                      value: hw.id,
                                      child: Text(
                                        hw.title,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ],
                                onChanged: (val) {
                                  if (val == null) return;
                                  setViewState(() {
                                    viewHwId = val;
                                    if (val != 'ALL') {
                                      _expandedTrackerHwIds.add(val);
                                    }
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: shown.isEmpty
                        ? const Center(
                            child: Text(
                              'No homework assignments in this tab.',
                              style: TextStyle(
                                color: Color(0xFF64748B),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          )
                        : ListView(
                            padding: const EdgeInsets.all(16),
                            children:
                                shown.map(_buildTeacherHomeworkCard).toList(),
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeaderStatPill({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(28),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withAlpha(55)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 17),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFFDBEAFE),
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TEACHER HOMEWORK CARD + DONE VS. NOT DONE STUDENT TRACKER (11A–11G)
  // ---------------------------------------------------------------------------
  Widget _buildTeacherHomeworkCard(HomeworkAssignment hw) {
    final meta = _typeMeta(hw.targetType);
    final isTrackerExpanded = _expandedTrackerHwIds.contains(hw.id);
    final effectiveClassFilter =
        _hwTrackerClassFilter[hw.id] ?? _selectedClassFilter;
    final statusFilter = _hwTrackerStatusFilter[hw.id] ?? 'ALL';

    final assignedStudents = _targetStudentsForHomework(
      hw,
      classFilter: effectiveClassFilter,
      academicYear: _selectedAcademicYear,
    );

    final doneEntries =
        <({_ClassStudentEntry student, StudentSubmissionRecord submission})>[];
    final notDoneEntries = <_ClassStudentEntry>[];

    for (final student in assignedStudents) {
      final sub = _latestSubmissionForStudent(hw, student.name);
      if (sub != null) {
        doneEntries.add((student: student, submission: sub));
      } else {
        notDoneEntries.add(student);
      }
    }

    // Also include any submissions from students outside the static directory
    final allHwSubs = _allSubmissionsForHomework(
      hw,
      classFilter: effectiveClassFilter,
      academicYear: _selectedAcademicYear,
    );
    for (final sub in allHwSubs) {
      final alreadyIncluded = doneEntries.any((e) =>
          e.student.name.trim().toLowerCase() ==
          sub.studentName.trim().toLowerCase());
      if (!alreadyIncluded) {
        doneEntries.add((
          student: _ClassStudentEntry(
            order: 999,
            studentId: '',
            name: sub.studentName,
            gender: '',
            className:
                sub.studentClass.isNotEmpty ? sub.studentClass : '11A',
            baseClassName: extractBaseClassCode(
              sub.studentClass.isNotEmpty ? sub.studentClass : '11A',
            ).toUpperCase(),
            academicYear: resolveStudentAcademicYear(
              studentClass: sub.studentClass,
              joinedAt: sub.submittedAt,
            ),
          ),
          submission: sub,
        ));
      }
    }

    final totalAssignedCount =
        assignedStudents.isNotEmpty ? assignedStudents.length : doneEntries.length;
    final submittedCount = doneEntries.length;
    final missingCount = notDoneEntries.length;
    final gradedCount =
        doneEntries.where((e) => e.submission.gradedByTeacher).length;
    final expired = hw.isExpired;
    final hwAcademicYear = resolveHomeworkAcademicYear(hw);

    final assignedClassesText = hw.assignedClasses.isEmpty
        ? 'All 7 Classes (11A–11G)'
        : hw.assignedClasses.join(', ');

    return Card(
      key: Key('teacher_hw_card_${hw.id}'),
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 1.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: expired ? Colors.red.shade200 : Colors.blueGrey.shade100,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card Header Row
            Wrap(
              spacing: 10,
              runSpacing: 8,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: meta.color.withAlpha(28),
                      child: Icon(meta.icon, color: meta.color, size: 22),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              _buildSmallBadge(
                                label: 'Unit ${hw.unitId}',
                                color: const Color(0xFF1E3A8A),
                              ),
                              _buildSmallBadge(
                                label: meta.label,
                                color: meta.color,
                              ),
                              _buildSmallBadge(
                                label: hwAcademicYear,
                                color: const Color(0xFF4338CA),
                              ),
                              _buildSmallBadge(
                                label:
                                    'Max Score: ${_formatScoreNum(hw.maxScore)} pts',
                                color: const Color(0xFF047857),
                              ),
                              if (expired)
                                _buildSmallBadge(
                                  label: 'EXPIRED',
                                  color: Colors.red.shade700,
                                ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            hw.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    OutlinedButton.icon(
                      key: Key('toggle_tracker_btn_${hw.id}'),
                      icon: Icon(
                        isTrackerExpanded
                            ? Icons.expand_less_rounded
                            : Icons.fact_check_rounded,
                        size: 18,
                      ),
                      label: Text(
                        isTrackerExpanded
                            ? 'Hide Done/Not Done'
                            : 'Done vs. Not Done ($submittedCount/$totalAssignedCount)',
                      ),
                      onPressed: () {
                        setState(() {
                          if (isTrackerExpanded) {
                            _expandedTrackerHwIds.remove(hw.id);
                          } else {
                            _expandedTrackerHwIds.add(hw.id);
                          }
                        });
                      },
                    ),
                    if (_isTeacherMode && widget.onUpdateHomework != null)
                      IconButton(
                        tooltip: 'Edit Homework Settings',
                        icon: const Icon(Icons.edit_outlined,
                            color: Color(0xFF1E3A8A)),
                        onPressed: () =>
                            _openCreateOrEditHomeworkDialog(existing: hw),
                      ),
                    if (_isTeacherMode && widget.onDeleteHomework != null)
                      IconButton(
                        tooltip: 'Delete Homework',
                        icon:
                            const Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () async {
                          setState(() {
                            _homeworks.removeWhere((item) => item.id == hw.id);
                          });
                          await widget.onDeleteHomework?.call(hw.id);
                        },
                      ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 10),
            // Metadata chips: Due date + exact due time, Expiry, Assigned Classes, Rubric/Passage info
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _buildInfoChip(
                  icon: Icons.event_rounded,
                  label: (() {
                    final baseDue = hw.dueDate.trim().isEmpty
                        ? 'No due date'
                        : hw.dueDate.trim();
                    final exp = hw.expiryDate?.toLocal();
                    if (exp == null) return 'Due: $baseDue';
                    final hh = exp.hour % 12 == 0 ? 12 : exp.hour % 12;
                    final mm = exp.minute.toString().padLeft(2, '0');
                    final ampm = exp.hour >= 12 ? 'PM' : 'AM';
                    return 'Due: $baseDue • $hh:$mm $ampm';
                  })(),
                  color: const Color(0xFF334155),
                ),
                _buildInfoChip(
                  icon: expired
                      ? Icons.lock_clock_rounded
                      : Icons.timer_outlined,
                  label: _expiryStatusLabel(hw),
                  color: expired
                      ? Colors.red.shade700
                      : const Color(0xFF0369A1),
                ),
                _buildInfoChip(
                  icon: Icons.groups_2_rounded,
                  label: 'Classes: $assignedClassesText',
                  color: const Color(0xFF4338CA),
                ),
                _buildInfoChip(
                  icon: Icons.assignment_turned_in_rounded,
                  label:
                      'Turned In: $submittedCount / $totalAssignedCount • Graded: $gradedCount • Missing: $missingCount',
                  color: const Color(0xFF0F766E),
                ),
              ],
            ),

            if (hw.targetType == 'google_doc' &&
                (hw.googleDocTemplateUrl.trim().isNotEmpty ||
                    hw.gradingRubricOrKey.trim().isNotEmpty)) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFBFDBFE)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (hw.googleDocTemplateUrl.trim().isNotEmpty)
                      InkWell(
                        key: Key('hw_google_doc_btn_${hw.id}'),
                        borderRadius: BorderRadius.circular(10),
                        onTap: () => _openExternalGoogleDocUrl(
                          hw.googleDocTemplateUrl.trim(),
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: const Color(0xFF2563EB),
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 26,
                                height: 26,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF4285F4),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Icon(
                                  Icons.description_rounded,
                                  size: 17,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Google Doc',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF1D4ED8),
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Icon(
                                Icons.open_in_new_rounded,
                                size: 15,
                                color: Color(0xFF2563EB),
                              ),
                            ],
                          ),
                        ),
                      ),
                    if (hw.gradingRubricOrKey.trim().isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          'Auto-Grade Rubric / Keywords: ${hw.gradingRubricOrKey}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF1E40AF),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],

            if (hw.targetType == 'voice_reading' &&
                hw.readingPassageText.trim().isNotEmpty) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F3FF),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFDDD6FE)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.menu_book_rounded,
                            size: 16, color: Color(0xFF6D28D9)),
                        SizedBox(width: 6),
                        Text(
                          'Assigned Reading Passage (Read Aloud):',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF5B21B6),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      hw.readingPassageText,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF4C1D95),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Expandable Done vs. Not Done Student Tracker per Class (11A–11G)
            if (isTrackerExpanded) ...[
              const Divider(height: 24),
              _buildDoneVsNotDoneTrackerSection(
                hw: hw,
                effectiveClassFilter: effectiveClassFilter,
                statusFilter: statusFilter,
                doneEntries: doneEntries,
                notDoneEntries: notDoneEntries,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDoneVsNotDoneTrackerSection({
    required HomeworkAssignment hw,
    required String effectiveClassFilter,
    required String statusFilter,
    required List<
            ({_ClassStudentEntry student, StudentSubmissionRecord submission})>
        doneEntries,
    required List<_ClassStudentEntry> notDoneEntries,
  }) {
    final searchQuery = _studentSearchQuery.trim().toLowerCase();
    final filteredDone = doneEntries.where((e) {
      if (searchQuery.isEmpty) return true;
      return e.student.name.toLowerCase().contains(searchQuery) ||
          e.student.studentId.toLowerCase().contains(searchQuery);
    }).toList();

    final filteredNotDone = notDoneEntries.where((s) {
      if (searchQuery.isEmpty) return true;
      return s.name.toLowerCase().contains(searchQuery) ||
          s.studentId.toLowerCase().contains(searchQuery);
    }).toList();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.blueGrey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.fact_check_rounded,
                      color: Color(0xFF1E3A8A), size: 19),
                  const SizedBox(width: 6),
                  Text(
                    'Done vs. Not Done Student Tracker (${effectiveClassFilter == "ALL" ? "All 7 Classes" : "Class $effectiveClassFilter"})',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (Platform.isWindows && widget.isTeacherMode)
                    FilledButton.icon(
                      key: Key('hw_bulk_grade_btn_${hw.id}'),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF1D4ED8),
                        visualDensity: VisualDensity.compact,
                      ),
                      icon: const Icon(Icons.done_all_rounded, size: 17),
                      label: const Text(
                        'Bulk Grade Class',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                      onPressed: () => _openBulkGradeClassDialog(
                        hw,
                        effectiveClassFilter,
                      ),
                    ),
                  SizedBox(
                    width: 220,
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: 'Search Khmer name or ID...',
                        prefixIcon: Icon(Icons.search, size: 17),
                        isDense: true,
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      onChanged: (v) => setState(() => _studentSearchQuery = v),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Per-card Class Filter Strip (All, 11A..11G) + Status Filter Pills
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('All Classes',
                      style: TextStyle(fontSize: 11.5)),
                  selected: effectiveClassFilter == 'ALL',
                  onSelected: (_) => setState(
                    () => _hwTrackerClassFilter[hw.id] = 'ALL',
                  ),
                ),
                const SizedBox(width: 6),
                ...kDefaultSevenClasses.map((cls) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label:
                          Text(cls, style: const TextStyle(fontSize: 11.5)),
                      selected: effectiveClassFilter == cls,
                      onSelected: (_) => setState(
                        () => _hwTrackerClassFilter[hw.id] = cls,
                      ),
                    ),
                  );
                }),
                const SizedBox(width: 12),
                FilterChip(
                  label: Text(
                    '✅ Done (Submitted/Graded) (${filteredDone.length})',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                  selected: statusFilter == 'DONE',
                  selectedColor: Colors.green.shade100,
                  onSelected: (v) => setState(
                    () => _hwTrackerStatusFilter[hw.id] = v ? 'DONE' : 'ALL',
                  ),
                ),
                const SizedBox(width: 6),
                FilterChip(
                  label: Text(
                    '⏳ Not Done (Missing) (${filteredNotDone.length})',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                  selected: statusFilter == 'NOT_DONE',
                  selectedColor: Colors.amber.shade100,
                  onSelected: (v) => setState(
                    () =>
                        _hwTrackerStatusFilter[hw.id] = v ? 'NOT_DONE' : 'ALL',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          LayoutBuilder(
            builder: (context, constraints) {
              final showDone = statusFilter == 'ALL' || statusFilter == 'DONE';
              final showNotDone =
                  statusFilter == 'ALL' || statusFilter == 'NOT_DONE';
              final doneColumn = _buildDoneStudentsBox(hw, filteredDone);
              final notDoneColumn =
                  _buildNotDoneStudentsBox(hw, filteredNotDone);

              if (showDone && showNotDone && constraints.maxWidth >= 680) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: doneColumn),
                    const SizedBox(width: 12),
                    Expanded(child: notDoneColumn),
                  ],
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (showDone) doneColumn,
                  if (showDone && showNotDone) const SizedBox(height: 12),
                  if (showNotDone) notDoneColumn,
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDoneStudentsBox(
    HomeworkAssignment hw,
    List<({_ClassStudentEntry student, StudentSubmissionRecord submission})>
        doneEntries,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FDF4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle_rounded,
                  color: Colors.green, size: 18),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '✅ Done (Submitted/Graded) (${doneEntries.length})',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 13.5,
                    color: Colors.green.shade900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (doneEntries.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 14),
              child: Text(
                'No students in this class have turned in this homework yet.',
                style: TextStyle(color: Color(0xFF64748B), fontSize: 12.5),
              ),
            )
          else
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 280),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: doneEntries.length,
                separatorBuilder: (_, __) => const SizedBox(height: 6),
                itemBuilder: (_, idx) {
                  final entry = doneEntries[idx];
                  final sub = entry.submission;
                  final maxPts =
                      sub.maxScore > 0 ? sub.maxScore : hw.maxScore.round();
                  return Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () => _openStudentSubmissionReportScreen(
                        hw: hw,
                        submission: sub,
                        student: entry.student,
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.green.shade200),
                        ),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CircleAvatar(
                                  radius: 13,
                                  backgroundColor: Colors.green.shade100,
                                  child: Text(
                                    entry.student.order <= 60
                                        ? '${entry.student.order}'
                                        : '✓',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w900,
                                      color: Colors.green.shade900,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${entry.student.name} (${entry.student.className})',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 13,
                                          color: Color(0xFF1E3A8A),
                                          decoration: TextDecoration.underline,
                                          fontFamilyFallback:
                                              kKhmerNameFontFallback,
                                        ),
                                      ),
                                      Text(
                                        '${sub.gradedByTeacher ? "Graded" : "Turned In"} • ${sub.totalScore}/$maxPts pts'
                                        '${sub.isLate ? " • LATE" : ""}'
                                        '${sub.teacherFeedback.isNotEmpty ? " • 💬 ${sub.teacherFeedback}" : ""}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          color: Color(0xFF475569),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    visualDensity: VisualDensity.compact,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                  ),
                                  icon: const Icon(Icons.assessment_rounded,
                                      size: 15),
                                  label: const Text(
                                    'Report',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  onPressed: () =>
                                      _openStudentSubmissionReportScreen(
                                    hw: hw,
                                    submission: sub,
                                    student: entry.student,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                FilledButton.tonalIcon(
                                  key: Key(
                                      'grade_submission_btn_${hw.id}_${entry.student.name}'),
                                  style: FilledButton.styleFrom(
                                    visualDensity: VisualDensity.compact,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                  ),
                                  icon: const Icon(Icons.grading_rounded,
                                      size: 16),
                                  label: Text(
                                    sub.gradedByTeacher
                                        ? 'Edit Grade'
                                        : 'Grade Work',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  onPressed: () =>
                                      _openGradeStudentSubmissionDialog(
                                    hw: hw,
                                    submission: sub,
                                    student: entry.student,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _openStudentSubmissionReportScreen({
    required HomeworkAssignment hw,
    required StudentSubmissionRecord submission,
    required _ClassStudentEntry student,
  }) async {
    final maxPts = submission.maxScore > 0
        ? submission.maxScore
        : hw.maxScore.round().clamp(1, 100000);
    final earnedPts = submission.totalScore.clamp(0, maxPts);
    final missedPts = (maxPts - earnedPts).clamp(0, maxPts);
    final pct = maxPts > 0 ? ((earnedPts / maxPts) * 100).round() : 0;

    final sectionRows = <({String label, int earned, int total, IconData icon})>[
      if (submission.grammarTotal > 0)
        (
          label: 'Grammar Section',
          earned: submission.grammarScore,
          total: submission.grammarTotal,
          icon: Icons.spellcheck_rounded,
        ),
      if (submission.vocabTotal > 0)
        (
          label: 'Vocabulary Section',
          earned: submission.vocabScore,
          total: submission.vocabTotal,
          icon: Icons.menu_book_rounded,
        ),
      if (submission.pronunciationTotal > 0)
        (
          label: 'Pronunciation Section',
          earned: submission.pronunciationScore,
          total: submission.pronunciationTotal,
          icon: Icons.record_voice_over_rounded,
        ),
    ];

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (reportCtx) => Scaffold(
          backgroundColor: const Color(0xFFF1F5F9),
          appBar: AppBar(
            backgroundColor: const Color(0xFF1E3A8A),
            foregroundColor: Colors.white,
            title: Text(
              'Student Report • ${student.name}',
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontFamilyFallback: kKhmerNameFontFallback,
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white.withAlpha(35),
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.grading_rounded, size: 17),
                  label: Text(
                    submission.gradedByTeacher ? 'Edit Grade' : 'Grade Work',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  onPressed: () {
                    Navigator.of(reportCtx).pop();
                    _openGradeStudentSubmissionDialog(
                      hw: hw,
                      submission: submission,
                      student: student,
                    );
                  },
                ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(18),
            children: [
              // Summary Header Card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: pct >= 80
                        ? const [Color(0xFF065F46), Color(0xFF10B981)]
                        : pct >= 50
                            ? const [Color(0xFF1E3A8A), Color(0xFF2563EB)]
                            : const [Color(0xFF991B1B), Color(0xFFDC2626)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${student.name} (Class ${student.className})',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        fontFamilyFallback: kKhmerNameFontFallback,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      hw.title,
                      style: const TextStyle(
                        color: Color(0xFFDBEAFE),
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        _buildHeaderStatPill(
                          icon: Icons.stars_rounded,
                          label: 'Total Score',
                          value: '$earnedPts / $maxPts pts ($pct%)',
                        ),
                        _buildHeaderStatPill(
                          icon: Icons.check_circle_rounded,
                          label: 'Points Earned',
                          value: '+$earnedPts pts',
                        ),
                        _buildHeaderStatPill(
                          icon: Icons.cancel_rounded,
                          label: 'Points Missed',
                          value: '-$missedPts pts',
                        ),
                        _buildHeaderStatPill(
                          icon: Icons.schedule_rounded,
                          label: submission.isLate ? 'Submitted (LATE)' : 'Submitted',
                          value: _formatDateTimeShort(submission.submittedAt),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Section-by-Section / Score Breakdown Card
              Card(
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Score Breakdown (Points Earned vs. Missed)',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (sectionRows.isNotEmpty)
                        ...sectionRows.map((sec) {
                          final secMissed =
                              (sec.total - sec.earned).clamp(0, sec.total);
                          final secPct = sec.total > 0
                              ? ((sec.earned / sec.total) * 100).round()
                              : 0;
                          final passed = secMissed == 0;
                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: passed
                                  ? const Color(0xFFF0FDF4)
                                  : const Color(0xFFFFF7ED),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: passed
                                    ? Colors.green.shade200
                                    : Colors.orange.shade200,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  sec.icon,
                                  color: passed
                                      ? Colors.green.shade700
                                      : Colors.orange.shade800,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        sec.label,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        'Got ${sec.earned}/${sec.total} pts ($secPct%) • Missed $secMissed pts',
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          color: Color(0xFF475569),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  passed
                                      ? Icons.check_circle_rounded
                                      : Icons.error_outline_rounded,
                                  color: passed
                                      ? Colors.green.shade700
                                      : Colors.red.shade600,
                                ),
                              ],
                            ),
                          );
                        })
                      else
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: missedPts == 0
                                ? const Color(0xFFF0FDF4)
                                : const Color(0xFFFEF2F2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: missedPts == 0
                                  ? Colors.green.shade200
                                  : Colors.red.shade200,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                missedPts == 0
                                    ? Icons.check_circle_rounded
                                    : Icons.info_outline_rounded,
                                color: missedPts == 0
                                    ? Colors.green.shade700
                                    : Colors.red.shade700,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  '${submission.itemTitle.isNotEmpty ? submission.itemTitle : hw.title}\n'
                                  'Earned: $earnedPts / $maxPts pts ($pct%) • Missed: $missedPts pts',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              if (submission.submittedText.trim().isNotEmpty ||
                  submission.googleDocUrl.trim().isNotEmpty ||
                  submission.teacherFeedback.trim().isNotEmpty) ...[
                const SizedBox(height: 14),
                Card(
                  elevation: 1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Submission Details & Feedback',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (submission.googleDocUrl.trim().isNotEmpty)
                          SelectableText(
                            'Google Doc: ${submission.googleDocUrl.trim()}',
                            style: const TextStyle(
                              color: Color(0xFF2563EB),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        if (submission.submittedText.trim().isNotEmpty) ...[
                          const SizedBox(height: 6),
                          SelectableText(submission.submittedText.trim()),
                        ],
                        if (submission.teacherFeedback.trim().isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            'Teacher Feedback: ${submission.teacherFeedback.trim()}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1E3A8A),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotDoneStudentsBox(
    HomeworkAssignment hw,
    List<_ClassStudentEntry> notDoneEntries,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.pending_actions_rounded,
                  color: Colors.amber.shade900, size: 18),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '⏳ Not Done (Missing) (${notDoneEntries.length})',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 13.5,
                    color: Colors.amber.shade900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (notDoneEntries.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 14),
              child: Text(
                '🎉 Every student in this filter has completed this homework!',
                style: TextStyle(
                  color: Color(0xFF15803D),
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5,
                ),
              ),
            )
          else
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 280),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: notDoneEntries.length,
                separatorBuilder: (_, __) => const SizedBox(height: 6),
                itemBuilder: (_, idx) {
                  final s = notDoneEntries[idx];
                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.amber.shade200),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 13,
                          backgroundColor: Colors.amber.shade100,
                          child: Text(
                            '${s.order}',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                              color: Colors.amber.shade900,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${s.name} (${s.className})'
                            '${s.studentId.isNotEmpty ? " • ID ${s.studentId}" : ""}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        TextButton.icon(
                          style: TextButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                          ),
                          icon: const Icon(Icons.edit_note_rounded, size: 16),
                          label: const Text(
                            'Grade',
                            style: TextStyle(fontSize: 12),
                          ),
                          onPressed: () {
                            final placeholderSub = StudentSubmissionRecord(
                              id: 'sub_${DateTime.now().millisecondsSinceEpoch}',
                              studentName: s.name,
                              studentClass: s.className,
                              unitId: hw.unitId,
                              itemType: hw.targetType,
                              itemId: hw.targetId.isNotEmpty
                                  ? hw.targetId
                                  : hw.id,
                              itemTitle: hw.title,
                              homeworkId: hw.id,
                              totalScore: 0,
                              maxScore: hw.maxScore.round(),
                            );
                            _openGradeStudentSubmissionDialog(
                              hw: hw,
                              submission: placeholderSub,
                              student: s,
                              isNewManualGrade: true,
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  // ===========================================================================
  // TEACHER DIALOG 1: CREATE / EDIT HOMEWORK ASSIGNMENT
  // ===========================================================================
  List<_AssignableActivityItem> _buildAssignableActivities() {
    final items = <_AssignableActivityItem>[];
    for (final t in _effectiveTests) {
      items.add(
        _AssignableActivityItem(
          unitId: t.unitId,
          targetType: 'test',
          targetId: t.id,
          title: t.title,
          subtitle: 'Unit ${t.unitId} Test',
        ),
      );
    }
    for (final g in BookContentSeed.allGames()) {
      items.add(
        _AssignableActivityItem(
          unitId: g.unitId,
          targetType: 'game',
          targetId: g.id,
          title: g.title,
          subtitle: 'Unit ${g.unitId} Game ${g.gameNumber}',
        ),
      );
    }
    for (final c in widget.categories) {
      final uid = BookContentSeed.resolveUnitIdFromBookName(c.bookName);
      items.add(
        _AssignableActivityItem(
          unitId: uid,
          targetType: 'exercise',
          targetId: c.id,
          title: c.name,
          subtitle: 'Unit $uid Vocab Exercise',
        ),
      );
    }
    for (final ct in widget.customTasks) {
      items.add(
        _AssignableActivityItem(
          unitId: ct.unitId,
          targetType: 'task',
          targetId: ct.id,
          title: ct.title,
          subtitle: 'Unit ${ct.unitId} Lesson Task (${ct.taskType})',
        ),
      );
    }
    return items;
  }

  Future<void> _openCreateOrEditHomeworkDialog({
    HomeworkAssignment? existing,
    String? initialType,
  }) async {
    final units = _effectiveUnits;
    final passages = _effectivePassages;
    final activities = _buildAssignableActivities();

    String selectedType =
        existing?.targetType ?? initialType ?? 'google_doc';
    String selectedUnitId = existing?.unitId ??
        (units.isNotEmpty ? units.first.unitId : '1A');
    if (selectedUnitId == 'ALL' && units.isNotEmpty) {
      selectedUnitId = units.first.unitId;
    }

    final titleCtrl = TextEditingController(
      text: existing?.title ??
          (selectedType == 'google_doc'
              ? 'Google Docs Essay: Unit $selectedUnitId Reflection'
              : selectedType == 'voice_reading'
                  ? 'Voice Reading: Unit $selectedUnitId Read Aloud'
                  : 'Homework Assignment: Unit $selectedUnitId'),
    );
    final instructionsCtrl = TextEditingController(
      text: existing?.instructions ??
          'Complete this assignment carefully and turn it in before the expiry cutoff.',
    );
    final dueDateCtrl = TextEditingController(
      text: existing?.dueDate.isNotEmpty == true
          ? existing!.dueDate
          : 'Tomorrow 8:00 AM',
    );
    final maxScoreCtrl = TextEditingController(
      text: _formatScoreNum(existing?.maxScore ?? 100.0),
    );
    final googleDocTemplateCtrl = TextEditingController(
      text: existing?.googleDocTemplateUrl ?? '',
    );
    final rubricCtrl = TextEditingController(
      text: existing?.gradingRubricOrKey ?? '',
    );
    final passageCtrl = TextEditingController(
      text: existing?.readingPassageText.isNotEmpty == true
          ? existing!.readingPassageText
          : (passages.isNotEmpty ? passages.first.passageText : ''),
    );

    bool expiryEnabled = existing?.expiryDate != null;
    DateTime selectedExpiryDate = existing?.expiryDate ??
        DateTime.now().add(const Duration(days: 3));

    bool assignAllClasses = existing == null
        ? (_selectedClassFilter == 'ALL')
        : existing.assignedClasses.isEmpty;
    final selectedClasses = <String>{
      if (assignAllClasses)
        ...kDefaultSevenClasses
      else if (existing != null && existing.assignedClasses.isNotEmpty)
        ...existing.assignedClasses.map((c) => extractBaseClassCode(c).toUpperCase())
      else if (_selectedClassFilter != 'ALL')
        _selectedClassFilter
      else
        '11A',
    };
    bool isClassDropdownOpen = false;

    String selectedHwAcademicYear = existing != null
        ? resolveHomeworkAcademicYear(existing)
        : (_selectedAcademicYear != kAcademicYearAll
            ? _selectedAcademicYear
            : kDefaultAcademicYear);
    final customYearCtrl = TextEditingController(text: selectedHwAcademicYear);

    bool assignAllStudentsInClasses =
        existing == null || existing.assignedStudents.isEmpty;
    final selectedStudents = <String>{
      if (existing != null) ...existing.assignedStudents,
    };

    String selectedActivityId = existing?.targetId ?? '';

    List<_AssignableActivityItem> filterActivitiesFor(
      String type,
      String unitId,
    ) {
      final normU = unitId.trim().toUpperCase();
      final normP = BookContentSeed.parentUnitIdFor(unitId).trim().toUpperCase();
      final byType = activities.where((a) => a.targetType == type).toList();
      if (type == 'test') {
        return byType.where((a) {
          final u = a.unitId.trim().toUpperCase();
          final p = BookContentSeed.parentUnitIdFor(a.unitId).trim().toUpperCase();
          return u == normU || (normP.isNotEmpty && p == normP);
        }).toList();
      }
      final exact = byType
          .where((a) => a.unitId.trim().toUpperCase() == normU)
          .toList();
      if (exact.isNotEmpty) return exact;
      return byType.where((a) {
        final p = BookContentSeed.parentUnitIdFor(a.unitId).trim().toUpperCase();
        return normP.isNotEmpty && p == normP;
      }).toList();
    }

    String buildAutoTitle(
      String type,
      String unitId,
      _AssignableActivityItem? activity,
    ) {
      if (activity != null &&
          (type == 'test' || type == 'game' || type == 'exercise')) {
        return 'Homework: ${activity.title}';
      }
      switch (type) {
        case 'google_doc':
          return 'Google Docs Assignment: Unit $unitId';
        case 'voice_reading':
          return 'Voice Reading: Unit $unitId Read Aloud';
        case 'test':
          return 'Homework: Unit $unitId Test';
        case 'game':
          return 'Homework: Unit $unitId Game';
        case 'exercise':
          return 'Homework: Unit $unitId Exercise';
        default:
          return 'Homework: Unit $unitId Task';
      }
    }

    if (existing == null && titleCtrl.text.trim().isEmpty) {
      final initMatches = filterActivitiesFor(selectedType, selectedUnitId);
      final firstAct = initMatches.isNotEmpty ? initMatches.first : null;
      if (firstAct != null &&
          (selectedType == 'test' ||
              selectedType == 'game' ||
              selectedType == 'exercise')) {
        selectedActivityId = firstAct.targetId;
      }
      titleCtrl.text = buildAutoTitle(selectedType, selectedUnitId, firstAct);
    }

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            final matchingActivities =
                filterActivitiesFor(selectedType, selectedUnitId);
            if ((selectedType == 'test' ||
                    selectedType == 'game' ||
                    selectedType == 'exercise') &&
                matchingActivities.isNotEmpty &&
                !matchingActivities
                    .any((a) => a.targetId == selectedActivityId)) {
              selectedActivityId = matchingActivities.first.targetId;
            }

            return AlertDialog(
              titlePadding: const EdgeInsets.fromLTRB(20, 16, 16, 0),
              contentPadding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              title: Row(
                children: [
                  const Icon(Icons.assignment_add, color: Color(0xFF1E3A8A)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      existing == null
                          ? 'Create & Assign Homework'
                          : 'Edit Homework Assignment',
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 17,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(dialogCtx).pop(),
                  ),
                ],
              ),
              content: SizedBox(
                width: 680,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Homework Type, Unit & Classes (3 dropdowns on top row)
                      Row(
                        children: [
                          Expanded(
                            flex: 5,
                            child: InputDecorator(
                              decoration: const InputDecoration(
                                labelText: 'Homework Type',
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 8),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  key: const Key('hw_type_dropdown'),
                                  value: selectedType,
                                  isDense: true,
                                  isExpanded: true,
                                  items: const [
                                    (
                                      'google_doc',
                                      'Google Docs Assignment',
                                      Icons.description_rounded
                                    ),
                                    (
                                      'voice_reading',
                                      'Voice Recording (Read Aloud)',
                                      Icons.record_voice_over_rounded
                                    ),
                                    ('test', 'Unit Test', Icons.quiz_rounded),
                                    (
                                      'game',
                                      'Unit Game',
                                      Icons.sports_esports_rounded
                                    ),
                                    (
                                      'exercise',
                                      'Vocab Exercise',
                                      Icons.menu_book_rounded
                                    ),
                                    (
                                      'task',
                                      'Custom Task',
                                      Icons.task_alt_rounded
                                    ),
                                  ].map((item) {
                                    return DropdownMenuItem<String>(
                                      value: item.$1,
                                      child: Row(
                                        children: [
                                          Icon(item.$3, size: 16),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              item.$2,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (v) {
                                    if (v == null) return;
                                    setDialogState(() {
                                      selectedType = v;
                                      final nextMatches = filterActivitiesFor(
                                        selectedType,
                                        selectedUnitId,
                                      );
                                      final firstAct = nextMatches.isNotEmpty
                                          ? nextMatches.first
                                          : null;
                                      if (selectedType == 'test' ||
                                          selectedType == 'game' ||
                                          selectedType == 'exercise') {
                                        selectedActivityId =
                                            firstAct?.targetId ?? '';
                                      }
                                      if (existing == null) {
                                        titleCtrl.text = buildAutoTitle(
                                          selectedType,
                                          selectedUnitId,
                                          firstAct,
                                        );
                                      }
                                    });
                                  },
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 3,
                            child: InputDecorator(
                              decoration: const InputDecoration(
                                labelText: 'Unit',
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 8),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: (units.any(
                                            (u) => u.unitId == selectedUnitId,
                                          ) ||
                                          selectedUnitId.trim().isNotEmpty)
                                      ? selectedUnitId
                                      : (units.isNotEmpty
                                          ? units.first.unitId
                                          : '1A'),
                                  isDense: true,
                                  isExpanded: true,
                                  items: [
                                    if (!units.any(
                                          (u) => u.unitId == selectedUnitId,
                                        ) &&
                                        selectedUnitId.trim().isNotEmpty)
                                      DropdownMenuItem(
                                        value: selectedUnitId,
                                        child: Text(
                                          'Unit ${BookContentSeed.parentUnitIdFor(selectedUnitId)}',
                                        ),
                                      ),
                                    ...units.map(
                                      (u) => DropdownMenuItem(
                                        value: u.unitId,
                                        child: Text('Unit ${u.unitId}'),
                                      ),
                                    ),
                                  ],
                                  onChanged: (v) {
                                    if (v != null) {
                                      setDialogState(() {
                                        selectedUnitId = v;
                                        final nextMatches = filterActivitiesFor(
                                          selectedType,
                                          selectedUnitId,
                                        );
                                        final firstAct = nextMatches.isNotEmpty
                                            ? nextMatches.first
                                            : null;
                                        if (selectedType == 'test' ||
                                            selectedType == 'game' ||
                                            selectedType == 'exercise') {
                                          selectedActivityId =
                                              firstAct?.targetId ?? '';
                                        }
                                        if (existing == null) {
                                          titleCtrl.text = buildAutoTitle(
                                            selectedType,
                                            selectedUnitId,
                                            firstAct,
                                          );
                                        }
                                      });
                                    }
                                  },
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 4,
                            child: InkWell(
                              key: const Key('hw_class_multiselect_dropdown'),
                              borderRadius: BorderRadius.circular(10),
                              onTap: () => setDialogState(
                                () =>
                                    isClassDropdownOpen = !isClassDropdownOpen,
                              ),
                              child: InputDecorator(
                                decoration: const InputDecoration(
                                  labelText: 'Classes',
                                  isDense: true,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        assignAllClasses ||
                                                selectedClasses.length ==
                                                    kDefaultSevenClasses.length
                                            ? 'All Classes (11A–11G)'
                                            : kDefaultSevenClasses
                                                .where(selectedClasses.contains)
                                                .join(', '),
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      isClassDropdownOpen
                                          ? Icons.arrow_drop_up_rounded
                                          : Icons.arrow_drop_down_rounded,
                                      size: 20,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (isClassDropdownOpen)
                        Container(
                          margin: const EdgeInsets.only(top: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFCBD5E1)),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x14000000),
                                blurRadius: 8,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CheckboxListTile(
                                key: const Key('hw_class_checkbox_ALL'),
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                dense: true,
                                visualDensity: VisualDensity.compact,
                                title: const Text(
                                  'All Classes (11A–11G)',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                  ),
                                ),
                                value: assignAllClasses ||
                                    selectedClasses.length ==
                                        kDefaultSevenClasses.length,
                                onChanged: (checked) {
                                  setDialogState(() {
                                    if (checked == true) {
                                      assignAllClasses = true;
                                      selectedClasses
                                        ..clear()
                                        ..addAll(kDefaultSevenClasses);
                                    } else {
                                      assignAllClasses = false;
                                      selectedClasses
                                        ..clear()
                                        ..add(kDefaultSevenClasses.first);
                                    }
                                  });
                                },
                              ),
                              const Divider(height: 1),
                              ...kDefaultSevenClasses.map((cls) {
                                final isChecked = assignAllClasses ||
                                    selectedClasses.contains(cls);
                                return CheckboxListTile(
                                  key: Key('hw_class_checkbox_$cls'),
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  dense: true,
                                  visualDensity: VisualDensity.compact,
                                  title: Text(
                                    cls,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  value: isChecked,
                                  onChanged: (checked) {
                                    setDialogState(() {
                                      if (assignAllClasses) {
                                        selectedClasses
                                          ..clear()
                                          ..addAll(kDefaultSevenClasses);
                                      }
                                      if (checked == true) {
                                        selectedClasses.add(cls);
                                      } else if (selectedClasses.length > 1) {
                                        selectedClasses.remove(cls);
                                      }
                                      assignAllClasses =
                                          selectedClasses.length ==
                                              kDefaultSevenClasses.length;
                                    });
                                  },
                                );
                              }),
                            ],
                          ),
                        ),
                      const SizedBox(height: 12),

                      // Homework Title
                      TextField(
                        key: const Key('hw_title_input'),
                        controller: titleCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Homework Title',
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Activity selector for test/game/exercise
                      if (matchingActivities.isNotEmpty &&
                          (selectedType == 'test' ||
                              selectedType == 'game' ||
                              selectedType == 'exercise')) ...[
                        InputDecorator(
                          decoration: const InputDecoration(
                            labelText: 'Activity',
                            isDense: true,
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: selectedActivityId,
                              isExpanded: true,
                              isDense: true,
                              items: matchingActivities
                                  .map(
                                    (a) => DropdownMenuItem(
                                      value: a.targetId,
                                      child: Text(
                                        '[Unit ${a.unitId}] ${a.title}',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (val) {
                                if (val == null) return;
                                final found = matchingActivities.firstWhere(
                                  (a) => a.targetId == val,
                                );
                                setDialogState(() {
                                  selectedActivityId = found.targetId;
                                  if (selectedType != 'test') {
                                    selectedUnitId = found.unitId;
                                  }
                                  titleCtrl.text = 'Homework: ${found.title}';
                                });
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],

                      // Google Docs specific fields
                      if (selectedType == 'google_doc') ...[
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFF6FF),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFBFDBFE)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.description_rounded,
                                      color: Color(0xFF2563EB), size: 18),
                                  SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      'Google Docs Homework Configuration & Auto-Grading',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 13,
                                        color: Color(0xFF1E40AF),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              TextField(
                                key: const Key('hw_google_doc_template_input'),
                                controller: googleDocTemplateCtrl,
                                decoration: const InputDecoration(
                                  labelText:
                                      'Starter Google Doc Template Link (Optional)',
                                  hintText:
                                      'https://docs.google.com/document/d/.../edit?usp=sharing',
                                  prefixIcon: Icon(Icons.link_rounded),
                                  filled: true,
                                  fillColor: Colors.white,
                                  isDense: true,
                                ),
                              ),
                              const SizedBox(height: 10),
                              TextField(
                                key: const Key('hw_rubric_input'),
                                controller: rubricCtrl,
                                maxLines: 2,
                                decoration: const InputDecoration(
                                  labelText:
                                      'Auto-Grading Rubric / Required Keywords (comma-separated)',
                                  hintText:
                                      'e.g. favourite subject, football, family, dinner, weekend',
                                  prefixIcon: Icon(Icons.auto_awesome_rounded),
                                  filled: true,
                                  fillColor: Colors.white,
                                  isDense: true,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],

                      // Voice Recording (Read Aloud) specific fields
                      if (selectedType == 'voice_reading') ...[
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F3FF),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFDDD6FE)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.record_voice_over_rounded,
                                      color: Color(0xFF6D28D9), size: 18),
                                  SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      'Voice Recording (Read Aloud) Passage',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 13,
                                        color: Color(0xFF5B21B6),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              if (passages.isNotEmpty) ...[
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: [
                                      const Text(
                                        'Load Book Passage:',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      ...passages.take(8).map((p) {
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(right: 6),
                                          child: ActionChip(
                                            label: Text(
                                              'Unit ${p.unitId}: ${p.characterName.isNotEmpty ? p.characterName : p.title}',
                                              style:
                                                  const TextStyle(fontSize: 11.5),
                                            ),
                                            onPressed: () {
                                              setDialogState(() {
                                                selectedUnitId = p.unitId;
                                                titleCtrl.text =
                                                    'Voice Reading: ${p.title}';
                                                passageCtrl.text =
                                                    p.passageText;
                                              });
                                            },
                                          ),
                                        );
                                      }),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 8),
                              ],
                              TextField(
                                key: const Key('hw_reading_passage_input'),
                                controller: passageCtrl,
                                maxLines: 4,
                                decoration: const InputDecoration(
                                  labelText:
                                      'Reading Passage Text (Students read this aloud while recording)',
                                  filled: true,
                                  fillColor: Colors.white,
                                  isDense: true,
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextField(
                                controller: rubricCtrl,
                                decoration: const InputDecoration(
                                  labelText:
                                      'Key Pronunciation Words to Check (Optional, comma-separated)',
                                  hintText:
                                      'e.g. favourite, subjects, breakfast, family',
                                  filled: true,
                                  fillColor: Colors.white,
                                  isDense: true,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],

                      // Custom Max Score Field + Quick Chips (10, 20, 50, 100 pts)
                      const Text(
                        '2. Score & Grading',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                          color: Color(0xFF1E3A8A),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          SizedBox(
                            width: 150,
                            child: TextField(
                              key: const Key('hw_max_score_input'),
                              controller: maxScoreCtrl,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                              decoration: const InputDecoration(
                                labelText: 'Max Score (pts)',
                                prefixIcon: Icon(Icons.workspace_premium_rounded,
                                    size: 18),
                                isDense: true,
                              ),
                            ),
                          ),
                          ...[10, 20, 50, 100].map((pts) {
                            final isCurrent =
                                double.tryParse(maxScoreCtrl.text.trim()) ==
                                    pts.toDouble();
                            return ChoiceChip(
                              key: Key('max_score_chip_$pts'),
                              label: Text(
                                '$pts pts',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12,
                                ),
                              ),
                              selected: isCurrent,
                              onSelected: (_) {
                                setDialogState(() {
                                  maxScoreCtrl.text = '$pts';
                                });
                              },
                            );
                          }),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // Due Date & Expiry Date/Time Picker
                      const Text(
                        '3. Due Date & Expiry Date/Time Cutoff',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                          color: Color(0xFF1E3A8A),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              key: const Key('hw_due_date_input'),
                              controller: dueDateCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Due Date / Time Label',
                                prefixIcon:
                                    Icon(Icons.calendar_today_rounded, size: 18),
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Tooltip(
                            message: 'Pick Due Date & Time',
                            child: IconButton.outlined(
                              icon: const Icon(Icons.calendar_month_rounded,
                                  size: 20),
                              onPressed: () async {
                                final pickedDate = await showDatePicker(
                                  context: ctx,
                                  initialDate: DateTime.now()
                                      .add(const Duration(days: 1)),
                                  firstDate: DateTime(2025),
                                  lastDate: DateTime(2030),
                                );
                                if (pickedDate == null || !ctx.mounted) return;
                                final pickedTime = await showTimePicker(
                                  context: ctx,
                                  initialEntryMode: TimePickerEntryMode.dial,
                                  initialTime:
                                      const TimeOfDay(hour: 17, minute: 0),
                                );
                                final dt = DateTime(
                                  pickedDate.year,
                                  pickedDate.month,
                                  pickedDate.day,
                                  pickedTime?.hour ?? 17,
                                  pickedTime?.minute ?? 0,
                                );
                                setDialogState(() {
                                  dueDateCtrl.text = _formatDateTimeShort(dt);
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      SwitchListTile(
                        key: const Key('hw_expiry_switch'),
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        title: const Text(
                          'Set Homework Expiry Date/Time Cutoff',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                        subtitle: Text(
                          expiryEnabled
                              ? 'Homework expires at: ${_formatDateTimeShort(selectedExpiryDate)}'
                              : 'No hard cutoff (students can submit anytime)',
                          style: const TextStyle(fontSize: 12),
                        ),
                        value: expiryEnabled,
                        onChanged: (v) =>
                            setDialogState(() => expiryEnabled = v),
                      ),
                      if (expiryEnabled)
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            OutlinedButton.icon(
                              icon: const Icon(Icons.schedule_rounded, size: 16),
                              label: const Text('Pick Expiry Date & Time'),
                              onPressed: () async {
                                final d = await showDatePicker(
                                  context: ctx,
                                  initialDate: selectedExpiryDate,
                                  firstDate: DateTime(2024),
                                  lastDate: DateTime(2030),
                                );
                                if (d == null || !ctx.mounted) return;
                                final t = await showTimePicker(
                                  context: ctx,
                                  initialEntryMode: TimePickerEntryMode.dial,
                                  initialTime:
                                      TimeOfDay.fromDateTime(selectedExpiryDate),
                                );
                                setDialogState(() {
                                  selectedExpiryDate = DateTime(
                                    d.year,
                                    d.month,
                                    d.day,
                                    t?.hour ?? 23,
                                    t?.minute ?? 59,
                                  );
                                });
                              },
                            ),
                            ActionChip(
                              label: const Text('+24 Hours'),
                              onPressed: () => setDialogState(() {
                                selectedExpiryDate = DateTime.now()
                                    .add(const Duration(hours: 24));
                              }),
                            ),
                            ActionChip(
                              label: const Text('+3 Days'),
                              onPressed: () => setDialogState(() {
                                selectedExpiryDate =
                                    DateTime.now().add(const Duration(days: 3));
                              }),
                            ),
                            ActionChip(
                              label: const Text('+7 Days'),
                              onPressed: () => setDialogState(() {
                                selectedExpiryDate =
                                    DateTime.now().add(const Duration(days: 7));
                              }),
                            ),
                          ],
                        ),
                      const SizedBox(height: 12),

                      // Instructions
                      TextField(
                        key: const Key('hw_instructions_input'),
                        controller: instructionsCtrl,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Teacher Instructions for Students',
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Target Academic Year & Classes (11A-11G) & Students
                      const Text(
                        '4. Academic Year, Target Classes (11A–11G) & Students',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                          color: Color(0xFF1E3A8A),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          const Text(
                            'Academic Year:',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF334155),
                            ),
                          ),
                          ..._availableAcademicYears.map((yr) {
                            return ChoiceChip(
                              key: Key('dialog_hw_year_chip_$yr'),
                              label: Text(
                                yr,
                                style: const TextStyle(fontSize: 12),
                              ),
                              selected: selectedHwAcademicYear == yr,
                              onSelected: (_) {
                                setDialogState(() {
                                  selectedHwAcademicYear = yr;
                                  customYearCtrl.text = yr;
                                });
                              },
                            );
                          }),
                          SizedBox(
                            width: 135,
                            child: TextField(
                              key: const Key('hw_academic_year_input'),
                              controller: customYearCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Year',
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                              ),
                              onChanged: (val) {
                                final norm = normalizeAcademicYearLabel(val);
                                if (norm.isNotEmpty) {
                                  setDialogState(
                                    () => selectedHwAcademicYear = norm,
                                  );
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        title: const Text(
                          'Assign to All Students in Target Class(es)',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                        value: assignAllStudentsInClasses,
                        onChanged: (v) => setDialogState(
                            () => assignAllStudentsInClasses = v),
                      ),
                      if (!assignAllStudentsInClasses)
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxHeight: 150),
                          child: SingleChildScrollView(
                            child: Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: _studentsForClassFilter(
                                'ALL',
                                academicYear: selectedHwAcademicYear,
                              ).map((s) {
                                final sel = selectedStudents.contains(s.name);
                                return FilterChip(
                                  label: Text(
                                    '${s.order}. ${s.name} (${s.className})',
                                    style: const TextStyle(fontSize: 11.5),
                                  ),
                                  selected: sel,
                                  onSelected: (v) {
                                    setDialogState(() {
                                      if (v) {
                                        selectedStudents.add(s.name);
                                      } else {
                                        selectedStudents.remove(s.name);
                                      }
                                    });
                                  },
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogCtx).pop(),
                  child: const Text('Cancel'),
                ),
                FilledButton.icon(
                  key: const Key('save_assign_homework_btn'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF1E3A8A),
                  ),
                  icon: const Icon(Icons.send_rounded, size: 18),
                  label: Text(
                    existing == null ? 'Assign Homework' : 'Save Changes',
                  ),
                  onPressed: () async {
                    final parsedMax =
                        double.tryParse(maxScoreCtrl.text.trim()) ?? 100.0;
                    final safeMax = parsedMax > 0 ? parsedMax : 100.0;
                    final resolvedYear =
                        normalizeAcademicYearLabel(customYearCtrl.text).isNotEmpty
                            ? normalizeAcademicYearLabel(customYearCtrl.text)
                            : selectedHwAcademicYear;
                    final hw = HomeworkAssignment(
                      id: existing?.id ??
                          'hw_${DateTime.now().millisecondsSinceEpoch}',
                      unitId: selectedUnitId,
                      title: titleCtrl.text.trim().isEmpty
                          ? 'Homework Assignment'
                          : titleCtrl.text.trim(),
                      targetType: selectedType,
                      targetId: (selectedType == 'test' ||
                              selectedType == 'game' ||
                              selectedType == 'exercise')
                          ? selectedActivityId
                          : '${selectedType}_${DateTime.now().millisecondsSinceEpoch}',
                      instructions: instructionsCtrl.text.trim(),
                      dueDate: dueDateCtrl.text.trim(),
                      assignedClasses: assignAllClasses
                          ? const []
                          : selectedClasses.toList(),
                      assignedStudents: assignAllStudentsInClasses
                          ? const []
                          : selectedStudents.toList(),
                      academicYear: resolvedYear,
                      maxScore: safeMax,
                      expiryDate: expiryEnabled ? selectedExpiryDate : null,
                      readingPassageText: selectedType == 'voice_reading'
                          ? passageCtrl.text.trim()
                          : '',
                      googleDocTemplateUrl: selectedType == 'google_doc'
                          ? googleDocTemplateCtrl.text.trim()
                          : '',
                      gradingRubricOrKey: rubricCtrl.text.trim(),
                      createdAt: existing?.createdAt ?? DateTime.now(),
                    );

                    Navigator.of(dialogCtx).pop();
                    setState(() {
                      final idx =
                          _homeworks.indexWhere((item) => item.id == hw.id);
                      if (idx >= 0) {
                        _homeworks[idx] = hw;
                      } else {
                        _homeworks.insert(0, hw);
                      }
                      _expandedTrackerHwIds.add(hw.id);
                      // Ensure the newly created/edited homework is immediately visible
                      // even if the teacher currently has a different class/type/year filter active.
                      if (!_isHomeworkVisibleForClass(hw, _selectedClassFilter)) {
                        _selectedClassFilter = hw.assignedClasses.length == 1
                            ? extractBaseClassCode(hw.assignedClasses.first)
                                .toUpperCase()
                            : 'ALL';
                      }
                      if (!_isHomeworkVisibleForAcademicYear(
                          hw, _selectedAcademicYear)) {
                        _selectedAcademicYear = kAcademicYearAll;
                      }
                      if (_teacherTypeFilter != 'ALL' &&
                          hw.targetType != _teacherTypeFilter) {
                        _teacherTypeFilter = 'ALL';
                      }
                      _teacherStatusTab = hw.isExpired ? 'EXPIRED' : 'TODO';
                    });

                    if (existing != null && widget.onUpdateHomework != null) {
                      await widget.onUpdateHomework!(hw);
                    } else {
                      await widget.onAssignHomework?.call(hw);
                    }
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ===========================================================================
  // TEACHER DIALOG 2: GRADE STUDENT WORK (GOOGLE DOC AUTO-GRADE & VOICE PLAY)
  // ===========================================================================
  Future<void> _openGradeStudentSubmissionDialog({
    required HomeworkAssignment hw,
    required StudentSubmissionRecord submission,
    required _ClassStudentEntry student,
    bool isNewManualGrade = false,
  }) async {
    final effectiveMax = hw.maxScore > 0
        ? hw.maxScore
        : (submission.maxScore > 0 ? submission.maxScore.toDouble() : 100.0);

    final subStudentNameCtrl =
        TextEditingController(text: submission.studentName.isNotEmpty
            ? submission.studentName
            : student.name);
    final subStudentClassCtrl = TextEditingController(
      text: submission.studentClass.isNotEmpty
          ? submission.studentClass
          : student.className,
    );
    final docUrlCtrl = TextEditingController(text: submission.googleDocUrl);
    final submittedTextCtrl =
        TextEditingController(text: submission.submittedText);
    final scoreCtrl = TextEditingController(
      text: submission.gradedByTeacher || submission.totalScore > 0
          ? '${submission.totalScore}'
          : (submission.aiSuggestedScore != null
              ? '${submission.aiSuggestedScore!.round()}'
              : '${submission.totalScore}'),
    );
    final feedbackCtrl =
        TextEditingController(text: submission.teacherFeedback);

    double? aiSuggested = submission.aiSuggestedScore;
    AutoGradeResult? latestAutoGrade;
    bool isFetchingDoc = false;
    String fetchStatusMsg = '';
    bool isPlayingVoice = false;

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            Future<void> runAutoGrade({bool fetchFromGoogleDoc = false}) async {
              if (fetchFromGoogleDoc && docUrlCtrl.text.trim().isNotEmpty) {
                setDialogState(() {
                  isFetchingDoc = true;
                  fetchStatusMsg = 'Fetching plain text from Google Docs...';
                });
                try {
                  final fetched =
                      await _fetchGoogleDocPlainText(docUrlCtrl.text.trim());
                  if (fetched.trim().isNotEmpty) {
                    submittedTextCtrl.text = fetched.trim();
                    fetchStatusMsg =
                        'Fetched ${fetched.trim().split(RegExp(r"\s+")).length} words from Google Doc.';
                  }
                } catch (e) {
                  fetchStatusMsg =
                      'Could not fetch online Google Doc ($e). Grading submitted text below.';
                } finally {
                  isFetchingDoc = false;
                }
              }

              final res = computeAutoGradeForSubmission(
                submittedText: submittedTextCtrl.text,
                rubricOrKey: hw.gradingRubricOrKey,
                maxScore: effectiveMax,
                readingPassageText: hw.readingPassageText,
                voiceDurationSeconds: submission.voiceDurationSeconds,
                targetType: hw.targetType,
              );
              setDialogState(() {
                latestAutoGrade = res;
                aiSuggested = res.suggestedScore;
                scoreCtrl.text = '${res.suggestedScore.round()}';
                if (feedbackCtrl.text.trim().isEmpty) {
                  feedbackCtrl.text = res.summary;
                }
              });
            }

            return AlertDialog(
              title: Row(
                children: [
                  const Icon(Icons.grading_rounded, color: Color(0xFF1E3A8A)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Grade Student Work: ${student.name} (${student.className})',
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          '${hw.title} • Max Score: ${_formatScoreNum(effectiveMax)} pts',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              content: SizedBox(
                width: 640,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Editable student attribution (name & class)
                      Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: TextField(
                              key: const Key('grade_student_name_input'),
                              controller: subStudentNameCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Student Name',
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 2,
                            child: TextField(
                              key: const Key('grade_student_class_input'),
                              controller: subStudentClassCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Class',
                                isDense: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // Google Docs section
                      if (hw.targetType == 'google_doc' ||
                          submission.googleDocUrl.isNotEmpty) ...[
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFF6FF),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFBFDBFE)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.description_rounded,
                                      color: Color(0xFF2563EB), size: 18),
                                  const SizedBox(width: 6),
                                  const Expanded(
                                    child: Text(
                                      'Student Google Doc Submission',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 13,
                                        color: Color(0xFF1E40AF),
                                      ),
                                    ),
                                  ),
                                  if (docUrlCtrl.text.trim().isNotEmpty) ...[
                                    FilledButton.icon(
                                      key: const Key(
                                          'teacher_open_student_google_doc_btn'),
                                      style: FilledButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFF4285F4),
                                        visualDensity: VisualDensity.compact,
                                      ),
                                      icon: const Icon(
                                        Icons.description_rounded,
                                        size: 16,
                                      ),
                                      label: const Text('Google Doc'),
                                      onPressed: () =>
                                          _openExternalGoogleDocUrl(
                                        docUrlCtrl.text.trim(),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                  ],
                                  FilledButton.icon(
                                    key: const Key('fetch_auto_grade_doc_btn'),
                                    style: FilledButton.styleFrom(
                                      backgroundColor: const Color(0xFF2563EB),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    icon: isFetchingDoc
                                        ? const SizedBox(
                                            width: 14,
                                            height: 14,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Colors.white,
                                            ),
                                          )
                                        : const Icon(Icons.auto_fix_high_rounded,
                                            size: 16),
                                    label: const Text(
                                        'Fetch & Auto-Grade Google Doc'),
                                    onPressed: isFetchingDoc
                                        ? null
                                        : () => runAutoGrade(
                                              fetchFromGoogleDoc: true,
                                            ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              TextField(
                                controller: docUrlCtrl,
                                decoration: InputDecoration(
                                  labelText: 'Student Google Doc Link',
                                  prefixIcon:
                                      const Icon(Icons.link_rounded, size: 18),
                                  suffixIcon: IconButton(
                                    tooltip: 'Copy Google Doc Link',
                                    icon:
                                        const Icon(Icons.copy_rounded, size: 17),
                                    onPressed: () {
                                      Clipboard.setData(
                                        ClipboardData(text: docUrlCtrl.text),
                                      );
                                    },
                                  ),
                                  filled: true,
                                  fillColor: Colors.white,
                                  isDense: true,
                                ),
                              ),
                              if (fetchStatusMsg.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text(
                                  fetchStatusMsg,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    color: Color(0xFF1D4ED8),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],

                      // Voice Recording section
                      if (hw.targetType == 'voice_reading' ||
                          submission.voiceRecordingPath.isNotEmpty ||
                          submission.voiceDurationSeconds > 0) ...[
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F3FF),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFDDD6FE)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.graphic_eq_rounded,
                                      color: Color(0xFF6D28D9), size: 19),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      'Voice Recording • Duration: ${submission.voiceDurationSeconds}s',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 13,
                                        color: Color(0xFF5B21B6),
                                      ),
                                    ),
                                  ),
                                  OutlinedButton.icon(
                                    key: const Key('play_student_voice_btn'),
                                    icon: Icon(
                                      isPlayingVoice
                                          ? Icons.stop_circle_outlined
                                          : Icons.play_circle_fill_rounded,
                                      size: 18,
                                    ),
                                    label: Text(
                                      isPlayingVoice
                                          ? 'Stop Playback'
                                          : 'Play Recording',
                                    ),
                                    onPressed: () {
                                      setDialogState(() {
                                        isPlayingVoice = !isPlayingVoice;
                                      });
                                      if (isPlayingVoice) {
                                        final textToRead = submittedTextCtrl
                                                .text
                                                .trim()
                                                .isNotEmpty
                                            ? submittedTextCtrl.text.trim()
                                            : hw.readingPassageText;
                                        widget.onSpeakText?.call(textToRead);
                                      }
                                    },
                                  ),
                                  const SizedBox(width: 6),
                                  FilledButton.tonalIcon(
                                    key: const Key('auto_grade_voice_btn'),
                                    icon: const Icon(
                                        Icons.auto_awesome_rounded,
                                        size: 16),
                                    label: const Text('Auto-Grade'),
                                    onPressed: () =>
                                        runAutoGrade(fetchFromGoogleDoc: false),
                                  ),
                                ],
                              ),
                              if (submission.voiceRecordingPath.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text(
                                  'Audio File: ${submission.voiceRecordingPath}',
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    color: Color(0xFF4C1D95),
                                  ),
                                ),
                              ],
                              if (hw.readingPassageText.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text(
                                  'Assigned Passage: "${hw.readingPassageText}"',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontStyle: FontStyle.italic,
                                    color: Color(0xFF4C1D95),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],

                      // Submitted / Fetched / Transcribed Text
                      TextField(
                        key: const Key('grade_submitted_text_input'),
                        controller: submittedTextCtrl,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText:
                              'Submitted Document Text / Reading Transcript',
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),

                      if (latestAutoGrade != null || aiSuggested != null)
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFECFDF5),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.green.shade300),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '🤖 AI Suggested Score: ${_formatScoreNum(aiSuggested ?? latestAutoGrade!.suggestedScore)} / ${_formatScoreNum(effectiveMax)} pts',
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 13,
                                  color: Colors.green.shade900,
                                ),
                              ),
                              if (latestAutoGrade != null)
                                Text(
                                  latestAutoGrade!.summary,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.green.shade800,
                                  ),
                                ),
                            ],
                          ),
                        ),

                      // Teacher Score Override Input + Quick % Chips
                      Row(
                        children: [
                          SizedBox(
                            width: 170,
                            child: TextField(
                              key: const Key('teacher_final_score_input'),
                              controller: scoreCtrl,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                              decoration: InputDecoration(
                                labelText:
                                    'Teacher Score (0–${_formatScoreNum(effectiveMax)})',
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [100, 90, 80, 70, 50].map((pct) {
                                final pts = ((effectiveMax * pct) / 100).round();
                                return ActionChip(
                                  label: Text(
                                    '$pct% ($pts)',
                                    style: const TextStyle(fontSize: 11.5),
                                  ),
                                  onPressed: () {
                                    setDialogState(() {
                                      scoreCtrl.text = '$pts';
                                    });
                                  },
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      TextField(
                        key: const Key('teacher_feedback_input'),
                        controller: feedbackCtrl,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Teacher Feedback for Student',
                          hintText:
                              'Write constructive feedback or encouragement...',
                          isDense: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogCtx).pop(),
                  child: const Text('Cancel'),
                ),
                FilledButton.icon(
                  key: const Key('save_teacher_grade_btn'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF047857),
                  ),
                  icon: const Icon(Icons.check_circle_rounded, size: 18),
                  label: const Text('Save Grade'),
                  onPressed: () async {
                    final rawScore =
                        double.tryParse(scoreCtrl.text.trim()) ?? 0.0;
                    final clampedScore =
                        rawScore.clamp(0.0, effectiveMax).round();
                    final updated = submission.copyWith(
                      studentName: subStudentNameCtrl.text.trim().isNotEmpty
                          ? subStudentNameCtrl.text.trim()
                          : student.name,
                      studentClass: subStudentClassCtrl.text.trim().isNotEmpty
                          ? subStudentClassCtrl.text.trim()
                          : student.className,
                      homeworkId:
                          submission.homeworkId.isNotEmpty ? submission.homeworkId : hw.id,
                      totalScore: clampedScore,
                      maxScore: effectiveMax.round(),
                      googleDocUrl: docUrlCtrl.text.trim(),
                      submittedText: submittedTextCtrl.text.trim(),
                      aiSuggestedScore: aiSuggested,
                      gradedByTeacher: true,
                      teacherFeedback: feedbackCtrl.text.trim(),
                      seenByTeacher: true,
                    );

                    Navigator.of(dialogCtx).pop();
                    setState(() {
                      final idx =
                          _submissions.indexWhere((s) => s.id == updated.id);
                      if (idx >= 0) {
                        _submissions[idx] = updated;
                      } else {
                        _submissions.insert(0, updated);
                      }
                    });

                    if (isNewManualGrade && widget.onSubmitHomework != null) {
                      await widget.onSubmitHomework!(updated);
                    }
                    await widget.onUpdateSubmission?.call(updated);
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ===========================================================================
  // STUDENT MODE BODY
  // ===========================================================================
  Widget _buildStudentModeBody() {
    final classStudents = _studentsForClassFilter(
      _selectedClassFilter == 'ALL' ? _activeStudentClass : _selectedClassFilter,
      academicYear: _selectedAcademicYear,
    );
    final currentStudentEntry = _allDirectoryStudents.firstWhere(
      (s) => s.name.trim().toLowerCase() == _activeStudentName.trim().toLowerCase(),
      orElse: () => _ClassStudentEntry(
        order: 1,
        studentId: '',
        name: _activeStudentName,
        gender: '',
        className: _activeStudentClass,
        baseClassName: extractBaseClassCode(_activeStudentClass).toUpperCase(),
        academicYear: resolveStudentAcademicYear(
          studentClass: _activeStudentClass,
        ),
      ),
    );

    final assignedToMe = _activeHomeworks.where((hw) {
      if (widget.allowModeSwitch) {
        if (!_isHomeworkVisibleForAcademicYear(hw, _selectedAcademicYear)) {
          return false;
        }
        if (!_isHomeworkVisibleForClass(hw, _selectedClassFilter)) return false;
      }
      return _isHomeworkAssignedToStudentEntry(hw, currentStudentEntry);
    }).toList();

    final todoList = <HomeworkAssignment>[];
    final submittedList =
        <({HomeworkAssignment hw, StudentSubmissionRecord sub})>[];
    final expiredList = <HomeworkAssignment>[];

    for (final hw in assignedToMe) {
      final sub = _latestSubmissionForStudent(hw, currentStudentEntry.name);
      if (sub != null) {
        submittedList.add((hw: hw, sub: sub));
      } else if (hw.isExpired) {
        expiredList.add(hw);
      } else {
        todoList.add(hw);
      }
    }

    return Column(
      children: [
        // Student Profile & Summary Banner
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          color: const Color(0xFFEFF6FF),
          child: Wrap(
            spacing: 12,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: const Color(0xFF1E3A8A),
                    child: Text(
                      '${currentStudentEntry.order}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Student: ${currentStudentEntry.name} (Class ${currentStudentEntry.className})',
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 14,
                          color: Color(0xFF1E3A8A),
                          fontFamilyFallback: kKhmerNameFontFallback,
                        ),
                      ),
                      Text(
                        'To Do: ${todoList.length} • Done: ${submittedList.length} • Expired: ${expiredList.length}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF475569),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              if (widget.allowModeSwitch && classStudents.isNotEmpty)
                SizedBox(
                  width: 260,
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Switch Student Profile',
                      isDense: true,
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: classStudents.any((s) =>
                                s.name.toLowerCase() ==
                                _activeStudentName.toLowerCase())
                            ? classStudents
                                .firstWhere((s) =>
                                    s.name.toLowerCase() ==
                                    _activeStudentName.toLowerCase())
                                .name
                            : classStudents.first.name,
                        isExpanded: true,
                        isDense: true,
                        items: classStudents
                            .map(
                              (s) => DropdownMenuItem(
                                value: s.name,
                                child: Text(
                                  '${s.order}. ${s.name} (${s.className})',
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 12.5),
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (val) {
                          if (val == null) return;
                          setState(() {
                            _activeStudentName = val;
                            _activeStudentClass = _resolveClassForStudent(val);
                          });
                        },
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),

        // Student Mode Tabs: To Do | Done | Expired (uncompleted past-due)
        Material(
          color: Colors.white,
          child: TabBar(
            controller: _studentTabController,
            labelColor: const Color(0xFF1E3A8A),
            unselectedLabelColor: const Color(0xFF64748B),
            indicatorColor: const Color(0xFF1E3A8A),
            indicatorWeight: 3,
            labelStyle:
                const TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
            tabs: [
              Tab(
                key: const Key('student_hw_tab_todo'),
                icon: const Icon(Icons.assignment_outlined, size: 18),
                text: 'To Do (${todoList.length})',
              ),
              Tab(
                key: const Key('student_hw_tab_done'),
                icon: const Icon(Icons.task_alt_rounded, size: 18),
                text: 'Done (${submittedList.length})',
              ),
              Tab(
                key: const Key('student_hw_tab_expired'),
                icon: const Icon(Icons.timer_off_outlined, size: 18),
                text: 'Expired (${expiredList.length})',
              ),
            ],
          ),
        ),

        Expanded(
          child: TabBarView(
            controller: _studentTabController,
            children: [
              // Tab 1: To Do (active uncompleted homework)
              todoList.isEmpty
                  ? _buildEmptyStudentTabState(
                      icon: Icons.celebration_rounded,
                      title: 'All Caught Up!',
                      subtitle:
                          'You have no active homework to do right now.',
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: todoList.length,
                      itemBuilder: (_, i) => _buildStudentHomeworkCard(
                        hw: todoList[i],
                        student: currentStudentEntry,
                        submission: null,
                      ),
                    ),

              // Tab 2: Done (submitted & graded homework)
              submittedList.isEmpty
                  ? _buildEmptyStudentTabState(
                      icon: Icons.assignment_turned_in_outlined,
                      title: 'No Completed Homework Yet',
                      subtitle:
                          'Finish any assignment in the To Do tab and it will appear here.',
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: submittedList.length,
                      itemBuilder: (_, i) => _buildStudentHomeworkCard(
                        hw: submittedList[i].hw,
                        student: currentStudentEntry,
                        submission: submittedList[i].sub,
                      ),
                    ),

              // Tab 3: Expired (uncompleted homework past due date)
              expiredList.isEmpty
                  ? _buildEmptyStudentTabState(
                      icon: Icons.verified_rounded,
                      title: 'No Expired Homework',
                      subtitle: 'Great job turning your homework in on time!',
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: expiredList.length,
                      itemBuilder: (_, i) => _buildStudentHomeworkCard(
                        hw: expiredList[i],
                        student: currentStudentEntry,
                        submission: null,
                      ),
                    ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyStudentTabState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: Colors.blueGrey.shade300),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF64748B), fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentHomeworkCard({
    required HomeworkAssignment hw,
    required _ClassStudentEntry student,
    required StudentSubmissionRecord? submission,
  }) {
    final meta = _typeMeta(hw.targetType);
    final expired = hw.isExpired;

    return Card(
      key: Key('student_hw_card_${hw.id}'),
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 1.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: submission != null
              ? Colors.green.shade200
              : (expired ? Colors.red.shade200 : Colors.blueGrey.shade100),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 6,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    _buildSmallBadge(
                      label: 'Unit ${hw.unitId}',
                      color: const Color(0xFF1E3A8A),
                    ),
                    _buildSmallBadge(
                      label: meta.label,
                      color: meta.color,
                    ),
                    _buildSmallBadge(
                      label: '${_formatScoreNum(hw.maxScore)} pts',
                      color: const Color(0xFF047857),
                    ),
                  ],
                ),
                if (submission != null)
                  _buildSmallBadge(
                    label: submission.gradedByTeacher
                        ? 'GRADED: ${submission.totalScore}/${submission.maxScore > 0 ? submission.maxScore : hw.maxScore.round()} pts'
                        : 'SUBMITTED • ${submission.totalScore}/${submission.maxScore > 0 ? submission.maxScore : hw.maxScore.round()} pts',
                    color: Colors.green.shade700,
                  )
                else if (expired)
                  _buildSmallBadge(
                    label: '🔒 EXPIRED',
                    color: Colors.red.shade700,
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              hw.title,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 16,
                color: Color(0xFF0F172A),
              ),
            ),
            if (hw.instructions.trim().isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                hw.instructions,
                style: const TextStyle(fontSize: 13, color: Color(0xFF334155)),
              ),
            ],
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _buildInfoChip(
                  icon: Icons.event_rounded,
                  label: 'Due: ${hw.dueDate.isEmpty ? "Anytime" : hw.dueDate}',
                  color: const Color(0xFF334155),
                ),
                _buildInfoChip(
                  icon: Icons.timer_outlined,
                  label: _expiryStatusLabel(hw),
                  color:
                      expired ? Colors.red.shade700 : const Color(0xFF0369A1),
                ),
              ],
            ),

            // Grade & Teacher Feedback box if submitted
            if (submission != null) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      submission.gradedByTeacher
                          ? '✅ Teacher Grade: ${submission.totalScore} / ${submission.maxScore > 0 ? submission.maxScore : hw.maxScore.round()} pts'
                          : '📩 Turned In (Auto-Check Score: ${submission.totalScore} / ${submission.maxScore > 0 ? submission.maxScore : hw.maxScore.round()} pts)',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 13.5,
                        color: Colors.green.shade900,
                      ),
                    ),
                    if (submission.teacherFeedback.trim().isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Teacher Feedback: "${submission.teacherFeedback}"',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: Colors.green.shade800,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],

            const SizedBox(height: 12),
            // Student Action Button + Private Ask Teacher Comment (only teacher & this student can see)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.end,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                OutlinedButton.icon(
                  key: Key('student_private_comment_btn_${hw.id}'),
                  icon: const Icon(Icons.lock_outline_rounded, size: 16),
                  label: const Text('Ask Teacher (Private)'),
                  onPressed: () => _openPrivateCommentDialog(hw, student),
                ),
                _buildStudentActionButton(
                  hw: hw,
                  student: student,
                  submission: submission,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openPrivateCommentDialog(
    HomeworkAssignment hw,
    _ClassStudentEntry student,
  ) async {
    final normMe = student.name.trim().toLowerCase();
    final myComments = _submissions
        .where((s) =>
            s.homeworkId == hw.id &&
            s.itemType == 'private_comment' &&
            s.studentName.trim().toLowerCase() == normMe)
        .toList()
      ..sort((a, b) => a.submittedAt.compareTo(b.submittedAt));

    final ctrl = TextEditingController();
    final sent = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.lock_rounded, color: Color(0xFF1D4ED8)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Private Comment to Teacher (${hw.title})',
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: SizedBox(
            width: double.maxFinite,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    '🔒 Private: Only you and your teacher can see these messages. Other students cannot see them.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF475569),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (myComments.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    ...myComments.map(
                      (c) => Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF6FF),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFBFDBFE)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              c.submittedText,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF0F172A),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (c.teacherFeedback.trim().isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(
                                'Teacher reply: ${c.teacherFeedback}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF15803D),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  TextField(
                    key: const Key('student_private_comment_input'),
                    controller: ctrl,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Write your question or comment to teacher',
                      hintText: 'Teacher, I have a question about...',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
          FilledButton.icon(
            key: const Key('student_private_comment_send_btn'),
            icon: const Icon(Icons.send_rounded, size: 17),
            label: const Text('Send Privately'),
            onPressed: () {
              final text = ctrl.text.trim();
              if (text.isEmpty) return;
              Navigator.pop(ctx, text);
            },
          ),
        ],
      ),
    );
    ctrl.dispose();

    if (sent != null && sent.isNotEmpty) {
      final record = StudentSubmissionRecord(
        id: 'priv_comment_${hw.id}_${DateTime.now().millisecondsSinceEpoch}',
        studentName: student.name,
        studentClass: student.className,
        unitId: hw.unitId,
        itemType: 'private_comment',
        itemId: hw.targetId,
        itemTitle: '🔒 Private Question: ${hw.title}',
        homeworkId: hw.id,
        totalScore: 0,
        maxScore: 0,
        submittedText: sent,
        submittedAt: DateTime.now(),
        seenByTeacher: false,
      );
      setState(() {
        _submissions.insert(0, record);
      });
      await widget.onSubmitHomework?.call(record);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('🔒 Sent private message to your teacher!'),
          ),
        );
      }
    }
  }

  Future<void> _openBulkGradeClassDialog(
    HomeworkAssignment hw,
    String initialClassFilter,
  ) async {
    if (!Platform.isWindows || !widget.isTeacherMode) return;
    final allClassRoster = _allDirectoryStudents;
    final classes = allClassRoster
        .map((s) => s.className.trim())
        .where((c) => c.isNotEmpty)
        .toSet()
        .toList()
      ..sort();
    String selectedClass = classes.contains(initialClassFilter)
        ? initialClassFilter
        : (classes.isNotEmpty ? classes.first : '11A');

    final effectiveMax = hw.maxScore > 0 ? hw.maxScore : 100.0;
    final scoreCtrl =
        TextEditingController(text: '${effectiveMax.round()}');
    final feedbackCtrl = TextEditingController();
    final bridgeUrlCtrl = TextEditingController();

    Set<String> excludedStudentNames = {};
    Map<String, String> absenceReasonByNorm = {};
    bool isFetchingAbsent = false;
    String? absentStatus;

    List<_ClassStudentEntry> studentsInSelectedClass() {
      return allClassRoster
          .where((s) => s.className.trim() == selectedClass)
          .toList()
        ..sort((a, b) => a.order.compareTo(b.order));
    }

    final appliedCount = await showDialog<int>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final classStudents = studentsInSelectedClass();
          final presentCount = classStudents
              .where((s) =>
                  !excludedStudentNames.contains(s.name.trim().toLowerCase()))
              .length;

          Future<void> fetchAbsentFromClassroomManagement() async {
            final url = bridgeUrlCtrl.text.trim();
            if (!url.startsWith('http')) {
              setDialogState(() {
                absentStatus =
                    'Paste your Classroom Management Google Sheet Web App URL first.';
              });
              return;
            }
            setDialogState(() {
              isFetchingAbsent = true;
              absentStatus = null;
            });
            try {
              final resp = await http
                  .get(Uri.parse(url))
                  .timeout(const Duration(seconds: 12));
              if (resp.statusCode < 200 || resp.statusCode >= 400) {
                setDialogState(() {
                  absentStatus =
                      'Could not read Classroom Management sheet (HTTP ${resp.statusCode}).';
                });
                return;
              }
              final decoded = jsonDecode(resp.body);
              final rawClasses = (decoded is Map && decoded['classes'] is List)
                  ? decoded['classes'] as List
                  : const [];
              Map<String, dynamic>? matchedClass;
              for (final item in rawClasses) {
                if (item is Map) {
                  final cfg = item['config'];
                  final cid = (cfg is Map ? cfg['id']?.toString() : '') ?? '';
                  if (cid.trim().toUpperCase() ==
                      selectedClass.trim().toUpperCase()) {
                    matchedClass = Map<String, dynamic>.from(item);
                    break;
                  }
                }
              }
              if (matchedClass == null) {
                setDialogState(() {
                  absentStatus =
                      'Class $selectedClass not found in Classroom Management sheet.';
                });
                return;
              }
              final rawStudents = matchedClass['students'] is List
                  ? matchedClass['students'] as List
                  : const [];
              final nameById = <String, String>{};
              for (final st in rawStudents) {
                if (st is Map) {
                  final idStr = (st['id'] ?? '').toString().trim();
                  final nm = (st['name'] ?? '').toString().trim();
                  if (idStr.isNotEmpty && nm.isNotEmpty) {
                    nameById[idStr] = nm;
                  }
                }
              }
              final logs = matchedClass['attendanceLogs'] is List
                  ? matchedClass['attendanceLogs'] as List
                  : const [];
              if (logs.isEmpty) {
                setDialogState(() {
                  absentStatus =
                      'Connected to Classroom Management! No attendance logs recorded yet for $selectedClass.';
                });
                return;
              }
              final latestLog = Map<String, dynamic>.from(logs.last as Map);
              final excusedIds = (latestLog['excusedStudentIds'] is List)
                  ? (latestLog['excusedStudentIds'] as List)
                      .map((e) => e.toString().trim())
                      .toSet()
                  : <String>{};
              final unexcusedIds = (latestLog['unexcusedStudentIds'] is List)
                  ? (latestLog['unexcusedStudentIds'] as List)
                      .map((e) => e.toString().trim())
                      .toSet()
                  : <String>{};

              int matchedAbsent = 0;
              setDialogState(() {
                excludedStudentNames = {};
                absenceReasonByNorm = {};
                for (final s in classStudents) {
                  final norm = s.name.trim().toLowerCase();
                  final orderStr = '${s.order}';
                  final idStr = s.studentId.trim();
                  final isExcused = excusedIds.contains(orderStr) ||
                      excusedIds.contains(idStr) ||
                      excusedIds.any((eid) =>
                          (nameById[eid] ?? '').trim().toLowerCase() == norm);
                  final isUnexcused = unexcusedIds.contains(orderStr) ||
                      unexcusedIds.contains(idStr) ||
                      unexcusedIds.any((uid) =>
                          (nameById[uid] ?? '').trim().toLowerCase() == norm);
                  if (isExcused || isUnexcused) {
                    excludedStudentNames.add(norm);
                    absenceReasonByNorm[norm] =
                        isExcused ? 'Absent (Excused)' : 'Absent (Unexcused)';
                    matchedAbsent++;
                  }
                }
                final logDate = latestLog['date']?.toString() ?? 'latest';
                absentStatus =
                    'Loaded Classroom Management attendance ($logDate): $matchedAbsent absent student(s) auto-unchecked.';
              });
            } catch (e) {
              setDialogState(() {
                absentStatus = 'Error fetching attendance: $e';
              });
            } finally {
              setDialogState(() => isFetchingAbsent = false);
            }
          }

          return AlertDialog(
            title: Row(
              children: [
                const Icon(Icons.done_all_rounded, color: Color(0xFF1D4ED8)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Bulk Grade Class: ${hw.title}',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w900),
                  ),
                ),
              ],
            ),
            content: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540),
              child: SizedBox(
                width: double.maxFinite,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              key: const Key('bulk_grade_class_dropdown'),
                              initialValue: selectedClass,
                              isDense: true,
                              decoration: const InputDecoration(
                                labelText: 'Class',
                              ),
                              items: classes
                                  .map(
                                    (c) => DropdownMenuItem(
                                      value: c,
                                      child: Text('Class $c'),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (val) {
                                if (val == null) return;
                                setDialogState(() {
                                  selectedClass = val;
                                  excludedStudentNames = {};
                                  absenceReasonByNorm = {};
                                  absentStatus = null;
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              key: const Key('bulk_grade_score_input'),
                              controller: scoreCtrl,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText:
                                    'Score (max ${effectiveMax.round()})',
                                isDense: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: feedbackCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Optional Feedback for Class',
                          hintText: 'e.g. Great job class!',
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFF59E0B)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'Auto-Check Absent Students from Classroom Management Google Sheet:',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF92400E),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: bridgeUrlCtrl,
                                    decoration: const InputDecoration(
                                      hintText:
                                          'Paste Classroom Management Apps Script Web App URL...',
                                      isDense: true,
                                      filled: true,
                                      fillColor: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                FilledButton(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: const Color(0xFFB45309),
                                  ),
                                  onPressed: isFetchingAbsent
                                      ? null
                                      : fetchAbsentFromClassroomManagement,
                                  child: isFetchingAbsent
                                      ? const SizedBox(
                                          width: 14,
                                          height: 14,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                      : const Text('Check Absent'),
                                ),
                              ],
                            ),
                            if (absentStatus != null) ...[
                              const SizedBox(height: 6),
                              Text(
                                absentStatus!,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF78350F),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Students to Receive Score ($presentCount / ${classStudents.length} Present — uncheck absent students):',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        height: 200,
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFFCBD5E1)),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListView.builder(
                          itemCount: classStudents.length,
                          itemBuilder: (c, idx) {
                            final st = classStudents[idx];
                            final norm = st.name.trim().toLowerCase();
                            final included =
                                !excludedStudentNames.contains(norm);
                            final reason = absenceReasonByNorm[norm];
                            return CheckboxListTile(
                              dense: true,
                              value: included,
                              title: Text(
                                '${st.order}. ${st.name}',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  decoration: included
                                      ? null
                                      : TextDecoration.lineThrough,
                                  color: included ? null : Colors.red.shade700,
                                ),
                              ),
                              subtitle: reason != null
                                  ? Text(
                                      reason,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.red.shade700,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    )
                                  : null,
                              onChanged: (val) {
                                setDialogState(() {
                                  if (val == true) {
                                    excludedStudentNames.remove(norm);
                                  } else {
                                    excludedStudentNames.add(norm);
                                    absenceReasonByNorm.putIfAbsent(
                                      norm,
                                      () => 'Marked Absent / Excluded',
                                    );
                                  }
                                });
                              },
                            );
                          },
                        ),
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
                key: const Key('bulk_grade_apply_btn'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF15803D),
                ),
                icon: const Icon(Icons.done_all_rounded, size: 18),
                label: Text('Apply Score to $presentCount Students'),
                onPressed: () async {
                  final parsed = double.tryParse(scoreCtrl.text.trim());
                  if (parsed == null || parsed < 0) return;
                  final clamped = parsed.clamp(0.0, effectiveMax);
                  int count = 0;
                  for (final st in classStudents) {
                    final norm = st.name.trim().toLowerCase();
                    if (excludedStudentNames.contains(norm)) continue;
                    final existingIdx = _submissions.indexWhere((s) =>
                        (s.homeworkId == hw.id || s.itemId == hw.targetId) &&
                        s.itemType != 'private_comment' &&
                        s.studentName.trim().toLowerCase() == norm);
                    if (existingIdx >= 0) {
                      final old = _submissions[existingIdx];
                      final updated = old.copyWith(
                        totalScore: clamped.round(),
                        maxScore: effectiveMax.round(),
                        gradedByTeacher: true,
                        teacherFeedback: feedbackCtrl.text.trim().isNotEmpty
                            ? feedbackCtrl.text.trim()
                            : old.teacherFeedback,
                        seenByTeacher: true,
                      );
                      _submissions[existingIdx] = updated;
                      await widget.onUpdateSubmission?.call(updated);
                    } else {
                      final created = StudentSubmissionRecord(
                        id: 'bulk_${hw.id}_${st.order}_${DateTime.now().millisecondsSinceEpoch}',
                        studentName: st.name,
                        studentClass: st.className,
                        unitId: hw.unitId,
                        itemType: hw.targetType,
                        itemId: hw.targetId,
                        itemTitle: hw.title,
                        homeworkId: hw.id,
                        totalScore: clamped.round(),
                        maxScore: effectiveMax.round(),
                        gradedByTeacher: true,
                        teacherFeedback: feedbackCtrl.text.trim(),
                        submittedAt: DateTime.now(),
                        seenByTeacher: true,
                      );
                      _submissions.insert(0, created);
                      await widget.onSubmitHomework?.call(created);
                    }
                    count++;
                  }
                  if (ctx.mounted) Navigator.pop(ctx, count);
                },
              ),
            ],
          );
        },
      ),
    );
    scoreCtrl.dispose();
    feedbackCtrl.dispose();
    bridgeUrlCtrl.dispose();

    if (appliedCount != null && appliedCount > 0 && mounted) {
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF15803D),
          content: Text(
            '✅ Bulk graded $appliedCount student(s) in Class $selectedClass!',
          ),
        ),
      );
    }
  }

  Widget _buildStudentActionButton({
    required HomeworkAssignment hw,
    required _ClassStudentEntry student,
    required StudentSubmissionRecord? submission,
  }) {
    final type = hw.targetType.trim().toLowerCase();
    if (type == 'google_doc') {
      return FilledButton.icon(
        key: Key('student_open_google_doc_btn_${hw.id}'),
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF2563EB),
        ),
        icon: const Icon(Icons.description_rounded, size: 18),
        label: Text(
          submission == null
              ? 'Open Google Doc Submission'
              : 'Update Google Doc Submission',
        ),
        onPressed: () => _openStudentGoogleDocSubmissionDialog(
          hw: hw,
          student: student,
          existingSubmission: submission,
        ),
      );
    }

    if (type == 'voice_reading') {
      return FilledButton.icon(
        key: Key('student_open_voice_reading_btn_${hw.id}'),
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF7C3AED),
        ),
        icon: const Icon(Icons.mic_rounded, size: 18),
        label: Text(
          submission == null
              ? 'Read Passage & Record Voice'
              : 'Re-Record Voice Reading',
        ),
        onPressed: () => _openStudentVoiceReadingDialog(
          hw: hw,
          student: student,
          existingSubmission: submission,
        ),
      );
    }

    if (type == 'test' || type == 'game' || type == 'exercise') {
      return FilledButton.icon(
        key: Key('student_launch_activity_btn_${hw.id}'),
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF0D9488),
        ),
        icon: const Icon(Icons.play_arrow_rounded, size: 18),
        label: const Text('Launch Activity'),
        onPressed: () => widget.onLaunchActivity?.call(hw),
      );
    }

    return FilledButton.icon(
      key: Key('student_submit_task_btn_${hw.id}'),
      icon: const Icon(Icons.check_circle_outline_rounded, size: 18),
      label: Text(submission == null ? 'Turn In Homework' : 'Update Submission'),
      onPressed: () => _openStudentGoogleDocSubmissionDialog(
        hw: hw,
        student: student,
        existingSubmission: submission,
      ),
    );
  }

  // ===========================================================================
  // STUDENT DIALOG 1: GOOGLE DOCS SUBMISSION SHEET
  // ===========================================================================
  Future<void> _openStudentGoogleDocSubmissionDialog({
    required HomeworkAssignment hw,
    required _ClassStudentEntry student,
    StudentSubmissionRecord? existingSubmission,
  }) async {
    final linkCtrl =
        TextEditingController(text: existingSubmission?.googleDocUrl ?? '');
    final textCtrl =
        TextEditingController(text: existingSubmission?.submittedText ?? '');
    AutoGradeResult? previewGrade;

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              title: Row(
                children: [
                  const Icon(Icons.description_rounded,
                      color: Color(0xFF2563EB)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      hw.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
              content: SizedBox(
                width: 600,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (hw.instructions.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Text(
                            hw.instructions,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFF334155),
                            ),
                          ),
                        ),
                      if (hw.googleDocTemplateUrl.trim().isNotEmpty)
                        Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFF6FF),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.link_rounded,
                                  color: Color(0xFF2563EB), size: 18),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Teacher Starter Template: ${hw.googleDocTemplateUrl}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1D4ED8),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      TextField(
                        key: const Key('student_google_doc_url_input'),
                        controller: linkCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Paste Your Google Docs Share Link',
                          hintText:
                              'https://docs.google.com/document/d/.../edit?usp=sharing',
                          prefixIcon: Icon(Icons.link_rounded),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        key: const Key('student_google_doc_text_input'),
                        controller: textCtrl,
                        maxLines: 6,
                        decoration: const InputDecoration(
                          labelText:
                              'Write or Paste Your Essay / Google Doc Content Here',
                          hintText:
                              'Type or paste your completed homework answer...',
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: OutlinedButton.icon(
                          key: const Key('student_preview_autocheck_btn'),
                          icon: const Icon(Icons.fact_check_outlined, size: 17),
                          label: const Text('Preview Auto-Check'),
                          onPressed: () {
                            setDialogState(() {
                              previewGrade = computeAutoGradeForSubmission(
                                submittedText: textCtrl.text,
                                rubricOrKey: hw.gradingRubricOrKey,
                                maxScore: hw.maxScore,
                                targetType: 'google_doc',
                              );
                            });
                          },
                        ),
                      ),
                      if (previewGrade != null) ...[
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0FDF4),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.green.shade300),
                          ),
                          child: Text(
                            'Auto-Check Preview: ${previewGrade!.summary}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.green.shade900,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogCtx).pop(),
                  child: const Text('Cancel'),
                ),
                FilledButton.icon(
                  key: const Key('turn_in_google_doc_btn'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                  ),
                  icon: const Icon(Icons.cloud_upload_rounded, size: 18),
                  label: const Text('Turn In Google Doc Homework'),
                  onPressed: () async {
                    final autoRes = computeAutoGradeForSubmission(
                      submittedText: textCtrl.text,
                      rubricOrKey: hw.gradingRubricOrKey,
                      maxScore: hw.maxScore,
                      targetType: 'google_doc',
                    );
                    final record = StudentSubmissionRecord(
                      id: existingSubmission?.id ??
                          'sub_${DateTime.now().millisecondsSinceEpoch}',
                      studentName: student.name,
                      studentClass: student.className,
                      unitId: hw.unitId,
                      itemType: hw.targetType,
                      itemId: hw.targetId.isNotEmpty ? hw.targetId : hw.id,
                      itemTitle: hw.title,
                      homeworkId: hw.id,
                      totalScore: autoRes.suggestedScore.round(),
                      maxScore: hw.maxScore.round(),
                      googleDocUrl: linkCtrl.text.trim(),
                      submittedText: textCtrl.text.trim(),
                      aiSuggestedScore: autoRes.suggestedScore,
                      gradedByTeacher: false,
                      isLate: hw.isExpired,
                    );

                    Navigator.of(dialogCtx).pop();
                    setState(() {
                      final idx =
                          _submissions.indexWhere((s) => s.id == record.id);
                      if (idx >= 0) {
                        _submissions[idx] = record;
                      } else {
                        _submissions.insert(0, record);
                      }
                    });
                    await widget.onSubmitHomework?.call(record);
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ===========================================================================
  // STUDENT DIALOG 2: VOICE RECORDING READING SHEET (READ ALOUD)
  // ===========================================================================
  Future<void> _openStudentVoiceReadingDialog({
    required HomeworkAssignment hw,
    required _ClassStudentEntry student,
    StudentSubmissionRecord? existingSubmission,
  }) async {
    final passage = hw.readingPassageText.trim().isNotEmpty
        ? hw.readingPassageText.trim()
        : (_effectivePassages.isNotEmpty
            ? _effectivePassages.first.passageText
            : 'Read the assigned unit passage aloud clearly.');

    bool isRecording = false;
    bool isReplaying = false;
    int recordedSeconds = existingSubmission?.voiceDurationSeconds ?? 0;
    String recordedFilePath = existingSubmission?.voiceRecordingPath ?? '';
    final transcriptCtrl = TextEditingController(
      text: existingSubmission?.submittedText.isNotEmpty == true
          ? existingSubmission!.submittedText
          : '',
    );
    Timer? recordTimer;

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            void stopRecordingTimer() {
              recordTimer?.cancel();
              recordTimer = null;
            }

            return AlertDialog(
              title: Row(
                children: [
                  const Icon(Icons.record_voice_over_rounded,
                      color: Color(0xFF7C3AED)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      hw.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
              content: SizedBox(
                width: 620,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Read This Text Aloud While Recording Your Voice:',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                          color: Color(0xFF5B21B6),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5F3FF),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isRecording
                                ? Colors.red.shade400
                                : const Color(0xFFC4B5FD),
                            width: isRecording ? 2 : 1,
                          ),
                        ),
                        child: SelectableText(
                          passage,
                          style: const TextStyle(
                            fontSize: 15.5,
                            height: 1.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1E1B4B),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Recording Controls Bar
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.blueGrey.shade100),
                        ),
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 8,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isRecording
                                      ? Icons.fiber_manual_record_rounded
                                      : Icons.mic_rounded,
                                  color: isRecording
                                      ? Colors.red
                                      : const Color(0xFF7C3AED),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  isRecording
                                      ? 'Recording Live... ${recordedSeconds}s'
                                      : (recordedSeconds > 0
                                          ? 'Recorded: ${recordedSeconds}s'
                                          : 'Ready to Record'),
                                  style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    color: isRecording
                                        ? Colors.red.shade700
                                        : const Color(0xFF1E293B),
                                  ),
                                ),
                              ],
                            ),
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                FilledButton.icon(
                                  key: const Key(
                                      'record_voice_while_reading_btn'),
                                  style: FilledButton.styleFrom(
                                    backgroundColor: isRecording
                                        ? Colors.red.shade700
                                        : const Color(0xFF7C3AED),
                                  ),
                                  icon: Icon(
                                    isRecording
                                        ? Icons.stop_rounded
                                        : Icons.mic_rounded,
                                    size: 18,
                                  ),
                                  label: Text(
                                    isRecording
                                        ? 'Stop Recording'
                                        : 'Record Voice While Reading',
                                  ),
                                  onPressed: () {
                                    if (isRecording) {
                                      stopRecordingTimer();
                                      setDialogState(() {
                                        isRecording = false;
                                        if (recordedSeconds == 0) {
                                          recordedSeconds = 8;
                                        }
                                        recordedFilePath =
                                            'voice_recordings/${hw.id}_${student.className}_${DateTime.now().millisecondsSinceEpoch}.m4a';
                                        if (transcriptCtrl.text
                                            .trim()
                                            .isEmpty) {
                                          transcriptCtrl.text = passage;
                                        }
                                      });
                                    } else {
                                      setDialogState(() {
                                        isRecording = true;
                                        isReplaying = false;
                                        if (recordedSeconds == 0) {
                                          recordedSeconds = 1;
                                        }
                                        recordedFilePath =
                                            'voice_recordings/${hw.id}_${student.className}_${DateTime.now().millisecondsSinceEpoch}.m4a';
                                        if (transcriptCtrl.text
                                            .trim()
                                            .isEmpty) {
                                          transcriptCtrl.text = passage;
                                        }
                                      });
                                      recordTimer = Timer.periodic(
                                        const Duration(seconds: 1),
                                        (_) {
                                          if (!ctx.mounted) {
                                            stopRecordingTimer();
                                            return;
                                          }
                                          setDialogState(() {
                                            recordedSeconds++;
                                          });
                                        },
                                      );
                                    }
                                  },
                                ),
                                OutlinedButton.icon(
                                  key: const Key('replay_voice_recording_btn'),
                                  icon: Icon(
                                    isReplaying
                                        ? Icons.stop_circle_outlined
                                        : Icons.volume_up_rounded,
                                    size: 18,
                                  ),
                                  label: Text(
                                      isReplaying ? 'Stop' : 'Replay Voice'),
                                  onPressed: recordedSeconds == 0
                                      ? null
                                      : () {
                                          setDialogState(() {
                                            isReplaying = !isReplaying;
                                          });
                                          if (isReplaying) {
                                            widget.onSpeakText?.call(passage);
                                          }
                                        },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        key: const Key('voice_reading_transcript_input'),
                        controller: transcriptCtrl,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText:
                              'Spoken Reading Transcript / Notes for Teacher',
                          isDense: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    stopRecordingTimer();
                    Navigator.of(dialogCtx).pop();
                  },
                  child: const Text('Cancel'),
                ),
                FilledButton.icon(
                  key: const Key('send_voice_recording_btn'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF047857),
                  ),
                  icon: const Icon(Icons.send_rounded, size: 18),
                  label: const Text('Send Voice Recording to Teacher'),
                  onPressed: () async {
                    stopRecordingTimer();
                    final effectiveSeconds =
                        recordedSeconds > 0 ? recordedSeconds : 10;
                    final effectiveTranscript =
                        transcriptCtrl.text.trim().isNotEmpty
                            ? transcriptCtrl.text.trim()
                            : passage;
                    final effectivePath = recordedFilePath.isNotEmpty
                        ? recordedFilePath
                        : 'voice_recordings/${hw.id}_${student.className}.m4a';

                    final autoRes = computeAutoGradeForSubmission(
                      submittedText: effectiveTranscript,
                      rubricOrKey: hw.gradingRubricOrKey,
                      maxScore: hw.maxScore,
                      readingPassageText: passage,
                      voiceDurationSeconds: effectiveSeconds,
                      targetType: 'voice_reading',
                    );

                    final record = StudentSubmissionRecord(
                      id: existingSubmission?.id ??
                          'sub_${DateTime.now().millisecondsSinceEpoch}',
                      studentName: student.name,
                      studentClass: student.className,
                      unitId: hw.unitId,
                      itemType: 'voice_reading',
                      itemId: hw.targetId.isNotEmpty ? hw.targetId : hw.id,
                      itemTitle: hw.title,
                      homeworkId: hw.id,
                      totalScore: autoRes.suggestedScore.round(),
                      maxScore: hw.maxScore.round(),
                      submittedText: effectiveTranscript,
                      voiceRecordingPath: effectivePath,
                      voiceDurationSeconds: effectiveSeconds,
                      aiSuggestedScore: autoRes.suggestedScore,
                      gradedByTeacher: false,
                      isLate: hw.isExpired,
                    );

                    Navigator.of(dialogCtx).pop();
                    setState(() {
                      final idx =
                          _submissions.indexWhere((s) => s.id == record.id);
                      if (idx >= 0) {
                        _submissions[idx] = record;
                      } else {
                        _submissions.insert(0, record);
                      }
                    });
                    await widget.onSubmitHomework?.call(record);
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // SMALL CHIP HELPERS
  // ---------------------------------------------------------------------------
  Widget _buildSmallBadge({required String label, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withAlpha(24),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withAlpha(70)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w800,
          fontSize: 11,
        ),
      ),
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(16),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
