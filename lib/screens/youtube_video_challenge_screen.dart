import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../utils/io_compat.dart';
import '../utils/web_audio_bridge.dart';

class VideoChallengeQuestion {
  final String modeBadge;
  final String prompt;
  final String khmerHint;
  final List<String> options;
  final String correctAnswer;
  final String explanation;

  const VideoChallengeQuestion({
    required this.modeBadge,
    required this.prompt,
    required this.khmerHint,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
  });
}

class UnitVideoChallengeSpec {
  final String id;
  final int parentUnitNumber;
  final String title;
  final String youtubeUrl;
  final String thumbnailUrl;
  final String fallbackAssetPath;
  final int maxPoints;
  final int bonusStars;
  final List<VideoChallengeQuestion> questions;

  const UnitVideoChallengeSpec({
    required this.id,
    required this.parentUnitNumber,
    required this.title,
    required this.youtubeUrl,
    required this.thumbnailUrl,
    required this.fallbackAssetPath,
    this.maxPoints = 20,
    this.bonusStars = 5,
    required this.questions,
  });
}

/// Default YouTube Video Challenges keyed by parent Unit number (1–35).
/// Multiple videos per unit appear as a swipeable horizontal carousel (e.g., Tim -> Channy).
const Map<int, List<UnitVideoChallengeSpec>> kDefaultUnitVideoChallenges = {
  1: [
    UnitVideoChallengeSpec(
      id: 'yt_video_challenge_unit1',
      parentUnitNumber: 1,
      title: 'Tim (Unit 1A)',
      youtubeUrl: 'https://www.youtube.com/watch?v=0Zze5dCHxHo',
      thumbnailUrl: 'https://i.ytimg.com/vi/0Zze5dCHxHo/maxresdefault.jpg',
      fallbackAssetPath: 'assets/starter_images/unit1a_cover.jpg',
      maxPoints: 20,
      bonusStars: 5,
      questions: [
        VideoChallengeQuestion(
          modeBadge: '1/10 • ABOUT TIM',
          prompt: 'How old is Tim?',
          khmerHint: 'តើ Tim មានអាយុប៉ុន្មានឆ្នាំ?',
          options: ['14', '16', '18', '20'],
          correctAnswer: '16',
          explanation: '✓ Tim says: "I\'m 16 years old."',
        ),
        VideoChallengeQuestion(
          modeBadge: '2/10 • ABOUT TIM',
          prompt: 'Where does Tim live?',
          khmerHint: 'តើ Tim រស់នៅខេត្តណា?',
          options: ['Siem Reap', 'Kampot', 'Pursat', 'Battambang'],
          correctAnswer: 'Siem Reap',
          explanation: '✓ Tim lives in Siem Reap!',
        ),
        VideoChallengeQuestion(
          modeBadge: '3/10 • ABOUT TIM',
          prompt: 'What is Tim\'s nationality?',
          khmerHint: 'តើ Tim ជាជនជាតិអ្វី?',
          options: ['British', 'French', 'Japanese', 'American'],
          correctAnswer: 'British',
          explanation: '✓ Tim says: "I\'m British."',
        ),
        VideoChallengeQuestion(
          modeBadge: '4/10 • LOOK & LISTEN',
          prompt: 'What kind of hair does Tim have?',
          khmerHint: 'តើសក់របស់ Tim មានលក្ខណៈដូចម្តេច?',
          options: [
            'Curly blonde',
            'Short black',
            'Long red',
            'Straight brown',
          ],
          correctAnswer: 'Curly blonde',
          explanation: '✓ Tim says: "I\'ve got curly blonde hair."',
        ),
        VideoChallengeQuestion(
          modeBadge: '5/10 • FILL THE WORD',
          prompt: 'Tim is very good at playing _____.',
          khmerHint: 'តើ Tim ពូកែលេងកីឡាអ្វី?',
          options: ['football', 'chess', 'tennis', 'piano'],
          correctAnswer: 'football',
          explanation: '✓ Tim is really good at playing football!',
        ),
        VideoChallengeQuestion(
          modeBadge: '6/10 • FILL THE WORD',
          prompt: 'Tim is NOT good at playing _____.',
          khmerHint: 'តើ Tim មិនពូកែលេងអ្វី?',
          options: ['chess', 'football', 'basketball', 'volleyball'],
          correctAnswer: 'chess',
          explanation: '✓ Tim says he is not good at playing chess.',
        ),
        VideoChallengeQuestion(
          modeBadge: '7/10 • FAVORITE FOOD',
          prompt: 'What food does Tim love eating?',
          khmerHint: 'តើ Tim ចូលចិត្តញ៉ាំអាហារអ្វី?',
          options: [
            'Hamburgers & fries',
            'Grilled squid',
            'Fried rice',
            'Noodle soup',
          ],
          correctAnswer: 'Hamburgers & fries',
          explanation: '✓ Tim loves eating hamburgers and French fries!',
        ),
        VideoChallengeQuestion(
          modeBadge: '8/10 • DISLIKES',
          prompt: 'What food does Tim hate?',
          khmerHint: 'តើ Tim ស្អប់មិនចូលចិត្តញ៉ាំអ្វី?',
          options: ['Vegetables', 'Pizza', 'Ice cream', 'Bananas'],
          correctAnswer: 'Vegetables',
          explanation: '✓ Tim says: "I hate vegetables."',
        ),
        VideoChallengeQuestion(
          modeBadge: '9/10 • SCHOOL SUBJECT',
          prompt: 'What is Tim\'s favorite subject?',
          khmerHint: 'តើមុខវិជ្ជាដែល Tim ចូលចិត្តជាងគេគឺអ្វី?',
          options: ['Geography', 'Maths', 'History', 'Music'],
          correctAnswer: 'Geography',
          explanation: '✓ Tim\'s favorite subject is Geography!',
        ),
        VideoChallengeQuestion(
          modeBadge: '10/10 • BONUS QUESTION 🎁',
          prompt: 'What job does Tim want in the future?',
          khmerHint: 'តើ Tim ចង់ធ្វើការងារអ្វីនៅថ្ងៃអនាគត?',
          options: ['A teacher', 'A doctor', 'A pilot', 'A chef'],
          correctAnswer: 'A teacher',
          explanation: '🎁 Tim wants to be a teacher just like his mum!',
        ),
      ],
    ),
    UnitVideoChallengeSpec(
      id: 'yt_video_challenge_unit1_channy',
      parentUnitNumber: 1,
      title: 'Channy (Unit 1A)',
      youtubeUrl: '',
      thumbnailUrl: '',
      fallbackAssetPath: 'assets/starter_images/unit1b_cover.jpg',
      maxPoints: 20,
      bonusStars: 5,
      questions: [
        VideoChallengeQuestion(
          modeBadge: '1/10 • ABOUT CHANNY',
          prompt: 'How old is Channy?',
          khmerHint: 'តើ Channy មានអាយុប៉ុន្មានឆ្នាំ?',
          options: ['15', '16', '18', '20'],
          correctAnswer: '18',
          explanation: '✓ Channy says: "I\'m 18 years old."',
        ),
        VideoChallengeQuestion(
          modeBadge: '2/10 • FAMILY',
          prompt: 'Who is Channy\'s younger brother?',
          khmerHint: 'តើប្អូនប្រុសរបស់ Channy ឈ្មោះអ្វី?',
          options: ['Kosal', 'Tim', 'Panha', 'Rajesh'],
          correctAnswer: 'Kosal',
          explanation: '✓ Channy is Kosal\'s elder sister!',
        ),
        VideoChallengeQuestion(
          modeBadge: '3/10 • ABOUT CHANNY',
          prompt: 'Where does Channy live?',
          khmerHint: 'តើ Channy រស់នៅខេត្តណា?',
          options: ['Siem Reap', 'Kampot', 'Pursat', 'Takeo'],
          correctAnswer: 'Siem Reap',
          explanation: '✓ Channy lives in Siem Reap!',
        ),
        VideoChallengeQuestion(
          modeBadge: '4/10 • FILL THE WORD',
          prompt: 'Channy is very good at playing _____.',
          khmerHint: 'តើ Channy ពូកែលេងអ្វី?',
          options: ['chess', 'football', 'tennis', 'basketball'],
          correctAnswer: 'chess',
          explanation: '✓ Channy says: "I\'m good at playing chess."',
        ),
        VideoChallengeQuestion(
          modeBadge: '5/10 • SCHOOL SUBJECT',
          prompt: 'Which school subject does Channy love?',
          khmerHint: 'តើ Channy ចូលចិត្តមុខវិជ្ជាអ្វី?',
          options: ['Maths', 'Geography', 'History', 'Art'],
          correctAnswer: 'Maths',
          explanation: '✓ Channy loves Maths!',
        ),
        VideoChallengeQuestion(
          modeBadge: '6/10 • SCHOOL SUBJECT',
          prompt: 'Which subject is Channy NOT good at?',
          khmerHint: 'តើ Channy មិនពូកែមុខវិជ្ជាអ្វី?',
          options: ['Physics', 'Maths', 'English', 'Khmer'],
          correctAnswer: 'Physics',
          explanation: '✓ Channy says she is not good at Physics.',
        ),
        VideoChallengeQuestion(
          modeBadge: '7/10 • DISLIKES',
          prompt: 'What does Channy hate doing?',
          khmerHint: 'តើ Channy ស្អប់ធ្វើអ្វី?',
          options: [
            'Doing homework',
            'Playing chess',
            'Going for a walk',
            'Listening to music',
          ],
          correctAnswer: 'Doing homework',
          explanation: '✓ Channy says: "I hate doing homework!"',
        ),
        VideoChallengeQuestion(
          modeBadge: '8/10 • DAILY ROUTINE',
          prompt: 'What time does Channy get up every day?',
          khmerHint: 'តើ Channy ភ្ញាក់ពីគេងម៉ោងប៉ុន្មានរាល់ថ្ងៃ?',
          options: ['6 o\'clock', '7 o\'clock', '8 o\'clock', '5 o\'clock'],
          correctAnswer: '6 o\'clock',
          explanation: '✓ Channy gets up early every day at 6 o\'clock!',
        ),
        VideoChallengeQuestion(
          modeBadge: '9/10 • FRIENDS',
          prompt: 'Who is Channy\'s best friend?',
          khmerHint: 'តើមិត្តភក្តិជិតស្និទ្ធរបស់ Channy ឈ្មោះអ្វី?',
          options: ['Pisey', 'Lynn', 'Anna', 'Vicki'],
          correctAnswer: 'Pisey',
          explanation: '✓ Channy says: "My best friend is Pisey."',
        ),
        VideoChallengeQuestion(
          modeBadge: '10/10 • BONUS QUESTION 🎁',
          prompt: 'Where does Channy\'s mother have a shop?',
          khmerHint: 'តើម្តាយរបស់ Channy មានហាងលក់នៅកន្លែងណា?',
          options: [
            'At the local market',
            'At the airport',
            'At the hospital',
            'At the beach',
          ],
          correctAnswer: 'At the local market',
          explanation: '🎁 Her mother has a shop at their local market!',
        ),
      ],
    ),
  ],
};

