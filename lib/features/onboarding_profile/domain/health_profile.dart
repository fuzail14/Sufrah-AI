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

/// Medical conditions available when the Patient archetype is chosen.
enum HealthCondition { diabetes, hypertension, celiac, highCholesterol }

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
  });

  /// Stands in for the account name a real sign-in would supply.
  final String name;
  final ProfileType? type;
  final Set<HealthCondition> conditions;

  bool get isComplete =>
      type != null && (type != ProfileType.patient || conditions.isNotEmpty);

  UserProfile copyWith({
    String? name,
    ProfileType? type,
    Set<HealthCondition>? conditions,
  }) {
    return UserProfile(
      name: name ?? this.name,
      type: type ?? this.type,
      conditions: conditions ?? this.conditions,
    );
  }
}
