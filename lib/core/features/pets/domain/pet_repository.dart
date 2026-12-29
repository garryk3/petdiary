import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';

/// Репозиторий профилей питомцев.
abstract interface class PetRepository {
  Stream<List<Pet>> watchAll();

  Future<List<Pet>> getAll();

  Future<Pet?> findById(int id);

  Future<int> create({
    required String name,
    required String breed,
    LocalDate? birthDate,
    int? weightGrams,
    required String notes,
    required String emoji,
    PetSex sex = PetSex.unknown,
    String chipNumber = '',
    String vetPassportNumber = '',
    String color = '',
    bool sterilized = false,
    String allergies = '',
    String chronicDiseases = '',
    String feedingNotes = '',
    String ownerContact = '',
    String vetContact = '',
    int? birthWeightGrams,
    int? targetWeightGrams,
    int? heightCm,
    int? chestCm,
    int? neckCm,
    int? backLengthCm,
    String? photoPath,
  });

  Future<void> update(Pet pet);

  Future<void> delete(int id);
}
