import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/tables/health_records.dart';

part 'health_dao.g.dart';

/// Доступ к записям ветеринарного паспорта.
@DriftAccessor(tables: [HealthRecords])
class HealthDao extends DatabaseAccessor<AppDatabase> with _$HealthDaoMixin {
  HealthDao(super.db);

  Stream<List<HealthRecordRow>> watchAll() =>
      (select(healthRecords)..orderBy([
            (r) => OrderingTerm.asc(r.nextDate),
            (r) => OrderingTerm.desc(r.performedOn),
            (r) => OrderingTerm.desc(r.id),
          ]))
          .watch();

  Future<List<HealthRecordRow>> all() =>
      (select(healthRecords)..orderBy([
            (r) => OrderingTerm.asc(r.nextDate),
            (r) => OrderingTerm.desc(r.performedOn),
          ]))
          .get();

  Future<HealthRecordRow?> findById(int id) =>
      (select(healthRecords)..where((r) => r.id.equals(id))).getSingleOrNull();

  Future<int> insertOne(HealthRecordsCompanion value) =>
      into(healthRecords).insert(value);

  Future<void> updateOne(HealthRecordRow row) =>
      (update(healthRecords)..where((r) => r.id.equals(row.id))).write(row);

  Future<void> deleteById(int id) =>
      (delete(healthRecords)..where((r) => r.id.equals(id))).go();

  Future<void> deleteForPet(int petId) =>
      (delete(healthRecords)..where((r) => r.petId.equals(petId))).go();
}
