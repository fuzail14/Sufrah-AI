import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_images.dart';

/// The three top-level archetypes the whole app filters against.
enum ProfileType { gym, patient, normal }

extension ProfileTypeX on ProfileType {
  String label(bool isAr) {
    switch (this) {
      case ProfileType.gym:
        return isAr ? 'رياضي ولياقة' : 'Gym & Athlete';
      case ProfileType.patient:
        return isAr ? 'حِمية طبية' : 'Medical Diet';
      case ProfileType.normal:
        return isAr ? 'يومي' : 'Everyday';
    }
  }

  IconData get icon {
    switch (this) {
      case ProfileType.gym:
        return Symbols.exercise;
      case ProfileType.patient:
        return Symbols.health_and_safety;
      case ProfileType.normal:
        return Symbols.restaurant;
    }
  }

  /// Editorial photograph representing the archetype on the selection cards.
  String get photo {
    switch (this) {
      case ProfileType.gym:
        return AppImages.profileGym;
      case ProfileType.patient:
        return AppImages.profileMedical;
      case ProfileType.normal:
        return AppImages.profileEveryday;
    }
  }

  Color get color {
    switch (this) {
      case ProfileType.gym:
        return AppColors.gym;
      case ProfileType.patient:
        return AppColors.patient;
      case ProfileType.normal:
        return AppColors.normal;
    }
  }
}

/// How a restriction is grouped on the onboarding list.
enum ConditionGroup { medical, diet, allergy }

/// Medical conditions, lifestyle diets and the two allergies most often
/// reported in Saudi kitchens. Custom free-text allergies live on
/// [UserProfile], not here.
enum HealthCondition {
  diabetes,
  hypertension,
  celiac,
  highCholesterol,
  keto,
  sugarFree,
  peanutFree,
  tahiniFree,
}

extension HealthConditionX on HealthCondition {
  String label(bool isAr) {
    switch (this) {
      case HealthCondition.diabetes:
        return isAr ? 'السكري' : 'Diabetes';
      case HealthCondition.hypertension:
        return isAr ? 'ضغط الدم' : 'Hypertension';
      case HealthCondition.celiac:
        return isAr ? 'حساسية القمح (سيلياك)' : 'Celiac / Gluten';
      case HealthCondition.highCholesterol:
        return isAr ? 'ارتفاع الكوليسترول' : 'High Cholesterol';
      case HealthCondition.keto:
        return isAr ? 'كيتو' : 'Keto';
      case HealthCondition.sugarFree:
        return isAr ? 'خالية من السكر' : 'Sugar-free';
      case HealthCondition.peanutFree:
        return isAr ? 'خالٍ من الفول السوداني' : 'Peanut-free';
      case HealthCondition.tahiniFree:
        return isAr ? 'خالٍ من الطحينة / السمسم' : 'Tahini / sesame-free';
    }
  }

  String description(bool isAr) {
    switch (this) {
      case HealthCondition.diabetes:
        return isAr ? 'مؤشر سكري منخفض' : 'Low glycemic index meals';
      case HealthCondition.hypertension:
        return isAr ? 'قليل الصوديوم' : 'Low sodium meals';
      case HealthCondition.celiac:
        return isAr ? 'خالٍ من الغلوتين' : 'Strictly gluten-free';
      case HealthCondition.highCholesterol:
        return isAr ? 'قليل الدهون المشبعة' : 'Low saturated fat';
      case HealthCondition.keto:
        return isAr
            ? 'أقل من ٢٥ جم كربوهيدرات في الحصة'
            : 'Under 25g carbs per serving';
      case HealthCondition.sugarFree:
        return isAr
            ? 'بدون تمر أو عسل أو سكر مضاف'
            : 'No dates, honey or added sugar';
      case HealthCondition.peanutFree:
        return isAr
            ? 'يستبعد الفول السوداني ومنتجاته'
            : 'Excludes peanuts and peanut products';
      case HealthCondition.tahiniFree:
        return isAr
            ? 'يستبعد الطحينة والسمسم (حساسية شائعة)'
            : 'Excludes tahini, tahnia and sesame';
    }
  }

  IconData get icon {
    switch (this) {
      case HealthCondition.diabetes:
        return Symbols.vital_signs;
      case HealthCondition.hypertension:
        return Symbols.blood_pressure;
      case HealthCondition.celiac:
        return Symbols.grass;
      case HealthCondition.highCholesterol:
        return Symbols.water_drop;
      case HealthCondition.keto:
        return Symbols.nutrition;
      case HealthCondition.sugarFree:
        return Symbols.no_food;
      case HealthCondition.peanutFree:
        return Symbols.allergy;
      case HealthCondition.tahiniFree:
        return Symbols.spa;
    }
  }

  ConditionGroup get group {
    switch (this) {
      case HealthCondition.keto:
      case HealthCondition.sugarFree:
        return ConditionGroup.diet;
      case HealthCondition.peanutFree:
      case HealthCondition.tahiniFree:
        return ConditionGroup.allergy;
      case HealthCondition.diabetes:
      case HealthCondition.hypertension:
      case HealthCondition.celiac:
      case HealthCondition.highCholesterol:
        return ConditionGroup.medical;
    }
  }
}

/// Immutable user profile state. Held by a Riverpod Notifier and read across
/// the app to filter recipes.
@immutable
class UserProfile {
  const UserProfile({
    this.name = 'Mubarak',
    this.type,
    this.conditions = const {},
    this.customAllergies = const [],
  });

  /// Stands in for the account name a real sign-in would supply.
  final String name;
  final ProfileType? type;
  final Set<HealthCondition> conditions;

  /// Free-text allergens the shopper typed in (e.g. "shrimp", "لوز").
  final List<String> customAllergies;

  bool get isComplete => type != null;

  UserProfile copyWith({
    String? name,
    ProfileType? type,
    Set<HealthCondition>? conditions,
    List<String>? customAllergies,
  }) {
    return UserProfile(
      name: name ?? this.name,
      type: type ?? this.type,
      conditions: conditions ?? this.conditions,
      customAllergies: customAllergies ?? this.customAllergies,
    );
  }
}
