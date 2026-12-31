import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/daos/diary_dao.dart';
import 'package:petdiary/core/database/daos/documents_dao.dart';
import 'package:petdiary/core/database/daos/feeding_dao.dart';
import 'package:petdiary/core/database/daos/health_dao.dart';
import 'package:petdiary/core/database/daos/pets_dao.dart';
import 'package:petdiary/core/database/daos/weight_dao.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';

/// Реализация репозитория питомцев поверх Drift.
final class PetRepositoryImpl implements PetRepository {
  const PetRepositoryImpl({
    required this.pets,
    required this.diary,
    required this.health,
    required this.weights,
    required this.feeding,
    required this.documents,
    required this.db,
  });

  final PetsDao pets;
  final DiaryDao diary;
  final HealthDao health;
  final WeightDao weights;
  final FeedingDao feeding;
  final DocumentsDao documents;
  final AppDatabase db;

  @override
  Stream<List<Pet>> watchAll() =>
      pets.watchAll().map((rows) => [for (final row in rows) _map(row)]);

  @override
  Future<List<Pet>> getAll() async => [
    for (final row in await pets.all()) _map(row),
  ];

  @override
  Future<Pet?> findById(int id) async {
    final row = await pets.findById(id);
    return row == null ? null : _map(row);
  }

  @override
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
  }) {
    final now = db.clock();
    return pets.insertOne(
      PetsCompanion.insert(
        name: name,
        breed: Value(breed),
        birthDate: Value(birthDate),
        weightGrams: Value(weightGrams),
        notes: Value(notes),
        emoji: Value(emoji),
        sex: Value(sex.name),
        chipNumber: Value(chipNumber),
        vetPassportNumber: Value(vetPassportNumber),
        color: Value(color),
        sterilized: Value(sterilized),
        allergies: Value(allergies),
        chronicDiseases: Value(chronicDiseases),
        feedingNotes: Value(feedingNotes),
        ownerContact: Value(ownerContact),
        vetContact: Value(vetContact),
        birthWeightGrams: Value(birthWeightGrams),
        targetWeightGrams: Value(targetWeightGrams),
        heightCm: Value(heightCm),
        chestCm: Value(chestCm),
        neckCm: Value(neckCm),
        backLengthCm: Value(backLengthCm),
        photoPath: Value(photoPath),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  @override
  Future<void> update(Pet pet) => pets.updateOne(
    PetRow(
      id: pet.id,
      name: pet.name,
      breed: pet.breed,
      birthDate: pet.birthDate,
      weightGrams: pet.weightGrams,
      notes: pet.notes,
      emoji: pet.emoji,
      sex: pet.sex.name,
      chipNumber: pet.chipNumber,
      vetPassportNumber: pet.vetPassportNumber,
      color: pet.color,
      sterilized: pet.sterilized,
      allergies: pet.allergies,
      chronicDiseases: pet.chronicDiseases,
      feedingNotes: pet.feedingNotes,
      ownerContact: pet.ownerContact,
      vetContact: pet.vetContact,
      birthWeightGrams: pet.birthWeightGrams,
      targetWeightGrams: pet.targetWeightGrams,
      heightCm: pet.heightCm,
      chestCm: pet.chestCm,
      neckCm: pet.neckCm,
      backLengthCm: pet.backLengthCm,
      photoPath: pet.photoPath,
      createdAt: pet.createdAt,
      updatedAt: db.clock(),
    ),
  );

  @override
  Future<void> delete(int id) => db.transaction(() async {
    await diary.deleteForPet(id);
    await health.deleteForPet(id);
    await weights.deleteForPet(id);
    await feeding.deleteForPet(id);
    await documents.deleteForPet(id);
    await db.customStatement(
      'DELETE FROM procedure_occurrences WHERE procedure_id IN '
      '(SELECT id FROM procedures WHERE pet_id = ?)',
      [id],
    );
    await db.customStatement('DELETE FROM procedures WHERE pet_id = ?', [id]);
    await pets.deleteById(id);
  });

  static Pet _map(PetRow row) => Pet(
    id: row.id,
    name: row.name,
    breed: row.breed,
    birthDate: row.birthDate,
    weightGrams: row.weightGrams,
    notes: row.notes,
    emoji: row.emoji,
    sex: PetSex.values.firstWhere(
      (value) => value.name == row.sex,
      orElse: () => PetSex.unknown,
    ),
    chipNumber: row.chipNumber,
    vetPassportNumber: row.vetPassportNumber,
    color: row.color,
    sterilized: row.sterilized,
    allergies: row.allergies,
    chronicDiseases: row.chronicDiseases,
    feedingNotes: row.feedingNotes,
    ownerContact: row.ownerContact,
    vetContact: row.vetContact,
    birthWeightGrams: row.birthWeightGrams,
    targetWeightGrams: row.targetWeightGrams,
    heightCm: row.heightCm,
    chestCm: row.chestCm,
    neckCm: row.neckCm,
    backLengthCm: row.backLengthCm,
    photoPath: row.photoPath,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}
