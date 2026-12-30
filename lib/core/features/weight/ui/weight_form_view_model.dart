import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/weight/domain/weight_entry.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';
import 'package:signals/signals.dart';

/// ViewModel формы взвешивания.
class WeightFormViewModel {
  WeightFormViewModel({
    required this.repository,
    required this.petRepository,
    this.entryId,
    this.initialPetId,
  });

  final WeightRepository repository;
  final PetRepository petRepository;
  final int? entryId;
  final int? initialPetId;

  final Signal<WeightEntry?> existing = signal(null);
  final Signal<List<Pet>> pets = signal(const []);
  final Signal<bool> loading = signal(false);
  final Signal<bool> saving = signal(false);
  final Signal<bool> petInvalid = signal(false);
  final Signal<bool> weightInvalid = signal(false);
  final Signal<bool> saveFailed = signal(false);

  bool _disposed = false;
  bool get isEditing => entryId != null;

  Future<void> init() async {
    loading.value = true;
    try {
      final loadedPets = await petRepository.getAll();
      if (!_disposed) pets.value = loadedPets;
      if (entryId != null) {
        final entry = await repository.findById(entryId!);
        if (!_disposed) existing.value = entry;
      }
    } catch (_) {
      if (!_disposed) saveFailed.value = true;
    } finally {
      if (!_disposed) loading.value = false;
    }
  }

  Future<bool> save({
    required int? petId,
    required LocalDate measuredOn,
    required String weightRaw,
    required String note,
  }) async {
    if (_disposed || saving.value) return false;
    petInvalid.value = petId == null;
    final grams = _parseKg(weightRaw);
    weightInvalid.value = grams == null;
    if (petInvalid.value || weightInvalid.value) return false;
    saving.value = true;
    saveFailed.value = false;
    try {
      final current = existing.value;
      if (current == null) {
        await repository.create(
          petId: petId!,
          measuredOn: measuredOn,
          weightGrams: grams!,
          note: note.trim(),
        );
      } else {
        await repository.update(
          current.copyWith(
            petId: petId!,
            measuredOn: measuredOn,
            weightGrams: grams,
            note: note.trim(),
          ),
        );
      }
      await _syncPetWeight(petId);
      return true;
    } catch (_) {
      saveFailed.value = true;
      return false;
    } finally {
      saving.value = false;
    }
  }

  Future<void> _syncPetWeight(int petId) async {
    final pet = await petRepository.findById(petId);
    if (pet == null) return;
    final all = await repository.getAll();
    final list = all.where((e) => e.petId == petId).toList();
    if (list.isEmpty) return;
    list.sort((a, b) {
      final byDate = a.measuredOn.compareTo(b.measuredOn);
      return byDate != 0 ? byDate : a.id.compareTo(b.id);
    });
    final latest = list.last;
    await petRepository.update(pet.copyWith(weightGrams: latest.weightGrams));
  }

  Future<void> delete() async {
    final id = entryId;
    if (id == null) return;
    await repository.delete(id);
  }

  static int? _parseKg(String raw) {
    final text = raw.trim().replaceAll(',', '.');
    if (text.isEmpty) return null;
    final value = double.tryParse(text);
    if (value == null || value <= 0 || value > 500) return null;
    return (value * 1000).round();
  }

  void dispose() {
    _disposed = true;
  }
}
