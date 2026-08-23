import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/domain/entities/meal_slot.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../checkout_bridge/presentation/controllers/basket_controller.dart';
import '../../../meal_planner/domain/day_plan.dart';
import '../../../meal_planner/presentation/controllers/meal_plan_controller.dart';
import 'notification_prefs_controller.dart';

@immutable
class InAppNotice {
  const InAppNotice({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;
}

MealSlot mealSlotForHour(int hour) {
  if (hour < 11) return MealSlot.breakfast;
  if (hour < 16) return MealSlot.lunch;
  return MealSlot.dinner;
}

List<InAppNotice> buildInAppNotices({
  required NotificationPrefs prefs,
  required DayPlan today,
  required int basketCount,
  required AppStrings s,
  required int hour,
}) {
  final notices = <InAppNotice>[];

  if (prefs.planReady && !today.accepted) {
    notices.add(
      InAppNotice(
        icon: Symbols.event_available,
        title: s.noticePlanReadyTitle,
        body: s.noticePlanReadyBody,
      ),
    );
  }

  final slot = mealSlotForHour(hour);
  final mealOn = switch (slot) {
    MealSlot.breakfast => prefs.breakfast,
    MealSlot.lunch => prefs.lunch,
    MealSlot.dinner => prefs.dinner,
  };
  final recipe = today.mealFor(slot);
  if (mealOn && recipe != null) {
    notices.add(
      InAppNotice(
        icon: Symbols.restaurant,
        title: s.noticeMealTitle(slot.label(s.isAr)),
        body: recipe.name(s.isAr),
      ),
    );
  }

  if (basketCount > 0) {
    notices.add(
      InAppNotice(
        icon: Symbols.shopping_basket,
        title: s.noticeBasketTitle,
        body: s.noticeBasketBody(basketCount),
      ),
    );
  }

  return notices;
}

final inAppNoticesProvider = Provider<List<InAppNotice>>((ref) {
  return buildInAppNotices(
    prefs: ref.watch(notificationPrefsControllerProvider),
    today: ref.watch(mealPlanControllerProvider).selectedDay,
    basketCount: ref.watch(basketLinesProvider).length,
    s: ref.watch(stringsProvider),
    hour: DateTime.now().hour,
  );
});
