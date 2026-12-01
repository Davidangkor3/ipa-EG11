import 'dart:async';
import '../utils/io_compat.dart';
import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/liquid_glass_ui.dart';

import '../book_content_seed.dart';
import '../data/vocab_khmer_glossary.dart';
import '../main.dart' show playAppSoundEffect, speakWordAloud;
import '../models/vocab_models.dart';

// ============================================================================
// 1. STUDENT CUSTOM AVATAR PRESETS (12 Fun Character Avatars)
// ============================================================================
class StudentAvatarPreset {
  final String emoji;
  final String label;
  final Color color;

  const StudentAvatarPreset({
    required this.emoji,
    required this.label,
    required this.color,
  });

  Color get accentColor => color;
  String get fullLabel => '$emoji $label';
}

const List<StudentAvatarPreset> kStudentAvatarPresets = [
  StudentAvatarPreset(
    emoji: '🦊',
    label: 'Fox',
    color: Color(0xFFEA580C),
  ),
  StudentAvatarPreset(
    emoji: '🦉',
    label: 'Owl',
    color: Color(0xFF7C3AED),
  ),
  StudentAvatarPreset(
    emoji: '🦁',
    label: 'Lion',
    color: Color(0xFFD97706),
  ),
  StudentAvatarPreset(
    emoji: '🐼',
    label: 'Panda',
    color: Color(0xFF0D9488),
  ),
  StudentAvatarPreset(
    emoji: '🐨',
    label: 'Koala',
    color: Color(0xFF475569),
  ),
  StudentAvatarPreset(
    emoji: '🐯',
    label: 'Tiger',
    color: Color(0xFFDC2626),
  ),
  StudentAvatarPreset(
    emoji: '🚀',
    label: 'Rocket',
    color: Color(0xFF2563EB),
  ),
  StudentAvatarPreset(
    emoji: '⭐',
    label: 'Star',
    color: Color(0xFFEAB308),
  ),
  StudentAvatarPreset(
    emoji: '🎓',
    label: 'Scholar',
    color: Color(0xFF4F46E5),
  ),
  StudentAvatarPreset(
    emoji: '🐝',
    label: 'Bee',
    color: Color(0xFFCA8A04),
  ),
  StudentAvatarPreset(
    emoji: '🦋',
    label: 'Butterfly',
    color: Color(0xFFDB2777),
  ),
  StudentAvatarPreset(
    emoji: '🏆',
    label: 'Champ',
    color: Color(0xFF16A34A),
  ),
];

/// Returns the accent color for a given avatar emoji, or a default indigo shade.
Color avatarColorForEmoji(String emoji) {
  for (final preset in kStudentAvatarPresets) {
    if (preset.emoji == emoji.trim()) {
      return preset.color;
    }
  }
  return const Color(0xFF4F46E5);
}

// ============================================================================
// 2. COLLECTIBLE MILESTONE BADGES & DIGITAL STICKERS (8 Badges)
// ============================================================================
class MilestoneBadgeDefinition {
  final String id;
  final String title;
  final String emoji;
  final String description;
  final Color color;

  const MilestoneBadgeDefinition({
    required this.id,
    required this.title,
    required this.emoji,
    required this.description,
    required this.color,
  });

  Color get accentColor => color;
}

const List<MilestoneBadgeDefinition> kMilestoneBadgeDefinitions = [
  MilestoneBadgeDefinition(
    id: 'streak_3',
    title: '7-Day Streak',
    emoji: '🔥',
    description: 'Study 7 days in a row',
    color: Color(0xFFEA580C),
  ),
  MilestoneBadgeDefinition(
    id: 'streak_14',
    title: '14-Day Blaze',
    emoji: '🔥',
    description: 'Study 14 days in a row',
    color: Color(0xFFF97316),
  ),
  MilestoneBadgeDefinition(
    id: 'streak_30',
    title: '30-Day Inferno',
    emoji: '🔥',
    description: 'Study 1 full month straight',
    color: Color(0xFFDC2626),
  ),
  MilestoneBadgeDefinition(
    id: 'pts_250',
    title: 'Rising Star',
    emoji: '⭐',
    description: 'Reach 250 pts',
    color: Color(0xFFEAB308),
  ),
  MilestoneBadgeDefinition(
    id: 'pts_500',
    title: 'Bronze Medal',
    emoji: '🥉',
    description: 'Reach 500 pts',
    color: Color(0xFF2563EB),
  ),
  MilestoneBadgeDefinition(
    id: 'pts_1000',
    title: 'Gold Champion',
    emoji: '👑',
    description: 'Reach 1,000 pts',
    color: Color(0xFF7C3AED),
  ),
  MilestoneBadgeDefinition(
    id: 'quiz_ace',
    title: 'Quiz Ace',
    emoji: '🎯',
    description: 'Score 80%+ on a quiz',
    color: Color(0xFFDB2777),
  ),
  MilestoneBadgeDefinition(
    id: 'homework_hero',
    title: 'Homework Star',
    emoji: '📝',
    description: 'Submit 5 homeworks',
    color: Color(0xFF4F46E5),
  ),
  MilestoneBadgeDefinition(
    id: 'homework_iron_3m',
    title: '3-Month Iron HW',
    emoji: '⚡',
    description: '0 missed homeworks (3 months)',
    color: Color(0xFFD97706),
  ),
  MilestoneBadgeDefinition(
    id: 'star_collector',
    title: 'Star Collector',
    emoji: '🌟',
    description: 'Collect 50 Stars',
    color: Color(0xFFF59E0B),
  ),
  MilestoneBadgeDefinition(
    id: 'diamond_hunter',
    title: 'Diamond Scholar',
    emoji: '💎',
    description: 'Earn 3 Diamonds',
    color: Color(0xFF0284C7),
  ),
  MilestoneBadgeDefinition(
    id: 'grand_legend',
    title: 'Grade 11 Legend',
    emoji: '🏆',
    description: 'Reach 2,500 pts',
    color: Color(0xFFB45309),
  ),
  MilestoneBadgeDefinition(
    id: 'perfect_streak_5',
    title: 'Flawless 5×',
    emoji: '🎯',
    description: '5× 1st-try 100% streak',
    color: Color(0xFF0EA5E9),
  ),
  MilestoneBadgeDefinition(
    id: 'perfect_streak_10',
    title: 'Flawless 10×',
    emoji: '🪽',
    description: '10× 1st-try 100% streak',
    color: Color(0xFFF59E0B),
  ),
  MilestoneBadgeDefinition(
    id: 'perfect_streak_15',
    title: 'Flawless 15×',
    emoji: '👑',
    description: '15× 1st-try 100% streak',
    color: Color(0xFFEF4444),
  ),
  MilestoneBadgeDefinition(
    id: 'top_of_month',
    title: 'Top of Month',
    emoji: '👑',
    description: 'Live #1 Gold Crown (Month)',
    color: Color(0xFFF59E0B),
  ),
  MilestoneBadgeDefinition(
    id: 'top_student_week',
    title: 'Top of Week',
    emoji: '🥈',
    description: 'Live #1 Silver Crown (Week)',
    color: Color(0xFF94A3B8),
  ),
  MilestoneBadgeDefinition(
    id: 'best_reader',
    title: 'Best Reader',
    emoji: '📖',
    description: 'Live #1 Read Aloud rank',
    color: Color(0xFF0EA5E9),
  ),
  MilestoneBadgeDefinition(
    id: 'top_gamer',
    title: 'Top Gamer',
    emoji: '🎮',
    description: 'Live #1 Game score',
    color: Color(0xFF8B5CF6),
  ),
  MilestoneBadgeDefinition(
    id: 'top_tester',
    title: 'Top Tester',
    emoji: '📝',
    description: 'Live #1 Test score',
    color: Color(0xFF10B981),
  ),
];

/// Live King-of-the-Hill crown badge IDs that dynamically transfer to whoever
/// holds #1 in the class (and automatically remove if a classmate passes them!).
const Set<String> kDynamicLeaderCrownBadgeIds = {
  'top_of_month',
  'top_student_week',
  'best_reader',
  'top_gamer',
  'top_tester',
};

/// Maps each milestone badge ID to its photorealistic 3D emblem asset path.
String badgeAssetPathForId(String badgeId) {
  final clean = badgeId.trim();
  if (clean.isEmpty) return '';
  if (clean == 'streak_14' || clean == 'streak_30') {
    return 'assets/badges/badge_streak_3.jpg';
  }
  if (clean == 'homework_iron_3m') {
    return 'assets/badges/badge_streak_7.jpg';
  }
  return 'assets/badges/badge_$clean.jpg';
}

/// Returns fire evolution tier for streak badges: 1 (7d), 2 (14d stronger blaze), 3 (30d enormous inferno), else 0.
int fireStreakTierForBadgeId(String badgeId) {
  switch (badgeId.trim()) {
    case 'streak_3':
      return 1;
    case 'streak_14':
      return 2;
    case 'streak_30':
      return 3;
    default:
      return 0;
  }
}

/// Returns 1 (5×), 2 (10×), or 3 (15×) for evolving first-attempt perfection badges, else 0.
int perfectStreakTierForBadgeId(String badgeId) {
  switch (badgeId.trim()) {
    case 'perfect_streak_5':
      return 1;
    case 'perfect_streak_10':
      return 2;
    case 'perfect_streak_15':
      return 3;
    default:
      return 0;
  }
}

/// Live 60fps animated evolving crest badge (like an animated Apex Legends streak badge!).
/// All three tiers (5, 10, 15) share the same Diamond Crest silhouette and escalate visually:
/// - Tier 1 (5): Cyan crystal shield + flying energy arrow strike + metallic sheen
/// - Tier 2 (10): Same crest + twin animated golden wings + dual cross-arrows + glowing "10"
/// - Tier 3 (15): Same crest + royal crown spikes + rotating crimson-gold halo + fiery "15"
class EvolvingPerfectStreakBadgeWidget extends StatefulWidget {
  final int tier; // 1 = 5x, 2 = 10x, 3 = 15x
  final double size;
  final bool locked;

  const EvolvingPerfectStreakBadgeWidget({
    super.key,
    required this.tier,
    this.size = 64,
    this.locked = false,
  });

  @override
  State<EvolvingPerfectStreakBadgeWidget> createState() =>
      _EvolvingPerfectStreakBadgeWidgetState();
}

