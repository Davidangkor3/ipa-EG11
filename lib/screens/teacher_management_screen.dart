import '../utils/io_compat.dart';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../book_content_seed.dart';
import '../data/class_11a_roster_seed.dart';
import '../models/vocab_models.dart';
import '../services/xlsx_export_service.dart';
import '../utils/app_logic_helpers.dart';
import '../utils/roster_import_parser.dart';
import 'homework_report_card_dialog.dart';
import 'reward_wheel_dialog.dart';
import 'unit_unlock_dialog.dart';

/// Full-screen Teacher Management Center for monitoring student profiles,
/// class roster, task completion (Done vs Not Done), live submissions,
/// scoring analytics across all units, `.xlsx` export, homework, and announcements.
class TeacherManagementScreen extends StatefulWidget {
  final List<BookUnitConfig> units;
  final List<UnitTestModel> unitTests;
  final List<VocabCategory> categories;
  final List<HomeworkAssignment> homeworks;
  final List<StudentSubmissionRecord> submissions;
  final List<LeaderboardEntry> leaderboard;
  final List<String> classRoster;
  final List<ReadAlongPassageModel> readAlongPassages;
  final List<CustomLessonTask> customTasks;
  final int initialTabIndex;
  final String initialAcademicYear;
  final Future<void> Function(HomeworkAssignment newHw) onAssignHomework;
  final Future<void> Function(HomeworkAssignment updatedHw)? onUpdateHomework;
  final Future<void> Function(String homeworkId) onDeleteHomework;
  final Future<void> Function(StudentSubmissionRecord updatedSub)?
      onUpdateSubmission;
  final Future<void> Function(List<String> updatedRoster) onUpdateRoster;
  final Future<void> Function(String studentName, String className)?
      onUpdateStudentClass;
  final Future<void> Function(
    String oldName, {
    required String newName,
    required String newClass,
    String? newDob,
    String? studentId,
    String? gender,
    String? academicYear,
  })? onEditStudentInfo;
  final Future<void> Function(
    List<LeaderboardEntry> upsertedEntries,
    List<String> updatedRoster,
  )? onBatchImportStudents;
  final Future<void> Function(String studentName)?
      onUnlinkStudentGoogleAccount;
  final Future<void> Function(String studentName)? onDeleteStudentProfile;
  final Future<void> Function()? onDeleteAllStudents;
  final VoidCallback onMarkAllSubmissionsSeen;
  final List<String> rewardWheelItems;
  final int rewardPointsThreshold;
  final Future<void> Function(List<String> updatedItems, int updatedThreshold)?
      onSaveRewardWheelConfig;
  final Future<({bool success, String? sheetUrl, String message})> Function()?
      onSyncToGoogleSheets;
  final String initialGoogleSheetUrl;

  const TeacherManagementScreen({
    super.key,
    this.units = const [],
    required this.unitTests,
    required this.categories,
    required this.homeworks,
    required this.submissions,
    required this.leaderboard,
    required this.classRoster,
    this.readAlongPassages = const [],
    this.customTasks = const [],
    this.initialTabIndex = 0,
    this.initialAcademicYear = kAcademicYearAll,
    required this.onAssignHomework,
    this.onUpdateHomework,
    required this.onDeleteHomework,
    this.onUpdateSubmission,
    required this.onUpdateRoster,
    this.onUpdateStudentClass,
    this.onEditStudentInfo,
    this.onBatchImportStudents,
    this.onUnlinkStudentGoogleAccount,
    this.onDeleteStudentProfile,
    this.onDeleteAllStudents,
    required this.onMarkAllSubmissionsSeen,
    this.rewardWheelItems = kDefaultRewardWheelItems,
    this.rewardPointsThreshold = 1000,
    this.onSaveRewardWheelConfig,
    this.onSyncToGoogleSheets,
    this.initialGoogleSheetUrl = '',
  });

  @override
  State<TeacherManagementScreen> createState() =>
      _TeacherManagementScreenState();
}

class _StudentProfileSummary {
  final String displayName;
  final String normalizedKey;
  final bool inRoster;
  int rank;
  final int totalPoints;
  final int totalStars;
  final int totalDiamonds;
  final int tasksCompleted;
  final DateTime? latestActivity;
  final double? averageAccuracyPct;
  final List<StudentSubmissionRecord> submissions;
  final LeaderboardEntry? leaderboardEntry;
  final String studentId;
  final String gender;
  final String school;
  final String academicYear;
  final String linkedGoogleAccount;

  _StudentProfileSummary({
    required this.displayName,
    required this.normalizedKey,
    required this.inRoster,
    required this.rank,
    required this.totalPoints,
    required this.totalStars,
    this.totalDiamonds = 0,
    required this.tasksCompleted,
    required this.latestActivity,
    required this.averageAccuracyPct,
    required this.submissions,
    required this.leaderboardEntry,
    this.studentId = '',
    this.gender = '',
    this.school = '',
    this.academicYear = kDefaultAcademicYear,
    this.linkedGoogleAccount = '',
  });
}

class _TrackableWorkItem {
  final String id;
  final String category; // 'Unit Test' | 'Read-Along' | 'Homework'
  final String unitId;
  final String title;
  final String subtitle;
  final bool Function(StudentSubmissionRecord sub) matchesSubmission;
  final List<String>? restrictedStudents;

  const _TrackableWorkItem({
    required this.id,
    required this.category,
    required this.unitId,
    required this.title,
    required this.subtitle,
    required this.matchesSubmission,
    this.restrictedStudents,
  });
}

