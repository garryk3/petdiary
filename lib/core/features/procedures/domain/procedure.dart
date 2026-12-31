import 'package:petdiary/core/domain/local_date.dart';

/// Время слота процедуры (локальное время суток).
final class ClockTime implements Comparable<ClockTime> {
  const ClockTime(this.hour, this.minute);

  final int hour;
  final int minute;

  String get formatted =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  static ClockTime? parse(String raw) {
    final parts = raw.split(':');
    if (parts.length != 2) return null;
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return null;
    if (hour < 0 || hour > 23 || minute < 0 || minute > 59) return null;
    return ClockTime(hour, minute);
  }

  @override
  int compareTo(ClockTime other) {
    final byHour = hour.compareTo(other.hour);
    return byHour != 0 ? byHour : minute.compareTo(other.minute);
  }

  @override
  bool operator ==(Object other) =>
      other is ClockTime && other.hour == hour && other.minute == minute;

  @override
  int get hashCode => Object.hash(hour, minute);
}

/// Тип расписания процедуры.
enum ProcedureScheduleType { daily, weekly, interval, once }

/// Единица интервала.
enum ProcedureIntervalUnit { days, weeks, months }

/// Якорь интервала: фиксированный календарь или от даты выполнения.
enum ProcedureIntervalAnchor { fixed, completion }

/// Подкатегория процедуры здоровья.
enum HealthProcedureKind { vaccination, deworming, parasite, checkup, other }

/// Периодическая процедура ухода.
final class Procedure {
  const Procedure({
    required this.id,
    required this.categoryId,
    required this.petId,
    this.medicineId,
    this.healthKind,
    required this.title,
    required this.notes,
    required this.scheduleType,
    required this.intervalValue,
    required this.intervalUnit,
    required this.intervalAnchor,
    required this.weekdaysMask,
    required this.times,
    required this.startDate,
    required this.endDate,
    required this.active,
    required this.requiresData,
    this.showOnHome = true,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Максимум слотов времени в сутки.
  static const int maxTimesPerDay = 8;

  final int id;
  final int categoryId;
  final int? petId;
  final int? medicineId;
  final HealthProcedureKind? healthKind;
  final String title;
  final String notes;
  final ProcedureScheduleType scheduleType;
  final int? intervalValue;
  final ProcedureIntervalUnit? intervalUnit;
  final ProcedureIntervalAnchor? intervalAnchor;
  final int weekdaysMask;
  final List<ClockTime> times;
  final LocalDate startDate;
  final LocalDate? endDate;
  final bool active;
  final bool requiresData;
  final bool showOnHome;
  final DateTime createdAt;
  final DateTime updatedAt;

  List<int> get weekdays => [
    for (var day = 1; day <= 7; day++)
      if (weekdaysMask & (1 << (day - 1)) != 0) day,
  ];

  bool isDayEnabled(int weekday) => weekdaysMask & (1 << (weekday - 1)) != 0;

  static int maskOf(Iterable<int> weekdays) =>
      weekdays.fold(0, (mask, day) => mask | (1 << (day - 1)));

  Procedure copyWith({
    int? categoryId,
    int? petId,
    bool clearPet = false,
    int? medicineId,
    bool clearMedicine = false,
    HealthProcedureKind? healthKind,
    bool clearHealthKind = false,
    String? title,
    String? notes,
    ProcedureScheduleType? scheduleType,
    int? intervalValue,
    bool clearIntervalValue = false,
    ProcedureIntervalUnit? intervalUnit,
    bool clearIntervalUnit = false,
    ProcedureIntervalAnchor? intervalAnchor,
    bool clearIntervalAnchor = false,
    int? weekdaysMask,
    List<ClockTime>? times,
    LocalDate? startDate,
    LocalDate? endDate,
    bool clearEndDate = false,
    bool? active,
    bool? requiresData,
    bool? showOnHome,
    DateTime? updatedAt,
  }) => Procedure(
    id: id,
    categoryId: categoryId ?? this.categoryId,
    petId: clearPet ? null : petId ?? this.petId,
    medicineId: clearMedicine ? null : medicineId ?? this.medicineId,
    healthKind: clearHealthKind ? null : healthKind ?? this.healthKind,
    title: title ?? this.title,
    notes: notes ?? this.notes,
    scheduleType: scheduleType ?? this.scheduleType,
    intervalValue: clearIntervalValue
        ? null
        : intervalValue ?? this.intervalValue,
    intervalUnit: clearIntervalUnit ? null : intervalUnit ?? this.intervalUnit,
    intervalAnchor: clearIntervalAnchor
        ? null
        : intervalAnchor ?? this.intervalAnchor,
    weekdaysMask: weekdaysMask ?? this.weekdaysMask,
    times: times ?? this.times,
    startDate: startDate ?? this.startDate,
    endDate: clearEndDate ? null : endDate ?? this.endDate,
    active: active ?? this.active,
    requiresData: requiresData ?? this.requiresData,
    showOnHome: showOnHome ?? this.showOnHome,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
