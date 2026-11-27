import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/vocab_khmer_glossary.dart';
import '../models/vocab_models.dart';

class _SkyWordTarget {
  final String word;
  final String khmer;
  final String definition;

  const _SkyWordTarget({
    required this.word,
    required this.khmer,
    required this.definition,
  });
}

class _FallingWordOrb {
  final int id;
  final String word;
  final bool isCorrect;
  double xFraction; // 0.12 .. 0.88 of playfield width
  double yFraction; // -0.08 .. 1.05 of playfield height
  double speedPerSec;
  final Color color;

  _FallingWordOrb({
    required this.id,
    required this.word,
    required this.isCorrect,
    required this.xFraction,
    required this.yFraction,
    required this.speedPerSec,
    required this.color,
  });
}

class _CatchParticle {
  double x;
  double y;
  double vx;
  double vy;
  double life; // 1.0 -> 0.0
  final Color color;

  _CatchParticle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.color,
    this.life = 1.0,
  });
}

const List<_SkyWordTarget> _kFallbackSkyWords = [
  _SkyWordTarget(
    word: 'Environment',
    khmer: 'បរិស្ថាន',
    definition: 'The natural world around us',
  ),
  _SkyWordTarget(
    word: 'Uniform',
    khmer: 'ឯកសណ្ឋាន',
    definition: 'Special clothes worn at school',
  ),
  _SkyWordTarget(
    word: 'Library',
    khmer: 'បណ្ណាល័យ',
    definition: 'A quiet room full of books',
  ),
  _SkyWordTarget(
    word: 'Homework',
    khmer: 'កិច្ចការផ្ទះ',
    definition: 'School work done at home',
  ),
  _SkyWordTarget(
    word: 'Schedule',
    khmer: 'កាលវិភាគ',
    definition: 'A plan of classes and times',
  ),
  _SkyWordTarget(
    word: 'Friend',
    khmer: 'មិត្តភក្តិ',
    definition: 'Someone you like and trust',
  ),
  _SkyWordTarget(
    word: 'Practice',
    khmer: 'អនុវត្ត',
    definition: 'To do something repeatedly to improve',
  ),
  _SkyWordTarget(
    word: 'Courage',
    khmer: 'ភាពក្លាហាន',
    definition: 'Being brave when facing difficulty',
  ),
  _SkyWordTarget(
    word: 'Holiday',
    khmer: 'ថ្ងៃឈប់សម្រាក',
    definition: 'A day of rest from school or work',
  ),
  _SkyWordTarget(
    word: 'Village',
    khmer: 'ភូមិ',
    definition: 'A small community in the countryside',
  ),
  _SkyWordTarget(
    word: 'Journey',
    khmer: 'ការធ្វើដំណើរ',
    definition: 'Traveling from one place to another',
  ),
  _SkyWordTarget(
    word: 'Achievement',
    khmer: 'សមិទ្ធផល',
    definition: 'Something completed with hard effort',
  ),
];

/// Lightweight 60fps 2D Arcade Game: Vocab Sky Catcher.
/// English words fall from the starry sky; slide the catcher basket left/right
/// to catch the word matching the Khmer meaning / English clue!
class VocabSkyCatcherScreen extends StatefulWidget {
  final String studentName;
  final List<VocabCategory> categories;
  final void Function(String text)? onSpeakText;
  final void Function(String effect)? onPlaySfx;
  final void Function(int pointsEarned, int starsEarned, String summary)?
      onGameFinished;

  const VocabSkyCatcherScreen({
    super.key,
    required this.studentName,
    this.categories = const [],
    this.onSpeakText,
    this.onPlaySfx,
    this.onGameFinished,
  });

  @override
  State<VocabSkyCatcherScreen> createState() => _VocabSkyCatcherScreenState();
}

