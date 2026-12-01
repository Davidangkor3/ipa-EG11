import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/vocab_models.dart';

class _MistakeItem {
  final String id;
  final int minUnit;
  final String prompt;
  final String answer;
  final String tip;
  bool reviewed;

  _MistakeItem({
    required this.id,
    required this.minUnit,
    required this.prompt,
    required this.answer,
    required this.tip,
    this.reviewed = false,
  });
}

class _GrammarCheatSheet {
  final int minUnit;
  final int maxUnit;
  final String unitRange;
  final String title;
  final String formula;
  final String khmerTip;
  final List<String> examples;
  final String commonMistake;

  const _GrammarCheatSheet({
    required this.minUnit,
    required this.maxUnit,
    required this.unitRange,
    required this.title,
    required this.formula,
    required this.khmerTip,
    required this.examples,
    required this.commonMistake,
  });

  bool matchesAnyUnit(Set<int> units) {
    for (final u in units) {
      if (u >= minUnit && u <= maxUnit) return true;
    }
    return false;
  }
}

class _PeerQuestionCard {
  final String id;
  final String askedBy;
  final String unitTag;
  final String question;
  final List<String> peerHints;
  bool helpedByMe;

  _PeerQuestionCard({
    required this.id,
    required this.askedBy,
    required this.unitTag,
    required this.question,
    required this.peerHints,
    this.helpedByMe = false,
  });
}

const List<_GrammarCheatSheet> _kGrade11CheatSheets = [
  _GrammarCheatSheet(
    minUnit: 1,
    maxUnit: 3,
    unitRange: 'Unit 1–3',
    title: 'Present Simple vs. Present Continuous',
    formula: 'Routine: S + V1(s/es)  |  Happening Now: S + am/is/are + V-ing',
    khmerTip:
        'ប្រើ Present Simple សម្រាប់ទម្លាប់ប្រចាំថ្ងៃ និង Present Continuous សម្រាប់សកម្មភាពកំពុងកើតឡើងឥឡូវនេះ។',
    examples: [
      'She studies English every evening. (routine)',
      'She is studying Unit 2 right now. (in progress)',
    ],
    commonMistake: 'Avoid: "She studying now." → Always include "is".',
  ),
  _GrammarCheatSheet(
    minUnit: 4,
    maxUnit: 6,
    unitRange: 'Unit 4–6',
    title: 'Modal Verbs of Rules & Advice',
    formula: 'S + can / must / mustn\'t / have to / should + V1 (base verb)',
    khmerTip:
        'ប្រើ must/have to សម្រាប់កាតព្វកិច្ច, mustn\'t សម្រាប់ការហាមឃាត់, និង should សម្រាប់ដំបូន្មាន។',
    examples: [
      'Students must wear a neat uniform at school.',
      'You mustn\'t use your phone during an exam.',
      'You don\'t have to buy extra books—everything is in the app.',
    ],
    commonMistake:
        'Avoid: "must to go" → Never put "to" after must/can/should.',
  ),
  _GrammarCheatSheet(
    minUnit: 7,
    maxUnit: 11,
    unitRange: 'Unit 7–11',
    title: 'Present Perfect (since / for)',
    formula: 'S + have / has + V3 (past participle)',
    khmerTip:
        'ប្រើ since ជាមួយចំណុចចាប់ផ្តើម (since 2022) និង for ជាមួយរយៈពេល (for 3 years)។',
    examples: [
      'I have lived in Pursat since 2015.',
      'They have practiced English together for two years.',
    ],
    commonMistake: 'Avoid: "I live here since 2015." → Use "have lived".',
  ),
  _GrammarCheatSheet(
    minUnit: 12,
    maxUnit: 16,
    unitRange: 'Unit 12–16',
    title: 'First & Second Conditionals',
    formula:
        'Type 1 (Real): If + V1, will + V1  |  Type 2 (Unreal): If + V2, would + V1',
    khmerTip:
        'Type 1 សម្រាប់លទ្ធភាពពិតក្នុងអនាគត និង Type 2 សម្រាប់ការស្រមៃមិនពិតក្នុងបច្ចុប្បន្ន។',
    examples: [
      'If you review your notes daily, you will score higher.',
      'If I had more time, I would read five English novels.',
    ],
    commonMistake:
        'Avoid: "If I will study..." → Never put "will" inside the If-clause.',
  ),
  _GrammarCheatSheet(
    minUnit: 17,
    maxUnit: 23,
    unitRange: 'Unit 17–23',
    title: 'Passive Voice (Present & Past)',
    formula: 'Present: am/is/are + V3  |  Past: was/were + V3',
    khmerTip:
        'ប្រើ Passive Voice នៅពេលសកម្មភាព ឬលទ្ធផលសំខាន់ជាងអ្នកធ្វើ។',
    examples: [
      'Angkor Wat was built in the 12th century.',
      'Homework scores are synced automatically every day.',
    ],
    commonMistake:
        'Avoid: "The temple built in 1150." → Include "was built".',
  ),
  _GrammarCheatSheet(
    minUnit: 24,
    maxUnit: 29,
    unitRange: 'Unit 24–29',
    title: 'Relative Clauses (who / which / where / that)',
    formula: 'Person → who/that  |  Thing → which/that  |  Place → where',
    khmerTip:
        'ភ្ជាប់ប្រយោគពីរឱ្យរលូនដោយប្រើ who (មនុស្ស), which (វត្ថុ), where (ទីកន្លែង)។',
    examples: [
      'The student who practices daily improves fastest.',
      'This is the classroom where we learn English Grade 11.',
    ],
    commonMistake:
        'Avoid: "The book who I read..." → Use "which" or "that" for things.',
  ),
  _GrammarCheatSheet(
    minUnit: 30,
    maxUnit: 35,
    unitRange: 'Unit 30–35',
    title: 'Formal Essay Transitions (BacII Ready)',
    formula:
        'Contrast: However / Although  |  Addition: Furthermore / Moreover  |  Result: Therefore',
    khmerTip:
        'ប្រើពាក្យភ្ជាប់ផ្លូវការទាំងនេះដើម្បីទទួលបានពិន្ទុខ្ពស់ក្នុងការសរសេរតែងសេចក្តី។',
    examples: [
      'English takes daily practice; however, the rewards last a lifetime.',
      'Furthermore, reading every day builds strong writing skills.',
    ],
    commonMistake:
        'Avoid starting formal sentences with "And" or "But" repeatedly.',
  ),
];

