import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

  Widget _buildApexBadgeHex({
    String? badgeId,
    String? emoji,
    String? title,
    Color? color,
    double size = 64,
  }) {
    final streakTier =
        badgeId != null ? perfectStreakTierForBadgeId(badgeId) : 0;
    if (streakTier > 0) {
      return Tooltip(
        message: title ?? 'Flawless Strike Badge',
        child: EvolvingPerfectStreakBadgeWidget(
          tier: streakTier,
          size: size,
          locked: false,
        ),
      );
    }
    final unlocked = emoji != null && emoji.isNotEmpty;
    final accent = color ?? const Color(0xFF64748B);
    final inner = size * 0.72;
    return Tooltip(
      message: unlocked ? (title ?? 'Earned Badge') : 'Locked Badge Slot',
      child: SizedBox(
        width: size,
        height: size,
        child: Center(
          child: Transform.rotate(
            angle: math.pi / 4,
            child: Container(
              width: inner,
              height: inner,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: unlocked
                      ? [
                          accent.withValues(alpha: 0.42),
                          const Color(0xFF0F172A),
                        ]
                      : const [Color(0xFF1E293B), Color(0xFF0B1120)],
                ),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: unlocked
                      ? accent.withValues(alpha: 0.95)
                      : Colors.white.withValues(alpha: 0.22),
                  width: unlocked ? 2.2 : 1.2,
                ),
                boxShadow: unlocked
                    ? [
                        BoxShadow(
                          color: accent.withValues(alpha: 0.36),
                          blurRadius: 12,
                        ),
                      ]
                    : null,
              ),
              child: Center(
                child: Transform.rotate(
                  angle: -math.pi / 4,
                  child: unlocked
                      ? Text(emoji, style: TextStyle(fontSize: size * 0.38))
                      : Icon(
                          Icons.shield_outlined,
                          size: size * 0.32,
                          color: Colors.white.withValues(alpha: 0.28),
                        ),
                ),
              ),
            ),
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
                  }
                  return picked != null;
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
                  }
                  return picked != null;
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
              // Tall Edge-to-Edge Standing Avatar Showcase (Tap = Full-Screen Living Viewer, Separate Edit Button = Dedicated Avatar Editor!)
              GestureDetector(
                onTap: () => _openAvatarFullScreenViewer(activeSkin, level),
                onLongPress: () => _openAvatarFullScreenViewer(activeSkin, level),
                child: Container(
                  height: avatarStageHeight,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: activeSkin.accent.withValues(alpha: 0.72),
                      width: 1.6,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: activeSkin.accent.withValues(alpha: 0.24),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Tall Full-Body Standing Realistic Avatar on Glowing Pedestal
                      Image.asset(
                        activeSkin.assetPath,
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                        filterQuality: FilterQuality.high,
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
                      // 3 BIGGER (64x64) Stacked Badges INSIDE the Left Edge of the Avatar Picture (Tap to Change Badge, Hold for 3D Touch!)
                      Positioned(
                        left: 10,
                        top: 14,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (int idx = 0; idx < slots.length; idx++) ...[
                              GestureDetector(
                                onTap: () => _openBadgeGalleryForSlot(idx),
                                child: _wrap3DTouch(
                                  category: 'Badge Slot ${idx + 1}',
                                  title:
                                      slots[idx]?.title ?? 'Empty Badge Slot',
                                  value: slots[idx]?.emoji ?? '🔒',
                                  detail: slots[idx] != null
                                      ? 'Tap to open the 3-column Animated Badge Gallery and swap this badge.'
                                      : 'Tap to open the 3-column Badge Gallery and equip any unlocked badge!',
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
                                    size: 64,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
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
                                  color: Colors.black.withValues(alpha: 0.72),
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
                                color: Colors.white.withValues(alpha: 0.28),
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
                      // Bottom Avatar Label + Separate Dedicated EDIT Button!
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(12, 28, 12, 10),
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                        color: activeSkin.accent,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () => _openDedicatedAvatarEditor(level),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: activeSkin.accent,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: activeSkin.accent
                                            .withValues(alpha: 0.35),
                                        blurRadius: 10,
                                      ),
                                    ],
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.edit_rounded,
                                        size: 14,
                                        color: Colors.black,
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        'Edit',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w900,
                                          color: Colors.black,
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

/// Living animated standing Avatar container used in the Isolated Avatar Room & PvP VS Screen!
class LivingAvatarMotionView extends StatefulWidget {
  final String assetPath;
  final Color accent;
  final bool animate;

  const LivingAvatarMotionView({
    super.key,
    required this.assetPath,
    required this.accent,
    this.animate = true,
  });

  @override
  State<LivingAvatarMotionView> createState() => _LivingAvatarMotionViewState();
}

class _LivingAvatarMotionViewState extends State<LivingAvatarMotionView>
    with SingleTickerProviderStateMixin {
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
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        final t = widget.animate ? _ctrl.value : 0.0;
        final breath = math.sin(t * 2 * math.pi);
        final scale = 1.0 + (breath * 0.018);
        final dy = breath * -4.0;
        return Stack(
          fit: StackFit.expand,
          children: [
            Transform.translate(
              offset: Offset(0, dy),
              child: Transform.scale(
                scale: scale,
                child: Image.asset(
                  widget.assetPath,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ),
            if (widget.animate)
              IgnorePointer(
                child: CustomPaint(
                  painter: _LivingPedestalParticlesPainter(
                    t: t,
                    color: widget.accent,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _LivingPedestalParticlesPainter extends CustomPainter {
  final double t;
  final Color color;

  const _LivingPedestalParticlesPainter({required this.t, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    // Rising golden holographic pedestal energy particles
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
    // Subtle diagonal ambient light sweep
    final sweepX = -size.width * 0.4 + t * size.width * 1.8;
    final sheen = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.transparent,
          Colors.white.withValues(alpha: 0.07),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromLTWH(sweepX, 0, size.width * 0.30, size.height),
      );
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), sheen);
  }

  @override
  bool shouldRepaint(covariant _LivingPedestalParticlesPainter old) =>
      old.t != t || old.color != color;
}

/// Distraction-Free Isolated Avatar Room — shows ONLY the living, breathing Avatar!
/// Drag to tilt in 3D perspective, pinch to zoom, tap anywhere to hide/show Back button.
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
  double _rotX = 0.0;
  bool _showBackOnly = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: () => setState(() => _showBackOnly = !_showBackOnly),
        onPanUpdate: (d) {
          setState(() {
            _rotY = (_rotY + d.delta.dx * 0.006).clamp(-0.32, 0.32);
            _rotX = (_rotX - d.delta.dy * 0.004).clamp(-0.20, 0.20);
          });
        },
        onPanEnd: (_) => setState(() {
          _rotY = 0;
          _rotX = 0;
        }),
        child: Stack(
          fit: StackFit.expand,
          children: [
            InteractiveViewer(
              minScale: 1.0,
              maxScale: 2.5,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                child: Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.0014)
                    ..rotateY(_rotY)
                    ..rotateX(_rotX),
                  child: LivingAvatarMotionView(
                    assetPath: widget.skin.assetPath,
                    accent: widget.skin.accent,
                    animate: true,
                  ),
                ),
              ),
            ),
            if (_showBackOnly)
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
          ],
        ),
      ),
    );
  }
}

/// Dedicated Full-Page Avatar Editor Screen (launched via the separate Edit button).
class _DedicatedAvatarEditorScreen extends StatefulWidget {
  final int level;
  final bool isProUnlocked;
  final String initialSkinId;
  final ValueChanged<String> onSelectSkin;
  final Future<bool> Function()? onUpgradeToPro;
  final Future<bool> Function()? onTakeSelfiePhoto;
  final Future<bool> Function()? onPickProfilePhoto;

  const _DedicatedAvatarEditorScreen({
    required this.level,
    required this.isProUnlocked,
    required this.initialSkinId,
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
    extends State<_DedicatedAvatarEditorScreen> {
  late String _selectedId;
  late bool _isPro;

  @override
  void initState() {
    super.initState();
    _selectedId = widget.initialSkinId;
    _isPro = widget.isProUnlocked;
  }

  bool _isUnlocked(StudentAvatarSkin skin) =>
      skin.proOnly ? _isPro : widget.level >= skin.requiredLevel;

  @override
  Widget build(BuildContext context) {
    final previewSkin = kStudentAvatarSkins.firstWhere(
      (s) => s.id == _selectedId,
      orElse: () => kStudentAvatarSkins.first,
    );

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E17),
      appBar: AppBar(
        backgroundColor: const Color(0xFF111827),
        foregroundColor: Colors.white,
        title: const Text(
          'Edit Avatar',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        actions: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'LVL ${widget.level}',
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF7DD3FC),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Live Preview Top Stage
          SizedBox(
            height: 230,
            child: Stack(
              fit: StackFit.expand,
              children: [
                LivingAvatarMotionView(
                  assetPath: previewSkin.assetPath,
                  accent: previewSkin.accent,
                  animate: true,
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(14, 24, 14, 10),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          const Color(0xFF0A0E17).withValues(alpha: 0.94),
                        ],
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                previewSkin.name.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                previewSkin.subtitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: Color(0xFF94A3B8),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Camera / Gallery Quick Row
          if (widget.onTakeSelfiePhoto != null ||
              widget.onPickProfilePhoto != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
              child: Row(
                children: [
                  if (widget.onTakeSelfiePhoto != null)
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF7DD3FC),
                          side: BorderSide(
                            color:
                                const Color(0xFF38BDF8).withValues(alpha: 0.5),
                          ),
                        ),
                        icon: const Icon(Icons.camera_alt_rounded, size: 17),
                        label: const Text(
                          'Take Photo',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        onPressed: () async {
                          final ok = await widget.onTakeSelfiePhoto!();
                          if (ok && context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Profile photo updated!'),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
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
                        ),
                        icon:
                            const Icon(Icons.photo_library_rounded, size: 17),
                        label: const Text(
                          'Upload Photo',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        onPressed: () async {
                          final ok = await widget.onPickProfilePhoto!();
                          if (ok && context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Profile photo updated!'),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        },
                      ),
                    ),
                ],
              ),
            ),
          // 10 Realistic Standing Avatars Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: kStudentAvatarSkins.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.66,
              ),
              itemBuilder: (context, index) {
                final skin = kStudentAvatarSkins[index];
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
                                color:
                                    skin.proOnly ? Colors.black : Colors.white,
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
      ),
    );
  }
}
