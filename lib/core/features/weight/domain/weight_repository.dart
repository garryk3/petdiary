import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/weight/domain/weight_entry.dart';

/// Репозиторий измерений веса.
abstract interface class WeightRepository {
  Stream<List<WeightEntry>> watchAll();

  Future<List<WeightEntry>> getAll();

  Future<WeightEntry?> findById(int id);

  Future<int> create({
    required int petId,
    required LocalDate measuredOn,
    required int weightGrams,
    required String note,
  });

  Future<void> update(WeightEntry entry);

  Future<void> delete(int id);
}