Future<void> _launchYouTubeExternally(
  BuildContext context,
  String rawUrl, {
  Future<bool> Function(String url)? onOpenExternalUrl,
}) async {
  final url = rawUrl.trim();
  if (url.isEmpty) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Video link coming soon! You can still play the 10-question game below.'),
        ),
      );
    }
    return;
  }
  bool launched = false;
  try {
    if (onOpenExternalUrl != null) {
      launched = await onOpenExternalUrl(url);
    } else if (kIsWeb) {
      launched = webOpenExternalUrl(url);
    } else if (!kIsWeb && Platform.isWindows) {
      final safeUrl = url.replaceAll("'", "''");
      await Process.start(
        'powershell',
        ['-NoProfile', '-Command', "Start-Process '$safeUrl'"],
        runInShell: false,
      );
      launched = true;
    } else if (!kIsWeb) {
      launched = (await const MethodChannel('vocab_bank/tts')
              .invokeMethod<bool>('openBrowserUrl', {'url': url})) ??
          false;
    }
  } catch (_) {
    launched = false;
  }
  if (!launched) {
    await Clipboard.setData(ClipboardData(text: url));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('YouTube link copied! Paste it in YouTube to watch.'),
        ),
      );
    }
  }
}

/// Swipeable horizontal carousel of YouTube Video Challenge banners at the top of a Unit
/// (e.g., Swipe left/right between Tim's video game & Channy's video game in Unit 1!).
class UnitVideoChallengeCarousel extends StatefulWidget {
  final List<UnitVideoChallengeSpec> specs;
  final bool Function(String specId) isCompleted;
  final void Function(UnitVideoChallengeSpec spec) onPlaySpec;