class _TeacherManagementScreenState extends State<TeacherManagementScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Local working copies so UI updates immediately on Navigator.push route
  late List<String> _roster;
  late List<HomeworkAssignment> _homeworks;
  late List<StudentSubmissionRecord> _submissions;
  late List<LeaderboardEntry> _leaderboard;
  late List<String> _currentRewardWheelItems;
  late int _currentRewardThreshold;

  // Top-level Academic Year filter ('ALL' | '2026-2027' | '2027-2028' | ...)
  String _selectedAcademicYear = kAcademicYearAll;

  // Tab 1 state (Student Profiles & Roster)
  static const String _kClassFilterAll = '__ALL__';
  static const String _kClassFilterUnassigned = '__UNASSIGNED__';
  String _studentSearch = '';
  String _studentSort = 'rank'; // 'rank' | 'name' | 'accuracy' | 'recent'
  bool _rosterOnlyFilter = false;
  String _selectedClassFilter = _kClassFilterAll;
  bool _groupByClass = false;
  final Set<String> _customClassGroups = {
    ...kDefaultSevenClasses,
  };
  final Map<String, String> _studentIdByKey = {};
  final Map<String, String> _studentGenderByKey = {};
  final Map<String, String> _studentSchoolByKey = {};
  final Map<String, String> _studentClassByKey = {};

  // Tab 2 state (Monitor Student Work)
  String _workCategoryFilter = 'all'; // 'all' | 'Unit Test' | 'Read-Along' | 'Homework'
  String? _selectedWorkId;
  bool _showLiveFeed = true;

  // Tab 3 state (Scoring Analytics & .xlsx Export)
  String _scoreSearch = '';
  String _scoreUnitFilter = 'ALL'; // 'ALL' or any unitId (e.g. '1A', '1B', '6', ...)
  String _scoreTypeFilter = 'ALL'; // 'ALL' | 'test' | 'game' | 'exercise' | 'homework'
  bool _isExportingXlsx = false;
  String _lastExportedXlsxPath = '';
  bool _isSyncingGoogleSheets = false;
  String _lastGoogleSheetUrl = '';

  // Tab 4 state (Analytics & Evaluation)
  String _evalCategoryFilter =
      'ALL'; // 'ALL' | 'HOMEWORK' | 'GAMES' | 'TESTS' | 'EXERCISES'
  String _evalClassFilter = _kClassFilterAll; // '__ALL__' | '11A'..'11G'
  String _evalHomeworkFilter = 'ALL'; // 'ALL' or specific HomeworkAssignment.id
  String _evalTestFilter = 'ALL'; // 'ALL' | 'TEST_1' | 'TEST_2' | specific testId
  String _evalChartMode = 'BOTH'; // 'BOTH' | 'PIE' | 'BAR'
  String _evalStudentSearch = '';
  String _evalStudentSort =
      'overall_desc'; // 'overall_desc' | 'overall_asc' | 'name' | 'score_desc'
  final Set<String> _expandedMissingHwKeys = {};

  @override
  void initState() {
    super.initState();
    final safeTab = widget.initialTabIndex.clamp(0, 3);
    _tabController = TabController(length: 4, vsync: this, initialIndex: safeTab);
    final rawInitialYear = widget.initialAcademicYear.trim();
    if (rawInitialYear.isNotEmpty &&
        rawInitialYear.toUpperCase() != kAcademicYearAll) {
      final norm = normalizeAcademicYearLabel(rawInitialYear);
      if (norm.isNotEmpty) {
        _selectedAcademicYear = norm;
      }
    }
    _currentRewardWheelItems = List<String>.from(widget.rewardWheelItems);
    _currentRewardThreshold = widget.rewardPointsThreshold;
    _lastGoogleSheetUrl = widget.initialGoogleSheetUrl;
    _syncLocalListsFromWidget();
  }

  Future<void> _openGoogleSheetInBrowser(String url) async {
    final clean = url.trim();
    if (clean.isEmpty || !Platform.isWindows) return;
    final safeUrl = clean.replaceAll("'", "''");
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

  Future<void> _syncToGoogleSheets() async {
    if (!Platform.isWindows ||
        _isSyncingGoogleSheets ||
        widget.onSyncToGoogleSheets == null) {
      return;
    }
    setState(() => _isSyncingGoogleSheets = true);
    try {
      final res = await widget.onSyncToGoogleSheets!();
      if (!mounted) return;
      if (res.sheetUrl != null && res.sheetUrl!.isNotEmpty) {
        setState(() => _lastGoogleSheetUrl = res.sheetUrl!);
        if (res.success) {
          await _openGoogleSheetInBrowser(res.sheetUrl!);
        }
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(res.message),
          backgroundColor:
              res.success ? const Color(0xFF15803D) : Colors.red.shade700,
          action: (res.success &&
                  res.sheetUrl != null &&
                  res.sheetUrl!.isNotEmpty)
              ? SnackBarAction(
                  label: 'Open & Print',
                  textColor: Colors.white,
                  onPressed: () => _openGoogleSheetInBrowser(res.sheetUrl!),
                )
              : null,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSyncingGoogleSheets = false);
    }
  }

  Future<void> _openHomeworkReportCardDialog() async {
    if (!Platform.isWindows) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => HomeworkReportCardDialog(
        homeworks: _homeworks,
        submissions: _submissions,
        leaderboard: _leaderboard,
        classRoster: _roster,
        onBroadcastAnnouncement: (announcement) async {
          await widget.onAssignHomework(announcement);
          if (mounted) {
            setState(() {
              _homeworks.insert(0, announcement);
            });
          }
        },
        onSyncToGoogleSheets:
            widget.onSyncToGoogleSheets != null ? _syncToGoogleSheets : null,
      ),
    );
  }

  Future<void> _openCustomizeRewardWheelDialog() async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => CustomizeRewardWheelDialog(
        currentItems: _currentRewardWheelItems,
        currentThreshold: _currentRewardThreshold,
        onSave: (updatedItems, updatedThreshold) async {
          if (mounted) {
            setState(() {
              _currentRewardWheelItems = updatedItems;
              _currentRewardThreshold = updatedThreshold;
            });
          }
          if (widget.onSaveRewardWheelConfig != null) {
            await widget.onSaveRewardWheelConfig!(
              updatedItems,
              updatedThreshold,
            );
          }
        },
      ),
    );
  }

  @override
  void didUpdateWidget(covariant TeacherManagementScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.classRoster != widget.classRoster ||
        oldWidget.homeworks != widget.homeworks ||
        oldWidget.submissions != widget.submissions ||
        oldWidget.leaderboard != widget.leaderboard) {
      _syncLocalListsFromWidget();
    }
  }

  void _syncLocalListsFromWidget() {
    _roster = List<String>.from(widget.classRoster);
    _homeworks = List<HomeworkAssignment>.from(widget.homeworks);
    _submissions = List<StudentSubmissionRecord>.from(widget.submissions);
    _leaderboard = List<LeaderboardEntry>.from(widget.leaderboard);
    for (final lb in _leaderboard) {
      final key = lb.studentName.trim().toLowerCase();
      if (key.isEmpty) continue;
      if (lb.studentId.trim().isNotEmpty) {
        _studentIdByKey[key] = lb.studentId.trim();
      }
      if (lb.gender.trim().isNotEmpty) {
        _studentGenderByKey[key] = lb.gender.trim();
      }
      if (lb.school.trim().isNotEmpty) {
        _studentSchoolByKey[key] = lb.school.trim();
      }
      if (lb.studentClass.trim().isNotEmpty) {
        _studentClassByKey[key] = lb.studentClass.trim();
      }
    }
    for (final seed in kAllBakanGrade11Students) {
      final key = seed.name.trim().toLowerCase();
      if (key.isEmpty) continue;
      _studentIdByKey.putIfAbsent(key, () => seed.studentId);
      _studentGenderByKey.putIfAbsent(key, () => seed.gender);
      _studentSchoolByKey.putIfAbsent(key, () => seed.school);
      _studentClassByKey.putIfAbsent(key, () => seed.className);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // --------------------------------------------------------------------------
  // SHARED DATA BUILDERS
  // --------------------------------------------------------------------------
  List<HomeworkAssignment> get _activeHomeworksOnly =>
      _homeworks.where((h) => h.targetType != 'announcement').toList();

  int get _unseenSubmissionsCount =>
      _submissions.where((s) => !s.seenByTeacher).length;

  String _unitDisplayName(String unitId) {
    final sourceUnits =
        widget.units.isNotEmpty ? widget.units : BookContentSeed.seedUnits();
    for (final u in sourceUnits) {
      if (u.unitId == unitId) return u.title;
    }
    return 'Unit $unitId';
  }

  static int _unitOrderKey(String unitId) {
    final clean = unitId.trim().toUpperCase();
    final match = RegExp(r'^(\d+)([A-Z]?)$').firstMatch(clean);
    if (match == null) return 999999;
    final numPart = int.tryParse(match.group(1) ?? '') ?? 9999;
    final suffix = match.group(2) ?? '';
    final suffixOrder = suffix.isEmpty ? 0 : (suffix.codeUnitAt(0) - 64);
    return numPart * 100 + suffixOrder;
  }

  List<String> get _availableUnitIds {
    final seen = <String>{};
    final ordered = <String>[];
    void addUnit(String raw) {
      final u = raw.trim();
      if (u.isEmpty || u.toUpperCase() == 'ALL') return;
      if (seen.add(u)) ordered.add(u);
    }

    final sourceUnits =
        widget.units.isNotEmpty ? widget.units : BookContentSeed.seedUnits();
    for (final u in sourceUnits) {
      addUnit(u.unitId);
    }
    for (final t in widget.unitTests) {
      addUnit(t.unitId);
    }
    for (final g in BookContentSeed.allGames()) {
      addUnit(g.unitId);
    }
    for (final s in _submissions) {
      addUnit(s.unitId);
    }
    for (final hw in _activeHomeworksOnly) {
      addUnit(hw.unitId);
    }
    ordered.sort((a, b) {
      final ka = _unitOrderKey(a);
      final kb = _unitOrderKey(b);
      if (ka != kb) return ka.compareTo(kb);
      return a.compareTo(b);
    });
    return ordered;
  }

  Color _unitBadgeColor(String unitId) {
    final normalized = unitId.trim().toUpperCase();
    if (normalized == 'ALL') return Colors.amber.shade100;
    if (normalized.endsWith('B')) return Colors.teal.shade100;
    return Colors.indigo.shade100;
  }

  List<_StudentProfileSummary> _buildStudentProfiles() {
    final nameMap = <String, String>{}; // normalized -> displayName
    final rosterKeys = <String>{};

    for (final raw in _roster) {
      final clean = raw.trim();
      if (clean.isEmpty) continue;
      final key = clean.toLowerCase();
      rosterKeys.add(key);
      nameMap.putIfAbsent(key, () => clean);
    }

    final lbMap = <String, LeaderboardEntry>{};
    for (final entry in _leaderboard) {
      final clean = entry.studentName.trim();
      if (clean.isEmpty) continue;
      final key = clean.toLowerCase();
      nameMap.putIfAbsent(key, () => clean);
      final existing = lbMap[key];
      if (existing == null || entry.totalPoints >= existing.totalPoints) {
        lbMap[key] = entry;
      }
    }

    final subsByStudent = <String, List<StudentSubmissionRecord>>{};
    for (final sub in _submissions) {
      final clean = sub.studentName.trim();
      if (clean.isEmpty) continue;
      final key = clean.toLowerCase();
      nameMap.putIfAbsent(key, () => clean);
      subsByStudent.putIfAbsent(key, () => []).add(sub);
    }

    final profiles = <_StudentProfileSummary>[];
    for (final entry in nameMap.entries) {
      final key = entry.key;
      final displayName = entry.value;
      final lb = lbMap[key];
      final subs = List<StudentSubmissionRecord>.from(subsByStudent[key] ?? [])
        ..sort((a, b) => b.submittedAt.compareTo(a.submittedAt));

      DateTime? latest = lb?.updatedAt;
      if (subs.isNotEmpty) {
        final subLatest = subs.first.submittedAt;
        if (latest == null || subLatest.isAfter(latest)) {
          latest = subLatest;
        }
      }

      double? avgAcc;
      final validSubs = subs.where((s) => s.maxScore > 0).toList();
      if (validSubs.isNotEmpty) {
        final sumPct = validSubs.fold<double>(
          0,
          (acc, s) => acc + ((s.totalScore / s.maxScore) * 100.0),
        );
        avgAcc = sumPct / validSubs.length;
      }

      final bestByItem = <String, int>{};
      for (final s in subs) {
        final itemKey = s.itemId.trim().isNotEmpty
            ? s.itemId.trim().toLowerCase()
            : s.itemTitle.trim().toLowerCase();
        final prev = bestByItem[itemKey];
        if (prev == null || s.totalScore > prev) {
          bestByItem[itemKey] = s.totalScore;
        }
      }
      final uniqueItemCount = bestByItem.length;
      final fallbackTotalPoints = bestByItem.values.fold<int>(
        0,
        (acc, score) => acc + score,
      );

      final tasksCount = (lb != null && lb.lessonsCompleted > uniqueItemCount)
          ? lb.lessonsCompleted
          : uniqueItemCount;

      final effectiveStudentId = ((lb?.studentId ?? '').trim().isNotEmpty
              ? lb!.studentId
              : (_studentIdByKey[key] ?? ''))
          .trim();
      final effectiveGender = ((lb?.gender ?? '').trim().isNotEmpty
              ? lb!.gender
              : (_studentGenderByKey[key] ?? ''))
          .trim();
      final effectiveSchool = ((lb?.school ?? '').trim().isNotEmpty
              ? lb!.school
              : (_studentSchoolByKey[key] ?? ''))
          .trim();
      final effectiveClass = (lb?.studentClass ?? '').trim().isNotEmpty
          ? lb!.studentClass.trim()
          : (_studentClassByKey[key] ?? '');
      final effectiveAcademicYear = resolveStudentAcademicYear(
        explicitAcademicYear: lb?.academicYear ?? '',
        studentClass: effectiveClass,
        joinedAt: lb?.joinedAt ?? lb?.updatedAt,
      );
      profiles.add(
        _StudentProfileSummary(
          displayName: displayName,
          normalizedKey: key,
          inRoster: rosterKeys.contains(key),
          rank: 0,
          totalPoints: lb?.totalPoints ?? fallbackTotalPoints,
          totalStars: lb?.totalStars ?? 0,
          totalDiamonds: lb?.totalDiamonds ?? 0,
          tasksCompleted: tasksCount,
          latestActivity: latest,
          averageAccuracyPct: avgAcc,
          submissions: subs,
          leaderboardEntry: lb,
          studentId: effectiveStudentId,
          gender: effectiveGender,
          school: effectiveSchool,
          academicYear: effectiveAcademicYear,
          linkedGoogleAccount: (lb?.linkedGoogleAccount ?? '').trim(),
        ),
      );
    }

    // Assign rank strictly by Total Points descending, then Tasks Completed, then Name
    profiles.sort((a, b) {
      final ptsCmp = b.totalPoints.compareTo(a.totalPoints);
      if (ptsCmp != 0) return ptsCmp;
      final taskCmp = b.tasksCompleted.compareTo(a.tasksCompleted);
      if (taskCmp != 0) return taskCmp;
      return a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase());
    });
    for (int i = 0; i < profiles.length; i++) {
      profiles[i].rank = i + 1;
    }

    return profiles;
  }

  List<_TrackableWorkItem> _buildTrackableWorkItems() {
    final items = <_TrackableWorkItem>[];

    // 1. Unit Tests
    for (final t in widget.unitTests) {
      items.add(
        _TrackableWorkItem(
          id: 'test:${t.id}',
          category: 'Unit Test',
          unitId: t.unitId,
          title: t.title,
          subtitle:
              'Unit ${t.unitId} • ${t.grammarQuestions.length} Grammar, ${t.vocabularyQuestions.length} Vocab, ${t.pronunciationWords.length} Pronunciation',
          matchesSubmission: (sub) => sub.itemId == t.id,
        ),
      );
    }

    // 2. Read-Along Tasks (Game 5 across all units + individual passages if provided)
    for (final g in BookContentSeed.allGames().where((g) => g.gameNumber == 5)) {
      items.add(
        _TrackableWorkItem(
          id: 'readalong:${g.id}',
          category: 'Read-Along',
          unitId: g.unitId,
          title: g.title,
          subtitle: g.pdfReference,
          matchesSubmission: (sub) => sub.itemId == g.id,
        ),
      );
    }

    for (final p in widget.readAlongPassages) {
      final expectedGameId = 'game_${p.unitId.trim().toLowerCase()}_5';
      final charKey = p.characterName.trim().toLowerCase();
      final titleKey = p.title.trim().toLowerCase();
      items.add(
        _TrackableWorkItem(
          id: 'readalong_passage:${p.id}',
          category: 'Read-Along',
          unitId: p.unitId,
          title: p.title,
          subtitle: 'Unit ${p.unitId} Read-Along Passage (${p.characterName.isEmpty ? "Reading" : p.characterName})',
          matchesSubmission: (sub) {
            if (sub.itemId == p.id) return true;
            if (sub.itemId != expectedGameId) return false;
            final subTitle = sub.itemTitle.toLowerCase();
            if (charKey.isNotEmpty && subTitle.contains(charKey)) return true;
            if (titleKey.isNotEmpty && subTitle.contains(titleKey)) return true;
            return false;
          },
        ),
      );
    }

    // 3. Assigned Homeworks (excluding announcements)
    for (final hw in _homeworksForSelectedYear()) {
      items.add(
        _TrackableWorkItem(
          id: 'hw:${hw.id}',
          category: 'Homework',
          unitId: hw.unitId,
          title: hw.title,
          subtitle:
              'Unit ${hw.unitId} • ${hw.dueDate.isEmpty ? "No due date" : "Due: ${hw.dueDate}"}',
          matchesSubmission: (sub) =>
              sub.homeworkId == hw.id ||
              (hw.targetId.isNotEmpty && sub.itemId == hw.targetId),
          restrictedStudents:
              hw.assignedStudents.isNotEmpty ? hw.assignedStudents : null,
        ),
      );
    }

    // 4. Custom Lesson Tasks (Added manually by Teacher)
    for (final ct in widget.customTasks) {
      items.add(
        _TrackableWorkItem(
          id: 'custom_task:${ct.id}',
          category: 'Lesson Task',
          unitId: ct.unitId,
          title: ct.title,
          subtitle:
              'Unit ${ct.unitId} • ${ct.taskType.toUpperCase()} (${ct.maxPoints} pts)',
          matchesSubmission: (sub) => sub.itemId == ct.id,
        ),
      );
    }

    return items;
  }

  String _formatDateTime(DateTime? dt) {
    if (dt == null) return 'No activity yet';
    final local = dt.toLocal();
    final y = local.year;
    final m = local.month.toString().padLeft(2, '0');
    final d = local.day.toString().padLeft(2, '0');
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return '$y-$m-$d $hh:$mm';
  }

  String _initialsFor(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first.substring(0, parts.first.length >= 2 ? 2 : 1).toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  Color _avatarColorFor(String name) {
    const palette = [
      Color(0xFF4F46E5),
      Color(0xFF0D9488),
      Color(0xFF2563EB),
      Color(0xFF7C3AED),
      Color(0xFF059669),
      Color(0xFFD97706),
      Color(0xFFDB2777),
      Color(0xFF0284C7),
    ];
    final hash = name.toLowerCase().codeUnits.fold<int>(0, (a, b) => a + b);
    return palette[hash % palette.length];
  }

  // --------------------------------------------------------------------------
  // EXPORT ACTIONS (.XLSX & OPEN EXPORTS FOLDER)
  // --------------------------------------------------------------------------
  Future<void> _exportScoresToExcel() async {
    setState(() => _isExportingXlsx = true);
    try {
      final allProfiles = _buildStudentProfiles();
      final yearProfiles = _profilesForSelectedYear(allProfiles);
      final allowedKeys = yearProfiles.map((p) => p.normalizedKey).toSet();
      final exportLeaderboard = _selectedAcademicYear == kAcademicYearAll
          ? _leaderboard
          : _leaderboard
              .where(
                (e) => allowedKeys.contains(e.studentName.trim().toLowerCase()),
              )
              .toList();
      final exportSubs = _submissionsForSelectedYear(allProfiles);
      final exportHws = _homeworksForSelectedYear();
      final exportRoster = _selectedAcademicYear == kAcademicYearAll
          ? _roster
          : _roster
              .where((name) => allowedKeys.contains(name.trim().toLowerCase()))
              .toList();

      final path = await XlsxExportService.exportScoresToXlsx(
        leaderboard: exportLeaderboard,
        submissions: exportSubs,
        tests: widget.unitTests,
        homeworks: exportHws,
        classRoster: exportRoster,
      );
      if (!mounted) return;
      setState(() {
        _isExportingXlsx = false;
        _lastExportedXlsxPath = path;
      });
      if (path.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green.shade800,
            content: Text('Excel (.xlsx) exported to: $path'),
            action: Platform.isWindows
                ? SnackBarAction(
                    label: 'Open Folder',
                    textColor: Colors.amberAccent,
                    onPressed: _openExportsFolder,
                  )
                : null,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isExportingXlsx = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red.shade700,
          content: Text('Export failed: $e'),
        ),
      );
    }
  }

  Future<void> _openExportsFolder() async {
    if (!Platform.isWindows) return;
    if (_lastExportedXlsxPath.isNotEmpty &&
        await File(_lastExportedXlsxPath).exists()) {
      await Process.run('explorer.exe', ['/select,', _lastExportedXlsxPath]);
      return;
    }
    const defaultFolder = r'C:\AI\unit1_book_app\exports';
    final dir = Directory(defaultFolder);
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    await Process.run('explorer.exe', [defaultFolder]);
  }

  static String _formatCohortLabel(String rawClass, String rawYear) {
    final cls = rawClass.trim();
    if (cls.isEmpty) return '';
    final yr = rawYear.trim();
    if (yr.isEmpty) return cls;
    final match =
        RegExp(r'^(.*?)\s*\((\d{4}(?:\s*-\s*\d{4})?)\)$').firstMatch(cls);
    if (match != null) {
      final base = (match.group(1) ?? '').trim();
      return base.isEmpty ? cls : '$base ($yr)';
    }
    return '$cls ($yr)';
  }

  static ({String className, String year}) _parseCohortLabel(
    String stored, {
    DateTime? joinedAt,
  }) {
    final clean = stored.trim();
    final fallbackYear = (joinedAt?.year ?? DateTime.now().year).toString();
    if (clean.isEmpty) {
      return (className: '', year: fallbackYear);
    }
    final match =
        RegExp(r'^(.*?)\s*\((\d{4}(?:\s*-\s*\d{4})?)\)$').firstMatch(clean);
    if (match != null) {
      return (
        className: (match.group(1) ?? '').trim(),
        year: (match.group(2) ?? fallbackYear).trim(),
      );
    }
    return (className: clean, year: fallbackYear);
  }

  String _studentClassOf(_StudentProfileSummary p) {
    final fromLb = (p.leaderboardEntry?.studentClass ?? '').trim();
    if (fromLb.isNotEmpty) return fromLb;
    return (_studentClassByKey[p.normalizedKey] ?? '').trim();
  }

  List<String> _collectAcademicYears(List<_StudentProfileSummary> profiles) {
    final seen = <String>{};
    final years = <String>[];
    void addYear(String raw) {
      final norm = normalizeAcademicYearLabel(raw);
      if (norm.isNotEmpty && seen.add(norm)) {
        years.add(norm);
      }
    }

    for (final y in kDefaultAcademicYears) {
      addYear(y);
    }
    for (final p in profiles) {
      addYear(p.academicYear);
    }
    for (final hw in _activeHomeworksOnly) {
      addYear(resolveHomeworkAcademicYear(hw));
    }
    years.sort();
    return years;
  }

  List<_StudentProfileSummary> _profilesForSelectedYear(
    List<_StudentProfileSummary> allProfiles,
  ) {
    if (_selectedAcademicYear == kAcademicYearAll) return allProfiles;
    final filtered = allProfiles
        .where((p) => p.academicYear == _selectedAcademicYear)
        .toList();
    final sorted = List<_StudentProfileSummary>.from(filtered)
      ..sort((a, b) => b.totalPoints.compareTo(a.totalPoints));
    for (int i = 0; i < sorted.length; i++) {
      sorted[i].rank = i + 1;
    }
    return filtered;
  }

  List<HomeworkAssignment> _homeworksForSelectedYear() {
    if (_selectedAcademicYear == kAcademicYearAll) return _activeHomeworksOnly;
    return _activeHomeworksOnly
        .where((hw) => resolveHomeworkAcademicYear(hw) == _selectedAcademicYear)
        .toList();
  }

  List<StudentSubmissionRecord> _submissionsForSelectedYear(
    List<_StudentProfileSummary> allProfiles,
  ) {
    if (_selectedAcademicYear == kAcademicYearAll) return _submissions;
    final profileByKey = {
      for (final p in allProfiles) p.normalizedKey: p,
    };
    final hwById = {
      for (final hw in _homeworks) hw.id: hw,
    };
    return _submissions.where((s) {
      final linkedHw = hwById[s.homeworkId];
      if (linkedHw != null) {
        return resolveHomeworkAcademicYear(linkedHw) == _selectedAcademicYear;
      }
      final student = profileByKey[s.studentName.trim().toLowerCase()];
      if (student != null) {
        return student.academicYear == _selectedAcademicYear;
      }
      return academicYearFromDate(s.submittedAt) == _selectedAcademicYear;
    }).toList();
  }

  bool _classMatchesFilter(String rawStudentClass, String filterClass) {
    final cls = rawStudentClass.trim();
    if (_selectedAcademicYear == kAcademicYearAll) {
      return cls.toLowerCase() == filterClass.toLowerCase();
    }
    if (cls.toLowerCase() == filterClass.toLowerCase()) return true;
    final baseCls = extractBaseClassCode(cls).toLowerCase();
    final baseFilter = extractBaseClassCode(filterClass).toLowerCase();
    return baseCls.isNotEmpty && baseCls == baseFilter;
  }

  List<String> _collectClassGroups(List<_StudentProfileSummary> profiles) {
    final map = <String, String>{}; // lowercase -> display label
    for (final p in profiles) {
      final rawCls = _studentClassOf(p);
      final cls = _selectedAcademicYear == kAcademicYearAll
          ? rawCls
          : extractBaseClassCode(rawCls);
      if (cls.isNotEmpty) {
        map.putIfAbsent(cls.toLowerCase(), () => cls);
      }
    }
    for (final custom in _customClassGroups) {
      final rawCls = custom.trim();
      final cls = _selectedAcademicYear == kAcademicYearAll
          ? rawCls
          : extractBaseClassCode(rawCls);
      if (cls.isNotEmpty) {
        map.putIfAbsent(cls.toLowerCase(), () => cls);
      }
    }
    final list = map.values.toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return list;
  }

  Future<void> _updateStudentClass(String studentName, String className) async {
    final cleanName = studentName.trim();
    if (cleanName.isEmpty) return;
    final cleanClass = className.trim();
    final extractedYear = extractAcademicYearFromText(cleanClass);
    final fallbackYear = _selectedAcademicYear != kAcademicYearAll
        ? _selectedAcademicYear
        : kDefaultAcademicYear;
    setState(() {
      if (cleanClass.isNotEmpty) {
        _customClassGroups.add(cleanClass);
      }
      if (!_roster.any((r) => r.toLowerCase() == cleanName.toLowerCase())) {
        _roster.add(cleanName);
      }
      bool updatedAny = false;
      for (final entry in _leaderboard) {
        if (entry.studentName.trim().toLowerCase() ==
            cleanName.toLowerCase()) {
          entry.studentClass = cleanClass;
          if (extractedYear != null) {
            entry.academicYear = extractedYear;
          } else if (entry.academicYear.trim().isEmpty) {
            entry.academicYear = fallbackYear;
          }
          entry.updatedAt = DateTime.now();
          updatedAny = true;
        }
      }
      if (!updatedAny) {
        _leaderboard.add(
          LeaderboardEntry(
            studentName: cleanName,
            studentClass: cleanClass,
            academicYear: extractedYear ?? fallbackYear,
            totalPoints: 0,
            totalStars: 0,
            lessonsCompleted: 0,
          ),
        );
      }
    });
    await widget.onUpdateStudentClass?.call(cleanName, cleanClass);
  }

  // --------------------------------------------------------------------------
  // ROSTER MANAGEMENT ACTIONS & STUDENT PROFILE DIALOG
  // --------------------------------------------------------------------------
  Future<void> _saveUpdatedRoster(List<String> updated) async {
    final cleaned = <String>[];
    final seen = <String>{};
    for (final raw in updated) {
      final trimmed = raw.trim();
      if (trimmed.isEmpty) continue;
      if (seen.add(trimmed.toLowerCase())) {
        cleaned.add(trimmed);
      }
    }
    setState(() => _roster = cleaned);
    await widget.onUpdateRoster(cleaned);
  }

  Future<void> _unlinkStudentGoogleAccount(String studentName) async {
    final cleanName = studentName.trim();
    if (cleanName.isEmpty) return;
    final key = cleanName.toLowerCase();
    setState(() {
      for (final entry in _leaderboard) {
        if (entry.studentName.trim().toLowerCase() == key) {
          entry.linkedGoogleAccount = '';
          entry.updatedAt = DateTime.now();
        }
      }
    });
    await widget.onUnlinkStudentGoogleAccount?.call(cleanName);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unlinked Google account for "$cleanName".'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _showAddStudentDialog([List<String> existingGroups = const []]) {
    final ctrl = TextEditingController();
    final initialCohort = (_selectedClassFilter != _kClassFilterAll &&
            _selectedClassFilter != _kClassFilterUnassigned)
        ? _parseCohortLabel(_selectedClassFilter)
        : (className: '', year: DateTime.now().year.toString());
    final classCtrl = TextEditingController(text: initialCohort.className);
    final yearCtrl = TextEditingController(text: initialCohort.year);
    String? errorMsg;

    Future<void> submitAdd(BuildContext ctx, StateSetter setDlgState) async {
      final name = ctrl.text.trim();
      if (name.isEmpty) {
        setDlgState(() => errorMsg = 'Please enter a name');
        return;
      }
      if (_roster.any((s) => s.toLowerCase() == name.toLowerCase())) {
        setDlgState(() => errorMsg = '"$name" is already in the student list');
        return;
      }
      final cohortLabel = _formatCohortLabel(classCtrl.text, yearCtrl.text);
      await _saveUpdatedRoster([..._roster, name]);
      if (cohortLabel.isNotEmpty) {
        await _updateStudentClass(name, cohortLabel);
      }
      if (ctx.mounted) Navigator.pop(ctx);
    }

    showDialog(
      context: context,
      builder: (ctx) {
        final screenSize = MediaQuery.sizeOf(ctx);
        final isNarrow = screenSize.width < 380;
        final isShort = screenSize.height < 480;
        return StatefulBuilder(
          builder: (ctx, setDlgState) {
            final previewCohort =
                _formatCohortLabel(classCtrl.text, yearCtrl.text);
            final classField = TextField(
              controller: classCtrl,
              decoration: const InputDecoration(
                labelText: 'Class / Group (Optional)',
                hintText: 'e.g. Cambodia 11A',
                isDense: true,
              ),
              onChanged: (_) => setDlgState(() {}),
            );
            final yearField = TextField(
              controller: yearCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Year',
                hintText: 'e.g. 2026',
                isDense: true,
              ),
              onChanged: (_) => setDlgState(() {}),
            );
            return AlertDialog(
              insetPadding: EdgeInsets.symmetric(
                horizontal: isNarrow ? 12 : 24,
                vertical: isShort ? 10 : 24,
              ),
              title: const Row(
                children: [
                  Icon(Icons.person_add_alt_1_rounded, color: Colors.indigo),
                  SizedBox(width: 8),
                  Expanded(child: Text('Add Student to Class List')),
                ],
              ),
              content: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: SizedBox(
                  width: double.maxFinite,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          controller: ctrl,
                          autofocus: true,
                          decoration: InputDecoration(
                            labelText: 'Student Full Name',
                            hintText: 'e.g. Sokha Phan',
                            errorText: errorMsg,
                          ),
                          onSubmitted: (_) => submitAdd(ctx, setDlgState),
                        ),
                        const SizedBox(height: 12),
                        if (isNarrow) ...[
                          classField,
                          const SizedBox(height: 8),
                          yearField,
                        ] else
                          Row(
                            children: [
                              Expanded(flex: 3, child: classField),
                              const SizedBox(width: 8),
                              Expanded(flex: 2, child: yearField),
                            ],
                          ),
                        if (previewCohort.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(
                            'Cohort Label: $previewCohort',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.indigo,
                            ),
                          ),
                        ],
                        if (existingGroups.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          const Text(
                            'Quick-pick existing class cohort:',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF475569),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: existingGroups.map((g) {
                              return ActionChip(
                                label: Text(g, style: const TextStyle(fontSize: 12)),
                                onPressed: () {
                                  final parsed = _parseCohortLabel(g);
                                  setDlgState(() {
                                    classCtrl.text = parsed.className;
                                    yearCtrl.text = parsed.year;
                                  });
                                },
                              );
                            }).toList(),
                          ),
                        ],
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
                  icon: const Icon(Icons.add),
                  label: const Text('Add Student'),
                  onPressed: () => submitAdd(ctx, setDlgState),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showMoveStudentClassDialog(
    _StudentProfileSummary student,
    List<String> existingGroups,
  ) {
    final currentClass = _studentClassOf(student);
    final parsed = _parseCohortLabel(
      currentClass,
      joinedAt: student.leaderboardEntry?.joinedAt,
    );
    final classCtrl = TextEditingController(text: parsed.className);
    final yearCtrl = TextEditingController(text: parsed.year);
    final currentYear = DateTime.now().year;
    final quickYears = [
      (currentYear - 1).toString(),
      currentYear.toString(),
      (currentYear + 1).toString(),
    ];

    showDialog(
      context: context,
      builder: (ctx) {
        final screenSize = MediaQuery.sizeOf(ctx);
        final isNarrow = screenSize.width < 380;
        final isShort = screenSize.height < 480;
        return StatefulBuilder(
          builder: (ctx, setDlgState) {
            final preview = _formatCohortLabel(classCtrl.text, yearCtrl.text);
            final classField = TextField(
              controller: classCtrl,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Class / Group',
                hintText: 'e.g. Cambodia 11A or 11A',
                isDense: true,
              ),
              onChanged: (_) => setDlgState(() {}),
            );
            final yearField = TextField(
              controller: yearCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Year',
                hintText: 'e.g. 2026',
                isDense: true,
              ),
              onChanged: (_) => setDlgState(() {}),
            );
            return AlertDialog(
              insetPadding: EdgeInsets.symmetric(
                horizontal: isNarrow ? 12 : 24,
                vertical: isShort ? 10 : 24,
              ),
              title: Row(
                children: [
                  const Icon(Icons.class_outlined, color: Colors.teal),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('Assign / Move Class: ${student.displayName}'),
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (student.leaderboardEntry?.joinedAt != null) ...[
                          Text(
                            'Joined: ${_formatDateTime(student.leaderboardEntry!.joinedAt)} (Year ${student.leaderboardEntry!.joinedAt!.year})',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                        if (isNarrow) ...[
                          classField,
                          const SizedBox(height: 8),
                          yearField,
                        ] else
                          Row(
                            children: [
                              Expanded(flex: 3, child: classField),
                              const SizedBox(width: 8),
                              Expanded(flex: 2, child: yearField),
                            ],
                          ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            const Text(
                              'Year:',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF475569),
                              ),
                            ),
                            ...quickYears.map(
                              (yr) => ActionChip(
                                label: Text(yr,
                                    style: const TextStyle(fontSize: 12)),
                                visualDensity: VisualDensity.compact,
                                onPressed: () =>
                                    setDlgState(() => yearCtrl.text = yr),
                              ),
                            ),
                            ActionChip(
                              label: const Text(
                                'Unassigned (Clear Class)',
                                style: TextStyle(fontSize: 12),
                              ),
                              visualDensity: VisualDensity.compact,
                              onPressed: () => setDlgState(() {
                                classCtrl.clear();
                                yearCtrl.clear();
                              }),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.teal.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.teal.shade200),
                          ),
                          child: Text(
                            preview.isEmpty
                                ? 'Result: Unassigned (No Class)'
                                : 'Result Cohort: $preview',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.teal.shade900,
                            ),
                          ),
                        ),
                        if (existingGroups.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          const Text(
                            'Existing Class Cohorts:',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF334155),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: existingGroups.map((g) {
                              return ActionChip(
                                label: Text(g,
                                    style: const TextStyle(fontSize: 12)),
                                onPressed: () {
                                  final p = _parseCohortLabel(g);
                                  setDlgState(() {
                                    classCtrl.text = p.className;
                                    yearCtrl.text = p.year;
                                  });
                                },
                              );
                            }).toList(),
                          ),
                        ],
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
                  icon: const Icon(Icons.check),
                  label: const Text('Save Class'),
                  onPressed: () async {
                    final nextCohort =
                        _formatCohortLabel(classCtrl.text, yearCtrl.text);
                    await _updateStudentClass(student.displayName, nextCohort);
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showManageAssignClassDialog(
    List<_StudentProfileSummary> allProfiles,
    List<String> existingGroups,
  ) {
    final classCtrl = TextEditingController();
    final yearCtrl = TextEditingController(text: DateTime.now().year.toString());
    final selectedStudents = <String>{};

    showDialog(
      context: context,
      builder: (ctx) {
        final screenSize = MediaQuery.sizeOf(ctx);
        final isNarrow = screenSize.width < 380;
        final isShort = screenSize.height < 520;
        return StatefulBuilder(
          builder: (ctx, setDlgState) {
            final targetCohort =
                _formatCohortLabel(classCtrl.text, yearCtrl.text);
            final classField = TextField(
              controller: classCtrl,
              decoration: const InputDecoration(
                labelText: 'Target Class / Group',
                hintText: 'e.g. Cambodia 11A or 11A',
                isDense: true,
              ),
              onChanged: (_) => setDlgState(() {}),
            );
            final yearField = TextField(
              controller: yearCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Year',
                hintText: 'e.g. 2027',
                isDense: true,
              ),
              onChanged: (_) => setDlgState(() {}),
            );
            final headerPart = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isNarrow) ...[
                  classField,
                  const SizedBox(height: 8),
                  yearField,
                ] else
                  Row(
                    children: [
                      Expanded(flex: 3, child: classField),
                      const SizedBox(width: 8),
                      Expanded(flex: 2, child: yearField),
                    ],
                  ),
                if (existingGroups.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      ...existingGroups.map(
                        (g) => ActionChip(
                          label: Text(g, style: const TextStyle(fontSize: 12)),
                          visualDensity: VisualDensity.compact,
                          onPressed: () {
                            final p = _parseCohortLabel(g);
                            setDlgState(() {
                              classCtrl.text = p.className;
                              yearCtrl.text = p.year;
                            });
                          },
                        ),
                      ),
                      ActionChip(
                        label: const Text(
                          'Unassigned (Clear)',
                          style: TextStyle(fontSize: 12),
                        ),
                        visualDensity: VisualDensity.compact,
                        onPressed: () => setDlgState(() {
                          classCtrl.clear();
                          yearCtrl.clear();
                        }),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Select students to assign (${selectedStudents.length} selected):',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => setDlgState(() {
                        if (selectedStudents.length == allProfiles.length) {
                          selectedStudents.clear();
                        } else {
                          selectedStudents
                            ..clear()
                            ..addAll(allProfiles.map((p) => p.displayName));
                        }
                      }),
                      child: Text(
                        selectedStudents.length == allProfiles.length
                            ? 'Clear All'
                            : 'Select All',
                      ),
                    ),
                  ],
                ),
                const Divider(height: 1),
              ],
            );

            final listPart = allProfiles.isEmpty
                ? const Center(child: Text('No students yet.'))
                : ListView.builder(
                    shrinkWrap: isShort,
                    physics:
                        isShort ? const NeverScrollableScrollPhysics() : null,
                    itemCount: allProfiles.length,
                    itemBuilder: (_, idx) {
                      final p = allProfiles[idx];
                      final curCls = _studentClassOf(p);
                      final checked = selectedStudents.contains(p.displayName);
                      return CheckboxListTile(
                        dense: true,
                        value: checked,
                        title: Text(
                          p.displayName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        subtitle: Text(
                          curCls.isEmpty
                              ? 'Current: Unassigned'
                              : 'Current: $curCls',
                          style: const TextStyle(fontSize: 11.5),
                        ),
                        onChanged: (val) => setDlgState(() {
                          if (val == true) {
                            selectedStudents.add(p.displayName);
                          } else {
                            selectedStudents.remove(p.displayName);
                          }
                        }),
                      );
                    },
                  );

            return AlertDialog(
              insetPadding: EdgeInsets.symmetric(
                horizontal: isNarrow ? 12 : 24,
                vertical: isShort ? 10 : 24,
              ),
              title: const Row(
                children: [
                  Icon(Icons.groups_rounded, color: Colors.indigo),
                  SizedBox(width: 8),
                  Expanded(child: Text('Manage / Assign Class Cohorts')),
                ],
              ),
              content: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: 500,
                  maxHeight: (screenSize.height * 0.72) < 460
                      ? screenSize.height * 0.72
                      : 460,
                ),
                child: SizedBox(
                  width: double.maxFinite,
                  child: isShort
                      ? SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              headerPart,
                              listPart,
                            ],
                          ),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            headerPart,
                            Expanded(child: listPart),
                          ],
                        ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel'),
                ),
                FilledButton.icon(
                  icon: const Icon(Icons.check),
                  label: Text(
                    selectedStudents.isEmpty && targetCohort.isNotEmpty
                        ? 'Create Class Cohort'
                        : 'Assign Class (${selectedStudents.length})',
                  ),
                  onPressed: () async {
                    if (targetCohort.isNotEmpty) {
                      setState(() => _customClassGroups.add(targetCohort));
                    }
                    for (final name in selectedStudents) {
                      await _updateStudentClass(name, targetCohort);
                    }
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showRenameStudentDialog(String currentName) {
    final ctrl = TextEditingController(text: currentName);
    String? errorMsg;
    showDialog(
      context: context,
      builder: (ctx) {
        final screenSize = MediaQuery.sizeOf(ctx);
        final isNarrow = screenSize.width < 400;
        final isShort = screenSize.height < 480;
        return StatefulBuilder(
          builder: (ctx, setDlgState) => AlertDialog(
            insetPadding: EdgeInsets.symmetric(
              horizontal: isNarrow ? 12 : 24,
              vertical: isShort ? 10 : 24,
            ),
            title: const Row(
              children: [
                Icon(Icons.drive_file_rename_outline, color: Colors.indigo),
                SizedBox(width: 8),
                Expanded(child: Text('Rename Student')),
              ],
            ),
            content: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: SizedBox(
                width: double.maxFinite,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rename "$currentName" in your student list:',
                        style: const TextStyle(
                            fontSize: 13, color: Color(0xFF475569)),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: ctrl,
                        autofocus: true,
                        decoration: InputDecoration(
                          labelText: 'New Student Name',
                          errorText: errorMsg,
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
                icon: const Icon(Icons.save),
                label: const Text('Save Name'),
                onPressed: () async {
                  final newName = ctrl.text.trim();
                  if (newName.isEmpty) {
                    setDlgState(() => errorMsg = 'Name cannot be empty');
                    return;
                  }
                  final duplicate = _roster.any((s) =>
                      s.toLowerCase() == newName.toLowerCase() &&
                      s.toLowerCase() != currentName.toLowerCase());
                  if (duplicate) {
                    setDlgState(() => errorMsg =
                        '"$newName" already exists in the student list');
                    return;
                  }
                  final updated = List<String>.from(_roster);
                  final idx = updated.indexWhere(
                      (s) => s.toLowerCase() == currentName.toLowerCase());
                  if (idx >= 0) {
                    updated[idx] = newName;
                  } else {
                    updated.add(newName);
                  }
                  await _saveUpdatedRoster(updated);
                  if (ctx.mounted) Navigator.pop(ctx);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showEditStudentInfoDialog(
    _StudentProfileSummary student,
    List<String> existingGroups,
  ) {
    final oldName = student.displayName.trim();
    final nameCtrl = TextEditingController(text: oldName);
    final classCtrl = TextEditingController(text: _studentClassOf(student));
    final dobCtrl = TextEditingController(
      text: (student.leaderboardEntry?.dateOfBirth ?? '').trim(),
    );
    final studentIdCtrl = TextEditingController(text: student.studentId);
    final genderCtrl = TextEditingController(text: student.gender);
    final yearCtrl = TextEditingController(text: student.academicYear);
    String? errorMsg;

    final quickClasses = <String>[
      ...kDefaultSevenClasses,
      ...existingGroups.where(
        (g) => !kDefaultSevenClasses
            .any((def) => def.toLowerCase() == g.trim().toLowerCase()),
      ),
    ];

    showDialog(
      context: context,
      builder: (ctx) {
        final screenSize = MediaQuery.sizeOf(ctx);
        final isNarrow = screenSize.width < 420;
        final isShort = screenSize.height < 520;
        return StatefulBuilder(
          builder: (ctx, setDlgState) {
            final idField = TextField(
              controller: studentIdCtrl,
              decoration: const InputDecoration(
                labelText: 'Student ID',
                hintText: 'e.g. 112026',
                isDense: true,
              ),
            );
            final genderField = TextField(
              controller: genderCtrl,
              decoration: const InputDecoration(
                labelText: 'Gender (ប / ស)',
                hintText: 'ប or ស',
                isDense: true,
              ),
              onChanged: (_) => setDlgState(() {}),
            );
            final yearField = TextField(
              controller: yearCtrl,
              decoration: const InputDecoration(
                labelText: 'Academic Year',
                hintText: 'e.g. 2026-2027 or 2027-2028',
                isDense: true,
              ),
              onChanged: (_) => setDlgState(() {}),
            );
            final dobField = TextField(
              controller: dobCtrl,
              decoration: const InputDecoration(
                labelText: 'Date of Birth',
                hintText: 'e.g. 2009-05-14',
                isDense: true,
              ),
            );

            return AlertDialog(
              insetPadding: EdgeInsets.symmetric(
                horizontal: isNarrow ? 12 : 24,
                vertical: isShort ? 10 : 24,
              ),
              title: const Row(
                children: [
                  Icon(Icons.edit_note_rounded, color: Colors.indigo),
                  SizedBox(width: 8),
                  Expanded(child: Text('Edit Student Information')),
                ],
              ),
              content: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: SizedBox(
                  width: double.maxFinite,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          controller: nameCtrl,
                          autofocus: true,
                          decoration: InputDecoration(
                            labelText: 'Student Name (Khmer / English)',
                            hintText: 'e.g. កាន សុវ៉ាន់រ៉ា or Sokha',
                            isDense: true,
                            errorText: errorMsg,
                          ),
                          onChanged: (_) {
                            if (errorMsg != null) {
                              setDlgState(() => errorMsg = null);
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: classCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Class / Cohort',
                            hintText: 'e.g. 11A',
                            isDense: true,
                          ),
                          onChanged: (_) => setDlgState(() {}),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            const Text(
                              'Classes:',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF475569),
                              ),
                            ),
                            ...quickClasses.map((cls) {
                              final selected =
                                  classCtrl.text.trim().toLowerCase() ==
                                      cls.toLowerCase();
                              return ChoiceChip(
                                label: Text(
                                  cls,
                                  style: const TextStyle(fontSize: 12),
                                ),
                                visualDensity: VisualDensity.compact,
                                selected: selected,
                                onSelected: (_) => setDlgState(() {
                                  classCtrl.text = cls;
                                }),
                              );
                            }),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (isNarrow) ...[
                          idField,
                          const SizedBox(height: 10),
                          genderField,
                        ] else
                          Row(
                            children: [
                              Expanded(flex: 3, child: idField),
                              const SizedBox(width: 8),
                              Expanded(flex: 2, child: genderField),
                            ],
                          ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            const Text(
                              'Gender:',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF475569),
                              ),
                            ),
                            for (final g in [
                              ('ប', 'ប (Male)'),
                              ('ស', 'ស (Female)'),
                            ])
                              ChoiceChip(
                                label: Text(
                                  g.$2,
                                  style: const TextStyle(fontSize: 12),
                                ),
                                visualDensity: VisualDensity.compact,
                                selected: genderCtrl.text.trim() == g.$1,
                                onSelected: (_) => setDlgState(() {
                                  genderCtrl.text = g.$1;
                                }),
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        yearField,
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            const Text(
                              'School Year:',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF475569),
                              ),
                            ),
                            ...kDefaultAcademicYears.map((yr) {
                              final norm = normalizeAcademicYearLabel(
                                  yearCtrl.text);
                              return ChoiceChip(
                                label: Text(
                                  yr,
                                  style: const TextStyle(fontSize: 12),
                                ),
                                visualDensity: VisualDensity.compact,
                                selected: norm == yr,
                                onSelected: (_) => setDlgState(() {
                                  yearCtrl.text = yr;
                                }),
                              );
                            }),
                          ],
                        ),
                        const SizedBox(height: 12),
                        dobField,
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
                  icon: const Icon(Icons.save_rounded),
                  label: const Text('Save Student Info'),
                  onPressed: () async {
                    final newName = nameCtrl.text.trim();
                    if (newName.isEmpty) {
                      setDlgState(() => errorMsg = 'Name cannot be empty');
                      return;
                    }
                    final oldKey = oldName.toLowerCase();
                    final newKey = newName.toLowerCase();
                    if (newKey != oldKey) {
                      final dupInRoster =
                          _roster.any((r) => r.trim().toLowerCase() == newKey);
                      final dupInLb = _leaderboard.any(
                        (e) => e.studentName.trim().toLowerCase() == newKey,
                      );
                      if (dupInRoster || dupInLb) {
                        setDlgState(
                          () => errorMsg = '"$newName" already exists',
                        );
                        return;
                      }
                    }

                    final newClass = classCtrl.text.trim();
                    final newDob = dobCtrl.text.trim();
                    final newStudentId = studentIdCtrl.text.trim();
                    final newGender = genderCtrl.text.trim();
                    final rawYear = yearCtrl.text.trim();
                    final normYear = normalizeAcademicYearLabel(rawYear);
                    final newAcademicYear = normYear.isEmpty
                        ? kDefaultAcademicYear
                        : normYear;

                    setState(() {
                      if (newClass.isNotEmpty) {
                        _customClassGroups.add(newClass);
                      }

                      if (oldKey != newKey) {
                        _studentIdByKey.remove(oldKey);
                        _studentGenderByKey.remove(oldKey);
                      }
                      if (newStudentId.isNotEmpty) {
                        _studentIdByKey[newKey] = newStudentId;
                      } else {
                        _studentIdByKey.remove(newKey);
                      }
                      if (newGender.isNotEmpty) {
                        _studentGenderByKey[newKey] = newGender;
                      } else {
                        _studentGenderByKey.remove(newKey);
                      }

                      final rIdx = _roster.indexWhere(
                        (r) => r.trim().toLowerCase() == oldKey,
                      );
                      if (rIdx >= 0) {
                        _roster[rIdx] = newName;
                      } else if (!_roster
                          .any((r) => r.trim().toLowerCase() == newKey)) {
                        _roster.add(newName);
                      }

                      if (oldKey != newKey || newClass.isNotEmpty) {
                        for (int i = 0; i < _submissions.length; i++) {
                          final sub = _submissions[i];
                          if (sub.studentName.trim().toLowerCase() == oldKey) {
                            final json = Map<String, dynamic>.from(
                              sub.toJson(),
                            );
                            json['studentName'] = newName;
                            if (newClass.isNotEmpty &&
                                json.containsKey('studentClass')) {
                              json['studentClass'] = newClass;
                            }
                            _submissions[i] =
                                StudentSubmissionRecord.fromJson(json);
                          }
                        }
                      }

                      if (oldKey != newKey) {
                        for (final hw in _homeworks) {
                          for (int i = 0;
                              i < hw.assignedStudents.length;
                              i++) {
                            if (hw.assignedStudents[i]
                                    .trim()
                                    .toLowerCase() ==
                                oldKey) {
                              hw.assignedStudents[i] = newName;
                            }
                          }
                        }
                      }

                      final lbIdx = _leaderboard.indexWhere(
                        (e) =>
                            e.studentName.trim().toLowerCase() == oldKey ||
                            e.studentName.trim().toLowerCase() == newKey,
                      );
                      if (lbIdx >= 0) {
                        final json = Map<String, dynamic>.from(
                          _leaderboard[lbIdx].toJson(),
                        );
                        json['studentName'] = newName;
                        json['studentClass'] = newClass;
                        json['dateOfBirth'] = newDob;
                        json['studentId'] = newStudentId;
                        json['gender'] = newGender;
                        json['academicYear'] = newAcademicYear;
                        json['updatedAt'] = DateTime.now().toIso8601String();
                        _leaderboard[lbIdx] = LeaderboardEntry.fromJson(json);
                      } else {
                        _leaderboard.add(
                          LeaderboardEntry(
                            studentName: newName,
                            studentClass: newClass,
                            dateOfBirth: newDob,
                            studentId: newStudentId,
                            gender: newGender,
                            academicYear: newAcademicYear,
                            totalPoints: student.totalPoints,
                            totalStars: student.totalStars,
                            lessonsCompleted: student.tasksCompleted,
                          ),
                        );
                      }
                    });

                    await widget.onUpdateRoster(List<String>.from(_roster));
                    await widget.onUpdateStudentClass?.call(newName, newClass);
                    await widget.onEditStudentInfo?.call(
                      oldName,
                      newName: newName,
                      newClass: newClass,
                      newDob: newDob,
                      studentId: newStudentId,
                      gender: newGender,
                      academicYear: newAcademicYear,
                    );

                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _confirmRemoveStudent(String name) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Student Profile?'),
        content: Text(
          'Delete "$name" from the student list, leaderboard, and local student records?\n\n'
          'This prevents "$name" from reappearing during leaderboard sync.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
            onPressed: () async {
              final updated = _roster
                  .where((s) => s.toLowerCase() != name.toLowerCase())
                  .toList();
              setState(() {
                _roster = updated;
                _leaderboard.removeWhere(
                  (e) => e.studentName.trim().toLowerCase() == name.trim().toLowerCase(),
                );
                _submissions.removeWhere(
                  (s) => s.studentName.trim().toLowerCase() == name.trim().toLowerCase(),
                );
              });
              await _saveUpdatedRoster(updated);
              await widget.onDeleteStudentProfile?.call(name);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Delete Student'),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteAllStudents() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete All Student Profiles?'),
        content: const Text(
          'This permanently deletes all student accounts from the student list, leaderboard, and submissions, and blocks old cloud entries from returning.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
            onPressed: () async {
              setState(() {
                _roster = [];
                _leaderboard = [];
                _submissions = [];
              });
              await _saveUpdatedRoster([]);
              await widget.onDeleteAllStudents?.call();
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Delete All Students'),
          ),
        ],
      ),
    );
  }

  Future<void> _applyImportedStudents(
    List<ParsedRosterStudent> parsed, {
    bool replaceTargetCohort = false,
    String targetClass = '',
    String targetYear = '',
  }) async {
    if (parsed.isEmpty) return;
    final upserted = <LeaderboardEntry>[];

    setState(() {
      if (replaceTargetCohort && targetClass.trim().isNotEmpty) {
        final normTargetCls = extractBaseClassCode(targetClass).toLowerCase();
        final normTargetYear = normalizeAcademicYearLabel(targetYear).isEmpty
            ? kDefaultAcademicYear
            : normalizeAcademicYearLabel(targetYear);
        final removedKeys = <String>{};
        _leaderboard.removeWhere((e) {
          final eCls = extractBaseClassCode(e.studentClass).toLowerCase();
          final eYear = resolveStudentAcademicYear(
            explicitAcademicYear: e.academicYear,
            studentClass: e.studentClass,
            joinedAt: e.joinedAt ?? e.updatedAt,
          );
          final matches = eCls == normTargetCls && eYear == normTargetYear;
          if (matches) {
            removedKeys.add(e.studentName.trim().toLowerCase());
          }
          return matches;
        });
        _roster.removeWhere((r) => removedKeys.contains(r.trim().toLowerCase()));
      }

      for (final s in parsed) {
        final cleanName = s.name.trim();
        if (cleanName.isEmpty) continue;
        final key = cleanName.toLowerCase();
        final cleanClass =
            s.className.trim().isEmpty ? '11A' : s.className.trim();
        final rawYear = s.academicYear.trim();
        final normYear = normalizeAcademicYearLabel(rawYear);
        final cleanYear = normYear.isEmpty ? kDefaultAcademicYear : normYear;
        final cleanId = s.studentId.trim();
        final cleanGender = s.gender.trim();

        _customClassGroups.add(cleanClass);
        if (cleanId.isNotEmpty) {
          _studentIdByKey[key] = cleanId;
        }
        if (cleanGender.isNotEmpty) {
          _studentGenderByKey[key] = cleanGender;
        }
        if (!_roster.any((r) => r.trim().toLowerCase() == key)) {
          _roster.add(cleanName);
        }

        final lbIdx = _leaderboard.indexWhere(
          (e) => e.studentName.trim().toLowerCase() == key,
        );
        late final LeaderboardEntry savedEntry;
        if (lbIdx >= 0) {
          final json = Map<String, dynamic>.from(_leaderboard[lbIdx].toJson());
          json['studentName'] = cleanName;
          json['studentClass'] = cleanClass;
          json['academicYear'] = cleanYear;
          if (cleanId.isNotEmpty) json['studentId'] = cleanId;
          if (cleanGender.isNotEmpty) json['gender'] = cleanGender;
          json['updatedAt'] = DateTime.now().toIso8601String();
          savedEntry = LeaderboardEntry.fromJson(json);
          _leaderboard[lbIdx] = savedEntry;
        } else {
          savedEntry = LeaderboardEntry(
            studentName: cleanName,
            studentClass: cleanClass,
            studentId: cleanId,
            gender: cleanGender,
            academicYear: cleanYear,
            totalPoints: 0,
            totalStars: 0,
            lessonsCompleted: 0,
          );
          _leaderboard.add(savedEntry);
        }
        upserted.add(savedEntry);
      }
    });

    if (widget.onBatchImportStudents != null) {
      await widget.onBatchImportStudents!(
        upserted,
        List<String>.from(_roster),
      );
      return;
    }

    await widget.onUpdateRoster(List<String>.from(_roster));
    for (final entry in upserted) {
      if (widget.onEditStudentInfo != null) {
        await widget.onEditStudentInfo!.call(
          entry.studentName,
          newName: entry.studentName,
          newClass: entry.studentClass,
          newDob: entry.dateOfBirth,
          studentId: entry.studentId,
          gender: entry.gender,
          academicYear: entry.academicYear,
        );
      } else {
        await widget.onUpdateStudentClass?.call(
          entry.studentName,
          entry.studentClass,
        );
      }
    }
  }

  void _showBatchImportRosterDialog([List<String> existingGroups = const []]) {
    final initialClass = (_selectedClassFilter != _kClassFilterAll &&
            _selectedClassFilter != _kClassFilterUnassigned)
        ? (extractBaseClassCode(_selectedClassFilter).isEmpty
            ? '11A'
            : extractBaseClassCode(_selectedClassFilter))
        : '11A';
    final initialYear = _selectedAcademicYear != kAcademicYearAll
        ? _selectedAcademicYear
        : kDefaultAcademicYear;

    final classCtrl = TextEditingController(text: initialClass);
    final yearCtrl = TextEditingController(text: initialYear);
    final textCtrl = TextEditingController();
    bool replaceTargetCohort = false;
    bool isReadingFile = false;
    String? statusNote;

    final quickClasses = <String>[
      ...kDefaultSevenClasses,
      ...existingGroups.where(
        (g) => !kDefaultSevenClasses
            .any((def) => def.toLowerCase() == g.trim().toLowerCase()),
      ),
    ];

    showDialog(
      context: context,
      builder: (ctx) {
        final screenSize = MediaQuery.sizeOf(ctx);
        final isNarrow = screenSize.width < 440;
        final isShort = screenSize.height < 520;
        return StatefulBuilder(
          builder: (ctx, setDlgState) {
            final targetClass = classCtrl.text.trim().isEmpty
                ? '11A'
                : classCtrl.text.trim();
            final rawYr = yearCtrl.text.trim();
            final normYr = normalizeAcademicYearLabel(rawYr);
            final targetYear = normYr.isEmpty ? kDefaultAcademicYear : normYr;
            final parsed = parseBatchRosterText(
              textCtrl.text,
              defaultClass: targetClass,
              defaultYear: targetYear,
            );

            return AlertDialog(
              insetPadding: EdgeInsets.symmetric(
                horizontal: isNarrow ? 12 : 24,
                vertical: isShort ? 10 : 24,
              ),
              title: const Row(
                children: [
                  Icon(Icons.upload_file_rounded, color: Colors.indigo),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text('Batch Import Roster (CSV / PDF Text / File)'),
                  ),
                ],
              ),
              content: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: SizedBox(
                  width: double.maxFinite,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Import from .csv, .tsv, .txt, or text .pdf (including Cambodian/Khmer ID, Name, Gender ប/ស tables), or paste directly below.',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF475569),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            OutlinedButton.icon(
                              icon: isReadingFile
                                  ? const SizedBox(
                                      width: 14,
                                      height: 14,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(Icons.folder_open_rounded,
                                      size: 18),
                              label: Text(
                                isReadingFile
                                    ? 'Reading File...'
                                    : 'Choose File (.csv / .txt / .pdf)',
                              ),
                              onPressed: isReadingFile
                                  ? null
                                  : () async {
                                      setDlgState(() {
                                        isReadingFile = true;
                                        statusNote = null;
                                      });
                                      final pickedText =
                                          await pickAndReadRosterFileTextOnWindows();
                                      if (!ctx.mounted) return;
                                      setDlgState(() {
                                        isReadingFile = false;
                                        if (pickedText == null) {
                                          statusNote = Platform.isWindows
                                              ? 'No file selected.'
                                              : 'File picker is available on Windows desktop; paste CSV/PDF text below.';
                                        } else if (pickedText.trim().isEmpty) {
                                          statusNote =
                                              'Selected file had no extractable text (scanned image PDF?). Copy & paste the text rows below.';
                                        } else {
                                          textCtrl.text = pickedText;
                                          statusNote =
                                              'Loaded text from file. Review preview below before importing.';
                                        }
                                      });
                                    },
                            ),
                            if (statusNote != null)
                              Text(
                                statusNote!,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: Color(0xFF475569),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: classCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'Target Class',
                                  hintText: '11A - 11G',
                                  isDense: true,
                                ),
                                onChanged: (_) => setDlgState(() {}),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: yearCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'Target Academic Year',
                                  hintText: '2026-2027',
                                  isDense: true,
                                ),
                                onChanged: (_) => setDlgState(() {}),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            ...quickClasses.map(
                              (cls) => ChoiceChip(
                                label: Text(
                                  cls,
                                  style: const TextStyle(fontSize: 11.5),
                                ),
                                visualDensity: VisualDensity.compact,
                                selected: classCtrl.text.trim().toLowerCase() ==
                                    cls.toLowerCase(),
                                onSelected: (_) => setDlgState(() {
                                  classCtrl.text = cls;
                                }),
                              ),
                            ),
                            ...kDefaultAcademicYears.map(
                              (yr) => ChoiceChip(
                                label: Text(
                                  yr,
                                  style: const TextStyle(fontSize: 11.5),
                                ),
                                visualDensity: VisualDensity.compact,
                                selected:
                                    normalizeAcademicYearLabel(yearCtrl.text) ==
                                        yr,
                                onSelected: (_) => setDlgState(() {
                                  yearCtrl.text = yr;
                                }),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: textCtrl,
                          maxLines: isShort ? 5 : 8,
                          decoration: const InputDecoration(
                            labelText:
                                'Paste CSV / PDF Rows / Names (1 per line)',
                            hintText:
                                '112026,កាន សុវ៉ាន់រ៉ា,ប,11A,2026-2027\n112057 រិន បញ្ញា ប វ.បាកាន',
                          ),
                          onChanged: (_) => setDlgState(() {}),
                        ),
                        CheckboxListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          title: Text(
                            'Replace existing students in $targetClass ($targetYear)',
                            style: const TextStyle(fontSize: 12.5),
                          ),
                          value: replaceTargetCohort,
                          onChanged: (v) => setDlgState(
                            () => replaceTargetCohort = v ?? false,
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: parsed.isEmpty
                                ? const Color(0xFFF8FAFC)
                                : const Color(0xFFEEF2FF),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: parsed.isEmpty
                                  ? Colors.grey.shade300
                                  : Colors.indigo.shade200,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Preview: ${parsed.length} student(s) detected',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12.5,
                                  color: Color(0xFF1E1B4B),
                                ),
                              ),
                              if (parsed.isNotEmpty) ...[
                                const SizedBox(height: 4),
                                ...parsed.take(5).map(
                                  (s) => Text(
                                    '• ${s.studentId.isEmpty ? "No ID" : s.studentId} — ${s.name}${s.gender.isEmpty ? "" : " (${s.gender})"} • ${s.className} • ${s.academicYear}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 11.5),
                                  ),
                                ),
                                if (parsed.length > 5)
                                  Text(
                                    '...and ${parsed.length - 5} more',
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontStyle: FontStyle.italic,
                                      color: Color(0xFF475569),
                                    ),
                                  ),
                              ],
                            ],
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
                  icon: const Icon(Icons.group_add_rounded),
                  label: Text('Import (${parsed.length})'),
                  onPressed: parsed.isEmpty
                      ? null
                      : () async {
                          await _applyImportedStudents(
                            parsed,
                            replaceTargetCohort: replaceTargetCohort,
                            targetClass: targetClass,
                            targetYear: targetYear,
                          );
                          if (!ctx.mounted) return;
                          Navigator.pop(ctx);
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: Colors.indigo,
                                content: Text(
                                  'Imported ${parsed.length} student(s) into $targetClass ($targetYear).',
                                ),
                              ),
                            );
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

  void _showBulkEditRosterDialog() {
    final textCtrl = TextEditingController(text: _roster.join('\n'));
    showDialog(
      context: context,
      builder: (ctx) {
        final screenSize = MediaQuery.sizeOf(ctx);
        final isNarrow = screenSize.width < 400;
        final isShort = screenSize.height < 480;
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(
            horizontal: isNarrow ? 12 : 24,
            vertical: isShort ? 10 : 24,
          ),
          title: const Text('Bulk Edit Student List (One Student per Line)'),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: SizedBox(
              width: double.maxFinite,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Paste or edit your full student list below so the app tracks who HAS and HAS NOT completed every task:',
                      style: TextStyle(fontSize: 13, color: Color(0xFF475569)),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.upload_file_rounded, size: 18),
                      label: const Text(
                        'Batch Import Roster (CSV / PDF Text / File)',
                      ),
                      onPressed: () {
                        Navigator.pop(ctx);
                        _showBatchImportRosterDialog();
                      },
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: textCtrl,
                      maxLines: isShort ? 5 : 10,
                      decoration: const InputDecoration(
                        hintText: 'Sophea\nDara\nChanny\nKosal',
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
              icon: const Icon(Icons.save),
              label: const Text('Save Student List'),
              onPressed: () async {
                final names = textCtrl.text
                    .split('\n')
                    .map((s) => s.trim())
                    .where((s) => s.isNotEmpty)
                    .toList();
                await _saveUpdatedRoster(names);
                if (ctx.mounted) Navigator.pop(ctx);
              },
            ),
          ],
        );
      },
    );
  }

  void _openStudentProfileDialog(_StudentProfileSummary student) {
    final testsCount =
        student.submissions.where((s) => s.itemType == 'test').length;
    final gamesCount =
        student.submissions.where((s) => s.itemType == 'game').length;
    final hwCount = student.submissions
        .where((s) => s.homeworkId.isNotEmpty || s.itemType == 'homework')
        .length;

    var currentLinkedGoogleAccount = student.linkedGoogleAccount.trim();

    showDialog(
      context: context,
      builder: (ctx) {
        final screenSize = MediaQuery.sizeOf(ctx);
        final isNarrow = screenSize.width < 420;
        final isShort = screenSize.height < 500;
        return StatefulBuilder(
          builder: (ctx, setDlgState) => Dialog(
          insetPadding: EdgeInsets.all(isNarrow || isShort ? 10 : 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 780,
              maxHeight: screenSize.height * 0.90 < 680
                  ? screenSize.height * 0.90
                  : 680,
            ),
            child: Column(
              children: [
                // Header
                Container(
                  padding: EdgeInsets.all(isNarrow || isShort ? 14 : 20),
                  decoration: const BoxDecoration(
                    color: Color(0xFF1E1B4B),
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: isNarrow || isShort ? 22 : 28,
                        backgroundColor: _avatarColorFor(student.displayName),
                        child: Text(
                          _initialsFor(student.displayName),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isNarrow || isShort ? 16 : 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      SizedBox(width: isNarrow ? 10 : 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  student.displayName,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: isNarrow ? 17 : 20,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: Colors.amber.shade400,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    'Rank #${student.rank}',
                                    style: const TextStyle(
                                      color: Color(0xFF1E1B4B),
                                      fontWeight: FontWeight.w900,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Last Active: ${_formatDateTime(student.latestActivity)} • '
                              '${student.inRoster ? "Enrolled" : "Not Enrolled Yet"}',
                              style: const TextStyle(
                                color: Color(0xFFC7D2FE),
                                fontSize: 12.5,
                              ),
                            ),
                            if ((student.leaderboardEntry?.studentClass ?? '')
                                    .trim()
                                    .isNotEmpty ||
                                (student.leaderboardEntry?.dateOfBirth ?? '')
                                    .trim()
                                    .isNotEmpty ||
                                student.leaderboardEntry?.joinedAt != null) ...[
                              const SizedBox(height: 4),
                              Text(
                                [
                                  if ((student.leaderboardEntry?.studentClass ??
                                          '')
                                      .trim()
                                      .isNotEmpty)
                                    'Class: ${student.leaderboardEntry!.studentClass.trim()}',
                                  if ((student.leaderboardEntry?.dateOfBirth ??
                                          '')
                                      .trim()
                                      .isNotEmpty)
                                    'DOB: ${student.leaderboardEntry!.dateOfBirth.trim()}',
                                  if (student.leaderboardEntry?.joinedAt != null)
                                    'Joined: ${_formatDateTime(student.leaderboardEntry!.joinedAt)}',
                                ].join(' • '),
                                style: const TextStyle(
                                  color: Color(0xFFE0E7FF),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                            if (currentLinkedGoogleAccount.isNotEmpty) ...[
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFECFDF5),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: const Color(0xFF86EFAC),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.verified_user_rounded,
                                      size: 14,
                                      color: Color(0xFF15803D),
                                    ),
                                    const SizedBox(width: 5),
                                    Flexible(
                                      child: Text(
                                        'Google: $currentLinkedGoogleAccount',
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Color(0xFF166534),
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                ),
                // KPI Strip
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    isNarrow ? 12 : 20,
                    isShort ? 8 : 14,
                    isNarrow ? 12 : 20,
                    isShort ? 8 : 10,
                  ),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _miniStatChip(
                        icon: Icons.bolt_rounded,
                        color: Colors.indigo,
                        label: 'Total Points',
                        value: '${student.totalPoints}',
                      ),
                      _miniStatChip(
                        icon: Icons.star_rounded,
                        color: Colors.amber.shade800,
                        label: 'Stars',
                        value: '⭐ ${student.totalStars}',
                      ),
                      _miniStatChip(
                        icon: Icons.diamond_rounded,
                        color: Colors.cyan.shade700,
                        label: 'Diamonds',
                        value: '💎 ${student.totalDiamonds}',
                      ),
                      _miniStatChip(
                        icon: Icons.percent_rounded,
                        color: Colors.teal.shade700,
                        label: 'Avg Accuracy',
                        value: student.averageAccuracyPct == null
                            ? '—'
                            : '${student.averageAccuracyPct!.round()}%',
                      ),
                      _miniStatChip(
                        icon: Icons.task_alt_rounded,
                        color: Colors.blue.shade700,
                        label: 'Tasks Done',
                        value: '${student.tasksCompleted}',
                      ),
                      _miniStatChip(
                        icon: Icons.quiz_outlined,
                        color: Colors.deepPurple,
                        label: 'Tests / Games / HW',
                        value: '$testsCount / $gamesCount / $hwCount',
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                // Submissions History
                Expanded(
                  child: student.submissions.isEmpty
                      ? const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16),
                            child: Text(
                              'No tests, read-alongs, or games submitted by this student yet.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey, fontSize: 14),
                            ),
                          ),
                        )
                      : ListView.separated(
                          padding: EdgeInsets.all(isNarrow ? 12 : 16),
                          itemCount: student.submissions.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 8),
                          itemBuilder: (_, i) {
                            final sub = student.submissions[i];
                            final pct = sub.maxScore > 0
                                ? ((sub.totalScore / sub.maxScore) * 100).round()
                                : 100;
                            final pctColor = pct >= 80
                                ? Colors.green.shade700
                                : (pct >= 50
                                    ? Colors.amber.shade800
                                    : Colors.red.shade700);
                            return Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 52,
                                    height: 52,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: pctColor.withAlpha(24),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                          color: pctColor.withAlpha(80)),
                                    ),
                                    child: Text(
                                      '$pct%',
                                      style: TextStyle(
                                        color: pctColor,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Wrap(
                                          spacing: 6,
                                          runSpacing: 4,
                                          crossAxisAlignment:
                                              WrapCrossAlignment.center,
                                          children: [
                                            _typeBadge(
                                                'Unit ${sub.unitId}',
                                                Colors.indigo),
                                            _typeBadge(
                                                sub.itemType.toUpperCase(),
                                                Colors.teal),
                                            if (sub.homeworkId.isNotEmpty)
                                              _typeBadge('HOMEWORK',
                                                  Colors.deepOrange),
                                          ],
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          sub.itemTitle.isEmpty
                                              ? sub.itemId
                                              : sub.itemTitle,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 14,
                                            color: Color(0xFF0F172A),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Wrap(
                                          spacing: 10,
                                          runSpacing: 4,
                                          children: [
                                            Text(
                                              'Score: ${sub.totalScore}/${sub.maxScore}',
                                              style: const TextStyle(
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            if (sub.grammarTotal > 0)
                                              Text(
                                                'Grammar: ${sub.grammarScore}/${sub.grammarTotal}',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Color(0xFF334155)),
                                              ),
                                            if (sub.vocabTotal > 0)
                                              Text(
                                                'Vocab: ${sub.vocabScore}/${sub.vocabTotal}',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Color(0xFF334155)),
                                              ),
                                            if (sub.pronunciationTotal > 0)
                                              Text(
                                                'Pronunciation: ${sub.pronunciationScore}/${sub.pronunciationTotal}',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Color(0xFF334155)),
                                              ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'Submitted: ${_formatDateTime(sub.submittedAt)}',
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
                            );
                          },
                        ),
                ),
                const Divider(height: 1),
                Padding(
                  padding: EdgeInsets.all(isNarrow || isShort ? 10 : 14),
                  child: SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            if (!student.inRoster)
                              OutlinedButton.icon(
                                icon: const Icon(Icons.person_add, size: 16),
                                label: const Text('Add to Student List'),
                                onPressed: () async {
                                  await _saveUpdatedRoster(
                                      [..._roster, student.displayName]);
                                  if (ctx.mounted) Navigator.pop(ctx);
                                },
                              ),
                            OutlinedButton.icon(
                              icon: const Icon(
                                Icons.edit_note_rounded,
                                size: 18,
                              ),
                              label: const Text('Edit Student Info'),
                              onPressed: () {
                                Navigator.pop(ctx);
                                _showEditStudentInfoDialog(
                                  student,
                                  _collectClassGroups(_buildStudentProfiles()),
                                );
                              },
                            ),
                            if (currentLinkedGoogleAccount.isNotEmpty)
                              OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.orange.shade800,
                                  side: BorderSide(
                                    color: Colors.orange.shade300,
                                  ),
                                ),
                                icon: const Icon(
                                  Icons.link_off_rounded,
                                  size: 17,
                                ),
                                label: const Text('Unlink Google Account'),
                                onPressed: () async {
                                  await _unlinkStudentGoogleAccount(
                                    student.displayName,
                                  );
                                  if (!ctx.mounted) return;
                                  setDlgState(
                                    () => currentLinkedGoogleAccount = '',
                                  );
                                },
                              ),
                            if (student.inRoster) ...[
                              OutlinedButton.icon(
                                icon: const Icon(Icons.edit_outlined, size: 16),
                                label: const Text('Rename'),
                                onPressed: () {
                                  Navigator.pop(ctx);
                                  _showRenameStudentDialog(student.displayName);
                                },
                              ),
                              OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.red.shade700),
                                icon: const Icon(Icons.person_remove_outlined,
                                    size: 16),
                                label: const Text('Remove'),
                                onPressed: () {
                                  Navigator.pop(ctx);
                                  _confirmRemoveStudent(student.displayName);
                                },
                              ),
                            ],
                          ],
                        ),
                        FilledButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        );
      },
    );
  }

  // --------------------------------------------------------------------------
  // MAIN BUILD
  // --------------------------------------------------------------------------
  Widget _buildTopAcademicYearBar(
    List<_StudentProfileSummary> allProfiles,
  ) {
    final years = _collectAcademicYears(allProfiles);
    final countByYear = <String, int>{};
    for (final p in allProfiles) {
      countByYear[p.academicYear] = (countByYear[p.academicYear] ?? 0) + 1;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Color(0xFFE2E8F0)),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            const Icon(
              Icons.calendar_month_rounded,
              size: 18,
              color: Color(0xFF4338CA),
            ),
            const SizedBox(width: 6),
            const Text(
              'Academic Year:',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 12.5,
                color: Color(0xFF1E293B),
              ),
            ),
            const SizedBox(width: 8),
            ChoiceChip(
              key: const Key('tm_academic_year_chip_ALL'),
              label: Text(
                'All Years (${allProfiles.length})',
                style: const TextStyle(fontSize: 12),
              ),
              visualDensity: VisualDensity.compact,
              selected: _selectedAcademicYear == kAcademicYearAll,
              onSelected: (_) => setState(() {
                _selectedAcademicYear = kAcademicYearAll;
              }),
            ),
            for (final yr in years) ...[
              const SizedBox(width: 6),
              ChoiceChip(
                key: Key('tm_academic_year_chip_$yr'),
                label: Text(
                  '$yr (${countByYear[yr] ?? 0})',
                  style: const TextStyle(fontSize: 12),
                ),
                visualDensity: VisualDensity.compact,
                selected: _selectedAcademicYear == yr,
                onSelected: (_) => setState(() {
                  _selectedAcademicYear = yr;
                }),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allProfiles = _buildStudentProfiles();
    final profiles = _profilesForSelectedYear(allProfiles);
    final yearHomeworks = _homeworksForSelectedYear();
    final yearSubmissions = _submissionsForSelectedYear(allProfiles);
    final unseenCount = _unseenSubmissionsCount;
    final screenSize = MediaQuery.sizeOf(context);
    final isNarrow = screenSize.width < 600;
    final scrollableTabs = screenSize.width < 960 ||
        MediaQuery.textScalerOf(context).scale(14) > 16;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1B4B),
        foregroundColor: Colors.white,
        elevation: 2,
        leading: IconButton(
          tooltip: 'Back to Units Hub',
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Teacher Management Center',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: isNarrow ? 16 : 18,
                height: 1.15,
              ),
            ),
            Text(
              '${profiles.length} Students • ${yearHomeworks.length} Homeworks • ${yearSubmissions.length} Submissions',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                height: 1.15,
                color: Color(0xFFC7D2FE),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          if (isNarrow)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
              child: IconButton.filled(
                style: IconButton.styleFrom(
                  backgroundColor: const Color(0xFF15803D),
                  foregroundColor: Colors.white,
                ),
                tooltip: 'Extract Scores (.xlsx)',
                icon: _isExportingXlsx
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.table_view_rounded, size: 20),
                onPressed: _isExportingXlsx ? null : _exportScoresToExcel,
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF15803D),
                  foregroundColor: Colors.white,
                ),
                icon: _isExportingXlsx
                    ? const SizedBox(
                        width: 15,
                        height: 15,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.table_view_rounded, size: 18),
                label: const Text(
                  'Extract Scores (.xlsx)',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                onPressed: _isExportingXlsx ? null : _exportScoresToExcel,
              ),
            ),
          if (Platform.isWindows && widget.onSyncToGoogleSheets != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
              child: FilledButton.icon(
                key: const Key('tm_sync_google_sheets_btn'),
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
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                onPressed: _isSyncingGoogleSheets ? null : _syncToGoogleSheets,
              ),
            ),
          if (Platform.isWindows)
            IconButton(
              key: const Key('tm_homework_congrats_btn'),
              tooltip: 'Winner Cards & Telegram Screenshot 📸🏆',
              icon: const Icon(Icons.emoji_events_rounded, size: 20),
              onPressed: _openHomeworkReportCardDialog,
            ),
          IconButton(
            key: const Key('tm_customize_reward_wheel_btn'),
            tooltip: 'Customize Reward Wheel 🎡',
            icon: const Icon(Icons.casino_rounded, size: 20),
            onPressed: _openCustomizeRewardWheelDialog,
          ),
          IconButton(
            tooltip: 'Unit Activation Key Generator (\$1 Unlocks)',
            icon: const Icon(Icons.key_rounded, size: 20),
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => const TeacherActivationCodeGeneratorDialog(),
              );
            },
          ),
          if (Platform.isWindows)
            isNarrow
                ? IconButton(
                    tooltip: 'Exports',
                    icon: const Icon(Icons.folder_open_rounded, size: 20),
                    onPressed: _openExportsFolder,
                  )
                : Padding(
                    padding: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white54),
                      ),
                      icon: const Icon(Icons.folder_open_rounded, size: 18),
                      label: const Text('Exports'),
                      onPressed: _openExportsFolder,
                    ),
                  ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.amberAccent,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: const Color(0xFFC7D2FE),
          isScrollable: scrollableTabs,
          tabAlignment: scrollableTabs ? TabAlignment.start : TabAlignment.fill,
          tabs: [
            Tab(
              icon: const Icon(Icons.people_alt_rounded, size: 20),
              text: '1. Student Profiles (${profiles.length})',
            ),
            Tab(
              icon: Badge(
                isLabelVisible: unseenCount > 0,
                label: Text('$unseenCount'),
                child: const Icon(Icons.fact_check_rounded, size: 20),
              ),
              text: '2. Monitor Work',
            ),
            const Tab(
              icon: Icon(Icons.analytics_rounded, size: 20),
              text: '3. Scoring & .xlsx Export',
            ),
            const Tab(
              key: Key('tm_tab_evaluation'),
              icon: Icon(Icons.assessment_rounded, size: 20),
              text: '4. Analytics',
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          _buildTopAcademicYearBar(allProfiles),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildTab1StudentProfiles(profiles),
                _buildTab2MonitorWork(profiles),
                _buildTab3ScoringAndExport(profiles),
                _buildTab4Evaluation(profiles),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================================
  // TAB 1: STUDENT PROFILES & CLASS ROSTER
  // ==========================================================================
  Widget _buildTab1StudentProfiles(List<_StudentProfileSummary> allProfiles) {
    final classGroups = _collectClassGroups(allProfiles);
    final effectiveClassFilter = (_selectedClassFilter == _kClassFilterAll ||
            _selectedClassFilter == _kClassFilterUnassigned ||
            classGroups.any(
              (g) => _classMatchesFilter(g, _selectedClassFilter),
            ))
        ? _selectedClassFilter
        : _kClassFilterAll;

    final filtered = allProfiles.where((p) {
      if (_rosterOnlyFilter && !p.inRoster) return false;
      if (_studentSearch.trim().isNotEmpty) {
        final q = _studentSearch.trim().toLowerCase();
        final matchesName = p.displayName.toLowerCase().contains(q);
        final matchesId = p.studentId.toLowerCase().contains(q);
        final matchesEmail = p.linkedGoogleAccount.toLowerCase().contains(q);
        if (!matchesName && !matchesId && !matchesEmail) {
          return false;
        }
      }
      final cls = _studentClassOf(p);
      if (effectiveClassFilter == _kClassFilterUnassigned) {
        if (cls.isNotEmpty) return false;
      } else if (effectiveClassFilter != _kClassFilterAll) {
        if (!_classMatchesFilter(cls, effectiveClassFilter)) {
          return false;
        }
      }
      return true;
    }).toList();

    switch (_studentSort) {
      case 'name':
        filtered.sort((a, b) =>
            a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()));
        break;
      case 'accuracy':
        filtered.sort((a, b) =>
            (b.averageAccuracyPct ?? -1).compareTo(a.averageAccuracyPct ?? -1));
        break;
      case 'recent':
        filtered.sort((a, b) {
          final da = a.latestActivity ?? DateTime.fromMillisecondsSinceEpoch(0);
          final db = b.latestActivity ?? DateTime.fromMillisecondsSinceEpoch(0);
          return db.compareTo(da);
        });
        break;
      case 'rank':
      default:
        filtered.sort((a, b) => a.rank.compareTo(b.rank));
        break;
    }

    final unassignedCount =
        allProfiles.where((p) => _studentClassOf(p).isEmpty).length;

    return LayoutBuilder(
      builder: (ctx, tabConstraints) {
        final isNarrow = tabConstraints.maxWidth < 460;
        final isCompactScroll =
            tabConstraints.maxHeight < 580 || tabConstraints.maxWidth < 880;
        final isWide = tabConstraints.maxWidth >= 880;

        final toolbarCard = Card(
          elevation: 1,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Padding(
            padding: EdgeInsets.all(isNarrow ? 10 : 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: isNarrow ? double.infinity : 240,
                      ),
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: 'Search name, ID, or Gmail...',
                          prefixIcon: Icon(Icons.search, size: 20),
                          isDense: true,
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        onChanged: (val) =>
                            setState(() => _studentSearch = val),
                      ),
                    ),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: isNarrow ? double.infinity : 180,
                      ),
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Sort By',
                          isDense: true,
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _studentSort,
                            isExpanded: true,
                            isDense: true,
                            items: const [
                              DropdownMenuItem(
                                  value: 'rank', child: Text('Rank / Points')),
                              DropdownMenuItem(
                                  value: 'name', child: Text('Name (A–Z)')),
                              DropdownMenuItem(
                                  value: 'accuracy', child: Text('Accuracy %')),
                              DropdownMenuItem(
                                  value: 'recent',
                                  child: Text('Latest Activity')),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _studentSort = v);
                            },
                          ),
                        ),
                      ),
                    ),
                    FilterChip(
                      label: Text('Enrolled Only (${_roster.length})'),
                      selected: _rosterOnlyFilter,
                      onSelected: (v) =>
                          setState(() => _rosterOnlyFilter = v),
                    ),
                    FilterChip(
                      avatar: const Icon(Icons.view_agenda_outlined, size: 16),
                      label: const Text('Group by Class'),
                      selected: _groupByClass,
                      onSelected: (v) => setState(() => _groupByClass = v),
                    ),
                    FilledButton.icon(
                      icon: const Icon(Icons.person_add_alt_1_rounded, size: 18),
                      label: const Text('Add Student'),
                      onPressed: () => _showAddStudentDialog(classGroups),
                    ),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.groups_rounded, size: 18),
                      label: const Text('Manage / Assign Class'),
                      onPressed: () => _showManageAssignClassDialog(
                          allProfiles, classGroups),
                    ),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.playlist_add_check_rounded,
                          size: 18),
                      label: const Text('Bulk Edit Student List'),
                      onPressed: _showBulkEditRosterDialog,
                    ),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.upload_file_rounded, size: 18),
                      label: const Text('Batch Import (CSV / PDF)'),
                      onPressed: () =>
                          _showBatchImportRosterDialog(classGroups),
                    ),
                    if (widget.onDeleteAllStudents != null &&
                        (_roster.isNotEmpty || _leaderboard.isNotEmpty))
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red.shade700,
                          side: BorderSide(color: Colors.red.shade200),
                        ),
                        icon: const Icon(Icons.delete_sweep_outlined, size: 18),
                        label: const Text('Delete All Students'),
                        onPressed: _confirmDeleteAllStudents,
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      'Class Cohort:',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF334155),
                      ),
                    ),
                    ChoiceChip(
                      label: Text('All Students (${allProfiles.length})'),
                      selected: effectiveClassFilter == _kClassFilterAll,
                      onSelected: (_) => setState(
                          () => _selectedClassFilter = _kClassFilterAll),
                    ),
                    ...classGroups.map((group) {
                      final count = allProfiles
                          .where(
                            (p) => _classMatchesFilter(
                              _studentClassOf(p),
                              group,
                            ),
                          )
                          .length;
                      final selected = effectiveClassFilter !=
                              _kClassFilterAll &&
                          effectiveClassFilter != _kClassFilterUnassigned &&
                          _classMatchesFilter(group, effectiveClassFilter);
                      return ChoiceChip(
                        label: Text('$group ($count)'),
                        selected: selected,
                        onSelected: (_) =>
                            setState(() => _selectedClassFilter = group),
                      );
                    }),
                    ChoiceChip(
                      label: Text('Unassigned (No Class) ($unassignedCount)'),
                      selected:
                          effectiveClassFilter == _kClassFilterUnassigned,
                      onSelected: (_) => setState(() =>
                          _selectedClassFilter = _kClassFilterUnassigned),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );

        final emptyState = Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.people_outline, size: 56, color: Colors.grey),
                const SizedBox(height: 10),
                const Text(
                  'No students match your filter.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF475569)),
                ),
                const SizedBox(height: 8),
                FilledButton.icon(
                  icon: const Icon(Icons.person_add),
                  label: const Text('Add Your First Student'),
                  onPressed: () => _showAddStudentDialog(classGroups),
                ),
              ],
            ),
          ),
        );

        if (isCompactScroll) {
          return ListView(
            padding: EdgeInsets.all(isNarrow ? 10 : 16),
            children: [
              toolbarCard,
              const SizedBox(height: 12),
              if (filtered.isEmpty)
                emptyState
              else if (_groupByClass)
                _buildGroupedByClassView(
                  filtered,
                  classGroups,
                  isWide,
                  shrinkWrap: true,
                )
              else
                for (int i = 0; i < filtered.length; i++) ...[
                  if (i > 0) const SizedBox(height: 8),
                  _buildStudentMobileCard(filtered[i], classGroups),
                ],
            ],
          );
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              toolbarCard,
              const SizedBox(height: 12),
              // Student List / Grid
              Expanded(
                child: filtered.isEmpty
                    ? emptyState
                    : _groupByClass
                        ? _buildGroupedByClassView(
                            filtered, classGroups, isWide)
                        : isWide
                            ? _buildStudentDesktopTable(filtered, classGroups)
                            : ListView.separated(
                                itemCount: filtered.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 8),
                                itemBuilder: (_, i) => _buildStudentMobileCard(
                                    filtered[i], classGroups),
                              ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGroupedByClassView(
    List<_StudentProfileSummary> students,
    List<String> classGroups,
    bool isWide, {
    bool shrinkWrap = false,
  }) {
    final grouped = <String, List<_StudentProfileSummary>>{};
    final displayLabels = <String, String>{};
    for (final s in students) {
      final cls = _studentClassOf(s);
      final key = cls.toLowerCase();
      grouped.putIfAbsent(key, () => []).add(s);
      displayLabels.putIfAbsent(key, () => cls);
    }

    final orderedKeys = grouped.keys.where((k) => k.isNotEmpty).toList()
      ..sort((a, b) => a.compareTo(b));
    if (grouped.containsKey('')) {
      orderedKeys.add('');
    }

    return ListView.separated(
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
      itemCount: orderedKeys.length,
      separatorBuilder: (_, __) => const SizedBox(height: 14),
      itemBuilder: (_, idx) {
        final key = orderedKeys[idx];
        final sectionStudents = grouped[key]!;
        final sectionTitle =
            key.isEmpty ? 'Unassigned (No Class)' : displayLabels[key]!;
        return Card(
          elevation: 1,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: key.isEmpty
                      ? Colors.orange.shade50
                      : const Color(0xFFEEF2FF),
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(14)),
                ),
                child: Row(
                  children: [
                    Icon(
                      key.isEmpty ? Icons.person_outline : Icons.groups_rounded,
                      size: 20,
                      color: key.isEmpty
                          ? Colors.orange.shade800
                          : Colors.indigo,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '$sectionTitle (${sectionStudents.length})',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                          color: key.isEmpty
                              ? Colors.orange.shade900
                              : const Color(0xFF1E293B),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              if (isWide)
                for (int i = 0; i < sectionStudents.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  _buildStudentDesktopRow(sectionStudents[i], classGroups),
                ]
              else
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      for (int i = 0; i < sectionStudents.length; i++) ...[
                        if (i > 0) const SizedBox(height: 8),
                        _buildStudentMobileCard(
                            sectionStudents[i], classGroups),
                      ],
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStudentDesktopTable(
    List<_StudentProfileSummary> students,
    List<String> classGroups,
  ) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFFEEF2FF),
              borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
            ),
            child: const Row(
              children: [
                SizedBox(
                    width: 64,
                    child: Text('Rank',
                        style: TextStyle(fontWeight: FontWeight.w900))),
                Expanded(
                    flex: 3,
                    child: Text('Student',
                        style: TextStyle(fontWeight: FontWeight.w900))),
                SizedBox(
                    width: 95,
                    child: Text('Points',
                        style: TextStyle(fontWeight: FontWeight.w900))),
                SizedBox(
                    width: 80,
                    child: Text('Stars',
                        style: TextStyle(fontWeight: FontWeight.w900))),
                SizedBox(
                    width: 95,
                    child: Text('Tasks Done',
                        style: TextStyle(fontWeight: FontWeight.w900))),
                SizedBox(
                    width: 110,
                    child: Text('Avg Accuracy',
                        style: TextStyle(fontWeight: FontWeight.w900))),
                Expanded(
                    flex: 2,
                    child: Text('Latest Activity',
                        style: TextStyle(fontWeight: FontWeight.w900))),
                SizedBox(
                    width: 215,
                    child: Text('Student Actions',
                        textAlign: TextAlign.right,
                        style: TextStyle(fontWeight: FontWeight.w900))),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.separated(
              itemCount: students.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) =>
                  _buildStudentDesktopRow(students[i], classGroups),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentDesktopRow(
    _StudentProfileSummary s,
    List<String> classGroups,
  ) {
    final accText = s.averageAccuracyPct == null
        ? '—'
        : '${s.averageAccuracyPct!.round()}%';
    final accColor = s.averageAccuracyPct == null
        ? Colors.grey
        : (s.averageAccuracyPct! >= 80
            ? Colors.green.shade700
            : (s.averageAccuracyPct! >= 50
                ? Colors.amber.shade800
                : Colors.red.shade700));
    final currentClass = _studentClassOf(s);
    return InkWell(
      onTap: () => _openStudentProfileDialog(s),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            SizedBox(
              width: 64,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: s.rank <= 3
                      ? Colors.amber.shade100
                      : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '#${s.rank}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: s.rank <= 3
                        ? Colors.amber.shade900
                        : const Color(0xFF334155),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: _avatarColorFor(s.displayName),
                    child: Text(
                      _initialsFor(s.displayName),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                s.displayName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 6),
                            ActionChip(
                              visualDensity: VisualDensity.compact,
                              padding: EdgeInsets.zero,
                              label: Text(
                                currentClass.isEmpty
                                    ? 'No Class'
                                    : currentClass,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: currentClass.isEmpty
                                      ? Colors.orange.shade800
                                      : Colors.teal.shade800,
                                ),
                              ),
                              onPressed: () =>
                                  _showMoveStudentClassDialog(s, classGroups),
                            ),
                          ],
                        ),
                        Text(
                          [
                            s.inRoster ? 'Enrolled' : 'Not Enrolled Yet',
                            if (s.studentId.isNotEmpty) 'ID: ${s.studentId}',
                            if (s.gender.isNotEmpty) 'Gender: ${s.gender}',
                            if (s.school.isNotEmpty) 'School: ${s.school}',
                            'Year: ${s.academicYear}',
                            if ((s.leaderboardEntry?.dateOfBirth ?? '')
                                .trim()
                                .isNotEmpty)
                              'DOB: ${s.leaderboardEntry!.dateOfBirth.trim()}',
                            if (s.leaderboardEntry?.joinedAt != null)
                              'Joined: ${_formatDateTime(s.leaderboardEntry!.joinedAt)}',
                          ].join(' • '),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            color: s.inRoster
                                ? const Color(0xFF64748B)
                                : Colors.orange.shade800,
                          ),
                        ),
                        if (s.linkedGoogleAccount.isNotEmpty) ...[
                          const SizedBox(height: 3),
                          _typeBadge(
                            'Google: ${s.linkedGoogleAccount}',
                            Colors.teal.shade700,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 95,
              child: Text(
                '${s.totalPoints} pts',
                style: const TextStyle(
                    fontWeight: FontWeight.w800, color: Colors.indigo),
              ),
            ),
            SizedBox(
              width: 80,
              child: Text(
                '⭐ ${s.totalStars}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              width: 95,
              child: Text(
                '${s.tasksCompleted}',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            SizedBox(
              width: 110,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: accColor.withAlpha(24),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    accText,
                    style: TextStyle(
                      color: accColor,
                      fontWeight: FontWeight.w900,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                _formatDateTime(s.latestActivity),
                style:
                    const TextStyle(fontSize: 12, color: Color(0xFF475569)),
              ),
            ),
            SizedBox(
              width: 215,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (!s.inRoster)
                    IconButton(
                      tooltip: 'Add to Student List',
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints:
                          const BoxConstraints(minWidth: 34, minHeight: 34),
                      icon: const Icon(Icons.person_add_alt_1,
                          color: Colors.green, size: 19),
                      onPressed: () =>
                          _saveUpdatedRoster([..._roster, s.displayName]),
                    ),
                  IconButton(
                    tooltip: 'Edit Student Name & Info',
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints:
                        const BoxConstraints(minWidth: 34, minHeight: 34),
                    icon: const Icon(Icons.edit_note_rounded,
                        color: Colors.indigo, size: 20),
                    onPressed: () =>
                        _showEditStudentInfoDialog(s, classGroups),
                  ),
                  IconButton(
                    tooltip: 'Move / Assign Class',
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints:
                        const BoxConstraints(minWidth: 34, minHeight: 34),
                    icon: const Icon(Icons.class_outlined,
                        color: Colors.teal, size: 19),
                    onPressed: () =>
                        _showMoveStudentClassDialog(s, classGroups),
                  ),
                  IconButton(
                    tooltip: 'Rename Student',
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints:
                        const BoxConstraints(minWidth: 34, minHeight: 34),
                    icon: const Icon(Icons.edit_outlined,
                        color: Colors.indigo, size: 19),
                    onPressed: () => _showRenameStudentDialog(s.displayName),
                  ),
                  if (s.linkedGoogleAccount.isNotEmpty)
                    IconButton(
                      tooltip: 'Unlink Google Account',
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints:
                          const BoxConstraints(minWidth: 34, minHeight: 34),
                      icon: Icon(Icons.link_off_rounded,
                          color: Colors.orange.shade800, size: 19),
                      onPressed: () =>
                          _unlinkStudentGoogleAccount(s.displayName),
                    ),
                  IconButton(
                    tooltip: 'Delete Student Profile',
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints:
                        const BoxConstraints(minWidth: 34, minHeight: 34),
                    icon: const Icon(Icons.delete_outline,
                        color: Colors.red, size: 19),
                    onPressed: () => _confirmRemoveStudent(s.displayName),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentMobileCard(
    _StudentProfileSummary s,
    List<String> classGroups,
  ) {
    final accText = s.averageAccuracyPct == null
        ? '—'
        : '${s.averageAccuracyPct!.round()}%';
    final currentClass = _studentClassOf(s);
    final actionButtons = [
      IconButton(
        tooltip: 'Edit Student Name & Info',
        visualDensity: VisualDensity.compact,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
        icon: const Icon(
          Icons.edit_note_rounded,
          size: 20,
          color: Colors.indigo,
        ),
        onPressed: () => _showEditStudentInfoDialog(s, classGroups),
      ),
      IconButton(
        tooltip: 'Move / Assign Class',
        visualDensity: VisualDensity.compact,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
        icon: const Icon(Icons.class_outlined, size: 19, color: Colors.teal),
        onPressed: () => _showMoveStudentClassDialog(s, classGroups),
      ),
      IconButton(
        tooltip: 'Rename Student',
        visualDensity: VisualDensity.compact,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
        icon: const Icon(Icons.edit_outlined, size: 19),
        onPressed: () => _showRenameStudentDialog(s.displayName),
      ),
      if (s.linkedGoogleAccount.isNotEmpty)
        IconButton(
          tooltip: 'Unlink Google Account',
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
          icon: Icon(
            Icons.link_off_rounded,
            size: 19,
            color: Colors.orange.shade800,
          ),
          onPressed: () => _unlinkStudentGoogleAccount(s.displayName),
        ),
      IconButton(
        tooltip: 'Delete Student Profile',
        visualDensity: VisualDensity.compact,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
        icon: const Icon(Icons.delete_outline, size: 19, color: Colors.red),
        onPressed: () => _confirmRemoveStudent(s.displayName),
      ),
    ];

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => _openStudentProfileDialog(s),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final stackActions = constraints.maxWidth < 400;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: _avatarColorFor(s.displayName),
                        child: Text(
                          _initialsFor(s.displayName),
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '#${s.rank} • ${s.displayName}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w900, fontSize: 15),
                            ),
                            Text(
                              [
                                'Last active: ${_formatDateTime(s.latestActivity)}',
                                if (currentClass.isNotEmpty)
                                  'Class: $currentClass',
                                if (s.studentId.isNotEmpty)
                                  'ID: ${s.studentId}',
                                if (s.gender.isNotEmpty) 'Gender: ${s.gender}',
                                if (s.school.isNotEmpty) 'School: ${s.school}',
                                if ((s.leaderboardEntry?.dateOfBirth ?? '')
                                    .trim()
                                    .isNotEmpty)
                                  'DOB: ${s.leaderboardEntry!.dateOfBirth.trim()}',
                                if (s.leaderboardEntry?.joinedAt != null)
                                  'Joined: ${_formatDateTime(s.leaderboardEntry!.joinedAt)}',
                              ].join(' • '),
                              style: const TextStyle(
                                  fontSize: 12, color: Color(0xFF64748B)),
                            ),
                          ],
                        ),
                      ),
                      if (!stackActions) ...actionButtons,
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      ActionChip(
                        visualDensity: VisualDensity.compact,
                        avatar: const Icon(Icons.groups_rounded, size: 15),
                        label: Text(
                          currentClass.isEmpty ? 'Assign Class' : currentClass,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w700),
                        ),
                        onPressed: () =>
                            _showMoveStudentClassDialog(s, classGroups),
                      ),
                      _typeBadge('${s.totalPoints} pts', Colors.indigo),
                      _typeBadge('⭐ ${s.totalStars}', Colors.amber.shade800),
                      _typeBadge(
                          '${s.tasksCompleted} tasks', Colors.blue.shade700),
                      _typeBadge('Accuracy: $accText', Colors.teal.shade700),
                      if (s.linkedGoogleAccount.isNotEmpty)
                        _typeBadge(
                          'Google: ${s.linkedGoogleAccount}',
                          Colors.teal.shade800,
                        ),
                    ],
                  ),
                  if (stackActions) ...[
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: actionButtons,
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  // ==========================================================================
  // TAB 2: MONITOR STUDENT WORK (DONE VS NOT DONE + LIVE SUBMISSIONS FEED)
  // ==========================================================================
  Widget _buildTab2MonitorWork(List<_StudentProfileSummary> profiles) {
    final allWorkItems = _buildTrackableWorkItems();
    final filteredItems = allWorkItems.where((item) {
      if (_workCategoryFilter == 'all') return true;
      return item.category == _workCategoryFilter;
    }).toList();

    _TrackableWorkItem? activeItem;
    if (filteredItems.isNotEmpty) {
      activeItem = filteredItems.firstWhere(
        (item) => item.id == _selectedWorkId,
        orElse: () => filteredItems.first,
      );
    }

    final profileByKey = {
      for (final p in profiles) p.normalizedKey: p,
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 460;
        final isCompactScroll =
            constraints.maxHeight < 620 || constraints.maxWidth < 600;

        final topSelectorCard = Card(
          elevation: 1,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Padding(
            padding: EdgeInsets.all(isNarrow ? 10 : 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      'Monitor Task:',
                      style:
                          TextStyle(fontWeight: FontWeight.w900, fontSize: 14),
                    ),
                    for (final cat in [
                      ('all', 'All Tasks'),
                      ('Lesson Task', 'Lesson Tasks'),
                      ('Unit Test', 'Unit Tests'),
                      ('Read-Along', 'Read-Along'),
                      ('Homework', 'Homeworks'),
                    ])
                      ChoiceChip(
                        label: Text(cat.$2),
                        selected: _workCategoryFilter == cat.$1,
                        onSelected: (_) {
                          setState(() {
                            _workCategoryFilter = cat.$1;
                          });
                        },
                      ),
                    FilterChip(
                      avatar: Badge(
                        isLabelVisible: _unseenSubmissionsCount > 0,
                        label: Text('$_unseenSubmissionsCount'),
                        child: const Icon(Icons.notifications_active_rounded,
                            size: 16),
                      ),
                      label: const Text('Live Feed'),
                      selected: _showLiveFeed,
                      onSelected: (v) => setState(() => _showLiveFeed = v),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (filteredItems.isEmpty)
                  const Text(
                    'No tasks available in this category yet.',
                    style: TextStyle(color: Colors.grey),
                  )
                else
                  InputDecorator(
                    decoration: const InputDecoration(
                      labelText:
                          'Select Unit Test, Read-Along Task, or Homework to Check Completion',
                      filled: true,
                      fillColor: Colors.white,
                      isDense: true,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: activeItem!.id,
                        isExpanded: true,
                        isDense: true,
                        items: filteredItems.map((item) {
                          return DropdownMenuItem<String>(
                            value: item.id,
                            child: Text(
                              '[${item.category} • Unit ${item.unitId}] ${item.title}',
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 13.5),
                            ),
                          );
                        }).toList(),
                        onChanged: (val) {
                          setState(() => _selectedWorkId = val);
                        },
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );

        final middlePanel = activeItem == null
            ? const Center(child: Text('Select a task to monitor.'))
            : _buildDoneVsNotDonePanel(
                activeItem,
                profiles,
                profileByKey,
              );

        if (isCompactScroll) {
          return ListView(
            padding: EdgeInsets.all(isNarrow ? 10 : 16),
            children: [
              topSelectorCard,
              const SizedBox(height: 10),
              SizedBox(
                height: 360,
                child: middlePanel,
              ),
              if (_showLiveFeed) ...[
                const SizedBox(height: 10),
                SizedBox(
                  height: 260,
                  child: _buildLiveSubmissionsFeedCard(),
                ),
              ],
            ],
          );
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              topSelectorCard,
              const SizedBox(height: 10),
              Expanded(
                flex: _showLiveFeed ? 6 : 10,
                child: middlePanel,
              ),
              if (_showLiveFeed) ...[
                const SizedBox(height: 10),
                Expanded(
                  flex: 4,
                  child: _buildLiveSubmissionsFeedCard(),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildDoneVsNotDonePanel(
    _TrackableWorkItem item,
    List<_StudentProfileSummary> allProfiles,
    Map<String, _StudentProfileSummary> profileByKey,
  ) {
    final targetNames = item.restrictedStudents != null
        ? item.restrictedStudents!
        : allProfiles.map((p) => p.displayName).toList();

    final matchingSubs = _submissions.where(item.matchesSubmission).toList();
    final bestSubByStudent = <String, StudentSubmissionRecord>{};
    for (final sub in matchingSubs) {
      final key = sub.studentName.trim().toLowerCase();
      final existing = bestSubByStudent[key];
      if (existing == null ||
          sub.totalScore > existing.totalScore ||
          (sub.totalScore == existing.totalScore &&
              sub.submittedAt.isAfter(existing.submittedAt))) {
        bestSubByStudent[key] = sub;
      }
    }

    final doneList = <StudentSubmissionRecord>[];
    final notDoneList = <String>[];

    for (final name in targetNames) {
      final key = name.trim().toLowerCase();
      if (bestSubByStudent.containsKey(key)) {
        doneList.add(bestSubByStudent[key]!);
      } else {
        notDoneList.add(name);
      }
    }
    // Include any extra submitters not in targetNames
    for (final entry in bestSubByStudent.entries) {
      final alreadyIncluded = targetNames
          .any((n) => n.trim().toLowerCase() == entry.key);
      if (!alreadyIncluded) {
        doneList.add(entry.value);
      }
    }

    doneList.sort((a, b) => b.totalScore.compareTo(a.totalScore));
    notDoneList.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));

    final totalTracked = doneList.length + notDoneList.length;
    final completionRate =
        totalTracked > 0 ? (doneList.length / totalTracked) : 0.0;

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              child: Wrap(
                spacing: 8,
                runSpacing: 6,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(
                            fontWeight: FontWeight.w900, fontSize: 15),
                      ),
                      Text(
                        item.subtitle,
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFF64748B)),
                      ),
                    ],
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.indigo.shade50,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${doneList.length}/$totalTracked Done (${(completionRate * 100).round()}%)',
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        color: Colors.indigo,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: completionRate,
                minHeight: 7,
                backgroundColor: Colors.red.shade100,
                color: Colors.green.shade600,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: LayoutBuilder(
                builder: (ctx, constraints) {
                  final sideBySide = constraints.maxWidth >= 640;
                  final doneCol = _buildDoneListBox(doneList, profileByKey);
                  final notDoneCol =
                      _buildNotDoneListBox(notDoneList, profileByKey);

                  if (sideBySide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: doneCol),
                        const SizedBox(width: 12),
                        Expanded(child: notDoneCol),
                      ],
                    );
                  }
                  return ListView(
                    children: [
                      SizedBox(height: 220, child: doneCol),
                      const SizedBox(height: 10),
                      SizedBox(height: 180, child: notDoneCol),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDoneListBox(
    List<StudentSubmissionRecord> doneList,
    Map<String, _StudentProfileSummary> profileByKey,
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
          Text(
            '✅ DONE (${doneList.length})',
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 13.5,
              color: Colors.green.shade900,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: doneList.isEmpty
                ? const Center(
                    child: Text(
                      'No student has completed this task yet.',
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  )
                : ListView.separated(
                    itemCount: doneList.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 6),
                    itemBuilder: (_, i) {
                      final sub = doneList[i];
                      final pct = sub.maxScore > 0
                          ? ((sub.totalScore / sub.maxScore) * 100).round()
                          : 100;
                      final profile = profileByKey[
                          sub.studentName.trim().toLowerCase()];
                      return InkWell(
                        onTap: profile == null
                            ? null
                            : () => _openStudentProfileDialog(profile),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.green.shade200),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.check_circle,
                                  color: Colors.green, size: 18),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      sub.studentName,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 13),
                                    ),
                                    Text(
                                      '${_formatDateTime(sub.submittedAt)}'
                                      '${sub.grammarTotal > 0 ? " • G:${sub.grammarScore}/${sub.grammarTotal}" : ""}'
                                      '${sub.vocabTotal > 0 ? " • V:${sub.vocabScore}/${sub.vocabTotal}" : ""}'
                                      '${sub.pronunciationTotal > 0 ? " • P:${sub.pronunciationScore}/${sub.pronunciationTotal}" : ""}',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF475569),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '${sub.totalScore}/${sub.maxScore} ($pct%)',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 12,
                                    color: Colors.green.shade900,
                                  ),
                                ),
                              ),
                            ],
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

  Widget _buildNotDoneListBox(
    List<String> notDoneList,
    Map<String, _StudentProfileSummary> profileByKey,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '❌ NOT DONE YET (${notDoneList.length})',
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 13.5,
              color: Colors.red.shade900,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: notDoneList.isEmpty
                ? Center(
                    child: Text(
                      'All students in the student list have completed this task!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.green.shade800,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  )
                : SingleChildScrollView(
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: notDoneList.map((name) {
                        final profile =
                            profileByKey[name.trim().toLowerCase()];
                        return InkWell(
                          onTap: profile == null
                              ? null
                              : () => _openStudentProfileDialog(profile),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.red.shade300),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.pending_outlined,
                                    size: 16, color: Colors.red.shade700),
                                const SizedBox(width: 6),
                                Text(
                                  name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 12.5,
                                    color: Colors.red.shade900,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveSubmissionsFeedCard() {
    final sorted = List<StudentSubmissionRecord>.from(_submissions)
      ..sort((a, b) => b.submittedAt.compareTo(a.submittedAt));
    final unseenCount = _unseenSubmissionsCount;

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: Wrap(
                spacing: 8,
                runSpacing: 4,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Icon(Icons.bolt_rounded,
                          color: Colors.indigo, size: 20),
                      const Text(
                        'Live Incoming Submissions Feed',
                        style: TextStyle(
                            fontWeight: FontWeight.w900, fontSize: 14),
                      ),
                      if (unseenCount > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '$unseenCount NEW',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              fontSize: 11,
                            ),
                          ),
                        ),
                    ],
                  ),
                  TextButton.icon(
                    icon: const Icon(Icons.done_all_rounded, size: 18),
                    label: const Text('Mark All Reviewed'),
                    onPressed: unseenCount == 0
                        ? null
                        : () {
                            widget.onMarkAllSubmissionsSeen();
                            setState(() {
                              for (final s in _submissions) {
                                s.seenByTeacher = true;
                              }
                            });
                          },
                  ),
                ],
              ),
            ),
            const Divider(height: 8),
            Expanded(
              child: sorted.isEmpty
                  ? const Center(
                      child: Text(
                        'No incoming submissions yet.',
                        style: TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                    )
                  : ListView.separated(
                      itemCount: sorted.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 6),
                      itemBuilder: (_, i) {
                        final s = sorted[i];
                        final pct = s.maxScore > 0
                            ? ((s.totalScore / s.maxScore) * 100).round()
                            : 100;
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 8),
                          decoration: BoxDecoration(
                            color: s.seenByTeacher
                                ? const Color(0xFFF8FAFC)
                                : const Color(0xFFFEF9C3),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: s.seenByTeacher
                                  ? Colors.grey.shade200
                                  : Colors.amber.shade400,
                            ),
                          ),
                          child: LayoutBuilder(
                            builder: (context, rowConstraints) {
                              final stackMeta = rowConstraints.maxWidth < 400;
                              final titleRow = Row(
                                children: [
                                  if (!s.seenByTeacher)
                                    Container(
                                      margin: const EdgeInsets.only(right: 8),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: Colors.red,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: const Text(
                                        'NEW',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                    ),
                                  Expanded(
                                    child: Text(
                                      '${s.studentName} • ${s.itemTitle.isEmpty ? s.itemId : s.itemTitle}',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              );
                              if (stackMeta) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    titleRow,
                                    const SizedBox(height: 4),
                                    Wrap(
                                      spacing: 10,
                                      runSpacing: 2,
                                      children: [
                                        Text(
                                          '${s.totalScore}/${s.maxScore} ($pct%)',
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w900,
                                              fontSize: 12.5,
                                              color: Colors.indigo),
                                        ),
                                        Text(
                                          _formatDateTime(s.submittedAt),
                                          style: const TextStyle(
                                              fontSize: 11.5,
                                              color: Color(0xFF64748B)),
                                        ),
                                      ],
                                    ),
                                  ],
                                );
                              }
                              return Row(
                                children: [
                                  Expanded(child: titleRow),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${s.totalScore}/${s.maxScore} ($pct%)',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                        fontSize: 12.5,
                                        color: Colors.indigo),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    _formatDateTime(s.submittedAt),
                                    style: const TextStyle(
                                        fontSize: 11.5,
                                        color: Color(0xFF64748B)),
                                  ),
                                ],
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================================
  // TAB 3: SCORING ANALYTICS & .XLSX EXPORT
  // ==========================================================================
  Widget _buildTab3ScoringAndExport(List<_StudentProfileSummary> profiles) {
    final allProfiles = _buildStudentProfiles();
    final yearSubmissions = _submissionsForSelectedYear(allProfiles);
    final yearHomeworks = _homeworksForSelectedYear();
    final validSubs = yearSubmissions.where((s) => s.maxScore > 0).toList();
    double avgPct(Iterable<StudentSubmissionRecord> list) {
      final items = list.where((s) => s.maxScore > 0).toList();
      if (items.isEmpty) return 0;
      return items.fold<double>(
              0, (acc, s) => acc + ((s.totalScore / s.maxScore) * 100.0)) /
          items.length;
    }

    final unitIds = _availableUnitIds;
    final safeScoreUnitFilter =
        (_scoreUnitFilter == 'ALL' || unitIds.contains(_scoreUnitFilter))
            ? _scoreUnitFilter
            : 'ALL';

    final overallAvg = avgPct(validSubs);
    final unitAvgEntries = unitIds.map((id) {
      final subs = validSubs.where((s) => s.unitId == id).toList();
      return (id: id, count: subs.length, avg: avgPct(subs));
    }).toList();
    final unitsWithScoresCount =
        unitAvgEntries.where((e) => e.count > 0).length;
    final selectedUnitSubs = safeScoreUnitFilter == 'ALL'
        ? validSubs
        : validSubs.where((s) => s.unitId == safeScoreUnitFilter).toList();
    final selectedUnitAvg = avgPct(selectedUnitSubs);

    final topStudent = profiles.isNotEmpty ? profiles.first : null;

    // Completion rate across Unit Tests & Homeworks for current students
    int possiblePairs = 0;
    int donePairs = 0;
    final allNames = profiles.map((p) => p.normalizedKey).toList();
    if (allNames.isNotEmpty) {
      for (final t in widget.unitTests) {
        possiblePairs += allNames.length;
        final doneKeys = yearSubmissions
            .where((s) => s.itemId == t.id)
            .map((s) => s.studentName.trim().toLowerCase())
            .toSet();
        donePairs += allNames.where(doneKeys.contains).length;
      }
      for (final hw in yearHomeworks) {
        final targets = hw.assignedStudents.isNotEmpty
            ? hw.assignedStudents.map((e) => e.trim().toLowerCase()).toList()
            : allNames;
        possiblePairs += targets.length;
        final doneKeys = yearSubmissions
            .where((s) =>
                s.homeworkId == hw.id ||
                (hw.targetId.isNotEmpty && s.itemId == hw.targetId))
            .map((s) => s.studentName.trim().toLowerCase())
            .toSet();
        donePairs += targets.where(doneKeys.contains).length;
      }
    }
    final completionRatePct =
        possiblePairs > 0 ? ((donePairs / possiblePairs) * 100).round() : 0;

    // Filterable score table
    final filteredSubs = yearSubmissions.where((s) {
      if (safeScoreUnitFilter != 'ALL' && s.unitId != safeScoreUnitFilter) {
        return false;
      }
      if (_scoreTypeFilter != 'ALL' &&
          s.itemType.toLowerCase() != _scoreTypeFilter) {
        return false;
      }
      final q = _scoreSearch.trim().toLowerCase();
      if (q.isNotEmpty) {
        final inName = s.studentName.toLowerCase().contains(q);
        final inTitle = s.itemTitle.toLowerCase().contains(q);
        if (!inName && !inTitle) return false;
      }
      return true;
    }).toList()
      ..sort((a, b) => b.submittedAt.compareTo(a.submittedAt));

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 540;
        final isCompactScroll =
            constraints.maxHeight < 680 || constraints.maxWidth < 820;
        final kpiWidth = isNarrow ? double.infinity : 245.0;

        final kpiWrap = Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _kpiCard(
              title: safeScoreUnitFilter == 'ALL'
                  ? 'Class Average %'
                  : 'Unit $safeScoreUnitFilter Average %',
              value: selectedUnitSubs.isEmpty
                  ? '—'
                  : '${selectedUnitAvg.round()}%',
              subtitle: safeScoreUnitFilter == 'ALL'
                  ? (validSubs.isEmpty
                      ? 'No graded scores yet'
                      : 'Overall ${overallAvg.round()}% across $unitsWithScoresCount/${unitIds.length} units')
                  : '${selectedUnitSubs.length} graded score(s) • Overall ${overallAvg.round()}%',
              icon: Icons.analytics_rounded,
              color: Colors.indigo,
              width: kpiWidth,
            ),
            _kpiCard(
              title: 'Highest Scorer',
              value: topStudent == null ? '—' : topStudent.displayName,
              subtitle: topStudent == null
                  ? 'No scores yet'
                  : '${topStudent.totalPoints} pts • ⭐ ${topStudent.totalStars}',
              icon: Icons.emoji_events_rounded,
              color: Colors.amber.shade800,
              width: kpiWidth,
            ),
            _kpiCard(
              title: 'Completion Rate',
              value: '$completionRatePct%',
              subtitle: '$donePairs/$possiblePairs test & homework tasks done',
              icon: Icons.check_circle_outline_rounded,
              color: Colors.teal.shade700,
              width: kpiWidth,
            ),
            _kpiCard(
              title: 'Total Submissions',
              value: '${_submissions.length}',
              subtitle: safeScoreUnitFilter == 'ALL'
                  ? 'Across ${unitIds.length} curriculum units'
                  : _unitDisplayName(safeScoreUnitFilter),
              icon: Icons.assignment_turned_in_rounded,
              color: Colors.blue.shade700,
              width: kpiWidth,
            ),
          ],
        );

        final unitStrip = unitAvgEntries.isEmpty
            ? const SizedBox.shrink()
            : Padding(
                padding: const EdgeInsets.only(top: 10),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ChoiceChip(
                        label: Text(
                          'All Units (${validSubs.isEmpty ? "—" : "${overallAvg.round()}%"})',
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w700),
                        ),
                        selected: safeScoreUnitFilter == 'ALL',
                        onSelected: (_) =>
                            setState(() => _scoreUnitFilter = 'ALL'),
                      ),
                      const SizedBox(width: 6),
                      ...unitAvgEntries.map((entry) {
                        final isSelected = safeScoreUnitFilter == entry.id;
                        final labelText = entry.count > 0
                            ? 'Unit ${entry.id}: ${entry.avg.round()}%'
                            : 'Unit ${entry.id}: —';
                        return Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            label: Text(
                              labelText,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: entry.count > 0
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                            ),
                            selected: isSelected,
                            onSelected: (_) {
                              setState(() {
                                _scoreUnitFilter =
                                    isSelected ? 'ALL' : entry.id;
                              });
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              );

        final filterExportCard = Card(
          elevation: 1,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: isNarrow ? double.infinity : 230,
                      ),
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: 'Filter student or title...',
                          prefixIcon: Icon(Icons.search, size: 19),
                          isDense: true,
                        ),
                        onChanged: (v) => setState(() => _scoreSearch = v),
                      ),
                    ),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: isNarrow ? double.infinity : 140,
                      ),
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Unit',
                          isDense: true,
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: safeScoreUnitFilter,
                            isExpanded: true,
                            isDense: true,
                            items: [
                              const DropdownMenuItem(
                                  value: 'ALL', child: Text('All Units')),
                              ...unitIds.map(
                                (id) => DropdownMenuItem(
                                  value: id,
                                  child: Text('Unit $id'),
                                ),
                              ),
                            ],
                            onChanged: (v) {
                              if (v != null) {
                                setState(() => _scoreUnitFilter = v);
                              }
                            },
                          ),
                        ),
                      ),
                    ),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: isNarrow ? double.infinity : 165,
                      ),
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Activity Type',
                          isDense: true,
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _scoreTypeFilter,
                            isExpanded: true,
                            isDense: true,
                            items: const [
                              DropdownMenuItem(
                                  value: 'ALL', child: Text('All Types')),
                              DropdownMenuItem(
                                  value: 'test', child: Text('Unit Tests')),
                              DropdownMenuItem(
                                  value: 'game',
                                  child: Text('Games & Read-Along')),
                              DropdownMenuItem(
                                  value: 'exercise',
                                  child: Text('Book Exercises')),
                              DropdownMenuItem(
                                  value: 'homework', child: Text('Homework')),
                            ],
                            onChanged: (v) {
                              if (v != null) {
                                setState(() => _scoreTypeFilter = v);
                              }
                            },
                          ),
                        ),
                      ),
                    ),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF15803D),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 13),
                      ),
                      icon: _isExportingXlsx
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.download_rounded, size: 19),
                      label: const Text(
                        'Extract All Scores (.xlsx)',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onPressed:
                          _isExportingXlsx ? null : _exportScoresToExcel,
                    ),
                    if (Platform.isWindows &&
                        widget.onSyncToGoogleSheets != null)
                      FilledButton.icon(
                        key: const Key('tm_tab3_sync_google_sheets_btn'),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF1D4ED8),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 13),
                        ),
                        icon: _isSyncingGoogleSheets
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.cloud_upload_rounded, size: 19),
                        label: const Text(
                          'Sync to Google Sheets',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        onPressed: _isSyncingGoogleSheets
                            ? null
                            : _syncToGoogleSheets,
                      ),
                    if (Platform.isWindows && _lastGoogleSheetUrl.isNotEmpty)
                      OutlinedButton.icon(
                        key: const Key('tm_tab3_open_google_sheet_btn'),
                        icon: const Icon(Icons.print_rounded, size: 18),
                        label: const Text('Open & Print Google Sheet'),
                        onPressed: () =>
                            _openGoogleSheetInBrowser(_lastGoogleSheetUrl),
                      ),
                    if (Platform.isWindows)
                      OutlinedButton.icon(
                        key: const Key('tm_tab3_homework_congrats_btn'),
                        icon: const Icon(
                          Icons.emoji_events_rounded,
                          size: 18,
                          color: Color(0xFFB45309),
                        ),
                        label: const Text('Winner Cards & Telegram PNG'),
                        onPressed: _openHomeworkReportCardDialog,
                      ),
                    OutlinedButton.icon(
                      key: const Key('tm_tab3_reward_wheel_btn'),
                      icon: const Icon(
                        Icons.casino_rounded,
                        size: 18,
                        color: Color(0xFFD97706),
                      ),
                      label: const Text('Reward Wheel Settings'),
                      onPressed: _openCustomizeRewardWheelDialog,
                    ),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.key_rounded, size: 18),
                      label: const Text('Activation Key Generator'),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => const TeacherActivationCodeGeneratorDialog(),
                        );
                      },
                    ),
                    if (Platform.isWindows)
                      OutlinedButton.icon(
                        icon: const Icon(Icons.folder_open_rounded, size: 18),
                        label: const Text('Open Exports Folder'),
                        onPressed: _openExportsFolder,
                      ),
                  ],
                ),
                if (_lastExportedXlsxPath.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.green.shade300),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle,
                            color: Colors.green, size: 17),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Exported .xlsx: $_lastExportedXlsxPath',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade900,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        );

        final dataTable = DataTable(
          headingRowColor: WidgetStateProperty.all(const Color(0xFFEEF2FF)),
          columns: const [
            DataColumn(
                label: Text('Student',
                    style: TextStyle(fontWeight: FontWeight.w900))),
            DataColumn(
                label: Text('Unit',
                    style: TextStyle(fontWeight: FontWeight.w900))),
            DataColumn(
                label: Text('Activity Type',
                    style: TextStyle(fontWeight: FontWeight.w900))),
            DataColumn(
                label: Text('Title',
                    style: TextStyle(fontWeight: FontWeight.w900))),
            DataColumn(
                label: Text('Grammar',
                    style: TextStyle(fontWeight: FontWeight.w900))),
            DataColumn(
                label: Text('Vocab',
                    style: TextStyle(fontWeight: FontWeight.w900))),
            DataColumn(
                label: Text('Pronunciation',
                    style: TextStyle(fontWeight: FontWeight.w900))),
            DataColumn(
                label: Text('Total Score',
                    style: TextStyle(fontWeight: FontWeight.w900))),
            DataColumn(
                label: Text('%',
                    style: TextStyle(fontWeight: FontWeight.w900))),
            DataColumn(
                label: Text('Submitted',
                    style: TextStyle(fontWeight: FontWeight.w900))),
            DataColumn(
                label: Text('Edit',
                    style: TextStyle(fontWeight: FontWeight.w900))),
          ],
          rows: filteredSubs.map((s) {
            final pct = s.maxScore > 0
                ? ((s.totalScore / s.maxScore) * 100).round()
                : 100;
            final pctColor = pct >= 80
                ? Colors.green.shade700
                : (pct >= 50 ? Colors.amber.shade800 : Colors.red.shade700);
            return DataRow(
              cells: [
                DataCell(Text(s.studentName,
                    style: const TextStyle(fontWeight: FontWeight.bold))),
                DataCell(Text('Unit ${s.unitId}')),
                DataCell(
                    _typeBadge(s.itemType.toUpperCase(), Colors.indigo)),
                DataCell(ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 260),
                  child: Text(
                    s.itemTitle.isEmpty ? s.itemId : s.itemTitle,
                    overflow: TextOverflow.ellipsis,
                  ),
                )),
                DataCell(Text(s.grammarTotal > 0
                    ? '${s.grammarScore}/${s.grammarTotal}'
                    : '—')),
                DataCell(Text(s.vocabTotal > 0
                    ? '${s.vocabScore}/${s.vocabTotal}'
                    : '—')),
                DataCell(Text(s.pronunciationTotal > 0
                    ? '${s.pronunciationScore}/${s.pronunciationTotal}'
                    : '—')),
                DataCell(Text('${s.totalScore}/${s.maxScore}',
                    style: const TextStyle(fontWeight: FontWeight.bold))),
                DataCell(Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: pctColor.withAlpha(24),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '$pct%',
                    style: TextStyle(
                      color: pctColor,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                )),
                DataCell(Text(_formatDateTime(s.submittedAt))),
                DataCell(
                  IconButton(
                    tooltip: 'Edit Score & Feedback',
                    icon: const Icon(
                      Icons.edit_outlined,
                      size: 18,
                      color: Colors.indigo,
                    ),
                    onPressed: () => _showEditSubmissionDialog(s),
                  ),
                ),
              ],
            );
          }).toList(),
        );

        final tableCard = Card(
          elevation: 1,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: filteredSubs.isEmpty
              ? const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(
                    child: Text(
                      'No score records match your current filters.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ),
                )
              : isCompactScroll
                  ? SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: dataTable,
                    )
                  : SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: dataTable,
                      ),
                    ),
        );

        if (isCompactScroll) {
          return ListView(
            padding: EdgeInsets.all(isNarrow ? 10 : 16),
            children: [
              kpiWrap,
              unitStrip,
              const SizedBox(height: 12),
              filterExportCard,
              const SizedBox(height: 10),
              tableCard,
            ],
          );
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              kpiWrap,
              unitStrip,
              const SizedBox(height: 12),
              filterExportCard,
              const SizedBox(height: 10),
              Expanded(child: tableCard),
            ],
          ),
        );
      },
    );
  }

  void _showEditSubmissionDialog(StudentSubmissionRecord sub) {
    final nameCtrl = TextEditingController(text: sub.studentName);
    final classCtrl = TextEditingController(text: sub.studentClass);
    final scoreCtrl = TextEditingController(text: '${sub.totalScore}');
    final maxCtrl = TextEditingController(text: '${sub.maxScore}');
    final feedbackCtrl = TextEditingController(text: sub.teacherFeedback);

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.edit_note_rounded, color: Colors.indigo),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Edit Score: ${sub.itemTitle.isEmpty ? sub.itemId : sub.itemTitle}',
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Student Name',
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: classCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Class / Group',
                      hintText: 'e.g. 11A',
                      isDense: true,
                    ),
                    onChanged: (_) => setDlgState(() {}),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: kDefaultSevenClasses
                        .map(
                          (cls) => ChoiceChip(
                            label: Text(
                              cls,
                              style: const TextStyle(fontSize: 11.5),
                            ),
                            visualDensity: VisualDensity.compact,
                            selected:
                                classCtrl.text.trim().toLowerCase() ==
                                    cls.toLowerCase(),
                            onSelected: (_) =>
                                setDlgState(() => classCtrl.text = cls),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: scoreCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Total Score',
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: maxCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Max Score',
                            isDense: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: feedbackCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Teacher Feedback',
                      isDense: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton.icon(
              icon: const Icon(Icons.save_rounded),
              label: const Text('Save Changes'),
              onPressed: () async {
                final newName = nameCtrl.text.trim().isEmpty
                    ? sub.studentName
                    : nameCtrl.text.trim();
                final newClass = classCtrl.text.trim();
                final parsedMax =
                    (int.tryParse(maxCtrl.text.trim()) ?? sub.maxScore)
                        .clamp(1, 10000);
                final parsedScore =
                    (int.tryParse(scoreCtrl.text.trim()) ?? sub.totalScore)
                        .clamp(0, parsedMax);
                final json = Map<String, dynamic>.from(sub.toJson());
                json['studentName'] = newName;
                json['studentClass'] = newClass;
                json['totalScore'] = parsedScore;
                json['maxScore'] = parsedMax;
                json['teacherFeedback'] = feedbackCtrl.text.trim();
                json['seenByTeacher'] = true;
                final updated = StudentSubmissionRecord.fromJson(json);

                setState(() {
                  final idx = _submissions.indexWhere((s) => s.id == sub.id);
                  if (idx >= 0) {
                    _submissions[idx] = updated;
                  }
                });
                await widget.onUpdateSubmission?.call(updated);
                if (ctx.mounted) Navigator.pop(ctx);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showEditHomeworkDialog(
    HomeworkAssignment hw,
    List<_StudentProfileSummary> profiles,
  ) {
    final isAnnouncement = hw.targetType == 'announcement';
    final titleCtrl = TextEditingController(text: hw.title);
    final dueCtrl = TextEditingController(text: hw.dueDate);
    final instCtrl = TextEditingController(text: hw.instructions);
    final yearCtrl =
        TextEditingController(text: resolveHomeworkAcademicYear(hw));
    String selectedUnit = hw.unitId.trim().isEmpty ? 'ALL' : hw.unitId.trim();
    bool assignAll = hw.assignedStudents.isEmpty;
    final selectedStudents = Set<String>.from(hw.assignedStudents);
    final unitIds = _availableUnitIds;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) {
          final safeUnit =
              (selectedUnit == 'ALL' || unitIds.contains(selectedUnit))
                  ? selectedUnit
                  : 'ALL';
          return AlertDialog(
            title: Row(
              children: [
                Icon(
                  isAnnouncement ? Icons.campaign_rounded : Icons.edit_note,
                  color: isAnnouncement ? Colors.orange : Colors.indigo,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isAnnouncement ? 'Edit Announcement' : 'Edit Homework',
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: titleCtrl,
                        decoration: InputDecoration(
                          labelText: isAnnouncement
                              ? 'Announcement Title'
                              : 'Homework Title',
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          if (!isAnnouncement) ...[
                            Expanded(
                              child: InputDecorator(
                                decoration: const InputDecoration(
                                  labelText: 'Unit',
                                  isDense: true,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: safeUnit,
                                    isExpanded: true,
                                    isDense: true,
                                    items: [
                                      const DropdownMenuItem(
                                        value: 'ALL',
                                        child: Text('All Units'),
                                      ),
                                      ...unitIds.map(
                                        (id) => DropdownMenuItem(
                                          value: id,
                                          child: Text('Unit $id'),
                                        ),
                                      ),
                                    ],
                                    onChanged: (v) {
                                      if (v != null) {
                                        setDlgState(() => selectedUnit = v);
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                          ],
                          Expanded(
                            child: TextField(
                              controller: yearCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Academic Year',
                                hintText: '2026-2027',
                                isDense: true,
                              ),
                              onChanged: (_) => setDlgState(() {}),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: kDefaultAcademicYears
                            .map(
                              (yr) => ChoiceChip(
                                label: Text(
                                  yr,
                                  style: const TextStyle(fontSize: 11.5),
                                ),
                                visualDensity: VisualDensity.compact,
                                selected:
                                    normalizeAcademicYearLabel(yearCtrl.text) ==
                                        yr,
                                onSelected: (_) =>
                                    setDlgState(() => yearCtrl.text = yr),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 10),
                      if (!isAnnouncement) ...[
                        TextField(
                          controller: dueCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Due Date / Time',
                            isDense: true,
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                      TextField(
                        controller: instCtrl,
                        maxLines: 3,
                        decoration: InputDecoration(
                          labelText: isAnnouncement
                              ? 'Announcement Message'
                              : 'Instructions',
                          isDense: true,
                        ),
                      ),
                      if (!isAnnouncement && profiles.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        SwitchListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: const Text(
                            'Assign to All Students',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12.5,
                            ),
                          ),
                          value: assignAll,
                          onChanged: (v) => setDlgState(() => assignAll = v),
                        ),
                        if (!assignAll)
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: profiles
                                .map(
                                  (p) => FilterChip(
                                    label: Text(
                                      p.displayName,
                                      style: const TextStyle(fontSize: 11.5),
                                    ),
                                    selected: selectedStudents
                                        .contains(p.displayName),
                                    onSelected: (v) => setDlgState(() {
                                      if (v) {
                                        selectedStudents.add(p.displayName);
                                      } else {
                                        selectedStudents.remove(p.displayName);
                                      }
                                    }),
                                  ),
                                )
                                .toList(),
                          ),
                      ],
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
                icon: const Icon(Icons.save_rounded),
                label: const Text('Save Changes'),
                onPressed: () async {
                  final rawYr = yearCtrl.text.trim();
                  final normYr = normalizeAcademicYearLabel(rawYr);
                  final newYear =
                      normYr.isEmpty ? kDefaultAcademicYear : normYr;
                  final json = Map<String, dynamic>.from(hw.toJson());
                  json['title'] = titleCtrl.text.trim().isEmpty
                      ? hw.title
                      : titleCtrl.text.trim();
                  json['unitId'] = isAnnouncement ? hw.unitId : selectedUnit;
                  json['dueDate'] = dueCtrl.text.trim();
                  json['instructions'] = instCtrl.text.trim();
                  json['academicYear'] = newYear;
                  json['assignedStudents'] =
                      assignAll ? <String>[] : selectedStudents.toList();
                  final updated = HomeworkAssignment.fromJson(json);

                  setState(() {
                    final idx = _homeworks.indexWhere((h) => h.id == hw.id);
                    if (idx >= 0) {
                      _homeworks[idx] = updated;
                    }
                  });
                  await widget.onUpdateHomework?.call(updated);
                  if (ctx.mounted) Navigator.pop(ctx);
                },
              ),
            ],
          );
        },
      ),
    );
  }

  // ==========================================================================
  // TAB 4: ANALYTICS & EVALUATION (HOMEWORK, GAMES, TESTS & EXERCISES)
  // ==========================================================================
  List<String> _collectEvaluationClasses(
    List<_StudentProfileSummary> profiles,
  ) {
    final map = <String, String>{};
    for (final cls in kDefaultSevenClasses) {
      map[cls.toLowerCase()] = cls;
    }
    for (final p in profiles) {
      final rawCls = _studentClassOf(p);
      final cls = extractBaseClassCode(rawCls);
      final effective = cls.isNotEmpty ? cls : rawCls.trim();
      if (effective.isNotEmpty) {
        map.putIfAbsent(effective.toLowerCase(), () => effective);
      }
    }
    for (final custom in _customClassGroups) {
      final base = extractBaseClassCode(custom);
      final effective = base.isNotEmpty ? base : custom.trim();
      if (effective.isNotEmpty) {
        map.putIfAbsent(effective.toLowerCase(), () => effective);
      }
    }
    final defaultLower =
        kDefaultSevenClasses.map((c) => c.toLowerCase()).toSet();
    final canonical = <String>[
      for (final c in kDefaultSevenClasses) map[c.toLowerCase()] ?? c,
    ];
    final extras = map.entries
        .where((e) => !defaultLower.contains(e.key))
        .map((e) => e.value)
        .toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return [...canonical, ...extras];
  }

  bool _studentBelongsToEvalClass(
    _StudentProfileSummary student,
    String targetClass,
  ) {
    final raw = _studentClassOf(student).trim();
    if (raw.isEmpty) return false;
    if (raw.toLowerCase() == targetClass.trim().toLowerCase()) return true;
    final baseStudent = extractBaseClassCode(raw).toLowerCase();
    final baseTarget = extractBaseClassCode(targetClass).toLowerCase();
    return baseStudent.isNotEmpty && baseStudent == baseTarget;
  }

  bool _isHomeworkApplicableToClass(
    HomeworkAssignment hw,
    String className,
    List<_StudentProfileSummary> classStudents,
  ) {
    if (hw.assignedClasses.isNotEmpty) {
      final targetBase = extractBaseClassCode(className).toLowerCase();
      final matchesClass = hw.assignedClasses.any((c) {
        final clean = c.trim().toLowerCase();
        if (clean == className.trim().toLowerCase()) return true;
        final base = extractBaseClassCode(c).toLowerCase();
        return base.isNotEmpty && base == targetBase;
      });
      if (!matchesClass) return false;
    }
    if (hw.assignedStudents.isNotEmpty && classStudents.isNotEmpty) {
      return classStudents
          .any((s) => isHomeworkAssignedToStudent(hw, s.displayName));
    }
    return true;
  }

  List<UnitTestModel> _filteredEvalUnitTests() {
    final tests = widget.unitTests;
    if (_evalTestFilter == 'ALL') return tests;
    if (_evalTestFilter == 'TEST_1') {
      return tests
          .where(
            (t) =>
                t.id.toLowerCase().endsWith('_1') ||
                t.title.toLowerCase().contains('test 1'),
          )
          .toList();
    }
    if (_evalTestFilter == 'TEST_2') {
      return tests
          .where(
            (t) =>
                t.id.toLowerCase().endsWith('_2') ||
                t.title.toLowerCase().contains('test 2'),
          )
          .toList();
    }
    final byId = tests.where((t) => t.id == _evalTestFilter).toList();
    return byId.isNotEmpty ? byId : tests;
  }

  _StudentEvalMetrics _computeStudentEvalMetrics({
    required _StudentProfileSummary student,
    required String classCode,
    required List<HomeworkAssignment> evaluatedHomeworks,
    required List<UnitTestModel> evaluatedTests,
    required List<VocabCategory> evaluatedExercises,
    required List<String> evaluatedGameIds,
    required bool includeGamesInAll,
    required List<StudentSubmissionRecord> yearSubmissions,
  }) {
    final studentSubs = yearSubmissions
        .where((s) => s.studentName.trim().toLowerCase() == student.normalizedKey)
        .toList();

    final applicableHws = evaluatedHomeworks.where((hw) {
      if (hw.assignedClasses.isNotEmpty) {
        final targetBase = extractBaseClassCode(classCode).toLowerCase();
        final matchesCls = hw.assignedClasses.any((c) {
          final clean = c.trim().toLowerCase();
          if (clean == classCode.trim().toLowerCase()) return true;
          final base = extractBaseClassCode(c).toLowerCase();
          return base.isNotEmpty && base == targetBase;
        });
        if (!matchesCls) return false;
      }
      return isHomeworkAssignedToStudent(hw, student.displayName);
    }).toList();

    final completedHws = <HomeworkAssignment>[];
    final missingHws = <HomeworkAssignment>[];
    final hwScores = <double>[];

    for (final hw in applicableHws) {
      final done = isHomeworkDoneByStudent(
        hw,
        student.displayName,
        studentSubs,
      );
      if (done) {
        completedHws.add(hw);
        final hwIdLower = hw.id.trim().toLowerCase();
        final targetIdLower = hw.targetId.trim().toLowerCase();
        final matchingSubs = studentSubs.where((s) {
          if (s.maxScore <= 0) return false;
          final sHw = s.homeworkId.trim().toLowerCase();
          final sItem = s.itemId.trim().toLowerCase();
          return (hwIdLower.isNotEmpty && sHw == hwIdLower) ||
              (targetIdLower.isNotEmpty && sItem == targetIdLower) ||
              (hwIdLower.isNotEmpty && sItem == hwIdLower);
        }).toList();
        if (matchingSubs.isNotEmpty) {
          double bestPct = 0;
          for (final s in matchingSubs) {
            final pct = (s.totalScore / s.maxScore) * 100.0;
            if (pct > bestPct) bestPct = pct;
          }
          hwScores.add(bestPct);
        }
      } else {
        missingHws.add(hw);
      }
    }

    final subItemIds =
        studentSubs.map((s) => s.itemId.trim().toLowerCase()).toSet();
    final subTitles =
        studentSubs.map((s) => s.itemTitle.trim().toLowerCase()).toSet();

    int testsDone = 0;
    final missingTestTitles = <String>[];
    for (final t in evaluatedTests) {
      final idKey = t.id.trim().toLowerCase();
      if (idKey.isNotEmpty && subItemIds.contains(idKey)) {
        testsDone++;
      } else {
        missingTestTitles.add(t.title);
      }
    }

    int exercisesDone = 0;
    final missingExerciseTitles = <String>[];
    for (final c in evaluatedExercises) {
      final idKey = c.id.trim().toLowerCase();
      final nameKey = c.name.trim().toLowerCase();
      if ((idKey.isNotEmpty && subItemIds.contains(idKey)) ||
          (nameKey.isNotEmpty && subTitles.contains(nameKey))) {
        exercisesDone++;
      } else {
        missingExerciseTitles.add(c.name);
      }
    }

    int gamesDone = 0;
    for (final rawId in evaluatedGameIds) {
      final idKey = rawId.trim().toLowerCase();
      if (idKey.isNotEmpty && subItemIds.contains(idKey)) {
        gamesDone++;
      }
    }

    final hwTotal = applicableHws.length;
    final hwDone = completedHws.length;
    final testTotal = evaluatedTests.length;
    final exTotal = evaluatedExercises.length;
    final gameTotal = evaluatedGameIds.length;

    final allTotal = hwTotal +
        testTotal +
        exTotal +
        (includeGamesInAll ? gameTotal : 0);
    final allDone = hwDone +
        testsDone +
        exercisesDone +
        (includeGamesInAll ? gamesDone : 0);

    final gradedSubs = studentSubs.where((s) => s.maxScore > 0).toList();
    double? avgScorePct;
    if (gradedSubs.isNotEmpty) {
      avgScorePct = gradedSubs.fold<double>(
            0,
            (acc, s) => acc + ((s.totalScore / s.maxScore) * 100.0),
          ) /
          gradedSubs.length;
    } else if (hwScores.isNotEmpty) {
      avgScorePct =
          hwScores.fold<double>(0, (a, b) => a + b) / hwScores.length;
    }

    double? hwAvgScorePct;
    if (hwScores.isNotEmpty) {
      hwAvgScorePct =
          hwScores.fold<double>(0, (a, b) => a + b) / hwScores.length;
    }

    return _StudentEvalMetrics(
      student: student,
      classCode: classCode,
      hwDone: hwDone,
      hwTotal: hwTotal,
      gamesDone: gamesDone,
      gamesTotal: gameTotal,
      testsDone: testsDone,
      testsTotal: testTotal,
      exercisesDone: exercisesDone,
      exercisesTotal: exTotal,
      allDone: allDone,
      allTotal: allTotal,
      avgScorePct: avgScorePct,
      hwAvgScorePct: hwAvgScorePct,
      completedHomeworks: completedHws,
      missingHomeworks: missingHws,
      missingTestTitles: missingTestTitles,
      missingExerciseTitles: missingExerciseTitles,
    );
  }

  Color _evalPctColor(int pct) {
    if (pct >= 80) return const Color(0xFF15803D);
    if (pct >= 50) return const Color(0xFFD97706);
    return const Color(0xFFB91C1C);
  }

  Widget _buildTab4Evaluation(List<_StudentProfileSummary> profiles) {
    final allProfiles = _buildStudentProfiles();
    final yearHomeworks = _homeworksForSelectedYear();
    final yearSubmissions = _submissionsForSelectedYear(allProfiles);
    final classes = _collectEvaluationClasses(profiles);

    final safeHwFilter = (_evalHomeworkFilter == 'ALL' ||
            yearHomeworks.any((h) => h.id == _evalHomeworkFilter))
        ? _evalHomeworkFilter
        : 'ALL';
    final evaluatedHomeworks = safeHwFilter == 'ALL'
        ? yearHomeworks
        : yearHomeworks.where((h) => h.id == safeHwFilter).toList();

    final safeClassFilter = (_evalClassFilter == _kClassFilterAll ||
            classes.any(
              (c) => c.toLowerCase() == _evalClassFilter.toLowerCase(),
            ))
        ? _evalClassFilter
        : _kClassFilterAll;

    final evaluatedTests = _filteredEvalUnitTests();
    final evaluatedExercises = widget.categories;
    final allSeedGameIds =
        BookContentSeed.allGames().map((g) => g.id).toList();
    final includeGamesInAll = widget.units.isNotEmpty ||
        widget.unitTests.isNotEmpty ||
        widget.categories.isNotEmpty ||
        yearSubmissions.any((s) => s.itemType.toLowerCase() == 'game');

    // Compute per-student metrics and group by class
    final studentMetricsByClass = <String, List<_StudentEvalMetrics>>{
      for (final c in classes) c: <_StudentEvalMetrics>[],
    };
    final allStudentMetrics = <_StudentEvalMetrics>[];

    for (final p in profiles) {
      String matchedClass = '';
      for (final c in classes) {
        if (_studentBelongsToEvalClass(p, c)) {
          matchedClass = c;
          break;
        }
      }
      final displayClass = matchedClass.isNotEmpty
          ? matchedClass
          : (_studentClassOf(p).isNotEmpty
              ? extractBaseClassCode(_studentClassOf(p))
              : 'Unassigned');
      final m = _computeStudentEvalMetrics(
        student: p,
        classCode: displayClass,
        evaluatedHomeworks: evaluatedHomeworks,
        evaluatedTests: evaluatedTests,
        evaluatedExercises: evaluatedExercises,
        evaluatedGameIds: allSeedGameIds,
        includeGamesInAll: includeGamesInAll,
        yearSubmissions: yearSubmissions,
      );
      allStudentMetrics.add(m);
      if (matchedClass.isNotEmpty) {
        studentMetricsByClass[matchedClass]!.add(m);
      }
    }

    // Build per-class evaluation summaries
    final classSummaries = <_ClassEvalSummary>[];
    for (final cls in classes) {
      final clsStudents = studentMetricsByClass[cls] ?? const [];
      final clsProfiles = clsStudents.map((e) => e.student).toList();
      final classHws = evaluatedHomeworks
          .where((hw) => _isHomeworkApplicableToClass(hw, cls, clsProfiles))
          .toList();

      int hwDonePairs = 0;
      int hwTotalPairs = 0;
      int gamesDonePairs = 0;
      int gamesTotalPairs = 0;
      int testsDonePairs = 0;
      int testsTotalPairs = 0;
      int exDonePairs = 0;
      int exTotalPairs = 0;
      int allDonePairs = 0;
      int allTotalPairs = 0;
      final scoreValues = <double>[];

      for (final sm in clsStudents) {
        hwDonePairs += sm.hwDone;
        hwTotalPairs += sm.hwTotal;
        gamesDonePairs += sm.gamesDone;
        gamesTotalPairs += sm.gamesTotal;
        testsDonePairs += sm.testsDone;
        testsTotalPairs += sm.testsTotal;
        exDonePairs += sm.exercisesDone;
        exTotalPairs += sm.exercisesTotal;
        allDonePairs += sm.allDone;
        allTotalPairs += sm.allTotal;
        final sc = _evalCategoryFilter == 'HOMEWORK'
            ? (sm.hwAvgScorePct ?? sm.avgScorePct)
            : sm.avgScorePct;
        if (sc != null) scoreValues.add(sc);
      }

      final hwBreakdowns = <_ClassHomeworkBreakdown>[];
      for (final hw in classHws) {
        final targetStudents = hw.assignedStudents.isEmpty
            ? clsStudents
            : clsStudents
                .where(
                  (sm) => isHomeworkAssignedToStudent(
                    hw,
                    sm.student.displayName,
                  ),
                )
                .toList();
        final doneStudents = <_StudentProfileSummary>[];
        final missingStudents = <_StudentProfileSummary>[];
        for (final sm in targetStudents) {
          if (sm.completedHomeworks.any((h) => h.id == hw.id)) {
            doneStudents.add(sm.student);
          } else {
            missingStudents.add(sm.student);
          }
        }
        hwBreakdowns.add(
          _ClassHomeworkBreakdown(
            homework: hw,
            totalAssigned: targetStudents.length,
            doneStudents: doneStudents,
            missingStudents: missingStudents,
          ),
        );
      }

      final avgScore = scoreValues.isEmpty
          ? null
          : scoreValues.fold<double>(0, (a, b) => a + b) / scoreValues.length;

      classSummaries.add(
        _ClassEvalSummary(
          className: cls,
          students: clsStudents,
          hwDone: hwDonePairs,
          hwTotal: hwTotalPairs,
          gamesDone: gamesDonePairs,
          gamesTotal: gamesTotalPairs,
          testsDone: testsDonePairs,
          testsTotal: testsTotalPairs,
          exercisesDone: exDonePairs,
          exercisesTotal: exTotalPairs,
          allDone: allDonePairs,
          allTotal: allTotalPairs,
          avgScorePct: avgScore,
          homeworkBreakdowns: hwBreakdowns,
        ),
      );
    }

    final visibleClassSummaries = safeClassFilter == _kClassFilterAll
        ? classSummaries
        : classSummaries
            .where(
              (c) =>
                  c.className.toLowerCase() == safeClassFilter.toLowerCase(),
            )
            .toList();

    final scopedStudentMetrics = safeClassFilter == _kClassFilterAll
        ? allStudentMetrics
        : allStudentMetrics
            .where(
              (m) => m.classCode.toLowerCase() == safeClassFilter.toLowerCase(),
            )
            .toList();

    // Aggregate active category totals for Banner & Pie Chart
    int totalActiveDone = 0;
    int totalActivePossible = 0;
    int totalHwDone = 0;
    int totalHwPossible = 0;
    final bannerScores = <double>[];

    for (final sm in scopedStudentMetrics) {
      final (d, t) = sm.countsForCategory(_evalCategoryFilter);
      totalActiveDone += d;
      totalActivePossible += t;
      totalHwDone += sm.hwDone;
      totalHwPossible += sm.hwTotal;
      final sc = _evalCategoryFilter == 'HOMEWORK'
          ? (sm.hwAvgScorePct ?? sm.avgScorePct)
          : sm.avgScorePct;
      if (sc != null) bannerScores.add(sc);
    }

    final activeCompletionPct = totalActivePossible > 0
        ? ((totalActiveDone / totalActivePossible) * 100).round()
        : 0;
    final overallHwCompletionPct = totalHwPossible > 0
        ? ((totalHwDone / totalHwPossible) * 100).round()
        : 0;
    final overallAvgScore = bannerScores.isEmpty
        ? null
        : bannerScores.fold<double>(0, (a, b) => a + b) / bannerScores.length;

    // Filter & sort per-student evaluation table
    final studentQuery = _evalStudentSearch.trim().toLowerCase();
    final filteredStudentRows = scopedStudentMetrics.where((m) {
      if (studentQuery.isEmpty) return true;
      return m.student.displayName.toLowerCase().contains(studentQuery) ||
          m.student.studentId.toLowerCase().contains(studentQuery) ||
          m.classCode.toLowerCase().contains(studentQuery);
    }).toList();

    filteredStudentRows.sort((a, b) {
      switch (_evalStudentSort) {
        case 'overall_asc':
          final cmp = a
              .pctForCategory(_evalCategoryFilter)
              .compareTo(b.pctForCategory(_evalCategoryFilter));
          if (cmp != 0) return cmp;
          return a.student.displayName.compareTo(b.student.displayName);
        case 'name':
          return a.student.displayName.compareTo(b.student.displayName);
        case 'score_desc':
          final sa = a.avgScorePct ?? -1;
          final sb = b.avgScorePct ?? -1;
          final cmp = sb.compareTo(sa);
          if (cmp != 0) return cmp;
          return a.student.displayName.compareTo(b.student.displayName);
        case 'overall_desc':
        default:
          final cmp = b
              .pctForCategory(_evalCategoryFilter)
              .compareTo(a.pctForCategory(_evalCategoryFilter));
          if (cmp != 0) return cmp;
          return a.student.displayName.compareTo(b.student.displayName);
      }
    });

    final categoryLabel = switch (_evalCategoryFilter) {
      'HOMEWORK' => 'Homework',
      'GAMES' => 'Games',
      'TESTS' => 'Tests',
      'EXERCISES' => 'Exercises',
      _ => 'All Activities',
    };

    final yearLabel = _selectedAcademicYear == kAcademicYearAll
        ? 'All Years'
        : _selectedAcademicYear;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 600;
        final isWideCharts = constraints.maxWidth >= 860;

        return SingleChildScrollView(
          key: const Key('tm_evaluation_list_view'),
          padding: EdgeInsets.all(isNarrow ? 10 : 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
            // 1. Header & Controls Card
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: EdgeInsets.all(isNarrow ? 12 : 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CircleAvatar(
                              radius: 18,
                              backgroundColor: Color(0xFFE0E7FF),
                              child: Icon(
                                Icons.assessment_rounded,
                                color: Color(0xFF3730A3),
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Flexible(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Class & Student Completion Analysis — Homework, Games, Tests & Exercises',
                                    style: TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF1E1B4B),
                                    ),
                                  ),
                                  Text(
                                    '4. Evaluation & Analytics • Academic Year: $yearLabel • '
                                    '${classes.length} Classes (${kDefaultSevenClasses.first}–${kDefaultSevenClasses.last}) • '
                                    '${scopedStudentMetrics.length} Students',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF475569),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        OutlinedButton.icon(
                          key: const Key('tm_eval_copy_summary_btn'),
                          icon: const Icon(Icons.copy_all_rounded, size: 17),
                          label: const Text('Copy Evaluation Summary'),
                          onPressed: () => _copyEvaluationSummaryToClipboard(
                            yearLabel: yearLabel,
                            categoryLabel: categoryLabel,
                            classSummaries: visibleClassSummaries,
                            overallCompletionPct: activeCompletionPct,
                            overallHwPct: overallHwCompletionPct,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Category Switcher + Chart View Switcher
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Text(
                          'Category:',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF334155),
                          ),
                        ),
                        for (final entry in const [
                          ('ALL', 'All', Icons.dashboard_rounded),
                          ('HOMEWORK', 'Homework', Icons.assignment_rounded),
                          ('GAMES', 'Games', Icons.sports_esports_rounded),
                          ('TESTS', 'Tests', Icons.quiz_rounded),
                          ('EXERCISES', 'Exercises', Icons.menu_book_rounded),
                        ])
                          ChoiceChip(
                            key: Key('tm_eval_cat_${entry.$1}'),
                            avatar: Icon(entry.$3, size: 15),
                            label: Text(
                              entry.$2,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            visualDensity: VisualDensity.compact,
                            selected: _evalCategoryFilter == entry.$1,
                            onSelected: (_) => setState(() {
                              _evalCategoryFilter = entry.$1;
                            }),
                          ),
                        const SizedBox(width: 8),
                        const Text(
                          'Chart View:',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF334155),
                          ),
                        ),
                        for (final mode in const [
                          ('BOTH', 'Both', Icons.grid_view_rounded),
                          ('PIE', 'Pie Chart', Icons.pie_chart_rounded),
                          ('BAR', 'Graph', Icons.bar_chart_rounded),
                        ])
                          ChoiceChip(
                            key: Key('tm_eval_chart_mode_${mode.$1}'),
                            avatar: Icon(mode.$3, size: 15),
                            label: Text(
                              mode.$2,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            visualDensity: VisualDensity.compact,
                            selected: _evalChartMode == mode.$1,
                            onSelected: (_) => setState(() {
                              _evalChartMode = mode.$1;
                            }),
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Class Filter Chips (All 7 Classes + 11A..11G)
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          const Text(
                            'Class Filter:',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF334155),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ChoiceChip(
                            key: const Key('tm_eval_class_ALL'),
                            label: Text(
                              'All 7 Classes (${profiles.length})',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            visualDensity: VisualDensity.compact,
                            selected: safeClassFilter == _kClassFilterAll,
                            onSelected: (_) => setState(() {
                              _evalClassFilter = _kClassFilterAll;
                            }),
                          ),
                          for (final cs in classSummaries) ...[
                            const SizedBox(width: 6),
                            ChoiceChip(
                              key: Key('tm_eval_class_${cs.className}'),
                              label: Text(
                                '${cs.className} (${cs.students.length}) • ${cs.pctForCategory(_evalCategoryFilter)}%',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              visualDensity: VisualDensity.compact,
                              selected: safeClassFilter.toLowerCase() ==
                                  cs.className.toLowerCase(),
                              onSelected: (_) => setState(() {
                                _evalClassFilter = cs.className;
                              }),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Homework & Test Specific Filter Dropdowns
                    Wrap(
                      spacing: 12,
                      runSpacing: 10,
                      children: [
                        SizedBox(
                          width: isNarrow ? double.infinity : 340,
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'Filter by Homework Assignment',
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                key: const Key('tm_eval_homework_dropdown'),
                                value: safeHwFilter,
                                isExpanded: true,
                                isDense: true,
                                items: [
                                  DropdownMenuItem(
                                    value: 'ALL',
                                    child: Text(
                                      'All Homeworks (${yearHomeworks.length})',
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  ...yearHomeworks.map(
                                    (hw) => DropdownMenuItem(
                                      value: hw.id,
                                      child: Text(
                                        '[Unit ${hw.unitId}] ${hw.title}',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ],
                                onChanged: (val) {
                                  if (val == null) return;
                                  setState(() => _evalHomeworkFilter = val);
                                },
                              ),
                            ),
                          ),
                        ),
                        if (widget.unitTests.isNotEmpty)
                          SizedBox(
                            width: isNarrow ? double.infinity : 280,
                            child: InputDecorator(
                              decoration: const InputDecoration(
                                labelText: 'Filter Unit Tests (Test 1 / Test 2)',
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  key: const Key('tm_eval_test_dropdown'),
                                  value: (_evalTestFilter == 'ALL' ||
                                          _evalTestFilter == 'TEST_1' ||
                                          _evalTestFilter == 'TEST_2' ||
                                          widget.unitTests.any(
                                            (t) => t.id == _evalTestFilter,
                                          ))
                                      ? _evalTestFilter
                                      : 'ALL',
                                  isExpanded: true,
                                  isDense: true,
                                  items: [
                                    DropdownMenuItem(
                                      value: 'ALL',
                                      child: Text(
                                        'All Unit Tests (${widget.unitTests.length})',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const DropdownMenuItem(
                                      value: 'TEST_1',
                                      child: Text('All Test 1'),
                                    ),
                                    const DropdownMenuItem(
                                      value: 'TEST_2',
                                      child: Text('All Test 2'),
                                    ),
                                    ...widget.unitTests.map(
                                      (t) => DropdownMenuItem(
                                        value: t.id,
                                        child: Text(
                                          '[Unit ${t.unitId}] ${t.title}',
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                  ],
                                  onChanged: (val) {
                                    if (val == null) return;
                                    setState(() => _evalTestFilter = val);
                                  },
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // 2. Overall School Summary KPI Banner
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _kpiCard(
                  title: 'Total Classes',
                  value: '${visibleClassSummaries.length}',
                  subtitle: safeClassFilter == _kClassFilterAll
                      ? 'Classes 11A–11G ($yearLabel)'
                      : 'Filtered to Class $safeClassFilter',
                  icon: Icons.groups_rounded,
                  color: const Color(0xFF4338CA),
                  width: isNarrow ? double.infinity : 235,
                ),
                _kpiCard(
                  title: 'Total Students',
                  value: '${scopedStudentMetrics.length}',
                  subtitle: 'Enrolled in $yearLabel',
                  icon: Icons.people_alt_rounded,
                  color: const Color(0xFF0284C7),
                  width: isNarrow ? double.infinity : 235,
                ),
                _kpiCard(
                  title: _evalCategoryFilter == 'HOMEWORK' ||
                          _evalCategoryFilter == 'ALL'
                      ? 'Homework Completion %'
                      : '$categoryLabel Completion %',
                  value: _evalCategoryFilter == 'HOMEWORK'
                      ? '$overallHwCompletionPct%'
                      : '$activeCompletionPct%',
                  subtitle: _evalCategoryFilter == 'HOMEWORK'
                      ? '$totalHwDone / $totalHwPossible homework tasks done'
                      : '$totalActiveDone / $totalActivePossible tasks done (HW: $overallHwCompletionPct%)',
                  icon: Icons.task_alt_rounded,
                  color: _evalPctColor(
                    _evalCategoryFilter == 'HOMEWORK'
                        ? overallHwCompletionPct
                        : activeCompletionPct,
                  ),
                  width: isNarrow ? double.infinity : 255,
                ),
                _kpiCard(
                  title: 'Average Score %',
                  value: overallAvgScore == null
                      ? '—'
                      : '${overallAvgScore.round()}%',
                  subtitle: bannerScores.isEmpty
                      ? 'No graded submissions yet'
                      : 'Across ${bannerScores.length} active student(s)',
                  icon: Icons.emoji_events_rounded,
                  color: const Color(0xFFD97706),
                  width: isNarrow ? double.infinity : 235,
                ),
              ],
            ),
            const SizedBox(height: 12),

            // 3. Visual Charts Section: Pie / Donut Chart AND Bar Graph
            if (_evalChartMode == 'BOTH')
              isWideCharts
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 5,
                          child: _buildEvaluationPieChartCard(
                            categoryLabel: categoryLabel,
                            classLabel: safeClassFilter == _kClassFilterAll
                                ? 'All 7 Classes'
                                : safeClassFilter,
                            yearLabel: yearLabel,
                            doneCount: totalActiveDone,
                            totalCount: totalActivePossible,
                            completionPct: activeCompletionPct,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 7,
                          child: _buildEvaluationBarGraphCard(
                            categoryLabel: categoryLabel,
                            yearLabel: yearLabel,
                            classSummaries: classSummaries,
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        _buildEvaluationPieChartCard(
                          categoryLabel: categoryLabel,
                          classLabel: safeClassFilter == _kClassFilterAll
                              ? 'All 7 Classes'
                              : safeClassFilter,
                          yearLabel: yearLabel,
                          doneCount: totalActiveDone,
                          totalCount: totalActivePossible,
                          completionPct: activeCompletionPct,
                        ),
                        const SizedBox(height: 12),
                        _buildEvaluationBarGraphCard(
                          categoryLabel: categoryLabel,
                          yearLabel: yearLabel,
                          classSummaries: classSummaries,
                        ),
                      ],
                    )
            else if (_evalChartMode == 'PIE')
              _buildEvaluationPieChartCard(
                categoryLabel: categoryLabel,
                classLabel: safeClassFilter == _kClassFilterAll
                    ? 'All 7 Classes'
                    : safeClassFilter,
                yearLabel: yearLabel,
                doneCount: totalActiveDone,
                totalCount: totalActivePossible,
                completionPct: activeCompletionPct,
              )
            else
              _buildEvaluationBarGraphCard(
                categoryLabel: categoryLabel,
                yearLabel: yearLabel,
                classSummaries: classSummaries,
              ),
            const SizedBox(height: 16),

            // 4. Class Comparison Cards (11A-11G)
            Row(
              children: [
                const Icon(
                  Icons.school_rounded,
                  color: Color(0xFF1E1B4B),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Class-by-Class Homework & Activity Evaluation (${visibleClassSummaries.length} Classes)',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1E1B4B),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (final cs in visibleClassSummaries)
              _buildClassEvaluationCard(
                cs: cs,
                allProfiles: profiles,
                isNarrow: isNarrow,
              ),
            const SizedBox(height: 16),

            // 5. Individual Student Evaluation Breakdown Table
            _buildIndividualStudentEvaluationCard(
              rows: filteredStudentRows,
              totalScopedStudents: scopedStudentMetrics.length,
              isNarrow: isNarrow,
            ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEvaluationPieChartCard({
    required String categoryLabel,
    required String classLabel,
    required String yearLabel,
    required int doneCount,
    required int totalCount,
    required int completionPct,
  }) {
    final missingCount = math.max(0, totalCount - doneCount);
    final missingPct = totalCount > 0 ? (100 - completionPct) : 0;
    final ratio = totalCount > 0 ? (doneCount / totalCount).clamp(0.0, 1.0) : 0.0;

    return Card(
      key: const Key('tm_eval_pie_chart_card'),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.pie_chart_rounded,
                  color: Color(0xFF4338CA),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Completion Pie Chart ($categoryLabel)',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1E1B4B),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '$classLabel • $yearLabel',
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF64748B),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 18,
              runSpacing: 14,
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: 150,
                  height: 150,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomPaint(
                        key: const Key('tm_eval_pie_chart'),
                        size: const Size(150, 150),
                        painter: _EvaluationDonutChartPainter(
                          completedRatio: ratio,
                          completedColor: _evalPctColor(completionPct),
                          pendingColor: const Color(0xFFE2E8F0),
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$completionPct%',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              color: _evalPctColor(completionPct),
                            ),
                          ),
                          const Text(
                            'Completed',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF475569),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildChartLegendRow(
                      color: _evalPctColor(completionPct),
                      label: 'Completed: $doneCount ($completionPct%)',
                    ),
                    const SizedBox(height: 8),
                    _buildChartLegendRow(
                      color: const Color(0xFF94A3B8),
                      label: 'Not Done: $missingCount ($missingPct%)',
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Total Assigned Pairs: $totalCount',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF334155),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartLegendRow({
    required Color color,
    required String label,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1E293B),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEvaluationBarGraphCard({
    required String categoryLabel,
    required String yearLabel,
    required List<_ClassEvalSummary> classSummaries,
  }) {
    final bars = classSummaries
        .map(
          (cs) => _ClassBarPoint(
            label: cs.className,
            percentage: cs.pctForCategory(_evalCategoryFilter),
            studentCount: cs.students.length,
            color: _evalPctColor(cs.pctForCategory(_evalCategoryFilter)),
          ),
        )
        .toList();

    return Card(
      key: const Key('tm_eval_bar_chart_card'),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.bar_chart_rounded,
                  color: Color(0xFF0D9488),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Class Comparison Bar Graph — 11A–11G ($categoryLabel)',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1E1B4B),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Side-by-side completion % across all classes ($yearLabel)',
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF64748B),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 165,
              width: double.infinity,
              child: CustomPaint(
                key: const Key('tm_eval_bar_chart'),
                painter: _ClassComparisonBarChartPainter(bars: bars),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final b in bars)
                  Container(
                    key: Key('tm_eval_bar_badge_${b.label}'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: b.color.withAlpha(22),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: b.color.withAlpha(75)),
                    ),
                    child: Text(
                      '${b.label}: ${b.percentage}% (${b.studentCount})',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: b.color,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClassEvaluationCard({
    required _ClassEvalSummary cs,
    required List<_StudentProfileSummary> allProfiles,
    required bool isNarrow,
  }) {
    final hwPct = cs.hwPct;
    final activePct = cs.pctForCategory(_evalCategoryFilter);
    final (activeDone, activeTotal) = cs.countsForCategory(_evalCategoryFilter);
    final activeMissing = math.max(0, activeTotal - activeDone);
    final badgeColor = _evalPctColor(activePct);

    return Card(
      key: Key('tm_eval_class_card_${cs.className}'),
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(isNarrow ? 12 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Class Header Row
            Wrap(
              spacing: 10,
              runSpacing: 8,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1B4B),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        cs.className,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        '${cs.className} • ${cs.students.length} students',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    Container(
                      key: Key('tm_eval_class_hw_pct_${cs.className}'),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _evalPctColor(hwPct).withAlpha(24),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _evalPctColor(hwPct).withAlpha(90),
                        ),
                      ),
                      child: Text(
                        'Homework: $hwPct%',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          color: _evalPctColor(hwPct),
                        ),
                      ),
                    ),
                    if (_evalCategoryFilter != 'HOMEWORK')
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: badgeColor.withAlpha(24),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: badgeColor.withAlpha(90)),
                        ),
                        child: Text(
                          'Active: $activePct%',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                            color: badgeColor,
                          ),
                        ),
                      ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        cs.avgScorePct == null
                            ? 'Avg Score: —'
                            : 'Avg Score: ${cs.avgScorePct!.round()}%',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF334155),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Progress Bar
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                minHeight: 9,
                value: activeTotal > 0
                    ? (activeDone / activeTotal).clamp(0.0, 1.0)
                    : 0.0,
                backgroundColor: const Color(0xFFE2E8F0),
                color: badgeColor,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 6,
              alignment: WrapAlignment.spaceBetween,
              children: [
                Text(
                  '${cs.hwDone} / ${cs.hwTotal} assignments completed • '
                  '${math.max(0, cs.hwTotal - cs.hwDone)} not done '
                  '(Active view: $activeDone / $activeTotal done, $activeMissing not done)',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF475569),
                  ),
                ),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    _typeBadge('HW ${cs.hwPct}%', Colors.indigo),
                    _typeBadge('Games ${cs.gamesPct}%', Colors.teal),
                    _typeBadge('Tests ${cs.testsPct}%', Colors.deepPurple),
                    _typeBadge('Exercises ${cs.exercisesPct}%', Colors.blue),
                    _typeBadge('Overall ${cs.allPct}%', badgeColor),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 10),
            // Per-Homework Breakdown inside class card
            const Text(
              'Per-Homework Breakdown:',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w900,
                color: Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 6),
            if (cs.homeworkBreakdowns.isEmpty)
              const Text(
                'No active homework assigned to this class in the selected academic year.',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              )
            else
              for (final b in cs.homeworkBreakdowns)
                _buildClassHomeworkBreakdownRow(
                  className: cs.className,
                  breakdown: b,
                  allProfiles: allProfiles,
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildClassHomeworkBreakdownRow({
    required String className,
    required _ClassHomeworkBreakdown breakdown,
    required List<_StudentProfileSummary> allProfiles,
  }) {
    final hw = breakdown.homework;
    final done = breakdown.doneStudents.length;
    final total = breakdown.totalAssigned;
    final missing = breakdown.missingStudents.length;
    final pct = total > 0 ? ((done / total) * 100).round() : 0;
    final expandKey = '$className::${hw.id}';
    final isExpanded = _expandedMissingHwKeys.contains(expandKey);
    final hwYear = resolveHomeworkAcademicYear(hw);

    return Container(
      key: Key('tm_eval_hw_row_${className}_${hw.id}'),
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: _unitBadgeColor(hw.unitId),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Unit ${hw.unitId}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      hw.title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    '$done / $total students done ($pct%) • $missing not done',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: _evalPctColor(pct),
                    ),
                  ),
                  TextButton.icon(
                    key: Key('tm_eval_missing_btn_${className}_${hw.id}'),
                    style: TextButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                    ),
                    icon: Icon(
                      isExpanded
                          ? Icons.expand_less_rounded
                          : Icons.person_off_outlined,
                      size: 16,
                    ),
                    label: Text(
                      'View Missing Students ($missing)',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        if (isExpanded) {
                          _expandedMissingHwKeys.remove(expandKey);
                        } else {
                          _expandedMissingHwKeys.add(expandKey);
                        }
                      });
                    },
                  ),
                  IconButton(
                    tooltip: 'Edit Homework',
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(
                      Icons.edit_outlined,
                      size: 17,
                      color: Colors.indigo,
                    ),
                    onPressed: () => _showEditHomeworkDialog(hw, allProfiles),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '[$hwYear] • Due: ${hw.dueDate.isEmpty ? "N/A" : hw.dueDate}',
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF64748B),
              fontWeight: FontWeight.w600,
            ),
          ),
          if (isExpanded) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFFECACA)),
              ),
              child: breakdown.missingStudents.isEmpty
                  ? const Text(
                      'All students in this class have completed this homework! 🎉',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF15803D),
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Missing in $className (${breakdown.missingStudents.length}):',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF991B1B),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: breakdown.missingStudents
                              .map(
                                (s) => ActionChip(
                                  visualDensity: VisualDensity.compact,
                                  backgroundColor: Colors.white,
                                  label: Text(
                                    s.studentId.isNotEmpty
                                        ? '${s.displayName} (${s.studentId})'
                                        : s.displayName,
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF7F1D1D),
                                    ),
                                  ),
                                  onPressed: () => _openStudentProfileDialog(s),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildIndividualStudentEvaluationCard({
    required List<_StudentEvalMetrics> rows,
    required int totalScopedStudents,
    required bool isNarrow,
  }) {
    final visibleRows = rows.take(150).toList();

    return Card(
      key: const Key('tm_eval_student_section'),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(isNarrow ? 12 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 10,
              runSpacing: 8,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.person_search_rounded,
                      color: Color(0xFF4338CA),
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Individual Student Evaluation (${rows.length} of $totalScopedStudents Students)',
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF1E1B4B),
                        ),
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final sortOpt in const [
                      ('overall_desc', 'Highest %'),
                      ('overall_asc', 'Needs Help (Lowest %)'),
                      ('score_desc', 'Avg Score %'),
                      ('name', 'Name A–Z'),
                    ])
                      ChoiceChip(
                        key: Key('tm_eval_student_sort_${sortOpt.$1}'),
                        label: Text(
                          sortOpt.$2,
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        visualDensity: VisualDensity.compact,
                        selected: _evalStudentSort == sortOpt.$1,
                        onSelected: (_) => setState(() {
                          _evalStudentSort = sortOpt.$1;
                        }),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              key: const Key('tm_eval_student_search'),
              decoration: InputDecoration(
                hintText: 'Search student by Khmer/English name, ID, or class...',
                prefixIcon: const Icon(Icons.search_rounded, size: 18),
                suffixIcon: _evalStudentSearch.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () =>
                            setState(() => _evalStudentSearch = ''),
                      )
                    : null,
                isDense: true,
              ),
              onChanged: (v) => setState(() => _evalStudentSearch = v),
            ),
            const SizedBox(height: 10),
            if (visibleRows.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: Text(
                    'No students match the current filter.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              )
            else
              for (final sm in visibleRows)
                InkWell(
                  key: Key('tm_eval_student_row_${sm.student.displayName}'),
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => _showStudentEvaluationDetailDialog(sm),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CircleAvatar(
                                  radius: 14,
                                  backgroundColor:
                                      _avatarColorFor(sm.student.displayName),
                                  child: Text(
                                    _initialsFor(sm.student.displayName),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    sm.student.displayName,
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                _typeBadge(
                                  sm.classCode,
                                  const Color(0xFF3730A3),
                                ),
                                if (sm.student.studentId.isNotEmpty) ...[
                                  const SizedBox(width: 4),
                                  _typeBadge(
                                    'ID: ${sm.student.studentId}',
                                    const Color(0xFF475569),
                                  ),
                                ],
                              ],
                            ),
                            Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: [
                                _typeBadge(
                                  'Homework: ${sm.hwPct}% (${sm.hwDone}/${sm.hwTotal})',
                                  _evalPctColor(sm.hwPct),
                                ),
                                _typeBadge(
                                  'Games: ${sm.gamesPct}% (${sm.gamesDone}/${sm.gamesTotal})',
                                  Colors.teal.shade700,
                                ),
                                _typeBadge(
                                  'Tests: ${sm.testsPct}% (${sm.testsDone}/${sm.testsTotal})',
                                  Colors.deepPurple,
                                ),
                                _typeBadge(
                                  'Exercises: ${sm.exercisesPct}% (${sm.exercisesDone}/${sm.exercisesTotal})',
                                  Colors.blue.shade700,
                                ),
                                _typeBadge(
                                  'Overall: ${sm.allPct}%',
                                  _evalPctColor(sm.allPct),
                                ),
                                _typeBadge(
                                  sm.avgScorePct == null
                                      ? 'Score: —'
                                      : 'Score: ${sm.avgScorePct!.round()}%',
                                  Colors.amber.shade900,
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            minHeight: 6,
                            value: (sm.pctForCategory(_evalCategoryFilter) /
                                    100.0)
                                .clamp(0.0, 1.0),
                            backgroundColor: const Color(0xFFE2E8F0),
                            color: _evalPctColor(
                              sm.pctForCategory(_evalCategoryFilter),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            if (rows.length > visibleRows.length)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  'Showing first ${visibleRows.length} of ${rows.length} students. Use search or class filter to narrow down.',
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: Color(0xFF64748B),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showStudentEvaluationDetailDialog(_StudentEvalMetrics sm) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: _avatarColorFor(sm.student.displayName),
              child: Text(
                _initialsFor(sm.student.displayName),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sm.student.displayName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    'Class ${sm.classCode} • Overall: ${sm.allPct}% • '
                    'Homework: ${sm.hwPct}% (${sm.hwDone}/${sm.hwTotal})',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF475569),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _typeBadge(
                      'Homework: ${sm.hwPct}% (${sm.hwDone}/${sm.hwTotal})',
                      _evalPctColor(sm.hwPct),
                    ),
                    _typeBadge(
                      'Games: ${sm.gamesPct}% (${sm.gamesDone}/${sm.gamesTotal})',
                      Colors.teal.shade700,
                    ),
                    _typeBadge(
                      'Tests: ${sm.testsPct}% (${sm.testsDone}/${sm.testsTotal})',
                      Colors.deepPurple,
                    ),
                    _typeBadge(
                      'Exercises: ${sm.exercisesPct}% (${sm.exercisesDone}/${sm.exercisesTotal})',
                      Colors.blue.shade700,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Missing Homeworks (${sm.missingHomeworks.length}):',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                    color: Color(0xFF991B1B),
                  ),
                ),
                const SizedBox(height: 4),
                if (sm.missingHomeworks.isEmpty)
                  const Text(
                    'All assigned homeworks completed! 🎉',
                    style: TextStyle(fontSize: 12.5, color: Color(0xFF15803D)),
                  )
                else
                  ...sm.missingHomeworks.map(
                    (hw) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        '• [Unit ${hw.unitId}] ${hw.title} (Due: ${hw.dueDate.isEmpty ? "N/A" : hw.dueDate})',
                        style: const TextStyle(fontSize: 12.5),
                      ),
                    ),
                  ),
                if (sm.completedHomeworks.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(
                    'Completed Homeworks (${sm.completedHomeworks.length}):',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 13,
                      color: Color(0xFF15803D),
                    ),
                  ),
                  const SizedBox(height: 4),
                  ...sm.completedHomeworks.map(
                    (hw) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        '✓ [Unit ${hw.unitId}] ${hw.title}',
                        style: const TextStyle(fontSize: 12.5),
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
            onPressed: () {
              Navigator.pop(ctx);
              _openStudentProfileDialog(sm.student);
            },
            child: const Text('Full Student Profile'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _copyEvaluationSummaryToClipboard({
    required String yearLabel,
    required String categoryLabel,
    required List<_ClassEvalSummary> classSummaries,
    required int overallCompletionPct,
    required int overallHwPct,
  }) async {
    final buf = StringBuffer()
      ..writeln(
        '=== Teacher Evaluation Summary ($categoryLabel • $yearLabel) ===',
      )
      ..writeln(
        'Overall Completion: $overallCompletionPct% (Homework: $overallHwPct%)',
      );
    for (final cs in classSummaries) {
      buf.writeln(
        '- ${cs.className} (${cs.students.length} students): '
        'HW ${cs.hwPct}% (${cs.hwDone}/${cs.hwTotal}) | '
        'Games ${cs.gamesPct}% | Tests ${cs.testsPct}% | '
        'Exercises ${cs.exercisesPct}% | Overall ${cs.allPct}%',
      );
    }
    await Clipboard.setData(ClipboardData(text: buf.toString()));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Color(0xFF1E1B4B),
        content: Text('Copied class evaluation summary to clipboard.'),
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SMALL UI HELPERS
  // --------------------------------------------------------------------------
  Widget _miniStatChip({
    required IconData icon,
    required Color color,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withAlpha(60)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                    fontSize: 10.5, fontWeight: FontWeight.w600, color: color),
              ),
              Text(
                value,
                style: TextStyle(
                    fontSize: 13.5, fontWeight: FontWeight.w900, color: color),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _kpiCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
    double width = 245,
  }) {
    return SizedBox(
      width: width,
      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: color.withAlpha(28),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    Text(
                      value,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                        color: color,
                      ),
                    ),
                    Text(
                      subtitle,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 11, color: Color(0xFF475569)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _typeBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withAlpha(24),
        borderRadius: BorderRadius.circular(8),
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
}

class _StudentEvalMetrics {
  final _StudentProfileSummary student;
  final String classCode;
  final int hwDone;
  final int hwTotal;
  final int gamesDone;
  final int gamesTotal;
  final int testsDone;
  final int testsTotal;
  final int exercisesDone;
  final int exercisesTotal;
  final int allDone;
  final int allTotal;
  final double? avgScorePct;
  final double? hwAvgScorePct;
  final List<HomeworkAssignment> completedHomeworks;
  final List<HomeworkAssignment> missingHomeworks;
  final List<String> missingTestTitles;
  final List<String> missingExerciseTitles;

  const _StudentEvalMetrics({
    required this.student,
    required this.classCode,
    required this.hwDone,
    required this.hwTotal,
    required this.gamesDone,
    required this.gamesTotal,
    required this.testsDone,
    required this.testsTotal,
    required this.exercisesDone,
    required this.exercisesTotal,
    required this.allDone,
    required this.allTotal,
    required this.avgScorePct,
    required this.hwAvgScorePct,
    required this.completedHomeworks,
    required this.missingHomeworks,
    required this.missingTestTitles,
    required this.missingExerciseTitles,
  });

  int get hwPct => hwTotal > 0 ? ((hwDone / hwTotal) * 100).round() : 0;
  int get gamesPct =>
      gamesTotal > 0 ? ((gamesDone / gamesTotal) * 100).round() : 0;
  int get testsPct =>
      testsTotal > 0 ? ((testsDone / testsTotal) * 100).round() : 0;
  int get exercisesPct =>
      exercisesTotal > 0 ? ((exercisesDone / exercisesTotal) * 100).round() : 0;
  int get allPct => allTotal > 0 ? ((allDone / allTotal) * 100).round() : 0;

  (int, int) countsForCategory(String category) {
    switch (category) {
      case 'HOMEWORK':
        return (hwDone, hwTotal);
      case 'GAMES':
        return (gamesDone, gamesTotal);
      case 'TESTS':
        return (testsDone, testsTotal);
      case 'EXERCISES':
        return (exercisesDone, exercisesTotal);
      default:
        return (allDone, allTotal);
    }
  }

  int pctForCategory(String category) {
    final (d, t) = countsForCategory(category);
    return t > 0 ? ((d / t) * 100).round() : 0;
  }
}

class _ClassHomeworkBreakdown {
  final HomeworkAssignment homework;
  final int totalAssigned;
  final List<_StudentProfileSummary> doneStudents;
  final List<_StudentProfileSummary> missingStudents;

  const _ClassHomeworkBreakdown({
    required this.homework,
    required this.totalAssigned,
    required this.doneStudents,
    required this.missingStudents,
  });
}

class _ClassEvalSummary {
  final String className;
  final List<_StudentEvalMetrics> students;
  final int hwDone;
  final int hwTotal;
  final int gamesDone;
  final int gamesTotal;
  final int testsDone;
  final int testsTotal;
  final int exercisesDone;
  final int exercisesTotal;
  final int allDone;
  final int allTotal;
  final double? avgScorePct;
  final List<_ClassHomeworkBreakdown> homeworkBreakdowns;

  const _ClassEvalSummary({
    required this.className,
    required this.students,
    required this.hwDone,
    required this.hwTotal,
    required this.gamesDone,
    required this.gamesTotal,
    required this.testsDone,
    required this.testsTotal,
    required this.exercisesDone,
    required this.exercisesTotal,
    required this.allDone,
    required this.allTotal,
    required this.avgScorePct,
    required this.homeworkBreakdowns,
  });

  int get hwPct => hwTotal > 0 ? ((hwDone / hwTotal) * 100).round() : 0;
  int get gamesPct =>
      gamesTotal > 0 ? ((gamesDone / gamesTotal) * 100).round() : 0;
  int get testsPct =>
      testsTotal > 0 ? ((testsDone / testsTotal) * 100).round() : 0;
  int get exercisesPct =>
      exercisesTotal > 0 ? ((exercisesDone / exercisesTotal) * 100).round() : 0;
  int get allPct => allTotal > 0 ? ((allDone / allTotal) * 100).round() : 0;

  (int, int) countsForCategory(String category) {
    switch (category) {
      case 'HOMEWORK':
        return (hwDone, hwTotal);
      case 'GAMES':
        return (gamesDone, gamesTotal);
      case 'TESTS':
        return (testsDone, testsTotal);
      case 'EXERCISES':
        return (exercisesDone, exercisesTotal);
      default:
        return (allDone, allTotal);
    }
  }

  int pctForCategory(String category) {
    final (d, t) = countsForCategory(category);
    return t > 0 ? ((d / t) * 100).round() : 0;
  }
}

class _ClassBarPoint {
  final String label;
  final int percentage;
  final int studentCount;
  final Color color;

  const _ClassBarPoint({
    required this.label,
    required this.percentage,
    required this.studentCount,
    required this.color,
  });
}

class _EvaluationDonutChartPainter extends CustomPainter {
  final double completedRatio;
  final Color completedColor;
  final Color pendingColor;

  const _EvaluationDonutChartPainter({
    required this.completedRatio,
    required this.completedColor,
    required this.pendingColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = size.shortestSide * 0.16;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final bgPaint = Paint()
      ..color = pendingColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;
    canvas.drawCircle(center, radius, bgPaint);

    final clamped = completedRatio.clamp(0.0, 1.0);
    if (clamped > 0) {
      final fgPaint = Paint()
        ..color = completedColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = clamped >= 0.999 ? StrokeCap.butt : StrokeCap.round;
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * clamped,
        false,
        fgPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _EvaluationDonutChartPainter oldDelegate) =>
      oldDelegate.completedRatio != completedRatio ||
      oldDelegate.completedColor != completedColor ||
      oldDelegate.pendingColor != pendingColor;
}

class _ClassComparisonBarChartPainter extends CustomPainter {
  final List<_ClassBarPoint> bars;

  const _ClassComparisonBarChartPainter({required this.bars});

  @override
  void paint(Canvas canvas, Size size) {
    if (bars.isEmpty || size.width <= 0 || size.height <= 0) return;

    const topPad = 20.0;
    const bottomPad = 24.0;
    const leftPad = 34.0;
    const rightPad = 8.0;
    final chartWidth = math.max(10.0, size.width - leftPad - rightPad);
    final chartHeight = math.max(20.0, size.height - topPad - bottomPad);

    final gridPaint = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..strokeWidth = 1.0;

    for (final tick in const [0, 50, 100]) {
      final y = topPad + chartHeight * (1.0 - (tick / 100.0));
      canvas.drawLine(
        Offset(leftPad, y),
        Offset(leftPad + chartWidth, y),
        gridPaint,
      );
      final tp = TextPainter(
        text: TextSpan(
          text: '$tick%',
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: Color(0xFF64748B),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(leftPad - tp.width - 4, y - tp.height / 2));
    }

    final slotWidth = chartWidth / bars.length;
    final barWidth = math.min(36.0, math.max(10.0, slotWidth * 0.56));

    for (int i = 0; i < bars.length; i++) {
      final b = bars[i];
      final ratio = (b.percentage / 100.0).clamp(0.0, 1.0);
      final barHeight = chartHeight * ratio;
      final cx = leftPad + (slotWidth * i) + (slotWidth / 2);
      final left = cx - (barWidth / 2);
      final bottom = topPad + chartHeight;
      final top = bottom - barHeight;

      // Track background
      final trackRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(left, topPad, barWidth, chartHeight),
        const Radius.circular(6),
      );
      canvas.drawRRect(
        trackRect,
        Paint()..color = const Color(0xFFF1F5F9),
      );

      // Value bar
      if (barHeight > 0) {
        final barRect = RRect.fromRectAndCorners(
          Rect.fromLTWH(left, top, barWidth, barHeight),
          topLeft: const Radius.circular(6),
          topRight: const Radius.circular(6),
        );
        canvas.drawRRect(barRect, Paint()..color = b.color);
      }

      // Percentage label above bar
      final pctTp = TextPainter(
        text: TextSpan(
          text: '${b.percentage}%',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            color: b.color,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final pctY = math.max(2.0, top - pctTp.height - 2);
      pctTp.paint(canvas, Offset(cx - (pctTp.width / 2), pctY));

      // Class label below bar
      final clsTp = TextPainter(
        text: TextSpan(
          text: b.label,
          style: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1E293B),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: slotWidth + 6);
      clsTp.paint(canvas, Offset(cx - (clsTp.width / 2), bottom + 5));
    }
  }

  @override
  bool shouldRepaint(covariant _ClassComparisonBarChartPainter oldDelegate) =>
      oldDelegate.bars != bars;
}