/// Daily Activity Hub combining:
/// 1) Study Circle (Class vs. Class Weekly Challenge, Shared Goal & Ask My Group Q&A)
/// 2) 1-Page Unit Grammar Cheat-Sheets (filtered to the student's unlocked/learned lessons)
/// 3) Daily 10-Min Study Ring + Smart Mistake Notebook
class StudyLearningHubScreen extends StatefulWidget {
  final String studentName;
  final String studentClass;
  final List<VocabCategory> categories;
  final List<LeaderboardEntry> leaderboard;
  final Set<int> unlockedUnitNumbers;
  final Set<int> learnedUnitNumbers;
  final bool isTeacherMode;
  final void Function(String text)? onSpeakText;
  final void Function(int pointsEarned, String reason)? onEarnStudyXp;
  final VoidCallback? onOpenSkyCatcher;

  const StudyLearningHubScreen({
    super.key,
    required this.studentName,
    required this.studentClass,
    this.categories = const [],
    this.leaderboard = const [],
    this.unlockedUnitNumbers = const {1, 2, 3},
    this.learnedUnitNumbers = const {},
    this.isTeacherMode = false,
    this.onSpeakText,
    this.onEarnStudyXp,
    this.onOpenSkyCatcher,
  });

  @override
  State<StudyLearningHubScreen> createState() => _StudyLearningHubScreenState();
}