  const UnitVideoChallengeCarousel({
    super.key,
    required this.specs,
    required this.isCompleted,
    required this.onPlaySpec,
  });

  @override
  State<UnitVideoChallengeCarousel> createState() =>
      _UnitVideoChallengeCarouselState();
}

class _UnitVideoChallengeCarouselState
    extends State<UnitVideoChallengeCarousel> {
  late final PageController _pageController;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.specs.isEmpty) return const SizedBox.shrink();
    if (widget.specs.length == 1) {
      final s = widget.specs.first;
      return UnitVideoChallengeBanner(
        spec: s,
        completedBefore: widget.isCompleted(s.id),
        onPlay: () => widget.onPlaySpec(s),
      );
    }

    final isCompact = MediaQuery.sizeOf(context).width < 420;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: isCompact ? 228 : 238,
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.specs.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (_, idx) {
              final s = widget.specs[idx];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: UnitVideoChallengeBanner(
                  spec: s,
                  completedBefore: widget.isCompleted(s.id),
                  onPlay: () => widget.onPlaySpec(s),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ...List.generate(widget.specs.length, (i) {
              final active = i == _page;
              return GestureDetector(
                onTap: () => _pageController.animateToPage(
                  i,
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOutCubic,
                ),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: active ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: active
                        ? const Color(0xFFDC2626)
                        : const Color(0xFF94A3B8).withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              );
            }),
            const SizedBox(width: 8),
            Text(
              'Swipe (${_page + 1}/${widget.specs.length})',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: Color(0xFF475569),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// High-attention Hero Banner shown at the top of Unit 1 (and any Unit with a YouTube Video Challenge).
class UnitVideoChallengeBanner extends StatelessWidget {
  final UnitVideoChallengeSpec spec;
  final bool completedBefore;
  final VoidCallback onPlay;

  const UnitVideoChallengeBanner({
    super.key,
    required this.spec,
    this.completedBefore = false,
    required this.onPlay,
  });

  Widget _buildHdThumbnail(UnitVideoChallengeSpec spec) {
    Widget assetFallback() => Image.asset(
          spec.fallbackAssetPath,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.high,
          errorBuilder: (_, __, ___) => Container(
            color: const Color(0xFF1E293B),
          ),
        );
    if (spec.thumbnailUrl.isEmpty) return assetFallback();
    final sdFallbackUrl = spec.thumbnailUrl.contains('maxresdefault.jpg')
        ? spec.thumbnailUrl.replaceFirst('maxresdefault.jpg', 'sddefault.jpg')
        : '';
    return Image.network(
      spec.thumbnailUrl,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.high,
      errorBuilder: (_, __, ___) {
        if (sdFallbackUrl.isNotEmpty) {
          return Image.network(
            sdFallbackUrl,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
            errorBuilder: (_, __, ___) => assetFallback(),
          );
        }
        return assetFallback();
      },
    );
  }

  void _showVideo3DTouchPopup(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0F172A), Color(0xFF1E1B4B)],
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: const Color(0xFFFDE047).withValues(alpha: 0.8),
              width: 1.8,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.45),
                blurRadius: 28,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _buildHdThumbnail(spec),
                    Positioned(
                      left: 10,
                      top: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDC2626),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'VIDEO GAME • ${spec.questions.length} QUESTIONS',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 8,
                      top: 8,
                      child: IconButton.filledTonal(
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black.withValues(alpha: 0.58),
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.close_rounded, size: 18),
                        onPressed: () => Navigator.of(ctx).pop(),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      spec.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFDE047),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '🏆 +${spec.maxPoints} PTS • +${spec.bonusStars} ⭐',
                            style: const TextStyle(
                              color: Color(0xFF0F172A),
                              fontSize: 11.5,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: completedBefore
                                ? const Color(0xFF16A34A)
                                : Colors.white.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            completedBefore ? '✓ Completed' : 'Not Played Yet',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFFACC15),
                          foregroundColor: const Color(0xFF0F172A),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: const Text(
                          'Open Video & Play',
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          onPlay();
                        },
                      ),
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

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).width < 420;
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPlay,
        onLongPress: () => _showVideo3DTouchPopup(context),
        borderRadius: BorderRadius.circular(24),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF0F172A),
                Color(0xFF1E1B4B),
                Color(0xFF991B1B),
              ],
            ),
            border: Border.all(
              color: const Color(0xFFFDE047).withValues(alpha: 0.78),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFDC2626).withValues(alpha: 0.28),
                blurRadius: 22,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: Opacity(
                  opacity: 0.24,
                  child: _buildHdThumbnail(spec),
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        const Color(0xFF0F172A).withValues(alpha: 0.92),
                        const Color(0xFF1E1B4B).withValues(alpha: 0.78),
                        const Color(0xFF7F1D1D).withValues(alpha: 0.60),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(isCompact ? 14 : 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Row: Left column (VIDEO GAME badge + BIG REWARD pill) | Right column (Bigger "Tim (Unit 1A)" / "Channy (Unit 1A)" right on top of the 16:9 HD Thumbnail!)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFDC2626),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.play_circle_fill_rounded,
                                        color: Colors.white, size: 14),
                                    SizedBox(width: 5),
                                    Flexible(
                                      child: Text(
                                        'VIDEO GAME • 10 QUESTIONS',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w900,
                                          fontSize: 10.5,
                                          letterSpacing: 0.6,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFDE047),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  completedBefore
                                      ? '✓ COMPLETED • +${spec.maxPoints} PTS'
                                      : '🏆 BIG REWARD: +${spec.maxPoints} PTS • +${spec.bonusStars} ⭐',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Color(0xFF0F172A),
                                    fontWeight: FontWeight.w900,
                                    fontSize: 10.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: isCompact ? 132 : 164,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.center,
                                child: Text(
                                  spec.title,
                                  maxLines: 1,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: isCompact ? 19 : 22,
                                    height: 1.1,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: AspectRatio(
                                  aspectRatio: 16 / 9,
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      _buildHdThumbnail(spec),
                                      Center(
                                        child: Container(
                                          width: 34,
                                          height: 34,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFDC2626)
                                                .withValues(alpha: 0.92),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.play_arrow_rounded,
                                            color: Colors.white,
                                            size: 22,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFFACC15),
                          foregroundColor: const Color(0xFF0F172A),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: onPlay,
                        icon: const Icon(Icons.ondemand_video_rounded, size: 20),
                        label: Text(
                          completedBefore
                              ? 'Play Video Game Again (+${spec.maxPoints} pts) →'
                              : 'Watch & Play (+${spec.maxPoints} pts • +${spec.bonusStars} ⭐) →',
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 14,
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
      ),
    );
  }
}

