import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import '../utils/io_compat.dart';
import '../widgets/liquid_glass_ui.dart';
import 'engagement_features_screen.dart';

/// Data returned when tapping Save inside [StudentProfileScreen].
class StudentProfileSaveResult {
  final bool saved;
  final String? errorMessage;
  final String? savedMessage;
  final String studentName;
  final String studentClass;
  final String studentDob;
  final String avatarEmoji;
  final String photoPath;
  final String avatarBase64;
  final String gmailPhotoUrl;

  const StudentProfileSaveResult({
    required this.saved,
    this.errorMessage,
    this.savedMessage,
    required this.studentName,
    required this.studentClass,
    required this.studentDob,
    required this.avatarEmoji,
    required this.photoPath,
    required this.avatarBase64,
    required this.gmailPhotoUrl,
  });
}

/// Summary returned to [SettingsScreen] when navigating back from [StudentProfileScreen].
class StudentProfileScreenSummary {
  final String studentName;
  final String linkedGoogleAccount;
  final Widget profileAvatar;

  const StudentProfileScreenSummary({
    required this.studentName,
    required this.linkedGoogleAccount,
    required this.profileAvatar,
  });
}

typedef StudentAvatarWidgetBuilder = Widget Function({
  double radius,
  String? avatarEmojiOverride,
  String? photoPathOverride,
  String? avatarBase64Override,
  String? gmailPhotoUrlOverride,
});

typedef StudentCharacterDropdownBuilder = Widget Function({
  required String currentEmoji,
  required bool hasCustomPhoto,
  required String labelText,
  required ValueChanged<String> onChanged,
});

/// Dedicated full-page Student Profile screen styled with iOS Liquid Glass.
/// All profile field edits (Name, Class, DOB, Photo, Character Avatar Logo)
/// stay in draft state until the user taps Save Student Profile; leaving without
/// saving discards uncommitted changes.
class StudentProfileScreen extends StatefulWidget {
  final bool isStudentOnlyDevice;
  final bool teacherSignedIn;
  final bool hasProfilesToDelete;
  final bool showAccountSyncAndDangerActions;
  final String initialName;
  final String initialClass;
  final String initialDob;
  final String joinedAtLabel;
  final String initialLinkedGoogleAccount;
  final String initialAvatarEmoji;
  final String initialPhotoPath;
  final String initialAvatarBase64;
  final String initialGmailPhotoUrl;
  final String rankLabel;
  final int totalPoints;
  final int totalStars;
  final int totalDiamonds;
  final int streakDays;
  final int lessonsCompleted;
  final int unlockedBadgesCount;
  final int totalBadgesCount;
  final int unlockedUnitsCount;
  final int dailyCheckInDay;
  final bool isPro;
  final String studentGender;
  final String initialHeroSkinId;
  final ValueChanged<String>? onSelectHeroSkin;
  final ValueChanged<Map<String, dynamic>>? onSaveAvatarCustomization;
  final Future<bool> Function()? onUpgradeToPro;
  final Future<({String path, String base64})?> Function()? onTakeSelfiePhoto;
  final List<({String id, String emoji, String title, Color color})>
      featuredBadges;
  final int pendingHomeworkCount;
  final bool claimedDailyBonusToday;
  final int nextDailyBonusPts;
  final Future<void> Function()? onClaimDailyBonus;
  final VoidCallback? onOpenDailyActivity;
  final VoidCallback? onOpenHomework;
  final VoidCallback? onOpenRankings;
  final VoidCallback? onOpenPvpArena;
  final VoidCallback? onOpenAllBadges;
  final Future<void> Function()? onAddNewProfile;
  final List<String> unlockedBadgeIds;
  final List<String> initialEquippedBadgeIds;
  final ValueChanged<List<String>>? onUpdateEquippedBadges;
  final Color backgroundColor;
  final String customBgImagePath;

  final StudentAvatarWidgetBuilder avatarBuilder;
  final StudentCharacterDropdownBuilder characterDropdownBuilder;
  final Future<({String path, String base64})?> Function()? onPickProfilePhoto;
  final Future<StudentProfileSaveResult> Function({
    required String name,
    required String studentClass,
    required String dob,
    required String avatarEmoji,
    required String photoPath,
    required String avatarBase64,
    required String gmailPhotoUrl,
    required bool avatarDirty,
  }) onSaveProfile;
  final Future<
      ({
        String? email,
        String? displayName,
        String? photoUrl,
        String? error,
      })> Function()? onSignInGoogle;
  final Future<void> Function()? onSignOutGmail;
  final Future<void> Function()? onLockTeacher;
  final Future<bool> Function(String studentName)? onDeleteMyProfile;
  final Future<bool> Function()? onDeleteAllProfiles;
  final Future<String> Function()? onSyncOrRestoreNow;
  final Future<String> Function()? onPublishBackupNow;
  final Future<String> Function()? onExportLocalZip;
  final Future<String> Function()? onRestoreLocalZip;

  const StudentProfileScreen({
    super.key,
    required this.isStudentOnlyDevice,
    required this.teacherSignedIn,
    required this.hasProfilesToDelete,
    this.showAccountSyncAndDangerActions = true,
    required this.initialName,
    required this.initialClass,
    required this.initialDob,
    required this.joinedAtLabel,
    required this.initialLinkedGoogleAccount,
    required this.initialAvatarEmoji,
    required this.initialPhotoPath,
    required this.initialAvatarBase64,
    required this.initialGmailPhotoUrl,
    required this.rankLabel,
    required this.totalPoints,
    required this.totalStars,
    this.totalDiamonds = 0,
    required this.streakDays,
    required this.lessonsCompleted,
    this.unlockedBadgesCount = 0,
    this.totalBadgesCount = 12,
    this.unlockedUnitsCount = 1,
    this.dailyCheckInDay = 1,
    this.isPro = false,
    this.studentGender = '',
    this.initialHeroSkinId = '',
    this.onSelectHeroSkin,
    this.onSaveAvatarCustomization,
    this.onUpgradeToPro,
    this.onTakeSelfiePhoto,
    this.featuredBadges = const [],
    this.pendingHomeworkCount = 0,
    this.claimedDailyBonusToday = false,
    this.nextDailyBonusPts = 10,
    this.onClaimDailyBonus,
    this.onOpenDailyActivity,
    this.onOpenHomework,
    this.onOpenRankings,
    this.onOpenPvpArena,
    this.onOpenAllBadges,
    this.onAddNewProfile,
    this.unlockedBadgeIds = const [],
    this.initialEquippedBadgeIds = const [],
    this.onUpdateEquippedBadges,
    required this.backgroundColor,
    required this.customBgImagePath,
    required this.avatarBuilder,
    required this.characterDropdownBuilder,
    required this.onSaveProfile,
    this.onPickProfilePhoto,
    this.onSignInGoogle,
    this.onSignOutGmail,
    this.onLockTeacher,
    this.onDeleteMyProfile,
    this.onDeleteAllProfiles,
    this.onSyncOrRestoreNow,
    this.onPublishBackupNow,
    this.onExportLocalZip,
    this.onRestoreLocalZip,
  });

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  late String _savedName;
  late String _savedClass;
  late String _savedDob;
  late String _linkedGoogleAccount;
  late bool _teacherSignedIn;

  late TextEditingController _nameCtrl;
  late TextEditingController _classCtrl;
  late TextEditingController _dobCtrl;
  late PageController _hudPageCtrl;
  int _hudPageIndex = 0;
  final GlobalKey _avatarShareCardKey = GlobalKey();
  bool _isCapturingShareCard = false;

  late String _draftAvatarEmoji;
  late String _draftPhotoPath;
  late String _draftAvatarBase64;
  late String _draftGmailPhotoUrl;
  late String _committedAvatarEmoji;
  late String _committedPhotoPath;
  late String _committedAvatarBase64;
  late String _committedGmailPhotoUrl;

  bool _draftAvatarDirty = false;
  bool _isSaving = false;
  bool _isSyncBusy = false;
  late bool _claimedDailyBonusToday;
  late int _displayStreakDays;
  late int _displayTotalPoints;
  late bool _isProUnlocked;
  late String _selectedHeroSkinId;
  late List<String> _equippedBadgeIds;
  bool _profileDetailsExpanded = false;
  String? _errorMessage;
  String? _savedMessage;

  @override
  void initState() {
    super.initState();
    _savedName = widget.initialName.trim();
    _savedClass = widget.initialClass.trim();
    _savedDob = widget.initialDob.trim();
    _linkedGoogleAccount = widget.initialLinkedGoogleAccount;
    _teacherSignedIn = widget.teacherSignedIn;

    _nameCtrl = TextEditingController(text: widget.initialName);
    _classCtrl = TextEditingController(text: widget.initialClass);
    _dobCtrl = TextEditingController(text: widget.initialDob);
    _hudPageCtrl = PageController();

    _committedAvatarEmoji = widget.initialAvatarEmoji.trim();
    _committedPhotoPath = widget.initialPhotoPath;
    _committedAvatarBase64 = widget.initialAvatarBase64;
    _committedGmailPhotoUrl = widget.initialGmailPhotoUrl;

    _draftAvatarEmoji = _committedAvatarEmoji;
    _draftPhotoPath = _committedPhotoPath;
    _draftAvatarBase64 = _committedAvatarBase64;
    _draftGmailPhotoUrl = _committedGmailPhotoUrl;
    _claimedDailyBonusToday = widget.claimedDailyBonusToday;
    _displayStreakDays = widget.streakDays;
    _displayTotalPoints = widget.totalPoints;
    _isProUnlocked = widget.isPro;
    final defaultStarterId =
        _isFemaleStudent ? 'uniform_girl' : 'uniform_boy';
    _selectedHeroSkinId = widget.initialHeroSkinId.trim().isNotEmpty
        ? widget.initialHeroSkinId.trim()
        : defaultStarterId;
    _equippedBadgeIds = List<String>.from(
      widget.initialEquippedBadgeIds.isNotEmpty
          ? widget.initialEquippedBadgeIds
          : widget.featuredBadges.map((b) => b.id),
    ).take(3).toList();
  }

  bool get _isFemaleStudent {
    final g = widget.studentGender.trim().toLowerCase();
    return g == 'female' || g == 'f' || g == 'girl' || g == 'ស្រី';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _classCtrl.dispose();
    _dobCtrl.dispose();
    _hudPageCtrl.dispose();
    super.dispose();
  }

  bool get _lockStudentIdentityFields => widget.isStudentOnlyDevice;

  bool get _hasUnsavedChanges =>
      (!_lockStudentIdentityFields && _nameCtrl.text.trim() != _savedName) ||
      (!_lockStudentIdentityFields && _classCtrl.text.trim() != _savedClass) ||
      _dobCtrl.text.trim() != _savedDob ||
      _draftAvatarDirty;

  StudentProfileScreenSummary _buildSummary() => StudentProfileScreenSummary(
        studentName: _savedName,
        linkedGoogleAccount: _linkedGoogleAccount,
        profileAvatar: widget.avatarBuilder(
          radius: 20,
          avatarEmojiOverride: _committedAvatarEmoji,
          photoPathOverride: _committedPhotoPath,
          avatarBase64Override: _committedAvatarBase64,
          gmailPhotoUrlOverride: _committedGmailPhotoUrl,
        ),
      );

  void _discardDrafts() {
    setState(() {
      _nameCtrl.text = _savedName;
      _classCtrl.text = _savedClass;
      _dobCtrl.text = _savedDob;
      _draftAvatarEmoji = _committedAvatarEmoji;
      _draftPhotoPath = _committedPhotoPath;
      _draftAvatarBase64 = _committedAvatarBase64;
      _draftGmailPhotoUrl = _committedGmailPhotoUrl;
      _draftAvatarDirty = false;
      _errorMessage = null;
      _savedMessage = null;
    });
  }

