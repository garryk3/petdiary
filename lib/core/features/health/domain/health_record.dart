import 'package:petdiary/core/domain/local_date.dart';

/// Вид записи ветпаспорта.
enum HealthRecordKind { vaccination, deworming, parasite, checkup, other }

/// Статус процедуры относительно сегодняшней даты.
enum HealthStatus { done, upcoming, dueSoon, overdue }

/// Запись ветпаспорта (прививка, дегельминтизация, обработка, осмотр).
final class HealthRecord {
  const HealthRecord({
    required this.id,
    required this.petId,
    required this.kind,
    required this.title,
    required this.performedOn,
    required this.nextDate,
    required this.dose,
    required this.clinic,
    required this.doctor,
    required this.notes,
    required this.attachmentPath,
    required this.reminderDaysBefore,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final int petId;
  final HealthRecordKind kind;
  final String title;
  final LocalDate performedOn;
  final LocalDate? nextDate;
  final String dose;
  final String clinic;
  final String doctor;
  final String notes;
  final String? attachmentPath;
  final int reminderDaysBefore;
  final DateTime createdAt;
  final DateTime updatedAt;

  HealthStatus statusOn(LocalDate today) {
    final next = nextDate;
    if (next == null) return HealthStatus.done;
    final days = today.daysUntil(next);
    if (days < 0) return HealthStatus.overdue;
    if (days <= reminderDaysBefore) return HealthStatus.dueSoon;
    return HealthStatus.upcoming;
  }

  HealthRecord copyWith({
    int? petId,
    HealthRecordKind? kind,
    String? title,
    LocalDate? performedOn,
    LocalDate? nextDate,
    bool clearNextDate = false,
    String? dose,
    String? clinic,
    String? doctor,
    String? notes,
    String? attachmentPath,
    bool clearAttachment = false,
    int? reminderDaysBefore,
    DateTime? updatedAt,
  }) => HealthRecord(
    id: id,
    petId: petId ?? this.petId,
    kind: kind ?? this.kind,
    title: title ?? this.title,
    performedOn: performedOn ?? this.performedOn,
    nextDate: clearNextDate ? null : nextDate ?? this.nextDate,
    dose: dose ?? this.dose,
    clinic: clinic ?? this.clinic,
    doctor: doctor ?? this.doctor,
    notes: notes ?? this.notes,
    attachmentPath: clearAttachment
        ? null
        : attachmentPath ?? this.attachmentPath,
    reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
