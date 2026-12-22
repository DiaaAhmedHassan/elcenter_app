import 'package:material_ui/material_ui.dart';

import 'app_typography.dart';

// =============================================================================
// Colors
// Source: Figma > "Dorosak Design System" > "Colors — Light" / "Colors — Dark"
// =============================================================================

/// Raw palette values, exactly as listed in Figma.
abstract final class AppPalette {
  // ---- Light ----------------------------------------------------------------
  static const lightPrimary = Color(0xFF2457A7);
  static const lightOnPrimary = Color(0xFFFFFFFF);
  static const lightPrimaryContainer = Color(0xFFEDF0FF);
  static const lightOnPrimaryContainer = Color(0xFF002E69);

  static const lightSecondary = Color(0xFF21A179);
  static const lightOnSecondary = Color(0xFF002115);
  static const lightSecondaryDark = Color(0xFF006C4F);
  static const lightOnSecondaryDark = Color(0xFFFFFFFF);
  static const lightSecondaryContainer = Color(0xFFBCFFE0);
  static const lightOnSecondaryContainer = Color(0xFF003827);

  static const lightAccent = Color(0xFFF4A340);
  static const lightOnAccent = Color(0xFF202B3C);
  static const lightAccentContainer = Color(0xFFFFEEDF);
  static const lightOnAccentContainer = Color(0xFF482900);

  static const lightBackground = Color(0xFFF6F8FC);
  static const lightOnBackground = Color(0xFF202B3C);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightOnSurface = Color(0xFF202B3C);
  static const lightSurfaceContainer = Color(0xFFEFF1F5);
  static const lightOnSurfaceContainer = Color(0xFF202B3C);
  static const lightSurfaceVariant = Color(0xFFF6F8FC);
  static const lightOnSurfaceVariant = Color(0xFF697384);
  static const lightOutline = Color(0xFFE7ECF3);
  static const lightOutlineStrong = Color(0xFFC3C6D3);

  static const lightError = Color(0xFFBA1A1A);
  static const lightOnError = Color(0xFFFFFFFF);
  static const lightErrorContainer = Color(0xFFFFEDEA);
  static const lightOnErrorContainer = Color(0xFF410002);

  // ---- Dark -----------------------------------------------------------------
  static const darkPrimary = Color(0xFF80ABFF);
  static const darkOnPrimary = Color(0xFF001A41);
  static const darkPrimaryContainer = Color(0xFF1E3A6E);
  static const darkOnPrimaryContainer = Color(0xFFD8E2FF);

  static const darkSecondary = Color(0xFF49BF95);
  static const darkOnSecondary = Color(0xFF002115);
  static const darkSecondaryDark = Color(0xFF49BF95);
  static const darkOnSecondaryDark = Color(0xFF002115);
  static const darkSecondaryContainer = Color(0xFF0B3B2D);
  static const darkOnSecondaryContainer = Color(0xFF85F8CA);

  static const darkAccent = Color(0xFFF4A340);
  static const darkOnAccent = Color(0xFF202B3C);
  static const darkAccentContainer = Color(0xFF3E2708);
  static const darkOnAccentContainer = Color(0xFFFFDCBB);

  static const darkBackground = Color(0xFF0F172A);
  static const darkOnBackground = Color(0xFFF1F5F9);
  static const darkSurface = Color(0xFF182235);
  static const darkOnSurface = Color(0xFFF1F5F9);
  static const darkSurfaceContainer = Color(0xFF1E293B);
  static const darkOnSurfaceContainer = Color(0xFFF1F5F9);
  static const darkSurfaceVariant = Color(0xFF131C2E);
  static const darkOnSurfaceVariant = Color(0xFF94A3B8);
  static const darkOutline = Color(0xFF293548);
  static const darkOutlineStrong = Color(0xFF475569);

  static const darkError = Color(0xFFFF897D);
  static const darkOnError = Color(0xFF410002);
  static const darkErrorContainer = Color(0xFF4A1214);
  static const darkOnErrorContainer = Color(0xFFFFDAD6);
}

