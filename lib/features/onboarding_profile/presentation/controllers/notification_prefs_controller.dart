import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// In-app reminder switches. Sufrah does not schedule OS notifications —
/// these only drive the profile inbox and the settings trailing label.
@immutable
class NotificationPrefs {
  const NotificationPrefs({
    this.breakfast = true,
    this.lunch = true,
    this.dinner = true,
    this.planReady = true,
  });

  final bool breakfast;
  final bool lunch;
  final bool dinner;
  final bool planReady;

  bool get anyOn => breakfast || lunch || dinner || planReady;

  NotificationPrefs copyWith({
    bool? breakfast,
    bool? lunch,
    bool? dinner,
    bool? planReady,
  }) {
    return NotificationPrefs(
      breakfast: breakfast ?? this.breakfast,
      lunch: lunch ?? this.lunch,
      dinner: dinner ?? this.dinner,
      planReady: planReady ?? this.planReady,
    );
  }
}

class NotificationPrefsController extends Notifier<NotificationPrefs> {
  @override
  NotificationPrefs build() => const NotificationPrefs();

  void toggleBreakfast() =>
      state = state.copyWith(breakfast: !state.breakfast);

  void toggleLunch() => state = state.copyWith(lunch: !state.lunch);

  void toggleDinner() => state = state.copyWith(dinner: !state.dinner);

  void togglePlanReady() =>
      state = state.copyWith(planReady: !state.planReady);
}

final notificationPrefsControllerProvider =
    NotifierProvider<NotificationPrefsController, NotificationPrefs>(
  NotificationPrefsController.new,
);