/// Interactive 10-Round YouTube Video Challenge Game Screen (+20 pts & +5 ⭐!).
class YouTubeVideoChallengeScreen extends StatefulWidget {
  final UnitVideoChallengeSpec spec;
  final String studentName;
  final Future<bool> Function(String url)? onOpenExternalUrl;
  final void Function(String effect)? onPlaySfx;
  final void Function(int earnedPoints, int maxPoints, int bonusStars)?
      onCompleted;

  const YouTubeVideoChallengeScreen({
    super.key,
    required this.spec,
    required this.studentName,
    this.onOpenExternalUrl,
    this.onPlaySfx,
    this.onCompleted,
  });

  @override
  State<YouTubeVideoChallengeScreen> createState() =>
      _YouTubeVideoChallengeScreenState();
}

class _YouTubeVideoChallengeScreenState
    extends State<YouTubeVideoChallengeScreen> {
  int _qIdx = 0;
  int _correctCount = 0;
  int _combo = 0;
  String? _selectedOption;
  bool _answered = false;
  bool _finished = false;
  bool _openedYouTube = false;
  bool _showKhmerTranslation = false;
  Timer? _autoAdvanceTimer;

  @override
  void dispose() {
    _autoAdvanceTimer?.cancel();
    super.dispose();
  }

  int get _ptsPerQuestion =>
      (widget.spec.maxPoints / widget.spec.questions.length).round();

  int get _currentScore => _correctCount * _ptsPerQuestion;

  int get _earnedStars {
    if (_correctCount >= 8) return widget.spec.bonusStars; // 5 stars!
    if (_correctCount >= 6) return 3;
    if (_correctCount >= 4) return 2;
    if (_correctCount >= 2) return 1;
    return 0;
  }

  void _selectOption(String option) {
    if (_answered) return;
    final q = widget.spec.questions[_qIdx];
    final isRight = option == q.correctAnswer;
    setState(() {
      _selectedOption = option;
      _answered = true;
      if (isRight) {
        _correctCount++;
        _combo++;
      } else {
        _combo = 0;
      }
    });
    if (isRight) {
      HapticFeedback.lightImpact();
      widget.onPlaySfx?.call('correct_game');
      _autoAdvanceTimer?.cancel();
      _autoAdvanceTimer = Timer(const Duration(seconds: 2), () {
        if (!mounted || _finished || !_answered) return;
        _nextStep();
      });
    } else {
      HapticFeedback.heavyImpact();
      widget.onPlaySfx?.call('wrong');
    }
  }

  void _nextStep() {
    _autoAdvanceTimer?.cancel();
    if (_qIdx + 1 < widget.spec.questions.length) {
      setState(() {
        _qIdx++;
        _selectedOption = null;
        _answered = false;
        _showKhmerTranslation = false;
      });
    } else {
      setState(() => _finished = true);
      widget.onCompleted
          ?.call(_currentScore, widget.spec.maxPoints, _earnedStars);
    }
  }

  void _replay() {
    _autoAdvanceTimer?.cancel();
    setState(() {
      _qIdx = 0;
      _correctCount = 0;
      _combo = 0;
      _selectedOption = null;
      _answered = false;
      _finished = false;
      _showKhmerTranslation = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final spec = widget.spec;
    final q = spec.questions[_qIdx];
    final progress = (_qIdx + 1) / spec.questions.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        title: Text(
          'Unit ${spec.parentUnitNumber} Video Game',
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '🎯 $_currentScore / ${spec.maxPoints} pts${_combo >= 2 ? ' • 🔥 x$_combo' : ''}',
                  style: const TextStyle(
                    color: Color(0xFFFDE047),
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Step 1: Watch on YouTube Card
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.16),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AspectRatio(
                          aspectRatio: 16 / 9,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              spec.thumbnailUrl.isNotEmpty
                                  ? Image.network(
                                      spec.thumbnailUrl,
                                      fit: BoxFit.cover,
                                      filterQuality: FilterQuality.high,
                                      errorBuilder: (_, __, ___) {
                                        final sdUrl = spec.thumbnailUrl
                                                .contains('maxresdefault.jpg')
                                            ? spec.thumbnailUrl.replaceFirst(
                                                'maxresdefault.jpg',
                                                'sddefault.jpg',
                                              )
                                            : '';
                                        if (sdUrl.isNotEmpty) {
                                          return Image.network(
                                            sdUrl,
                                            fit: BoxFit.cover,
                                            filterQuality: FilterQuality.high,
                                            errorBuilder: (_, __, ___) =>
                                                Image.asset(
                                              spec.fallbackAssetPath,
                                              fit: BoxFit.cover,
                                              filterQuality: FilterQuality.high,
                                            ),
                                          );
                                        }
                                        return Image.asset(
                                          spec.fallbackAssetPath,
                                          fit: BoxFit.cover,
                                          filterQuality: FilterQuality.high,
                                        );
                                      },
                                    )
                                  : Image.asset(
                                      spec.fallbackAssetPath,
                                      fit: BoxFit.cover,
                                      filterQuality: FilterQuality.high,
                                      errorBuilder: (_, __, ___) => Container(
                                        color: const Color(0xFF1E293B),
                                      ),
                                    ),
                              Container(
                                color: Colors.black.withValues(alpha: 0.25),
                              ),
                              Positioned(
                                top: 10,
                                left: 10,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFDC2626),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    _openedYouTube
                                        ? 'YOUTUBE • WATCHED ✓'
                                        : 'STEP 1 • WATCH VIDEO',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 10.5,
                                    ),
                                  ),
                                ),
                              ),
                              Center(
                                child: InkWell(
                                  onTap: () {
                                    setState(() => _openedYouTube = true);
                                    _launchYouTubeExternally(
                                      context,
                                      spec.youtubeUrl,
                                      onOpenExternalUrl:
                                          widget.onOpenExternalUrl,
                                    );
                                  },
                                  child: Container(
                                    width: 58,
                                    height: 58,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFDC2626)
                                          .withValues(alpha: 0.94),
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFFDC2626)
                                              .withValues(alpha: 0.50),
                                          blurRadius: 18,
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.play_arrow_rounded,
                                      color: Colors.white,
                                      size: 36,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                spec.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 15.5,
                                ),
                              ),
                              const SizedBox(height: 3),
                              const Text(
                                'Watch first, then play below!',
                                style: TextStyle(
                                  color: Color(0xFFCBD5E1),
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                width: double.infinity,
                                child: FilledButton.icon(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: const Color(0xFFDC2626),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 11,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  onPressed: () {
                                    setState(() => _openedYouTube = true);
                                    _launchYouTubeExternally(
                                      context,
                                      spec.youtubeUrl,
                                      onOpenExternalUrl:
                                          widget.onOpenExternalUrl,
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.ondemand_video_rounded,
                                    size: 19,
                                  ),
                                  label: const Text(
                                    'Watch on YouTube',
                                    style:
                                        TextStyle(fontWeight: FontWeight.w900),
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

                  // Step 2: 10-Round Challenge or Victory Summary
                  if (_finished)
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: const Color(0xFFFDE047),
                          width: 2,
                        ),
                      ),
                      child: Column(
                        children: [
                          const Text('🏆', style: TextStyle(fontSize: 52)),
                          const SizedBox(height: 8),
                          const Text(
                            'Video Game Complete!',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 20,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'You scored $_currentScore / ${spec.maxPoints} points ($_correctCount/${spec.questions.length} correct) and earned +$_earnedStars ⭐!',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                              color: Color(0xFF334155),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: _replay,
                                  child: const Text('Play Again'),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                flex: 2,
                                child: FilledButton.icon(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: const Color(0xFF15803D),
                                  ),
                                  onPressed: () => Navigator.of(context).pop(),
                                  icon: const Icon(Icons.check_rounded),
                                  label: const Text(
                                    'Back to Unit',
                                    style:
                                        TextStyle(fontWeight: FontWeight.w900),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  else ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Question ${_qIdx + 1} of ${spec.questions.length}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 13,
                            color: Color(0xFF334155),
                          ),
                        ),
                        Text(
                          'Win +${spec.maxPoints} pts & +${spec.bonusStars} ⭐',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 12,
                            color: Color(0xFF4F46E5),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        backgroundColor: const Color(0xFFE2E8F0),
                        color: const Color(0xFF4F46E5),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEEF2FF),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              q.modeBadge,
                              style: const TextStyle(
                                color: Color(0xFF4338CA),
                                fontWeight: FontWeight.w900,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            q.prompt,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                              color: Color(0xFF0F172A),
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton.icon(
                              style: TextButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                visualDensity: VisualDensity.compact,
                                backgroundColor: const Color(0xFFF1F5F9),
                                foregroundColor: const Color(0xFF4338CA),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                              onPressed: () => setState(
                                () => _showKhmerTranslation =
                                    !_showKhmerTranslation,
                              ),
                              icon: Icon(
                                _showKhmerTranslation
                                    ? Icons.visibility_off_rounded
                                    : Icons.lightbulb_outline_rounded,
                                size: 15,
                              ),
                              label: Text(
                                _showKhmerTranslation ? 'Hide Hint' : 'Hint',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                          if (_showKhmerTranslation) ...[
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
                                q.khmerHint,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF312E81),
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 12),
                          ...q.options.map((opt) {
                            final isSelected = _selectedOption == opt;
                            final isRight = opt == q.correctAnswer;
                            Color bg = const Color(0xFFF8FAFC);
                            Color border = const Color(0xFFCBD5E1);
                            Color fg = const Color(0xFF0F172A);
                            if (_answered) {
                              if (isRight) {
                                bg = const Color(0xFFDCFCE7);
                                border = const Color(0xFF16A34A);
                                fg = const Color(0xFF166534);
                              } else if (isSelected) {
                                bg = const Color(0xFFFEE2E2);
                                border = const Color(0xFFDC2626);
                                fg = const Color(0xFF991B1B);
                              }
                            }
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(14),
                                onTap:
                                    _answered ? null : () => _selectOption(opt),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: bg,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: border,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          opt,
                                          style: TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 14.5,
                                            color: fg,
                                          ),
                                        ),
                                      ),
                                      if (_answered && isRight)
                                        const Icon(
                                          Icons.check_circle_rounded,
                                          color: Color(0xFF16A34A),
                                          size: 20,
                                        )
                                      else if (_answered && isSelected)
                                        const Icon(
                                          Icons.cancel_rounded,
                                          color: Color(0xFFDC2626),
                                          size: 20,
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                          if (_answered) ...[
                            const SizedBox(height: 6),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(11),
                              decoration: BoxDecoration(
                                color: _selectedOption == q.correctAnswer
                                    ? const Color(0xFFF0FDF4)
                                    : const Color(0xFFFFFBEB),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: _selectedOption == q.correctAnswer
                                      ? const Color(0xFF86EFAC)
                                      : const Color(0xFFFCD34D),
                                ),
                              ),
                              child: Text(
                                _selectedOption == q.correctAnswer
                                    ? q.explanation
                                    : 'Right answer: "${q.correctAnswer}". ${q.explanation}',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: _selectedOption == q.correctAnswer
                                      ? const Color(0xFF166534)
                                      : const Color(0xFF92400E),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            if (_selectedOption == q.correctAnswer)
                              const Center(
                                child: Text(
                                  'Moving to next question in 2s...',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF15803D),
                                  ),
                                ),
                              )
                            else
                              SizedBox(
                                width: double.infinity,
                                child: FilledButton.icon(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: const Color(0xFF4F46E5),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 13,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                  onPressed: _nextStep,
                                  icon: Icon(
                                    _qIdx + 1 == spec.questions.length
                                        ? Icons.emoji_events_rounded
                                        : Icons.arrow_forward_rounded,
                                  ),
                                  label: Text(
                                    _qIdx + 1 == spec.questions.length
                                        ? 'Finish & Claim +$_currentScore pts • +$_earnedStars ⭐'
                                        : 'Next Question (${_qIdx + 2}/${spec.questions.length})',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
