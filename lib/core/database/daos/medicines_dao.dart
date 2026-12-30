import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/tables/medicines.dart';

part 'medicines_dao.g.dart';

/// Доступ к справочнику лекарств.
@DriftAccessor(tables: [Medicines])
class MedicinesDao extends DatabaseAccessor<AppDatabase>
    with _$MedicinesDaoMixin {
  MedicinesDao(super.db);

  Stream<List<MedicineRow>> watchAll() =>
      (select(medicines)..orderBy([(m) => OrderingTerm.asc(m.id)])).watch();

  Future<List<MedicineRow>> all() =>
      (select(medicines)..orderBy([(m) => OrderingTerm.asc(m.id)])).get();

  Future<MedicineRow?> findById(int id) =>
      (select(medicines)..where((m) => m.id.equals(id))).getSingleOrNull();

  Future<int> insertOne(MedicinesCompanion value) =>
      into(medicines).insert(value);

  Future<void> updateOne(MedicineRow row) => update(medicines).replace(row);

  Future<void> deleteById(int id) =>
      (delete(medicines)..where((m) => m.id.equals(id))).go();
}
