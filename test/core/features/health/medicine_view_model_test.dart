import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/features/diary/data/diary_entry_repository_impl.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/diary/ui/diary_entry_form_view_model.dart';
import 'package:petdiary/core/features/health/data/medicine_repository_impl.dart';
import 'package:petdiary/core/features/health/domain/medicine.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/health/ui/medicine_form_view_model.dart';
import 'package:petdiary/core/features/health/ui/medicines_view_model.dart';
import 'package:petdiary/core/features/notifications/data/notification_repository_impl.dart';
import 'package:petdiary/core/features/pets/data/pet_repository_impl.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';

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
  late MedicineRepository medicineRepository;
  late PetRepository petRepository;
  late DiaryEntryRepository diaryRepository;

  setUp(() {
    db = AppDatabase(executor: NativeDatabase.memory());
    medicineRepository = MedicineRepositoryImpl(
      medicines: db.medicinesDao,
      diary: db.diaryDao,
      db: db,
    );
    petRepository = PetRepositoryImpl(
      pets: db.petsDao,
      diary: db.diaryDao,
      health: db.healthDao,
      weights: db.weightDao,
      feeding: db.feedingDao,
      documents: db.documentsDao,
      db: db,
    );
    diaryRepository = DiaryEntryRepositoryImpl(dao: db.diaryDao, db: db);
  });

  tearDown(() => db.close());

  test(
    'форма лекарства: валидация, создание, редактирование, удаление',
    () async {
      final vm = MedicineFormViewModel(repository: medicineRepository);
      await vm.init();
      expect(vm.isEditing, isFalse);
      expect(await vm.save(name: '   ', description: ''), isFalse);
      expect(vm.nameInvalid.value, isTrue);

      expect(
        await vm.save(name: ' Антигельминтик ', description: ' раз в квартал '),
        isTrue,
      );
      final saved = (await medicineRepository.getAll()).single;
      expect(saved.name, 'Антигельминтик');
      expect(saved.description, 'раз в квартал');
      vm.dispose();

      final editVm = MedicineFormViewModel(
        repository: medicineRepository,
        medicineId: saved.id,
      );
      await editVm.init();
      expect(editVm.existing.value?.name, 'Антигельминтик');
      expect(
        await editVm.save(name: 'Новое имя', description: 'новое описание'),
        isTrue,
      );
      final updated = await medicineRepository.findById(saved.id);
      expect(updated?.name, 'Новое имя');
      expect(updated?.description, 'новое описание');

      final petId = await petRepository.create(
        name: 'Рекс',
        breed: '',
        weightGrams: 12000,
        notes: '',
        emoji: '🐶',
      );
      await diaryRepository.create(
        petId: petId,
        kind: DiaryEntryKind.medication,
        title: 'Приём',
        notes: '',
        medicineId: saved.id,
        occurredAt: DateTime.utc(2026, 12, 30, 9),
      );
      expect(await editVm.delete(), isFalse);
      expect(editVm.inUseCount.value, 1);
      editVm.dispose();
    },
  );

  test('список лекарств обновляется из потока', () async {
    final vm = MedicinesViewModel(repository: medicineRepository);
    vm.init();
    await _waitFor(() => !vm.loading.value && vm.medicines.value.isEmpty);
    await medicineRepository.create(name: 'А', description: '');
    await _waitFor(() => vm.medicines.value.length == 1);
    expect(vm.medicines.value.single.name, 'А');
    vm.dispose();
  });

  test(
    'форма записи сохраняет medicineId только для вида «лекарство»',
    () async {
      final petId = await petRepository.create(
        name: 'Рекс',
        breed: '',
        weightGrams: 12000,
        notes: '',
        emoji: '🐶',
      );
      final medicineId = await medicineRepository.create(
        name: 'Антигистамин',
        description: '',
      );
      final vm = DiaryEntryFormViewModel(
        repository: diaryRepository,
        petRepository: petRepository,
        medicineRepository: medicineRepository,
        notifications: NotificationRepositoryImpl(db.notificationsDao),
      );
      await vm.init();
      expect(vm.medicines.value, hasLength(1));

      expect(
        await vm.save(
          petId: petId,
          kind: DiaryEntryKind.medication,
          title: 'Таблетка',
          notes: '',
          durationRaw: '',
          amountRaw: '',
          medicineId: medicineId,
          occurredAt: DateTime.utc(2026, 12, 30, 9),
        ),
        isTrue,
      );
      final medEntry = (await diaryRepository.watchAll().first).single;
      expect(medEntry.medicineId, medicineId);

      expect(
        await vm.save(
          petId: petId,
          kind: DiaryEntryKind.walk,
          title: 'Прогулка',
          notes: '',
          durationRaw: '20',
          amountRaw: '',
          medicineId: medicineId,
          occurredAt: DateTime.utc(2026, 12, 30, 10),
        ),
        isTrue,
      );
      final all = await diaryRepository.watchAll().first;
      final walk = all.firstWhere((entry) => entry.kind == DiaryEntryKind.walk);
      expect(walk.medicineId, isNull);
      vm.dispose();
    },
  );
  delayedRepositoryTestGroup();
}

final class _DelayedMedicineRepository implements MedicineRepository {
  _DelayedMedicineRepository(this.getAllCompleter);

  final Completer<List<Medicine>> getAllCompleter;
  final StreamController<List<Medicine>> controller =
      StreamController<List<Medicine>>.broadcast();

  @override
  Future<List<Medicine>> getAll() => getAllCompleter.future;

  @override
  Stream<List<Medicine>> watchAll() => controller.stream;

  @override
  Future<Medicine?> findById(int id) => throw UnimplementedError();

  @override
  Future<int> create({required String name, String description = ''}) =>
      throw UnimplementedError();

  @override
  Future<void> update(Medicine medicine) => throw UnimplementedError();

  @override
  Future<void> delete(int id) => throw UnimplementedError();
}

void delayedRepositoryTestGroup() {
  test(
    'DiaryEntryFormViewModel: dispose до загрузки не создаёт утечку подписки',
    () async {
      late AppDatabase db;
      late PetRepository petRepository;
      db = AppDatabase(executor: NativeDatabase.memory());
      petRepository = PetRepositoryImpl(
        pets: db.petsDao,
        diary: db.diaryDao,
        health: db.healthDao,
        weights: db.weightDao,
        feeding: db.feedingDao,
        documents: db.documentsDao,
        db: db,
      );
      final completer = Completer<List<Medicine>>();
      final delayed = _DelayedMedicineRepository(completer);
      final vm = DiaryEntryFormViewModel(
        repository: DiaryEntryRepositoryImpl(dao: db.diaryDao, db: db),
        petRepository: petRepository,
        medicineRepository: delayed,
        notifications: NotificationRepositoryImpl(db.notificationsDao),
      );
      final init = vm.init();
      vm.dispose();
      completer.complete(const []);
      await init;
      expect(delayed.controller.hasListener, isFalse);
      await delayed.controller.close();
      await db.close();
    },
  );
}
