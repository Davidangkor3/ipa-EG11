import 'dart:io';
import 'dart:ui' show ImageFilter;
import 'package:flutter/cupertino.dart'
    show CupertinoThemeData, CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';

/// Visual UI themes selectable from Settings -> Theme.
enum AppVisualTheme {
  liquidGlass,
  classic,
  khmer,
}

/// Live global notifier so every screen (Dashboard, Settings, Student Profile,
/// Unit Tests, Flashcards, dialogs) updates instantaneously on Theme change.
final ValueNotifier<AppVisualTheme> appVisualThemeNotifier =
    ValueNotifier<AppVisualTheme>(AppVisualTheme.liquidGlass);

/// Parses a persisted string value into [AppVisualTheme].
AppVisualTheme parseAppVisualTheme(String? raw) {
  switch ((raw ?? '').trim().toLowerCase()) {
    case 'classic':
    case 'old':
    case 'standard':
      return AppVisualTheme.classic;
    case 'khmer':
    case 'khmer_style':
    case 'khmerstyle':
    case 'heritage':
      return AppVisualTheme.khmer;
    case 'liquidglass':
    case 'liquid_glass':
    case 'glass':
    default:
      return AppVisualTheme.liquidGlass;
  }
}

/// Human-readable title for each [AppVisualTheme].
String appVisualThemeLabel(AppVisualTheme theme) {
  switch (theme) {
    case AppVisualTheme.classic:
      return 'Classic';
    case AppVisualTheme.liquidGlass:
      return 'Glass UI';
    case AppVisualTheme.khmer:
      return 'Khmer Style';
  }
}

/// Short description shown under each option in Settings -> Theme.
String appVisualThemeDescription(AppVisualTheme theme) {
  switch (theme) {
    case AppVisualTheme.classic:
      return 'Original crisp standard cards & bars';
    case AppVisualTheme.liquidGlass:
      return 'Translucent iOS Liquid Glass & specular light';
    case AppVisualTheme.khmer:
      return 'Angkor royal gold filigree & lotus silk';
  }
}

/// Shared color & shape helpers for list/grid cards that stay in sync with Theme.
Color appThemedCardColor(
  AppVisualTheme theme, {
  Color? glassTint,
  Color? classicColor,
  Color? khmerColor,
}) {
  switch (theme) {
    case AppVisualTheme.classic:
      return classicColor ?? Colors.white;
    case AppVisualTheme.liquidGlass:
      return (glassTint ?? Colors.white).withValues(alpha: 0.54);
    case AppVisualTheme.khmer:
      return (khmerColor ?? const Color(0xFFFFFBF0)).withValues(alpha: 0.94);
  }
}

RoundedRectangleBorder appThemedCardShape(
  AppVisualTheme theme, {
  Color? classicBorderColor,
  double radius = 24,
}) {
  switch (theme) {
    case AppVisualTheme.classic:
      return RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius.clamp(14, 20)),
        side: BorderSide(
          color: classicBorderColor ?? const Color(0xFFE2E8F0),
          width: 1.6,
        ),
      );
    case AppVisualTheme.liquidGlass:
      return RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: BorderSide(
          color: Colors.white.withValues(alpha: 0.80),
          width: 1.5,
        ),
      );
    case AppVisualTheme.khmer:
      return RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: const BorderSide(
          color: Color(0xFFD4AF37),
          width: 1.8,
        ),
      );
  }
}

/// Applies the Cambodian Khmer typography hierarchy cleanly:
/// - **Moul Light (`MoulLight`)** on large titles/headlines
/// - **Bokor (`Bokor`)** on ALL student names across the app
/// - **Battambang (`Battambang`)** clean sans-serif on general Khmer body/labels.
const List<String> kKhmerTitleFontFallback = ['MoulLight', 'Battambang'];
const List<String> kKhmerBodyFontFallback = ['Battambang'];
const List<String> kKhmerNameFontFallback = ['Bokor', 'Battambang'];

ThemeData _applyKhmerTitleTypography(ThemeData base) {
  TextStyle? withTitleFallback(TextStyle? s) =>
      (s ?? const TextStyle()).copyWith(
        fontFamilyFallback: kKhmerTitleFontFallback,
      );
  TextStyle? withBodyFallback(TextStyle? s) =>
      (s ?? const TextStyle()).copyWith(
        fontFamilyFallback: kKhmerBodyFontFallback,
      );
  final t = base.textTheme;
  return base.copyWith(
    textTheme: t.copyWith(
      displayLarge: withTitleFallback(t.displayLarge),
      displayMedium: withTitleFallback(t.displayMedium),
      displaySmall: withTitleFallback(t.displaySmall),
      headlineLarge: withTitleFallback(t.headlineLarge),
      headlineMedium: withTitleFallback(t.headlineMedium),
      headlineSmall: withTitleFallback(t.headlineSmall),
      titleLarge: withTitleFallback(t.titleLarge),
      titleMedium: withBodyFallback(t.titleMedium),
      titleSmall: withBodyFallback(t.titleSmall),
      bodyLarge: withBodyFallback(t.bodyLarge),
      bodyMedium: withBodyFallback(t.bodyMedium),
      bodySmall: withBodyFallback(t.bodySmall),
      labelLarge: withBodyFallback(t.labelLarge),
      labelMedium: withBodyFallback(t.labelMedium),
      labelSmall: withBodyFallback(t.labelSmall),
    ),
    appBarTheme: base.appBarTheme.copyWith(
      titleTextStyle: (base.appBarTheme.titleTextStyle ??
              t.titleLarge ??
              const TextStyle(fontSize: 20, fontWeight: FontWeight.w800))
          .copyWith(fontFamilyFallback: kKhmerTitleFontFallback),
    ),
  );
}

