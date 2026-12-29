import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_schedule_calculator.dart';

Procedure _p({
  required ProcedureScheduleType type,
  int? intervalValue,
  ProcedureIntervalUnit? unit,
  ProcedureIntervalAnchor? anchor,
  int weekdaysMask = 0,
  LocalDate? start,
  LocalDate? end,
}) => Procedure(
  id: 1,
  categoryId: 1,
  petId: null,
  title: 'Тест',
  notes: '',
  scheduleType: type,
  intervalValue: intervalValue,
  intervalUnit: unit,
  intervalAnchor: anchor,
  weekdaysMask: weekdaysMask,
  times: const [ClockTime(9, 0)],
  startDate: start ?? const LocalDate(2026, 1, 1),
  endDate: end,
  active: true,
  requiresData: false,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

void main() {
  test('daily: дни в окне', () {
    final p = _p(type: ProcedureScheduleType.daily);
    final dates = ProcedureScheduleCalculator.datesInWindow(
      p,
      const LocalDate(2026, 1, 1),
      const LocalDate(2026, 1, 3),
    );
    expect(dates, const [
      LocalDate(2026, 1, 1),
      LocalDate(2026, 1, 2),
      LocalDate(2026, 1, 3),
    ]);
  });

  test('weekly: только выбранные дни недели', () {
    // 2026-01-01 — четверг (4), 2026-01-03 — суббота (6).
    final p = _p(
      type: ProcedureScheduleType.weekly,
      weekdaysMask: Procedure.maskOf([4, 6]),
    );
    final dates = ProcedureScheduleCalculator.datesInWindow(
      p,
      const LocalDate(2026, 1, 1),
      const LocalDate(2026, 1, 4),
    );
    expect(dates, const [LocalDate(2026, 1, 1), LocalDate(2026, 1, 3)]);
  });

  test('interval: каждые 2 месяца с зажимом конца месяца', () {
    final p = _p(
      type: ProcedureScheduleType.interval,
      intervalValue: 2,
      unit: ProcedureIntervalUnit.months,
      anchor: ProcedureIntervalAnchor.fixed,
      start: const LocalDate(2026, 1, 31),
    );
    final dates = ProcedureScheduleCalculator.datesInWindow(
      p,
      const LocalDate(2026, 1, 1),
      const LocalDate(2026, 8, 1),
    );
    expect(dates, const [
      LocalDate(2026, 1, 31),
      LocalDate(2026, 3, 31),
      LocalDate(2026, 5, 31),
      LocalDate(2026, 7, 31),
    ]);
  });

  test('addMonths: 31 января + 1 месяц = 28 февраля (2026)', () {
    expect(
      ProcedureScheduleCalculator.addMonths(const LocalDate(2026, 1, 31), 1),
      const LocalDate(2026, 2, 28),
    );
    expect(
      ProcedureScheduleCalculator.addMonths(const LocalDate(2028, 1, 31), 1),
      const LocalDate(2028, 2, 29),
    );
  });

  test('interval completion не генерируется окном', () {
    final p = _p(
      type: ProcedureScheduleType.interval,
      intervalValue: 2,
      unit: ProcedureIntervalUnit.months,
      anchor: ProcedureIntervalAnchor.completion,
    );
    expect(
      ProcedureScheduleCalculator.datesInWindow(
        p,
        const LocalDate(2026, 1, 1),
        const LocalDate(2026, 12, 31),
      ),
      isEmpty,
    );
  });

  test('nextFixedDateAfter находит следующую дату', () {
    final p = _p(
      type: ProcedureScheduleType.interval,
      intervalValue: 2,
      unit: ProcedureIntervalUnit.months,
      anchor: ProcedureIntervalAnchor.fixed,
      start: const LocalDate(2026, 1, 31),
    );
    expect(
      ProcedureScheduleCalculator.nextFixedDateAfter(
        p,
        const LocalDate(2026, 2, 1),
        inclusive: true,
      ),
      const LocalDate(2026, 3, 31),
    );
  });
}
