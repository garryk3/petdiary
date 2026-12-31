import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/analytics/domain/weight_chart_buckets.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';

/// Точка динамики показателя по календарной корзине.
final class AnalyticsTrendPoint {
  const AnalyticsTrendPoint({required this.bucketStart, required this.value});

  final LocalDate bucketStart;
  final double value;
}

/// Подготовленные данные линейного графика динамики.
final class AnalyticsTrendData {
  const AnalyticsTrendData({required this.granularity, required this.points});

  final WeightChartGranularity granularity;
  final List<AnalyticsTrendPoint> points;

  bool get hasEnoughData => points.length >= 2;
}

/// Суммарная длительность прогулок по дням/месяцам/годам (минуты).
AnalyticsTrendData buildWalkDurationTrend({
  required List<DiaryEntry> entries,
  required bool allTime,
}) => _buildTrend(
  entries: entries,
  allTime: allTime,
  valueOf: (entry) =>
      entry.kind == DiaryEntryKind.walk &&
          entry.durationMinutes != null &&
          entry.durationMinutes! > 0
      ? entry.durationMinutes!.toDouble()
      : null,
);

/// Суммарное количество корма по дням/месяцам/годам (граммы).
AnalyticsTrendData buildFoodAmountTrend({
  required List<DiaryEntry> entries,
  required bool allTime,
}) => _buildTrend(
  entries: entries,
  allTime: allTime,
  valueOf: (entry) =>
      entry.kind == DiaryEntryKind.feeding &&
          entry.amountGrams != null &&
          entry.amountGrams! > 0
      ? entry.amountGrams!.toDouble()
      : null,
);

AnalyticsTrendData _buildTrend({
  required List<DiaryEntry> entries,
  required bool allTime,
  required double? Function(DiaryEntry entry) valueOf,
}) {
  final buckets = <LocalDate, double>{};
  LocalDate? first;
  LocalDate? last;
  for (final entry in entries) {
    final value = valueOf(entry);
    if (value == null || value <= 0) continue;
    final date = LocalDate.fromDateTime(entry.occurredAt.toLocal());
    if (first == null || date.compareTo(first) < 0) first = date;
    if (last == null || date.compareTo(last) > 0) last = date;
  }
  final granularity = allTime && first != null && last != null
      ? chooseWeightChartGranularity(first: first, last: last, allTime: true)
      : WeightChartGranularity.day;
  for (final entry in entries) {
    final value = valueOf(entry);
    if (value == null || value <= 0) continue;
    final date = LocalDate.fromDateTime(entry.occurredAt.toLocal());
    final bucket = switch (granularity) {
      WeightChartGranularity.day => LocalDate(date.year, date.month, date.day),
      WeightChartGranularity.month => LocalDate(date.year, date.month, 1),
      WeightChartGranularity.year => LocalDate(date.year, 1, 1),
    };
    buckets[bucket] = (buckets[bucket] ?? 0) + value;
  }
  final points = [
    for (final entry in buckets.entries)
      AnalyticsTrendPoint(bucketStart: entry.key, value: entry.value),
  ]..sort((a, b) => a.bucketStart.compareTo(b.bucketStart));
  return AnalyticsTrendData(granularity: granularity, points: points);
}
