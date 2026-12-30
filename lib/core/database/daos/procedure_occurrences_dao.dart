import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/tables/procedure_occurrences.dart';

part 'procedure_occurrences_dao.g.dart';

/// Доступ к вхождениям процедур.
@DriftAccessor(tables: [ProcedureOccurrences])
class ProcedureOccurrencesDao extends DatabaseAccessor<AppDatabase>
    with _$ProcedureOccurrencesDaoMixin {
  ProcedureOccurrencesDao(super.db);

  static const _timestamp = UtcTimestampConverter();

  Stream<List<ProcedureOccurrenceRow>> watchAll() =>
      (select(procedureOccurrences)..orderBy([
            (o) => OrderingTerm.asc(o.scheduledAt),
            (o) => OrderingTerm.asc(o.id),
          ]))
          .watch();

  /// Запланированные вхождения начиная с [startUtc] (без верхней границы).
  Stream<List<ProcedureOccurrenceRow>> watchPlannedFrom(DateTime startUtc) =>
      (select(procedureOccurrences)
            ..where(
              (o) =>
                  o.status.equals('planned') &
                  o.scheduledAt.isBiggerOrEqualValue(
                    _timestamp.toSql(startUtc),
                  ),
            )
            ..orderBy([
              (o) => OrderingTerm.asc(o.scheduledAt),
              (o) => OrderingTerm.asc(o.id),
            ]))
          .watch();

  /// Просроченные запланированные вхождения (раньше [beforeUtc]), свежие сверху.
  Stream<List<ProcedureOccurrenceRow>> watchOverduePlanned(
    DateTime beforeUtc,
  ) =>
      (select(procedureOccurrences)
            ..where(
              (o) =>
                  o.status.equals('planned') &
                  o.scheduledAt.isSmallerThanValue(_timestamp.toSql(beforeUtc)),
            )
            ..orderBy([
              (o) => OrderingTerm.desc(o.scheduledAt),
              (o) => OrderingTerm.desc(o.id),
            ]))
          .watch();

  Stream<List<ProcedureOccurrenceRow>> watchBetween(
    DateTime startUtc,
    DateTime endUtc,
  ) =>
      (select(procedureOccurrences)
            ..where(
              (o) =>
                  o.scheduledAt.isBiggerOrEqualValue(
                    _timestamp.toSql(startUtc),
                  ) &
                  o.scheduledAt.isSmallerThanValue(_timestamp.toSql(endUtc)),
            )
            ..orderBy([
              (o) => OrderingTerm.asc(o.scheduledAt),
              (o) => OrderingTerm.asc(o.id),
            ]))
          .watch();

  Future<List<ProcedureOccurrenceRow>> between(
    DateTime startUtc,
    DateTime endUtc,
  ) =>
      (select(procedureOccurrences)
            ..where(
              (o) =>
                  o.scheduledAt.isBiggerOrEqualValue(
                    _timestamp.toSql(startUtc),
                  ) &
                  o.scheduledAt.isSmallerThanValue(_timestamp.toSql(endUtc)),
            )
            ..orderBy([
              (o) => OrderingTerm.asc(o.scheduledAt),
              (o) => OrderingTerm.asc(o.id),
            ]))
          .get();

  Future<List<ProcedureOccurrenceRow>> forProcedure(int procedureId) =>
      (select(procedureOccurrences)
            ..where((o) => o.procedureId.equals(procedureId))
            ..orderBy([
              (o) => OrderingTerm.asc(o.scheduledAt),
              (o) => OrderingTerm.asc(o.id),
            ]))
          .get();

  Future<ProcedureOccurrenceRow?> findById(int id) => (select(
    procedureOccurrences,
  )..where((o) => o.id.equals(id))).getSingleOrNull();

  /// Идемпотентно вставляет вхождение (уникально по procedure+scheduledAt).
  Future<int> insertIfAbsent(ProcedureOccurrencesCompanion value) =>
      into(procedureOccurrences).insert(value, mode: InsertMode.insertOrIgnore);

  Future<void> updateStatus({
    required int id,
    required String status,
    DateTime? completedAt,
    String? note,
    int? durationMinutes,
    int? amountGrams,
  }) => (update(procedureOccurrences)..where((o) => o.id.equals(id))).write(
    ProcedureOccurrencesCompanion(
      status: Value(status),
      completedAt: Value(completedAt),
      note: note == null ? const Value.absent() : Value(note),
      durationMinutes: durationMinutes == null
          ? const Value.absent()
          : Value(durationMinutes),
      amountGrams: amountGrams == null
          ? const Value.absent()
          : Value(amountGrams),
    ),
  );

  /// Удаляет будущие запланированные вхождения процедуры (история сохраняется).
  Future<void> deletePlannedFrom(int procedureId, DateTime fromUtc) =>
      (delete(procedureOccurrences)..where(
            (o) =>
                o.procedureId.equals(procedureId) &
                o.status.equals('planned') &
                o.scheduledAt.isBiggerOrEqualValue(_timestamp.toSql(fromUtc)),
          ))
          .go();

  Future<void> deleteForProcedure(int procedureId) => (delete(
    procedureOccurrences,
  )..where((o) => o.procedureId.equals(procedureId))).go();
}
