import 'dart:math' as math;

/// Тип корма.
enum FeedingFoodKind { dry, wet, natural, mixed }

/// Уровень активности.
enum FeedingActivityLevel { low, normal, high }

/// План кормления питомца.
final class FeedingPlan {
  const FeedingPlan({
    required this.id,
    required this.petId,
    required this.foodKind,
    required this.brand,
    required this.caloriesPer100g,
    required this.packageWeightGrams,
    required this.activityLevel,
    required this.manualNormGramsPerDay,
    this.mealsPerDay = 1,
    this.portionGrams = const [],
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final int petId;
  final FeedingFoodKind foodKind;
  final String brand;
  final int? caloriesPer100g;
  final int? packageWeightGrams;
  final FeedingActivityLevel activityLevel;
  final int? manualNormGramsPerDay;

  /// Сколько раз в день кормить.
  final int mealsPerDay;

  /// Размеры разовых порций в граммах по приёмам (может быть короче mealsPerDay).
  final List<int> portionGrams;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Сумма заданных порций по приёмам; 0, если порции не заданы.
  int get totalPortionGrams =>
      portionGrams.fold(0, (sum, grams) => sum + (grams > 0 ? grams : 0));

  /// Число фактически заполненных порций.
  int get filledPortions => portionGrams.where((grams) => grams > 0).length;

  /// Порция для слота [slotIndex], иначе — средняя из нормы/порций.
  int? portionForSlot(int slotIndex, int? fallbackNormGrams) {
    if (slotIndex >= 0 &&
        slotIndex < portionGrams.length &&
        portionGrams[slotIndex] > 0) {
      return portionGrams[slotIndex];
    }
    final filled = filledPortions;
    if (totalPortionGrams > 0 && filled > 0) {
      return (totalPortionGrams / filled).round();
    }
    if (fallbackNormGrams != null && fallbackNormGrams > 0) {
      final meals = mealsPerDay < 1 ? 1 : mealsPerDay;
      return (fallbackNormGrams / meals).round();
    }
    return null;
  }
}

/// Результат расчёта суточной нормы.
final class FeedingNorm {
  const FeedingNorm({
    required this.rerKcal,
    required this.kcalPerDay,
    required this.gramsPerDay,
    required this.usedManualNorm,
    required this.factor,
  });

  final double rerKcal;
  final double kcalPerDay;
  final double? gramsPerDay;
  final bool usedManualNorm;
  final double factor;
}

/// Упрощённый расчёт нормы кормления (RER = 70·m^0.75 × коэффициент).
///
/// Норма рекомендательная: приложение не заменяет ветеринара, а ручная
/// корректировка в плане имеет приоритет.
abstract final class FeedingCalculator {
  static FeedingNorm calculate({
    required double weightKg,
    int? ageMonths,
    required bool sterilized,
    required FeedingActivityLevel activity,
    int? caloriesPer100g,
    int? manualNormGramsPerDay,
  }) {
    final safeWeight = weightKg > 0 ? weightKg : 1.0;
    final rer = 70 * math.pow(safeWeight, 0.75).toDouble();
    final factor =
        lifeFactor(ageMonths: ageMonths, sterilized: sterilized) *
        activityFactor(activity);
    final kcal = rer * factor;
    final manual = manualNormGramsPerDay;
    if (manual != null && manual > 0) {
      return FeedingNorm(
        rerKcal: rer,
        kcalPerDay: kcal,
        gramsPerDay: manual.toDouble(),
        usedManualNorm: true,
        factor: factor,
      );
    }
    final kcal100 = caloriesPer100g;
    final grams = kcal100 != null && kcal100 > 0
        ? kcal / (kcal100 / 100)
        : null;
    return FeedingNorm(
      rerKcal: rer,
      kcalPerDay: kcal,
      gramsPerDay: grams,
      usedManualNorm: false,
      factor: factor,
    );
  }

  static double lifeFactor({int? ageMonths, required bool sterilized}) {
    if (ageMonths != null) {
      if (ageMonths < 4) return 3.0;
      if (ageMonths < 12) return 2.0;
      if (ageMonths >= 96) return 1.4;
    }
    return sterilized ? 1.6 : 1.8;
  }

  static double activityFactor(FeedingActivityLevel level) => switch (level) {
    FeedingActivityLevel.low => 0.9,
    FeedingActivityLevel.normal => 1.0,
    FeedingActivityLevel.high => 1.15,
  };
}

/// Возраст в полных месяцах на дату [today].
int? ageInMonths(DateTime? birthDate, DateTime today) {
  if (birthDate == null) return null;
  var months =
      (today.year - birthDate.year) * 12 + today.month - birthDate.month;
  if (today.day < birthDate.day) months--;
  return months < 0 ? 0 : months;
}
