import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';

void main() {
  test('RER и коэффициент для взрослой стерилизованной собаки', () {
    final norm = FeedingCalculator.calculate(
      weightKg: 10,
      ageMonths: 36,
      sterilized: true,
      activity: FeedingActivityLevel.normal,
      caloriesPer100g: 400,
    );
    final rer = 70 * 5.623413251903491; // 10^0.75
    expect(norm.rerKcal, closeTo(rer, 0.01));
    expect(norm.factor, 1.6);
    expect(norm.kcalPerDay, closeTo(rer * 1.6, 0.01));
    expect(norm.gramsPerDay, closeTo(rer * 1.6 / 4, 0.01));
    expect(norm.usedManualNorm, isFalse);
  });

  test('щенок до 4 месяцев получает повышенный коэффициент', () {
    expect(FeedingCalculator.lifeFactor(ageMonths: 2, sterilized: false), 3.0);
    expect(FeedingCalculator.lifeFactor(ageMonths: 8, sterilized: false), 2.0);
    expect(FeedingCalculator.lifeFactor(ageMonths: 120, sterilized: true), 1.4);
    expect(FeedingCalculator.lifeFactor(ageMonths: 24, sterilized: false), 1.8);
  });

  test('активность меняет коэффициент', () {
    expect(FeedingCalculator.activityFactor(FeedingActivityLevel.low), 0.9);
    expect(FeedingCalculator.activityFactor(FeedingActivityLevel.high), 1.15);
  });

  test('ручная норма переопределяет расчёт в граммах', () {
    final norm = FeedingCalculator.calculate(
      weightKg: 10,
      ageMonths: 36,
      sterilized: true,
      activity: FeedingActivityLevel.normal,
      caloriesPer100g: 400,
      manualNormGramsPerDay: 250,
    );
    expect(norm.usedManualNorm, isTrue);
    expect(norm.gramsPerDay, 250);
    expect(norm.kcalPerDay, greaterThan(0));
  });

  test('без калорийности граммовая норма не считается', () {
    final norm = FeedingCalculator.calculate(
      weightKg: 10,
      ageMonths: 36,
      sterilized: true,
      activity: FeedingActivityLevel.normal,
    );
    expect(norm.gramsPerDay, isNull);
    expect(norm.kcalPerDay, greaterThan(0));
  });

  test('ageInMonths учитывает день рождения', () {
    expect(ageInMonths(DateTime(2025, 12, 31), DateTime(2026, 12, 30)), 11);
    expect(ageInMonths(DateTime(2025, 12, 31), DateTime(2026, 12, 31)), 12);
    expect(ageInMonths(null, DateTime(2026, 12, 31)), isNull);
  });
}
