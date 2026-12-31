import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glfuikit/glfuikit.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/features/diary/data/diary_entry_repository_impl.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/diary/ui/diary_view_model.dart';
import 'package:petdiary/core/features/health/data/medicine_repository_impl.dart';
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
  late ActivePetController activePet;
  late DiaryViewModel vm;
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
    activePet = ActivePetController(repository: petRepository);
    vm = DiaryViewModel(
      repository: diaryRepository,
      petRepository: petRepository,
      medicineRepository: MedicineRepositoryImpl(
        medicines: db.medicinesDao,
        diary: db.diaryDao,
        db: db,
      ),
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

  Future<void> addEntry({
    required int petId,
    required DiaryEntryKind kind,
    required String title,
    required String notes,
    required DateTime occurredAt,
    int? procedureId,
  }) => diaryRepository.create(
    petId: petId,
    kind: kind,
    title: title,
    notes: notes,
    procedureId: procedureId,
    occurredAt: occurredAt,
  );

  test('поиск, фильтры и пагинация дневника активного питомца', () async {
    final petA = await createPet('Рекс');
    final petB = await createPet('Бим');
    await addEntry(
      petId: petA,
      kind: DiaryEntryKind.walk,
      title: 'Утренняя прогулка',
      notes: 'парк',
      occurredAt: DateTime(2026, 12, 30, 8),
    );
    await addEntry(
      petId: petA,
      kind: DiaryEntryKind.feeding,
      title: 'Корм',
      notes: 'утро',
      occurredAt: DateTime(2026, 12, 29, 9),
    );
    await addEntry(
      petId: petA,
      kind: DiaryEntryKind.medication,
      title: 'Таблетка',
      notes: 'от клещей',
      occurredAt: DateTime(2026, 12, 20, 10),
    );
    await addEntry(
      petId: petA,
      kind: DiaryEntryKind.note,
      title: 'Заметка',
      notes: 'Утренняя прививка?',
      occurredAt: DateTime(2026, 12, 1, 12),
    );
    await addEntry(
      petId: petB,
      kind: DiaryEntryKind.note,
      title: 'Утренняя B',
      notes: '',
      occurredAt: DateTime(2026, 12, 30, 11),
    );

    vm.init();
    await _waitFor(
      () =>
          !vm.loading.value &&
          vm.entries.value.length == 5 &&
          vm.pets.value.length == 2 &&
          vm.activePetId == petA,
    );

    expect(vm.visibleEntries, hasLength(4));
    expect(vm.visibleEntries.any((entry) => entry.petId == petB), isFalse);

    vm.setQuery('УТРЕНН');
    expect(vm.visibleEntries, hasLength(2));
    expect(vm.activeFilterCount, 1);

    vm.setQuery('парк');
    expect(vm.visibleEntries.map((entry) => entry.title), [
      'Утренняя прогулка',
    ]);

    vm.setQuery('');
    vm.setKind(DiaryEntryKind.medication);
    expect(vm.visibleEntries.map((entry) => entry.title), ['Таблетка']);

    vm.setKind(null);
    vm.setPeriod(AppPeriodPreset.month);
    expect(vm.visibleEntries, hasLength(4));
    expect(
      vm.displayedRange,
      AppDateRange(start: DateTime(2026, 12, 1), end: DateTime(2026, 12, 30)),
    );

    vm.setPeriod(AppPeriodPreset.year);
    expect(vm.visibleEntries, hasLength(4));
    expect(vm.displayedRange.start, DateTime(2026, 1, 1));

    vm.setPeriod(
      AppPeriodPreset.custom,
      range: AppDateRange(
        start: DateTime(2026, 12, 20),
        end: DateTime(2026, 12, 29),
      ),
    );
    expect(vm.datePreset.value, AppPeriodPreset.custom);
    expect(vm.visibleEntries.map((entry) => entry.title), ['Корм', 'Таблетка']);

    vm.resetFilters();
    expect(vm.datePreset.value, AppPeriodPreset.all);
    expect(vm.visibleEntries, hasLength(4));
    expect(vm.activeFilterCount, 0);
    expect(vm.hasActiveFilters, isFalse);

    activePet.select(petB);
    await _waitFor(() => vm.activePetId == petB);
    expect(vm.visibleEntries.map((entry) => entry.title), ['Утренняя B']);
  });

  test(
    'пустой результат при активных фильтрах отличается от пустого дневника',
    () async {
      final petId = await createPet('Рекс');
      await addEntry(
        petId: petId,
        kind: DiaryEntryKind.walk,
        title: 'Прогулка',
        notes: '',
        occurredAt: DateTime(2026, 12, 30, 8),
      );
      vm.init();
      await _waitFor(() => !vm.loading.value && vm.visibleEntries.length == 1);

      vm.setQuery('несуществующее');
      expect(vm.visibleEntries, isEmpty);
      expect(vm.hasActiveFilters, isTrue);
    },
  );

  test('пагинация по 20 и фильтр «Процедуры здоровья»', () async {
    final petId = await createPet('Рекс');
    for (var i = 0; i < 25; i++) {
      await addEntry(
        petId: petId,
        kind: DiaryEntryKind.vet,
        title: 'Запись $i',
        notes: '',
        procedureId: i.isEven ? i + 1 : null,
        occurredAt: DateTime(2026, 12, 1, 0, i),
      );
    }
    vm.init();
    await _waitFor(() => !vm.loading.value && vm.visibleEntries.length == 20);
    expect(vm.hasMore, isTrue);
    vm.loadMore();
    expect(vm.visibleEntries, hasLength(25));
    expect(vm.hasMore, isFalse);

    vm.setHealthOnly(true);
    expect(vm.activeFilterCount, 1);
    expect(vm.visibleEntries, hasLength(13));
    expect(vm.visibleEntries.every((e) => e.procedureId != null), isTrue);

    vm.resetFilters();
    expect(vm.visibleEntries, hasLength(20));
  });
}
