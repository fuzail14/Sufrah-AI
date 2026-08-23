import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/delivery_partner.dart';

/// A hand-off button wearing the partner's own brand colour, so the jump out
/// of Sufrah is visually honest.
class PartnerButton extends StatelessWidget {
  const PartnerButton({
    super.key,
    required this.partner,
    required this.isAr,
    required this.processingLabel,
    required this.processing,
    required this.disabled,
    required this.onTap,
  });

  final DeliveryPartner partner;
  final bool isAr;
  final String processingLabel;
  final bool processing;
  final bool disabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = partner.foreground;

    return Opacity(
      opacity: disabled && !processing ? 0.5 : 1,
      child: Material(
        color: partner.background,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.button),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: disabled ? null : onTap,
          child: SizedBox(
            height: 56,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (processing) ...[
                    SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(foreground),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                  ],
                  Flexible(
                    child: Text(
                      processing ? processingLabel : partner.label(isAr),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodyLg.copyWith(color: foreground),
                    ),
                  ),
                  if (!processing) ...[
                    const SizedBox(width: AppSpacing.xs),
                    Icon(partner.icon, size: 18, weight: 400, color: foreground),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