  Future<void> _saveProfile() async {
    final trimmedName = _lockStudentIdentityFields && _savedName.isNotEmpty
        ? _savedName
        : _nameCtrl.text.trim();
    final trimmedClass = _lockStudentIdentityFields && _savedClass.isNotEmpty
        ? _savedClass
        : _classCtrl.text.trim();
    if (trimmedName.isEmpty) {
      setState(() {
        _errorMessage = 'Student name cannot be empty.';
        _savedMessage = null;
      });
      return;
    }
    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });
    final res = await widget.onSaveProfile(
      name: trimmedName,
      studentClass: trimmedClass,
      dob: _dobCtrl.text.trim(),
      avatarEmoji: _draftAvatarEmoji,
      photoPath: _draftPhotoPath,
      avatarBase64: _draftAvatarBase64,
      gmailPhotoUrl: _draftGmailPhotoUrl,
      avatarDirty: _draftAvatarDirty,
    );
    if (!mounted) return;
    setState(() {
      _isSaving = false;
      if (res.saved) {
        _savedName = res.studentName.trim();
        _savedClass = res.studentClass.trim();
        _savedDob = res.studentDob.trim();
        _nameCtrl.text = _savedName;
        _classCtrl.text = _savedClass;
        _dobCtrl.text = _savedDob;
        _committedAvatarEmoji = res.avatarEmoji;
        _committedPhotoPath = res.photoPath;
        _committedAvatarBase64 = res.avatarBase64;
        _committedGmailPhotoUrl = res.gmailPhotoUrl;
        _draftAvatarEmoji = _committedAvatarEmoji;
        _draftPhotoPath = _committedPhotoPath;
        _draftAvatarBase64 = _committedAvatarBase64;
        _draftGmailPhotoUrl = _committedGmailPhotoUrl;
        _draftAvatarDirty = false;
        final profileLabel = widget.isStudentOnlyDevice
            ? 'Student Profile'
            : 'Teacher Profile';
        _errorMessage = null;
        _savedMessage = res.savedMessage ??
            'Saved $profileLabel: $_savedName${_savedClass.isNotEmpty ? ' • Class $_savedClass' : ''}';
      } else {
        _errorMessage = res.errorMessage;
        _savedMessage = null;
      }
    });
    if (res.saved && mounted) {
      final profileLabel = widget.isStudentOnlyDevice
          ? 'Student Profile'
          : 'Teacher Profile';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Saved $profileLabel: $_savedName ($_linkedGoogleAccount)',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  String _formatNumber(int value) {
    final s = value.toString();
    if (s.length <= 3) return s;
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      final revIdx = s.length - i;
      if (i > 0 && revIdx % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }

  Widget _buildApexSectionRule(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 2,
            color: const Color(0xFFEF4444),
          ),
          Expanded(
            child: Container(
              height: 1.2,
              color: Colors.white.withValues(alpha: 0.32),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.8,
                color: Colors.white,
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 1.2,
              color: Colors.white.withValues(alpha: 0.32),
            ),
          ),
          Container(
            width: 12,
            height: 2,
            color: const Color(0xFFEF4444),
          ),
        ],
      ),
    );
  }

  Widget _buildApexLevelDiamond(
    int level, {
    double size = 44,
    bool primary = true,
  }) {
    final borderColor =
        primary ? const Color(0xFF38BDF8) : const Color(0xFF94A3B8);
    return SizedBox(
      width: size + 12,
      height: size + 12,
      child: Center(
        child: Transform.rotate(
          angle: math.pi / 4,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: primary
                    ? const [Color(0xFF1E293B), Color(0xFF0F172A)]
                    : const [Color(0xFF334155), Color(0xFF1E293B)],
              ),
              borderRadius: BorderRadius.circular(primary ? 7 : 5),
              border: Border.all(
                color: borderColor,
                width: primary ? 2.4 : 1.5,
              ),
              boxShadow: primary
                  ? [
                      BoxShadow(
                        color: borderColor.withValues(alpha: 0.35),
                        blurRadius: 12,
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: Transform.rotate(
                angle: -math.pi / 4,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (primary)
                      const Text(
                        'LVL',
                        style: TextStyle(
                          fontSize: 7.5,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.0,
                          color: Color(0xFF7DD3FC),
                          height: 1.0,
                        ),
                      ),
                    Text(
                      '$level',
                      style: TextStyle(
                        fontSize: primary ? 16 : 11,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        height: 1.05,
                      ),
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

  Future<void> _captureAndShareAvatarCard() async {
    if (_isCapturingShareCard) return;
    setState(() => _isCapturingShareCard = true);
    try {
      await WidgetsBinding.instance.endOfFrame;
      final boundary = _avatarShareCardKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) return;
      final ui.Image image = await boundary.toImage(pixelRatio: 2.5);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (byteData == null) return;
      final pngBytes = byteData.buffer.asUint8List();

      String savedLocation = '';
      if (!kIsWeb) {
        try {
          String outDirPath = '';
          if (Platform.isAndroid) {
            final dlDir =
                Directory('/storage/emulated/0/Pictures/EnglishGrade11');
            if (!await dlDir.exists()) {
              await dlDir.create(recursive: true);
            }
            outDirPath = dlDir.path;
          }
          if (outDirPath.isEmpty) {
            final docs = await getApplicationDocumentsDirectory();
            outDirPath = docs.path;
          }
          final safeName = (_savedName.isNotEmpty ? _savedName : 'Student')
              .replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
          final filePath =
              '$outDirPath/EG11_Avatar_${safeName}_${DateTime.now().millisecondsSinceEpoch}.png';
          await File(filePath).writeAsBytes(pngBytes, flush: true);
          savedLocation = filePath;
        } catch (_) {
          final docs = await getApplicationDocumentsDirectory();
          final filePath =
              '${docs.path}/EG11_Avatar_${DateTime.now().millisecondsSinceEpoch}.png';
          await File(filePath).writeAsBytes(pngBytes, flush: true);
          savedLocation = filePath;
        }
      }

      if (!mounted) return;
      final shareCaption =
          '🏆 ${_savedName.isNotEmpty ? _savedName : 'Grade 11 Student'} • Rank ${widget.rankLabel} • ${_formatNumber(_displayTotalPoints)} pts! Check out my English Grade 11 Avatar & Badges! #EnglishGrade11 #BakanHighSchool';

      await showDialog<void>(
        context: context,
        builder: (ctx) => Dialog(
          backgroundColor: const Color(0xFF0B1120),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side: BorderSide(color: Colors.white.withValues(alpha: 0.22)),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Row(
                  children: [
                    Icon(Icons.share_rounded, color: Color(0xFF38BDF8), size: 20),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Avatar & Badges Card Ready!',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 340),
                    child: Image.memory(pngBytes, fit: BoxFit.contain),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  savedLocation.isNotEmpty
                      ? '✅ Saved HD screenshot! Ready to post on Facebook, Telegram, TikTok, or Instagram.'
                      : '✅ HD card captured! Take a quick screenshot or copy your caption below to post on Facebook, Telegram, TikTok, or Instagram.',
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: Color(0xFFCBD5E1),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF7DD3FC),
                          side: BorderSide(
                            color: const Color(0xFF38BDF8).withValues(alpha: 0.55),
                          ),
                        ),
                        icon: const Icon(Icons.copy_rounded, size: 16),
                        label: const Text(
                          'Copy Caption',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: shareCaption));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Share caption copied!'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text(
                          'Done',
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _isCapturingShareCard = false);
    }
  }

  Widget _buildApexBadgeHex({
    String? badgeId,
    String? emoji,
    String? title,
    Color? color,
    double size = 92,
  }) {
    final cleanId = (badgeId ?? '').trim();
    if (cleanId.isNotEmpty) {
      final def = kMilestoneBadgeDefinitions.firstWhere(
        (b) => b.id == cleanId,
        orElse: () => MilestoneBadgeDefinition(
          id: cleanId,
          title: title ?? 'Earned Badge',
          emoji: (emoji != null && emoji.isNotEmpty) ? emoji : '🏅',
          description: '',
          color: color ?? const Color(0xFFF59E0B),
        ),
      );
      return Tooltip(
        message: title ?? def.title,
        child: AnimatedBadgeEmblemWidget(
          badge: def,
          unlocked: true,
          size: size,
        ),
      );
    }
    final accent = color ?? const Color(0xFF64748B);
    return Tooltip(
      message: 'Tap to Equip Badge',
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1E293B), Color(0xFF0B1120)],
          ),
          border: Border.all(
            color: accent.withValues(alpha: 0.45),
            width: 1.8,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.45),
              blurRadius: 10,
            ),
          ],
        ),
        child: Center(
          child: Icon(
            Icons.add_circle_outline_rounded,
            size: size * 0.34,
            color: Colors.white.withValues(alpha: 0.45),
          ),
        ),
      ),
    );
  }

  Widget _buildApexTrackerBar({
    required String label,
    required String value,
    required Color accent,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 7),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            accent.withValues(alpha: 0.20),
            const Color(0xFF0F172A).withValues(alpha: 0.92),
          ],
        ),
        borderRadius: BorderRadius.circular(6),
        border: Border(
          left: BorderSide(color: accent, width: 3.2),
          top: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
          right: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
          bottom: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.0,
              color: Color(0xFFCBD5E1),
            ),
          ),
          const SizedBox(height: 1),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.4,
              color: Colors.white,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApexTopStatCell(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.9,
              color: Color(0xFF94A3B8),
              height: 1.15,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApexCircularStatRing({
    required String title,
    required String bigValue,
    required String subLabel1,
    required String subValue1,
    required String subLabel2,
    required String subValue2,
    required double progress,
    required Color accentColor,
    required double diameter,
  }) {
    return SizedBox(
      width: diameter,
      height: diameter,
      child: CustomPaint(
        painter: _ApexRingGaugePainter(
          progress: progress.clamp(0.05, 1.0),
          accentColor: accentColor,
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.9,
                  color: Color(0xFFCBD5E1),
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 5),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  bigValue,
                  style: const TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: -0.3,
                    height: 1.0,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Container(
                width: diameter * 0.42,
                height: 1,
                color: Colors.white.withValues(alpha: 0.18),
              ),
              const SizedBox(height: 5),
              RichText(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                text: TextSpan(
                  style: const TextStyle(fontSize: 9.5, height: 1.25),
                  children: [
                    TextSpan(
                      text: '$subLabel1 ',
                      style: const TextStyle(
                        color: Color(0xFF94A3B8),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(
                      text: subValue1,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              RichText(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                text: TextSpan(
                  style: const TextStyle(fontSize: 9.5, height: 1.25),
                  children: [
                    TextSpan(
                      text: '$subLabel2 ',
                      style: const TextStyle(
                        color: Color(0xFF94A3B8),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(
                      text: subValue2,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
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

  Widget _buildApexLedgerRow(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withValues(alpha: 0.08),
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF94A3B8),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _wrap3DTouch({
    required Widget child,
    required String category,
    required String title,
    required String value,
    required String detail,
    required Color accent,
    IconData icon = Icons.auto_awesome_rounded,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onLongPress: () {
        HapticFeedback.mediumImpact();
        _showHud3DTouchPopup(
          category: category,
          title: title,
          value: value,
          detail: detail,
          accent: accent,
          icon: icon,
          actionLabel: actionLabel,
          onAction: onAction,
        );
      },
      child: child,
    );
  }

  void _showHud3DTouchPopup({
    required String category,
    required String title,
    required String value,
    required String detail,
    required Color accent,
    required IconData icon,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 380),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF161E2E), Color(0xFF0B101B)],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: accent.withValues(alpha: 0.72),
              width: 1.6,
            ),
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: 0.28),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: accent.withValues(alpha: 0.5)),
                    ),
                    child: Icon(icon, size: 20, color: accent),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          category.toUpperCase(),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.3,
                            color: accent,
                          ),
                        ),
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white70),
                    onPressed: () => Navigator.of(ctx).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.12),
                  ),
                ),
                child: Text(
                  value,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                detail,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.45,
                  color: Color(0xFFCBD5E1),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (actionLabel != null && onAction != null) ...[
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: accent,
                        foregroundColor: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.of(ctx).pop();
                        onAction();
                      },
                      child: Text(
                        actionLabel,
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: const Text(
                      'Close',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  ({String name, Color color, int nextPts}) _seasonTierFor(int pts) {
    if (pts >= 2000) {
      return (name: 'MASTER', color: const Color(0xFFEF4444), nextPts: 2000);
    }
    if (pts >= 1200) {
      return (name: 'DIAMOND', color: const Color(0xFF38BDF8), nextPts: 2000);
    }
    if (pts >= 700) {
      return (name: 'PLATINUM', color: const Color(0xFF2DD4BF), nextPts: 1200);
    }
    if (pts >= 350) {
      return (name: 'GOLD', color: const Color(0xFFF59E0B), nextPts: 700);
    }
    if (pts >= 150) {
      return (name: 'SILVER', color: const Color(0xFFCBD5E1), nextPts: 350);
    }
    if (pts >= 50) {
      return (name: 'BRONZE', color: const Color(0xFFD97706), nextPts: 150);
    }
    return (name: 'ROOKIE', color: const Color(0xFF94A3B8), nextPts: 50);
  }

  StudentAvatarSkin _activeHeroSkin(int level) {
    final defaultStarter = kStudentAvatarSkins.firstWhere(
      (s) => s.id == (_isFemaleStudent ? 'uniform_girl' : 'uniform_boy'),
      orElse: () => kStudentAvatarSkins.first,
    );
    final chosen = kStudentAvatarSkins.firstWhere(
      (s) => s.id == _selectedHeroSkinId,
      orElse: () => defaultStarter,
    );
    if (_isSkinUnlocked(chosen, level)) return chosen;
    return defaultStarter;
  }

  bool _isSkinUnlocked(StudentAvatarSkin skin, int level) {
    if (skin.proOnly) return _isProUnlocked;
    return level >= skin.requiredLevel;
  }

  Future<void> _openAvatarFullScreenViewer(
    StudentAvatarSkin skin,
    int level,
  ) async {
    HapticFeedback.selectionClick();
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => _AvatarFullScreenViewer(
          skin: skin,
          studentName: _savedName,
          studentClass: _savedClass,
          rankLabel: widget.rankLabel,
          level: level,
          isPro: _isProUnlocked,
          onEdit: () => _openDedicatedAvatarEditor(level),
        ),
      ),
    );
  }

  Future<void> _openDedicatedAvatarEditor(int level) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => _DedicatedAvatarEditorScreen(
          level: level,
          isProUnlocked: _isProUnlocked,
          initialSkinId: _activeHeroSkin(level).id,
          initialCustomization: kActiveStudentAvatarCustomization.value,
          initialUploadedPhotoBase64: _draftAvatarBase64,
          onCustomizationChanged: (next) {
            kActiveStudentAvatarCustomization.value = next;
            widget.onSaveAvatarCustomization?.call(next.toJson());
          },
          onSelectSkin: (skinId) {
            setState(() => _selectedHeroSkinId = skinId);
            widget.onSelectHeroSkin?.call(skinId);
          },
          onUpgradeToPro: widget.onUpgradeToPro == null
              ? null
              : () async {
                  final ok = await widget.onUpgradeToPro!();
                  if (ok && mounted) {
                    setState(() => _isProUnlocked = true);
                  }
                  return ok;
                },
          onTakeSelfiePhoto: widget.onTakeSelfiePhoto == null
              ? null
              : () async {
                  final picked = await widget.onTakeSelfiePhoto!();
                  if (picked != null && mounted) {
                    setState(() {
                      _draftPhotoPath = picked.path;
                      _draftAvatarBase64 = picked.base64;
                      _draftAvatarDirty = true;
                      _savedMessage = null;
                    });
                    return picked.base64;
                  }
                  return null;
                },
          onPickProfilePhoto: widget.onPickProfilePhoto == null
              ? null
              : () async {
                  final picked = await widget.onPickProfilePhoto!();
                  if (picked != null && mounted) {
                    setState(() {
                      _draftPhotoPath = picked.path;
                      _draftAvatarBase64 = picked.base64;
                      _draftAvatarDirty = true;
                      _savedMessage = null;
                    });
                    return picked.base64;
                  }
                  return null;
                },
        ),
      ),
    );
  }

  void _showHero3DTouchPreview(StudentAvatarSkin skin, int level) {
    _openAvatarFullScreenViewer(skin, level);
  }

  Future<void> _openHeroSkinLocker(int level) async {
    await _openDedicatedAvatarEditor(level);
  }

  Future<void> _openBadgeGalleryForSlot(int? slotIndex) async {
    final unlockedSet = widget.unlockedBadgeIds.isNotEmpty
        ? widget.unlockedBadgeIds
        : widget.featuredBadges.map((b) => b.id).toList();
    await showDialog<void>(
      context: context,
      builder: (_) => MilestoneBadgesAndStickersDialog(
        studentName: _savedName.isNotEmpty ? _savedName : 'Student',
        streakDays: _displayStreakDays,
        totalPoints: _displayTotalPoints,
        unlockedBadges: unlockedSet,
        equipSlotNumber: slotIndex == null ? null : slotIndex + 1,
        equippedBadgeIds: _equippedBadgeIds,
        onEquipBadge: slotIndex == null
            ? null
            : (badgeId) {
                setState(() {
                  final next = List<String>.from(_equippedBadgeIds);
                  next.remove(badgeId);
                  while (next.length < slotIndex) {
                    next.add('');
                  }
                  if (slotIndex < next.length) {
                    next[slotIndex] = badgeId;
                  } else {
                    next.add(badgeId);
                  }
                  _equippedBadgeIds =
                      next.where((e) => e.isNotEmpty).take(3).toList();
                });
                widget.onUpdateEquippedBadges?.call(_equippedBadgeIds);
              },
      ),
    );
  }

  List<({String id, String emoji, String title, Color color})?>
      _resolvedEquippedBadgeSlots() {
    final result =
        <({String id, String emoji, String title, Color color})?>[];
    for (final id in _equippedBadgeIds) {
      if (result.length >= 3) break;
      for (final def in kMilestoneBadgeDefinitions) {
        if (def.id == id) {
          result.add((
            id: def.id,
            emoji: def.emoji,
            title: def.title,
            color: def.color,
          ));
          break;
        }
      }
    }
    while (result.length < 3) {
      result.add(null);
    }
    return result;
  }

  Widget _buildApexFeaturedBanner({
    required bool hasCustomPhoto,
    required bool isCompactWidth,
  }) {
    final slots = _resolvedEquippedBadgeSlots();
    final level = (_displayTotalPoints ~/ 100) + 1;
    final activeSkin = _activeHeroSkin(level);
    final screenH = MediaQuery.sizeOf(context).height;
    final avatarStageHeight = (screenH * 0.56).clamp(400.0, 520.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildApexSectionRule('FEATURED AVATAR'),
        Container(
          padding: EdgeInsets.all(isCompactWidth ? 6 : 10),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF141A29),
                Color(0xFF0C101A),
              ],
            ),
            borderRadius: BorderRadius.circular(isCompactWidth ? 10 : 14),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.22),
              width: 1.4,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.38),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Tall Edge-to-Edge Standing Avatar Showcase (Tap = Full-Screen Living Viewer, Separate Customize Button = 4-Tab Avatar Studio!)
              ValueListenableBuilder<AvatarCustomization>(
                valueListenable: kActiveStudentAvatarCustomization,
                builder: (context, avatarCustom, _) {
                  final frameColor = resolveAvatarFrameColor(
                    avatarCustom,
                    activeSkin.accent,
                  );
                  final customizeBtnFg = frameColor.computeLuminance() > 0.45
                      ? Colors.black
                      : Colors.white;
                  return GestureDetector(
                    onTap: () =>
                        _openAvatarFullScreenViewer(activeSkin, level),
                    onLongPress: () =>
                        _openAvatarFullScreenViewer(activeSkin, level),
                    child: RepaintBoundary(
                      key: _avatarShareCardKey,
                      child: Container(
                        height: avatarStageHeight,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: frameColor.withValues(alpha: 0.85),
                          width: 2.0,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: frameColor.withValues(alpha: 0.28),
                            blurRadius: 18,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          // Tall Full-Body Standing Living Avatar on Glowing Pedestal
                          LivingAvatarMotionView(
                            assetPath: activeSkin.assetPath,
                            accent: activeSkin.accent,
                            animate: true,
                          ),
                          // Subtle Left-Side Dark Vignette so the 3 BIG Badges Inside Pop Sharply
                          Positioned.fill(
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  stops: const [0.0, 0.36, 1.0],
                                  colors: [
                                    Colors.black.withValues(alpha: 0.70),
                                    Colors.black.withValues(alpha: 0.14),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // 3 BIG 2x Photorealistic Stacked Badges INSIDE the Left Edge of the Avatar Picture (Tap to Change Badge, Hold for 3D Touch!)
                          Positioned(
                            left: 8,
                            top: 10,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                for (int idx = 0; idx < slots.length; idx++) ...[
                                  GestureDetector(
                                    onTap: () => _openBadgeGalleryForSlot(idx),
                                    child: _wrap3DTouch(
                                      category: 'Badge Slot ${idx + 1}',
                                      title: slots[idx]?.title ??
                                          'Empty Badge Slot',
                                      value: slots[idx]?.emoji ?? '🔒',
                                      detail: slots[idx] != null
                                          ? 'Tap to open the 2-column Photorealistic Badge Gallery and swap this badge.'
                                          : 'Tap to open the 2-column Photorealistic Badge Gallery and equip any unlocked badge!',
                                      accent: slots[idx]?.color ??
                                          const Color(0xFF94A3B8),
                                      icon: Icons.workspace_premium_rounded,
                                      actionLabel: 'Change Badge',
                                      onAction: () =>
                                          _openBadgeGalleryForSlot(idx),
                                      child: _buildApexBadgeHex(
                                        badgeId: slots[idx]?.id,
                                        emoji: slots[idx]?.emoji,
                                        title: slots[idx]?.title,
                                        color: slots[idx]?.color,
                                        size: ((avatarStageHeight - 122) / 3)
                                            .clamp(86.0, 108.0),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                ],
                                GestureDetector(
                                  onTap: () => _openBadgeGalleryForSlot(null),
                                  child: Container(
                                    margin: const EdgeInsets.only(top: 2),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color:
                                          Colors.black.withValues(alpha: 0.72),
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(
                                        color: const Color(0xFFFACC15)
                                            .withValues(alpha: 0.7),
                                      ),
                                    ),
                                    child: const Text(
                                      'ALL BADGES',
                                      style: TextStyle(
                                        fontSize: 8.5,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 0.5,
                                        color: Color(0xFFFDE047),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Top-Right Class Pill Inside the Picture
                          if (_savedClass.isNotEmpty)
                            Positioned(
                              right: 10,
                              top: 10,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.68),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                    color:
                                        Colors.white.withValues(alpha: 0.28),
                                  ),
                                ),
                                child: Text(
                                  'CLASS ${_savedClass.toUpperCase()}',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 0.6,
                                    color: Color(0xFFFDE68A),
                                  ),
                                ),
                              ),
                            ),
                          // Bottom Avatar Label + Separate Dedicated CUSTOMIZE Button!
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: Container(
                              padding:
                                  const EdgeInsets.fromLTRB(12, 28, 12, 10),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withValues(alpha: 0.88),
                                  ],
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          activeSkin.name.toUpperCase(),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w900,
                                            letterSpacing: 0.8,
                                            color: Colors.white,
                                          ),
                                        ),
                                        Text(
                                          activeSkin.proOnly
                                              ? '👑 PRO EXCLUSIVE AVATAR'
                                              : 'LVL ${activeSkin.requiredLevel} STUDENT AVATAR • TAP TO VIEW',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 9.5,
                                            fontWeight: FontWeight.w800,
                                            color: frameColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  GestureDetector(
                                    onTap: _isCapturingShareCard
                                        ? null
                                        : _captureAndShareAvatarCard,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 7,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white
                                            .withValues(alpha: 0.16),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: Colors.white
                                              .withValues(alpha: 0.35),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            _isCapturingShareCard
                                                ? Icons.hourglass_top_rounded
                                                : Icons.share_rounded,
                                            size: 14,
                                            color: Colors.white,
                                          ),
                                          const SizedBox(width: 4),
                                          const Text(
                                            'Share',
                                            style: TextStyle(
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w900,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  GestureDetector(
                                    onTap: () =>
                                        _openDedicatedAvatarEditor(level),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 7,
                                      ),
                                      decoration: BoxDecoration(
                                        color: frameColor,
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: [
                                          BoxShadow(
                                            color: frameColor.withValues(
                                              alpha: 0.42,
                                            ),
                                            blurRadius: 12,
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.tune_rounded,
                                            size: 14,
                                            color: customizeBtnFg,
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            'Customize',
                                            style: TextStyle(
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w900,
                                              color: customizeBtnFg,
                                            ),
                                          ),
                                        ],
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
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              // 3 Apex Stat Tracker Ribbons (All 3D Touch Enabled!)
              _wrap3DTouch(
                category: 'Banner Tracker 1',
                title: 'Lifetime Points',
                value: '${_formatNumber(_displayTotalPoints)} pts',
                detail:
                    'Your combined English Grade 11 score across Unit lessons, Video Challenges, Unit Tests, Sky Catcher, and Daily Check-Ins.',
                accent: const Color(0xFFEF4444),
                icon: Icons.bolt_rounded,
                actionLabel: widget.onOpenRankings != null ? 'Rankings' : null,
                onAction: widget.onOpenRankings == null
                    ? null
                    : () {
                        Navigator.of(context).pop(_buildSummary());
                        widget.onOpenRankings!();
                      },
                child: _buildApexTrackerBar(
                  label: 'LIFETIME POINTS',
                  value: _formatNumber(_displayTotalPoints),
                  accent: const Color(0xFFEF4444),
                ),
              ),
              _wrap3DTouch(
                category: 'Banner Tracker 2',
                title: 'Stars Earned',
                value: '⭐ ${_formatNumber(widget.totalStars)}',
                detail:
                    'Collect 50 Stars to unlock new Units for free! You earn Stars from lesson games, YouTube Video Challenges (+5 ⭐), and high scores.',
                accent: const Color(0xFF38BDF8),
                icon: Icons.star_rounded,
                child: _buildApexTrackerBar(
                  label: 'STARS EARNED',
                  value: _formatNumber(widget.totalStars),
                  accent: const Color(0xFF38BDF8),
                ),
              ),
              _wrap3DTouch(
                category: 'Banner Tracker 3',
                title: 'Active Study Streak',
                value:
                    '🔥 $_displayStreakDays ${_displayStreakDays == 1 ? 'Day' : 'Days'}',
                detail:
                    'Check in and practice English every day to grow your streak and multiply your daily bonus rewards!',
                accent: const Color(0xFFF59E0B),
                icon: Icons.local_fire_department_rounded,
                child: _buildApexTrackerBar(
                  label: 'ACTIVE STUDY STREAK',
                  value:
                      '$_displayStreakDays ${_displayStreakDays == 1 ? 'DAY' : 'DAYS'}',
                  accent: const Color(0xFFF59E0B),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildApexAccountStats({required bool isCompactWidth}) {
    final level = (_displayTotalPoints ~/ 100) + 1;
    final xpInLevel = _displayTotalPoints % 100;
    const xpTarget = 100;
    final nextLevel = level + 1;
    final avgPerTask = widget.lessonsCompleted > 0
        ? (_displayTotalPoints / widget.lessonsCompleted).toStringAsFixed(1)
        : '0.0';
    final badgeProgress = widget.totalBadgesCount > 0
        ? widget.unlockedBadgesCount / widget.totalBadgesCount
        : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildApexSectionRule('ACCOUNT STATS'),
        Container(
          padding: EdgeInsets.all(isCompactWidth ? 12 : 16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF131826),
                Color(0xFF0A0D16),
              ],
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.20),
              width: 1.3,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.42),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Top 3-Column Lifetime Counter Row (3D Touch on each cell!)
              IntrinsicHeight(
                child: Row(
                  children: [
                    Expanded(
                      child: _wrap3DTouch(
                        category: 'Account Counter',
                        title: 'Lifetime Tasks',
                        value: _formatNumber(widget.lessonsCompleted),
                        detail:
                            'Total exercises, unit quizzes, video games, and tests completed so far.',
                        accent: const Color(0xFF38BDF8),
                        icon: Icons.task_alt_rounded,
                        child: Row(
                          children: [
                            _buildApexTopStatCell(
                              'LIFETIME\nTASKS',
                              _formatNumber(widget.lessonsCompleted),
                            ),
                          ],
                        ),
                      ),
                    ),
                    VerticalDivider(
                      color: Colors.white.withValues(alpha: 0.18),
                      width: 14,
                      thickness: 1,
                    ),
                    Expanded(
                      child: _wrap3DTouch(
                        category: 'Rewards Bank',
                        title: 'Lifetime Stars',
                        value: '⭐ ${_formatNumber(widget.totalStars)}',
                        detail:
                            'Earn Stars on every lesson and use 50 Stars to unlock any Grade 11 unit for free.',
                        accent: const Color(0xFFF59E0B),
                        icon: Icons.star_rounded,
                        child: Row(
                          children: [
                            _buildApexTopStatCell(
                              'LIFETIME\nSTARS',
                              _formatNumber(widget.totalStars),
                            ),
                          ],
                        ),
                      ),
                    ),
                    VerticalDivider(
                      color: Colors.white.withValues(alpha: 0.18),
                      width: 14,
                      thickness: 1,
                    ),
                    Expanded(
                      child: _wrap3DTouch(
                        category: 'Elite Currency',
                        title: 'Lifetime Diamonds',
                        value: '💎 ${_formatNumber(widget.totalDiamonds)}',
                        detail:
                            'Earned by scoring 100% on your 1st attempt! Use 3 Diamonds to unlock any unit immediately.',
                        accent: const Color(0xFF60A5FA),
                        icon: Icons.diamond_rounded,
                        child: Row(
                          children: [
                            _buildApexTopStatCell(
                              'LIFETIME\nDIAMONDS',
                              _formatNumber(widget.totalDiamonds),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // 2. Level Diamond + XP Progress Bar (3D Touch Enabled!)
              _wrap3DTouch(
                category: 'Student Level',
                title: 'Level $level → Level $nextLevel',
                value: '$xpInLevel / $xpTarget XP',
                detail:
                    'Every 100 points promotes you to a new Student Level. You need ${xpTarget - xpInLevel} more points to reach Level $nextLevel!',
                accent: const Color(0xFF38BDF8),
                icon: Icons.military_tech_rounded,
                child: Row(
                  children: [
                    _buildApexLevelDiamond(level, size: 42, primary: true),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'LEVEL $level PROGRESS',
                                style: const TextStyle(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.8,
                                  color: Color(0xFF94A3B8),
                                ),
                              ),
                              Text(
                                '$xpInLevel/$xpTarget XP',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(3),
                            child: LinearProgressIndicator(
                              value: (xpInLevel / xpTarget).clamp(0.04, 1.0),
                              minHeight: 7,
                              backgroundColor: const Color(0xFF263042),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildApexLevelDiamond(nextLevel, size: 28, primary: false),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // 3. Dual Large Circular Stat Rings (Both 3D Touch Enabled!)
              LayoutBuilder(
                builder: (context, ringConstraints) {
                  final ringDiameter =
                      ((ringConstraints.maxWidth - 14) / 2).clamp(124.0, 178.0);
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _wrap3DTouch(
                        category: 'Lifetime Stat Ring',
                        title: 'Lifetime Points',
                        value: '${_formatNumber(_displayTotalPoints)} pts',
                        detail:
                            'Class Rank: ${widget.rankLabel}\nAverage per task: $avgPerTask pts\nNext Daily Bonus: +${widget.nextDailyBonusPts} pts.',
                        accent: const Color(0xFF38BDF8),
                        icon: Icons.bolt_rounded,
                        actionLabel:
                            widget.onOpenRankings != null ? 'Rankings' : null,
                        onAction: widget.onOpenRankings == null
                            ? null
                            : () {
                                Navigator.of(context).pop(_buildSummary());
                                widget.onOpenRankings!();
                              },
                        child: _buildApexCircularStatRing(
                          title: 'LIFETIME\nPOINTS',
                          bigValue: _formatNumber(_displayTotalPoints),
                          subLabel1: 'RANK',
                          subValue1: widget.rankLabel,
                          subLabel2: 'AVG',
                          subValue2: avgPerTask,
                          progress: (xpInLevel / xpTarget).clamp(0.15, 1.0),
                          accentColor: const Color(0xFF38BDF8),
                          diameter: ringDiameter,
                        ),
                      ),
                      const SizedBox(width: 12),
                      _wrap3DTouch(
                        category: 'Lifetime Stat Ring',
                        title: 'Lifetime Tasks',
                        value: '${_formatNumber(widget.lessonsCompleted)} Done',
                        detail:
                            'Current Streak: ${_displayStreakDays}d\nBadges Unlocked: ${widget.unlockedBadgesCount}/${widget.totalBadgesCount}\nUnits Unlocked: ${widget.unlockedUnitsCount}/35.',
                        accent: const Color(0xFFEF4444),
                        icon: Icons.auto_stories_rounded,
                        actionLabel: widget.onOpenDailyActivity != null
                            ? 'Daily Activity'
                            : null,
                        onAction: widget.onOpenDailyActivity == null
                            ? null
                            : () {
                                Navigator.of(context).pop(_buildSummary());
                                widget.onOpenDailyActivity!();
                              },
                        child: _buildApexCircularStatRing(
                          title: 'LIFETIME\nTASKS',
                          bigValue: _formatNumber(widget.lessonsCompleted),
                          subLabel1: 'STREAK',
                          subValue1: '${_displayStreakDays}d',
                          subLabel2: 'BADGES',
                          subValue2:
                              '${widget.unlockedBadgesCount}/${widget.totalBadgesCount}',
                          progress: badgeProgress.clamp(0.15, 1.0),
                          accentColor: const Color(0xFFEF4444),
                          diameter: ringDiameter,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),
              // 4. Bottom 2-Column Stat Ledger (Every row 3D Touch Enabled!)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        _wrap3DTouch(
                          category: 'Leaderboard',
                          title: 'Class Rank',
                          value: widget.rankLabel,
                          detail:
                              'Your current standing against classmates in English Grade 11.',
                          accent: const Color(0xFFF59E0B),
                          icon: Icons.emoji_events_rounded,
                          child: _buildApexLedgerRow(
                            'Class Rank',
                            widget.rankLabel,
                          ),
                        ),
                        _wrap3DTouch(
                          category: 'Achievements',
                          title: 'Badges Earned',
                          value:
                              '${widget.unlockedBadgesCount}/${widget.totalBadgesCount}',
                          detail:
                              'Unlock badges through streaks, point milestones, and top lesson scores.',
                          accent: const Color(0xFFA78BFA),
                          icon: Icons.workspace_premium_rounded,
                          child: _buildApexLedgerRow(
                            'Badges Earned',
                            '${widget.unlockedBadgesCount}/${widget.totalBadgesCount}',
                          ),
                        ),
                        _wrap3DTouch(
                          category: 'Daily Check-In',
                          title: 'Check-In Cycle',
                          value: 'Day ${widget.dailyCheckInDay}',
                          detail:
                              'Keep claiming your Daily Bonus to reach bigger bonus milestones.',
                          accent: const Color(0xFF34D399),
                          icon: Icons.calendar_today_rounded,
                          child: _buildApexLedgerRow(
                            'Check-In Day',
                            'Day ${widget.dailyCheckInDay}',
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      children: [
                        _wrap3DTouch(
                          category: 'Consistency',
                          title: 'Active Streak',
                          value: '${_displayStreakDays}d',
                          detail:
                              'Consecutive days studying English Grade 11 without missing a day.',
                          accent: const Color(0xFFFB923C),
                          icon: Icons.local_fire_department_rounded,
                          child: _buildApexLedgerRow(
                            'Active Streak',
                            '${_displayStreakDays}d',
                          ),
                        ),
                        _wrap3DTouch(
                          category: 'Curriculum',
                          title: 'Units Unlocked',
                          value: '${widget.unlockedUnitsCount}/35',
                          detail:
                              'Units currently available in your English Grade 11 book (unlock more with Stars, Diamonds, or PayWay).',
                          accent: const Color(0xFF38BDF8),
                          icon: Icons.menu_book_rounded,
                          child: _buildApexLedgerRow(
                            'Units Unlocked',
                            '${widget.unlockedUnitsCount}/35',
                          ),
                        ),
                        _wrap3DTouch(
                          category: 'Class Record',
                          title: 'Assigned Class',
                          value: _savedClass.isNotEmpty ? _savedClass : '—',
                          detail:
                              'Locked by your teacher to ensure all scores and rankings match the school roster.',
                          accent: const Color(0xFF94A3B8),
                          icon: Icons.lock_outline_rounded,
                          child: _buildApexLedgerRow(
                            'Class',
                            _savedClass.isNotEmpty ? _savedClass : '—',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildApexSeasonPanel({required bool isCompactWidth}) {
    final tier = _seasonTierFor(_displayTotalPoints);
    final bookPct = ((widget.unlockedUnitsCount / 35.0) * 100).round();
    final badgePct = widget.totalBadgesCount > 0
        ? ((widget.unlockedBadgesCount / widget.totalBadgesCount) * 100).round()
        : 0;
    final ptsToNext = math.max(0, tier.nextPts - _displayTotalPoints);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildApexSectionRule('GRADE 11 SEASON'),
        Container(
          padding: EdgeInsets.all(isCompactWidth ? 12 : 16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF1A1625),
                Color(0xFF0A0D16),
              ],
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: tier.color.withValues(alpha: 0.45),
              width: 1.4,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.42),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top 3 Season Counters (All 3D Touch!)
              IntrinsicHeight(
                child: Row(
                  children: [
                    Expanded(
                      child: _wrap3DTouch(
                        category: 'Season Progress',
                        title: 'Units Opened',
                        value: '${widget.unlockedUnitsCount} / 35',
                        detail:
                            'You have unlocked $bookPct% of the English Grade 11 curriculum.',
                        accent: const Color(0xFFF59E0B),
                        icon: Icons.menu_book_rounded,
                        child: Row(
                          children: [
                            _buildApexTopStatCell(
                              'UNITS\nOPENED',
                              '${widget.unlockedUnitsCount}/35',
                            ),
                          ],
                        ),
                      ),
                    ),
                    VerticalDivider(
                      color: Colors.white.withValues(alpha: 0.18),
                      width: 14,
                      thickness: 1,
                    ),
                    Expanded(
                      child: _wrap3DTouch(
                        category: 'Season Attendance',
                        title: 'Daily Check-In',
                        value: 'Day ${widget.dailyCheckInDay}',
                        detail:
                            'Next Daily Bonus gives +${widget.nextDailyBonusPts} pts. Claim every day to keep climbing!',
                        accent: const Color(0xFF34D399),
                        icon: Icons.card_giftcard_rounded,
                        child: Row(
                          children: [
                            _buildApexTopStatCell(
                              'CHECK-IN\nDAY',
                              '${widget.dailyCheckInDay}',
                            ),
                          ],
                        ),
                      ),
                    ),
                    VerticalDivider(
                      color: Colors.white.withValues(alpha: 0.18),
                      width: 14,
                      thickness: 1,
                    ),
                    Expanded(
                      child: _wrap3DTouch(
                        category: 'Season Medals',
                        title: 'Badges Collected',
                        value:
                            '${widget.unlockedBadgesCount}/${widget.totalBadgesCount}',
                        detail:
                            'You have collected $badgePct% of all Grade 11 milestone badges.',
                        accent: const Color(0xFFA78BFA),
                        icon: Icons.workspace_premium_rounded,
                        child: Row(
                          children: [
                            _buildApexTopStatCell(
                              'SEASON\nBADGES',
                              '${widget.unlockedBadgesCount}/${widget.totalBadgesCount}',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              // Center Gold/Tier Emblem (Apex Right-Panel Shield Replica + 3D Touch!)
              _wrap3DTouch(
                category: 'Mastery Division',
                title: '${tier.name} TIER',
                value: '${_formatNumber(_displayTotalPoints)} PTS',
                detail: ptsToNext > 0
                    ? 'Tiers: Rookie (0) → Bronze (50) → Silver (150) → Gold (350) → Platinum (700) → Diamond (1200) → Master (2000).\nNeed $ptsToNext more pts for the next division!'
                    : 'Maximum MASTER Division achieved! You are among the top Grade 11 scholars.',
                accent: tier.color,
                icon: Icons.shield_rounded,
                child: Center(
                  child: Column(
                    children: [
                      SizedBox(
                        width: 68,
                        height: 68,
                        child: Center(
                          child: Transform.rotate(
                            angle: math.pi / 4,
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    tier.color.withValues(alpha: 0.42),
                                    const Color(0xFF0F172A),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: tier.color,
                                  width: 2.6,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: tier.color.withValues(alpha: 0.38),
                                    blurRadius: 16,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Transform.rotate(
                                  angle: -math.pi / 4,
                                  child: Text(
                                    '${(_displayTotalPoints ~/ 100) + 1}',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w900,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${tier.name} DIVISION',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5,
                          color: tier.color,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              // Dual Season Mastery Rings (3D Touch Enabled!)
              LayoutBuilder(
                builder: (context, ringConstraints) {
                  final ringDiameter =
                      ((ringConstraints.maxWidth - 14) / 2).clamp(124.0, 178.0);
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _wrap3DTouch(
                        category: 'Season Ring',
                        title: 'Book Mastery',
                        value: '$bookPct%',
                        detail:
                            '${widget.unlockedUnitsCount} of 35 English Grade 11 units unlocked. Complete Unit 1A, 1B, Video Games, and Tests to unlock more!',
                        accent: const Color(0xFFF59E0B),
                        icon: Icons.auto_stories_rounded,
                        child: _buildApexCircularStatRing(
                          title: 'BOOK\nPROGRESS',
                          bigValue: '$bookPct%',
                          subLabel1: 'OPEN',
                          subValue1: '${widget.unlockedUnitsCount}/35',
                          subLabel2: 'GRADE',
                          subValue2: '11',
                          progress:
                              (widget.unlockedUnitsCount / 35.0).clamp(0.08, 1.0),
                          accentColor: const Color(0xFFF59E0B),
                          diameter: ringDiameter,
                        ),
                      ),
                      const SizedBox(width: 12),
                      _wrap3DTouch(
                        category: 'Season Ring',
                        title: 'Badge Mastery',
                        value: '$badgePct%',
                        detail:
                            'Earned ${widget.unlockedBadgesCount} of ${widget.totalBadgesCount} badges. ${math.max(0, widget.totalBadgesCount - widget.unlockedBadgesCount)} left to collect!',
                        accent: const Color(0xFF10B981),
                        icon: Icons.workspace_premium_rounded,
                        child: _buildApexCircularStatRing(
                          title: 'BADGE\nMASTERY',
                          bigValue: '$badgePct%',
                          subLabel1: 'EARNED',
                          subValue1: '${widget.unlockedBadgesCount}',
                          subLabel2: 'LEFT',
                          subValue2:
                              '${math.max(0, widget.totalBadgesCount - widget.unlockedBadgesCount)}',
                          progress: (badgePct / 100.0).clamp(0.08, 1.0),
                          accentColor: const Color(0xFF10B981),
                          diameter: ringDiameter,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),
              // Bottom 2-Column Season Highlights (All 3D Touch!)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        _wrap3DTouch(
                          category: 'Division',
                          title: 'Current Tier',
                          value: tier.name,
                          detail:
                              'Your rank tier updates automatically as you earn more points.',
                          accent: tier.color,
                          icon: Icons.shield_rounded,
                          child: _buildApexLedgerRow('Current Tier', tier.name),
                        ),
                        _wrap3DTouch(
                          category: 'Next Milestone',
                          title: 'Next Tier Goal',
                          value: ptsToNext > 0 ? '+$ptsToNext pts' : 'MAXED',
                          detail: ptsToNext > 0
                              ? 'Earn $ptsToNext more points to promote to the next division.'
                              : 'You reached the highest Master tier!',
                          accent: const Color(0xFF38BDF8),
                          icon: Icons.trending_up_rounded,
                          child: _buildApexLedgerRow(
                            'Next Tier',
                            ptsToNext > 0 ? '+$ptsToNext pts' : 'MAX',
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      children: [
                        _wrap3DTouch(
                          category: 'Account Pass',
                          title: 'Account Tier',
                          value: _isProUnlocked ? '👑 PRO' : 'STANDARD',
                          detail: _isProUnlocked
                              ? 'Pro Pass active — Cambodian King, Crimson Web-Tech & Khmer Style unlocked!'
                              : 'Standard Free tier — upgrade to Pro (\$3 one-time) to unlock Cambodian King, Crimson Web-Tech & Khmer Style.',
                          accent: const Color(0xFFF59E0B),
                          icon: Icons.workspace_premium_rounded,
                          child: _buildApexLedgerRow(
                            'Account Tier',
                            _isProUnlocked ? 'PRO' : 'STANDARD',
                          ),
                        ),
                        _wrap3DTouch(
                          category: 'Daily Bonus',
                          title: 'Next Check-In Reward',
                          value: '+${widget.nextDailyBonusPts} pts',
                          detail: _claimedDailyBonusToday
                              ? 'You already claimed today\'s bonus. Come back tomorrow!'
                              : 'Tap Claim Daily Bonus below to collect +${widget.nextDailyBonusPts} pts right now!',
                          accent: const Color(0xFF34D399),
                          icon: Icons.card_giftcard_rounded,
                          child: _buildApexLedgerRow(
                            'Daily Bonus',
                            '+${widget.nextDailyBonusPts} pts',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildApexStudentHud({
    required bool hasCustomPhoto,
    required bool isCompactWidth,
  }) {
    const tabLabels = ['1 • BANNER', '2 • STATS', '3 • SEASON'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Dark Apex Esports Showcase Container (Edge-to-Edge on Mobile + 3 Swipeable Screens!)
        Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: EdgeInsets.symmetric(
            horizontal: isCompactWidth ? 6 : 10,
            vertical: isCompactWidth ? 12 : 16,
          ),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF1E293B),
                Color(0xFF0F172A),
                Color(0xFF18181B),
              ],
            ),
            borderRadius: BorderRadius.circular(
              MediaQuery.sizeOf(context).width < 680 ? 0 : 24,
            ),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.16),
              width: 1.4,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.34),
                blurRadius: 24,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Centered Bold Gamertag Header (3D Touch Enabled)
              _wrap3DTouch(
                category: 'Student Profile',
                title: _savedName.isNotEmpty ? _savedName : 'Student Profile',
                value: '🏆 Rank ${widget.rankLabel}',
                detail:
                    'Swipe left or right across the 3 screens (Banner, Account Stats, Season). Long-press any stat, badge, or ring for 3D Touch details!',
                accent: const Color(0xFFEF4444),
                icon: Icons.sports_esports_rounded,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDC2626),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'G11',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.0,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(
                              (_savedName.isNotEmpty
                                      ? _savedName
                                      : 'STUDENT PROFILE')
                                  .toUpperCase(),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: isCompactWidth ? 18 : 22,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.6,
                                color: Colors.white,
                                fontFamilyFallback: kKhmerNameFontFallback,
                              ),
                            ),
                          ),
                          if (_isProUnlocked) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFFF59E0B),
                                    Color(0xFFD97706),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: const Text(
                                '👑 PRO',
                                style: TextStyle(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.18),
                        ),
                      ),
                      child: Text(
                        '🏆 ${widget.rankLabel}',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFFFDE68A),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // 3-Screen Selector Bar (Tap or Swipe Right!)
              Row(
                children: [
                  for (int i = 0; i < tabLabels.length; i++) ...[
                    if (i > 0) const SizedBox(width: 6),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          _hudPageCtrl.animateToPage(
                            i,
                            duration: const Duration(milliseconds: 280),
                            curve: Curves.easeOutCubic,
                          );
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: _hudPageIndex == i
                                ? const Color(0xFFDC2626)
                                : Colors.white.withValues(alpha: 0.07),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: _hudPageIndex == i
                                  ? const Color(0xFFFCA5A5)
                                  : Colors.white.withValues(alpha: 0.14),
                            ),
                          ),
                          child: Text(
                            tabLabels[i],
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.7,
                              color: _hudPageIndex == i
                                  ? Colors.white
                                  : const Color(0xFF94A3B8),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 14),
              // 3 Swipeable Screens (Tall Edge-to-Edge PageView — Swipe Right from Screen 1 -> 2 -> 3!)
              SizedBox(
                height: (MediaQuery.sizeOf(context).height * 0.74)
                    .clamp(580.0, 760.0),
                child: PageView(
                  controller: _hudPageCtrl,
                  physics: const BouncingScrollPhysics(),
                  onPageChanged: (index) {
                    setState(() => _hudPageIndex = index);
                  },
                  children: [
                    SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: _buildApexFeaturedBanner(
                        hasCustomPhoto: hasCustomPhoto,
                        isCompactWidth: isCompactWidth,
                      ),
                    ),
                    SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: _buildApexAccountStats(
                        isCompactWidth: isCompactWidth,
                      ),
                    ),
                    SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: _buildApexSeasonPanel(
                        isCompactWidth: isCompactWidth,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // Swipe Dots + 3D Touch Hint
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < 3; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _hudPageIndex == i ? 22 : 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: _hudPageIndex == i
                            ? const Color(0xFFEF4444)
                            : Colors.white.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 5),
              Text(
                'Swipe to switch screens • Hold any item for 3D Touch',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.white.withValues(alpha: 0.52),
                ),
              ),
              if (widget.onClaimDailyBonus != null) ...[
                const SizedBox(height: 14),
                Material(
                  key: const Key('profile_claim_daily_bonus_chip'),
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: _claimedDailyBonusToday
                        ? null
                        : () async {
                            await widget.onClaimDailyBonus!();
                            if (!mounted) return;
                            setState(() {
                              _claimedDailyBonusToday = true;
                              _displayTotalPoints += widget.nextDailyBonusPts;
                              _displayStreakDays = _displayStreakDays <= 0
                                  ? 1
                                  : _displayStreakDays + 1;
                            });
                          },
                    child: Ink(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        gradient: _claimedDailyBonusToday
                            ? const LinearGradient(
                                colors: [Color(0xFF065F46), Color(0xFF064E3B)],
                              )
                            : const LinearGradient(
                                colors: [Color(0xFFDC2626), Color(0xFF4F46E5)],
                              ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.24),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _claimedDailyBonusToday
                                ? Icons.check_circle_rounded
                                : Icons.card_giftcard_rounded,
                            size: 20,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              _claimedDailyBonusToday
                                  ? "TODAY'S DAILY BONUS CLAIMED ✓"
                                  : 'CLAIM DAILY BONUS',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.8,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.28),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              _claimedDailyBonusToday
                                  ? 'DONE'
                                  : '+${widget.nextDailyBonusPts} PTS',
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFFFDE68A),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 10),
              // Dedicated Prominent Customize Avatar Studio Button
              Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    HapticFeedback.selectionClick();
                    final level = (_displayTotalPoints ~/ 100) + 1;
                    _openDedicatedAvatarEditor(level);
                  },
                  child: Ink(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Color(0xFF0284C7),
                          Color(0xFF4F46E5),
                          Color(0xFF7C3AED),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFF7DD3FC).withValues(alpha: 0.78),
                        width: 1.3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF38BDF8).withValues(alpha: 0.30),
                          blurRadius: 14,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.face_retouching_natural_rounded,
                          size: 19,
                          color: Color(0xFFE0F2FE),
                        ),
                        SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            'CUSTOMIZE AVATAR • FACE, BODY & ACCESSORIES',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.65,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (widget.onOpenPvpArena != null) ...[
                const SizedBox(height: 10),
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      Navigator.of(context).pop(_buildSummary());
                      widget.onOpenPvpArena!();
                    },
                    child: Ink(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFB91C1C), Color(0xFFD97706)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFFFDE047).withValues(alpha: 0.7),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.flash_on_rounded,
                            size: 19,
                            color: Color(0xFFFEF08A),
                          ),
                          SizedBox(width: 7),
                          Text(
                            'PVP SPEED DUEL • SHOW OFF YOUR AVATAR',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.7,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
              if (widget.onOpenDailyActivity != null ||
                  widget.onOpenRankings != null) ...[
                const SizedBox(height: 10),
                Row(
                  children: [
                    if (widget.onOpenDailyActivity != null)
                      Expanded(
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () {
                              Navigator.of(context).pop(_buildSummary());
                              widget.onOpenDailyActivity!();
                            },
                            child: Ink(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: const Color(0xFF38BDF8)
                                      .withValues(alpha: 0.45),
                                ),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.auto_stories_rounded,
                                    size: 17,
                                    color: Color(0xFF7DD3FC),
                                  ),
                                  SizedBox(width: 7),
                                  Flexible(
                                    child: Text(
                                      'DAILY ACTIVITY',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w900,
                                        fontSize: 12,
                                        letterSpacing: 0.8,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    if (widget.onOpenDailyActivity != null &&
                        widget.onOpenRankings != null)
                      const SizedBox(width: 10),
                    if (widget.onOpenRankings != null)
                      Expanded(
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () {
                              Navigator.of(context).pop(_buildSummary());
                              widget.onOpenRankings!();
                            },
                            child: Ink(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: const Color(0xFFF59E0B)
                                      .withValues(alpha: 0.55),
                                ),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.emoji_events_rounded,
                                    size: 17,
                                    color: Color(0xFFFBBF24),
                                  ),
                                  SizedBox(width: 7),
                                  Flexible(
                                    child: Text(
                                      'RANKINGS',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w900,
                                        fontSize: 12,
                                        letterSpacing: 0.8,
                                        color: Colors.white,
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
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _sectionHeader(IconData icon, Color color, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 15,
                color: Color(0xFF0F172A),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDob() async {
    final now = DateTime.now();
    DateTime initialDate = DateTime(now.year - 16, 1, 1);
    final dobParts = _dobCtrl.text.trim().split('/');
    if (dobParts.length == 3) {
      final d = int.tryParse(dobParts[0]);
      final m = int.tryParse(dobParts[1]);
      final y = int.tryParse(dobParts[2]);
      if (d != null &&
          m != null &&
          y != null &&
          y >= 1990 &&
          y <= now.year &&
          m >= 1 &&
          m <= 12 &&
          d >= 1 &&
          d <= 31) {
        initialDate = DateTime(y, m, d);
      }
    }
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1990),
      lastDate: now,
    );
    if (picked != null && mounted) {
      setState(() {
        _dobCtrl.text =
            '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
        _savedMessage = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasCustomPhoto = _draftPhotoPath.trim().isNotEmpty ||
        _draftAvatarBase64.trim().isNotEmpty;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCompactWidth = screenWidth < 380;
    final cardPad = isCompactWidth ? 14.0 : 18.0;
    final isStudentAvatarMode =
        widget.isStudentOnlyDevice && !widget.showAccountSyncAndDangerActions;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        Navigator.of(context).pop(_buildSummary());
      },
      child: Scaffold(
        backgroundColor: widget.backgroundColor,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          flexibleSpace: const LiquidGlassAppBarBackground(),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            tooltip: _hasUnsavedChanges ? 'Discard & Back' : 'Back',
            onPressed: () => Navigator.of(context).pop(_buildSummary()),
          ),
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.account_circle_rounded, color: Colors.indigo),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  isStudentAvatarMode
                      ? 'Student Avatar'
                      : (widget.isStudentOnlyDevice
                          ? 'Student Profile'
                          : 'Teacher Profile'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          actions: [
            if (_hasUnsavedChanges)
              Padding(
                padding: EdgeInsets.only(right: isCompactWidth ? 8 : 12),
                child: FilledButton.icon(
                  style: isCompactWidth
                      ? FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          visualDensity: VisualDensity.compact,
                        )
                      : null,
                  onPressed: _isSaving ? null : _saveProfile,
                  icon: const Icon(Icons.check_circle_outline, size: 17),
                  label: const Text('Save'),
                ),
              ),
          ],
        ),
        body: LiquidGlassBackdrop(
          baseColor: widget.backgroundColor,
          customBgImagePath: widget.customBgImagePath,
          child: SafeArea(
            child: SingleChildScrollView(
              padding: isStudentAvatarMode
                  ? EdgeInsets.zero
                  : EdgeInsets.all(isCompactWidth ? 12 : 16),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isStudentAvatarMode ? 960 : 640,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 1. Dedicated Student Avatar HUD (Top Bar) OR Student/Teacher Profile Card (Settings)
                      if (isStudentAvatarMode)
                        _buildApexStudentHud(
                          hasCustomPhoto: hasCustomPhoto,
                          isCompactWidth: isCompactWidth,
                        )
                      else ...[
                        LiquidGlassContainer(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: EdgeInsets.all(cardPad),
                          borderRadius: 26,
                          blurSigma: 22,
                          opacity: 0.48,
                          tintColor: Colors.white,
                          borderColor: Colors.white.withValues(alpha: 0.92),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  InkWell(
                                    borderRadius: BorderRadius.circular(48),
                                    onTap: widget.onPickProfilePhoto == null
                                        ? null
                                        : () async {
                                            final picked = await widget
                                                .onPickProfilePhoto!();
                                            if (picked != null && mounted) {
                                              setState(() {
                                                _draftPhotoPath = picked.path;
                                                _draftAvatarBase64 =
                                                    picked.base64;
                                                _draftAvatarDirty = true;
                                                _savedMessage = null;
                                              });
                                            }
                                          },
                                    child: Stack(
                                      children: [
                                        widget.avatarBuilder(
                                          radius: isCompactWidth ? 30 : 36,
                                          avatarEmojiOverride:
                                              _draftAvatarEmoji,
                                          photoPathOverride: _draftPhotoPath,
                                          avatarBase64Override:
                                              _draftAvatarBase64,
                                          gmailPhotoUrlOverride:
                                              _draftGmailPhotoUrl,
                                        ),
                                        Positioned(
                                          right: 0,
                                          bottom: 0,
                                          child: Container(
                                            padding: const EdgeInsets.all(5),
                                            decoration: const BoxDecoration(
                                              color: Colors.indigo,
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(
                                              Icons.camera_alt,
                                              size: 15,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: isCompactWidth ? 12 : 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _savedName.isNotEmpty
                                              ? _savedName
                                              : 'No Active Profile',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w900,
                                            fontSize: 19,
                                            color: Color(0xFF0F172A),
                                          ),
                                        ),
                                        if (_savedClass.isNotEmpty ||
                                            _savedDob.isNotEmpty)
                                          Text(
                                            [
                                              if (_savedClass.isNotEmpty)
                                                'Class $_savedClass',
                                              if (_savedDob.isNotEmpty)
                                                'DOB: $_savedDob',
                                            ].join(' • '),
                                            style: const TextStyle(
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xFF3730A3),
                                            ),
                                          ),
                                        if (widget.joinedAtLabel.isNotEmpty)
                                          Text(
                                            'Joined: ${widget.joinedAtLabel}',
                                            style: const TextStyle(
                                              fontSize: 11.5,
                                              color: Color(0xFF64748B),
                                            ),
                                          ),
                                        const SizedBox(height: 3),
                                        Text(
                                          _linkedGoogleAccount ==
                                                  'Not signed in'
                                              ? 'No Gmail synced yet'
                                              : 'Gmail: $_linkedGoogleAccount',
                                          style: const TextStyle(
                                            fontSize: 12.5,
                                            color: Color(0xFF475569),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              if (hasCustomPhoto) ...[
                                const SizedBox(height: 10),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: TextButton.icon(
                                    style: TextButton.styleFrom(
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    icon: const Icon(Icons.clear, size: 16),
                                    label: const Text('Reset Photo'),
                                    onPressed: () {
                                      setState(() {
                                        _draftPhotoPath = '';
                                        _draftAvatarBase64 = '';
                                        _draftAvatarDirty = true;
                                        _savedMessage = null;
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),

                      // 2. Collapsible Profile Details Dropdown (Inside Settings -> Student Profile ONLY!)
                      LiquidGlassContainer(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: EdgeInsets.all(cardPad),
                        borderRadius: 26,
                        blurSigma: 22,
                        opacity: 0.50,
                        tintColor: Colors.white,
                        borderColor: Colors.white.withValues(alpha: 0.90),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            InkWell(
                              borderRadius: BorderRadius.circular(14),
                              onTap: () => setState(() {
                                _profileDetailsExpanded =
                                    !_profileDetailsExpanded;
                              }),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.badge_outlined,
                                      size: 20,
                                      color: Colors.indigo,
                                    ),
                                    const SizedBox(width: 8),
                                    const Expanded(
                                      child: Text(
                                        'Profile Details',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 15,
                                          color: Color(0xFF0F172A),
                                        ),
                                      ),
                                    ),
                                    Text(
                                      _profileDetailsExpanded ? 'Hide' : 'Show',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.indigo,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Icon(
                                      _profileDetailsExpanded
                                          ? Icons.keyboard_arrow_up_rounded
                                          : Icons.keyboard_arrow_down_rounded,
                                      color: Colors.indigo,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (_profileDetailsExpanded) ...[
                              const SizedBox(height: 12),
                            TextField(
                              controller: _nameCtrl,
                              readOnly: _lockStudentIdentityFields,
                              enabled: !_lockStudentIdentityFields,
                              onChanged: _lockStudentIdentityFields
                                  ? null
                                  : (_) => setState(() {
                                        _savedMessage = null;
                                      }),
                              decoration: InputDecoration(
                                labelText: widget.isStudentOnlyDevice
                                    ? 'Student Name (Locked)'
                                    : 'Teacher Name (Shown on Top Bar)',
                                helperText: _lockStudentIdentityFields
                                    ? 'Student name cannot be changed.'
                                    : null,
                                prefixIcon: const Icon(Icons.person_outline),
                                suffixIcon: _lockStudentIdentityFields
                                    ? const Icon(
                                        Icons.lock_outline_rounded,
                                        size: 18,
                                      )
                                    : null,
                                isDense: true,
                              ),
                            ),
                            const SizedBox(height: 12),
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final classField = TextField(
                                  controller: _classCtrl,
                                  readOnly: _lockStudentIdentityFields,
                                  enabled: !_lockStudentIdentityFields,
                                  onChanged: _lockStudentIdentityFields
                                      ? null
                                      : (_) => setState(() {
                                            _savedMessage = null;
                                          }),
                                  decoration: InputDecoration(
                                    labelText: _lockStudentIdentityFields
                                        ? 'Class (Locked)'
                                        : 'Class (e.g. 11A (2026))',
                                    helperText: _lockStudentIdentityFields
                                        ? 'Class cannot be changed.'
                                        : null,
                                    prefixIcon:
                                        const Icon(Icons.class_outlined),
                                    suffixIcon: _lockStudentIdentityFields
                                        ? const Icon(
                                            Icons.lock_outline_rounded,
                                            size: 18,
                                          )
                                        : null,
                                    isDense: true,
                                  ),
                                );
                                final dobField = TextField(
                                  controller: _dobCtrl,
                                  onChanged: (_) => setState(() {
                                    _savedMessage = null;
                                  }),
                                  decoration: InputDecoration(
                                    labelText: 'Date of Birth',
                                    hintText: 'DD/MM/YYYY',
                                    prefixIcon:
                                        const Icon(Icons.cake_outlined),
                                    suffixIcon: IconButton(
                                      tooltip: 'Pick Date of Birth',
                                      icon: const Icon(Icons.calendar_month),
                                      onPressed: _pickDob,
                                    ),
                                    isDense: true,
                                  ),
                                );
                                if (constraints.maxWidth >= 460) {
                                  return Row(
                                    children: [
                                      Expanded(child: classField),
                                      const SizedBox(width: 10),
                                      Expanded(child: dobField),
                                    ],
                                  );
                                }
                                return Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    classField,
                                    const SizedBox(height: 12),
                                    dobField,
                                  ],
                                );
                              },
                            ),
                            if (_errorMessage != null &&
                                _errorMessage!.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFEF2F2),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: const Color(0xFFFECACA),
                                  ),
                                ),
                                child: Text(
                                  _errorMessage!,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: Color(0xFF991B1B),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                            if (_savedMessage != null &&
                                _savedMessage!.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFECFDF5),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: const Color(0xFF86EFAC),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.check_circle_rounded,
                                      size: 17,
                                      color: Color(0xFF15803D),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        _savedMessage!,
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          color: Color(0xFF166534),
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            const SizedBox(height: 14),
                            Wrap(
                              spacing: 10,
                              runSpacing: 8,
                              children: [
                                FilledButton.icon(
                                  icon: const Icon(
                                    Icons.check_circle_outline,
                                    size: 18,
                                  ),
                                  label: Text(
                                    _isSaving
                                        ? 'Saving...'
                                        : (widget.isStudentOnlyDevice
                                            ? 'Save Student Profile'
                                            : 'Save Teacher Profile'),
                                  ),
                                  onPressed: _isSaving ? null : _saveProfile,
                                ),
                                if (_hasUnsavedChanges)
                                  OutlinedButton.icon(
                                    icon: const Icon(
                                      Icons.undo_rounded,
                                      size: 18,
                                    ),
                                    label: const Text('Discard Changes'),
                                    onPressed: _discardDrafts,
                                  ),
                              ],
                            ),
                            ],
                            if (widget.onAddNewProfile != null) ...[
                              const SizedBox(height: 12),
                              OutlinedButton.icon(
                                key: const ValueKey(
                                  'profile_add_new_profile_btn',
                                ),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: const Color(0xFF15803D),
                                  side: BorderSide(
                                    color: Colors.green.shade400,
                                    width: 1.4,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 11,
                                    horizontal: 14,
                                  ),
                                ),
                                icon: const Icon(
                                  Icons.person_add_alt_1_rounded,
                                  size: 18,
                                ),
                                label: Text(
                                  widget.isStudentOnlyDevice
                                      ? 'Add New Profile (Teacher Code)'
                                      : 'Add New Profile',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                onPressed: () => widget.onAddNewProfile!(),
                              ),
                            ],
                          ],
                        ),
                      ),

                      if (widget.showAccountSyncAndDangerActions) ...[
                        // 3. Google Account & Cloud Sync
                        LiquidGlassContainer(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: EdgeInsets.all(cardPad),
                          borderRadius: 26,
                          blurSigma: 22,
                          opacity: 0.50,
                          tintColor: Colors.white,
                          borderColor: Colors.white.withValues(alpha: 0.90),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _sectionHeader(
                                Icons.cloud_sync_rounded,
                                Colors.teal,
                                'Google Account & Cloud Sync',
                              ),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: _linkedGoogleAccount != 'Not signed in'
                                      ? const Color(0xFFECFDF5)
                                      : const Color(0xFFF8FAFC),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color:
                                        _linkedGoogleAccount != 'Not signed in'
                                            ? const Color(0xFF86EFAC)
                                            : const Color(0xFFCBD5E1),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      _linkedGoogleAccount != 'Not signed in'
                                          ? Icons.verified_user_rounded
                                          : Icons.g_mobiledata_rounded,
                                      color: _linkedGoogleAccount !=
                                              'Not signed in'
                                          ? const Color(0xFF15803D)
                                          : const Color(0xFF475569),
                                      size: 24,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            _linkedGoogleAccount !=
                                                    'Not signed in'
                                                ? 'Google Account Signed In & Confirmed'
                                                : 'Google Account Not Signed In',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w800,
                                              fontSize: 12.5,
                                              color: _linkedGoogleAccount !=
                                                      'Not signed in'
                                                  ? const Color(0xFF166534)
                                                  : const Color(0xFF334155),
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            _linkedGoogleAccount !=
                                                    'Not signed in'
                                                ? _linkedGoogleAccount
                                                : 'Tap "Sign in with Google" to link an authenticated Gmail account.',
                                            style: const TextStyle(
                                              fontSize: 12.5,
                                              color: Color(0xFF1E293B),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                widget.isStudentOnlyDevice
                                    ? (_linkedGoogleAccount != 'Not signed in'
                                        ? 'Lost your Gmail? Only your teacher can unlink this email from your student name in the Windows Teacher Management Center (.exe) — your scores, class, and submissions stay safely saved.'
                                        : 'Link your Google account to save backups. If you ever lose your email later, only your teacher (.exe) can unlink it from your student name while keeping your progress safe.')
                                    : 'Note: Your scores, class, and submissions stay safely saved to your student name even if you unlink — you can link a new Google account anytime.',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF475569),
                                  height: 1.35,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  if (widget.onSignInGoogle != null &&
                                      (!widget.isStudentOnlyDevice ||
                                          _linkedGoogleAccount ==
                                              'Not signed in'))
                                    OutlinedButton.icon(
                                      icon: const Icon(
                                        Icons.account_circle,
                                        size: 18,
                                      ),
                                      label: Text(
                                        _linkedGoogleAccount != 'Not signed in'
                                            ? 'Switch Google Account'
                                            : 'Sign in with Google',
                                      ),
                                      onPressed: () async {
                                        final res =
                                            await widget.onSignInGoogle!();
                                        if (!mounted) return;
                                        setState(() {
                                          if (res.email != null &&
                                              res.email!.isNotEmpty) {
                                            _linkedGoogleAccount = res.email!;
                                            _errorMessage = null;
                                            if (res.photoUrl != null &&
                                                res.photoUrl!
                                                    .trim()
                                                    .isNotEmpty) {
                                              _committedGmailPhotoUrl =
                                                  res.photoUrl!.trim();
                                              _draftGmailPhotoUrl =
                                                  _committedGmailPhotoUrl;
                                            }
                                            if (res.displayName != null &&
                                                res.displayName!
                                                    .trim()
                                                    .isNotEmpty &&
                                                _savedName.isEmpty) {
                                              _savedName =
                                                  res.displayName!.trim();
                                              _nameCtrl.text = _savedName;
                                            }
                                          } else {
                                            _errorMessage = res.error ??
                                                'Google Sign-In did not complete.';
                                          }
                                        });
                                      },
                                    ),
                                  if (!widget.isStudentOnlyDevice &&
                                      _linkedGoogleAccount != 'Not signed in' &&
                                      widget.onSignOutGmail != null)
                                    OutlinedButton.icon(
                                      icon: const Icon(
                                        Icons.link_off_rounded,
                                        size: 18,
                                      ),
                                      label:
                                          const Text('Unlink Google Account'),
                                      onPressed: () async {
                                        await widget.onSignOutGmail!();
                                        if (!mounted) return;
                                        setState(() {
                                          _linkedGoogleAccount =
                                              'Not signed in';
                                          _committedGmailPhotoUrl = '';
                                          _draftGmailPhotoUrl = '';
                                          _errorMessage = null;
                                          _savedMessage =
                                              'Google account unlinked. Your scores, class, and submissions stay safely saved to your student name — you can link a new Google account anytime.';
                                        });
                                      },
                                    ),
                                  if (!widget.isStudentOnlyDevice &&
                                      _teacherSignedIn &&
                                      widget.onLockTeacher != null)
                                    OutlinedButton.icon(
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: Colors.orange.shade800,
                                        side: BorderSide(
                                          color: Colors.orange.shade200,
                                        ),
                                      ),
                                      icon: const Icon(
                                        Icons.lock_outline,
                                        size: 18,
                                      ),
                                      label:
                                          const Text('Lock / Sign Out Teacher'),
                                      onPressed: () async {
                                        await widget.onLockTeacher!();
                                        if (!mounted) return;
                                        setState(() => _teacherSignedIn = false);
                                      },
                                    ),
                                ],
                              ),
                              if (widget.onPublishBackupNow != null ||
                                  widget.onSyncOrRestoreNow != null) ...[
                                const Divider(height: 24),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    if (!widget.isStudentOnlyDevice &&
                                        widget.onPublishBackupNow != null)
                                      FilledButton.icon(
                                        icon: const Icon(Icons.cloud_upload),
                                        label: const Text(
                                          'Publish & Upload Backup',
                                        ),
                                        onPressed: _isSyncBusy
                                            ? null
                                            : () async {
                                                setState(
                                                    () => _isSyncBusy = true);
                                                final msg = await widget
                                                    .onPublishBackupNow!();
                                                if (!mounted) return;
                                                setState(() {
                                                  _isSyncBusy = false;
                                                  _savedMessage = msg;
                                                });
                                              },
                                      ),
                                    if (widget.onSyncOrRestoreNow != null)
                                      FilledButton.tonalIcon(
                                        icon: const Icon(Icons.cloud_download),
                                        label: Text(
                                          widget.isStudentOnlyDevice
                                              ? 'Sync from Teacher PC Now'
                                              : 'Restore Backup from Cloud / Drive',
                                        ),
                                        onPressed: _isSyncBusy
                                            ? null
                                            : () async {
                                                setState(
                                                    () => _isSyncBusy = true);
                                                final msg = await widget
                                                    .onSyncOrRestoreNow!();
                                                if (!mounted) return;
                                                setState(() {
                                                  _isSyncBusy = false;
                                                  _savedMessage = msg;
                                                });
                                              },
                                      ),
                                    if (!widget.isStudentOnlyDevice &&
                                        widget.onExportLocalZip != null)
                                      OutlinedButton.icon(
                                        icon: const Icon(Icons.save_alt),
                                        label: const Text('Export Local .zip'),
                                        onPressed: () async {
                                          final msg =
                                              await widget.onExportLocalZip!();
                                          if (!mounted) return;
                                          setState(() => _savedMessage = msg);
                                        },
                                      ),
                                    if (widget.onRestoreLocalZip != null)
                                      OutlinedButton.icon(
                                        icon: const Icon(Icons.folder_open),
                                        label: const Text('Restore Local .zip'),
                                        onPressed: () async {
                                          final msg =
                                              await widget.onRestoreLocalZip!();
                                          if (!mounted) return;
                                          setState(() => _savedMessage = msg);
                                        },
                                      ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),

                        // 4. Account Removal Actions (Windows Teacher .EXE only)
                        Builder(
                          builder: (_) {
                            final canDeleteMyProfile =
                                !widget.isStudentOnlyDevice &&
                                    _savedName.isNotEmpty &&
                                    widget.onDeleteMyProfile != null;
                            final canDeleteAllProfiles =
                                !widget.isStudentOnlyDevice &&
                                    widget.hasProfilesToDelete &&
                                    widget.onDeleteAllProfiles != null;
                            if (!canDeleteMyProfile && !canDeleteAllProfiles) {
                              return const SizedBox.shrink();
                            }
                            return LiquidGlassContainer(
                              margin: const EdgeInsets.only(bottom: 16),
                              padding: EdgeInsets.all(cardPad),
                              borderRadius: 26,
                              blurSigma: 22,
                              opacity: 0.52,
                              tintColor: const Color(0xFFFEF2F2),
                              borderColor: Colors.red.shade100,
                              child: Wrap(
                                spacing: 10,
                                runSpacing: 8,
                                children: [
                                  if (canDeleteMyProfile)
                                    OutlinedButton.icon(
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: Colors.red.shade700,
                                        side: BorderSide(
                                            color: Colors.red.shade200),
                                      ),
                                      icon: const Icon(
                                        Icons.delete_outline,
                                        size: 18,
                                      ),
                                      label: const Text('Delete My Profile'),
                                      onPressed: () async {
                                        final deleted =
                                            await widget.onDeleteMyProfile!(
                                          _savedName,
                                        );
                                        if (deleted && mounted) {
                                          setState(() {
                                            _savedName = '';
                                            _savedClass = '';
                                            _savedDob = '';
                                          });
                                          Navigator.of(context)
                                              .pop(_buildSummary());
                                        }
                                      },
                                    ),
                                  if (canDeleteAllProfiles)
                                    OutlinedButton.icon(
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: Colors.red.shade700,
                                        side: BorderSide(
                                            color: Colors.red.shade200),
                                      ),
                                      icon: const Icon(
                                        Icons.delete_sweep_outlined,
                                        size: 18,
                                      ),
                                      label: const Text('Delete All Accounts'),
                                      onPressed: () async {
                                        final deleted = await widget
                                            .onDeleteAllProfiles!();
                                        if (deleted && mounted) {
                                          setState(() {
                                            _savedName = '';
                                            _savedClass = '';
                                            _savedDob = '';
                                          });
                                          Navigator.of(context)
                                              .pop(_buildSummary());
                                        }
                                      },
                                    ),
                                ],
                              ),
                            );
                          },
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
      ),
    );
  }
}

class _ApexRingGaugePainter extends CustomPainter {
  final double progress;
  final Color accentColor;

  const _ApexRingGaugePainter({
    required this.progress,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = (math.min(size.width, size.height) / 2) - 2;
    final innerRadius = outerRadius - 6;

    // Subtle dark circular fill
    final fillPaint = Paint()
      ..color = const Color(0xFF0B101C).withValues(alpha: 0.72)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, outerRadius, fillPaint);

    // Outer thin steel ring
    final outerPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.42)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    canvas.drawCircle(center, outerRadius, outerPaint);

    // Inner track ring
    final trackPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.14)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6;
    canvas.drawCircle(center, innerRadius, trackPaint);

    // Active progress arc
    final arcPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: innerRadius),
      -math.pi / 2,
      2 * math.pi * progress.clamp(0.05, 1.0),
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ApexRingGaugePainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.accentColor != accentColor;
}

class _ApexPedestalPainter extends CustomPainter {
  final Color glowColor;

  const _ApexPedestalPainter({required this.glowColor});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(2, 4, size.width - 4, size.height - 8);
    // Soft radial hologram floor glow
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          glowColor.withValues(alpha: 0.45),
          glowColor.withValues(alpha: 0.12),
          Colors.transparent,
        ],
      ).createShader(rect);
    canvas.drawOval(rect, glowPaint);

    // Outer technical pedestal ring
    final outerRing = Paint()
      ..color = Colors.white.withValues(alpha: 0.32)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    canvas.drawOval(rect, outerRing);

    // Inner bright golden holographic ring
    final innerRect = rect.deflate(6);
    final innerRing = Paint()
      ..color = glowColor.withValues(alpha: 0.88)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4;
    canvas.drawOval(innerRect, innerRing);
  }

  @override
  bool shouldRepaint(covariant _ApexPedestalPainter oldDelegate) =>
      oldDelegate.glowColor != glowColor;
}

class StudentAvatarSkin {
  final String id;
  final String name;
  final String subtitle;
  final String assetPath;
  final int requiredLevel;
  final bool proOnly;
  final Color accent;

  const StudentAvatarSkin({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.assetPath,
    required this.requiredLevel,
    required this.proOnly,
    required this.accent,
  });
}

const List<StudentAvatarSkin> kStudentAvatarSkins = [
  StudentAvatarSkin(
    id: 'uniform_boy',
    name: 'School Uniform (Boy)',
    subtitle: 'Free Lv 1 Default — Authentic Cambodian Grade 11 uniform.',
    assetPath: 'assets/avatars/avatar_uniform_boy.jpg',
    requiredLevel: 1,
    proOnly: false,
    accent: Color(0xFF38BDF8),
  ),
  StudentAvatarSkin(
    id: 'uniform_girl',
    name: 'School Uniform (Girl)',
    subtitle: 'Free Lv 1 Default — Auto-default Cambodian Grade 11 uniform.',
    assetPath: 'assets/avatars/avatar_uniform_girl.jpg',
    requiredLevel: 1,
    proOnly: false,
    accent: Color(0xFF38BDF8),
  ),
  StudentAvatarSkin(
    id: 'bakan_boy_short',
    name: 'Bakan Uniform • Boy (Short)',
    subtitle: 'Free Lv 1 — Authentic Bakan High School short-sleeve red-stripe uniform.',
    assetPath: 'assets/avatars/avatar_bakan_boy_short.jpg',
    requiredLevel: 1,
    proOnly: false,
    accent: Color(0xFFEF4444),
  ),
  StudentAvatarSkin(
    id: 'bakan_girl_short',
    name: 'Bakan Uniform • Girl (Short)',
    subtitle: 'Free Lv 1 — Authentic Bakan High School short-sleeve sailor uniform.',
    assetPath: 'assets/avatars/avatar_bakan_girl_short.jpg',
    requiredLevel: 1,
    proOnly: false,
    accent: Color(0xFFEF4444),
  ),
  StudentAvatarSkin(
    id: 'bakan_boy_long',
    name: 'Bakan Uniform • Boy (Long)',
    subtitle: 'Free Lv 1 — Authentic Bakan High School long-sleeve red-stripe uniform.',
    assetPath: 'assets/avatars/avatar_bakan_boy_long.jpg',
    requiredLevel: 1,
    proOnly: false,
    accent: Color(0xFFDC2626),
  ),
  StudentAvatarSkin(
    id: 'bakan_girl_long',
    name: 'Bakan Uniform • Girl (Long)',
    subtitle: 'Free Lv 1 — Authentic Bakan High School long-sleeve sailor uniform.',
    assetPath: 'assets/avatars/avatar_bakan_girl_long.jpg',
    requiredLevel: 1,
    proOnly: false,
    accent: Color(0xFFDC2626),
  ),
  StudentAvatarSkin(
    id: 'varsity_boy',
    name: 'Varsity Uniform (Boy)',
    subtitle: 'Free Lv 3 Level-Up — School sports varsity jacket & sneakers.',
    assetPath: 'assets/avatars/avatar_varsity_boy.jpg',
    requiredLevel: 3,
    proOnly: false,
    accent: Color(0xFF60A5FA),
  ),
  StudentAvatarSkin(
    id: 'honor_girl',
    name: 'Honor Blazer (Girl)',
    subtitle: 'Free Lv 5 Level-Up — Elite navy-and-gold school blazer.',
    assetPath: 'assets/avatars/avatar_honor_girl.jpg',
    requiredLevel: 5,
    proOnly: false,
    accent: Color(0xFFA78BFA),
  ),
  StudentAvatarSkin(
    id: 'rookie_boy',
    name: 'Rookie Jacket (Boy)',
    subtitle: 'Free Lv 1 Starter — Modern street-tech student jacket.',
    assetPath: 'assets/avatars/avatar_lv1_rookie_boy.jpg',
    requiredLevel: 1,
    proOnly: false,
    accent: Color(0xFF0EA5E9),
  ),
  StudentAvatarSkin(
    id: 'rookie_girl',
    name: 'Rookie Jacket (Girl)',
    subtitle: 'Free Lv 1 Starter — Modern street-tech student jacket.',
    assetPath: 'assets/avatars/avatar_lv1_rookie_girl.jpg',
    requiredLevel: 1,
    proOnly: false,
    accent: Color(0xFF0EA5E9),
  ),
  StudentAvatarSkin(
    id: 'gold_champion',
    name: 'Gold Champion',
    subtitle: 'Free Lv 10 Level-Up — Obsidian & gold champion armor.',
    assetPath: 'assets/avatars/avatar_lv10_gold_girl.jpg',
    requiredLevel: 10,
    proOnly: false,
    accent: Color(0xFFF59E0B),
  ),
  StudentAvatarSkin(
    id: 'pro_cambodian_king',
    name: 'Cambodian King',
    subtitle: 'Pro Exclusive — Angkor Royal Warrior in golden Khmer mokot crown.',
    assetPath: 'assets/avatars/avatar_pro_cambodian_king.jpg',
    requiredLevel: 1,
    proOnly: true,
    accent: Color(0xFFFACC15),
  ),
  StudentAvatarSkin(
    id: 'pro_cambodian_queen',
    name: 'Cambodian Queen',
    subtitle: 'Pro Exclusive — Angkor Warrior Queen in golden Khmer mokot crown.',
    assetPath: 'assets/avatars/avatar_pro_cambodian_queen.jpg',
    requiredLevel: 1,
    proOnly: true,
    accent: Color(0xFFFACC15),
  ),
  StudentAvatarSkin(
    id: 'pro_web_hero',
    name: 'Crimson Web-Tech',
    subtitle: 'Pro Exclusive — Athletic crimson & midnight cyber-web suit.',
    assetPath: 'assets/avatars/avatar_pro_web_hero.jpg',
    requiredLevel: 1,
    proOnly: true,
    accent: Color(0xFFEF4444),
  ),
];

/// Persistent Student Avatar customization model (Face, Accessories, Body, Framing & Aura).
class AvatarCustomization {
  static const Set<String> validFaceTones = {
    'natural',
    'warm_sun',
    'golden_studio',
    'fair_crisp',
    'cool_cyber',
    'royal_khmer',
  };
  static const Set<String> validFaceAccessories = {
    'none',
    'gold_glasses',
    'dark_shades',
    'cyber_visor',
    'royal_monocle',
    'star_blush',
  };
  static const Set<String> validHeadgears = {
    'none',
    'royal_crown',
    'khmer_halo',
    'scholar_cap',
    'pro_headset',
    'diamond_tiara',
  };
  static const Set<String> validCameraFramings = {
    'full_body',
    'hero_medium',
    'face_closeup',
  };
  static const Set<String> validAuraColors = {
    'auto',
    'gold',
    'cyan',
    'emerald',
    'fire',
    'amethyst',
    'crimson',
  };
  static const Set<String> validAuraStyles = {
    'sparks',
    'embers',
    'halo_rings',
    'clean',
  };
  static const Set<String> validFrameStyles = {
    'auto',
    'gold_24k',
    'neon_cyan',
    'royal_crimson',
    'platinum',
  };
  static const Set<String> validBagStyles = {
    'none',
    'campus_classic',
    'street_swoosh',
    'pro_lv_monogram',
    'pro_3stripe_sport',
    'pro_royal_stripe',
  };

  final String faceTone;
  final String faceAccessory;
  final String headgear;
  final double accessoryOffsetY;
  final double headgearOffsetY;
  final double bodyWidthScale;
  final double bodyHeightScale;
  final String cameraFraming;
  final double cameraShiftY;
  final String auraColorKey;
  final String auraStyle;
  final String frameStyle;
  final String bagStyle;
  final String customFaceBase64;
  final double faceOverlayScale;
  final double faceOverlayOffsetY;

  const AvatarCustomization({
    this.faceTone = 'natural',
    this.faceAccessory = 'none',
    this.headgear = 'none',
    this.accessoryOffsetY = 0.0,
    this.headgearOffsetY = 0.0,
    this.bodyWidthScale = 1.0,
    this.bodyHeightScale = 1.0,
    this.cameraFraming = 'full_body',
    this.cameraShiftY = 0.0,
    this.auraColorKey = 'auto',
    this.auraStyle = 'sparks',
    this.frameStyle = 'auto',
    this.bagStyle = 'none',
    this.customFaceBase64 = '',
    this.faceOverlayScale = 1.0,
    this.faceOverlayOffsetY = 0.0,
  });

  AvatarCustomization copyWith({
    String? faceTone,
    String? faceAccessory,
    String? headgear,
    double? accessoryOffsetY,
    double? headgearOffsetY,
    double? bodyWidthScale,
    double? bodyHeightScale,
    String? cameraFraming,
    double? cameraShiftY,
    String? auraColorKey,
    String? auraStyle,
    String? frameStyle,
    String? bagStyle,
    String? customFaceBase64,
    double? faceOverlayScale,
    double? faceOverlayOffsetY,
  }) {
    return AvatarCustomization(
      faceTone: faceTone ?? this.faceTone,
      faceAccessory: faceAccessory ?? this.faceAccessory,
      headgear: headgear ?? this.headgear,
      accessoryOffsetY:
          (accessoryOffsetY ?? this.accessoryOffsetY).clamp(-0.18, 0.18),
      headgearOffsetY:
          (headgearOffsetY ?? this.headgearOffsetY).clamp(-0.18, 0.18),
      bodyWidthScale:
          (bodyWidthScale ?? this.bodyWidthScale).clamp(0.86, 1.14),
      bodyHeightScale:
          (bodyHeightScale ?? this.bodyHeightScale).clamp(0.90, 1.12),
      cameraFraming: cameraFraming ?? this.cameraFraming,
      cameraShiftY: (cameraShiftY ?? this.cameraShiftY).clamp(-0.20, 0.20),
      auraColorKey: auraColorKey ?? this.auraColorKey,
      auraStyle: auraStyle ?? this.auraStyle,
      frameStyle: frameStyle ?? this.frameStyle,
      bagStyle: bagStyle ?? this.bagStyle,
      customFaceBase64: customFaceBase64 ?? this.customFaceBase64,
      faceOverlayScale:
          (faceOverlayScale ?? this.faceOverlayScale).clamp(0.75, 1.35),
      faceOverlayOffsetY:
          (faceOverlayOffsetY ?? this.faceOverlayOffsetY).clamp(-0.15, 0.15),
    );
  }

  Map<String, dynamic> toJson() => {
        'faceTone': faceTone,
        'faceAccessory': faceAccessory,
        'headgear': 'none',
        'accessoryOffsetY': accessoryOffsetY,
        'headgearOffsetY': headgearOffsetY,
        'bodyWidthScale': bodyWidthScale,
        'bodyHeightScale': bodyHeightScale,
        'cameraFraming': cameraFraming,
        'cameraShiftY': cameraShiftY,
        'auraColorKey': auraColorKey,
        'auraStyle': auraStyle,
        'frameStyle': frameStyle,
        'bagStyle': bagStyle,
        'customFaceBase64': customFaceBase64,
        'faceOverlayScale': faceOverlayScale,
        'faceOverlayOffsetY': faceOverlayOffsetY,
      };

  static double _parseClampedDouble(
    dynamic raw,
    double fallback,
    double min,
    double max,
  ) {
    final parsed = raw is num
        ? raw.toDouble()
        : (raw is String ? double.tryParse(raw.trim()) : null);
    if (parsed == null || !parsed.isFinite) return fallback;
    return parsed.clamp(min, max).toDouble();
  }

  static String _parseEnumKey(
    dynamic raw,
    Set<String> allowed,
    String fallback,
  ) {
    final key = (raw is String ? raw.trim() : '');
    return allowed.contains(key) ? key : fallback;
  }

  factory AvatarCustomization.fromJson(Map<String, dynamic> json) {
    return AvatarCustomization(
      faceTone: _parseEnumKey(json['faceTone'], validFaceTones, 'natural'),
      faceAccessory: _parseEnumKey(
        json['faceAccessory'],
        validFaceAccessories,
        'none',
      ),
      headgear: _parseEnumKey(json['headgear'], validHeadgears, 'none'),
      accessoryOffsetY: _parseClampedDouble(
        json['accessoryOffsetY'],
        0.0,
        -0.18,
        0.18,
      ),
      headgearOffsetY: _parseClampedDouble(
        json['headgearOffsetY'],
        0.0,
        -0.18,
        0.18,
      ),
      bodyWidthScale: _parseClampedDouble(
        json['bodyWidthScale'],
        1.0,
        0.86,
        1.14,
      ),
      bodyHeightScale: _parseClampedDouble(
        json['bodyHeightScale'],
        1.0,
        0.90,
        1.12,
      ),
      cameraFraming: _parseEnumKey(
        json['cameraFraming'],
        validCameraFramings,
        'full_body',
      ),
      cameraShiftY: _parseClampedDouble(
        json['cameraShiftY'],
        0.0,
        -0.20,
        0.20,
      ),
      auraColorKey: _parseEnumKey(
        json['auraColorKey'],
        validAuraColors,
        'auto',
      ),
      auraStyle: _parseEnumKey(json['auraStyle'], validAuraStyles, 'sparks'),
      frameStyle: _parseEnumKey(json['frameStyle'], validFrameStyles, 'auto'),
      bagStyle: _parseEnumKey(json['bagStyle'], validBagStyles, 'none'),
      customFaceBase64:
          json['customFaceBase64'] is String ? (json['customFaceBase64'] as String).trim() : '',
      faceOverlayScale: _parseClampedDouble(
        json['faceOverlayScale'],
        1.0,
        0.75,
        1.35,
      ),
      faceOverlayOffsetY: _parseClampedDouble(
        json['faceOverlayOffsetY'],
        0.0,
        -0.15,
        0.15,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AvatarCustomization &&
        other.faceTone == faceTone &&
        other.faceAccessory == faceAccessory &&
        other.headgear == headgear &&
        other.accessoryOffsetY == accessoryOffsetY &&
        other.headgearOffsetY == headgearOffsetY &&
        other.bodyWidthScale == bodyWidthScale &&
        other.bodyHeightScale == bodyHeightScale &&
        other.cameraFraming == cameraFraming &&
        other.cameraShiftY == cameraShiftY &&
        other.auraColorKey == auraColorKey &&
        other.auraStyle == auraStyle &&
        other.frameStyle == frameStyle &&
        other.bagStyle == bagStyle &&
        other.customFaceBase64 == customFaceBase64 &&
        other.faceOverlayScale == faceOverlayScale &&
        other.faceOverlayOffsetY == faceOverlayOffsetY;
  }

  @override
  int get hashCode => Object.hash(
        faceTone,
        faceAccessory,
        headgear,
        accessoryOffsetY,
        headgearOffsetY,
        bodyWidthScale,
        bodyHeightScale,
        cameraFraming,
        cameraShiftY,
        auraColorKey,
        auraStyle,
        frameStyle,
        bagStyle,
        customFaceBase64,
        faceOverlayScale,
        faceOverlayOffsetY,
      );
}

final ValueNotifier<AvatarCustomization> kActiveStudentAvatarCustomization =
    ValueNotifier<AvatarCustomization>(const AvatarCustomization());

Color resolveAvatarAuraColor(AvatarCustomization c, Color fallback) {
  switch (c.auraColorKey) {
    case 'gold':
      return const Color(0xFFFACC15);
    case 'cyan':
      return const Color(0xFF38BDF8);
    case 'emerald':
      return const Color(0xFF10B981);
    case 'fire':
      return const Color(0xFFF97316);
    case 'amethyst':
      return const Color(0xFFA855F7);
    case 'crimson':
      return const Color(0xFFEF4444);
    case 'auto':
    default:
      return fallback;
  }
}

Color resolveAvatarFrameColor(AvatarCustomization c, Color fallback) {
  switch (c.frameStyle) {
    case 'gold_24k':
      return const Color(0xFFFACC15);
    case 'neon_cyan':
      return const Color(0xFF22D3EE);
    case 'royal_crimson':
      return const Color(0xFFEF4444);
    case 'platinum':
      return const Color(0xFFE2E8F0);
    case 'auto':
    default:
      return fallback;
  }
}

ColorFilter? resolveAvatarFaceToneFilter(String faceTone) {
  switch (faceTone) {
    case 'warm_sun':
      return const ColorFilter.matrix(<double>[
        1.08, 0.04, 0.00, 0, 8,
        0.02, 1.03, 0.00, 0, 3,
        0.00, 0.00, 0.90, 0, -6,
        0.00, 0.00, 0.00, 1, 0,
      ]);
    case 'golden_studio':
      return const ColorFilter.matrix(<double>[
        1.14, 0.06, -0.02, 0, 7,
        0.03, 1.06, -0.02, 0, 2,
        -0.02, 0.00, 0.84, 0, -8,
        0.00, 0.00, 0.00, 1, 0,
      ]);
    case 'fair_crisp':
      return const ColorFilter.matrix(<double>[
        1.08, 0.01, 0.02, 0, 14,
        0.01, 1.08, 0.02, 0, 14,
        0.02, 0.02, 1.10, 0, 16,
        0.00, 0.00, 0.00, 1, 0,
      ]);
    case 'cool_cyber':
      return const ColorFilter.matrix(<double>[
        0.88, 0.00, 0.06, 0, -6,
        0.02, 1.04, 0.08, 0, 4,
        0.05, 0.08, 1.18, 0, 14,
        0.00, 0.00, 0.00, 1, 0,
      ]);
    case 'royal_khmer':
      return const ColorFilter.matrix(<double>[
        1.16, 0.04, -0.02, 0, 6,
        0.02, 0.98, -0.03, 0, -2,
        -0.03, -0.02, 0.80, 0, -10,
        0.00, 0.00, 0.00, 1, 0,
      ]);
    case 'natural':
    default:
      return null;
  }
}

/// Living animated standing Avatar container used in Student Avatar Showcase,
/// Isolated Avatar Room, Customize Studio & PvP VS Screen!
class LivingAvatarMotionView extends StatefulWidget {
  final String assetPath;
  final Color accent;
  final bool animate;
  final AvatarCustomization? customizationOverride;

  const LivingAvatarMotionView({
    super.key,
    required this.assetPath,
    required this.accent,
    this.animate = true,
    this.customizationOverride,
  });

  @override
  State<LivingAvatarMotionView> createState() => _LivingAvatarMotionViewState();
}

class _LivingAvatarMotionViewState extends State<LivingAvatarMotionView>
    with SingleTickerProviderStateMixin {
  static const double _kAvatarCanvasW = 768.0;
  static const double _kAvatarCanvasH = 1376.0;

  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3400),
    );
    if (widget.animate) _ctrl.repeat();
  }

  @override
  void didUpdateWidget(covariant LivingAvatarMotionView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate != oldWidget.animate) {
      if (widget.animate) {
        _ctrl.repeat();
      } else {
        _ctrl.stop();
      }
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AvatarCustomization>(
      valueListenable: kActiveStudentAvatarCustomization,
      builder: (context, activeCustom, _) {
        final custom = widget.customizationOverride ?? activeCustom;
        final resolvedAuraColor = resolveAvatarAuraColor(custom, widget.accent);
        final faceToneFilter = resolveAvatarFaceToneFilter(custom.faceTone);

        final double framingZoom;
        final double baseFocusY;
        switch (custom.cameraFraming) {
          case 'face_closeup':
            framingZoom = 2.30;
            baseFocusY = 0.195;
            break;
          case 'hero_medium':
            framingZoom = 1.45;
            baseFocusY = 0.285;
            break;
          case 'full_body':
          default:
            framingZoom = 1.02;
            baseFocusY = 0.455;
            break;
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final vw = constraints.maxWidth.isFinite && constraints.maxWidth > 0
                ? constraints.maxWidth
                : 320.0;
            final vh =
                constraints.maxHeight.isFinite && constraints.maxHeight > 0
                    ? constraints.maxHeight
                    : 480.0;

            final baseScale = math.max(
              vw / _kAvatarCanvasW,
              vh / _kAvatarCanvasH,
            );

            return ClipRect(
              child: AnimatedBuilder(
                animation: _ctrl,
                builder: (context, _) {
                  final t = widget.animate ? _ctrl.value : 0.0;
                  final breath = math.sin(t * 2 * math.pi);
                  final breathScale = 1.0 + (breath * 0.016);
                  final dy = breath * -3.5;

                  final rawSx = baseScale *
                      framingZoom *
                      custom.bodyWidthScale *
                      breathScale;
                  final rawSy = baseScale *
                      framingZoom *
                      custom.bodyHeightScale *
                      breathScale;

                  // Keep full edge-to-edge bleed with zero side/top bars while
                  // preserving the exact bodyWidthScale / bodyHeightScale ratio.
                  final minSx = (vw + 8.0) / _kAvatarCanvasW;
                  final minSy = (vh + 14.0) / _kAvatarCanvasH;
                  final coverGuard = math.max(
                    1.0,
                    math.max(minSx / rawSx, minSy / rawSy),
                  );
                  final sx = rawSx * coverGuard;
                  final sy = rawSy * coverGuard;

                  final rw = _kAvatarCanvasW * sx;
                  final rh = _kAvatarCanvasH * sy;
                  final effectiveFocusY =
                      (baseFocusY + custom.cameraShiftY * 0.65)
                          .clamp(0.08, 0.90);
                  final anchorScreenY = custom.cameraFraming == 'face_closeup'
                      ? vh * 0.47
                      : vh * 0.50;
                  final rawTop = anchorScreenY - effectiveFocusY * rh + dy;
                  final minTop = math.min(0.0, vh - rh);
                  final top = rawTop.clamp(minTop, 0.0);
                  final left = (vw - rw) * 0.5;

                  Widget baseAvatarImage = Image.asset(
                    widget.assetPath,
                    fit: BoxFit.fill,
                    filterQuality: FilterQuality.high,
                  );
                  if (faceToneFilter != null) {
                    baseAvatarImage = ColorFiltered(
                      colorFilter: faceToneFilter,
                      child: baseAvatarImage,
                    );
                  }

                  final hasAccessoryOverlay =
                      custom.faceAccessory != 'none' ||
                          custom.bagStyle != 'none';
                  Uint8List? customFaceBytes;
                  if (custom.customFaceBase64.isNotEmpty) {
                    try {
                      customFaceBytes = base64Decode(custom.customFaceBase64);
                    } catch (_) {}
                  }
                  final faceBoxW = rw * 0.145 * custom.faceOverlayScale;
                  final faceBoxH = rh * 0.108 * custom.faceOverlayScale;
                  final faceCenterY =
                      rh * (0.205 + custom.faceOverlayOffsetY * 0.28);

                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      Positioned(
                        left: left,
                        top: top,
                        width: rw,
                        height: rh,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            baseAvatarImage,
                            if (customFaceBytes != null &&
                                customFaceBytes.isNotEmpty)
                              Positioned(
                                left: (rw - faceBoxW) * 0.5,
                                top: faceCenterY - faceBoxH * 0.5,
                                width: faceBoxW,
                                height: faceBoxH,
                                child: IgnorePointer(
                                  child: ShaderMask(
                                    blendMode: BlendMode.dstIn,
                                    shaderCallback: (bounds) =>
                                        const RadialGradient(
                                      center: Alignment.center,
                                      radius: 0.50,
                                      colors: [
                                        Colors.white,
                                        Colors.white,
                                        Colors.transparent,
                                      ],
                                      stops: [0.0, 0.72, 1.0],
                                    ).createShader(bounds),
                                    child: ClipOval(
                                      child: faceToneFilter != null
                                          ? ColorFiltered(
                                              colorFilter: faceToneFilter,
                                              child: Image.memory(
                                                customFaceBytes,
                                                fit: BoxFit.cover,
                                                gaplessPlayback: true,
                                              ),
                                            )
                                          : Image.memory(
                                              customFaceBytes,
                                              fit: BoxFit.cover,
                                              gaplessPlayback: true,
                                            ),
                                    ),
                                  ),
                                ),
                              ),
                            if (hasAccessoryOverlay)
                              IgnorePointer(
                                child: CustomPaint(
                                  painter: _AvatarAccessoriesPainter(
                                    customization: custom,
                                    auraColor: resolvedAuraColor,
                                    t: t,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (widget.animate)
                        IgnorePointer(
                          child: CustomPaint(
                            painter: _LivingPedestalParticlesPainter(
                              t: t,
                              color: resolvedAuraColor,
                              auraStyle: custom.auraStyle,
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}

/// Custom-painted sculpted face accessories & headgear anchored directly in the
/// avatar portrait coordinate space so they stay locked during zoom & body scaling.
class _AvatarAccessoriesPainter extends CustomPainter {
  final AvatarCustomization customization;
  final Color auraColor;
  final double t;

  const _AvatarAccessoriesPainter({
    required this.customization,
    required this.auraColor,
    required this.t,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width * 0.50;
    final faceW = size.width * 0.156;
    final eyeY = size.height * (0.185 + customization.accessoryOffsetY * 0.45);
    final headY = size.height * (0.132 + customization.headgearOffsetY * 0.45);

    switch (customization.faceAccessory) {
      case 'gold_glasses':
        _drawGoldGlasses(canvas, cx, eyeY, faceW);
        break;
      case 'dark_shades':
        _drawDarkShades(canvas, cx, eyeY, faceW);
        break;
      case 'cyber_visor':
        _drawCyberVisor(canvas, cx, eyeY, faceW);
        break;
      case 'royal_monocle':
        _drawRoyalMonocle(canvas, cx, eyeY, faceW);
        break;
      case 'star_blush':
        _drawStarBlush(canvas, cx, eyeY, faceW);
        break;
      default:
        break;
    }

    // Headgear & crowns removed per user preference; keep clean head silhouette.
    if (customization.bagStyle != 'none') {
      _drawEquippedBag(canvas, size, customization.bagStyle);
    }
  }

  void _drawEquippedBag(Canvas canvas, Size size, String bagStyle) {
    final w = size.width;
    final h = size.height;
    final cx = w * 0.5;
    final strapW = w * 0.056;
    final shoulderY = h * 0.43;
    final hipY = h * 0.80;

    // Color & trim palette per brand-inspired bag
    Color primary;
    Color secondary;
    Color buckle;
    bool drawThreeStripes = false;
    bool drawMonogram = false;
    bool drawWebStripe = false;
    bool drawSwooshCurve = false;

    switch (bagStyle) {
      case 'campus_classic':
        primary = const Color(0xFF1E3A5F);
        secondary = const Color(0xFF0F172A);
        buckle = const Color(0xFFCBD5E1);
        break;
      case 'street_swoosh':
        primary = const Color(0xFF111827);
        secondary = const Color(0xFF334155);
        buckle = const Color(0xFFF8FAFC);
        drawSwooshCurve = true;
        break;
      case 'pro_lv_monogram':
        primary = const Color(0xFF4A2C1D);
        secondary = const Color(0xFF2B170E);
        buckle = const Color(0xFFFACC15);
        drawMonogram = true;
        break;
      case 'pro_3stripe_sport':
        primary = const Color(0xFF0B0F19);
        secondary = const Color(0xFF1F2937);
        buckle = const Color(0xFFE2E8F0);
        drawThreeStripes = true;
        break;
      case 'pro_royal_stripe':
        primary = const Color(0xFF14532D);
        secondary = const Color(0xFF991B1B);
        buckle = const Color(0xFFFACC15);
        drawWebStripe = true;
        break;
      default:
        return;
    }

    void drawStrap(bool isLeft) {
      final dir = isLeft ? -1.0 : 1.0;
      final topX = cx + dir * w * 0.145;
      final midX = cx + dir * w * 0.185;
      final botX = cx + dir * w * 0.215;

      final strapPath = Path()
        ..moveTo(topX - strapW * 0.45, shoulderY)
        ..quadraticBezierTo(
          midX - strapW * 0.48,
          (shoulderY + hipY) * 0.48,
          botX - strapW * 0.42,
          hipY,
        )
        ..lineTo(botX + strapW * 0.42, hipY)
        ..quadraticBezierTo(
          midX + strapW * 0.48,
          (shoulderY + hipY) * 0.48,
          topX + strapW * 0.45,
          shoulderY,
        )
        ..close();

      // Drop shadow for natural clothing depth
      canvas.drawPath(
        strapPath.shift(const Offset(0, 3)),
        Paint()
          ..color = Colors.black.withValues(alpha: 0.42)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
      );
      canvas.drawPath(
        strapPath,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [secondary, primary, secondary],
          ).createShader(strapPath.getBounds()),
      );

      // Edge stitching highlight
      canvas.drawPath(
        strapPath,
        Paint()
          ..color = buckle.withValues(alpha: 0.48)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.1,
      );

      // Distinctive bag signature detail along each strap
      if (drawWebStripe) {
        final centerLine = Path()
          ..moveTo(topX, shoulderY + 4)
          ..quadraticBezierTo(midX, (shoulderY + hipY) * 0.48, botX, hipY - 4);
        canvas.drawPath(
          centerLine,
          Paint()
            ..color = const Color(0xFFDC2626)
            ..style = PaintingStyle.stroke
            ..strokeWidth = strapW * 0.34,
        );
      } else if (drawThreeStripes) {
        for (int s = -1; s <= 1; s++) {
          final dx = s * strapW * 0.20;
          final stripe = Path()
            ..moveTo(topX + dx, shoulderY + 6)
            ..quadraticBezierTo(
              midX + dx,
              (shoulderY + hipY) * 0.48,
              botX + dx,
              hipY - 6,
            );
          canvas.drawPath(
            stripe,
            Paint()
              ..color = Colors.white.withValues(alpha: 0.92)
              ..style = PaintingStyle.stroke
              ..strokeWidth = strapW * 0.11,
          );
        }
      } else if (drawMonogram) {
        final goldPaint = Paint()
          ..color = const Color(0xFFFDE047).withValues(alpha: 0.85)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.25;
        for (int i = 0; i < 6; i++) {
          final f = 0.12 + i * 0.15;
          final px = topX + (botX - topX) * f + dir * math.sin(f * math.pi) * 6;
          final py = shoulderY + (hipY - shoulderY) * f;
          final r = strapW * 0.18;
          final diamond = Path()
            ..moveTo(px, py - r)
            ..lineTo(px + r, py)
            ..lineTo(px, py + r)
            ..lineTo(px - r, py)
            ..close();
          canvas.drawPath(diamond, goldPaint);
        }
      } else if (drawSwooshCurve) {
        final px = (topX + midX) * 0.5;
        final py = shoulderY + (hipY - shoulderY) * 0.34;
        final swoosh = Path()
          ..moveTo(px - strapW * 0.28, py - 2)
          ..quadraticBezierTo(px, py + 7, px + strapW * 0.32, py - 5);
        canvas.drawPath(
          swoosh,
          Paint()
            ..color = Colors.white.withValues(alpha: 0.92)
            ..style = PaintingStyle.stroke
            ..strokeCap = StrokeCap.round
            ..strokeWidth = 2.0,
        );
      }

      // Metallic adjuster buckle near lower chest
      final buckleRect = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(
            topX + (botX - topX) * 0.62 + dir * 4,
            shoulderY + (hipY - shoulderY) * 0.62,
          ),
          width: strapW * 1.12,
          height: strapW * 0.44,
        ),
        const Radius.circular(3),
      );
      canvas.drawRRect(
        buckleRect,
        Paint()..color = buckle,
      );
      canvas.drawRRect(
        buckleRect.deflate(2.2),
        Paint()..color = primary,
      );
    }

    drawStrap(true);
    drawStrap(false);
  }

  void _drawGoldGlasses(Canvas canvas, double cx, double eyeY, double fw) {
    final lensW = fw * 0.37;
    final lensH = fw * 0.245;
    final lensOffsetX = fw * 0.235;
    final leftRect = Rect.fromCenter(
      center: Offset(cx - lensOffsetX, eyeY),
      width: lensW,
      height: lensH,
    );
    final rightRect = Rect.fromCenter(
      center: Offset(cx + lensOffsetX, eyeY),
      width: lensW,
      height: lensH,
    );
    final radius = Radius.circular(fw * 0.075);
    final leftR = RRect.fromRectAndRadius(leftRect, radius);
    final rightR = RRect.fromRectAndRadius(rightRect, radius);

    // Subtle soft drop shadow under frames
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.30)
      ..style = PaintingStyle.stroke
      ..strokeWidth = fw * 0.032
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.2);
    canvas.drawRRect(leftR.shift(Offset(0, fw * 0.018)), shadowPaint);
    canvas.drawRRect(rightR.shift(Offset(0, fw * 0.018)), shadowPaint);

    // Subtle clear optical lens tint + specular gleam
    final glassFill = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: 0.22),
          const Color(0xFFBAE6FD).withValues(alpha: 0.07),
          Colors.white.withValues(alpha: 0.14),
        ],
      ).createShader(Rect.fromCenter(
        center: Offset(cx, eyeY),
        width: fw,
        height: lensH,
      ));
    canvas.drawRRect(leftR, glassFill);
    canvas.drawRRect(rightR, glassFill);

    // Specular reflection streaks
    final glintPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.42)
      ..strokeWidth = fw * 0.022
      ..strokeCap = StrokeCap.round;
    for (final rect in [leftRect, rightRect]) {
      canvas.drawLine(
        Offset(rect.left + rect.width * 0.20, rect.top + rect.height * 0.24),
        Offset(rect.left + rect.width * 0.42, rect.top + rect.height * 0.12),
        glintPaint,
      );
    }

    // Sculpted 24k metallic gold rim
    final goldBounds = Rect.fromCenter(
      center: Offset(cx, eyeY),
      width: fw * 1.05,
      height: lensH * 1.4,
    );
    final goldStroke = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFFEF08A),
          Color(0xFFF59E0B),
          Color(0xFFB45309),
          Color(0xFFFDE047),
        ],
      ).createShader(goldBounds)
      ..style = PaintingStyle.stroke
      ..strokeWidth = fw * 0.032
      ..strokeCap = StrokeCap.round;

    canvas.drawRRect(leftR, goldStroke);
    canvas.drawRRect(rightR, goldStroke);

    // Curved nose bridge
    final bridgePath = Path()
      ..moveTo(leftRect.right, eyeY - lensH * 0.08)
      ..quadraticBezierTo(cx, eyeY - lensH * 0.26, rightRect.left, eyeY - lensH * 0.08);
    canvas.drawPath(bridgePath, goldStroke);

    // Temple arms extending toward ears
    canvas.drawLine(
      Offset(leftRect.left, eyeY - lensH * 0.15),
      Offset(cx - fw * 0.51, eyeY - lensH * 0.20),
      goldStroke,
    );
    canvas.drawLine(
      Offset(rightRect.right, eyeY - lensH * 0.15),
      Offset(cx + fw * 0.51, eyeY - lensH * 0.20),
      goldStroke,
    );
  }

  void _drawDarkShades(Canvas canvas, double cx, double eyeY, double fw) {
    final lensW = fw * 0.405;
    final lensH = fw * 0.265;
    final offsetX = fw * 0.24;

    Path buildLensPath(double sign) {
      final lx = cx + sign * offsetX;
      final outer = lx + sign * (lensW * 0.50);
      final inner = lx - sign * (lensW * 0.50);
      final top = eyeY - lensH * 0.46;
      final bot = eyeY + lensH * 0.54;
      final p = Path()
        ..moveTo(inner, top + lensH * 0.08)
        ..quadraticBezierTo(lx, top - lensH * 0.08, outer, top + lensH * 0.04)
        ..quadraticBezierTo(outer + sign * fw * 0.015, eyeY + lensH * 0.18, outer - sign * lensW * 0.16, bot)
        ..quadraticBezierTo(lx, bot + lensH * 0.08, inner + sign * lensW * 0.08, bot - lensH * 0.06)
        ..quadraticBezierTo(inner - sign * fw * 0.01, eyeY, inner, top + lensH * 0.08)
        ..close();
      return p;
    }

    final leftLens = buildLensPath(-1);
    final rightLens = buildLensPath(1);

    // Drop shadow
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.45)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.0);
    canvas.save();
    canvas.translate(0, fw * 0.025);
    canvas.drawPath(leftLens, shadowPaint);
    canvas.drawPath(rightLens, shadowPaint);
    canvas.restore();

    // Dark polarized gradient lenses
    final lensShader = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xE80F172A),
        Color(0xF5020617),
        Color(0xE01E293B),
      ],
    ).createShader(Rect.fromCenter(center: Offset(cx, eyeY), width: fw, height: lensH));
    final lensPaint = Paint()..shader = lensShader;
    canvas.drawPath(leftLens, lensPaint);
    canvas.drawPath(rightLens, lensPaint);

    // Crisp glossy specular reflections across lenses
    final shimmerShift = math.sin(t * 2 * math.pi) * fw * 0.04;
    for (final sign in [-1.0, 1.0]) {
      final path = sign < 0 ? leftLens : rightLens;
      canvas.save();
      canvas.clipPath(path);
      final lx = cx + sign * offsetX + shimmerShift;
      final streakPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.transparent,
            Colors.white.withValues(alpha: 0.34),
            Colors.transparent,
          ],
        ).createShader(
          Rect.fromCenter(center: Offset(lx, eyeY), width: lensW * 0.65, height: lensH * 1.2),
        );
      final streak = Path()
        ..moveTo(lx - lensW * 0.25, eyeY - lensH * 0.6)
        ..lineTo(lx + lensW * 0.05, eyeY - lensH * 0.6)
        ..lineTo(lx - lensW * 0.20, eyeY + lensH * 0.7)
        ..lineTo(lx - lensW * 0.48, eyeY + lensH * 0.7)
        ..close();
      canvas.drawPath(streak, streakPaint);
      canvas.restore();
    }

    // Sleek obsidian & gunmetal frame outline + top brow bar
    final rimPaint = Paint()
      ..color = const Color(0xFF0F172A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = fw * 0.036;
    canvas.drawPath(leftLens, rimPaint);
    canvas.drawPath(rightLens, rimPaint);

    final highlightBar = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF64748B), Color(0xFFE2E8F0), Color(0xFF64748B)],
      ).createShader(Rect.fromCenter(center: Offset(cx, eyeY - lensH * 0.42), width: fw, height: fw * 0.05))
      ..style = PaintingStyle.stroke
      ..strokeWidth = fw * 0.024
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(cx - fw * 0.47, eyeY - lensH * 0.38),
      Offset(cx + fw * 0.47, eyeY - lensH * 0.38),
      highlightBar,
    );

    // Nose bridge & silver corner rivets
    canvas.drawLine(
      Offset(cx - fw * 0.06, eyeY - lensH * 0.16),
      Offset(cx + fw * 0.06, eyeY - lensH * 0.16),
      rimPaint,
    );
    final rivetPaint = Paint()..color = const Color(0xFFE2E8F0);
    canvas.drawCircle(Offset(cx - fw * 0.43, eyeY - lensH * 0.28), fw * 0.015, rivetPaint);
    canvas.drawCircle(Offset(cx + fw * 0.43, eyeY - lensH * 0.28), fw * 0.015, rivetPaint);
  }

  void _drawCyberVisor(Canvas canvas, double cx, double eyeY, double fw) {
    final w = fw * 1.08;
    final h = fw * 0.28;
    final top = eyeY - h * 0.50;
    final bot = eyeY + h * 0.52;

    final visorPath = Path()
      ..moveTo(cx - w * 0.50, top + h * 0.16)
      ..quadraticBezierTo(cx, top - h * 0.12, cx + w * 0.50, top + h * 0.16)
      ..lineTo(cx + w * 0.45, bot - h * 0.10)
      ..quadraticBezierTo(cx + w * 0.18, bot + h * 0.10, cx, bot - h * 0.18)
      ..quadraticBezierTo(cx - w * 0.18, bot + h * 0.10, cx - w * 0.45, bot - h * 0.10)
      ..close();

    // Outer neon cyan glow
    final glowPaint = Paint()
      ..color = const Color(0xFF22D3EE).withValues(alpha: 0.55)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7.0);
    canvas.drawPath(visorPath, glowPaint);

    // Translucent holographic cyan lens
    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF67E8F9).withValues(alpha: 0.62),
          const Color(0xFF0284C7).withValues(alpha: 0.46),
          const Color(0xFF0E7490).withValues(alpha: 0.58),
        ],
      ).createShader(Rect.fromCenter(center: Offset(cx, eyeY), width: w, height: h));
    canvas.drawPath(visorPath, fillPaint);

    // Animated scanner sweep inside visor
    canvas.save();
    canvas.clipPath(visorPath);
    final scanX = cx - w * 0.55 + ((t * 1.6) % 1.0) * (w * 1.10);
    final scanPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.transparent,
          const Color(0xFFE0F2FE).withValues(alpha: 0.72),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCenter(center: Offset(scanX, eyeY), width: w * 0.22, height: h * 1.4));
    canvas.drawRect(Rect.fromCenter(center: Offset(cx, eyeY), width: w, height: h * 1.2), scanPaint);

    // Subtle HUD reticle ticks
    final hudPaint = Paint()
      ..color = const Color(0xFFE0F2FE).withValues(alpha: 0.72)
      ..style = PaintingStyle.stroke
      ..strokeWidth = fw * 0.012;
    canvas.drawCircle(Offset(cx - fw * 0.24, eyeY), fw * 0.065, hudPaint);
    canvas.drawCircle(Offset(cx + fw * 0.24, eyeY), fw * 0.065, hudPaint);
    canvas.drawLine(
      Offset(cx - w * 0.38, eyeY),
      Offset(cx + w * 0.38, eyeY),
      hudPaint..color = const Color(0xFFBAE6FD).withValues(alpha: 0.38),
    );
    canvas.restore();

    // Crisp glowing neon rim & tactical emitter pods
    final rimPaint = Paint()
      ..color = const Color(0xFFECFEFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = fw * 0.026;
    canvas.drawPath(visorPath, rimPaint);

    final podPaint = Paint()..color = const Color(0xFF0F172A);
    final podGlow = Paint()..color = const Color(0xFF22D3EE);
    for (final sign in [-1.0, 1.0]) {
      final podRect = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cx + sign * w * 0.49, eyeY),
          width: fw * 0.09,
          height: h * 0.55,
        ),
        Radius.circular(fw * 0.03),
      );
      canvas.drawRRect(podRect, podPaint);
      canvas.drawCircle(Offset(cx + sign * w * 0.49, eyeY), fw * 0.022, podGlow);
    }
  }

  void _drawRoyalMonocle(Canvas canvas, double cx, double eyeY, double fw) {
    final center = Offset(cx - fw * 0.225, eyeY);
    final radius = fw * 0.185;

    // Soft contact shadow
    canvas.drawCircle(
      center.translate(0, fw * 0.018),
      radius,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.30)
        ..style = PaintingStyle.stroke
        ..strokeWidth = fw * 0.032
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.0),
    );

    // Crystal glass tint
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.35, -0.35),
          colors: [
            Colors.white.withValues(alpha: 0.32),
            const Color(0xFFFEF08A).withValues(alpha: 0.10),
            Colors.white.withValues(alpha: 0.04),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: radius)),
    );

    // Ornate 24k gold bezel
    final goldPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFEF08A), Color(0xFFF59E0B), Color(0xFFB45309), Color(0xFFFDE047)],
      ).createShader(Rect.fromCircle(center: center, radius: radius * 1.1))
      ..style = PaintingStyle.stroke
      ..strokeWidth = fw * 0.032;
    canvas.drawCircle(center, radius, goldPaint);
    canvas.drawCircle(
      center,
      radius * 0.87,
      Paint()
        ..color = const Color(0xFFFEF08A).withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = fw * 0.010,
    );

    // Crescent glint
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius * 0.72),
      -math.pi * 0.82,
      math.pi * 0.42,
      false,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = fw * 0.020
        ..strokeCap = StrokeCap.round,
    );

    // Draped delicate beaded gold chain down cheek toward collar
    final start = Offset(center.dx - radius, center.dy + radius * 0.18);
    final ctrl = Offset(center.dx - radius * 1.45, center.dy + fw * 0.36);
    final end = Offset(center.dx - radius * 1.15, center.dy + fw * 0.68);
    final chainPath = Path()
      ..moveTo(start.dx, start.dy)
      ..quadraticBezierTo(ctrl.dx, ctrl.dy, end.dx, end.dy);
    canvas.drawPath(
      chainPath,
      Paint()
        ..color = const Color(0xFFF59E0B).withValues(alpha: 0.85)
        ..style = PaintingStyle.stroke
        ..strokeWidth = fw * 0.014,
    );
    final beadPaint = Paint()..color = const Color(0xFFFEF08A);
    for (int i = 0; i <= 7; i++) {
      final u = i / 7.0;
      final inv = 1.0 - u;
      final bx = inv * inv * start.dx + 2 * inv * u * ctrl.dx + u * u * end.dx;
      final by = inv * inv * start.dy + 2 * inv * u * ctrl.dy + u * u * end.dy;
      canvas.drawCircle(Offset(bx, by), fw * 0.014, beadPaint);
    }
  }

  void _drawStarBlush(Canvas canvas, double cx, double eyeY, double fw) {
    final cheekY = eyeY + fw * 0.205;
    final pulse = 0.72 + 0.28 * math.sin(t * 2 * math.pi);

    for (final sign in [-1.0, 1.0]) {
      final center = Offset(cx + sign * fw * 0.275, cheekY);
      final rx = fw * 0.16;
      final ry = fw * 0.105;
      final rect = Rect.fromCenter(center: center, width: rx * 2, height: ry * 2);
      canvas.drawOval(
        rect,
        Paint()
          ..shader = RadialGradient(
            colors: [
              const Color(0xFFFB7185).withValues(alpha: 0.42 * pulse),
              const Color(0xFFFDA4AF).withValues(alpha: 0.18 * pulse),
              Colors.transparent,
            ],
          ).createShader(rect),
      );
      _drawFourPointStar(
        canvas,
        center.translate(sign * fw * 0.03, -fw * 0.01),
        fw * 0.048 * (0.9 + 0.15 * pulse),
        const Color(0xFFFEF08A).withValues(alpha: 0.92),
      );
      _drawFourPointStar(
        canvas,
        center.translate(-sign * fw * 0.045, fw * 0.032),
        fw * 0.028 * (0.85 + 0.2 * (1 - pulse)),
        Colors.white.withValues(alpha: 0.85),
      );
    }
  }

  void _drawFourPointStar(Canvas canvas, Offset c, double r, Color color) {
    final inner = r * 0.28;
    final path = Path()
      ..moveTo(c.dx, c.dy - r)
      ..lineTo(c.dx + inner, c.dy - inner)
      ..lineTo(c.dx + r, c.dy)
      ..lineTo(c.dx + inner, c.dy + inner)
      ..lineTo(c.dx, c.dy + r)
      ..lineTo(c.dx - inner, c.dy + inner)
      ..lineTo(c.dx - r, c.dy)
      ..lineTo(c.dx - inner, c.dy - inner)
      ..close();
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.2),
    );
    canvas.drawPath(path, Paint()..color = Colors.white.withValues(alpha: 0.9));
  }

  void _drawRoyalCrown(Canvas canvas, double cx, double headY, double fw) {
    final w = fw * 1.08;
    final h = fw * 0.62;
    final baseY = headY + fw * 0.04;
    final topY = baseY - h;

    // Soft hairline contact shadow
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, baseY + fw * 0.02), width: w * 0.92, height: fw * 0.11),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.42)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.0),
    );

    // Royal crimson velvet inner peak
    final velvetPath = Path()
      ..moveTo(cx - w * 0.42, baseY - h * 0.16)
      ..quadraticBezierTo(cx, topY + h * 0.10, cx + w * 0.42, baseY - h * 0.16)
      ..close();
    canvas.drawPath(velvetPath, Paint()..color = const Color(0xFF991B1B));

    // Sculpted 5-point 24k golden crown body
    final crownPath = Path()
      ..moveTo(cx - w * 0.46, baseY)
      ..lineTo(cx - w * 0.52, topY + h * 0.28)
      ..lineTo(cx - w * 0.26, topY + h * 0.56)
      ..lineTo(cx - w * 0.20, topY + h * 0.14)
      ..lineTo(cx - w * 0.08, topY + h * 0.48)
      ..lineTo(cx, topY)
      ..lineTo(cx + w * 0.08, topY + h * 0.48)
      ..lineTo(cx + w * 0.20, topY + h * 0.14)
      ..lineTo(cx + w * 0.26, topY + h * 0.56)
      ..lineTo(cx + w * 0.52, topY + h * 0.28)
      ..lineTo(cx + w * 0.46, baseY)
      ..quadraticBezierTo(cx, baseY + fw * 0.075, cx - w * 0.46, baseY)
      ..close();

    final crownRect = Rect.fromLTRB(cx - w * 0.55, topY, cx + w * 0.55, baseY + fw * 0.08);
    canvas.drawPath(
      crownPath,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFEF08A),
            Color(0xFFFACC15),
            Color(0xFFD97706),
            Color(0xFFFDE047),
            Color(0xFF92400E),
          ],
        ).createShader(crownRect),
    );
    canvas.drawPath(
      crownPath,
      Paint()
        ..color = const Color(0xFF78350F)
        ..style = PaintingStyle.stroke
        ..strokeWidth = fw * 0.022,
    );

    // Golden base band trim
    final bandPath = Path()
      ..moveTo(cx - w * 0.46, baseY - h * 0.17)
      ..quadraticBezierTo(cx, baseY - h * 0.09, cx + w * 0.46, baseY - h * 0.17);
    canvas.drawPath(
      bandPath,
      Paint()
        ..color = const Color(0xFFFEF9C3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = fw * 0.020,
    );

    // Spire orb finials
    final orbPaint = Paint()..color = const Color(0xFFFEF08A);
    for (final pt in [
      Offset(cx - w * 0.52, topY + h * 0.26),
      Offset(cx - w * 0.20, topY + h * 0.12),
      Offset(cx, topY - fw * 0.02),
      Offset(cx + w * 0.20, topY + h * 0.12),
      Offset(cx + w * 0.52, topY + h * 0.26),
    ]) {
      canvas.drawCircle(pt, fw * 0.036, orbPaint);
      canvas.drawCircle(
        pt,
        fw * 0.036,
        Paint()
          ..color = const Color(0xFFB45309)
          ..style = PaintingStyle.stroke
          ..strokeWidth = fw * 0.012,
      );
    }

    // Center crimson ruby + flanking jewels
    final rubyCenter = Offset(cx, baseY - h * 0.07);
    canvas.drawCircle(rubyCenter, fw * 0.056, Paint()..color = const Color(0xFFDC2626));
    canvas.drawCircle(
      rubyCenter.translate(-fw * 0.016, -fw * 0.016),
      fw * 0.018,
      Paint()..color = Colors.white.withValues(alpha: 0.85),
    );
    for (final sign in [-1.0, 1.0]) {
      final gemCenter = Offset(cx + sign * w * 0.24, baseY - h * 0.09);
      canvas.drawCircle(gemCenter, fw * 0.038, Paint()..color = const Color(0xFF0EA5E9));
      canvas.drawCircle(
        gemCenter.translate(-fw * 0.01, -fw * 0.01),
        fw * 0.012,
        Paint()..color = Colors.white.withValues(alpha: 0.8),
      );
    }
  }

  void _drawKhmerHalo(Canvas canvas, double cx, double headY, double fw) {
    final center = Offset(cx, headY - fw * 0.30);
    final rx = fw * 0.68;
    final ry = fw * 0.18;
    final rect = Rect.fromCenter(center: center, width: rx * 2, height: ry * 2);

    // Radiant warm Khmer golden outer aura
    canvas.drawOval(
      rect,
      Paint()
        ..color = const Color(0xFFFACC15).withValues(alpha: 0.62)
        ..style = PaintingStyle.stroke
        ..strokeWidth = fw * 0.10
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9.0),
    );

    // Concentric 24k gold rings
    canvas.drawOval(
      rect,
      Paint()
        ..shader = const LinearGradient(
          colors: [
            Color(0xFFFDE047),
            Color(0xFFF59E0B),
            Color(0xFFFEF9C3),
            Color(0xFFD97706),
            Color(0xFFFDE047),
          ],
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = fw * 0.044,
    );
    canvas.drawOval(
      rect.deflate(fw * 0.042),
      Paint()
        ..color = const Color(0xFFFEF9C3).withValues(alpha: 0.80)
        ..style = PaintingStyle.stroke
        ..strokeWidth = fw * 0.015,
    );

    // Ornate Angkor-inspired golden lotus flame notches along the rim
    final spirePaint = Paint()..color = const Color(0xFFFEF08A);
    for (int i = 0; i < 12; i++) {
      final angle = (i / 12.0) * 2 * math.pi + t * 0.35;
      final px = center.dx + math.cos(angle) * (rx + fw * 0.045);
      final py = center.dy + math.sin(angle) * (ry + fw * 0.032);
      canvas.drawCircle(Offset(px, py), fw * 0.018, spirePaint);
    }

    // Orbiting luminous star glint
    final orbitAngle = t * 2 * math.pi;
    final sx = center.dx + math.cos(orbitAngle) * rx;
    final sy = center.dy + math.sin(orbitAngle) * ry;
    _drawFourPointStar(canvas, Offset(sx, sy), fw * 0.085, const Color(0xFFFEF9C3));
  }

  void _drawScholarCap(Canvas canvas, double cx, double headY, double fw) {
    final capBaseY = headY + fw * 0.05;
    final boardY = headY - fw * 0.14;
    final boardW = fw * 1.48;
    final boardH = fw * 0.36;

    // Fitted dark navy-obsidian skullcap
    final skullPath = Path()
      ..moveTo(cx - fw * 0.44, capBaseY)
      ..lineTo(cx - fw * 0.40, boardY + fw * 0.06)
      ..lineTo(cx + fw * 0.40, boardY + fw * 0.06)
      ..lineTo(cx + fw * 0.44, capBaseY)
      ..quadraticBezierTo(cx, capBaseY + fw * 0.08, cx - fw * 0.44, capBaseY)
      ..close();
    canvas.drawPath(
      skullPath,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
        ).createShader(Rect.fromCenter(center: Offset(cx, capBaseY), width: fw, height: fw * 0.3)),
    );

    // Shadow under mortarboard
    final boardPath = Path()
      ..moveTo(cx, boardY - boardH * 0.52)
      ..lineTo(cx + boardW * 0.50, boardY)
      ..lineTo(cx, boardY + boardH * 0.48)
      ..lineTo(cx - boardW * 0.50, boardY)
      ..close();
    canvas.save();
    canvas.translate(0, fw * 0.032);
    canvas.drawPath(
      boardPath,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.45)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.0),
    );
    canvas.restore();

    // Flat angled mortarboard top
    canvas.drawPath(
      boardPath,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF334155), Color(0xFF0F172A), Color(0xFF1E293B)],
        ).createShader(Rect.fromCenter(center: Offset(cx, boardY), width: boardW, height: boardH)),
    );
    canvas.drawPath(
      boardPath,
      Paint()
        ..color = const Color(0xFF64748B).withValues(alpha: 0.72)
        ..style = PaintingStyle.stroke
        ..strokeWidth = fw * 0.018,
    );

    // Center golden button & gently swaying silk tassel
    final sway = math.sin(t * 2 * math.pi) * fw * 0.035;
    final button = Offset(cx, boardY);
    final edgePt = Offset(cx + boardW * 0.45, boardY + boardH * 0.06);
    final tasselTop = Offset(edgePt.dx + fw * 0.02 + sway * 0.5, edgePt.dy + fw * 0.34);

    final cordPaint = Paint()
      ..color = const Color(0xFFFACC15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = fw * 0.022
      ..strokeCap = StrokeCap.round;
    final cord = Path()
      ..moveTo(button.dx, button.dy)
      ..quadraticBezierTo(cx + boardW * 0.28, boardY - fw * 0.02, edgePt.dx, edgePt.dy)
      ..quadraticBezierTo(edgePt.dx + fw * 0.04, edgePt.dy + fw * 0.18, tasselTop.dx, tasselTop.dy);
    canvas.drawPath(cord, cordPaint);

    // Tassel fringe bulb
    final tasselPath = Path()
      ..moveTo(tasselTop.dx, tasselTop.dy)
      ..lineTo(tasselTop.dx - fw * 0.055 + sway, tasselTop.dy + fw * 0.22)
      ..lineTo(tasselTop.dx + fw * 0.055 + sway, tasselTop.dy + fw * 0.22)
      ..close();
    canvas.drawPath(
      tasselPath,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFEF08A), Color(0xFFD97706)],
        ).createShader(Rect.fromCenter(center: tasselTop.translate(0, fw * 0.11), width: fw * 0.14, height: fw * 0.24)),
    );
    canvas.drawCircle(button, fw * 0.036, Paint()..color = const Color(0xFFFACC15));
  }

  void _drawProHeadset(
    Canvas canvas,
    double cx,
    double headY,
    double eyeY,
    double fw,
  ) {
    final earY = eyeY + fw * 0.08;
    final earOffsetX = fw * 0.54;
    final archTopY = headY - fw * 0.20;

    // Headband arch
    final bandPath = Path()
      ..moveTo(cx - earOffsetX, earY - fw * 0.10)
      ..cubicTo(
        cx - earOffsetX * 1.06,
        archTopY,
        cx + earOffsetX * 1.06,
        archTopY,
        cx + earOffsetX,
        earY - fw * 0.10,
      );
    canvas.drawPath(
      bandPath,
      Paint()
        ..color = const Color(0xFF0F172A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = fw * 0.095
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      bandPath,
      Paint()
        ..color = const Color(0xFF475569)
        ..style = PaintingStyle.stroke
        ..strokeWidth = fw * 0.025
        ..strokeCap = StrokeCap.round,
    );

    // Over-ear sculpted studio earcups with glowing aura LED ring
    for (final sign in [-1.0, 1.0]) {
      final cupCenter = Offset(cx + sign * earOffsetX, earY);
      final cupRect = RRect.fromRectAndRadius(
        Rect.fromCenter(center: cupCenter, width: fw * 0.17, height: fw * 0.36),
        Radius.circular(fw * 0.085),
      );
      canvas.drawRRect(
        cupRect,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF334155), Color(0xFF090D16)],
          ).createShader(cupRect.outerRect),
      );
      // Glowing LED accent strip
      final ledRect = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: cupCenter.translate(sign * fw * 0.032, 0),
          width: fw * 0.042,
          height: fw * 0.20,
        ),
        Radius.circular(fw * 0.03),
      );
      canvas.drawRRect(
        ledRect,
        Paint()
          ..color = auraColor.withValues(alpha: 0.72)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.0),
      );
      canvas.drawRRect(ledRect, Paint()..color = auraColor);
    }

    // Flexible boom microphone extending from left earcup toward mouth
    final micStart = Offset(cx - earOffsetX, earY + fw * 0.12);
    final micEnd = Offset(cx - fw * 0.14, eyeY + fw * 0.38);
    final micPath = Path()
      ..moveTo(micStart.dx, micStart.dy)
      ..quadraticBezierTo(cx - fw * 0.44, eyeY + fw * 0.36, micEnd.dx, micEnd.dy);
    canvas.drawPath(
      micPath,
      Paint()
        ..color = const Color(0xFF1E293B)
        ..style = PaintingStyle.stroke
        ..strokeWidth = fw * 0.030
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(micEnd, fw * 0.038, Paint()..color = const Color(0xFF0F172A));
    canvas.drawCircle(micEnd, fw * 0.018, Paint()..color = auraColor);
  }

  void _drawDiamondTiara(Canvas canvas, double cx, double headY, double fw) {
    final w = fw * 0.96;
    final h = fw * 0.42;
    final baseY = headY + fw * 0.03;

    // Silvery-white platinum filigree arches
    final platPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFFFFFF), Color(0xFFCBD5E1), Color(0xFFF8FAFC), Color(0xFF94A3B8)],
      ).createShader(Rect.fromCenter(center: Offset(cx, baseY - h * 0.4), width: w, height: h))
      ..style = PaintingStyle.stroke
      ..strokeWidth = fw * 0.026
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Base curving headband
    final baseArc = Path()
      ..moveTo(cx - w * 0.48, baseY + fw * 0.02)
      ..quadraticBezierTo(cx, baseY - fw * 0.06, cx + w * 0.48, baseY + fw * 0.02);
    canvas.drawPath(baseArc, platPaint);

    // Graceful cathedral filigree arches
    final filigree = Path()
      ..moveTo(cx - w * 0.42, baseY)
      ..quadraticBezierTo(cx - w * 0.28, baseY - h * 0.65, cx - w * 0.14, baseY - h * 0.22)
      ..quadraticBezierTo(cx, baseY - h * 1.15, cx + w * 0.14, baseY - h * 0.22)
      ..quadraticBezierTo(cx + w * 0.28, baseY - h * 0.65, cx + w * 0.42, baseY);
    canvas.drawPath(filigree, platPaint);

    // Faceted icy diamonds
    void drawDiamond(Offset c, double rx, double ry) {
      final d = Path()
        ..moveTo(c.dx, c.dy - ry)
        ..lineTo(c.dx + rx, c.dy)
        ..lineTo(c.dx, c.dy + ry)
        ..lineTo(c.dx - rx, c.dy)
        ..close();
      canvas.drawPath(
        d,
        Paint()
          ..color = const Color(0xFF38BDF8).withValues(alpha: 0.45)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.5),
      );
      canvas.drawPath(
        d,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFFFFF), Color(0xFFBAE6FD), Color(0xFF38BDF8)],
          ).createShader(Rect.fromCenter(center: c, width: rx * 2, height: ry * 2)),
      );
      canvas.drawPath(
        d,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = fw * 0.010,
      );
    }

    final centerGem = Offset(cx, baseY - h * 0.62);
    drawDiamond(centerGem, fw * 0.062, fw * 0.088);
    drawDiamond(Offset(cx - w * 0.26, baseY - h * 0.34), fw * 0.042, fw * 0.058);
    drawDiamond(Offset(cx + w * 0.26, baseY - h * 0.34), fw * 0.042, fw * 0.058);

    // Twinkling starlight glint on center diamond
    final glintScale = 0.72 + 0.35 * math.sin(t * 2 * math.pi);
    _drawFourPointStar(
      canvas,
      centerGem.translate(fw * 0.02, -fw * 0.03),
      fw * 0.075 * glintScale,
      Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant _AvatarAccessoriesPainter old) =>
      old.customization != customization ||
      old.auraColor != auraColor ||
      old.t != t;
}

class _LivingPedestalParticlesPainter extends CustomPainter {
  final double t;
  final Color color;
  final String auraStyle;

  const _LivingPedestalParticlesPainter({
    required this.t,
    required this.color,
    this.auraStyle = 'sparks',
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (auraStyle == 'embers') {
      // Subtle warm bottom glow
      final floorRect = Rect.fromLTWH(0, size.height * 0.68, size.width, size.height * 0.32);
      canvas.drawRect(
        floorRect,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              color.withValues(alpha: 0.26),
              Colors.transparent,
            ],
          ).createShader(floorRect),
      );
      // Drifting heated volcanic embers with glowing white-hot cores
      for (int i = 0; i < 18; i++) {
        final seed = (i * 0.137) % 1.0;
        final phase = (t + seed) % 1.0;
        final baseX = size.width * (0.10 + ((i * 0.618) % 0.80));
        final sway = math.sin(phase * 2 * math.pi * 1.4 + i) * size.width * 0.04;
        final x = baseX + sway;
        final y = size.height * (0.96 - phase * 0.78);
        final alpha = (math.sin(phase * math.pi) * 0.85).clamp(0.0, 1.0);
        final r = 2.0 + (i % 3) * 1.1;
        canvas.drawCircle(
          Offset(x, y),
          r * 1.8,
          Paint()
            ..color = color.withValues(alpha: alpha * 0.65)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.0),
        );
        canvas.drawCircle(
          Offset(x, y),
          r * 0.7,
          Paint()..color = const Color(0xFFFEF9C3).withValues(alpha: alpha),
        );
      }
    } else if (auraStyle == 'halo_rings') {
      // Rising concentric holographic energy pedestal rings
      for (int i = 0; i < 3; i++) {
        final phase = (t + i / 3.0) % 1.0;
        final y = size.height * (0.90 - phase * 0.56);
        final w = size.width * (0.48 + phase * 0.34);
        final h = math.max(10.0, size.height * 0.048);
        final alpha = (math.sin(phase * math.pi) * 0.68).clamp(0.0, 1.0);
        final ringRect = Rect.fromCenter(center: Offset(size.width * 0.5, y), width: w, height: h);
        canvas.drawOval(
          ringRect,
          Paint()
            ..color = color.withValues(alpha: alpha * 0.55)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4.0
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.5),
        );
        canvas.drawOval(
          ringRect,
          Paint()
            ..color = color.withValues(alpha: alpha)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.6,
        );
      }
      // Subtle floating dust motes
      for (int i = 0; i < 8; i++) {
        final seed = (i * 0.213) % 1.0;
        final phase = (t + seed) % 1.0;
        final x = size.width * (0.18 + ((i * 0.618) % 0.64));
        final y = size.height * (0.90 - phase * 0.60);
        final alpha = (math.sin(phase * math.pi) * 0.55).clamp(0.0, 1.0);
        canvas.drawCircle(
          Offset(x, y),
          1.6,
          Paint()..color = color.withValues(alpha: alpha),
        );
      }
    } else if (auraStyle != 'clean') {
      // Default 'sparks': Rising holographic pedestal energy particles
      for (int i = 0; i < 14; i++) {
        final seed = (i * 0.173) % 1.0;
        final phase = (t + seed) % 1.0;
        final x = size.width * (0.14 + ((i * 0.618) % 0.72));
        final y = size.height * (0.94 - phase * 0.62);
        final alpha = (math.sin(phase * math.pi) * 0.65).clamp(0.0, 1.0);
        final paint = Paint()
          ..color = color.withValues(alpha: alpha)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5);
        canvas.drawCircle(Offset(x, y), 1.8 + (i % 3) * 0.9, paint);
      }
    }

    // Subtle diagonal ambient light sweep (kept ultra-clean even for 'clean')
    final sweepX = -size.width * 0.4 + t * size.width * 1.8;
    final sheen = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.transparent,
          Colors.white.withValues(alpha: auraStyle == 'clean' ? 0.04 : 0.07),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromLTWH(sweepX, 0, size.width * 0.30, size.height),
      );
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), sheen);
  }

  @override
  bool shouldRepaint(covariant _LivingPedestalParticlesPainter old) =>
      old.t != t || old.color != color || old.auraStyle != auraStyle;
}

