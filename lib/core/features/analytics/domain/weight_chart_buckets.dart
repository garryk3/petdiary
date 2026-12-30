import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/weight/domain/weight_entry.dart';

/// Гранулярность графика веса: корзина день, месяц или год.
enum WeightChartGranularity { day, month, year }

/// Точка графика веса — последнее взвешивание в календарной корзине.
final class WeightChartPoint {
  const WeightChartPoint({required this.bucketStart, required this.entry});

  /// Начало корзины: день, первое число месяца или 1 января.
  final LocalDate bucketStart;
  final WeightEntry entry;
}

/// Подготовленные данные графика веса.
final class WeightChartData {
  const WeightChartData({
    required this.granularity,
    required this.points,
    required this.measurementCount,
  });

  final WeightChartGranularity granularity;
  final List<WeightChartPoint> points;

  /// Число исходных взвешиваний до агрегации.
  final int measurementCount;

  bool get hasData => points.isNotEmpty;
}

/// Выбирает корзину графика: для 7/30 дней — дни; для «Всё время» — годы,
/// если история охватывает больше 730 дней, месяцы — если больше 90 дней,
/// иначе дни.
WeightChartGranularity chooseWeightChartGranularity({
  required LocalDate first,
  required LocalDate last,
  required bool allTime,
}) {
  if (!allTime) return WeightChartGranularity.day;
  final span = first.daysUntil(last).abs();
  if (span > 730) return WeightChartGranularity.year;
  if (span > 90) return WeightChartGranularity.month;
  return WeightChartGranularity.day;
}

/// Группирует взвешивания по календарным корзинам; в корзине остаётся
/// последнее по `measuredOn`/`id` взвешивание, пустые корзины пропускаются.
WeightChartData buildWeightChartData({
  required List<WeightEntry> entries,
  required WeightChartGranularity granularity,
}) {
  final sorted = [...entries]
    ..sort((a, b) {
      final byDate = a.measuredOn.compareTo(b.measuredOn);
      return byDate != 0 ? byDate : a.id.compareTo(b.id);
    });
  final buckets = <LocalDate, WeightEntry>{};
  for (final entry in sorted) {
    final date = entry.measuredOn;
    final start = switch (granularity) {
      WeightChartGranularity.day => LocalDate(date.year, date.month, date.day),
      WeightChartGranularity.month => LocalDate(date.year, date.month, 1),
      WeightChartGranularity.year => LocalDate(date.year, 1, 1),
    };
    buckets[start] = entry;
  }
  final points = [
    for (final bucket in buckets.entries)
      WeightChartPoint(bucketStart: bucket.key, entry: bucket.value),
  ]..sort((a, b) => a.bucketStart.compareTo(b.bucketStart));
  return WeightChartData(
    granularity: granularity,
    points: points,
    measurementCount: entries.length,
  );
}
