import 'package:flutter/material.dart';
import '../widgets/liquid_glass_ui.dart';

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
  final int pendingHomeworkCount;
  final bool claimedDailyBonusToday;
  final int nextDailyBonusPts;
  final Future<void> Function()? onClaimDailyBonus;
  final VoidCallback? onOpenDailyActivity;
  final VoidCallback? onOpenHomework;
  final VoidCallback? onOpenRankings;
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
    this.pendingHomeworkCount = 0,
    this.claimedDailyBonusToday = false,
    this.nextDailyBonusPts = 10,
    this.onClaimDailyBonus,
    this.onOpenDailyActivity,
    this.onOpenHomework,
    this.onOpenRankings,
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
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _classCtrl.dispose();
    _dobCtrl.dispose();
    super.dispose();
  }

  bool get _hasUnsavedChanges =>
      _nameCtrl.text.trim() != _savedName ||
      _classCtrl.text.trim() != _savedClass ||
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
    final trimmedName = _nameCtrl.text.trim();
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
      studentClass: _classCtrl.text.trim(),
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

  Widget _statChip(String text, Color fg, Color bg) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: bg.withValues(alpha: 0.88),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withValues(alpha: 0.90)),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            color: fg,
          ),
        ),
      );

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
                  widget.isStudentOnlyDevice
                      ? 'Student Profile'
                      : 'Teacher Profile',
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
              padding: EdgeInsets.all(isCompactWidth ? 12 : 16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 1. Hero Student Card (Avatar + Identity + Stats)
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
                                          final picked =
                                              await widget.onPickProfilePhoto!();
                                          if (picked != null && mounted) {
                                            setState(() {
                                              _draftPhotoPath = picked.path;
                                              _draftAvatarBase64 = picked.base64;
                                              _draftAvatarDirty = true;
                                              _savedMessage = null;
                                            });
                                          }
                                        },
                                  child: Stack(
                                    children: [
                                      widget.avatarBuilder(
                                        radius: isCompactWidth ? 30 : 36,
                                        avatarEmojiOverride: _draftAvatarEmoji,
                                        photoPathOverride: _draftPhotoPath,
                                        avatarBase64Override: _draftAvatarBase64,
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
                                        _linkedGoogleAccount == 'Not signed in'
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
                            if (widget.isStudentOnlyDevice) ...[
                              const SizedBox(height: 14),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  Chip(
                                    visualDensity: VisualDensity.compact,
                                    backgroundColor: const Color(0xFFE0E7FF),
                                    side: const BorderSide(
                                      color: Color(0xFFC7D2FE),
                                    ),
                                    label: Text(
                                      '🏆 Rank ${widget.rankLabel}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 12.5,
                                        color: Color(0xFF3730A3),
                                      ),
                                    ),
                                  ),
                                  Chip(
                                    visualDensity: VisualDensity.compact,
                                    backgroundColor: const Color(0xFFFFEDD5),
                                    side: const BorderSide(
                                      color: Color(0xFFFED7AA),
                                    ),
                                    label: Text(
                                      '🔥 ${_displayStreakDays}d Streak',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 12.5,
                                        color: Color(0xFF9A3412),
                                      ),
                                    ),
                                  ),
                                  Chip(
                                    visualDensity: VisualDensity.compact,
                                    backgroundColor: const Color(0xFFFEF3C7),
                                    side: const BorderSide(
                                      color: Color(0xFFFDE68A),
                                    ),
                                    label: Text(
                                      '⭐ ${widget.totalStars} • 💎 ${widget.totalDiamonds}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 12.5,
                                        color: Color(0xFF92400E),
                                      ),
                                    ),
                                  ),
                                  Chip(
                                    visualDensity: VisualDensity.compact,
                                    backgroundColor: const Color(0xFFDCFCE7),
                                    side: const BorderSide(
                                      color: Color(0xFFBBF7D0),
                                    ),
                                    label: Text(
                                      '🏅 ${widget.unlockedBadgesCount}/${widget.totalBadgesCount} Badges',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 12.5,
                                        color: Color(0xFF166534),
                                      ),
                                    ),
                                  ),
                                  Chip(
                                    visualDensity: VisualDensity.compact,
                                    backgroundColor: const Color(0xFFCCFBF1),
                                    side: const BorderSide(
                                      color: Color(0xFF99F6E4),
                                    ),
                                    label: Text(
                                      '🎯 $_displayTotalPoints pts • 📚 ${widget.lessonsCompleted} tasks',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 12.5,
                                        color: Color(0xFF0F766E),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              if (widget.onClaimDailyBonus != null) ...[
                                const SizedBox(height: 12),
                                SizedBox(
                                  width: double.infinity,
                                  child: FilledButton.tonalIcon(
                                    key: const Key(
                                      'profile_claim_daily_bonus_chip',
                                    ),
                                    style: FilledButton.styleFrom(
                                      backgroundColor: _claimedDailyBonusToday
                                          ? const Color(0xFFDCFCE7)
                                          : const Color(0xFFE0E7FF),
                                      foregroundColor: _claimedDailyBonusToday
                                          ? const Color(0xFF166534)
                                          : const Color(0xFF312E81),
                                      disabledBackgroundColor:
                                          const Color(0xFFDCFCE7),
                                      disabledForegroundColor:
                                          const Color(0xFF166534),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 14,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                    onPressed: _claimedDailyBonusToday
                                        ? null
                                        : () async {
                                            await widget.onClaimDailyBonus!();
                                            if (!mounted) return;
                                            setState(() {
                                              _claimedDailyBonusToday = true;
                                              _displayTotalPoints +=
                                                  widget.nextDailyBonusPts;
                                              _displayStreakDays =
                                                  _displayStreakDays <= 0
                                                      ? 1
                                                      : _displayStreakDays + 1;
                                            });
                                          },
                                    icon: Icon(
                                      _claimedDailyBonusToday
                                          ? Icons.check_circle_rounded
                                          : Icons.card_giftcard_rounded,
                                      size: 20,
                                    ),
                                    label: Text(
                                      _claimedDailyBonusToday
                                          ? "Today's Daily Bonus Claimed ✓"
                                          : 'Claim Daily Bonus (+${widget.nextDailyBonusPts} pts)',
                                      style: const TextStyle(
                                        fontSize: 14.5,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                              if (widget.onOpenDailyActivity != null ||
                                  widget.onOpenHomework != null ||
                                  widget.onOpenRankings != null) ...[
                                const SizedBox(height: 12),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    if (widget.onOpenDailyActivity != null)
                                      FilledButton.icon(
                                        style: FilledButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 11,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          ),
                                        ),
                                        onPressed: () {
                                          Navigator.of(context)
                                              .pop(_buildSummary());
                                          widget.onOpenDailyActivity!();
                                        },
                                        icon: const Icon(
                                          Icons.auto_stories_rounded,
                                          size: 18,
                                        ),
                                        label: const Text(
                                          'Daily Activity',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                    if (widget.onOpenHomework != null)
                                      OutlinedButton.icon(
                                        style: OutlinedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 11,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          ),
                                        ),
                                        onPressed: () {
                                          Navigator.of(context)
                                              .pop(_buildSummary());
                                          widget.onOpenHomework!();
                                        },
                                        icon: const Icon(
                                          Icons.assignment_rounded,
                                          size: 18,
                                        ),
                                        label: Text(
                                          widget.pendingHomeworkCount > 0
                                              ? 'Homework (${widget.pendingHomeworkCount})'
                                              : 'Homework',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                    if (widget.onOpenRankings != null)
                                      OutlinedButton.icon(
                                        style: OutlinedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 11,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          ),
                                        ),
                                        onPressed: () {
                                          Navigator.of(context)
                                              .pop(_buildSummary());
                                          widget.onOpenRankings!();
                                        },
                                        icon: const Icon(
                                          Icons.emoji_events_rounded,
                                          size: 18,
                                        ),
                                        label: const Text(
                                          'Rankings',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ],
                            if (hasCustomPhoto || widget.onPickProfilePhoto != null) ...[
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  if (widget.onPickProfilePhoto != null)
                                    IconButton.filledTonal(
                                      tooltip: 'Upload Profile Photo',
                                      visualDensity: VisualDensity.compact,
                                      icon: const Icon(
                                        Icons.camera_alt_rounded,
                                        size: 18,
                                      ),
                                      onPressed: () async {
                                        final picked =
                                            await widget.onPickProfilePhoto!();
                                        if (picked != null && mounted) {
                                          setState(() {
                                            _draftPhotoPath = picked.path;
                                            _draftAvatarBase64 = picked.base64;
                                            _draftAvatarDirty = true;
                                            _savedMessage = null;
                                          });
                                        }
                                      },
                                    ),
                                  if (hasCustomPhoto) ...[
                                    const SizedBox(width: 6),
                                    TextButton.icon(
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
                                  ],
                                ],
                              ),
                            ],
                            if (widget.isStudentOnlyDevice) ...[
                              const SizedBox(height: 12),
                              widget.characterDropdownBuilder(
                                currentEmoji: _draftAvatarEmoji.trim(),
                                hasCustomPhoto: hasCustomPhoto,
                                labelText: 'Earned Profile Badge (Optional)',
                                onChanged: (val) {
                                  setState(() {
                                    _draftAvatarEmoji = val;
                                    if (val.isNotEmpty) {
                                      _draftPhotoPath = '';
                                      _draftAvatarBase64 = '';
                                      _draftGmailPhotoUrl = '';
                                    }
                                    _draftAvatarDirty = true;
                                    _savedMessage = null;
                                  });
                                },
                              ),
                            ],
                          ],
                        ),
                      ),

                      // 2. Editable Profile Details (Drafts until Saved)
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
                              Icons.badge_outlined,
                              Colors.indigo,
                              'Profile Details',
                            ),
                            TextField(
                              controller: _nameCtrl,
                              onChanged: (_) => setState(() {
                                _savedMessage = null;
                              }),
                              decoration: InputDecoration(
                                labelText: widget.isStudentOnlyDevice
                                    ? 'Student Name (Shown on Rankings & Top Bar)'
                                    : 'Teacher Name (Shown on Top Bar)',
                                prefixIcon: const Icon(Icons.person_outline),
                                isDense: true,
                              ),
                            ),
                            const SizedBox(height: 12),
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final classField = TextField(
                                  controller: _classCtrl,
                                  onChanged: (_) => setState(() {
                                    _savedMessage = null;
                                  }),
                                  decoration: const InputDecoration(
                                    labelText: 'Class (e.g. 11A (2026))',
                                    prefixIcon: Icon(Icons.class_outlined),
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