/// Tokens that have no slot in Material's [ColorScheme]
/// (secondary-dark, accent*, background*, surface-variant).
///
/// Usage: `context.appColors.accent`
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.secondaryDark,
    required this.onSecondaryDark,
    required this.accent,
    required this.onAccent,
    required this.accentContainer,
    required this.onAccentContainer,
    required this.background,
    required this.onBackground,
    required this.surfaceVariant,
  });

  final Color secondaryDark;
  final Color onSecondaryDark;
  final Color accent;
  final Color onAccent;
  final Color accentContainer;
  final Color onAccentContainer;
  final Color background;
  final Color onBackground;
  final Color surfaceVariant;

  static const light = AppColors(
    secondaryDark: AppPalette.lightSecondaryDark,
    onSecondaryDark: AppPalette.lightOnSecondaryDark,
    accent: AppPalette.lightAccent,
    onAccent: AppPalette.lightOnAccent,
    accentContainer: AppPalette.lightAccentContainer,
    onAccentContainer: AppPalette.lightOnAccentContainer,
    background: AppPalette.lightBackground,
    onBackground: AppPalette.lightOnBackground,
    surfaceVariant: AppPalette.lightSurfaceVariant,
  );

  static const dark = AppColors(
    secondaryDark: AppPalette.darkSecondaryDark,
    onSecondaryDark: AppPalette.darkOnSecondaryDark,
    accent: AppPalette.darkAccent,
    onAccent: AppPalette.darkOnAccent,
    accentContainer: AppPalette.darkAccentContainer,
    onAccentContainer: AppPalette.darkOnAccentContainer,
    background: AppPalette.darkBackground,
    onBackground: AppPalette.darkOnBackground,
    surfaceVariant: AppPalette.darkSurfaceVariant,
  );

  @override
  AppColors copyWith({
    Color? secondaryDark,
    Color? onSecondaryDark,
    Color? accent,
    Color? onAccent,
    Color? accentContainer,
    Color? onAccentContainer,
    Color? background,
    Color? onBackground,
    Color? surfaceVariant,
  }) {
    return AppColors(
      secondaryDark: secondaryDark ?? this.secondaryDark,
      onSecondaryDark: onSecondaryDark ?? this.onSecondaryDark,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      accentContainer: accentContainer ?? this.accentContainer,
      onAccentContainer: onAccentContainer ?? this.onAccentContainer,
      background: background ?? this.background,
      onBackground: onBackground ?? this.onBackground,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      secondaryDark: Color.lerp(secondaryDark, other.secondaryDark, t)!,
      onSecondaryDark: Color.lerp(onSecondaryDark, other.onSecondaryDark, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      accentContainer: Color.lerp(accentContainer, other.accentContainer, t)!,
      onAccentContainer:
          Color.lerp(onAccentContainer, other.onAccentContainer, t)!,
      background: Color.lerp(background, other.background, t)!,
      onBackground: Color.lerp(onBackground, other.onBackground, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
    );
  }
}

extension AppThemeContext on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get texts => Theme.of(this).textTheme;
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;
}

// =============================================================================
// ColorSchemes
//
// Mapping notes (Figma -> Material):
//   accent*            -> tertiary*  (and also in AppColors.accent*)
//   surface-container  -> surfaceContainer
//   outline-strong     -> outline         (inputs, strong borders)
//   outline            -> outlineVariant  (dividers, subtle borders)
//   background         -> scaffoldBackgroundColor (and AppColors.background)
// =============================================================================

abstract final class AppColorSchemes {
  static const light = ColorScheme(
    brightness: Brightness.light,
    primary: AppPalette.lightPrimary,
    onPrimary: AppPalette.lightOnPrimary,
    primaryContainer: AppPalette.lightPrimaryContainer,
    onPrimaryContainer: AppPalette.lightOnPrimaryContainer,
    secondary: AppPalette.lightSecondary,
    onSecondary: AppPalette.lightOnSecondary,
    secondaryContainer: AppPalette.lightSecondaryContainer,
    onSecondaryContainer: AppPalette.lightOnSecondaryContainer,
    tertiary: AppPalette.lightAccent,
    onTertiary: AppPalette.lightOnAccent,
    tertiaryContainer: AppPalette.lightAccentContainer,
    onTertiaryContainer: AppPalette.lightOnAccentContainer,
    error: AppPalette.lightError,
    onError: AppPalette.lightOnError,
    errorContainer: AppPalette.lightErrorContainer,
    onErrorContainer: AppPalette.lightOnErrorContainer,
    surface: AppPalette.lightSurface,
    onSurface: AppPalette.lightOnSurface,
    surfaceContainerLow: AppPalette.lightSurfaceContainer,
    onSurfaceVariant: AppPalette.lightOnSurfaceVariant,
    outline: AppPalette.lightOutlineStrong,
    outlineVariant: AppPalette.lightOutline,
  );

