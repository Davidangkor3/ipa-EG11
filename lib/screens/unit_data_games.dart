import 'dart:async';
import 'dart:math';
import 'dart:ui' show PointerDeviceKind;
import 'package:flutter/material.dart';
import '../main.dart';
import '../models/unit_seed_bundle.dart';
import '../utils/app_logic_helpers.dart';
export '../models/unit_seed_bundle.dart';

/// Builds the appropriate data-driven game screen for a [UnitDataGameSpec]
/// (Games 1–4 per unit lesson; Game 5 uses [ReadAlongPassageGameScreen]).
Widget? buildDataUnitGameScreen({
  required String gameId,
  required UnitDataGameSpec spec,
  required String studentName,
  required Color backgroundColor,
  required void Function(int score, int maxScore) onCompleted,
}) {
  return switch (spec) {
    SorterGameSpec() => DataSorterGameScreen(
        gameId: gameId,
        spec: spec,
        studentName: studentName,
        backgroundColor: backgroundColor,
        onCompleted: onCompleted,
      ),
    QuizDetectiveGameSpec() => DataQuizDetectiveGameScreen(
        gameId: gameId,
        spec: spec,
        studentName: studentName,
        backgroundColor: backgroundColor,
        onCompleted: onCompleted,
      ),
    SentenceBuilderGameSpec() => DataSentenceBuilderGameScreen(
        gameId: gameId,
        spec: spec,
        studentName: studentName,
        backgroundColor: backgroundColor,
        onCompleted: onCompleted,
      ),
    WordScrambleGameSpec() => DataWordScrambleGameScreen(
        gameId: gameId,
        spec: spec,
        studentName: studentName,
        backgroundColor: backgroundColor,
        onCompleted: onCompleted,
      ),
  };
}

// ============================================================================
// DETERMINISTIC VISUAL THEME & MECHANIC VARIETY SYSTEM
// ============================================================================

enum _AppBarStyle {
  solidGradient,
  parchmentRibbon,
  darkStudio,
  blueprintHeader,
  glassPill,
}

enum _ProgressStyle {
  segmentedSteps,
  streakMeter,
  starRail,
  progressPill,
}

enum _SorterMode {
  flashCardBuckets,
  chipPoolMatrix,
  rapidBeltStreak,
}

enum _QuizMode {
  evidenceDossier,
  buzzerGridArena,
  notebookSplitOrMatch,
}

enum _SentenceMode {
  magneticTileRail,
  proofreaderNotebook,
  manuscriptTimeline,
}

enum _ScrambleMode {
  classicLetterRack,
  safeDialCodeGuesser,
  missingVowelsFlashDecoder,
}

class _GameVisualTheme {
  final String name;
  final IconData motifIcon;
  final Color primary;
  final Color secondary;
  final Color accent;
  final Color scaffoldBg;
  final Color cardBg;
  final Color subSurfaceBg;
  final Color cardBorder;
  final double cardBorderWidth;
  final Color textPrimary;
  final Color textSecondary;
  final Color promptGradientStart;
  final Color promptGradientEnd;
  final bool isDarkSurface;
  final _AppBarStyle appBarStyle;
  final _ProgressStyle progressStyle;

  const _GameVisualTheme({
    required this.name,
    required this.motifIcon,
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.scaffoldBg,
    required this.cardBg,
    required this.subSurfaceBg,
    required this.cardBorder,
    this.cardBorderWidth = 2.0,
    required this.textPrimary,
    required this.textSecondary,
    required this.promptGradientStart,
    required this.promptGradientEnd,
    this.isDarkSurface = false,
    required this.appBarStyle,
    required this.progressStyle,
  });

  _GameVisualTheme copyWith({
    Color? promptGradientStart,
    Color? promptGradientEnd,
    _AppBarStyle? appBarStyle,
    _ProgressStyle? progressStyle,
  }) {
    return _GameVisualTheme(
      name: name,
      motifIcon: motifIcon,
      primary: primary,
      secondary: secondary,
      accent: accent,
      scaffoldBg: scaffoldBg,
      cardBg: cardBg,
      subSurfaceBg: subSurfaceBg,
      cardBorder: cardBorder,
      cardBorderWidth: cardBorderWidth,
      textPrimary: textPrimary,
      textSecondary: textSecondary,
      promptGradientStart: promptGradientStart ?? this.promptGradientStart,
      promptGradientEnd: promptGradientEnd ?? this.promptGradientEnd,
      isDarkSurface: isDarkSurface,
      appBarStyle: appBarStyle ?? this.appBarStyle,
      progressStyle: progressStyle ?? this.progressStyle,
    );
  }

  Color resolvedBackground(Color userBg) {
    if (isDarkSurface) return scaffoldBg;
    return Color.lerp(scaffoldBg, userBg, 0.14) ?? scaffoldBg;
  }

  Color get choiceBg =>
      isDarkSurface ? subSurfaceBg : Color.lerp(primary, Colors.white, 0.92)!;

  Color get choiceBorder =>
      isDarkSurface ? cardBorder : Color.lerp(primary, Colors.white, 0.52)!;

  Color get pillBg =>
      isDarkSurface ? Colors.white.withValues(alpha: 0.12) : subSurfaceBg;
}

const List<_GameVisualTheme> _kGameVisualThemes = [
  // 1. Compass Adventure Emerald
  _GameVisualTheme(
    name: 'Compass Adventure',
    motifIcon: Icons.explore_rounded,
    primary: Color(0xFF047857),
    secondary: Color(0xFF0D9488),
    accent: Color(0xFFF59E0B),
    scaffoldBg: Color(0xFFECFDF5),
    cardBg: Color(0xFFFFFFFF),
    subSurfaceBg: Color(0xFFF0FDF4),
    cardBorder: Color(0xFF6EE7B7),
    textPrimary: Color(0xFF064E3B),
    textSecondary: Color(0xFF334155),
    promptGradientStart: Color(0xFF065F46),
    promptGradientEnd: Color(0xFF0D9488),
    appBarStyle: _AppBarStyle.solidGradient,
    progressStyle: _ProgressStyle.segmentedSteps,
  ),
  // 2. Royal Gold Parchment
  _GameVisualTheme(
    name: 'Royal Parchment',
    motifIcon: Icons.workspace_premium_rounded,
    primary: Color(0xFF92400E),
    secondary: Color(0xFFB45309),
    accent: Color(0xFFD97706),
    scaffoldBg: Color(0xFFFFFBEB),
    cardBg: Color(0xFFFFFDF7),
    subSurfaceBg: Color(0xFFFEF3C7),
    cardBorder: Color(0xFFF59E0B),
    cardBorderWidth: 2.5,
    textPrimary: Color(0xFF451A03),
    textSecondary: Color(0xFF78350F),
    promptGradientStart: Color(0xFF78350F),
    promptGradientEnd: Color(0xFFD97706),
    appBarStyle: _AppBarStyle.parchmentRibbon,
    progressStyle: _ProgressStyle.starRail,
  ),
  // 3. Angkor Sandstone & Jade
  _GameVisualTheme(
    name: 'Angkor Sandstone & Jade',
    motifIcon: Icons.temple_buddhist_rounded,
    primary: Color(0xFF115E59),
    secondary: Color(0xFFB45309),
    accent: Color(0xFFEAB308),
    scaffoldBg: Color(0xFFFAF5EE),
    cardBg: Color(0xFFFFFDF9),
    subSurfaceBg: Color(0xFFF5EFE6),
    cardBorder: Color(0xFFD97706),
    cardBorderWidth: 2.2,
    textPrimary: Color(0xFF134E4A),
    textSecondary: Color(0xFF57534E),
    promptGradientStart: Color(0xFF115E59),
    promptGradientEnd: Color(0xFF9A3412),
    appBarStyle: _AppBarStyle.solidGradient,
    progressStyle: _ProgressStyle.segmentedSteps,
  ),
  // 4. Neon Quiz Studio
  _GameVisualTheme(
    name: 'Neon Quiz Studio',
    motifIcon: Icons.live_tv_rounded,
    primary: Color(0xFF06B6D4),
    secondary: Color(0xFFF43F5E),
    accent: Color(0xFF22D3EE),
    scaffoldBg: Color(0xFF0B1120),
    cardBg: Color(0xFF162032),
    subSurfaceBg: Color(0xFF1E293B),
    cardBorder: Color(0xFF22D3EE),
    textPrimary: Color(0xFFF8FAFC),
    textSecondary: Color(0xFFCBD5E1),
    promptGradientStart: Color(0xFF0E7490),
    promptGradientEnd: Color(0xFFBE123C),
    isDarkSurface: true,
    appBarStyle: _AppBarStyle.darkStudio,
    progressStyle: _ProgressStyle.streakMeter,
  ),
  // 5. Midnight Mystery Violet
  _GameVisualTheme(
    name: 'Midnight Mystery',
    motifIcon: Icons.auto_awesome_rounded,
    primary: Color(0xFF6D28D9),
    secondary: Color(0xFF4C1D95),
    accent: Color(0xFFFBBF24),
    scaffoldBg: Color(0xFF2E1065),
    cardBg: Color(0xFFFAF5FF),
    subSurfaceBg: Color(0xFFF3E8FF),
    cardBorder: Color(0xFFA78BFA),
    cardBorderWidth: 2.5,
    textPrimary: Color(0xFF2E1065),
    textSecondary: Color(0xFF4C1D95),
    promptGradientStart: Color(0xFF3B0764),
    promptGradientEnd: Color(0xFF7C3AED),
    appBarStyle: _AppBarStyle.solidGradient,
    progressStyle: _ProgressStyle.starRail,
  ),
  // 6. Blueprint Invention Indigo
  _GameVisualTheme(
    name: 'Invention Blueprint',
    motifIcon: Icons.architecture_rounded,
    primary: Color(0xFF1D4ED8),
    secondary: Color(0xFF0284C7),
    accent: Color(0xFF38BDF8),
    scaffoldBg: Color(0xFFEFF6FF),
    cardBg: Color(0xFFFFFFFF),
    subSurfaceBg: Color(0xFFDBEAFE),
    cardBorder: Color(0xFF3B82F6),
    textPrimary: Color(0xFF1E3A8A),
    textSecondary: Color(0xFF334155),
    promptGradientStart: Color(0xFF1E3A8A),
    promptGradientEnd: Color(0xFF2563EB),
    appBarStyle: _AppBarStyle.blueprintHeader,
    progressStyle: _ProgressStyle.progressPill,
  ),
  // 7. Fresh Mint Health Lab
  _GameVisualTheme(
    name: 'Fresh Mint Lab',
    motifIcon: Icons.science_rounded,
    primary: Color(0xFF0F766E),
    secondary: Color(0xFF10B981),
    accent: Color(0xFF0284C7),
    scaffoldBg: Color(0xFFF0FDFA),
    cardBg: Color(0xFFFFFFFF),
    subSurfaceBg: Color(0xFFCCFBF1),
    cardBorder: Color(0xFF2DD4BF),
    textPrimary: Color(0xFF134E4A),
    textSecondary: Color(0xFF475569),
    promptGradientStart: Color(0xFF0F766E),
    promptGradientEnd: Color(0xFF059669),
    appBarStyle: _AppBarStyle.glassPill,
    progressStyle: _ProgressStyle.progressPill,
  ),
  // 8. Warm Chalkboard Workshop
  _GameVisualTheme(
    name: 'Chalkboard Workshop',
    motifIcon: Icons.edit_note_rounded,
    primary: Color(0xFF22C55E),
    secondary: Color(0xFFFDE047),
    accent: Color(0xFFFDE047),
    scaffoldBg: Color(0xFF292524),
    cardBg: Color(0xFF1A3A2B),
    subSurfaceBg: Color(0xFF244D3A),
    cardBorder: Color(0xFFB45309),
    cardBorderWidth: 3.5,
    textPrimary: Color(0xFFFEFCE8),
    textSecondary: Color(0xFFBBF7D0),
    promptGradientStart: Color(0xFF14532D),
    promptGradientEnd: Color(0xFF166534),
    isDarkSurface: true,
    appBarStyle: _AppBarStyle.darkStudio,
    progressStyle: _ProgressStyle.streakMeter,
  ),
  // 9. Sunset Coral Carnival
  _GameVisualTheme(
    name: 'Sunset Carnival',
    motifIcon: Icons.celebration_rounded,
    primary: Color(0xFFBE123C),
    secondary: Color(0xFFEA580C),
    accent: Color(0xFFFACC15),
    scaffoldBg: Color(0xFFFFF1F2),
    cardBg: Color(0xFFFFFFFF),
    subSurfaceBg: Color(0xFFFFE4E6),
    cardBorder: Color(0xFFFB7185),
    textPrimary: Color(0xFF881337),
    textSecondary: Color(0xFF475569),
    promptGradientStart: Color(0xFFBE123C),
    promptGradientEnd: Color(0xFFEA580C),
    appBarStyle: _AppBarStyle.solidGradient,
    progressStyle: _ProgressStyle.streakMeter,
  ),
  // 10. Oceanic Sky Explorer
  _GameVisualTheme(
    name: 'Oceanic Explorer',
    motifIcon: Icons.sailing_rounded,
    primary: Color(0xFF0369A1),
    secondary: Color(0xFF0284C7),
    accent: Color(0xFFF59E0B),
    scaffoldBg: Color(0xFFF0F9FF),
    cardBg: Color(0xFFFFFFFF),
    subSurfaceBg: Color(0xFFE0F2FE),
    cardBorder: Color(0xFF38BDF8),
    textPrimary: Color(0xFF0C4A6E),
    textSecondary: Color(0xFF334155),
    promptGradientStart: Color(0xFF075985),
    promptGradientEnd: Color(0xFF0284C7),
    appBarStyle: _AppBarStyle.glassPill,
    progressStyle: _ProgressStyle.segmentedSteps,
  ),
];

int _stableStringHash(String input) {
  var hash = 2166136261;
  for (final code in input.codeUnits) {
    hash ^= code;
    hash = (hash * 16777619) & 0x7FFFFFFF;
  }
  return hash;
}

({int chapterIndex, int unitHash, int slot}) _parseGameIdSeed(String gameId) {
  final match = RegExp(
    r'^game_([a-z0-9]+)_(\d+)$',
    caseSensitive: false,
  ).firstMatch(gameId.trim());
  if (match != null) {
    final unitPart = match.group(1)!.toLowerCase();
    final chapterPart = unitPart.replaceFirst(RegExp(r'[ab]$'), '');
    final chapterNum = int.tryParse(chapterPart);
    final slot = int.tryParse(match.group(2)!) ?? 0;
    return (
      chapterIndex: chapterNum ?? _stableStringHash(chapterPart),
      unitHash: _stableStringHash(unitPart),
      slot: slot,
    );
  }
  final h = _stableStringHash(gameId.trim().toLowerCase());
  return (chapterIndex: h, unitHash: h, slot: 0);
}

_GameVisualTheme _resolveGameVisualTheme(
  String gameId,
  UnitDataGameSpec spec,
) {
  final parsed = _parseGameIdSeed(gameId);
  // Lesson pairs (e.g. 2A/2B, 4A/4B, 16A/16B) share the same chapterIndex so
  // they share one cohesive chapter visual theme family, rotating cleanly across
  // distant units, while Games 1–4 inside each lesson vary progress & chrome.
  final baseTheme =
      _kGameVisualThemes[parsed.chapterIndex % _kGameVisualThemes.length];
  if (parsed.slot <= 0) return baseTheme;

  final progressStyle = _ProgressStyle.values[
      (parsed.chapterIndex + parsed.slot) % _ProgressStyle.values.length];
  final swapGradient = parsed.slot.isEven;
  final appBarStyle = baseTheme.isDarkSurface
      ? _AppBarStyle.darkStudio
      : (parsed.slot == 3 ? _AppBarStyle.glassPill : baseTheme.appBarStyle);

  return baseTheme.copyWith(
    progressStyle: progressStyle,
    appBarStyle: appBarStyle,
    promptGradientStart:
        swapGradient ? baseTheme.promptGradientEnd : baseTheme.promptGradientStart,
    promptGradientEnd:
        swapGradient ? baseTheme.promptGradientStart : baseTheme.promptGradientEnd,
  );
}

int _pickModeIndex(String gameId, int optionCount, {required int salt}) {
  final parsed = _parseGameIdSeed(gameId);
  return (parsed.unitHash + parsed.slot * 5 + salt) % optionCount;
}

// ============================================================================
// SHARED VISUAL & PARSING HELPERS
// ============================================================================

Color _parseHexColor(
  String hex, {
  Color fallback = const Color(0xFF4F46E5),
}) {
  var cleaned = hex.trim().replaceAll('#', '');
  if (cleaned.startsWith('0x') || cleaned.startsWith('0X')) {
    cleaned = cleaned.substring(2);
  }
  if (cleaned.length == 6) {
    cleaned = 'FF$cleaned';
  }
  if (cleaned.length != 8) return fallback;
  final parsed = int.tryParse(cleaned, radix: 16);
  return parsed != null ? Color(parsed) : fallback;
}

