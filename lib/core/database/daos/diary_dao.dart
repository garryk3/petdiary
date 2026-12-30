import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/tables/diary_entries.dart';

part 'diary_dao.g.dart';

/// Доступ к записям дневника ухода.
@DriftAccessor(tables: [DiaryEntries])
class DiaryDao extends DatabaseAccessor<AppDatabase> with _$DiaryDaoMixin {
  DiaryDao(super.db);

  Stream<List<DiaryEntryRow>> watchAll() =>
      (select(diaryEntries)..orderBy([
            (e) => OrderingTerm.desc(e.occurredAt),
            (e) => OrderingTerm.desc(e.id),
          ]))
          .watch();

  Stream<List<DiaryEntryRow>> watchForPet(int petId) =>
      (select(diaryEntries)
            ..where((e) => e.petId.equals(petId))
            ..orderBy([
              (e) => OrderingTerm.desc(e.occurredAt),
              (e) => OrderingTerm.desc(e.id),
            ]))
          .watch();

  Future<List<DiaryEntryRow>> all() => select(diaryEntries).get();

  Future<DiaryEntryRow?> findById(int id) =>
      (select(diaryEntries)..where((e) => e.id.equals(id))).getSingleOrNull();

  Future<int> insertOne(DiaryEntriesCompanion value) =>
      into(diaryEntries).insert(value);

  Future<void> updateOne(DiaryEntryRow row) =>
      update(diaryEntries).replace(row);

  Future<void> deleteById(int id) =>
      (delete(diaryEntries)..where((e) => e.id.equals(id))).go();

  Future<void> deleteForPet(int petId) =>
      (delete(diaryEntries)..where((e) => e.petId.equals(petId))).go();

  Future<int> countByMedicine(int medicineId) async {
    final rows = await (select(
      diaryEntries,
    )..where((e) => e.medicineId.equals(medicineId))).get();
    return rows.length;
  }
}
