import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/l10n/app_localizations.dart';

/// Локализованное название типа записи дневника.
String diaryKindLabel(AppLocalizations l10n, DiaryEntryKind kind) =>
    switch (kind) {
      DiaryEntryKind.walk => l10n.entryKindWalk,
      DiaryEntryKind.feeding => l10n.entryKindFeeding,
      DiaryEntryKind.medication => l10n.entryKindMedication,
      DiaryEntryKind.vet => l10n.entryKindVet,
      DiaryEntryKind.grooming => l10n.entryKindGrooming,
      DiaryEntryKind.play => l10n.entryKindPlay,
      DiaryEntryKind.training => l10n.entryKindTraining,
      DiaryEntryKind.symptom => l10n.entryKindSymptom,
      DiaryEntryKind.note => l10n.entryKindNote,
    };

/// Локализованное название подкатегории процедуры здоровья.
String healthProcedureKindLabel(
  AppLocalizations l10n,
  HealthProcedureKind kind,
) => switch (kind) {
  HealthProcedureKind.vaccination => l10n.healthKindVaccination,
  HealthProcedureKind.deworming => l10n.healthKindDeworming,
  HealthProcedureKind.parasite => l10n.healthKindParasite,
  HealthProcedureKind.checkup => l10n.healthKindCheckup,
  HealthProcedureKind.other => l10n.healthKindOther,
};

/// Локализованное название вида записи о прививке/обработке.
String healthRecordKindLabel(AppLocalizations l10n, HealthRecordKind kind) =>
    switch (kind) {
      HealthRecordKind.vaccination => l10n.healthKindVaccination,
      HealthRecordKind.deworming => l10n.healthKindDeworming,
      HealthRecordKind.parasite => l10n.healthKindParasite,
      HealthRecordKind.checkup => l10n.healthKindCheckup,
      HealthRecordKind.other => l10n.healthKindOther,
    };

/// Короткое название дня недели (1 = пн … 7 = вс).
String weekdayShortLabel(AppLocalizations l10n, int weekday) =>
    switch (weekday) {
      1 => l10n.weekdayMonShort,
      2 => l10n.weekdayTueShort,
      3 => l10n.weekdayWedShort,
      4 => l10n.weekdayThuShort,
      5 => l10n.weekdayFriShort,
      6 => l10n.weekdaySatShort,
      _ => l10n.weekdaySunShort,
    };

/// Человекочитаемая подпись дней недели по маске.
String daysMaskLabel(AppLocalizations l10n, int daysMask) {
  if (daysMask == 0x7F) return l10n.reminderEveryDay;
  if (daysMask == 0x1F) return l10n.reminderWeekdays;
  if (daysMask == 0x60) return l10n.reminderWeekends;
  final days = <String>[
    for (var day = 1; day <= 7; day++)
      if (daysMask & (1 << (day - 1)) != 0) weekdayShortLabel(l10n, day),
  ];
  return days.join(', ');
}

/// Человекочитаемое описание расписания процедуры.
String procedureScheduleLabel(AppLocalizations l10n, Procedure procedure) {
  final times = [...procedure.times]..sort();
  final timesText = times.map((t) => t.formatted).join(', ');
  switch (procedure.scheduleType) {
    case ProcedureScheduleType.daily:
      return l10n.scheduleDailySummary(timesText);
    case ProcedureScheduleType.weekly:
      return l10n.scheduleWeeklySummary(
        daysMaskLabel(l10n, procedure.weekdaysMask),
        timesText,
      );
    case ProcedureScheduleType.interval:
      final value = procedure.intervalValue ?? 1;
      final base = switch (procedure.intervalUnit ??
          ProcedureIntervalUnit.days) {
        ProcedureIntervalUnit.days => l10n.scheduleIntervalDays(
          value,
          timesText,
        ),
        ProcedureIntervalUnit.weeks => l10n.scheduleIntervalWeeks(
          value,
          timesText,
        ),
        ProcedureIntervalUnit.months => l10n.scheduleIntervalMonths(
          value,
          timesText,
        ),
      };
      final suffix =
          procedure.intervalAnchor == ProcedureIntervalAnchor.completion
          ? l10n.scheduleCompletionSuffix
          : l10n.scheduleFixedSuffix;
      return '$base$suffix';
    case ProcedureScheduleType.once:
      return l10n.scheduleOnceSummary(timesText);
  }
}

/// Возраст питомца в годах и месяцах по дате рождения [birthDate].
String petAgeLabel(AppLocalizations l10n, DateTime? birthDate, DateTime now) {
  if (birthDate == null) return l10n.petAgeUnknown;
  final birth = DateTime(birthDate.year, birthDate.month, birthDate.day);
  final today = DateTime(now.year, now.month, now.day);
  var months = (today.year - birth.year) * 12 + today.month - birth.month;
  if (today.day < birth.day) months--;
  if (months < 0) months = 0;
  final years = months ~/ 12;
  final restMonths = months % 12;
  if (years > 0 && restMonths > 0) {
    return '${l10n.petAgeYears(years)} ${l10n.petAgeMonths(restMonths)}';
  }
  if (years > 0) return l10n.petAgeYears(years);
  return l10n.petAgeMonths(restMonths);
}

/// Число с одним знаком после запятой без лишнего «.0».
String formatDecimal(double value) {
  final rounded = (value * 10).round() / 10;
  return rounded == rounded.roundToDouble()
      ? rounded.toStringAsFixed(0)
      : rounded.toStringAsFixed(1);
}

/// Килограммы из граммов с одним знаком после запятой.
String formatKgFromGrams(int grams) => formatDecimal(grams / 1000);