/// Builds the Material + Cupertino theme matching [theme].
ThemeData buildAppTheme({
  required AppVisualTheme theme,
  required ColorScheme colorScheme,
  String? fontFamily,
}) {
  return _applyKhmerTitleTypography(
    _buildBaseAppTheme(
      theme: theme,
      colorScheme: colorScheme,
      fontFamily: fontFamily,
    ),
  );
}

ThemeData _buildBaseAppTheme({
  required AppVisualTheme theme,
  required ColorScheme colorScheme,
  String? fontFamily,
}) {
  if (theme == AppVisualTheme.classic) {
    return ThemeData(
      fontFamily: fontFamily,
      colorScheme: colorScheme,
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFF3F6FF),
      appBarTheme: const AppBarTheme(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        foregroundColor: Color(0xFF0F172A),
        elevation: 1,
        scrolledUnderElevation: 2,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0xFFE2E8F0), width: 1.2),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFFF8FAFC),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFCBD5E1)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        contentPadding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
        border: UnderlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFCBD5E1), width: 1.4),
        ),
        enabledBorder: UnderlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFCBD5E1), width: 1.4),
        ),
        focusedBorder: UnderlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 2.0),
        ),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.windows: ZoomPageTransitionsBuilder(),
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }

  if (theme == AppVisualTheme.khmer) {
    const khmerPrimary = Color(0xFF9A3412); // Royal temple crimson-amber
    const khmerGold = Color(0xFFD4AF37); // Antique Angkor gold
    final khmerScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFFB45309),
      primary: const Color(0xFF92400E),
      secondary: const Color(0xFF7F1D1D),
      surface: const Color(0xFFFFFBF0),
    );
    return ThemeData(
      fontFamily: fontFamily,
      colorScheme: khmerScheme,
      useMaterial3: true,
      cupertinoOverrideTheme: const CupertinoThemeData(
        primaryColor: khmerPrimary,
      ),
      scaffoldBackgroundColor: const Color(0xFFFFFBF2),
      appBarTheme: const AppBarTheme(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Color(0xECFFFBEB),
        foregroundColor: Color(0xFF451A03),
        elevation: 0,
        scrolledUnderElevation: 0,
        shape: Border(
          bottom: BorderSide(color: khmerGold, width: 1.6),
        ),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xF5FFFDF5),
        surfaceTintColor: Colors.transparent,
        elevation: 2,
        shadowColor: const Color(0x2892400E),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: khmerGold, width: 1.6),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: const Color(0xFCFFFDF7),
        surfaceTintColor: Colors.transparent,
        elevation: 16,
        shadowColor: const Color(0x3378350F),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: khmerGold, width: 2),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: const Color(0xFAFFFBEB),
        surfaceTintColor: Colors.transparent,
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: khmerGold, width: 1.4),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xEE451A03),
        contentTextStyle: const TextStyle(
          color: Color(0xFFFEF3C7),
          fontWeight: FontWeight.w700,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: khmerGold, width: 1.2),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFFFEF3C7).withValues(alpha: 0.72),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: khmerGold, width: 1.1),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF92400E),
          foregroundColor: const Color(0xFFFFFBEB),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: const Color(0xFFFFFBEB),
          foregroundColor: const Color(0xFF78350F),
          side: const BorderSide(color: khmerGold, width: 1.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFFFFDF7),
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        contentPadding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
        border: UnderlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE5C158), width: 1.4),
        ),
        enabledBorder: UnderlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE5C158), width: 1.4),
        ),
        focusedBorder: UnderlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: khmerPrimary, width: 2.0),
        ),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.windows: ZoomPageTransitionsBuilder(),
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }

  return buildLiquidGlassTheme(
    colorScheme: colorScheme,
    fontFamily: fontFamily,
  );
}

