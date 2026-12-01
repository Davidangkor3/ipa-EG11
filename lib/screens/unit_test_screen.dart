import 'dart:async';
import 'dart:convert';
import '../utils/io_compat.dart';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../widgets/liquid_glass_ui.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../main.dart'
    show
        speakWordAloud,
        playAppSoundEffect,
        VoiceRecognitionMode,
        normalizeVoiceMode,
        resolveEffectiveVoiceMode;
import '../models/vocab_models.dart';
import '../services/google_drive_sync_service.dart';
import '../utils/app_logic_helpers.dart';
import 'early_exit_penalty_guard.dart';

/// Widget helper to render either an asset image or a local file image.
Widget buildUnitTestImage(String path, {BoxFit fit = BoxFit.contain}) {
  if (path.isEmpty) {
    return const Center(
      child: Icon(Icons.image_outlined, size: 72, color: Colors.grey),
    );
  }
  if (path.startsWith('assets/')) {
    return Image.asset(
      path,
      fit: fit,
      errorBuilder: (_, __, ___) => const Center(
        child: Icon(Icons.broken_image_outlined, size: 64, color: Colors.grey),
      ),
    );
  }
  final file = File(path);
  if (file.existsSync()) {
    return buildLocalFileImage(
      path,
      fit: fit,
      errorBuilder: (_, __, ___) => const Center(
        child: Icon(Icons.broken_image_outlined, size: 64, color: Colors.grey),
      ),
    );
  }
  return const Center(
    child: Icon(Icons.image_not_supported_outlined, size: 64, color: Colors.grey),
  );
}

// ============================================================================
// STUDENT & TEACHER UNIT TEST RUNNER SCREEN
// 3 Sections (2 points per item = 50 points total for a 25-item test):
//   Section 1: Grammar (10 Multiple-Choice × 2 pts = 20 pts)
//   Section 2: Vocabulary (10 Multiple-Choice × 2 pts = 20 pts)
//   Section 3: Pronunciation (5 Single Words × 2 pts = 10 pts)
// ============================================================================
const int kPointsPerTestItem = 2;

class UnitTestRunnerScreen extends StatefulWidget {
  final UnitTestModel unitTest;
  final String studentName;
  final Color backgroundColor;
  final String backgroundImagePath;
  final VoiceRecognitionMode initialVoiceMode;
  final void Function(
    int grammarScore,
    int grammarTotal,
    int vocabScore,
    int vocabTotal,
    int pronunciationScore,
    int pronunciationTotal,
  ) onTestCompleted;
  final VoidCallback? onAbandonedWithPenalty;
  final Duration appSwitchLockoutDuration;
  final DateTime Function()? nowProvider;
  final int initialLockoutUntilMs;
  final ValueChanged<int>? onAppSwitchLockoutTriggered;
  final VoidCallback? onAppSwitchLockoutCleared;

  const UnitTestRunnerScreen({
    super.key,
    required this.unitTest,
    required this.studentName,
    required this.backgroundColor,
    this.backgroundImagePath = '',
    this.initialVoiceMode = VoiceRecognitionMode.online,
    required this.onTestCompleted,
    this.onAbandonedWithPenalty,
    this.appSwitchLockoutDuration = kDefaultAppSwitchLockoutDuration,
    this.nowProvider,
    this.initialLockoutUntilMs = 0,
    this.onAppSwitchLockoutTriggered,
    this.onAppSwitchLockoutCleared,
  });

  @override
  State<UnitTestRunnerScreen> createState() => _UnitTestRunnerScreenState();
}