class _EvolvingPerfectStreakBadgeWidgetState
    extends State<EvolvingPerfectStreakBadgeWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: Duration(
        milliseconds: widget.tier >= 3 ? 2100 : (widget.tier == 2 ? 2500 : 2800),
      ),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final streakNum = widget.tier >= 3 ? '15' : (widget.tier == 2 ? '10' : '5');
    final badgeId = widget.tier >= 3
        ? 'perfect_streak_15'
        : (widget.tier == 2 ? 'perfect_streak_10' : 'perfect_streak_5');
    final accent = widget.tier >= 3
        ? const Color(0xFFEF4444)
        : (widget.tier == 2
            ? const Color(0xFFF59E0B)
            : const Color(0xFF38BDF8));
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, _) {
          final t = widget.locked ? 0.0 : _ctrl.value;
          final pulse = widget.locked ? 1.0 : (1.0 + 0.035 * sin(t * 2 * pi));
          return Transform.scale(
            scale: pulse,
            child: Stack(
              fit: StackFit.expand,
              alignment: Alignment.center,
              children: [
                // Photorealistic 3D crest when asset is bundled, else procedural shield fallback.
                ClipOval(
                  child: Image.asset(
                    badgeAssetPathForId(badgeId),
                    width: widget.size,
                    height: widget.size,
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.high,
                    errorBuilder: (_, __, ___) => CustomPaint(
                      painter: _EvolvingStreakBadgePainter(
                        tier: widget.tier,
                        t: t,
                        locked: widget.locked,
                      ),
                    ),
                  ),
                ),
                // Live 60fps flying energy arrow + impact shockwave + specular sheen overlay!
                if (!widget.locked)
                  IgnorePointer(
                    child: ClipOval(
                      child: CustomPaint(
                        painter: _PhotorealisticBadgeSheenPainter(
                          t: t,
                          accent: accent,
                          showArrowStrike: true,
                        ),
                      ),
                    ),
                  ),
                Center(
                  child: Text(
                    streakNum,
                    style: TextStyle(
                      fontSize: widget.size * 0.31,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: -0.5,
                      shadows: [
                        Shadow(color: accent, blurRadius: 10),
                        const Shadow(
                          color: Colors.black,
                          offset: Offset(0, 1.8),
                          blurRadius: 4,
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
    );
  }
}

class _EvolvingStreakBadgePainter extends CustomPainter {
  final int tier;
  final double t;
  final bool locked;

  const _EvolvingStreakBadgePainter({
    required this.tier,
    required this.t,
    required this.locked,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width * 0.34;
    // Full vibrant color even when locked — locked simply stays STATIC (not moving)!
    final primary = tier >= 3
        ? const Color(0xFFEF4444)
        : (tier == 2 ? const Color(0xFFF59E0B) : const Color(0xFF38BDF8));
    final secondary = tier >= 3
        ? const Color(0xFFFACC15)
        : (tier == 2 ? const Color(0xFFFDE047) : const Color(0xFFBAE6FD));

    // 1. Tier 3 (15×): Rotating Mythic Halo Ring + Fiery Aura (static ring when locked)
    if (tier >= 3) {
      final auraPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFEF4444).withValues(
              alpha: locked ? 0.34 : (0.45 + 0.15 * sin(t * 2 * pi)),
            ),
            const Color(0xFFF59E0B).withValues(alpha: 0.14),
            Colors.transparent,
          ],
        ).createShader(Rect.fromCircle(center: c, radius: size.width * 0.50));
      canvas.drawCircle(c, size.width * 0.50, auraPaint);

      final haloPaint = Paint()
        ..color = secondary.withValues(alpha: locked ? 0.65 : 0.85)
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.width * 0.032
        ..strokeCap = StrokeCap.round;
      final haloRect = Rect.fromCircle(center: c, radius: size.width * 0.44);
      final spin = locked ? 0.4 : t * 2 * pi;
      canvas.drawArc(haloRect, spin, pi * 0.55, false, haloPaint);
      canvas.drawArc(haloRect, spin + pi, pi * 0.55, false, haloPaint);
    }

    // 2. Tier 2 (10×) & Tier 3 (15×): Golden Wings Flanking the Crest (pulsing when unlocked, static when locked!)
    if (tier >= 2) {
      final flap = locked ? 1.0 : (1.0 + 0.08 * sin(t * 2 * pi));
      final wingPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [secondary, primary],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
        ..style = PaintingStyle.fill;

      for (final dir in [-1.0, 1.0]) {
        final wing = Path()
          ..moveTo(c.dx + dir * r * 0.65, c.dy - r * 0.15)
          ..lineTo(c.dx + dir * r * 1.42 * flap, c.dy - r * 0.72 * flap)
          ..lineTo(c.dx + dir * r * 1.24 * flap, c.dy + r * 0.05)
          ..lineTo(c.dx + dir * r * 1.32 * flap, c.dy + r * 0.32)
          ..lineTo(c.dx + dir * r * 0.58, c.dy + r * 0.48)
          ..close();
        canvas.drawPath(wing, wingPaint);
      }
    }

    // 3. Tier 3 (15×): Royal Golden Crown Spikes Atop the Crest!
    if (tier >= 3) {
      final crown = Path()
        ..moveTo(c.dx - r * 0.56, c.dy - r * 0.80)
        ..lineTo(c.dx - r * 0.42, c.dy - r * 1.32)
        ..lineTo(c.dx - r * 0.16, c.dy - r * 0.98)
        ..lineTo(c.dx, c.dy - r * 1.44)
        ..lineTo(c.dx + r * 0.16, c.dy - r * 0.98)
        ..lineTo(c.dx + r * 0.42, c.dy - r * 1.32)
        ..lineTo(c.dx + r * 0.56, c.dy - r * 0.80)
        ..close();
      final crownPaint = Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFEF08A), Color(0xFFF59E0B)],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
      canvas.drawPath(crown, crownPaint);
    }

    // 4. Shared Core Diamond Shield Silhouette (Full Color in Both Unlocked & Locked!)
    final shield = Path()
      ..moveTo(c.dx, c.dy - r * 1.05)
      ..lineTo(c.dx + r * 0.95, c.dy - r * 0.25)
      ..lineTo(c.dx + r * 0.65, c.dy + r * 0.78)
      ..lineTo(c.dx, c.dy + r * 1.12)
      ..lineTo(c.dx - r * 0.65, c.dy + r * 0.78)
      ..lineTo(c.dx - r * 0.95, c.dy - r * 0.25)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          primary.withValues(alpha: 0.48),
          const Color(0xFF0F172A),
          primary.withValues(alpha: 0.26),
        ],
      ).createShader(Rect.fromCircle(center: c, radius: r * 1.2));
    canvas.drawPath(shield, fillPaint);

    final borderPaint = Paint()
      ..color = secondary
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * (tier >= 3 ? 0.048 : (tier == 2 ? 0.042 : 0.036));
    canvas.drawPath(shield, borderPaint);

    if (locked) return;

    // 5. Flying Energy Arrow(s) Coming In From Off-Edge + Impact Shockwave Pulse!
    // Arrow enters cleanly during t in [0.0..0.42], flashes impact at [0.42..0.68], sweeps shimmer [0.68..1.0]
    final arrowPhase = (t / 0.44).clamp(0.0, 1.0);
    final impactPhase = ((t - 0.42) / 0.34).clamp(0.0, 1.0);

    void drawIncomingArrow(Offset start, Offset tipTarget, Color color) {
      final tip = Offset.lerp(start, tipTarget, Curves.easeOutCubic.transform(arrowPhase))!;
      final tail = Offset.lerp(start, tip, 0.45)!;
      final shaftPaint = Paint()
        ..color = color.withValues(alpha: 1.0 - impactPhase * 0.65)
        ..strokeWidth = size.width * 0.045
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(tail, tip, shaftPaint);
      // Glowing arrow tip spark
      final tipPaint = Paint()
        ..color = Colors.white.withValues(alpha: (1.0 - impactPhase * 0.8).clamp(0.0, 1.0));
      canvas.drawCircle(tip, size.width * 0.055, tipPaint);
    }

    // Tier 1 (5×): 1 crisp cyan arrow streaking from top-left into the crest
    drawIncomingArrow(
      Offset(size.width * 0.04, size.height * 0.06),
      Offset(c.dx - r * 0.32, c.dy - r * 0.28),
      secondary,
    );
    // Tier 2 (10×) & Tier 3 (15×): Second arrow cross-strikes from top-right!
    if (tier >= 2) {
      drawIncomingArrow(
        Offset(size.width * 0.96, size.height * 0.06),
        Offset(c.dx + r * 0.32, c.dy - r * 0.28),
        primary,
      );
    }

    // Impact shockwave ring + sparks right as the arrow strikes!
    if (impactPhase > 0.0 && impactPhase < 1.0) {
      final ringPaint = Paint()
        ..color = secondary.withValues(alpha: (1.0 - impactPhase) * 0.85)
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.width * 0.032;
      canvas.drawCircle(c, r * (0.45 + impactPhase * 0.95), ringPaint);

      final sparkPaint = Paint()
        ..color = Colors.white.withValues(alpha: (1.0 - impactPhase) * 0.95);
      final sparkCount = tier >= 3 ? 8 : (tier == 2 ? 6 : 4);
      for (int i = 0; i < sparkCount; i++) {
        final angle = (2 * pi * i / sparkCount) + t * 2.0;
        final dist = r * (0.55 + impactPhase * 0.72);
        canvas.drawCircle(
          Offset(c.dx + cos(angle) * dist, c.dy + sin(angle) * dist),
          size.width * 0.026,
          sparkPaint,
        );
      }
    }

    // 6. Diagonal Metallic Sheen Sweeping Across Shield
    canvas.save();
    canvas.clipPath(shield);
    final sheenX = -size.width * 0.5 + t * size.width * 2.0;
    final sheenPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.transparent,
          Colors.white.withValues(alpha: 0.32),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(sheenX, 0, size.width * 0.35, size.height));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), sheenPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _EvolvingStreakBadgePainter oldDelegate) =>
      oldDelegate.t != t ||
      oldDelegate.tier != tier ||
      oldDelegate.locked != locked;
}

/// Renders ANY badge in full vibrant color:
/// - Unlocked: smooth 60fps living animation (floating glow, pulse & shimmer — or arrow-impact crest for 5x/10x/15x!)
/// - Locked: full color, completely STATIC (not moving), with a tiny corner padlock.
class AnimatedBadgeEmblemWidget extends StatefulWidget {
  final MilestoneBadgeDefinition badge;
  final bool unlocked;
  final double size;

  const AnimatedBadgeEmblemWidget({
    super.key,
    required this.badge,
    required this.unlocked,
    this.size = 58,
  });

  @override
  State<AnimatedBadgeEmblemWidget> createState() =>
      _AnimatedBadgeEmblemWidgetState();
}