/// Builds the Material + Cupertino-infused iOS Liquid Glass [ThemeData].
ThemeData buildLiquidGlassTheme({
  required ColorScheme colorScheme,
  String? fontFamily,
}) {
  final primarySeed = colorScheme.primary;
  return ThemeData(
    fontFamily: fontFamily,
    colorScheme: colorScheme,
    useMaterial3: true,
    cupertinoOverrideTheme: CupertinoThemeData(
      primaryColor: primarySeed,
    ),
    scaffoldBackgroundColor: const Color(0xFF476AE8),
    appBarTheme: const AppBarTheme(
      surfaceTintColor: Colors.transparent,
      backgroundColor: Color(0x4DFFFFFF),
      foregroundColor: Color(0xFF0F172A),
      elevation: 0,
      scrolledUnderElevation: 0,
      shape: Border(
        bottom: BorderSide(color: Color(0xB8FFFFFF), width: 1.2),
      ),
    ),
    cardTheme: CardThemeData(
      color: const Color(0x8AFFFFFF),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(26),
        side: const BorderSide(color: Color(0xCCFFFFFF), width: 1.5),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: const Color(0xEDF0F7FF),
      surfaceTintColor: Colors.transparent,
      elevation: 22,
      shadowColor: const Color(0x3D0B2559),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
        side: const BorderSide(color: Color(0xF5FFFFFF), width: 1.8),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: const Color(0xECEDF5FF),
      surfaceTintColor: Colors.transparent,
      elevation: 14,
      shadowColor: const Color(0x330B2559),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: Color(0xEEFFFFFF), width: 1.5),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: const Color(0xD60B1E4D),
      contentTextStyle: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(999),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.42), width: 1.2),
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        ),
        side: WidgetStatePropertyAll(
          BorderSide(color: Colors.white.withValues(alpha: 0.80), width: 1.3),
        ),
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const Color(0xD94361EE);
          }
          return Colors.white.withValues(alpha: 0.42);
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.white;
          }
          return const Color(0xFF0F172A);
        }),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: Colors.white.withValues(alpha: 0.48),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(999),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.80), width: 1.2),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.white.withValues(alpha: 0.40),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.82), width: 1.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.85),
      floatingLabelBehavior: FloatingLabelBehavior.auto,
      contentPadding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
      border: UnderlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFCBD5E1), width: 1.4),
      ),
      enabledBorder: UnderlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFCBD5E1), width: 1.4),
      ),
      focusedBorder: UnderlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: primarySeed, width: 2.0),
      ),
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.windows: ZoomPageTransitionsBuilder(),
        TargetPlatform.android: ZoomPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
  );
}

/// Theme-reactive ambient backdrop supporting Classic, iOS Liquid Glass, and Khmer Heritage.
class LiquidGlassBackdrop extends StatelessWidget {
  final Color baseColor;
  final String customBgImagePath;
  final Widget child;

  const LiquidGlassBackdrop({
    super.key,
    required this.baseColor,
    this.customBgImagePath = '',
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppVisualTheme>(
      valueListenable: appVisualThemeNotifier,
      builder: (context, activeTheme, _) {
        final hasCustomWallpaper = customBgImagePath.isNotEmpty &&
            File(customBgImagePath).existsSync();
        final isClassicWhite = baseColor.toARGB32() == 0xFFFFFFFF;
        final isDarkBg =
            !hasCustomWallpaper && baseColor.computeLuminance() < 0.35;

        Widget backgroundLayer;
        if (hasCustomWallpaper) {
          backgroundLayer = Stack(
            fit: StackFit.expand,
            children: [
              Image.file(
                File(customBgImagePath),
                fit: BoxFit.cover,
              ),
              if (activeTheme != AppVisualTheme.classic)
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: activeTheme == AppVisualTheme.khmer
                          ? const [
                              Color(0x28FEF3C7),
                              Color(0x22451A03),
                            ]
                          : [
                              Colors.white.withValues(alpha: 0.12),
                              Colors.black.withValues(alpha: 0.08),
                            ],
                    ),
                  ),
                ),
            ],
          );
        } else if (activeTheme == AppVisualTheme.classic) {
          backgroundLayer = DecoratedBox(
            decoration: BoxDecoration(color: baseColor),
          );
        } else if (activeTheme == AppVisualTheme.khmer) {
          final List<Color> khmerOverlay = isClassicWhite
              ? const [
                  Color(0x28FFFDF4),
                  Color(0x1AFEF6DC),
                  Color(0x2EF5E3B3),
                ]
              : isDarkBg
                  ? [
                      baseColor.withValues(alpha: 0.72),
                      Color.lerp(baseColor, const Color(0xFF451A03), 0.35)!
                          .withValues(alpha: 0.68),
                      Color.lerp(baseColor, const Color(0xFF7F1D1D), 0.25)!
                          .withValues(alpha: 0.72),
                    ]
                  : [
                      baseColor.withValues(alpha: 0.42),
                      Color.lerp(baseColor, const Color(0xFFFEF3C7), 0.45)!
                          .withValues(alpha: 0.38),
                    ];

          backgroundLayer = Stack(
            fit: StackFit.expand,
            children: [
              const ColoredBox(color: Color(0xFFF6E9BE)),
              Positioned.fill(
                child: Image.asset(
                  'assets/khmer_bg_pattern.jpg',
                  repeat: ImageRepeat.repeat,
                  scale: 1.8,
                  filterQuality: FilterQuality.medium,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: khmerOverlay,
                  ),
                ),
              ),
              IgnorePointer(
                child: CustomPaint(
                  painter: _KhmerMandalaBackdropPainter(
                    color: const Color(0xFFB45309).withValues(
                      alpha: isDarkBg ? 0.22 : 0.14,
                    ),
                  ),
                ),
              ),
            ],
          );
        } else {
          // Default: Vibrant iOS 26 Liquid Glass & Glassmorphism Ocean-Cyan canvas
          final List<Color> gradientColors = isClassicWhite
              ? const [
                  Color(0xFF476AE8),
                  Color(0xFF28A4F5),
                  Color(0xFF2ED3E6),
                  Color(0xFF5E72E4),
                ]
              : isDarkBg
                  ? [
                      Color.lerp(baseColor, const Color(0xFF0B1120), 0.30)!,
                      Color.lerp(baseColor, const Color(0xFF1E1B8E), 0.55)!,
                      Color.lerp(baseColor, const Color(0xFF0C4A6E), 0.45)!,
                    ]
                  : [
                      Color.lerp(baseColor, const Color(0xFF4F6CF5), 0.48)!,
                      Color.lerp(baseColor, const Color(0xFF28A4F5), 0.42)!,
                      Color.lerp(baseColor, const Color(0xFF38BDF8), 0.46)!,
                    ];

          backgroundLayer = Stack(
            fit: StackFit.expand,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: gradientColors,
                  ),
                ),
              ),
              IgnorePointer(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final shortest = constraints.biggest.shortestSide;
                    final orbScale = shortest.isFinite && shortest > 0
                        ? (shortest / 420.0).clamp(0.72, 1.40)
                        : 1.0;
                    final orb1 = 400 * orbScale;
                    final orb2 = 430 * orbScale;
                    final orb3 = 420 * orbScale;
                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        Positioned(
                          top: -110 * orbScale,
                          left: -80 * orbScale,
                          child: _AmbientGlowOrb(
                            size: orb1,
                            color: const Color(0xFF38BDF8).withValues(
                              alpha: isDarkBg ? 0.34 : 0.46,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 90 * orbScale,
                          right: -95 * orbScale,
                          child: _AmbientGlowOrb(
                            size: orb2,
                            color: const Color(0xFF22D3EE).withValues(
                              alpha: isDarkBg ? 0.30 : 0.44,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: -120 * orbScale,
                          left: 40 * orbScale,
                          child: _AmbientGlowOrb(
                            size: orb3,
                            color: const Color(0xFFA855F7).withValues(
                              alpha: isDarkBg ? 0.28 : 0.26,
                            ),
                          ),
                        ),
                        CustomPaint(
                          painter: _LiquidGlassWallpaperPainter(
                            isDark: isDarkBg,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          );
        }

        // Keep child anchored at the exact same Stack slot across all themes
        // so scroll positions and controllers are never reset on live toggle.
        return Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(child: backgroundLayer),
            child,
          ],
        );
      },
    );
  }
}

