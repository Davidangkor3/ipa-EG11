import '../utils/io_compat.dart';
import 'package:flutter/material.dart';
import 'appearance_settings_screen.dart';
import 'student_profile_screen.dart';
import '../widgets/liquid_glass_ui.dart';

import '../main.dart' show VoiceRecognitionMode, kBgColorOptions;

/// Dedicated full-page Settings screen replacing the legacy popup AlertDialog.
/// Every toggle, dropdown, and action updates both local state and the parent
/// state + persistence immediately.
class SettingsScreen extends StatefulWidget {
  final bool isStudentOnlyDevice;
  final String currentStudentName;
  final String linkedGoogleAccount;
  final Widget profileAvatar;
  final String teacherModePassword;
  final bool isSyncing;
  final String syncStatus;
  final bool hapticsEnabled;
  final bool screenTransitionsEnabled;
  final bool notificationVoiceEnabled;
  final VoiceRecognitionMode voiceMode;
  final String uiFontStyle;
  final AppVisualTheme uiTheme;
  final int bgColorIndex;
  final String customBgImagePath;
  final String aboutPhotoPath;

  final VoidCallback onSwitchStudentProfile;
  final ValueChanged<BuildContext>? onSwitchStudentProfileWithContext;
  final Future<bool> Function()? onVerifyTeacherCodeForProfile;
  final VoidCallback? onAddNewStudentProfile;
  final VoidCallback onLinkGmailProfile;
  final ValueChanged<BuildContext>? onLinkGmailProfileWithContext;
  final Future<StudentProfileScreenSummary?> Function(
      BuildContext settingsContext)? onOpenStudentProfileScreen;
  final ValueChanged<String> onStudentNameChanged;
  final Future<String> Function() onSyncNow;
  final VoidCallback onOpenLeaderboard;
  final ValueChanged<BuildContext>? onOpenLeaderboardWithContext;
  final ValueChanged<String> onTeacherPasswordChanged;
  final Future<void> Function(String nextPassword)
      onSaveAndSyncTeacherPassword;
  final ValueChanged<bool> onHapticsChanged;
  final ValueChanged<bool> onScreenTransitionsChanged;
  final ValueChanged<bool>? onNotificationVoiceChanged;
  final ValueChanged<VoiceRecognitionMode> onVoiceModeChanged;
  final ValueChanged<String> onFontStyleChanged;
  final ValueChanged<AppVisualTheme>? onThemeChanged;
  final ValueChanged<int> onBgColorChanged;
  final Future<String?> Function() onPickCustomWallpaper;
  final VoidCallback onClearCustomWallpaper;
  final VoidCallback onViewAboutDetails;
  final ValueChanged<BuildContext>? onViewAboutDetailsWithContext;
  final String appVersionLabel;
  final String yearCreatedLabel;
  final bool isProUnlocked;
  final Future<bool> Function()? onUpgradeToPro;
  final Future<void> Function({
    required int ratingStars,
    required String difficulty,
    required String comment,
    required bool anonymous,
  })? onSubmitStudentFeedback;