class _AnimatedBadgeEmblemWidgetState extends State<AnimatedBadgeEmblemWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
    if (widget.unlocked) _ctrl.repeat();
  }

  @override
  void didUpdateWidget(covariant AnimatedBadgeEmblemWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.unlocked && !_ctrl.isAnimating) {
      _ctrl.repeat();
    } else if (!widget.unlocked && _ctrl.isAnimating) {
      _ctrl.stop();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final streakTier = perfectStreakTierForBadgeId(widget.badge.id);
    final fireTier = fireStreakTierForBadgeId(widget.badge.id);
    final isStrongBlaze = fireTier >= 2;
    final isEnormousInferno = fireTier >= 3;
    final assetPath = badgeAssetPathForId(widget.badge.id);
    final Widget core = streakTier > 0
        ? EvolvingPerfectStreakBadgeWidget(
            tier: streakTier,
            size: widget.size,
            locked: !widget.unlocked,
          )
        : AnimatedBuilder(
            animation: _ctrl,
            builder: (context, child) {
              final v = widget.unlocked ? _ctrl.value : 0.0;
              final dy = widget.unlocked
                  ? sin(v * 2 * pi) *
                      (isEnormousInferno ? 3.2 : (isStrongBlaze ? 2.7 : 2.2))
                  : 0.0;
              final scale = widget.unlocked
                  ? 1.0 +
                      (isEnormousInferno
                              ? 0.08
                              : (isStrongBlaze ? 0.06 : 0.045)) *
                          sin(v * 2 * pi)
                  : 1.0;
              return Transform.translate(
                offset: Offset(0, dy),
                child: Transform.scale(
                  scale: scale,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      // Outer enormous roaring flame tongues for 30-Day Inferno (1 Month!)
                      if (isEnormousInferno)
                        Positioned(
                          left: -widget.size * 0.14,
                          right: -widget.size * 0.14,
                          top: -widget.size * 0.22,
                          bottom: -widget.size * 0.10,
                          child: IgnorePointer(
                            child: CustomPaint(
                              painter: _EnormousOuterInfernoPainter(
                                t: widget.unlocked ? v : 0.25,
                                animated: widget.unlocked,
                              ),
                            ),
                          ),
                        ),
                      Container(
                        width: widget.size,
                        height: widget.size,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              widget.badge.color.withValues(alpha: 0.34),
                              const Color(0xFF070B14),
                            ],
                          ),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isEnormousInferno
                                ? const Color(0xFFFEF08A)
                                : (isStrongBlaze
                                    ? const Color(0xFFFACC15)
                                    : widget.badge.color
                                        .withValues(alpha: 0.92)),
                            width: isEnormousInferno
                                ? 3.2
                                : (isStrongBlaze ? 2.6 : 2.0),
                          ),
                          boxShadow: widget.unlocked
                              ? [
                                  BoxShadow(
                                    color: (isEnormousInferno
                                            ? const Color(0xFFFF2A00)
                                            : (isStrongBlaze
                                                ? const Color(0xFFFF5722)
                                                : widget.badge.color))
                                        .withValues(
                                      alpha: (isEnormousInferno
                                              ? 0.80
                                              : (isStrongBlaze ? 0.62 : 0.40)) +
                                          0.18 * sin(v * 2 * pi),
                                    ),
                                    blurRadius: isEnormousInferno
                                        ? 28
                                        : (isStrongBlaze ? 20 : 14),
                                    spreadRadius: isEnormousInferno
                                        ? 4.0
                                        : (isStrongBlaze ? 2.0 : 0),
                                  ),
                                  if (isStrongBlaze)
                                    BoxShadow(
                                      color: const Color(0xFFFACC15).withValues(
                                        alpha: (isEnormousInferno ? 0.65 : 0.42) +
                                            0.22 * cos(v * 2 * pi),
                                      ),
                                      blurRadius: isEnormousInferno ? 18 : 12,
                                    ),
                                ]
                              : (isStrongBlaze
                                  ? [
                                      BoxShadow(
                                        color: (isEnormousInferno
                                                ? const Color(0xFFFF2A00)
                                                : const Color(0xFFFF5722))
                                            .withValues(
                                          alpha: isEnormousInferno ? 0.55 : 0.35,
                                        ),
                                        blurRadius:
                                            isEnormousInferno ? 18 : 12,
                                      ),
                                    ]
                                  : null),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          fit: StackFit.expand,
                          alignment: Alignment.center,
                          children: [
                            if (assetPath.isNotEmpty)
                              ColorFiltered(
                                colorFilter: isEnormousInferno
                                    ? const ColorFilter.matrix(<double>[
                                        1.42, 0.14, 0.0, 0.0, 24.0,
                                        0.08, 1.22, 0.0, 0.0, 12.0,
                                        0.0, 0.0, 0.85, 0.0, 0.0,
                                        0.0, 0.0, 0.0, 1.0, 0.0,
                                      ])
                                    : (isStrongBlaze
                                        ? const ColorFilter.matrix(<double>[
                                            1.24, 0.08, 0.0, 0.0, 14.0,
                                            0.04, 1.12, 0.0, 0.0, 6.0,
                                            0.0, 0.0, 0.92, 0.0, 0.0,
                                            0.0, 0.0, 0.0, 1.0, 0.0,
                                          ])
                                        : const ColorFilter.mode(
                                            Colors.transparent,
                                            BlendMode.dst,
                                          )),
                                child: Image.asset(
                                  assetPath,
                                  fit: BoxFit.cover,
                                  filterQuality: FilterQuality.high,
                                  errorBuilder: (_, __, ___) => Center(
                                    child: Text(
                                      widget.badge.emoji,
                                      style: TextStyle(
                                          fontSize: widget.size * 0.48),
                                    ),
                                  ),
                                ),
                              )
                            else
                              Center(
                                child: Text(
                                  widget.badge.emoji,
                                  style:
                                      TextStyle(fontSize: widget.size * 0.48),
                                ),
                              ),
                            if (widget.unlocked || isStrongBlaze)
                              IgnorePointer(
                                child: CustomPaint(
                                  painter: _PhotorealisticBadgeSheenPainter(
                                    t: v,
                                    accent: widget.badge.color,
                                    showArrowStrike: false,
                                    fireIntensity:
                                        fireTier >= 2 ? fireTier : 0,
                                  ),
                                ),
                              ),
                            if (fireTier > 0)
                              Positioned(
                                bottom: widget.size * 0.04,
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: widget.size * 0.10,
                                    vertical: widget.size * 0.018,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: isEnormousInferno
                                          ? const [
                                              Color(0xFF991B1B),
                                              Color(0xFFEF4444),
                                              Color(0xFFFACC15),
                                            ]
                                          : (isStrongBlaze
                                              ? const [
                                                  Color(0xFFDC2626),
                                                  Color(0xFFF59E0B),
                                                ]
                                              : const [
                                                  Color(0xFF9A3412),
                                                  Color(0xFFEA580C),
                                                ]),
                                    ),
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: const Color(0xFFFEF08A),
                                      width: isEnormousInferno ? 1.3 : 0.9,
                                    ),
                                  ),
                                  child: Text(
                                    fireTier >= 3
                                        ? '30D'
                                        : (fireTier == 2 ? '14D' : '7D'),
                                    style: TextStyle(
                                      fontSize: (widget.size * 0.15)
                                          .clamp(8.0, 21.0),
                                      fontWeight: FontWeight.w900,
                                      color: Colors.white,
                                      height: 1.05,
                                    ),
                                  ),
                                ),
                              ),
                            if (widget.badge.id == 'homework_iron_3m')
                              Positioned(
                                bottom: widget.size * 0.04,
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: widget.size * 0.10,
                                    vertical: widget.size * 0.018,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF1D4ED8),
                                        Color(0xFF0EA5E9),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: const Color(0xFFFDE047),
                                      width: 1.2,
                                    ),
                                  ),
                                  child: Text(
                                    '3M ★',
                                    style: TextStyle(
                                      fontSize: (widget.size * 0.145)
                                          .clamp(8.0, 20.0),
                                      fontWeight: FontWeight.w900,
                                      color: Colors.white,
                                      height: 1.05,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          core,
          if (!widget.unlocked)
            Positioned(
              right: -2,
              bottom: -2,
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.8),
                    width: 1.2,
                  ),
                ),
                child: const Icon(
                  Icons.lock_rounded,
                  size: 11,
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Live 60fps specular metallic sweep + energy sparks + optional flying arrow strike
/// rendered cleanly over photorealistic 3D badge emblems when unlocked.
class _PhotorealisticBadgeSheenPainter extends CustomPainter {
  final double t;
  final Color accent;
  final bool showArrowStrike;
  final int fireIntensity; // 0=none, 2=14d strong blaze, 3=30d enormous inferno

  const _PhotorealisticBadgeSheenPainter({
    required this.t,
    required this.accent,
    this.showArrowStrike = false,
    this.fireIntensity = 0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    // 0. Intense blazing fire corona + rising molten embers for 14D Blaze & 30D Inferno!
    if (fireIntensity >= 2) {
      final isInferno = fireIntensity >= 3;
      final heatGlow = Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFFFF7ED).withValues(
              alpha: (isInferno ? 0.34 : 0.20) + 0.16 * sin(t * 2 * pi),
            ),
            (isInferno ? const Color(0xFFFF2A00) : const Color(0xFFFF6B00))
                .withValues(
              alpha: (isInferno ? 0.46 : 0.32) + 0.18 * cos(t * 2 * pi),
            ),
            Colors.transparent,
          ],
          stops: const [0.0, 0.58, 1.0],
        ).createShader(Rect.fromCircle(center: c, radius: size.width * 0.56));
      canvas.drawCircle(c, size.width * 0.56, heatGlow);

      final emberCount = isInferno ? 18 : 10;
      for (int i = 0; i < emberCount; i++) {
        final phase = (t * (isInferno ? 2.6 : 2.0) + i * 0.13) % 1.0;
        final x = size.width * (0.14 + ((i * 0.37) % 0.72)) +
            sin((phase + i) * 2 * pi) * size.width * 0.05;
        final y = size.height * (0.90 - phase * 0.80);
        final alpha = (sin(phase * pi) * 0.96).clamp(0.0, 1.0);
        canvas.drawCircle(
          Offset(x, y),
          size.width * ((isInferno ? 0.028 : 0.022) + (i % 3) * 0.012),
          Paint()
            ..color = (i % 3 == 0
                    ? const Color(0xFFFEF08A)
                    : (i % 3 == 1
                        ? const Color(0xFFFF6B00)
                        : const Color(0xFFFF2A00)))
                .withValues(alpha: alpha)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.8),
        );
      }
    }
    // 1. Diagonal mirror-specular light sweep across real metal/gemstone surfaces
    final sheenX = -size.width * 0.55 + t * size.width * 2.1;
    final sheenPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.transparent,
          Colors.white.withValues(alpha: 0.34),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(sheenX, 0, size.width * 0.38, size.height));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), sheenPaint);

    // 2. Orbiting micro-glint sparks along metallic bevel rim
    for (int i = 0; i < 3; i++) {
      final angle = t * 2 * pi + i * (2 * pi / 3);
      final r = size.width * 0.43;
      final pt = Offset(c.dx + cos(angle) * r, c.dy + sin(angle) * r);
      final alpha = (0.45 + 0.45 * sin((t + i * 0.33) * 2 * pi)).clamp(0.0, 1.0);
      canvas.drawCircle(
        pt,
        size.width * 0.032,
        Paint()
          ..color = Colors.white.withValues(alpha: alpha)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5),
      );
    }

    // 3. Flying energy arrow strike + shockwave for 5x / 10x / 15x perfection crests
    if (showArrowStrike) {
      final arrowProgress = (t * 1.45).clamp(0.0, 1.0);
      final impactPhase = ((t - 0.56) / 0.30).clamp(0.0, 1.0);
      if (arrowProgress < 0.88) {
        final start = Offset(size.width * 0.08, size.height * 0.88);
        final end = Offset(size.width * 0.90, size.height * 0.12);
        final tip = Offset.lerp(start, end, arrowProgress)!;
        final tail =
            Offset.lerp(start, end, (arrowProgress - 0.28).clamp(0.0, 1.0))!;
        canvas.drawLine(
          tail,
          tip,
          Paint()
            ..color = Colors.white.withValues(alpha: 0.92)
            ..strokeWidth = size.width * 0.042
            ..strokeCap = StrokeCap.round
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
        );
      }
      if (impactPhase > 0.0 && impactPhase < 1.0) {
        canvas.drawCircle(
          c,
          size.width * (0.16 + impactPhase * 0.34),
          Paint()
            ..color = accent.withValues(alpha: (1.0 - impactPhase) * 0.80)
            ..style = PaintingStyle.stroke
            ..strokeWidth = size.width * 0.036,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _PhotorealisticBadgeSheenPainter old) =>
      old.t != t ||
      old.accent != accent ||
      old.showArrowStrike != showArrowStrike ||
      old.fireIntensity != fireIntensity;
}

/// Enormous roaring outer flame tongues bursting beyond the circular badge rim
/// exclusively for the 30-Day Inferno (1 full month straight) badge!
class _EnormousOuterInfernoPainter extends CustomPainter {
  final double t;
  final bool animated;

  const _EnormousOuterInfernoPainter({
    required this.t,
    required this.animated,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height * 0.56;
    final baseR = size.width * 0.42;

    // 1. Massive fiery heat halo
    final halo = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFFF4500).withValues(alpha: 0.55),
          const Color(0xFFDC2626).withValues(alpha: 0.25),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: size.width * 0.56));
    canvas.drawCircle(Offset(cx, cy), size.width * 0.56, halo);

    // 2. Sculpted flickering outer fire tongues rising around and above the badge
    const tongues = 9;
    for (int i = 0; i < tongues; i++) {
      final frac = i / (tongues - 1);
      final angle = -pi * 0.92 + frac * pi * 0.84;
      final flicker = animated ? sin((t * 4 * pi) + i * 1.4) : 0.0;
      final tongueLen = size.height * (0.24 + (1.0 - (frac - 0.5).abs() * 1.4) * 0.20 + flicker * 0.045);
      final base = Offset(cx + cos(angle) * baseR * 0.72, cy + sin(angle) * baseR * 0.72);
      final tip = Offset(
        base.dx + cos(angle) * tongueLen * 0.45 + flicker * 3.0,
        base.dy - tongueLen,
      );
      final left = Offset(base.dx - size.width * 0.08, base.dy);
      final right = Offset(base.dx + size.width * 0.08, base.dy);
      final path = Path()
        ..moveTo(left.dx, left.dy)
        ..quadraticBezierTo(base.dx - 4, (base.dy + tip.dy) / 2, tip.dx, tip.dy)
        ..quadraticBezierTo(base.dx + 4, (base.dy + tip.dy) / 2, right.dx, right.dy)
        ..close();
      final paint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            const Color(0xFFFEF08A).withValues(alpha: 0.85),
            const Color(0xFFFF6B00).withValues(alpha: 0.75),
            const Color(0xFFDC2626).withValues(alpha: 0.12),
          ],
        ).createShader(Rect.fromPoints(left, tip))
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _EnormousOuterInfernoPainter old) =>
      old.t != t || old.animated != animated;
}

// ============================================================================
// 3. MILESTONE BADGES & DIGITAL STICKERS COLLECTION DIALOG (3-IN-A-ROW GALLERY)
// ============================================================================
class MilestoneBadgesAndStickersDialog extends StatelessWidget {
  final String studentName;
  final int streakDays;
  final int totalPoints;
  final List<String> unlockedBadges;
  final int? equipSlotNumber;
  final List<String> equippedBadgeIds;
  final ValueChanged<String>? onEquipBadge;

  const MilestoneBadgesAndStickersDialog({
    super.key,
    this.studentName = 'Student',
    this.streakDays = 0,
    this.totalPoints = 0,
    this.unlockedBadges = const [],
    this.equipSlotNumber,
    this.equippedBadgeIds = const [],
    this.onEquipBadge,
  });

