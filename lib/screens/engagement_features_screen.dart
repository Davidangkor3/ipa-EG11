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
    id: 'first_step',
    title: 'First Step',
    emoji: '🌱',
    description: 'Complete your first English activity, game, or daily check-in!',
    color: Color(0xFF16A34A),
  ),
  MilestoneBadgeDefinition(
    id: 'streak_3',
    title: '3-Day Fire Streak',
    emoji: '🔥',
    description: 'Practice English for 3 consecutive days in a row!',
    color: Color(0xFFEA580C),
  ),
  MilestoneBadgeDefinition(
    id: 'streak_7',
    title: '7-Day Super Scholar',
    emoji: '⚡',
    description: 'Maintain an awesome 7-day study streak!',
    color: Color(0xFFD97706),
  ),
  MilestoneBadgeDefinition(
    id: 'pts_250',
    title: '250-Point Rising Star',
    emoji: '⭐',
    description: 'Earn 250+ total points across lessons, games, and tests!',
    color: Color(0xFFEAB308),
  ),
  MilestoneBadgeDefinition(
    id: 'pts_500',
    title: '500-Point Bronze Medal',
    emoji: '🥉',
    description: 'Reach 500+ total points on the class leaderboard!',
    color: Color(0xFF2563EB),
  ),
  MilestoneBadgeDefinition(
    id: 'pts_1000',
    title: '1,000-Point Gold Champion',
    emoji: '👑',
    description: 'Master the units and reach 1,000+ total points!',
    color: Color(0xFF7C3AED),
  ),
  MilestoneBadgeDefinition(
    id: 'quiz_ace',
    title: 'Unit Test & Quiz Ace',
    emoji: '🎯',
    description: 'Score 80% or higher on a Unit Test or vocabulary quiz!',
    color: Color(0xFFDB2777),
  ),
  MilestoneBadgeDefinition(
    id: 'blitz_master',
    title: 'Word Blitz Master',
    emoji: '🚀',
    description: 'Complete a 60-Second Word Blitz speed round!',
    color: Color(0xFF0D9488),
  ),
  MilestoneBadgeDefinition(
    id: 'homework_hero',
    title: 'Homework Hero',
    emoji: '📝',
    description: 'Complete and submit 3+ assigned homework tasks!',
    color: Color(0xFF4F46E5),
  ),
  MilestoneBadgeDefinition(
    id: 'star_collector',
    title: 'Star Collector',
    emoji: '🌟',
    description: 'Collect 50+ Gold Stars from English games and lessons!',
    color: Color(0xFFF59E0B),
  ),
  MilestoneBadgeDefinition(
    id: 'diamond_hunter',
    title: 'Diamond Scholar',
    emoji: '💎',
    description: 'Earn 3+ Diamonds by getting perfect first-attempt scores!',
    color: Color(0xFF0284C7),
  ),
  MilestoneBadgeDefinition(
    id: 'grand_legend',
    title: 'Grade 11 Legend',
    emoji: '🏆',
    description: 'Reach 2,500+ total points to earn the ultimate Legend badge!',
    color: Color(0xFFB45309),
  ),
];

// ============================================================================
// 3. MILESTONE BADGES & DIGITAL STICKERS COLLECTION DIALOG
// ============================================================================
class MilestoneBadgesAndStickersDialog extends StatelessWidget {
  final String studentName;
  final int streakDays;
  final int totalPoints;
  final List<String> unlockedBadges;

  const MilestoneBadgesAndStickersDialog({
    super.key,
    this.studentName = 'Student',
    this.streakDays = 0,
    this.totalPoints = 0,
    this.unlockedBadges = const [],
  });

  @override
  Widget build(BuildContext context) {
    final unlockedSet = unlockedBadges.map((e) => e.trim()).toSet();
    // Auto-recognize points & streak milestones dynamically as well
    if (totalPoints > 0 || streakDays > 0) {
      unlockedSet.add('first_step');
    }
    if (streakDays >= 3) unlockedSet.add('streak_3');
    if (streakDays >= 7) unlockedSet.add('streak_7');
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
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 380,
                        mainAxisExtent: badgeMainAxisExtent,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (ctx, i) {
                          final badge = kMilestoneBadgeDefinitions[i];
                          final isUnlocked = unlockedSet.contains(badge.id);
                          return Container(
                            padding: EdgeInsets.all(isNarrow ? 11 : 14),
                            decoration: BoxDecoration(
                              color: isUnlocked
                                  ? badge.color.withValues(alpha: 0.10)
                                  : const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: isUnlocked
                                    ? badge.color
                                    : Colors.grey.shade300,
                                width: isUnlocked ? 2.2 : 1.2,
                              ),
                              boxShadow: isUnlocked
                                  ? [
                                      BoxShadow(
                                        color: badge.color
                                            .withValues(alpha: 0.15),
                                        blurRadius: 8,
                                        offset: const Offset(0, 3),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: isNarrow ? 48 : 56,
                                  height: isNarrow ? 48 : 56,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: isUnlocked
                                        ? badge.color.withValues(alpha: 0.18)
                                        : Colors.grey.shade200,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Text(
                                    isUnlocked ? badge.emoji : '🔒',
                                    style: TextStyle(
                                      fontSize: isNarrow ? 24 : 28,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width: double.infinity,
                                        child: Wrap(
                                          spacing: 6,
                                          runSpacing: 4,
                                          crossAxisAlignment:
                                              WrapCrossAlignment.center,
                                          children: [
                                            Text(
                                              badge.title,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontWeight: FontWeight.w900,
                                                fontSize: 14,
                                                color: isUnlocked
                                                    ? const Color(0xFF0F172A)
                                                    : Colors.grey.shade600,
                                              ),
                                            ),
                                            if (isUnlocked)
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 6,
                                                  vertical: 2,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: badge.color,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: const Text(
                                                  'EARNED',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 9,
                                                    fontWeight: FontWeight.w900,
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        badge.description,
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12,
                                          height: 1.25,
                                          color: isUnlocked
                                              ? const Color(0xFF334155)
                                              : Colors.grey.shade500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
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