IconData _resolveIconData(String? iconName) {
  switch ((iconName ?? '').trim().toLowerCase()) {
    case 'folder':
    case 'folder_special':
      return Icons.folder_special_rounded;
    case 'volume':
    case 'sound':
    case 'graphic_eq':
    case 'pronunciation':
      return Icons.graphic_eq_rounded;
    case 'check':
    case 'check_circle':
    case 'must':
    case 'should':
    case 'allow':
      return Icons.check_circle_outline_rounded;
    case 'block':
    case 'cancel':
    case 'mustnt':
    case 'shouldnt':
    case 'prohibit':
      return Icons.block_rounded;
    case 'warning':
    case 'alert':
      return Icons.warning_amber_rounded;
    case 'star':
    case 'sparkles':
      return Icons.auto_awesome_rounded;
    case 'school':
    case 'study':
      return Icons.school_rounded;
    case 'clock':
    case 'present':
    case 'today':
      return Icons.schedule_rounded;
    case 'history':
    case 'past':
      return Icons.history_rounded;
    case 'map':
    case 'place':
    case 'directions':
      return Icons.map_rounded;
    case 'museum':
      return Icons.museum_rounded;
    case 'temple':
    case 'pagoda':
      return Icons.temple_buddhist_rounded;
    case 'globe':
    case 'world':
    case 'public':
      return Icons.public_rounded;
    case 'help':
    case 'question':
    case 'request':
      return Icons.help_outline_rounded;
    case 'handshake':
    case 'permission':
    case 'polite':
      return Icons.handshake_rounded;
    case 'ability':
    case 'bolt':
    case 'can':
      return Icons.bolt_rounded;
    case 'shield':
    case 'rule':
      return Icons.verified_user_rounded;
    case 'thumb_up':
      return Icons.thumb_up_alt_rounded;
    case 'thumb_down':
      return Icons.thumb_down_alt_rounded;
    case 'person':
    case 'people':
      return Icons.person_rounded;
    case 'book':
    case 'read':
      return Icons.menu_book_rounded;
    case 'beach':
    case 'holiday':
      return Icons.beach_access_rounded;
    case 'bus':
    case 'trip':
      return Icons.directions_bus_rounded;
    case 'food':
    case 'restaurant':
      return Icons.restaurant_rounded;
    case 'music':
    case 'song':
      return Icons.music_note_rounded;
    case 'science':
    case 'lab':
      return Icons.science_rounded;
    case 'sports':
    case 'game':
      return Icons.sports_soccer_rounded;
    case 'home':
    case 'house':
      return Icons.home_rounded;
    case 'family':
      return Icons.family_restroom_rounded;
    case 'work':
    case 'job':
      return Icons.work_rounded;
    case 'nature':
    case 'eco':
      return Icons.park_rounded;
    case 'tech':
    case 'computer':
      return Icons.devices_rounded;
    case 'heart':
    case 'health':
      return Icons.favorite_rounded;
    default:
      return Icons.category_rounded;
  }
}

