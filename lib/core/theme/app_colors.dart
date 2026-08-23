import 'package:flutter/material.dart';

/// Flat, light-mode color constants.
///
/// New code should read tokens from `context.palette` ([AppPalette]) so dark
/// mode resolves correctly. These constants remain for screens that have not
/// been migrated to the redesign yet, and now point at the design-system
/// values so un-migrated screens still look consistent.
class AppColors {
  const AppColors._();

  // Brand
  static const Color primary = Color(0xFF0E5C43);
  static const Color primaryDark = Color(0xFF00432F);
  static const Color primarySoft = Color(0xFFE3F0EA);
  static const Color accent = Color(0xFFD99A2B);
  static const Color accentSoft = Color(0xFFFFDDB0);

  // Neutrals
  /// Warm sand. DESIGN.md's mint `#F5FBF5` is intentionally not used — see
  /// the note on `AppPalette`.
  static const Color background = Color(0xFFFAF7F2);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFEFF5F0);
  static const Color border = Color(0xFFBFC9C2);

  // Text
  static const Color textPrimary = Color(0xFF101613);
  static const Color textSecondary = Color(0xFF5C6B64);
  static const Color textTertiary = Color(0xFF6F7973);
  static const Color onPrimary = Color(0xFFFFFFFF);

  // Semantic macro tokens
  static const Color calories = Color(0xFFD99A2B);
  static const Color protein = Color(0xFF1F7A6B);
  static const Color carbs = Color(0xFFC9922F);
  static const Color fats = Color(0xFFB4633C);

  // Status
  static const Color success = Color(0xFF2E7D5B);
  static const Color danger = Color(0xFFBA1A1A);
  static const Color warning = Color(0xFFD99A2B);

  // Partner brands (delivery bridge)
  static const Color noon = Color(0xFFFEEE00);
  static const Color noonText = Color(0xFF1A1A1A);
  static const Color hungerStation = Color(0xFFE2001A);

  // Profile archetypes
  static const Color gym = Color(0xFF1F7A6B);
  static const Color patient = Color(0xFF0E5C43);
  static const Color normal = Color(0xFF00432F);
}