/// Distraction-Free Isolated Avatar Room — shows ONLY the living, breathing Avatar!
/// Drag to tilt in 3D perspective, pinch to zoom, tap anywhere to hide/show controls.
class _AvatarFullScreenViewer extends StatefulWidget {
  final StudentAvatarSkin skin;
  final String studentName;
  final String studentClass;
  final String rankLabel;
  final int level;
  final bool isPro;
  final VoidCallback onEdit;

  const _AvatarFullScreenViewer({
    required this.skin,
    required this.studentName,
    required this.studentClass,
    required this.rankLabel,
    required this.level,
    required this.isPro,
    required this.onEdit,
  });

  @override
  State<_AvatarFullScreenViewer> createState() =>
      _AvatarFullScreenViewerState();
}

class _AvatarFullScreenViewerState extends State<_AvatarFullScreenViewer> {
  double _rotY = 0.0;
  bool _showBackOnly = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => _showBackOnly = !_showBackOnly),
        // Locked strictly to horizontal left-to-right rotation (vertical pitch disabled!)
        onHorizontalDragUpdate: (d) {
          setState(() {
            _rotY = (_rotY + d.delta.dx * 0.0075).clamp(-0.52, 0.52);
          });
        },
        onHorizontalDragEnd: (_) => setState(() {
          _rotY = 0.0;
        }),
        child: Stack(
          fit: StackFit.expand,
          children: [
            InteractiveViewer(
              minScale: 1.0,
              maxScale: 2.5,
              panEnabled: false,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                child: Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.0014)
                    ..rotateY(_rotY),
                  child: LivingAvatarMotionView(
                    assetPath: widget.skin.assetPath,
                    accent: widget.skin.accent,
                    animate: true,
                  ),
                ),
              ),
            ),
            if (_showBackOnly) ...[
              Positioned(
                top: MediaQuery.paddingOf(context).top + 10,
                left: 12,
                child: IconButton.filledTonal(
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.black.withValues(alpha: 0.45),
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
              Positioned(
                top: MediaQuery.paddingOf(context).top + 10,
                right: 12,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.black.withValues(alpha: 0.56),
                    foregroundColor: Colors.white,
                    side: BorderSide(
                      color: Colors.white.withValues(alpha: 0.28),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                    widget.onEdit();
                  },
                  icon: const Icon(Icons.tune_rounded, size: 16),
                  label: const Text(
                    'Customize',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Full 4-Tab Customize Avatar Studio (FACE, BODY, OUTFIT, AURA).
class _DedicatedAvatarEditorScreen extends StatefulWidget {
  final int level;
  final bool isProUnlocked;
  final String initialSkinId;
  final AvatarCustomization initialCustomization;
  final String initialUploadedPhotoBase64;
  final ValueChanged<AvatarCustomization> onCustomizationChanged;
  final ValueChanged<String> onSelectSkin;
  final Future<bool> Function()? onUpgradeToPro;
  final Future<String?> Function()? onTakeSelfiePhoto;
  final Future<String?> Function()? onPickProfilePhoto;

  const _DedicatedAvatarEditorScreen({
    required this.level,
    required this.isProUnlocked,
    required this.initialSkinId,
    required this.initialCustomization,
    this.initialUploadedPhotoBase64 = '',
    required this.onCustomizationChanged,
    required this.onSelectSkin,
    this.onUpgradeToPro,
    this.onTakeSelfiePhoto,
    this.onPickProfilePhoto,
  });

  @override
  State<_DedicatedAvatarEditorScreen> createState() =>
      _DedicatedAvatarEditorScreenState();
}

class _DedicatedAvatarEditorScreenState
    extends State<_DedicatedAvatarEditorScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  late String _selectedId;
  late bool _isPro;
  late AvatarCustomization _draftCustom;
  String _pendingUploadedPhotoBase64 = '';
  bool _isGeneratingFace = false;
  String _outfitFilter = 'all';
  bool _quickFaceZoom = false;
  double _previewRotY = 0.0;
  double _previewRotX = 0.0;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 4, vsync: this, initialIndex: 0);
    _selectedId = widget.initialSkinId;
    _isPro = widget.isProUnlocked;
    _draftCustom = widget.initialCustomization;
    _pendingUploadedPhotoBase64 =
        widget.initialUploadedPhotoBase64.trim().isNotEmpty
            ? widget.initialUploadedPhotoBase64.trim()
            : widget.initialCustomization.customFaceBase64.trim();
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  bool _isUnlocked(StudentAvatarSkin skin) =>
      skin.proOnly ? _isPro : widget.level >= skin.requiredLevel;

  void _updateCustom(
    AvatarCustomization next, {
    bool haptic = true,
  }) {
    setState(() => _draftCustom = next);
    kActiveStudentAvatarCustomization.value = next;
    widget.onCustomizationChanged(next);
    if (haptic) {
      HapticFeedback.selectionClick();
    }
  }

  Widget _buildSectionTitle(String title, {String? subtitle}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 3.5,
            height: 15,
            decoration: BoxDecoration(
              color: const Color(0xFF38BDF8),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.1,
                    color: Colors.white,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudioCard({required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
      ),
      child: child,
    );
  }

  Widget _buildSliderControl({
    required String label,
    required double value,
    required double min,
    required double max,
    required String leftLabel,
    required String centerLabel,
    required String rightLabel,
    required String readout,
    required Color accent,
    required ValueChanged<double> onChanged,
    VoidCallback? onReset,
    bool showReset = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFFE2E8F0),
                ),
              ),
            ),
            if (showReset && onReset != null) ...[
              GestureDetector(
                onTap: onReset,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'Center',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: accent.withValues(alpha: 0.45)),
              ),
              child: Text(
                readout,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  color: accent,
                ),
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: accent,
            inactiveTrackColor: Colors.white.withValues(alpha: 0.14),
            thumbColor: Colors.white,
            overlayColor: accent.withValues(alpha: 0.22),
            trackHeight: 4,
          ),
          child: Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            onChanged: onChanged,
            onChangeEnd: (_) => HapticFeedback.lightImpact(),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                leftLabel,
                style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8)),
              ),
              Text(
                centerLabel,
                style: const TextStyle(fontSize: 10, color: Color(0xFF64748B)),
              ),
              Text(
                rightLabel,
                style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOptionChip({
    required String label,
    required IconData icon,
    required bool selected,
    required Color accent,
    required VoidCallback onTap,
    Color? swatchColor,
  }) {
    final fg = selected
        ? (accent.computeLuminance() > 0.50 ? Colors.black : Colors.white)
        : const Color(0xFFE2E8F0);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? accent : Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(11),
          border: Border.all(
            color: selected
                ? accent
                : Colors.white.withValues(alpha: 0.14),
            width: selected ? 1.6 : 1.0,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.32),
                    blurRadius: 10,
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (swatchColor != null) ...[
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: swatchColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.2),
                ),
              ),
              const SizedBox(width: 6),
            ] else ...[
              Icon(icon, size: 15, color: fg),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                color: fg,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFaceTab(Color accent) {
    const toneOptions = <({String key, String label, List<Color> swatch})>[
      (
        key: 'natural',
        label: 'Natural',
        swatch: [Color(0xFFE5B89B), Color(0xFFC28E6F)],
      ),
      (
        key: 'warm_sun',
        label: 'Warm Sun',
        swatch: [Color(0xFFF6C68B), Color(0xFFD98A4E)],
      ),
      (
        key: 'golden_studio',
        label: 'Golden Studio',
        swatch: [Color(0xFFFDE047), Color(0xFFCA8A04)],
      ),
      (
        key: 'fair_crisp',
        label: 'Fair Crisp',
        swatch: [Color(0xFFF8FAFC), Color(0xFFCBD5E1)],
      ),
      (
        key: 'cool_cyber',
        label: 'Cool Cyber',
        swatch: [Color(0xFF38BDF8), Color(0xFF1D4ED8)],
      ),
      (
        key: 'royal_khmer',
        label: 'Royal Khmer',
        swatch: [Color(0xFFEA580C), Color(0xFF991B1B)],
      ),
    ];

    const accessoryOptions = <({String key, String label, IconData icon})>[
      (key: 'none', label: 'None', icon: Icons.block_rounded),
      (key: 'gold_glasses', label: 'Gold Glasses', icon: Icons.visibility_rounded),
      (key: 'dark_shades', label: 'Dark Shades', icon: Icons.wb_sunny_rounded),
      (key: 'cyber_visor', label: 'Cyber Visor', icon: Icons.vrpano_rounded),
      (key: 'royal_monocle', label: 'Royal Monocle', icon: Icons.lens_blur_rounded),
      (key: 'star_blush', label: 'Star Blush', icon: Icons.auto_awesome_rounded),
    ];

    Uint8List? pendingPhotoBytes;
    if (_pendingUploadedPhotoBase64.isNotEmpty) {
      try {
        pendingPhotoBytes = base64Decode(_pendingUploadedPhotoBase64);
      } catch (_) {}
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
      children: [
        // 1. Face Tone / Studio Lighting
        _buildStudioCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSectionTitle(
                'FACE TONE & LIGHTING',
                subtitle: 'Choose cinematic portrait tone & color lighting',
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final opt in toneOptions)
                    GestureDetector(
                      onTap: () => _updateCustom(
                        _draftCustom.copyWith(faceTone: opt.key),
                      ),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 160),
                        width: 94,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: _draftCustom.faceTone == opt.key
                              ? accent.withValues(alpha: 0.20)
                              : Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: _draftCustom.faceTone == opt.key
                                ? accent
                                : Colors.white.withValues(alpha: 0.12),
                            width: _draftCustom.faceTone == opt.key ? 1.8 : 1.0,
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: opt.swatch,
                                ),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.85),
                                  width: 1.5,
                                ),
                              ),
                              child: _draftCustom.faceTone == opt.key
                                  ? const Icon(
                                      Icons.check_rounded,
                                      size: 16,
                                      color: Colors.black,
                                    )
                                  : null,
                            ),
                            const SizedBox(height: 5),
                            Text(
                              opt.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                color: _draftCustom.faceTone == opt.key
                                    ? Colors.white
                                    : const Color(0xFFCBD5E1),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),

        // 2. Face Accessories + Eye Position Slider
        _buildStudioCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSectionTitle(
                'FACE ACCESSORIES',
                subtitle: 'Glasses, cyber visor, monocle & cheek glow',
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final opt in accessoryOptions)
                    _buildOptionChip(
                      label: opt.label,
                      icon: opt.icon,
                      selected: _draftCustom.faceAccessory == opt.key,
                      accent: accent,
                      onTap: () => _updateCustom(
                        _draftCustom.copyWith(faceAccessory: opt.key),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              _buildSliderControl(
                label: 'Eye Position',
                value: _draftCustom.accessoryOffsetY,
                min: -0.18,
                max: 0.18,
                leftLabel: 'Higher',
                centerLabel: 'Default',
                rightLabel: 'Lower',
                readout:
                    '${_draftCustom.accessoryOffsetY >= 0 ? '+' : ''}${(_draftCustom.accessoryOffsetY * 100).round()}',
                accent: accent,
                showReset: _draftCustom.accessoryOffsetY.abs() > 0.002,
                onReset: () => _updateCustom(
                  _draftCustom.copyWith(accessoryOffsetY: 0.0),
                ),
                onChanged: (v) => _updateCustom(
                  _draftCustom.copyWith(accessoryOffsetY: v),
                  haptic: false,
                ),
              ),
            ],
          ),
        ),

        // 3. Upload Photo, Live Photo Preview & Dedicated Generate Avatar Face Button
        if (widget.onTakeSelfiePhoto != null ||
            widget.onPickProfilePhoto != null)
          _buildStudioCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSectionTitle(
                  'UPLOAD PHOTO & AVATAR FACE',
                  subtitle: 'Upload a front-facing photo, preview it, then tap Generate',
                ),
                Row(
                  children: [
                    if (widget.onTakeSelfiePhoto != null)
                      Expanded(
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF7DD3FC),
                            side: BorderSide(
                              color: const Color(0xFF38BDF8)
                                  .withValues(alpha: 0.55),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 11),
                          ),
                          icon: const Icon(Icons.camera_alt_rounded, size: 17),
                          label: const Text(
                            'Take Photo',
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),
                          onPressed: () async {
                            final b64 = await widget.onTakeSelfiePhoto!();
                            if (b64 != null && b64.isNotEmpty && mounted) {
                              setState(() => _pendingUploadedPhotoBase64 = b64);
                            }
                          },
                        ),
                      ),
                    if (widget.onTakeSelfiePhoto != null &&
                        widget.onPickProfilePhoto != null)
                      const SizedBox(width: 8),
                    if (widget.onPickProfilePhoto != null)
                      Expanded(
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: BorderSide(
                              color: Colors.white.withValues(alpha: 0.28),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 11),
                          ),
                          icon: const Icon(
                            Icons.photo_library_rounded,
                            size: 17,
                          ),
                          label: const Text(
                            'Upload Photo',
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),
                          onPressed: () async {
                            final b64 = await widget.onPickProfilePhoto!();
                            if (b64 != null && b64.isNotEmpty && mounted) {
                              setState(() => _pendingUploadedPhotoBase64 = b64);
                            }
                          },
                        ),
                      ),
                  ],
                ),
                if (pendingPhotoBytes != null && pendingPhotoBytes.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: accent.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.memory(
                            pendingPhotoBytes,
                            width: 72,
                            height: 72,
                            fit: BoxFit.cover,
                            gaplessPlayback: true,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Text(
                                'Uploaded Photo Ready',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _draftCustom.customFaceBase64 ==
                                        _pendingUploadedPhotoBase64
                                    ? 'Applied on avatar — adjust sliders below'
                                    : 'Tap Generate to blend onto avatar face',
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  color: Color(0xFF94A3B8),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: FilledButton.icon(
                                      key: const Key('generate_avatar_face_btn'),
                                      style: FilledButton.styleFrom(
                                        backgroundColor: accent,
                                        foregroundColor:
                                            accent.computeLuminance() > 0.5
                                                ? Colors.black
                                                : Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 9,
                                          horizontal: 10,
                                        ),
                                      ),
                                      onPressed: _isGeneratingFace
                                          ? null
                                          : () async {
                                              setState(
                                                () => _isGeneratingFace = true,
                                              );
                                              await Future<void>.delayed(
                                                const Duration(milliseconds: 220),
                                              );
                                              if (!mounted) return;
                                              setState(() {
                                                _isGeneratingFace = false;
                                                _quickFaceZoom = true;
                                              });
                                              _updateCustom(
                                                _draftCustom.copyWith(
                                                  customFaceBase64:
                                                      _pendingUploadedPhotoBase64,
                                                ),
                                              );
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                const SnackBar(
                                                  content: Text(
                                                    'Avatar face generated & applied!',
                                                  ),
                                                  behavior:
                                                      SnackBarBehavior.floating,
                                                ),
                                              );
                                            },
                                      icon: _isGeneratingFace
                                          ? const SizedBox(
                                              width: 14,
                                              height: 14,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                              ),
                                            )
                                          : const Icon(
                                              Icons.auto_fix_high_rounded,
                                              size: 16,
                                            ),
                                      label: Text(
                                        _isGeneratingFace
                                            ? 'Generating...'
                                            : 'Generate Face',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  IconButton(
                                    tooltip: 'Reset Default Avatar Face',
                                    style: IconButton.styleFrom(
                                      backgroundColor:
                                          Colors.white.withValues(alpha: 0.08),
                                      foregroundColor: const Color(0xFFFCA5A5),
                                    ),
                                    icon: const Icon(
                                      Icons.delete_outline_rounded,
                                      size: 18,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _pendingUploadedPhotoBase64 = '';
                                      });
                                      _updateCustom(
                                        _draftCustom.copyWith(
                                          customFaceBase64: '',
                                          faceOverlayScale: 1.0,
                                          faceOverlayOffsetY: 0.0,
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (_draftCustom.customFaceBase64.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  _buildSliderControl(
                    label: 'Face Size',
                    value: _draftCustom.faceOverlayScale,
                    min: 0.75,
                    max: 1.35,
                    leftLabel: 'Smaller',
                    centerLabel: 'Default',
                    rightLabel: 'Larger',
                    readout: '${(_draftCustom.faceOverlayScale * 100).round()}%',
                    accent: accent,
                    showReset: (_draftCustom.faceOverlayScale - 1.0).abs() > 0.01,
                    onReset: () => _updateCustom(
                      _draftCustom.copyWith(faceOverlayScale: 1.0),
                    ),
                    onChanged: (v) => _updateCustom(
                      _draftCustom.copyWith(faceOverlayScale: v),
                      haptic: false,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildSliderControl(
                    label: 'Face Position',
                    value: _draftCustom.faceOverlayOffsetY,
                    min: -0.15,
                    max: 0.15,
                    leftLabel: 'Higher',
                    centerLabel: 'Default',
                    rightLabel: 'Lower',
                    readout:
                        '${_draftCustom.faceOverlayOffsetY >= 0 ? '+' : ''}${(_draftCustom.faceOverlayOffsetY * 100).round()}',
                    accent: accent,
                    showReset: _draftCustom.faceOverlayOffsetY.abs() > 0.002,
                    onReset: () => _updateCustom(
                      _draftCustom.copyWith(faceOverlayOffsetY: 0.0),
                    ),
                    onChanged: (v) => _updateCustom(
                      _draftCustom.copyWith(faceOverlayOffsetY: v),
                      haptic: false,
                    ),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildBodyTab(Color accent) {
    const framingOptions = <({String key, String label, IconData icon})>[
      (key: 'full_body', label: 'Full Body', icon: Icons.accessibility_new_rounded),
      (key: 'hero_medium', label: 'Hero Medium', icon: Icons.person_rounded),
      (key: 'face_closeup', label: 'Close-Up', icon: Icons.face_rounded),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
      children: [
        _buildStudioCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSectionTitle(
                'BODY PROPORTIONS',
                subtitle: 'Fine-tune stance build & vertical stature',
              ),
              _buildSliderControl(
                label: 'Body Build',
                value: _draftCustom.bodyWidthScale,
                min: 0.86,
                max: 1.14,
                leftLabel: 'Slim',
                centerLabel: 'Balanced',
                rightLabel: 'Athletic',
                readout: '${(_draftCustom.bodyWidthScale * 100).round()}%',
                accent: accent,
                showReset: (_draftCustom.bodyWidthScale - 1.0).abs() > 0.005,
                onReset: () => _updateCustom(
                  _draftCustom.copyWith(bodyWidthScale: 1.0),
                ),
                onChanged: (v) => _updateCustom(
                  _draftCustom.copyWith(bodyWidthScale: v),
                  haptic: false,
                ),
              ),
              const SizedBox(height: 16),
              _buildSliderControl(
                label: 'Height / Stature',
                value: _draftCustom.bodyHeightScale,
                min: 0.90,
                max: 1.12,
                leftLabel: 'Compact',
                centerLabel: 'Standard',
                rightLabel: 'Tall',
                readout: '${(_draftCustom.bodyHeightScale * 100).round()}%',
                accent: accent,
                showReset: (_draftCustom.bodyHeightScale - 1.0).abs() > 0.005,
                onReset: () => _updateCustom(
                  _draftCustom.copyWith(bodyHeightScale: 1.0),
                ),
                onChanged: (v) => _updateCustom(
                  _draftCustom.copyWith(bodyHeightScale: v),
                  haptic: false,
                ),
              ),
            ],
          ),
        ),
        _buildStudioCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSectionTitle(
                'CAMERA FRAMING',
                subtitle: 'Choose how your avatar is framed on your profile & PvP card',
              ),
              Row(
                children: [
                  for (int i = 0; i < framingOptions.length; i++) ...[
                    if (i > 0) const SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() => _quickFaceZoom = false);
                          _updateCustom(
                            _draftCustom.copyWith(
                              cameraFraming: framingOptions[i].key,
                            ),
                          );
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: _draftCustom.cameraFraming ==
                                    framingOptions[i].key
                                ? accent
                                : Colors.white.withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(11),
                            border: Border.all(
                              color: _draftCustom.cameraFraming ==
                                      framingOptions[i].key
                                  ? accent
                                  : Colors.white.withValues(alpha: 0.14),
                            ),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                framingOptions[i].icon,
                                size: 18,
                                color: _draftCustom.cameraFraming ==
                                        framingOptions[i].key
                                    ? (accent.computeLuminance() > 0.5
                                        ? Colors.black
                                        : Colors.white)
                                    : const Color(0xFFCBD5E1),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                framingOptions[i].label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                  color: _draftCustom.cameraFraming ==
                                          framingOptions[i].key
                                      ? (accent.computeLuminance() > 0.5
                                          ? Colors.black
                                          : Colors.white)
                                      : const Color(0xFFE2E8F0),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              _buildSliderControl(
                label: 'Vertical Shift',
                value: _draftCustom.cameraShiftY,
                min: -0.20,
                max: 0.20,
                leftLabel: 'Shift Up',
                centerLabel: 'Center',
                rightLabel: 'Shift Down',
                readout:
                    '${_draftCustom.cameraShiftY >= 0 ? '+' : ''}${(_draftCustom.cameraShiftY * 100).round()}%',
                accent: accent,
                showReset: _draftCustom.cameraShiftY.abs() > 0.002,
                onReset: () => _updateCustom(
                  _draftCustom.copyWith(cameraShiftY: 0.0),
                ),
                onChanged: (v) => _updateCustom(
                  _draftCustom.copyWith(cameraShiftY: v),
                  haptic: false,
                ),
              ),
            ],
          ),
        ),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFFFCA5A5),
            side: BorderSide(
              color: const Color(0xFFEF4444).withValues(alpha: 0.45),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          icon: const Icon(Icons.restart_alt_rounded, size: 18),
          label: const Text(
            'Reset Body Proportions',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          onPressed: () {
            setState(() => _quickFaceZoom = false);
            _updateCustom(
              _draftCustom.copyWith(
                bodyWidthScale: 1.0,
                bodyHeightScale: 1.0,
                cameraFraming: 'full_body',
                cameraShiftY: 0.0,
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        _buildStudioCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'EQUIPPABLE BAGS (2 FREE • 3 PRO)',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.0,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'Clean default uniform — equip a campus or designer bag',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white.withValues(alpha: 0.62),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
              for (final bag in const <({
                String key,
                String label,
                String tag,
                bool proOnly,
                Color swatch,
              })>[
                (
                  key: 'none',
                  label: 'No Bag',
                  tag: 'CLEAN',
                  proOnly: false,
                  swatch: Color(0xFF475569),
                ),
                (
                  key: 'campus_classic',
                  label: 'Classic Campus',
                  tag: 'FREE',
                  proOnly: false,
                  swatch: Color(0xFF1E3A5F),
                ),
                (
                  key: 'street_swoosh',
                  label: 'Runner Sport',
                  tag: 'FREE',
                  proOnly: false,
                  swatch: Color(0xFF0F172A),
                ),
                (
                  key: 'pro_lv_monogram',
                  label: 'Heritage LV-Style',
                  tag: '👑 PRO',
                  proOnly: true,
                  swatch: Color(0xFF78350F),
                ),
                (
                  key: 'pro_3stripe_sport',
                  label: '3-Stripe Sport',
                  tag: '👑 PRO',
                  proOnly: true,
                  swatch: Color(0xFF1E293B),
                ),
                (
                  key: 'pro_royal_stripe',
                  label: 'Milan Web Pack',
                  tag: '👑 PRO',
                  proOnly: true,
                  swatch: Color(0xFF14532D),
                ),
              ])
                GestureDetector(
                  onTap: () async {
                    if (bag.proOnly && !_isPro) {
                      if (widget.onUpgradeToPro != null) {
                        final ok = await widget.onUpgradeToPro!();
                        if (ok && mounted) {
                          setState(() => _isPro = true);
                          _updateCustom(_draftCustom.copyWith(bagStyle: bag.key));
                        }
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Upgrade to Pro (\$3) to equip designer bags!'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                      return;
                    }
                    _updateCustom(_draftCustom.copyWith(bagStyle: bag.key));
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _draftCustom.bagStyle == bag.key
                          ? accent.withValues(alpha: 0.24)
                          : Colors.white.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _draftCustom.bagStyle == bag.key
                            ? accent
                            : (bag.proOnly && !_isPro
                                ? const Color(0xFFF59E0B).withValues(alpha: 0.45)
                                : Colors.white.withValues(alpha: 0.16)),
                        width: _draftCustom.bagStyle == bag.key ? 1.8 : 1.1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: bag.swatch,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.6),
                            ),
                          ),
                        ),
                        const SizedBox(width: 7),
                        Text(
                          bag.label,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 1.5,
                          ),
                          decoration: BoxDecoration(
                            color: bag.proOnly
                                ? const Color(0xFFF59E0B)
                                : Colors.white.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            bag.proOnly && !_isPro ? '🔒 PRO' : bag.tag,
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              color: bag.proOnly ? Colors.black : Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOutfitTab(Color accent) {
    final filteredSkins = kStudentAvatarSkins.where((skin) {
      if (_outfitFilter == 'uniform') return !skin.proOnly;
      if (_outfitFilter == 'pro') return skin.proOnly;
      return true;
    }).toList();

    const filterChips = <({String key, String label})>[
      (key: 'all', label: 'All'),
      (key: 'uniform', label: 'Uniform'),
      (key: 'pro', label: 'Pro'),
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
          child: Row(
            children: [
              for (int i = 0; i < filterChips.length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() => _outfitFilter = filterChips[i].key);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: _outfitFilter == filterChips[i].key
                            ? accent
                            : Colors.white.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: _outfitFilter == filterChips[i].key
                              ? accent
                              : Colors.white.withValues(alpha: 0.14),
                        ),
                      ),
                      child: Text(
                        filterChips[i].label,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          color: _outfitFilter == filterChips[i].key
                              ? (accent.computeLuminance() > 0.5
                                  ? Colors.black
                                  : Colors.white)
                              : const Color(0xFFCBD5E1),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: filteredSkins.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.66,
            ),
            itemBuilder: (context, index) {
              final skin = filteredSkins[index];
              final unlocked = _isUnlocked(skin);
              final selected = _selectedId == skin.id;

              return GestureDetector(
                onTap: () async {
                  if (unlocked) {
                    setState(() => _selectedId = skin.id);
                    widget.onSelectSkin(skin.id);
                    HapticFeedback.selectionClick();
                    return;
                  }
                  if (skin.proOnly && widget.onUpgradeToPro != null) {
                    final ok = await widget.onUpgradeToPro!();
                    if (ok && mounted) {
                      setState(() {
                        _isPro = true;
                        _selectedId = skin.id;
                      });
                      widget.onSelectSkin(skin.id);
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Reach Level ${skin.requiredLevel} to unlock ${skin.name}!',
                        ),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: selected
                          ? skin.accent
                          : Colors.white.withValues(alpha: 0.16),
                      width: selected ? 2.5 : 1.1,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        skin.assetPath,
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                      ),
                      Positioned(
                        left: 7,
                        top: 7,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: skin.proOnly
                                ? const Color(0xFFF59E0B)
                                : Colors.black.withValues(alpha: 0.72),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            skin.proOnly
                                ? '👑 PRO \$3'
                                : 'LVL ${skin.requiredLevel} FREE',
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w900,
                              color: skin.proOnly ? Colors.black : Colors.white,
                            ),
                          ),
                        ),
                      ),
                      if (!unlocked)
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.75),
                              shape: BoxShape.circle,
                              border: Border.all(color: skin.accent),
                            ),
                            child: Icon(
                              Icons.lock_rounded,
                              size: 15,
                              color: skin.accent,
                            ),
                          ),
                        ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(8, 18, 8, 8),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.90),
                              ],
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  skin.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              if (selected)
                                Icon(
                                  Icons.check_circle_rounded,
                                  size: 16,
                                  color: skin.accent,
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAuraTab(StudentAvatarSkin previewSkin, Color accent) {
    final auraSwatches = <({String key, String label, Color color})>[
      (key: 'auto', label: 'Auto', color: previewSkin.accent),
      (key: 'gold', label: 'Gold', color: const Color(0xFFFACC15)),
      (key: 'cyan', label: 'Cyan', color: const Color(0xFF38BDF8)),
      (key: 'emerald', label: 'Emerald', color: const Color(0xFF10B981)),
      (key: 'fire', label: 'Fire', color: const Color(0xFFF97316)),
      (key: 'amethyst', label: 'Amethyst', color: const Color(0xFFA855F7)),
      (key: 'crimson', label: 'Crimson', color: const Color(0xFFEF4444)),
    ];

    const auraStyleOptions = <({String key, String label, IconData icon})>[
      (key: 'sparks', label: 'Rising Sparks', icon: Icons.auto_awesome_rounded),
      (
        key: 'embers',
        label: 'Volcanic Embers',
        icon: Icons.local_fire_department_rounded,
      ),
      (key: 'halo_rings', label: 'Halo Rings', icon: Icons.blur_circular_rounded),
      (key: 'clean', label: 'Clean', icon: Icons.lens_blur_outlined),
    ];

    final frameStyleOptions = <({String key, String label, Color color})>[
      (key: 'auto', label: 'Auto', color: previewSkin.accent),
      (key: 'gold_24k', label: '24k Gold', color: const Color(0xFFFACC15)),
      (key: 'neon_cyan', label: 'Neon Cyan', color: const Color(0xFF22D3EE)),
      (
        key: 'royal_crimson',
        label: 'Royal Crimson',
        color: const Color(0xFFEF4444),
      ),
      (key: 'platinum', label: 'Platinum', color: const Color(0xFFE2E8F0)),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
      children: [
        _buildStudioCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSectionTitle(
                'AURA ENERGY COLOR',
                subtitle: 'Customize pedestal glow, energy particles & headset LEDs',
              ),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final opt in auraSwatches)
                    GestureDetector(
                      onTap: () => _updateCustom(
                        _draftCustom.copyWith(auraColorKey: opt.key),
                      ),
                      child: SizedBox(
                        width: 66,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 160),
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: opt.color,
                                border: Border.all(
                                  color: _draftCustom.auraColorKey == opt.key
                                      ? Colors.white
                                      : Colors.white.withValues(alpha: 0.28),
                                  width: _draftCustom.auraColorKey == opt.key
                                      ? 3.0
                                      : 1.4,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: opt.color.withValues(
                                      alpha: _draftCustom.auraColorKey == opt.key
                                          ? 0.72
                                          : 0.25,
                                    ),
                                    blurRadius:
                                        _draftCustom.auraColorKey == opt.key
                                            ? 14
                                            : 6,
                                  ),
                                ],
                              ),
                              child: _draftCustom.auraColorKey == opt.key
                                  ? Icon(
                                      Icons.check_rounded,
                                      size: 20,
                                      color: opt.color.computeLuminance() > 0.5
                                          ? Colors.black
                                          : Colors.white,
                                    )
                                  : null,
                            ),
                            const SizedBox(height: 5),
                            Text(
                              opt.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                color: _draftCustom.auraColorKey == opt.key
                                    ? Colors.white
                                    : const Color(0xFF94A3B8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        _buildStudioCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSectionTitle(
                'AURA PARTICLE STYLE',
                subtitle: 'Choose animated live stage effects around your avatar',
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final opt in auraStyleOptions)
                    _buildOptionChip(
                      label: opt.label,
                      icon: opt.icon,
                      selected: _draftCustom.auraStyle == opt.key,
                      accent: accent,
                      onTap: () => _updateCustom(
                        _draftCustom.copyWith(auraStyle: opt.key),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        _buildStudioCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSectionTitle(
                'SHOWCASE FRAME TRIM',
                subtitle: 'Set the glowing border trim around your Featured Avatar card',
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final opt in frameStyleOptions)
                    _buildOptionChip(
                      label: opt.label,
                      icon: Icons.border_outer_rounded,
                      swatchColor: opt.color,
                      selected: _draftCustom.frameStyle == opt.key,
                      accent: opt.color,
                      onTap: () => _updateCustom(
                        _draftCustom.copyWith(frameStyle: opt.key),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final previewSkin = kStudentAvatarSkins.firstWhere(
      (s) => s.id == _selectedId,
      orElse: () => kStudentAvatarSkins.first,
    );
    final auraColor = resolveAvatarAuraColor(_draftCustom, previewSkin.accent);
    final frameColor = resolveAvatarFrameColor(_draftCustom, previewSkin.accent);
    final doneFg =
        frameColor.computeLuminance() > 0.45 ? Colors.black : Colors.white;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E17),
      appBar: AppBar(
        backgroundColor: const Color(0xFF111827),
        foregroundColor: Colors.white,
        title: const Text(
          'Customize Avatar',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        actions: [
          IconButton(
            tooltip: 'Reset Face, Body & Aura',
            icon: const Icon(Icons.restart_alt_rounded),
            onPressed: () {
              setState(() => _quickFaceZoom = false);
              _updateCustom(const AvatarCustomization());
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Reset Face, Body & Aura to defaults.'),
                  behavior: SnackBarBehavior.floating,
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Center(
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: frameColor,
                  foregroundColor: doneFg,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  minimumSize: const Size(0, 32),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () => Navigator.of(context).pop(),
                child: const Text(
                  'Done',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 12.5,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Top 250px Live Preview Studio Stage (3D Drag Tilt + Portrait Showcase + Badges)
          GestureDetector(
            onPanUpdate: (d) {
              setState(() {
                _previewRotY =
                    (_previewRotY + d.delta.dx * 0.008).clamp(-0.26, 0.26);
                _previewRotX =
                    (_previewRotX - d.delta.dy * 0.006).clamp(-0.18, 0.18);
              });
            },
            onPanEnd: (_) => setState(() {
              _previewRotY = 0.0;
              _previewRotX = 0.0;
            }),
            child: Container(
              height: 250,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -0.15),
                  radius: 0.95,
                  colors: [
                    auraColor.withValues(alpha: 0.26),
                    const Color(0xFF0F172A),
                    const Color(0xFF070A12),
                  ],
                ),
                border: Border(
                  bottom: BorderSide(
                    color: Colors.white.withValues(alpha: 0.10),
                  ),
                ),
              ),
              child: Stack(
                children: [
                  // Centered Live Portrait Avatar Frame with 3D Drag Tilt
                  Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeOut,
                      child: Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()
                          ..setEntry(3, 2, 0.0018)
                          ..rotateY(_previewRotY)
                          ..rotateX(_previewRotX),
                        child: Container(
                          width: 176,
                          height: 234,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: frameColor,
                              width: 2.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: frameColor.withValues(alpha: 0.36),
                                blurRadius: 20,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: LivingAvatarMotionView(
                            assetPath: previewSkin.assetPath,
                            accent: previewSkin.accent,
                            animate: true,
                            customizationOverride: _quickFaceZoom
                                ? _draftCustom.copyWith(
                                    cameraFraming: 'face_closeup',
                                  )
                                : _draftCustom,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Top-Left Active Skin Name & Level Badge
                  Positioned(
                    left: 10,
                    top: 10,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 168),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.68),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: frameColor.withValues(alpha: 0.65),
                              ),
                            ),
                            child: Text(
                              previewSkin.name.toUpperCase(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.6,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.56),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'LVL ${widget.level} • DRAG 3D',
                            style: const TextStyle(
                              fontSize: 8.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF7DD3FC),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Top-Right Quick Face Zoom Preview Toggle
                  Positioned(
                    right: 10,
                    top: 10,
                    child: GestureDetector(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() => _quickFaceZoom = !_quickFaceZoom);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: _quickFaceZoom
                              ? const Color(0xFF38BDF8)
                              : Colors.black.withValues(alpha: 0.64),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: _quickFaceZoom
                                ? const Color(0xFFBAE6FD)
                                : Colors.white.withValues(alpha: 0.24),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _quickFaceZoom
                                  ? Icons.zoom_out_rounded
                                  : Icons.zoom_in_rounded,
                              size: 13,
                              color: _quickFaceZoom
                                  ? Colors.black
                                  : Colors.white,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _quickFaceZoom ? 'Full View' : 'Face Zoom',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                color: _quickFaceZoom
                                    ? Colors.black
                                    : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Clean 4-Tab Bar: FACE | BODY | OUTFIT | AURA
          Container(
            color: const Color(0xFF111827),
            child: TabBar(
              controller: _tabCtrl,
              indicatorColor: frameColor,
              indicatorWeight: 3.0,
              labelColor: Colors.white,
              unselectedLabelColor: const Color(0xFF94A3B8),
              labelStyle: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.9,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.7,
              ),
              tabs: const [
                Tab(
                  icon: Icon(Icons.face_retouching_natural_rounded, size: 18),
                  iconMargin: EdgeInsets.only(bottom: 3),
                  text: 'FACE',
                ),
                Tab(
                  icon: Icon(Icons.accessibility_new_rounded, size: 18),
                  iconMargin: EdgeInsets.only(bottom: 3),
                  text: 'BODY',
                ),
                Tab(
                  icon: Icon(Icons.checkroom_rounded, size: 18),
                  iconMargin: EdgeInsets.only(bottom: 3),
                  text: 'OUTFIT',
                ),
                Tab(
                  icon: Icon(Icons.auto_awesome_rounded, size: 18),
                  iconMargin: EdgeInsets.only(bottom: 3),
                  text: 'AURA',
                ),
              ],
            ),
          ),

          // Tab Views
          Expanded(
            child: TabBarView(
              controller: _tabCtrl,
              children: [
                _buildFaceTab(frameColor),
                _buildBodyTab(frameColor),
                _buildOutfitTab(frameColor),
                _buildAuraTab(previewSkin, auraColor),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
