// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Shared visual palette and Material 3 theme builders for Greenblock / EcoEra.
///
/// Uses a restrained pale-lime, dark-charcoal, light-gray, and bright-lime
/// dashboard design system with rounded surfaces and crisp contrast.
abstract final class GreenblockTheme {
  /// Pale lime outer desktop frame backdrop.
  static const Color limeBackdrop = Color(0xFFDDE997);

  /// Bright lime accent for primary highlights, active pills, and progress.
  static const Color limeAccent = Color(0xFFD5F067);

  /// Dark charcoal for the sidebar, primary buttons, and contrast stat cards.
  static const Color charcoal = Color(0xFF15161A);

  /// Elevated charcoal for hover states and subtle nested dark surfaces.
  static const Color charcoalElevated = Color(0xFF23252C);

  /// Soft lavender secondary accent for subtle data differentiation.
  static const Color lavenderAccent = Color(0xFFC5BEF5);

  /// Light gray main dashboard canvas.
  static const Color canvas = Color(0xFFECECEE);

  /// Crisp card surface sitting on top of [canvas].
  static const Color cardSurface = Color(0xFFFFFFFF);

  /// Subtle neutral borders on light and dark surfaces.
  static const Color borderLight = Color(0xFFDEDFE3);
  static const Color borderDark = Color(0xFF2E3038);

  /// Muted readable secondary text on light surfaces.
  static const Color textMuted = Color(0xFF5D606B);

  /// Semantic status colors kept distinct and accessible.
  static const Color success = Color(0xFF237A4B);
  static const Color warning = Color(0xFFB86A14);
  static const Color error = Color(0xFFC2322A);

  // Semantic aliases kept for existing widget imports.
  static const Color forest = charcoal;
  static const Color forestDark = charcoal;
  static const Color warmCream = limeAccent;
  static const Color cream = canvas;
  static const Color nightCanvas = charcoal;
  static const Color nightCard = charcoalElevated;
  static const Color lightBorder = borderLight;
  static const Color darkBorder = borderDark;
  static const Color amber = warning;
  static const Color amberDark = limeAccent;
  static const Color successLight = success;
  static const Color successDark = limeAccent;

  /// Consistent rounded corner tokens.
  static const BorderRadius frameRadius = BorderRadius.all(Radius.circular(28));
  static const BorderRadius canvasRadius = BorderRadius.all(
    Radius.circular(22),
  );
  static const BorderRadius cardRadius = BorderRadius.all(Radius.circular(20));
  static const BorderRadius controlRadius = BorderRadius.all(
    Radius.circular(14),
  );
  static const BorderRadius pillRadius = BorderRadius.all(Radius.circular(999));

  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: limeAccent,
      brightness: Brightness.light,
      primary: charcoal,
      onPrimary: Colors.white,
      primaryContainer: limeAccent,
      onPrimaryContainer: charcoal,
      secondary: success,
      onSecondary: Colors.white,
      surface: cardSurface,
      onSurface: charcoal,
      onSurfaceVariant: textMuted,
      error: error,
      onError: Colors.white,
      outline: borderLight,
      outlineVariant: const Color(0xFFE4E5E9),
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: canvas,
      appBarTheme: const AppBarTheme(
        backgroundColor: canvas,
        foregroundColor: charcoal,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: const CardThemeData(
        color: cardSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: cardRadius,
          side: BorderSide(color: borderLight),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: const RoundedRectangleBorder(borderRadius: pillRadius),
        side: const BorderSide(color: borderLight),
        backgroundColor: cardSurface,
        selectedColor: charcoal,
        labelStyle: const TextStyle(
          color: charcoal,
          fontWeight: FontWeight.w600,
        ),
        secondaryLabelStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
        checkmarkColor: limeAccent,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: charcoal,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: const RoundedRectangleBorder(borderRadius: pillRadius),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: charcoal,
          side: const BorderSide(color: borderLight),
          backgroundColor: cardSurface,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: const RoundedRectangleBorder(borderRadius: pillRadius),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: charcoal,
          shape: const RoundedRectangleBorder(borderRadius: pillRadius),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          shape: const WidgetStatePropertyAll<OutlinedBorder>(
            RoundedRectangleBorder(borderRadius: pillRadius),
          ),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return charcoal;
            }
            return cardSurface;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.white;
            }
            return charcoal;
          }),
          side: const WidgetStatePropertyAll<BorderSide>(
            BorderSide(color: borderLight),
          ),
          padding: const WidgetStatePropertyAll<EdgeInsets>(
            EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          ),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: cardSurface,
        border: OutlineInputBorder(
          borderRadius: controlRadius,
          borderSide: BorderSide(color: borderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: controlRadius,
          borderSide: BorderSide(color: borderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: controlRadius,
          borderSide: BorderSide(color: charcoal, width: 1.8),
        ),
      ),
      dialogTheme: const DialogThemeData(
        backgroundColor: cardSurface,
        shape: RoundedRectangleBorder(borderRadius: cardRadius),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: cardSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: charcoal,
        contentTextStyle: TextStyle(color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: controlRadius),
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: cardSurface,
        indicatorColor: limeAccent,
        indicatorShape: RoundedRectangleBorder(borderRadius: pillRadius),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
    );
  }

  /// Keeps the web dashboard light and crisp per the design reference while
  /// remaining valid when passed to `MaterialApp.darkTheme`.
  static ThemeData dark() => light();
}
