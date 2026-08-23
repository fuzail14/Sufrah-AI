import '../../../core/theme/app_images.dart';
import '../../onboarding_profile/domain/health_profile.dart';

/// One row on the public weekly board.
class LeaderEntry {
  const LeaderEntry({
    required this.name,
    required this.score,
    required this.category,
    required this.photo,
    this.isYou = false,
  });

  final String name;
  final int score;
  final ProfileType category;
  final String photo;
  final bool isYou;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }
    return name.isEmpty ? '?' : name[0].toUpperCase();
  }
}

/// Ranked week for one archetype. Accepting daily plans raises [you.score]
/// and can push the shopper onto the public top 3.
class WeeklyStanding {
  const WeeklyStanding({
    required this.category,
    required this.podium,
    required this.you,
    required this.rank,
  });

  final ProfileType category;
  final List<LeaderEntry> podium;
  final LeaderEntry you;
  final int rank;

  bool get onPodium => rank >= 1 && rank <= 3 && podium.any((e) => e.isYou);

  /// Days still needed to overtake the last podium seat. Zero if already on it.
  int get daysToPodium {
    if (onPodium || podium.isEmpty) return 0;
    return (podium.last.score + 1 - you.score).clamp(0, 7);
  }
}

/// Preview rivals so the board is never empty. Replaced by live accounts
/// when a backend exists. Scores are accepted-plan days this week.
const Map<ProfileType, List<LeaderEntry>> kPreviewRivals = {
  ProfileType.gym: [
    LeaderEntry(
      name: 'Faisal',
      score: 6,
      category: ProfileType.gym,
      photo: AppImages.profileGym,
    ),
    LeaderEntry(
      name: 'Noura',
      score: 5,
      category: ProfileType.gym,
      photo: AppImages.avatarProfile,
    ),
    LeaderEntry(
      name: 'Khalid',
      score: 4,
      category: ProfileType.gym,
      photo: AppImages.avatarUserAlt,
    ),
  ],
  ProfileType.patient: [
    LeaderEntry(
      name: 'Reem',
      score: 5,
      category: ProfileType.patient,
      photo: AppImages.profileMedical,
    ),
    LeaderEntry(
      name: 'Yusuf',
      score: 4,
      category: ProfileType.patient,
      photo: AppImages.avatarProfileAlt,
    ),
    LeaderEntry(
      name: 'Dana',
      score: 3,
      category: ProfileType.patient,
      photo: AppImages.profileEveryday,
    ),
  ],
  ProfileType.normal: [
    LeaderEntry(
      name: 'Layla',
      score: 6,
      category: ProfileType.normal,
      photo: AppImages.profileEveryday,
    ),
    LeaderEntry(
      name: 'Omar',
      score: 5,
      category: ProfileType.normal,
      photo: AppImages.profileGym,
    ),
    LeaderEntry(
      name: 'Huda',
      score: 3,
      category: ProfileType.normal,
      photo: AppImages.avatarProfile,
    ),
  ],
};

/// Chip order on the board: everyday first, then gym, then medical.
const List<ProfileType> kBoardCategories = [
  ProfileType.normal,
  ProfileType.gym,
  ProfileType.patient,
];

WeeklyStanding standingFor({
  required ProfileType category,
  required String userName,
  required int acceptedDays,
}) {
  final you = LeaderEntry(
    name: userName,
    score: acceptedDays,
    category: category,
    photo: AppImages.avatarUser,
    isYou: true,
  );
  final ranked = [...kPreviewRivals[category] ?? const <LeaderEntry>[], you]
    ..sort((a, b) {
      final byScore = b.score.compareTo(a.score);
      if (byScore != 0) return byScore;
      if (a.isYou) return -1;
      if (b.isYou) return 1;
      return a.name.compareTo(b.name);
    });
  return WeeklyStanding(
    category: category,
    podium: ranked.take(3).toList(growable: false),
    you: you,
    rank: ranked.indexWhere((e) => e.isYou) + 1,
  );
}