  const SettingsScreen({
    super.key,
    required this.isStudentOnlyDevice,
    required this.currentStudentName,
    required this.linkedGoogleAccount,
    required this.profileAvatar,
    required this.teacherModePassword,
    required this.isSyncing,
    required this.syncStatus,
    required this.hapticsEnabled,
    required this.screenTransitionsEnabled,
    this.notificationVoiceEnabled = true,
    required this.voiceMode,
    required this.uiFontStyle,
    this.uiTheme = AppVisualTheme.liquidGlass,
    required this.bgColorIndex,
    required this.customBgImagePath,
    required this.aboutPhotoPath,
    required this.onSwitchStudentProfile,
    this.onSwitchStudentProfileWithContext,
    this.onVerifyTeacherCodeForProfile,
    this.onAddNewStudentProfile,
    required this.onLinkGmailProfile,
    this.onLinkGmailProfileWithContext,
    this.onOpenStudentProfileScreen,
    required this.onStudentNameChanged,
    required this.onSyncNow,
    required this.onOpenLeaderboard,
    this.onOpenLeaderboardWithContext,
    required this.onTeacherPasswordChanged,
    required this.onSaveAndSyncTeacherPassword,
    required this.onHapticsChanged,
    required this.onScreenTransitionsChanged,
    this.onNotificationVoiceChanged,
    required this.onVoiceModeChanged,
    required this.onFontStyleChanged,
    this.onThemeChanged,
    required this.onBgColorChanged,
    required this.onPickCustomWallpaper,
    required this.onClearCustomWallpaper,
    required this.onViewAboutDetails,
    this.onViewAboutDetailsWithContext,
    this.appVersionLabel = 'v2.0.0',
    this.yearCreatedLabel = '2026',
    this.isProUnlocked = true,
    this.onUpgradeToPro,
    this.onSubmitStudentFeedback,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController _studentNameCtrl;
  late TextEditingController _teacherPassCtrl;
  late Widget _profileAvatar;
  late bool _isSyncing;
  late bool _hapticsEnabled;
  late bool _screenTransitionsEnabled;
  late bool _notificationVoiceEnabled;
  late VoiceRecognitionMode _voiceMode;
  late String _uiFontStyle;
  late int _bgColorIndex;
  late String _customBgImagePath;
  bool _savingTeacherPass = false;
  bool _verifyingTeacherCode = false;

  @override
  void initState() {
    super.initState();
    _profileAvatar = widget.profileAvatar;
    _studentNameCtrl = TextEditingController(text: widget.currentStudentName);
    _teacherPassCtrl = TextEditingController(text: widget.teacherModePassword);
    _isSyncing = widget.isSyncing;
    _hapticsEnabled = widget.hapticsEnabled;
    _screenTransitionsEnabled = widget.screenTransitionsEnabled;
    _notificationVoiceEnabled = widget.notificationVoiceEnabled;
    _voiceMode = widget.voiceMode;
    _uiFontStyle = widget.uiFontStyle;
    _bgColorIndex = widget.bgColorIndex.clamp(0, kBgColorOptions.length - 1);
    _customBgImagePath = widget.customBgImagePath;
  }

  @override
  void didUpdateWidget(covariant SettingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.uiFontStyle != widget.uiFontStyle) {
      _uiFontStyle = widget.uiFontStyle;
    }
    if (oldWidget.bgColorIndex != widget.bgColorIndex) {
      _bgColorIndex = widget.bgColorIndex.clamp(0, kBgColorOptions.length - 1);
    }
    if (oldWidget.customBgImagePath != widget.customBgImagePath) {
      _customBgImagePath = widget.customBgImagePath;
    }
  }

  @override
  void dispose() {
    _studentNameCtrl.dispose();
    _teacherPassCtrl.dispose();
    super.dispose();
  }

  Future<bool> _verifyTeacherCodeIfNeeded() async {
    if (!widget.isStudentOnlyDevice) return true;
    if (_verifyingTeacherCode) return false;
    _verifyingTeacherCode = true;
    try {
      return await (widget.onVerifyTeacherCodeForProfile?.call() ??
          Future<bool>.value(false));
    } finally {
      _verifyingTeacherCode = false;
    }
  }

  Future<void> _handleSwitchStudentProfile(BuildContext tileContext) async {
    if (widget.isStudentOnlyDevice) {
      final verified = await _verifyTeacherCodeIfNeeded();
      if (!verified || !mounted || !tileContext.mounted) return;
    }
    if (widget.onSwitchStudentProfileWithContext != null) {
      widget.onSwitchStudentProfileWithContext!(tileContext);
    } else {
      widget.onSwitchStudentProfile();
    }
  }

  Future<void> _handleAddNewStudentProfile(BuildContext tileContext) async {
    if (widget.isStudentOnlyDevice) {
      final verified = await _verifyTeacherCodeIfNeeded();
      if (!verified || !mounted || !tileContext.mounted) return;
    }
    final onAddNewProfile = widget.onAddNewStudentProfile;
    if (onAddNewProfile == null) return;
    final navigator = Navigator.of(tileContext);
    if (navigator.canPop()) {
      navigator.pop();
    }
    onAddNewProfile();
  }

  Widget _buildAboutMetaChip({
    required AppVisualTheme activeTheme,
    required IconData icon,
    required String text,
  }) {
    final accentColor = activeTheme == AppVisualTheme.khmer
        ? const Color(0xFF92400E)
        : const Color(0xFF4338CA);
    final textColor = activeTheme == AppVisualTheme.khmer
        ? const Color(0xFF451A03)
        : const Color(0xFF334155);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: accentColor),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: textColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader({
    required AppVisualTheme activeTheme,
    required IconData icon,
    required Color color,
    required String title,
  }) {
    final effectiveColor = activeTheme == AppVisualTheme.khmer
        ? const Color(0xFF92400E)
        : color;
    final titleColor = activeTheme == AppVisualTheme.khmer
        ? const Color(0xFF451A03)
        : const Color(0xFF0F172A);
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 19, color: effectiveColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 14.5,
                color: titleColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required List<Widget> children,
    double contentPadding = 16,
  }) {
    return LiquidGlassContainer(
      margin: const EdgeInsets.only(bottom: 18),
      borderRadius: 26,
      blurSigma: 22,
      // Normalized to 0.64 frosted glass alpha so dark & blue backdrops keep >= 5:1 contrast.
      opacity: 0.86,
      tintColor: Colors.white,
      borderColor: Colors.white.withValues(alpha: 0.92),
      child: Material(
        type: MaterialType.transparency,
        child: Padding(
          padding: EdgeInsets.all(contentPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ),
    );
  }

  Widget _buildActionTileCard({
    required AppVisualTheme activeTheme,
    required Color classicBg,
    required Color classicBorder,
    required Color glassBorder,
    EdgeInsetsGeometry margin = EdgeInsets.zero,
    required Widget child,
  }) {
    final radius = activeTheme == AppVisualTheme.classic ? 12.0 : 16.0;
    final bgColor = activeTheme == AppVisualTheme.liquidGlass
        ? Color.lerp(classicBg, Colors.white, 0.25)!.withValues(alpha: 0.86)
        : activeTheme == AppVisualTheme.khmer
            ? Color.lerp(classicBg, const Color(0xFFFFFBEB), 0.55)!
            : classicBg;
    final borderColor = activeTheme == AppVisualTheme.khmer
        ? const Color(0xFFE5C158)
        : activeTheme == AppVisualTheme.liquidGlass
            ? glassBorder
            : classicBorder;

    return Card(
      color: bgColor,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      margin: margin,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: BorderSide(color: borderColor),
      ),
      child: child,
    );
  }

  InputDecoration _buildThemedInputDecoration(
    AppVisualTheme activeTheme, {
    required String labelText,
    required IconData prefixIcon,
    Widget? suffixIcon,
    bool isReadOnly = false,
  }) {
    final radius = activeTheme == AppVisualTheme.classic ? 10.0 : 14.0;
    final borderRadius = BorderRadius.circular(radius);

    final Color fillColor;
    final Color enabledBorderColor;
    final Color focusedBorderColor;
    final Color iconColor;
    final Color labelColor;
    final Color floatingColor;

    switch (activeTheme) {
      case AppVisualTheme.liquidGlass:
        fillColor = isReadOnly
            ? const Color(0xECF1F5F9)
            : Colors.white.withValues(alpha: 0.94);
        enabledBorderColor = isReadOnly
            ? const Color(0xFF94A3B8).withValues(alpha: 0.72)
            : const Color(0xFF6366F1).withValues(alpha: 0.42);
        focusedBorderColor =
            isReadOnly ? const Color(0xFF64748B) : const Color(0xFF4F46E5);
        iconColor =
            isReadOnly ? const Color(0xFF475569) : const Color(0xFF4338CA);
        labelColor = const Color(0xFF334155);
        floatingColor =
            isReadOnly ? const Color(0xFF334155) : const Color(0xFF3730A3);
      case AppVisualTheme.khmer:
        fillColor = const Color(0xFFFFFDF7);
        enabledBorderColor = const Color(0xFFE5C158);
        focusedBorderColor = const Color(0xFF9A3412);
        iconColor = const Color(0xFF92400E);
        labelColor = const Color(0xFF78350F);
        floatingColor = const Color(0xFF92400E);
      case AppVisualTheme.classic:
        fillColor = isReadOnly ? const Color(0xFFF8FAFC) : Colors.white;
        enabledBorderColor = const Color(0xFF94A3B8);
        focusedBorderColor = const Color(0xFF4F46E5);
        iconColor = const Color(0xFF475569);
        labelColor = const Color(0xFF334155);
        floatingColor = const Color(0xFF3730A3);
    }

    final enabledBorder = UnderlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(color: enabledBorderColor, width: 1.4),
    );
    final focusedBorder = UnderlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(color: focusedBorderColor, width: 2.0),
    );

