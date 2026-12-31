import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/weight/domain/weight_entry.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';
import 'package:petdiary/core/features/weight/logic/weight_sync.dart';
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
    final grams = parseWeightKgToGrams(weightRaw);
    weightInvalid.value = grams == null;
    if (petInvalid.value || weightInvalid.value) return false;
    saving.value = true;
    saveFailed.value = false;
    try {
      final current = existing.value;
      final previousPetId = current?.petId;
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
      if (previousPetId != null && previousPetId != petId) {
        await _syncPetWeight(previousPetId);
      }
      return true;
    } catch (_) {
      saveFailed.value = true;
      return false;
    } finally {
      saving.value = false;
    }
  }

  Future<void> _syncPetWeight(int petId) => syncLatestPetWeight(
    petRepository: petRepository,
    weightRepository: repository,
    petId: petId,
  );

  Future<void> delete() async {
    final id = entryId;
    if (id == null) return;
    final entry = existing.value ?? await repository.findById(id);
    await repository.delete(id);
    if (entry != null) await _syncPetWeight(entry.petId);
  }

  void dispose() {
    _disposed = true;
  }
}
