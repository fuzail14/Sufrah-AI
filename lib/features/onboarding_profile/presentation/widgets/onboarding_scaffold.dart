import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';

/// Pinned action bar for the onboarding steps.
///
/// Instead of a hard-edged bar, content dissolves into the background through
/// a tall gradient so the list underneath reads as continuous.
class OnboardingActionBar extends StatelessWidget {
  const OnboardingActionBar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Stack(
        children: [
          // The fade is decoration only — it must not swallow taps aimed at
          // the list scrolling underneath it.
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      palette.background,
                      palette.background,
                      palette.background.withOpacity(0),
                    ],
                    stops: const [0, 0.6, 1],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.marginMobile,
              AppSpacing.xxl + AppSpacing.md,
              AppSpacing.marginMobile,
              bottomInset > 0 ? bottomInset : AppSpacing.xxl,
            ),
            child: child,
          ),
        ],
      ),
    );
  }
}
