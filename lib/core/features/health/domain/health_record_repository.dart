import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';

/// Репозиторий записей ветпаспорта.
abstract interface class HealthRecordRepository {
  Stream<List<HealthRecord>> watchAll();

  Future<List<HealthRecord>> getAll();

  Future<HealthRecord?> findById(int id);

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
  });

  Future<void> update(HealthRecord record);

  Future<void> delete(int id);
}
