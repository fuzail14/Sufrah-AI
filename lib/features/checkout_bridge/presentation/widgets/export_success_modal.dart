import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/services/app_url_launcher.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/delivery_partner.dart';

/// Full-screen confirmation after a partner hand-off. Shown as a dialog so
/// it covers the basket rather than replacing the export sheet.
Future<void> showExportSuccessModal(
  BuildContext context, {
  required AppStrings s,
  required DeliveryPartner partner,
  required int itemCount,
  required VoidCallback onDone,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierLabel: s.cartExported,
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 360),
    pageBuilder: (context, _, __) => ExportSuccessModal(
      s: s,
      partner: partner,
      itemCount: itemCount,
      onDone: onDone,
    ),
    transitionBuilder: (context, animation, _, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: const Cubic(0.16, 1, 0.3, 1),
      );
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween(begin: 0.95, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  );
}

class ExportSuccessModal extends ConsumerStatefulWidget {
  const ExportSuccessModal({
    super.key,
    required this.s,
    required this.partner,
    required this.itemCount,
    required this.onDone,
  });

  final AppStrings s;
  final DeliveryPartner partner;
  final int itemCount;
  final VoidCallback onDone;

  @override
  ConsumerState<ExportSuccessModal> createState() => _ExportSuccessModalState();
}

class _ExportSuccessModalState extends ConsumerState<ExportSuccessModal> {
  bool _opening = false;

  Future<void> _openPartner() async {
    if (_opening) return;
    setState(() => _opening = true);
    final opened = await ref.read(urlLauncherProvider).open(
          widget.partner.storeUrl(isAr: widget.s.isAr),
        );
    if (!mounted) return;
    if (opened) {
      widget.onDone();
      return;
    }
    setState(() => _opening = false);
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(content: Text(widget.s.couldNotOpenPartner)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final s = widget.s;
    final partner = widget.partner;
    final itemCount = widget.itemCount;
    final name = partner.label(s.isAr);

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
      child: Material(
        color: palette.isDark ? palette.scrim : palette.ink.withOpacity(0.55),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.marginMobile,
                ),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.stackXl),
                  decoration: BoxDecoration(
                    color: palette.surface,
                    borderRadius:
                        BorderRadius.circular(AppRadius.sheetRadius),
                    border: Border.fromBorderSide(palette.hairline),
                    boxShadow: [
                      BoxShadow(
                        color: palette.shadow.withOpacity(
                          palette.isDark ? 0.4 : 0.12,
                        ),
                        blurRadius: 48,
                        offset: const Offset(0, 24),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: palette.primaryFixed,
                        ),
                        child: Icon(
                          Symbols.task_alt,
                          size: 40,
                          fill: 1,
                          weight: 300,
                          color: palette.primary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.stackLg),
                      Text(
                        s.cartExported,
                        textAlign: TextAlign.center,
                        style: AppTypography.displayMd
                            .copyWith(color: palette.ink),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        s.handedOff(itemCount, name),
                        textAlign: TextAlign.center,
                        style: AppTypography.bodyMd
                            .copyWith(color: palette.inkSecondary),
                      ),
                      const SizedBox(height: AppSpacing.stackLg),
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: palette.surface,
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                          border: Border.all(
                            color: palette.outlineVariant.withOpacity(0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            _PartnerMark(partner: partner),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    name,
                                    style: AppTypography.labelBold
                                        .copyWith(color: palette.ink),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    s.estDelivery(partner.deliveryMinutes),
                                    style: AppTypography.bodyMd.copyWith(
                                      color: palette.inkSecondary,
                                      fontSize: 13,
                                      height: 18 / 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.stackXl),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: FilledButton(
                          onPressed: _opening ? null : _openPartner,
                          style: FilledButton.styleFrom(
                            backgroundColor: palette.saffronContainer,
                            foregroundColor: palette.onSaffronContainer,
                            shape: const StadiumBorder(),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Text(
                                    s.openPartner(name),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTypography.labelBold.copyWith(
                                      color: palette.onSaffronContainer,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                Icon(
                                  Symbols.open_in_new,
                                  size: 18,
                                  weight: 400,
                                  color: palette.onSaffronContainer,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: TextButton(
                          onPressed: _opening ? null : widget.onDone,
                          style: TextButton.styleFrom(
                            foregroundColor: palette.primary,
                            shape: const StadiumBorder(),
                          ),
                          child: Text(
                            s.done,
                            style: AppTypography.labelBold
                                .copyWith(color: palette.primary),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PartnerMark extends StatelessWidget {
  const _PartnerMark({required this.partner});

  final DeliveryPartner partner;

  @override
  Widget build(BuildContext context) {
    final asset = partner.logoAsset;
    return ClipOval(
      child: SizedBox(
        width: 48,
        height: 48,
        child: asset != null
            ? Image.asset(asset, fit: BoxFit.cover)
            : ColoredBox(
                color: partner.background,
                child: Icon(
                  Symbols.delivery_dining,
                  color: partner.foreground,
                  size: 24,
                ),
              ),
      ),
    );
  }
}
