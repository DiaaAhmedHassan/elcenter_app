import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

typedef _FontBuilder = TextStyle Function({
  double? fontSize,
  FontWeight? fontWeight,
  double? height,
  double? letterSpacing,
});


/// Typography tokens for the Dorosak design system.
///
/// Source: Figma > "Dorosak Design System" > "Typography".
/// - Display & Headline: Cairo
/// - Title, Body & Label: IBM Plex Sans Arabic
///   (Figma file uses Noto Sans Arabic as a stand-in for it)
///
/// Colors are intentionally NOT set here; [AppTheme] applies them from the
/// ColorScheme so the same styles work in light and dark.
abstract final class AppTypography {
  // ---------------------------------------------------------------------------
  // Font families (change here if you bundle fonts instead of google_fonts)
  // ---------------------------------------------------------------------------
  static _FontBuilder get _display => GoogleFonts.cairo;

  static _FontBuilder get _text => GoogleFonts.ibmPlexSansArabic;

  // ---------------------------------------------------------------------------
  // Helper: Figma gives line height in px, Flutter wants a multiplier.
  // ---------------------------------------------------------------------------
 static TextStyle _style(
  _FontBuilder font, {
  required double size,
  required double lineHeight,
  required FontWeight weight,
}) {
  return font(
    fontSize: size,
    fontWeight: weight,
    height: lineHeight / size,
    letterSpacing: 0,
  ).copyWith(leadingDistribution: TextLeadingDistribution.even);
}

  // ---------------------------------------------------------------------------
  // Display / Headline — Cairo Bold
  // ---------------------------------------------------------------------------
  /// display-sm · Cairo Bold · 28/36
  static TextStyle get displaySm =>
      _style(_display, size: 28, lineHeight: 36, weight: FontWeight.w700);

  /// headline-lg · Cairo Bold · 24/32
  static TextStyle get headlineLg =>
      _style(_display, size: 24, lineHeight: 32, weight: FontWeight.w700);

  /// headline-md · Cairo Bold · 20/28
  static TextStyle get headlineMd =>
      _style(_display, size: 20, lineHeight: 28, weight: FontWeight.w700);

  // ---------------------------------------------------------------------------
  // Title — SemiBold
  // ---------------------------------------------------------------------------
  /// title-lg · SemiBold · 18/26
  static TextStyle get titleLg =>
      _style(_text, size: 18, lineHeight: 26, weight: FontWeight.w600);

  /// title-md · SemiBold · 16/24
  static TextStyle get titleMd =>
      _style(_text, size: 16, lineHeight: 24, weight: FontWeight.w600);

  /// title-sm · SemiBold · 14/20
  static TextStyle get titleSm =>
      _style(_text, size: 14, lineHeight: 20, weight: FontWeight.w600);

  // ---------------------------------------------------------------------------
  // Body — Regular
  // ---------------------------------------------------------------------------
  /// body-lg · Regular · 16/24
  static TextStyle get bodyLg =>
      _style(_text, size: 16, lineHeight: 24, weight: FontWeight.w400);

  /// body-md · Regular · 14/22
  static TextStyle get bodyMd =>
      _style(_text, size: 14, lineHeight: 22, weight: FontWeight.w400);

  /// body-sm · Regular · 12/18
  static TextStyle get bodySm =>
      _style(_text, size: 12, lineHeight: 18, weight: FontWeight.w400);

  // ---------------------------------------------------------------------------
  // Label — SemiBold / SemiBold / Medium
  // ---------------------------------------------------------------------------
  /// label-lg · SemiBold · 14/20
  static TextStyle get labelLg =>
      _style(_text, size: 14, lineHeight: 20, weight: FontWeight.w600);

  /// label-md · SemiBold · 12/16
  static TextStyle get labelMd =>
      _style(_text, size: 12, lineHeight: 16, weight: FontWeight.w600);

  /// label-sm · Medium · 11/14
  static TextStyle get labelSm =>
      _style(_text, size: 11, lineHeight: 14, weight: FontWeight.w500);

  // ---------------------------------------------------------------------------
  // Material TextTheme mapping (1:1 with the Figma scale)
  //
  // Material slots that Figma doesn't define (displayLarge/Medium,
  // headlineSmall) are left null so they fall back to Material defaults.
  // ---------------------------------------------------------------------------
  static TextTheme get textTheme => TextTheme(
        displaySmall: displaySm,
        headlineLarge: headlineLg,
        headlineMedium: headlineMd,
        titleLarge: titleLg,
        titleMedium: titleMd,
        titleSmall: titleSm,
        bodyLarge: bodyLg,
        bodyMedium: bodyMd,
        bodySmall: bodySm,
        labelLarge: labelLg,
        labelMedium: labelMd,
        labelSmall: labelSm,
      );
}