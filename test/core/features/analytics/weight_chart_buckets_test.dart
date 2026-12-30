import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/analytics/domain/weight_chart_buckets.dart';
import 'package:petdiary/core/features/weight/domain/weight_entry.dart';

WeightEntry _entry(int id, LocalDate date, int grams) => WeightEntry(
  id: id,
  petId: 1,
  measuredOn: date,
  weightGrams: grams,
  note: '',
  createdAt: DateTime.utc(2026, 12, 30),
);

void main() {
  test('выбор корзины: 7/30 дней — дни, всё время — дни/месяцы/годы', () {
    const first = LocalDate(2024, 1, 1);
    const short = LocalDate(2024, 3, 1);
    const medium = LocalDate(2026, 1, 1);
    expect(
      chooseWeightChartGranularity(first: first, last: medium, allTime: false),
      WeightChartGranularity.day,
    );
    expect(
      chooseWeightChartGranularity(first: first, last: short, allTime: true),
      WeightChartGranularity.day,
    );
    expect(
      chooseWeightChartGranularity(
        first: const LocalDate(2026, 1, 1),
        last: const LocalDate(2026, 6, 1),
        allTime: true,
      ),
      WeightChartGranularity.month,
    );
    expect(
      chooseWeightChartGranularity(
        first: const LocalDate(2023, 1, 1),
        last: const LocalDate(2026, 1, 1),
        allTime: true,
      ),
      WeightChartGranularity.year,
    );
  });

  test('в корзине остаётся последнее взвешивание, пустые корзины нет', () {
    final entries = [
      _entry(1, const LocalDate(2026, 1, 5), 12000),
      _entry(2, const LocalDate(2026, 1, 20), 12100),
      _entry(3, const LocalDate(2026, 2, 3), 12200),
      _entry(4, const LocalDate(2026, 2, 25), 12300),
    ];
    final month = buildWeightChartData(
      entries: entries,
      granularity: WeightChartGranularity.month,
    );
    expect(month.granularity, WeightChartGranularity.month);
    expect(month.measurementCount, 4);
    expect(month.points, hasLength(2));
    expect(month.points.map((point) => point.bucketStart), [
      const LocalDate(2026, 1, 1),
      const LocalDate(2026, 2, 1),
    ]);
    expect(month.points.map((point) => point.entry.weightGrams), [
      12100,
      12300,
    ]);

    final day = buildWeightChartData(
      entries: [
        _entry(1, const LocalDate(2026, 1, 5), 12000),
        _entry(2, const LocalDate(2026, 1, 5), 12100),
      ],
      granularity: WeightChartGranularity.day,
    );
    expect(day.points, hasLength(1));
    expect(day.points.single.entry.weightGrams, 12100);
    expect(day.measurementCount, 2);

    final year = buildWeightChartData(
      entries: [
        _entry(1, const LocalDate(2024, 3, 1), 10000),
        _entry(2, const LocalDate(2024, 9, 1), 11000),
        _entry(3, const LocalDate(2026, 2, 1), 12000),
      ],
      granularity: WeightChartGranularity.year,
    );
    expect(year.points.map((point) => point.bucketStart), [
      const LocalDate(2024, 1, 1),
      const LocalDate(2026, 1, 1),
    ]);
    expect(year.points.map((point) => point.entry.weightGrams), [11000, 12000]);
  });
}
