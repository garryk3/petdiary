import 'package:petdiary/core/domain/local_date.dart';

/// Статус вхождения процедуры.
enum ProcedureOccurrenceStatus { planned, done, skipped }

/// Конкретный слот (вхождение) процедуры на дату и время.
final class ProcedureOccurrence {
  const ProcedureOccurrence({
    required this.id,
    required this.procedureId,
    required this.scheduledAt,
    required this.dueDate,
    required this.slotIndex,
    required this.status,
    required this.completedAt,
    required this.note,
    this.durationMinutes,
    this.amountGrams,
    required this.createdAt,
  });

  final int id;
  final int procedureId;

  /// UTC-момент слота; для отображения переводится в локальное время.
  final DateTime scheduledAt;
  final LocalDate dueDate;
  final int slotIndex;
  final ProcedureOccurrenceStatus status;
  final DateTime? completedAt;
  final String note;

  /// Длительность прогулки в минутах, введённая при выполнении.
  final int? durationMinutes;

  /// Количество корма в граммах, введённое при выполнении.
  final int? amountGrams;
  final DateTime createdAt;

  bool get isPlanned => status == ProcedureOccurrenceStatus.planned;
}
