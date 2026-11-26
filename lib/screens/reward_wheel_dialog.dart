import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Default classroom rewards displayed on the 1,000-point Spin-to-Win wheel.
const List<String> kDefaultRewardWheelItems = [
  '🎁 +50 Bonus Points',
  '⭐ +3 Gold Stars',
  '🍬 Class Candy / Treat',
  '👑 Student of the Day',
  '✏️ Homework Pass',
  '🏅 +100 Bonus Points',
  '👏 Class Shout-Out',
  '🎟️ Pick Next Class Game',
];

const List<Color> _kWheelSliceColors = [
  Color(0xFFEF4444), // Red
  Color(0xFFF59E0B), // Amber
  Color(0xFF10B981), // Emerald
  Color(0xFF3B82F6), // Blue
  Color(0xFF8B5CF6), // Violet
  Color(0xFFEC4899), // Pink
  Color(0xFF14B8A6), // Teal
  Color(0xFFF97316), // Orange
];

/// Represents one recorded spin result for display & history tracking.
class RewardSpinResult {
  final String studentName;
  final String rewardLabel;
  final int bonusPoints;
  final int bonusStars;
  final bool isPreviewSpin;

  const RewardSpinResult({
    required this.studentName,
    required this.rewardLabel,
    required this.bonusPoints,
    required this.bonusStars,
    required this.isPreviewSpin,
  });
}

/// Interactive Spin-to-Win Reward Wheel dialog shared by the Windows Teacher `.exe`
/// and Student Android `.apk`.
///
/// Students earn 1 spin every [pointsPerSpin] points (default: 1,000 pts).
class RewardWheelDialog extends StatefulWidget {
  final String initialStudentName;
  final Map<String, int> studentPointsByNormalizedName;
  final Map<String, String> studentDisplayNamesByNormalized;
  final Map<String, int> spinsUsedByStudent;
  final Map<String, List<Map<String, dynamic>>> rewardHistoryByStudent;
  final List<String> rewardItems;
  final int pointsPerSpin;
  final bool isTeacherMode;
  final String teacherModePassword;
  final Future<void> Function(String text) onSpeakAnnouncement;
  final Future<void> Function(RewardSpinResult result) onSpinCompleted;
  final Future<void> Function(List<String> updatedItems, int updatedThreshold)?
      onSaveTeacherConfig;

  const RewardWheelDialog({
    super.key,
    required this.initialStudentName,
    required this.studentPointsByNormalizedName,
    required this.studentDisplayNamesByNormalized,
    required this.spinsUsedByStudent,
    required this.rewardHistoryByStudent,
    required this.rewardItems,
    required this.pointsPerSpin,
    required this.isTeacherMode,
    this.teacherModePassword = 'teacher11',
    required this.onSpeakAnnouncement,
    required this.onSpinCompleted,
    this.onSaveTeacherConfig,
  });

  @override
  State<RewardWheelDialog> createState() => _RewardWheelDialogState();
}

