import 'package:flutter/widgets.dart';

import 'app_palette.dart';

/// 8pt spacing scale with a 20px mobile outer margin, per the design system.
/// The margin is deliberately wider than the usual 16px to give the editorial
/// layout more room to breathe.
class AppSpacing {
  const AppSpacing._();

  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  /// Named tokens from the design system.
  static const double base = 8;
  static const double gutter = 16;
  static const double marginMobile = 20;
  static const double stackSm = 8;
  static const double stackMd = 16;
  static const double stackLg = 24;
  static const double stackXl = 40;

  static const EdgeInsets screen =
      EdgeInsets.symmetric(horizontal: marginMobile);
  static const EdgeInsets card = EdgeInsets.all(marginMobile);
}

/// Corner radius scale. Cards are deliberately large (24) with nested imagery
/// one step smaller (20) so the nesting reads as intentional.
class AppRadius {
  const AppRadius._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double image = 20;
  static const double xl = 24;
  static const double sheetRadius = 32;
  static const double pill = 999;

  static const BorderRadius card = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius photo = BorderRadius.all(Radius.circular(image));
  static const BorderRadius button = BorderRadius.all(Radius.circular(md));
  static const BorderRadius sheet =
      BorderRadius.vertical(top: Radius.circular(sheetRadius));
}

/// Depth is ambient, never a border. Large blur at very low opacity so cards
/// float over the warm background instead of being outlined on it.
class AppShadows {
  const AppShadows._();

  static const List<BoxShadow> ambient = [
    BoxShadow(
      color: Color(0x0A171D1A),
      blurRadius: 32,
      offset: Offset(0, 16),
    ),
    BoxShadow(
      color: Color(0x05171D1A),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];

  /// Bottom sheets lift off the page they cover, so their shadow is inverted.
  static const List<BoxShadow> sheet = [
    BoxShadow(
      color: Color(0x14171D1A),
      blurRadius: 32,
      offset: Offset(0, -4),
    ),
  ];

  /// Bottom navigation lifts upward, so its shadow is inverted.
  static const List<BoxShadow> navBar = [
    BoxShadow(
      color: Color(0x0F171D1A),
      blurRadius: 32,
      offset: Offset(0, -8),
    ),
  ];

  /// Tinted with the brand green so the primary action glows rather than
  /// casting a neutral drop shadow.
  static const List<BoxShadow> floatingAction = [
    BoxShadow(
      color: Color(0x4D0E5C43),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> card = ambient;
  static const List<BoxShadow> floating = ambient;

  /// Cards: drop shadow in light, tonal layering (no shadow) in dark.
  static List<BoxShadow> cardOf(AppPalette p) =>
      p.isDark ? const <BoxShadow>[] : ambient;

  /// Sheets and the nav bar still need a lift in dark — a soft upward wash.
  static List<BoxShadow> sheetOf(AppPalette p) => p.isDark
      ? const [
          BoxShadow(
            color: Color(0x66000000),
            blurRadius: 24,
            offset: Offset(0, -4),
          ),
        ]
      : sheet;

  static List<BoxShadow> navOf(AppPalette p) => p.isDark
      ? const [
          BoxShadow(
            color: Color(0x80000000),
            blurRadius: 24,
            offset: Offset(0, -6),
          ),
        ]
      : navBar;

  /// Brand-green emission for the primary action. Stronger in dark so the
  /// button reads as a light source rather than a floating disc.
  static List<BoxShadow> actionOf(AppPalette p) => [
        BoxShadow(
          color: p.primaryContainer.withOpacity(p.isDark ? 0.32 : 0.30),
          blurRadius: p.isDark ? 16 : 24,
          offset: Offset(0, p.isDark ? 0 : 8),
        ),
      ];
}
