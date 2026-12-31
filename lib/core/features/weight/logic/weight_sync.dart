import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';

/// Разбирает вес в килограммах и возвращает граммы (0–500 кг).
int? parseWeightKgToGrams(String raw) {
  final text = raw.trim().replaceAll(',', '.');
  if (text.isEmpty) return null;
  final value = double.tryParse(text);
  if (value == null || value <= 0 || value > 500) return null;
  return (value * 1000).round();
}

/// Синхронизирует текущий вес питомца с последним взвешиванием.
///
/// Если взвешиваний у питомца нет — очищает вес профиля, чтобы удалённое
/// взвешивание не оставалось актуальным.
Future<void> syncLatestPetWeight({
  required PetRepository petRepository,
  required WeightRepository weightRepository,
  required int petId,
}) async {
  final pet = await petRepository.findById(petId);
  if (pet == null) return;
  final all = await weightRepository.getAll();
  final list = all.where((entry) => entry.petId == petId).toList();
  if (list.isEmpty) {
    if (pet.weightGrams != null) {
      await petRepository.update(pet.copyWith(clearWeight: true));
    }
    return;
  }
  list.sort((a, b) {
    final byDate = a.measuredOn.compareTo(b.measuredOn);
    return byDate != 0 ? byDate : a.id.compareTo(b.id);
  });
  final latest = list.last;
  if (pet.weightGrams == latest.weightGrams) return;
  await petRepository.update(pet.copyWith(weightGrams: latest.weightGrams));
}