class _AmbientGlowOrb extends StatelessWidget {
  final double size;
  final Color color;

  const _AmbientGlowOrb({
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color,
            color.withValues(alpha: 0.0),
          ],
        ),
      ),
    );
  }
}

/// Delicate geometric Angkor lotus/diamond corner filigree watermark.
class _KhmerMandalaBackdropPainter extends CustomPainter {
  final Color color;

  const _KhmerMandalaBackdropPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final scale = (size.shortestSide / 420.0).clamp(0.68, 1.35);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    void drawLotusCorner(Offset origin) {
      for (final r in [36.0 * scale, 62.0 * scale, 92.0 * scale]) {
        canvas.drawCircle(origin, r, paint);
      }
      final reach = 110.0 * scale;
      final path = Path()
        ..moveTo(origin.dx - reach, origin.dy)
        ..lineTo(origin.dx, origin.dy - reach)
        ..lineTo(origin.dx + reach, origin.dy)
        ..lineTo(origin.dx, origin.dy + reach)
        ..close();
      canvas.drawPath(path, paint);
    }

    drawLotusCorner(Offset(size.width - 28 * scale, 36 * scale));
    drawLotusCorner(Offset(28 * scale, size.height - 36 * scale));
  }

  @override
  bool shouldRepaint(covariant _KhmerMandalaBackdropPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Khmer Kbach carved antique-gold double frame, flame-scroll corners,
/// and centered 4-petal lotus rosette (inspired by traditional Khmer ornaments).
class _KhmerKbachCornerPainter extends CustomPainter {
  final double borderRadius;

  const _KhmerKbachCornerPainter({required this.borderRadius});

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width < 32 || size.height < 32) return;
    final insetRect = Rect.fromLTWH(4.5, 4.5, size.width - 9, size.height - 9);
    final innerGoldPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFB45309),
          Color(0xFFF6D365),
          Color(0xFFD4AF37),
          Color(0xFF92400E),
        ],
      ).createShader(insetRect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25;

    final innerR = (borderRadius - 4).clamp(4.0, 40.0);
    canvas.drawRRect(
      RRect.fromRectAndRadius(insetRect, Radius.circular(innerR)),
      innerGoldPaint,
    );

    final fillPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFDE68A), Color(0xFFD99B26)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;
    final outlinePaint = Paint()
      ..color = const Color(0xFF92400E).withValues(alpha: 0.78)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.85;

    void drawLotusRosette(Offset c, double r) {
      final path = Path()
        ..moveTo(c.dx, c.dy - r)
        ..quadraticBezierTo(c.dx + r * 0.42, c.dy - r * 0.42, c.dx + r, c.dy)
        ..quadraticBezierTo(c.dx + r * 0.42, c.dy + r * 0.42, c.dx, c.dy + r)
        ..quadraticBezierTo(c.dx - r * 0.42, c.dy + r * 0.42, c.dx - r, c.dy)
        ..quadraticBezierTo(c.dx - r * 0.42, c.dy - r * 0.42, c.dx, c.dy - r)
        ..close();
      canvas.drawPath(path, fillPaint);
      canvas.drawPath(path, outlinePaint);
      canvas.drawCircle(c, r * 0.28, outlinePaint);
    }

    // Carved Kbach corner flame-petal bracket at each corner
    void drawCornerFlame(double sx, double sy, Offset origin) {
      canvas.save();
      canvas.translate(origin.dx, origin.dy);
      canvas.scale(sx, sy);
      final arm = Path()
        ..moveTo(0, 0)
        ..quadraticBezierTo(8, 0, 15, 2.5)
        ..quadraticBezierTo(9, 4.5, 6, 4.5)
        ..quadraticBezierTo(4.5, 9, 2.5, 15)
        ..quadraticBezierTo(0, 8, 0, 0)
        ..close();
      canvas.drawPath(arm, fillPaint);
      canvas.drawPath(arm, outlinePaint);
      canvas.restore();
    }

    drawCornerFlame(1, 1, const Offset(6, 6));
    drawCornerFlame(-1, 1, Offset(size.width - 6, 6));
    drawCornerFlame(1, -1, Offset(6, size.height - 6));
    drawCornerFlame(-1, -1, Offset(size.width - 6, size.height - 6));

    // Centered top & bottom lotus diamond crest on spacious panels
    if (size.width >= 200 && size.height >= 96) {
      drawLotusRosette(Offset(size.width / 2, 6.0), 5.2);
      drawLotusRosette(Offset(size.width / 2, size.height - 6.0), 4.6);
    }
  }

  @override
  bool shouldRepaint(covariant _KhmerKbachCornerPainter oldDelegate) =>
      oldDelegate.borderRadius != borderRadius;
}

