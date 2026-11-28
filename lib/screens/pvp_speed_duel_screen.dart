import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import '../data/vocab_khmer_glossary.dart';
import '../main.dart' show playAppSoundEffect;
import '../models/vocab_models.dart';
import 'engagement_features_screen.dart';
import 'student_profile_screen.dart';

const String _kPvpNtfyUrl = 'https://ntfy.sh/unit1_book_pvp_palsophakdiy_v1';
const int _kTotalDuelRounds = 10;
const int _kRoundTimeoutMs = 10000;

enum _PvpDuelPhase {
  matchmaking,
  introAvatarVs,
  introBadgesCountdown,
  battle,
  podium,
}

class _BadgeSlotData {
  final MilestoneBadgeDefinition badge;
  final bool unlocked;

  const _BadgeSlotData({
    required this.badge,
    required this.unlocked,
  });
}

class _PvpOpponentProfile {
  final String name;
  final String studentClass;
  final String rankLabel;
  final int points;
  final String gender;
  final StudentAvatarSkin skin;
  final List<_BadgeSlotData> badges;
  final bool isLivePlayer;
  final String liveSessionId;
  final double skillFactor; // 0.0 (rookie) to 1.0 (sharp)

  const _PvpOpponentProfile({
    required this.name,
    required this.studentClass,
    required this.rankLabel,
    required this.points,
    required this.gender,
    required this.skin,
    required this.badges,
    required this.isLivePlayer,
    this.liveSessionId = '',
    this.skillFactor = 0.5,
  });
}

class _PvpVocabQuestion {
  final String prompt;
  final String directionLabel;
  final String englishWord;
  final String khmerMeaning;
  final List<String> options;
  final int correctIndex;

  const _PvpVocabQuestion({
    required this.prompt,
    required this.directionLabel,
    required this.englishWord,
    required this.khmerMeaning,
    required this.options,
    required this.correctIndex,
  });
}

class _LiveRoundResult {
  final bool correct;
  final int elapsedMs;

  const _LiveRoundResult({
    required this.correct,
    required this.elapsedMs,
  });
}

/// Full-featured 1v1 Speed PvP Duel screen for English Grade 11 students.
/// Flow:
/// 1. Smooth Matchmaking (max ~3.5s, live ntfy.sh matchmaking + real classmate fallback)
/// 2. Intro Screen 1 (~2.5s): Full-bleed split-screen AVATAR VS AVATAR lightning clash
/// 3. Intro Screen 2 (~2.6s): AVATAR + 3 Animated Badges showdown + 3..2..1..FIGHT!
/// 4. 10-Round Live Speed-Tap Vocabulary Battle with exact millisecond reaction tracking
/// 5. Victory / Results Podium with winner's full-body avatar, badges, stats & reward callback
class PvpSpeedDuelScreen extends StatefulWidget {
  final String playerName;
  final String playerClass;
  final String playerRankLabel;
  final int playerPoints;
  final String playerAvatarSkinId;
  final String playerGender;
  final List<String> playerEquippedBadgeIds;
  final List<LeaderboardEntry> leaderboard;
  final Future<void> Function({
    required int pointsEarned,
    required int starsEarned,
    required bool isWin,
    required String opponentName,
  }) onMatchComplete;
  final Color backgroundColor;

  const PvpSpeedDuelScreen({
    super.key,
    required this.playerName,
    required this.playerClass,
    required this.playerRankLabel,
    required this.playerPoints,
    required this.playerAvatarSkinId,
    required this.playerGender,
    required this.playerEquippedBadgeIds,
    required this.leaderboard,
    required this.onMatchComplete,
    this.backgroundColor = const Color(0xFF0A0E17),
  });

  @override
  State<PvpSpeedDuelScreen> createState() => _PvpSpeedDuelScreenState();
}

