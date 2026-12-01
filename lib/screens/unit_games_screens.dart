import 'dart:async';
import 'dart:math';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import '../models/vocab_models.dart';
import '../main.dart';

/// Represents metadata for one of the 5 Games in Unit 1A or 5 Games in Unit 1B.
class UnitGameDefinition {
  final String id;
  final String unitId; // '1A' or '1B'
  final int gameNumber; // 1 to 5
  final String title;
  final String pdfReference;
  final String description;
  final IconData icon;
  final Color cardColor;

  const UnitGameDefinition({
    required this.id,
    required this.unitId,
    required this.gameNumber,
    required this.title,
    required this.pdfReference,
    required this.description,
    required this.icon,
    required this.cardColor,
  });
}

const List<UnitGameDefinition> kUnit1AGames = [
  UnitGameDefinition(
    id: 'game_1a_1',
    unitId: '1A',
    gameNumber: 1,
    title: 'Game 1A-1: 4-Column Vocabulary Sorter',
    pdfReference: 'Unit 1A • PDF Page 2, Activity 4',
    description:
        'Put the words from Unit 1A into the right column: Subjects, Leisure Activities, Daily Activities, or Sports!',
    icon: Icons.view_column_rounded,
    cardColor: Color(0xFFEFF6FF),
  ),
  UnitGameDefinition(
    id: 'game_1a_2',
    unitId: '1A',
    gameNumber: 2,
    title: 'Game 1A-2: New Friends Profile Detective (Tim, Channy, Kosal, Lynn)',
    pdfReference: 'Unit 1A • PDF Pages 1–2, Activities 1, 2 & 3',
    description:
        'Listen and read the profile clues about Age, Lives in Siem Reap, Good at, Not good at, Likes, and Dislikes to identify the right friend!',
    icon: Icons.badge_outlined,
    cardColor: Color(0xFFF0FDF4),
  ),
  UnitGameDefinition(
    id: 'game_1a_3',
    unitId: '1A',
    gameNumber: 3,
    title: 'Game 1A-3: Question Builder',
    pdfReference: 'Unit 1A • Grammar Extension',
    description:
        'Grammar Extension: Build Wh-questions and "good at / enjoy + -ing" questions from mixed-up word tiles!',
    icon: Icons.help_outline_rounded,
    cardColor: Color(0xFFFEF3C7),
  ),
  UnitGameDefinition(
    id: 'game_1a_4',
    unitId: '1A',
    gameNumber: 4,
    title: 'Game 1A-4: Word Scramble',
    pdfReference: 'Unit 1A • Vocabulary Extension',
    description:
        'Vocabulary Extension: Unscramble school subjects, hobbies, sports, and daily routine words!',
    icon: Icons.spellcheck_rounded,
    cardColor: Color(0xFFFAF5FF),
  ),
  UnitGameDefinition(
    id: 'game_1a_5',
    unitId: '1A',
    gameNumber: 5,
    title:
        'Game 1A-5: Read-Along Text Voice Accuracy (Kosal & Lynn Readings • Accuracy % + 10 pts)',
    pdfReference:
        'Unit 1A • PDF Page 2, Activity 3 (2 Readings: Kosal & Lynn • Accuracy % + 10 pts)',
    description:
        'Read along the full reading texts about Kosal and Lynn aloud! Deep online & offline voice recognition verifies your reading accuracy (%) and awards 1–10 bonus points!',
    icon: Icons.record_voice_over_rounded,
    cardColor: Color(0xFFFFF1F2),
  ),
];

const List<UnitGameDefinition> kUnit1BGames = [
  UnitGameDefinition(
    id: 'game_1b_1',
    unitId: '1B',
    gameNumber: 1,
    title: 'Game 1B-1: 3×3 Grammar Tic-Tac-Toe (X vs O)',
    pdfReference: 'Unit 1B • PDF Page 4, Activity 1 Lead-in',
    description:
        'Play X and O on the 3×3 grid! Make grammatically correct sentences using the words in each square (e.g. good at / geography, brother / do homework) to claim 3 in a row!',
    icon: Icons.grid_3x3_rounded,
    cardColor: Color(0xFFEFF6FF),
  ),
  UnitGameDefinition(
    id: 'game_1b_2',
    unitId: '1B',
    gameNumber: 2,
    title: 'Game 1B-2: Mother\'s Day Around the World (R, A, or L)',
    pdfReference: 'Unit 1B • PDF Page 4, Activity 2A & 2B',
    description:
        'Read about Mother\'s Day in India, the UK, and Mexico! Choose R for Rajesh, A for Anna, or L for Lina for each celebration question.',
    icon: Icons.favorite_rounded,
    cardColor: Color(0xFFFFF1F2),
  ),
  UnitGameDefinition(
    id: 'game_1b_3',
    unitId: '1B',
    gameNumber: 3,
    title: 'Game 1B-3: Present Simple Verb Blaster',
    pdfReference: 'Unit 1B • Grammar Extension',
    description:
        'Grammar Extension: Master Present Simple 3rd-person singular (-s / -es / -ies) vs base form in fresh sentences!',
    icon: Icons.bolt_rounded,
    cardColor: Color(0xFFFEF3C7),
  ),
  UnitGameDefinition(
    id: 'game_1b_4',
    unitId: '1B',
    gameNumber: 4,
    title: 'Game 1B-4: /s/, /z/, /iz/ Sound Sorter',
    pdfReference: 'Unit 1B • Vocabulary Extension',
    description:
        'Vocabulary Extension: Listen and sort 12 Present Simple verbs into /s/, /z/, or /iz/ ending sounds!',
    icon: Icons.graphic_eq_rounded,
    cardColor: Color(0xFFF0FDF4),
  ),
  UnitGameDefinition(
    id: 'game_1b_5',
    unitId: '1B',
    gameNumber: 5,
    title:
        'Game 1B-5: Read-Along Text Voice Accuracy (Rajesh, Anna & Lina Readings • Accuracy % + 10 pts)',
    pdfReference:
        'Unit 1B • PDF Page 4, Section 2 (3 Readings: Rajesh, Anna & Lina • Accuracy % + 10 pts)',
    description:
        'Read along the 3 Mother\'s Day readings (Rajesh from India, Anna from the UK, Lina from Mexico) aloud! Voice recognition verifies your reading accuracy (%) and awards 1–10 bonus points!',
    icon: Icons.record_voice_over_rounded,
    cardColor: Color(0xFFFAF5FF),
  ),
];

const int _kUnit1MaxWrongAttempts = 3;
const Duration _kUnit1CorrectAutoAdvanceDelay = Duration(milliseconds: 1400);

String _unit1RetryBannerText(int wrongAttempts) =>
    '✗ Incorrect (Attempt $wrongAttempts/$_kUnit1MaxWrongAttempts) — Try again! (0 pts on retry)';

// ============================================================================
// GAME 1A-1: 4-COLUMN VOCABULARY SORTER (PDF Page 2 Activity 4)
// ============================================================================
class Unit1AColumnSorterGameScreen extends StatefulWidget {
  final String studentName;
  final Color backgroundColor;
  final void Function(int score, int maxScore) onCompleted;

  const Unit1AColumnSorterGameScreen({
    super.key,
    required this.studentName,
    required this.backgroundColor,
    required this.onCompleted,
  });

  @override
  State<Unit1AColumnSorterGameScreen> createState() =>
      _Unit1AColumnSorterGameScreenState();
}

class _SortWordItem {
  final String word;
  final List<String> validColumns; // Notice 'swimming' is valid in both leisure activities and sports!
  const _SortWordItem(this.word, this.validColumns);
}

