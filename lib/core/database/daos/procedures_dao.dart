import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/tables/procedures.dart';

part 'procedures_dao.g.dart';

/// Доступ к периодическим процедурам.
@DriftAccessor(tables: [Procedures])
class ProceduresDao extends DatabaseAccessor<AppDatabase>
    with _$ProceduresDaoMixin {
  ProceduresDao(super.db);

  Stream<List<ProcedureRow>> watchAll() =>
      (select(procedures)..orderBy([
            (p) => OrderingTerm.desc(p.active),
            (p) => OrderingTerm.asc(p.id),
          ]))
          .watch();

  Future<List<ProcedureRow>> all() =>
      (select(procedures)..orderBy([(p) => OrderingTerm.asc(p.id)])).get();

  Future<ProcedureRow?> findById(int id) =>
      (select(procedures)..where((p) => p.id.equals(id))).getSingleOrNull();

  Future<List<ProcedureRow>> byCategory(int categoryId) =>
      (select(procedures)..where((p) => p.categoryId.equals(categoryId))).get();

  Future<int> insertOne(ProceduresCompanion value) =>
      into(procedures).insert(value);

  Future<void> updateOne(ProcedureRow row) => update(procedures).replace(row);

  Future<void> deleteById(int id) =>
      (delete(procedures)..where((p) => p.id.equals(id))).go();

  Future<int> countByMedicine(int medicineId) =>
      (select(procedures)..where((p) => p.medicineId.equals(medicineId)))
          .get()
          .then((rows) => rows.length);
}
