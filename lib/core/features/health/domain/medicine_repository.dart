import 'package:petdiary/core/features/health/domain/medicine.dart';

/// Лекарство используется в записях дневника — удаление запрещено.
final class MedicineInUseException implements Exception {
  const MedicineInUseException(this.entriesCount);

  final int entriesCount;
}

/// Репозиторий справочника лекарств.
abstract interface class MedicineRepository {
  Stream<List<Medicine>> watchAll();

  Future<List<Medicine>> getAll();

  Future<Medicine?> findById(int id);

  Future<int> create({required String name, String description = ''});

  Future<void> update(Medicine medicine);

  /// Бросает [MedicineInUseException], если лекарство указано в дневнике.
  Future<void> delete(int id);
}