/// Renders an authentic Khmer upturned lotus-rail + repeating Kbach lattice strip
/// along the bottom of the Khmer Style AppBar.
class _KhmerAppBarBorderPainter extends CustomPainter {
  const _KhmerAppBarBorderPainter();

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty || size.width < 28) return;
    final barY = size.height - 2.0;
    final railPaint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF92400E),
          Color(0xFFF6D365),
          Color(0xFFD4AF37),
          Color(0xFFF6D365),
          Color(0xFF92400E),
        ],
      ).createShader(Rect.fromLTWH(0, barY - 6, size.width, 8))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawLine(Offset(0, barY), Offset(size.width, barY), railPaint);

    // Subtle repeating golden diamond-lotus frieze along the lower rim
    final petalFill = Paint()
      ..color = const Color(0xFFD4AF37).withValues(alpha: 0.78)
      ..style = PaintingStyle.fill;
    final petalStroke = Paint()
      ..color = const Color(0xFF92400E).withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7;

    const step = 18.0;
    for (double x = 14.0; x < size.width - 14.0; x += step) {
      final petal = Path()
        ..moveTo(x, barY - 6.5)
        ..lineTo(x + 4.5, barY - 2.0)
        ..lineTo(x, barY)
        ..lineTo(x - 4.5, barY - 2.0)
        ..close();
      canvas.drawPath(petal, petalFill);
      canvas.drawPath(petal, petalStroke);
    }
  }

  @override
  bool shouldRepaint(covariant _KhmerAppBarBorderPainter oldDelegate) => false;
}

/// Renders flowing oceanic light waves & crisp translucent glass bokeh orbs.
class _LiquidGlassWallpaperPainter extends CustomPainter {
  final bool isDark;

  const _LiquidGlassWallpaperPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final w = size.width;
    final h = size.height;
    final baseDim = size.shortestSide;

