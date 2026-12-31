import 'dart:math' as math;

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';

/// Чистые вычисления дат расписаний процедур.
abstract final class ProcedureScheduleCalculator {
  static LocalDate addInterval(
    LocalDate date,
    int value,
    ProcedureIntervalUnit unit,
  ) => switch (unit) {
    ProcedureIntervalUnit.days => date.addDays(value),
    ProcedureIntervalUnit.weeks => date.addDays(value * 7),
    ProcedureIntervalUnit.months => addMonths(date, value),
  };

  /// Прибавляет месяцы с зажимом на последний день месяца (31 янв + 1 = 28/29 фев).
  static LocalDate addMonths(LocalDate date, int months) {
    final total = date.year * 12 + (date.month - 1) + months;
    final year = total ~/ 12;
    final month = total % 12 + 1;
    final lastDay = DateTime.utc(year, month + 1, 0).day;
    return LocalDate(year, month, math.min(date.day, lastDay));
  }

  /// Даты расписания в окне [windowStart]..[windowEnd] для daily/weekly/
  /// fixed interval. Для completion-anchor возвращает пустой список.
  static List<LocalDate> datesInWindow(
    Procedure procedure,
    LocalDate windowStart,
    LocalDate windowEnd,
  ) {
    final end =
        procedure.endDate != null && procedure.endDate!.compareTo(windowEnd) < 0
        ? procedure.endDate!
        : windowEnd;
    if (procedure.startDate.compareTo(end) > 0) return const [];
    if (procedure.scheduleType == ProcedureScheduleType.once) {
      if (procedure.startDate.compareTo(windowStart) < 0) return const [];
      return [procedure.startDate];
    }
    final from = procedure.startDate.compareTo(windowStart) > 0
        ? procedure.startDate
        : windowStart;
    if (from.compareTo(end) > 0) return const [];

    switch (procedure.scheduleType) {
      case ProcedureScheduleType.daily:
        return _everyDay(from, end);
      case ProcedureScheduleType.weekly:
        return _weekly(from, end, procedure.weekdaysMask);
      case ProcedureScheduleType.interval:
        if (procedure.intervalAnchor == ProcedureIntervalAnchor.completion) {
          return const [];
        }
        final value = procedure.intervalValue;
        final unit = procedure.intervalUnit;
        if (value == null || value <= 0 || unit == null) return const [];
        return _fixedInterval(procedure.startDate, end, value, unit, from);
      case ProcedureScheduleType.once:
        return [procedure.startDate];
    }
  }

  /// Ближайшая дата fixed-расписания после [after] (или включая её).
  static LocalDate? nextFixedDateAfter(
    Procedure procedure,
    LocalDate after, {
    bool inclusive = false,
  }) {
    if (procedure.scheduleType == ProcedureScheduleType.interval &&
        procedure.intervalAnchor == ProcedureIntervalAnchor.completion) {
      return null;
    }
    final horizon = after.addDays(4000);
    final dates = datesInWindow(procedure, after, horizon);
    for (final date in dates) {
      final cmp = date.compareTo(after);
      if (inclusive ? cmp >= 0 : cmp > 0) return date;
    }
    return null;
  }

  static List<LocalDate> _everyDay(LocalDate from, LocalDate to) {
    final result = <LocalDate>[];
    var current = from;
    while (current.compareTo(to) <= 0) {
      result.add(current);
      current = current.addDays(1);
    }
    return result;
  }

  static List<LocalDate> _weekly(LocalDate from, LocalDate to, int mask) {
    if (mask == 0) return const [];
    final result = <LocalDate>[];
    var current = from;
    while (current.compareTo(to) <= 0) {
      final weekday = DateTime.utc(
        current.year,
        current.month,
        current.day,
      ).weekday;
      if (mask & (1 << (weekday - 1)) != 0) result.add(current);
      current = current.addDays(1);
    }
    return result;
  }

  static List<LocalDate> _fixedInterval(
    LocalDate start,
    LocalDate end,
    int value,
    ProcedureIntervalUnit unit,
    LocalDate from,
  ) {
    final result = <LocalDate>[];
    int k;
    if (unit == ProcedureIntervalUnit.months) {
      final monthsDiff =
          (from.year - start.year) * 12 + (from.month - start.month);
      k = math.max(0, monthsDiff ~/ value - 1);
    } else {
      final stepDays = unit == ProcedureIntervalUnit.weeks ? value * 7 : value;
      final diff = start.daysUntil(from);
      k = math.max(0, diff ~/ stepDays - 1);
    }
    LocalDate atStep(int step) => switch (unit) {
      ProcedureIntervalUnit.days => start.addDays(step * value),
      ProcedureIntervalUnit.weeks => start.addDays(step * value * 7),
      ProcedureIntervalUnit.months => addMonths(start, step * value),
    };
    var date = atStep(k);
    while (date.compareTo(from) < 0) {
      k++;
      date = atStep(k);
    }
    while (date.compareTo(end) <= 0) {
      result.add(date);
      k++;
      date = atStep(k);
      if (k > 100000) break;
    }
    return result;
  }
}
