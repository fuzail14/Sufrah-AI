import 'package:flutter/material.dart';

import '../theme/app_palette.dart';

/// Terse accessors so widget code stays readable:
/// `context.text.titleLarge` instead of `Theme.of(context).textTheme...`.
extension ContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get text => Theme.of(this).textTheme;
  ColorScheme get colors => Theme.of(this).colorScheme;
  Size get screenSize => MediaQuery.sizeOf(this);
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;

  /// Design-system tokens for the active brightness.
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
}