    // 1. Flowing fluid glass wave ribbon (iOS 26 style diagonal liquid sweep)
    final wavePaint1 = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: isDark ? 0.10 : 0.22),
          const Color(0xFF38BDF8).withValues(alpha: isDark ? 0.18 : 0.24),
          Colors.white.withValues(alpha: 0.02),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h))
      ..style = PaintingStyle.fill;

    final wave1 = Path()
      ..moveTo(-w * 0.10, h * 0.26)
      ..cubicTo(
        w * 0.25,
        h * 0.12,
        w * 0.62,
        h * 0.44,
        w * 1.10,
        h * 0.22,
      )
      ..lineTo(w * 1.10, h * 0.64)
      ..cubicTo(
        w * 0.66,
        h * 0.80,
        w * 0.28,
        h * 0.48,
        -w * 0.10,
        h * 0.62,
      )
      ..close();
    canvas.drawPath(wave1, wavePaint1);

    // 2. Secondary glowing diagonal caustic fold
    final causticPaint = Paint()
      ..color = Colors.white.withValues(alpha: isDark ? 0.16 : 0.26)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    final fold = Path()
      ..moveTo(-20, h * 0.56)
      ..cubicTo(w * 0.28, h * 0.38, w * 0.62, h * 0.18, w + 20, h * 0.08);
    canvas.drawPath(fold, causticPaint);

    // 3. Crisp translucent glass bokeh circles (Glassmorphism dashboard style)
    void drawGlassBokehOrb(Offset center, double radius, Color accent) {
      final fillRect = Rect.fromCircle(center: center, radius: radius);
      final fillPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: isDark ? 0.16 : 0.28),
            accent.withValues(alpha: isDark ? 0.12 : 0.18),
            Colors.white.withValues(alpha: 0.05),
          ],
        ).createShader(fillRect);
      canvas.drawCircle(center, radius, fillPaint);

      final rimPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: isDark ? 0.48 : 0.68),
            Colors.white.withValues(alpha: 0.10),
            const Color(0xFFBAE6FD).withValues(alpha: isDark ? 0.34 : 0.45),
          ],
        ).createShader(fillRect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6;
      canvas.drawCircle(center, radius, rimPaint);
    }

    drawGlassBokehOrb(
      Offset(w * 0.88, h * 0.16),
      (baseDim * 0.14).clamp(38.0, 125.0),
      const Color(0xFF22D3EE),
    );
    drawGlassBokehOrb(
      Offset(w * 0.10, h * 0.72),
      (baseDim * 0.12).clamp(34.0, 115.0),
      const Color(0xFF60A5FA),
    );
    drawGlassBokehOrb(
      Offset(w * 0.76, h * 0.86),
      (baseDim * 0.09).clamp(28.0, 88.0),
      const Color(0xFFA78BFA),
    );
  }

  @override
  bool shouldRepaint(covariant _LiquidGlassWallpaperPainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}

/// Paints diagonal specular glass bevel highlights + subtle top inner gleam.
class _SpecularGlassBorderPainter extends CustomPainter {
  final double borderRadius;
  final double strokeWidth;
  final Color? overrideColor;

  const _SpecularGlassBorderPainter({
    required this.borderRadius,
    this.strokeWidth = 1.6,
    this.overrideColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty || strokeWidth <= 0) return;
    final half = strokeWidth / 2;
    final rect = Rect.fromLTWH(
      half,
      half,
      (size.width - strokeWidth).clamp(0.0, size.width),
      (size.height - strokeWidth).clamp(0.0, size.height),
    );
    final rrect = RRect.fromRectAndRadius(
      rect,
      Radius.circular(borderRadius),
    );

    final rimColors = overrideColor != null
        ? [
            Colors.white.withValues(alpha: 0.92),
            overrideColor!.withValues(alpha: 0.28),
            overrideColor!.withValues(alpha: 0.78),
          ]
        : [
            Colors.white.withValues(alpha: 0.94),
            Colors.white.withValues(alpha: 0.28),
            Colors.white.withValues(alpha: 0.16),
            const Color(0xD9BAE6FD),
          ];

    final strokePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: rimColors,
        stops: overrideColor != null
            ? const [0.0, 0.5, 1.0]
            : const [0.0, 0.34, 0.68, 1.0],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawRRect(rrect, strokePaint);
  }

  @override
  bool shouldRepaint(covariant _SpecularGlassBorderPainter oldDelegate) =>
      oldDelegate.borderRadius != borderRadius ||
      oldDelegate.strokeWidth != strokeWidth ||
      oldDelegate.overrideColor != overrideColor;
}

/// Theme-reactive app-bar background surface used via [AppBar.flexibleSpace].
class LiquidGlassAppBarBackground extends StatelessWidget {
  final Color? tintColor;
  final bool isDark;