class _VocabSkyCatcherScreenState extends State<VocabSkyCatcherScreen>
    with SingleTickerProviderStateMixin {
  static const int _kRoundSeconds = 60;
  static const int _kMaxLives = 3;

  final Random _rng = Random();
  late final AnimationController _ticker;
  DateTime _lastFrameTime = DateTime.now();

  late List<_SkyWordTarget> _wordPool;
  late _SkyWordTarget _currentTarget;
  final List<_FallingWordOrb> _orbs = [];
  final List<_CatchParticle> _particles = [];
  int _nextOrbId = 1;

  // Player basket horizontal position (0.12 .. 0.88)
  double _basketX = 0.50;
  double _spawnCooldown = 0.0;

  // Game state
  bool _started = false;
  bool _gameOver = false;
  bool _rewardClaimed = false;
  int _score = 0;
  int _combo = 0;
  int _bestCombo = 0;
  int _wordsCaught = 0;
  int _lives = _kMaxLives;
  double _remainingSeconds = _kRoundSeconds.toDouble();
  String _feedbackBanner = '';
  Color _feedbackColor = const Color(0xFF4ADE80);
  double _feedbackTimer = 0.0;

  // Starfield background dots (deterministic)
  late final List<({double x, double y, double size, double alpha})> _stars;

  @override
  void initState() {
    super.initState();
    _stars = List.generate(36, (i) {
      final r = Random(i * 37 + 11);
      return (
        x: r.nextDouble(),
        y: r.nextDouble(),
        size: 1.4 + r.nextDouble() * 2.2,
        alpha: 0.25 + r.nextDouble() * 0.65,
      );
    });

    _wordPool = _buildCurriculumWordPool();
    _currentTarget = _wordPool[_rng.nextInt(_wordPool.length)];

    _ticker = AnimationController(
      vsync: this,
      duration: const Duration(hours: 1),
    )..addListener(_onFrameTick);
  }

  List<_SkyWordTarget> _buildCurriculumWordPool() {
    final seen = <String>{};
    final result = <_SkyWordTarget>[];
    for (final cat in widget.categories) {
      for (final w in cat.words) {
        final clean = w.word.trim();
        if (clean.isEmpty || clean.length > 18 || clean.contains(' ')) {
          continue;
        }
        final key = clean.toLowerCase();
        if (seen.contains(key)) continue;
        final entry = kAllVocabFlashcardGlossary[key];
        final khmer = entry?.khmer.trim() ?? '';
        final def = entry?.definition.trim() ?? w.phoneticHint.trim();
        if (khmer.isNotEmpty || def.isNotEmpty) {
          seen.add(key);
          result.add(
            _SkyWordTarget(
              word: clean,
              khmer: khmer,
              definition: def,
            ),
          );
        }
      }
    }
    if (result.length < 8) {
      for (final fb in _kFallbackSkyWords) {
        if (seen.add(fb.word.toLowerCase())) {
          result.add(fb);
        }
      }
    }
    result.shuffle(_rng);
    return result;
  }

  void _startNewRound() {
    HapticFeedback.mediumImpact();
    setState(() {
      _started = true;
      _gameOver = false;
      _rewardClaimed = false;
      _score = 0;
      _combo = 0;
      _bestCombo = 0;
      _wordsCaught = 0;
      _lives = _kMaxLives;
      _remainingSeconds = _kRoundSeconds.toDouble();
      _basketX = 0.50;
      _orbs.clear();
      _particles.clear();
      _spawnCooldown = 0.15;
      _feedbackBanner = '';
      _feedbackTimer = 0.0;
      _currentTarget = _wordPool[_rng.nextInt(_wordPool.length)];
    });
    _lastFrameTime = DateTime.now();
    _ticker.repeat();
  }

  void _finishRound() {
    if (_gameOver) return;
    _ticker.stop();
    setState(() {
      _gameOver = true;
    });
    if (!_rewardClaimed && _score > 0) {
      _rewardClaimed = true;
      final earnedPts = min(30, max(2, (_score / 10).round()));
      final earnedStars = _wordsCaught >= 10
          ? 3
          : (_wordsCaught >= 5 ? 2 : (_wordsCaught >= 2 ? 1 : 0));
      widget.onGameFinished?.call(
        earnedPts,
        earnedStars,
        'Vocab Sky Catcher ($_wordsCaught caught, x$_bestCombo combo)',
      );
    }
  }

  void _pickNextTarget() {
    if (_wordPool.length <= 1) return;
    _SkyWordTarget next = _currentTarget;
    for (int tries = 0; tries < 8; tries++) {
      final candidate = _wordPool[_rng.nextInt(_wordPool.length)];
      if (candidate.word.toLowerCase() != _currentTarget.word.toLowerCase()) {
        next = candidate;
        break;
      }
    }
    _currentTarget = next;
    // Update existing orbs' correctness flag if any match the new target
    for (int i = 0; i < _orbs.length; i++) {
      final o = _orbs[i];
      final match = o.word.toLowerCase() == _currentTarget.word.toLowerCase();
      if (o.isCorrect != match) {
        _orbs[i] = _FallingWordOrb(
          id: o.id,
          word: o.word,
          isCorrect: match,
          xFraction: o.xFraction,
          yFraction: o.yFraction,
          speedPerSec: o.speedPerSec,
          color: match ? const Color(0xFF38BDF8) : o.color,
        );
      }
    }
  }

  void _spawnOrbWave() {
    final hasTargetOnScreen = _orbs.any((o) => o.isCorrect);
    final spawnTarget = !hasTargetOnScreen || _rng.nextDouble() < 0.42;

    String word;
    bool isCorrect;
    if (spawnTarget) {
      word = _currentTarget.word;
      isCorrect = true;
    } else {
      final distractors = _wordPool
          .where(
              (w) => w.word.toLowerCase() != _currentTarget.word.toLowerCase())
          .toList();
      final pick = distractors[_rng.nextInt(distractors.length)];
      word = pick.word;
      isCorrect = false;
    }

    // Pick a horizontal lane that avoids overlapping recently spawned orbs at top
    double x = 0.16 + _rng.nextDouble() * 0.68;
    for (int tries = 0; tries < 6; tries++) {
      final cand = 0.16 + _rng.nextDouble() * 0.68;
      final tooClose = _orbs.any(
        (o) => o.yFraction < 0.25 && (o.xFraction - cand).abs() < 0.22,
      );
      if (!tooClose) {
        x = cand;
        break;
      }
    }

    final palette = const [
      Color(0xFF38BDF8),
      Color(0xFF818CF8),
      Color(0xFF34D399),
      Color(0xFFF472B6),
      Color(0xFFFBBF24),
    ];

    final speedRamp = 1.0 + min(0.55, _wordsCaught * 0.035);
    _orbs.add(
      _FallingWordOrb(
        id: _nextOrbId++,
        word: word,
        isCorrect: isCorrect,
        xFraction: x,
        yFraction: -0.06,
        speedPerSec: (0.19 + _rng.nextDouble() * 0.06) * speedRamp,
        color: palette[_rng.nextInt(palette.length)],
      ),
    );
  }

  void _spawnBurst(double xFrac, double yFrac, Color color) {
    for (int i = 0; i < 12; i++) {
      final angle = (_rng.nextDouble() * pi * 2);
      final spd = 0.18 + _rng.nextDouble() * 0.35;
      _particles.add(
        _CatchParticle(
          x: xFrac,
          y: yFrac,
          vx: cos(angle) * spd,
          vy: sin(angle) * spd - 0.12,
          color: color,
        ),
      );
    }
  }

  void _onFrameTick() {
    if (!mounted || !_started || _gameOver) return;
    final now = DateTime.now();
    final dt =
        (now.difference(_lastFrameTime).inMicroseconds / 1e6).clamp(0.0, 0.05);
    _lastFrameTime = now;

    _remainingSeconds -= dt;
    if (_remainingSeconds <= 0) {
      _remainingSeconds = 0;
      _finishRound();
      return;
    }

    if (_feedbackTimer > 0) {
      _feedbackTimer = max(0.0, _feedbackTimer - dt);
    }

    // Spawn falling words smoothly
    _spawnCooldown -= dt;
    if (_spawnCooldown <= 0 && _orbs.length < 5) {
      _spawnOrbWave();
      final interval = max(0.75, 1.35 - (_wordsCaught * 0.03));
      _spawnCooldown = interval;
    }

    // Advance orbs & check basket collisions
    const basketYMin = 0.80;
    const basketYMax = 0.93;
    const basketHalfWidth = 0.145;

    final toRemove = <_FallingWordOrb>[];
    for (final orb in _orbs) {
      orb.yFraction += orb.speedPerSec * dt;

      // Caught by basket?
      if (orb.yFraction >= basketYMin &&
          orb.yFraction <= basketYMax &&
          (orb.xFraction - _basketX).abs() <= basketHalfWidth) {
        toRemove.add(orb);
        if (orb.isCorrect) {
          _combo++;
          if (_combo > _bestCombo) _bestCombo = _combo;
          _wordsCaught++;
          final mult = min(4, 1 + (_combo ~/ 3));
          final gained = 10 * mult;
          _score += gained;
          _feedbackBanner =
              _combo >= 3 ? '🔥 +$gained pts • x$_combo COMBO!' : '✓ +$gained pts!';
          _feedbackColor = const Color(0xFF4ADE80);
          _feedbackTimer = 1.1;
          _spawnBurst(orb.xFraction, 0.84, const Color(0xFF4ADE80));
          HapticFeedback.lightImpact();
          widget.onPlaySfx?.call('correct_game');
          _pickNextTarget();
        } else {
          _combo = 0;
          _lives--;
          _feedbackBanner = '✗ Oops! "${orb.word}" was wrong';
          _feedbackColor = const Color(0xFFF87171);
          _feedbackTimer = 1.2;
          _spawnBurst(orb.xFraction, 0.84, const Color(0xFFF87171));
          HapticFeedback.heavyImpact();
          widget.onPlaySfx?.call('wrong');
          if (_lives <= 0) {
            _orbs.removeWhere(toRemove.contains);
            _finishRound();
            return;
          }
        }
      } else if (orb.yFraction > 1.04) {
        toRemove.add(orb);
        if (orb.isCorrect) {
          _combo = 0;
          _feedbackBanner = 'Missed "${orb.word}" — keep catching!';
          _feedbackColor = const Color(0xFFFBBF24);
          _feedbackTimer = 1.0;
        }
      }
    }
    _orbs.removeWhere(toRemove.contains);

    // Advance particles
    for (final p in _particles) {
      p.x += p.vx * dt;
      p.y += p.vy * dt;
      p.vy += 0.65 * dt;
      p.life -= dt * 1.9;
    }
    _particles.removeWhere((p) => p.life <= 0);

    setState(() {});
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final earnedPtsPreview = min(30, max(2, (_score / 10).round()));
    final earnedStarsPreview = _wordsCaught >= 10
        ? 3
        : (_wordsCaught >= 5 ? 2 : (_wordsCaught >= 2 ? 1 : 0));

    return KeyboardListener(
      focusNode: FocusNode()..requestFocus(),
      onKeyEvent: (event) {
        if (!_started || _gameOver) return;
        if (event is KeyDownEvent || event is KeyRepeatEvent) {
          if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
            setState(() => _basketX = (_basketX - 0.08).clamp(0.12, 0.88));
          } else if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
            setState(() => _basketX = (_basketX + 0.08).clamp(0.12, 0.88));
          }
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0B1120),
        appBar: AppBar(
          backgroundColor: const Color(0xFF0F172A),
          foregroundColor: Colors.white,
          title: const Text(
            'Vocab Sky Catcher',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17.5),
          ),
          actions: [
            if (_started && !_gameOver)
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E3A8A),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '⏱️ ${_remainingSeconds.ceil()}s',
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 12.5,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '❤️' * _lives + '🖤' * (_kMaxLives - _lives),
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              // Top HUD: Target Clue + Score
              if (_started && !_gameOver)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(12, 10, 12, 6),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1E3A8A), Color(0xFF4F46E5)],
                    ),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF4F46E5).withValues(alpha: 0.35),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'CATCH THE ENGLISH WORD FOR:',
                              style: TextStyle(
                                color: Color(0xFFBAE6FD),
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.8,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _currentTarget.khmer.isNotEmpty
                                  ? _currentTarget.khmer
                                  : _currentTarget.definition,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 18,
                              ),
                            ),
                            if (_currentTarget.khmer.isNotEmpty &&
                                _currentTarget.definition.isNotEmpty)
                              Text(
                                _currentTarget.definition,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Color(0xFFE0E7FF),
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (widget.onSpeakText != null)
                        IconButton(
                          tooltip: 'Hear Word Hint',
                          onPressed: () =>
                              widget.onSpeakText!(_currentTarget.word),
                          icon: const Icon(
                            Icons.volume_up_rounded,
                            color: Colors.white,
                          ),
                        ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Text(
                              '$_score',
                              style: const TextStyle(
                                color: Color(0xFFFDE047),
                                fontWeight: FontWeight.w900,
                                fontSize: 16,
                              ),
                            ),
                            const Text(
                              'SCORE',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

              // Main Sky Playfield
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final w = constraints.maxWidth;
                    final h = constraints.maxHeight;
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onHorizontalDragUpdate: (details) {
                        if (!_started || _gameOver) return;
                        setState(() {
                          _basketX =
                              (_basketX + details.delta.dx / w).clamp(0.12, 0.88);
                        });
                      },
                      onTapDown: (details) {
                        if (!_started || _gameOver) return;
                        setState(() {
                          _basketX = (details.localPosition.dx / w)
                              .clamp(0.12, 0.88);
                        });
                      },
                      child: Stack(
                        clipBehavior: Clip.hardEdge,
                        children: [
                          // Starry gradient sky background
                          Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color(0xFF0B1120),
                                  Color(0xFF131C3A),
                                  Color(0xFF1E293B),
                                ],
                              ),
                            ),
                          ),
                          // Twinkling background stars
                          ..._stars.map(
                            (s) => Positioned(
                              left: s.x * w,
                              top: s.y * h,
                              child: Container(
                                width: s.size,
                                height: s.size,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: s.alpha),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),

                          // Falling Word Orbs
                          if (_started && !_gameOver)
                            ..._orbs.map((orb) {
                              return Positioned(
                                left: (orb.xFraction * w - 66)
                                    .clamp(6.0, max(6.0, w - 138.0)),
                                top: orb.yFraction * h,
                                child: Container(
                                  constraints: const BoxConstraints(
                                    minWidth: 108,
                                    maxWidth: 146,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 13,
                                    vertical: 9,
                                  ),
                                  decoration: BoxDecoration(
                                    color: orb.color.withValues(alpha: 0.20),
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: orb.color.withValues(alpha: 0.85),
                                      width: 1.8,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color:
                                            orb.color.withValues(alpha: 0.35),
                                        blurRadius: 12,
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    orb.word,
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 13.5,
                                    ),
                                  ),
                                ),
                              );
                            }),

                          // Catch Sparkle Particles
                          ..._particles.map(
                            (p) => Positioned(
                              left: (p.x * w).clamp(0.0, w),
                              top: (p.y * h).clamp(0.0, h),
                              child: Opacity(
                                opacity: p.life.clamp(0.0, 1.0),
                                child: Container(
                                  width: 7,
                                  height: 7,
                                  decoration: BoxDecoration(
                                    color: p.color,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // Floating Feedback Banner
                          if (_feedbackTimer > 0 && _feedbackBanner.isNotEmpty)
                            Positioned(
                              top: 12,
                              left: 16,
                              right: 16,
                              child: Center(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color:
                                        Colors.black.withValues(alpha: 0.65),
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(color: _feedbackColor),
                                  ),
                                  child: Text(
                                    _feedbackBanner,
                                    style: TextStyle(
                                      color: _feedbackColor,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                          // Player Catcher Basket
                          if (_started && !_gameOver)
                            Positioned(
                              left: (_basketX * w - 58)
                                  .clamp(8.0, max(8.0, w - 124.0)),
                              bottom: max(18.0, h * 0.06),
                              child: Container(
                                width: 116,
                                height: 42,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF0EA5E9),
                                      Color(0xFF6366F1),
                                    ],
                                  ),
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(10),
                                    bottom: Radius.circular(22),
                                  ),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.85),
                                    width: 2,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF38BDF8)
                                          .withValues(alpha: 0.50),
                                      blurRadius: 18,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Center(
                                  child: Text(
                                    '🧺 CATCH',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 12.5,
                                      letterSpacing: 0.8,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                          // Start Overlay
                          if (!_started)
                            Center(
                              child: Container(
                                margin: const EdgeInsets.all(24),
                                padding: const EdgeInsets.all(24),
                                constraints:
                                    const BoxConstraints(maxWidth: 380),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E293B)
                                      .withValues(alpha: 0.94),
                                  borderRadius: BorderRadius.circular(26),
                                  border: Border.all(
                                    color: const Color(0xFF38BDF8)
                                        .withValues(alpha: 0.45),
                                  ),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Text(
                                      '🌠',
                                      style: TextStyle(fontSize: 48),
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      'Vocab Sky Catcher',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 22,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      'Slide left & right to catch the falling English word that matches the Khmer clue! Build combos for bonus Stars & Leaderboard XP.',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Color(0xFFCBD5E1),
                                        fontSize: 13,
                                        height: 1.4,
                                      ),
                                    ),
                                    const SizedBox(height: 18),
                                    SizedBox(
                                      width: double.infinity,
                                      child: FilledButton.icon(
                                        style: FilledButton.styleFrom(
                                          backgroundColor:
                                              const Color(0xFF0EA5E9),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 14,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                          ),
                                        ),
                                        onPressed: _startNewRound,
                                        icon: const Icon(
                                          Icons.play_arrow_rounded,
                                        ),
                                        label: const Text(
                                          'Start 60-Second Game',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w900,
                                            fontSize: 15,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                          // Game Over / Results Overlay
                          if (_gameOver)
                            Center(
                              child: Container(
                                margin: const EdgeInsets.all(24),
                                padding: const EdgeInsets.all(24),
                                constraints:
                                    const BoxConstraints(maxWidth: 380),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E293B)
                                      .withValues(alpha: 0.96),
                                  borderRadius: BorderRadius.circular(26),
                                  border: Border.all(
                                    color: const Color(0xFFFDE047)
                                        .withValues(alpha: 0.55),
                                  ),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      _wordsCaught >= 5 ? '🏆' : '⭐',
                                      style: const TextStyle(fontSize: 48),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      _lives <= 0
                                          ? 'Out of Hearts!'
                                          : 'Time\'s Up — Great Job!',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 21,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 8,
                                      alignment: WrapAlignment.center,
                                      children: [
                                        _resultPill('🎯 Score: $_score',
                                            const Color(0xFF38BDF8)),
                                        _resultPill('✓ Caught: $_wordsCaught',
                                            const Color(0xFF4ADE80)),
                                        _resultPill('🔥 Best: x$_bestCombo',
                                            const Color(0xFFF59E0B)),
                                      ],
                                    ),
                                    if (_score > 0) ...[
                                      const SizedBox(height: 12),
                                      Text(
                                        'Synced to Leaderboard: +$earnedPtsPreview pts${earnedStarsPreview > 0 ? ' • +$earnedStarsPreview ⭐' : ''}',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Color(0xFFFDE047),
                                          fontWeight: FontWeight.w800,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                    const SizedBox(height: 18),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: OutlinedButton(
                                            style: OutlinedButton.styleFrom(
                                              foregroundColor: Colors.white,
                                              side: const BorderSide(
                                                color: Colors.white38,
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                vertical: 12,
                                              ),
                                            ),
                                            onPressed: () =>
                                                Navigator.of(context).pop(),
                                            child: const Text(
                                              'Done',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          flex: 2,
                                          child: FilledButton.icon(
                                            style: FilledButton.styleFrom(
                                              backgroundColor:
                                                  const Color(0xFF4F46E5),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                vertical: 12,
                                              ),
                                            ),
                                            onPressed: _startNewRound,
                                            icon: const Icon(
                                              Icons.replay_rounded,
                                            ),
                                            label: const Text(
                                              'Play Again',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w900,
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
                        ],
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

  Widget _resultPill(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.20),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.65)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: 12,
        ),
      ),
    );
  }
}