class _PvpSpeedDuelScreenState extends State<PvpSpeedDuelScreen>
    with TickerProviderStateMixin {
  final math.Random _rng = math.Random();
  final Stopwatch _roundStopwatch = Stopwatch();

  late final AnimationController _ambientCtrl;
  late final AnimationController _clashCtrl;
  late final AnimationController _countdownPopCtrl;

  late StudentAvatarSkin _playerSkin;
  late List<_BadgeSlotData> _playerBadges;
  late String _sessionId;

  _PvpDuelPhase _phase = _PvpDuelPhase.matchmaking;
  String _matchmakingStatus = 'Connecting to Grade 11 Live Arena...';
  bool _opponentLockedInMatchmaking = false;
  _PvpOpponentProfile? _rival;
  String _matchId = '';

  // Intro 2 countdown state: 0='3', 1='2', 2='1', 3='FIGHT!'
  int _countdownStep = 0;

  // Battle state
  List<_PvpVocabQuestion> _questions = const [];
  int _currentRound = 0;
  int _playerScore = 0;
  int _rivalScore = 0;
  int _playerCorrectCount = 0;
  final List<int> _playerResponseTimesMs = [];
  final List<int> _rivalResponseTimesMs = [];

  int _liveElapsedMs = 0;
  int? _selectedOptionIndex;
  bool _roundResolved = false;
  bool _rivalAlreadyAnswered = false;
  int _plannedRivalMs = 2600;
  bool _plannedRivalCorrect = true;
  int? _lastPlayerMs;
  int? _lastRivalMs;
  bool? _lastPlayerWonRound;
  bool _lastRoundWasDraw = false;
  String _roundFeedbackHeadline = '';
  String _roundFeedbackDetail = '';

  // Live ntfy round result cache (keyed by round index)
  final Map<int, _LiveRoundResult> _liveRivalRoundResults = {};
  bool _isPollingLiveRound = false;

  // Completion guard (ensures onMatchComplete fires once cleanly per match)
  bool _matchCompletionDispatched = false;
  bool _playerWonMatch = false;
  bool _decidedBySpeedTiebreaker = false;
  int _earnedPoints = 0;
  int _earnedStars = 0;

  // Active timers (all cancelled cleanly on dispose / reset)
  Timer? _phaseTimer;
  Timer? _countdownTimer;
  Timer? _roundTickTimer;
  Timer? _rivalAnswerTimer;
  Timer? _roundAdvanceTimer;
  Timer? _livePollTimer;

  String get _cleanPlayerName {
    final trimmed = widget.playerName.trim();
    return trimmed.isNotEmpty ? trimmed : 'Grade 11 Challenger';
  }

  String get _cleanPlayerClass {
    final trimmed = widget.playerClass.trim();
    return trimmed.isNotEmpty ? trimmed : 'Grade 11';
  }

  String get _cleanPlayerRank {
    final trimmed = widget.playerRankLabel.trim();
    return trimmed.isNotEmpty
        ? trimmed
        : _rankLabelForPoints(widget.playerPoints);
  }

  @override
  void initState() {
    super.initState();
    _ambientCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();
    _clashCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _countdownPopCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    );

    _playerSkin = _resolveSkin(
      skinId: widget.playerAvatarSkinId,
      gender: widget.playerGender,
    );
    _playerBadges = _resolveBadgeSlots(
      preferredIds: widget.playerEquippedBadgeIds,
      points: widget.playerPoints,
      streakDays: 0,
    );

    _startNewDuelFlow();
  }

  @override
  void dispose() {
    _cancelAllTimers();
    _roundStopwatch.stop();
    _ambientCtrl.dispose();
    _clashCtrl.dispose();
    _countdownPopCtrl.dispose();
    super.dispose();
  }

  void _cancelAllTimers() {
    _phaseTimer?.cancel();
    _phaseTimer = null;
    _countdownTimer?.cancel();
    _countdownTimer = null;
    _roundTickTimer?.cancel();
    _roundTickTimer = null;
    _rivalAnswerTimer?.cancel();
    _rivalAnswerTimer = null;
    _roundAdvanceTimer?.cancel();
    _roundAdvanceTimer = null;
    _livePollTimer?.cancel();
    _livePollTimer = null;
  }

  static bool _isFemaleGender(String gender) {
    final g = gender.trim().toLowerCase();
    return g == 'female' || g == 'f' || g == 'girl' || g == 'ស្រី';
  }

  static String _rankLabelForPoints(int pts) {
    if (pts >= 2000) return 'MASTER';
    if (pts >= 1200) return 'DIAMOND';
    if (pts >= 700) return 'PLATINUM';
    if (pts >= 350) return 'GOLD';
    if (pts >= 150) return 'SILVER';
    if (pts >= 50) return 'BRONZE';
    return 'ROOKIE';
  }

  static StudentAvatarSkin _resolveSkin({
    required String skinId,
    required String gender,
  }) {
    final normalized = skinId.trim();
    if (normalized.isNotEmpty) {
      for (final skin in kStudentAvatarSkins) {
        if (skin.id == normalized) return skin;
      }
    }
    final defaultId = _isFemaleGender(gender) ? 'uniform_girl' : 'uniform_boy';
    return kStudentAvatarSkins.firstWhere(
      (s) => s.id == defaultId,
      orElse: () => kStudentAvatarSkins.first,
    );
  }

  StudentAvatarSkin _pickClassmateSkin({
    required String gender,
    required int points,
    required bool isPro,
    required String avoidSkinId,
  }) {
    final isFemale = _isFemaleGender(gender);
    final level = (points ~/ 100) + 1;

    final preferredOrder = isFemale
        ? <String>[
            if (isPro) 'pro_cambodian_queen',
            if (isPro) 'pro_web_hero',
            if (level >= 10) 'gold_champion',
            if (level >= 5) 'honor_girl',
            'rookie_girl',
            'uniform_girl',
          ]
        : <String>[
            if (isPro) 'pro_cambodian_king',
            if (isPro) 'pro_web_hero',
            if (level >= 10) 'gold_champion',
            if (level >= 3) 'varsity_boy',
            'rookie_boy',
            'uniform_boy',
          ];

    final unlockedCandidates = <StudentAvatarSkin>[];
    for (final id in preferredOrder) {
      final matches = kStudentAvatarSkins.where((s) => s.id == id);
      if (matches.isNotEmpty) unlockedCandidates.add(matches.first);
    }

    if (unlockedCandidates.isEmpty) {
      return _resolveSkin(skinId: '', gender: gender);
    }

    final distinct =
        unlockedCandidates.where((s) => s.id != avoidSkinId).toList();
    final pool = distinct.isNotEmpty ? distinct : unlockedCandidates;
    return pool[_rng.nextInt(pool.length)];
  }

  static List<_BadgeSlotData> _resolveBadgeSlots({
    required List<String> preferredIds,
    required int points,
    required int streakDays,
  }) {
    final byId = {for (final b in kMilestoneBadgeDefinitions) b.id: b};
    final result = <_BadgeSlotData>[];
    final seen = <String>{};

    // 1. Add explicitly equipped/unlocked badges first (up to 3)
    for (final rawId in preferredIds) {
      final id = rawId.trim();
      if (id.isEmpty || seen.contains(id)) continue;
      final def = byId[id];
      if (def != null) {
        seen.add(id);
        result.add(_BadgeSlotData(badge: def, unlocked: true));
        if (result.length >= 3) return result;
      }
    }

    // 2. Auto-derive unlocked milestone badges from points & streak
    final autoUnlocked = <String>[
      if (points >= 2500) 'grand_legend',
      if (points >= 1000) 'pts_1000',
      if (points >= 500) 'pts_500',
      if (points >= 250) 'pts_250',
      if (streakDays >= 7) 'streak_7',
      if (streakDays >= 3) 'streak_3',
      if (points > 0 || streakDays > 0 || result.isEmpty) 'first_step',
    ];
    for (final id in autoUnlocked) {
      if (seen.contains(id)) continue;
      final def = byId[id];
      if (def != null) {
        seen.add(id);
        result.add(_BadgeSlotData(badge: def, unlocked: true));
        if (result.length >= 3) return result;
      }
    }

    // 3. Fill any remaining slots up to 3 with static locked badge silhouettes
    const fallbackPreviewIds = [
      'quiz_ace',
      'blitz_master',
      'perfect_streak_5',
      'star_collector',
    ];
    for (final id in fallbackPreviewIds) {
      if (seen.contains(id)) continue;
      final def = byId[id];
      if (def != null) {
        seen.add(id);
        result.add(_BadgeSlotData(badge: def, unlocked: false));
        if (result.length >= 3) return result;
      }
    }

    return result;
  }

  void _startNewDuelFlow() {
    _cancelAllTimers();
    _roundStopwatch
      ..stop()
      ..reset();

    _sessionId =
        '${DateTime.now().millisecondsSinceEpoch}_${_rng.nextInt(999999)}';

    setState(() {
      _phase = _PvpDuelPhase.matchmaking;
      _matchmakingStatus = 'Connecting to Grade 11 Live Arena...';
      _opponentLockedInMatchmaking = false;
      _rival = null;
      _matchId = '';
      _countdownStep = 0;
      _questions = const [];
      _currentRound = 0;
      _playerScore = 0;
      _rivalScore = 0;
      _playerCorrectCount = 0;
      _playerResponseTimesMs.clear();
      _rivalResponseTimesMs.clear();
      _liveRivalRoundResults.clear();
      _liveElapsedMs = 0;
      _selectedOptionIndex = null;
      _roundResolved = false;
      _rivalAlreadyAnswered = false;
      _lastPlayerMs = null;
      _lastRivalMs = null;
      _lastPlayerWonRound = null;
      _lastRoundWasDraw = false;
      _roundFeedbackHeadline = '';
      _roundFeedbackDetail = '';
      _matchCompletionDispatched = false;
      _playerWonMatch = false;
      _decidedBySpeedTiebreaker = false;
      _earnedPoints = 0;
      _earnedStars = 0;
    });

    unawaited(_runMatchmaking());
  }

  /// Broadcasts player's join ping to ntfy.sh and polls briefly for a live rival.
  /// Strictly capped at ~3.5 seconds max before smoothly pairing with a real
  /// classmate from [widget.leaderboard] (or a friendly Grade 11 rival if empty).
  Future<void> _runMatchmaking() async {
    final matchmakingStopwatch = Stopwatch()..start();
    const hardCapMs = 3100;
    const minSmoothWaitMs = 1750;
    _PvpOpponentProfile? liveOpponent;

    // 1. Broadcast join ping
    if (mounted) {
      setState(() => _matchmakingStatus = 'Broadcasting duel signal...');
    }
    await _broadcastJoinPing();
    if (!mounted || _phase != _PvpDuelPhase.matchmaking) return;

    // 2. First quick poll for another live player searching right now
    if (mounted) {
      setState(() => _matchmakingStatus = 'Scanning for live classmates...');
    }
    liveOpponent = await _pollForLiveOpponent();
    if (!mounted || _phase != _PvpDuelPhase.matchmaking) return;

    // 3. Brief second poll if still well inside the 3.5s budget
    if (liveOpponent == null &&
        matchmakingStopwatch.elapsedMilliseconds < hardCapMs - 950) {
      await Future<void>.delayed(const Duration(milliseconds: 650));
      if (!mounted || _phase != _PvpDuelPhase.matchmaking) return;
      if (mounted) {
        setState(
          () => _matchmakingStatus = 'Matching Grade 11 speed challenger...',
        );
      }
      liveOpponent = await _pollForLiveOpponent();
      if (!mounted || _phase != _PvpDuelPhase.matchmaking) return;
    }

    // Ensure the radar screen feels smooth rather than flashing instantly on offline fail,
    // while strictly staying under ~3.5 seconds total.
    final remainingMinMs =
        minSmoothWaitMs - matchmakingStopwatch.elapsedMilliseconds;
    if (liveOpponent == null && remainingMinMs > 0) {
      await Future<void>.delayed(
        Duration(milliseconds: remainingMinMs.clamp(0, 1400)),
      );
      if (!mounted || _phase != _PvpDuelPhase.matchmaking) return;
    }

    final matchedRival = liveOpponent ?? _selectClassmateOrFallbackRival();
    final ids = [_sessionId, matchedRival.liveSessionId]..sort();
    final matchId = matchedRival.isLivePlayer
        ? 'live_${ids.join('_')}'
        : 'local_$_sessionId';

    final generatedQuestions = _generateDuelQuestions(
      seed: matchedRival.isLivePlayer ? matchId.hashCode : null,
    );

    if (!mounted || _phase != _PvpDuelPhase.matchmaking) return;
    HapticFeedback.mediumImpact();
    setState(() {
      _rival = matchedRival;
      _matchId = matchId;
      _questions = generatedQuestions;
      _opponentLockedInMatchmaking = true;
      _matchmakingStatus = matchedRival.isLivePlayer
          ? 'LIVE CLASSMATE FOUND!'
          : 'CHALLENGER LOCKED IN!';
    });

    // Short celebratory lock-in pulse (~380ms), keeping total matchmaking <= 3.5s
    _phaseTimer?.cancel();
    _phaseTimer = Timer(const Duration(milliseconds: 380), () {
      if (!mounted || _phase != _PvpDuelPhase.matchmaking) return;
      _enterIntroAvatarVs();
    });
  }

  Future<void> _broadcastJoinPing() async {
    try {
      final payload = jsonEncode({
        'type': 'pvp_join',
        'sessionId': _sessionId,
        'playerName': _cleanPlayerName,
        'playerClass': _cleanPlayerClass,
        'rankLabel': _cleanPlayerRank,
        'points': widget.playerPoints,
        'avatarSkinId': _playerSkin.id,
        'gender': widget.playerGender,
        'badges': _playerBadges
            .where((b) => b.unlocked)
            .map((b) => b.badge.id)
            .toList(),
        'tsMs': DateTime.now().millisecondsSinceEpoch,
      });
      await http
          .post(
            Uri.parse(_kPvpNtfyUrl),
            headers: const {
              'Title': 'Grade 11 PvP Speed Duel',
              'Content-Type': 'application/json',
            },
            body: payload,
          )
          .timeout(const Duration(milliseconds: 1100));
    } catch (_) {
      // Offline or blocked network: fall back seamlessly without delaying match.
    }
  }

  Future<_PvpOpponentProfile?> _pollForLiveOpponent() async {
    try {
      final resp = await http
          .get(Uri.parse('$_kPvpNtfyUrl/json?poll=1&since=20s'))
          .timeout(const Duration(milliseconds: 1000));
      if (resp.statusCode != 200) return null;

      final nowMs = DateTime.now().millisecondsSinceEpoch;
      final lines = resp.body
          .split('\n')
          .map((l) => l.trim())
          .where((l) => l.isNotEmpty)
          .toList()
          .reversed;

      for (final line in lines) {
        try {
          final envelope = jsonDecode(line) as Map<String, dynamic>;
          final msgStr = envelope['message'] as String?;
          if (msgStr == null || msgStr.isEmpty) continue;
          final payload = jsonDecode(msgStr) as Map<String, dynamic>;
          if (payload['type'] != 'pvp_join') continue;

          final otherSession = (payload['sessionId'] as String? ?? '').trim();
          final otherName = (payload['playerName'] as String? ?? '').trim();
          final tsMs = (payload['tsMs'] as num?)?.toInt() ?? 0;

          if (otherSession.isEmpty || otherSession == _sessionId) continue;
          if (otherName.isEmpty) continue;
          if (otherName.toLowerCase() == _cleanPlayerName.toLowerCase()) {
            continue;
          }
          if (tsMs > 0 && (nowMs - tsMs).abs() > 25000) continue;

          final otherClass = (payload['playerClass'] as String? ?? '').trim();
          final otherPoints = (payload['points'] as num?)?.toInt() ?? 120;
          final otherRank = (payload['rankLabel'] as String? ?? '').trim();
          final otherGender = (payload['gender'] as String? ?? '').trim();
          final otherSkinId = (payload['avatarSkinId'] as String? ?? '').trim();
          final rawBadges = (payload['badges'] as List<dynamic>? ?? const [])
              .map((e) => e.toString())
              .toList();

          final skin = _resolveSkin(skinId: otherSkinId, gender: otherGender);
          final badges = _resolveBadgeSlots(
            preferredIds: rawBadges,
            points: otherPoints,
            streakDays: 0,
          );

          return _PvpOpponentProfile(
            name: otherName,
            studentClass: otherClass.isNotEmpty ? otherClass : 'Grade 11',
            rankLabel: otherRank.isNotEmpty
                ? otherRank
                : _rankLabelForPoints(otherPoints),
            points: otherPoints,
            gender: otherGender,
            skin: skin,
            badges: badges,
            isLivePlayer: true,
            liveSessionId: otherSession,
            skillFactor: (otherPoints / 1500.0).clamp(0.25, 0.90),
          );
        } catch (_) {
          // Skip malformed lines cleanly.
        }
      }
    } catch (_) {
      // Ignore network exceptions cleanly.
    }
    return null;
  }

  _PvpOpponentProfile _selectClassmateOrFallbackRival() {
    final myLower = _cleanPlayerName.toLowerCase();
    final classmates = widget.leaderboard
        .where(
          (e) =>
              e.studentName.trim().isNotEmpty &&
              e.studentName.trim().toLowerCase() != myLower,
        )
        .toList();

    if (classmates.isNotEmpty) {
      // Prefer classmates within reasonable skill range for exciting matches
      final sortedByCloseness = List<LeaderboardEntry>.from(classmates)
        ..sort(
          (a, b) => (a.totalPoints - widget.playerPoints)
              .abs()
              .compareTo((b.totalPoints - widget.playerPoints).abs()),
        );
      final candidatePoolCount = math.min(sortedByCloseness.length, 6);
      final chosen = sortedByCloseness[_rng.nextInt(candidatePoolCount)];

      final gender = chosen.gender.trim().isNotEmpty
          ? chosen.gender.trim()
          : (_rng.nextBool() ? 'Female' : 'Male');
      final skin = _pickClassmateSkin(
        gender: gender,
        points: chosen.totalPoints,
        isPro: chosen.isPro,
        avoidSkinId: _playerSkin.id,
      );
      final badges = _resolveBadgeSlots(
        preferredIds: chosen.unlockedBadges,
        points: chosen.totalPoints,
        streakDays: chosen.streakDays,
      );

      return _PvpOpponentProfile(
        name: chosen.studentName.trim(),
        studentClass: chosen.studentClass.trim().isNotEmpty
            ? chosen.studentClass.trim()
            : 'Grade 11',
        rankLabel: _rankLabelForPoints(chosen.totalPoints),
        points: chosen.totalPoints,
        gender: gender,
        skin: skin,
        badges: badges,
        isLivePlayer: false,
        skillFactor: (chosen.totalPoints / 1400.0).clamp(0.25, 0.85),
      );
    }

    // Friendly Grade 11 Rival fallback when leaderboard is empty
    const fallbackRivals = <({
      String name,
      String studentClass,
      String gender,
      List<String> badges,
    })>[
      (
        name: 'Sokha Chan',
        studentClass: '11A',
        gender: 'Female',
        badges: ['first_step', 'quiz_ace', 'streak_3'],
      ),
      (
        name: 'Dara Kim',
        studentClass: '11B',
        gender: 'Male',
        badges: ['first_step', 'blitz_master', 'pts_250'],
      ),
      (
        name: 'Sreypov Meas',
        studentClass: '11A',
        gender: 'Female',
        badges: ['first_step', 'perfect_streak_5', 'streak_7'],
      ),
      (
        name: 'Vichea Sok',
        studentClass: '11C',
        gender: 'Male',
        badges: ['first_step', 'pts_500', 'homework_hero'],
      ),
      (
        name: 'Bopha Chhim',
        studentClass: '11B',
        gender: 'Female',
        badges: ['first_step', 'star_collector', 'quiz_ace'],
      ),
    ];

    final pick = fallbackRivals[_rng.nextInt(fallbackRivals.length)];
    final rivalPts = math.max(
      80,
      widget.playerPoints + (_rng.nextInt(181) - 80),
    );
    final skin = _pickClassmateSkin(
      gender: pick.gender,
      points: rivalPts,
      isPro: rivalPts >= 900,
      avoidSkinId: _playerSkin.id,
    );
    final badges = _resolveBadgeSlots(
      preferredIds: pick.badges,
      points: rivalPts,
      streakDays: 3,
    );

    return _PvpOpponentProfile(
      name: pick.name,
      studentClass: pick.studentClass,
      rankLabel: _rankLabelForPoints(rivalPts),
      points: rivalPts,
      gender: pick.gender,
      skin: skin,
      badges: badges,
      isLivePlayer: false,
      skillFactor: 0.48,
    );
  }

  List<_PvpVocabQuestion> _generateDuelQuestions({int? seed}) {
    final rng = seed != null ? math.Random(seed) : math.Random();
    final validEntries = <MapEntry<String, VocabFlashcardEntry>>[];
    final seenKhmer = <String>{};

    for (final entry in kAllVocabFlashcardGlossary.entries) {
      final word = entry.key.trim();
      final khmer = entry.value.khmer.trim();
      if (word.isEmpty || khmer.isEmpty || entry.value.isGrammar) continue;
      if (word.length > 34) continue;
      final khKey = khmer.toLowerCase();
      if (seenKhmer.contains(khKey)) continue;
      seenKhmer.add(khKey);
      validEntries.add(entry);
    }

    if (validEntries.length < 4) {
      return const [];
    }

    validEntries.shuffle(rng);
    final selected = validEntries.take(_kTotalDuelRounds).toList();
    final questions = <_PvpVocabQuestion>[];

    for (int i = 0; i < selected.length; i++) {
      final target = selected[i];
      final targetEnglish = _formatWordDisplay(target.key);
      final targetKhmer = target.value.khmer.trim();
      final engToKhmer = i.isEven ? true : rng.nextBool();

      // Build 3 unique distractors from the rest of the pool
      final distractors = <String>[];
      final usedAnswers = <String>{
        (engToKhmer ? targetKhmer : targetEnglish).toLowerCase(),
      };

      var guard = 0;
      while (distractors.length < 3 && guard < 80) {
        guard++;
        final cand = validEntries[rng.nextInt(validEntries.length)];
        final candText = engToKhmer
            ? cand.value.khmer.trim()
            : _formatWordDisplay(cand.key);
        final key = candText.toLowerCase();
        if (candText.isEmpty || usedAnswers.contains(key)) continue;
        usedAnswers.add(key);
        distractors.add(candText);
      }

      final correctText = engToKhmer ? targetKhmer : targetEnglish;
      final options = <String>[correctText, ...distractors]..shuffle(rng);
      final correctIdx = options.indexOf(correctText);

      questions.add(
        _PvpVocabQuestion(
          prompt: engToKhmer ? targetEnglish : targetKhmer,
          directionLabel:
              engToKhmer ? 'ENGLISH -> KHMER MEANING' : 'KHMER -> ENGLISH WORD',
          englishWord: targetEnglish,
          khmerMeaning: targetKhmer,
          options: options,
          correctIndex: correctIdx < 0 ? 0 : correctIdx,
        ),
      );
    }

    return questions;
  }

  static String _formatWordDisplay(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return '';
    return '${trimmed[0].toUpperCase()}${trimmed.substring(1)}';
  }

  // ==========================================================================
  // INTRO SCREEN 1 (~2.5s): FULL-BLEED SPLIT-SCREEN AVATAR VS AVATAR
  // ==========================================================================
  void _enterIntroAvatarVs() {
    _cancelAllTimers();
    _clashCtrl
      ..reset()
      ..forward();
    HapticFeedback.heavyImpact();
    setState(() {
      _phase = _PvpDuelPhase.introAvatarVs;
    });

    _phaseTimer = Timer(const Duration(milliseconds: 2500), () {
      if (!mounted || _phase != _PvpDuelPhase.introAvatarVs) return;
      _enterIntroBadgesCountdown();
    });
  }

  // ==========================================================================
  // INTRO SCREEN 2 (~2.6s): AVATAR + BADGES SHOWDOWN + 3..2..1..FIGHT!
  // ==========================================================================
  void _enterIntroBadgesCountdown() {
    _cancelAllTimers();
    setState(() {
      _phase = _PvpDuelPhase.introBadgesCountdown;
      _countdownStep = 0; // '3'
    });
    _countdownPopCtrl
      ..reset()
      ..forward();
    HapticFeedback.selectionClick();

    // 4 beats across 2.6 seconds (650ms each: 3 -> 2 -> 1 -> FIGHT!)
    var beat = 0;
    _countdownTimer = Timer.periodic(const Duration(milliseconds: 650), (t) {
      if (!mounted || _phase != _PvpDuelPhase.introBadgesCountdown) {
        t.cancel();
        return;
      }
      beat++;
      if (beat <= 3) {
        setState(() => _countdownStep = beat);
        _countdownPopCtrl
          ..reset()
          ..forward();
        if (beat == 3) {
          HapticFeedback.heavyImpact();
          unawaited(playAppSoundEffect('correct_game'));
        } else {
          HapticFeedback.lightImpact();
        }
      } else {
        t.cancel();
        _startBattlePhase();
      }
    });
  }

  // ==========================================================================
  // 10-ROUND LIVE SPEED-TAP QUIZ BATTLE
  // ==========================================================================
  void _startBattlePhase() {
    _cancelAllTimers();
    if (_questions.isEmpty) {
      _questions = _generateDuelQuestions();
    }
    setState(() {
      _phase = _PvpDuelPhase.battle;
      _currentRound = 0;
      _playerScore = 0;
      _rivalScore = 0;
      _playerCorrectCount = 0;
      _playerResponseTimesMs.clear();
      _rivalResponseTimesMs.clear();
    });

    if (_rival?.isLivePlayer == true) {
      _livePollTimer = Timer.periodic(
        const Duration(milliseconds: 1100),
        (_) => unawaited(_pollLiveRoundPackets()),
      );
    }

    _beginRound(0);
  }

  void _beginRound(int roundIndex) {
    _roundTickTimer?.cancel();
    _rivalAnswerTimer?.cancel();
    _roundAdvanceTimer?.cancel();

    final skill = _rival?.skillFactor ?? 0.5;
    // Realistic opponent reaction time: 1.60s – 4.80s (slightly sharper for higher ranks)
    const minMs = 1600;
    final maxMs = (4800 - (skill * 700)).round().clamp(3000, 4800);
    final simulatedMs = minMs + _rng.nextInt(maxMs - minMs + 1);
    // Opponent accuracy ~80%–90%
    final accuracyThreshold = 0.80 + (skill * 0.10);
    final simulatedCorrect = _rng.nextDouble() < accuracyThreshold;

    _roundStopwatch
      ..reset()
      ..start();

    setState(() {
      _currentRound = roundIndex;
      _liveElapsedMs = 0;
      _selectedOptionIndex = null;
      _roundResolved = false;
      _rivalAlreadyAnswered = false;
      _plannedRivalMs = simulatedMs;
      _plannedRivalCorrect = simulatedCorrect;
      _lastPlayerMs = null;
      _lastRivalMs = null;
      _lastPlayerWonRound = null;
      _lastRoundWasDraw = false;
      _roundFeedbackHeadline = '';
      _roundFeedbackDetail = '';
    });

    // Live stopwatch UI ticker (50ms granularity) + 10s round cap
    _roundTickTimer = Timer.periodic(const Duration(milliseconds: 50), (t) {
      if (!mounted || _phase != _PvpDuelPhase.battle || _roundResolved) {
        t.cancel();
        return;
      }
      final ms = _roundStopwatch.elapsedMilliseconds;
      if (ms >= _kRoundTimeoutMs) {
        t.cancel();
        _resolveRound(selectedOption: null, playerElapsedMs: _kRoundTimeoutMs);
        return;
      }
      setState(() => _liveElapsedMs = ms);
    });

    // Rival lock-in indicator timer (builds tension while player is reading!)
    _rivalAnswerTimer = Timer(Duration(milliseconds: simulatedMs), () {
      if (!mounted || _phase != _PvpDuelPhase.battle || _roundResolved) return;
      setState(() => _rivalAlreadyAnswered = true);
    });
  }

  void _onTapAnswerOption(int optionIndex) {
    if (_phase != _PvpDuelPhase.battle || _roundResolved) return;
    _roundStopwatch.stop();
    final elapsedMs = math.max(120, _roundStopwatch.elapsedMilliseconds);
    _resolveRound(selectedOption: optionIndex, playerElapsedMs: elapsedMs);
  }

  void _resolveRound({
    required int? selectedOption,
    required int playerElapsedMs,
  }) {
    if (_roundResolved || _questions.isEmpty) return;

    _roundStopwatch.stop();
    _roundTickTimer?.cancel();
    _rivalAnswerTimer?.cancel();

    final q = _questions[_currentRound];
    final timedOut = selectedOption == null;
    final playerCorrect = !timedOut && selectedOption == q.correctIndex;

    // Broadcast player's live speed if paired live on ntfy
    if (_rival?.isLivePlayer == true) {
      unawaited(
        _broadcastLiveRoundPacket(
          roundIndex: _currentRound,
          correct: playerCorrect,
          elapsedMs: playerElapsedMs,
        ),
      );
    }

    // Use real live rival speed if received for this round, else realistic planned speed
    final liveResult = _liveRivalRoundResults[_currentRound];
    final rivalCorrect = liveResult?.correct ?? _plannedRivalCorrect;
    final rivalMs =
        (liveResult?.elapsedMs ?? _plannedRivalMs).clamp(650, _kRoundTimeoutMs);

    if (!timedOut) {
      _playerResponseTimesMs.add(playerElapsedMs);
    }
    _rivalResponseTimesMs.add(rivalMs);

    if (playerCorrect) {
      _playerCorrectCount++;
    }

    final playerSec = _formatSeconds(playerElapsedMs);
    final rivalSec = _formatSeconds(rivalMs);
    final rivalFirstName = _shortName(_rival?.name ?? 'Rival');

    bool? playerWon;
    bool isDraw = false;
    String headline;
    String detail;

    if (playerCorrect && rivalCorrect) {
      if (playerElapsedMs <= rivalMs) {
        _playerScore++;
        playerWon = true;
        headline = '⚡ ${playerSec}s — YOU WERE FASTER!';
        detail = '$rivalFirstName answered in ${rivalSec}s';
        HapticFeedback.lightImpact();
        unawaited(playAppSoundEffect('correct_game'));
      } else {
        _rivalScore++;
        playerWon = false;
        headline = '⏱️ ${playerSec}s — $rivalFirstName WAS FASTER!';
        detail = '$rivalFirstName tapped in ${rivalSec}s';
        HapticFeedback.mediumImpact();
        unawaited(playAppSoundEffect('wrong'));
      }
    } else if (playerCorrect && !rivalCorrect) {
      _playerScore++;
      playerWon = true;
      headline = '⚡ ${playerSec}s — YOU WIN THE ROUND!';
      detail = '$rivalFirstName missed the answer';
      HapticFeedback.lightImpact();
      unawaited(playAppSoundEffect('correct_game'));
    } else if (!playerCorrect && rivalCorrect) {
      _rivalScore++;
      playerWon = false;
      headline = timedOut
          ? '⌛ TIME\'S UP — $rivalFirstName SCORES!'
          : '✗ WRONG ANSWER — $rivalFirstName SCORES!';
      detail =
          'Correct: ${q.options[q.correctIndex]} • $rivalFirstName: ${rivalSec}s';
      HapticFeedback.mediumImpact();
      unawaited(playAppSoundEffect('wrong'));
    } else {
      isDraw = true;
      playerWon = null;
      headline = timedOut
          ? '⌛ TIME\'S UP — BOTH MISSED!'
          : '✗ BOTH MISSED — NO POINT!';
      detail = 'Correct answer: ${q.options[q.correctIndex]}';
      HapticFeedback.lightImpact();
      unawaited(playAppSoundEffect('wrong'));
    }

    setState(() {
      _roundResolved = true;
      _selectedOptionIndex = selectedOption;
      _liveElapsedMs = playerElapsedMs;
      _lastPlayerMs = timedOut ? null : playerElapsedMs;
      _lastRivalMs = rivalMs;
      _lastPlayerWonRound = playerWon;
      _lastRoundWasDraw = isDraw;
      _roundFeedbackHeadline = headline;
      _roundFeedbackDetail = detail;
    });

    _roundAdvanceTimer?.cancel();
    _roundAdvanceTimer = Timer(const Duration(milliseconds: 1550), () {
      if (!mounted || _phase != _PvpDuelPhase.battle) return;
      _advanceFromResolvedRound();
    });
  }

  void _advanceFromResolvedRound() {
    _roundAdvanceTimer?.cancel();
    if (_currentRound + 1 < _questions.length) {
      _beginRound(_currentRound + 1);
    } else {
      _enterVictoryPodium();
    }
  }

  Future<void> _broadcastLiveRoundPacket({
    required int roundIndex,
    required bool correct,
    required int elapsedMs,
  }) async {
    try {
      await http
          .post(
            Uri.parse(_kPvpNtfyUrl),
            headers: const {
              'Title': 'Grade 11 PvP Round',
              'Content-Type': 'application/json',
            },
            body: jsonEncode({
              'type': 'pvp_round',
              'matchId': _matchId,
              'round': roundIndex,
              'sessionId': _sessionId,
              'correct': correct,
              'elapsedMs': elapsedMs,
            }),
          )
          .timeout(const Duration(milliseconds: 1000));
    } catch (_) {}
  }

  Future<void> _pollLiveRoundPackets() async {
    if (_isPollingLiveRound ||
        _phase != _PvpDuelPhase.battle ||
        _rival?.isLivePlayer != true) {
      return;
    }
    _isPollingLiveRound = true;
    try {
      final resp = await http
          .get(Uri.parse('$_kPvpNtfyUrl/json?poll=1&since=20s'))
          .timeout(const Duration(milliseconds: 900));
      if (resp.statusCode == 200) {
        final targetSession = _rival!.liveSessionId;
        for (final line in resp.body.split('\n')) {
          final trimmed = line.trim();
          if (trimmed.isEmpty) continue;
          try {
            final env = jsonDecode(trimmed) as Map<String, dynamic>;
            final msgStr = env['message'] as String?;
            if (msgStr == null || msgStr.isEmpty) continue;
            final payload = jsonDecode(msgStr) as Map<String, dynamic>;
            if (payload['type'] != 'pvp_round') continue;
            if (payload['matchId'] != _matchId) continue;
            if (payload['sessionId'] != targetSession) continue;

            final round = (payload['round'] as num?)?.toInt();
            final correct = payload['correct'] as bool? ?? false;
            final elapsedMs = (payload['elapsedMs'] as num?)?.toInt() ?? 2400;
            if (round != null && round >= 0 && round < _kTotalDuelRounds) {
              _liveRivalRoundResults[round] = _LiveRoundResult(
                correct: correct,
                elapsedMs: elapsedMs,
              );
            }
          } catch (_) {}
        }
      }
    } catch (_) {
    } finally {
      _isPollingLiveRound = false;
    }
  }

  // ==========================================================================
  // VICTORY / RESULTS PODIUM
  // ==========================================================================
  void _enterVictoryPodium() {
    _cancelAllTimers();
    _roundStopwatch.stop();

    final playerAvgMs = _averageMs(_playerResponseTimesMs);
    final rivalAvgMs = _averageMs(_rivalResponseTimesMs);

    final bool won;
    bool tiebreaker = false;
    if (_playerScore > _rivalScore) {
      won = true;
    } else if (_playerScore < _rivalScore) {
      won = false;
    } else {
      tiebreaker = true;
      won = playerAvgMs <= rivalAvgMs;
    }

    final pts = won ? 15 : 5;
    final stars = won ? 3 : 1;

    HapticFeedback.heavyImpact();
    unawaited(playAppSoundEffect(won ? 'correct_game' : 'wrong'));

    setState(() {
      _phase = _PvpDuelPhase.podium;
      _playerWonMatch = won;
      _decidedBySpeedTiebreaker = tiebreaker;
      _earnedPoints = pts;
      _earnedStars = stars;
    });

    unawaited(_dispatchMatchCompleteOnce(won: won, pts: pts, stars: stars));
  }

  Future<void> _dispatchMatchCompleteOnce({
    required bool won,
    required int pts,
    required int stars,
  }) async {
    if (_matchCompletionDispatched) return;
    _matchCompletionDispatched = true;
    try {
      await widget.onMatchComplete(
        pointsEarned: pts,
        starsEarned: stars,
        isWin: won,
        opponentName: _rival?.name ?? 'Grade 11 Rival',
      );
    } catch (_) {
      // Keep results podium resilient if parent callback fails.
    }
  }

  static double _averageMs(List<int> values) {
    if (values.isEmpty) return _kRoundTimeoutMs.toDouble();
    final sum = values.fold<int>(0, (a, b) => a + b);
    return sum / values.length;
  }

  static String _formatSeconds(int ms) => (ms / 1000.0).toStringAsFixed(2);

  static String _shortName(String fullName) {
    final trimmed = fullName.trim();
    if (trimmed.isEmpty) return 'Rival';
    final parts = trimmed.split(RegExp(r'\s+'));
    return parts.first;
  }

  Future<void> _handleExitPressed() async {
    if (_phase == _PvpDuelPhase.battle) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: const Color(0xFF111827),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: Colors.white.withValues(alpha: 0.16)),
          ),
          title: const Text(
            'Leave Speed Duel?',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
          ),
          content: const Text(
            'Your current duel progress will end without match rewards.',
            style: TextStyle(color: Color(0xFFCBD5E1)),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Stay'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFDC2626),
              ),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Leave'),
            ),
          ],
        ),
      );
      if (confirm != true || !mounted) return;
    }
    Navigator.of(context).pop();
  }

  // ==========================================================================
  // ROOT BUILD
  // ==========================================================================
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _phase != _PvpDuelPhase.battle,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          unawaited(_handleExitPressed());
        }
      },
      child: Scaffold(
        backgroundColor: widget.backgroundColor,
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 340),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: switch (_phase) {
            _PvpDuelPhase.matchmaking => _buildMatchmakingView(),
            _PvpDuelPhase.introAvatarVs => _buildIntroAvatarVsView(),
            _PvpDuelPhase.introBadgesCountdown =>
              _buildIntroBadgesCountdownView(),
            _PvpDuelPhase.battle => _buildBattleView(),
            _PvpDuelPhase.podium => _buildPodiumView(),
          },
        ),
      ),
    );
  }

  // ==========================================================================
  // VIEW 1: SMOOTH MATCHMAKING
  // ==========================================================================
  Widget _buildMatchmakingView() {
    final media = MediaQuery.sizeOf(context);
    final isCompact = media.width < 400 || media.height < 640;

    return Container(
      key: const ValueKey('pvp_matchmaking'),
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(0, -0.15),
          radius: 1.15,
          colors: [
            const Color(0xFF172554),
            widget.backgroundColor,
            const Color(0xFF05070D),
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  IconButton.filledTonal(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: 0.10),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _handleExitPressed,
                    icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '1v1 SPEED PVP DUEL',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.4,
                          ),
                        ),
                        Text(
                          'ENGLISH GRADE 11 LIVE ARENA',
                          style: TextStyle(
                            color: Color(0xFF7DD3FC),
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AnimatedBuilder(
                    animation: _ambientCtrl,
                    builder: (context, _) {
                      final pulse =
                          0.55 + 0.45 * math.sin(_ambientCtrl.value * 2 * math.pi);
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F172A),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: const Color(0xFF22C55E)
                                .withValues(alpha: 0.55),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: Color.lerp(
                                  const Color(0xFF16A34A),
                                  const Color(0xFF4ADE80),
                                  pulse,
                                ),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Text(
                              'LIVE',
                              style: TextStyle(
                                color: Color(0xFF86EFAC),
                                fontSize: 10.5,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.0,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Center radar + challenger cards
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 620),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isCompact ? 14 : 24,
                      vertical: 8,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Dual fighter matchmaking cards
                        SizedBox(
                          height: isCompact ? 230 : 285,
                          child: Row(
                            children: [
                              Expanded(
                                child: _buildMatchmakingFighterCard(
                                  label: 'YOU',
                                  name: _cleanPlayerName,
                                  subtitle:
                                      '$_cleanPlayerClass • $_cleanPlayerRank',
                                  skin: _playerSkin,
                                  accent: const Color(0xFF38BDF8),
                                  lockedIn: true,
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: SizedBox(
                                  width: isCompact ? 58 : 74,
                                  height: isCompact ? 58 : 74,
                                  child: AnimatedBuilder(
                                    animation: _ambientCtrl,
                                    builder: (context, _) {
                                      return CustomPaint(
                                        painter: _MatchmakingRadarPainter(
                                          t: _ambientCtrl.value,
                                          locked: _opponentLockedInMatchmaking,
                                        ),
                                        child: Center(
                                          child: Text(
                                            'VS',
                                            style: TextStyle(
                                              color: _opponentLockedInMatchmaking
                                                  ? const Color(0xFFFDE047)
                                                  : Colors.white,
                                              fontSize: isCompact ? 17 : 21,
                                              fontWeight: FontWeight.w900,
                                              fontStyle: FontStyle.italic,
                                              letterSpacing: 1.0,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              Expanded(
                                child: _rival != null
                                    ? _buildMatchmakingFighterCard(
                                        label: _rival!.isLivePlayer
                                            ? 'LIVE PLAYER'
                                            : 'CLASSMATE',
                                        name: _rival!.name,
                                        subtitle:
                                            '${_rival!.studentClass} • ${_rival!.rankLabel}',
                                        skin: _rival!.skin,
                                        accent: const Color(0xFFEF4444),
                                        lockedIn: true,
                                      )
                                    : _buildSearchingRivalCard(),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: isCompact ? 20 : 28),
                        // Status pill
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 260),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 11,
                          ),
                          decoration: BoxDecoration(
                            color: _opponentLockedInMatchmaking
                                ? const Color(0xFF14532D).withValues(alpha: 0.7)
                                : const Color(0xFF0F172A).withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: _opponentLockedInMatchmaking
                                  ? const Color(0xFF4ADE80)
                                  : const Color(0xFF38BDF8)
                                      .withValues(alpha: 0.55),
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (!_opponentLockedInMatchmaking)
                                const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.2,
                                    color: Color(0xFF38BDF8),
                                  ),
                                )
                              else
                                const Icon(
                                  Icons.bolt_rounded,
                                  color: Color(0xFFFDE047),
                                  size: 20,
                                ),
                              const SizedBox(width: 10),
                              Flexible(
                                child: Text(
                                  _matchmakingStatus,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '10 Vocabulary Speed Rounds • Fastest Correct Tap Wins!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.65),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMatchmakingFighterCard({
    required String label,
    required String name,
    required String subtitle,
    required StudentAvatarSkin skin,
    required Color accent,
    required bool lockedIn,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: accent.withValues(alpha: lockedIn ? 0.9 : 0.4),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.25),
            blurRadius: 18,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            LivingAvatarMotionView(
              assetPath: skin.assetPath,
              accent: accent,
              animate: true,
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.45),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.88),
                  ],
                  stops: const [0.0, 0.45, 1.0],
                ),
              ),
            ),
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF04101A),
                    fontSize: 9.5,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 10,
              right: 10,
              bottom: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFFCBD5E1),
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
    );
  }

  Widget _buildSearchingRivalCard() {
    return AnimatedBuilder(
      animation: _ambientCtrl,
      builder: (context, _) {
        final glow = 0.35 + 0.35 * math.sin(_ambientCtrl.value * 2 * math.pi);
        return Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1E293B), Color(0xFF0B1120)],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: const Color(0xFFEF4444).withValues(alpha: glow),
              width: 1.8,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFEF4444).withValues(alpha: 0.16),
                  border: Border.all(
                    color: const Color(0xFFEF4444).withValues(alpha: 0.7),
                    width: 1.8,
                  ),
                ),
                child: const Icon(
                  Icons.person_search_rounded,
                  color: Color(0xFFFCA5A5),
                  size: 32,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'SEARCHING...',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  'Finding Grade 11 Rival',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ==========================================================================
  // VIEW 2: INTRO SCREEN 1 (~2.5s) — FULL-BLEED SPLIT-SCREEN AVATAR VS AVATAR
  // ==========================================================================
  Widget _buildIntroAvatarVsView() {
    final rival = _rival!;
    final media = MediaQuery.sizeOf(context);
    final isNarrow = media.width < 420;

    return Container(
      key: const ValueKey('pvp_intro_1_avatar_vs'),
      color: const Color(0xFF05070D),
      child: AnimatedBuilder(
        animation: Listenable.merge([_clashCtrl, _ambientCtrl]),
        builder: (context, _) {
          final enter = Curves.easeOutBack.transform(
            _clashCtrl.value.clamp(0.0, 1.0),
          );
          final slideOffset = (1.0 - enter.clamp(0.0, 1.0)) * 42.0;

          return Stack(
            fit: StackFit.expand,
            children: [
              // Full-bleed Left vs Right standing Avatars
              Row(
                children: [
                  Expanded(
                    child: Transform.translate(
                      offset: Offset(-slideOffset, 0),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          LivingAvatarMotionView(
                            assetPath: _playerSkin.assetPath,
                            accent: const Color(0xFF38BDF8),
                            animate: true,
                          ),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  const Color(0xFF0284C7)
                                      .withValues(alpha: 0.34),
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.85),
                                ],
                                stops: const [0.0, 0.50, 1.0],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Transform.translate(
                      offset: Offset(slideOffset, 0),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          LivingAvatarMotionView(
                            assetPath: rival.skin.assetPath,
                            accent: const Color(0xFFEF4444),
                            animate: true,
                          ),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topRight,
                                end: Alignment.bottomLeft,
                                colors: [
                                  const Color(0xFFDC2626)
                                      .withValues(alpha: 0.36),
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.85),
                                ],
                                stops: const [0.0, 0.50, 1.0],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // Dramatic glowing lightning crack down center seam
              IgnorePointer(
                child: CustomPaint(
                  painter: _LightningClashPainter(
                    t: _ambientCtrl.value,
                    intensity: _clashCtrl.value.clamp(0.3, 1.0),
                  ),
                ),
              ),

              // Top Arena Clash Header
              Positioned(
                top: MediaQuery.paddingOf(context).top + 12,
                left: 16,
                right: 16,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.65),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: const Color(0xFFFACC15).withValues(alpha: 0.8),
                        width: 1.4,
                      ),
                    ),
                    child: const Text(
                      '⚡ 1v1 SPEED DUEL SHOWDOWN ⚡',
                      style: TextStyle(
                        color: Color(0xFFFEF08A),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.6,
                      ),
                    ),
                  ),
                ),
              ),

              // Center Glowing Lightning VS Emblem
              Center(
                child: Transform.scale(
                  scale: 0.65 + (0.35 * enter),
                  child: Container(
                    width: isNarrow ? 92 : 114,
                    height: isNarrow ? 92 : 114,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const RadialGradient(
                        colors: [
                          Color(0xFFFEF08A),
                          Color(0xFFF97316),
                          Color(0xFFB91C1C),
                        ],
                      ),
                      border: Border.all(color: Colors.white, width: 3.2),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFACC15).withValues(alpha: 0.8),
                          blurRadius: 32,
                          spreadRadius: 6,
                        ),
                        BoxShadow(
                          color: const Color(0xFFEF4444).withValues(alpha: 0.6),
                          blurRadius: 48,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        'VS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: isNarrow ? 34 : 44,
                          fontWeight: FontWeight.w900,
                          fontStyle: FontStyle.italic,
                          letterSpacing: -1.0,
                          shadows: const [
                            Shadow(
                              color: Colors.black,
                              offset: Offset(0, 3),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Bottom Fighter Nameplates (Player Left, Opponent Right)
              Positioned(
                left: 12,
                right: 12,
                bottom: MediaQuery.paddingOf(context).bottom + 18,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: _buildIntroNameplate(
                        tag: 'YOU',
                        name: _cleanPlayerName,
                        studentClass: _cleanPlayerClass,
                        rankLabel: _cleanPlayerRank,
                        skinName: _playerSkin.name,
                        accent: const Color(0xFF38BDF8),
                        alignRight: false,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildIntroNameplate(
                        tag: rival.isLivePlayer ? 'LIVE RIVAL' : 'CHALLENGER',
                        name: rival.name,
                        studentClass: rival.studentClass,
                        rankLabel: rival.rankLabel,
                        skinName: rival.skin.name,
                        accent: const Color(0xFFEF4444),
                        alignRight: true,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildIntroNameplate({
    required String tag,
    required String name,
    required String studentClass,
    required String rankLabel,
    required String skinName,
    required Color accent,
    required bool alignRight,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: alignRight ? Alignment.centerRight : Alignment.centerLeft,
          end: alignRight ? Alignment.centerLeft : Alignment.centerRight,
          colors: [
            accent.withValues(alpha: 0.34),
            const Color(0xFF0B1120).withValues(alpha: 0.92),
          ],
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accent.withValues(alpha: 0.85), width: 1.8),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.3),
            blurRadius: 16,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            alignRight ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: accent,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              tag,
              style: const TextStyle(
                color: Color(0xFF04101A),
                fontSize: 9,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.9,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: alignRight ? TextAlign.right : TextAlign.left,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w900,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '$studentClass • $rankLabel',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: alignRight ? TextAlign.right : TextAlign.left,
            style: const TextStyle(
              color: Color(0xFFE2E8F0),
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            skinName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: alignRight ? TextAlign.right : TextAlign.left,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.62),
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================================
  // VIEW 3: INTRO SCREEN 2 (~2.6s) — AVATAR + BADGES SHOWDOWN + 3..2..1..FIGHT!
  // ==========================================================================
  Widget _buildIntroBadgesCountdownView() {
    final rival = _rival!;
    final media = MediaQuery.sizeOf(context);
    final isCompact = media.width < 410 || media.height < 660;
    final badgeSize = isCompact ? 42.0 : 54.0;

    final countdownLabels = ['3', '2', '1', 'FIGHT!'];
    final countdownColors = [
      const Color(0xFF38BDF8),
      const Color(0xFFFACC15),
      const Color(0xFFF97316),
      const Color(0xFFEF4444),
    ];
    final currentText = countdownLabels[_countdownStep.clamp(0, 3)];
    final currentColor = countdownColors[_countdownStep.clamp(0, 3)];

    return Container(
      key: const ValueKey('pvp_intro_2_badges_countdown'),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF0C1830),
            widget.backgroundColor,
            const Color(0xFF220A12),
          ],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isCompact ? 10 : 18,
            vertical: isCompact ? 10 : 16,
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.2),
                  ),
                ),
                child: const Text(
                  'BADGES & AVATAR SHOWDOWN',
                  style: TextStyle(
                    color: Color(0xFFFEF08A),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.6,
                  ),
                ),
              ),
              SizedBox(height: isCompact ? 10 : 14),

              // Two side-by-side Avatar + 3 Equipped Animated Badges fighter panels
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: _buildBadgeShowdownFighterPanel(
                        tag: 'YOU',
                        name: _cleanPlayerName,
                        studentClass: _cleanPlayerClass,
                        points: widget.playerPoints,
                        skin: _playerSkin,
                        badges: _playerBadges,
                        accent: const Color(0xFF38BDF8),
                        badgeSize: badgeSize,
                      ),
                    ),
                    SizedBox(width: isCompact ? 8 : 14),
                    Expanded(
                      child: _buildBadgeShowdownFighterPanel(
                        tag: rival.isLivePlayer ? 'LIVE RIVAL' : 'CHALLENGER',
                        name: rival.name,
                        studentClass: rival.studentClass,
                        points: rival.points,
                        skin: rival.skin,
                        badges: rival.badges,
                        accent: const Color(0xFFEF4444),
                        badgeSize: badgeSize,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: isCompact ? 12 : 16),

              // Dramatic 3... 2... 1... FIGHT! Countdown Strip
              SizedBox(
                height: isCompact ? 88 : 106,
                child: Center(
                  child: AnimatedBuilder(
                    animation: _countdownPopCtrl,
                    builder: (context, _) {
                      final pop = Curves.elasticOut.transform(
                        _countdownPopCtrl.value.clamp(0.0, 1.0),
                      );
                      final scale = 0.55 + (0.45 * pop);
                      return Transform.scale(
                        scale: scale,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: _countdownStep == 3 ? 34 : 28,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                currentColor.withValues(alpha: 0.35),
                                const Color(0xFF0F172A).withValues(alpha: 0.92),
                                currentColor.withValues(alpha: 0.35),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: currentColor,
                              width: 2.6,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: currentColor.withValues(alpha: 0.55),
                                blurRadius: 26,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              currentText,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: _countdownStep == 3 ? 44 : 52,
                                fontWeight: FontWeight.w900,
                                fontStyle: FontStyle.italic,
                                letterSpacing: _countdownStep == 3 ? 3.0 : 1.0,
                                height: 1.05,
                                shadows: [
                                  Shadow(
                                    color: currentColor,
                                    blurRadius: 18,
                                  ),
                                  const Shadow(
                                    color: Colors.black,
                                    offset: Offset(0, 3),
                                    blurRadius: 6,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBadgeShowdownFighterPanel({
    required String tag,
    required String name,
    required String studentClass,
    required int points,
    required StudentAvatarSkin skin,
    required List<_BadgeSlotData> badges,
    required Color accent,
    required double badgeSize,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.85), width: 2),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.24),
            blurRadius: 18,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Full-body standing Avatar showcase
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  LivingAvatarMotionView(
                    assetPath: skin.assetPath,
                    accent: accent,
                    animate: true,
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.45),
                          Colors.transparent,
                          const Color(0xFF0F172A).withValues(alpha: 0.96),
                        ],
                        stops: const [0.0, 0.55, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: accent,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        tag,
                        style: const TextStyle(
                          color: Color(0xFF04101A),
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 10,
                    right: 10,
                    bottom: 8,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          '$studentClass • $points pts',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Color(0xFFCBD5E1),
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

            // Equipped 3 Animated Badges Strip
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF0B1120),
                border: Border(
                  top: BorderSide(color: accent.withValues(alpha: 0.35)),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'EQUIPPED BADGES',
                    style: TextStyle(
                      color: accent,
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: badges.take(3).map((slot) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: Tooltip(
                            message: slot.badge.title,
                            child: AnimatedBadgeEmblemWidget(
                              badge: slot.badge,
                              unlocked: slot.unlocked,
                              size: badgeSize,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================================
  // VIEW 4: 10-ROUND LIVE SPEED-TAP QUIZ BATTLE
  // ==========================================================================
  Widget _buildBattleView() {
    if (_questions.isEmpty) {
      return Center(
        child: FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Return to Arena'),
        ),
      );
    }

    final rival = _rival!;
    final q = _questions[_currentRound];
    final media = MediaQuery.sizeOf(context);
    final isCompact = media.height < 680 || media.width < 390;
    final rivalShort = _shortName(rival.name);
    final timeProgress =
        (1.0 - (_liveElapsedMs / _kRoundTimeoutMs)).clamp(0.0, 1.0);
    final timerColor = timeProgress > 0.45
        ? const Color(0xFF38BDF8)
        : (timeProgress > 0.22
            ? const Color(0xFFFACC15)
            : const Color(0xFFEF4444));

    return Container(
      key: const ValueKey('pvp_battle'),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF0F172A),
            widget.backgroundColor,
            const Color(0xFF05070D),
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Live Scoreboard Bar at Top: YOU X — Y OPPONENT
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF111827).withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.14),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.35),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: _handleExitPressed,
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Icon(
                              Icons.close_rounded,
                              size: 19,
                              color: Colors.white.withValues(alpha: 0.72),
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        _buildMiniAvatarBadge(
                          assetPath: _playerSkin.assetPath,
                          accent: const Color(0xFF38BDF8),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            children: [
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  'YOU $_playerScore — $_rivalScore ${rivalShort.toUpperCase()}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 0.9,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 2),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'ROUND ${_currentRound + 1}/$_kTotalDuelRounds',
                                      style: const TextStyle(
                                        color: Color(0xFF94A3B8),
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            timerColor.withValues(alpha: 0.16),
                                        borderRadius:
                                            BorderRadius.circular(999),
                                        border: Border.all(
                                          color:
                                              timerColor.withValues(alpha: 0.7),
                                        ),
                                      ),
                                      child: Text(
                                        '⚡ ${_formatSeconds(_liveElapsedMs)}s',
                                        style: TextStyle(
                                          color: timerColor,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w900,
                                          fontFeatures: const [
                                            FontFeature.tabularFigures(),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        _buildMiniAvatarBadge(
                          assetPath: rival.skin.assetPath,
                          accent: const Color(0xFFEF4444),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Speed round countdown bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: timeProgress,
                        minHeight: 5,
                        backgroundColor: Colors.white.withValues(alpha: 0.10),
                        valueColor: AlwaysStoppedAnimation<Color>(timerColor),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Rival status pulse / Instant millisecond speed feedback banner
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              child: _buildBattleStatusBanner(rivalShort),
            ),

            // Question Card + 4 Speed-Tap Answer Buttons
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      14,
                      isCompact ? 4 : 8,
                      14,
                      16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Prompt Card
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: isCompact ? 18 : 26,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xFF1E293B),
                                Color(0xFF0F172A),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFF38BDF8)
                                  .withValues(alpha: 0.45),
                              width: 1.6,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF0284C7)
                                    .withValues(alpha: 0.16),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF38BDF8)
                                      .withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  q.directionLabel,
                                  style: const TextStyle(
                                    color: Color(0xFF7DD3FC),
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1.1,
                                  ),
                                ),
                              ),
                              SizedBox(height: isCompact ? 12 : 16),
                              Text(
                                q.prompt,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isCompact ? 24 : 30,
                                  fontWeight: FontWeight.w900,
                                  height: 1.25,
                                ),
                              ),
                              if (_roundResolved) ...[
                                const SizedBox(height: 10),
                                Text(
                                  '${q.englishWord}  =  ${q.khmerMeaning}',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Color(0xFF86EFAC),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        SizedBox(height: isCompact ? 12 : 18),

                        // 4 Large Tactile Answer Choices
                        ...List.generate(q.options.length, (idx) {
                          return Padding(
                            padding:
                                EdgeInsets.only(bottom: isCompact ? 9 : 11),
                            child: _buildAnswerChoiceButton(
                              index: idx,
                              label: q.options[idx],
                              correctIndex: q.correctIndex,
                              isCompact: isCompact,
                            ),
                          );
                        }),

                        // Optional Skip-Wait button right after round resolves
                        if (_roundResolved)
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton.icon(
                              onPressed: _advanceFromResolvedRound,
                              style: TextButton.styleFrom(
                                foregroundColor: const Color(0xFF7DD3FC),
                              ),
                              icon: const Icon(
                                Icons.fast_forward_rounded,
                                size: 18,
                              ),
                              label: Text(
                                _currentRound + 1 < _questions.length
                                    ? 'Next Round'
                                    : 'View Podium',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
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
          ],
        ),
      ),
    );
  }

  Widget _buildMiniAvatarBadge({
    required String assetPath,
    required Color accent,
  }) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: accent, width: 2),
      ),
      child: ClipOval(
        child: Image.asset(
          assetPath,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
      ),
    );
  }

  Widget _buildBattleStatusBanner(String rivalShort) {
    if (_roundResolved) {
      final Color bg;
      final Color border;
      if (_lastPlayerWonRound == true) {
        bg = const Color(0xFF064E3B).withValues(alpha: 0.86);
        border = const Color(0xFF34D399);
      } else if (_lastRoundWasDraw) {
        bg = const Color(0xFF334155).withValues(alpha: 0.86);
        border = const Color(0xFF94A3B8);
      } else {
        bg = const Color(0xFF7F1D1D).withValues(alpha: 0.86);
        border = const Color(0xFFF87171);
      }

      return AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border, width: 1.6),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _roundFeedbackHeadline,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13.5,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.4,
              ),
            ),
            if (_roundFeedbackDetail.isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(
                _roundFeedbackDetail,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFFE2E8F0),
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
            if (_lastPlayerMs != null && _lastRivalMs != null) ...[
              const SizedBox(height: 4),
              Text(
                'YOU ${_formatSeconds(_lastPlayerMs!)}s  vs  $rivalShort ${_formatSeconds(_lastRivalMs!)}s',
                style: const TextStyle(
                  color: Color(0xFFFEF08A),
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ],
        ),
      );
    }

    if (_rivalAlreadyAnswered) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: const Color(0xFF7C2D12).withValues(alpha: 0.72),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFFB923C)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.local_fire_department_rounded,
              color: Color(0xFFFDE047),
              size: 16,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                '$rivalShort locked in (${_formatSeconds(_plannedRivalMs)}s) — Tap fast!',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.bolt_rounded,
            color: Color(0xFF38BDF8),
            size: 16,
          ),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              'Tap the right answer faster than $rivalShort!',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFFCBD5E1),
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnswerChoiceButton({
    required int index,
    required String label,
    required int correctIndex,
    required bool isCompact,
  }) {
    const letters = ['A', 'B', 'C', 'D'];
    final letter = index < letters.length ? letters[index] : '${index + 1}';

    final isSelected = _selectedOptionIndex == index;
    final isCorrectOption = index == correctIndex;

    Color bg = const Color(0xFF151E32);
    Color border = Colors.white.withValues(alpha: 0.16);
    Color badgeBg = const Color(0xFF1E293B);
    Color badgeFg = const Color(0xFF7DD3FC);
    IconData? trailingIcon;

    if (_roundResolved) {
      if (isCorrectOption) {
        bg = const Color(0xFF065F46);
        border = const Color(0xFF34D399);
        badgeBg = const Color(0xFF10B981);
        badgeFg = const Color(0xFF022C22);
        trailingIcon = Icons.check_circle_rounded;
      } else if (isSelected) {
        bg = const Color(0xFF7F1D1D);
        border = const Color(0xFFF87171);
        badgeBg = const Color(0xFFEF4444);
        badgeFg = Colors.white;
        trailingIcon = Icons.cancel_rounded;
      } else {
        bg = const Color(0xFF0F172A).withValues(alpha: 0.65);
        border = Colors.white.withValues(alpha: 0.08);
      }
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: _roundResolved ? null : () => _onTapAnswerOption(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(
            horizontal: 14,
            vertical: isCompact ? 13 : 16,
          ),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: border,
              width: _roundResolved && (isCorrectOption || isSelected)
                  ? 2.2
                  : 1.4,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  letter,
                  style: TextStyle(
                    color: badgeFg,
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isCompact ? 15.5 : 17,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 8),
                Icon(
                  trailingIcon,
                  color: Colors.white,
                  size: 22,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================================================
  // VIEW 5: VICTORY / RESULTS PODIUM
  // ==========================================================================
  Widget _buildPodiumView() {
    final rival = _rival!;
    final winnerSkin = _playerWonMatch ? _playerSkin : rival.skin;
    final winnerName = _playerWonMatch ? _cleanPlayerName : rival.name;
    final winnerClass =
        _playerWonMatch ? _cleanPlayerClass : rival.studentClass;
    final winnerBadges = _playerWonMatch ? _playerBadges : rival.badges;
    final accent =
        _playerWonMatch ? const Color(0xFFFACC15) : const Color(0xFFEF4444);

    final playerAvgLabel = _playerResponseTimesMs.isEmpty
        ? '--'
        : '${(_averageMs(_playerResponseTimesMs) / 1000.0).toStringAsFixed(2)}s';
    final fastestLabel = _playerResponseTimesMs.isEmpty
        ? '--'
        : '${(_playerResponseTimesMs.reduce(math.min) / 1000.0).toStringAsFixed(2)}s';

    final media = MediaQuery.sizeOf(context);
    final isCompact = media.height < 700 || media.width < 390;

    return Container(
      key: const ValueKey('pvp_podium'),
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(0, -0.35),
          radius: 1.15,
          colors: [
            _playerWonMatch
                ? const Color(0xFF422006)
                : const Color(0xFF450A0A),
            widget.backgroundColor,
            const Color(0xFF04060B),
          ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          IgnorePointer(
            child: AnimatedBuilder(
              animation: _ambientCtrl,
              builder: (context, _) => CustomPaint(
                painter: _PodiumSpotlightPainter(
                  t: _ambientCtrl.value,
                  accent: accent,
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    16,
                    isCompact ? 10 : 16,
                    16,
                    20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Crown / Result Banner
                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: accent, width: 1.6),
                          ),
                          child: Text(
                            _playerWonMatch
                                ? (_decidedBySpeedTiebreaker
                                    ? '⚡ SPEED TIEBREAKER VICTORY!'
                                    : '👑 VICTORY • SPEED CHAMPION!')
                                : (_decidedBySpeedTiebreaker
                                    ? '⏱️ SPEED TIEBREAKER DEFEAT'
                                    : '⚔️ DUEL COMPLETE • RIVAL WINS'),
                            style: TextStyle(
                              color: _playerWonMatch
                                  ? const Color(0xFFFEF08A)
                                  : const Color(0xFFFCA5A5),
                              fontSize: 11.5,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.3,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Winner's Full-Body Standing LivingAvatarMotionView Pedestal
                      Container(
                        height: isCompact ? 275 : 340,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: accent, width: 2.2),
                          boxShadow: [
                            BoxShadow(
                              color: accent.withValues(alpha: 0.34),
                              blurRadius: 28,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              LivingAvatarMotionView(
                                assetPath: winnerSkin.assetPath,
                                accent: accent,
                                animate: true,
                              ),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.black.withValues(alpha: 0.3),
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: 0.90),
                                    ],
                                    stops: const [0.0, 0.45, 1.0],
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 12,
                                right: 12,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.65),
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(color: accent),
                                  ),
                                  child: Text(
                                    'WINNER • $_playerScore — $_rivalScore',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 0.8,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 16,
                                right: 16,
                                bottom: 14,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            winnerName,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 22,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                          Text(
                                            '$winnerClass • ${winnerSkin.name}',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Color(0xFFE2E8F0),
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: winnerBadges.take(3).map((s) {
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(left: 5),
                                          child: AnimatedBadgeEmblemWidget(
                                            badge: s.badge,
                                            unlocked: s.unlocked,
                                            size: isCompact ? 38 : 44,
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Match Stats Grid
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF111827).withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.14),
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                _buildPodiumStatTile(
                                  label: 'ROUNDS WON',
                                  value: '$_playerScore / $_kTotalDuelRounds',
                                  accent: const Color(0xFF38BDF8),
                                ),
                                const SizedBox(width: 8),
                                _buildPodiumStatTile(
                                  label: 'AVG SPEED',
                                  value: playerAvgLabel,
                                  accent: const Color(0xFFFACC15),
                                ),
                                const SizedBox(width: 8),
                                _buildPodiumStatTile(
                                  label: 'FASTEST TAP',
                                  value: fastestLabel,
                                  accent: const Color(0xFF4ADE80),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 9,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    const Color(0xFF1E3A8A)
                                        .withValues(alpha: 0.55),
                                    const Color(0xFF581C87)
                                        .withValues(alpha: 0.55),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFFFACC15)
                                      .withValues(alpha: 0.55),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.emoji_events_rounded,
                                    color: Color(0xFFFDE047),
                                    size: 19,
                                  ),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: Text(
                                      'REWARD EARNED:  +$_earnedPoints PTS  •  +$_earnedStars ★  •  $_playerCorrectCount/$_kTotalDuelRounds RIGHT',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 0.4,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => Navigator.of(context).pop(),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: BorderSide(
                                  color: Colors.white.withValues(alpha: 0.28),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              icon: const Icon(Icons.check_rounded, size: 19),
                              label: const Text(
                                'DONE',
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: FilledButton.icon(
                              onPressed: _startNewDuelFlow,
                              style: FilledButton.styleFrom(
                                backgroundColor: const Color(0xFFDC2626),
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              icon: const Icon(Icons.flash_on_rounded, size: 20),
                              label: const Text(
                                'PLAY AGAIN',
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.9,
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
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPodiumStatTile({
    required String label,
    required String value,
    required Color accent,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF0B1120),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: accent.withValues(alpha: 0.35)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 9,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: TextStyle(
                  color: accent,
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// CUSTOM PAINTERS — RADAR, LIGHTNING VS CLASH, AND VICTORY PODIUM SPOTLIGHT
// ============================================================================

class _MatchmakingRadarPainter extends CustomPainter {
  final double t;
  final bool locked;

  const _MatchmakingRadarPainter({
    required this.t,
    required this.locked,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxR = size.width * 0.5;
    final color = locked ? const Color(0xFF4ADE80) : const Color(0xFF38BDF8);

    // Expanding pulse rings
    for (int i = 0; i < 2; i++) {
      final phase = (t + i * 0.5) % 1.0;
      final r = maxR * (0.45 + phase * 0.65);
      final alpha = ((1.0 - phase) * 0.65).clamp(0.0, 1.0);
      final ringPaint = Paint()
        ..color = color.withValues(alpha: alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0;
      canvas.drawCircle(center, r, ringPaint);
    }

    // Core medallion
    final fillPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withValues(alpha: 0.35),
          const Color(0xFF0F172A),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: maxR * 0.72));
    canvas.drawCircle(center, maxR * 0.72, fillPaint);

    // Spinning arc
    final arcPaint = Paint()
      ..color = locked ? const Color(0xFFFDE047) : color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;
    final arcRect = Rect.fromCircle(center: center, radius: maxR * 0.72);
    final angle = t * 2 * math.pi;
    canvas.drawArc(arcRect, angle, math.pi * 0.65, false, arcPaint);
    canvas.drawArc(arcRect, angle + math.pi, math.pi * 0.65, false, arcPaint);
  }

  @override
  bool shouldRepaint(covariant _MatchmakingRadarPainter oldDelegate) =>
      oldDelegate.t != t || oldDelegate.locked != locked;
}

class _LightningClashPainter extends CustomPainter {
  final double t;
  final double intensity;

  const _LightningClashPainter({
    required this.t,
    required this.intensity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final midX = size.width / 2;
    const segments = 14;
    final path = Path()..moveTo(midX, 0);

    for (int i = 1; i < segments; i++) {
      final y = (size.height / segments) * i;
      final jitter = math.sin((i * 2.1) + t * 6 * math.pi) * 14.0 * intensity;
      path.lineTo(midX + jitter, y);
    }
    path.lineTo(midX, size.height);

    // Outer electric gold-crimson glow
    final glowPaint = Paint()
      ..color = const Color(0xFFFACC15).withValues(alpha: 0.55 * intensity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeJoin = StrokeJoin.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
    canvas.drawPath(path, glowPaint);

    // Bright white-hot lightning core
    final corePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.95 * intensity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.8
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(path, corePaint);

    // Radiating center energy sparks
    final center = Offset(midX, size.height / 2);
    final sparkPaint = Paint()
      ..color = const Color(0xFFFEF08A).withValues(alpha: 0.85 * intensity)
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 8; i++) {
      final a = (i * math.pi / 4) + t * math.pi;
      const inner = 48.0;
      final outer = 68.0 + 14.0 * math.sin(t * 4 * math.pi + i);
      canvas.drawLine(
        Offset(
          center.dx + math.cos(a) * inner,
          center.dy + math.sin(a) * inner,
        ),
        Offset(
          center.dx + math.cos(a) * outer,
          center.dy + math.sin(a) * outer,
        ),
        sparkPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _LightningClashPainter oldDelegate) =>
      oldDelegate.t != t || oldDelegate.intensity != intensity;
}

class _PodiumSpotlightPainter extends CustomPainter {
  final double t;
  final Color accent;

  const _PodiumSpotlightPainter({
    required this.t,
    required this.accent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Diagonal stage spotlight beams
    final leftBeam = Path()
      ..moveTo(size.width * 0.1, 0)
      ..lineTo(size.width * 0.58, size.height * 0.72)
      ..lineTo(size.width * 0.28, size.height * 0.72)
      ..close();
    final rightBeam = Path()
      ..moveTo(size.width * 0.9, 0)
      ..lineTo(size.width * 0.72, size.height * 0.72)
      ..lineTo(size.width * 0.42, size.height * 0.72)
      ..close();

    final beamPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          accent.withValues(alpha: 0.16),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height * 0.75));
    canvas.drawPath(leftBeam, beamPaint);
    canvas.drawPath(rightBeam, beamPaint);

    // Rising celebration embers
    for (int i = 0; i < 18; i++) {
      final seed = (i * 0.197) % 1.0;
      final phase = (t + seed) % 1.0;
      final x = size.width * (0.06 + ((i * 0.618) % 0.88));
      final y = size.height * (0.95 - phase * 0.85);
      final alpha = (math.sin(phase * math.pi) * 0.7).clamp(0.0, 1.0);
      final dotPaint = Paint()..color = accent.withValues(alpha: alpha);
      canvas.drawCircle(Offset(x, y), 2.0 + (i % 3), dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _PodiumSpotlightPainter oldDelegate) =>
      oldDelegate.t != t || oldDelegate.accent != accent;
}
