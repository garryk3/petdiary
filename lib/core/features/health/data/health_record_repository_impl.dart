import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/daos/health_dao.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';

/// Реализация репозитория ветпаспорта поверх Drift.
final class HealthRecordRepositoryImpl implements HealthRecordRepository {
  const HealthRecordRepositoryImpl({required this.dao, required this.db});

  final HealthDao dao;
  final AppDatabase db;

  @override
  Stream<List<HealthRecord>> watchAll() =>
      dao.watchAll().map((rows) => [for (final row in rows) _map(row)]);

  @override
  Future<List<HealthRecord>> getAll() async => [
    for (final row in await dao.all()) _map(row),
  ];

  @override
  Future<HealthRecord?> findById(int id) async {
    final row = await dao.findById(id);
    return row == null ? null : _map(row);
  }

  @override
  Future<int> create({
    required int petId,
    required HealthRecordKind kind,
    required String title,
    required LocalDate performedOn,
    LocalDate? nextDate,
    String dose = '',
    String clinic = '',
    String doctor = '',
    String notes = '',
    String? attachmentPath,
    int reminderDaysBefore = 7,
  }) {
    final now = db.clock();
    return dao.insertOne(
      HealthRecordsCompanion.insert(
        petId: petId,
        kind: kind.name,
        title: title,
        performedOn: performedOn,
        nextDate: Value(nextDate),
        dose: Value(dose),
        clinic: Value(clinic),
        doctor: Value(doctor),
        notes: Value(notes),
        attachmentPath: Value(attachmentPath),
        reminderDaysBefore: Value(reminderDaysBefore),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  @override
  Future<void> update(HealthRecord record) => dao.updateOne(
    HealthRecordRow(
      id: record.id,
      petId: record.petId,
      kind: record.kind.name,
      title: record.title,
      performedOn: record.performedOn,
      nextDate: record.nextDate,
      dose: record.dose,
      clinic: record.clinic,
      doctor: record.doctor,
      notes: record.notes,
      attachmentPath: record.attachmentPath,
      reminderDaysBefore: record.reminderDaysBefore,
      createdAt: record.createdAt,
      updatedAt: db.clock(),
    ),
  );

  @override
  Future<void> delete(int id) => dao.deleteById(id);

  static HealthRecord _map(HealthRecordRow row) => HealthRecord(
    id: row.id,
    petId: row.petId,
    kind: HealthRecordKind.values.firstWhere(
      (value) => value.name == row.kind,
      orElse: () => HealthRecordKind.other,
    ),
    title: row.title,
    performedOn: row.performedOn,
    nextDate: row.nextDate,
    dose: row.dose,
    clinic: row.clinic,
    doctor: row.doctor,
    notes: row.notes,
    attachmentPath: row.attachmentPath,
    reminderDaysBefore: row.reminderDaysBefore,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}
