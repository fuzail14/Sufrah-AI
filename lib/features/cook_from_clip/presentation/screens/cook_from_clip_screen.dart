import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/recipe_photo.dart';
import '../../domain/clip_match.dart';
import '../controllers/clip_cook_controller.dart';

class CookFromClipScreen extends ConsumerStatefulWidget {
  const CookFromClipScreen({super.key});

  @override
  ConsumerState<CookFromClipScreen> createState() => _CookFromClipScreenState();
}

class _CookFromClipScreenState extends ConsumerState<CookFromClipScreen> {
  late final TextEditingController _url;
  late final TextEditingController _caption;

  @override
  void initState() {
    super.initState();
    final state = ref.read(clipCookControllerProvider);
    _url = TextEditingController(text: state.url);
    _caption = TextEditingController(text: state.caption);
  }

  @override
  void dispose() {
    _url.dispose();
    _caption.dispose();
    super.dispose();
  }

  String _platformLabel(AppStrings s, ClipPlatform platform) {
    return switch (platform) {
      ClipPlatform.instagram => s.platformInstagram,
      ClipPlatform.tiktok => s.platformTiktok,
      ClipPlatform.youtube => s.platformYoutube,
      ClipPlatform.other => s.platformOther,
      ClipPlatform.none => '',
    };
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final palette = context.palette;
    final state = ref.watch(clipCookControllerProvider);
    final controller = ref.read(clipCookControllerProvider.notifier);

    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(
        backgroundColor: palette.background,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          tooltip: s.back,
          onPressed: () => context.pop(),
          icon: Transform.flip(
            flipX: Directionality.of(context) == TextDirection.rtl,
            child: Icon(Symbols.arrow_back, color: palette.ink),
          ),
        ),
        title: Text(
          s.cookFromClip,
          style: AppTypography.titleMd.copyWith(color: palette.ink),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.marginMobile,
          AppSpacing.sm,
          AppSpacing.marginMobile,
          AppSpacing.stackXl,
        ),
        children: [
          Text(
            s.cookFromClipHint,
            style: AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
          ),
          const SizedBox(height: AppSpacing.stackLg),
          TextField(
            controller: _url,
            onChanged: controller.setUrl,
            keyboardType: TextInputType.url,
            textInputAction: TextInputAction.next,
            style: AppTypography.bodyMd.copyWith(color: palette.ink),
            decoration: InputDecoration(
              labelText: s.clipLinkLabel,
              hintText: s.clipLinkHint,
              filled: true,
              fillColor: palette.surface,
              suffixIcon: IconButton(
                tooltip: s.pasteLink,
                onPressed: () async {
                  final data = await Clipboard.getData(Clipboard.kTextPlain);
                  final text = data?.text?.trim();
                  if (text == null || text.isEmpty) return;
                  _url.text = text;
                  controller.setUrl(text);
                },
                icon: Icon(Symbols.content_paste, color: palette.outline),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _caption,
            onChanged: controller.setCaption,
            minLines: 2,
            maxLines: 4,
            textInputAction: TextInputAction.done,
            style: AppTypography.bodyMd.copyWith(color: palette.ink),
            decoration: InputDecoration(
              labelText: s.clipCaptionLabel,
              hintText: s.clipCaptionHint,
              filled: true,
              fillColor: palette.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
            ),
          ),
          if (state.platform != ClipPlatform.none) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              s.clipPlatform(_platformLabel(s, state.platform)),
              style: AppTypography.labelSm.copyWith(color: palette.primary),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: state.canAnalyze && !state.analyzing
                  ? controller.analyze
                  : null,
              child: Text(
                state.analyzing ? s.clipMatching : s.clipAnalyze,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            s.clipHonestNote,
            style: AppTypography.labelSm.copyWith(color: palette.inkSecondary),
          ),
          if (state.ran) ...[
            const SizedBox(height: AppSpacing.stackLg),
            Text(
              state.matches.isEmpty ? s.clipNoMatch : s.clipMatches,
              style: AppTypography.bodyLg.copyWith(color: palette.ink),
            ),
            const SizedBox(height: AppSpacing.sm),
            if (state.matches.isEmpty)
              Text(
                s.clipNoMatchBody,
                style:
                    AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
              )
            else
              for (final recipe in state.matches)
                _MatchTile(
                  name: recipe.name(s.isAr),
                  kcal: '${recipe.macros.calories} ${s.kcal}',
                  minutes: s.minutesLabel(recipe.totalMinutes),
                  onTap: () => context.push(AppRoutes.recipePath(recipe.id)),
                  child: RecipePhoto(recipe: recipe),
                ),
          ],
        ],
      ),
    );
  }
}

class _MatchTile extends StatelessWidget {
  const _MatchTile({
    required this.name,
    required this.kcal,
    required this.minutes,
    required this.onTap,
    required this.child,
  });

  final String name;
  final String kcal;
  final String minutes;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Material(
        color: palette.surface,
        borderRadius: AppRadius.card,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.card,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: AppRadius.card,
              border: Border.fromBorderSide(palette.hairline),
              boxShadow: AppShadows.cardOf(palette),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    child: SizedBox(width: 72, height: 72, child: child),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style:
                              AppTypography.bodyLg.copyWith(color: palette.ink),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$kcal · $minutes',
                          style: AppTypography.labelSm
                              .copyWith(color: palette.inkSecondary),
                        ),
                      ],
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
