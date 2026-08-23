import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/services/app_share.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../onboarding_profile/domain/health_profile.dart';
import '../../domain/weekly_board.dart';
import 'victory_share_card.dart';

Future<void> showVictoryCardSheet(
  BuildContext context, {
  required WeeklyStanding standing,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: standing.onPodium ? 'victory' : 'locked',
    barrierColor: Colors.black.withOpacity(0.62),
    transitionDuration: const Duration(milliseconds: 380),
    pageBuilder: (context, _, __) => VictoryCardSheet(standing: standing),
    transitionBuilder: (context, animation, _, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: const Cubic(0.16, 1, 0.3, 1),
      );
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween(begin: 0.94, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  );
}

class VictoryCardSheet extends ConsumerStatefulWidget {
  const VictoryCardSheet({super.key, required this.standing});

  final WeeklyStanding standing;

  @override
  ConsumerState<VictoryCardSheet> createState() => _VictoryCardSheetState();
}

class _VictoryCardSheetState extends ConsumerState<VictoryCardSheet> {
  final _cardKey = GlobalKey();
  bool _sharing = false;

  Future<void> _shareCard(AppStrings s) async {
    if (_sharing) return;
    setState(() => _sharing = true);
    final standing = widget.standing;
    final category = standing.category.label(s.isAr);
    final text = standing.onPodium
        ? s.sharePodiumText(standing.rank, category, standing.you.score)
        : s.shareClimbText(standing.rank, category, standing.you.score);

    try {
      final bytes = await _capture();
      if (bytes != null) {
        await ref.read(shareProvider).shareImage(bytes: bytes, text: text);
      } else {
        await ref.read(shareProvider).share(text);
      }
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: text));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(s.shareCopied)),
        );
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  Future<Uint8List?> _capture() async {
    final boundary =
        _cardKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return null;
    final image = await boundary.toImage(pixelRatio: 3);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return data?.buffer.asUint8List();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final palette = context.palette;
    final standing = widget.standing;
    final unlocked = standing.onPodium;

    return Material(
      color: Colors.transparent,
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.marginMobile,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RepaintBoundary(
                    key: _cardKey,
                    child: VictoryShareCard(
                      standing: standing,
                      s: s,
                      locked: !unlocked,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (unlocked)
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: FilledButton(
                        onPressed: _sharing ? null : () => _shareCard(s),
                        style: FilledButton.styleFrom(
                          backgroundColor: palette.saffronContainer,
                          foregroundColor: palette.onSaffronContainer,
                          shape: const StadiumBorder(),
                        ),
                        child: Text(
                          s.shareThisCard,
                          style: AppTypography.labelBold.copyWith(
                            color: palette.onSaffronContainer,
                          ),
                        ),
                      ),
                    )
                  else
                    Text(
                      s.daysToPodium(standing.daysToPodium),
                      textAlign: TextAlign.center,
                      style: AppTypography.bodyMd.copyWith(
                        color: Colors.white.withOpacity(0.86),
                      ),
                    ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      s.done,
                      style: AppTypography.labelBold.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
