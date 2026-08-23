import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/health_profile.dart';

/// Photo-led archetype card. Selection is signalled three ways at once — a
/// brand ring, a deeper shadow and a check badge — so the state survives both
/// glance-reading and greyscale.
class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final ProfileType type;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Semantics(
      button: true,
      selected: selected,
      label: '$title. $subtitle',
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedScale(
          scale: selected ? 1.02 : 1,
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.all(AppSpacing.xs),
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: AppRadius.card,
              border: Border.all(
                color: selected ? palette.primary : Colors.transparent,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: palette.primary
                      .withOpacity(selected ? 0.12 : 0.06),
                  blurRadius: selected ? 40 : 32,
                  offset: Offset(0, selected ? 12 : 8),
                ),
              ],
            ),
            child: Stack(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 116,
                      height: 100,
                      child: ClipRRect(
                        borderRadius: AppRadius.photo,
                        child: Image.asset(
                          type.photo,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => ColoredBox(
                            color: palette.surfaceContainer,
                            child: Icon(type.icon, color: palette.outline),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Padding(
                        // Leaves room for the check badge in the corner.
                        padding: const EdgeInsets.only(
                          right: AppSpacing.xl,
                          top: AppSpacing.xs,
                          bottom: AppSpacing.xs,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              style: AppTypography.bodyLg
                                  .copyWith(color: palette.ink),
                            ),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(
                              subtitle,
                              style: AppTypography.bodyMd
                                  .copyWith(color: palette.inkSecondary),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                PositionedDirectional(
                  top: AppSpacing.xs,
                  end: AppSpacing.xs,
                  child: _SelectionBadge(selected: selected),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Only the chosen card is badged — an unselected card carries no empty
/// radio, keeping the stack quiet until a decision is made.
class _SelectionBadge extends StatelessWidget {
  const _SelectionBadge({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return AnimatedScale(
      scale: selected ? 1 : 0,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutBack,
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: palette.primary,
          boxShadow: [
            BoxShadow(
              color: palette.primary.withOpacity(0.4),
              blurRadius: 10,
            ),
          ],
        ),
        child: Icon(Symbols.check, size: 16, fill: 1, color: palette.onPrimary),
      ),
    );
  }
}
