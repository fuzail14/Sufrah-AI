import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

Future<T?> showSettingsSheet<T>({
  required BuildContext context,
  required Widget child,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
      child: child,
    ),
  );
}

/// Shared chrome for profile settings sheets: handle, title, optional
/// subtitle, then the caller's body.
class SettingsSheetScaffold extends StatelessWidget {
  const SettingsSheetScaffold({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.scrollable = false,
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.86;

    final header = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Container(
            width: 48,
            height: 6,
            decoration: BoxDecoration(
              color: palette.surfaceHigh,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          title,
          style: AppTypography.titleMd.copyWith(color: palette.ink),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            subtitle!,
            style: AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
          ),
        ],
        const SizedBox(height: AppSpacing.md),
      ],
    );

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        AppSpacing.md,
        AppSpacing.marginMobile,
        AppSpacing.stackLg,
      ),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: AppRadius.sheet,
        boxShadow: AppShadows.sheetOf(palette),
      ),
      child: SafeArea(
        top: false,
        child: scrollable
            ? Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  header,
                  Flexible(child: child),
                ],
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [header, child],
              ),
      ),
    );
  }
}