class _ThemedGameAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String modeLabel;
  final int current;
  final int total;
  final int score;
  final _GameVisualTheme theme;

  const _ThemedGameAppBar({
    required this.title,
    required this.modeLabel,
    required this.current,
    required this.total,
    required this.score,
    required this.theme,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final isLightBar = theme.appBarStyle == _AppBarStyle.glassPill;
    final fg = isLightBar ? theme.textPrimary : Colors.white;
    final badgeBg = isLightBar
        ? theme.primary.withValues(alpha: 0.12)
        : Colors.white.withValues(alpha: 0.18);

    Decoration barDecoration;
    switch (theme.appBarStyle) {
      case _AppBarStyle.solidGradient:
        barDecoration = BoxDecoration(
          gradient: LinearGradient(
            colors: [theme.promptGradientStart, theme.promptGradientEnd],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        );
        break;
      case _AppBarStyle.parchmentRibbon:
        barDecoration = BoxDecoration(
          gradient: LinearGradient(
            colors: [theme.primary, theme.secondary],
          ),
          border: Border(
            bottom: BorderSide(color: theme.accent, width: 3),
          ),
        );
        break;
      case _AppBarStyle.darkStudio:
        barDecoration = BoxDecoration(
          color: theme.cardBg,
          border: Border(
            bottom: BorderSide(color: theme.accent, width: 2.5),
          ),
        );
        break;
      case _AppBarStyle.blueprintHeader:
        barDecoration = BoxDecoration(
          color: theme.primary,
          border: Border(
            bottom: BorderSide(color: theme.accent, width: 2),
          ),
        );
        break;
      case _AppBarStyle.glassPill:
        barDecoration = BoxDecoration(
          color: Colors.white.withValues(alpha: 0.94),
          border: Border(
            bottom: BorderSide(color: theme.cardBorder, width: 2),
          ),
        );
        break;
    }

    return AppBar(
      foregroundColor: fg,
      backgroundColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: Container(decoration: barDecoration),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(theme.motifIcon, size: 19, color: fg),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15.5,
                      height: 1.15,
                      fontWeight: FontWeight.w800,
                      color: fg,
                    ),
                  ),
                  Text(
                    modeLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.15,
                      fontWeight: FontWeight.w600,
                      color: fg.withValues(alpha: 0.80),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isLightBar
                      ? theme.cardBorder
                      : Colors.white.withValues(alpha: 0.25),
                ),
              ),
              child: Text(
                '$current/$total • $score★',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 12.5,
                  color: fg,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ThemedGameScaffold extends StatelessWidget {
  final String title;
  final String modeLabel;
  final int current;
  final int total;
  final int score;
  final double maxWidth;
  final _GameVisualTheme theme;
  final Color userBackgroundColor;
  final Widget child;

  const _ThemedGameScaffold({
    required this.title,
    required this.modeLabel,
    required this.current,
    required this.total,
    required this.score,
    this.maxWidth = 720,
    required this.theme,
    required this.userBackgroundColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final bg = theme.resolvedBackground(userBackgroundColor);
    final isNarrow = MediaQuery.sizeOf(context).width < 380;
    return Scaffold(
      backgroundColor: bg,
      appBar: _ThemedGameAppBar(
        title: title,
        modeLabel: modeLabel,
        current: current,
        total: total,
        score: score,
        theme: theme,
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topRight,
            radius: 1.4,
            colors: [
              theme.accent.withValues(alpha: theme.isDarkSurface ? 0.14 : 0.10),
              bg,
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: isNarrow ? 8 : 14,
            vertical: isNarrow ? 10 : 16,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: theme.cardBg,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: theme.cardBorder,
                    width: theme.cardBorderWidth,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: theme.primary.withValues(
                        alpha: theme.isDarkSurface ? 0.28 : 0.12,
                      ),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Padding(
                  padding: EdgeInsets.all(isNarrow ? 12 : 20),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String _minimalGrammarClueForGame({
  String? gameId,
  String? title,
  required String subtitle,
  String? instructions,
}) {
  final id = (gameId ?? '').toLowerCase();
  final titleLower = (title ?? '').toLowerCase();
  final isVocabExt = titleLower.contains('vocabulary') || id.endsWith('_4');
  final hay = '$titleLower $subtitle ${instructions ?? ''}'.toLowerCase();

  if (hay.contains('shouldn\'t') ||
      hay.contains('should vs') ||
      hay.contains('should and shouldn') ||
      id.startsWith('game_5b_')) {
    return isVocabExt ? 'Vocabulary' : 'should / shouldn\'t';
  }
  if (hay.contains('functions of "can"') ||
      hay.contains('can/can\'t') ||
      hay.contains('can / can\'t') ||
      id.startsWith('game_5a_')) {
    return isVocabExt ? 'Vocabulary' : 'can / can\'t';
  }
  if (hay.contains('mustn\'t') ||
      hay.contains('have to') ||
      id.startsWith('game_4a_') ||
      id.startsWith('game_4b_')) {
    return isVocabExt ? 'Vocabulary' : 'can / must / have to';
  }
  if ((hay.contains('-ed') && hay.contains('-ing')) ||
      id.startsWith('game_9a_')) {
    return isVocabExt ? 'Vocabulary' : '-ed / -ing Adjectives';
  }
  if (hay.contains('past continuous')) return 'Past Continuous';
  if (hay.contains('past simple') ||
      id.startsWith('game_2a_') ||
      id.startsWith('game_2b_') ||
      id.startsWith('game_21a_') ||
      id.startsWith('game_21b_')) {
    return isVocabExt ? 'Vocabulary' : 'Past Simple';
  }
  if (hay.contains('present perfect')) return 'Present Perfect';
  if (hay.contains('present simple')) return 'Present Simple';
  if (hay.contains('passive')) return 'Passive Voice';
  if (hay.contains('comparative') || hay.contains('superlative')) {
    return 'Comparatives';
  }
  if (hay.contains('imperative')) return 'Imperatives';
  if (hay.contains('reported speech')) return 'Reported Speech';
  if (hay.contains('will') && hay.contains('won\'t')) return 'will / won\'t';
  if (hay.contains('already') || hay.contains('yet')) return 'already / yet';
  if (hay.contains('too') || hay.contains('enough')) return 'too / enough';
  if (isVocabExt) return 'Vocabulary';
  if (titleLower.contains('grammar') || id.endsWith('_3')) return 'Grammar';
  if (id.endsWith('_1')) return 'Word Sort';
  if (id.endsWith('_2')) return 'Quiz Clue';
  return 'Practice';
}

class _GameProgressHeader extends StatelessWidget {
  final String? gameId;
  final String? title;
  final String subtitle;
  final String? instructions;
  final int currentIndex;
  final int totalCount;
  final int score;
  final int streak;
  final _GameVisualTheme theme;

  const _GameProgressHeader({
    this.gameId,
    this.title,
    required this.subtitle,
    this.instructions,
    required this.currentIndex,
    required this.totalCount,
    required this.score,
    this.streak = 0,
    required this.theme,
  });

  Widget _buildIndicatorBar() {
    final safeTotal = max(1, totalCount);
    final progress = ((currentIndex + 1) / safeTotal).clamp(0.0, 1.0);
    final activeColor = theme.isDarkSurface ? theme.accent : theme.primary;
    final trackColor = theme.isDarkSurface
        ? Colors.white.withValues(alpha: 0.12)
        : theme.primary.withValues(alpha: 0.14);

    switch (theme.progressStyle) {
      case _ProgressStyle.segmentedSteps:
        final segCount = min(safeTotal, 12);
        final filledCount =
            ((currentIndex + 1) / safeTotal * segCount).ceil().clamp(1, segCount);
        return Row(
          children: List.generate(segCount, (i) {
            final isDone = i < filledCount - 1;
            final isCurrent = i == filledCount - 1;
            return Expanded(
              child: Container(
                height: isCurrent ? 10 : 7,
                margin: EdgeInsets.only(right: i == segCount - 1 ? 0 : 4),
                decoration: BoxDecoration(
                  color: isCurrent
                      ? theme.accent
                      : (isDone ? activeColor : trackColor),
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            );
          }),
        );
      case _ProgressStyle.starRail:
        final litStars = (progress * 5).ceil().clamp(1, 5);
        return Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 9,
                  backgroundColor: trackColor,
                  valueColor: AlwaysStoppedAnimation<Color>(activeColor),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(5, (i) {
                final lit = i < litStars;
                return Icon(
                  lit ? Icons.star_rounded : Icons.star_outline_rounded,
                  size: 16,
                  color: lit ? theme.accent : theme.textSecondary.withValues(alpha: 0.4),
                );
              }),
            ),
          ],
        );
      case _ProgressStyle.streakMeter:
        return Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 10,
                backgroundColor: trackColor,
                valueColor: AlwaysStoppedAnimation<Color>(
                  streak >= 2 ? theme.accent : activeColor,
                ),
              ),
            ),
          ],
        );
      case _ProgressStyle.progressPill:
        final pct = (progress * 100).round();
        return Stack(
          alignment: Alignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 18,
                backgroundColor: trackColor,
                valueColor: AlwaysStoppedAnimation<Color>(activeColor),
              ),
            ),
            Text(
              '$pct%',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w900,
                color: progress > 0.48
                    ? (theme.isDarkSurface ? Colors.black : Colors.white)
                    : theme.textPrimary,
              ),
            ),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final chipBg = theme.isDarkSurface
        ? Colors.white.withValues(alpha: 0.10)
        : theme.subSurfaceBg;
    final scoreChipBg = theme.isDarkSurface
        ? theme.accent.withValues(alpha: 0.22)
        : const Color(0xFFFEF3C7);
    final scoreTextColor =
        theme.isDarkSurface ? theme.accent : const Color(0xFF92400E);

    final grammarClue = _minimalGrammarClueForGame(
      gameId: gameId,
      title: title,
      subtitle: subtitle,
      instructions: instructions,
    );

    return Column(
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 6,
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: theme.primary.withValues(
                  alpha: theme.isDarkSurface ? 0.24 : 0.10,
                ),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(
                  color: (theme.isDarkSurface ? theme.accent : theme.primary)
                      .withValues(alpha: 0.45),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.auto_awesome_rounded,
                    size: 13.5,
                    color: theme.isDarkSurface ? theme.accent : theme.primary,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    grammarClue,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: theme.isDarkSurface ? theme.accent : theme.primary,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: chipBg,
                borderRadius: BorderRadius.circular(99),
                border: Border.all(
                  color: theme.cardBorder.withValues(alpha: 0.5),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.flag_rounded,
                    size: 14,
                    color: theme.isDarkSurface ? theme.accent : theme.primary,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    'Item ${min(currentIndex + 1, max(1, totalCount))} of $totalCount',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: theme.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            if (streak >= 2)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: theme.secondary.withValues(
                    alpha: theme.isDarkSurface ? 0.28 : 0.14,
                  ),
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(color: theme.secondary.withValues(alpha: 0.5)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.local_fire_department_rounded,
                      size: 15,
                      color: theme.isDarkSurface ? theme.accent : theme.secondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Streak x$streak',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        color:
                            theme.isDarkSurface ? theme.accent : theme.secondary,
                      ),
                    ),
                  ],
                ),
              ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: scoreChipBg,
                borderRadius: BorderRadius.circular(99),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.star_rounded,
                    size: 15,
                    color: scoreTextColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Score: $score',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: scoreTextColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _buildIndicatorBar(),
      ],
    );
  }
}

class _ThemedListenButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final _GameVisualTheme theme;

  const _ThemedListenButton({
    this.label = 'Listen',
    required this.onPressed,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final bg = theme.isDarkSurface
        ? theme.accent.withValues(alpha: 0.20)
        : theme.primary.withValues(alpha: 0.12);
    final fg = theme.isDarkSurface ? theme.accent : theme.primary;

    return FilledButton.tonalIcon(
      style: FilledButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: fg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon: const Icon(Icons.volume_up_rounded, size: 18),
      label: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      onPressed: onPressed,
    );
  }
}

const int _kMaxWrongAttempts = 3;
const Duration _kCorrectAutoAdvanceDelay = Duration(milliseconds: 1400);

String _retryAttemptHeadline(int wrongAttempts) {
  return '✗ Incorrect (Attempt $wrongAttempts/$_kMaxWrongAttempts) — Try again! (0 pts on retry)';
}

String _firstAttemptOnlySuffix(int wrongAttempts) {
  return wrongAttempts > 0 ? ' (0 pts — 1st attempt only)' : '';
}

class _ThemedFeedbackBanner extends StatelessWidget {
  final bool isCorrect;
  final bool isFinalWrong;
  final String headline;
  final String? detail;
  final _GameVisualTheme theme;

  const _ThemedFeedbackBanner({
    required this.isCorrect,
    this.isFinalWrong = false,
    required this.headline,
    this.detail,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final bg = theme.isDarkSurface
        ? (isCorrect
            ? const Color(0xFF064E3B)
            : (isFinalWrong
                ? const Color(0xFF7F1D1D)
                : const Color(0xFF7C2D12)))
        : (isCorrect
            ? Colors.green.shade50
            : (isFinalWrong ? Colors.red.shade50 : Colors.orange.shade50));
    final border = theme.isDarkSurface
        ? (isCorrect
            ? const Color(0xFF34D399)
            : (isFinalWrong
                ? const Color(0xFFF87171)
                : const Color(0xFFFB923C)))
        : (isCorrect
            ? Colors.green.shade400
            : (isFinalWrong ? Colors.red.shade400 : Colors.orange.shade400));
    final fg = theme.isDarkSurface
        ? Colors.white
        : (isCorrect
            ? Colors.green.shade900
            : (isFinalWrong ? Colors.red.shade900 : Colors.orange.shade900));

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border, width: 1.5),
      ),
      child: Column(
        children: [
          Text(
            headline,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 15,
              color: fg,
            ),
          ),
          if (detail != null && detail!.trim().isNotEmpty) ...[
            const SizedBox(height: 5),
            Text(
              detail!,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13.5,
                color: fg.withValues(alpha: 0.90),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ThemedCompletionCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String studentName;
  final int score;
  final int total;
  final int bestStreak;
  final _GameVisualTheme theme;
  final VoidCallback onPlayAgain;
  final VoidCallback onOpenBillboard;
  final VoidCallback onDone;

  const _ThemedCompletionCard({
    required this.title,
    this.subtitle,
    required this.studentName,
    required this.score,
    required this.total,
    required this.bestStreak,
    required this.theme,
    required this.onPlayAgain,
    required this.onOpenBillboard,
    required this.onDone,
  });

  @override
  Widget build(BuildContext context) {
    final safeTotal = max(1, total);
    final pct = ((score / safeTotal) * 100).round().clamp(0, 100);
    final stars = pct >= 100
        ? 5
        : pct >= 80
            ? 4
            : pct >= 50
                ? 3
                : pct >= 25
                    ? 2
                    : (score > 0 ? 1 : 0);
    final tier = pct >= 100
        ? 'PERFECT MASTERY!'
        : pct >= 80
            ? 'EXCELLENT WORK!'
            : pct >= 50
                ? 'GOOD PROGRESS!'
                : 'KEEP PRACTICING!';

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.92, end: 1.0),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) =>
          Transform.scale(scale: scale, child: child),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [theme.promptGradientStart, theme.promptGradientEnd],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: theme.accent.withValues(alpha: 0.7),
                width: 2,
              ),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    pct >= 50 ? Icons.emoji_events_rounded : theme.motifIcon,
                    size: 42,
                    color: const Color(0xFFFDE047),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  tier,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFFFDE047),
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (subtitle != null && subtitle!.trim().isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 13,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (i) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: Icon(
                        i < stars
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        size: 30,
                        color: i < stars
                            ? const Color(0xFFFDE047)
                            : Colors.white38,
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: [
              _StatBadge(
                label: 'Score',
                value: '$score / $total',
                icon: Icons.check_circle_rounded,
                theme: theme,
              ),
              _StatBadge(
                label: 'Accuracy',
                value: '$pct%',
                icon: Icons.speed_rounded,
                theme: theme,
              ),
              _StatBadge(
                label: 'Best Streak',
                value: 'x$bestStreak',
                icon: Icons.local_fire_department_rounded,
                theme: theme,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'Great effort, $studentName! Your score has been recorded.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: theme.textSecondary,
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: [
              OutlinedButton.icon(
                icon: const Icon(Icons.replay_rounded),
                label: const Text('Play Again'),
                style: OutlinedButton.styleFrom(
                  foregroundColor:
                      theme.isDarkSurface ? theme.accent : theme.primary,
                  side: BorderSide(color: theme.cardBorder),
                ),
                onPressed: onPlayAgain,
              ),
              FilledButton.tonalIcon(
                icon: const Icon(Icons.leaderboard_rounded),
                label: const Text('Class Leaderboard'),
                onPressed: onOpenBillboard,
              ),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor:
                      theme.isDarkSurface ? theme.accent : theme.primary,
                  foregroundColor:
                      theme.isDarkSurface ? Colors.black : Colors.white,
                ),
                icon: const Icon(Icons.done_all_rounded),
                label: const Text('Back to Lesson'),
                onPressed: onDone,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final _GameVisualTheme theme;

  const _StatBadge({
    required this.label,
    required this.value,
    required this.icon,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: theme.choiceBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.choiceBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 20,
            color: theme.isDarkSurface ? theme.accent : theme.primary,
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 11, color: theme.textSecondary),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  color: theme.textPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptySpecScaffold extends StatelessWidget {
  final String title;
  final Color backgroundColor;

  const _EmptySpecScaffold({
    required this.title,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
            margin: const EdgeInsets.all(8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.info_outline, size: 44, color: Colors.indigo),
                  const SizedBox(height: 12),
                  const Text(
                    'No items configured for this game yet.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 14),
                  FilledButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Back'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AssetPreviewBox extends StatelessWidget {
  final String assetPath;
  final double maxHeight;
  final Color? borderColor;

  const _AssetPreviewBox({
    required this.assetPath,
    this.maxHeight = 190,
    this.borderColor,
  });

  void _openZoomDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        insetPadding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(ctx),
              ),
            ),
            Flexible(
              child: InteractiveViewer(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
                  child: Image.asset(
                    assetPath,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Padding(
                      padding: EdgeInsets.all(24),
                      child: Icon(Icons.broken_image_outlined, size: 48),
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

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _openZoomDialog(context),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        constraints: BoxConstraints(maxHeight: maxHeight),
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor ?? Colors.indigo.shade100),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          alignment: Alignment.bottomRight,
          children: [
            Center(
              child: Image.asset(
                assetPath,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Padding(
                  padding: EdgeInsets.all(18),
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    size: 36,
                    color: Colors.indigo,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(6),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.zoom_in, color: Colors.white, size: 14),
                    SizedBox(width: 4),
                    Text(
                      'Zoom',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _triggerBillboard({
  required BuildContext context,
  required UnitDataGameSpec spec,
  required String studentName,
  required int score,
  required int total,
  required VoidCallback onPlayAgain,
}) {
  showCongratulationsBillboard(
    context: context,
    title: spec.completionTitle ?? '${spec.title} Complete!',
    studentName: studentName,
    score: score,
    total: total,
    subtitle: spec.completionSubtitle ?? spec.subtitle,
    onPlayAgain: onPlayAgain,
    onDone: () => Navigator.pop(context),
  );
}

// ============================================================================
// 1. DATA-DRIVEN MULTI-COLUMN / CATEGORY SORTER GAME (3 MECHANIC STYLES)
// ============================================================================

class DataSorterGameScreen extends StatefulWidget {
  final String gameId;
  final SorterGameSpec spec;
  final String studentName;
  final Color backgroundColor;
  final void Function(int score, int maxScore) onCompleted;

  const DataSorterGameScreen({
    super.key,
    required this.gameId,
    required this.spec,
    required this.studentName,
    required this.backgroundColor,
    required this.onCompleted,
  });

  @override
  State<DataSorterGameScreen> createState() => _DataSorterGameScreenState();
}

class _PlacedChip {
  final String text;
  final bool wasCorrect;
  const _PlacedChip(this.text, this.wasCorrect);
}

class _DataSorterGameScreenState extends State<DataSorterGameScreen> {
  late final _GameVisualTheme _theme;
  late final _SorterMode _mode;

  late List<SorterItem> _queue;
  late List<int> _remainingPoolIndices;
  late List<int> _wrongAttemptsByItem;
  int _selectedPoolIndex = 0;

  late Map<String, List<_PlacedChip>> _placedByCategoryId;
  final List<_PlacedChip> _beltHistory = [];

  int _currentIndex = 0;
  int _score = 0;
  int _streak = 0;
  int _bestStreak = 0;
  bool _checked = false;
  String? _feedbackHeadline;
  String? _feedbackDetail;
  bool _isCorrectFeedback = false;
  bool _isCompleted = false;
  Timer? _autoAdvanceTimer;

  @override
  void initState() {
    super.initState();
    _theme = _resolveGameVisualTheme(widget.gameId, widget.spec);
    _mode = _SorterMode.values[
        _pickModeIndex(widget.gameId, _SorterMode.values.length, salt: 11)];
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
    _queue = List<SorterItem>.from(widget.spec.items);
    if (widget.spec.shuffleItems) {
      _queue.shuffle();
    }
    _remainingPoolIndices = List<int>.generate(_queue.length, (i) => i);
    _wrongAttemptsByItem = List<int>.filled(_queue.length, 0);
    _selectedPoolIndex = 0;
    _currentIndex = 0;
    _score = 0;
    _streak = 0;
    _bestStreak = 0;
    _checked = false;
    _feedbackHeadline = null;
    _feedbackDetail = null;
    _isCorrectFeedback = false;
    _isCompleted = false;
    _beltHistory.clear();
    _placedByCategoryId = {
      for (final c in widget.spec.categories) c.id: <_PlacedChip>[],
    };
    if (widget.spec.autoSpeakOnShow && _queue.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final first = _queue.first;
        speakWordAloud(first.spokenText ?? first.text);
      });
    }
  }

  int get _activeQueueIndex => _mode == _SorterMode.chipPoolMatrix
      ? _remainingPoolIndices[_selectedPoolIndex]
      : _currentIndex;

  String _categoryLabel(String categoryId) {
    for (final c in widget.spec.categories) {
      if (c.id == categoryId) return c.label;
    }
    return categoryId;
  }

  String get _modeLabel {
    switch (_mode) {
      case _SorterMode.flashCardBuckets:
        return 'Flash-Card Bucket Sorter';
      case _SorterMode.chipPoolMatrix:
        return 'Chip-Pool Matrix Board';
      case _SorterMode.rapidBeltStreak:
        return 'Rapid Belt Streak Classifier';
    }
  }

  void _completeSorterGame() {
    _cancelAutoAdvanceTimer();
    setState(() {
      _isCompleted = true;
      _checked = false;
      _feedbackHeadline = null;
      _feedbackDetail = null;
    });
    widget.onCompleted(_score, _queue.length);
    playEndOfGameCelebration(
      studentName: widget.studentName,
      score: _score,
      total: _queue.length,
    );
  }

  void _advanceSorterItem() {
    _cancelAutoAdvanceTimer();
    if (_mode == _SorterMode.chipPoolMatrix) {
      setState(() {
        _remainingPoolIndices.removeAt(_selectedPoolIndex);
        if (_remainingPoolIndices.isNotEmpty) {
          _selectedPoolIndex =
              _selectedPoolIndex.clamp(0, _remainingPoolIndices.length - 1);
          _currentIndex = _queue.length - _remainingPoolIndices.length;
        }
        _checked = false;
        _feedbackHeadline = null;
        _feedbackDetail = null;
      });
      if (_remainingPoolIndices.isEmpty) {
        _completeSorterGame();
      } else if (widget.spec.autoSpeakOnShow) {
        final next = _queue[_remainingPoolIndices[_selectedPoolIndex]];
        speakWordAloud(next.spokenText ?? next.text);
      }
    } else {
      if (_currentIndex + 1 < _queue.length) {
        setState(() {
          _currentIndex++;
          _checked = false;
          _feedbackHeadline = null;
          _feedbackDetail = null;
        });
        if (widget.spec.autoSpeakOnShow) {
          final next = _queue[_currentIndex];
          speakWordAloud(next.spokenText ?? next.text);
        }
      } else {
        _completeSorterGame();
      }
    }
  }

  void _selectCategory(SorterCategory category) {
    if (_checked || _queue.isEmpty || _isCompleted) return;
    _cancelAutoAdvanceTimer();

    final qIdx = _activeQueueIndex;
    final item = _queue[qIdx];
    final priorWrong = _wrongAttemptsByItem[qIdx];

    final validIds = <String>[
      item.correctCategoryId,
      ...item.alternateCategoryIds,
    ];
    final correct = validIds.contains(category.id);

    playAppSoundEffect(correct ? 'correct_game' : 'wrong');
    speakWordAloud(item.spokenText ?? item.text);

    if (correct) {
      final isFirstAttempt = priorWrong == 0;
      final expectedCurrentIdx = _currentIndex;
      final expectedRemainingLen = _remainingPoolIndices.length;
      setState(() {
        _checked = true;
        _isCorrectFeedback = true;
        if (isFirstAttempt) {
          _score++;
          _streak++;
          if (_streak > _bestStreak) _bestStreak = _streak;
        }
        _placedByCategoryId[category.id]?.add(_PlacedChip(item.text, true));
        _beltHistory.insert(0, _PlacedChip(item.text, true));
        _feedbackHeadline =
            '✓ Correct! "${item.text}" → ${category.label}${_firstAttemptOnlySuffix(priorWrong)}';
        _feedbackDetail = (item.hint != null && item.hint!.trim().isNotEmpty)
            ? item.hint!.trim()
            : null;
      });
      _autoAdvanceTimer = Timer(_kCorrectAutoAdvanceDelay, () {
        if (!mounted || _isCompleted || !_checked || !_isCorrectFeedback) return;
        if (_currentIndex != expectedCurrentIdx ||
            _remainingPoolIndices.length != expectedRemainingLen) {
          return;
        }
        if (_mode == _SorterMode.chipPoolMatrix &&
            (_remainingPoolIndices.isEmpty || _activeQueueIndex != qIdx)) {
          return;
        }
        _advanceSorterItem();
      });
      return;
    }

    final nextWrong = priorWrong + 1;
    setState(() {
      _wrongAttemptsByItem[qIdx] = nextWrong;
      _streak = 0;
      if (nextWrong >= _kMaxWrongAttempts) {
        _checked = true;
        _isCorrectFeedback = false;
        (_placedByCategoryId[item.correctCategoryId] ??= [])
            .add(_PlacedChip(item.text, false));
        _beltHistory.insert(0, _PlacedChip(item.text, false));
        final validLabels = validIds.map(_categoryLabel).join(' or ');
        _feedbackHeadline =
            '✗ "${item.text}" belongs in ${validLabels.toUpperCase()}';
        _feedbackDetail = (item.hint != null && item.hint!.trim().isNotEmpty)
            ? item.hint!.trim()
            : null;
      }
    });
  }

  void _cyclePoolSelection(int delta) {
    if (_checked || _remainingPoolIndices.length <= 1) return;
    setState(() {
      _selectedPoolIndex =
          (_selectedPoolIndex + delta) % _remainingPoolIndices.length;
      if (_selectedPoolIndex < 0) {
        _selectedPoolIndex += _remainingPoolIndices.length;
      }
    });
    final selected = _queue[_remainingPoolIndices[_selectedPoolIndex]];
    speakWordAloud(selected.spokenText ?? selected.text);
  }

  Widget _buildActivePromptCard(SorterItem item, {String? previewNext}) {
    final isBelt = _mode == _SorterMode.rapidBeltStreak;
    final canCyclePool = !_checked &&
        _mode == _SorterMode.chipPoolMatrix &&
        _remainingPoolIndices.length > 1;
    return GestureDetector(
      onHorizontalDragEnd: canCyclePool
          ? (details) {
              final velocity = details.primaryVelocity ?? 0;
              if (velocity < -120) {
                _cyclePoolSelection(1);
              } else if (velocity > 120) {
                _cyclePoolSelection(-1);
              }
            }
          : null,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        transitionBuilder: (child, anim) => FadeTransition(
          opacity: anim,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.06, 0),
              end: Offset.zero,
            ).animate(anim),
            child: child,
          ),
        ),
        child: Stack(
          key: ValueKey('${item.text}_$_currentIndex'),
          children: [
            if (_mode == _SorterMode.flashCardBuckets)
              Positioned.fill(
                top: 8,
                left: 8,
                right: 8,
                child: Container(
                  decoration: BoxDecoration(
                    color: _theme.primary.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
            Padding(
              padding: EdgeInsets.only(
                bottom: _mode == _SorterMode.flashCardBuckets ? 6 : 0,
              ),
              child: Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => speakWordAloud(item.spokenText ?? item.text),
                  child: Ink(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          _theme.promptGradientStart,
                          _theme.promptGradientEnd,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: _theme.accent.withValues(alpha: 0.55),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        if (isBelt)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(99),
                                ),
                                child: const Text(
                                  'INCOMING BELT',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                              ),
                              if (previewNext != null) ...[
                                const SizedBox(width: 8),
                                Flexible(
                                  child: ScrollConfiguration(
                                    behavior: ScrollConfiguration.of(context)
                                        .copyWith(
                                      dragDevices: {
                                        PointerDeviceKind.touch,
                                        PointerDeviceKind.mouse,
                                        PointerDeviceKind.trackpad,
                                      },
                                    ),
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      physics: const BouncingScrollPhysics(),
                                      child: Text(
                                        'Next: $previewNext',
                                        softWrap: false,
                                        style: TextStyle(
                                          color: Colors.white
                                              .withValues(alpha: 0.82),
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        if (isBelt) const SizedBox(height: 8),
                        Row(
                          children: [
                            if (canCyclePool)
                              IconButton(
                                visualDensity: VisualDensity.compact,
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 32,
                                  minHeight: 32,
                                ),
                                tooltip: 'Previous question',
                                icon: const Icon(
                                  Icons.chevron_left_rounded,
                                  color: Colors.white70,
                                  size: 24,
                                ),
                                onPressed: () => _cyclePoolSelection(-1),
                              ),
                            Expanded(
                              child: Text(
                                item.text,
                                textAlign: TextAlign.center,
                                softWrap: true,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                  height: 1.28,
                                ),
                              ),
                            ),
                            if (canCyclePool)
                              IconButton(
                                visualDensity: VisualDensity.compact,
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 32,
                                  minHeight: 32,
                                ),
                                tooltip: 'Next question',
                                icon: const Icon(
                                  Icons.chevron_right_rounded,
                                  color: Colors.white70,
                                  size: 24,
                                ),
                                onPressed: () => _cyclePoolSelection(1),
                              ),
                            const SizedBox(width: 6),
                            Material(
                              color: Colors.white.withValues(alpha: 0.18),
                              shape: const CircleBorder(),
                              child: IconButton(
                                constraints: const BoxConstraints(
                                  minWidth: 42,
                                  minHeight: 42,
                                ),
                                tooltip: 'Listen',
                                icon: const Icon(
                                  Icons.volume_up_rounded,
                                  color: Colors.amberAccent,
                                  size: 24,
                                ),
                                onPressed: () => speakWordAloud(
                                  item.spokenText ?? item.text,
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
      ),
    );
  }

  Widget _buildCategoryTile(SorterCategory category, int index) {
    final placed = _placedByCategoryId[category.id] ?? const <_PlacedChip>[];
    final accent = _parseHexColor(category.colorHex, fallback: _theme.primary);
    final tint = _theme.isDarkSurface
        ? Color.lerp(accent, _theme.cardBg, 0.80)!
        : (Color.lerp(accent, Colors.white, 0.90) ?? const Color(0xFFEFF6FF));
    final borderColor = _theme.isDarkSurface
        ? Color.lerp(accent, Colors.white, 0.25)!
        : (Color.lerp(accent, Colors.white, 0.40) ?? Colors.indigo.shade300);
    final titleColor = _theme.isDarkSurface
        ? Colors.white
        : (Color.lerp(accent, Colors.black, 0.35) ?? const Color(0xFF1E3A8A));

    return InkWell(
      onTap: () => _selectCategory(category),
      borderRadius: BorderRadius.circular(15),
      child: Container(
        constraints: const BoxConstraints(
          minHeight: 124,
        ),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: tint,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Icon(
                    _resolveIconData(category.iconName),
                    color: _theme.isDarkSurface ? Colors.white : accent,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    category.label,
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 13.5,
                      color: titleColor,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: _theme.isDarkSurface
                        ? Colors.white.withValues(alpha: 0.15)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    _mode == _SorterMode.rapidBeltStreak
                        ? '#${index + 1} (${placed.length})'
                        : '${placed.length}',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: titleColor,
                    ),
                  ),
                ),
              ],
            ),
            Divider(
              height: 12,
              color: borderColor.withValues(alpha: 0.45),
            ),
            if (placed.isEmpty)
              Text(
                _mode == _SorterMode.chipPoolMatrix
                    ? 'Tap here to place selected chip'
                    : 'Tap to drop here',
                style: TextStyle(
                  fontSize: 11.5,
                  fontStyle: FontStyle.italic,
                  color: titleColor.withValues(alpha: 0.65),
                ),
              )
            else
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: placed.map((p) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _theme.isDarkSurface
                          ? Colors.black.withValues(alpha: 0.30)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: p.wasCorrect
                            ? Colors.green.withValues(alpha: 0.55)
                            : Colors.orange.withValues(alpha: 0.65),
                      ),
                    ),
                    child: Text(
                      p.text,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: _theme.isDarkSurface
                            ? Colors.white
                            : const Color(0xFF0F172A),
                      ),
                    ),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryGrid(List<SorterCategory> categories) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final useThreeInRow =
            categories.length == 3 && constraints.maxWidth >= 560;
        final useSingleColumn = constraints.maxWidth < 430;

        if (useSingleColumn) {
          return Column(
            children: [
              for (int i = 0; i < categories.length; i++) ...[
                if (i > 0) const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: _buildCategoryTile(categories[i], i),
                ),
              ],
            ],
          );
        }

        if (useThreeInRow) {
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int i = 0; i < categories.length; i++) ...[
                  if (i > 0) const SizedBox(width: 12),
                  Expanded(child: _buildCategoryTile(categories[i], i)),
                ],
              ],
            ),
          );
        }

        return Column(
          children: [
            for (int r = 0; r < categories.length; r += 2) ...[
              if (r > 0) const SizedBox(height: 12),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (int c = r;
                        c < r + 2 && c < categories.length;
                        c++) ...[
                      if (c > r) const SizedBox(width: 12),
                      Expanded(child: _buildCategoryTile(categories[c], c)),
                    ],
                  ],
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_queue.isEmpty || widget.spec.categories.isEmpty) {
      return _EmptySpecScaffold(
        title: widget.spec.title,
        backgroundColor: widget.backgroundColor,
      );
    }

    if (_isCompleted) {
      return _ThemedGameScaffold(
        title: widget.spec.title,
        modeLabel: _modeLabel,
        current: _queue.length,
        total: _queue.length,
        score: _score,
        maxWidth: 840,
        theme: _theme,
        userBackgroundColor: widget.backgroundColor,
        child: _ThemedCompletionCard(
          title: widget.spec.completionTitle ?? '${widget.spec.title} Complete!',
          subtitle: widget.spec.completionSubtitle ?? widget.spec.subtitle,
          studentName: widget.studentName,
          score: _score,
          total: _queue.length,
          bestStreak: _bestStreak,
          theme: _theme,
          onPlayAgain: () => setState(_resetGame),
          onOpenBillboard: () => _triggerBillboard(
            context: context,
            spec: widget.spec,
            studentName: widget.studentName,
            score: _score,
            total: _queue.length,
            onPlayAgain: () => setState(_resetGame),
          ),
          onDone: () => Navigator.pop(context),
        ),
      );
    }

    final categories = widget.spec.categories;
    final activeQueueIdx = _activeQueueIndex;
    final activeItem = _queue[activeQueueIdx];
    final activeWrongAttempts = _wrongAttemptsByItem[activeQueueIdx];
    final nextItemText = (_mode == _SorterMode.rapidBeltStreak &&
            _currentIndex + 1 < _queue.length)
        ? _queue[_currentIndex + 1].text
        : null;

    return _ThemedGameScaffold(
      title: widget.spec.title,
      modeLabel: _modeLabel,
      current: _currentIndex + 1,
      total: _queue.length,
      score: _score,
      maxWidth: 860,
      theme: _theme,
      userBackgroundColor: widget.backgroundColor,
      child: Column(
        children: [
          _GameProgressHeader(
            gameId: widget.gameId,
            title: widget.spec.title,
            subtitle: widget.spec.subtitle,
            instructions: widget.spec.instructions,
            currentIndex: _currentIndex,
            totalCount: _queue.length,
            score: _score,
            streak: _streak,
            theme: _theme,
          ),
          const SizedBox(height: 14),
          _buildActivePromptCard(activeItem, previewNext: nextItemText),
          if (_mode == _SorterMode.chipPoolMatrix &&
              _remainingPoolIndices.isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _theme.choiceBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _theme.choiceBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.swipe_rounded,
                        size: 15,
                        color: _theme.textSecondary,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Word-Chip Pool (swipe left/right or tap any chip, then tap a column below):',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: _theme.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ScrollConfiguration(
                    behavior: ScrollConfiguration.of(context).copyWith(
                      dragDevices: {
                        PointerDeviceKind.touch,
                        PointerDeviceKind.mouse,
                        PointerDeviceKind.trackpad,
                      },
                    ),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      child: Row(
                        children:
                            List.generate(_remainingPoolIndices.length, (i) {
                          final chipItem = _queue[_remainingPoolIndices[i]];
                          final isSelected = i == _selectedPoolIndex;
                          final selectedBg = _theme.isDarkSurface
                              ? _theme.accent
                              : _theme.primary;
                          final selectedFg = _theme.isDarkSurface
                              ? Colors.black
                              : Colors.white;
                          return Padding(
                            padding: EdgeInsets.only(
                              right:
                                  i == _remainingPoolIndices.length - 1 ? 0 : 8,
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(12),
                                onTap: _checked
                                    ? null
                                    : () {
                                        setState(() => _selectedPoolIndex = i);
                                        speakWordAloud(
                                          chipItem.spokenText ?? chipItem.text,
                                        );
                                      },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? selectedBg
                                        : _theme.cardBg,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isSelected
                                          ? selectedBg
                                          : _theme.choiceBorder,
                                      width: isSelected ? 2 : 1.2,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (isSelected) ...[
                                        Icon(
                                          Icons.check_circle_rounded,
                                          size: 16,
                                          color: selectedFg,
                                        ),
                                        const SizedBox(width: 6),
                                      ],
                                      Text(
                                        chipItem.text,
                                        softWrap: false,
                                        style: TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w700,
                                          color: isSelected
                                              ? selectedFg
                                              : _theme.textPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (!_checked && activeWrongAttempts > 0) ...[
            const SizedBox(height: 12),
            _ThemedFeedbackBanner(
              isCorrect: false,
              headline: _retryAttemptHeadline(activeWrongAttempts),
              theme: _theme,
            ),
          ],
          if (_checked && _feedbackHeadline != null) ...[
            const SizedBox(height: 12),
            _ThemedFeedbackBanner(
              isCorrect: _isCorrectFeedback,
              isFinalWrong: !_isCorrectFeedback,
              headline: _feedbackHeadline!,
              detail: _feedbackDetail,
              theme: _theme,
            ),
            if (!_isCorrectFeedback) ...[
              const SizedBox(height: 12),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor:
                      _theme.isDarkSurface ? _theme.accent : _theme.primary,
                  foregroundColor:
                      _theme.isDarkSurface ? Colors.black : Colors.white,
                ),
                icon: Icon(
                  (_mode == _SorterMode.chipPoolMatrix
                          ? _remainingPoolIndices.length > 1
                          : _currentIndex + 1 < _queue.length)
                      ? Icons.arrow_forward_rounded
                      : Icons.emoji_events_rounded,
                ),
                label: Text(
                  (_mode == _SorterMode.chipPoolMatrix
                          ? _remainingPoolIndices.length > 1
                          : _currentIndex + 1 < _queue.length)
                      ? 'Next Word'
                      : 'See Final Score',
                ),
                onPressed: _advanceSorterItem,
              ),
            ],
          ],
          const SizedBox(height: 16),
          Text(
            _mode == _SorterMode.chipPoolMatrix
                ? 'Tap the target column in the matrix:'
                : 'Tap the matching category:',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: _theme.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          _buildCategoryGrid(categories),
          if (_mode == _SorterMode.rapidBeltStreak && _beltHistory.isNotEmpty) ...[
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Sorted Conveyor Log:',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: _theme.textSecondary,
                ),
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              width: double.infinity,
              child: ScrollConfiguration(
                behavior: ScrollConfiguration.of(context).copyWith(
                  dragDevices: {
                    PointerDeviceKind.touch,
                    PointerDeviceKind.mouse,
                    PointerDeviceKind.trackpad,
                  },
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    children: _beltHistory.take(8).map((h) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: Chip(
                          visualDensity: VisualDensity.compact,
                          backgroundColor: h.wasCorrect
                              ? Colors.green.withValues(alpha: 0.16)
                              : Colors.orange.withValues(alpha: 0.16),
                          avatar: Icon(
                            h.wasCorrect
                                ? Icons.check_circle_rounded
                                : Icons.error_outline_rounded,
                            size: 15,
                            color: h.wasCorrect ? Colors.green : Colors.orange,
                          ),
                          label: Text(
                            h.text,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: _theme.textPrimary,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ============================================================================
// 2. DATA-DRIVEN QUIZ / DETECTIVE / SCENARIO / MAP / CLOZE GAME (3 STYLES)
// ============================================================================

class DataQuizDetectiveGameScreen extends StatefulWidget {
  final String gameId;
  final QuizDetectiveGameSpec spec;
  final String studentName;
  final Color backgroundColor;
  final void Function(int score, int maxScore) onCompleted;

  const DataQuizDetectiveGameScreen({
    super.key,
    required this.gameId,
    required this.spec,
    required this.studentName,
    required this.backgroundColor,
    required this.onCompleted,
  });

  @override
  State<DataQuizDetectiveGameScreen> createState() =>
      _DataQuizDetectiveGameScreenState();
}

class _MatchRoundOutcome {
  final bool wasCorrect;
  final String chosenAnswer;
  final String correctAnswer;
  final String explanation;
  const _MatchRoundOutcome({
    required this.wasCorrect,
    required this.chosenAnswer,
    required this.correctAnswer,
    required this.explanation,
  });
}

class _DataQuizDetectiveGameScreenState
    extends State<DataQuizDetectiveGameScreen> {
  late final _GameVisualTheme _theme;
  late final _QuizMode _mode;
  late final List<List<int>> _matchBatches;
  late final bool _useMatchBoard;

  int _idx = 0;
  int _score = 0;
  int _streak = 0;
  int _bestStreak = 0;
  int _wrongAttempts = 0;
  int? _selectedIndex;
  bool _checked = false;
  bool _isCorrect = false;
  bool _isCompleted = false;

  // Match-Pair board state
  int _batchIndex = 0;
  int? _selectedPromptSlot;
  late List<String> _shuffledAnswers;
  final Map<int, _MatchRoundOutcome> _batchOutcomes = {};
  final Map<int, int> _matchWrongAttemptsBySlot = {};
  final Set<String> _resolvedAnswers = {};
  String? _matchFeedbackHeadline;
  String? _matchFeedbackDetail;
  bool _matchFeedbackOk = true;
  bool _matchFeedbackIsFinalWrong = false;
  Timer? _autoAdvanceTimer;

  @override
  void initState() {
    super.initState();
    _theme = _resolveGameVisualTheme(widget.gameId, widget.spec);
    _mode = _QuizMode.values[
        _pickModeIndex(widget.gameId, _QuizMode.values.length, salt: 23)];
    _matchBatches = _computeMatchBatches(widget.spec.items);
    _useMatchBoard =
        _mode == _QuizMode.notebookSplitOrMatch && _matchBatches.isNotEmpty;
    if (_useMatchBoard) {
      _prepareMatchBatch();
    }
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

  List<List<int>> _computeMatchBatches(List<QuizDetectiveItem> items) {
    if (items.length < 3) return const [];
    final eligible = items.every(
      (it) =>
          it.promptImageAsset == null &&
          it.choices.isNotEmpty &&
          it.correctIndex >= 0 &&
          it.correctIndex < it.choices.length &&
          it.question.length <= 120 &&
          it.clueText.length <= 140 &&
          it.choices[it.correctIndex].trim().length <= 32,
    );
    if (!eligible) return const [];

    final batches = <List<int>>[];
    var i = 0;
    while (i < items.length) {
      final remaining = items.length - i;
      final size = remaining == 5 ? 5 : min(4, remaining);
      if (size < 2) {
        if (batches.isNotEmpty && batches.last.length < 5) {
          batches.last.add(i);
          i++;
          continue;
        }
        return const [];
      }
      final batch = List<int>.generate(size, (k) => i + k);
      final answers = batch
          .map((idx) => items[idx].choices[items[idx].correctIndex].trim().toLowerCase())
          .toSet();
      if (answers.length != batch.length) {
        return const [];
      }
      batches.add(batch);
      i += size;
    }
    return batches;
  }

  void _prepareMatchBatch() {
    _cancelAutoAdvanceTimer();
    final batch = _matchBatches[_batchIndex];
    _shuffledAnswers = batch
        .map((idx) => widget.spec.items[idx].choices[widget.spec.items[idx].correctIndex])
        .toList()
      ..shuffle();
    _batchOutcomes.clear();
    _matchWrongAttemptsBySlot.clear();
    _resolvedAnswers.clear();
    _selectedPromptSlot = 0;
    _matchFeedbackHeadline = null;
    _matchFeedbackDetail = null;
    _matchFeedbackIsFinalWrong = false;
  }

  void _resetGame() {
    _cancelAutoAdvanceTimer();
    _idx = 0;
    _score = 0;
    _streak = 0;
    _bestStreak = 0;
    _wrongAttempts = 0;
    _selectedIndex = null;
    _checked = false;
    _isCorrect = false;
    _isCompleted = false;
    _batchIndex = 0;
    if (_useMatchBoard) {
      _prepareMatchBatch();
    }
  }

  String get _modeLabel {
    switch (_mode) {
      case _QuizMode.evidenceDossier:
        return 'Evidence Dossier Casebook';
      case _QuizMode.buzzerGridArena:
        return 'Game-Show Buzzer Arena';
      case _QuizMode.notebookSplitOrMatch:
        return _useMatchBoard
            ? 'Match-Pair Challenge Board'
            : 'Ruled Notebook Split-Pane';
    }
  }

  void _finishQuiz() {
    _cancelAutoAdvanceTimer();
    setState(() => _isCompleted = true);
    widget.onCompleted(_score, widget.spec.items.length);
    playEndOfGameCelebration(
      studentName: widget.studentName,
      score: _score,
      total: widget.spec.items.length,
    );
  }

  void _choose(int choiceIndex) {
    if (_checked || _isCompleted) return;
    _cancelAutoAdvanceTimer();
    final item = widget.spec.items[_idx];
    final isCorrect = choiceIndex == item.correctIndex;
    playAppSoundEffect(isCorrect ? 'correct_game' : 'wrong');
    if (isCorrect) {
      final isFirstAttempt = _wrongAttempts == 0;
      final expectedIdx = _idx;
      setState(() {
        _selectedIndex = choiceIndex;
        _checked = true;
        _isCorrect = true;
        if (isFirstAttempt) {
          _score++;
          _streak++;
          if (_streak > _bestStreak) _bestStreak = _streak;
        }
      });
      _autoAdvanceTimer = Timer(_kCorrectAutoAdvanceDelay, () {
        if (!mounted ||
            _isCompleted ||
            !_checked ||
            !_isCorrect ||
            _idx != expectedIdx) {
          return;
        }
        _advance();
      });
      return;
    }
    setState(() {
      _selectedIndex = choiceIndex;
      _wrongAttempts++;
      _streak = 0;
      if (_wrongAttempts >= _kMaxWrongAttempts) {
        _checked = true;
        _isCorrect = false;
      }
    });
  }

  void _advance() {
    _cancelAutoAdvanceTimer();
    final items = widget.spec.items;
    if (_idx + 1 < items.length) {
      setState(() {
        _idx++;
        _wrongAttempts = 0;
        _selectedIndex = null;
        _checked = false;
        _isCorrect = false;
      });
    } else {
      _finishQuiz();
    }
  }

  void _pickMatchAnswer(String answer) {
    final batch = _matchBatches[_batchIndex];
    final slot = _selectedPromptSlot;
    if (slot == null || _batchOutcomes.containsKey(slot)) return;
    if (_resolvedAnswers.contains(answer)) return;
    _cancelAutoAdvanceTimer();

    final itemIndex = batch[slot];
    final item = widget.spec.items[itemIndex];
    final rightAnswer = item.choices[item.correctIndex];
    final isCorrect =
        answer.trim().toLowerCase() == rightAnswer.trim().toLowerCase();
    final slotWrong = _matchWrongAttemptsBySlot[slot] ?? 0;

    playAppSoundEffect(isCorrect ? 'correct_game' : 'wrong');

    if (isCorrect) {
      speakWordAloud(rightAnswer);
      final isFirstAttempt = slotWrong == 0;
      final expectedBatchIdx = _batchIndex;
      setState(() {
        if (isFirstAttempt) {
          _score++;
          _streak++;
          if (_streak > _bestStreak) _bestStreak = _streak;
        }
        _batchOutcomes[slot] = _MatchRoundOutcome(
          wasCorrect: true,
          chosenAnswer: answer,
          correctAnswer: rightAnswer,
          explanation: item.explanation,
        );
        _resolvedAnswers.add(rightAnswer);
        _matchFeedbackOk = true;
        _matchFeedbackIsFinalWrong = false;
        _matchFeedbackHeadline =
            '✓ Matched! "$rightAnswer"${_firstAttemptOnlySuffix(slotWrong)}';
        _matchFeedbackDetail =
            item.explanation.trim().isNotEmpty ? item.explanation.trim() : null;

        int? nextSlot;
        for (int s = 0; s < batch.length; s++) {
          if (!_batchOutcomes.containsKey(s)) {
            nextSlot = s;
            break;
          }
        }
        _selectedPromptSlot = nextSlot;
        _idx = min(widget.spec.items.length - 1, _idx + 1);
      });
      if (_batchOutcomes.length == batch.length) {
        _autoAdvanceTimer = Timer(_kCorrectAutoAdvanceDelay, () {
          if (!mounted ||
              _isCompleted ||
              _batchIndex != expectedBatchIdx ||
              _batchOutcomes.length != batch.length ||
              !_matchFeedbackOk) {
            return;
          }
          _advanceMatchBatch();
        });
      }
      return;
    }

    final nextWrong = slotWrong + 1;
    if (nextWrong < _kMaxWrongAttempts) {
      setState(() {
        _matchWrongAttemptsBySlot[slot] = nextWrong;
        _streak = 0;
        _matchFeedbackOk = false;
        _matchFeedbackIsFinalWrong = false;
        _matchFeedbackHeadline = _retryAttemptHeadline(nextWrong);
        _matchFeedbackDetail = null;
      });
      return;
    }

    speakWordAloud(rightAnswer);
    setState(() {
      _matchWrongAttemptsBySlot[slot] = nextWrong;
      _streak = 0;
      _batchOutcomes[slot] = _MatchRoundOutcome(
        wasCorrect: false,
        chosenAnswer: answer,
        correctAnswer: rightAnswer,
        explanation: item.explanation,
      );
      _resolvedAnswers.add(rightAnswer);
      _matchFeedbackOk = false;
      _matchFeedbackIsFinalWrong = true;
      _matchFeedbackHeadline = '✗ Correct match: "$rightAnswer"';
      _matchFeedbackDetail =
          item.explanation.trim().isNotEmpty ? item.explanation.trim() : null;

      int? nextSlot;
      for (int s = 0; s < batch.length; s++) {
        if (!_batchOutcomes.containsKey(s)) {
          nextSlot = s;
          break;
        }
      }
      _selectedPromptSlot = nextSlot;
      _idx = min(widget.spec.items.length - 1, _idx + 1);
    });
  }

  void _advanceMatchBatch() {
    _cancelAutoAdvanceTimer();
    if (_batchIndex + 1 < _matchBatches.length) {
      setState(() {
        _batchIndex++;
        _prepareMatchBatch();
      });
    } else {
      _finishQuiz();
    }
  }

  static bool _isTrueFalseItem(QuizDetectiveItem item) {
    if (item.choices.length < 2) return false;
    var hasTrue = false;
    var hasFalse = false;
    final tfPattern = RegExp(r'^(true|false)(?:\s*(?:$|—|–|-|:))');
    for (final raw in item.choices) {
      var c = raw.trim();
      if (c.startsWith('✓') || c.startsWith('✗')) {
        c = c.substring(1).trimLeft();
      }
      final match = tfPattern.firstMatch(c.toLowerCase());
      if (match == null) return false;
      if (match.group(1) == 'true') {
        hasTrue = true;
      } else {
        hasFalse = true;
      }
    }
    return hasTrue && hasFalse;
  }

  static String _cleanQuizQuestionText(String raw, QuizDetectiveItem item) {
    final trimmed = raw.trim();
    if (!_isTrueFalseItem(item)) return trimmed;

    var text = trimmed;
    String? numberPrefix;
    final numMatch = RegExp(r'^(\d+\.\s+)').firstMatch(text);
    if (numMatch != null) {
      numberPrefix = numMatch.group(1);
      text = text.substring(numMatch.end).trimLeft();
    }

    text = text
        .replaceFirst(
          RegExp(
            r'^(?:True\s*(?:\([^)]*\))?\s*(?:or|/)\s*False\s*(?:\([^)]*\))?\s*[:?\-—–]*\s*)',
            caseSensitive: false,
          ),
          '',
        )
        .trimLeft();

    text = text
        .replaceFirst(
          RegExp(
            r'(?:\s*[—–\-:]+\s*True\s*(?:\([^)]*\))?\s*(?:or|/)\s*False\s*(?:\([^)]*\))?\s*[?.!]?\s*)$',
            caseSensitive: false,
          ),
          '',
        )
        .trimRight();

    if (text.length >= 2) {
      final startsDouble = text.startsWith('"') && text.endsWith('"');
      final startsCurly = text.startsWith('“') && text.endsWith('”');
      if (startsDouble || startsCurly) {
        text = text.substring(1, text.length - 1).trim();
      }
    }

    final simplified = simplifyPromptForStudents(text);
    return numberPrefix != null ? '$numberPrefix$simplified' : simplified;
  }

  void _speakClue(QuizDetectiveItem item) {
    final cleanQuestion = _cleanQuizQuestionText(item.question, item);
    final text = (item.spokenText != null && item.spokenText!.trim().isNotEmpty)
        ? item.spokenText!
        : (item.clueText.trim().isNotEmpty
            ? '${item.clueText}. $cleanQuestion'
            : cleanQuestion);
    speakWordAloud(text, voiceGender: item.voiceGender);
  }

  Widget _buildReferenceSection({
    QuizDetectiveItem? activeItem,
    bool suppressForTrueFalse = false,
  }) {
    if (suppressForTrueFalse) return const SizedBox.shrink();
    if (activeItem != null) {
      if (_isTrueFalseItem(activeItem)) return const SizedBox.shrink();
      final itemImg = activeItem.promptImageAsset?.trim() ?? '';
      if (itemImg.isNotEmpty) return const SizedBox.shrink();
    }

    final refImg = widget.spec.referenceImageAsset?.trim() ?? '';
    final hasImg =
        refImg.isNotEmpty && !refImg.startsWith('assets/book_pages/');
    if (!hasImg) return const SizedBox.shrink();

    return Column(
      children: [
        const SizedBox(height: 12),
        _AssetPreviewBox(
          assetPath: widget.spec.referenceImageAsset!,
          maxHeight: 200,
          borderColor: _theme.cardBorder,
        ),
      ],
    );
  }

  Widget _buildMatchBoardBody(List<QuizDetectiveItem> items) {
    final batch = _matchBatches[_batchIndex];
    final batchHasTrueFalse = batch.any((idx) => _isTrueFalseItem(items[idx]));
    final allBatchDone = _batchOutcomes.length == batch.length;
    final resolvedSoFar =
        _matchBatches.take(_batchIndex).fold<int>(0, (s, b) => s + b.length) +
            _batchOutcomes.length;

    return Column(
      children: [
        _GameProgressHeader(
          gameId: widget.gameId,
          title: widget.spec.title,
          subtitle: widget.spec.subtitle,
          instructions: widget.spec.instructions,
          currentIndex: min(resolvedSoFar, items.length - 1),
          totalCount: items.length,
          score: _score,
          streak: _streak,
          theme: _theme,
        ),
        _buildReferenceSection(suppressForTrueFalse: batchHasTrueFalse),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: _theme.choiceBg,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: _theme.choiceBorder),
          ),
          child: Text(
            'Round ${_batchIndex + 1} of ${_matchBatches.length}: Tap a prompt on the left, then tap its matching answer on the right.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: _theme.textPrimary,
            ),
          ),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 560;
            final leftColumn = Column(
              children: List.generate(batch.length, (slot) {
                final item = items[batch[slot]];
                final outcome = _batchOutcomes[slot];
                final isSelected = _selectedPromptSlot == slot;
                final cleanedQuestion =
                    _cleanQuizQuestionText(item.question, item);
                final promptText = item.clueText.trim().isNotEmpty
                    ? '${item.clueText}\n$cleanedQuestion'
                    : cleanedQuestion;

                Color bg = _theme.choiceBg;
                Color border = _theme.choiceBorder;
                if (outcome != null) {
                  bg = outcome.wasCorrect
                      ? Colors.green.withValues(alpha: 0.18)
                      : Colors.red.withValues(alpha: 0.14);
                  border = outcome.wasCorrect ? Colors.green : Colors.red.shade400;
                } else if (isSelected) {
                  bg = _theme.isDarkSurface
                      ? _theme.accent.withValues(alpha: 0.22)
                      : _theme.primary.withValues(alpha: 0.14);
                  border = _theme.isDarkSurface ? _theme.accent : _theme.primary;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    onTap: outcome != null
                        ? null
                        : () {
                            setState(() {
                              _selectedPromptSlot = slot;
                              final slotWrong =
                                  _matchWrongAttemptsBySlot[slot] ?? 0;
                              _matchFeedbackIsFinalWrong = false;
                              if (slotWrong > 0) {
                                _matchFeedbackOk = false;
                                _matchFeedbackHeadline =
                                    _retryAttemptHeadline(slotWrong);
                                _matchFeedbackDetail = null;
                              } else {
                                _matchFeedbackHeadline = null;
                                _matchFeedbackDetail = null;
                              }
                            });
                          },
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: border,
                          width: isSelected ? 2.4 : 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 13,
                            backgroundColor: isSelected
                                ? (_theme.isDarkSurface
                                    ? _theme.accent
                                    : _theme.primary)
                                : border.withValues(alpha: 0.35),
                            child: Text(
                              '${slot + 1}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w900,
                                color: isSelected
                                    ? (_theme.isDarkSurface
                                        ? Colors.black
                                        : Colors.white)
                                    : _theme.textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  promptText,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: _theme.textPrimary,
                                  ),
                                ),
                                if (outcome != null) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    '→ ${outcome.correctAnswer}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w900,
                                      color: outcome.wasCorrect
                                          ? Colors.green.shade700
                                          : Colors.red.shade700,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Listen',
                            icon: Icon(
                              Icons.volume_up_rounded,
                              size: 19,
                              color: _theme.isDarkSurface
                                  ? _theme.accent
                                  : _theme.primary,
                            ),
                            onPressed: () => _speakClue(item),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            );

            final rightColumn = Column(
              children: List.generate(_shuffledAnswers.length, (i) {
                final ans = _shuffledAnswers[i];
                final used = _resolvedAnswers.contains(ans);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    onTap: (used || _selectedPromptSlot == null)
                        ? null
                        : () => _pickMatchAnswer(ans),
                    borderRadius: BorderRadius.circular(14),
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: used ? 0.45 : 1.0,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 15,
                        ),
                        decoration: BoxDecoration(
                          color: used
                              ? _theme.subSurfaceBg
                              : (_theme.isDarkSurface
                                  ? _theme.promptGradientStart
                                      .withValues(alpha: 0.45)
                                  : _theme.cardBg),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: used ? Colors.grey : _theme.cardBorder,
                            width: 1.8,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: _theme.isDarkSurface
                                    ? _theme.accent.withValues(alpha: 0.20)
                                    : _theme.subSurfaceBg,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                String.fromCharCode(65 + i),
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                  color: _theme.isDarkSurface
                                      ? _theme.accent
                                      : _theme.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                ans,
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w800,
                                  decoration: used
                                      ? TextDecoration.lineThrough
                                      : null,
                                  color: _theme.textPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
            );

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 6, child: leftColumn),
                  const SizedBox(width: 14),
                  Expanded(flex: 5, child: rightColumn),
                ],
              );
            }
            return Column(
              children: [
                leftColumn,
                const SizedBox(height: 6),
                rightColumn,
              ],
            );
          },
        ),
        if (_matchFeedbackHeadline != null) ...[
          const SizedBox(height: 6),
          _ThemedFeedbackBanner(
            isCorrect: _matchFeedbackOk,
            isFinalWrong: !_matchFeedbackOk && _matchFeedbackIsFinalWrong,
            headline: _matchFeedbackHeadline!,
            detail: _matchFeedbackDetail,
            theme: _theme,
          ),
        ],
        if (allBatchDone && !_matchFeedbackOk) ...[
          const SizedBox(height: 14),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor:
                  _theme.isDarkSurface ? _theme.accent : _theme.primary,
              foregroundColor:
                  _theme.isDarkSurface ? Colors.black : Colors.white,
            ),
            icon: Icon(
              _batchIndex + 1 < _matchBatches.length
                  ? Icons.arrow_forward_rounded
                  : Icons.emoji_events_rounded,
            ),
            label: Text(
              _batchIndex + 1 < _matchBatches.length
                  ? 'Next Match Board'
                  : 'See Final Score',
            ),
            onPressed: _advanceMatchBatch,
          ),
        ],
      ],
    );
  }

  Widget _buildChoiceButton(
    int index,
    QuizDetectiveItem item,
    bool isLocked,
  ) {
    Color bg = _theme.choiceBg;
    Color border = _theme.choiceBorder;
    if (isLocked) {
      if (index == item.correctIndex) {
        bg = _theme.isDarkSurface
            ? const Color(0xFF065F46)
            : Colors.green.shade100;
        border = Colors.green.shade500;
      } else if (index == _selectedIndex) {
        bg = _theme.isDarkSurface
            ? const Color(0xFF7F1D1D)
            : Colors.red.shade100;
        border = Colors.red.shade400;
      }
    } else if (_wrongAttempts > 0 && index == _selectedIndex) {
      bg = _theme.isDarkSurface
          ? const Color(0xFF7F1D1D)
          : Colors.red.shade50;
      border = Colors.red.shade300;
    }

    final letter = String.fromCharCode(65 + index);
    final isBuzzer = _mode == _QuizMode.buzzerGridArena;
    final isDossier = _mode == _QuizMode.evidenceDossier;

    return InkWell(
      onTap: isLocked ? null : () => _choose(index),
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: border,
            width: isBuzzer ? 2.2 : 1.6,
          ),
          boxShadow: isBuzzer && !isLocked
              ? [
                  BoxShadow(
                    color: _theme.primary.withValues(alpha: 0.14),
                    offset: const Offset(0, 3),
                    blurRadius: 0,
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            if (isBuzzer || isDossier) ...[
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isBuzzer
                      ? (_theme.isDarkSurface ? _theme.accent : _theme.primary)
                      : _theme.primary.withValues(alpha: 0.15),
                  shape: isBuzzer ? BoxShape.circle : BoxShape.rectangle,
                  borderRadius: isBuzzer ? null : BorderRadius.circular(7),
                ),
                child: Text(
                  letter,
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                    color: isBuzzer
                        ? (_theme.isDarkSurface ? Colors.black : Colors.white)
                        : (_theme.isDarkSurface
                            ? _theme.accent
                            : _theme.primary),
                  ),
                ),
              ),
              const SizedBox(width: 10),
            ] else ...[
              Icon(
                isLocked && index == item.correctIndex
                    ? Icons.check_box_rounded
                    : Icons.check_box_outline_blank_rounded,
                size: 20,
                color: _theme.isDarkSurface ? _theme.accent : _theme.primary,
              ),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: Text(
                item.choices[index],
                textAlign:
                    isBuzzer ? TextAlign.center : TextAlign.start,
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                  color: _theme.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSingleQuestionBody(List<QuizDetectiveItem> items) {
    final item = items[_idx];
    final isTrueFalse = _isTrueFalseItem(item);
    final promptImg = item.promptImageAsset?.trim() ?? '';
    final hasItemImg = !isTrueFalse &&
        promptImg.isNotEmpty &&
        !promptImg.startsWith('assets/book_pages/');
    final questionText = _cleanQuizQuestionText(item.question, item);
    final isLocked = _checked;
    final useTwoColChoices = item.choices.length >= 2 &&
        item.choices.length <= 4 &&
        item.choices.every((c) => c.length <= 24);

    final clueCard = item.clueText.trim().isNotEmpty
        ? Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _mode == _QuizMode.evidenceDossier
                  ? (_theme.isDarkSurface
                      ? _theme.subSurfaceBg
                      : const Color(0xFFFEFCE8))
                  : _theme.choiceBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _theme.choiceBorder, width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_mode == _QuizMode.evidenceDossier)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: _theme.primary.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'CASE EVIDENCE #${_idx + 1}',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.8,
                          color: _theme.isDarkSurface
                              ? _theme.accent
                              : _theme.primary,
                        ),
                      ),
                    ),
                  ),
                Text(
                  item.clueText,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    height: 1.42,
                    color: _theme.textPrimary,
                  ),
                ),
              ],
            ),
          )
        : const SizedBox.shrink();

    final choicesSection = LayoutBuilder(
      builder: (context, constraints) {
        if (useTwoColChoices &&
            _mode != _QuizMode.notebookSplitOrMatch &&
            constraints.maxWidth >= 420) {
          return Column(
            children: [
              for (int r = 0; r < item.choices.length; r += 2) ...[
                if (r > 0) const SizedBox(height: 10),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (int c = r;
                          c < r + 2 && c < item.choices.length;
                          c++) ...[
                        if (c > r) const SizedBox(width: 10),
                        Expanded(
                          child: _buildChoiceButton(c, item, isLocked),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          );
        }
        return Column(
          children: List.generate(item.choices.length, (i) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SizedBox(
                width: double.infinity,
                child: _buildChoiceButton(i, item, isLocked),
              ),
            );
          }),
        );
      },
    );

    final questionAndChoices = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_mode == _QuizMode.buzzerGridArena)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [_theme.promptGradientStart, _theme.promptGradientEnd],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                if (_streak >= 2)
                  Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.amberAccent,
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      'BUZZER STREAK x$_streak!',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        color: Colors.black,
                      ),
                    ),
                  ),
                Text(
                  questionText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 17.5,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          )
        else
          Text(
            questionText,
            textAlign: _mode == _QuizMode.notebookSplitOrMatch
                ? TextAlign.start
                : TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 17,
              color: _theme.textPrimary,
            ),
          ),
        const SizedBox(height: 14),
        choicesSection,
      ],
    );

    return Column(
      children: [
        _GameProgressHeader(
          gameId: widget.gameId,
          title: widget.spec.title,
          subtitle: widget.spec.subtitle,
          instructions: widget.spec.instructions,
          currentIndex: _idx,
          totalCount: items.length,
          score: _score,
          streak: _streak,
          theme: _theme,
        ),
        _buildReferenceSection(activeItem: item),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: _ThemedListenButton(
            theme: _theme,
            onPressed: () => _speakClue(item),
          ),
        ),
        if (_mode == _QuizMode.notebookSplitOrMatch &&
            (item.clueText.trim().isNotEmpty || hasItemImg)) ...[
          const SizedBox(height: 10),
          LayoutBuilder(
            builder: (context, constraints) {
              final split = constraints.maxWidth >= 600;
              final leftPane = Container(
                decoration: BoxDecoration(
                  color: _theme.choiceBg,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: _theme.choiceBorder),
                ),
                clipBehavior: Clip.antiAlias,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    border: Border(
                      left: BorderSide(color: _theme.secondary, width: 4),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (item.clueText.trim().isNotEmpty) clueCard,
                      if (hasItemImg) ...[
                        if (item.clueText.trim().isNotEmpty)
                          const SizedBox(height: 10),
                        _AssetPreviewBox(
                          assetPath: item.promptImageAsset!,
                          maxHeight: 190,
                          borderColor: _theme.cardBorder,
                        ),
                      ],
                    ],
                  ),
                ),
              );
              if (split) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 5, child: leftPane),
                    const SizedBox(width: 14),
                    Expanded(flex: 6, child: questionAndChoices),
                  ],
                );
              }
              return Column(
                children: [
                  leftPane,
                  const SizedBox(height: 14),
                  questionAndChoices,
                ],
              );
            },
          ),
        ] else ...[
          if (item.clueText.trim().isNotEmpty) ...[
            const SizedBox(height: 8),
            clueCard,
          ],
          if (hasItemImg) ...[
            const SizedBox(height: 12),
            _AssetPreviewBox(
              assetPath: item.promptImageAsset!,
              maxHeight: 190,
              borderColor: _theme.cardBorder,
            ),
          ],
          const SizedBox(height: 14),
          questionAndChoices,
        ],
        if (!isLocked && _wrongAttempts > 0) ...[
          const SizedBox(height: 14),
          _ThemedFeedbackBanner(
            isCorrect: false,
            headline: _retryAttemptHeadline(_wrongAttempts),
            theme: _theme,
          ),
        ],
        if (isLocked) ...[
          const SizedBox(height: 14),
          _ThemedFeedbackBanner(
            isCorrect: _isCorrect,
            isFinalWrong: !_isCorrect,
            headline: _isCorrect
                ? '✓ Correct!${_firstAttemptOnlySuffix(_wrongAttempts)}'
                : '✗ Answer: ${item.choices[item.correctIndex]}',
            detail: item.explanation.trim().isNotEmpty ? item.explanation : null,
            theme: _theme,
          ),
          if (!_isCorrect) ...[
            const SizedBox(height: 14),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor:
                    _theme.isDarkSurface ? _theme.accent : _theme.primary,
                foregroundColor:
                    _theme.isDarkSurface ? Colors.black : Colors.white,
              ),
              icon: Icon(
                _idx + 1 < items.length
                    ? Icons.arrow_forward_rounded
                    : Icons.emoji_events_rounded,
              ),
              label: Text(
                _idx + 1 < items.length ? 'Next Question' : 'See Final Score',
              ),
              onPressed: _advance,
            ),
          ],
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.spec.items;
    if (items.isEmpty) {
      return _EmptySpecScaffold(
        title: widget.spec.title,
        backgroundColor: widget.backgroundColor,
      );
    }

    if (_isCompleted) {
      return _ThemedGameScaffold(
        title: widget.spec.title,
        modeLabel: _modeLabel,
        current: items.length,
        total: items.length,
        score: _score,
        maxWidth: _useMatchBoard ? 860 : 720,
        theme: _theme,
        userBackgroundColor: widget.backgroundColor,
        child: _ThemedCompletionCard(
          title: widget.spec.completionTitle ?? '${widget.spec.title} Complete!',
          subtitle: widget.spec.completionSubtitle ?? widget.spec.subtitle,
          studentName: widget.studentName,
          score: _score,
          total: items.length,
          bestStreak: _bestStreak,
          theme: _theme,
          onPlayAgain: () => setState(_resetGame),
          onOpenBillboard: () => _triggerBillboard(
            context: context,
            spec: widget.spec,
            studentName: widget.studentName,
            score: _score,
            total: items.length,
            onPlayAgain: () => setState(_resetGame),
          ),
          onDone: () => Navigator.pop(context),
        ),
      );
    }

    return _ThemedGameScaffold(
      title: widget.spec.title,
      modeLabel: _modeLabel,
      current: _idx + 1,
      total: items.length,
      score: _score,
      maxWidth: (_useMatchBoard || _mode == _QuizMode.notebookSplitOrMatch)
          ? 860
          : 700,
      theme: _theme,
      userBackgroundColor: widget.backgroundColor,
      child: _useMatchBoard
          ? _buildMatchBoardBody(items)
          : _buildSingleQuestionBody(items),
    );
  }
}

// ============================================================================
// 3. DATA-DRIVEN SENTENCE BUILDER / MISTAKE-FIXING GAME (3 STYLES)
// ============================================================================

class DataSentenceBuilderGameScreen extends StatefulWidget {
  final String gameId;
  final SentenceBuilderGameSpec spec;
  final String studentName;
  final Color backgroundColor;
  final void Function(int score, int maxScore) onCompleted;

  const DataSentenceBuilderGameScreen({
    super.key,
    required this.gameId,
    required this.spec,
    required this.studentName,
    required this.backgroundColor,
    required this.onCompleted,
  });

  @override
  State<DataSentenceBuilderGameScreen> createState() =>
      _DataSentenceBuilderGameScreenState();
}

class _DataSentenceBuilderGameScreenState
    extends State<DataSentenceBuilderGameScreen> {
  late final _GameVisualTheme _theme;
  late final _SentenceMode _mode;

  int _idx = 0;
  int _score = 0;
  int _streak = 0;
  int _bestStreak = 0;
  int _wrongAttempts = 0;
  late List<String> _availableTokens;
  final List<String> _selectedTokens = [];
  int? _chosenOptionIndex;
  bool _checked = false;
  bool _isCorrect = false;
  bool _isCompleted = false;
  Timer? _autoAdvanceTimer;

  @override
  void initState() {
    super.initState();
    _theme = _resolveGameVisualTheme(widget.gameId, widget.spec);
    final hasAnyChoiceItems = widget.spec.items.any((i) => i.isChoiceMode);
    if (hasAnyChoiceItems && widget.spec.items.every((i) => i.isChoiceMode)) {
      // Choice-based mistake fixing naturally fits proofreaderNotebook or other modes
      final picked = _pickModeIndex(widget.gameId, 3, salt: 37);
      _mode = picked == 0
          ? _SentenceMode.proofreaderNotebook
          : _SentenceMode.values[picked];
    } else {
      _mode = _SentenceMode.values[
          _pickModeIndex(widget.gameId, _SentenceMode.values.length, salt: 37)];
    }
    if (widget.spec.items.isNotEmpty) {
      _loadItem();
    }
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
    _idx = 0;
    _score = 0;
    _streak = 0;
    _bestStreak = 0;
    _isCompleted = false;
    _loadItem();
  }

  void _loadItem({bool resetAttempts = true}) {
    _cancelAutoAdvanceTimer();
    final item = widget.spec.items[_idx];
    _availableTokens = List<String>.from(item.wordTiles);
    if (item.shuffleTiles && _availableTokens.length > 1) {
      _availableTokens.shuffle();
    }
    _selectedTokens.clear();
    _chosenOptionIndex = null;
    _checked = false;
    _isCorrect = false;
    if (resetAttempts) {
      _wrongAttempts = 0;
    }
  }

  String get _modeLabel {
    switch (_mode) {
      case _SentenceMode.magneticTileRail:
        return 'Magnetic Word-Tile Rail';
      case _SentenceMode.proofreaderNotebook:
        return 'Red-Pen Proofreader Notebook';
      case _SentenceMode.manuscriptTimeline:
        return 'Manuscript Sequence Strip';
    }
  }

  String _formatTokens(List<String> tokens) {
    return tokens
        .join(' ')
        .replaceAll(' ?', '?')
        .replaceAll(' .', '.')
        .replaceAll(' !', '!')
        .replaceAll(' ,', ',');
  }

  String _normalizeSentence(String s) {
    return s
        .trim()
        .replaceAll(RegExp(r'\s+'), ' ')
        .replaceAll(' ?', '?')
        .replaceAll(' .', '.')
        .replaceAll(' !', '!')
        .replaceAll(' ,', ',')
        .toLowerCase();
  }

  void _checkTileAnswer() {
    if (_checked) return;
    final item = widget.spec.items[_idx];
    final built = _formatTokens(_selectedTokens);
    final correct =
        _normalizeSentence(built) == _normalizeSentence(item.answerSentence);
    _recordSentenceAttempt(correct, item);
  }

  void _chooseOption(int optionIndex) {
    if (_checked) return;
    final item = widget.spec.items[_idx];
    final chosenText = item.choiceOptions[optionIndex];
    final correct = item.correctChoiceIndex != null
        ? optionIndex == item.correctChoiceIndex
        : _normalizeSentence(chosenText) ==
            _normalizeSentence(item.answerSentence);
    _chosenOptionIndex = optionIndex;
    _recordSentenceAttempt(correct, item);
  }

  void _recordSentenceAttempt(bool correct, SentenceBuilderItem item) {
    _cancelAutoAdvanceTimer();
    playAppSoundEffect(correct ? 'correct_game' : 'wrong');
    if (correct) {
      speakWordAloud(item.answerSentence);
      final isFirstAttempt = _wrongAttempts == 0;
      final expectedIdx = _idx;
      setState(() {
        if (isFirstAttempt) {
          _score++;
          _streak++;
          if (_streak > _bestStreak) _bestStreak = _streak;
        }
        _checked = true;
        _isCorrect = true;
      });
      _autoAdvanceTimer = Timer(_kCorrectAutoAdvanceDelay, () {
        if (!mounted ||
            _isCompleted ||
            !_checked ||
            !_isCorrect ||
            _idx != expectedIdx) {
          return;
        }
        _advance();
      });
      return;
    }

    setState(() {
      _wrongAttempts++;
      _streak = 0;
      if (_wrongAttempts >= _kMaxWrongAttempts) {
        _checked = true;
        _isCorrect = false;
      }
    });
  }

  void _advance() {
    _cancelAutoAdvanceTimer();
    final items = widget.spec.items;
    if (_idx + 1 < items.length) {
      setState(() {
        _idx++;
        _loadItem();
      });
    } else {
      setState(() => _isCompleted = true);
      widget.onCompleted(_score, items.length);
      playEndOfGameCelebration(
        studentName: widget.studentName,
        score: _score,
        total: items.length,
      );
    }
  }

  Widget _buildPromptCard(SentenceBuilderItem item) {
    final isProof = _mode == _SentenceMode.proofreaderNotebook;
    final isScript = _mode == _SentenceMode.manuscriptTimeline;
    final bg = _theme.isDarkSurface
        ? _theme.subSurfaceBg
        : (isProof ? const Color(0xFFFFF1F2) : const Color(0xFFFEF3C7));
    final border = _theme.isDarkSurface
        ? _theme.cardBorder
        : (isProof ? const Color(0xFFFDA4AF) : Colors.amber.shade300);

    final showListen = _checked && _isCorrect;
    final listenBtn = showListen
        ? _ThemedListenButton(
            theme: _theme,
            onPressed: () => speakWordAloud(
              (item.audioHint != null && item.audioHint!.trim().isNotEmpty)
                  ? item.audioHint!
                  : item.answerSentence,
            ),
          )
        : null;
    final badgeIcon = (isScript || isProof)
        ? Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _theme.primary.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              isProof ? Icons.rate_review_rounded : Icons.auto_stories_rounded,
              size: 20,
              color: _theme.isDarkSurface ? _theme.accent : _theme.primary,
            ),
          )
        : null;
    final proofLabel = isProof
        ? Text(
            item.isChoiceMode ? 'PROOFREAD & FIX' : 'DRAFT TO ASSEMBLE',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.8,
              color: _theme.isDarkSurface ? _theme.accent : Colors.red.shade700,
            ),
          )
        : null;
    final promptText = Text(
      simplifyPromptForStudents(item.prompt),
      style: TextStyle(
        fontSize: 16.5,
        fontWeight: FontWeight.w800,
        color: _theme.textPrimary,
      ),
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: isProof
            ? Border(
                left: BorderSide(color: Colors.redAccent.shade200, width: 4),
                top: BorderSide(color: border),
                right: BorderSide(color: border),
                bottom: BorderSide(color: border),
              )
            : Border.all(color: border, width: 1.6),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 400) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (badgeIcon != null || proofLabel != null || listenBtn != null) ...[
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    alignment: WrapAlignment.spaceBetween,
                    children: [
                      if (badgeIcon != null || proofLabel != null)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (badgeIcon != null) ...[
                              badgeIcon,
                              const SizedBox(width: 8),
                            ],
                            if (proofLabel != null) Flexible(child: proofLabel),
                          ],
                        ),
                      if (listenBtn != null) listenBtn,
                    ],
                  ),
                  const SizedBox(height: 10),
                ],
                promptText,
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (badgeIcon != null) ...[
                badgeIcon,
                const SizedBox(width: 10),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (proofLabel != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: proofLabel,
                      ),
                    promptText,
                  ],
                ),
              ),
              if (listenBtn != null) ...[
                const SizedBox(width: 8),
                listenBtn,
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _buildTileTray(SentenceBuilderItem item) {
    final isRail = _mode == _SentenceMode.magneticTileRail;
    final isScript = _mode == _SentenceMode.manuscriptTimeline;
    final totalTokens = _selectedTokens.length + _availableTokens.length;

    return Column(
      children: [
        Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 84),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: _theme.choiceBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _theme.isDarkSurface ? _theme.accent : _theme.primary,
              width: 2,
            ),
          ),
          child: _selectedTokens.isEmpty
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      isScript
                          ? 'Place the words in order along the manuscript strip...'
                          : 'Tap word tiles below in order to snap them onto the rail...',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: _theme.textSecondary),
                    ),
                    if (isRail && totalTokens > 0) ...[
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        alignment: WrapAlignment.center,
                        children: List.generate(min(totalTokens, 10), (i) {
                          return Container(
                            width: 34,
                            height: 24,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: _theme.cardBorder.withValues(alpha: 0.7),
                              ),
                            ),
                            child: Text(
                              '${i + 1}',
                              style: TextStyle(
                                fontSize: 11,
                                color: _theme.textSecondary,
                              ),
                            ),
                          );
                        }),
                      ),
                    ],
                  ],
                )
              : Wrap(
                  spacing: 6,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: List.generate(_selectedTokens.length, (i) {
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isScript && i > 0)
                          Padding(
                            padding: const EdgeInsets.only(right: 4),
                            child: Icon(
                              Icons.arrow_forward_rounded,
                              size: 14,
                              color: _theme.textSecondary,
                            ),
                          ),
                        ActionChip(
                          backgroundColor: _theme.isDarkSurface
                              ? _theme.accent
                              : _theme.primary.withValues(alpha: 0.16),
                          side: BorderSide(
                            color: _theme.isDarkSurface
                                ? _theme.accent
                                : _theme.primary,
                          ),
                          avatar: isRail
                              ? CircleAvatar(
                                  radius: 10,
                                  backgroundColor: _theme.isDarkSurface
                                      ? Colors.black26
                                      : _theme.primary,
                                  child: Text(
                                    '${i + 1}',
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                )
                              : null,
                          label: Text(
                            _selectedTokens[i],
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15.5,
                              color: _theme.isDarkSurface
                                  ? Colors.black
                                  : _theme.textPrimary,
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
                        ),
                      ],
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
              elevation: isRail ? 2 : 0,
              backgroundColor: _theme.isDarkSurface
                  ? _theme.subSurfaceBg
                  : Colors.amber.shade100,
              side: BorderSide(color: _theme.cardBorder),
              label: Text(
                _availableTokens[i],
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 15.5,
                  color: _theme.textPrimary,
                ),
              ),
              onPressed: _checked
                  ? null
                  : () {
                      setState(() {
                        final chosen = _availableTokens.removeAt(i);
                        _selectedTokens.add(chosen);
                      });
                    },
            );
          }),
        ),
        const SizedBox(height: 18),
        if (!_checked)
          Wrap(
            spacing: 10,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              if (_selectedTokens.isNotEmpty)
                OutlinedButton.icon(
                  icon: const Icon(Icons.backspace_outlined, size: 18),
                  label: const Text('Undo'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _theme.textPrimary,
                    side: BorderSide(color: _theme.cardBorder),
                  ),
                  onPressed: () {
                    setState(() {
                      final last = _selectedTokens.removeLast();
                      _availableTokens.add(last);
                    });
                  },
                ),
              OutlinedButton.icon(
                icon: const Icon(Icons.refresh, size: 18),
                label: const Text('Reset'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _theme.textPrimary,
                  side: BorderSide(color: _theme.cardBorder),
                ),
                onPressed: () => setState(() => _loadItem(resetAttempts: false)),
              ),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor:
                      _theme.isDarkSurface ? _theme.accent : _theme.primary,
                  foregroundColor:
                      _theme.isDarkSurface ? Colors.black : Colors.white,
                ),
                icon: const Icon(Icons.check_circle),
                label: const Text('Check Sentence ✓'),
                onPressed: _selectedTokens.isEmpty ? null : _checkTileAnswer,
              ),
            ],
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.spec.items;
    if (items.isEmpty) {
      return _EmptySpecScaffold(
        title: widget.spec.title,
        backgroundColor: widget.backgroundColor,
      );
    }

    if (_isCompleted) {
      return _ThemedGameScaffold(
        title: widget.spec.title,
        modeLabel: _modeLabel,
        current: items.length,
        total: items.length,
        score: _score,
        maxWidth: 720,
        theme: _theme,
        userBackgroundColor: widget.backgroundColor,
        child: _ThemedCompletionCard(
          title: widget.spec.completionTitle ?? '${widget.spec.title} Complete!',
          subtitle: widget.spec.completionSubtitle ?? widget.spec.subtitle,
          studentName: widget.studentName,
          score: _score,
          total: items.length,
          bestStreak: _bestStreak,
          theme: _theme,
          onPlayAgain: () => setState(_resetGame),
          onOpenBillboard: () => _triggerBillboard(
            context: context,
            spec: widget.spec,
            studentName: widget.studentName,
            score: _score,
            total: items.length,
            onPlayAgain: () => setState(_resetGame),
          ),
          onDone: () => Navigator.pop(context),
        ),
      );
    }

    final item = items[_idx];
    return _ThemedGameScaffold(
      title: widget.spec.title,
      modeLabel: _modeLabel,
      current: _idx + 1,
      total: items.length,
      score: _score,
      maxWidth: 720,
      theme: _theme,
      userBackgroundColor: widget.backgroundColor,
      child: Column(
        children: [
          _GameProgressHeader(
            gameId: widget.gameId,
            title: widget.spec.title,
            subtitle: widget.spec.subtitle,
            instructions: widget.spec.instructions,
            currentIndex: _idx,
            totalCount: items.length,
            score: _score,
            streak: _streak,
            theme: _theme,
          ),
          const SizedBox(height: 14),
          _buildPromptCard(item),
          const SizedBox(height: 16),
          if (item.isChoiceMode)
            Column(
              children: List.generate(item.choiceOptions.length, (i) {
                Color bg = _theme.choiceBg;
                Color border = _theme.choiceBorder;
                if (_checked) {
                  final isRightChoice = item.correctChoiceIndex != null
                      ? i == item.correctChoiceIndex
                      : _normalizeSentence(item.choiceOptions[i]) ==
                          _normalizeSentence(item.answerSentence);
                  if (isRightChoice) {
                    bg = _theme.isDarkSurface
                        ? const Color(0xFF065F46)
                        : Colors.green.shade100;
                    border = Colors.green.shade500;
                  } else if (i == _chosenOptionIndex) {
                    bg = _theme.isDarkSurface
                        ? const Color(0xFF7F1D1D)
                        : Colors.red.shade100;
                    border = Colors.red.shade400;
                  }
                } else if (_wrongAttempts > 0 && i == _chosenOptionIndex) {
                  bg = _theme.isDarkSurface
                      ? const Color(0xFF7F1D1D)
                      : Colors.red.shade50;
                  border = Colors.red.shade300;
                }
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    onTap: _checked ? null : () => _chooseOption(i),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: border, width: 1.6),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 26,
                            height: 26,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: _theme.primary.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Text(
                              '${i + 1}',
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 12,
                                color: _theme.isDarkSurface
                                    ? _theme.accent
                                    : _theme.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item.choiceOptions[i],
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                                color: _theme.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            )
          else
            _buildTileTray(item),
          if (!_checked && _wrongAttempts > 0) ...[
            const SizedBox(height: 14),
            _ThemedFeedbackBanner(
              isCorrect: false,
              headline: _retryAttemptHeadline(_wrongAttempts),
              theme: _theme,
            ),
          ],
          if (_checked) ...[
            const SizedBox(height: 14),
            _ThemedFeedbackBanner(
              isCorrect: _isCorrect,
              isFinalWrong: !_isCorrect,
              headline: _isCorrect
                  ? '✓ Correct! "${item.answerSentence}"${_firstAttemptOnlySuffix(_wrongAttempts)}'
                  : '✗ Target Sentence: "${item.answerSentence}"',
              detail: (item.explanation != null &&
                      item.explanation!.trim().isNotEmpty)
                  ? item.explanation
                  : null,
              theme: _theme,
            ),
            if (!_isCorrect) ...[
              const SizedBox(height: 14),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor:
                      _theme.isDarkSurface ? _theme.accent : _theme.primary,
                  foregroundColor:
                      _theme.isDarkSurface ? Colors.black : Colors.white,
                ),
                icon: Icon(
                  _idx + 1 < items.length
                      ? Icons.arrow_forward_rounded
                      : Icons.emoji_events_rounded,
                ),
                label: Text(
                  _idx + 1 < items.length ? 'Next Sentence' : 'See Final Score',
                ),
                onPressed: _advance,
              ),
            ],
          ],
        ],
      ),
    );
  }
}

