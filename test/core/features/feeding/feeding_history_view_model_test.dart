import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/data/diary_entry_repository_impl.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/feeding/ui/feeding_history_view_model.dart';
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
  late FeedingHistoryViewModel vm;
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
    vm = FeedingHistoryViewModel(
      diaryRepository: diaryRepository,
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

  test('пагинация по 20, фильтр периода, сумма и активный питомец', () async {
    final petA = await createPet('Рекс');
    final petB = await createPet('Бим');
    for (var i = 0; i < 25; i++) {
      await diaryRepository.create(
        petId: petA,
        kind: DiaryEntryKind.feeding,
        title: 'Кормление $i',
        notes: '',
        amountGrams: 10,
        occurredAt: DateTime(2026, 12, 30, 0, i),
      );
    }
    // За пределами недели, но в пределах месяца/квартала.
    await diaryRepository.create(
      petId: petA,
      kind: DiaryEntryKind.feeding,
      title: 'Ноябрь',
      notes: '',
      amountGrams: 100,
      occurredAt: DateTime(2026, 11, 15, 9),
    );
    // Старше 90 дней — только во «Всё время».
    await diaryRepository.create(
      petId: petA,
      kind: DiaryEntryKind.feeding,
      title: 'Август',
      notes: '',
      amountGrams: 200,
      occurredAt: DateTime(2026, 8, 1, 9),
    );
    await diaryRepository.create(
      petId: petA,
      kind: DiaryEntryKind.walk,
      title: 'Прогулка',
      notes: '',
      durationMinutes: 30,
      occurredAt: DateTime(2026, 12, 30, 10),
    );
    await diaryRepository.create(
      petId: petB,
      kind: DiaryEntryKind.feeding,
      title: 'Чужое',
      notes: '',
      amountGrams: 500,
      occurredAt: DateTime(2026, 12, 30, 10),
    );

    vm.init();
    await _waitFor(
      () =>
          !vm.loading.value &&
          vm.selectedPetId == petA &&
          vm.entries.value.length == 29,
    );

    expect(vm.filteredEntries, hasLength(27));
    expect(vm.gramsTotal, 550);
    expect(vm.visibleEntries, hasLength(20));
    expect(vm.hasMore, isTrue);
    expect(vm.visibleEntries.first.title, 'Кормление 24');

    vm.loadMore();
    expect(vm.visibleEntries, hasLength(27));
    expect(vm.hasMore, isFalse);

    vm.setPeriod(FeedingHistoryPeriod.week);
    expect(vm.filteredEntries, hasLength(25));
    expect(vm.visibleEntries, hasLength(20));
    expect(vm.gramsTotal, 250);

    vm.setPeriod(FeedingHistoryPeriod.month);
    expect(vm.filteredEntries, hasLength(25));
    expect(vm.gramsTotal, 250);

    vm.setPeriod(FeedingHistoryPeriod.quarter);
    expect(vm.filteredEntries, hasLength(26));
    expect(vm.gramsTotal, 350);

    vm.setPeriod(FeedingHistoryPeriod.custom);
    expect(vm.dateFrom.value, const LocalDate(2026, 12, 1));
    expect(vm.dateTo.value, const LocalDate(2026, 12, 30));
    vm.setDateFrom(const LocalDate(2026, 11, 1));
    vm.setDateTo(const LocalDate(2026, 11, 30));
    expect(vm.filteredEntries.map((entry) => entry.title), ['Ноябрь']);
    expect(vm.gramsTotal, 100);
    expect(vm.hasMore, isFalse);

    vm.setPeriod(FeedingHistoryPeriod.all);
    expect(vm.filteredEntries, hasLength(27));

    activePet.select(petB);
    await _waitFor(() => vm.selectedPetId == petB);
    expect(vm.filteredEntries.map((entry) => entry.title), ['Чужое']);
    expect(vm.gramsTotal, 500);
  });
}
