import '../utils/io_compat.dart';
import 'package:flutter/material.dart';
import '../widgets/liquid_glass_ui.dart';
import '../main.dart' show kBgColorOptions;

/// Dedicated full-page Appearance & UI settings screen opened from
/// Settings -> Appearance & UI.
class AppearanceSettingsScreen extends StatefulWidget {
  final String uiFontStyle;
  final AppVisualTheme uiTheme;
  final int bgColorIndex;
  final String customBgImagePath;
  final ValueChanged<String> onFontStyleChanged;
  final ValueChanged<AppVisualTheme>? onThemeChanged;
  final ValueChanged<int> onBgColorChanged;
  final Future<String?> Function() onPickCustomWallpaper;
  final VoidCallback onClearCustomWallpaper;
  final bool isProUnlocked;
  final Future<bool> Function()? onUpgradeToPro;

  const AppearanceSettingsScreen({
    super.key,
    required this.uiFontStyle,
    this.uiTheme = AppVisualTheme.liquidGlass,
    required this.bgColorIndex,
    required this.customBgImagePath,
    required this.onFontStyleChanged,
    this.onThemeChanged,
    required this.onBgColorChanged,
    required this.onPickCustomWallpaper,
    required this.onClearCustomWallpaper,
    this.isProUnlocked = true,
    this.onUpgradeToPro,
  });

  @override
  State<AppearanceSettingsScreen> createState() =>
      _AppearanceSettingsScreenState();
}

class _AppearanceSettingsScreenState extends State<AppearanceSettingsScreen> {
  static const List<String> _fontOptions = [
    'Default',
    'Casual',
    'Clean Sans',
    'Serif',
    'Monospace',
  ];

  late String _uiFontStyle;
  late AppVisualTheme _uiTheme;
  late int _bgColorIndex;
  late String _customBgImagePath;
  late bool _isProUnlocked;
  bool _pickingWallpaper = false;

  @override
  void initState() {
    super.initState();
    _uiFontStyle = _fontOptions.contains(widget.uiFontStyle)
        ? widget.uiFontStyle
        : 'Default';
    _uiTheme = widget.uiTheme;
    _bgColorIndex = widget.bgColorIndex.clamp(0, kBgColorOptions.length - 1);
    _customBgImagePath = widget.customBgImagePath;
    _isProUnlocked = widget.isProUnlocked;
  }

