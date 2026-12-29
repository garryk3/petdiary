import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/tables/weight_entries.dart';

part 'weight_dao.g.dart';

/// Доступ к истории взвешиваний.
@DriftAccessor(tables: [WeightEntries])
class WeightDao extends DatabaseAccessor<AppDatabase> with _$WeightDaoMixin {
  WeightDao(super.db);

  Stream<List<WeightEntryRow>> watchAll() =>
      (select(weightEntries)..orderBy([
            (w) => OrderingTerm.desc(w.measuredOn),
            (w) => OrderingTerm.desc(w.id),
          ]))
          .watch();

  Future<List<WeightEntryRow>> all() =>
      (select(weightEntries)..orderBy([
            (w) => OrderingTerm.desc(w.measuredOn),
            (w) => OrderingTerm.desc(w.id),
          ]))
          .get();

  Future<WeightEntryRow?> findById(int id) =>
      (select(weightEntries)..where((w) => w.id.equals(id))).getSingleOrNull();

  Future<int> insertOne(WeightEntriesCompanion value) =>
      into(weightEntries).insert(value);

  Future<void> updateOne(WeightEntryRow row) =>
      (update(weightEntries)..where((w) => w.id.equals(row.id))).write(row);

  Future<void> deleteById(int id) =>
      (delete(weightEntries)..where((w) => w.id.equals(id))).go();

  Future<void> deleteForPet(int petId) =>
      (delete(weightEntries)..where((w) => w.petId.equals(petId))).go();
}