  static const dark = ColorScheme(
    brightness: Brightness.dark,
    primary: AppPalette.darkPrimary,
    onPrimary: AppPalette.darkOnPrimary,
    primaryContainer: AppPalette.darkPrimaryContainer,
    onPrimaryContainer: AppPalette.darkOnPrimaryContainer,
    secondary: AppPalette.darkSecondary,
    onSecondary: AppPalette.darkOnSecondary,
    secondaryContainer: AppPalette.darkSecondaryContainer,
    onSecondaryContainer: AppPalette.darkOnSecondaryContainer,
    tertiary: AppPalette.darkAccent,
    onTertiary: AppPalette.darkOnAccent,
    tertiaryContainer: AppPalette.darkAccentContainer,
    onTertiaryContainer: AppPalette.darkOnAccentContainer,
    error: AppPalette.darkError,
    onError: AppPalette.darkOnError,
    errorContainer: AppPalette.darkErrorContainer,
    onErrorContainer: AppPalette.darkOnErrorContainer,
    surface: AppPalette.darkSurface,
    onSurface: AppPalette.darkOnSurface,
    surfaceContainerLow: AppPalette.darkSurfaceContainer,
    onSurfaceVariant: AppPalette.darkOnSurfaceVariant,
    outline: AppPalette.darkOutlineStrong,
    outlineVariant: AppPalette.darkOutline,
  );
}

// =============================================================================
// ThemeData
// =============================================================================

abstract final class AppTheme {
  /// NOT from Figma: Figma has no radius tokens. Adjust to your design.
  static const double _radius = 12;

  static ThemeData get light =>
      _build(AppColorSchemes.light, AppColors.light);

  static ThemeData get dark => _build(AppColorSchemes.dark, AppColors.dark);

  static ThemeData _build(ColorScheme scheme, AppColors extra) {
    final textTheme = AppTypography.textTheme.apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    );

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(_radius),
    );

    OutlineInputBorder inputBorder(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(_radius),
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      useMaterial3: true,
      brightness: scheme.brightness,
      colorScheme: scheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: extra.background,
      canvasColor: extra.background,
      dividerColor: scheme.outlineVariant,
      extensions: <ThemeExtension<dynamic>>[extra],

      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),

      cardTheme: CardThemeData(
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radius),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),

      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          textStyle: textTheme.labelLarge,
          minimumSize: const Size.fromHeight(48),
          shape: shape,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.primary,
          side: BorderSide(color: scheme.outline),
          textStyle: textTheme.labelLarge,
          minimumSize: const Size.fromHeight(48),
          shape: shape,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          textStyle: textTheme.labelLarge,
          shape: shape,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: textTheme.bodyMedium!.copyWith(color: scheme.onSurfaceVariant),
        labelStyle: textTheme.bodyMedium!.copyWith(color: scheme.onSurfaceVariant),
        errorStyle: textTheme.bodySmall!.copyWith(color: scheme.error),
        border: inputBorder(scheme.outline),
        enabledBorder: inputBorder(scheme.outline),
        focusedBorder: inputBorder(scheme.primary, 2),
        errorBorder: inputBorder(scheme.error),
        focusedErrorBorder: inputBorder(scheme.error, 2),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: scheme.surfaceContainer,
        selectedColor: scheme.primaryContainer,
        labelStyle: textTheme.labelMedium,
        side: BorderSide(color: scheme.outlineVariant),
        shape: shape,
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: scheme.onSurface,
        contentTextStyle: textTheme.bodyMedium!.copyWith(
          color: scheme.surface,
        ),
        behavior: SnackBarBehavior.floating,
        shape: shape,
      ),
    );
  }



}

