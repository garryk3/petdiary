import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/pets/data/pet_repository_impl.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/weight/data/weight_repository_impl.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';
import 'package:petdiary/core/features/weight/ui/weight_form_view_model.dart';

void main() {
  late AppDatabase db;
  late PetRepository pets;
  late WeightRepository weights;

  setUp(() {
    db = AppDatabase(executor: NativeDatabase.memory());
    pets = PetRepositoryImpl(
      pets: db.petsDao,
      diary: db.diaryDao,
      health: db.healthDao,
      weights: db.weightDao,
      feeding: db.feedingDao,
      documents: db.documentsDao,
      db: db,
    );
    weights = WeightRepositoryImpl(dao: db.weightDao, db: db);
  });

  tearDown(() => db.close());

  test('удаление взвешивания синхронизирует или очищает вес профиля', () async {
    final petId = await pets.create(
      name: 'Рекс',
      breed: '',
      weightGrams: 10000,
      notes: '',
      emoji: '🐶',
    );
    final vm = WeightFormViewModel(repository: weights, petRepository: pets);
    expect(
      await vm.save(
        petId: petId,
        measuredOn: const LocalDate(2026, 12, 20),
        weightRaw: '12.5',
        note: '',
      ),
      isTrue,
    );
    expect((await pets.findById(petId))?.weightGrams, 12500);
    final entry = (await weights.getAll()).single;

    final deleting = WeightFormViewModel(
      repository: weights,
      petRepository: pets,
      entryId: entry.id,
    );
    await deleting.init();
    await deleting.delete();

    expect(await weights.getAll(), isEmpty);
    expect((await pets.findById(petId))?.weightGrams, isNull);
    vm.dispose();
    deleting.dispose();
  });
}