  @override
  Widget build(BuildContext context) {
    final unlockedSet = unlockedBadges.map((e) => e.trim()).toSet();
    // Auto-recognize points & streak milestones dynamically as well
    if (streakDays >= 7) unlockedSet.add('streak_3');
    if (streakDays >= 14) unlockedSet.add('streak_14');
    if (streakDays >= 30) unlockedSet.add('streak_30');
    if (totalPoints >= 250) unlockedSet.add('pts_250');
    if (totalPoints >= 500) unlockedSet.add('pts_500');
    if (totalPoints >= 1000) unlockedSet.add('pts_1000');

    final unlockedCount = kMilestoneBadgeDefinitions
        .where((b) => unlockedSet.contains(b.id))
        .length;
    final viewport = MediaQuery.sizeOf(context);
    final isShort = viewport.height < 520;
    final isNarrow = viewport.width < 380;
    final textScale = MediaQuery.textScalerOf(context).scale(14) / 14.0;
    final dialogPad = (isShort || isNarrow) ? 14.0 : 22.0;
    final badgeMainAxisExtent =
        ((isNarrow ? 156.0 : 144.0) * textScale.clamp(1.0, 1.45))
            .ceilToDouble();

    return Dialog(
      insetPadding: EdgeInsets.all((isShort || isNarrow) ? 10 : 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 680,
          maxHeight: min(720.0, max(240.0, viewport.height - 20)),
        ),
        child: Padding(
          padding: EdgeInsets.all(dialogPad),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all((isShort || isNarrow) ? 8 : 10),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.workspace_premium_rounded,
                      color: const Color(0xFFB45309),
                      size: (isShort || isNarrow) ? 22 : 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$studentName\'s Badges & Stickers',
                          style: TextStyle(
                            fontSize: (isShort || isNarrow) ? 16.5 : 19,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFF0F172A),
                          ),
                        ),
                        Text(
                          'Unlocked $unlockedCount of ${kMilestoneBadgeDefinitions.length} Digital Stickers',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              SizedBox(height: isShort ? 10 : 14),
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: isShort ? 12 : 16),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Wrap(
                            spacing: 12,
                            runSpacing: 8,
                            alignment: WrapAlignment.spaceAround,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              _buildStatPill(
                                '🔥 $streakDays Day Streak',
                                Colors.orange.shade200,
                              ),
                              _buildStatPill(
                                '⭐ $totalPoints Total Pts',
                                Colors.amber.shade200,
                              ),
                              _buildStatPill(
                                '🏆 $unlockedCount/${kMilestoneBadgeDefinitions.length} Unlocked',
                                Colors.greenAccent.shade100,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SliverGrid(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: isNarrow ? 0.82 : 0.88,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (ctx, i) {
                          final badge = kMilestoneBadgeDefinitions[i];
                          final isUnlocked = unlockedSet.contains(badge.id);
                          final isEquipped =
                              equippedBadgeIds.contains(badge.id);
                          return InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: (equipSlotNumber != null &&
                                    onEquipBadge != null)
                                ? () {
                                    if (!isUnlocked) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Locked: ${badge.description}',
                                          ),
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                      return;
                                    }
                                    onEquipBadge!(badge.id);
                                    Navigator.of(context).pop();
                                  }
                                : () {
                                    showDialog<void>(
                                      context: context,
                                      builder: (previewCtx) => Dialog(
                                        backgroundColor: const Color(0xFF0A0F1D),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(24),
                                          side: BorderSide(
                                            color: badge.color
                                                .withValues(alpha: 0.75),
                                            width: 1.8,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(22),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              AnimatedBadgeEmblemWidget(
                                                badge: badge,
                                                unlocked: isUnlocked,
                                                size: 196,
                                              ),
                                              const SizedBox(height: 16),
                                              Text(
                                                badge.title,
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.w900,
                                                  color: Colors.white,
                                                ),
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                isUnlocked
                                                    ? 'UNLOCKED • ${badge.description}'
                                                    : 'LOCKED • ${badge.description}',
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w700,
                                                  color: isUnlocked
                                                      ? const Color(0xFFFDE047)
                                                      : const Color(0xFFCBD5E1),
                                                ),
                                              ),
                                              const SizedBox(height: 16),
                                              FilledButton(
                                                onPressed: () =>
                                                    Navigator.of(previewCtx)
                                                        .pop(),
                                                child: const Text('Close'),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: isUnlocked
                                      ? [
                                          badge.color.withValues(alpha: 0.24),
                                          const Color(0xFF0B1020),
                                        ]
                                      : [
                                          badge.color.withValues(alpha: 0.10),
                                          const Color(0xFF141B2D),
                                        ],
                                ),
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: isEquipped
                                      ? const Color(0xFFFACC15)
                                      : (isUnlocked
                                          ? badge.color
                                          : badge.color
                                              .withValues(alpha: 0.45)),
                                  width: isEquipped ? 2.5 : 1.5,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AnimatedBadgeEmblemWidget(
                                    badge: badge,
                                    unlocked: isUnlocked,
                                    size: isNarrow ? 92 : 106,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    badge.title,
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 13,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    isEquipped
                                        ? '✓ EQUIPPED'
                                        : badge.description,
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: isEquipped
                                          ? FontWeight.w900
                                          : FontWeight.w600,
                                      height: 1.18,
                                      color: isEquipped
                                          ? const Color(0xFFFDE047)
                                          : const Color(0xFFCBD5E1),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        childCount: kMilestoneBadgeDefinitions.length,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: isShort ? 8 : 12),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Awesome!'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatPill(String label, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w900,
          fontSize: 13,
        ),
      ),
    );
  }
}

// ============================================================================
// 4. WORD BLITZ & FLIP FLASHCARDS MINI-GAME SCREEN
//    Tab 1: Animated Tap-to-Flip Study Flashcards (Word + Picture <-> Khmer + Example)
//    Tab 2: ⚡ 60-Second Word Blitz (Timed Rapid-Fire Quiz + Streak Multiplier)
// ============================================================================
class _WordStudyMeta {
  final String khmer;
  final String phonetic;
  final String clueOrExample;
  final String grammarTarget;
  final String grammarExample;
  final bool isGrammar;

  const _WordStudyMeta({
    required this.khmer,
    this.phonetic = '',
    required this.clueOrExample,
    this.grammarTarget = '',
    this.grammarExample = '',
    this.isGrammar = false,
  });

  bool get hasGrammarTarget => grammarTarget.trim().isNotEmpty;
}

/// Parses `'<base> → <answer> (optional notes)'` hints (e.g. Unit 2A
/// `'go → went (irregular)'`) and returns the clean answer (`'went'`), or an
/// empty string when [hint] is not a simple base → answer transformation.
String _transformationAnswerFromHint(String hint) {
  final m = RegExp(
    r"^\s*[A-Za-z][A-Za-z' ]*?\s*(?:→|->)\s*([A-Za-z][A-Za-z' ]*?)\s*(?:\([^)]*\))?\s*$",
  ).firstMatch(hint);
  return m == null ? '' : m.group(1)!.trim();
}

bool _hintIndicatesGrammar(String hint) {
  if (hint.isEmpty) return false;
  if (hint.contains('→') || _transformationAnswerFromHint(hint).isNotEmpty) {
    return true;
  }
  return RegExp(
    r'\b(?:V2|V3|past\s+simple|past\s+participle|past\s+continuous|comparative|superlative)\b',
    caseSensitive: false,
  ).hasMatch(hint);
}

String _sanitizeKhmerText(String raw) {
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return '';
  return trimmed.replaceAll(RegExp(r'\s*\([^)]*[A-Za-z][^)]*\)'), '').trim();
}

const Map<String, _WordStudyMeta> _kBuiltInWordMeta = {
  'maths': _WordStudyMeta(
    khmer: 'គណិតវិទ្យា',
    phonetic: '/mæθs/',
    clueOrExample: 'School subject about numbers, algebra, and geometry.',
  ),
  'science': _WordStudyMeta(
    khmer: 'វិទ្យាសាស្ត្រ',
    phonetic: '/ˈsaɪəns/',
    clueOrExample: 'School subject about nature, physics, chemistry, and biology.',
  ),
  'geography': _WordStudyMeta(
    khmer: 'ភូមិវិទ្យា',
    phonetic: '/dʒiˈɒɡrəfi/',
    clueOrExample: 'Tim\'s favourite subject — learning about countries, maps, and the world.',
  ),
  'history': _WordStudyMeta(
    khmer: 'ប្រវត្តិវិទ្យា',
    phonetic: '/ˈhɪstri/',
    clueOrExample: 'Lynn\'s favourite subject — learning about great people and past events.',
  ),
  'physics': _WordStudyMeta(
    khmer: 'រូបវិទ្យា',
    phonetic: '/ˈfɪzɪks/',
    clueOrExample: 'Science subject that Channy finds difficult.',
  ),
  'basketball': _WordStudyMeta(
    khmer: 'បាល់បោះ',
    phonetic: '/ˈbɑːskɪtbɔːl/',
    clueOrExample: 'A team sport played by shooting a ball through a high hoop.',
  ),
  'badminton': _WordStudyMeta(
    khmer: 'វាយសី',
    phonetic: '/ˈbædmɪntən/',
    clueOrExample: 'A sport played with rackets and a shuttlecock across a net.',
  ),
  'tennis': _WordStudyMeta(
    khmer: 'វាយកូនបាល់',
    phonetic: '/ˈtenɪs/',
    clueOrExample: 'A racket sport played on a court with a yellow ball.',
  ),
  'swimming': _WordStudyMeta(
    khmer: 'ហែលទឹក',
    phonetic: '/ˈswɪmɪŋ/',
    clueOrExample: 'Moving through water — both a sport and a leisure activity!',
  ),
  'football': _WordStudyMeta(
    khmer: 'បាល់ទាត់',
    phonetic: '/ˈfʊtbɔːl/',
    clueOrExample: 'Tim is really good at playing this popular team sport.',
  ),
  'chess': _WordStudyMeta(
    khmer: 'អុក',
    phonetic: '/tʃes/',
    clueOrExample: 'A board game of strategy that Channy is very good at playing.',
  ),
  'read a book': _WordStudyMeta(
    khmer: 'អានសៀវភៅ',
    phonetic: '/riːd ə bʊk/',
    clueOrExample: 'A relaxing leisure activity you can enjoy in the library or at home.',
  ),
  'go for a walk': _WordStudyMeta(
    khmer: 'ដើរលេង',
    phonetic: '/ɡəʊ fɔːr ə wɔːk/',
    clueOrExample: 'A calm leisure activity outdoors in the park or neighbourhood.',
  ),
  'play computer games': _WordStudyMeta(
    khmer: 'លេងហ្គេមកុំព្យូទ័រ',
    phonetic: '/pleɪ kəmˈpjuːtə ɡeɪmz/',
    clueOrExample: 'A popular free-time leisure activity on a PC or console.',
  ),
  'take a shower': _WordStudyMeta(
    khmer: 'ងូតទឹកផ្កាឈូក',
    phonetic: '/teɪk ə ˈʃaʊə/',
    clueOrExample: 'A daily routine activity to get clean in the morning or evening.',
  ),
  'go to school': _WordStudyMeta(
    khmer: 'ទៅសាលារៀន',
    phonetic: '/ɡəʊ tə skuːl/',
    clueOrExample: 'A daily activity every weekday morning for students.',
  ),
  'do homework': _WordStudyMeta(
    khmer: 'ធ្វើកិច្ចការផ្ទះ',
    phonetic: '/duː ˈhəʊmwɜːk/',
    clueOrExample: 'A daily study activity after school to review lessons.',
  ),
  'homework': _WordStudyMeta(
    khmer: 'កិច្ចការផ្ទះ',
    phonetic: '/ˈhəʊmwɜːk/',
    clueOrExample: 'School exercises assigned by teachers to complete at home.',
  ),
  'sleeps': _WordStudyMeta(
    khmer: 'គេង',
    phonetic: '/sliːps/',
    clueOrExample: 'He sleeps eight hours every night. (Present Simple /s/ sound)',
  ),
  'works': _WordStudyMeta(
    khmer: 'ធ្វើការ',
    phonetic: '/wɜːks/',
    clueOrExample: 'My dad works from 8 o\'clock to 5 o\'clock every day.',
  ),
  'plays': _WordStudyMeta(
    khmer: 'លេង',
    phonetic: '/pleɪz/',
    clueOrExample: 'She plays badminton with her friends after school.',
  ),
  'remembers': _WordStudyMeta(
    khmer: 'ចងចាំ',
    phonetic: '/rɪˈmembəz/',
    clueOrExample: 'He always remembers his mother\'s birthday.',
  ),
  'drives': _WordStudyMeta(
    khmer: 'បើកបរ',
    phonetic: '/draɪvz/',
    clueOrExample: 'Her grandpa still drives a car at 80 years old!',
  ),
  'sings': _WordStudyMeta(
    khmer: 'ច្រៀង',
    phonetic: '/sɪŋz/',
    clueOrExample: 'Lina sings and dances at school on Mother\'s Day.',
  ),
  'enjoys': _WordStudyMeta(
    khmer: 'រីករាយ / ចូលចិត្ត',
    phonetic: '/ɪnˈdʒɔɪz/',
    clueOrExample: 'She enjoys listening to music in her free time.',
  ),
  'brushes': _WordStudyMeta(
    khmer: 'ដុសសម្អាត',
    phonetic: '/ˈbrʌʃɪz/',
    clueOrExample: 'He brushes his teeth three times a day.',
  ),
  'watches': _WordStudyMeta(
    khmer: 'មើល',
    phonetic: '/ˈwɒtʃɪz/',
    clueOrExample: 'Rajesh watches a movie at the cinema with his mum.',
  ),
  'catches': _WordStudyMeta(
    khmer: 'ចាប់ / ជិះ',
    phonetic: '/ˈkætʃɪz/',
    clueOrExample: 'She catches the school bus every morning at 7 o\'clock.',
  ),
};

_WordStudyMeta _metaForWord(VocabWord w) {
  final key = w.word.trim().toLowerCase();
  final hint = w.phoneticHint.trim();
  final entry = kAllVocabFlashcardGlossary[key];
  final builtIn = _kBuiltInWordMeta[key];
  final hintTarget = _transformationAnswerFromHint(hint);
  final bool isGrammar = hintTarget.isNotEmpty ||
      _hintIndicatesGrammar(hint) ||
      (entry?.isGrammar ?? false);

  final String rawKhmer = (entry?.khmer.trim().isNotEmpty == true)
      ? entry!.khmer.trim()
      : (builtIn?.khmer.trim() ?? '');
  final String khmer = _sanitizeKhmerText(rawKhmer);

  final String grammarTarget = hintTarget.isNotEmpty
      ? hintTarget
      : (entry?.grammarTarget.trim() ?? '');

  String phonetic = builtIn?.phonetic ?? '';
  String hintMeaning = '';
  if (hint.isNotEmpty && hintTarget.isEmpty) {
    final splitMatch =
        RegExp(r'^(/[^/]+/)\s*[—\-•:]\s*(.+)$').firstMatch(hint);
    if (splitMatch != null) {
      phonetic = splitMatch.group(1)!.trim();
      hintMeaning = splitMatch.group(2)!.trim();
    } else if (hint.startsWith('/') && hint.endsWith('/')) {
      phonetic = hint;
    } else {
      hintMeaning = hint;
    }
  }

  final String definition = (entry?.definition.trim().isNotEmpty == true)
      ? entry!.definition.trim()
      : (builtIn?.clueOrExample.trim().isNotEmpty == true
          ? builtIn!.clueOrExample.trim()
          : (hintMeaning.isNotEmpty
              ? hintMeaning
              : 'Practice using "${w.word}" in a complete English sentence!'));

  final String example = (entry?.grammarExample.trim().isNotEmpty == true)
      ? entry!.grammarExample.trim()
      : (grammarTarget.isNotEmpty && grammarTarget.toLowerCase() != key
          ? 'Past Simple form: $grammarTarget'
          : (hintMeaning.isNotEmpty ? hintMeaning : definition));

  return _WordStudyMeta(
    khmer: khmer,
    phonetic: phonetic,
    clueOrExample: definition,
    grammarTarget: grammarTarget,
    grammarExample: example,
    isGrammar: isGrammar,
  );
}

String _maskWordOccurrences(String text, String targetWord) {
  var out = text;
  final cleaned = targetWord.trim();
  if (cleaned.isEmpty || out.isEmpty) return out;

  final candidates = <String>{cleaned};
  for (final rawToken in cleaned.split(RegExp(r'\s+'))) {
    final tok = rawToken.replaceAll(RegExp(r'[^A-Za-z]'), '');
    if (tok.length >= 4) {
      candidates.add(tok);
      if (tok.length >= 6 && tok.toLowerCase().endsWith('es')) {
        candidates.add(tok.substring(0, tok.length - 2));
      } else if (tok.length >= 5 && tok.toLowerCase().endsWith('s')) {
        candidates.add(tok.substring(0, tok.length - 1));
      }
    }
  }

  final ordered = candidates.toList()
    ..sort((a, b) => b.length.compareTo(a.length));
  for (final candidate in ordered) {
    final pattern = RegExp(
      '(?<![A-Za-z])${RegExp.escape(candidate)}(?![A-Za-z])',
      caseSensitive: false,
    );
    out = out.replaceAll(pattern, '_____');
  }
  return out;
}

String _blitzSanitizedMeaning(VocabWord target, _WordStudyMeta meta) {
  var text = meta.khmer.trim();
  // Strip any parenthesized English answer / ending hint, e.g. "(Geography)" or "(Sleeps • /s/ ending)".
  text = text.replaceAll(RegExp(r'\s*\([^)]*[A-Za-z/][^)]*\)'), '').trim();
  text = _maskWordOccurrences(text, target.word);

  if (text.contains('•')) {
    final parts = text.split('•');
    final head = parts.first.trim();
    final tail = parts.sublist(1).join('•').trim();
    final tailClean = tail.replaceAll(RegExp(r'[_\s.,!?;:\-]+'), '');
    if (tailClean.isEmpty ||
        tail == 'Practice spelling & pronouncing this word') {
      return head;
    }
    return '$head • $tail';
  }
  return text.replaceAll(RegExp(r'\s{2,}'), ' ').trim();
}

String _blitzSanitizedClue(VocabWord target, _WordStudyMeta meta) {
  const genericFallback =
      'Match the picture and clue to choose the right English word.';
  var clue = meta.clueOrExample.trim();
  if (clue.isEmpty ||
      clue.startsWith('Practice pronouncing and using') ||
      clue.startsWith('Practice using ') ||
      clue == 'Practice spelling & pronouncing this word') {
    return genericFallback;
  }

  // Strip pronunciation ending tags and any parenthesized copy of the target word.
  clue = clue
      .replaceAll(
        RegExp(r'\s*\([^)]*(?:Present Simple|/s/|/z/|/iz/)[^)]*\)',
            caseSensitive: false),
        '',
      )
      .replaceAll(
        RegExp(
          '\\s*\\([^)]*${RegExp.escape(target.word.trim())}[^)]*\\)',
          caseSensitive: false,
        ),
        '',
      );
  clue = _maskWordOccurrences(clue, target.word)
      .replaceAll(RegExp(r'\s{2,}'), ' ')
      .trim();

  final alphaNumericRemaining = clue.replaceAll(RegExp(r'[^A-Za-z0-9\u1780-\u17FF]'), '');
  if (alphaNumericRemaining.isEmpty) {
    return genericFallback;
  }
  return clue;
}

Widget _buildEngagementWordImage(String path, {BoxFit fit = BoxFit.contain}) {
  if (path.isEmpty) {
    return const Center(
      child: Icon(Icons.menu_book_rounded, size: 68, color: Color(0xFF6366F1)),
    );
  }
  if (path.startsWith('assets/')) {
    return Image.asset(
      path,
      fit: fit,
      errorBuilder: (_, __, ___) => const Center(
        child: Icon(Icons.image_outlined, size: 64, color: Colors.grey),
      ),
    );
  }
  final f = File(path);
  if (f.existsSync()) {
    return buildLocalFileImage(
      path,
      fit: fit,
      errorBuilder: (_, __, ___) => const Center(
        child: Icon(Icons.image_outlined, size: 64, color: Colors.grey),
      ),
    );
  }
  return const Center(
    child: Icon(Icons.menu_book_rounded, size: 68, color: Color(0xFF6366F1)),
  );
}

// High-contrast button styles (never white-on-white in any theme / wallpaper).
final ButtonStyle _kTonalButtonStyle = FilledButton.styleFrom(
  backgroundColor: const Color(0xFFE0E7FF),
  foregroundColor: const Color(0xFF312E81),
);

final ButtonStyle _kOutlinedButtonStyle = OutlinedButton.styleFrom(
  backgroundColor: Colors.white,
  foregroundColor: const Color(0xFF1E293B),
  side: BorderSide(color: Colors.indigo.shade300, width: 1.4),
);

class _VocabCardTheme {
  final List<Color> gradientColors;
  final Color accentColor;
  final Color borderColor;

