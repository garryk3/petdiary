import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/tables/procedure_categories.dart';

part 'procedure_categories_dao.g.dart';

/// Доступ к категориям процедур.
@DriftAccessor(tables: [ProcedureCategories])
class ProcedureCategoriesDao extends DatabaseAccessor<AppDatabase>
    with _$ProcedureCategoriesDaoMixin {
  ProcedureCategoriesDao(super.db);

  Stream<List<ProcedureCategoryRow>> watchAll() => (select(
    procedureCategories,
  )..orderBy([(c) => OrderingTerm.asc(c.id)])).watch();

  Future<List<ProcedureCategoryRow>> all() => (select(
    procedureCategories,
  )..orderBy([(c) => OrderingTerm.asc(c.id)])).get();

  Future<ProcedureCategoryRow?> findById(int id) => (select(
    procedureCategories,
  )..where((c) => c.id.equals(id))).getSingleOrNull();

  Future<int> insertOne(ProcedureCategoriesCompanion value) =>
      into(procedureCategories).insert(value);

  Future<void> updateOne(ProcedureCategoryRow row) => (update(
    procedureCategories,
  )..where((c) => c.id.equals(row.id))).write(row);

  Future<void> deleteById(int id) =>
      (delete(procedureCategories)..where((c) => c.id.equals(id))).go();
}
