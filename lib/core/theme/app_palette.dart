import 'package:flutter/material.dart';

/// Semantic color tokens for the Sufrah design system, exposed as a
/// [ThemeExtension] so light and dark values resolve from the widget tree
/// instead of being hard-coded at call sites.
///
/// Values follow the Stitch export (`DESIGN.md`) except the light background:
/// DESIGN.md lists mint `#F5FBF5`, but the shipped HTML screens use warm sand
/// `#FAF7F2`. We keep the sand on purpose — it is the "Warm Sand foundation"
/// the screens were designed against.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.surfaceLow,
    required this.surfaceContainer,
    required this.surfaceHigh,
    required this.surfaceHighest,
    required this.primary,
    required this.primaryContainer,
    required this.onPrimary,
    required this.primaryTint,
    required this.primaryFixed,
    required this.saffron,
    required this.saffronContainer,
    required this.onSaffronContainer,
    required this.ink,
    required this.inkSecondary,
    required this.outline,
    required this.outlineVariant,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.success,
    required this.error,
    required this.errorContainer,
    required this.scrim,
    required this.shadow,
  });

  // Foundation
  final Color background;
  final Color surface;
  final Color surfaceLow;
  final Color surfaceContainer;
  final Color surfaceHigh;
  final Color surfaceHighest;

  // Brand
  final Color primary;
  final Color primaryContainer;
  final Color onPrimary;
  final Color primaryTint;
  final Color primaryFixed;

  // Accent
  final Color saffron;
  final Color saffronContainer;
  final Color onSaffronContainer;

  // Text
  final Color ink;
  final Color inkSecondary;
  final Color outline;
  final Color outlineVariant;

  // Nutrition semantics
  final Color protein;
  final Color carbs;
  final Color fat;

  // Status
  final Color success;
  final Color error;
  final Color errorContainer;

  // Depth
  final Color scrim;
  final Color shadow;

  /// True for the Obsidian palette — shadows give way to tonal layering.
  bool get isDark => background.computeLuminance() < 0.5;

  /// Hairline used on dark cards. Light mode relies on ambient shadow instead.
  BorderSide get hairline => isDark
      ? BorderSide(color: outlineVariant.withOpacity(0.3))
      : BorderSide.none;

  static const AppPalette light = AppPalette(
    background: Color(0xFFFAF7F2),
    surface: Color(0xFFFFFFFF),
    surfaceLow: Color(0xFFEFF5F0),
    surfaceContainer: Color(0xFFE9EFEA),
    surfaceHigh: Color(0xFFE4EAE4),
    surfaceHighest: Color(0xFFDEE4DF),
    primary: Color(0xFF00432F),
    primaryContainer: Color(0xFF0E5C43),
    onPrimary: Color(0xFFFFFFFF),
    primaryTint: Color(0xFFE3F0EA),
    primaryFixed: Color(0xFFAAF1D0),
    saffron: Color(0xFFD99A2B),
    saffronContainer: Color(0xFFFEBA4A),
    onSaffronContainer: Color(0xFF704B00),
    ink: Color(0xFF101613),
    inkSecondary: Color(0xFF5C6B64),
    outline: Color(0xFF6F7973),
    outlineVariant: Color(0xFFBFC9C2),
    protein: Color(0xFF1F7A6B),
    carbs: Color(0xFFC9922F),
    fat: Color(0xFFB4633C),
    success: Color(0xFF2E7D5B),
    error: Color(0xFFBA1A1A),
    errorContainer: Color(0xFFFFDAD6),
    scrim: Color(0x99000000),
    shadow: Color(0xFF171D1A),
  );

  static const AppPalette dark = AppPalette(
    background: Color(0xFF0C110F),
    surface: Color(0xFF141B18),
    surfaceLow: Color(0xFF181D1A),
    surfaceContainer: Color(0xFF1E2925),
    surfaceHigh: Color(0xFF262B29),
    surfaceHighest: Color(0xFF313633),
    primary: Color(0xFF74D9B0),
    primaryContainer: Color(0xFF178A66),
    onPrimary: Color(0xFF0C110F),
    primaryTint: Color(0xFF1C2521),
    primaryFixed: Color(0xFF91F6CB),
    saffron: Color(0xFFFEBA4A),
    saffronContainer: Color(0xFFC18513),
    onSaffronContainer: Color(0xFF3B2500),
    ink: Color(0xFFF2F5F3),
    inkSecondary: Color(0xFFA8B2AD),
    outline: Color(0xFF87948C),
    outlineVariant: Color(0xFF3E4943),
    protein: Color(0xFF3FA791),
    carbs: Color(0xFFE0AC49),
    fat: Color(0xFFD07E54),
    success: Color(0xFF4FC08D),
    error: Color(0xFFFFB4AB),
    errorContainer: Color(0xFF93000A),
    scrim: Color(0xB30C110F),
    shadow: Color(0xFF000000),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? surfaceLow,
    Color? surfaceContainer,
    Color? surfaceHigh,
    Color? surfaceHighest,
    Color? primary,
    Color? primaryContainer,
    Color? onPrimary,
    Color? primaryTint,
    Color? primaryFixed,
    Color? saffron,
    Color? saffronContainer,
    Color? onSaffronContainer,
    Color? ink,
    Color? inkSecondary,
    Color? outline,
    Color? outlineVariant,
    Color? protein,
    Color? carbs,
    Color? fat,
    Color? success,
    Color? error,
    Color? errorContainer,
    Color? scrim,
    Color? shadow,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceLow: surfaceLow ?? this.surfaceLow,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      surfaceHigh: surfaceHigh ?? this.surfaceHigh,
      surfaceHighest: surfaceHighest ?? this.surfaceHighest,
      primary: primary ?? this.primary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryTint: primaryTint ?? this.primaryTint,
      primaryFixed: primaryFixed ?? this.primaryFixed,
      saffron: saffron ?? this.saffron,
      saffronContainer: saffronContainer ?? this.saffronContainer,
      onSaffronContainer: onSaffronContainer ?? this.onSaffronContainer,
      ink: ink ?? this.ink,
      inkSecondary: inkSecondary ?? this.inkSecondary,
      outline: outline ?? this.outline,
      outlineVariant: outlineVariant ?? this.outlineVariant,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      fat: fat ?? this.fat,
      success: success ?? this.success,
      error: error ?? this.error,
      errorContainer: errorContainer ?? this.errorContainer,
      scrim: scrim ?? this.scrim,
      shadow: shadow ?? this.shadow,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      background: c(background, other.background),
      surface: c(surface, other.surface),
      surfaceLow: c(surfaceLow, other.surfaceLow),
      surfaceContainer: c(surfaceContainer, other.surfaceContainer),
      surfaceHigh: c(surfaceHigh, other.surfaceHigh),
      surfaceHighest: c(surfaceHighest, other.surfaceHighest),
      primary: c(primary, other.primary),
      primaryContainer: c(primaryContainer, other.primaryContainer),
      onPrimary: c(onPrimary, other.onPrimary),
      primaryTint: c(primaryTint, other.primaryTint),
      primaryFixed: c(primaryFixed, other.primaryFixed),
      saffron: c(saffron, other.saffron),
      saffronContainer: c(saffronContainer, other.saffronContainer),
      onSaffronContainer: c(onSaffronContainer, other.onSaffronContainer),
      ink: c(ink, other.ink),
      inkSecondary: c(inkSecondary, other.inkSecondary),
      outline: c(outline, other.outline),
      outlineVariant: c(outlineVariant, other.outlineVariant),
      protein: c(protein, other.protein),
      carbs: c(carbs, other.carbs),
      fat: c(fat, other.fat),
      success: c(success, other.success),
      error: c(error, other.error),
      errorContainer: c(errorContainer, other.errorContainer),
      scrim: c(scrim, other.scrim),
      shadow: c(shadow, other.shadow),
    );
  }
}