  const _VocabCardTheme({
    required this.gradientColors,
    required this.accentColor,
    required this.borderColor,
  });
}

const List<_VocabCardTheme> _kVocabCardThemes = [
  _VocabCardTheme(
    gradientColors: [Color(0xFFFF6B6B), Color(0xFFFB7185)],
    accentColor: Color(0xFFE11D48),
    borderColor: Color(0xFFFECDD3),
  ),
  _VocabCardTheme(
    gradientColors: [Color(0xFF06B6D4), Color(0xFF0284C7)],
    accentColor: Color(0xFF0369A1),
    borderColor: Color(0xFFBAE6FD),
  ),
  _VocabCardTheme(
    gradientColors: [Color(0xFF8B5CF6), Color(0xFF6366F1)],
    accentColor: Color(0xFF4F46E5),
    borderColor: Color(0xFFDDD6FE),
  ),
  _VocabCardTheme(
    gradientColors: [Color(0xFF10B981), Color(0xFF059669)],
    accentColor: Color(0xFF047857),
    borderColor: Color(0xFFA7F3D0),
  ),
  _VocabCardTheme(
    gradientColors: [Color(0xFFF59E0B), Color(0xFFD97706)],
    accentColor: Color(0xFFB45309),
    borderColor: Color(0xFFFDE68A),
  ),
  _VocabCardTheme(
    gradientColors: [Color(0xFFEC4899), Color(0xFFC026D3)],
    accentColor: Color(0xFFA21CAF),
    borderColor: Color(0xFFF5D0FE),
  ),
];

const List<Color> _kFannedPastelColors = [
  Color(0xFFBEF264),
  Color(0xFF93C5FD),
  Color(0xFFFDE68A),
  Color(0xFFFED7AA),
];

class _GrammarCardTheme {
  final Color primaryColor;
  final Color secondaryColor;
  final Color lightFill;
  final Color textAccentColor;

  const _GrammarCardTheme({
    required this.primaryColor,
    required this.secondaryColor,
    required this.lightFill,
    required this.textAccentColor,
  });
}

const List<_GrammarCardTheme> _kGrammarCardThemes = [
  _GrammarCardTheme(
    primaryColor: Color(0xFF0D9488), // Teal sawtooth chevron
    secondaryColor: Color(0xFF5EEAD4),
    lightFill: Color(0xFFF0FDFA),
    textAccentColor: Color(0xFF0F766E),
  ),
  _GrammarCardTheme(
    primaryColor: Color(0xFFD97706), // Amber polka-dot
    secondaryColor: Color(0xFFFDE68A),
    lightFill: Color(0xFFFFFBEB),
    textAccentColor: Color(0xFFB45309),
  ),
  _GrammarCardTheme(
    primaryColor: Color(0xFF1E3A8A), // Deep navy double-ribbon
    secondaryColor: Color(0xFF93C5FD),
    lightFill: Color(0xFFEFF6FF),
    textAccentColor: Color(0xFF1E3A8A),
  ),
  _GrammarCardTheme(
    primaryColor: Color(0xFF059669), // Emerald scallop
    secondaryColor: Color(0xFFA7F3D0),
    lightFill: Color(0xFFECFDF5),
    textAccentColor: Color(0xFF047857),
  ),
  _GrammarCardTheme(
    primaryColor: Color(0xFFE11D48), // Coral stripe
    secondaryColor: Color(0xFFFDA4AF),
    lightFill: Color(0xFFFFF1F2),
    textAccentColor: Color(0xFFBE123C),
  ),
  _GrammarCardTheme(
    primaryColor: Color(0xFF4338CA), // Indigo geometric
    secondaryColor: Color(0xFFC7D2FE),
    lightFill: Color(0xFFEEF2FF),
    textAccentColor: Color(0xFF3730A3),
  ),
];

/// Paints the punched corner eyelet and yellow corner binder ring on
/// ring-bound vocabulary cards (top-right on Front, mirrored top-left on Back).
class _CornerBinderRingPainter extends CustomPainter {
  final bool onRight;

  const _CornerBinderRingPainter({required this.onRight});

  @override
  void paint(Canvas canvas, Size size) {
    final double cx = onRight ? size.width - 25.0 : 25.0;
    const double cy = 24.0;
    const double holeR = 6.2;

    // Subtle hole shadow
    canvas.drawCircle(
      Offset(cx, cy + 1.0),
      holeR + 1.2,
      Paint()..color = Colors.black.withValues(alpha: 0.18),
    );
    // Punched eyelet cutout
    canvas.drawCircle(
      Offset(cx, cy),
      holeR,
      Paint()..color = const Color(0xFFE2E8F0),
    );
    // Silver eyelet rim
    canvas.drawCircle(
      Offset(cx, cy),
      holeR,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.92)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );

    // Yellow corner binder ring looping through the eyelet
    final Offset ringCenter = Offset(onRight ? size.width - 17.0 : 17.0, 16.5);
    final Rect ringRect = Rect.fromCircle(center: ringCenter, radius: 10.8);
    final double startAngle = onRight ? -0.95 * pi : -0.55 * pi;
    const double sweepAngle = 1.50 * pi;

