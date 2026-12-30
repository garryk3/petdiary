import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/daos/procedure_occurrences_dao.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';

/// Реализация репозитория вхождений процедур.
final class ProcedureOccurrenceRepositoryImpl
    implements ProcedureOccurrenceRepository {
  const ProcedureOccurrenceRepositoryImpl({
    required this.dao,
    required this.db,
  });

  final ProcedureOccurrencesDao dao;
  final AppDatabase db;

  @override
  Stream<List<ProcedureOccurrence>> watchAll() =>
      dao.watchAll().map((rows) => [for (final row in rows) _map(row)]);

  @override
  Stream<List<ProcedureOccurrence>> watchPlannedFrom(DateTime startUtc) => dao
      .watchPlannedFrom(startUtc.toUtc())
      .map((rows) => [for (final row in rows) _map(row)]);

  @override
  Stream<List<ProcedureOccurrence>> watchOverduePlanned(DateTime beforeUtc) =>
      dao
          .watchOverduePlanned(beforeUtc)
          .map((rows) => [for (final row in rows) _map(row)]);

  @override
  Stream<List<ProcedureOccurrence>> watchBetween(
    DateTime startUtc,
    DateTime endUtc,
  ) => dao
      .watchBetween(startUtc, endUtc)
      .map((rows) => [for (final row in rows) _map(row)]);

  @override
  Future<List<ProcedureOccurrence>> between(
    DateTime startUtc,
    DateTime endUtc,
  ) async => [for (final row in await dao.between(startUtc, endUtc)) _map(row)];

  @override
  Future<List<ProcedureOccurrence>> forProcedure(int procedureId) async => [
    for (final row in await dao.forProcedure(procedureId)) _map(row),
  ];

  @override
  Future<ProcedureOccurrence?> findById(int id) async {
    final row = await dao.findById(id);
    return row == null ? null : _map(row);
  }

  @override
  Future<void> insertIfAbsent({
    required int procedureId,
    required DateTime scheduledAt,
    required LocalDate dueDate,
    required int slotIndex,
  }) => dao.insertIfAbsent(
    ProcedureOccurrencesCompanion.insert(
      procedureId: procedureId,
      scheduledAt: scheduledAt.toUtc(),
      dueDate: dueDate,
      slotIndex: slotIndex,
      createdAt: db.clock(),
    ),
  );

  @override
  Future<void> markStatus(
    int id,
    ProcedureOccurrenceStatus status, {
    DateTime? completedAt,
    String? note,
    int? durationMinutes,
    int? amountGrams,
  }) => dao.updateStatus(
    id: id,
    status: status.name,
    completedAt:
        completedAt ??
        (status == ProcedureOccurrenceStatus.planned ? null : db.clock()),
    note: note,
    durationMinutes: durationMinutes,
    amountGrams: amountGrams,
  );

  @override
  Future<void> deletePlannedFrom(int procedureId, DateTime fromUtc) =>
      dao.deletePlannedFrom(procedureId, fromUtc.toUtc());

  @override
  Future<void> deleteForProcedure(int procedureId) =>
      dao.deleteForProcedure(procedureId);

  static ProcedureOccurrence _map(ProcedureOccurrenceRow row) =>
      ProcedureOccurrence(
        id: row.id,
        procedureId: row.procedureId,
        scheduledAt: row.scheduledAt,
        dueDate: row.dueDate,
        slotIndex: row.slotIndex,
        status: ProcedureOccurrenceStatus.values.firstWhere(
          (value) => value.name == row.status,
          orElse: () => ProcedureOccurrenceStatus.planned,
        ),
        completedAt: row.completedAt,
        note: row.note,
        durationMinutes: row.durationMinutes,
        amountGrams: row.amountGrams,
        createdAt: row.createdAt,
      );
}
