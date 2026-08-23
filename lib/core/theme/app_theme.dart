import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_palette.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

/// Builds the app-wide [ThemeData] from the design-system tokens.
///
/// Both brightnesses are generated from the same builder so a token added to
/// [AppPalette] automatically flows into light and dark without divergence.
class AppTheme {
  const AppTheme._();

  static ThemeData light() => _build(AppPalette.light, Brightness.light);

  static ThemeData dark() => _build(AppPalette.dark, Brightness.dark);

  static ThemeData _build(AppPalette p, Brightness brightness) {
    final isLight = brightness == Brightness.light;

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: p.primaryContainer,
      onPrimary: p.onPrimary,
      primaryContainer: p.primaryTint,
      onPrimaryContainer: p.primary,
      secondary: p.saffron,
      onSecondary: isLight ? Colors.white : p.onSaffronContainer,
      secondaryContainer: p.saffronContainer,
      onSecondaryContainer: p.onSaffronContainer,
      surface: p.surface,
      onSurface: p.ink,
      surfaceContainerLowest: p.surface,
      surfaceContainerLow: p.surfaceLow,
      surfaceContainer: p.surfaceContainer,
      surfaceContainerHigh: p.surfaceHigh,
      surfaceContainerHighest: p.surfaceHighest,
      onSurfaceVariant: p.inkSecondary,
      outline: p.outline,
      outlineVariant: p.outlineVariant,
      error: p.error,
      onError: isLight ? Colors.white : const Color(0xFF690005),
      errorContainer: p.errorContainer,
      shadow: p.shadow,
      scrim: p.scrim,
    );

    final textTheme = const TextTheme(
      displayLarge: AppTypography.displayLg,
      displayMedium: AppTypography.displayMd,
      displaySmall: AppTypography.displayMd,
      headlineLarge: AppTypography.displayMd,
      headlineMedium: AppTypography.displayMd,
      headlineSmall: AppTypography.titleLg,
      titleLarge: AppTypography.titleLg,
      titleMedium: AppTypography.titleMd,
      titleSmall: AppTypography.labelBold,
      bodyLarge: AppTypography.bodyLg,
      bodyMedium: AppTypography.bodyMd,
      bodySmall: AppTypography.labelBold,
      labelLarge: AppTypography.labelBold,
      labelMedium: AppTypography.labelSm,
      labelSmall: AppTypography.labelXs,
    ).apply(bodyColor: p.ink, displayColor: p.ink);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: p.background,
      canvasColor: p.background,
      fontFamily: AppTypography.family,
      textTheme: textTheme,
      splashFactory: InkSparkle.splashFactory,
      extensions: <ThemeExtension<dynamic>>[p],
      appBarTheme: AppBarTheme(
        backgroundColor: p.background,
        surfaceTintColor: Colors.transparent,
        foregroundColor: p.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: p.ink),
        titleTextStyle: AppTypography.titleLg.copyWith(color: p.ink),
        systemOverlayStyle:
            isLight ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      ),
      cardTheme: CardTheme(
        color: p.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.card),
      ),
      dividerTheme: DividerThemeData(
        color: p.outlineVariant.withOpacity(isLight ? 0.5 : 0.6),
        thickness: 1,
        space: 1,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: isLight ? p.surface : p.primaryTint,
        selectedColor: p.primaryContainer,
        side: BorderSide.none,
        labelStyle: AppTypography.labelBold.copyWith(color: p.ink),
        secondaryLabelStyle: AppTypography.labelBold.copyWith(color: p.onPrimary),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        shape: const StadiumBorder(),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: p.primaryContainer,
          foregroundColor: p.onPrimary,
          disabledBackgroundColor: p.surfaceHigh,
          disabledForegroundColor: p.outline,
          minimumSize: const Size.fromHeight(56),
          elevation: 0,
          textStyle: AppTypography.labelBold,
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.button),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.ink,
          minimumSize: const Size.fromHeight(56),
          side: BorderSide(color: p.outlineVariant),
          textStyle: AppTypography.labelBold,
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.button),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.primaryContainer,
          textStyle: AppTypography.labelBold,
        ),
      ),
      iconTheme: IconThemeData(color: p.ink, size: 24, weight: 300),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: p.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheet),
      ),
      dialogTheme: DialogTheme(
        backgroundColor: p.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.card),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.ink,
        contentTextStyle: AppTypography.bodyMd.copyWith(color: p.background),
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.button),
      ),
    );
  }
}
