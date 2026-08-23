import '../../../core/domain/entities/macro_set.dart';
import '../../../core/domain/entities/meal_slot.dart';
import '../../../core/domain/entities/recipe.dart';

/// A single day's three assigned meals plus acceptance state.
class DayPlan {
  const DayPlan({
    required this.date,
    required this.meals,
    this.accepted = false,
  });

  final DateTime date;
  final Map<MealSlot, Recipe> meals;
  final bool accepted;

  Recipe? mealFor(MealSlot slot) => meals[slot];

  /// Rolled-up macros for the whole day (used in the day summary header).
  MacroSet get dailyMacros =>
      meals.values.fold(MacroSet.zero, (sum, r) => sum + r.macros);

  DayPlan copyWith({Map<MealSlot, Recipe>? meals, bool? accepted}) => DayPlan(
        date: date,
        meals: meals ?? this.meals,
        accepted: accepted ?? this.accepted,
      );
}

/// The full 7-day plan and which day is in focus.
class WeekPlan {
  const WeekPlan({required this.days, required this.selectedIndex});

  final List<DayPlan> days;
  final int selectedIndex;

  DayPlan get selectedDay => days[selectedIndex];

  WeekPlan copyWith({List<DayPlan>? days, int? selectedIndex}) => WeekPlan(
        days: days ?? this.days,
        selectedIndex: selectedIndex ?? this.selectedIndex,
      );
}
