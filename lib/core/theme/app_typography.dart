import 'package:flutter/material.dart';

/// Type scale for the Sufrah design system.
///
/// A single family (IBM Plex Sans Arabic, bundled in `assets/fonts`) carries
/// both Latin and Arabic so the vertical rhythm stays identical across
/// locales. Numeric styles opt into tabular figures so calorie and macro
/// values stay column-aligned as they animate.
class AppTypography {
  const AppTypography._();

  static const String family = 'IBMPlexSansArabic';

  static const List<FontFeature> _tabular = [FontFeature.tabularFigures()];

  static const TextStyle displayLg = TextStyle(
    fontFamily: family,
    fontSize: 34,
    height: 40 / 34,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.68,
  );

  static const TextStyle displayMd = TextStyle(
    fontFamily: family,
    fontSize: 28,
    height: 34 / 28,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.28,
  );

  static const TextStyle titleLg = TextStyle(
    fontFamily: family,
    fontSize: 20,
    height: 26 / 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
  );

  static const TextStyle titleMd = TextStyle(
    fontFamily: family,
    fontSize: 17,
    height: 24 / 17,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle bodyLg = TextStyle(
    fontFamily: family,
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle bodyMd = TextStyle(
    fontFamily: family,
    fontSize: 15,
    height: 22 / 15,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle labelBold = TextStyle(
    fontFamily: family,
    fontSize: 13,
    height: 16 / 13,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle labelSm = TextStyle(
    fontFamily: family,
    fontSize: 12,
    height: 14 / 12,
    fontWeight: FontWeight.w600,
  );

  /// Uppercase overline used on photo badges ("BREAKFAST", "ACTIVE PROFILE").
  static const TextStyle labelXs = TextStyle(
    fontFamily: family,
    fontSize: 10,
    height: 12 / 10,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.8,
  );

  static const TextStyle numeralXl = TextStyle(
    fontFamily: family,
    fontSize: 32,
    height: 1,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    fontFeatures: _tabular,
  );

  static const TextStyle numeralLg = TextStyle(
    fontFamily: family,
    fontSize: 24,
    height: 1,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    fontFeatures: _tabular,
  );

  static const TextStyle numeralMd = TextStyle(
    fontFamily: family,
    fontSize: 18,
    height: 1,
    fontWeight: FontWeight.w700,
    fontFeatures: _tabular,
  );

  /// Body-sized text that still needs aligned digits (quantities, grams).
  static const TextStyle numeralBody = TextStyle(
    fontFamily: family,
    fontSize: 15,
    height: 22 / 15,
    fontWeight: FontWeight.w500,
    fontFeatures: _tabular,
  );

  /// Tight Latin tracking collides with Arabic letterforms and diacritics.
  static TextStyle forLocale(TextStyle style, {required bool isAr}) =>
      isAr ? style.copyWith(letterSpacing: 0) : style;
}