class _StudyLearningHubScreenState extends State<StudyLearningHubScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  // Daily 10-Minute Study Ring state
  int _studiedSeconds = 180; // Starts with 3 min warm-up progress
  Timer? _studyTimer;

  // Mistake Notebook state
  late List<_MistakeItem> _mistakes;

  // Grammar Cheat-Sheets bookmarks, search & filter
  final Set<String> _bookmarkedSheets = {};
  String _cheatSearch = '';
  bool _onlyCompletedSheets = false;

  // Peer Study Circle state
  String _circleName = 'Team 11A Scholars';
  late List<_PeerQuestionCard> _peerQuestions;
  int _sessionBonusPointsEarned = 0;

  Set<int> get _accessibleUnits => {
        ...widget.unlockedUnitNumbers,
        ...widget.learnedUnitNumbers,
      };

  int get _highestAccessibleUnit {
    if (widget.isTeacherMode) return 35;
    if (_accessibleUnits.isEmpty) return 3;
    return _accessibleUnits.reduce(max);
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    final cls =
        widget.studentClass.trim().isEmpty ? '11A' : widget.studentClass.trim();
    _circleName = 'Team $cls Scholars';

    final allMistakes = [
      _MistakeItem(
        id: 'm0',
        minUnit: 1,
        prompt: 'Fix: "She studying English right now."',
        answer: 'She is studying English right now.',
        tip: 'Present Continuous always needs am / is / are + V-ing.',
      ),
      _MistakeItem(
        id: 'm4',
        minUnit: 4,
        prompt: 'Fix: "Students must to wear a uniform."',
        answer: 'Students must wear a uniform.',
        tip: 'Never put "to" after modal verbs (must, can, should).',
      ),
      _MistakeItem(
        id: 'm1',
        minUnit: 7,
        prompt: 'Fix: "She study English since Grade 7."',
        answer: 'She has studied English since Grade 7.',
        tip: 'Use Present Perfect (has/have + V3) with "since".',
      ),
      _MistakeItem(
        id: 'm2',
        minUnit: 12,
        prompt: 'Fix: "If I will study hard, I will pass."',
        answer: 'If I study hard, I will pass.',
        tip: 'Never use "will" inside the If-clause of a First Conditional.',
      ),
      _MistakeItem(
        id: 'm3',
        minUnit: 17,
        prompt: 'Fix: "Angkor Wat built in the 12th century."',
        answer: 'Angkor Wat was built in the 12th century.',
        tip: 'Past Simple Passive requires was/were + V3.',
      ),
    ];
    final maxUnit = _highestAccessibleUnit;
    _mistakes = allMistakes.where((m) => m.minUnit <= maxUnit).toList();
    if (_mistakes.isEmpty) {
      _mistakes = [allMistakes.first];
    }

    _peerQuestions = [
      _PeerQuestionCard(
        id: 'pq1',
        askedBy: 'Sokha ($cls)',
        unitTag: 'Unit 1',
        question:
            'When should I use Present Simple vs. Present Continuous in Unit 1?',
        peerHints: [
          'Use Present Simple for daily habits (every day) and Present Continuous for things happening right now (am/is/are + V-ing)!',
        ],
      ),
      _PeerQuestionCard(
        id: 'pq2',
        askedBy: 'Dara ($cls)',
        unitTag: 'Unit 2',
        question: 'How do I remember irregular past tense verbs faster?',
        peerHints: [
          'Group similar verbs together (sing–sang–sung, drink–drank–drunk) and review 5 verbs every night!',
        ],
      ),
    ];

    _studyTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      setState(() {
        _studiedSeconds = min(600, _studiedSeconds + 5);
      });
    });
  }

  @override
  void dispose() {
    _studyTimer?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  // ===========================================================================
  // TAB 1: STUDY CIRCLE (CLASS VS. CLASS WEEKLY CHALLENGE & GROUP Q&A)
  // ===========================================================================
  Widget _buildPeerStudyCircleTab() {
    final myClass = widget.studentClass.trim().isEmpty
        ? '11A'
        : widget.studentClass.trim().toUpperCase();

    // Compute Class vs. Class weekly challenge totals from live synced leaderboard
    final classTotals = <String, int>{};
    final classMembers = <String, int>{};
    for (final e in widget.leaderboard) {
      final cls = e.studentClass.trim().isEmpty
          ? '11A'
          : e.studentClass.trim().toUpperCase();
      classTotals[cls] = (classTotals[cls] ?? 0) + e.totalPoints;
      classMembers[cls] = (classMembers[cls] ?? 0) + 1;
    }
    if (_sessionBonusPointsEarned > 0 && classTotals.containsKey(myClass)) {
      classTotals[myClass] =
          (classTotals[myClass] ?? 0) + _sessionBonusPointsEarned;
    }

    final rankedClasses = classTotals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final myClassPts = classTotals[myClass] ?? 0;
    final myClassStudents = classMembers[myClass] ?? 0;
    final topClassPts = rankedClasses.isNotEmpty ? rankedClasses.first.value : 0;
    final goalTargetPts = max(100, max(topClassPts, myClassStudents * 50));
    final goalProgress =
        goalTargetPts > 0 ? (myClassPts / goalTargetPts).clamp(0.0, 1.0) : 0.0;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // 1. FIRST ROW: Class vs. Class Weekly Challenge (11A–11G)
        const Row(
          children: [
            Icon(Icons.emoji_events_rounded,
                color: Color(0xFFD97706), size: 20),
            SizedBox(width: 6),
            Expanded(
              child: Text(
                'Class vs. Class Weekly Challenge',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  color: Color(0xFF0F172A),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: const Color(0xFFEEF2FF),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFC7D2FE)),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline_rounded,
                  size: 16, color: Color(0xFF4338CA)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'How classes earn points: Every student\'s points from Homework, Unit Games, Tests, Daily Check-In & Study Tips (+5 pts) add up automatically to their class score.',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF312E81),
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        if (rankedClasses.isEmpty)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: const Text(
              'Complete lessons, games, tests, or homework to put your class on top!',
              style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
            ),
          )
        else
          ...rankedClasses.take(7).toList().asMap().entries.map((entry) {
            final idx = entry.key;
            final cls = entry.value.key;
            final pts = entry.value.value;
            final members = classMembers[cls] ?? 0;
            final isMine = cls == myClass;
            return Container(
              margin: const EdgeInsets.only(bottom: 7),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: idx == 0
                    ? const Color(0xFFFFFBEB)
                    : (isMine ? const Color(0xFFF0F9FF) : Colors.white),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: idx == 0
                      ? const Color(0xFFF59E0B)
                      : (isMine
                          ? const Color(0xFF38BDF8)
                          : const Color(0xFFE2E8F0)),
                  width: isMine ? 1.5 : 1,
                ),
              ),
              child: Row(
                children: [
                  Text(
                    idx == 0 ? '👑 #1' : '#${idx + 1}',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                      color: idx == 0
                          ? const Color(0xFFB45309)
                          : const Color(0xFF475569),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Class $cls',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 13.5,
                              ),
                            ),
                            if (isMine) ...[
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 1.5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0284C7),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: const Text(
                                  'Your Class',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        Text(
                          '$members active student${members == 1 ? '' : 's'}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '$pts pts',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF4F46E5),
                    ),
                  ),
                ],
              ),
            );
          }),
        const SizedBox(height: 16),

        // 2. Study Circle Shared Weekly Goal Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              colors: [Color(0xFF0F766E), Color(0xFF0284C7)],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.groups_rounded,
                      color: Colors.white, size: 24),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _circleName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 16.5,
                      ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '$myClassPts / $goalTargetPts pts',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Shared Target: Complete homework, unit games, and tests together to lift your class to #1!',
                style: TextStyle(color: Colors.white, fontSize: 12.5),
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: goalProgress,
                  minHeight: 8,
                  backgroundColor: Colors.white24,
                  color: const Color(0xFFFDE047),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // 3. Ask My Group Q&A Section
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Ask My Study Circle',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 15.5,
                color: Color(0xFF0F172A),
              ),
            ),
            FilledButton.tonalIcon(
              onPressed: _openAskGroupDialog,
              icon: const Icon(Icons.add_comment_rounded, size: 16),
              label: const Text('Ask Question'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ..._peerQuestions.map(
          (pq) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      pq.askedBy,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 12.5,
                        color: Color(0xFF4F46E5),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        pq.unitTag,
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF475569),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  pq.question,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 8),
                ...pq.peerHints.map(
                  (h) => Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 5),
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0FDF4),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '💡 $h',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF14532D),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () => _openAddPeerHintDialog(pq),
                    icon: const Icon(Icons.volunteer_activism_rounded, size: 16),
                    label: Text(
                      pq.helpedByMe ? 'Helped ✓ (+5 pts)' : 'Add Study Tip (+5 pts)',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ===========================================================================
  // TAB 2: 1-PAGE UNIT GRAMMAR CHEAT-SHEETS (FILTERED BY LEARNED/UNLOCKED UNITS)
  // ===========================================================================
  Widget _buildCheatSheetsTab() {
    final accessibleUnits = _accessibleUnits;
    final learnedUnits = widget.learnedUnitNumbers;

    final unlockedSheets = widget.isTeacherMode
        ? _kGrade11CheatSheets
        : _kGrade11CheatSheets
            .where((s) => s.matchesAnyUnit(accessibleUnits))
            .toList();
    final completedOnlySheets = widget.isTeacherMode
        ? _kGrade11CheatSheets
        : _kGrade11CheatSheets
            .where((s) => s.matchesAnyUnit(learnedUnits))
            .toList();

    final baseList =
        _onlyCompletedSheets ? completedOnlySheets : unlockedSheets;

    final q = _cheatSearch.trim().toLowerCase();
    final filtered = baseList.where((s) {
      if (q.isEmpty) return true;
      return s.title.toLowerCase().contains(q) ||
          s.unitRange.toLowerCase().contains(q) ||
          s.formula.toLowerCase().contains(q);
    }).toList();

    final lockedCount = widget.isTeacherMode
        ? 0
        : _kGrade11CheatSheets.length - unlockedSheets.length;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
          child: TextField(
            decoration: const InputDecoration(
              labelText: 'Search your unlocked Grammar Cheat-Sheets',
              prefixIcon: Icon(Icons.search_rounded),
              isDense: true,
            ),
            onChanged: (v) => setState(() => _cheatSearch = v),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
          child: Row(
            children: [
              if (widget.isTeacherMode)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF2FF),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'Teacher Preview • All Units (1–35)',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF4338CA),
                    ),
                  ),
                )
              else ...[
                ChoiceChip(
                  label: Text('Unlocked (${unlockedSheets.length})'),
                  selected: !_onlyCompletedSheets,
                  onSelected: (_) =>
                      setState(() => _onlyCompletedSheets = false),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: Text('Completed Only (${completedOnlySheets.length})'),
                  selected: _onlyCompletedSheets,
                  onSelected: (_) =>
                      setState(() => _onlyCompletedSheets = true),
                ),
              ],
            ],
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        children: [
                          const Icon(Icons.menu_book_rounded,
                              size: 36, color: Color(0xFF6366F1)),
                          const SizedBox(height: 8),
                          Text(
                            _onlyCompletedSheets
                                ? 'No completed unit cheat-sheets yet.'
                                : 'No matching cheat-sheets in your unlocked units.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 14.5,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _onlyCompletedSheets
                                ? 'Finish any game, test, or homework in a unit and its cheat-sheet will be marked Learned ✓ automatically.'
                                : 'Unlock more units as you study to reveal their grammar cheat-sheets.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 18),
                  itemCount: filtered.length + (lockedCount > 0 ? 1 : 0),
                  itemBuilder: (_, idx) {
                    if (idx == filtered.length) {
                      return Container(
                        margin: const EdgeInsets.only(top: 4),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: const Color(0xFFCBD5E1)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.lock_clock_rounded,
                                color: Color(0xFF64748B), size: 22),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                '$lockedCount more Grammar Cheat-Sheet${lockedCount == 1 ? '' : 's'} will unlock automatically as you unlock and learn upcoming units.',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF475569),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    final sheet = filtered[idx];
                    final saved = _bookmarkedSheets.contains(sheet.title);
                    final isLearned = sheet.matchesAnyUnit(learnedUnits);

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isLearned
                              ? const Color(0xFF86EFAC)
                              : const Color(0xFFE2E8F0),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEEF2FF),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  sheet.unitRange,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 11,
                                    color: Color(0xFF4F46E5),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: isLearned
                                      ? const Color(0xFFDCFCE7)
                                      : const Color(0xFFE0F2FE),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  isLearned ? 'Learned ✓' : 'Unlocked',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 10.5,
                                    color: isLearned
                                        ? const Color(0xFF15803D)
                                        : const Color(0xFF0369A1),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  sheet.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 14,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                              ),
                              IconButton(
                                visualDensity: VisualDensity.compact,
                                icon: Icon(
                                  saved
                                      ? Icons.bookmark_rounded
                                      : Icons.bookmark_border_rounded,
                                  color: saved
                                      ? const Color(0xFFD97706)
                                      : const Color(0xFF94A3B8),
                                ),
                                onPressed: () {
                                  setState(() {
                                    if (saved) {
                                      _bookmarkedSheets.remove(sheet.title);
                                    } else {
                                      _bookmarkedSheets.add(sheet.title);
                                    }
                                  });
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: const Color(0xFFCBD5E1)),
                            ),
                            child: Text(
                              sheet.formula,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 12.5,
                                color: Color(0xFF1E3A8A),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            sheet.khmerTip,
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: Color(0xFF334155),
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ...sheet.examples.map(
                            (ex) => Padding(
                              padding: const EdgeInsets.only(bottom: 3),
                              child: Text(
                                '• $ex',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF15803D),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '⚠️ ${sheet.commonMistake}',
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFB45309),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  // ===========================================================================
  // TAB 3: DAILY 10-MINUTE STUDY RING + SMART MISTAKE NOTEBOOK
  // ===========================================================================
  Widget _buildOverviewAndMistakesTab() {
    final ringProgress = (_studiedSeconds / 600.0).clamp(0.0, 1.0);
    final mins = _studiedSeconds ~/ 60;
    final pendingMistakes = _mistakes.where((m) => !m.reviewed).toList();
    final reviewedCount = _mistakes.where((m) => m.reviewed).length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Daily 10-Minute Study Ring Card
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0F172A), Color(0xFF1E3A8A)],
            ),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 82,
                height: 82,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: ringProgress,
                      strokeWidth: 9,
                      backgroundColor: Colors.white12,
                      color: ringProgress >= 1.0
                          ? const Color(0xFF4ADE80)
                          : const Color(0xFF38BDF8),
                      strokeCap: StrokeCap.round,
                    ),
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${(ringProgress * 100).round()}%',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            '$mins/10m',
                            style: const TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Daily 10-Min Study Ring',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 16.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      ringProgress >= 1.0
                          ? 'Daily goal closed! Awesome consistency!'
                          : 'Keep reviewing cheat-sheets, mistake notes, or study circle tips to close your ring today.',
                      style: const TextStyle(
                        color: Color(0xFFCBD5E1),
                        fontSize: 12.5,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        _miniPill('✓ $reviewedCount Mastered',
                            const Color(0xFF0EA5E9)),
                        _miniPill('📓 ${pendingMistakes.length} To Review',
                            const Color(0xFFF59E0B)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // Smart Mistake Notebook
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Smart Mistake Notebook',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 16,
                color: Color(0xFF0F172A),
              ),
            ),
            Text(
              '${pendingMistakes.length} to review',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 12.5,
                color: Color(0xFF4F46E5),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          'Common grammar mistakes from your unlocked units — tap Mark Mastered once you know the rule!',
          style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
        ),
        const SizedBox(height: 10),
        if (_mistakes.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('No mistakes saved yet — great job!'),
            ),
          )
        else
          ..._mistakes.map(
            (m) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: m.reviewed ? const Color(0xFFF0FDF4) : Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: m.reviewed
                      ? const Color(0xFF86EFAC)
                      : const Color(0xFFE2E8F0),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        m.reviewed
                            ? Icons.check_circle_rounded
                            : Icons.edit_note_rounded,
                        color: m.reviewed
                            ? const Color(0xFF16A34A)
                            : const Color(0xFFD97706),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          m.prompt,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 13.5,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF2FF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '✓ ${m.answer}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                        color: Color(0xFF3730A3),
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    m.tip,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF475569),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (widget.onSpeakText != null)
                        TextButton.icon(
                          onPressed: () => widget.onSpeakText!(m.answer),
                          icon: const Icon(Icons.volume_up_rounded, size: 17),
                          label: const Text('Listen'),
                        ),
                      const SizedBox(width: 6),
                      FilledButton.tonalIcon(
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          setState(() {
                            m.reviewed = !m.reviewed;
                            if (m.reviewed) {
                              _studiedSeconds = min(600, _studiedSeconds + 20);
                            }
                          });
                        },
                        icon: Icon(
                          m.reviewed
                              ? Icons.undo_rounded
                              : Icons.check_rounded,
                          size: 16,
                        ),
                        label: Text(m.reviewed ? 'Reviewed' : 'Mark Mastered'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Future<void> _openAskGroupDialog() async {
    final ctrl = TextEditingController();
    final unitCtrl = TextEditingController(text: 'Unit 1');
    final submitted = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ask Your Study Circle'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: unitCtrl,
              decoration:
                  const InputDecoration(labelText: 'Unit (e.g. Unit 1)'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: ctrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText:
                    'What English word or grammar rule do you need help with?',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Post Question'),
          ),
        ],
      ),
    );
    if (submitted == true && ctrl.text.trim().isNotEmpty && mounted) {
      setState(() {
        _peerQuestions.insert(
          0,
          _PeerQuestionCard(
            id: 'pq_${DateTime.now().millisecondsSinceEpoch}',
            askedBy:
                '${widget.studentName.isEmpty ? "You" : widget.studentName} (${widget.studentClass})',
            unitTag:
                unitCtrl.text.trim().isEmpty ? 'Grade 11' : unitCtrl.text.trim(),
            question: ctrl.text.trim(),
            peerHints: [],
          ),
        );
      });
    }
    ctrl.dispose();
    unitCtrl.dispose();
  }

  Future<void> _openAddPeerHintDialog(_PeerQuestionCard pq) async {
    final ctrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Share a Study Tip'),
        content: TextField(
          controller: ctrl,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Write a helpful English/Khmer explanation',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Send Tip'),
          ),
        ],
      ),
    );
    if (ok == true && ctrl.text.trim().isNotEmpty && mounted) {
      final firstTimeHelping = !pq.helpedByMe;
      setState(() {
        pq.peerHints.add(ctrl.text.trim());
        pq.helpedByMe = true;
        if (firstTimeHelping) {
          _sessionBonusPointsEarned += 5;
          _studiedSeconds = min(600, _studiedSeconds + 25);
        }
      });
      if (firstTimeHelping) {
        widget.onEarnStudyXp?.call(5, 'Helped classmate in Study Circle');
      }
    }
    ctrl.dispose();
  }

  Widget _miniPill(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        title: const Text(
          'Daily Activity',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
        ),
        actions: [
          if (widget.onOpenSkyCatcher != null)
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: FilledButton.tonalIcon(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF0EA5E9).withValues(alpha: 0.22),
                  foregroundColor: const Color(0xFF7DD3FC),
                  visualDensity: VisualDensity.compact,
                ),
                onPressed: widget.onOpenSkyCatcher,
                icon: const Icon(Icons.sports_esports_rounded, size: 17),
                label: const Text(
                  'Sky Catcher',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12),
                ),
              ),
            ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF38BDF8),
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          tabs: const [
            Tab(
              icon: Icon(Icons.groups_rounded, size: 18),
              text: 'Study Circle',
            ),
            Tab(
              icon: Icon(Icons.fact_check_rounded, size: 18),
              text: 'Cheat-Sheets',
            ),
            Tab(
              icon: Icon(Icons.track_changes_rounded, size: 18),
              text: 'Ring & Notes',
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPeerStudyCircleTab(),
          _buildCheatSheetsTab(),
          _buildOverviewAndMistakesTab(),
        ],
      ),
    );
  }
}