  const LiquidGlassAppBarBackground({
    super.key,
    this.tintColor,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppVisualTheme>(
      valueListenable: appVisualThemeNotifier,
      builder: (context, activeTheme, _) {
        if (activeTheme == AppVisualTheme.classic) {
          return DecoratedBox(
            decoration: BoxDecoration(
              color: tintColor ?? Colors.white,
              border: const Border(
                bottom: BorderSide(color: Color(0xFFE2E8F0), width: 1),
              ),
            ),
          );
        }

        if (activeTheme == AppVisualTheme.khmer) {
          return CustomPaint(
            foregroundPainter: const _KhmerAppBarBorderPainter(),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xF8FFFDF5),
                    Color(0xF5FDE68A),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF92400E).withValues(alpha: 0.14),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
            ),
          );
        }

        final topColor = isDark
            ? (tintColor ?? const Color(0xFF172554)).withValues(alpha: 0.44)
            : (tintColor ?? Colors.white).withValues(alpha: 0.50);
        final bottomColor = isDark
            ? (tintColor ?? const Color(0xFF0F172A)).withValues(alpha: 0.28)
            : (tintColor ?? const Color(0xFFE0F2FE)).withValues(alpha: 0.32);

        return ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [topColor, bottomColor],
                ),
                border: Border(
                  bottom: BorderSide(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.28)
                        : Colors.white.withValues(alpha: 0.82),
                    width: 1.3,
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

/// Reusable themed container: renders genuine translucent specular blur in
/// Liquid Glass, clean crisp card in Classic, and royal Angkor gold in Khmer Style.
class LiquidGlassContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final double blurSigma;
  final bool enableBlur;
  final Color? tintColor;
  final Color? borderColor;
  final double borderWidth;
  final double opacity;
  final double? width;
  final List<BoxShadow>? boxShadow;

  const LiquidGlassContainer({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius = 26,
    this.blurSigma = 12,
    this.enableBlur = false,
    this.tintColor,
    this.borderColor,
    this.borderWidth = 1.6,
    this.opacity = 0.46,
    this.width,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppVisualTheme>(
      valueListenable: appVisualThemeNotifier,
      builder: (context, activeTheme, _) {
        final double effectiveRadius;
        final BoxDecoration outerDecoration;
        final Widget surfaceBackground;

        if (activeTheme == AppVisualTheme.classic) {
          effectiveRadius =
              borderRadius <= 0 ? 0.0 : borderRadius.clamp(12.0, 18.0);
          final radius = BorderRadius.circular(effectiveRadius);
          outerDecoration = BoxDecoration(
            borderRadius: radius,
            boxShadow: boxShadow ??
                const [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
          );
          surfaceBackground = DecoratedBox(
            decoration: BoxDecoration(
              color: (tintColor ?? Colors.white).withValues(alpha: 0.96),
              borderRadius: radius,
              border: borderWidth <= 0
                  ? null
                  : Border.all(
                      color: const Color(0xFFDCE3F0),
                      width: 1.2,
                    ),
            ),
          );
        } else if (activeTheme == AppVisualTheme.khmer) {
          effectiveRadius =
              borderRadius <= 0 ? 0.0 : borderRadius.clamp(14.0, 24.0);
          final radius = BorderRadius.circular(effectiveRadius);
          final baseIvory = tintColor != null && tintColor != Colors.white
              ? Color.lerp(tintColor!, const Color(0xFFFFFBEB), 0.55)!
              : const Color(0xFFFFFCF2);
          outerDecoration = BoxDecoration(
            borderRadius: radius,
            boxShadow: boxShadow ??
                [
                  BoxShadow(
                    color: const Color(0xFF92400E).withValues(alpha: 0.10),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
          );
          final frameBox = DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  baseIvory,
                  const Color(0xFFFEF6DC).withValues(alpha: 0.96),
                ],
              ),
              border: borderWidth <= 0
                  ? const Border(
                      bottom: BorderSide(color: Color(0xFFD4AF37), width: 1.6),
                    )
                  : Border.all(
                      color: const Color(0xFFD4AF37),
                      width: borderWidth.clamp(1.6, 2.2),
                    ),
            ),
          );
          surfaceBackground = borderRadius > 0
              ? Stack(
                  fit: StackFit.expand,
                  children: [
                    frameBox,
                    CustomPaint(
                      painter: _KhmerKbachCornerPainter(
                        borderRadius: effectiveRadius,
                      ),
                    ),
                  ],
                )
              : frameBox;
        } else {
          effectiveRadius = borderRadius;
          final radius = BorderRadius.circular(effectiveRadius);
          final baseTint = tintColor ?? Colors.white;
          // Normalize caller opacities so all frosted panels show true glass depth
          // over the vibrant backdrop while keeping high-opacity dialogs legible.
          final glassAlpha = opacity >= 0.82
              ? 0.64
              : (opacity > 0.62
                  ? (opacity * 0.62).clamp(0.38, 0.54)
                  : opacity.clamp(0.18, 0.56));
          outerDecoration = BoxDecoration(
            borderRadius: radius,
            boxShadow: boxShadow ??
                [
                  BoxShadow(
                    color: const Color(0xFF0B2559).withValues(alpha: 0.18),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
          );
          final tintBox = DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  baseTint.withValues(alpha: (glassAlpha + 0.16).clamp(0.0, 0.78)),
                  baseTint.withValues(alpha: glassAlpha),
                  baseTint.withValues(alpha: (glassAlpha - 0.10).clamp(0.14, 0.66)),
                ],
                stops: const [0.0, 0.45, 1.0],
              ),
            ),
          );
          final glassCore = enableBlur
              ? BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: blurSigma,
                    sigmaY: blurSigma,
                  ),
                  child: tintBox,
                )
              : tintBox;
          surfaceBackground = borderWidth > 0 && effectiveRadius > 0
              ? Stack(
                  fit: StackFit.expand,
                  children: [
                    glassCore,
                    CustomPaint(
                      painter: _SpecularGlassBorderPainter(
                        borderRadius: effectiveRadius,
                        strokeWidth: borderWidth,
                        overrideColor: borderColor == Colors.white ? null : borderColor,
                      ),
                    ),
                  ],
                )
              : DecoratedBox(
                  position: DecorationPosition.foreground,
                  decoration: BoxDecoration(
                    border: borderWidth <= 0
                        ? Border(
                            bottom: BorderSide(
                              color: Colors.white.withValues(alpha: 0.72),
                              width: 1.2,
                            ),
                          )
                        : null,
                  ),
                  child: glassCore,
                );
        }