    return InputDecoration(
      labelText: labelText,
      prefixIcon: Icon(prefixIcon, color: iconColor),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: fillColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      labelStyle: TextStyle(
        color: labelColor,
        fontWeight: FontWeight.w600,
      ),
      floatingLabelStyle: TextStyle(
        color: floatingColor,
        fontWeight: FontWeight.w700,
      ),
      border: enabledBorder,
      enabledBorder: enabledBorder,
      focusedBorder: focusedBorder,
    );
  }

  Future<void> _openStudentFeedbackDialog() async {
    if (widget.onSubmitStudentFeedback == null) return;
    int stars = 5;
    String difficulty = 'Just Right';
    bool anonymous = false;
    final commentCtrl = TextEditingController();
    final submitted = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.rate_review_rounded, color: Color(0xFFB45309)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Student Feedback Survey',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17),
                ),
              ),
            ],
          ),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    '1. How helpful are the lessons & app?',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (i) {
                      final starVal = i + 1;
                      return IconButton(
                        key: Key('feedback_star_$starVal'),
                        icon: Icon(
                          starVal <= stars
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          color: const Color(0xFFF59E0B),
                          size: 32,
                        ),
                        onPressed: () => setDialogState(() => stars = starVal),
                      );
                    }),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    '2. Lesson / Test Difficulty:',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    children: ['Too Easy', 'Just Right', 'Too Hard'].map((d) {
                      return ChoiceChip(
                        label: Text(d),
                        selected: difficulty == d,
                        onSelected: (_) => setDialogState(() => difficulty = d),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    key: const Key('feedback_comment_input'),
                    controller: commentCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Comments or Suggestions (Optional)',
                      hintText: 'What did you like or find confusing?',
                    ),
                  ),
                  const SizedBox(height: 6),
                  SwitchListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Send Anonymously',
                      style:
                          TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
                    ),
                    value: anonymous,
                    onChanged: (v) => setDialogState(() => anonymous = v),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton.icon(
              key: const Key('feedback_submit_btn'),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF15803D),
              ),
              icon: const Icon(Icons.send_rounded, size: 17),
              label: const Text('Submit Feedback'),
              onPressed: () => Navigator.pop(ctx, true),
            ),
          ],
        ),
      ),
    );
    final note = commentCtrl.text.trim();
    commentCtrl.dispose();

    if (submitted == true && mounted) {
      await widget.onSubmitStudentFeedback!(
        ratingStars: stars,
        difficulty: difficulty,
        comment: note,
        anonymous: anonymous,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Color(0xFF15803D),
            content: Text('✅ Thank you! Your feedback was sent to your teacher.'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = kBgColorOptions[_bgColorIndex].color;
    final hasCustomWallpaper = _customBgImagePath.isNotEmpty &&
        File(_customBgImagePath).existsSync();
    final isDarkBg = !hasCustomWallpaper && bgColor.computeLuminance() < 0.35;
    final isCompactWidth = MediaQuery.sizeOf(context).width < 380;
    final cardPad = isCompactWidth ? 12.0 : 16.0;

    return ValueListenableBuilder<AppVisualTheme>(
      valueListenable: appVisualThemeNotifier,
      builder: (context, activeTheme, _) {
        final isDarkGlassBar =
            activeTheme == AppVisualTheme.liquidGlass && isDarkBg;
        final appBarFg = isDarkGlassBar
            ? Colors.white
            : activeTheme == AppVisualTheme.khmer
                ? const Color(0xFF451A03)
                : const Color(0xFF0F172A);
        final appBarIconColor = isDarkGlassBar
            ? const Color(0xFFBFDBFE)
            : activeTheme == AppVisualTheme.khmer
                ? const Color(0xFF92400E)
                : const Color(0xFF3730A3);
        final primaryTextColor = activeTheme == AppVisualTheme.khmer
            ? const Color(0xFF451A03)
            : const Color(0xFF0F172A);
        final fieldTextStyle =
            (Theme.of(context).textTheme.bodyLarge ?? const TextStyle())
                .copyWith(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: primaryTextColor,
        );
        final dropdownTextStyle =
            (Theme.of(context).textTheme.titleMedium ?? const TextStyle())
                .copyWith(
          fontSize: 14.5,
          fontWeight: FontWeight.w600,
          color: primaryTextColor,
        );
        final dividerColor = activeTheme == AppVisualTheme.liquidGlass
            ? const Color(0xFF6366F1).withValues(alpha: 0.16)
            : activeTheme == AppVisualTheme.khmer
                ? const Color(0xFFD4AF37).withValues(alpha: 0.35)
                : null;

        const voiceModes = <({VoiceRecognitionMode mode, String label})>[
          (
            mode: VoiceRecognitionMode.combined,
            label: 'Online & Offline Combined',
          ),
          (
            mode: VoiceRecognitionMode.online,
            label: 'Online Recognition',
          ),
          (
            mode: VoiceRecognitionMode.offline,
            label: 'Offline Recognition',
          ),
        ];

        return Scaffold(
          backgroundColor: bgColor,
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: appBarFg,
            flexibleSpace: LiquidGlassAppBarBackground(isDark: isDarkGlassBar),
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.settings_rounded, color: appBarIconColor),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    'Settings',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: appBarFg,
                    ),
                  ),
                ),
              ],
            ),
          ),
          body: LiquidGlassBackdrop(
            baseColor: bgColor,
            customBgImagePath: hasCustomWallpaper ? _customBgImagePath : '',
            child: SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: ListView(
                    padding: EdgeInsets.fromLTRB(
                      isCompactWidth ? 12 : 16,
                      isCompactWidth ? 14 : 18,
                      isCompactWidth ? 12 : 16,
                      32,
                    ),
                    children: [
                      // 1. Account & Profiles
                      _buildSectionCard(
                        contentPadding: cardPad,
                        children: [
                          _buildSectionHeader(
                            activeTheme: activeTheme,
                            icon: Icons.manage_accounts_rounded,
                            color: const Color(0xFF3730A3),
                            title: 'Account & Profiles',
                          ),
                          _buildActionTileCard(
                            activeTheme: activeTheme,
                            classicBg: const Color(0xFFEEF2FF),
                            classicBorder: Colors.indigo.shade200,
                            glassBorder:
                                const Color(0xFF6366F1).withValues(alpha: 0.30),
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              key: const ValueKey(
                                'settings_switch_profile_tile',
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 4,
                              ),
                              leading: CircleAvatar(
                                backgroundColor: Colors.indigo.shade100,
                                child: const Icon(
                                  Icons.switch_account_rounded,
                                  color: Colors.indigo,
                                ),
                              ),
                              title: Text(
                                'Switch Student Profile',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14,
                                  color: primaryTextColor,
                                ),
                              ),
                              subtitle: widget.isStudentOnlyDevice
                                  ? Text(
                                      'Locked to 1 student profile (Teacher code required)',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w600,
                                        color:
                                            activeTheme == AppVisualTheme.khmer
                                                ? const Color(0xFF92400E)
                                                : const Color(0xFF475569),
                                      ),
                                    )
                                  : null,
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (widget.isStudentOnlyDevice) ...[
                                    Icon(
                                      Icons.lock_outline_rounded,
                                      size: 16,
                                      color: activeTheme == AppVisualTheme.khmer
                                          ? const Color(0xFF92400E)
                                          : const Color(0xFF64748B),
                                    ),
                                    const SizedBox(width: 4),
                                  ],
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    color: activeTheme == AppVisualTheme.khmer
                                        ? const Color(0xFF92400E)
                                        : Colors.indigo,
                                  ),
                                ],
                              ),
                              onTap: () => _handleSwitchStudentProfile(context),
                            ),
                          ),
                          _buildActionTileCard(
                            activeTheme: activeTheme,
                            classicBg: const Color(0xFFECFDF5),
                            classicBorder: Colors.green.shade200,
                            glassBorder:
                                const Color(0xFF10B981).withValues(alpha: 0.30),
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              key: const ValueKey(
                                'settings_add_new_profile_tile',
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 4,
                              ),
                              leading: CircleAvatar(
                                backgroundColor: Colors.green.shade100,
                                child: Icon(
                                  Icons.person_add_alt_1_rounded,
                                  color: Colors.green.shade800,
                                ),
                              ),
                              title: Text(
                                'Add New Profile',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14,
                                  color: primaryTextColor,
                                ),
                              ),
                              subtitle: widget.isStudentOnlyDevice
                                  ? Text(
                                      'Teacher code required',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w600,
                                        color:
                                            activeTheme == AppVisualTheme.khmer
                                                ? const Color(0xFF92400E)
                                                : const Color(0xFF475569),
                                      ),
                                    )
                                  : null,
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (widget.isStudentOnlyDevice) ...[
                                    Icon(
                                      Icons.lock_outline_rounded,
                                      size: 16,
                                      color: activeTheme == AppVisualTheme.khmer
                                          ? const Color(0xFF92400E)
                                          : const Color(0xFF64748B),
                                    ),
                                    const SizedBox(width: 4),
                                  ],
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    color: activeTheme == AppVisualTheme.khmer
                                        ? const Color(0xFF92400E)
                                        : Colors.green.shade700,
                                  ),
                                ],
                              ),
                              onTap: () => _handleAddNewStudentProfile(context),
                            ),
                          ),
                          _buildActionTileCard(
                            activeTheme: activeTheme,
                            classicBg: const Color(0xFFF0FDFA),
                            classicBorder: Colors.teal.shade200,
                            glassBorder:
                                const Color(0xFF0D9488).withValues(alpha: 0.30),
                            margin: const EdgeInsets.only(bottom: 14),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 4,
                              ),
                              leading: _profileAvatar,
                              title: Text(
                                widget.isStudentOnlyDevice
                                    ? 'Student Profile'
                                    : 'Teacher Profile',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14,
                                  color: primaryTextColor,
                                ),
                              ),
                              trailing: Icon(
                                Icons.chevron_right_rounded,
                                color: activeTheme == AppVisualTheme.khmer
                                    ? const Color(0xFF92400E)
                                    : Colors.teal,
                              ),
                              onTap: () async {
                                if (widget.onOpenStudentProfileScreen != null) {
                                  final summary =
                                      await widget.onOpenStudentProfileScreen!(
                                    context,
                                  );
                                  if (summary != null && mounted) {
                                    setState(() {
                                      _studentNameCtrl.text =
                                          summary.studentName;
                                      _profileAvatar = summary.profileAvatar;
                                    });
                                  }
                                } else if (widget
                                        .onLinkGmailProfileWithContext !=
                                    null) {
                                  widget.onLinkGmailProfileWithContext!(
                                    context,
                                  );
                                } else {
                                  widget.onLinkGmailProfile();
                                }
                              },
                            ),
                          ),
                          TextField(
                            controller: _studentNameCtrl,
                            readOnly: widget.isStudentOnlyDevice,
                            style: fieldTextStyle,
                            decoration: _buildThemedInputDecoration(
                              activeTheme,
                              labelText: 'Active Student Name',
                              prefixIcon: Icons.person,
                              isReadOnly: widget.isStudentOnlyDevice,
                            ),
                            onChanged: (v) {
                              if (!widget.isStudentOnlyDevice &&
                                  v.trim().isNotEmpty) {
                                widget.onStudentNameChanged(v.trim());
                              }
                            },
                          ),
                        ],
                      ),

                      // 2. Sync & Rankings
                      _buildSectionCard(
                        contentPadding: cardPad,
                        children: [
                          _buildSectionHeader(
                            activeTheme: activeTheme,
                            icon: Icons.sync_rounded,
                            color: const Color(0xFF1D4ED8),
                            title: 'Sync & Rankings',
                          ),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: activeTheme == AppVisualTheme.liquidGlass
                                  ? const Color(0xD8EFF6FF)
                                  : activeTheme == AppVisualTheme.khmer
                                      ? const Color(0xFFFFFBEB)
                                      : const Color(0xFFEFF6FF),
                              borderRadius: BorderRadius.circular(
                                activeTheme == AppVisualTheme.classic ? 12 : 16,
                              ),
                              border: Border.all(
                                color: activeTheme == AppVisualTheme.khmer
                                    ? const Color(0xFFE5C158)
                                    : activeTheme == AppVisualTheme.liquidGlass
                                        ? const Color(0xFF3B82F6)
                                            .withValues(alpha: 0.28)
                                        : Colors.indigo.shade100,
                              ),
                            ),
                            child: Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: [
                                FilledButton.tonalIcon(
                                  icon: _isSyncing
                                      ? const SizedBox(
                                          width: 16,
                                          height: 16,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : const Icon(
                                          Icons.sync,
                                          color: Colors.indigo,
                                        ),
                                  label: Text(
                                    _isSyncing ? 'Syncing...' : 'Sync Now',
                                  ),
                                  onPressed: _isSyncing
                                      ? null
                                      : () async {
                                          setState(() => _isSyncing = true);
                                          try {
                                            await widget.onSyncNow();
                                          } finally {
                                            if (mounted) {
                                              setState(
                                                  () => _isSyncing = false);
                                            }
                                          }
                                        },
                                ),
                                FilledButton.tonalIcon(
                                  icon: const Icon(
                                    Icons.emoji_events,
                                    color: Colors.amber,
                                  ),
                                  label: const Text('Student Leaderboard'),
                                  onPressed: () {
                                    if (widget.onOpenLeaderboardWithContext !=
                                        null) {
                                      widget.onOpenLeaderboardWithContext!(
                                        context,
                                      );
                                    } else {
                                      widget.onOpenLeaderboard();
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      // 3. Teacher Security (only when not student-only device)
                      if (!widget.isStudentOnlyDevice)
                        _buildSectionCard(
                          contentPadding: cardPad,
                          children: [
                            _buildSectionHeader(
                              activeTheme: activeTheme,
                              icon: Icons.admin_panel_settings_rounded,
                              color: const Color(0xFF5B21B6),
                              title: 'Teacher Security',
                            ),
                            TextField(
                              controller: _teacherPassCtrl,
                              style: fieldTextStyle,
                              decoration: _buildThemedInputDecoration(
                                activeTheme,
                                labelText: 'Teacher Password',
                                prefixIcon: Icons.admin_panel_settings,
                                suffixIcon: IconButton(
                                  tooltip: 'Save & Sync Teacher Password',
                                  icon: _savingTeacherPass
                                      ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Icon(
                                          Icons.save,
                                          color: activeTheme ==
                                                  AppVisualTheme.khmer
                                              ? const Color(0xFF92400E)
                                              : Colors.indigo,
                                        ),
                                  onPressed: _savingTeacherPass
                                      ? null
                                      : () async {
                                          final nextPass =
                                              _teacherPassCtrl.text.trim();
                                          if (nextPass.isEmpty) return;
                                          final messenger =
                                              ScaffoldMessenger.of(context);
                                          setState(
                                              () => _savingTeacherPass = true);
                                          try {
                                            await widget
                                                .onSaveAndSyncTeacherPassword(
                                              nextPass,
                                            );
                                            if (mounted) {
                                              messenger.showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Teacher Mode password updated to "$nextPass" and synced!',
                                                  ),
                                                  behavior:
                                                      SnackBarBehavior.floating,
                                                ),
                                              );
                                            }
                                          } finally {
                                            if (mounted) {
                                              setState(() =>
                                                  _savingTeacherPass = false);
                                            }
                                          }
                                        },
                                ),
                              ),
                              onChanged: (v) {
                                if (v.trim().isNotEmpty) {
                                  widget.onTeacherPasswordChanged(v.trim());
                                }
                              },
                            ),
                          ],
                        ),

                      // 4. Experience & Voice
                      _buildSectionCard(
                        contentPadding: cardPad,
                        children: [
                          _buildSectionHeader(
                            activeTheme: activeTheme,
                            icon: Icons.tune_rounded,
                            color: const Color(0xFF0F766E),
                            title: 'Experience & Voice',
                          ),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            title: Text(
                              'Haptic Vibration Feedback',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: primaryTextColor,
                              ),
                            ),
                            value: _hapticsEnabled,
                            onChanged: (val) {
                              setState(() => _hapticsEnabled = val);
                              widget.onHapticsChanged(val);
                            },
                          ),
                          Divider(height: 12, color: dividerColor),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            title: Text(
                              'Screen Transitions',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: primaryTextColor,
                              ),
                            ),
                            value: _screenTransitionsEnabled,
                            onChanged: (val) {
                              setState(() => _screenTransitionsEnabled = val);
                              widget.onScreenTransitionsChanged(val);
                            },
                          ),
                          Divider(height: 12, color: dividerColor),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            title: Text(
                              'Read Notifications Aloud',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: primaryTextColor,
                              ),
                            ),
                            value: _notificationVoiceEnabled,
                            onChanged: (val) {
                              setState(() => _notificationVoiceEnabled = val);
                              widget.onNotificationVoiceChanged?.call(val);
                            },
                          ),
                          const SizedBox(height: 12),
                          DropdownButtonFormField<VoiceRecognitionMode>(
                            key: ValueKey('voice_${_voiceMode.name}'),
                            initialValue: _voiceMode,
                            isExpanded: true,
                            itemHeight: null,
                            style: dropdownTextStyle,
                            elevation:
                                activeTheme == AppVisualTheme.liquidGlass
                                    ? 12
                                    : 8,
                            borderRadius: BorderRadius.circular(
                              activeTheme == AppVisualTheme.liquidGlass
                                  ? 18
                                  : activeTheme == AppVisualTheme.khmer
                                      ? 16
                                      : 12,
                            ),
                            dropdownColor:
                                activeTheme == AppVisualTheme.liquidGlass
                                    ? const Color(0xF8F4F9FF)
                                    : activeTheme == AppVisualTheme.khmer
                                        ? const Color(0xFCFFFDF7)
                                        : Colors.white,
                            focusColor: activeTheme == AppVisualTheme.khmer
                                ? const Color(0x26D4AF37)
                                : const Color(0x1F4F46E5),
                            iconEnabledColor:
                                activeTheme == AppVisualTheme.khmer
                                    ? const Color(0xFF92400E)
                                    : const Color(0xFF4338CA),
                            decoration: _buildThemedInputDecoration(
                              activeTheme,
                              labelText: 'Voice Recognition Mode',
                              prefixIcon: Icons.mic_none_rounded,
                            ),
                            selectedItemBuilder: (context) => voiceModes
                                .map(
                                  (entry) => Align(
                                    alignment: AlignmentDirectional.centerStart,
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      alignment:
                                          AlignmentDirectional.centerStart,
                                      child: Text(entry.label, maxLines: 1),
                                    ),
                                  ),
                                )
                                .toList(),
                            items: voiceModes
                                .map(
                                  (entry) => DropdownMenuItem(
                                    value: entry.mode,
                                    child: Text(
                                      entry.label,
                                      maxLines: 2,
                                      softWrap: true,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: (val) {
                              if (val != null) {
                                setState(() => _voiceMode = val);
                                widget.onVoiceModeChanged(val);
                              }
                            },
                          ),
                        ],
                      ),

                      // 5. Appearance & UI (Dedicated Screen)
                      _buildSectionCard(
                        contentPadding: cardPad,
                        children: [
                          _buildSectionHeader(
                            activeTheme: activeTheme,
                            icon: Icons.palette_outlined,
                            color: const Color(0xFFC2410C),
                            title: 'Appearance',
                          ),
                          _buildActionTileCard(
                            activeTheme: activeTheme,
                            classicBg: const Color(0xFFFFF7ED),
                            classicBorder: Colors.deepOrange.shade200,
                            glassBorder:
                                const Color(0xFFEA580C).withValues(alpha: 0.30),
                            child: ListTile(
                              key: const ValueKey('settings_appearance_tile'),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 4,
                              ),
                              leading: CircleAvatar(
                                backgroundColor: Colors.deepOrange.shade100,
                                child: const Icon(
                                  Icons.palette_rounded,
                                  color: Colors.deepOrange,
                                ),
                              ),
                              title: Text(
                                'Appearance & UI',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14,
                                  color: primaryTextColor,
                                ),
                              ),
                              trailing: Icon(
                                Icons.chevron_right_rounded,
                                color: activeTheme == AppVisualTheme.khmer
                                    ? const Color(0xFF92400E)
                                    : Colors.deepOrange,
                              ),
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => AppearanceSettingsScreen(
                                      uiFontStyle: _uiFontStyle,
                                      uiTheme: activeTheme,
                                      bgColorIndex: _bgColorIndex,
                                      customBgImagePath: _customBgImagePath,
                                      isProUnlocked: widget.isProUnlocked,
                                      onUpgradeToPro: widget.onUpgradeToPro,
                                      onFontStyleChanged: (font) {
                                        if (mounted) {
                                          setState(() => _uiFontStyle = font);
                                        }
                                        widget.onFontStyleChanged(font);
                                      },
                                      onThemeChanged: (theme) {
                                        widget.onThemeChanged?.call(theme);
                                      },
                                      onBgColorChanged: (idx) {
                                        if (mounted) {
                                          setState(() {
                                            _bgColorIndex = idx;
                                            _customBgImagePath = '';
                                          });
                                        }
                                        widget.onBgColorChanged(idx);
                                      },
                                      onPickCustomWallpaper: () async {
                                        final saved = await widget
                                            .onPickCustomWallpaper();
                                        if (saved != null &&
                                            saved.isNotEmpty &&
                                            mounted) {
                                          setState(
                                            () => _customBgImagePath = saved,
                                          );
                                        }
                                        return saved;
                                      },
                                      onClearCustomWallpaper: () {
                                        if (mounted) {
                                          setState(
                                            () => _customBgImagePath = '',
                                          );
                                        }
                                        widget.onClearCustomWallpaper();
                                      },
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),

                      // 5.5 Student Feedback Survey
                      if (widget.onSubmitStudentFeedback != null)
                        _buildSectionCard(
                          contentPadding: cardPad,
                          children: [
                            _buildActionTileCard(
                              activeTheme: activeTheme,
                              classicBg: const Color(0xFFFEF3C7),
                              classicBorder: const Color(0xFFF59E0B),
                              glassBorder: const Color(0xFFD97706)
                                  .withValues(alpha: 0.35),
                              child: ListTile(
                                key: const Key('settings_student_feedback_tile'),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 4,
                                ),
                                leading: const CircleAvatar(
                                  backgroundColor: Color(0xFFFDE68A),
                                  child: Icon(
                                    Icons.rate_review_rounded,
                                    color: Color(0xFFB45309),
                                  ),
                                ),
                                title: Text(
                                  'Send Feedback Survey',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14,
                                    color: primaryTextColor,
                                  ),
                                ),
                                subtitle: const Text(
                                  'Rate lessons & share suggestions with your teacher',
                                  style: TextStyle(fontSize: 11.5),
                                ),
                                trailing: const Icon(
                                  Icons.chevron_right_rounded,
                                  color: Color(0xFFB45309),
                                ),
                                onTap: _openStudentFeedbackDialog,
                              ),
                            ),
                          ],
                        ),

                      // 6. About
                      _buildSectionCard(
                        contentPadding: cardPad,
                        children: [
                          _buildActionTileCard(
                            activeTheme: activeTheme,
                            classicBg: const Color(0xFFEFF6FF),
                            classicBorder: Colors.indigo.shade100,
                            glassBorder:
                                const Color(0xFF6366F1).withValues(alpha: 0.28),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 4,
                              ),
                              leading: CircleAvatar(
                                backgroundColor: Colors.indigo.shade100,
                                child: const Icon(
                                  Icons.info_outline_rounded,
                                  color: Colors.indigo,
                                ),
                              ),
                              title: Text(
                                'About',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14,
                                  color: primaryTextColor,
                                ),
                              ),
                              trailing: Icon(
                                Icons.chevron_right_rounded,
                                color: activeTheme == AppVisualTheme.khmer
                                    ? const Color(0xFF92400E)
                                    : Colors.indigo,
                              ),
                              onTap: () {
                                if (widget.onViewAboutDetailsWithContext !=
                                    null) {
                                  widget.onViewAboutDetailsWithContext!(
                                    context,
                                  );
                                } else {
                                  widget.onViewAboutDetails();
                                }
                              },
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            key: const ValueKey('settings_about_metadata'),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: activeTheme == AppVisualTheme.khmer
                                  ? const Color(0xFFFFFBEB)
                                  : activeTheme == AppVisualTheme.liquidGlass
                                      ? const Color(0xCCF8FAFC)
                                      : const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(
                                activeTheme == AppVisualTheme.classic ? 10 : 14,
                              ),
                              border: Border.all(
                                color: activeTheme == AppVisualTheme.khmer
                                    ? const Color(0xFFE5C158)
                                    : activeTheme == AppVisualTheme.liquidGlass
                                        ? const Color(0xFF6366F1)
                                            .withValues(alpha: 0.18)
                                        : const Color(0xFFE2E8F0),
                              ),
                            ),
                            child: Wrap(
                              spacing: 14,
                              runSpacing: 6,
                              children: [
                                _buildAboutMetaChip(
                                  activeTheme: activeTheme,
                                  icon: Icons.verified_outlined,
                                  text:
                                      'App Version: ${widget.appVersionLabel}',
                                ),
                                _buildAboutMetaChip(
                                  activeTheme: activeTheme,
                                  icon: Icons.calendar_today_rounded,
                                  text:
                                      'Year Created: ${widget.yearCreatedLabel}',
                                ),
                              ],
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
        );
      },
    );
  }
}