class _RewardWheelDialogState extends State<RewardWheelDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _spinController;
  late Animation<double> _angleAnimation;
  double _currentAngle = 0.0;
  bool _isSpinning = false;
  late bool _isTeacher;

  late String _activeStudentKey;
  late List<String> _items;
  late int _threshold;
  late Map<String, int> _localSpinsUsed;
  late Map<String, List<Map<String, dynamic>>> _localHistory;
  late Map<String, int> _localPoints;
  String? _lastWonReward;

  @override
  void initState() {
    super.initState();
    _isTeacher = widget.isTeacherMode;
    _spinController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3800),
    );
    _angleAnimation = AlwaysStoppedAnimation<double>(_currentAngle);

    _items = List<String>.from(
      widget.rewardItems.isNotEmpty
          ? widget.rewardItems
          : kDefaultRewardWheelItems,
    );
    _threshold = widget.pointsPerSpin > 0 ? widget.pointsPerSpin : 1000;
    _localSpinsUsed = Map<String, int>.from(widget.spinsUsedByStudent);
    _localPoints = Map<String, int>.from(widget.studentPointsByNormalizedName);
    _localHistory = widget.rewardHistoryByStudent.map(
      (k, v) => MapEntry(k, List<Map<String, dynamic>>.from(v)),
    );

    final normalizedInitial = widget.initialStudentName.trim().toLowerCase();
    if (_localPoints.containsKey(normalizedInitial)) {
      _activeStudentKey = normalizedInitial;
    } else if (widget.isTeacherMode && _localPoints.isNotEmpty) {
      // Default Teacher view to the first student with an available spin, else top scorer.
      String bestKey = _localPoints.keys.first;
      for (final key in _localPoints.keys) {
        if (_availableSpinsFor(key) > 0) {
          bestKey = key;
          break;
        }
      }
      _activeStudentKey = bestKey;
    } else {
      _activeStudentKey = normalizedInitial;
    }
  }

  @override
  void dispose() {
    _spinController.dispose();
    super.dispose();
  }

  String get _activeDisplayName =>
      widget.studentDisplayNamesByNormalized[_activeStudentKey] ??
      (widget.initialStudentName.trim().isNotEmpty
          ? widget.initialStudentName
          : 'Student');

  int get _activePoints => _localPoints[_activeStudentKey] ?? 0;

  int _availableSpinsFor(String normalizedKey) {
    final pts = _localPoints[normalizedKey] ?? 0;
    final earned = pts ~/ _threshold;
    final used = _localSpinsUsed[normalizedKey] ?? 0;
    return max(0, earned - used);
  }

  int get _availableSpins => _availableSpinsFor(_activeStudentKey);

  ({int bonusPoints, int bonusStars}) _parseBonusFromLabel(String label) {
    final ptsMatch =
        RegExp(r'\+(\d+)\s*(?:bonus\s*)?(?:pts|points?)', caseSensitive: false)
            .firstMatch(label);
    final starsMatch =
        RegExp(r'\+(\d+)\s*(?:gold\s*)?stars?', caseSensitive: false)
            .firstMatch(label);
    return (
      bonusPoints:
          ptsMatch != null ? (int.tryParse(ptsMatch.group(1)!) ?? 0) : 0,
      bonusStars:
          starsMatch != null ? (int.tryParse(starsMatch.group(1)!) ?? 0) : 0,
    );
  }

  Future<void> _startSpin({bool previewMode = false}) async {
    if (_isSpinning || _items.isEmpty) return;
    if (!previewMode && _availableSpins <= 0) return;

    final rng = Random();
    final n = _items.length;
    final sliceAngle = (2 * pi) / n;
    final chosenIndex = rng.nextInt(n);

    // Top pointer sits at -pi / 2. Slice `i` starts at (-pi / 2) + i * sliceAngle.
    // Rotating the wheel clockwise by `delta` places slice `i` center under top pointer
    // when (currentAngle + i * sliceAngle + sliceAngle / 2) % (2*pi) == 0.
    final jitter = (rng.nextDouble() - 0.5) * sliceAngle * 0.65;
    final desiredRemainder =
        (-(chosenIndex * sliceAngle + sliceAngle / 2) + jitter) % (2 * pi);
    final normalizedDesired =
        desiredRemainder < 0 ? desiredRemainder + (2 * pi) : desiredRemainder;
    final currentNormalized = _currentAngle % (2 * pi);
    double forwardDelta = normalizedDesired - currentNormalized;
    if (forwardDelta <= 0) forwardDelta += 2 * pi;

    final extraSpins = (5 + rng.nextInt(3)) * 2 * pi;
    final targetAngle = _currentAngle + extraSpins + forwardDelta;

    setState(() {
      _isSpinning = true;
      _lastWonReward = null;
    });
    HapticFeedback.mediumImpact();

    _angleAnimation = Tween<double>(
      begin: _currentAngle,
      end: targetAngle,
    ).animate(
      CurvedAnimation(parent: _spinController, curve: Curves.easeOutQuart),
    );

    _spinController.reset();
    await _spinController.forward();

    final wonLabel = _items[chosenIndex];
    final bonus = previewMode
        ? (bonusPoints: 0, bonusStars: 0)
        : _parseBonusFromLabel(wonLabel);

    _currentAngle = targetAngle % (2 * pi);

    if (!previewMode) {
      _localSpinsUsed[_activeStudentKey] =
          (_localSpinsUsed[_activeStudentKey] ?? 0) + 1;
      if (bonus.bonusPoints > 0) {
        _localPoints[_activeStudentKey] = _activePoints + bonus.bonusPoints;
      }
      final historyList =
          List<Map<String, dynamic>>.from(_localHistory[_activeStudentKey] ?? []);
      historyList.insert(0, {
        'reward': wonLabel,
        'wonAt': DateTime.now().toIso8601String(),
        'pointsAtSpin': _activePoints,
      });
      _localHistory[_activeStudentKey] = historyList;
    }

    if (!mounted) return;
    setState(() {
      _isSpinning = false;
      _lastWonReward = wonLabel;
    });

    HapticFeedback.heavyImpact();
    await widget.onSpeakAnnouncement(
      previewMode
          ? 'Preview spin landed on: $wonLabel'
          : 'Congratulations $_activeDisplayName! You won $wonLabel!',
    );

    await widget.onSpinCompleted(
      RewardSpinResult(
        studentName: _activeDisplayName,
        rewardLabel: wonLabel,
        bonusPoints: bonus.bonusPoints,
        bonusStars: bonus.bonusStars,
        isPreviewSpin: previewMode,
      ),
    );
  }

  Future<void> _openCustomizeRewardsDialog() async {
    if (!_isTeacher || widget.onSaveTeacherConfig == null) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => CustomizeRewardWheelDialog(
        currentItems: _items,
        currentThreshold: _threshold,
        onSave: (cleanedItems, validThreshold) async {
          if (mounted) {
            setState(() {
              _items = cleanedItems;
              _threshold = validThreshold;
            });
          }
          await widget.onSaveTeacherConfig!(cleanedItems, validThreshold);
        },
      ),
    );
  }

  Future<void> _promptTeacherUnlock() async {
    final controller = TextEditingController();
    String? errorMsg;
    final unlocked = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.lock_open_rounded, color: Colors.deepPurple),
              SizedBox(width: 8),
              Expanded(child: Text('Teacher Unlock')),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Enter Teacher Mode password to edit wheel rewards and point threshold:',
                style: TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 12),
              TextField(
                key: const Key('reward_wheel_teacher_pwd_field'),
                controller: controller,
                obscureText: true,
                autofocus: true,
                decoration: InputDecoration(
                  labelText: 'Teacher Password',
                  errorText: errorMsg,
                ),
                onSubmitted: (_) {
                  if (controller.text.trim() == widget.teacherModePassword) {
                    Navigator.pop(ctx, true);
                  } else {
                    setDialogState(() {
                      errorMsg = 'Incorrect teacher password';
                    });
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              key: const Key('reward_wheel_teacher_unlock_confirm_btn'),
              onPressed: () {
                if (controller.text.trim() == widget.teacherModePassword) {
                  Navigator.pop(ctx, true);
                } else {
                  setDialogState(() {
                    errorMsg = 'Incorrect teacher password';
                  });
                }
              },
              child: const Text('Unlock'),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
    if (unlocked == true && mounted) {
      setState(() => _isTeacher = true);
      await _openCustomizeRewardsDialog();
    }
  }

  @override
  Widget build(BuildContext context) {
    final studentKeys = _localPoints.keys.toList()
      ..sort((a, b) => (_localPoints[b] ?? 0).compareTo(_localPoints[a] ?? 0));
    final pointsIntoCurrentCycle = _activePoints % _threshold;
    final progressRatio =
        (pointsIntoCurrentCycle / _threshold).clamp(0.0, 1.0);
    final pointsRemaining =
        _availableSpins > 0 ? 0 : (_threshold - pointsIntoCurrentCycle);
    final history = _localHistory[_activeStudentKey] ?? const [];

    final screenSize = MediaQuery.sizeOf(context);
    final isNarrow = screenSize.width < 400;
    final isShort = screenSize.height < 480;

    return AlertDialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: isNarrow ? 12 : 24,
        vertical: isShort ? 10 : 24,
      ),
      titlePadding: EdgeInsets.fromLTRB(
        isNarrow ? 14 : 20,
        isShort ? 10 : 16,
        isNarrow ? 8 : 12,
        isShort ? 4 : 8,
      ),
      contentPadding: EdgeInsets.fromLTRB(
        isNarrow ? 14 : 24,
        isShort ? 8 : 16,
        isNarrow ? 14 : 24,
        isShort ? 12 : 20,
      ),
      title: Row(
        children: [
          CircleAvatar(
            radius: isNarrow ? 16 : 20,
            backgroundColor: const Color(0xFFFEF3C7),
            child: Icon(
              Icons.casino_rounded,
              color: const Color(0xFFD97706),
              size: isNarrow ? 20 : 24,
            ),
          ),
          SizedBox(width: isNarrow ? 8 : 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Reward Wheel',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: isNarrow ? 16 : 18,
                  ),
                ),
                Text(
                  'Unlock 1 spin every $_threshold points',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          if (widget.onSaveTeacherConfig != null)
            IconButton(
              key: const Key('reward_wheel_title_customize_btn'),
              tooltip: _isTeacher
                  ? 'Customize Wheel Rewards'
                  : 'Teacher: Unlock to Edit Wheel Rewards',
              visualDensity: isNarrow ? VisualDensity.compact : null,
              constraints: isNarrow
                  ? const BoxConstraints(minWidth: 36, minHeight: 36)
                  : null,
              icon: Icon(
                _isTeacher ? Icons.tune_rounded : Icons.lock_outline_rounded,
                color: Colors.deepPurple,
              ),
              onPressed: _isSpinning
                  ? null
                  : (_isTeacher
                      ? _openCustomizeRewardsDialog
                      : _promptTeacherUnlock),
            ),
          IconButton(
            tooltip: 'Close',
            visualDensity: isNarrow ? VisualDensity.compact : null,
            constraints: isNarrow
                ? const BoxConstraints(minWidth: 36, minHeight: 36)
                : null,
            icon: const Icon(Icons.close_rounded),
            onPressed: _isSpinning ? null : () => Navigator.pop(context),
          ),
        ],
      ),
      content: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 520,
          maxHeight: min(620.0, screenSize.height * 0.82),
        ),
        child: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_isTeacher && studentKeys.isNotEmpty) ...[
                  DropdownButtonFormField<String>(
                    initialValue: studentKeys.contains(_activeStudentKey)
                        ? _activeStudentKey
                        : studentKeys.first,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Select Student to Check / Spin',
                      isDense: true,
                      prefixIcon: Icon(Icons.person_rounded),
                    ),
                    items: studentKeys.map((key) {
                      final name =
                          widget.studentDisplayNamesByNormalized[key] ?? key;
                      final pts = _localPoints[key] ?? 0;
                      final ready = _availableSpinsFor(key);
                      return DropdownMenuItem<String>(
                        value: key,
                        child: Text(
                          ready > 0
                              ? '$name ($pts pts — 🎡 $ready spin${ready == 1 ? '' : 's'} ready!)'
                              : '$name ($pts pts)',
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                    }).toList(),
                    onChanged: _isSpinning
                        ? null
                        : (v) {
                            if (v != null) {
                              setState(() {
                                _activeStudentKey = v;
                                _lastWonReward = null;
                              });
                            }
                          },
                  ),
                  const SizedBox(height: 12),
                ],
                // Student Progress Banner
                Container(
                  padding: EdgeInsets.all(isNarrow ? 10 : 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: _availableSpins > 0
                          ? const [Color(0xFFFFFBEB), Color(0xFFFEF3C7)]
                          : const [Color(0xFFF1F5F9), Color(0xFFE2E8F0)],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: _availableSpins > 0
                          ? const Color(0xFFF59E0B)
                          : Colors.blueGrey.shade200,
                      width: _availableSpins > 0 ? 1.5 : 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              '$_activeDisplayName • $_activePoints pts',
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            flex: 0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: _availableSpins > 0
                                    ? const Color(0xFFD97706)
                                    : Colors.blueGrey,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                '$_availableSpins Spin${_availableSpins == 1 ? '' : 's'} Ready',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: _availableSpins > 0 ? 1.0 : progressRatio,
                          minHeight: 10,
                          backgroundColor: Colors.white,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _availableSpins > 0
                                ? const Color(0xFFD97706)
                                : Colors.indigo,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _availableSpins > 0
                            ? 'Unlocked! Tap Spin the Wheel to claim your reward directly!'
                            : '$pointsIntoCurrentCycle / $_threshold pts — $pointsRemaining pts more to unlock your next spin!',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _availableSpins > 0
                              ? const Color(0xFF92400E)
                              : const Color(0xFF475569),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: isShort ? 10 : 16),
                // Wheel + Pointer (responsive to narrow phones & short landscape)
                LayoutBuilder(
                  builder: (context, constraints) {
                    final availableW = constraints.maxWidth.isFinite
                        ? constraints.maxWidth
                        : 280.0;
                    final maxByHeight = isShort
                        ? (screenSize.height * 0.42).clamp(140.0, 268.0)
                        : 268.0;
                    final wheelSize = min(
                      268.0,
                      min(availableW - 12, maxByHeight),
                    ).clamp(130.0, 268.0);
                    final pointerSize = (wheelSize * 46 / 268).clamp(28.0, 46.0);
                    final wheelTop = pointerSize * 0.35;
                    final centerCapSize =
                        (wheelSize * 44 / 268).clamp(28.0, 44.0);
                    final boxWidth = min(availableW, wheelSize + 12);
                    final boxHeight = wheelTop + wheelSize + 12;

                    return Center(
                      child: SizedBox(
                        width: boxWidth,
                        height: boxHeight,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Positioned(
                              top: wheelTop,
                              child: AnimatedBuilder(
                                animation: _spinController,
                                builder: (_, __) {
                                  final angle = _spinController.isAnimating
                                      ? _angleAnimation.value
                                      : _currentAngle;
                                  return Transform.rotate(
                                    angle: angle,
                                    child: CustomPaint(
                                      size: Size(wheelSize, wheelSize),
                                      painter:
                                          _RewardWheelPainter(items: _items),
                                    ),
                                  );
                                },
                              ),
                            ),
                            // Top fixed pointer needle
                            Positioned(
                              top: 0,
                              child: Icon(
                                Icons.arrow_drop_down_rounded,
                                size: pointerSize,
                                color: const Color(0xFF1E293B),
                              ),
                            ),
                            // Center cap
                            Positioned(
                              top: wheelTop +
                                  wheelSize / 2 -
                                  centerCapSize / 2,
                              child: Container(
                                width: centerCapSize,
                                height: centerCapSize,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                  border: Border.all(
                                    color: const Color(0xFF1E293B),
                                    width: wheelSize < 200 ? 3 : 4,
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black26,
                                      blurRadius: 6,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.stars_rounded,
                                  color: const Color(0xFFD97706),
                                  size: centerCapSize * 0.55,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                if (_lastWonReward != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFECFDF5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: const Color(0xFF10B981), width: 1.5),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.celebration_rounded,
                            color: Color(0xFF059669), size: 28),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Reward Won: $_lastWonReward',
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 15,
                              color: Color(0xFF065F46),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                SizedBox(height: isShort ? 10 : 14),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: _availableSpins > 0
                        ? const Color(0xFFD97706)
                        : Colors.indigo,
                    padding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: isShort ? 11 : 14,
                    ),
                  ),
                  icon: const Icon(Icons.casino_rounded),
                  label: Text(
                    _isSpinning
                        ? 'Spinning...'
                        : _availableSpins > 0
                            ? 'SPIN THE WHEEL ($_availableSpins Ready)'
                            : _isTeacher
                                ? 'Teacher Test Spin (Preview)'
                                : 'Reach $_threshold Points to Spin',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                    ),
                  ),
                  onPressed: _isSpinning
                      ? null
                      : _availableSpins > 0
                          ? () => _startSpin(previewMode: false)
                          : _isTeacher
                              ? () => _startSpin(previewMode: true)
                              : null,
                ),
                if (widget.onSaveTeacherConfig != null) ...[
                  const SizedBox(height: 8),
                  if (_isTeacher)
                    OutlinedButton.icon(
                      key: const Key('reward_wheel_teacher_edit_btn'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.deepPurple,
                        side: const BorderSide(color: Colors.deepPurple),
                      ),
                      icon: const Icon(Icons.tune_rounded, size: 18),
                      label: const Text(
                        'Teacher: Edit Wheel Rewards & Points',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      onPressed:
                          _isSpinning ? null : _openCustomizeRewardsDialog,
                    )
                  else
                    TextButton.icon(
                      key: const Key('reward_wheel_teacher_unlock_btn'),
                      icon: const Icon(Icons.lock_outline_rounded, size: 16),
                      label: const Text(
                        'Teacher: Unlock to Edit Wheel Rewards',
                        style: TextStyle(fontSize: 12),
                      ),
                      onPressed: _isSpinning ? null : _promptTeacherUnlock,
                    ),
                ],
                if (history.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(
                    'Won Rewards History (${history.length})',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                      color: Color(0xFF334155),
                    ),
                  ),
                  const SizedBox(height: 6),
                  ...history.take(6).map((item) {
                    final reward = item['reward']?.toString() ?? 'Reward';
                    final rawDate = item['wonAt']?.toString() ?? '';
                    final dt = DateTime.tryParse(rawDate)?.toLocal();
                    final timeLabel = dt == null
                        ? ''
                        : '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')} '
                            '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
                    return Container(
                      margin: const EdgeInsets.only(bottom: 6),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.card_giftcard_rounded,
                              size: 18, color: Color(0xFFD97706)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              reward,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          if (timeLabel.isNotEmpty) ...[
                            const SizedBox(width: 8),
                            Text(
                              timeLabel,
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  }),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RewardWheelPainter extends CustomPainter {
  final List<String> items;

  const _RewardWheelPainter({required this.items});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2 - 4;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final count = items.length;
    if (count == 0) return;

    final sweep = (2 * pi) / count;
    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = Colors.white
      ..strokeWidth = 2.5;

    for (var i = 0; i < count; i++) {
      final startAngle = -pi / 2 + i * sweep;
      final slicePaint = Paint()
        ..style = PaintingStyle.fill
        ..color = _kWheelSliceColors[i % _kWheelSliceColors.length];
      canvas.drawArc(rect, startAngle, sweep, true, slicePaint);
      canvas.drawArc(rect, startAngle, sweep, true, borderPaint);

      // Draw rotated label along the slice mid-angle.
      final midAngle = startAngle + sweep / 2;
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(midAngle);

      final textPainter = TextPainter(
        text: TextSpan(
          text: items[i],
          style: TextStyle(
            color: Colors.white,
            fontSize: (radius / 134 * 10.5).clamp(7.5, 10.5),
            fontWeight: FontWeight.w800,
            shadows: const [Shadow(color: Colors.black45, blurRadius: 2)],
          ),
        ),
        maxLines: 2,
        ellipsis: '...',
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: radius * 0.62);

      textPainter.paint(
        canvas,
        Offset(radius * 0.30, -textPainter.height / 2),
      );
      canvas.restore();
    }

    // Outer dark rim
    final outerRim = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0xFF1E293B)
      ..strokeWidth = 5;
    canvas.drawCircle(center, radius, outerRim);
  }

  @override
  bool shouldRepaint(covariant _RewardWheelPainter oldDelegate) =>
      oldDelegate.items != items;
}

/// Reusable teacher dialog to customize Reward Wheel slices (2–12 rewards)
/// and the points threshold required per spin.
class CustomizeRewardWheelDialog extends StatefulWidget {
  final List<String> currentItems;
  final int currentThreshold;
  final Future<void> Function(List<String> updatedItems, int updatedThreshold)?
      onSave;

  const CustomizeRewardWheelDialog({
    super.key,
    required this.currentItems,
    required this.currentThreshold,
    this.onSave,
  });

  @override
  State<CustomizeRewardWheelDialog> createState() =>
      _CustomizeRewardWheelDialogState();
}

class _CustomizeRewardWheelDialogState
    extends State<CustomizeRewardWheelDialog> {
  static const List<String> _kPointsAndStarsPreset = [
    '🎁 +25 Bonus Points',
    '🎁 +50 Bonus Points',
    '🏅 +100 Bonus Points',
    '🏆 +150 Bonus Points',
    '⭐ +2 Gold Stars',
    '⭐ +5 Gold Stars',
  ];

  static const List<String> _kClassroomPrivilegesPreset = [
    '🍬 Class Candy / Treat',
    '👑 Student of the Day',
    '✏️ Homework Pass',
    '👏 Class Shout-Out',
    '🎟️ Pick Next Class Game',
    '🪑 Choose Your Seat',
  ];

  late List<TextEditingController> _sliceControllers;
  late TextEditingController _thresholdController;
  bool _isSaving = false;
  String? _validationError;

  @override
  void initState() {
    super.initState();
    final initial = widget.currentItems.length >= 2
        ? widget.currentItems
        : kDefaultRewardWheelItems;
    _sliceControllers =
        initial.map((item) => TextEditingController(text: item)).toList();
    _thresholdController = TextEditingController(
      text: (widget.currentThreshold >= 50 ? widget.currentThreshold : 1000)
          .toString(),
    );
  }

  @override
  void dispose() {
    for (final c in _sliceControllers) {
      c.dispose();
    }
    _thresholdController.dispose();
    super.dispose();
  }

  void _applyPreset(List<String> preset) {
    setState(() {
      for (final c in _sliceControllers) {
        c.dispose();
      }
      _sliceControllers =
          preset.map((item) => TextEditingController(text: item)).toList();
      _validationError = null;
    });
  }

  Future<void> _handleSave() async {
    final cleanedItems = _sliceControllers
        .map((c) => c.text.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    if (cleanedItems.length < 2) {
      setState(() {
        _validationError = 'Please enter at least 2 non-empty reward slices.';
      });
      return;
    }
    final parsedThreshold = int.tryParse(_thresholdController.text.trim());
    if (parsedThreshold == null || parsedThreshold < 50) {
      setState(() {
        _validationError = 'Points per spin must be at least 50.';
      });
      return;
    }
    setState(() {
      _isSaving = true;
      _validationError = null;
    });
    try {
      if (widget.onSave != null) {
        await widget.onSave!(cleanedItems, parsedThreshold);
      }
      if (mounted) {
        Navigator.pop(context, true);
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final isNarrow = screenSize.width < 400;
    final isShort = screenSize.height < 480;
    return AlertDialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: isNarrow ? 12 : 24,
        vertical: isShort ? 10 : 24,
      ),
      title: const Row(
        children: [
          Icon(Icons.tune_rounded, color: Colors.deepPurple),
          SizedBox(width: 8),
          Expanded(child: Text('Customize Reward Wheel')),
        ],
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  key: const Key('customize_wheel_threshold_field'),
                  controller: _thresholdController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: 'Points Required Per Spin',
                    hintText: '1000',
                    helperText:
                        'Tip: Labels with "+50 pts" or "+3 stars" award bonuses automatically.',
                    helperMaxLines: 2,
                    prefixIcon: Icon(Icons.stars_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    ActionChip(
                      label: const Text('Default Mix', style: TextStyle(fontSize: 12)),
                      onPressed: _isSaving
                          ? null
                          : () => _applyPreset(kDefaultRewardWheelItems),
                    ),
                    ActionChip(
                      label: const Text('Points & Stars', style: TextStyle(fontSize: 12)),
                      onPressed: _isSaving
                          ? null
                          : () => _applyPreset(_kPointsAndStarsPreset),
                    ),
                    ActionChip(
                      label: const Text('Class Privileges', style: TextStyle(fontSize: 12)),
                      onPressed: _isSaving
                          ? null
                          : () => _applyPreset(_kClassroomPrivilegesPreset),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Wheel Slices (${_sliceControllers.length} of 12, min 2):',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                ..._sliceControllers.asMap().entries.map((entry) {
                  final idx = entry.key;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 12,
                          backgroundColor: _kWheelSliceColors[
                              idx % _kWheelSliceColors.length],
                          child: Text(
                            '${idx + 1}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            key: Key('customize_wheel_slice_$idx'),
                            controller: entry.value,
                            decoration: const InputDecoration(
                              isDense: true,
                            ),
                          ),
                        ),
                        if (_sliceControllers.length > 2)
                          IconButton(
                            key: Key('customize_wheel_delete_$idx'),
                            tooltip: 'Remove slice',
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                              size: 20,
                            ),
                            onPressed: _isSaving
                                ? null
                                : () {
                                    setState(() {
                                      final c = _sliceControllers.removeAt(idx);
                                      c.dispose();
                                    });
                                  },
                          ),
                      ],
                    ),
                  );
                }),
                if (_sliceControllers.length < 12)
                  OutlinedButton.icon(
                    key: const Key('customize_wheel_add_slice_btn'),
                    icon: const Icon(Icons.add),
                    label: const Text('Add Reward Slice'),
                    onPressed: _isSaving
                        ? null
                        : () {
                            setState(() {
                              _sliceControllers.add(
                                TextEditingController(
                                  text: '🎁 Surprise Reward',
                                ),
                              );
                            });
                          },
                  ),
                if (_validationError != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _validationError!,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton.icon(
          key: const Key('customize_wheel_save_btn'),
          icon: _isSaving
              ? const SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Icon(Icons.save_rounded),
          label: const Text('Save & Sync'),
          onPressed: _isSaving ? null : _handleSave,
        ),
      ],
    );
  }
}