class _UnitTestRunnerScreenState extends State<UnitTestRunnerScreen>
    with WidgetsBindingObserver {
  // 0 = Section 1 (Grammar), 1 = Section 2 (Vocabulary), 2 = Section 3 (Pronunciation Words)
  int _activeSection = 0;

  // Section 1: Grammar state
  int _grammarIdx = 0;
  int _grammarScore = 0;
  int? _grammarSelectedOption;
  bool _grammarAnswered = false;

  // Section 2: Vocabulary state
  int _vocabIdx = 0;
  int _vocabScore = 0;
  int? _vocabSelectedOption;
  bool _vocabAnswered = false;

  // Section 3: Pronunciation (Words Only!) state
  final stt.SpeechToText _speech = stt.SpeechToText();
  static const int maxAttemptsPerWord = 3;
  int _pronIdx = 0;
  int _pronScore = 0;
  int _attemptsUsed = 0;
  bool _isListening = false;
  bool _wordRevealed = false;
  bool _pronouncedCorrectly = false;
  late VoiceRecognitionMode _activeVoiceMode;
  String _spokenText = '';

  bool _testFinished = false;
  bool _confirmingLeave = false;
  late int _lockoutUntilMs;
  late int _remainingTestSeconds;
  Timer? _testCountdownTimer;

  DateTime _now() => (widget.nowProvider ?? DateTime.now)();

  String get _formattedRemainingTime {
    final mins = (_remainingTestSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (_remainingTestSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  bool get _isLockedOut =>
      _lockoutUntilMs > 0 &&
      _lockoutUntilMs > _now().millisecondsSinceEpoch;

  List<TestQuestionItem> get _grammarQuestions =>
      widget.unitTest.grammarQuestions;
  List<TestQuestionItem> get _vocabQuestions =>
      widget.unitTest.vocabularyQuestions;
  List<VocabWord> get _pronWords => widget.unitTest.pronunciationWords;

  int get _grammarMaxPoints => _grammarQuestions.length * kPointsPerTestItem;
  int get _vocabMaxPoints => _vocabQuestions.length * kPointsPerTestItem;
  int get _pronMaxPoints => _pronWords.length * kPointsPerTestItem;
  int get _totalMaxPoints =>
      _grammarMaxPoints + _vocabMaxPoints + _pronMaxPoints;

  VocabWord get _currentPronWord => _pronWords[_pronIdx];

  bool _manualOfflineSelected = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _lockoutUntilMs = widget.initialLockoutUntilMs;
    _activeVoiceMode = normalizeVoiceMode(widget.initialVoiceMode);
    _manualOfflineSelected = _activeVoiceMode == VoiceRecognitionMode.offline;
    _remainingTestSeconds =
        widget.unitTest.durationMinutes.clamp(5, 29) * 60;
    _testCountdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _testFinished || _isLockedOut) return;
      if (_remainingTestSeconds <= 1) {
        _testCountdownTimer?.cancel();
        setState(() => _remainingTestSeconds = 0);
        _finishEntireTest();
      } else {
        setState(() => _remainingTestSeconds--);
      }
    });
    if (_grammarQuestions.isEmpty && _vocabQuestions.isNotEmpty) {
      _activeSection = 1;
    } else if (_grammarQuestions.isEmpty && _vocabQuestions.isEmpty) {
      _activeSection = 2;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_testFinished) return;
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      if (!_isLockedOut) {
        final untilMs =
            _now().add(widget.appSwitchLockoutDuration).millisecondsSinceEpoch;
        if (mounted) {
          setState(() {
            _lockoutUntilMs = untilMs;
          });
        } else {
          _lockoutUntilMs = untilMs;
        }
        widget.onAppSwitchLockoutTriggered?.call(untilMs);
      }
    }
  }

  @override
  void dispose() {
    _testCountdownTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _speech.stop();
    super.dispose();
  }

  Future<void> _triggerAnswerHaptic({required bool isCorrect}) async {
    playAppSoundEffect(isCorrect ? 'correct_test' : 'wrong');
    try {
      if (isCorrect) {
        await HapticFeedback.mediumImpact();
      } else {
        await HapticFeedback.heavyImpact();
      }
    } catch (_) {}
    try {
      await const MethodChannel('vocab_bank/tts').invokeMethod(
        'vibrateFeedback',
        {'type': isCorrect ? 'correct' : 'wrong'},
      );
    } catch (_) {}
  }

  // --------------------------------------------------------------------------
  // SECTION 1: GRAMMAR LOGIC
  // --------------------------------------------------------------------------
  void _selectGrammarOption(int optionIdx) {
    if (_grammarAnswered) return;
    final q = _grammarQuestions[_grammarIdx];
    final correct = optionIdx == q.correctIndex;
    setState(() {
      _grammarSelectedOption = optionIdx;
      _grammarAnswered = true;
      if (correct) _grammarScore += kPointsPerTestItem;
    });
    _triggerAnswerHaptic(isCorrect: correct);
  }

  void _nextGrammarQuestion() {
    if (_grammarIdx + 1 < _grammarQuestions.length) {
      setState(() {
        _grammarIdx++;
        _grammarSelectedOption = null;
        _grammarAnswered = false;
      });
    } else {
      // Advance to Section 2: Vocabulary (or Section 3 if empty)
      if (_vocabQuestions.isNotEmpty) {
        setState(() {
          _activeSection = 1;
        });
      } else if (_pronWords.isNotEmpty) {
        setState(() {
          _activeSection = 2;
        });
      } else {
        _finishEntireTest();
      }
    }
  }

  // --------------------------------------------------------------------------
  // SECTION 2: VOCABULARY LOGIC
  // --------------------------------------------------------------------------
  void _selectVocabOption(int optionIdx) {
    if (_vocabAnswered) return;
    final q = _vocabQuestions[_vocabIdx];
    final correct = optionIdx == q.correctIndex;
    setState(() {
      _vocabSelectedOption = optionIdx;
      _vocabAnswered = true;
      if (correct) _vocabScore += kPointsPerTestItem;
    });
    _triggerAnswerHaptic(isCorrect: correct);
  }

  void _nextVocabQuestion() {
    if (_vocabIdx + 1 < _vocabQuestions.length) {
      setState(() {
        _vocabIdx++;
        _vocabSelectedOption = null;
        _vocabAnswered = false;
      });
    } else {
      // Advance to Section 3: Pronunciation (Words Only!)
      if (_pronWords.isNotEmpty) {
        setState(() {
          _activeSection = 2;
        });
      } else {
        _finishEntireTest();
      }
    }
  }

  // --------------------------------------------------------------------------
  // SECTION 3: PRONUNCIATION (WORDS ONLY!) VOICE RECOGNITION LOGIC
  // --------------------------------------------------------------------------
  Future<void> _speakCorrectPronunciation(String word) async {
    await speakWordAloud(word);
  }

  Future<void> _toggleListenWord() async {
    if (_wordRevealed) return;
    if (_isListening) {
      await _speech.stop();
      setState(() => _isListening = false);
      return;
    }

    final available = await _speech.initialize(
      onStatus: (status) {
        if (status == 'done' || status == 'notListening') {
          if (mounted && _isListening) {
            setState(() => _isListening = false);
          }
        }
      },
      onError: (err) {
        if (mounted) {
          setState(() {
            _isListening = false;
            _spokenText = 'Try speaking again (${err.errorMsg})';
          });
        }
      },
    );

    if (!available) {
      setState(
          () => _spokenText = 'Microphone / speech recognition unavailable');
      return;
    }

    final effectiveMode = _manualOfflineSelected
        ? VoiceRecognitionMode.offline
        : await resolveEffectiveVoiceMode(VoiceRecognitionMode.online);
    if (!mounted) return;
    _activeVoiceMode = effectiveMode;
    final modeLabel =
        _activeVoiceMode == VoiceRecognitionMode.offline ? 'Offline' : 'Online';

    setState(() {
      _isListening = true;
      _spokenText =
          'Listening ($modeLabel • Attempt ${_attemptsUsed + 1} of $maxAttemptsPerWord)...';
    });

    await _speech.listen(
      listenFor: const Duration(seconds: 6),
      pauseFor: const Duration(seconds: 2),
      listenOptions: stt.SpeechListenOptions(
        partialResults: true,
        cancelOnError: false,
        onDevice: _activeVoiceMode == VoiceRecognitionMode.offline,
      ),
      onResult: (result) {
        final recognized = result.recognizedWords.trim();
        final candidates = <String>{
          if (recognized.isNotEmpty) recognized,
          ...result.alternates.map((a) => a.recognizedWords.trim()),
        }..removeWhere((s) => s.isEmpty);

        if (candidates.isEmpty) return;

        final matchedCandidate = candidates.cast<String?>().firstWhere(
              (c) => c != null && _matchesTargetWord(c, _currentPronWord.word),
              orElse: () => null,
            );

        if (matchedCandidate != null) {
          _speech.stop();
          setState(() {
            _isListening = false;
            _spokenText = '${_currentPronWord.word} ✓ (+$kPointsPerTestItem pts)';
            if (!_wordRevealed) {
              _pronScore += kPointsPerTestItem;
            }
            _wordRevealed = true;
            _pronouncedCorrectly = true;
          });
          _triggerAnswerHaptic(isCorrect: true);
          return;
        }

        if (!result.finalResult) {
          setState(() => _spokenText = recognized.split(' ').first);
          return;
        }

        _speech.stop();
        final nextAttempt = _attemptsUsed + 1;
        setState(() {
          _isListening = false;
          _attemptsUsed = nextAttempt;
          _spokenText = recognized.split(' ').first;
          if (_attemptsUsed >= maxAttemptsPerWord) {
            _wordRevealed = true;
            _pronouncedCorrectly = false;
            _speakCorrectPronunciation(_currentPronWord.word);
          }
        });
        _triggerAnswerHaptic(isCorrect: false);
      },
    );
  }

  bool _matchesTargetWord(String spoken, String target) {
    final cleanSpoken =
        spoken.toLowerCase().replaceAll(RegExp(r'[^a-z\s]'), '').trim();
    final cleanTarget =
        target.toLowerCase().replaceAll(RegExp(r'[^a-z\s]'), '').trim();
    if (cleanSpoken.isEmpty || cleanTarget.isEmpty) return false;
    if (cleanSpoken == cleanTarget ||
        cleanSpoken.replaceAll(' ', '') == cleanTarget.replaceAll(' ', '')) {
      return true;
    }

    final targetNorm = _normalizeSpelling(cleanTarget);
    final spokenList = cleanSpoken
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    final targetWordCount = cleanTarget
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .length;

    // Reject long unrelated chatter / random sentences so students cannot get
    // points by talking casually around the microphone.
    if (spokenList.length > targetWordCount + 2) {
      return false;
    }

    final candidates = <String>{
      ...spokenList,
      cleanSpoken.replaceAll(' ', ''),
    };
    for (final rawWord in candidates) {
      if (rawWord.isEmpty) continue;
      final w = _normalizeSpelling(rawWord);
      if (w == targetNorm ||
          (targetNorm.length >= 4 &&
              (w == '${targetNorm}s' ||
                  '${w}s' == targetNorm ||
                  w == '${targetNorm}es' ||
                  '${w}es' == targetNorm))) {
        return true;
      }
      // Strict single-character tolerance ONLY for long words (7+ letters) that
      // share the exact same first letter; never accept unrelated words!
      if (targetNorm.length >= 7 &&
          w.length >= 6 &&
          w[0] == targetNorm[0] &&
          _editDistance(w, targetNorm) <= 1) {
        return true;
      }
    }
    return false;
  }

  String _normalizeSpelling(String input) {
    const equivalents = <String, String>{
      'math': 'maths',
      'mathematics': 'maths',
      'physic': 'physics',
      'badmintons': 'badminton',
      'basket': 'basketball',
      'homeworks': 'homework',
      'swim': 'swimming',
      'swims': 'swimming',
      'teach': 'teaches',
      'wash': 'washes',
      'watch': 'watches',
      'go': 'goes',
      'relaxes': 'relax',
    };
    return equivalents[input] ?? input;
  }

  String _phoneticCode(String word) {
    if (word.isEmpty) return '';
    String s = word.toLowerCase();
    s = s
        .replaceAll('ph', 'f')
        .replaceAll('sh', 'x')
        .replaceAll('ch', 'c')
        .replaceAll('th', 't')
        .replaceAll('ck', 'k')
        .replaceAll('qu', 'kw')
        .replaceAll('dg', 'j')
        .replaceAll('z', 's');
    if (s.length > 3 && s.endsWith('s')) {
      s = s.substring(0, s.length - 1);
    }
    final first = s[0];
    final rest = s.substring(1).replaceAll(RegExp(r'[aeiouyhw]'), '');
    final combined = '$first$rest';
    final buffer = StringBuffer();
    String prev = '';
    for (int i = 0; i < combined.length; i++) {
      if (combined[i] != prev) {
        buffer.write(combined[i]);
        prev = combined[i];
      }
    }
    return buffer.toString();
  }

  int _editDistance(String s1, String s2) {
    final dp = List.generate(
      s1.length + 1,
      (_) => List<int>.filled(s2.length + 1, 0),
    );
    for (int i = 0; i <= s1.length; i++) dp[i][0] = i;
    for (int j = 0; j <= s2.length; j++) dp[0][j] = j;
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

  void _nextPronunciationWord() {
    if (_pronIdx + 1 < _pronWords.length) {
      setState(() {
        _pronIdx++;
        _attemptsUsed = 0;
        _wordRevealed = false;
        _pronouncedCorrectly = false;
        _spokenText = '';
      });
    } else {
      _finishEntireTest();
    }
  }

  void _finishEntireTest() {
    if (_testFinished) return;
    _testCountdownTimer?.cancel();
    setState(() {
      _testFinished = true;
    });
    widget.onTestCompleted(
      _grammarScore,
      _grammarMaxPoints,
      _vocabScore,
      _vocabMaxPoints,
      _pronScore,
      _pronMaxPoints,
    );
  }

  Future<void> _confirmLeaveTestWithPenalty() async {
    if (_testFinished || _isLockedOut || _confirmingLeave) return;
    _confirmingLeave = true;
    try {
      final shouldLeave = await showEarlyExitPenaltyDialog(
        context,
        title: 'Leave Unit Test?',
        message:
            'If you leave the test before finishing, you will lose 5 points and 2 stars.\n\nDo you want to leave anyway?',
      );
      if (shouldLeave && mounted) {
        widget.onAbandonedWithPenalty?.call();
        Navigator.of(context).pop();
      }
    } finally {
      if (mounted) {
        _confirmingLeave = false;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalEarned = _grammarScore + _vocabScore + _pronScore;
    final totalMax = _totalMaxPoints;
    final viewport = MediaQuery.sizeOf(context);
    final isNarrow = viewport.width < 380;
    final isShort = viewport.height < 520;

    return PopScope(
      canPop: _testFinished && !_isLockedOut,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_isLockedOut && !_testFinished) {
          _confirmLeaveTestWithPenalty();
        }
      },
      child: AppSwitchLockoutOverlay(
        lockoutUntilMs: _lockoutUntilMs,
        nowProvider: _now,
        onLockoutExpired: () {
          if (mounted) {
            setState(() => _lockoutUntilMs = 0);
          } else {
            _lockoutUntilMs = 0;
          }
          widget.onAppSwitchLockoutCleared?.call();
        },
        child: Scaffold(
          backgroundColor: widget.backgroundColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            flexibleSpace: const LiquidGlassAppBarBackground(),
            automaticallyImplyLeading: false,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              tooltip: 'Leave Test',
              onPressed: _testFinished
                  ? () => Navigator.pop(context)
                  : _confirmLeaveTestWithPenalty,
            ),
            title: Text(
              '${widget.unitTest.title} • ${widget.studentName} ($totalEarned / $totalMax pts)',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: isNarrow ? 14.5 : 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              if (!_testFinished)
                Padding(
                  padding: EdgeInsets.only(
                    right: (_activeSection == 2) ? 4.0 : 10.0,
                  ),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: _remainingTestSeconds <= 120
                            ? const Color(0xFFFEE2E2)
                            : (_remainingTestSeconds <= 300
                                ? const Color(0xFFFEF3C7)
                                : const Color(0xFFE0E7FF)),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: _remainingTestSeconds <= 120
                              ? const Color(0xFFFCA5A5)
                              : (_remainingTestSeconds <= 300
                                  ? const Color(0xFFFCD34D)
                                  : const Color(0xFFA5B4FC)),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.timer_outlined,
                            size: 15,
                            color: _remainingTestSeconds <= 120
                                ? const Color(0xFFB91C1C)
                                : (_remainingTestSeconds <= 300
                                    ? const Color(0xFFB45309)
                                    : const Color(0xFF3730A3)),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _formattedRemainingTime,
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 12.5,
                              color: _remainingTestSeconds <= 120
                                  ? const Color(0xFFB91C1C)
                                  : (_remainingTestSeconds <= 300
                                      ? const Color(0xFFB45309)
                                      : const Color(0xFF3730A3)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              if (_activeSection == 2 && !_testFinished)
                PopupMenuButton<VoiceRecognitionMode>(
                  tooltip: 'Switch Voice Recognition Mode',
                  initialValue: normalizeVoiceMode(_activeVoiceMode),
                  onSelected: (mode) => setState(() {
                    _activeVoiceMode = normalizeVoiceMode(mode);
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
                    padding: EdgeInsets.symmetric(
                      horizontal: isNarrow ? 6.0 : 12.0,
                    ),
                    child: Chip(
                      visualDensity: isNarrow
                          ? VisualDensity.compact
                          : VisualDensity.standard,
                      avatar: const Icon(Icons.settings_voice, size: 16),
                      label: Text(
                        _activeVoiceMode == VoiceRecognitionMode.offline
                            ? 'Offline'
                            : 'Online',
                      ),
                    ),
                  ),
                ),
            ],
          ),
          body: LiquidGlassBackdrop(
            baseColor: widget.backgroundColor,
            customBgImagePath: widget.backgroundImagePath,
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  // Top 3-Section Stepper Banner
                  LiquidGlassContainer(
                    width: double.infinity,
                    borderRadius: 0,
                    blurSigma: 24,
                    opacity: 0.44,
                    tintColor: Colors.white,
                    borderWidth: 0,
                    boxShadow: const [],
                    padding: EdgeInsets.symmetric(
                      horizontal: isNarrow ? 10 : 16,
                      vertical: isShort ? 6 : 10,
                    ),
                    child: Wrap(
                      spacing: isNarrow ? 6 : 10,
                      runSpacing: isShort ? 6 : 8,
                      alignment: WrapAlignment.center,
                      children: [
                        _buildSectionStepPill(
                          index: 0,
                          label:
                              '1. Grammar ($_grammarScore/$_grammarMaxPoints pts)',
                          icon: Icons.rule_rounded,
                          isCompact: isNarrow || isShort,
                        ),
                        _buildSectionStepPill(
                          index: 1,
                          label:
                              '2. Vocabulary ($_vocabScore/$_vocabMaxPoints pts)',
                          icon: Icons.menu_book_rounded,
                          isCompact: isNarrow || isShort,
                        ),
                        _buildSectionStepPill(
                          index: 2,
                          label:
                              '3. Pronunciation ($_pronScore/$_pronMaxPoints pts)',
                          icon: Icons.record_voice_over_rounded,
                          isCompact: isNarrow || isShort,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(
                          (isNarrow || isShort) ? 12 : 16,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 660),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 280),
                            switchInCurve: Curves.easeOutQuart,
                            child: KeyedSubtree(
                              key: ValueKey(
                                '${_testFinished}_${_activeSection}_${_grammarIdx}_${_vocabIdx}_$_pronIdx',
                              ),
                              child: _testFinished
                                  ? _buildTestSummaryCard()
                                  : _activeSection == 0
                                      ? _buildGrammarSectionCard()
                                      : _activeSection == 1
                                          ? _buildVocabularySectionCard()
                                          : _buildPronunciationWordsSectionCard(),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionStepPill({
    required int index,
    required String label,
    required IconData icon,
    bool isCompact = false,
  }) {
    final isCurrent = !_testFinished && _activeSection == index;
    final isDone = _testFinished || _activeSection > index;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 10 : 14,
        vertical: isCompact ? 5 : 8,
      ),
      decoration: BoxDecoration(
        color: isCurrent
            ? Colors.indigo
            : isDone
                ? Colors.green.shade50
                : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isCurrent
              ? Colors.indigo.shade800
              : isDone
                  ? Colors.green
                  : Colors.grey.shade300,
          width: isCurrent ? 2 : 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isDone ? Icons.check_circle : icon,
            size: isCompact ? 15 : 16,
            color: isCurrent
                ? Colors.white
                : isDone
                    ? Colors.green.shade700
                    : Colors.grey.shade700,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: isCompact ? 12 : 13,
                color: isCurrent
                    ? Colors.white
                    : isDone
                        ? Colors.green.shade800
                        : Colors.grey.shade800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  // UI FOR SECTION 1: GRAMMAR
  // --------------------------------------------------------------------------
  Widget _buildGrammarSectionCard() {
    if (_grammarQuestions.isEmpty) {
      return const SizedBox.shrink();
    }
    final q = _grammarQuestions[_grammarIdx];
    return _buildMultipleChoiceQuestionCard(
      sectionTitle: 'SECTION 1 OF 3 • GRAMMAR',
      sectionColor: Colors.indigo,
      questionNumber: _grammarIdx + 1,
      totalQuestions: _grammarQuestions.length,
      question: q,
      selectedOption: _grammarSelectedOption,
      answered: _grammarAnswered,
      onSelectOption: _selectGrammarOption,
      onNext: _nextGrammarQuestion,
      nextButtonLabel: _grammarIdx + 1 < _grammarQuestions.length
          ? 'Next Grammar Question'
          : 'Continue to Section 2: Vocabulary →',
    );
  }

  // --------------------------------------------------------------------------
  // UI FOR SECTION 2: VOCABULARY
  // --------------------------------------------------------------------------
  Widget _buildVocabularySectionCard() {
    if (_vocabQuestions.isEmpty) {
      return const SizedBox.shrink();
    }
    final q = _vocabQuestions[_vocabIdx];
    return _buildMultipleChoiceQuestionCard(
      sectionTitle: 'SECTION 2 OF 3 • VOCABULARY',
      sectionColor: Colors.teal.shade700,
      questionNumber: _vocabIdx + 1,
      totalQuestions: _vocabQuestions.length,
      question: q,
      selectedOption: _vocabSelectedOption,
      answered: _vocabAnswered,
      onSelectOption: _selectVocabOption,
      onNext: _nextVocabQuestion,
      nextButtonLabel: _vocabIdx + 1 < _vocabQuestions.length
          ? 'Next Vocabulary Question'
          : 'Continue to 3. Pronunciation →',
    );
  }

  Widget _buildMultipleChoiceQuestionCard({
    required String sectionTitle,
    required Color sectionColor,
    required int questionNumber,
    required int totalQuestions,
    required TestQuestionItem question,
    required int? selectedOption,
    required bool answered,
    required void Function(int) onSelectOption,
    required VoidCallback onNext,
    required String nextButtonLabel,
  }) {
    final bool isSelectedCorrect =
        answered && selectedOption == question.correctIndex;
    final viewport = MediaQuery.sizeOf(context);
    final isNarrow = viewport.width < 380;
    final isShort = viewport.height < 520;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: EdgeInsets.all(isNarrow ? 14 : (isShort ? 16 : 24)),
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
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: sectionColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      sectionTitle,
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                        color: sectionColor,
                      ),
                    ),
                  ),
                  Text(
                    'Question $questionNumber of $totalQuestions • $kPointsPerTestItem pts',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF475569),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: isShort ? 10 : 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    simplifyPromptForStudents(question.prompt),
                    style: TextStyle(
                      fontSize: isNarrow ? 17.5 : 19,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Listen to Question',
                  icon: Icon(Icons.volume_up_rounded, color: sectionColor),
                  onPressed: () =>
                      speakWordAloud(simplifyPromptForStudents(question.prompt)),
                ),
              ],
            ),
            SizedBox(height: isShort ? 12 : 18),
            ...List.generate(question.options.length, (i) {
              final opt = question.options[i];
              final isSelected = selectedOption == i;
              final isCorrect = i == question.correctIndex;

              Color bgColor = Colors.grey.shade50;
              Color borderColor = Colors.grey.shade300;
              if (answered) {
                if (isCorrect) {
                  bgColor = Colors.green.shade50;
                  borderColor = Colors.green;
                } else if (isSelected) {
                  bgColor = Colors.red.shade50;
                  borderColor = Colors.red;
                }
              } else if (isSelected) {
                bgColor = sectionColor.withValues(alpha: 0.08);
                borderColor = sectionColor;
              }

              final optionLetter = String.fromCharCode(65 + i); // A, B, C, D

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  onTap: answered ? null : () => onSelectOption(i),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isNarrow ? 12 : 16,
                      vertical: isShort ? 10 : 14,
                    ),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: borderColor,
                        width: answered && (isCorrect || isSelected) ? 2.5 : 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: answered && isCorrect
                              ? Colors.green
                              : answered && isSelected
                                  ? Colors.red
                                  : sectionColor.withValues(alpha: 0.15),
                          child: Text(
                            optionLetter,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: answered && (isCorrect || isSelected)
                                  ? Colors.white
                                  : sectionColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            opt,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1E293B),
                            ),
                          ),
                        ),
                        if (answered && isCorrect && isSelected) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            margin: const EdgeInsets.only(right: 6),
                            decoration: BoxDecoration(
                              color: Colors.green.shade700,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text(
                              '+2 pts',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                        if (answered && isCorrect)
                          const Icon(Icons.check_circle, color: Colors.green),
                        if (answered && isSelected && !isCorrect)
                          const Icon(Icons.cancel, color: Colors.red),
                      ],
                    ),
                  ),
                ),
              );
            }),
            if (answered) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelectedCorrect
                      ? Colors.green.shade50
                      : Colors.red.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelectedCorrect
                        ? Colors.green.shade200
                        : Colors.red.shade200,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      isSelectedCorrect
                          ? Icons.stars_rounded
                          : Icons.error_outline_rounded,
                      size: 18,
                      color: isSelectedCorrect
                          ? Colors.green.shade700
                          : Colors.red.shade700,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        isSelectedCorrect
                            ? 'Correct! +2 pts awarded'
                            : 'Incorrect • 0 pts',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: isSelectedCorrect
                              ? Colors.green.shade800
                              : Colors.red.shade800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (question.explanation.isNotEmpty) ...[
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.indigo.shade100),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline,
                          size: 18, color: Colors.indigo),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          question.explanation,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1E3A8A),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: sectionColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(
                    nextButtonLabel,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  onPressed: onNext,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------------------------------
  // UI FOR SECTION 3: PRONUNCIATION (WORDS ONLY!)
  // Same style & voice recognition as StudentPronunciationQuizScreen
  // --------------------------------------------------------------------------
  Widget _buildPronunciationWordsSectionCard() {
    final total = _pronWords.length;
    if (total == 0) {
      return const SizedBox.shrink();
    }
    final viewport = MediaQuery.sizeOf(context);
    final isNarrow = viewport.width < 380;
    final isShort = viewport.height < 520;
    final imageBoxHeight = isShort ? 140.0 : (isNarrow ? 185.0 : 240.0);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: EdgeInsets.all(isNarrow ? 14 : (isShort ? 16 : 22)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              child: Wrap(
                spacing: 8,
                runSpacing: 6,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      '3. PRONUNCIATION',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                  Text(
                    'Word ${_pronIdx + 1} of $total • $kPointsPerTestItem pts (Score: $_pronScore / $_pronMaxPoints pts)',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF475569),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: isShort ? 10 : 16),
            // Picture Box (supports 1 or multiple teacher-uploaded pictures)
            Container(
              height: _currentPronWord.imagePaths.isNotEmpty
                  ? imageBoxHeight
                  : null,
              constraints: _currentPronWord.imagePaths.isNotEmpty
                  ? null
                  : BoxConstraints(minHeight: isShort ? 130.0 : 185.0),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: _currentPronWord.imagePaths.isNotEmpty
                  ? Row(
                      children: _currentPronWord.imagePaths.map((imgPath) {
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: buildUnitTestImage(
                                imgPath,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    )
                  : Center(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.record_voice_over,
                              size: isShort ? 46 : 64,
                              color: Colors.deepPurple,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Say the word: "${_currentPronWord.word}"',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isNarrow ? 17 : 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
            SizedBox(height: isShort ? 12 : 18),

            // Word Prompt + Pronunciation Speaker Button
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 6,
                children: [
                  Text(
                    _currentPronWord.word,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontSize: isNarrow ? 26 : 30,
                          fontWeight: FontWeight.w900,
                          color: _wordRevealed
                              ? (_pronouncedCorrectly
                                  ? Colors.green.shade700
                                  : Colors.orange.shade800)
                              : Colors.indigo.shade900,
                        ),
                  ),
                  if (_wordRevealed && _pronouncedCorrectly)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.shade700,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        '+2 pts',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  if (_wordRevealed)
                    IconButton(
                      tooltip: 'Hear Correct Pronunciation',
                      icon: const Icon(Icons.volume_up),
                      onPressed: () =>
                          _speakCorrectPronunciation(_currentPronWord.word),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              _spokenText.isEmpty
                  ? 'Read the word aloud clearly (Attempt ${_attemptsUsed + 1} of $maxAttemptsPerWord)'
                  : 'Heard: "$_spokenText"',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: isShort ? 14 : 22),
            Wrap(
              spacing: 12,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                if (!_wordRevealed)
                  FilledButton.icon(
                    onPressed: _toggleListenWord,
                    icon: Icon(_isListening ? Icons.stop : Icons.mic),
                    label: Text(
                      _isListening ? 'Stop Listening' : 'Speak Word',
                    ),
                  ),
                if (!_wordRevealed)
                  OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _wordRevealed = true;
                        _pronouncedCorrectly = false;
                      });
                      _speakCorrectPronunciation(_currentPronWord.word);
                    },
                    child: const Text('Reveal / Skip'),
                  ),
                if (_wordRevealed)
                  FilledButton.tonalIcon(
                    onPressed: _nextPronunciationWord,
                    icon: const Icon(Icons.arrow_forward),
                    label: Text(
                      _pronIdx + 1 < total
                          ? 'Next Word'
                          : 'Finish Unit Test & Submit Score ✓',
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------------------------------
  // FINAL TEST SUMMARY CARD
  // --------------------------------------------------------------------------
  Widget _buildTestSummaryCard() {
    final totalScore = _grammarScore + _vocabScore + _pronScore;
    final maxScore = _totalMaxPoints;
    final pct = maxScore > 0 ? ((totalScore / maxScore) * 100).round() : 0;
    final viewport = MediaQuery.sizeOf(context);
    final isNarrow = viewport.width < 380;
    final isShort = viewport.height < 520;

    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Padding(
        padding: EdgeInsets.all(isNarrow ? 16 : (isShort ? 18 : 28)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.emoji_events_rounded,
              size: isShort ? 52 : 72,
              color: Colors.amber,
            ),
            const SizedBox(height: 10),
            Text(
              'Unit Test Completed!',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFF0F172A),
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              '${widget.unitTest.title} • Student: ${widget.studentName}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Color(0xFF475569),
              ),
            ),
            SizedBox(height: isShort ? 12 : 20),
            Container(
              padding: EdgeInsets.all(isNarrow ? 14 : 18),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.indigo.shade100),
              ),
              child: Column(
                children: [
                  _buildScoreBreakdownRow(
                    '1. Grammar (${_grammarQuestions.length} × $kPointsPerTestItem pts)',
                    _grammarScore,
                    _grammarMaxPoints,
                    Icons.rule_rounded,
                    Colors.indigo,
                  ),
                  const Divider(height: 18),
                  _buildScoreBreakdownRow(
                    '2. Vocabulary (${_vocabQuestions.length} × $kPointsPerTestItem pts)',
                    _vocabScore,
                    _vocabMaxPoints,
                    Icons.menu_book_rounded,
                    Colors.teal.shade700,
                  ),
                  const Divider(height: 18),
                  _buildScoreBreakdownRow(
                    '3. Pronunciation (${_pronWords.length} × $kPointsPerTestItem pts)',
                    _pronScore,
                    _pronMaxPoints,
                    Icons.record_voice_over_rounded,
                    Colors.deepPurple,
                  ),
                  const Divider(height: 22, thickness: 1.5),
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 10,
                      runSpacing: 4,
                      children: [
                        const Text(
                          'TOTAL TEST SCORE',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        Text(
                          '$totalScore / $maxScore pts ($pct%)',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: isNarrow ? 18 : 20,
                            color: Colors.indigo,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: isShort ? 14 : 20),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  horizontal: isNarrow ? 20 : 28,
                  vertical: 14,
                ),
              ),
              icon: const Icon(Icons.check_circle_outline),
              label: const Text(
                'Return to Unit Dashboard',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreBreakdownRow(
    String label,
    int score,
    int total,
    IconData icon,
    Color color,
  ) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Color(0xFF1E293B),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            '$score / $total pts',
            textAlign: TextAlign.end,
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 15,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// TEACHER .EXE UNIT TEST EDITOR DIALOG
// Allows the teacher on Windows .exe to edit Test Title, Code, Grammar Qs,
// Vocabulary Qs, and Pronunciation Words!
// ============================================================================
class TeacherUnitTestEditorDialog extends StatefulWidget {
  final UnitTestModel unitTest;
  final VoidCallback onSaved;

  const TeacherUnitTestEditorDialog({
    super.key,
    required this.unitTest,
    required this.onSaved,
  });

  @override
  State<TeacherUnitTestEditorDialog> createState() =>
      _TeacherUnitTestEditorDialogState();
}

class _TeacherUnitTestEditorDialogState
    extends State<TeacherUnitTestEditorDialog>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late TextEditingController _titleCtrl;
  late TextEditingController _descCtrl;
  late TextEditingController _codeCtrl;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _titleCtrl = TextEditingController(text: widget.unitTest.title);
    _descCtrl = TextEditingController(text: widget.unitTest.description);
    _codeCtrl = TextEditingController(text: widget.unitTest.accessCode);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _codeCtrl.dispose();
    super.dispose();
  }

  void _addOrEditQuestionDialog(
    List<TestQuestionItem> list, {
    TestQuestionItem? existing,
    required String sectionName,
  }) {
    final promptCtrl = TextEditingController(text: existing?.prompt ?? '');
    final opt0Ctrl = TextEditingController(
        text: existing != null && existing.options.isNotEmpty
            ? existing.options[0]
            : '');
    final opt1Ctrl = TextEditingController(
        text: existing != null && existing.options.length > 1
            ? existing.options[1]
            : '');
    final opt2Ctrl = TextEditingController(
        text: existing != null && existing.options.length > 2
            ? existing.options[2]
            : '');
    final opt3Ctrl = TextEditingController(
        text: existing != null && existing.options.length > 3
            ? existing.options[3]
            : '');
    final expCtrl = TextEditingController(text: existing?.explanation ?? '');
    int correctIdx = existing?.correctIndex ?? 0;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(existing == null
              ? 'Add $sectionName Question'
              : 'Edit $sectionName Question'),
          content: SizedBox(
            width: 520,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: promptCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Question Prompt',
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 12),
                  for (int i = 0; i < 4; i++) ...[
                    Row(
                      children: [
                        Radio<int>(
                          value: i,
                          groupValue: correctIdx,
                          onChanged: (v) {
                            if (v != null) {
                              setDialogState(() => correctIdx = v);
                            }
                          },
                        ),
                        Expanded(
                          child: TextField(
                            controller: [opt0Ctrl, opt1Ctrl, opt2Ctrl, opt3Ctrl][i],
                            decoration: InputDecoration(
                              labelText:
                                  'Option ${String.fromCharCode(65 + i)} ${correctIdx == i ? "(Correct Answer ✓)" : ""}',
                              isDense: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                  ],
                  TextField(
                    controller: expCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Explanation / Grammar Rule Note (Optional)',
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
            FilledButton(
              onPressed: () {
                final prompt = promptCtrl.text.trim();
                if (prompt.isEmpty) return;
                final opts = [
                  opt0Ctrl.text.trim().isEmpty ? 'Option A' : opt0Ctrl.text.trim(),
                  opt1Ctrl.text.trim().isEmpty ? 'Option B' : opt1Ctrl.text.trim(),
                  opt2Ctrl.text.trim().isEmpty ? 'Option C' : opt2Ctrl.text.trim(),
                  opt3Ctrl.text.trim().isEmpty ? 'Option D' : opt3Ctrl.text.trim(),
                ];
                setState(() {
                  if (existing != null) {
                    existing.prompt = prompt;
                    existing.options = opts;
                    existing.correctIndex = correctIdx;
                    existing.explanation = expCtrl.text.trim();
                  } else {
                    list.add(
                      TestQuestionItem(
                        id: 'q_${DateTime.now().millisecondsSinceEpoch}',
                        prompt: prompt,
                        options: opts,
                        correctIndex: correctIdx,
                        explanation: expCtrl.text.trim(),
                      ),
                    );
                  }
                });
                Navigator.pop(ctx);
              },
              child: const Text('Save Question'),
            ),
          ],
        ),
      ),
    );
  }

  Future<String?> _generatePronunciationWordPictureOnline(
    String word,
    int variationIndex,
  ) async {
    final query = word.trim().isEmpty ? 'English vocabulary' : word.trim();
    final syncService = GoogleDriveSyncService();
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 6)
      ..userAgent = 'EnglishGrade11App/1.0 (https://vocabbank.edu)';

    Future<List<int>?> fetchBytes(String urlStr, {Duration timeout = const Duration(seconds: 6)}) async {
      try {
        final req = await client.getUrl(Uri.parse(urlStr));
        req.headers.set('User-Agent', 'EnglishGrade11App/1.0');
        req.followRedirects = true;
        req.maxRedirects = 5;
        final resp = await req.close().timeout(timeout);
        if (resp.statusCode == 200) {
          final builder = BytesBuilder(copy: false);
          await for (final chunk in resp) {
            builder.add(chunk);
          }
          final bytes = builder.takeBytes();
          if (bytes.length > 400) return bytes;
        }
      } catch (_) {}
      return null;
    }

    Future<String?> saveToBank(List<int> bytes) async {
      final tempFile = File(
        '${Directory.systemTemp.path}${Platform.pathSeparator}pron_word_${DateTime.now().millisecondsSinceEpoch}_$variationIndex.jpg',
      );
      await tempFile.writeAsBytes(bytes, flush: true);
      final banked = await syncService.copyTeacherImageToBank(tempFile.path);
      try {
        if (await tempFile.exists()) await tempFile.delete();
      } catch (_) {}
      return banked.isNotEmpty ? banked : tempFile.path;
    }

    try {
      // 1. Instant Wikimedia Commons search API with variation cycling
      final wikiApiUrl =
          'https://commons.wikimedia.org/w/api.php?action=query&generator=search&gsrnamespace=6&gsrsearch=${Uri.encodeComponent('filetype:bitmap $query')}&gsrlimit=15&prop=imageinfo&iiprop=url&iiurlwidth=640&format=json';
      final req = await client.getUrl(Uri.parse(wikiApiUrl));
      req.headers.set('User-Agent', 'EnglishGrade11App/1.0');
      final resp = await req.close().timeout(const Duration(seconds: 5));
      if (resp.statusCode == 200) {
        final body = await resp.transform(utf8.decoder).join();
        final decoded = jsonDecode(body);
        final queryMap = decoded is Map ? decoded['query'] : null;
        final pages = queryMap is Map ? queryMap['pages'] : null;
        if (pages is Map && pages.isNotEmpty) {
          final urls = <String>[];
          for (final page in pages.values) {
            if (page is Map) {
              final infoList = page['imageinfo'];
              if (infoList is List && infoList.isNotEmpty) {
                final info = infoList.first;
                if (info is Map) {
                  final u =
                      (info['thumburl'] ?? info['url'])?.toString() ?? '';
                  if (u.startsWith('http')) {
                    urls.add(u);
                  }
                }
              }
            }
          }
          if (urls.isNotEmpty) {
            final chosenUrl = urls[variationIndex % urls.length];
            final bytes = await fetchBytes(chosenUrl);
            if (bytes != null) {
              client.close();
              return await saveToBank(bytes);
            }
          }
        }
      }
    } catch (_) {}

    // 2. Fallback to Pollinations AI illustration
    final seed = variationIndex + Random().nextInt(99999);
    final pollinationsUrl =
        'https://image.pollinations.ai/prompt/${Uri.encodeComponent('Educational vocabulary flashcard illustration of: $query, clean colorful icon art, no text')}?width=512&height=512&nologo=true&seed=$seed';
    final pollBytes = await fetchBytes(
      pollinationsUrl,
      timeout: const Duration(seconds: 7),
    );
    if (pollBytes != null) {
      client.close();
      return await saveToBank(pollBytes);
    }

    // 3. Fallback to Picsum with variation seed
    final picsumUrl =
        'https://picsum.photos/seed/${Uri.encodeComponent('$query-$seed')}/512/512';
    final picsumBytes = await fetchBytes(picsumUrl);
    client.close();
    if (picsumBytes != null) {
      return await saveToBank(picsumBytes);
    }

    // 4. Final fallback to GoogleDriveSyncService.generatePictureForWord
    final generated = await syncService.generatePictureForWord(
      query,
      variation: variationIndex,
    );
    return generated.isNotEmpty ? generated : null;
  }

  Future<void> _addOrEditPronunciationWordDialog({VocabWord? existing}) async {
    final wordCtrl = TextEditingController(text: existing?.word ?? '');
    List<String> images = List<String>.from(existing?.imagePaths ?? []);
    bool isGeneratingImage = false;
    int variationIndex = 0;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(existing == null
              ? 'Add Pronunciation Word (Single Word)'
              : 'Edit Pronunciation Word'),
          content: SizedBox(
            width: 480,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: wordCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Word to Pronounce (Single Word)',
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Live Image Preview Container
                  Container(
                    height: 160,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.indigo.shade100, width: 1.5),
                    ),
                    child: isGeneratingImage
                        ? const Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CircularProgressIndicator(),
                                SizedBox(height: 10),
                                Text(
                                  'Generating picture online...',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.indigo,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : images.isNotEmpty
                            ? ClipRRect(
                                key: ValueKey(images.first),
                                borderRadius: BorderRadius.circular(12),
                                child: buildUnitTestImage(
                                  images.first,
                                  fit: BoxFit.contain,
                                ),
                              )
                            : const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(12),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.image_search_rounded,
                                        size: 44,
                                        color: Colors.grey,
                                      ),
                                      SizedBox(height: 6),
                                      Text(
                                        'No picture selected yet — Pick a file or Generate Online',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF64748B),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      FilledButton.tonalIcon(
                        icon: const Icon(Icons.add_photo_alternate),
                        label: const Text('Pick Picture'),
                        onPressed: isGeneratingImage
                            ? null
                            : () async {
                                final picked = await ImagePicker()
                                    .pickImage(source: ImageSource.gallery);
                                if (picked != null && picked.path.isNotEmpty) {
                                  final bankedPath =
                                      await GoogleDriveSyncService()
                                          .copyTeacherImageToBank(picked.path);
                                  if (ctx.mounted) {
                                    setDialogState(() {
                                      images = [
                                        bankedPath.isNotEmpty
                                            ? bankedPath
                                            : picked.path
                                      ];
                                    });
                                  }
                                }
                              },
                      ),
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                        ),
                        icon: Icon(
                          images.isEmpty
                              ? Icons.auto_awesome
                              : Icons.refresh_rounded,
                        ),
                        label: Text(
                          images.isEmpty
                              ? '✨ Generate Picture Online'
                              : '🔄 Generate New Picture',
                        ),
                        onPressed: isGeneratingImage
                            ? null
                            : () async {
                                final targetWord = wordCtrl.text.trim();
                                setDialogState(() {
                                  isGeneratingImage = true;
                                });
                                final currentVar = variationIndex;
                                variationIndex++;
                                final generatedPath =
                                    await _generatePronunciationWordPictureOnline(
                                  targetWord.isEmpty
                                      ? (existing?.word ?? 'English')
                                      : targetWord,
                                  currentVar,
                                );
                                if (ctx.mounted) {
                                  setDialogState(() {
                                    isGeneratingImage = false;
                                    if (generatedPath != null &&
                                        generatedPath.isNotEmpty) {
                                      images = [generatedPath];
                                    }
                                  });
                                }
                              },
                      ),
                    ],
                  ),
                  if (images.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      images.first,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: isGeneratingImage
                  ? null
                  : () {
                      final w = wordCtrl.text.trim();
                      if (w.isEmpty) return;
                      setState(() {
                        if (existing != null) {
                          existing.word = w;
                          existing.imagePaths = images;
                        } else {
                          widget.unitTest.pronunciationWords.add(
                            VocabWord(
                              id: 'pw_${DateTime.now().millisecondsSinceEpoch}',
                              word: w,
                              imagePaths: images,
                            ),
                          );
                        }
                      });
                      Navigator.pop(ctx);
                    },
              child: const Text('Save Word'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewport = MediaQuery.sizeOf(context);
    final isNarrow = viewport.width < 420;
    final isShort = viewport.height < 520;
    final headerAndFields = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final titleField = TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(
                labelText: 'Unit Test Title',
                isDense: true,
              ),
            );
            final codeField = TextField(
              controller: _codeCtrl,
              decoration: const InputDecoration(
                labelText: 'Unlock Code',
                isDense: true,
              ),
            );
            if (constraints.maxWidth >= 400) {
              return Row(
                children: [
                  Expanded(flex: 3, child: titleField),
                  const SizedBox(width: 10),
                  Expanded(flex: 1, child: codeField),
                ],
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                titleField,
                const SizedBox(height: 8),
                codeField,
              ],
            );
          },
        ),
        SizedBox(height: isShort ? 6 : 8),
        TextField(
          controller: _descCtrl,
          decoration: const InputDecoration(
            labelText: 'Test Description',
            isDense: true,
          ),
        ),
        SizedBox(height: isShort ? 6 : 10),
      ],
    );

    final tabBar = TabBar(
      controller: _tabController,
      labelColor: Colors.indigo,
      isScrollable: isNarrow,
      tabAlignment: isNarrow ? TabAlignment.start : TabAlignment.fill,
      tabs: const [
        Tab(text: '1. Grammar'),
        Tab(text: '2. Vocabulary'),
        Tab(text: '3. Pronunciation'),
      ],
    );

    final tabViews = TabBarView(
      controller: _tabController,
      children: [
        _buildQuestionListTab(
          widget.unitTest.grammarQuestions,
          'Grammar',
        ),
        _buildQuestionListTab(
          widget.unitTest.vocabularyQuestions,
          'Vocabulary',
        ),
        _buildPronunciationWordsTab(),
      ],
    );

    return Dialog(
      insetPadding: EdgeInsets.all((isNarrow || isShort) ? 10 : 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 780,
          maxHeight: min(680.0, max(240.0, viewport.height - 20)),
        ),
        child: Padding(
          padding: EdgeInsets.all((isNarrow || isShort) ? 12 : 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.edit_note_rounded,
                    size: 28,
                    color: Colors.indigo,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Teacher Test Editor — ${widget.unitTest.title}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: isNarrow ? 16 : 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    visualDensity: isShort
                        ? VisualDensity.compact
                        : VisualDensity.standard,
                    padding: isShort ? EdgeInsets.zero : null,
                    constraints: isShort
                        ? const BoxConstraints(minWidth: 36, minHeight: 36)
                        : null,
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              SizedBox(height: isShort ? 4 : 12),
              if (isShort)
                Expanded(
                  child: NestedScrollView(
                    headerSliverBuilder: (_, __) => [
                      SliverToBoxAdapter(child: headerAndFields),
                      SliverToBoxAdapter(child: tabBar),
                    ],
                    body: tabViews,
                  ),
                )
              else ...[
                headerAndFields,
                tabBar,
                Expanded(child: tabViews),
              ],
              Divider(height: isShort ? 8 : 16),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.end,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    FilledButton.icon(
                      icon: const Icon(Icons.save),
                      label: const Text('Save & Sync Unit Test'),
                      onPressed: () {
                        widget.unitTest.title = _titleCtrl.text.trim();
                        widget.unitTest.description = _descCtrl.text.trim();
                        widget.unitTest.accessCode = _codeCtrl.text.trim();
                        widget.onSaved();
                        Navigator.pop(context);
                      },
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

  Widget _buildQuestionListTab(
      List<TestQuestionItem> questions, String sectionName) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Align(
              alignment: Alignment.centerRight,
              child: FilledButton.tonalIcon(
                icon: const Icon(Icons.add),
                label: Text('Add $sectionName Question'),
                onPressed: () => _addOrEditQuestionDialog(
                  questions,
                  sectionName: sectionName,
                ),
              ),
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (ctx, i) {
              final q = questions[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(
                    'Q${i + 1}: ${q.prompt}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Options: ${q.options.join(" | ")} • Answer: ${q.options[q.correctIndex]}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 36,
                          minHeight: 36,
                        ),
                        icon: const Icon(Icons.edit, color: Colors.indigo),
                        onPressed: () => _addOrEditQuestionDialog(
                          questions,
                          existing: q,
                          sectionName: sectionName,
                        ),
                      ),
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 36,
                          minHeight: 36,
                        ),
                        icon:
                            const Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () {
                          setState(() => questions.removeAt(i));
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
            childCount: questions.length,
          ),
        ),
      ],
    );
  }

  Widget _buildPronunciationWordsTab() {
    final words = widget.unitTest.pronunciationWords;
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: const Text(
                      'Single words only for checking pronunciation at the end of class:',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ),
                  FilledButton.tonalIcon(
                    icon: const Icon(Icons.add),
                    label: const Text('Add Pronunciation Word'),
                    onPressed: () => _addOrEditPronunciationWordDialog(),
                  ),
                ],
              ),
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (ctx, i) {
              final w = words[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: SizedBox(
                    width: 48,
                    height: 48,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: buildUnitTestImage(w.primaryImage, fit: BoxFit.cover),
                    ),
                  ),
                  title: Text(
                    w.word,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    w.primaryImage.isEmpty
                        ? 'No picture attached'
                        : w.primaryImage,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 34,
                          minHeight: 34,
                        ),
                        icon: const Icon(Icons.volume_up, color: Colors.indigo),
                        onPressed: () => speakWordAloud(w.word),
                      ),
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 34,
                          minHeight: 34,
                        ),
                        icon: const Icon(Icons.edit, color: Colors.indigo),
                        onPressed: () =>
                            _addOrEditPronunciationWordDialog(existing: w),
                      ),
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 34,
                          minHeight: 34,
                        ),
                        icon:
                            const Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () {
                          setState(() => words.removeAt(i));
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
            childCount: words.length,
          ),
        ),
      ],
    );
  }
}
