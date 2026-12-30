import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_statistics.dart';

DiaryEntry _entry({
  required DateTime occurredAt,
  int? grams,
  DiaryEntryKind kind = DiaryEntryKind.feeding,
}) => DiaryEntry(
  id: 1,
  petId: 1,
  kind: kind,
  title: 'Кормление',
  notes: '',
  durationMinutes: null,
  amountGrams: grams,
  occurredAt: occurredAt,
  createdAt: occurredAt,
  updatedAt: occurredAt,
);

void main() {
  final today = const LocalDate(2026, 12, 30);

  test('среднее делится на дни с записями кормления, а не на 90 дней', () {
    final stats = calculateFeedingStatistics(
      entries: [_entry(occurredAt: DateTime(2026, 12, 30, 9), grams: 50)],
      today: today,
    );
    expect(stats.avgGramsPerDay, 50);
    expect(stats.daysWithData, 1);
    expect(stats.trend, FeedingTrend.unknown);
    expect(stats.trendPercent, isNull);
  });

  test('тенденция сравнивает первые и последние 30 дней окна', () {
    final stats = calculateFeedingStatistics(
      entries: [
        // Первые 30 дней окна (2–31 октября).
        _entry(occurredAt: DateTime(2026, 10, 10, 9), grams: 100),
        _entry(occurredAt: DateTime(2026, 10, 10, 19), grams: 100),
        // Последние 30 дней окна (1–30 декабря).
        _entry(occurredAt: DateTime(2026, 12, 10, 9), grams: 300),
        // Вне окна 90 дней и не тот вид — игнорируются.
        _entry(occurredAt: DateTime(2026, 9, 1, 9), grams: 999),
        _entry(
          occurredAt: DateTime(2026, 12, 10, 10),
          grams: 999,
          kind: DiaryEntryKind.walk,
        ),
      ],
      today: today,
    );
    expect(stats.avgGramsPerDay, 250);
    expect(stats.trend, FeedingTrend.up);
    expect(stats.trendPercent, closeTo(50, 0.0001));
    expect(stats.daysWithData, 2);
  });

  test('тенденция вниз, без изменений и без данных за начало периода', () {
    final down = calculateFeedingStatistics(
      entries: [
        _entry(occurredAt: DateTime(2026, 10, 5, 9), grams: 200),
        _entry(occurredAt: DateTime(2026, 12, 5, 9), grams: 150),
      ],
      today: today,
    );
    expect(down.trend, FeedingTrend.down);
    expect(down.trendPercent, closeTo(-25, 0.0001));

    final flat = calculateFeedingStatistics(
      entries: [
        _entry(occurredAt: DateTime(2026, 10, 5, 9), grams: 200),
        _entry(occurredAt: DateTime(2026, 12, 5, 9), grams: 200),
      ],
      today: today,
    );
    expect(flat.trend, FeedingTrend.flat);
    expect(flat.trendPercent, closeTo(0, 0.0001));

    final noStart = calculateFeedingStatistics(
      entries: [_entry(occurredAt: DateTime(2026, 12, 5, 9), grams: 200)],
      today: today,
    );
    expect(noStart.hasData, isTrue);
    expect(noStart.trend, FeedingTrend.unknown);
    expect(noStart.trendPercent, isNull);

    final empty = calculateFeedingStatistics(entries: const [], today: today);
    expect(empty.hasData, isFalse);
    expect(empty.avgGramsPerDay, isNull);
  });
}
