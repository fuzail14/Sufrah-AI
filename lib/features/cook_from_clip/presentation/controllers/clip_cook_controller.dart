import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/domain/entities/recipe.dart';
import '../../../../core/providers/repository_providers.dart';
import '../../../onboarding_profile/presentation/controllers/profile_controller.dart';
import '../../domain/clip_match.dart';

@immutable
class ClipCookState {
  const ClipCookState({
    this.url = '',
    this.caption = '',
    this.analyzing = false,
    this.ran = false,
    this.matches = const [],
  });

  final String url;
  final String caption;
  final bool analyzing;
  final bool ran;
  final List<Recipe> matches;

  ClipPlatform get platform => detectClipPlatform(url);

  bool get canAnalyze =>
      url.trim().isNotEmpty || caption.trim().isNotEmpty;

  ClipCookState copyWith({
    String? url,
    String? caption,
    bool? analyzing,
    bool? ran,
    List<Recipe>? matches,
  }) {
    return ClipCookState(
      url: url ?? this.url,
      caption: caption ?? this.caption,
      analyzing: analyzing ?? this.analyzing,
      ran: ran ?? this.ran,
      matches: matches ?? this.matches,
    );
  }
}

class ClipCookController extends Notifier<ClipCookState> {
  @override
  ClipCookState build() => const ClipCookState();

  void setUrl(String value) => state = state.copyWith(url: value, ran: false);

  void setCaption(String value) =>
      state = state.copyWith(caption: value, ran: false);

  Future<void> analyze() async {
    if (!state.canAnalyze || state.analyzing) return;
    state = state.copyWith(analyzing: true);
    // Short hold so the kitchen match reads as work, not a fake video watch.
    await Future<void>.delayed(const Duration(milliseconds: 450));
    final profile = ref.read(profileControllerProvider);
    final catalog = ref.read(recipeRepositoryProvider).forProfile(
          profile: profile,
        );
    final matches = matchRecipes(
      catalog: catalog,
      url: state.url,
      caption: state.caption,
    );
    state = state.copyWith(
      analyzing: false,
      ran: true,
      matches: matches,
    );
  }
}

final clipCookControllerProvider =
    NotifierProvider<ClipCookController, ClipCookState>(
  ClipCookController.new,
);
