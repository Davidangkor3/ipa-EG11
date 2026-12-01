import '../utils/io_compat.dart';
import 'package:flutter/material.dart';

import '../book_content_seed.dart';
import '../models/vocab_models.dart';
import '../services/xlsx_export_service.dart';

/// Represents an assignable item option in the Teacher Homework creator.
class AssignableHomeworkTarget {
  final String unitId; // e.g. '1A', '1B', '6', ...
  final String targetType; // 'test', 'game', 'exercise'
  final String targetId;
  final String label;

  const AssignableHomeworkTarget({
    required this.unitId,
    required this.targetType,
    required this.targetId,
    required this.label,
  });
}

// ============================================================================
// TEACHER .EXE HOMEWORK, COMPLETION TRACKER & .XLSX SCORE EXPORT CENTER
// ============================================================================
class TeacherHomeworkAndScoresDialog extends StatefulWidget {
  final List<UnitTestModel> unitTests;
  final List<VocabCategory> categories;
  final List<HomeworkAssignment> homeworks;
  final List<StudentSubmissionRecord> submissions;
  final List<LeaderboardEntry> leaderboard;
  final List<String> classRoster;
  final Future<void> Function(HomeworkAssignment newHw) onAssignHomework;
  final Future<void> Function(String homeworkId) onDeleteHomework;
  final Future<void> Function(List<String> updatedRoster) onUpdateRoster;
  final VoidCallback onMarkAllSubmissionsSeen;

  const TeacherHomeworkAndScoresDialog({
    super.key,
    required this.unitTests,
    required this.categories,
    required this.homeworks,
    required this.submissions,
    required this.leaderboard,
    required this.classRoster,
    required this.onAssignHomework,
    required this.onDeleteHomework,
    required this.onUpdateRoster,
    required this.onMarkAllSubmissionsSeen,
  });

  @override
  State<TeacherHomeworkAndScoresDialog> createState() =>
      _TeacherHomeworkAndScoresDialogState();
}