        final radius = BorderRadius.circular(effectiveRadius);
        // Keep child at constant tree depth across all themes to preserve
        // scroll positions, text controllers, and focus during live switching.
        return Container(
          width: width,
          margin: margin,
          decoration: outerDecoration,
          child: ClipRRect(
            borderRadius: radius,
            child: Stack(
              fit: StackFit.passthrough,
              children: [
                Positioned.fill(
                  child: IgnorePointer(child: surfaceBackground),
                ),
                Padding(
                  padding: padding ?? EdgeInsets.zero,
                  child: child,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// High-performance frosted specular card surface for dense scrolling grids
/// (e.g. All Units cards & Unit Test cards) matching [LiquidGlassContainer]
/// without triggering dozens of simultaneous offscreen BackdropFilter layers.
class LiquidGlassCardSurface extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final Color? tintColor;
  final Color? classicColor;
  final Color? classicBorderColor;
  final EdgeInsetsGeometry? margin;
  final double opacity;

  const LiquidGlassCardSurface({
    super.key,
    required this.child,
    this.borderRadius = 24,
    this.tintColor,
    this.classicColor,
    this.classicBorderColor,
    this.margin,
    this.opacity = 0.56,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppVisualTheme>(
      valueListenable: appVisualThemeNotifier,
      builder: (context, activeTheme, _) {
        if (activeTheme == AppVisualTheme.classic) {
          return Card(
            color: classicColor ?? Colors.white,
            elevation: 3,
            margin: margin ?? EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            shape: appThemedCardShape(
              activeTheme,
              classicBorderColor: classicBorderColor,
              radius: borderRadius,
            ),
            child: child,
          );
        }

        if (activeTheme == AppVisualTheme.khmer) {
          return LiquidGlassContainer(
            margin: margin ?? EdgeInsets.zero,
            borderRadius: borderRadius,
            enableBlur: false,
            tintColor: tintColor,
            child: Material(
              type: MaterialType.transparency,
              child: child,
            ),
          );
        }

        final radius = BorderRadius.circular(borderRadius);
        final baseTint = tintColor ?? Colors.white;
        return Container(
          margin: margin ?? EdgeInsets.zero,
          decoration: BoxDecoration(
            borderRadius: radius,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0B2559).withValues(alpha: 0.18),
                blurRadius: 22,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: radius,
            child: Stack(
              fit: StackFit.passthrough,
              children: [
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            baseTint.withValues(
                              alpha: (opacity + 0.12).clamp(0.40, 0.78),
                            ),
                            baseTint.withValues(
                              alpha: opacity.clamp(0.32, 0.68),
                            ),
                            const Color(0xFFE0F2FE).withValues(
                              alpha: (opacity - 0.10).clamp(0.24, 0.58),
                            ),
                          ],
                          stops: const [0.0, 0.52, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),
                Material(
                  type: MaterialType.transparency,
                  child: child,
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: CustomPaint(
                      painter: _SpecularGlassBorderPainter(
                        borderRadius: borderRadius,
                        strokeWidth: 1.6,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Sleek frosted glass capsule / orb decoration helper for AppBar buttons,
/// UNIT badges, and filter pills.
BoxDecoration appThemedPillDecoration(
  AppVisualTheme theme, {
  Color? glassColor,
  Color? classicColor,
  Color? classicBorderColor,
  double radius = 999,
  bool darkGlass = false,
}) {
  switch (theme) {
    case AppVisualTheme.classic:
      return BoxDecoration(
        color: classicColor ?? const Color(0xFFEEF2FF),
        borderRadius: BorderRadius.circular(radius.clamp(8.0, 999.0)),
        border: Border.all(
          color: classicBorderColor ?? const Color(0xFFC7D2FE),
          width: 1.1,
        ),
      );
    case AppVisualTheme.khmer:
      return BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFFBEB), Color(0xFFFEF3C7)],
        ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: const Color(0xFFD4AF37), width: 1.3),
      );
    case AppVisualTheme.liquidGlass:
      final tint = glassColor ??
          (darkGlass ? const Color(0xFF0F172A) : Colors.white);
      return BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: darkGlass
              ? [
                  tint.withValues(alpha: 0.44),
                  tint.withValues(alpha: 0.28),
                ]
              : [
                  tint.withValues(alpha: 0.62),
                  tint.withValues(alpha: 0.36),
                ],
        ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: Colors.white.withValues(alpha: darkGlass ? 0.58 : 0.86),
          width: 1.3,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0B2559).withValues(alpha: 0.14),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      );
  }
}
