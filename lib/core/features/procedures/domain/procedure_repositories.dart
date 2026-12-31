import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';

/// Категория используется процедурами — удаление запрещено.
/// Системную категорию нельзя удалить.
final class ProcedureCategorySystemException implements Exception {
  const ProcedureCategorySystemException();
}

final class ProcedureCategoryInUseException implements Exception {
  const ProcedureCategoryInUseException(this.proceduresCount);

  final int proceduresCount;
}

/// Репозиторий категорий процедур.
abstract interface class ProcedureCategoryRepository {
  Stream<List<ProcedureCategory>> watchAll();

  Future<List<ProcedureCategory>> getAll();

  Future<ProcedureCategory?> findById(int id);

  Future<int> create({
    required String name,
    required String iconKey,
    ProcedureCategoryKind kind = ProcedureCategoryKind.other,
  });

  Future<void> update(ProcedureCategory category);

  Future<int> countProcedures(int categoryId);

  /// Бросает [ProcedureCategoryInUseException], если категория используется.
  Future<void> delete(int id);
}

/// Черновик процедуры для создания/редактирования.
final class ProcedureDraft {
  const ProcedureDraft({
    required this.categoryId,
    this.petId,
    this.medicineId,
    this.healthKind,
    required this.title,
    this.notes = '',
    required this.scheduleType,
    this.intervalValue,
    this.intervalUnit,
    this.intervalAnchor,
    this.weekdaysMask = 0,
    required this.times,
    required this.startDate,
    this.endDate,
    this.active = true,
    this.requiresData = false,
    this.showOnHome = true,
  });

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
}

/// Репозиторий процедур.
abstract interface class ProcedureRepository {
  Stream<List<Procedure>> watchAll();

  Future<List<Procedure>> getAll();

  Future<Procedure?> findById(int id);

  Future<int> create(ProcedureDraft draft);

  Future<void> update(ProcedureDraft draft, int id);

  Future<void> setActive(int id, bool active);

  Future<void> delete(int id);
}

/// Репозиторий вхождений процедур.
abstract interface class ProcedureOccurrenceRepository {
  Stream<List<ProcedureOccurrence>> watchBetween(
    DateTime startUtc,
    DateTime endUtc,
  );

  Stream<List<ProcedureOccurrence>> watchAll();

  /// Запланированные вхождения начиная с [startUtc] (без верхней границы).
  Stream<List<ProcedureOccurrence>> watchPlannedFrom(DateTime startUtc);

  /// Просроченные запланированные вхождения (scheduledAt < [beforeUtc]),
  /// свежие сверху.
  Stream<List<ProcedureOccurrence>> watchOverduePlanned(DateTime beforeUtc);

  Future<List<ProcedureOccurrence>> between(DateTime startUtc, DateTime endUtc);

  Future<List<ProcedureOccurrence>> forProcedure(int procedureId);

  Future<ProcedureOccurrence?> findById(int id);

  Future<void> insertIfAbsent({
    required int procedureId,
    required DateTime scheduledAt,
    required LocalDate dueDate,
    required int slotIndex,
  });

  Future<void> markStatus(
    int id,
    ProcedureOccurrenceStatus status, {
    DateTime? completedAt,
    String? note,
    int? durationMinutes,
    int? amountGrams,
  });

  Future<void> deletePlannedFrom(int procedureId, DateTime fromUtc);

  Future<void> deleteForProcedure(int procedureId);
}