    canvas.drawArc(
      ringRect.shift(const Offset(0, 1.0)),
      startAngle,
      sweepAngle,
      false,
      Paint()
        ..color = const Color(0xFFA16207)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5.4
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawArc(
      ringRect,
      startAngle,
      sweepAngle,
      false,
      Paint()
        ..color = const Color(0xFFFACC15)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.8
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawArc(
      ringRect,
      startAngle + 0.15,
      sweepAngle * 0.65,
      false,
      Paint()
        ..color = const Color(0xFFFEF08A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _CornerBinderRingPainter oldDelegate) =>
      oldDelegate.onRight != onRight;
}

/// Paints 6 distinct decorative printed border patterns for Grammar flashcards.
class _GrammarFramePatternPainter extends CustomPainter {
  final int patternIndex;
  final _GrammarCardTheme theme;

  const _GrammarFramePatternPainter({
    required this.patternIndex,
    required this.theme,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const double band = 14.0;
    final RRect outer = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(22),
    );
    final RRect inner = RRect.fromRectAndRadius(
      Rect.fromLTWH(band, band, size.width - band * 2, size.height - band * 2),
      const Radius.circular(13),
    );
    final Path frameBand = Path.combine(
      PathOperation.difference,
      Path()..addRRect(outer),
      Path()..addRRect(inner),
    );

    canvas.save();
    canvas.clipPath(frameBand);

    switch (patternIndex % 6) {
      case 0:
        // Teal sawtooth chevron
        canvas.drawRect(Offset.zero & size, Paint()..color = theme.lightFill);
        final chevronPaint = Paint()..color = theme.primaryColor;
        final accentPaint = Paint()
          ..color = theme.secondaryColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0;
        const step = 14.0;
        for (double x = -step; x < size.width + step; x += step) {
          final topTri = Path()
            ..moveTo(x, 0)
            ..lineTo(x + step / 2, band)
            ..lineTo(x + step, 0)
            ..close();
          canvas.drawPath(topTri, chevronPaint);
          final botTri = Path()
            ..moveTo(x, size.height)
            ..lineTo(x + step / 2, size.height - band)
            ..lineTo(x + step, size.height)
            ..close();
          canvas.drawPath(botTri, chevronPaint);
        }
        for (double y = -step; y < size.height + step; y += step) {
          final leftTri = Path()
            ..moveTo(0, y)
            ..lineTo(band, y + step / 2)
            ..lineTo(0, y + step)
            ..close();
          canvas.drawPath(leftTri, chevronPaint);
          final rightTri = Path()
            ..moveTo(size.width, y)
            ..lineTo(size.width - band, y + step / 2)
            ..lineTo(size.width, y + step)
            ..close();
          canvas.drawPath(rightTri, chevronPaint);
        }
        canvas.drawRRect(inner, accentPaint);
      case 1:
        // Amber polka-dot
        canvas.drawRect(
            Offset.zero & size, Paint()..color = theme.primaryColor);
        final dotPaint = Paint()..color = Colors.white.withValues(alpha: 0.90);
        final softDotPaint = Paint()..color = theme.secondaryColor;
        const gap = 14.0;
        for (double x = 7; x < size.width; x += gap) {
          canvas.drawCircle(Offset(x, 7), 3.0, dotPaint);
          canvas.drawCircle(Offset(x + 7, 11), 1.8, softDotPaint);
          canvas.drawCircle(Offset(x, size.height - 7), 3.0, dotPaint);
          canvas.drawCircle(
              Offset(x + 7, size.height - 11), 1.8, softDotPaint);
        }
        for (double y = 18; y < size.height - 14; y += gap) {
          canvas.drawCircle(Offset(7, y), 3.0, dotPaint);
          canvas.drawCircle(Offset(size.width - 7, y), 3.0, dotPaint);
        }
      case 2:
        // Deep navy double-ribbon
        canvas.drawRect(Offset.zero & size, Paint()..color = theme.lightFill);
        canvas.drawRRect(
          outer.deflate(3.5),
          Paint()
            ..color = theme.primaryColor
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3.2,
        );
        canvas.drawRRect(
          outer.deflate(9.0),
          Paint()
            ..color = theme.secondaryColor
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.0,
        );
        final cornerPaint = Paint()..color = theme.primaryColor;
        for (final pt in [
          const Offset(8, 8),
          Offset(size.width - 8, 8),
          Offset(8, size.height - 8),
          Offset(size.width - 8, size.height - 8),
        ]) {
          canvas.drawCircle(pt, 3.6, cornerPaint);
        }
      case 3:
        // Emerald scallop
        canvas.drawRect(
            Offset.zero & size, Paint()..color = theme.primaryColor);
        final scallopPaint = Paint()..color = theme.secondaryColor;
        const r = 6.5;
        for (double x = 8; x < size.width; x += r * 2) {
          canvas.drawCircle(Offset(x, band), r, scallopPaint);
          canvas.drawCircle(Offset(x, size.height - band), r, scallopPaint);
        }
        for (double y = 16; y < size.height - 12; y += r * 2) {
          canvas.drawCircle(Offset(band, y), r, scallopPaint);
          canvas.drawCircle(Offset(size.width - band, y), r, scallopPaint);
        }
      case 4:
        // Coral diagonal stripe
        canvas.drawRect(Offset.zero & size, Paint()..color = theme.lightFill);
        final stripePaint = Paint()
          ..color = theme.primaryColor
          ..strokeWidth = 5.0;
        final subStripe = Paint()
          ..color = theme.secondaryColor
          ..strokeWidth = 2.5;
        const step = 15.0;
        for (double d = -size.height; d < size.width + size.height; d += step) {
          canvas.drawLine(
            Offset(d, 0),
            Offset(d + size.height, size.height),
            stripePaint,
          );
          canvas.drawLine(
            Offset(d + 7, 0),
            Offset(d + 7 + size.height, size.height),
            subStripe,
          );
        }
      default:
        // Indigo geometric
        canvas.drawRect(
            Offset.zero & size, Paint()..color = theme.primaryColor);
        final geoPaint = Paint()
          ..color = theme.secondaryColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8;
        final diamondPaint = Paint()..color = Colors.white.withValues(alpha: 0.85);
        const step = 14.0;
        void drawDiamond(Offset c) {
          final p = Path()
            ..moveTo(c.dx, c.dy - 4.0)
            ..lineTo(c.dx + 4.0, c.dy)
            ..lineTo(c.dx, c.dy + 4.0)
            ..lineTo(c.dx - 4.0, c.dy)
            ..close();
          canvas.drawPath(p, diamondPaint);
          canvas.drawRect(
            Rect.fromCenter(center: c, width: 9.5, height: 9.5),
            geoPaint,
          );
        }
        for (double x = 10; x < size.width - 4; x += step) {
          drawDiamond(Offset(x, 7));
          drawDiamond(Offset(x, size.height - 7));
        }
        for (double y = 18; y < size.height - 14; y += step) {
          drawDiamond(Offset(7, y));
          drawDiamond(Offset(size.width - 7, y));
        }
    }

    canvas.restore();

    // Inner hairline frame around white card interior
    canvas.drawRRect(
      inner,
      Paint()
        ..color = theme.primaryColor.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
  }

  @override
  bool shouldRepaint(covariant _GrammarFramePatternPainter oldDelegate) =>
      oldDelegate.patternIndex != patternIndex ||
      oldDelegate.theme.primaryColor != theme.primaryColor;
}

class WordBlitzAndFlashcardsScreen extends StatefulWidget {
  final String unitId;
  final String unitTitle;
  final String studentName;
  final List<VocabWord> words;
  final Color backgroundColor;
  final int initialTabIndex;
  final void Function(int score, int maxScore)? onCompleted;
  final void Function(int score, int maxScore)? onFlashcardsCompleted;

  const WordBlitzAndFlashcardsScreen({
    super.key,
    this.unitId = '1A',
    this.unitTitle = 'Unit Vocabulary',
    this.studentName = 'Student',
    required this.words,
    this.backgroundColor = const Color(0xFFEFF6FF),
    this.initialTabIndex = 0,
    this.onCompleted,
    this.onFlashcardsCompleted,
  });

  @override
  State<WordBlitzAndFlashcardsScreen> createState() =>
      _WordBlitzAndFlashcardsScreenState();
}

class _WordBlitzAndFlashcardsScreenState
    extends State<WordBlitzAndFlashcardsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _flipController;
  late Animation<double> _flipAnimation;
  late List<VocabWord> _studyWords;

  // Tab 1: Flip Flashcards state
  int _cardIdx = 0;
  bool _isFlipped = false;
  final Set<int> _flippedCardIndices = <int>{};
  bool _flashcardRewardClaimed = false;

  // Tab 2: 60-Second Word Blitz state
  static const int _blitzDurationSeconds = 60;
  Timer? _blitzTimer;
  Timer? _blitzAdvanceTimer;
  int _secondsLeft = _blitzDurationSeconds;
  bool _blitzRunning = false;
  bool _blitzFinished = false;
  bool _blitzAwardedThisRound = false;
  int _blitzScore = 0;
  int _blitzQuestionsAnswered = 0;
  int _blitzCorrectCount = 0;
  int _streakCombo = 0;
  int _bestStreakCombo = 0;
  VocabWord? _currentBlitzTarget;
  List<String> _currentBlitzOptions = [];
  String? _selectedBlitzOption;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialTabIndex.clamp(0, 1),
    );
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    _flipAnimation = CurvedAnimation(
      parent: _flipController,
      curve: Curves.easeInOutCubic,
    );
    _studyWords = widget.words.isNotEmpty
        ? List<VocabWord>.from(widget.words)
        : _fallbackWordsForUnit(widget.unitId);
  }

  @override
  void didUpdateWidget(covariant WordBlitzAndFlashcardsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldIds = oldWidget.words.map((w) => w.id).join('|');
    final newIds = widget.words.map((w) => w.id).join('|');
    if (widget.unitId != oldWidget.unitId || oldIds != newIds) {
      _studyWords = widget.words.isNotEmpty
          ? List<VocabWord>.from(widget.words)
          : _fallbackWordsForUnit(widget.unitId);
      _cardIdx = 0;
      _isFlipped = false;
      _flipController.value = 0.0;
    }
  }

  List<VocabWord> _fallbackWordsForUnit(String unitId) {
    final targetUnitId = unitId.trim().toUpperCase();
    final matchedWords = <VocabWord>[];
    final seenWords = <String>{};

    void collectForUnit(String uid) {
      for (final category in BookContentSeed.seedCategories()) {
        if (BookContentSeed.resolveUnitIdFromBookName(category.bookName) ==
            uid) {
          for (final word in category.words) {
            final key = word.word.trim().toLowerCase();
            if (key.isNotEmpty && seenWords.add(key)) {
              matchedWords.add(word);
            }
          }
        }
      }
    }

    collectForUnit(targetUnitId);
    if (matchedWords.isNotEmpty) {
      return matchedWords;
    }

    collectForUnit(targetUnitId == '1B' ? '1B' : '1A');
    if (matchedWords.isNotEmpty) {
      return matchedWords;
    }

    const defaultKeys = [
      'maths',
      'science',
      'geography',
      'history',
      'basketball',
      'badminton',
      'swimming',
      'read a book',
      'do homework',
      'go to school',
    ];
    return defaultKeys
        .map(
          (w) => VocabWord(
            id: 'fb_$w',
            word: w,
            imagePaths: const [],
          ),
        )
        .toList();
  }

  @override
  void dispose() {
    _blitzTimer?.cancel();
    _blitzAdvanceTimer?.cancel();
    _flipController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  // --------------------------------------------------------------------------
  // TAB 1: FLIP FLASHCARDS LOGIC
  // --------------------------------------------------------------------------
  int get _flashcardTargetSetCount => min(5, max(1, _studyWords.length));

  void _flipCard() {
    final targetCount = _flashcardTargetSetCount;
    final nextFlipped = !_isFlipped;
    bool justUnlockedFlashcardBonus = false;
    setState(() {
      _isFlipped = nextFlipped;
      _flippedCardIndices.add(_cardIdx);
      if (!_flashcardRewardClaimed &&
          _flippedCardIndices.length >= targetCount) {
        _flashcardRewardClaimed = true;
        justUnlockedFlashcardBonus = true;
      }
    });
    if (nextFlipped) {
      _flipController.forward();
    } else {
      _flipController.reverse();
    }
    final current = _studyWords[_cardIdx];
    final meta = _metaForWord(current);
    final bool speakTarget = nextFlipped &&
        meta.isGrammar &&
        meta.hasGrammarTarget &&
        meta.grammarTarget.trim().toLowerCase() !=
            current.word.trim().toLowerCase();
    speakWordAloud(speakTarget ? meta.grammarTarget : current.word);

    if (justUnlockedFlashcardBonus) {
      playAppSoundEffect('correct');
      (widget.onFlashcardsCompleted ?? widget.onCompleted)?.call(5, 5);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green.shade700,
            behavior: SnackBarBehavior.floating,
            content: Text(
              '📚 +5 Study Points unlocked for reviewing $targetCount flashcards!',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        );
      }
    }
  }

  void _prevCard() {
    setState(() {
      _cardIdx = (_cardIdx - 1 + _studyWords.length) % _studyWords.length;
      _isFlipped = false;
    });
    _flipController.value = 0.0;
  }

  void _nextCard() {
    setState(() {
      _cardIdx = (_cardIdx + 1) % _studyWords.length;
      _isFlipped = false;
    });
    _flipController.value = 0.0;
  }

  // --------------------------------------------------------------------------
  // TAB 2: 60-SECOND WORD BLITZ LOGIC
  // --------------------------------------------------------------------------
  void _startBlitz() {
    _blitzTimer?.cancel();
    _blitzAdvanceTimer?.cancel();
    setState(() {
      _secondsLeft = _blitzDurationSeconds;
      _blitzRunning = true;
      _blitzFinished = false;
      _blitzAwardedThisRound = false;
      _blitzScore = 0;
      _blitzQuestionsAnswered = 0;
      _blitzCorrectCount = 0;
      _streakCombo = 0;
      _bestStreakCombo = 0;
      _selectedBlitzOption = null;
    });
    _loadNextBlitzQuestion();
    _blitzTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsLeft <= 1) {
        timer.cancel();
        _finishBlitzRound();
      } else {
        setState(() {
          _secondsLeft--;
        });
      }
    });
  }

  void _loadNextBlitzQuestion() {
    final rng = Random();
    final target = _studyWords[rng.nextInt(_studyWords.length)];
    final pool = <String>{target.word};
    final allWords = <String>[
      ..._studyWords.map((w) => w.word),
      ..._kBuiltInWordMeta.keys,
    ]..shuffle(rng);

    for (final candidate in allWords) {
      if (pool.length >= 4) break;
      if (candidate.toLowerCase() != target.word.toLowerCase()) {
        pool.add(candidate);
      }
    }
    final options = pool.toList()..shuffle(rng);
    setState(() {
      _currentBlitzTarget = target;
      _currentBlitzOptions = options;
      _selectedBlitzOption = null;
    });
  }

  void _answerBlitzOption(String chosen) {
    if (!_blitzRunning ||
        _selectedBlitzOption != null ||
        _currentBlitzTarget == null) {
      return;
    }
    _blitzAdvanceTimer?.cancel();
    final targetWord = _currentBlitzTarget!.word;
    final isCorrect =
        chosen.trim().toLowerCase() == targetWord.trim().toLowerCase();
    playAppSoundEffect(isCorrect ? 'correct' : 'wrong');

    setState(() {
      _selectedBlitzOption = chosen;
      _blitzQuestionsAnswered++;
      if (isCorrect) {
        _blitzCorrectCount++;
        _streakCombo++;
        if (_streakCombo > _bestStreakCombo) {
          _bestStreakCombo = _streakCombo;
        }
        _blitzScore += 1;
      } else {
        _streakCombo = 0;
      }
    });

    _blitzAdvanceTimer = Timer(
      Duration(milliseconds: isCorrect ? 1500 : 420),
      () {
        if (!mounted || !_blitzRunning) return;
        _loadNextBlitzQuestion();
      },
    );
  }

  void _claimBlitzProgressAndFinish({bool isEarlyExit = false}) {
    _blitzTimer?.cancel();
    _blitzAdvanceTimer?.cancel();
    final effectiveMax = max(10, _blitzQuestionsAnswered);
    if (!_blitzAwardedThisRound && (_blitzScore > 0 || !isEarlyExit)) {
      _blitzAwardedThisRound = true;
      widget.onCompleted?.call(_blitzScore, effectiveMax);
    }
  }

  void _finishBlitzRound() {
    _claimBlitzProgressAndFinish(isEarlyExit: false);
    if (!mounted) return;
    setState(() {
      _blitzRunning = false;
      _blitzFinished = true;
    });
  }

  Widget _buildWhatYouEarnBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFEEF2FF), Color(0xFFF5F3FF)],
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.indigo.shade100),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.auto_awesome_rounded,
            size: 18,
            color: Color(0xFF4F46E5),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'What You Earn: 💎 +1 pt per correct Blitz answer • 📚 +5 pts per Flashcard set • 📈 Replays only add points above your best score • 🔥 Daily Streak • 🎡 1,000-Pt Wheel • 🚀 Word Blitz Master Badge',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                height: 1.35,
                color: Color(0xFF312E81),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewport = MediaQuery.sizeOf(context);
    final isShort = viewport.height < 520;
    final PreferredSizeWidget tabBar = isShort
        ? PreferredSize(
            preferredSize: const Size.fromHeight(44),
            child: TabBar(
              controller: _tabController,
              labelColor: Colors.indigo.shade900,
              unselectedLabelColor: Colors.grey.shade700,
              indicatorColor: Colors.indigo,
              labelPadding: const EdgeInsets.symmetric(horizontal: 8),
              tabs: const [
                Tab(
                  height: 44,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.style_rounded, size: 18),
                        SizedBox(width: 6),
                        Text('1. Flip Flashcards'),
                      ],
                    ),
                  ),
                ),
                Tab(
                  height: 44,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.bolt_rounded, size: 18),
                        SizedBox(width: 6),
                        Text('2. ⚡ 60s Word Blitz'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
        : TabBar(
            controller: _tabController,
            labelColor: Colors.indigo.shade900,
            unselectedLabelColor: Colors.grey.shade700,
            indicatorColor: Colors.indigo,
            labelPadding: const EdgeInsets.symmetric(horizontal: 8),
            tabs: const [
              Tab(
                icon: Icon(Icons.style_rounded),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text('1. Flip Flashcards', maxLines: 1),
                ),
              ),
              Tab(
                icon: Icon(Icons.bolt_rounded),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text('2. ⚡ 60s Word Blitz', maxLines: 1),
                ),
              ),
            ],
          );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (_blitzRunning && !_blitzFinished) {
          _claimBlitzProgressAndFinish(isEarlyExit: true);
        } else {
          _blitzTimer?.cancel();
        }
        if (mounted) {
          Navigator.of(context).pop(result);
        }
      },
      child: Scaffold(
        backgroundColor: widget.backgroundColor,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          foregroundColor: const Color(0xFF0F172A),
          iconTheme: const IconThemeData(color: Color(0xFF0F172A)),
          flexibleSpace: Stack(
            fit: StackFit.expand,
            children: [
              const LiquidGlassAppBarBackground(),
              // Solid light scrim guarantees dark title/back-arrow contrast on
              // any wallpaper or theme.
              ColoredBox(color: Colors.white.withValues(alpha: 0.90)),
            ],
          ),
          title: Text(
            '${widget.unitTitle} • Flashcards & Word Blitz',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
          bottom: tabBar,
        ),
        body: LiquidGlassBackdrop(
          baseColor: widget.backgroundColor,
          child: SafeArea(
            top: false,
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildFlipFlashcardsTab(),
                _buildWordBlitzTab(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------------------------------
  // UI FOR TAB 1: FLIP FLASHCARDS
  // --------------------------------------------------------------------------
  Widget _buildFlipFlashcardsTab() {
    final current = _studyWords[_cardIdx];
    final meta = _metaForWord(current);
    final targetSetCount = _flashcardTargetSetCount;
    final reviewedCount = _flippedCardIndices.length;
    final viewport = MediaQuery.sizeOf(context);
    final isShort = viewport.height < 520;
    final isNarrow = viewport.width < 380;

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all((isShort || isNarrow) ? 12 : 18),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildWhatYouEarnBanner(),
              SizedBox(height: isShort ? 8 : 12),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Chip(
                      backgroundColor: Colors.white,
                      side: BorderSide(color: Colors.indigo.shade200),
                      avatar: const Icon(
                        Icons.style_rounded,
                        size: 16,
                        color: Color(0xFF312E81),
                      ),
                      label: Text(
                        'Card ${_cardIdx + 1} of ${_studyWords.length}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: _flashcardRewardClaimed
                            ? Colors.green.shade50
                            : Colors.amber.shade50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: _flashcardRewardClaimed
                              ? Colors.green.shade300
                              : Colors.amber.shade300,
                        ),
                      ),
                      child: Text(
                        _flashcardRewardClaimed
                            ? '✅ Reviewed $reviewedCount / $targetSetCount cards → +5 pts unlocked!'
                            : '📚 Reviewed $reviewedCount / $targetSetCount cards → Flip to unlock +5 pts!',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: _flashcardRewardClaimed
                              ? Colors.green.shade800
                              : Colors.amber.shade900,
                        ),
                      ),
                    ),
                    FilledButton.tonalIcon(
                      style: _kTonalButtonStyle,
                      onPressed: () => speakWordAloud(current.word),
                      icon: const Icon(Icons.volume_up_rounded, size: 18),
                      label: const Text('Pronounce Word'),
                    ),
                  ],
                ),
              ),
              SizedBox(height: isShort ? 8 : 12),
              _buildFlashcardDeckArea(current, meta, isShort, isNarrow),
              SizedBox(height: isShort ? 10 : 16),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  OutlinedButton.icon(
                    style: _kOutlinedButtonStyle,
                    onPressed: _prevCard,
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: const Text('Previous'),
                  ),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF4338CA),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: isNarrow ? 16 : 22,
                        vertical: isShort ? 10 : 12,
                      ),
                    ),
                    onPressed: _flipCard,
                    icon: const Icon(Icons.flip_rounded),
                    label: Text(_isFlipped ? 'Show Front' : 'Flip Card'),
                  ),
                  OutlinedButton.icon(
                    style: _kOutlinedButtonStyle,
                    onPressed: _nextCard,
                    icon: const Icon(Icons.arrow_forward_rounded),
                    label: const Text('Next'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFlashcardDeckArea(
    VocabWord word,
    _WordStudyMeta meta,
    bool isShort,
    bool isNarrow,
  ) {
    final viewport = MediaQuery.sizeOf(context);
    final double maxAvailWidth =
        (viewport.width - (isNarrow ? 24 : 36)).clamp(160.0, 340.0);
    final double cardWidth = isShort
        ? min(192.0, maxAvailWidth - 36.0)
        : isNarrow
            ? min(230.0, maxAvailWidth - 36.0)
            : min(268.0, maxAvailWidth - 36.0);

    final Widget behindDeck = meta.isGrammar
        ? _buildGrammarOffsetStack()
        : _buildVocabFannedDeck();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: SizedBox(
        width: cardWidth,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Positioned.fill(child: IgnorePointer(child: behindDeck)),
            GestureDetector(
              onTap: _flipCard,
              child: AnimatedBuilder(
                animation: _flipAnimation,
                builder: (context, _) {
                  final double t = _flipAnimation.value;
                  final bool showBack = t >= 0.5;
                  final double angle = showBack ? (t - 1.0) * pi : t * pi;
                  final Matrix4 transform = angle == 0.0
                      ? Matrix4.identity()
                      : (Matrix4.identity()
                        ..setEntry(3, 2, 0.0012)
                        ..rotateY(angle));
                  return Transform(
                    alignment: Alignment.center,
                    transform: transform,
                    child: showBack
                        ? _buildFlashcardBack(word, meta)
                        : _buildFlashcardFront(word, meta),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVocabFannedDeck() {
    const angles = [-0.048, 0.044, -0.026, 0.024];
    const offsets = [
      Offset(-7, 5),
      Offset(7, 4),
      Offset(-4, 2),
      Offset(4, 1),
    ];
    return Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.none,
      children: [
        for (var i = 0; i < _kFannedPastelColors.length; i++)
          Transform.translate(
            offset: offsets[i],
            child: Transform.rotate(
              angle: angles[i],
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: _kFannedPastelColors[i],
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.85),
                    width: 1.4,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildGrammarOffsetStack() {
    return Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.none,
      children: [
        Transform.translate(
          offset: const Offset(8, 8),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFCBD5E1), width: 1.4),
            ),
          ),
        ),
        Transform.translate(
          offset: const Offset(4, 4),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFCBD5E1), width: 1.4),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.07),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFrontWordLabel(String word, bool isShort, bool isNarrow) {
    final trimmed = word.trim();
    final fontSize = isShort ? 21.0 : (isNarrow ? 23.0 : 26.0);
    final style = TextStyle(
      fontSize: fontSize,
      fontWeight: FontWeight.w900,
      color: const Color(0xFF0F172A),
      height: 1.15,
    );
    if (!trimmed.contains(' ')) {
      return FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(trimmed, maxLines: 1, textAlign: TextAlign.center, style: style),
      );
    }
    return Text(
      trimmed,
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: style,
    );
  }

  Widget _buildFlashcardFront(VocabWord word, _WordStudyMeta meta) {
    final viewport = MediaQuery.sizeOf(context);
    final isShort = viewport.height < 520;
    final isNarrow = viewport.width < 380;
    final themeIdx = _cardIdx % 6;

    if (meta.isGrammar) {
      final gTheme = _kGrammarCardThemes[themeIdx];
      return AspectRatio(
        aspectRatio: 0.67,
        child: Card(
          key: ValueKey('front_${word.id}_$_cardIdx'),
          elevation: 7,
          margin: EdgeInsets.zero,
          color: Colors.white,
          surfaceTintColor: Colors.transparent,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: gTheme.primaryColor, width: 2.0),
          ),
          child: CustomPaint(
            painter: _GrammarFramePatternPainter(
              patternIndex: themeIdx,
              theme: gTheme,
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                padding: EdgeInsets.all(isShort ? 10 : 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: _buildEngagementWordImage(word.primaryImage),
                        ),
                      ),
                    ),
                    SizedBox(height: isShort ? 8 : 12),
                    _buildFrontWordLabel(word.word, isShort, isNarrow),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final vTheme = _kVocabCardThemes[themeIdx];
    return AspectRatio(
      aspectRatio: 0.67,
      child: Card(
        key: ValueKey('front_${word.id}_$_cardIdx'),
        elevation: 7,
        margin: EdgeInsets.zero,
        color: vTheme.accentColor,
        surfaceTintColor: Colors.transparent,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: vTheme.borderColor, width: 1.8),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: vTheme.gradientColors,
            ),
          ),
          child: CustomPaint(
            foregroundPainter: const _CornerBinderRingPainter(onRight: true),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                isShort ? 10 : 13,
                isShort ? 30 : 34,
                isShort ? 10 : 13,
                isShort ? 10 : 13,
              ),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                padding: EdgeInsets.all(isShort ? 10 : 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.10),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: _buildEngagementWordImage(word.primaryImage),
                        ),
                      ),
                    ),
                    SizedBox(height: isShort ? 8 : 12),
                    _buildFrontWordLabel(word.word, isShort, isNarrow),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackScrollableContent(Widget child) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 34, 14, 14),
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(child: child),
          ),
        ),
      ),
    );
  }

  Widget _buildCardSpeakerButton(String spokenText, Color iconColor) {
    return Positioned(
      top: 4,
      right: 4,
      child: IconButton(
        tooltip: 'Pronounce',
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints.tightFor(width: 34, height: 34),
        onPressed: () => speakWordAloud(spokenText),
        icon: Icon(Icons.volume_up_rounded, size: 20, color: iconColor),
      ),
    );
  }

  Widget _buildFlashcardBack(VocabWord word, _WordStudyMeta meta) {
    final viewport = MediaQuery.sizeOf(context);
    final isShort = viewport.height < 520;
    final themeIdx = _cardIdx % 6;

    if (meta.isGrammar) {
      final gTheme = _kGrammarCardThemes[themeIdx];
      final bool showTarget = meta.hasGrammarTarget &&
          meta.grammarTarget.trim().toLowerCase() !=
              word.word.trim().toLowerCase();
      final String spoken = showTarget ? meta.grammarTarget : word.word;

      return AspectRatio(
        aspectRatio: 0.67,
        child: Card(
          key: ValueKey('back_${word.id}_$_cardIdx'),
          elevation: 7,
          margin: EdgeInsets.zero,
          color: Colors.white,
          surfaceTintColor: Colors.transparent,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: gTheme.primaryColor, width: 2.0),
          ),
          child: CustomPaint(
            painter: _GrammarFramePatternPainter(
              patternIndex: themeIdx,
              theme: gTheme,
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Stack(
                  children: [
                    _buildBackScrollableContent(
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (showTarget) ...[
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                meta.grammarTarget,
                                key: const ValueKey('flashcard_back_answer'),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: isShort ? 30 : 38,
                                  fontWeight: FontWeight.w900,
                                  color: gTheme.textAccentColor,
                                ),
                              ),
                            ),
                            SizedBox(height: isShort ? 6 : 10),
                          ],
                          if (meta.khmer.isNotEmpty) ...[
                            Text(
                              meta.khmer,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isShort ? 17 : 20,
                                fontWeight: FontWeight.w900,
                                color: const Color(0xFF0F172A),
                              ),
                            ),
                            SizedBox(height: isShort ? 8 : 12),
                          ],
                          Container(
                            width: 44,
                            height: 2.5,
                            decoration: BoxDecoration(
                              color: gTheme.primaryColor.withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(99),
                            ),
                          ),
                          SizedBox(height: isShort ? 8 : 12),
                          Text(
                            meta.grammarExample,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: isShort ? 13 : 14.5,
                              fontWeight: FontWeight.w500,
                              height: 1.4,
                              color: const Color(0xFF334155),
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildCardSpeakerButton(spoken, gTheme.textAccentColor),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final vTheme = _kVocabCardThemes[themeIdx];
    return AspectRatio(
      aspectRatio: 0.67,
      child: Card(
        key: ValueKey('back_${word.id}_$_cardIdx'),
        elevation: 7,
        margin: EdgeInsets.zero,
        color: vTheme.accentColor,
        surfaceTintColor: Colors.transparent,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: vTheme.borderColor, width: 1.8),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: vTheme.gradientColors,
            ),
          ),
          child: CustomPaint(
            foregroundPainter: const _CornerBinderRingPainter(onRight: false),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                isShort ? 10 : 13,
                isShort ? 30 : 34,
                isShort ? 10 : 13,
                isShort ? 10 : 13,
              ),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFDF7),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.10),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    _buildBackScrollableContent(
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (meta.khmer.isNotEmpty) ...[
                            Text(
                              meta.khmer,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isShort ? 18 : 21,
                                fontWeight: FontWeight.w900,
                                color: const Color(0xFF0F172A),
                              ),
                            ),
                            SizedBox(height: isShort ? 8 : 12),
                            Container(
                              width: 44,
                              height: 2.5,
                              decoration: BoxDecoration(
                                color:
                                    vTheme.accentColor.withValues(alpha: 0.35),
                                borderRadius: BorderRadius.circular(99),
                              ),
                            ),
                            SizedBox(height: isShort ? 8 : 12),
                          ],
                          Text(
                            meta.clueOrExample,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: isShort ? 13 : 14.5,
                              fontWeight: FontWeight.w500,
                              height: 1.42,
                              color: const Color(0xFF334155),
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildCardSpeakerButton(word.word, const Color(0xFF334155)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------------------------------
  // UI FOR TAB 2: 60-SECOND WORD BLITZ
  // --------------------------------------------------------------------------
  Widget _buildWordBlitzTab() {
    final viewport = MediaQuery.sizeOf(context);
    final isShort = viewport.height < 520;
    final isNarrow = viewport.width < 380;
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all((isShort || isNarrow) ? 12 : 18),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: !_blitzRunning && !_blitzFinished
              ? _buildBlitzStartCard()
              : _blitzFinished
                  ? _buildBlitzSummaryCard()
                  : _buildBlitzActiveCard(),
        ),
      ),
    );
  }

  Widget _buildBlitzStartCard() {
    final viewport = MediaQuery.sizeOf(context);
    final isShort = viewport.height < 520;
    final isNarrow = viewport.width < 380;
    return Card(
      elevation: 6,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: Colors.indigo.shade100, width: 1.5),
      ),
      child: Padding(
        padding: EdgeInsets.all((isShort || isNarrow) ? 18 : 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(isShort ? 12 : 16),
              decoration: BoxDecoration(
                color: Colors.amber.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.bolt_rounded,
                size: isShort ? 40 : 56,
                color: const Color(0xFFD97706),
              ),
            ),
            SizedBox(height: isShort ? 10 : 14),
            Text(
              '⚡ 60-Second Word Blitz!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: (isShort || isNarrow) ? 20 : 24,
                fontWeight: FontWeight.w900,
                color: const Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Answer as many vocabulary clues as you can before the 60-second timer runs out! Earn +1 pt per correct answer, build your streak, and unlock the "Word Blitz Master" badge!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: Color(0xFF475569),
              ),
            ),
            SizedBox(height: isShort ? 10 : 14),
            _buildWhatYouEarnBanner(),
            SizedBox(height: isShort ? 14 : 20),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFC2410C),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: isNarrow ? 20 : 32,
                  vertical: isShort ? 12 : 16,
                ),
              ),
              onPressed: _startBlitz,
              icon: const Icon(Icons.play_arrow_rounded, size: 26),
              label: Text(
                'Start 60-Second Blitz!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isNarrow ? 15.5 : 17,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBlitzActiveCard() {
    final target = _currentBlitzTarget!;
    final meta = _metaForWord(target);
    final sanitizedMeaning = _blitzSanitizedMeaning(target, meta);
    final sanitizedClue = _blitzSanitizedClue(target, meta);
    final progress = _secondsLeft / _blitzDurationSeconds;
    final viewport = MediaQuery.sizeOf(context);
    final isShort = viewport.height < 520;
    final isNarrow = viewport.width < 380;

    return Card(
      elevation: 6,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: Colors.indigo.shade100, width: 1.5),
      ),
      child: Padding(
        padding: EdgeInsets.all((isShort || isNarrow) ? 16 : 22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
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
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _secondsLeft <= 10
                          ? Colors.red.shade100
                          : Colors.indigo.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.timer_rounded,
                          size: 18,
                          color: _secondsLeft <= 10 ? Colors.red.shade800 : Colors.indigo.shade900,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${_secondsLeft}s',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 15,
                            color: _secondsLeft <= 10
                                ? Colors.red.shade800
                                : Colors.indigo.shade900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '🔥 Streak: $_streakCombo',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                        color: Colors.orange.shade900,
                      ),
                    ),
                  ),
                  Text(
                    'Score: $_blitzScore pts',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                minHeight: 8,
                backgroundColor: Colors.grey.shade200,
                color: _secondsLeft <= 10 ? Colors.red : Colors.deepOrange,
              ),
            ),
            SizedBox(height: isShort ? 12 : 18),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(isShort ? 12 : 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.indigo.shade100),
              ),
              child: Column(
                children: [
                  if (target.primaryImage.isNotEmpty) ...[
                    SizedBox(
                      height: isShort ? 76 : 110,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: _buildEngagementWordImage(target.primaryImage),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                  if (sanitizedMeaning.isNotEmpty) ...[
                    Text(
                      sanitizedMeaning,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: (isShort || isNarrow) ? 16 : 18,
                        fontWeight: FontWeight.w900,
                        color: Colors.indigo,
                      ),
                    ),
                    const SizedBox(height: 6),
                  ],
                  Text(
                    sanitizedClue,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF334155),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: isShort ? 12 : 16),
            ..._currentBlitzOptions.map((opt) {
              final isSelected = _selectedBlitzOption == opt;
              final isRight =
                  opt.trim().toLowerCase() == target.word.trim().toLowerCase();
              Color bg = Colors.white;
              Color border = Colors.grey.shade300;
              if (_selectedBlitzOption != null) {
                if (isRight) {
                  bg = Colors.green.shade50;
                  border = Colors.green;
                } else if (isSelected) {
                  bg = Colors.red.shade50;
                  border = Colors.red;
                }
              }
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  onTap: _selectedBlitzOption != null
                      ? null
                      : () => _answerBlitzOption(opt),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: isShort ? 10 : 13,
                    ),
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: border, width: 1.8),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            opt,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ),
                        if (_selectedBlitzOption != null && isRight)
                          const Icon(Icons.check_circle, color: Colors.green),
                        if (_selectedBlitzOption != null &&
                            isSelected &&
                            !isRight)
                          const Icon(Icons.cancel, color: Colors.red),
                      ],
                    ),
                  ),
                ),
              );
            }),
            if (_selectedBlitzOption != null &&
                _selectedBlitzOption!.trim().toLowerCase() ==
                    target.word.trim().toLowerCase()) ...[
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green.shade300),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      size: 18,
                      color: Colors.green.shade700,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        '✓ Correct!',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 14,
                          color: Colors.green.shade800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (_blitzScore > 0) ...[
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: OutlinedButton.icon(
                  style: _kOutlinedButtonStyle,
                  onPressed: _finishBlitzRound,
                  icon: const Icon(Icons.check_circle_outline_rounded, size: 18),
                  label: Text(
                    'Finish & Claim Score (+$_blitzScore pts)',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBlitzSummaryCard() {
    final viewport = MediaQuery.sizeOf(context);
    final isShort = viewport.height < 520;
    final isNarrow = viewport.width < 380;
    return Card(
      elevation: 6,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: Colors.indigo.shade100, width: 1.5),
      ),
      child: Padding(
        padding: EdgeInsets.all((isShort || isNarrow) ? 18 : 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('🚀', style: TextStyle(fontSize: isShort ? 42 : 54)),
            const SizedBox(height: 8),
            Text(
              'Word Blitz Complete!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: (isShort || isNarrow) ? 20 : 24,
                fontWeight: FontWeight.w900,
                color: const Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Great speed, ${widget.studentName}! You earned $_blitzScore points!',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF475569),
              ),
            ),
            SizedBox(height: isShort ? 12 : 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.indigo.shade100),
              ),
              child: Column(
                children: [
                  _buildSummaryRow('Total Blitz Points', '$_blitzScore pts'),
                  const Divider(height: 16),
                  _buildSummaryRow(
                    'Correct Answers',
                    '$_blitzCorrectCount / $_blitzQuestionsAnswered',
                  ),
                  const Divider(height: 16),
                  _buildSummaryRow(
                    'Best Streak Combo',
                    '🔥 $_bestStreakCombo in a row',
                  ),
                ],
              ),
            ),
            SizedBox(height: isShort ? 14 : 20),
            Wrap(
              spacing: 12,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFC2410C),
                foregroundColor: Colors.white,
                  ),
                  onPressed: _startBlitz,
                  icon: const Icon(Icons.replay_rounded),
                  label: const Text('Play Blitz Again'),
                ),
                OutlinedButton.icon(
                  style: _kOutlinedButtonStyle,
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Back to Unit'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF334155),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 16,
              color: Colors.indigo,
            ),
          ),
        ),
      ],
    );
  }
}
