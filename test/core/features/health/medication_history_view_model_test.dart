import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/data/diary_entry_repository_impl.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/health/data/medicine_repository_impl.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/health/ui/medication_history_view_model.dart';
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
  late PetRepository petRepository;
  late DiaryEntryRepository diaryRepository;
  late MedicineRepository medicineRepository;
  late ActivePetController activePet;
  late MedicationHistoryViewModel vm;
  final now = DateTime(2026, 12, 30, 12);

  setUp(() {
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
    diaryRepository = DiaryEntryRepositoryImpl(dao: db.diaryDao, db: db);
    medicineRepository = MedicineRepositoryImpl(
      medicines: db.medicinesDao,
      diary: db.diaryDao,
      db: db,
    );
    activePet = ActivePetController(repository: petRepository);
    vm = MedicationHistoryViewModel(
      diaryRepository: diaryRepository,
      medicineRepository: medicineRepository,
      activePet: activePet,
      clock: () => now,
    );
  });

  tearDown(() async {
    vm.dispose();
    activePet.dispose();
    await db.close();
  });

  Future<int> createPet(String name) => petRepository.create(
    name: name,
    breed: '',
    weightGrams: 10000,
    notes: '',
    emoji: '🐶',
  );

  test(
    'история приёма: фильтр дат, активный питомец и название лекарства',
    () async {
      final petA = await createPet('Рекс');
      final petB = await createPet('Бим');
      final medicineId = await medicineRepository.create(
        name: 'Антигистамин',
        description: '',
      );
      Future<void> add({
        required int petId,
        required String title,
        required DateTime at,
        DiaryEntryKind kind = DiaryEntryKind.medication,
        int? medicineId,
      }) => diaryRepository.create(
        petId: petId,
        kind: kind,
        title: title,
        notes: '',
        medicineId: medicineId,
        occurredAt: at,
      );
      await add(
        petId: petA,
        title: 'Приём 1',
        at: DateTime(2026, 12, 30, 9),
        medicineId: medicineId,
      );
      await add(petId: petA, title: 'Приём 2', at: DateTime(2026, 12, 20, 9));
      await add(petId: petA, title: 'Приём 3', at: DateTime(2026, 11, 1, 9));
      await add(petId: petA, title: 'Приём 4', at: DateTime(2026, 8, 1, 9));
      await add(
        petId: petA,
        title: 'Прогулка',
        at: DateTime(2026, 12, 30, 10),
        kind: DiaryEntryKind.walk,
      );
      await add(
        petId: petB,
        title: 'Чужое',
        at: DateTime(2026, 12, 30, 9),
        medicineId: medicineId,
      );

      vm.init();
      await _waitFor(
        () =>
            !vm.loading.value &&
            vm.activePetId == petA &&
            vm.entries.value.length == 6 &&
            vm.medicines.value.isNotEmpty,
      );

      expect(vm.filteredEntries.map((entry) => entry.title), [
        'Приём 1',
        'Приём 2',
        'Приём 3',
        'Приём 4',
      ]);
      expect(vm.medicineNameFor(vm.filteredEntries.first), 'Антигистамин');
      expect(vm.medicineNameFor(vm.filteredEntries[1]), isNull);

      vm.setPeriod(MedicationHistoryPeriod.custom);
      expect(vm.dateFrom.value, const LocalDate(2026, 12, 1));
      expect(vm.dateTo.value, const LocalDate(2026, 12, 30));
      expect(vm.filteredEntries.map((entry) => entry.title), [
        'Приём 1',
        'Приём 2',
      ]);

      vm.setDateFrom(const LocalDate(2026, 11, 1));
      vm.setDateTo(const LocalDate(2026, 11, 30));
      expect(vm.filteredEntries.map((entry) => entry.title), ['Приём 3']);

      vm.setPeriod(MedicationHistoryPeriod.all);
      expect(vm.filteredEntries, hasLength(4));

      activePet.select(petB);
      await _waitFor(() => vm.activePetId == petB);
      expect(vm.filteredEntries.map((entry) => entry.title), ['Чужое']);
    },
  );

  test('история приёма листается по 20 записей', () async {
    final petId = await createPet('Рекс');
    for (var i = 0; i < 25; i++) {
      await diaryRepository.create(
        petId: petId,
        kind: DiaryEntryKind.medication,
        title: 'Приём $i',
        notes: '',
        occurredAt: DateTime(2026, 12, 30, 0, i),
      );
    }
    vm.init();
    await _waitFor(
      () =>
          !vm.loading.value &&
          vm.activePetId == petId &&
          vm.filteredEntries.length == 25,
    );
    expect(vm.visibleEntries, hasLength(20));
    expect(vm.hasMore, isTrue);
    vm.loadMore();
    expect(vm.visibleEntries, hasLength(25));
    expect(vm.hasMore, isFalse);
    vm.setPeriod(MedicationHistoryPeriod.custom);
    expect(vm.visibleEntries, hasLength(20));
  });
}
