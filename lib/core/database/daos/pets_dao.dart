import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/tables/pets.dart';

part 'pets_dao.g.dart';

/// Доступ к профилям питомцев.
@DriftAccessor(tables: [Pets])
class PetsDao extends DatabaseAccessor<AppDatabase> with _$PetsDaoMixin {
  PetsDao(super.db);

  Stream<List<PetRow>> watchAll() =>
      (select(pets)..orderBy([(p) => OrderingTerm.asc(p.id)])).watch();

  Future<List<PetRow>> all() =>
      (select(pets)..orderBy([(p) => OrderingTerm.asc(p.id)])).get();

  Future<PetRow?> findById(int id) =>
      (select(pets)..where((p) => p.id.equals(id))).getSingleOrNull();

  Future<int> insertOne(PetsCompanion value) => into(pets).insert(value);

  Future<void> updateOne(PetRow row) =>
      (update(pets)..where((p) => p.id.equals(row.id))).write(row);

  Future<void> deleteById(int id) =>
      (delete(pets)..where((p) => p.id.equals(id))).go();
}
