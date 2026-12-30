import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';

/// Направление тенденции расхода корма.
enum FeedingTrend { up, down, flat, unknown }

/// Статистика кормления за 90 дней: средний расход и тенденция.
final class FeedingStatistics {
  const FeedingStatistics({
    required this.avgGramsPerDay,
    required this.trendPercent,
    required this.trend,
    required this.daysWithData,
  });

  /// Средний расход в день по дням с записями кормления (граммы > 0).
  final double? avgGramsPerDay;

  /// Изменение среднего в последних 30 днях окна относительно первых 30,
  /// в процентах; `null`, если данных для сравнения нет.
  final double? trendPercent;

  final FeedingTrend trend;

  /// Число дней с записями кормления в окне 90 дней.
  final int daysWithData;

  bool get hasData => avgGramsPerDay != null;
}

/// Считает статистику кормления по записям кормления активного питомца.
///
/// Окно — 90 календарных дней включая [today]; сравниваются первые 30 дней
/// окна и последние 30 дней. Средний расход делится на число дней с записями
/// кормления с граммами > 0, а не на все дни окна.
FeedingStatistics calculateFeedingStatistics({
  required List<DiaryEntry> entries,
  required LocalDate today,
  int windowDays = 90,
  int compareSegmentDays = 30,
}) {
  final windowStart = today.addDays(-(windowDays - 1));
  final firstStart = windowStart;
  final firstEnd = windowStart.addDays(compareSegmentDays - 1);
  final lastStart = today.addDays(-(compareSegmentDays - 1));

  double? average(LocalDate from, LocalDate to) {
    var sum = 0;
    final days = <LocalDate>{};
    for (final entry in entries) {
      if (entry.kind != DiaryEntryKind.feeding) continue;
      final date = LocalDate.fromDateTime(entry.occurredAt.toLocal());
      if (date.compareTo(from) < 0 || date.compareTo(to) > 0) continue;
      final grams = entry.amountGrams;
      if (grams == null || grams <= 0) continue;
      sum += grams;
      days.add(date);
    }
    if (days.isEmpty) return null;
    return sum / days.length;
  }

  final wholeAvg = average(windowStart, today);
  final firstAvg = average(firstStart, firstEnd);
  final lastAvg = average(lastStart, today);

  final daysWithData = <LocalDate>{};
  for (final entry in entries) {
    if (entry.kind != DiaryEntryKind.feeding) continue;
    final date = LocalDate.fromDateTime(entry.occurredAt.toLocal());
    if (date.compareTo(windowStart) < 0 || date.compareTo(today) > 0) continue;
    final grams = entry.amountGrams;
    if (grams == null || grams <= 0) continue;
    daysWithData.add(date);
  }

  double? trendPercent;
  FeedingTrend trend = FeedingTrend.unknown;
  if (firstAvg != null && lastAvg != null && firstAvg > 0) {
    trendPercent = (lastAvg - firstAvg) / firstAvg * 100;
    if (trendPercent > 0.0001) {
      trend = FeedingTrend.up;
    } else if (trendPercent < -0.0001) {
      trend = FeedingTrend.down;
    } else {
      trend = FeedingTrend.flat;
    }
  }

  return FeedingStatistics(
    avgGramsPerDay: wholeAvg,
    trendPercent: trendPercent,
    trend: trend,
    daysWithData: daysWithData.length,
  );
}