  @override
  void didUpdateWidget(covariant AppearanceSettingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.uiFontStyle != widget.uiFontStyle) {
      _uiFontStyle = _fontOptions.contains(widget.uiFontStyle)
          ? widget.uiFontStyle
          : 'Default';
    }
    if (oldWidget.uiTheme != widget.uiTheme) {
      _uiTheme = widget.uiTheme;
    }
    if (oldWidget.bgColorIndex != widget.bgColorIndex) {
      _bgColorIndex = widget.bgColorIndex.clamp(0, kBgColorOptions.length - 1);
    }
    if (oldWidget.customBgImagePath != widget.customBgImagePath) {
      _customBgImagePath = widget.customBgImagePath;
    }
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
      padding: const EdgeInsets.only(left: 2, bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 19, color: effectiveColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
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

  InputDecoration _buildThemedInputDecoration(
    AppVisualTheme activeTheme, {
    required String labelText,
    required IconData prefixIcon,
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
        fillColor = Colors.white.withValues(alpha: 0.94);
        enabledBorderColor = const Color(0xFF6366F1).withValues(alpha: 0.42);
        focusedBorderColor = const Color(0xFF4F46E5);
        iconColor = const Color(0xFF4338CA);
        labelColor = const Color(0xFF334155);
        floatingColor = const Color(0xFF3730A3);
      case AppVisualTheme.khmer:
        fillColor = const Color(0xFFFFFDF7);
        enabledBorderColor = const Color(0xFFE5C158);
        focusedBorderColor = const Color(0xFF9A3412);
        iconColor = const Color(0xFF92400E);
        labelColor = const Color(0xFF78350F);
        floatingColor = const Color(0xFF92400E);
      case AppVisualTheme.classic:
        fillColor = Colors.white;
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

  Widget _buildThemeOptionCard(
    AppVisualTheme themeOpt,
    double width,
    AppVisualTheme activeTheme,
  ) {
    final selected = _uiTheme == themeOpt;
    final accent = themeOpt == AppVisualTheme.khmer
        ? const Color(0xFF92400E)
        : themeOpt == AppVisualTheme.liquidGlass
            ? const Color(0xFF1D4ED8)
            : const Color(0xFF334155);
    final cardBg = themeOpt == AppVisualTheme.khmer
        ? const Color(0xFFFFFBEB)
        : themeOpt == AppVisualTheme.liquidGlass
            ? const Color(0xFFE0F2FE)
            : const Color(0xFFF8FAFC);
    final swatchColors = themeOpt == AppVisualTheme.khmer
        ? const [Color(0xFFF6D365), Color(0xFFD99B26)]
        : themeOpt == AppVisualTheme.liquidGlass
            ? const [Color(0xFF3E63DD), Color(0xFF22D3EE)]
            : const [Color(0xFFE2E8F0), Color(0xFF94A3B8)];
    final icon = themeOpt == AppVisualTheme.khmer
        ? Icons.temple_buddhist_rounded
        : themeOpt == AppVisualTheme.liquidGlass
            ? Icons.blur_on_rounded
            : Icons.layers_outlined;

    final unselectedBorder = activeTheme == AppVisualTheme.khmer
        ? const Color(0xFFE5C158)
        : const Color(0xFFCBD5E1);
    final fillColor = selected
        ? cardBg.withValues(alpha: 0.96)
        : Colors.white.withValues(alpha: 0.84);
    final borderColor = selected
        ? (themeOpt == AppVisualTheme.khmer
            ? const Color(0xFFD4AF37)
            : accent)
        : unselectedBorder;

    final isLockedProTheme =
        themeOpt == AppVisualTheme.khmer && !_isProUnlocked;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: width,
      constraints: const BoxConstraints(minHeight: 52),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: borderColor,
          width: selected ? 2.2 : 1.3,
        ),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: accent.withValues(alpha: 0.16),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Material(
        color: fillColor,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: ValueKey('theme_option_${themeOpt.name}'),
          borderRadius: BorderRadius.circular(16),
          onTap: () async {
            if (isLockedProTheme) {
              if (widget.onUpgradeToPro != null) {
                final unlocked = await widget.onUpgradeToPro!();
                if (unlocked && mounted) {
                  setState(() {
                    _isProUnlocked = true;
                    _uiTheme = themeOpt;
                  });
                  appVisualThemeNotifier.value = themeOpt;
                  widget.onThemeChanged?.call(themeOpt);
                }
              }
              return;
            }
            setState(() => _uiTheme = themeOpt);
            appVisualThemeNotifier.value = themeOpt;
            widget.onThemeChanged?.call(themeOpt);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: swatchColors,
                    ),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                  child: Icon(
                    isLockedProTheme ? Icons.lock_rounded : icon,
                    size: 15,
                    color: themeOpt == AppVisualTheme.classic
                        ? const Color(0xFF1E293B)
                        : Colors.white,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    appVisualThemeLabel(themeOpt),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 13.5,
                      color: accent,
                    ),
                  ),
                ),
                if (isLockedProTheme) ...[
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
                      ),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      '👑 PRO \$3',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ] else if (selected) ...[
                  const SizedBox(width: 6),
                  Icon(
                    Icons.check_circle_rounded,
                    size: 18,
                    color: accent,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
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
        final dropdownTextStyle =
            (Theme.of(context).textTheme.titleMedium ?? const TextStyle())
                .copyWith(
          fontSize: 14.5,
          fontWeight: FontWeight.w600,
          color: primaryTextColor,
        );
        final wallpaperBtnStyle = activeTheme == AppVisualTheme.liquidGlass
            ? OutlinedButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.90),
                foregroundColor: const Color(0xFF3730A3),
                side: BorderSide(
                  color: const Color(0xFF6366F1).withValues(alpha: 0.42),
                  width: 1.4,
                ),
              )
            : null;
        final removeWallpaperBtnStyle = activeTheme == AppVisualTheme.liquidGlass
            ? OutlinedButton.styleFrom(
                backgroundColor: const Color(0xF5FEF2F2),
                foregroundColor: const Color(0xFFB91C1C),
                side: BorderSide(
                  color: const Color(0xFFEF4444).withValues(alpha: 0.42),
                  width: 1.4,
                ),
              )
            : null;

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
                Icon(Icons.palette_outlined, color: appBarIconColor),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    'Appearance & UI',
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
                      // 1. Theme
                      _buildSectionCard(
                        contentPadding: cardPad,
                        children: [
                          _buildSectionHeader(
                            activeTheme: activeTheme,
                            icon: Icons.auto_awesome_rounded,
                            color: const Color(0xFF3730A3),
                            title: 'Theme',
                          ),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final scaledFont =
                                  MediaQuery.textScalerOf(context).scale(13.5);
                              final textScale = scaledFont / 13.5;
                              const spacing = 10.0;
                              final int columns;
                              if (constraints.maxWidth >= 520 &&
                                  textScale <= 1.35) {
                                columns = 3;
                              } else if (constraints.maxWidth >= 380 &&
                                  textScale <= 1.15) {
                                columns = 2;
                              } else {
                                columns = 1;
                              }
                              final tolerance = columns > 1 ? 0.5 : 0.0;
                              final cardWidth = ((constraints.maxWidth -
                                          spacing * (columns - 1) -
                                          tolerance) /
                                      columns)
                                  .clamp(0.0, constraints.maxWidth);
                              return Wrap(
                                spacing: spacing,
                                runSpacing: spacing,
                                children: AppVisualTheme.values
                                    .map(
                                      (themeOpt) => _buildThemeOptionCard(
                                        themeOpt,
                                        cardWidth,
                                        activeTheme,
                                      ),
                                    )
                                    .toList(),
                              );
                            },
                          ),
                        ],
                      ),

                      // 2. UI Font
                      _buildSectionCard(
                        contentPadding: cardPad,
                        children: [
                          DropdownButtonFormField<String>(
                            key: ValueKey('font_$_uiFontStyle'),
                            initialValue: _uiFontStyle,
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
                              labelText: 'UI Font',
                              prefixIcon: Icons.font_download_outlined,
                            ),
                            selectedItemBuilder: (context) => _fontOptions
                                .map(
                                  (font) => Align(
                                    alignment: AlignmentDirectional.centerStart,
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      alignment:
                                          AlignmentDirectional.centerStart,
                                      child: Text(font, maxLines: 1),
                                    ),
                                  ),
                                )
                                .toList(),
                            items: _fontOptions
                                .map(
                                  (font) => DropdownMenuItem<String>(
                                    value: font,
                                    child: Text(
                                      font,
                                      maxLines: 2,
                                      softWrap: true,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: (font) {
                              if (font != null) {
                                setState(() => _uiFontStyle = font);
                                widget.onFontStyleChanged(font);
                              }
                            },
                          ),
                        ],
                      ),

                      // 3. UI Background
                      _buildSectionCard(
                        contentPadding: cardPad,
                        children: [
                          _buildSectionHeader(
                            activeTheme: activeTheme,
                            icon: Icons.palette_outlined,
                            color: const Color(0xFF3730A3),
                            title: 'UI Background',
                          ),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Wrap(
                              key: ValueKey(
                                'bg_${_bgColorIndex}_${_customBgImagePath.isNotEmpty}',
                              ),
                              direction: Axis.horizontal,
                              alignment: WrapAlignment.start,
                              spacing: 12,
                              runSpacing: 12,
                              children:
                                  List.generate(kBgColorOptions.length, (i) {
                                final opt = kBgColorOptions[i];
                                final isSelected = _customBgImagePath.isEmpty &&
                                    _bgColorIndex == i;
                                final isDarkSwatch =
                                    opt.color.computeLuminance() < 0.35;
                                return Semantics(
                                  button: true,
                                  selected: isSelected,
                                  label: opt.name,
                                  child: InkWell(
                                    key: ValueKey('bg_swatch_$i'),
                                    borderRadius: BorderRadius.circular(24),
                                    onTap: () {
                                      setState(() {
                                        _bgColorIndex = i;
                                        _customBgImagePath = '';
                                      });
                                      widget.onBgColorChanged(i);
                                    },
                                    child: AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 180),
                                      width: 42,
                                      height: 42,
                                      decoration: BoxDecoration(
                                        color: opt.color,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: isSelected
                                              ? const Color(0xFF4F46E5)
                                              : Colors.grey.shade400,
                                          width: isSelected ? 3.0 : 1.5,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: isSelected
                                                ? const Color(0xFF4F46E5)
                                                    .withValues(alpha: 0.28)
                                                : Colors.black
                                                    .withValues(alpha: 0.08),
                                            blurRadius: isSelected ? 8 : 3,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: isSelected
                                          ? Icon(
                                              Icons.check_rounded,
                                              size: 22,
                                              color: isDarkSwatch
                                                  ? Colors.white
                                                  : const Color(0xFF4F46E5),
                                            )
                                          : null,
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ),
                        ],
                      ),

                      // 4. Wallpaper
                      _buildSectionCard(
                        contentPadding: cardPad,
                        children: [
                          _buildSectionHeader(
                            activeTheme: activeTheme,
                            icon: Icons.wallpaper_rounded,
                            color: const Color(0xFFC2410C),
                            title: 'Wallpaper',
                          ),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              OutlinedButton.icon(
                                style: wallpaperBtnStyle,
                                icon: const Icon(Icons.wallpaper, size: 18),
                                label:
                                    const Text('Insert Picture as Background'),
                                onPressed: () async {
                                  if (_pickingWallpaper) return;
                                  _pickingWallpaper = true;
                                  try {
                                    final savedPath =
                                        await widget.onPickCustomWallpaper();
                                    if (savedPath != null &&
                                        savedPath.isNotEmpty &&
                                        mounted) {
                                      setState(
                                        () => _customBgImagePath = savedPath,
                                      );
                                    }
                                  } finally {
                                    _pickingWallpaper = false;
                                  }
                                },
                              ),
                              if (_customBgImagePath.isNotEmpty)
                                OutlinedButton.icon(
                                  style: removeWallpaperBtnStyle,
                                  icon: const Icon(Icons.clear, size: 18),
                                  label:
                                      const Text('Remove Picture Background'),
                                  onPressed: () {
                                    setState(() => _customBgImagePath = '');
                                    widget.onClearCustomWallpaper();
                                  },
                                ),
                            ],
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
