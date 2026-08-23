import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/domain/entities/meal_slot.dart';
import '../../../../core/domain/entities/recipe.dart';
import '../../../../core/domain/repositories/recipe_repository.dart';
import '../../../../core/providers/repository_providers.dart';
import '../../../onboarding_profile/domain/health_profile.dart';
import '../../../onboarding_profile/presentation/controllers/calorie_target_controller.dart';
import '../../../onboarding_profile/presentation/controllers/profile_controller.dart';
import '../../domain/day_plan.dart';
import '../../domain/nutrition_targets.dart';

/// Generates and mutates the 7-day plan. It re-derives the whole week whenever
/// the active [UserProfile] changes — proving the profile → recipe data flow.
class MealPlanController extends Notifier<WeekPlan> {
  final Random _random = Random();

  @override
  WeekPlan build() {
    final profile = ref.watch(profileControllerProvider);
    final repo = ref.watch(recipeRepositoryProvider);
    return _generateWeek(profile, repo);
  }

  /// Saudi week begins on Saturday.
  List<DateTime> _weekDates() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    // DateTime.saturday == 6. Walk back to the most recent Saturday.
    final offset = (today.weekday - DateTime.saturday) % 7;
    final saturday = today.subtract(Duration(days: offset));
    return List.generate(7, (i) => saturday.add(Duration(days: i)));
  }

  WeekPlan _generateWeek(UserProfile profile, RecipeRepository repo) {
    final dates = _weekDates();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final days = dates
        .map((d) => DayPlan(date: d, meals: _pickDay(profile, repo)))
        .toList();

    final todayIndex = dates.indexWhere((d) => d == today);
    return WeekPlan(
      days: days,
      selectedIndex: todayIndex >= 0 ? todayIndex : 0,
    );
  }

  Map<MealSlot, Recipe> _pickDay(UserProfile profile, RecipeRepository repo) {
    final meals = <MealSlot, Recipe>{};
    for (final slot in MealSlot.values) {
      final options = repo.forProfile(profile: profile, slot: slot);
      if (options.isNotEmpty) {
        meals[slot] = options[_random.nextInt(options.length)];
      }
    }
    return meals;
  }

  void selectDay(int index) {
    if (index == state.selectedIndex) return;
    state = state.copyWith(selectedIndex: index);
  }

  /// Regenerates all three meals for the currently selected day.
  void regenerateSelectedDay() {
    final profile = ref.read(profileControllerProvider);
    final repo = ref.read(recipeRepositoryProvider);
    _updateSelectedDay(
      (day) => day.copyWith(meals: _pickDay(profile, repo), accepted: false),
    );
  }

  /// Swaps a single meal for a different recipe in the same slot.
  void swapMeal(MealSlot slot) {
    final profile = ref.read(profileControllerProvider);
    final repo = ref.read(recipeRepositoryProvider);
    final current = state.selectedDay.mealFor(slot);
    final options = repo.forProfile(profile: profile, slot: slot);
    if (options.isEmpty) return;

    Recipe next = options[_random.nextInt(options.length)];
    if (options.length > 1) {
      // Ensure the swap actually changes the meal.
      while (next.id == current?.id) {
        next = options[_random.nextInt(options.length)];
      }
    }
    _updateSelectedDay((day) {
      final meals = Map<MealSlot, Recipe>.from(day.meals)..[slot] = next;
      return day.copyWith(meals: meals, accepted: false);
    });
  }

  void acceptSelectedDay() {
    _updateSelectedDay((day) => day.copyWith(accepted: true));
  }

  void _updateSelectedDay(DayPlan Function(DayPlan) transform) {
    final days = [...state.days];
    days[state.selectedIndex] = transform(days[state.selectedIndex]);
    state = state.copyWith(days: days);
  }
}

final mealPlanControllerProvider =
    NotifierProvider<MealPlanController, WeekPlan>(MealPlanController.new);

/// Daily goals for the active archetype, shown as the ring and macro bars.
final nutritionTargetsProvider = Provider<NutritionTargets>(
  (ref) => NutritionTargets.forProfile(
    ref.watch(profileControllerProvider),
    calorieOverride: ref.watch(calorieTargetControllerProvider),
  ),
);

/// Flat list of every recipe assigned across the week — the input to the
/// Smart Grocery Basket aggregation.
final weeklyRecipesProvider = Provider<List<Recipe>>((ref) {
  final week = ref.watch(mealPlanControllerProvider);
  return [
    for (final day in week.days) ...day.meals.values,
  ];
});
