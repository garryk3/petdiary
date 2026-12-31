import 'package:petdiary/core/features/diary/domain/diary_entry.dart';

/// Репозиторий записей дневника.
abstract interface class DiaryEntryRepository {
  Stream<List<DiaryEntry>> watchAll();

  Stream<List<DiaryEntry>> watchForPet(int petId);

  Future<DiaryEntry?> findById(int id);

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
  });

  Future<void> update(DiaryEntry entry);

  Future<void> delete(int id);
}
