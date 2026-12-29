import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/daos/weight_dao.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/weight/domain/weight_entry.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';

/// Реализация репозитория веса поверх Drift.
final class WeightRepositoryImpl implements WeightRepository {
  const WeightRepositoryImpl({required this.dao, required this.db});

  final WeightDao dao;
  final AppDatabase db;

  @override
  Stream<List<WeightEntry>> watchAll() =>
      dao.watchAll().map((rows) => [for (final row in rows) _map(row)]);

  @override
  Future<List<WeightEntry>> getAll() async => [
    for (final row in await dao.all()) _map(row),
  ];

  @override
  Future<WeightEntry?> findById(int id) async {
    final row = await dao.findById(id);
    return row == null ? null : _map(row);
  }

  @override
  Future<int> create({
    required int petId,
    required LocalDate measuredOn,
    required int weightGrams,
    required String note,
  }) => dao.insertOne(
    WeightEntriesCompanion.insert(
      petId: petId,
      measuredOn: measuredOn,
      weightGrams: weightGrams,
      note: Value(note),
      createdAt: db.clock(),
    ),
  );

  @override
  Future<void> update(WeightEntry entry) => dao.updateOne(
    WeightEntryRow(
      id: entry.id,
      petId: entry.petId,
      measuredOn: entry.measuredOn,
      weightGrams: entry.weightGrams,
      note: entry.note,
      createdAt: entry.createdAt,
    ),
  );

  @override
  Future<void> delete(int id) => dao.deleteById(id);

  static WeightEntry _map(WeightEntryRow row) => WeightEntry(
    id: row.id,
    petId: row.petId,
    measuredOn: row.measuredOn,
    weightGrams: row.weightGrams,
    note: row.note,
    createdAt: row.createdAt,
  );
}
