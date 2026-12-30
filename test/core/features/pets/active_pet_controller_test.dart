import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/features/pets/data/pet_repository_impl.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';

Future<void> _waitFor(bool Function() predicate) async {
  final deadline = DateTime.now().add(const Duration(seconds: 2));
  while (!predicate()) {
    if (DateTime.now().isAfter(deadline)) {
      fail('Условие не выполнилось за отведённое время');
    }
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

void main() {
  late AppDatabase db;
  late PetRepository pets;
  late ActivePetController controller;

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
    controller = ActivePetController(repository: pets);
  });

  tearDown(() async {
    controller.dispose();
    await db.close();
  });

  test('по умолчанию активен первый добавленный питомец', () async {
    final firstId = await pets.create(
      name: 'Рекс',
      breed: '',
      notes: '',
      emoji: '🐶',
    );
    final secondId = await pets.create(
      name: 'Бим',
      breed: '',
      notes: '',
      emoji: '🐕',
    );

    controller.init();
    await _waitFor(() => controller.ready.value);

    expect(controller.activeId, firstId);
    expect(controller.activePet?.name, 'Рекс');
    expect(controller.pets.value.map((pet) => pet.id), [firstId, secondId]);
  });

  test('select меняет активного питомца и игнорирует чужой id', () async {
    await pets.create(name: 'Рекс', breed: '', notes: '', emoji: '🐶');
    final secondId = await pets.create(
      name: 'Бим',
      breed: '',
      notes: '',
      emoji: '🐕',
    );

    controller.init();
    await _waitFor(() => controller.ready.value);

    controller.select(secondId);
    expect(controller.activeId, secondId);
    expect(controller.activePet?.name, 'Бим');

    controller.select(9999);
    expect(controller.activeId, secondId);
  });

  test('удаление активного питомца выбирает первого оставшегося', () async {
    final firstId = await pets.create(
      name: 'Рекс',
      breed: '',
      notes: '',
      emoji: '🐶',
    );
    final secondId = await pets.create(
      name: 'Бим',
      breed: '',
      notes: '',
      emoji: '🐕',
    );

    controller.init();
    await _waitFor(() => controller.ready.value);
    controller.select(secondId);
    await pets.delete(secondId);

    await _waitFor(() => controller.activeId == firstId);
    expect(controller.activePet?.name, 'Рекс');

    await pets.delete(firstId);
    await _waitFor(() => controller.activeId == null);
    expect(controller.activePet, isNull);
    expect(controller.pets.value, isEmpty);
  });
}