class _Unit1AColumnSorterGameScreenState
    extends State<Unit1AColumnSorterGameScreen> {
  static const List<String> _columns = [
    'subjects',
    'leisure activities',
    'daily activities',
    'sports',
  ];

  static const List<_SortWordItem> _allItems = [
    _SortWordItem('read a book', ['leisure activities']),
    _SortWordItem('basketball', ['sports']),
    _SortWordItem('take a shower', ['daily activities']),
    _SortWordItem('swimming', ['leisure activities', 'sports']),
    _SortWordItem('geography', ['subjects']),
    _SortWordItem('go to school', ['daily activities']),
    _SortWordItem('badminton', ['sports']),
    _SortWordItem('science', ['subjects']),
    _SortWordItem('tennis', ['sports']),
    _SortWordItem('maths', ['subjects']),
    _SortWordItem('do homework', ['daily activities']),
    _SortWordItem('go for a walk', ['leisure activities']),
    _SortWordItem('play computer games', ['leisure activities']),
  ];

  late List<_SortWordItem> _queue;
  int _currentIndex = 0;
  int _score = 0;
  int _wrongAttempts = 0;
  bool _itemLocked = false;
  String? _feedback;
  bool _isCorrectFeedback = false;
  Timer? _autoAdvanceTimer;
  final Map<String, List<String>> _placedInColumns = {
    'subjects': [],
    'leisure activities': [],
    'daily activities': [],
    'sports': [],
  };

  @override
  void initState() {
    super.initState();
    _resetGame();
  }

  void _cancelAutoAdvanceTimer() {
    _autoAdvanceTimer?.cancel();
    _autoAdvanceTimer = null;
  }

  @override
  void dispose() {
    _cancelAutoAdvanceTimer();
    super.dispose();
  }

  void _resetGame() {
    _cancelAutoAdvanceTimer();
    _queue = List<_SortWordItem>.from(_allItems)..shuffle();
    _currentIndex = 0;
    _score = 0;
    _wrongAttempts = 0;
    _itemLocked = false;
    _feedback = null;
    _isCorrectFeedback = false;
    for (final k in _placedInColumns.keys) {
      _placedInColumns[k]!.clear();
    }
  }

  void _advanceItem() {
    _cancelAutoAdvanceTimer();
    if (_currentIndex + 1 < _queue.length) {
      setState(() {
        _currentIndex++;
        _wrongAttempts = 0;
        _itemLocked = false;
        _feedback = null;
        _isCorrectFeedback = false;
      });
    } else {
      widget.onCompleted(_score, _queue.length);
      showCongratulationsBillboard(
        context: context,
        title: 'Unit 1A Vocabulary Categorizing Complete!',
        studentName: widget.studentName,
        score: _score,
        total: _queue.length,
        subtitle:
            'Sorted all ${_queue.length} words into Subjects, Leisure Activities, Daily Activities & Sports!',
        onPlayAgain: () => setState(_resetGame),
        onDone: () => Navigator.pop(context),
      );
    }
  }

  void _selectColumn(String col) {
    if (_itemLocked) return;
    _cancelAutoAdvanceTimer();
    final item = _queue[_currentIndex];
    final correct = item.validColumns.contains(col);
    playAppSoundEffect(correct ? 'correct' : 'wrong');
    speakWordAloud(item.word);

    if (correct) {
      final firstAttempt = _wrongAttempts == 0;
      final expectedIndex = _currentIndex;
      setState(() {
        if (firstAttempt) {
          _score++;
        }
        _itemLocked = true;
        _isCorrectFeedback = true;
        _placedInColumns[col]!.add(item.word);
        _feedback = firstAttempt
            ? '✓ Correct! "${item.word}" → $col'
            : '✓ Correct! (0 pts — 1st attempt only) "${item.word}" → $col';
      });
      _autoAdvanceTimer = Timer(_kUnit1CorrectAutoAdvanceDelay, () {
        if (!mounted ||
            !_itemLocked ||
            !_isCorrectFeedback ||
            _currentIndex != expectedIndex) {
          return;
        }
        _advanceItem();
      });
      return;
    }

    final nextWrong = _wrongAttempts + 1;
    if (nextWrong < _kUnit1MaxWrongAttempts) {
      setState(() {
        _wrongAttempts = nextWrong;
        _isCorrectFeedback = false;
        _feedback = _unit1RetryBannerText(_wrongAttempts);
      });
      return;
    }

    setState(() {
      _wrongAttempts = nextWrong;
      _itemLocked = true;
      _isCorrectFeedback = false;
      final rightCol = item.validColumns.first;
      _placedInColumns[rightCol]!.add(item.word);
      _feedback =
          '✗ "${item.word}" belongs in ${item.validColumns.join(" or ")}!';
    });
  }

  @override
  Widget build(BuildContext context) {
    final current = _queue[_currentIndex];
    final isNarrow = MediaQuery.sizeOf(context).width < 380;
    return Scaffold(
      backgroundColor: widget.backgroundColor,
      appBar: AppBar(
        title: Text(
          '1A Game 1: Put Words in the Right Column (${_currentIndex + 1}/${_queue.length} • Score: $_score)',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isNarrow ? 10 : 16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Column(
              children: [
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: EdgeInsets.all(isNarrow ? 14 : 20),
                    child: Column(
                      children: [
                        Material(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () => speakWordAloud(current.word),
                            child: Ink(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18, vertical: 14),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF312E81),
                                    Color(0xFF4F46E5)
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      current.word,
                                      textAlign: TextAlign.center,
                                      softWrap: true,
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w900,
                                        color: Colors.white,
                                        height: 1.25,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Material(
                                    color: Colors.white.withValues(alpha: 0.16),
                                    shape: const CircleBorder(),
                                    child: IconButton(
                                      constraints: const BoxConstraints(
                                        minWidth: 48,
                                        minHeight: 48,
                                      ),
                                      tooltip: 'Hear word',
                                      icon: const Icon(
                                        Icons.volume_up_rounded,
                                        color: Colors.amberAccent,
                                        size: 28,
                                      ),
                                      onPressed: () =>
                                          speakWordAloud(current.word),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        if (_feedback != null) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: _isCorrectFeedback
                                  ? Colors.green.shade100
                                  : (_itemLocked
                                      ? Colors.red.shade50
                                      : Colors.orange.shade100),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              _feedback!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: _isCorrectFeedback
                                    ? Colors.green.shade900
                                    : (_itemLocked
                                        ? Colors.redAccent
                                        : Colors.orange.shade900),
                              ),
                            ),
                          ),
                          if (_itemLocked && !_isCorrectFeedback) ...[
                            const SizedBox(height: 10),
                            FilledButton.icon(
                              icon: Icon(
                                _currentIndex + 1 < _queue.length
                                    ? Icons.arrow_forward_rounded
                                    : Icons.emoji_events_rounded,
                              ),
                              label: Text(
                                _currentIndex + 1 < _queue.length
                                    ? 'Next Word'
                                    : 'See Final Score',
                              ),
                              onPressed: _advanceItem,
                            ),
                          ],
                        ],
                        const SizedBox(height: 18),
                        const Text(
                          'Tap the correct column below:',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 12),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            Widget buildColumnTile(String col) {
                              final placed = _placedInColumns[col]!;
                              return InkWell(
                                onTap: () => _selectColumn(col),
                                borderRadius: BorderRadius.circular(14),
                                child: Container(
                                  constraints: BoxConstraints(
                                    minHeight:
                                        constraints.maxWidth < 430 ? 84 : 118,
                                  ),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEFF6FF),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: Colors.indigo.shade300,
                                      width: 2,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.folder_special,
                                            color: Colors.indigo,
                                            size: 20,
                                          ),
                                          const SizedBox(width: 6),
                                          Expanded(
                                            child: Text(
                                              col,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w900,
                                                fontSize: 13.5,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 3,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(999),
                                              border: Border.all(
                                                color: Colors.indigo.shade200,
                                              ),
                                            ),
                                            child: Text(
                                              '${placed.length}',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w800,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Divider(height: 10),
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 6,
                                        children: placed
                                            .map(
                                              (w) => Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 4,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Text(
                                                  w,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            )
                                            .toList(),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }

                            if (constraints.maxWidth < 430) {
                              return Column(
                                children: [
                                  for (int i = 0; i < _columns.length; i++) ...[
                                    if (i > 0) const SizedBox(height: 10),
                                    SizedBox(
                                      width: double.infinity,
                                      child: buildColumnTile(_columns[i]),
                                    ),
                                  ],
                                ],
                              );
                            }

                            return Column(
                              children: [
                                for (int r = 0;
                                    r < _columns.length;
                                    r += 2) ...[
                                  if (r > 0) const SizedBox(height: 12),
                                  IntrinsicHeight(
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        for (int c = r;
                                            c < r + 2 && c < _columns.length;
                                            c++) ...[
                                          if (c > r) const SizedBox(width: 12),
                                          Expanded(
                                            child:
                                                buildColumnTile(_columns[c]),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// GAME 1A-2: CHARACTER PROFILE DETECTIVE (Tim, Channy, Kosal, Lynn)
// ============================================================================
class Unit1AProfileDetectiveGameScreen extends StatefulWidget {
  final String studentName;
  final Color backgroundColor;
  final void Function(int score, int maxScore) onCompleted;

  const Unit1AProfileDetectiveGameScreen({
    super.key,
    required this.studentName,
    required this.backgroundColor,
    required this.onCompleted,
  });

  @override
  State<Unit1AProfileDetectiveGameScreen> createState() =>
      _Unit1AProfileDetectiveGameScreenState();
}

class _Unit1AProfileDetectiveGameScreenState
    extends State<Unit1AProfileDetectiveGameScreen> {
  static final List<Map<String, dynamic>> _questions = [
    {
      'clue':
          'I\'m 16 years old. I\'m British, live in Siem Reap, and I\'ve got curly blonde hair. I\'m really good at playing football, but not good at playing chess.',
      'answer': 'Tim',
      'detail': 'Page 1 Listening Profile #1: Tim (Age 16, British, lives in Siem Reap)',
    },
    {
      'clue':
          'I\'m 18 years old and I\'m Kosal\'s elder sister. I live in Siem Reap. I\'m good at playing chess and love maths, but I\'m not good at physics and I hate doing homework!',
      'answer': 'Channy',
      'detail': 'Page 1 Listening Profile #2: Channy (Age 18, Kosal\'s elder sister)',
    },
    {
      'clue':
          'My favourite subject is Maths, and I also like cooking! I often help my mum cook dinner and sometimes prepare breakfast for the entire family.',
      'answer': 'Kosal',
      'detail': 'Page 2 Activity 3 Reading #1: Kosal',
    },
    {
      'clue':
          'My favourite food is grilled squid, especially when we have a picnic or go swimming! I like history, and I like football and basketball, but I can\'t play either.',
      'answer': 'Lynn',
      'detail': 'Page 2 Activity 3 Reading #2: Lynn',
    },
    {
      'clue':
          'I love eating hamburgers and French fries, but I hate vegetables. My favourite subject is Geography and I want to be a teacher just like my mum.',
      'answer': 'Tim',
      'detail': 'Page 1 Audioscript: Tim likes hamburgers & French fries and dislikes vegetables.',
    },
    {
      'clue':
          'I get up early every day at 6 o\'clock. My best friend is Pisey and my mother has a shop at our local market.',
      'answer': 'Channy',
      'detail': 'Page 1 Audioscript: Channy gets up at 6 o\'clock; her best friend is Pisey.',
    },
    {
      'clue':
          'Who is better at playing football — Kosal or Tim? (Activity 3 Question 1)',
      'answer': 'Tim',
      'detail': 'Page 2 Activity 3 Answer #1: Tim is much better at football than Kosal.',
    },
    {
      'clue': 'Who likes history and learning about great people and past events? (Activity 3 Question 5)',
      'answer': 'Lynn',
      'detail': 'Page 2 Activity 3 Answer #5: Lynn.',
    },
  ];

  int _idx = 0;
  int _score = 0;
  int _wrongAttempts = 0;
  bool _itemLocked = false;
  bool _isCorrectFeedback = false;
  String? _selected;
  String? _feedback;
  Timer? _autoAdvanceTimer;

  void _cancelAutoAdvanceTimer() {
    _autoAdvanceTimer?.cancel();
    _autoAdvanceTimer = null;
  }

  @override
  void dispose() {
    _cancelAutoAdvanceTimer();
    super.dispose();
  }

  void _advanceQuestion() {
    _cancelAutoAdvanceTimer();
    if (_idx + 1 < _questions.length) {
      setState(() {
        _idx++;
        _wrongAttempts = 0;
        _itemLocked = false;
        _isCorrectFeedback = false;
        _selected = null;
        _feedback = null;
      });
    } else {
      widget.onCompleted(_score, _questions.length);
      showCongratulationsBillboard(
        context: context,
        title: 'Friend Profile Detective Complete!',
        studentName: widget.studentName,
        score: _score,
        total: _questions.length,
        subtitle: 'Unit 1A Profiles: Tim, Channy, Kosal & Lynn',
        onPlayAgain: () {
          _cancelAutoAdvanceTimer();
          setState(() {
            _idx = 0;
            _score = 0;
            _wrongAttempts = 0;
            _itemLocked = false;
            _isCorrectFeedback = false;
            _selected = null;
            _feedback = null;
          });
        },
        onDone: () => Navigator.pop(context),
      );
    }
  }

  void _choose(String name) {
    if (_itemLocked) return;
    _cancelAutoAdvanceTimer();
    final right = _questions[_idx]['answer'] as String;
    final detail = _questions[_idx]['detail'] as String;
    final isCorrect = name == right;
    playAppSoundEffect(isCorrect ? 'correct' : 'wrong');

    if (isCorrect) {
      final firstAttempt = _wrongAttempts == 0;
      final expectedIdx = _idx;
      setState(() {
        if (firstAttempt) {
          _score++;
        }
        _selected = name;
        _itemLocked = true;
        _isCorrectFeedback = true;
        _feedback = firstAttempt
            ? '✓ Correct! $right — $detail'
            : '✓ Correct! (0 pts — 1st attempt only) $right — $detail';
      });
      _autoAdvanceTimer = Timer(_kUnit1CorrectAutoAdvanceDelay, () {
        if (!mounted ||
            !_itemLocked ||
            !_isCorrectFeedback ||
            _idx != expectedIdx) {
          return;
        }
        _advanceQuestion();
      });
      return;
    }

    final nextWrong = _wrongAttempts + 1;
    setState(() {
      _wrongAttempts = nextWrong;
      _selected = name;
      _isCorrectFeedback = false;
      if (nextWrong < _kUnit1MaxWrongAttempts) {
        _feedback = _unit1RetryBannerText(_wrongAttempts);
      } else {
        _itemLocked = true;
        _feedback = '✗ Answer: $right — $detail';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_idx];
    final right = q['answer'] as String;
    const friends = ['Tim', 'Channy', 'Kosal', 'Lynn'];
    final isNarrow = MediaQuery.sizeOf(context).width < 380;

    return Scaffold(
      backgroundColor: widget.backgroundColor,
      appBar: AppBar(
        title: Text(
          '1A Game 2: Profile Detective (${_idx + 1}/${_questions.length} • Score: $_score)',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isNarrow ? 10 : 16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: EdgeInsets.all(isNarrow ? 14 : 22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Chip(
                            avatar: const Icon(Icons.menu_book, size: 16),
                            label: Text('Clue ${_idx + 1} of ${_questions.length}'),
                          ),
                          FilledButton.tonalIcon(
                            icon: const Icon(Icons.volume_up, size: 18),
                            label: const Text('Listen to Clue'),
                            onPressed: () {
                              final lower = right.trim().toLowerCase();
                              final gender =
                                  (lower == 'channy' || lower == 'lynn')
                                      ? 'female'
                                      : 'male';
                              speakWordAloud(
                                q['clue'] as String,
                                voiceGender: gender,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(isNarrow ? 14 : 18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEFF6FF),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.indigo.shade200),
                      ),
                      child: Text(
                        '"${q['clue']}"',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          height: 1.4,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Who is talking / Who is this about?',
                      textAlign: TextAlign.center,
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    const SizedBox(height: 12),
                    LayoutBuilder(
                      builder: (context, constraints) => GridView.count(
                        crossAxisCount: constraints.maxWidth < 260 ? 1 : 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: constraints.maxWidth < 340 ? 2.0 : 2.5,
                        children: friends.map((f) {
                          Color bg = Colors.indigo.shade50;
                          if (_itemLocked) {
                            if (f == right) {
                              bg = Colors.green.shade200;
                            } else if (f == _selected) {
                              bg = Colors.red.shade200;
                            }
                          } else if (f == _selected) {
                            bg = Colors.orange.shade100;
                          }
                          return InkWell(
                            onTap: () => _choose(f),
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: bg,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: Colors.indigo.shade300),
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  f,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    if (_feedback != null) ...[
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: _isCorrectFeedback
                              ? Colors.green.shade100
                              : (_itemLocked
                                  ? Colors.red.shade50
                                  : Colors.orange.shade100),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _feedback!,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _isCorrectFeedback
                                ? Colors.green.shade900
                                : (_itemLocked
                                    ? Colors.redAccent
                                    : Colors.orange.shade900),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      if (_itemLocked && !_isCorrectFeedback) ...[
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          icon: Icon(
                            _idx + 1 < _questions.length
                                ? Icons.arrow_forward_rounded
                                : Icons.emoji_events_rounded,
                          ),
                          label: Text(
                            _idx + 1 < _questions.length
                                ? 'Next Question'
                                : 'See Final Score',
                          ),
                          onPressed: _advanceQuestion,
                        ),
                      ],
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// GAME 1A-3: QUESTION BUILDER
// ============================================================================
class Unit1AQuestionRearrangeGameScreen extends StatefulWidget {
  final String studentName;
  final Color backgroundColor;
  final void Function(int score, int maxScore) onCompleted;

  const Unit1AQuestionRearrangeGameScreen({
    super.key,
    required this.studentName,
    required this.backgroundColor,
    required this.onCompleted,
  });

  @override
  State<Unit1AQuestionRearrangeGameScreen> createState() =>
      _Unit1AQuestionRearrangeGameScreenState();
}

class _Unit1AQuestionRearrangeGameScreenState
    extends State<Unit1AQuestionRearrangeGameScreen> {
  static const List<List<String>> _questions = [
    ['Which', 'after-school', 'club', 'are', 'you', 'keen', 'on', 'joining', '?'],
    [
      'How',
      'often',
      'does',
      'your',
      'elder',
      'brother',
      'practise',
      'the',
      'guitar',
      '?'
    ],
    ['What', 'kind', 'of', 'documentaries', 'do', 'you', 'enjoy', 'watching', '?'],
    ['Are', 'your', 'classmates', 'good', 'at', 'solving', 'science', 'puzzles', '?'],
    ['Why', 'does', 'Nary', 'prefer', 'cycling', 'to', 'taking', 'the', 'bus', '?'],
    ['Where', 'do', 'your', 'relatives', 'usually', 'spend', 'their', 'weekends', '?'],
    ['Who', 'helps', 'you', 'prepare', 'for', 'difficult', 'exams', '?'],
    ['What', 'hobbies', 'is', 'your', 'best', 'friend', 'most', 'interested', 'in', '?'],
  ];

  int _idx = 0;
  int _score = 0;
  int _wrongAttempts = 0;
  late List<String> _availableTokens;
  final List<String> _selectedTokens = [];
  bool _checked = false;
  bool _isCorrect = false;
  String? _feedback;
  Timer? _autoAdvanceTimer;

  @override
  void initState() {
    super.initState();
    _loadQuestion();
  }

  void _cancelAutoAdvanceTimer() {
    _autoAdvanceTimer?.cancel();
    _autoAdvanceTimer = null;
  }

  @override
  void dispose() {
    _cancelAutoAdvanceTimer();
    super.dispose();
  }

  void _loadQuestion({bool resetAttempts = true}) {
    _cancelAutoAdvanceTimer();
    _availableTokens = List<String>.from(_questions[_idx])..shuffle();
    _selectedTokens.clear();
    _checked = false;
    _isCorrect = false;
    if (resetAttempts) {
      _wrongAttempts = 0;
      _feedback = null;
    }
  }

  String _formatSentence(List<String> tokens) {
    final raw = tokens.join(' ');
    return raw.replaceAll(' ?', '?');
  }

  void _advanceQuestion() {
    _cancelAutoAdvanceTimer();
    if (_idx + 1 < _questions.length) {
      setState(() {
        _idx++;
        _loadQuestion();
      });
    } else {
      widget.onCompleted(_score, _questions.length);
      showCongratulationsBillboard(
        context: context,
        title: 'Question Builder Complete!',
        studentName: widget.studentName,
        score: _score,
        total: _questions.length,
        subtitle: 'Unit 1A Grammar Extension: Question Builder',
        onPlayAgain: () {
          _cancelAutoAdvanceTimer();
          setState(() {
            _idx = 0;
            _score = 0;
            _loadQuestion();
          });
        },
        onDone: () => Navigator.pop(context),
      );
    }
  }

  void _checkAnswer() {
    if (_checked) return;
    _cancelAutoAdvanceTimer();
    final target = _formatSentence(_questions[_idx]);
    final built = _formatSentence(_selectedTokens);
    final correct = built.toLowerCase() == target.toLowerCase();
    playAppSoundEffect(correct ? 'correct' : 'wrong');

    if (correct) {
      speakWordAloud(target);
      final firstAttempt = _wrongAttempts == 0;
      final expectedIdx = _idx;
      setState(() {
        if (firstAttempt) {
          _score++;
        }
        _checked = true;
        _isCorrect = true;
        _feedback = firstAttempt
            ? '✓ Correct! "$target"'
            : '✓ Correct! (0 pts — 1st attempt only) "$target"';
      });
      _autoAdvanceTimer = Timer(_kUnit1CorrectAutoAdvanceDelay, () {
        if (!mounted || !_checked || !_isCorrect || _idx != expectedIdx) {
          return;
        }
        _advanceQuestion();
      });
      return;
    }

    final nextWrong = _wrongAttempts + 1;
    if (nextWrong < _kUnit1MaxWrongAttempts) {
      setState(() {
        _wrongAttempts = nextWrong;
        _isCorrect = false;
        _feedback = _unit1RetryBannerText(_wrongAttempts);
      });
      return;
    }

    setState(() {
      _wrongAttempts = nextWrong;
      _checked = true;
      _isCorrect = false;
      _feedback = '✗ Right Question: "$target"';
    });
  }

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.sizeOf(context).width < 380;
    return Scaffold(
      backgroundColor: widget.backgroundColor,
      appBar: AppBar(
        title: Text(
          '1A Game 3: Question Builder (${_idx + 1}/${_questions.length} • Score: $_score)',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isNarrow ? 10 : 16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: EdgeInsets.all(isNarrow ? 14 : 22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Chip(
                        avatar: Icon(Icons.help_outline_rounded, size: 16),
                        label: Text('Questions / Word Order'),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(minHeight: 74),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: Colors.indigo.shade300, width: 2),
                      ),
                      child: _selectedTokens.isEmpty
                          ? const Center(
                              child: Text(
                                'Tap the word tiles below in order to build the question...',
                                style: TextStyle(color: Colors.grey),
                              ),
                            )
                          : Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: List.generate(
                                  _selectedTokens.length, (i) {
                                return ActionChip(
                                  backgroundColor: Colors.indigo.shade100,
                                  label: Text(
                                    _selectedTokens[i],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  onPressed: _checked
                                      ? null
                                      : () {
                                          setState(() {
                                            final removed =
                                                _selectedTokens.removeAt(i);
                                            _availableTokens.add(removed);
                                          });
                                        },
                                );
                              }),
                            ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: List.generate(_availableTokens.length, (i) {
                        return ActionChip(
                          backgroundColor: Colors.amber.shade100,
                          label: Text(
                            _availableTokens[i],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          onPressed: _checked
                              ? null
                              : () {
                                  setState(() {
                                    final chosen =
                                        _availableTokens.removeAt(i);
                                    _selectedTokens.add(chosen);
                                  });
                                },
                        );
                      }),
                    ),
                    if (_feedback != null) ...[
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _isCorrect
                              ? Colors.green.shade100
                              : (_checked
                                  ? Colors.red.shade50
                                  : Colors.orange.shade100),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _feedback!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: _isCorrect
                                ? Colors.green.shade900
                                : (_checked
                                    ? Colors.redAccent
                                    : Colors.orange.shade900),
                          ),
                        ),
                      ),
                      if (_checked && !_isCorrect) ...[
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          icon: Icon(
                            _idx + 1 < _questions.length
                                ? Icons.arrow_forward_rounded
                                : Icons.emoji_events_rounded,
                          ),
                          label: Text(
                            _idx + 1 < _questions.length
                                ? 'Next Question'
                                : 'See Final Score',
                          ),
                          onPressed: _advanceQuestion,
                        ),
                      ],
                    ],
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 12,
                      runSpacing: 10,
                      alignment: WrapAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          icon: const Icon(Icons.refresh),
                          label: const Text('Reset Words'),
                          onPressed: _checked
                              ? null
                              : () => setState(
                                    () => _loadQuestion(resetAttempts: false),
                                  ),
                        ),
                        FilledButton.icon(
                          icon: const Icon(Icons.check_circle),
                          label: const Text('Check Question ✓'),
                          onPressed: _checked || _selectedTokens.isEmpty
                              ? null
                              : _checkAnswer,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// GAME 1A-4: WORD SCRAMBLE
// ============================================================================
class Unit1AScrambledAnagramGameScreen extends StatefulWidget {
  final String studentName;
  final Color backgroundColor;
  final void Function(int score, int maxScore) onCompleted;

  const Unit1AScrambledAnagramGameScreen({
    super.key,
    required this.studentName,
    required this.backgroundColor,
    required this.onCompleted,
  });

  @override
  State<Unit1AScrambledAnagramGameScreen> createState() =>
      _Unit1AScrambledAnagramGameScreenState();
}

class _Unit1AScrambledAnagramGameScreenState
    extends State<Unit1AScrambledAnagramGameScreen> {
  static const List<Map<String, String>> _anagrams = [
    {
      'scrambled': 'h s i t r o y',
      'answer': 'history',
      'hint': 'School subject about great people and past events',
    },
    {
      'scrambled': 'p y h s c i s',
      'answer': 'physics',
      'hint': 'Science subject studying forces, light, and energy',
    },
    {
      'scrambled': 'p c i n c i',
      'answer': 'picnic',
      'hint': 'Outdoor meal eaten on a blanket in a park or by the sea',
    },
    {
      'scrambled': 'b e r a k f s a t',
      'answer': 'breakfast',
      'hint': 'The first meal of the day before going to school',
    },
    {
      'scrambled': 'v g e e t b a l s e',
      'answer': 'vegetables',
      'hint': 'Healthy garden foods such as carrots, cabbages, and beans',
    },
    {
      'scrambled': 'i g n r d e i e t n s',
      'answer': 'ingredients',
      'hint': 'All the food items you buy at the market to cook a dish',
    },
    {
      'scrambled': 'p r e f r o m n a c s e',
      'answer': 'performances',
      'hint': 'Singing and dancing shows organized on stage at school',
    },
    {
      'scrambled': 'e x r e c s i s e',
      'answer': 'exercises',
      'hint': 'Physical workouts someone does every evening to stay fit',
    },
  ];

  final TextEditingController _ctrl = TextEditingController();
  int _idx = 0;
  int _score = 0;
  int _wrongAttempts = 0;
  bool _checked = false;
  bool _correct = false;
  String? _feedback;
  Timer? _autoAdvanceTimer;

  void _cancelAutoAdvanceTimer() {
    _autoAdvanceTimer?.cancel();
    _autoAdvanceTimer = null;
  }

  @override
  void dispose() {
    _cancelAutoAdvanceTimer();
    _ctrl.dispose();
    super.dispose();
  }

  void _advanceItem() {
    _cancelAutoAdvanceTimer();
    if (_idx + 1 < _anagrams.length) {
      setState(() {
        _idx++;
        _wrongAttempts = 0;
        _checked = false;
        _correct = false;
        _feedback = null;
        _ctrl.clear();
      });
    } else {
      widget.onCompleted(_score, _anagrams.length);
      showCongratulationsBillboard(
        context: context,
        title: 'Word Scramble Complete!',
        studentName: widget.studentName,
        score: _score,
        total: _anagrams.length,
        subtitle:
            'Unscrambled all Unit 1A vocabulary words!',
        onPlayAgain: () {
          _cancelAutoAdvanceTimer();
          setState(() {
            _idx = 0;
            _score = 0;
            _wrongAttempts = 0;
            _checked = false;
            _correct = false;
            _feedback = null;
            _ctrl.clear();
          });
        },
        onDone: () => Navigator.pop(context),
      );
    }
  }

  void _submit() {
    if (_checked) return;
    _cancelAutoAdvanceTimer();
    final typed = _ctrl.text.trim().toLowerCase();
    if (typed.isEmpty) return;
    final right = _anagrams[_idx]['answer']!;
    final isOk = typed == right.toLowerCase();
    playAppSoundEffect(isOk ? 'correct' : 'wrong');

    if (isOk) {
      speakWordAloud(right);
      final firstAttempt = _wrongAttempts == 0;
      final expectedIdx = _idx;
      setState(() {
        if (firstAttempt) {
          _score++;
        }
        _checked = true;
        _correct = true;
        _feedback = firstAttempt
            ? '✓ Correct! "$right"'
            : '✓ Correct! (0 pts — 1st attempt only) "$right"';
      });
      _autoAdvanceTimer = Timer(_kUnit1CorrectAutoAdvanceDelay, () {
        if (!mounted || !_checked || !_correct || _idx != expectedIdx) return;
        _advanceItem();
      });
      return;
    }

    final nextWrong = _wrongAttempts + 1;
    if (nextWrong < _kUnit1MaxWrongAttempts) {
      setState(() {
        _wrongAttempts = nextWrong;
        _correct = false;
        _feedback = _unit1RetryBannerText(_wrongAttempts);
      });
      return;
    }

    speakWordAloud(right);
    setState(() {
      _wrongAttempts = nextWrong;
      _checked = true;
      _correct = false;
      _feedback = '✗ Answer: "$right"';
    });
  }

  @override
  Widget build(BuildContext context) {
    final item = _anagrams[_idx];
    final isNarrow = MediaQuery.sizeOf(context).width < 380;
    return Scaffold(
      backgroundColor: widget.backgroundColor,
      appBar: AppBar(
        title: Text(
          '1A Game 4: Word Scramble (${_idx + 1}/${_anagrams.length} • Score: $_score)',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isNarrow ? 10 : 16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: EdgeInsets.all(isNarrow ? 14 : 22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: isNarrow ? 12 : 18,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade900,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.center,
                        child: Text(
                          item['scrambled']!,
                          maxLines: 1,
                          softWrap: false,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: isNarrow ? 20 : 22,
                            fontWeight: FontWeight.w900,
                            color: Colors.amberAccent,
                            letterSpacing: 1.4,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Hint: ${item['hint']}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF475569),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 18),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final field = TextField(
                          controller: _ctrl,
                          autofocus: true,
                          readOnly: _checked,
                          decoration: const InputDecoration(
                            labelText: 'Type the unscrambled word',
                          ),
                          onSubmitted: (_) => _submit(),
                        );
                        final submitBtn = FilledButton.icon(
                          icon: const Icon(Icons.check),
                          label: const Text('Tick ✓'),
                          onPressed: _checked ? null : _submit,
                        );
                        if (constraints.maxWidth < 330) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              field,
                              const SizedBox(height: 10),
                              submitBtn,
                            ],
                          );
                        }
                        return Row(
                          children: [
                            Expanded(child: field),
                            const SizedBox(width: 10),
                            submitBtn,
                          ],
                        );
                      },
                    ),
                    if (_feedback != null) ...[
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: _correct
                              ? Colors.green.shade100
                              : (_checked
                                  ? Colors.red.shade50
                                  : Colors.orange.shade100),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _feedback!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: _correct
                                ? Colors.green.shade900
                                : (_checked
                                    ? Colors.red
                                    : Colors.orange.shade900),
                          ),
                        ),
                      ),
                      if (_checked && !_correct) ...[
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          icon: Icon(
                            _idx + 1 < _anagrams.length
                                ? Icons.arrow_forward_rounded
                                : Icons.emoji_events_rounded,
                          ),
                          label: Text(
                            _idx + 1 < _anagrams.length
                                ? 'Next Word'
                                : 'See Final Score',
                          ),
                          onPressed: _advanceItem,
                        ),
                      ],
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// GAME 1B-1: 3x3 GRAMMAR TIC-TAC-TOE (PDF Page 4 Activity 1)
// ============================================================================
class Unit1BTicTacToeGameScreen extends StatefulWidget {
  final String studentName;
  final Color backgroundColor;
  final void Function(int score, int maxScore) onCompleted;

  const Unit1BTicTacToeGameScreen({
    super.key,
    required this.studentName,
    required this.backgroundColor,
    required this.onCompleted,
  });

  @override
  State<Unit1BTicTacToeGameScreen> createState() =>
      _Unit1BTicTacToeGameScreenState();
}

class _Unit1BTicTacToeGameScreenState extends State<Unit1BTicTacToeGameScreen> {
  // Exact 3x3 grid from PDF Page 4 Activity 1!
  static const List<Map<String, dynamic>> _gridCells = [
    {
      'prompt': 'good at /\ngeography',
      'options': [
        'Tim is very good at geography.',
        'Tim is good geography at.',
        'Tim good at is geography.',
      ],
      'correct': 'Tim is very good at geography.',
    },
    {
      'prompt': 'mother /\nFrench',
      'options': [
        'My mother speaks French every day.',
        'My mother speak French every day.',
        'My mother speaking French.',
      ],
      'correct': 'My mother speaks French every day.',
    },
    {
      'prompt': 'brother /\ndo homework',
      'options': [
        'My brother does his homework every evening.',
        'My brother do his homework every evening.',
        'My brother doing homework.',
      ],
      'correct': 'My brother does his homework every evening.',
    },
    {
      'prompt': 'boring /\nscience',
      'options': [
        'He thinks science is boring.',
        'He think science boring is.',
        'Science are boring.',
      ],
      'correct': 'He thinks science is boring.',
    },
    {
      'prompt': 'favourite\ncolour / yellow',
      'options': [
        'My favourite colour is yellow.',
        'My favourite colour are yellow.',
        'Yellow my favourite colour.',
      ],
      'correct': 'My favourite colour is yellow.',
    },
    {
      'prompt': 'hate /\njogging',
      'options': [
        'I hate jogging in the afternoon.',
        'I hates jogging in the afternoon.',
        'I hate jog in the afternoon.',
      ],
      'correct': 'I hate jogging in the afternoon.',
    },
    {
      'prompt': 'grandpa /\nold',
      'options': [
        'My grandpa is 80 years old.',
        'My grandpa are 80 years old.',
        'My grandpa be old.',
      ],
      'correct': 'My grandpa is 80 years old.',
    },
    {
      'prompt': 'listen to music\n/ cousin',
      'options': [
        'My cousin listens to music every day.',
        'My cousin listen to music every day.',
        'My cousin listening to music.',
      ],
      'correct': 'My cousin listens to music every day.',
    },
    {
      'prompt': 'walk to school\n/ usually',
      'options': [
        'We usually walk to school together.',
        'We walks usually to school.',
        'We usually walking to school.',
      ],
      'correct': 'We usually walk to school together.',
    },
  ];

  late List<String> _board; // '', 'X', 'O', or '—' (locked after 3 wrong)
  late List<int> _cellWrongAttempts;
  bool _isXTurn = true;
  bool _vsComputer = true;
  int _correctSentencesCount = 0;
  String _statusText =
      'Tap any square on the 3×3 grid and choose the grammatically correct sentence to claim it!';

  @override
  void initState() {
    super.initState();
    _resetBoard();
  }

  void _resetBoard() {
    _board = List<String>.filled(9, '');
    _cellWrongAttempts = List<int>.filled(9, 0);
    _isXTurn = true;
    _correctSentencesCount = 0;
    _statusText =
        'Student A (X): Tap a square and make a grammatically correct sentence!';
  }

  String? _checkWinner() {
    const lines = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];
    for (final l in lines) {
      final a = _board[l[0]];
      if ((a == 'X' || a == 'O') &&
          a == _board[l[1]] &&
          a == _board[l[2]]) {
        return a;
      }
    }
    if (_board.every((cell) => cell.isNotEmpty)) return 'DRAW';
    return null;
  }

  Future<void> _onCellTapped(int index) async {
    if (_board[index].isNotEmpty || _checkWinner() != null) return;
    final cell = _gridCells[index];
    final options = List<String>.from(cell['options'] as List)..shuffle();
    final correctSentence = cell['correct'] as String;

    final chosen = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'Make a sentence: "${(cell['prompt'] as String).replaceAll('\n', ' ')}"',
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: options
                .map((opt) => Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(ctx, opt),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Text(opt, textAlign: TextAlign.center),
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),
        ),
      ),
    );

    if (chosen == null) return;
    if (chosen == correctSentence) {
      playAppSoundEffect('correct');
      speakWordAloud(correctSentence);
      final firstAttempt = _cellWrongAttempts[index] == 0;
      setState(() {
        _board[index] = _isXTurn ? 'X' : 'O';
        if (firstAttempt) {
          _correctSentencesCount++;
        }
        _statusText = firstAttempt
            ? '✓ Correct! "$correctSentence"'
            : '✓ Correct! (0 pts — 1st attempt only) "$correctSentence"';
      });

      final winner = _checkWinner();
      if (winner != null) {
        _finishGame(winner);
        return;
      }

      if (_vsComputer) {
        final emptyIndices = <int>[];
        for (int i = 0; i < 9; i++) {
          if (_board[i].isEmpty) emptyIndices.add(i);
        }
        if (emptyIndices.isNotEmpty) {
          await Future.delayed(const Duration(milliseconds: 450));
          if (!mounted) return;
          final compIdx = emptyIndices[Random().nextInt(emptyIndices.length)];
          setState(() {
            _board[compIdx] = 'O';
          });
          final w2 = _checkWinner();
          if (w2 != null) {
            _finishGame(w2);
          }
        }
      } else {
        setState(() {
          _isXTurn = !_isXTurn;
        });
      }
    } else {
      playAppSoundEffect('wrong');
      final nextWrong = _cellWrongAttempts[index] + 1;
      if (nextWrong < _kUnit1MaxWrongAttempts) {
        setState(() {
          _cellWrongAttempts[index] = nextWrong;
          _statusText = _unit1RetryBannerText(nextWrong);
        });
        return;
      }

      setState(() {
        _cellWrongAttempts[index] = nextWrong;
        _board[index] = '—';
        _statusText = '✗ Answer: "$correctSentence"';
        if (!_vsComputer) {
          _isXTurn = !_isXTurn;
        }
      });
      final winner = _checkWinner();
      if (winner != null) {
        _finishGame(winner);
      }
    }
  }

  void _finishGame(String winner) {
    final pts = _correctSentencesCount;
    final maxPts = max(_correctSentencesCount, 3);
    widget.onCompleted(pts, maxPts);
    showCongratulationsBillboard(
      context: context,
      title: winner == 'DRAW'
          ? 'Tic-Tac-Toe Draw!'
          : 'Player $winner Wins Tic-Tac-Toe!',
      studentName: widget.studentName,
      score: pts,
      total: maxPts,
      subtitle: 'Unit 1B Activity 1: 3×3 Grammar Tic-Tac-Toe Game',
      onPlayAgain: () => setState(_resetBoard),
      onDone: () => Navigator.pop(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.sizeOf(context).width < 380;
    final modeToggle = SegmentedButton<bool>(
      segments: const [
        ButtonSegment(value: true, label: Text('1 Player (vs AI)')),
        ButtonSegment(value: false, label: Text('2 Players (X vs O)')),
      ],
      selected: {_vsComputer},
      onSelectionChanged: (s) => setState(() {
        _vsComputer = s.first;
        _resetBoard();
      }),
    );

    return Scaffold(
      backgroundColor: widget.backgroundColor,
      appBar: AppBar(
        title: const Text(
          '1B Game 1: 3×3 Grammar Tic-Tac-Toe (PDF Page 4)',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isNarrow ? 10 : 16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: EdgeInsets.all(isNarrow ? 12 : 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: modeToggle,
                    ),
                    const SizedBox(height: 12),
                    Builder(
                      builder: (context) {
                        final isCorrect = _statusText.startsWith('✓');
                        final isWrong = _statusText.startsWith('✗');
                        final isRetry = isWrong && _statusText.contains('Attempt');
                        return Container(
                          padding: isCorrect || isWrong
                              ? const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8)
                              : EdgeInsets.zero,
                          decoration: isCorrect || isWrong
                              ? BoxDecoration(
                                  color: isCorrect
                                      ? Colors.green.shade100
                                      : (isRetry
                                          ? Colors.orange.shade100
                                          : Colors.red.shade50),
                                  borderRadius: BorderRadius.circular(10),
                                )
                              : null,
                          child: Text(
                            _statusText,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isCorrect
                                  ? Colors.green.shade900
                                  : (isRetry
                                      ? Colors.orange.shade900
                                      : (isWrong
                                          ? Colors.redAccent
                                          : Colors.indigo)),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 14),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final cellWidth = (constraints.maxWidth - 20) / 3;
                        final aspect = constraints.maxWidth < 330
                            ? 0.78
                            : (constraints.maxWidth < 460 ? 0.90 : 1.05);
                        final spacing = constraints.maxWidth < 330 ? 7.0 : 10.0;
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: spacing,
                            crossAxisSpacing: spacing,
                            childAspectRatio: aspect,
                          ),
                          itemCount: 9,
                          itemBuilder: (ctx, i) {
                            final mark = _board[i];
                            final prompt = _gridCells[i]['prompt'] as String;
                            return InkWell(
                              onTap: () => _onCellTapped(i),
                              borderRadius: BorderRadius.circular(14),
                              child: Container(
                                padding: EdgeInsets.all(cellWidth < 95 ? 5 : 8),
                                decoration: BoxDecoration(
                                  color: mark == 'X'
                                      ? Colors.indigo.shade100
                                      : mark == 'O'
                                          ? Colors.amber.shade100
                                          : mark == '—'
                                              ? Colors.red.shade50
                                              : const Color(0xFFF0FDF4),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: mark == '—'
                                        ? Colors.red.shade300
                                        : Colors.green.shade700,
                                    width: 2,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (mark.isNotEmpty)
                                      Text(
                                        mark,
                                        style: TextStyle(
                                          fontSize: cellWidth < 100 ? 22 : 32,
                                          height: 1.0,
                                          fontWeight: FontWeight.w900,
                                          color: mark == 'X'
                                              ? Colors.indigo.shade900
                                              : (mark == '—'
                                                  ? Colors.red.shade700
                                                  : Colors.orange.shade900),
                                        ),
                                      ),
                                    Flexible(
                                      child: Text(
                                        prompt,
                                        textAlign: TextAlign.center,
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: cellWidth < 100 ? 11 : 13,
                                          height: 1.15,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// GAME 1B-2: MOTHER'S DAY AROUND THE WORLD (Rajesh, Anna, Lina — Page 4 2B)
// ============================================================================
class Unit1BMothersDayQuizGameScreen extends StatefulWidget {
  final String studentName;
  final Color backgroundColor;
  final void Function(int score, int maxScore) onCompleted;

  const Unit1BMothersDayQuizGameScreen({
    super.key,
    required this.studentName,
    required this.backgroundColor,
    required this.onCompleted,
  });

  @override
  State<Unit1BMothersDayQuizGameScreen> createState() =>
      _Unit1BMothersDayQuizGameScreenState();
}

class _Unit1BMothersDayQuizGameScreenState
    extends State<Unit1BMothersDayQuizGameScreen> {
  static const List<Map<String, dynamic>> _questions = [
    {
      'q': 'Example: Who cooks a delicious meal for their mum on Mother\'s Day?',
      'valid': ['R (Rajesh)'],
      'note': 'Rajesh (India): "Then we cook them a delicious meal."',
    },
    {
      'q': '1. Who buys their mum cards and flowers? (Accepts R or A!)',
      'valid': ['R (Rajesh)', 'A (Anna)', 'Both R & A'],
      'note': 'Page 4 Answer #1: R / A (Both Rajesh and Anna give cards & flowers).',
    },
    {
      'q': '2. Who saves money with her brother to buy presents (favourite books) for their mum?',
      'valid': ['A (Anna)'],
      'note': 'Page 4 Answer #2: A (Anna from the UK).',
    },
    {
      'q': '3. Who performs (sings and dances) at school for their mothers?',
      'valid': ['L (Lina)'],
      'note': 'Page 4 Answer #3: L (Lina from Mexico).',
    },
    {
      'q': '4. Who goes to the cinema to watch a movie with their mum after dinner?',
      'valid': ['R (Rajesh)'],
      'note': 'Page 4 Answer #4: R (Rajesh from India).',
    },
    {
      'q': '5. Who makes special handmade cards for their mums in Mexico?',
      'valid': ['L (Lina)'],
      'note': 'Page 4 Answer #5: L (Lina from Mexico).',
    },
  ];

  int _idx = 0;
  int _score = 0;
  int _wrongAttempts = 0;
  bool _itemLocked = false;
  bool _isCorrectFeedback = false;
  String? _chosen;
  String? _feedback;
  Timer? _autoAdvanceTimer;

  void _cancelAutoAdvanceTimer() {
    _autoAdvanceTimer?.cancel();
    _autoAdvanceTimer = null;
  }

  @override
  void dispose() {
    _cancelAutoAdvanceTimer();
    super.dispose();
  }

  void _advanceQuestion() {
    _cancelAutoAdvanceTimer();
    if (_idx + 1 < _questions.length) {
      setState(() {
        _idx++;
        _wrongAttempts = 0;
        _itemLocked = false;
        _isCorrectFeedback = false;
        _chosen = null;
        _feedback = null;
      });
    } else {
      widget.onCompleted(_score, _questions.length);
      showCongratulationsBillboard(
        context: context,
        title: 'Mother\'s Day Reading Quiz Complete!',
        studentName: widget.studentName,
        score: _score,
        total: _questions.length,
        subtitle: 'Unit 1B Activity 2B: Rajesh (India), Anna (UK) & Lina (Mexico)',
        onPlayAgain: () {
          _cancelAutoAdvanceTimer();
          setState(() {
            _idx = 0;
            _score = 0;
            _wrongAttempts = 0;
            _itemLocked = false;
            _isCorrectFeedback = false;
            _chosen = null;
            _feedback = null;
          });
        },
        onDone: () => Navigator.pop(context),
      );
    }
  }

  void _pick(String choice) {
    if (_itemLocked) return;
    _cancelAutoAdvanceTimer();
    final validList = _questions[_idx]['valid'] as List<String>;
    final note = _questions[_idx]['note'] as String;
    final ok = validList.contains(choice);
    playAppSoundEffect(ok ? 'correct' : 'wrong');

    if (ok) {
      final firstAttempt = _wrongAttempts == 0;
      final expectedIdx = _idx;
      setState(() {
        if (firstAttempt) {
          _score++;
        }
        _chosen = choice;
        _itemLocked = true;
        _isCorrectFeedback = true;
        _feedback = firstAttempt
            ? '✓ Correct! $note'
            : '✓ Correct! (0 pts — 1st attempt only) $note';
      });
      _autoAdvanceTimer = Timer(_kUnit1CorrectAutoAdvanceDelay, () {
        if (!mounted ||
            !_itemLocked ||
            !_isCorrectFeedback ||
            _idx != expectedIdx) {
          return;
        }
        _advanceQuestion();
      });
      return;
    }

    final nextWrong = _wrongAttempts + 1;
    setState(() {
      _wrongAttempts = nextWrong;
      _chosen = choice;
      _isCorrectFeedback = false;
      if (nextWrong < _kUnit1MaxWrongAttempts) {
        _feedback = _unit1RetryBannerText(_wrongAttempts);
      } else {
        _itemLocked = true;
        _feedback = '✗ Answer: ${validList.join(' / ')} — $note';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final item = _questions[_idx];
    final validList = item['valid'] as List<String>;
    const choices = ['R (Rajesh)', 'A (Anna)', 'L (Lina)', 'Both R & A'];
    final isNarrow = MediaQuery.sizeOf(context).width < 380;

    return Scaffold(
      backgroundColor: widget.backgroundColor,
      appBar: AppBar(
        title: Text(
          '1B Game 2: Mother\'s Day R / A / L (${_idx + 1}/${_questions.length} • Score: $_score)',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isNarrow ? 10 : 16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: EdgeInsets.all(isNarrow ? 14 : 22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(isNarrow ? 14 : 18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF1F2),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.pink.shade200),
                      ),
                      child: Text(
                        item['q'] as String,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    LayoutBuilder(
                      builder: (context, constraints) => GridView.count(
                        crossAxisCount: constraints.maxWidth < 260 ? 1 : 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio:
                            constraints.maxWidth < 360 ? 1.85 : 2.5,
                        children: choices.map((c) {
                          Color bg = Colors.indigo.shade50;
                          if (_itemLocked) {
                            if (validList.contains(c)) {
                              bg = Colors.green.shade200;
                            } else if (c == _chosen) {
                              bg = Colors.red.shade200;
                            }
                          } else if (c == _chosen) {
                            bg = Colors.orange.shade100;
                          }
                          return InkWell(
                            onTap: () => _pick(c),
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: bg,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.indigo.shade200),
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  c,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 17,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    if (_feedback != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: _isCorrectFeedback
                              ? Colors.green.shade100
                              : (_itemLocked
                                  ? Colors.red.shade50
                                  : Colors.orange.shade100),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _feedback!,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _isCorrectFeedback
                                ? Colors.green.shade900
                                : (_itemLocked
                                    ? Colors.redAccent
                                    : Colors.orange.shade900),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      if (_itemLocked && !_isCorrectFeedback) ...[
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          icon: Icon(
                            _idx + 1 < _questions.length
                                ? Icons.arrow_forward_rounded
                                : Icons.emoji_events_rounded,
                          ),
                          label: Text(
                            _idx + 1 < _questions.length
                                ? 'Next Question'
                                : 'See Final Score',
                          ),
                          onPressed: _advanceQuestion,
                        ),
                      ],
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// GAME 1B-3: PRESENT SIMPLE VERB BLASTER
// ============================================================================
class Unit1BPresentSimpleVerbGameScreen extends StatefulWidget {
  final String studentName;
  final Color backgroundColor;
  final void Function(int score, int maxScore) onCompleted;

  const Unit1BPresentSimpleVerbGameScreen({
    super.key,
    required this.studentName,
    required this.backgroundColor,
    required this.onCompleted,
  });

  @override
  State<Unit1BPresentSimpleVerbGameScreen> createState() =>
      _Unit1BPresentSimpleVerbGameScreenState();
}

class _Unit1BPresentSimpleVerbGameScreenState
    extends State<Unit1BPresentSimpleVerbGameScreen> {
  static const List<Map<String, dynamic>> _items = [
    {
      'sentence':
          'Extension Rule 1: Indefinite singular pronouns (everyone, nobody, each student) take the _______ of the verb.',
      'options': ['s-form', 'base form'],
      'answer': 's-form',
    },
    {
      'sentence':
          'Extension Rule 2: Compound subjects joined by "and" (my sister and I, both teammates) take the _______ of the verb.',
      'options': ['s-form', 'base form'],
      'answer': 'base form',
    },
    {
      'sentence':
          '3. Every autumn, our neighbourhood library (organise / organises) a weekend book fair.',
      'options': ['organise', 'organises'],
      'answer': 'organises',
    },
    {
      'sentence':
          '4. Neither of my two cousins (prefer / prefers) studying in a noisy café.',
      'options': ['prefer', 'prefers'],
      'answer': 'prefers',
    },
    {
      'sentence':
          '5. Both the science teacher and her assistants (prepare / prepares) fresh lab notes.',
      'options': ['prepare', 'prepares'],
      'answer': 'prepare',
    },
    {
      'sentence':
          '6. Before an exam, Sokha always (rely / relies) on her handwritten summary cards.',
      'options': ['rely', 'relies'],
      'answer': 'relies',
    },
    {
      'sentence':
          '7. My uncle never (miss / misses) the evening weather forecast on the radio.',
      'options': ['miss', 'misses'],
      'answer': 'misses',
    },
    {
      'sentence':
          '8. Several volunteers at the community centre (teach / teaches) younger children chess.',
      'options': ['teach', 'teaches'],
      'answer': 'teach',
    },
  ];

  int _idx = 0;
  int _score = 0;
  int _wrongAttempts = 0;
  bool _itemLocked = false;
  bool _isCorrectFeedback = false;
  String? _selected;
  String? _feedback;
  Timer? _autoAdvanceTimer;

  void _cancelAutoAdvanceTimer() {
    _autoAdvanceTimer?.cancel();
    _autoAdvanceTimer = null;
  }

  @override
  void dispose() {
    _cancelAutoAdvanceTimer();
    super.dispose();
  }

  void _advanceQuestion() {
    _cancelAutoAdvanceTimer();
    if (_idx + 1 < _items.length) {
      setState(() {
        _idx++;
        _wrongAttempts = 0;
        _itemLocked = false;
        _isCorrectFeedback = false;
        _selected = null;
        _feedback = null;
      });
    } else {
      widget.onCompleted(_score, _items.length);
      showCongratulationsBillboard(
        context: context,
        title: 'Present Simple Verb Blaster Complete!',
        studentName: widget.studentName,
        score: _score,
        total: _items.length,
        subtitle: 'Unit 1B Grammar Extension: Present Simple',
        onPlayAgain: () {
          _cancelAutoAdvanceTimer();
          setState(() {
            _idx = 0;
            _score = 0;
            _wrongAttempts = 0;
            _itemLocked = false;
            _isCorrectFeedback = false;
            _selected = null;
            _feedback = null;
          });
        },
        onDone: () => Navigator.pop(context),
      );
    }
  }

  void _select(String opt) {
    if (_itemLocked) return;
    _cancelAutoAdvanceTimer();
    final right = _items[_idx]['answer'] as String;
    final ok = opt == right;
    playAppSoundEffect(ok ? 'correct' : 'wrong');
    speakWordAloud(opt);

    if (ok) {
      final firstAttempt = _wrongAttempts == 0;
      final expectedIdx = _idx;
      setState(() {
        if (firstAttempt) {
          _score++;
        }
        _selected = opt;
        _itemLocked = true;
        _isCorrectFeedback = true;
        _feedback = firstAttempt
            ? '✓ Correct! "$right"'
            : '✓ Correct! (0 pts — 1st attempt only) "$right"';
      });
      _autoAdvanceTimer = Timer(_kUnit1CorrectAutoAdvanceDelay, () {
        if (!mounted ||
            !_itemLocked ||
            !_isCorrectFeedback ||
            _idx != expectedIdx) {
          return;
        }
        _advanceQuestion();
      });
      return;
    }

    final nextWrong = _wrongAttempts + 1;
    setState(() {
      _wrongAttempts = nextWrong;
      _selected = opt;
      _isCorrectFeedback = false;
      if (nextWrong < _kUnit1MaxWrongAttempts) {
        _feedback = _unit1RetryBannerText(_wrongAttempts);
      } else {
        _itemLocked = true;
        _feedback = '✗ Correct verb: "$right"';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final item = _items[_idx];
    final opts = item['options'] as List<String>;
    final right = item['answer'] as String;
    final isNarrow = MediaQuery.sizeOf(context).width < 380;

    return Scaffold(
      backgroundColor: widget.backgroundColor,
      appBar: AppBar(
        title: Text(
          '1B Game 3: Present Simple Verbs (${_idx + 1}/${_items.length} • Score: $_score)',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isNarrow ? 10 : 16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: EdgeInsets.all(isNarrow ? 14 : 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Chip(
                        avatar: Icon(Icons.bolt_rounded, size: 16),
                        label: Text('Present Simple'),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(isNarrow ? 14 : 18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        item['sentence'] as String,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: opts.map((opt) {
                        Color bg = Colors.indigo.shade50;
                        if (_itemLocked) {
                          if (opt == right) {
                            bg = Colors.green.shade200;
                          } else if (opt == _selected) {
                            bg = Colors.red.shade200;
                          }
                        } else if (opt == _selected) {
                          bg = Colors.orange.shade100;
                        }
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: isNarrow ? 5.0 : 8.0,
                            ),
                            child: InkWell(
                              onTap: () => _select(opt),
                              borderRadius: BorderRadius.circular(14),
                              child: Container(
                                constraints: const BoxConstraints(minHeight: 64),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 10,
                                ),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: bg,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                      color: Colors.indigo.shade300, width: 2),
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    opt,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    if (_feedback != null) ...[
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: _isCorrectFeedback
                              ? Colors.green.shade100
                              : (_itemLocked
                                  ? Colors.red.shade50
                                  : Colors.orange.shade100),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _feedback!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: _isCorrectFeedback
                                ? Colors.green.shade900
                                : (_itemLocked
                                    ? Colors.redAccent
                                    : Colors.orange.shade900),
                          ),
                        ),
                      ),
                      if (_itemLocked && !_isCorrectFeedback) ...[
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          icon: Icon(
                            _idx + 1 < _items.length
                                ? Icons.arrow_forward_rounded
                                : Icons.emoji_events_rounded,
                          ),
                          label: Text(
                            _idx + 1 < _items.length
                                ? 'Next Question'
                                : 'See Final Score',
                          ),
                          onPressed: _advanceQuestion,
                        ),
                      ],
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// GAME 1B-4: /s/ - /z/ - /iz/ SOUND SORTER
// ============================================================================
class Unit1BSoundEndingSorterGameScreen extends StatefulWidget {
  final String studentName;
  final Color backgroundColor;
  final void Function(int score, int maxScore) onCompleted;

  const Unit1BSoundEndingSorterGameScreen({
    super.key,
    required this.studentName,
    required this.backgroundColor,
    required this.onCompleted,
  });

  @override
  State<Unit1BSoundEndingSorterGameScreen> createState() =>
      _Unit1BSoundEndingSorterGameScreenState();
}

class _Unit1BSoundEndingSorterGameScreenState
    extends State<Unit1BSoundEndingSorterGameScreen> {
  // 12 Present Simple 3rd-person singular verbs
  static const List<Map<String, String>> _words = [
    {'word': 'laughs', 'col': '/s/'},
    {'word': 'cooks', 'col': '/s/'},
    {'word': 'writes', 'col': '/s/'},
    {'word': 'helps', 'col': '/s/'},
    {'word': 'cleans', 'col': '/z/'},
    {'word': 'travels', 'col': '/z/'},
    {'word': 'arrives', 'col': '/z/'},
    {'word': 'studies', 'col': '/z/'},
    {'word': 'finishes', 'col': '/iz/'},
    {'word': 'teaches', 'col': '/iz/'},
    {'word': 'relaxes', 'col': '/iz/'},
    {'word': 'dances', 'col': '/iz/'},
  ];

  late List<Map<String, String>> _queue;
  int _idx = 0;
  int _score = 0;
  int _wrongAttempts = 0;
  bool _itemLocked = false;
  String? _feedback;
  bool _isCorrectFeedback = false;
  Timer? _autoAdvanceTimer;
  final Map<String, List<String>> _columns = {
    '/s/': [],
    '/z/': [],
    '/iz/': [],
  };

  @override
  void initState() {
    super.initState();
    _reset();
  }

  void _cancelAutoAdvanceTimer() {
    _autoAdvanceTimer?.cancel();
    _autoAdvanceTimer = null;
  }

  @override
  void dispose() {
    _cancelAutoAdvanceTimer();
    super.dispose();
  }

  void _reset() {
    _cancelAutoAdvanceTimer();
    _queue = List<Map<String, String>>.from(_words)..shuffle();
    _idx = 0;
    _score = 0;
    _wrongAttempts = 0;
    _itemLocked = false;
    _feedback = null;
    _isCorrectFeedback = false;
    for (final k in _columns.keys) {
      _columns[k]!.clear();
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      speakWordAloud(_queue.first['word']!);
    });
  }

  void _advanceItem() {
    _cancelAutoAdvanceTimer();
    if (_idx + 1 < _queue.length) {
      setState(() {
        _idx++;
        _wrongAttempts = 0;
        _itemLocked = false;
        _feedback = null;
        _isCorrectFeedback = false;
      });
      speakWordAloud(_queue[_idx]['word']!);
    } else {
      widget.onCompleted(_score, _queue.length);
      showCongratulationsBillboard(
        context: context,
        title: '/s/ - /z/ - /iz/ Sorter Complete!',
        studentName: widget.studentName,
        score: _score,
        total: _queue.length,
        subtitle: 'Unit 1B Vocabulary Extension: /s/, /z/, /iz/',
        onPlayAgain: () => setState(_reset),
        onDone: () => Navigator.pop(context),
      );
    }
  }

  void _chooseCol(String col) {
    if (_itemLocked) return;
    _cancelAutoAdvanceTimer();
    final item = _queue[_idx];
    final right = item['col']!;
    final ok = col == right;
    playAppSoundEffect(ok ? 'correct' : 'wrong');
    if (ok) {
      final firstAttempt = _wrongAttempts == 0;
      final expectedIdx = _idx;
      setState(() {
        if (firstAttempt) {
          _score++;
        }
        _itemLocked = true;
        _isCorrectFeedback = true;
        _columns[right]!.add(item['word']!);
        _feedback = firstAttempt
            ? '✓ Correct! "${item['word']}" ends with $right'
            : '✓ Correct! (0 pts — 1st attempt only) "${item['word']}" ends with $right';
      });
      _autoAdvanceTimer = Timer(_kUnit1CorrectAutoAdvanceDelay, () {
        if (!mounted ||
            !_itemLocked ||
            !_isCorrectFeedback ||
            _idx != expectedIdx) {
          return;
        }
        _advanceItem();
      });
      return;
    }

    final nextWrong = _wrongAttempts + 1;
    if (nextWrong < _kUnit1MaxWrongAttempts) {
      setState(() {
        _wrongAttempts = nextWrong;
        _isCorrectFeedback = false;
        _feedback = _unit1RetryBannerText(_wrongAttempts);
      });
      return;
    }

    setState(() {
      _wrongAttempts = nextWrong;
      _itemLocked = true;
      _isCorrectFeedback = false;
      _columns[right]!.add(item['word']!);
      _feedback = '✗ "${item['word']}" ends with $right!';
    });
  }

  @override
  Widget build(BuildContext context) {
    final current = _queue[_idx];
    final isNarrow = MediaQuery.sizeOf(context).width < 380;
    return Scaffold(
      backgroundColor: widget.backgroundColor,
      appBar: AppBar(
        title: Text(
          '1B Game 4: /s/ /z/ /iz/ Sorter (${_idx + 1}/${_queue.length} • Score: $_score)',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isNarrow ? 10 : 16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: EdgeInsets.all(isNarrow ? 14 : 22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Chip(
                        avatar: Icon(Icons.graphic_eq_rounded, size: 16),
                        label: Text('/s/ /z/ /ɪz/ Endings'),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: isNarrow ? 16 : 28,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade900,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                current['word']!,
                                style: const TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          IconButton(
                            icon: const Icon(Icons.volume_up,
                                color: Colors.amberAccent),
                            onPressed: () => speakWordAloud(current['word']!),
                          ),
                        ],
                      ),
                    ),
                    if (_feedback != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: _isCorrectFeedback
                              ? Colors.green.shade100
                              : (_itemLocked
                                  ? Colors.red.shade50
                                  : Colors.orange.shade100),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _feedback!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: _isCorrectFeedback
                                ? Colors.green.shade900
                                : (_itemLocked
                                    ? Colors.redAccent
                                    : Colors.orange.shade900),
                          ),
                        ),
                      ),
                      if (_itemLocked && !_isCorrectFeedback) ...[
                        const SizedBox(height: 10),
                        FilledButton.icon(
                          icon: Icon(
                            _idx + 1 < _queue.length
                                ? Icons.arrow_forward_rounded
                                : Icons.emoji_events_rounded,
                          ),
                          label: Text(
                            _idx + 1 < _queue.length
                                ? 'Next Word'
                                : 'See Final Score',
                          ),
                          onPressed: _advanceItem,
                        ),
                      ],
                    ],
                    const SizedBox(height: 18),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final stackCols = constraints.maxWidth < 380;
                        Widget buildSoundBucket(String col) {
                          final list = _columns[col]!;
                          return InkWell(
                            onTap: () => _chooseCol(col),
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              width: stackCols ? double.infinity : null,
                              constraints: BoxConstraints(
                                minHeight: stackCols ? 74 : 190,
                              ),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF0FDF4),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                    color: Colors.green.shade700, width: 2),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    col,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF14532D),
                                    ),
                                  ),
                                  const Divider(),
                                  if (stackCols)
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 4,
                                      alignment: WrapAlignment.center,
                                      children: list
                                          .map((w) => Text(
                                                w,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ))
                                          .toList(),
                                    )
                                  else
                                    ...list.map((w) => Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 3),
                                          child: Text(
                                            w,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        )),
                                ],
                              ),
                            ),
                          );
                        }

                        const cols = ['/s/', '/z/', '/iz/'];
                        if (stackCols) {
                          return Column(
                            children: [
                              for (int i = 0; i < cols.length; i++) ...[
                                if (i > 0) const SizedBox(height: 10),
                                buildSoundBucket(cols[i]),
                              ],
                            ],
                          );
                        }
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: cols.map((col) {
                            return Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 6.0),
                                child: buildSoundBucket(col),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// GAME 1A-5 & 1B-5: READ-ALONG TEXT VOICE ACCURACY TASK
// - Unit 1A: 2 Readings (Kosal & Lynn — PDF Page 2 Activity 3)
// - Unit 1B: 3 Readings (Rajesh, Anna & Lina — PDF Page 4 Section 2)
// Uses Online / Offline / Combined Voice Recognition to verify student reading
// accuracy in real time, highlighting matched words in green and awarding
// accuracy percentage (%) + points at the end of the reading task!
// ============================================================================
class ReadAlongPassageGameScreen extends StatefulWidget {
  final String unitId; // '1A' or '1B'
  final List<ReadAlongPassageModel> passages;
  final String studentName;
  final VoiceRecognitionMode voiceMode;
  final Color backgroundColor;
  final bool isTeacherEditable;
  final void Function(ReadAlongPassageModel updated)? onPassageEdited;
  final void Function(int pointsEarned, int maxPoints, int accuracyPercent,
      String passageTitle) onCompleted;

  const ReadAlongPassageGameScreen({
    super.key,
    required this.unitId,
    required this.passages,
    required this.studentName,
    required this.voiceMode,
    required this.backgroundColor,
    required this.isTeacherEditable,
    this.onPassageEdited,
    required this.onCompleted,
  });

  @override
  State<ReadAlongPassageGameScreen> createState() =>
      ReadAlongPassageGameScreenState();
}

class ReadAlongPassageGameScreenState
    extends State<ReadAlongPassageGameScreen> {
  static const int kReadAlongMaxPoints = 10;

  final stt.SpeechToText _speech = stt.SpeechToText();
  int _selectedPassageIdx = 0;
  late VoiceRecognitionMode _activeVoiceMode;
  late List<String> _displayWords;
  late List<String> _cleanTargetWords;
  late List<({int startWord, int endWord, String text})> _ttsSpans;
  late List<bool> _matchedFlags;
  int _activeCursor = 0;
  int _utteranceStartCursor = 0;
  List<bool> _utteranceStartFlags = [];
  List<String> _lastUtteranceTokens = [];
  bool _isListening = false;
  bool _keepListening = false;
  bool _restartingListen = false;
  bool _hasAutoFinished = false;
  Timer? _autoFinishTimer;
  bool _isPlayingTts = false;
  bool _isPausedTts = false;
  int _ttsSentenceCursor = 0;
  int? _ttsActiveWordIndex;
  Timer? _ttsWordHighlightTimer;
  int _ttsRunId = 0;
  String _lastHeardSnippet = '';
  final List<TapGestureRecognizer> _wordRecognizers = [];

  int get activeCursor => _activeCursor;
  int get matchedCount => _matchedCount;
  int get totalWordCount => _displayWords.length;
  int get accuracyPercent => _accuracyPercent;
  String get passageVoiceGender => _passageVoiceGender;
  List<bool> get matchedFlags => List<bool>.unmodifiable(_matchedFlags);

  @visibleForTesting
  void debugSimulateRecognizedSpeech(String text, {bool isFinal = false}) {
    _processRecognizedSpeech(text, isFinal: isFinal);
  }

  ReadAlongPassageModel get _currentPassage =>
      widget.passages[_selectedPassageIdx.clamp(0, widget.passages.length - 1)];

  String get _currentPassageTitle => _currentPassage.title;

  String get _currentPassageText => _currentPassage.passageText.trim();

  bool _manualOfflineSelected = false;

  @override
  void initState() {
    super.initState();
    _activeVoiceMode = normalizeVoiceMode(widget.voiceMode);
    _manualOfflineSelected = _activeVoiceMode == VoiceRecognitionMode.offline;
    _preparePassageTokens();
  }

  void _disposeWordRecognizers() {
    for (final recognizer in _wordRecognizers) {
      recognizer.dispose();
    }
    _wordRecognizers.clear();
  }

  @override
  void dispose() {
    _keepListening = false;
    _restartingListen = false;
    _autoFinishTimer?.cancel();
    _autoFinishTimer = null;
    _ttsRunId++;
    _ttsWordHighlightTimer?.cancel();
    _ttsWordHighlightTimer = null;
    _ttsActiveWordIndex = null;
    _isPlayingTts = false;
    _isPausedTts = false;
    _disposeWordRecognizers();
    _speech.stop();
    stopSpeakingAloud();
    super.dispose();
  }

  void _preparePassageTokens() {
    _autoFinishTimer?.cancel();
    _autoFinishTimer = null;
    _hasAutoFinished = false;
    _ttsWordHighlightTimer?.cancel();
    _ttsWordHighlightTimer = null;
    _ttsActiveWordIndex = null;
    _disposeWordRecognizers();
    final raw = _currentPassageText;
    final words = raw
        .split(RegExp(r'\s+'))
        .where((w) => w.trim().isNotEmpty)
        .toList();

    _displayWords = [];
    _cleanTargetWords = [];

    for (final w in words) {
      _displayWords.add(w);
      _cleanTargetWords.add(
        w.toLowerCase().replaceAll(RegExp(r"[^a-z0-9]"), ''),
      );
      _wordRecognizers.add(
        TapGestureRecognizer()
          ..onTap = () => speakWordAloud(w, voiceGender: _passageVoiceGender),
      );
    }

    // Build _ttsSpans directly from _displayWords tokens (<= 145 chars per sentence span,
    // without splitting after abbreviations like Dr., Mr., Mrs., Ms.) so spoken text
    // matches _displayWords 1-to-1 from word 0 to _displayWords.length - 1.
    _ttsSpans = [];
    if (_displayWords.isNotEmpty) {
      int spanStart = 0;
      final spanWords = <String>[];
      int currentLen = 0;
      final abbrevRegex = RegExp(
        r'^(mr|mrs|ms|dr|prof|st|e\.g|i\.e|p|vs)\.$',
        caseSensitive: false,
      );
      final sentenceEndRegex = RegExp(r'[.!?]["\u201D\u2019\)]*$');

      for (int i = 0; i < _displayWords.length; i++) {
        final w = _displayWords[i];
        if (spanWords.isNotEmpty && currentLen + 1 + w.length > 145) {
          _ttsSpans.add((
            startWord: spanStart,
            endWord: i - 1,
            text: spanWords.join(' '),
          ));
          spanWords.clear();
          currentLen = 0;
          spanStart = i;
        }
        spanWords.add(w);
        currentLen =
            spanWords.length == 1 ? w.length : currentLen + 1 + w.length;

        final endsSentence =
            sentenceEndRegex.hasMatch(w) && !abbrevRegex.hasMatch(w);
        if (endsSentence) {
          _ttsSpans.add((
            startWord: spanStart,
            endWord: i,
            text: spanWords.join(' '),
          ));
          spanWords.clear();
          currentLen = 0;
          spanStart = i + 1;
        }
      }
      if (spanWords.isNotEmpty) {
        _ttsSpans.add((
          startWord: spanStart,
          endWord: _displayWords.length - 1,
          text: spanWords.join(' '),
        ));
      }
    }

    _matchedFlags = List<bool>.filled(_displayWords.length, false);
    _activeCursor = 0;
    while (_activeCursor < _cleanTargetWords.length &&
        _cleanTargetWords[_activeCursor].isEmpty) {
      _matchedFlags[_activeCursor] = true;
      _activeCursor++;
    }
    _utteranceStartCursor = _activeCursor;
    _utteranceStartFlags = List<bool>.from(_matchedFlags);
    _lastUtteranceTokens = [];
    _isPlayingTts = false;
    _isPausedTts = false;
    _ttsSentenceCursor = 0;
    _lastHeardSnippet = '';
  }

  static int? _earliestMarkerIndex(String text, List<String> markers) {
    int? earliest;
    for (final m in markers) {
      final escaped = m.endsWith('.')
          ? '${RegExp.escape(m.substring(0, m.length - 1))}\\.'
          : '${RegExp.escape(m)}\\b';
      final match = RegExp('\\b$escaped').firstMatch(text);
      if (match != null && (earliest == null || match.start < earliest)) {
        earliest = match.start;
      }
    }
    return earliest;
  }

  String get _passageVoiceGender {
    if (widget.passages.isEmpty) return 'female';
    final p = widget.passages[
        _selectedPassageIdx.clamp(0, widget.passages.length - 1)];
    final charLower = p.characterName.toLowerCase();
    final header = '${p.characterName} ${p.title}'.toLowerCase();

    const femaleMarkers = [
      'lynn',
      'channy',
      'anna',
      'lina',
      'vicki',
      'leakhana',
      'pisey',
      'sarah',
      'liya',
      'ada',
      'sokha',
      'elizabeth',
      'christina',
      'jenny',
      'diana',
      'rose',
      'kate',
      'queen',
      'princess',
      'mother',
      'mum',
      'mom',
      'sister',
      'aunt',
      'grandmother',
      'girl',
      'woman',
      'women',
      'mrs.',
      'ms.',
    ];
    const maleMarkers = [
      'kosal',
      'tim',
      'rajesh',
      'richard',
      'somnang',
      'roth',
      'andy',
      'john',
      'tony',
      'paul',
      'panha',
      'dara',
      'vibol',
      'piseth',
      'bora',
      'einstein',
      'albert',
      'wright',
      'fleming',
      'florey',
      'lilienthal',
      'sihanouk',
      'bhavavarman',
      'suryavarman',
      'william',
      'king',
      'prince',
      'father',
      'dad',
      'brother',
      'uncle',
      'grandfather',
      'boy',
      'man',
      'men',
      'mr.',
    ];

    final earliestCharFemale = _earliestMarkerIndex(charLower, femaleMarkers);
    final earliestCharMale = _earliestMarkerIndex(charLower, maleMarkers);
    if (earliestCharMale != null &&
        (earliestCharFemale == null || earliestCharMale < earliestCharFemale)) {
      return 'male';
    }
    if (earliestCharFemale != null &&
        (earliestCharMale == null || earliestCharFemale < earliestCharMale)) {
      return 'female';
    }

    final earliestHeaderMale = _earliestMarkerIndex(header, maleMarkers);
    final earliestHeaderFemale = _earliestMarkerIndex(header, femaleMarkers);
    if (earliestHeaderMale != null &&
        (earliestHeaderFemale == null ||
            earliestHeaderMale < earliestHeaderFemale)) {
      return 'male';
    }
    if (earliestHeaderFemale != null &&
        (earliestHeaderMale == null ||
            earliestHeaderFemale < earliestHeaderMale)) {
      return 'female';
    }

    // Only treat body pronouns as a male biography signal when the header does
    // not describe a general guide, report, news article, or grammar summary.
    final isGeneralPassage = RegExp(
      r'\b(guide|guidebook|overview|facts|factsheet|article|report|news|examples|grammar|summary|reader|holiday|programme|narrator|reflection|warnings|drill|review|practice|explorer|encyclopedia|witness)\b',
    ).hasMatch(header);
    if (!isGeneralPassage) {
      final body = p.passageText.toLowerCase();
      final malePronouns = RegExp(r'\b(he|his|him|himself)\b')
          .allMatches(body)
          .length;
      final femalePronouns = RegExp(r'\b(she|her|hers|herself)\b')
          .allMatches(body)
          .length;
      if (malePronouns > femalePronouns &&
          malePronouns >= 3 &&
          femalePronouns == 0) {
        return 'male';
      }
    }

    // Default to female for female or general/unspecified passages.
    return 'female';
  }

  void _startTtsWordHighlightTimer(
    ({int startWord, int endWord, String text}) span,
    int runId,
  ) {
    _ttsWordHighlightTimer?.cancel();
    _ttsWordHighlightTimer = null;
    if (span.endWord <= span.startWord) return;

    final cumulativeMs = <int>[];
    int runningMs = 0;
    for (int wIdx = span.startWord; wIdx <= span.endWord; wIdx++) {
      final cleanLen = _cleanTargetWords[wIdx].length.clamp(1, 14);
      final rawWord = _displayWords[wIdx];
      final hasPausePunct = RegExp(r'[,;:—\-]$').hasMatch(rawWord);
      // Proportional to word length at ~320ms/word average
      final wordMs = (210 + cleanLen * 28 + (hasPausePunct ? 90 : 0))
              .clamp(240, 540) +
          (wIdx == span.startWord ? 100 : 0);
      runningMs += wordMs;
      cumulativeMs.add(runningMs);
    }

    final sw = Stopwatch()..start();
    _ttsWordHighlightTimer = Timer.periodic(
      const Duration(milliseconds: 45),
      (timer) {
        if (!mounted || !_isPlayingTts || _ttsRunId != runId) {
          timer.cancel();
          return;
        }
        final elapsed = sw.elapsedMilliseconds;
        int nextWordIdx = span.startWord;
        for (int offset = 0; offset < cumulativeMs.length; offset++) {
          if (elapsed >= cumulativeMs[offset]) {
            nextWordIdx = min(span.startWord + offset + 1, span.endWord);
          } else {
            break;
          }
        }
        if (_ttsActiveWordIndex != nextWordIdx) {
          setState(() {
            _ttsActiveWordIndex = nextWordIdx;
          });
        }
        if (nextWordIdx >= span.endWord) {
          timer.cancel();
        }
      },
    );
  }

  Future<void> _startOrResumeFullTextTts() async {
    if (_ttsSpans.isEmpty) return;
    if (_isListening || _keepListening) {
      _keepListening = false;
      _restartingListen = false;
      await _speech.stop();
    }
    if (!_isPausedTts || _ttsSentenceCursor >= _ttsSpans.length) {
      _ttsSentenceCursor = 0;
    }
    final runId = ++_ttsRunId;
    setState(() {
      _isListening = false;
      _isPlayingTts = true;
      _isPausedTts = false;
    });

    for (int i = _ttsSentenceCursor; i < _ttsSpans.length; i++) {
      if (!mounted || !_isPlayingTts || _ttsRunId != runId) return;
      final span = _ttsSpans[i];
      setState(() {
        _ttsSentenceCursor = i;
        _ttsActiveWordIndex = span.startWord;
      });
      _startTtsWordHighlightTimer(span, runId);
      final completed = await speakWordAloud(
        span.text,
        voiceGender: _passageVoiceGender,
        awaitCompletion: true,
      );
      _ttsWordHighlightTimer?.cancel();
      _ttsWordHighlightTimer = null;
      if (!mounted || !_isPlayingTts || _ttsRunId != runId || !completed) {
        return;
      }
      if (mounted && _ttsActiveWordIndex != span.endWord) {
        setState(() {
          _ttsActiveWordIndex = span.endWord;
        });
      }
    }

    if (mounted && _isPlayingTts && _ttsRunId == runId) {
      _ttsWordHighlightTimer?.cancel();
      _ttsWordHighlightTimer = null;
      setState(() {
        _isPlayingTts = false;
        _isPausedTts = false;
        _ttsSentenceCursor = 0;
        _ttsActiveWordIndex = null;
      });
    }
  }

  Future<void> _pauseFullTextTts() async {
    _ttsRunId++;
    _ttsWordHighlightTimer?.cancel();
    _ttsWordHighlightTimer = null;
    if (mounted) {
      setState(() {
        _isPlayingTts = false;
        _isPausedTts = true;
      });
    }
    await stopSpeakingAloud();
  }

  Future<void> _stopFullTextTts() async {
    _ttsRunId++;
    _ttsWordHighlightTimer?.cancel();
    _ttsWordHighlightTimer = null;
    if (mounted) {
      setState(() {
        _isPlayingTts = false;
        _isPausedTts = false;
        _ttsSentenceCursor = 0;
        _ttsActiveWordIndex = null;
      });
    }
    await stopSpeakingAloud();
  }

  int get _matchedCount => _matchedFlags.where((m) => m).length;

  int get _accuracyPercent {
    if (_displayWords.isEmpty) return 100;
    int scorableTotal = 0;
    int scorableMatched = 0;
    for (int i = 0; i < _displayWords.length; i++) {
      if (_isExceptionProperName(i)) continue;
      if (i < _cleanTargetWords.length && _cleanTargetWords[i].isEmpty) {
        continue;
      }
      scorableTotal++;
      if (i < _matchedFlags.length && _matchedFlags[i]) {
        scorableMatched++;
      }
    }
    if (scorableTotal == 0) {
      return _matchedCount >= _displayWords.length ? 100 : 0;
    }
    if (scorableMatched == 0) return 0;
    if (scorableMatched >= scorableTotal) return 100;
    return ((scorableMatched / scorableTotal) * 100).round().clamp(0, 100);
  }

  int get _pointsEarned => computePointsForAccuracy(_accuracyPercent);

  @visibleForTesting
  static int computePointsForAccuracy(int pct) {
    if (pct <= 0) return 0;
    return ((pct / 100.0) * kReadAlongMaxPoints)
        .round()
        .clamp(1, kReadAlongMaxPoints);
  }

  @visibleForTesting
  int get earnedPointsForTest => _pointsEarned;

  static const Map<String, List<String>> _contractionExpansions = {
    'im': ['i', 'am'],
    'names': ['name', 'is'],
    'cant': ['can', 'not'],
    'cannot': ['can', 'not'],
    'didnt': ['did', 'not'],
    'dont': ['do', 'not'],
    'doesnt': ['does', 'not'],
    'isnt': ['is', 'not'],
    'arent': ['are', 'not'],
    'wasnt': ['was', 'not'],
    'werent': ['were', 'not'],
    'wont': ['will', 'not'],
    'havent': ['have', 'not'],
    'hasnt': ['has', 'not'],
    'hadnt': ['had', 'not'],
    'couldnt': ['could', 'not'],
    'shouldnt': ['should', 'not'],
    'wouldnt': ['would', 'not'],
    'its': ['it', 'is'],
    'theres': ['there', 'is'],
    'heres': ['here', 'is'],
    'hes': ['he', 'is'],
    'shes': ['she', 'is'],
    'thats': ['that', 'is'],
    'whats': ['what', 'is'],
    'whos': ['who', 'is'],
    'wheres': ['where', 'is'],
    'hows': ['how', 'is'],
    'lets': ['let', 'us'],
    'youre': ['you', 'are'],
    'youll': ['you', 'will'],
    'youve': ['you', 'have'],
    'were': ['we', 'are'],
    'well': ['we', 'will'],
    'theyre': ['they', 'are'],
    'ive': ['i', 'have'],
    'ill': ['i', 'will'],
    'id': ['i', 'would'],
  };

  bool _wordsMatch(String spokenWord, String targetClean) {
    if (spokenWord.isEmpty || targetClean.isEmpty) return false;
    if (spokenWord == targetClean) return true;
    // Handle British/American spelling, character names, Cambodian places/terms, contractions, and common speech-engine homophones
    const eq = {
      'high': 'hi',
      'hey': 'hi',
      'he': 'hi',
      'hi': 'hi',
      'hallo': 'hello',
      'hella': 'hello',
      'hello': 'hello',
      'team': 'tim',
      'tin': 'tim',
      'jim': 'tim',
      'kim': 'tim',
      'tim': 'tim',
      'kosol': 'kosal',
      'cosal': 'kosal',
      'kusal': 'kosal',
      'kasal': 'kosal',
      'coastal': 'kosal',
      'castle': 'kosal',
      'causal': 'kosal',
      'council': 'kosal',
      'consul': 'kosal',
      'console': 'kosal',
      'colossal': 'kosal',
      'fossil': 'kosal',
      'postal': 'kosal',
      'hostel': 'kosal',
      'russell': 'kosal',
      'closer': 'kosal',
      'carol': 'kosal',
      'carl': 'kosal',
      'cole': 'kosal',
      'coal': 'kosal',
      'callsal': 'kosal',
      'kosa': 'kosal',
      'kosaal': 'kosal',
      'aksar': 'kosal',
      'kursaal': 'kosal',
      'kosher': 'kosal',
      'cause': 'kosal',
      'lin': 'lynn',
      'lyn': 'lynn',
      'line': 'lynn',
      'lean': 'lynn',
      'leen': 'lynn',
      'lim': 'lynn',
      'limb': 'lynn',
      'flynn': 'lynn',
      'glen': 'lynn',
      // Unit 1B–35 character names & Western/scientific proper names
      'rajes': 'rajesh',
      'raj': 'rajesh',
      'rajish': 'rajesh',
      'rogesh': 'rajesh',
      'rajesh': 'rajesh',
      'ana': 'anna',
      'hannah': 'anna',
      'ann': 'anna',
      'anna': 'anna',
      'lena': 'lina',
      'leena': 'lina',
      'linna': 'lina',
      'lino': 'lina',
      'lina': 'lina',
      'vicky': 'vicki',
      'vickie': 'vicki',
      'vikki': 'vicki',
      'viki': 'vicki',
      'vicki': 'vicki',
      'chani': 'channy',
      'chany': 'channy',
      'channi': 'channy',
      'channie': 'channy',
      'shanny': 'channy',
      'charny': 'channy',
      'channy': 'channy',
      'leakhena': 'leakhana',
      'leakhna': 'leakhana',
      'lakhena': 'leakhana',
      'lakhana': 'leakhana',
      'leakhona': 'leakhana',
      'leekana': 'leakhana',
      'likana': 'leakhana',
      'leanna': 'leakhana',
      'leakhana': 'leakhana',
      'somnong': 'somnang',
      'samnang': 'somnang',
      'samnong': 'somnang',
      'somnan': 'somnang',
      'somnam': 'somnang',
      'somnak': 'somnang',
      'sonang': 'somnang',
      'someone': 'somnang',
      'somnang': 'somnang',
      'pisay': 'pisey',
      'pisei': 'pisey',
      'picy': 'pisey',
      'pisy': 'pisey',
      'peasey': 'pisey',
      'bisei': 'pisey',
      'pc': 'pisey',
      'pisey': 'pisey',
      'rot': 'roth',
      'ross': 'roth',
      'rod': 'roth',
      'wroth': 'roth',
      'wrath': 'roth',
      'roth': 'roth',
      'soka': 'sokha',
      'sokka': 'sokha',
      'sohka': 'sokha',
      'soca': 'sokha',
      'sukha': 'sokha',
      'socka': 'sokha',
      'saukha': 'sokha',
      'soccer': 'sokha',
      'sokha': 'sokha',
      'panya': 'panha',
      'pana': 'panha',
      'panaha': 'panha',
      'panna': 'panha',
      'banha': 'panha',
      'banya': 'panha',
      'panhar': 'panha',
      'panha': 'panha',
      'lia': 'liya',
      'leah': 'liya',
      'leia': 'liya',
      'liyah': 'liya',
      'lya': 'liya',
      'leeya': 'liya',
      'liar': 'liya',
      'liya': 'liya',
      'richerd': 'richard',
      'ritchard': 'richard',
      'richard': 'richard',
      'sara': 'sarah',
      'sarah': 'sarah',
      'andi': 'andy',
      'andie': 'andy',
      'andy': 'andy',
      'pall': 'paul',
      'pawl': 'paul',
      'paul': 'paul',
      'toni': 'tony',
      'toney': 'tony',
      'tonie': 'tony',
      'tony': 'tony',
      'jon': 'john',
      'john': 'john',
      'jennie': 'jenny',
      'jenny': 'jenny',
      'dianna': 'diana',
      'deanna': 'diana',
      'diana': 'diana',
      'sammi': 'sammy',
      'sammie': 'sammy',
      'sammy': 'sammy',
      'piset': 'piseth',
      'pisit': 'piseth',
      'peseth': 'piseth',
      'pisat': 'piseth',
      'piseth': 'piseth',
      'dora': 'dara',
      'darra': 'dara',
      'darah': 'dara',
      'dara': 'dara',
      'peach': 'pich',
      'pitch': 'pich',
      'petch': 'pich',
      'pich': 'pich',
      'teary': 'theary',
      'thary': 'theary',
      'tiary': 'theary',
      'theary': 'theary',
      'sock': 'sok',
      'sok': 'sok',
      'aida': 'ada',
      'ayda': 'ada',
      'ada': 'ada',
      'loveles': 'lovelace',
      'loveliss': 'lovelace',
      'lovelace': 'lovelace',
      'babbidge': 'babbage',
      'babage': 'babbage',
      'babbage': 'babbage',
      'biron': 'byron',
      'byren': 'byron',
      'byron': 'byron',
      'dickins': 'dickens',
      'dickens': 'dickens',
      'einstien': 'einstein',
      'insteine': 'einstein',
      'einestein': 'einstein',
      'einstein': 'einstein',
      'alburt': 'albert',
      'albert': 'albert',
      'wright': 'right',
      'write': 'right',
      'right': 'right',
      'auto': 'otto',
      'otto': 'otto',
      'lillienthal': 'lilienthal',
      'lilianthal': 'lilienthal',
      'liliental': 'lilienthal',
      'lilienthall': 'lilienthal',
      'lilliental': 'lilienthal',
      'lillianthal': 'lilienthal',
      'lilienthal': 'lilienthal',
      'flori': 'florey',
      'flory': 'florey',
      'flurry': 'florey',
      'florrie': 'florey',
      'flora': 'florey',
      'florey': 'florey',
      'flemming': 'fleming',
      'flaming': 'fleming',
      'phlegming': 'fleming',
      'flemin': 'fleming',
      'fleming': 'fleming',
      'bens': 'benz',
      'benz': 'benz',
      'eddison': 'edison',
      'edison': 'edison',
      'kellog': 'kellogg',
      'kelogg': 'kellogg',
      'kellogg': 'kellogg',
      'mcvicar': 'mcvicker',
      'macvicker': 'mcvicker',
      'mcvicker': 'mcvicker',
      'zufal': 'zufall',
      'zoofall': 'zufall',
      'zufall': 'zufall',
      'crumb': 'crum',
      'crum': 'crum',
      'elisabeth': 'elizabeth',
      'elizabeth': 'elizabeth',
      'cristina': 'christina',
      'kristina': 'christina',
      'christina': 'christina',
      'gustav': 'gustave',
      'gustave': 'gustave',
      'eyefull': 'eiffel',
      'ifel': 'eiffel',
      'efel': 'eiffel',
      'eiffel': 'eiffel',
      // Cambodian historical figures, places & cultural terms
      'sihanuk': 'sihanouk',
      'sihanook': 'sihanouk',
      'sihanok': 'sihanouk',
      'seehanouk': 'sihanouk',
      'sihannouk': 'sihanouk',
      'sinuk': 'sihanouk',
      'sihanouk': 'sihanouk',
      'narodom': 'norodom',
      'norodum': 'norodom',
      'norodom': 'norodom',
      'monineat': 'monineath',
      'monineth': 'monineath',
      'moninith': 'monineath',
      'moninead': 'monineath',
      'monique': 'monineath',
      'monika': 'monineath',
      'monica': 'monineath',
      'monineath': 'monineath',
      'bavavarman': 'bhavavarman',
      'bavavaman': 'bhavavarman',
      'bhavavarmin': 'bhavavarman',
      'bavaman': 'bhavavarman',
      'bhava': 'bhavavarman',
      'bhavavarman': 'bhavavarman',
      'suryavaman': 'suryavarman',
      'suryavarmin': 'suryavarman',
      'suriyavarman': 'suryavarman',
      'suryavarman': 'suryavarman',
      'mahendravaman': 'mahendravarman',
      'mahendravarmin': 'mahendravarman',
      'mahendravarman': 'mahendravarman',
      'mondolkiri': 'mondulkiri',
      'mundulkiri': 'mondulkiri',
      'mondulkiry': 'mondulkiri',
      'modulkiri': 'mondulkiri',
      'mondul': 'mondulkiri',
      'mondol': 'mondulkiri',
      'mondulkiri': 'mondulkiri',
      'batambang': 'battambang',
      'battambong': 'battambang',
      'batambong': 'battambang',
      'baddambang': 'battambang',
      'batombang': 'battambang',
      'bottambang': 'battambang',
      'battambang': 'battambang',
      'kampongchhnang': 'kompongchhnang',
      'kampongchnang': 'kompongchhnang',
      'kompongchnang': 'kompongchhnang',
      'kampongchhang': 'kompongchhnang',
      'kampongchhanang': 'kompongchhnang',
      'kompongchhnang': 'kompongchhnang',
      'kampong': 'kompong',
      'kompong': 'kompong',
      'kampat': 'kampot',
      'kompot': 'kampot',
      'cambot': 'kampot',
      'campot': 'kampot',
      'kampot': 'kampot',
      'pnom': 'phnom',
      'penom': 'phnom',
      'phenom': 'phnom',
      'phnom': 'phnom',
      'penn': 'penh',
      'penh': 'penh',
      'siam': 'siem',
      'seam': 'siem',
      'seem': 'siem',
      'siem': 'siem',
      'reep': 'reap',
      'reap': 'reap',
      'pray': 'prey',
      'prey': 'prey',
      'ving': 'veng',
      'veng': 'veng',
      'tonlay': 'tonle',
      'tonley': 'tonle',
      'tonli': 'tonle',
      'tolly': 'tonle',
      'tonle': 'tonle',
      'sop': 'sap',
      'sob': 'sap',
      'sap': 'sap',
      'mekon': 'mekong',
      'maekong': 'mekong',
      'maykong': 'mekong',
      'macon': 'mekong',
      'mekong': 'mekong',
      'chum': 'pchum',
      'pachum': 'pchum',
      'pchom': 'pchum',
      'pchun': 'pchum',
      'phchum': 'pchum',
      'bchum': 'pchum',
      'jhum': 'pchum',
      'pchum': 'pchum',
      'funon': 'funan',
      'phunan': 'funan',
      'foonan': 'funan',
      'funam': 'funan',
      'fuman': 'funan',
      'funan': 'funan',
      'funaneese': 'funanese',
      'funanese': 'funanese',
      'chenlah': 'chenla',
      'chenlar': 'chenla',
      'chenlaa': 'chenla',
      'chanla': 'chenla',
      'shenla': 'chenla',
      'chella': 'chenla',
      'chenna': 'chenla',
      'chenla': 'chenla',
      'bayong': 'bayon',
      'bayonne': 'bayon',
      'beyond': 'bayon',
      'bayan': 'bayon',
      'bayen': 'bayon',
      'bayoon': 'bayon',
      'bayon': 'bayon',
      'ankor': 'angkor',
      'angko': 'angkor',
      'anko': 'angkor',
      'encore': 'angkor',
      'anchor': 'angkor',
      'angkar': 'angkor',
      'angkor': 'angkor',
      'prasath': 'prasat',
      'prasad': 'prasat',
      'prasaat': 'prasat',
      'prasat': 'prasat',
      'watt': 'wat',
      'what': 'wat',
      'wat': 'wat',
      'kepp': 'kep',
      'keb': 'kep',
      'cep': 'kep',
      'kep': 'kep',
      'khmai': 'khmer',
      'khmere': 'khmer',
      'kmer': 'khmer',
      'khmar': 'khmer',
      'camair': 'khmer',
      'kameer': 'khmer',
      'khmer': 'khmer',
      'somah': 'soma',
      'soma': 'soma',
      'tien': 'tean',
      'tian': 'tean',
      'tean': 'tean',
      'nak': 'neak',
      'neak': 'neak',
      'nang': 'neang',
      'niang': 'neang',
      'neang': 'neang',
      'naroeun': 'nareoun',
      'naroun': 'nareoun',
      'nareun': 'nareoun',
      'nareon': 'nareoun',
      'nareoun': 'nareoun',
      'yak': 'yeak',
      'yeak': 'yeak',
      'laom': 'loam',
      'lom': 'loam',
      'loam': 'loam',
      'spue': 'speu',
      'spu': 'speu',
      'spoeu': 'speu',
      'spew': 'speu',
      'speu': 'speu',
      'shiva': 'siva',
      'siva': 'siva',
      'shivism': 'shaivism',
      'shaivism': 'shaivism',
      'mahajana': 'mahayana',
      'mahayana': 'mahayana',
      'buddism': 'buddhism',
      'budhism': 'buddhism',
      'buddhism': 'buddhism',
      'baray': 'barays',
      'barais': 'barays',
      'barai': 'barays',
      'barays': 'barays',
      'tooktook': 'tuktuk',
      'tuktuk': 'tuktuk',
      // World landmarks, science & key terms across Units 1B–35
      'coliseum': 'colosseum',
      'coloseum': 'colosseum',
      'colosseum': 'colosseum',
      'birch': 'burj',
      'burch': 'burj',
      'burge': 'burj',
      'burj': 'burj',
      'califa': 'khalifa',
      'kalifa': 'khalifa',
      'khalifa': 'khalifa',
      'tage': 'taj',
      'taj': 'taj',
      'mahall': 'mahal',
      'mehal': 'mahal',
      'mahal': 'mahal',
      'faros': 'pharaohs',
      'pharaos': 'pharaohs',
      'pharaohs': 'pharaohs',
      'vesuvias': 'vesuvius',
      'visuvius': 'vesuvius',
      'vesuvius': 'vesuvius',
      'himalaya': 'himalayas',
      'himalayas': 'himalayas',
      'sherpah': 'sherpa',
      'sharpa': 'sherpa',
      'sherpa': 'sherpa',
      'centori': 'centauri',
      'centauri': 'centauri',
      'saharah': 'sahara',
      'sahara': 'sahara',
      'antartic': 'antarctic',
      'antarctic': 'antarctic',
      'antartica': 'antarctica',
      'antarctica': 'antarctica',
      'oceana': 'oceania',
      'oseania': 'oceania',
      'oceania': 'oceania',
      'montesori': 'montessori',
      'montisori': 'montessori',
      'montessori': 'montessori',
      'yetti': 'yeti',
      'yeddy': 'yeti',
      'yeti': 'yeti',
      'penicilin': 'penicillin',
      'penecillin': 'penicillin',
      'penicillin': 'penicillin',
      'playdough': 'playdoh',
      'playdoh': 'playdoh',
      'oxigen': 'oxygen',
      'oxygen': 'oxygen',
      'celcius': 'celsius',
      'celsious': 'celsius',
      'celsius': 'celsius',
      'cygon': 'saigon',
      'saigon': 'saigon',
      'hayti': 'haiti',
      'haiti': 'haiti',
      'lock': 'loch',
      'loch': 'loch',
      // British vs American & irregular spellings
      'favourite': 'favorite',
      'favorite': 'favorite',
      'math': 'maths',
      'maths': 'maths',
      'mass': 'maths',
      'mats': 'maths',
      'color': 'colour',
      'colour': 'colour',
      'colorful': 'colourful',
      'colourful': 'colourful',
      'coloring': 'colouring',
      'colouring': 'colouring',
      'flavors': 'flavours',
      'flavours': 'flavours',
      'honor': 'honour',
      'honour': 'honour',
      'neighbor': 'neighbour',
      'neighbour': 'neighbour',
      'neighbors': 'neighbours',
      'neighbours': 'neighbours',
      'center': 'centre',
      'centre': 'centre',
      'theater': 'theatre',
      'theatre': 'theatre',
      'amphitheater': 'amphitheatre',
      'amphitheatre': 'amphitheatre',
      'kilometer': 'kilometre',
      'kilometre': 'kilometre',
      'kilometers': 'kilometres',
      'kilometres': 'kilometres',
      'meter': 'metre',
      'metre': 'metre',
      'meters': 'metres',
      'metres': 'metres',
      'mold': 'mould',
      'mould': 'mould',
      'learned': 'learnt',
      'learnt': 'learnt',
      'practice': 'practise',
      'practise': 'practise',
      'program': 'programme',
      'programme': 'programme',
      'recognize': 'recognise',
      'recognise': 'recognise',
      'recognizable': 'recognisable',
      'recognisable': 'recognisable',
      'civilization': 'civilisation',
      'civilisation': 'civilisation',
      'traveling': 'travelling',
      'travelling': 'travelling',
      'traveled': 'travelled',
      'travelled': 'travelled',
      'mom': 'mum',
      'mum': 'mum',
      'maam': 'mum',
      'moms': 'mums',
      'mums': 'mums',
      'organise': 'organize',
      'organises': 'organizes',
      'cannot': 'cant',
      'cant': 'cant',
      'grill': 'grilled',
      'squids': 'squid',
      'sweet': 'squid',
      'chest': 'chess',
      'passed': 'past',
      'too': 'to',
      'two': 'to',
      '2': 'to',
      'to': 'to',
      'four': 'for',
      '4': 'for',
      'for': 'for',
      'hour': 'our',
      'our': 'our',
      'their': 'there',
      'theyre': 'there',
      'there': 'there',
      'im': 'im',
      '1': 'one',
      '3': 'three',
      '5': 'five',
      '6': 'six',
      '7': 'seven',
      '8': 'eight',
      '9': 'nine',
      '10': 'ten',
      '11': 'eleven',
      '12': 'twelve',
      '13': 'thirteen',
      '14': 'fourteen',
      '15': 'fifteen',
      '16': 'sixteen',
      '17': 'seventeen',
      '18': 'eighteen',
      '22': 'twentytwo',
      '25': 'twentyfive',
      '40': 'forty',
      '70': 'seventy',
      '80': 'eighty',
      '90': 'ninety',
      '100': 'hundred',
      '1st': 'first',
      '2nd': 'second',
      '3rd': 'third',
      '6th': 'sixth',
      '7th': 'seventh',
      '12th': 'twelfth',
    };
    final normSpoken = eq[spokenWord] ?? spokenWord;
    final normTarget = eq[targetClean] ?? targetClean;
    if (normSpoken == normTarget) return true;
    // Unreleased /t/ in "can't play" -> STT often transcribes "can"
    if (targetClean == 'cant' && spokenWord == 'can') return true;
    // 3+ letter words differing only by trailing -s or -d
    if (normSpoken.length >= 3 &&
        normTarget.length >= 3 &&
        (normSpoken == '${normTarget}s' ||
            normTarget == '${normSpoken}s' ||
            normSpoken == '${normTarget}d' ||
            normTarget == '${normSpoken}d')) {
      return true;
    }
    final minLen = min(normSpoken.length, normTarget.length);
    if (minLen >= 7 && _levenshtein(normSpoken, normTarget) <= 2) {
      return true;
    }
    if (minLen >= 4 && _levenshtein(normSpoken, normTarget) <= 1) {
      return true;
    }
    return false;
  }

  bool _twoSpokenMatchTarget(
    String spoken1,
    String spoken2,
    String targetClean,
  ) {
    final parts = _contractionExpansions[targetClean];
    if (parts != null &&
        parts.length == 2 &&
        _wordsMatch(spoken1, parts[0]) &&
        _wordsMatch(spoken2, parts[1])) {
      return true;
    }
    if (targetClean == 'kosal' &&
        ((spoken1 == 'cause' && (spoken2 == 'all' || spoken2 == 'so')) ||
            (spoken1 == 'call' &&
                (spoken2 == 'saul' || spoken2 == 'sal' || spoken2 == 'so')) ||
            (spoken1 == 'co' && (spoken2 == 'sal' || spoken2 == 'sol')) ||
            (spoken1 == 'go' && (spoken2 == 'so' || spoken2 == 'sol')))) {
      return true;
    }
    // Also match compound words or names split into 2 tokens by STT (e.g. "co"+"sal" -> "kosal", "foot"+"ball" -> "football")
    if (targetClean.length >= 5 &&
        spoken1.length >= 2 &&
        spoken2.length >= 2 &&
        !_wordsMatch(spoken1, targetClean) &&
        !_wordsMatch(spoken2, targetClean) &&
        _wordsMatch('$spoken1$spoken2', targetClean)) {
      return true;
    }
    return false;
  }

  bool _oneSpokenMatchesTwoTargets(String spoken, int targetIdx) {
    if (targetIdx + 1 >= _cleanTargetWords.length) return false;
    final t1 = _cleanTargetWords[targetIdx];
    final t2 = _cleanTargetWords[targetIdx + 1];
    final parts = _contractionExpansions[spoken];
    if (parts != null &&
        parts.length == 2 &&
        _wordsMatch(parts[0], t1) &&
        _wordsMatch(parts[1], t2)) {
      return true;
    }
    if (spoken.length >= 4 &&
        t1.length >= 2 &&
        t2.length >= 2 &&
        !_wordsMatch(spoken, t1) &&
        spoken == '$t1$t2') {
      return true;
    }
    return false;
  }

  int _levenshtein(String s1, String s2) {
    final dp = List.generate(
      s1.length + 1,
      (_) => List<int>.filled(s2.length + 1, 0),
    );
    for (int i = 0; i <= s1.length; i++) {
      dp[i][0] = i;
    }
    for (int j = 0; j <= s2.length; j++) {
      dp[0][j] = j;
    }
    for (int i = 1; i <= s1.length; i++) {
      for (int j = 1; j <= s2.length; j++) {
        final cost = s1[i - 1] == s2[j - 1] ? 0 : 1;
        dp[i][j] = [
          dp[i - 1][j] + 1,
          dp[i][j - 1] + 1,
          dp[i - 1][j - 1] + cost,
        ].reduce((a, b) => a < b ? a : b);
      }
    }
    return dp[s1.length][s2.length];
  }

  void _commitCurrentProgress() {
    // Progress is already committed in _matchedFlags and _activeCursor.
  }

  /// Known Cambodian and foreign proper names, places, nationalities, and
  /// cultural terms that are treated as pronunciation exceptions so students
  /// are never penalized on accuracy when STT mishears non-English names.
  static const Set<String> _exceptionProperNames = {
    // Cambodian & character names
    'kosal',
    'channy',
    'sokha',
    'dara',
    'piset',
    'pisey',
    'leakhena',
    'leakhana',
    'somnang',
    'samnang',
    'panya',
    'thary',
    'roth',
    'sophea',
    'bopha',
    'ratha',
    'vanna',
    'chenda',
    'makara',
    'srey',
    'kanya',
    'nary',
    'vicheka',
    'sovann',
    'bunna',
    'chantha',
    'sothea',
    'reaksmey',
    'malis',
    'veasna',
    'nita',
    'maly',
    'ratana',
    'savuth',
    'pheakdey',
    'sokhom',
    // Cambodian places, temples, kings & cultural terms
    'siem',
    'reap',
    'phnom',
    'penh',
    'battambang',
    'kampong',
    'chhnang',
    'cham',
    'speu',
    'thom',
    'mondulkiri',
    'ratanakiri',
    'kep',
    'kampot',
    'kandal',
    'takeo',
    'prey',
    'veng',
    'svay',
    'rieng',
    'pursat',
    'koh',
    'kong',
    'pailin',
    'banteay',
    'meanchey',
    'preah',
    'vihear',
    'oddar',
    'stung',
    'treng',
    'kratie',
    'tboung',
    'khmum',
    'angkor',
    'wat',
    'bayon',
    'prasat',
    'prohm',
    'neak',
    'pean',
    'banon',
    'mekong',
    'tonle',
    'sap',
    'sihanouk',
    'monineath',
    'norodom',
    'jayavarman',
    'suryavarman',
    'indravarman',
    'bhavavarman',
    'chenla',
    'funan',
    'kampuchea',
    'khmer',
    'pchum',
    'ben',
    'apsara',
    'yeak',
    'loam',
    'neang',
    'nareoun',
    'tuktuk',
    'barays',
    // International names, places & nationalities
    'rajesh',
    'lina',
    'liya',
    'lynn',
    'anna',
    'vicki',
    'ada',
    'fleming',
    'florey',
    'otto',
    'lilienthal',
    'colosseum',
    'burj',
    'khalifa',
    'taj',
    'mahal',
    'vesuvius',
    'sherpa',
    'himalayas',
    'centauri',
    'saigon',
    'haiti',
    'cambodia',
    'cambodian',
    'india',
    'indian',
    'mexico',
    'mexican',
    'rome',
    'dubai',
    'agra',
    'paris',
    'tokyo',
    'london',
    'vietnam',
    'thailand',
    'laos',
    'china',
    'japan',
  };

  /// Regular capitalized English words that appear mid-sentence (days, months,
  /// holidays, titles, subjects) and should still count toward accuracy.
  static const Set<String> _nonExceptionCapitalizedWords = {
    'monday',
    'tuesday',
    'wednesday',
    'thursday',
    'friday',
    'saturday',
    'sunday',
    'january',
    'february',
    'march',
    'april',
    'may',
    'june',
    'july',
    'august',
    'september',
    'october',
    'november',
    'december',
    'english',
    'maths',
    'math',
    'science',
    'history',
    'music',
    'art',
    'christmas',
    'easter',
    'mother',
    'mothers',
    'father',
    'fathers',
    'new',
    'year',
    'day',
    'mr',
    'mrs',
    'ms',
    'dr',
    'miss',
    'professor',
    'king',
    'queen',
    'prince',
    'princess',
    'river',
    'mountain',
    'lake',
    'sea',
    'ocean',
    'city',
    'town',
    'province',
    'country',
    'school',
    'street',
    'road',
    'park',
    'museum',
    'library',
    'hospital',
    'temple',
    'palace',
    'bridge',
    'island',
    'earth',
    'sun',
    'moon',
    'mars',
    'internet',
  };

  bool _isExceptionProperName(int idx) {
    if (idx < 0 || idx >= _displayWords.length) return false;
    final display = _displayWords[idx];
    // (a) Non-Latin / Khmer Unicode script token (ignore standard English
    // typographic quotes, dashes, and ellipses).
    final withoutEnglishPunct = display.replaceAll(
      RegExp(r'[\s\x00-\x7F\u2018\u2019\u201C\u201D\u2013\u2014\u2026]'),
      '',
    );
    if (withoutEnglishPunct.isNotEmpty) {
      return true;
    }

    final clean = idx < _cleanTargetWords.length ? _cleanTargetWords[idx] : '';
    if (clean.isEmpty) return false;

    // (b) Known Cambodian / international proper names & places.
    if (_exceptionProperNames.contains(clean)) {
      return true;
    }

    // (c) Any mid-sentence capitalized proper name (e.g. arbitrary Khmer or
    // foreign names), excluding common capitalized English words/days/months/I.
    if (_nonExceptionCapitalizedWords.contains(clean)) {
      return false;
    }
    final trimmedLead =
        display.replaceFirst(RegExp(r'''^["'\(\[\u201C\u2018]+'''), '');
    if (!RegExp(r'^[A-Z][a-z]').hasMatch(trimmedLead)) {
      return false;
    }
    if (idx == 0) return false;
    final prevEndsSentence = RegExp(r'[.!?]["\u201D\u2019\)\]]*$')
        .hasMatch(_displayWords[idx - 1]);
    return !prevEndsSentence;
  }

  int _markMatchedAndAdvanceCursor(
    List<bool> flags,
    int prevCursor,
    int matchedIdx, {
    int spanCount = 1,
  }) {
    for (int offset = 0; offset < spanCount; offset++) {
      if (matchedIdx + offset < flags.length) {
        flags[matchedIdx + offset] = true;
      }
    }
    // Auto-mark pure-punctuation tokens (_cleanTargetWords[k].isEmpty, such as —)
    // and Khmer/foreign proper-name exceptions ONLY when the student genuinely
    // matched a real word right after them. Never auto-mark skipped English words!
    for (int k = prevCursor; k < matchedIdx && k < _cleanTargetWords.length; k++) {
      final w = _cleanTargetWords[k];
      if (!flags[k] && (w.isEmpty || _isExceptionProperName(k))) {
        flags[k] = true;
      }
    }

    int nextCursor = matchedIdx + spanCount;
    while (nextCursor < _cleanTargetWords.length &&
        (_cleanTargetWords[nextCursor].isEmpty || flags[nextCursor])) {
      if (_cleanTargetWords[nextCursor].isEmpty) {
        flags[nextCursor] = true;
      }
      nextCursor++;
    }
    return nextCursor;
  }

  bool _isContinuationOfCurrentUtterance(List<String> spokenTokens) {
    final prev = _lastUtteranceTokens;
    if (prev.isEmpty || spokenTokens.isEmpty) return false;
    if (_activeCursor <= _utteranceStartCursor) return true;
    if (spokenTokens.length >= prev.length) return true;

    // Check if spokenTokens still starts with the same utterance prefix as prev
    if (_wordsMatch(spokenTokens[0], prev[0])) return true;
    if (spokenTokens.length >= 2 &&
        _twoSpokenMatchTarget(spokenTokens[0], spokenTokens[1], prev[0])) {
      return true;
    }
    if (prev.length >= 2 &&
        _twoSpokenMatchTarget(prev[0], prev[1], spokenTokens[0])) {
      return true;
    }
    if (spokenTokens.length >= 2 &&
        prev.length >= 2 &&
        _wordsMatch(spokenTokens[1], prev[1])) {
      return true;
    }
    if (_utteranceStartCursor < _cleanTargetWords.length &&
        _wordsMatch(spokenTokens[0], _cleanTargetWords[_utteranceStartCursor]) &&
        (_activeCursor >= _cleanTargetWords.length ||
            !_wordsMatch(spokenTokens[0], _cleanTargetWords[_activeCursor]))) {
      return true;
    }
    return false;
  }

  void _processRecognizedSpeech(String recognizedText, {required bool isFinal}) {
    final trimmed = recognizedText.trim();
    if (trimmed == '(try again)' || trimmed == '(unrecognized)') {
      return;
    }
    final rawTokens = trimmed
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .map((w) => w.replaceAll(RegExp(r"[^a-z0-9]"), ''))
        .where((w) => w.isNotEmpty)
        .toList();

    if (rawTokens.isEmpty) {
      if (isFinal && mounted) {
        _lastUtteranceTokens = [];
        _utteranceStartCursor = _activeCursor;
        _utteranceStartFlags = List<bool>.from(_matchedFlags);
        setState(_commitCurrentProgress);
      }
      return;
    }

    // Deduplicate consecutive identical tokens
    final spokenTokens = <String>[];
    for (final t in rawTokens) {
      if (spokenTokens.isEmpty || spokenTokens.last != t) {
        spokenTokens.add(t);
      }
    }

    if (_lastUtteranceTokens.isEmpty ||
        !_isContinuationOfCurrentUtterance(spokenTokens)) {
      _utteranceStartCursor = _activeCursor;
      _utteranceStartFlags = List<bool>.from(_matchedFlags);
    }
    _lastUtteranceTokens = isFinal ? [] : spokenTokens;

    final len = _cleanTargetWords.length;
    final nextFlags = List<bool>.from(_utteranceStartFlags);
    int cursor = _utteranceStartCursor;

    while (cursor < len &&
        (_cleanTargetWords[cursor].isEmpty || nextFlags[cursor])) {
      if (_cleanTargetWords[cursor].isEmpty) {
        nextFlags[cursor] = true;
      }
      cursor++;
    }

    String? lastMatchedWordClean;
    int lastMatchedTargetIdx = -1;

    for (int tIdx = 0; tIdx < spokenTokens.length; tIdx++) {
      if (cursor >= len) break;
      final spoken = spokenTokens[tIdx];
      final nextSpoken =
          (tIdx + 1 < spokenTokens.length) ? spokenTokens[tIdx + 1] : null;
      final nearLimit = min(cursor + 3, len);
      final farLimit = min(cursor + 6, len);

      int matchedIdx = -1;
      int spanCount = 1;
      bool consumedTwoSpoken = false;

      // 1. Strict sequential near window: cursor .. min(cursor + 3, len)
      for (int idx = cursor; idx < nearLimit; idx++) {
        final targetClean = _cleanTargetWords[idx];
        if (targetClean.isEmpty) {
          nextFlags[idx] = true;
          continue;
        }
        if (nextFlags[idx]) continue;

        // Prevent a duplicate spoken token from jumping across an unmatched gap to highlight
        // a second occurrence of the exact same word later in the text.
        if (lastMatchedWordClean != null &&
            idx > lastMatchedTargetIdx + 1 &&
            _wordsMatch(targetClean, lastMatchedWordClean)) {
          bool allBetweenMatched = true;
          for (int k = lastMatchedTargetIdx + 1; k < idx; k++) {
            if (_cleanTargetWords[k].isNotEmpty && !nextFlags[k]) {
              allBetweenMatched = false;
              break;
            }
          }
          if (!allBetweenMatched) continue;
        }

        final hasNextConfirmation = nextSpoken != null &&
            idx + 1 < len &&
            (_wordsMatch(nextSpoken, _cleanTargetWords[idx + 1]) ||
                _oneSpokenMatchesTwoTargets(nextSpoken, idx + 1));

        // When skipping ahead past an unread English word (idx > cursor),
        // require either all skipped words to be punctuation/Khmer proper names
        // OR 2 consecutive matching words (hasNextConfirmation) so random chatter
        // with common words ("I", "the", "is", "to") NEVER advances the passage!
        if (idx > cursor) {
          bool allSkippedAreExempt = true;
          for (int k = cursor; k < idx; k++) {
            if (_cleanTargetWords[k].isNotEmpty &&
                !nextFlags[k] &&
                !_isExceptionProperName(k)) {
              allSkippedAreExempt = false;
              break;
            }
          }
          if (!allSkippedAreExempt && !hasNextConfirmation) {
            continue;
          }
        }

        // Check 2 spoken tokens -> 1 contracted or split target word (e.g., "i" + "am" -> "im")
        if (nextSpoken != null &&
            _twoSpokenMatchTarget(spoken, nextSpoken, targetClean)) {
          matchedIdx = idx;
          consumedTwoSpoken = true;
          break;
        }

        // Check 1 contracted spoken token -> 2 target words (e.g., "im" -> "i" + "am")
        if (_oneSpokenMatchesTwoTargets(spoken, idx)) {
          matchedIdx = idx;
          spanCount = 2;
          break;
        }

        // Standard 1-to-1 match within near window
        if (_wordsMatch(spoken, targetClean)) {
          matchedIdx = idx;
          break;
        }

        // Handle partial contraction half when nextSpoken confirms idx + 1
        final expParts = _contractionExpansions[targetClean];
        if (expParts != null &&
            (idx == cursor || hasNextConfirmation) &&
            (_wordsMatch(spoken, expParts[0]) ||
                _wordsMatch(spoken, expParts[1]))) {
          matchedIdx = idx;
          break;
        }
      }

      // 2. Re-sync window (cursor + 3 .. min(cursor + 6, len)):
      // Strictly requires 2 consecutive matching passage words so a student who
      // genuinely skipped a tricky phrase can recover, while missed words stay
      // unmatched (honest accuracy) and unrelated speech gets 0 matches.
      if (matchedIdx == -1 && nextSpoken != null) {
        for (int idx = nearLimit; idx < farLimit; idx++) {
          final targetClean = _cleanTargetWords[idx];
          if (targetClean.isEmpty || nextFlags[idx]) continue;
          if (idx + 1 < len &&
              _wordsMatch(spoken, targetClean) &&
              _wordsMatch(nextSpoken, _cleanTargetWords[idx + 1])) {
            matchedIdx = idx;
            break;
          }
          if (idx + 1 < len &&
              tIdx + 2 < spokenTokens.length &&
              _twoSpokenMatchTarget(spoken, nextSpoken, targetClean) &&
              _wordsMatch(spokenTokens[tIdx + 2], _cleanTargetWords[idx + 1])) {
            matchedIdx = idx;
            consumedTwoSpoken = true;
            break;
          }
        }
      }

      if (matchedIdx != -1) {
        lastMatchedTargetIdx = matchedIdx + spanCount - 1;
        lastMatchedWordClean = _cleanTargetWords[lastMatchedTargetIdx];
        cursor = _markMatchedAndAdvanceCursor(
          nextFlags,
          cursor,
          matchedIdx,
          spanCount: spanCount,
        );
        if (consumedTwoSpoken) {
          tIdx++;
        }
      } else if (cursor < _activeCursor && _matchedFlags[cursor]) {
        // An earlier word in the utterance was already matched on a previous partial
        // callback and STT slightly revised it; keep it matched and advance cursor in lockstep.
        nextFlags[cursor] = true;
        cursor++;
        while (cursor < len &&
            (_cleanTargetWords[cursor].isEmpty || nextFlags[cursor])) {
          if (_cleanTargetWords[cursor].isEmpty) {
            nextFlags[cursor] = true;
          }
          cursor++;
        }
      }
      // Unmatched / unrelated spoken words are strictly IGNORED — they never
      // auto-mark target words as correct or inflate the student's score.
    }

    // Merge monotonically with _matchedFlags so already-matched words never un-highlight
    for (int i = 0; i < len; i++) {
      if (_matchedFlags[i]) {
        nextFlags[i] = true;
      }
    }

    final resolvedCursor = max(_activeCursor, cursor);

    setState(() {
      _lastHeardSnippet = trimmed;
      _matchedFlags = nextFlags;
      _activeCursor = resolvedCursor;
      if (isFinal) {
        _utteranceStartCursor = _activeCursor;
        _utteranceStartFlags = List<bool>.from(_matchedFlags);
      }
      final reachedEndWord = _displayWords.isNotEmpty &&
          (_matchedFlags.last || _matchedCount >= _displayWords.length);
      if (reachedEndWord) {
        _keepListening = false;
        _isListening = false;
        _speech.stop();
        if (!_hasAutoFinished) {
          _hasAutoFinished = true;
          _autoFinishTimer?.cancel();
          _autoFinishTimer = Timer(const Duration(milliseconds: 650), () {
            if (mounted) {
              _finishReadAlongTask();
            }
          });
        }
      }
    });
  }

  void _scheduleListenRestart() {
    if (!mounted || !_keepListening || _matchedCount >= _displayWords.length) {
      if (mounted) {
        setState(() {
          _keepListening = false;
          _isListening = false;
        });
      }
      return;
    }
    _commitCurrentProgress();
    if (_restartingListen) return;
    _restartingListen = true;
    Future.delayed(const Duration(milliseconds: 40), () async {
      _restartingListen = false;
      if (!mounted || !_keepListening || _matchedCount >= _displayWords.length) {
        if (mounted) {
          setState(() {
            _keepListening = false;
            _isListening = false;
          });
        }
        return;
      }
      await _startSingleListenSession();
    });
  }

  void _handleSpeechStatus(String status) {
    if (status == 'done' || status == 'notListening') {
      if (mounted && _keepListening && _matchedCount < _displayWords.length) {
        _scheduleListenRestart();
      } else if (mounted) {
        setState(() {
          _keepListening = false;
          _isListening = false;
        });
      }
    }
  }

  void _handleSpeechError(dynamic err) {
    if (mounted && _keepListening && _matchedCount < _displayWords.length) {
      _scheduleListenRestart();
    } else if (mounted) {
      setState(() {
        _isListening = false;
        _lastHeardSnippet =
            'Mic paused (${err.errorMsg}) — Tap Continue Reading to resume!';
      });
    }
  }

  Future<void> _startSingleListenSession() async {
    if (!mounted || !_keepListening) return;
    _lastUtteranceTokens = [];
    _utteranceStartCursor = _activeCursor;
    _utteranceStartFlags = List<bool>.from(_matchedFlags);

    final available = await _speech.initialize(
      onStatus: _handleSpeechStatus,
      onError: _handleSpeechError,
    );
    _speech.statusListener = _handleSpeechStatus;
    _speech.errorListener = _handleSpeechError;

    if (!available) {
      if (mounted) {
        setState(() {
          _keepListening = false;
          _isListening = false;
          _lastHeardSnippet =
              'Speech recognition unavailable on this device. Check microphone permissions.';
        });
      }
      return;
    }

    if (!mounted || !_keepListening) return;

    final effectiveMode = _manualOfflineSelected
        ? VoiceRecognitionMode.offline
        : await resolveEffectiveVoiceMode(VoiceRecognitionMode.online);
    if (!mounted || !_keepListening) return;

    setState(() {
      _activeVoiceMode = effectiveMode;
      _isListening = true;
    });

    try {
      await _speech.listen(
        listenFor: const Duration(minutes: 5),
        pauseFor: const Duration(seconds: 15),
        listenOptions: stt.SpeechListenOptions(
          partialResults: true,
          cancelOnError: false,
          listenMode: stt.ListenMode.dictation,
          onDevice: _activeVoiceMode == VoiceRecognitionMode.offline,
        ),
        onResult: (result) {
          if (!mounted) return;
          _processRecognizedSpeech(
            result.recognizedWords,
            isFinal: result.finalResult,
          );
        },
      );
    } catch (_) {
      if (!mounted || !_keepListening) return;
      try {
        await _speech.listen(
          listenFor: const Duration(minutes: 5),
          pauseFor: const Duration(seconds: 15),
          listenOptions: stt.SpeechListenOptions(
            partialResults: true,
            cancelOnError: false,
          ),
          onResult: (result) {
            if (!mounted) return;
            _processRecognizedSpeech(
              result.recognizedWords,
              isFinal: result.finalResult,
            );
          },
        );
      } catch (_) {}
    }
  }

  Future<void> _toggleReadAlongListening() async {
    await _stopFullTextTts();

    if (_isListening || _keepListening) {
      _keepListening = false;
      _restartingListen = false;
      await _speech.stop();
      if (mounted) {
        setState(() {
          _commitCurrentProgress();
          _isListening = false;
        });
      }
      return;
    }

    if (_matchedCount >= _displayWords.length) {
      _preparePassageTokens();
    } else if (_activeCursor >= _cleanTargetWords.length) {
      final firstUnmatched = _matchedFlags.indexOf(false);
      if (firstUnmatched != -1) {
        _activeCursor = firstUnmatched;
      }
    }

    setState(() {
      _keepListening = true;
      _isListening = true;
    });

    await _startSingleListenSession();
  }

  void _editPassageDialog() {
    final titleCtrl = TextEditingController(text: _currentPassage.title);
    final textCtrl = TextEditingController(text: _currentPassage.passageText);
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
          title: const Text('Edit Read-Along Passage (Teacher .exe)'),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SizedBox(
              width: double.maxFinite,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleCtrl,
                      decoration:
                          const InputDecoration(labelText: 'Passage Title'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: textCtrl,
                      maxLines: isShort ? 4 : 6,
                      decoration: const InputDecoration(
                        labelText: 'Reading Passage Text',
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
            FilledButton(
              onPressed: () {
                _keepListening = false;
                _restartingListen = false;
                _speech.stop();
                _stopFullTextTts();
                setState(() {
                  _isListening = false;
                  _currentPassage.title = titleCtrl.text.trim();
                  _currentPassage.passageText = textCtrl.text.trim();
                  _preparePassageTokens();
                });
                if (widget.onPassageEdited != null) {
                  widget.onPassageEdited!(_currentPassage);
                }
                Navigator.pop(ctx);
              },
              child: const Text('Save Passage'),
            ),
          ],
        );
      },
    );
  }

  void _finishReadAlongTask() {
    _autoFinishTimer?.cancel();
    _autoFinishTimer = null;
    _hasAutoFinished = true;
    _keepListening = false;
    _restartingListen = false;
    _speech.stop();
    _stopFullTextTts();
    setState(() => _isListening = false);
    final pct = _accuracyPercent;
    final pts = _pointsEarned;
    const maxPts = kReadAlongMaxPoints;

    widget.onCompleted(pts, maxPts, pct, _currentPassageTitle);

    showCongratulationsBillboard(
      context: context,
      title: 'Reading Accuracy: $pct%!',
      studentName: widget.studentName,
      score: pts,
      total: maxPts,
      subtitle:
          '$_currentPassageTitle\nAccuracy: $pct% ($_matchedCount of ${_displayWords.length} words read) • Earned +$pts / $kReadAlongMaxPoints Bonus Points!',
      onPlayAgain: () => setState(_preparePassageTokens),
      onDone: () => Navigator.pop(context),
    );
  }

  TextStyle _wordTextStyle({
    required bool matched,
    required bool isCurrentTarget,
    bool isTtsActive = false,
  }) {
    if (isTtsActive) {
      return const TextStyle(
        fontSize: 21,
        height: 1.85,
        fontWeight: FontWeight.w900,
        letterSpacing: 0.2,
        backgroundColor: Color(0xFFBAE6FD),
        color: Color(0xFF0C4A6E),
        decoration: TextDecoration.underline,
        decorationColor: Color(0xFF0284C7),
        decorationThickness: 2.5,
      );
    }
    if (matched) {
      return const TextStyle(
        fontSize: 21,
        height: 1.85,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
        backgroundColor: Color(0xFFDCFCE7),
        color: Color(0xFF14532D),
      );
    }
    if (isCurrentTarget) {
      return const TextStyle(
        fontSize: 21,
        height: 1.85,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.2,
        backgroundColor: Color(0xFFFEF08A),
        color: Color(0xFF1E3A8A),
        decoration: TextDecoration.underline,
        decorationColor: Color(0xFF1E3A8A),
        decorationThickness: 2.0,
      );
    }
    return const TextStyle(
      fontSize: 21,
      height: 1.85,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.2,
      color: Color(0xFF0F172A),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pct = _accuracyPercent;
    final pts = _pointsEarned;
    final isStartToFinishVerified = _displayWords.isNotEmpty &&
        _activeCursor >= _displayWords.length &&
        pct >= 80;

    final isNarrow = MediaQuery.sizeOf(context).width < 380;

    return Scaffold(
      backgroundColor: widget.backgroundColor,
      appBar: AppBar(
        title: Text(
          'Unit ${widget.unitId} Read-Along',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          PopupMenuButton<VoiceRecognitionMode>(
            initialValue: normalizeVoiceMode(_activeVoiceMode),
            onSelected: (m) => setState(() {
              _activeVoiceMode = normalizeVoiceMode(m);
              _manualOfflineSelected =
                  _activeVoiceMode == VoiceRecognitionMode.offline;
            }),
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: VoiceRecognitionMode.online,
                child: Text('Online'),
              ),
              PopupMenuItem(
                value: VoiceRecognitionMode.offline,
                child: Text('Offline'),
              ),
            ],
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: isNarrow ? 4 : 8),
              child: Chip(
                visualDensity: VisualDensity.compact,
                avatar: const Icon(Icons.settings_voice, size: 16),
                label: Text(
                  _activeVoiceMode == VoiceRecognitionMode.offline
                      ? 'Offline'
                      : 'Online',
                  style: TextStyle(
                    fontSize: isNarrow ? 11 : 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
          if (widget.isTeacherEditable)
            IconButton(
              tooltip: 'Edit Reading Passage Text',
              icon: const Icon(Icons.edit_note),
              onPressed: _editPassageDialog,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: isNarrow ? 8 : 14,
          vertical: isNarrow ? 10 : 12,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Column(
              children: [
                // Passage Switcher with clean short character names
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: List.generate(widget.passages.length, (i) {
                    final p = widget.passages[i];
                    final isSelected = _selectedPassageIdx == i;
                    final chipLabel = p.characterName.trim().isNotEmpty
                        ? p.characterName.trim()
                        : p.title;
                    return ChoiceChip(
                      showCheckmark: false,
                      selectedColor: Colors.indigo,
                      backgroundColor: Colors.white,
                      side: BorderSide(
                        color: isSelected
                            ? Colors.indigo
                            : const Color(0xFFCBD5E1),
                      ),
                      avatar: Icon(
                        Icons.person_pin,
                        size: 18,
                        color: isSelected ? Colors.white : Colors.indigo,
                      ),
                      label: Text(
                        chipLabel,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF0F172A),
                        ),
                      ),
                      selected: isSelected,
                      onSelected: (_) {
                        _keepListening = false;
                        _restartingListen = false;
                        _speech.stop();
                        _stopFullTextTts();
                        setState(() {
                          _isListening = false;
                          _selectedPassageIdx = i;
                          _preparePassageTokens();
                        });
                      },
                    );
                  }),
                ),
                const SizedBox(height: 10),

                // Compact Live Accuracy & Points Meter Banner
                Card(
                  color: Colors.white,
                  surfaceTintColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: isNarrow ? 12 : 16, vertical: 12),
                    child: Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Wrap(
                                spacing: 8,
                                runSpacing: 4,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    'Words: $_matchedCount / ${_displayWords.length}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isStartToFinishVerified
                                          ? const Color(0xFFDCFCE7)
                                          : const Color(0xFFE0E7FF),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Text(
                                      isStartToFinishVerified
                                          ? '✓ Start-to-Finish Verified'
                                          : 'Reading Word ${min(_activeCursor + 1, _displayWords.length)} of ${_displayWords.length}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 12,
                                        color: isStartToFinishVerified
                                            ? const Color(0xFF14532D)
                                            : const Color(0xFF1E3A8A),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 5),
                                decoration: BoxDecoration(
                                  color: pct >= 75
                                      ? const Color(0xFFDCFCE7)
                                      : const Color(0xFFFEF3C7),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '$pct%  •  +$pts / $kReadAlongMaxPoints PTS',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 13,
                                    color: pct >= 75
                                        ? const Color(0xFF14532D)
                                        : const Color(0xFF92400E),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: _displayWords.isEmpty
                                ? 0
                                : _matchedCount / _displayWords.length,
                            minHeight: 8,
                            backgroundColor: const Color(0xFFE2E8F0),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              pct >= 75 ? Colors.green.shade600 : Colors.indigo,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Interactive Read-Along Storybook Card
                Card(
                  color: Colors.white,
                  surfaceTintColor: Colors.white,
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: EdgeInsets.all(isNarrow ? 12 : 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Icon(Icons.menu_book_rounded,
                                color: Colors.indigo, size: 22),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _currentPassageTitle,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF1E3A8A),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        // Compact Natural Voice Audio Controls Bar
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8FAFC),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              if (!_isPlayingTts && !_isPausedTts)
                                FilledButton.tonalIcon(
                                  icon: const Icon(Icons.volume_up, size: 18),
                                  label: const Text('Listen Full Text'),
                                  onPressed: _startOrResumeFullTextTts,
                                ),
                              if (_isPlayingTts) ...[
                                FilledButton.tonalIcon(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: Colors.amber.shade200,
                                    foregroundColor: Colors.amber.shade900,
                                  ),
                                  icon: const Icon(Icons.pause_circle_filled,
                                      size: 18),
                                  label: Text(
                                    'Pause (${_ttsSentenceCursor + 1}/${_ttsSpans.length})',
                                  ),
                                  onPressed: _pauseFullTextTts,
                                ),
                                OutlinedButton.icon(
                                  icon: const Icon(Icons.stop_circle_outlined,
                                      size: 18),
                                  label: const Text('Stop'),
                                  onPressed: _stopFullTextTts,
                                ),
                              ],
                              if (_isPausedTts) ...[
                                FilledButton.tonalIcon(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: Colors.green.shade100,
                                    foregroundColor: Colors.green.shade900,
                                  ),
                                  icon: const Icon(Icons.play_circle_fill,
                                      size: 18),
                                  label: Text(
                                    'Resume (${_ttsSentenceCursor + 1}/${_ttsSpans.length})',
                                  ),
                                  onPressed: _startOrResumeFullTextTts,
                                ),
                                OutlinedButton.icon(
                                  icon: const Icon(Icons.stop_circle_outlined,
                                      size: 18),
                                  label: const Text('Stop'),
                                  onPressed: _stopFullTextTts,
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Tap "Start Reading Aloud" and read from the yellow highlighted word. Tap any word to hear it.',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF475569),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Smooth Flowing Book Prose Panel
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(isNarrow ? 14 : 24),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFDF7),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: const Color(0xFFC7D2FE),
                              width: 1.2,
                            ),
                          ),
                          child: _displayWords.isEmpty
                              ? const Text(
                                  'No reading passage text available.',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF64748B),
                                  ),
                                )
                              : Text.rich(
                                  TextSpan(
                                    children: [
                                      for (int index = 0;
                                          index < _displayWords.length;
                                          index++) ...[
                                        TextSpan(
                                          text: _displayWords[index],
                                          recognizer: index <
                                                  _wordRecognizers.length
                                              ? _wordRecognizers[index]
                                              : null,
                                          style: _wordTextStyle(
                                            matched: _matchedFlags[index],
                                            isCurrentTarget:
                                                !_matchedFlags[index] &&
                                                    index == _activeCursor,
                                            isTtsActive: (_isPlayingTts ||
                                                    _isPausedTts) &&
                                                index == _ttsActiveWordIndex,
                                          ),
                                        ),
                                        if (index < _displayWords.length - 1)
                                          const TextSpan(
                                            text: ' ',
                                            style: TextStyle(
                                              fontSize: 21,
                                              height: 1.85,
                                              letterSpacing: 0.2,
                                            ),
                                          ),
                                      ],
                                    ],
                                  ),
                                  textAlign: TextAlign.left,
                                ),
                        ),
                        const SizedBox(height: 14),
                        if (_lastHeardSnippet.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFEFF6FF),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                '🎙️ Heard: "$_lastHeardSnippet"',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF1E3A8A),
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ),
                          ),
                        Wrap(
                          spacing: 12,
                          runSpacing: 10,
                          alignment: WrapAlignment.center,
                          children: [
                            FilledButton.icon(
                              style: FilledButton.styleFrom(
                                backgroundColor: (_isListening || _keepListening)
                                    ? Colors.red.shade600
                                    : Colors.indigo,
                                padding: EdgeInsets.symmetric(
                                  horizontal: isNarrow ? 14 : 20,
                                  vertical: 14,
                                ),
                              ),
                              icon: Icon((_isListening || _keepListening)
                                  ? Icons.stop
                                  : Icons.mic),
                              label: Text(
                                (_isListening || _keepListening)
                                    ? 'Pause / Stop Reading'
                                    : (_matchedCount > 0
                                        ? 'Continue Reading Aloud'
                                        : 'Start Reading Aloud'),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              onPressed: _toggleReadAlongListening,
                            ),
                            OutlinedButton.icon(
                              icon: const Icon(Icons.replay),
                              label: const Text('Reset'),
                              onPressed: () {
                                _keepListening = false;
                                _restartingListen = false;
                                _speech.stop();
                                _stopFullTextTts();
                                setState(() {
                                  _isListening = false;
                                  _preparePassageTokens();
                                });
                              },
                            ),
                            FilledButton.tonalIcon(
                              style: FilledButton.styleFrom(
                                backgroundColor: Colors.green.shade700,
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(
                                  horizontal: isNarrow ? 14 : 20,
                                  vertical: 14,
                                ),
                              ),
                              icon: const Icon(Icons.verified),
                              label: Text(
                                'Finish Reading ($pct% • +$pts / $kReadAlongMaxPoints pts)',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              onPressed: _finishReadAlongTask,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
