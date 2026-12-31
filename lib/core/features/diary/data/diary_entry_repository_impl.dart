import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/daos/diary_dao.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';

/// Реализация репозитория записей дневника поверх Drift.
final class DiaryEntryRepositoryImpl implements DiaryEntryRepository {
  const DiaryEntryRepositoryImpl({required this.dao, required this.db});

  final DiaryDao dao;
  final AppDatabase db;

  @override
  Stream<List<DiaryEntry>> watchAll() =>
      dao.watchAll().map((rows) => [for (final row in rows) _map(row)]);

  @override
  Stream<List<DiaryEntry>> watchForPet(int petId) =>
      dao.watchForPet(petId).map((rows) => [for (final row in rows) _map(row)]);

  @override
  Future<DiaryEntry?> findById(int id) async {
    final row = await dao.findById(id);
    return row == null ? null : _map(row);
  }

  @override
  Future<int> create({
    required int petId,
    required DiaryEntryKind kind,
    required String title,
    required String notes,
    int? durationMinutes,
    int? amountGrams,
    int? medicineId,
    int? procedureId,
    required DateTime occurredAt,
  }) {
    final now = db.clock();
    return dao.insertOne(
      DiaryEntriesCompanion.insert(
        petId: petId,
        kind: kind.name,
        title: title,
        notes: Value(notes),
        durationMinutes: Value(durationMinutes),
        amountGrams: Value(amountGrams),
        medicineId: Value(medicineId),
        procedureId: Value(procedureId),
        occurredAt: occurredAt.toUtc(),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  @override
  Future<void> update(DiaryEntry entry) => dao.updateOne(
    DiaryEntryRow(
      id: entry.id,
      petId: entry.petId,
      kind: entry.kind.name,
      title: entry.title,
      notes: entry.notes,
      durationMinutes: entry.durationMinutes,
      amountGrams: entry.amountGrams,
      medicineId: entry.medicineId,
      procedureId: entry.procedureId,
      occurredAt: entry.occurredAt,
      createdAt: entry.createdAt,
      updatedAt: db.clock(),
    ),
  );

  @override
  Future<void> delete(int id) => dao.deleteById(id);

  static DiaryEntry _map(DiaryEntryRow row) => DiaryEntry(
    id: row.id,
    petId: row.petId,
    kind: DiaryEntryKind.values.firstWhere(
      (value) => value.name == row.kind,
      orElse: () => DiaryEntryKind.note,
    ),
    title: row.title,
    notes: row.notes,
    durationMinutes: row.durationMinutes,
    amountGrams: row.amountGrams,
    medicineId: row.medicineId,
    procedureId: row.procedureId,
    occurredAt: row.occurredAt,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}
