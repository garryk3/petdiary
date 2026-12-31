import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/daos/diary_dao.dart';
import 'package:petdiary/core/database/daos/medicines_dao.dart';
import 'package:petdiary/core/features/health/domain/medicine.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';

/// Реализация репозитория лекарств поверх Drift.
final class MedicineRepositoryImpl implements MedicineRepository {
  const MedicineRepositoryImpl({
    required this.medicines,
    required this.diary,
    required this.db,
  });

  final MedicinesDao medicines;
  final DiaryDao diary;
  final AppDatabase db;

  @override
  Stream<List<Medicine>> watchAll() =>
      medicines.watchAll().map((rows) => [for (final row in rows) _map(row)]);

  @override
  Future<List<Medicine>> getAll() async => [
    for (final row in await medicines.all()) _map(row),
  ];

  @override
  Future<Medicine?> findById(int id) async {
    final row = await medicines.findById(id);
    return row == null ? null : _map(row);
  }

  @override
  Future<int> create({required String name, String description = ''}) {
    final now = db.clock();
    return medicines.insertOne(
      MedicinesCompanion.insert(
        name: name,
        description: Value(description),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  @override
  Future<void> update(Medicine medicine) => medicines.updateOne(
    MedicineRow(
      id: medicine.id,
      name: medicine.name,
      description: medicine.description,
      createdAt: medicine.createdAt,
      updatedAt: db.clock(),
    ),
  );

  @override
  Future<void> delete(int id) async {
    final used =
        await diary.countByMedicine(id) +
        await db.proceduresDao.countByMedicine(id);
    if (used > 0) throw MedicineInUseException(used);
    await medicines.deleteById(id);
  }

  static Medicine _map(MedicineRow row) => Medicine(
    id: row.id,
    name: row.name,
    description: row.description,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}