class _TeacherHomeworkAndScoresDialogState
    extends State<TeacherHomeworkAndScoresDialog>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late List<AssignableHomeworkTarget> _targets;
  AssignableHomeworkTarget? _selectedTarget;
  String _selectedUnitFilter = 'ALL';

  final TextEditingController _hwTitleCtrl = TextEditingController();
  final TextEditingController _hwInstructionsCtrl = TextEditingController(
    text: 'Please complete this task carefully and submit before the due date.',
  );
  final TextEditingController _hwDueDateCtrl = TextEditingController(
    text: 'Tomorrow 8:00 AM',
  );

  bool _isExportingXlsx = false;
  String _lastExportedXlsxPath = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _buildAssignableTargets();
  }

  void _buildAssignableTargets() {
    final list = <AssignableHomeworkTarget>[];
    // 1. All Unit Tests across all units
    for (final t in widget.unitTests) {
      list.add(
        AssignableHomeworkTarget(
          unitId: t.unitId,
          targetType: 'test',
          targetId: t.id,
          label: '[Unit ${t.unitId} Test] ${t.title}',
        ),
      );
    }
    // 2. All Unit Games & Read-Along tasks across all units
    for (final g in BookContentSeed.allGames()) {
      list.add(
        AssignableHomeworkTarget(
          unitId: g.unitId,
          targetType: 'game',
          targetId: g.id,
          label: '[Unit ${g.unitId} Game/Task] ${g.title}',
        ),
      );
    }
    // 3. All Book Exercises / Categories
    for (final c in widget.categories) {
      final uId = BookContentSeed.resolveUnitIdFromBookName(c.bookName);
      list.add(
        AssignableHomeworkTarget(
          unitId: uId,
          targetType: 'exercise',
          targetId: c.id,
          label: '[Unit $uId Book Exercise] ${c.name}',
        ),
      );
    }
    _targets = list;
    if (_targets.isNotEmpty) {
      _selectedTarget = _targets.first;
      _hwTitleCtrl.text = 'Homework: ${_targets.first.label}';
    }
  }

  Color _unitBadgeColor(String unitId) {
    final normalized = unitId.trim().toUpperCase();
    if (normalized == 'ALL') return Colors.amber.shade100;
    if (normalized.endsWith('B')) return Colors.teal.shade100;
    return Colors.indigo.shade100;
  }

  @override
  void dispose() {
    _tabController.dispose();
    _hwTitleCtrl.dispose();
    _hwInstructionsCtrl.dispose();
    _hwDueDateCtrl.dispose();
    super.dispose();
  }

  Future<void> _exportScoresToExcel() async {
    setState(() => _isExportingXlsx = true);
    try {
      final path = await XlsxExportService.exportScoresToXlsx(
        leaderboard: widget.leaderboard,
        submissions: widget.submissions,
        tests: widget.unitTests,
        homeworks: widget.homeworks,
        classRoster: widget.classRoster,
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
                    label: 'Open in Explorer',
                    textColor: Colors.amberAccent,
                    onPressed: () {
                      Process.run('explorer.exe', ['/select,', path]);
                    },
                  )
                : null,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isExportingXlsx = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Export error: $e')),
      );
    }
  }

  void _editClassRosterDialog() {
    final textCtrl = TextEditingController(
      text: widget.classRoster.join('\n'),
    );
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
          title: const Text('Edit Class Student Roster (One Student per Line)'),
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
                      'Enter all student names in your class so the app can track who HAS and who HAS NOT completed each Unit Test or Homework:',
                      style: TextStyle(fontSize: 13, color: Color(0xFF475569)),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: textCtrl,
                      maxLines: isShort ? 5 : 10,
                      decoration: const InputDecoration(
                        hintText: 'Sophea\nDara\nChanny\nKosal\n...',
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
              label: const Text('Save Class Roster'),
              onPressed: () async {
                final names = textCtrl.text
                    .split('\n')
                    .map((s) => s.trim())
                    .where((s) => s.isNotEmpty)
                    .toSet()
                    .toList();
                await widget.onUpdateRoster(names);
                if (mounted) setState(() {});
                if (ctx.mounted) Navigator.pop(ctx);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final unseenCount =
        widget.submissions.where((s) => !s.seenByTeacher).length;
    final screenSize = MediaQuery.sizeOf(context);
    final isNarrow = screenSize.width < 600;
    final isShort = screenSize.height < 480;
    final scrollableTabs = screenSize.width < 720 ||
        MediaQuery.textScalerOf(context).scale(14) > 16;

    final exportButton = FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: const Color(0xFF15803D),
        padding: EdgeInsets.symmetric(
          horizontal: isNarrow ? 12 : 16,
          vertical: isShort ? 8 : 12,
        ),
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
          : const Icon(Icons.table_view_rounded, size: 20),
      label: const Text(
        'Extract Scores (.xlsx)',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      onPressed: _isExportingXlsx ? null : _exportScoresToExcel,
    );

    return Dialog(
      insetPadding: EdgeInsets.all(isNarrow || isShort ? 10 : 18),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 920,
          maxHeight: screenSize.height * 0.92 < 720
              ? screenSize.height * 0.92
              : 720,
        ),
        child: Padding(
          padding: EdgeInsets.all(isNarrow || isShort ? 12 : 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Header + Export .XLSX Button
              Row(
                children: [
                  CircleAvatar(
                    radius: isNarrow || isShort ? 18 : 22,
                    backgroundColor: const Color(0xFFE0E7FF),
                    child: Icon(
                      Icons.assignment_turned_in_rounded,
                      color: Colors.indigo,
                      size: isNarrow || isShort ? 20 : 26,
                    ),
                  ),
                  SizedBox(width: isNarrow ? 8 : 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Teacher Homework, Tracker & Excel (.xlsx) Score Center',
                          maxLines: isShort ? 1 : 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: isNarrow ? 15.5 : 18,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFF0F172A),
                          ),
                        ),
                        if (!isShort)
                          const Text(
                            'Assign tests/games/exercises as homework • Track who has or hasn\'t done them • Export scores to .xlsx',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF475569),
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (!isNarrow) ...[
                    const SizedBox(width: 8),
                    exportButton,
                  ],
                  const SizedBox(width: 4),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              if (isNarrow) ...[
                const SizedBox(height: 8),
                SizedBox(width: double.infinity, child: exportButton),
              ],
              if (_lastExportedXlsxPath.isNotEmpty) ...[
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.green.shade300),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle,
                          color: Colors.green, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Saved Excel Workbook: $_lastExportedXlsxPath',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade900,
                          ),
                        ),
                      ),
                      if (Platform.isWindows)
                        TextButton.icon(
                          icon: const Icon(Icons.folder_open, size: 16),
                          label: const Text('Show in Folder'),
                          onPressed: () {
                            Process.run('explorer.exe',
                                ['/select,', _lastExportedXlsxPath]);
                          },
                        ),
                    ],
                  ),
                ),
              ],
              SizedBox(height: isShort ? 4 : 10),
              TabBar(
                controller: _tabController,
                isScrollable: scrollableTabs,
                tabAlignment:
                    scrollableTabs ? TabAlignment.start : TabAlignment.fill,
                labelColor: Colors.indigo,
                unselectedLabelColor: Colors.grey.shade700,
                tabs: [
                  Tab(
                    icon: isShort ? null : const Icon(Icons.send_rounded, size: 18),
                    text:
                        '1. Assign Homework (${widget.homeworks.length})',
                  ),
                  Tab(
                    icon: isShort
                        ? null
                        : const Icon(Icons.fact_check_rounded, size: 18),
                    text: '2. Who Has / Hasn\'t Done Tracker',
                  ),
                  Tab(
                    icon: isShort
                        ? null
                        : Badge(
                            isLabelVisible: unseenCount > 0,
                            label: Text('$unseenCount'),
                            child: const Icon(
                              Icons.notifications_active_rounded,
                              size: 18,
                            ),
                          ),
                    text:
                        '3. Live Student Submissions (${widget.submissions.length})',
                  ),
                ],
              ),
              SizedBox(height: isShort ? 6 : 10),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildAssignHomeworkTab(),
                    _buildWhoHasDoneTrackerTab(),
                    _buildLiveSubmissionsTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------------------------------
  // TAB 1: ASSIGN HOMEWORK & NOTIFY STUDENTS
  // --------------------------------------------------------------------------
  Widget _buildAssignHomeworkTab() {
    final formCard = Card(
      color: const Color(0xFFF8FAFC),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.indigo.shade100),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Create New Homework & Notify Students',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 12),
            Builder(
              builder: (context) {
                final unitIds = <String>[];
                final seenUnitIds = <String>{};
                for (final u in BookContentSeed.seedUnits()) {
                  if (seenUnitIds.add(u.unitId)) unitIds.add(u.unitId);
                }
                for (final t in _targets) {
                  if (t.unitId.trim().isNotEmpty && seenUnitIds.add(t.unitId)) {
                    unitIds.add(t.unitId);
                  }
                }
                final safeUnitFilter = (_selectedUnitFilter == 'ALL' ||
                        unitIds.contains(_selectedUnitFilter))
                    ? _selectedUnitFilter
                    : 'ALL';
                final visibleTargets = safeUnitFilter == 'ALL'
                    ? _targets
                    : _targets
                        .where((t) => t.unitId == safeUnitFilter)
                        .toList();
                final safeSelected = visibleTargets.contains(_selectedTarget)
                    ? _selectedTarget
                    : (visibleTargets.isNotEmpty ? visibleTargets.first : null);

                return Column(
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: safeUnitFilter,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Filter by Unit (All 60 Units: 1A–35)',
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      items: [
                        const DropdownMenuItem(
                          value: 'ALL',
                          child: Text('All Units (1A–35)'),
                        ),
                        ...unitIds.map(
                          (uId) => DropdownMenuItem(
                            value: uId,
                            child: Text('Unit $uId'),
                          ),
                        ),
                      ],
                      onChanged: (val) {
                        if (val == null) return;
                        setState(() {
                          _selectedUnitFilter = val;
                          final nextList = val == 'ALL'
                              ? _targets
                              : _targets.where((t) => t.unitId == val).toList();
                          if (nextList.isNotEmpty) {
                            _selectedTarget = nextList.first;
                            _hwTitleCtrl.text =
                                'Homework: ${nextList.first.label}';
                          }
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<AssignableHomeworkTarget>(
                      initialValue: safeSelected,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Select Test, Game, Read-Along, or Exercise',
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      items: visibleTargets.map((t) {
                        return DropdownMenuItem(
                          value: t,
                          child: Text(
                            t.label,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 13),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val == null) return;
                        setState(() {
                          _selectedTarget = val;
                          _hwTitleCtrl.text = 'Homework: ${val.label}';
                        });
                      },
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _hwTitleCtrl,
              decoration: const InputDecoration(
                labelText: 'Homework Title Shown to Students',
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _hwDueDateCtrl,
              decoration: const InputDecoration(
                labelText: 'Due Date / Time (e.g. Friday 5:00 PM)',
                prefixIcon: Icon(Icons.calendar_today, size: 18),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _hwInstructionsCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Teacher Instructions for Students',
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                ),
                icon: const Icon(Icons.notifications_active),
                label: const Text(
                  'Assign Homework & Notify Students Now 🔔',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                onPressed: () async {
                  final target = _selectedTarget;
                  if (target == null) return;
                  final hw = HomeworkAssignment(
                    id: 'hw_${DateTime.now().millisecondsSinceEpoch}',
                    unitId: target.unitId,
                    title: _hwTitleCtrl.text.trim().isEmpty
                        ? 'Homework: ${target.label}'
                        : _hwTitleCtrl.text.trim(),
                    targetType: target.targetType,
                    targetId: target.targetId,
                    instructions: _hwInstructionsCtrl.text.trim(),
                    dueDate: _hwDueDateCtrl.text.trim(),
                  );
                  await widget.onAssignHomework(hw);
                  if (!mounted) return;
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.indigo,
                      content: Text(
                        'Assigned "${hw.title}" and sent live notification to students!',
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );

    Widget buildHwTile(HomeworkAssignment hw) {
      final doneCount = widget.submissions
          .where((s) => s.homeworkId == hw.id || s.itemId == hw.targetId)
          .map((s) => s.studentName.trim().toLowerCase())
          .toSet()
          .length;
      return Card(
        margin: const EdgeInsets.only(bottom: 8),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: _unitBadgeColor(hw.unitId),
            child: Text(
              hw.unitId,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          title: Text(
            hw.title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          subtitle: Text(
            'Due: ${hw.dueDate} • Done by $doneCount student(s)',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12),
          ),
          trailing: IconButton(
            tooltip: 'Delete Homework',
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: () async {
              await widget.onDeleteHomework(hw.id);
              if (mounted) setState(() {});
            },
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 640) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                formCard,
                const SizedBox(height: 16),
                const Text(
                  'Active Assigned Homeworks',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 8),
                if (widget.homeworks.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(
                      child: Text(
                        'No homework assigned yet.\nUse the form above to assign a Test, Game, or Exercise.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  )
                else
                  ...widget.homeworks.map(buildHwTile),
              ],
            ),
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left side: Create & Send Homework
            Expanded(
              flex: 5,
              child: SingleChildScrollView(child: formCard),
            ),
            const SizedBox(width: 14),
            // Right side: Active Homeworks List
            Expanded(
              flex: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Active Assigned Homeworks',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: widget.homeworks.isEmpty
                        ? const Center(
                            child: Text(
                              'No homework assigned yet.\nUse the form on the left to assign a Test, Game, or Exercise.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey),
                            ),
                          )
                        : ListView.builder(
                            itemCount: widget.homeworks.length,
                            itemBuilder: (ctx, i) =>
                                buildHwTile(widget.homeworks[i]),
                          ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  // --------------------------------------------------------------------------
  // TAB 2: WHO HAS / HASN'T DONE THE TEST OR HOMEWORK TRACKER
  // --------------------------------------------------------------------------
  Widget _buildWhoHasDoneTrackerTab() {
    // Combine all Unit Tests + all Assigned Homeworks into a single tracker view
    final allStudents = <String>{
      ...widget.classRoster,
      ...widget.leaderboard.map((e) => e.studentName),
      ...widget.submissions.map((s) => s.studentName),
    }.where((s) => s.trim().isNotEmpty).toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: Wrap(
            spacing: 10,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'Tracking ${allStudents.length} Students in Class Roster across ${widget.unitTests.length} Unit Tests & ${widget.homeworks.length} Homeworks',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF334155),
                ),
              ),
              OutlinedButton.icon(
                icon: const Icon(Icons.people_alt_outlined, size: 18),
                label: const Text('Edit Class Student Roster'),
                onPressed: _editClassRosterDialog,
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: ListView(
            children: [
              // 1. Track all Unit Tests
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  'UNIT TESTS (GRAMMAR, VOCABULARY & WORD PRONUNCIATION)',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                    color: Colors.indigo,
                  ),
                ),
              ),
              ...widget.unitTests.map((test) {
                final matchingSubs = widget.submissions
                    .where((s) => s.itemId == test.id)
                    .toList();
                return _buildCompletionTrackerCard(
                  title: '[Unit ${test.unitId}] ${test.title}',
                  subtitle:
                      '${test.grammarQuestions.length} Grammar • ${test.vocabularyQuestions.length} Vocab • ${test.pronunciationWords.length} Pronunciation Words',
                  allStudents: allStudents,
                  matchingSubmissions: matchingSubs,
                );
              }),
              const SizedBox(height: 12),
              // 2. Track all Assigned Homeworks
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  'ASSIGNED HOMEWORKS',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                    color: Colors.teal,
                  ),
                ),
              ),
              if (widget.homeworks.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text('No homework assigned yet.'),
                )
              else
                ...widget.homeworks.map((hw) {
                  final matchingSubs = widget.submissions
                      .where((s) =>
                          s.homeworkId == hw.id || s.itemId == hw.targetId)
                      .toList();
                  return _buildCompletionTrackerCard(
                    title: '[Unit ${hw.unitId} Homework] ${hw.title}',
                    subtitle: 'Due: ${hw.dueDate}',
                    allStudents: allStudents,
                    matchingSubmissions: matchingSubs,
                  );
                }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCompletionTrackerCard({
    required String title,
    required String subtitle,
    required List<String> allStudents,
    required List<StudentSubmissionRecord> matchingSubmissions,
  }) {
    final doneMap = <String, StudentSubmissionRecord>{};
    for (final sub in matchingSubmissions) {
      final key = sub.studentName.trim().toLowerCase();
      final existing = doneMap[key];
      if (existing == null || sub.totalScore >= existing.totalScore) {
        doneMap[key] = sub;
      }
    }

    final doneStudents = <StudentSubmissionRecord>[];
    final notDoneStudents = <String>[];

    for (final student in allStudents) {
      final key = student.trim().toLowerCase();
      if (doneMap.containsKey(key)) {
        doneStudents.add(doneMap[key]!);
      } else {
        notDoneStudents.add(student);
      }
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      child: ExpansionTile(
        initiallyExpanded: true,
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        subtitle: Text(
          '$subtitle\n✅ Done: ${doneStudents.length} student(s)   •   ❌ Not Done Yet: ${notDoneStudents.length} student(s)',
          style: const TextStyle(fontSize: 12),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final doneBox = Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '✅ HAVE DONE (${doneStudents.length})',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                        color: Colors.green.shade900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (doneStudents.isEmpty)
                      const Text(
                        'No student has submitted yet.',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      )
                    else
                      ...doneStudents.map((sub) {
                        final pct = sub.maxScore > 0
                            ? ((sub.totalScore / sub.maxScore) * 100).round()
                            : 0;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            children: [
                              const Icon(Icons.check_circle,
                                  size: 16, color: Colors.green),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  '${sub.studentName} — ${sub.totalScore}/${sub.maxScore} ($pct%)',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                  ],
                ),
              );

              final notDoneBox = Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '❌ HAVEN\'T DONE YET (${notDoneStudents.length})',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                        color: Colors.red.shade900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (notDoneStudents.isEmpty)
                      const Text(
                        'Everyone in class has completed this!',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.green),
                      )
                    else
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: notDoneStudents.map((name) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.red.shade300),
                            ),
                            child: Text(
                              name,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.red.shade900,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                  ],
                ),
              );

              if (constraints.maxWidth < 520) {
                return Column(
                  children: [
                    doneBox,
                    const SizedBox(height: 10),
                    notDoneBox,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: doneBox),
                  const SizedBox(width: 12),
                  Expanded(child: notDoneBox),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  // TAB 3: LIVE STUDENT SUBMISSION NOTIFICATIONS
  // --------------------------------------------------------------------------
  Widget _buildLiveSubmissionsTab() {
    final sorted = List<StudentSubmissionRecord>.from(widget.submissions)
      ..sort((a, b) => b.submittedAt.compareTo(a.submittedAt));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              const Text(
                'Real-Time Student Homework & Test Submissions',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF334155),
                ),
              ),
              TextButton.icon(
                icon: const Icon(Icons.done_all, size: 18),
                label: const Text('Mark All as Seen'),
                onPressed: () {
                  widget.onMarkAllSubmissionsSeen();
                  setState(() {});
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Expanded(
          child: sorted.isEmpty
              ? const Center(
                  child: Text(
                    'No student submissions received yet.\nWhen a student finishes a Unit Test or Homework, you will be notified immediately!',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  itemCount: sorted.length,
                  itemBuilder: (ctx, i) {
                    final s = sorted[i];
                    final pct = s.maxScore > 0
                        ? ((s.totalScore / s.maxScore) * 100).round()
                        : 0;
                    final timeStr =
                        s.submittedAt.toLocal().toString().substring(0, 16);
                    return Card(
                      color: s.seenByTeacher
                          ? Colors.white
                          : const Color(0xFFFEF9C3),
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.indigo,
                          child: Text(
                            '$pct%',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        title: Row(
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
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            Expanded(
                              child: Text(
                                '${s.studentName} submitted ${s.itemTitle}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        subtitle: Text(
                          'Score: ${s.totalScore}/${s.maxScore} ($pct%) '
                          '${s.grammarTotal > 0 ? "• Grammar: ${s.grammarScore}/${s.grammarTotal} • Vocab: ${s.vocabScore}/${s.vocabTotal} • Pronunciation: ${s.pronunciationScore}/${s.pronunciationTotal} " : ""}'
                          '• Submitted: $timeStr',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

// ============================================================================
// STUDENT HOMEWORK CENTER DIALOG
// Shows assigned homeworks and lets the student launch them with 1 tap!
// ============================================================================
class StudentHomeworkCenterDialog extends StatelessWidget {
  final String studentName;
  final List<HomeworkAssignment> homeworks;
  final List<StudentSubmissionRecord> submissions;
  final void Function(HomeworkAssignment hw) onStartHomework;

  const StudentHomeworkCenterDialog({
    super.key,
    required this.studentName,
    required this.homeworks,
    required this.submissions,
    required this.onStartHomework,
  });

  @override
  Widget build(BuildContext context) {
    final assignedHomeworks =
        homeworks.where((h) => h.targetType != 'announcement').toList();
    final screenSize = MediaQuery.sizeOf(context);
    final isNarrow = screenSize.width < 420;
    final isShort = screenSize.height < 480;

    return Dialog(
      insetPadding: EdgeInsets.all(isNarrow || isShort ? 10 : 18),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 680,
          maxHeight: screenSize.height * 0.90 < 620
              ? screenSize.height * 0.90
              : 620,
        ),
        child: Padding(
          padding: EdgeInsets.all(isNarrow || isShort ? 14 : 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: isNarrow || isShort ? 18 : 22,
                    backgroundColor: const Color(0xFFFEF3C7),
                    child: Icon(
                      Icons.notifications_active_rounded,
                      color: const Color(0xFFD97706),
                      size: isNarrow || isShort ? 20 : 26,
                    ),
                  ),
                  SizedBox(width: isNarrow ? 8 : 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'My Assigned Homeworks • $studentName',
                          style: TextStyle(
                            fontSize: isNarrow ? 15.5 : 18,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFF0F172A),
                          ),
                        ),
                        if (!isShort)
                          const Text(
                            'Tap "Start Homework Now" to complete your assignment and notify your teacher!',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF475569),
                            ),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              Divider(height: isShort ? 14 : 24),
              Expanded(
                child: assignedHomeworks.isEmpty
                    ? const Center(
                        child: Text(
                          '🎉 You have no pending homework assignments right now!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey,
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: assignedHomeworks.length,
                        itemBuilder: (ctx, i) {
                          final hw = assignedHomeworks[i];
                          final mySub = submissions
                              .where((s) =>
                                  s.studentName.trim().toLowerCase() ==
                                      studentName.trim().toLowerCase() &&
                                  (s.homeworkId == hw.id ||
                                      (hw.targetId.isNotEmpty &&
                                          s.itemId == hw.targetId) ||
                                      (hw.targetType == 'task' &&
                                          s.itemId == hw.id)))
                              .toList();
                          final isDone = mySub.isNotEmpty;
                          final bestSub = isDone
                              ? mySub.reduce((a, b) =>
                                  b.totalScore >= a.totalScore ? b : a)
                              : null;

                          final statusIcon = Icon(
                            isDone
                                ? Icons.check_circle_rounded
                                : Icons.pending_actions_rounded,
                            size: isNarrow ? 26 : 32,
                            color: isDone
                                ? Colors.green.shade700
                                : Colors.amber.shade800,
                          );
                          final detailsCol = Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '[Unit ${hw.unitId}] ${hw.title}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Due: ${hw.dueDate}\n${hw.instructions}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF334155),
                                ),
                              ),
                              if (bestSub != null) ...[
                                const SizedBox(height: 4),
                                Text(
                                  '✅ Completed (Score: ${bestSub.totalScore}/${bestSub.maxScore})',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green.shade800,
                                  ),
                                ),
                              ],
                            ],
                          );
                          final actionButton = FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor:
                                  isDone ? Colors.teal : Colors.indigo,
                            ),
                            icon: const Icon(Icons.play_arrow_rounded),
                            label: Text(
                              isDone ? 'Practice Again' : 'Start Now',
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                              onStartHomework(hw);
                            },
                          );

                          return Card(
                            color: isDone
                                ? Colors.green.shade50
                                : const Color(0xFFFFFBEB),
                            margin: const EdgeInsets.only(bottom: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                              side: BorderSide(
                                color: isDone
                                    ? Colors.green.shade300
                                    : Colors.amber.shade400,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  if (constraints.maxWidth < 430) {
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            statusIcon,
                                            const SizedBox(width: 10),
                                            Expanded(child: detailsCol),
                                          ],
                                        ),
                                        const SizedBox(height: 10),
                                        actionButton,
                                      ],
                                    );
                                  }
                                  return Row(
                                    children: [
                                      statusIcon,
                                      const SizedBox(width: 12),
                                      Expanded(child: detailsCol),
                                      const SizedBox(width: 10),
                                      actionButton,
                                    ],
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