// ============================================================================
// 4. DATA-DRIVEN WORD SCRAMBLE / ANAGRAM / DECODER GAME (3 MECHANIC STYLES)
// ============================================================================

class DataWordScrambleGameScreen extends StatefulWidget {
  final String gameId;
  final WordScrambleGameSpec spec;
  final String studentName;
  final Color backgroundColor;
  final void Function(int score, int maxScore) onCompleted;

  const DataWordScrambleGameScreen({
    super.key,
    required this.gameId,
    required this.spec,
    required this.studentName,
    required this.backgroundColor,
    required this.onCompleted,
  });

  @override
  State<DataWordScrambleGameScreen> createState() =>
      _DataWordScrambleGameScreenState();
}

class _DataWordScrambleGameScreenState
    extends State<DataWordScrambleGameScreen> {
  static const int _kMaxVaultStrikes = _kMaxWrongAttempts;

  late final _GameVisualTheme _theme;
  late final _ScrambleMode _mode;
  final TextEditingController _ctrl = TextEditingController();
  final FocusNode _answerFocusNode = FocusNode();
  final Random _rng = Random();

  int _idx = 0;
  int _score = 0;
  int _streak = 0;
  int _bestStreak = 0;
  int _wrongAttempts = 0;
  bool _checked = false;
  bool _correct = false;
  bool _showExtraHint = false;
  bool _isCompleted = false;
  Timer? _autoAdvanceTimer;

  // Classic Letter Rack state
  late String _displayedScrambled;
  late List<String> _letterButtons;
  final List<int> _usedRackIndices = [];

  // Safe-Dial A-Z state
  final Set<String> _guessedLetters = {};
  final Set<String> _wrongLetters = {};

  // Missing-Vowels Decoder state
  late List<int> _blankIndices;
  final List<String> _filledBlanks = [];
  late List<String> _decoderPadLetters;

  @override
  void initState() {
    super.initState();
    _theme = _resolveGameVisualTheme(widget.gameId, widget.spec);
    _mode = _ScrambleMode.values[
        _pickModeIndex(widget.gameId, _ScrambleMode.values.length, salt: 53)];
    _ctrl.addListener(_onCtrlOrFocusChanged);
    _answerFocusNode.addListener(_onCtrlOrFocusChanged);
    if (widget.spec.items.isNotEmpty) {
      _prepareCurrentItem();
    }
  }

  void _onCtrlOrFocusChanged() {
    if (mounted) setState(() {});
  }

  void _cancelAutoAdvanceTimer() {
    _autoAdvanceTimer?.cancel();
    _autoAdvanceTimer = null;
  }

  @override
  void dispose() {
    _cancelAutoAdvanceTimer();
    _ctrl.removeListener(_onCtrlOrFocusChanged);
    _answerFocusNode.removeListener(_onCtrlOrFocusChanged);
    _answerFocusNode.dispose();
    _ctrl.dispose();
    super.dispose();
  }

  void _resetGame() {
    _cancelAutoAdvanceTimer();
    _idx = 0;
    _score = 0;
    _streak = 0;
    _bestStreak = 0;
    _isCompleted = false;
    _ctrl.clear();
    _prepareCurrentItem();
  }

  String get _modeLabel {
    switch (_mode) {
      case _ScrambleMode.classicLetterRack:
        return 'Classic Letter Rack';
      case _ScrambleMode.safeDialCodeGuesser:
        return 'A–Z Secret Safe-Dial';
      case _ScrambleMode.missingVowelsFlashDecoder:
        return 'Missing-Vowels Decoder';
    }
  }

  bool _isAsciiLetter(String ch) {
    if (ch.length != 1) return false;
    final code = ch.toLowerCase().codeUnitAt(0);
    return code >= 97 && code <= 122;
  }

  void _prepareCurrentItem() {
    _cancelAutoAdvanceTimer();
    final item = widget.spec.items[_idx];
    final target = item.targetWord.trim();
    _wrongAttempts = 0;
    _checked = false;
    _correct = false;
    _showExtraHint = false;
    _ctrl.clear();
    _usedRackIndices.clear();
    _guessedLetters.clear();
    _wrongLetters.clear();
    _filledBlanks.clear();

    if (item.scrambledLetters != null &&
        item.scrambledLetters!.trim().isNotEmpty) {
      _displayedScrambled = item.scrambledLetters!.trim();
    } else {
      final chars = target.replaceAll(' ', '').split('');
      if (chars.length > 1) {
        final original = chars.join();
        for (int attempt = 0; attempt < 6; attempt++) {
          chars.shuffle(_rng);
          if (chars.join().toLowerCase() != original.toLowerCase()) break;
        }
      }
      _displayedScrambled = chars.join(' ');
    }

    final rawLetters = target.replaceAll(' ', '').split('');
    rawLetters.shuffle(_rng);
    _letterButtons = rawLetters;

    // Prepare Missing-Vowels blank indices
    const vowels = {'a', 'e', 'i', 'o', 'u'};
    final blanks = <int>[];
    for (int i = 0; i < target.length; i++) {
      final ch = target[i];
      if (i == 0 && item.showFirstLetterCue && target.length > 1) continue;
      if (_isAsciiLetter(ch) && vowels.contains(ch.toLowerCase())) {
        blanks.add(i);
      }
    }
    final alphaIndices = <int>[];
    for (int i = 0; i < target.length; i++) {
      if (i == 0 && item.showFirstLetterCue && target.length > 1) continue;
      if (_isAsciiLetter(target[i])) alphaIndices.add(i);
    }
    final minDesired = max(1, (alphaIndices.length * 0.4).round());
    if (blanks.length < minDesired) {
      for (final idx in alphaIndices) {
        if (!blanks.contains(idx) && idx % 2 == 1) {
          blanks.add(idx);
        }
        if (blanks.length >= minDesired) break;
      }
      if (blanks.isEmpty && alphaIndices.isNotEmpty) {
        blanks.add(alphaIndices.first);
      }
    }
    blanks.sort();
    _blankIndices = blanks;

    final padChars = <String>['a', 'e', 'i', 'o', 'u'];
    final seenLower = <String>{'a', 'e', 'i', 'o', 'u'};
    for (final bi in _blankIndices) {
      final ch = target[bi];
      if (seenLower.add(ch.toLowerCase())) {
        padChars.add(ch);
      }
    }
    padChars.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    _decoderPadLetters = padChars;
  }

  void _finishWordResult(bool isOk) {
    _cancelAutoAdvanceTimer();
    final right = widget.spec.items[_idx].targetWord.trim();
    playAppSoundEffect(isOk ? 'correct_game' : 'wrong');
    if (isOk) {
      speakWordAloud(right);
      final isFirstAttempt = _wrongAttempts == 0;
      final expectedIdx = _idx;
      setState(() {
        _checked = true;
        _correct = true;
        if (isFirstAttempt) {
          _score++;
          _streak++;
          if (_streak > _bestStreak) _bestStreak = _streak;
        }
      });
      _autoAdvanceTimer = Timer(_kCorrectAutoAdvanceDelay, () {
        if (!mounted ||
            _isCompleted ||
            !_checked ||
            !_correct ||
            _idx != expectedIdx) {
          return;
        }
        _advance();
      });
      return;
    }
    setState(() {
      _wrongAttempts++;
      _streak = 0;
      if (_wrongAttempts >= _kMaxWrongAttempts) {
        _checked = true;
        _correct = false;
      }
    });
  }

  void _tapRackTile(int tileIdx) {
    if (_checked || _usedRackIndices.contains(tileIdx)) return;
    final ch = _letterButtons[tileIdx];
    setState(() {
      _usedRackIndices.add(tileIdx);
      _ctrl.text = '${_ctrl.text}$ch';
      _ctrl.selection = TextSelection.collapsed(offset: _ctrl.text.length);
    });
  }

  void _appendExtraChar(String ch) {
    if (_checked) return;
    setState(() {
      _ctrl.text = '${_ctrl.text}$ch';
      _ctrl.selection = TextSelection.collapsed(offset: _ctrl.text.length);
    });
  }

  void _clearRackAndInput() {
    if (_checked) return;
    setState(() {
      _ctrl.clear();
      _usedRackIndices.clear();
    });
  }

  void _tapSafeDialLetter(String keyChar) {
    if (_checked) return;
    final lower = keyChar.toLowerCase();
    if (_guessedLetters.contains(lower) || _wrongLetters.contains(lower)) return;

    final target = widget.spec.items[_idx].targetWord.trim().toLowerCase();
    if (target.contains(lower)) {
      setState(() => _guessedLetters.add(lower));
      final allRevealed = target.split('').every(
            (ch) => !_isAsciiLetter(ch) || _guessedLetters.contains(ch),
          );
      if (allRevealed) {
        _finishWordResult(true);
      }
    } else {
      setState(() => _wrongLetters.add(lower));
      _finishWordResult(false);
    }
  }

  void _tapDecoderPadLetter(String keyChar) {
    if (_checked || _filledBlanks.length >= _blankIndices.length) return;
    setState(() {
      _filledBlanks.add(keyChar);
    });
  }

  String _buildDecodedWord(String target) {
    final chars = target.split('');
    for (int b = 0; b < _blankIndices.length; b++) {
      final pos = _blankIndices[b];
      chars[pos] = b < _filledBlanks.length ? _filledBlanks[b] : '_';
    }
    return chars.join();
  }

  void _submit() {
    if (_checked) return;
    final target = widget.spec.items[_idx].targetWord.trim();
    String candidate;
    if (_mode == _ScrambleMode.missingVowelsFlashDecoder &&
        _ctrl.text.trim().isEmpty) {
      if (_filledBlanks.length < _blankIndices.length) return;
      candidate = _buildDecodedWord(target);
    } else {
      candidate = _ctrl.text.trim();
      if (candidate.isEmpty) return;
    }
    final isOk = candidate.toLowerCase() == target.toLowerCase();
    _finishWordResult(isOk);
  }

  void _advance() {
    _cancelAutoAdvanceTimer();
    final items = widget.spec.items;
    if (_idx + 1 < items.length) {
      setState(() {
        _idx++;
        _prepareCurrentItem();
      });
    } else {
      setState(() => _isCompleted = true);
      widget.onCompleted(_score, items.length);
      playEndOfGameCelebration(
        studentName: widget.studentName,
        score: _score,
        total: items.length,
      );
    }
  }

  void _handleSlotBoxTap(int globalIndex, bool isRevealed) {
    if (_mode != _ScrambleMode.safeDialCodeGuesser) {
      _answerFocusNode.requestFocus();
    }
    if (_checked || !isRevealed) return;

    if (_mode == _ScrambleMode.missingVowelsFlashDecoder) {
      final blankPos = _blankIndices.indexOf(globalIndex);
      if (blankPos >= 0 && blankPos < _filledBlanks.length) {
        setState(() {
          _filledBlanks.removeAt(blankPos);
        });
      }
      return;
    }

    if (_mode == _ScrambleMode.classicLetterRack &&
        globalIndex >= 0 &&
        globalIndex < _ctrl.text.length) {
      final current = _ctrl.text;
      final removedChar = current[globalIndex];
      final nextText =
          current.substring(0, globalIndex) + current.substring(globalIndex + 1);
      setState(() {
        for (int k = _usedRackIndices.length - 1; k >= 0; k--) {
          final tileIdx = _usedRackIndices[k];
          if (_letterButtons[tileIdx].toLowerCase() ==
              removedChar.toLowerCase()) {
            _usedRackIndices.removeAt(k);
            break;
          }
        }
        _ctrl.value = TextEditingValue(
          text: nextText,
          selection: TextSelection.collapsed(offset: nextText.length),
        );
      });
    }
  }

  Widget _buildSingleSlotBox(
    String targetChar,
    int globalIndex,
    List<String> typedChars,
    double slotWidth,
    double slotHeight,
    double fontSize,
  ) {
    String displayChar = '';
    bool isRevealed = false;
    bool isBlankSlot = false;
    bool isActiveSlot = false;

    if (_mode == _ScrambleMode.safeDialCodeGuesser) {
      if (_checked ||
          !_isAsciiLetter(targetChar) ||
          _guessedLetters.contains(targetChar.toLowerCase())) {
        displayChar = targetChar;
        isRevealed = true;
      }
    } else if (_mode == _ScrambleMode.missingVowelsFlashDecoder) {
      final blankPos = _blankIndices.indexOf(globalIndex);
      if (blankPos == -1) {
        displayChar = targetChar;
        isRevealed = true;
      } else {
        isBlankSlot = true;
        if (_checked) {
          displayChar = targetChar;
          isRevealed = true;
        } else if (blankPos < _filledBlanks.length) {
          displayChar = _filledBlanks[blankPos];
          isRevealed = true;
        } else if (_answerFocusNode.hasFocus &&
            blankPos == _filledBlanks.length) {
          isActiveSlot = true;
        }
      }
    } else {
      if (_checked) {
        displayChar = targetChar;
        isRevealed = true;
      } else if (globalIndex < typedChars.length) {
        displayChar = typedChars[globalIndex];
        isRevealed = true;
      } else if (_answerFocusNode.hasFocus &&
          globalIndex == typedChars.length) {
        isActiveSlot = true;
      }
    }

    final activeBorderColor =
        _theme.isDarkSurface ? _theme.accent : _theme.primary;

    return Container(
      width: slotWidth,
      height: slotHeight,
      decoration: BoxDecoration(
        color: isBlankSlot
            ? (_theme.isDarkSurface
                ? _theme.accent.withValues(alpha: 0.16)
                : const Color(0xFFFEF3C7))
            : (isRevealed ? _theme.choiceBg : _theme.cardBg),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: isActiveSlot
              ? activeBorderColor
              : (isBlankSlot
                  ? _theme.accent
                  : (isRevealed ? _theme.primary : _theme.cardBorder)),
          width: isActiveSlot ? 2.2 : (isBlankSlot ? 1.8 : 1.4),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: _checked
              ? null
              : () => _handleSlotBoxTap(globalIndex, isRevealed),
          child: Center(
            child: Text(
              displayChar,
              maxLines: 1,
              softWrap: false,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w900,
                color: _theme.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSlotBoxes(String target) {
    final chars = target.split('');
    final typedChars = _ctrl.text.split('');
    final words = <List<int>>[];
    var currentWord = <int>[];
    for (int i = 0; i < chars.length; i++) {
      if (chars[i] == ' ') {
        if (currentWord.isNotEmpty) {
          words.add(currentWord);
          currentWord = <int>[];
        }
      } else {
        currentWord.add(i);
      }
    }
    if (currentWord.isNotEmpty) {
      words.add(currentWord);
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final availW = constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : 320.0;
        final longestWord =
            words.fold<int>(1, (m, w) => w.length > m ? w.length : m);
        final spacing = longestWord >= 10 ? 3.0 : 4.0;
        final fitted =
            ((availW - (longestWord - 1) * spacing) / longestWord).floorToDouble();
        final slotWidth = fitted.clamp(20.0, 28.0);
        final slotHeight = (slotWidth + 5.0).clamp(26.0, 34.0);
        final fontSize = slotWidth >= 26.0 ? 16.0 : (slotWidth >= 22.0 ? 14.0 : 12.5);

        return Wrap(
          spacing: 12,
          runSpacing: 6,
          alignment: WrapAlignment.center,
          children: words.map((wordIndices) {
            return FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (int j = 0; j < wordIndices.length; j++) ...[
                    if (j > 0) SizedBox(width: spacing),
                    _buildSingleSlotBox(
                      chars[wordIndices[j]],
                      wordIndices[j],
                      typedChars,
                      slotWidth,
                      slotHeight,
                      fontSize,
                    ),
                  ],
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildCompactHorizontalLetterRow({
    required int count,
    required String Function(int index) labelFor,
    required bool Function(int index) isDisabled,
    required void Function(int index) onTapIndex,
  }) {
    if (count == 0) return const SizedBox.shrink();
    return LayoutBuilder(
      builder: (context, constraints) {
        final availW = constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : 320.0;
        final spacing = count >= 10 ? 3.0 : 4.0;
        final tileW =
            ((availW - (count - 1) * spacing) / count).floorToDouble().clamp(22.0, 32.0);
        final tileH = (tileW + 4.0).clamp(28.0, 36.0);
        final fontSize = tileW >= 28.0 ? 14.5 : 13.0;

        return Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(count, (i) {
                final disabled = isDisabled(i);
                return Padding(
                  padding: EdgeInsets.only(left: i == 0 ? 0 : spacing),
                  child: Material(
                    color: disabled
                        ? Colors.grey.withValues(alpha: 0.22)
                        : (_theme.isDarkSurface
                            ? _theme.accent
                            : Colors.amber.shade100),
                    borderRadius: BorderRadius.circular(8),
                    child: InkWell(
                      onTap: disabled ? null : () => onTapIndex(i),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        width: tileW,
                        height: tileH,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: disabled
                                ? Colors.grey.withValues(alpha: 0.3)
                                : (_theme.isDarkSurface
                                    ? _theme.accent
                                    : Colors.amber.shade400),
                          ),
                        ),
                        child: Text(
                          labelFor(i),
                          maxLines: 1,
                          softWrap: false,
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: fontSize,
                            color: disabled
                                ? Colors.grey
                                : (_theme.isDarkSurface
                                    ? Colors.black
                                    : Colors.black87),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        );
      },
    );
  }

  Widget _buildModeInteraction(WordScrambleItem item, String target) {
    switch (_mode) {
      case _ScrambleMode.classicLetterRack:
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _theme.promptGradientStart,
                    _theme.promptGradientEnd,
                  ],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.center,
                child: Text(
                  _displayedScrambled,
                  maxLines: 1,
                  softWrap: false,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                    color: Colors.amberAccent,
                    letterSpacing: 1.4,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            _buildSlotBoxes(target),
            const SizedBox(height: 10),
            _buildCompactHorizontalLetterRow(
              count: _letterButtons.length,
              labelFor: (i) => _letterButtons[i],
              isDisabled: (i) => _checked || _usedRackIndices.contains(i),
              onTapIndex: _tapRackTile,
            ),
            if (!_checked && (target.contains(' ') || _ctrl.text.isNotEmpty)) ...[
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                alignment: WrapAlignment.center,
                children: [
                  if (target.contains(' '))
                    ActionChip(
                      visualDensity: VisualDensity.compact,
                      backgroundColor: _theme.choiceBg,
                      label: Text(
                        'Space',
                        style: TextStyle(
                          fontSize: 12,
                          color: _theme.textPrimary,
                        ),
                      ),
                      onPressed: () => _appendExtraChar(' '),
                    ),
                  if (_ctrl.text.isNotEmpty)
                    ActionChip(
                      visualDensity: VisualDensity.compact,
                      backgroundColor: Colors.grey.shade200,
                      label: const Text(
                        'Clear',
                        style: TextStyle(fontSize: 12),
                      ),
                      onPressed: _clearRackAndInput,
                    ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            _buildTextFieldAndCheckRow('Type or tap letters to answer'),
          ],
        );

      case _ScrambleMode.safeDialCodeGuesser:
        final strikesLeft = max(0, _kMaxVaultStrikes - _wrongLetters.length);
        return Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _theme.promptGradientStart,
                    _theme.promptGradientEnd,
                  ],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.lock_open_rounded,
                        color: Colors.amberAccent,
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          'VAULT DIAL • ${strikesLeft == 1 ? '1 try left' : '$strikesLeft tries left'}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 12,
                            letterSpacing: 0.7,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _buildSlotBoxes(target),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 4,
              runSpacing: 4,
              alignment: WrapAlignment.center,
              children: List.generate(26, (i) {
                final keyChar = String.fromCharCode(97 + i);
                final lower = keyChar.toLowerCase();
                final isHit = _guessedLetters.contains(lower);
                final isMiss = _wrongLetters.contains(lower);

                Color bg = _theme.choiceBg;
                Color fg = _theme.textPrimary;
                if (isHit) {
                  bg = Colors.green;
                  fg = Colors.white;
                } else if (isMiss) {
                  bg = Colors.red.withValues(alpha: 0.25);
                  fg = Colors.grey;
                }

                return InkWell(
                  onTap: (_checked || isHit || isMiss)
                      ? null
                      : () => _tapSafeDialLetter(keyChar),
                  borderRadius: BorderRadius.circular(7),
                  child: Container(
                    width: 28,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(
                        color: isHit ? Colors.green.shade700 : _theme.cardBorder,
                      ),
                    ),
                    child: Text(
                      keyChar,
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                        color: fg,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        );

      case _ScrambleMode.missingVowelsFlashDecoder:
        return Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _theme.choiceBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _theme.cardBorder, width: 1.6),
              ),
              child: Column(
                children: [
                  Text(
                    'FILL THE MISSING LETTERS',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.8,
                      color: _theme.isDarkSurface
                          ? _theme.accent
                          : _theme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildSlotBoxes(target),
                ],
              ),
            ),
            const SizedBox(height: 10),
            _buildCompactHorizontalLetterRow(
              count: _decoderPadLetters.length,
              labelFor: (i) => _decoderPadLetters[i],
              isDisabled: (_) =>
                  _checked || _filledBlanks.length >= _blankIndices.length,
              onTapIndex: (i) => _tapDecoderPadLetter(_decoderPadLetters[i]),
            ),
            if (!_checked && _filledBlanks.isNotEmpty) ...[
              const SizedBox(height: 6),
              ActionChip(
                visualDensity: VisualDensity.compact,
                backgroundColor: Colors.grey.shade200,
                label: const Text('Undo', style: TextStyle(fontSize: 12)),
                onPressed: () => setState(() => _filledBlanks.removeLast()),
              ),
            ],
            const SizedBox(height: 12),
            _buildTextFieldAndCheckRow('Tap missing letters or type full word'),
          ],
        );
    }
  }

  Widget _buildTextFieldAndCheckRow(String label) {
    final canSubmitMissingVowels =
        _mode == _ScrambleMode.missingVowelsFlashDecoder &&
            _filledBlanks.length >= _blankIndices.length;

    final field = TextField(
      controller: _ctrl,
      focusNode: _answerFocusNode,
      enabled: !_checked,
      style: TextStyle(
        color: _theme.textPrimary,
        fontWeight: FontWeight.w700,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: _theme.textSecondary),
        filled: true,
        fillColor: _theme.choiceBg,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onSubmitted: (_) => _submit(),
    );

    final submitBtn = FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: _theme.isDarkSurface ? _theme.accent : _theme.primary,
        foregroundColor: _theme.isDarkSurface ? Colors.black : Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      icon: const Icon(Icons.check),
      label: Text(canSubmitMissingVowels ? 'Decode ✓' : 'Check ✓'),
      onPressed: _checked ? null : _submit,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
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
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.spec.items;
    if (items.isEmpty) {
      return _EmptySpecScaffold(
        title: widget.spec.title,
        backgroundColor: widget.backgroundColor,
      );
    }

    if (_isCompleted) {
      return _ThemedGameScaffold(
        title: widget.spec.title,
        modeLabel: _modeLabel,
        current: items.length,
        total: items.length,
        score: _score,
        maxWidth: 640,
        theme: _theme,
        userBackgroundColor: widget.backgroundColor,
        child: _ThemedCompletionCard(
          title: widget.spec.completionTitle ?? '${widget.spec.title} Complete!',
          subtitle: widget.spec.completionSubtitle ?? widget.spec.subtitle,
          studentName: widget.studentName,
          score: _score,
          total: items.length,
          bestStreak: _bestStreak,
          theme: _theme,
          onPlayAgain: () => setState(_resetGame),
          onOpenBillboard: () => _triggerBillboard(
            context: context,
            spec: widget.spec,
            studentName: widget.studentName,
            score: _score,
            total: items.length,
            onPlayAgain: () => setState(_resetGame),
          ),
          onDone: () => Navigator.pop(context),
        ),
      );
    }

    final item = items[_idx];
    final target = item.targetWord.trim();
    final firstChar = target.isNotEmpty ? target[0] : '?';
    final hasHintImage =
        item.imageAsset != null && item.imageAsset!.trim().isNotEmpty;
    final hasHintIcon =
        item.iconName != null && item.iconName!.trim().isNotEmpty;
    final hasVisualHint = hasHintImage || hasHintIcon;

    return _ThemedGameScaffold(
      title: widget.spec.title,
      modeLabel: _modeLabel,
      current: _idx + 1,
      total: items.length,
      score: _score,
      maxWidth: 640,
      theme: _theme,
      userBackgroundColor: widget.backgroundColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _GameProgressHeader(
            gameId: widget.gameId,
            title: widget.spec.title,
            subtitle: widget.spec.subtitle,
            instructions: widget.spec.instructions,
            currentIndex: _idx,
            totalCount: items.length,
            score: _score,
            streak: _streak,
            theme: _theme,
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            alignment: WrapAlignment.center,
            children: [
              if (item.showFirstLetterCue)
                Chip(
                  visualDensity: VisualDensity.compact,
                  backgroundColor: _theme.choiceBg,
                  label: Text(
                    'Starts with "$firstChar" • ${target.replaceAll(' ', '').length} letters',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: _theme.textPrimary,
                    ),
                  ),
                ),
              _ThemedListenButton(
                label: _checked ? 'Hear Word' : 'Listen to Clue',
                theme: _theme,
                onPressed: () => speakWordAloud(_checked ? target : item.clue),
              ),
              if (hasVisualHint)
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _theme.textPrimary,
                    side: BorderSide(color: _theme.cardBorder),
                  ),
                  icon: const Icon(Icons.lightbulb_outline, size: 18),
                  label: Text(_showExtraHint ? 'Hide Hint' : 'Hint'),
                  onPressed: () =>
                      setState(() => _showExtraHint = !_showExtraHint),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            item.clue,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: _theme.textPrimary,
            ),
          ),
          if (item.meaning != null && item.meaning!.trim().isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              item.meaning!,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                color: _theme.textSecondary,
              ),
            ),
          ],
          if (_showExtraHint && hasVisualHint) ...[
            const SizedBox(height: 10),
            if (hasHintImage)
              _AssetPreviewBox(
                assetPath: item.imageAsset!,
                maxHeight: 150,
                borderColor: _theme.cardBorder,
              )
            else
              CircleAvatar(
                radius: 28,
                backgroundColor: _theme.choiceBg,
                child: Icon(
                  _resolveIconData(item.iconName),
                  size: 30,
                  color: _theme.isDarkSurface ? _theme.accent : _theme.primary,
                ),
              ),
          ],
          const SizedBox(height: 14),
          _buildModeInteraction(item, target),
          if (!_checked && _wrongAttempts > 0) ...[
            const SizedBox(height: 14),
            _ThemedFeedbackBanner(
              isCorrect: false,
              headline: _retryAttemptHeadline(_wrongAttempts),
              theme: _theme,
            ),
          ],
          if (_checked) ...[
            const SizedBox(height: 14),
            _ThemedFeedbackBanner(
              isCorrect: _correct,
              isFinalWrong: !_correct,
              headline: _correct
                  ? '✓ Correct! "$target"${_firstAttemptOnlySuffix(_wrongAttempts)}'
                  : '✗ Answer: "$target"',
              theme: _theme,
            ),
            if (!_correct) ...[
              const SizedBox(height: 14),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor:
                      _theme.isDarkSurface ? _theme.accent : _theme.primary,
                  foregroundColor:
                      _theme.isDarkSurface ? Colors.black : Colors.white,
                ),
                icon: Icon(
                  _idx + 1 < items.length
                      ? Icons.arrow_forward_rounded
                      : Icons.emoji_events_rounded,
                ),
                label: Text(
                  _idx + 1 < items.length ? 'Next Word' : 'See Final Score',
                ),
                onPressed: _advance,
              ),
            ],
          ],
        ],
      ),
    );
  }
}
