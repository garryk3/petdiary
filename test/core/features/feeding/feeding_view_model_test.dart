import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/data/diary_entry_repository_impl.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/feeding/data/feeding_repository_impl.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_repository.dart';
import 'package:petdiary/core/features/feeding/ui/feeding_view_model.dart';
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
  late FeedingRepository feedingRepository;
  late DiaryEntryRepository diaryRepository;
  late PetRepository petRepository;
  late ActivePetController activePet;
  final now = DateTime(2026, 12, 30, 12);

  setUp(() {
    db = AppDatabase(executor: NativeDatabase.memory());
    feedingRepository = FeedingRepositoryImpl(dao: db.feedingDao, db: db);
    diaryRepository = DiaryEntryRepositoryImpl(dao: db.diaryDao, db: db);
    petRepository = PetRepositoryImpl(
      pets: db.petsDao,
      diary: db.diaryDao,
      health: db.healthDao,
      weights: db.weightDao,
      feeding: db.feedingDao,
      documents: db.documentsDao,
      db: db,
    );
    activePet = ActivePetController(repository: petRepository);
  });

  tearDown(() async {
    activePet.dispose();
    await db.close();
  });

  FeedingViewModel buildViewModel() => FeedingViewModel(
    feedingRepository: feedingRepository,
    diaryRepository: diaryRepository,
    activePet: activePet,
    clock: () => now,
  );

  Future<int> createPet(
    String name, {
    int? weightGrams,
    LocalDate? birthDate,
  }) => petRepository.create(
    name: name,
    breed: '',
    birthDate: birthDate,
    weightGrams: weightGrams,
    notes: '',
    emoji: '🐶',
  );

  test('сохраняет число приёмов и разные размеры порций', () async {
    final petId = await createPet('Рекс');
    final vm = buildViewModel();
    vm.init();
    await _waitFor(() => !vm.loading.value && vm.selectedPetId == petId);

    final ok = await vm.save(
      foodKind: FeedingFoodKind.dry,
      brand: '  Royal Canin  ',
      manualRaw: '',
      mealsRaw: '3',
      portionsRaw: const ['120', '80', '100'],
      notes: '  утро/день/вечер ',
    );
    expect(ok, isTrue);

    final plan = await feedingRepository.findByPet(petId);
    expect(plan, isNotNull);
    expect(plan!.brand, 'Royal Canin');
    expect(plan.caloriesPer100g, isNull);
    expect(plan.packageWeightGrams, isNull);
    expect(plan.activityLevel, FeedingActivityLevel.normal);
    expect(plan.manualNormGramsPerDay, isNull);
    expect(plan.mealsPerDay, 3);
    expect(plan.portionGrams, [120, 80, 100]);
    expect(plan.totalPortionGrams, 300);
    expect(plan.filledPortions, 3);
    expect(plan.notes, 'утро/день/вечер');

    final updated = await vm.save(
      foodKind: FeedingFoodKind.mixed,
      brand: 'Новый',
      manualRaw: '250',
      mealsRaw: '2',
      portionsRaw: const ['50', ''],
      notes: '',
    );
    expect(updated, isTrue);
    final changed = await feedingRepository.findByPet(petId);
    expect(changed!.foodKind, FeedingFoodKind.mixed);
    expect(changed.manualNormGramsPerDay, 250);
    expect(changed.mealsPerDay, 2);
    expect(changed.portionGrams, [50, 0]);
    expect(changed.totalPortionGrams, 50);
    expect(changed.filledPortions, 1);
    vm.dispose();
  });

  test('валидация числа приёмов, порций и ручной нормы', () async {
    await createPet('Рекс');
    final vm = buildViewModel();
    vm.init();
    await _waitFor(() => !vm.loading.value && vm.selectedPetId != null);

    Future<bool> trySave({
      String manual = '',
      String meals = '2',
      List<String> portions = const ['100', '100'],
    }) => vm.save(
      foodKind: FeedingFoodKind.dry,
      brand: 'Корм',
      manualRaw: manual,
      mealsRaw: meals,
      portionsRaw: portions,
      notes: '',
    );

    expect(await trySave(meals: '0'), isFalse);
    expect(vm.mealsInvalid.value, isTrue);
    vm.clearValidation();

    expect(await trySave(meals: '11'), isFalse);
    expect(vm.mealsInvalid.value, isTrue);
    vm.clearValidation();

    expect(await trySave(portions: const ['abc', '']), isFalse);
    expect(vm.portionInvalid.value, isTrue);
    expect(vm.mealsInvalid.value, isFalse);
    vm.clearValidation();

    expect(await trySave(portions: const ['-10', '20']), isFalse);
    expect(vm.portionInvalid.value, isTrue);
    vm.clearValidation();

    expect(await trySave(manual: '-5'), isFalse);
    expect(vm.manualInvalid.value, isTrue);
    vm.clearValidation();

    expect(await feedingRepository.findByPet(1), isNull);
    expect(await trySave(manual: '250'), isTrue);
    expect(await feedingRepository.findByPet(1), isNotNull);
    vm.dispose();
  });

  test('legacy-поля расчёта не затираются при сохранении', () async {
    final petId = await createPet('Рекс');
    await feedingRepository.save(
      petId: petId,
      foodKind: FeedingFoodKind.dry,
      brand: 'Старый',
      caloriesPer100g: 400,
      packageWeightGrams: 2000,
      activityLevel: FeedingActivityLevel.high,
      notes: '',
    );
    final vm = buildViewModel();
    vm.init();
    await _waitFor(() => !vm.loading.value && vm.selectedPetId == petId);

    final ok = await vm.save(
      foodKind: FeedingFoodKind.dry,
      brand: 'Новый',
      manualRaw: '50',
      mealsRaw: '2',
      portionsRaw: const ['25', '25'],
      notes: '',
    );
    expect(ok, isTrue);
    final plan = await feedingRepository.findByPet(petId);
    expect(plan!.caloriesPer100g, 400);
    expect(plan.packageWeightGrams, 2000);
    expect(plan.activityLevel, FeedingActivityLevel.high);
    expect(plan.manualNormGramsPerDay, 50);
    vm.dispose();
  });

  test('статистика 90 дней: среднее по дням с данными и тенденция', () async {
    final petId = await createPet('Рекс');
    final otherId = await createPet('Бим');
    Future<void> add({required int pet, required DateTime at, int? grams}) =>
        diaryRepository.create(
          petId: pet,
          kind: DiaryEntryKind.feeding,
          title: 'Кормление',
          notes: '',
          amountGrams: grams,
          occurredAt: at,
        );
    await add(pet: petId, at: DateTime(2026, 10, 10, 9), grams: 100);
    await add(pet: petId, at: DateTime(2026, 10, 11, 9), grams: 100);
    await add(pet: petId, at: DateTime(2026, 12, 20, 9), grams: 200);
    await add(pet: petId, at: DateTime(2026, 9, 1, 9), grams: 999);
    await add(pet: petId, at: DateTime(2026, 12, 21, 9));
    await add(pet: otherId, at: DateTime(2026, 12, 21, 9), grams: 999);

    final vm = buildViewModel();
    vm.init();
    await _waitFor(
      () =>
          !vm.loading.value &&
          vm.selectedPetId == petId &&
          vm.entries.value.length == 6,
    );

    final stats = vm.statistics;
    expect(stats.hasData, isTrue);
    expect(stats.avgGramsPerDay, closeTo(400 / 3, 0.0001));
    expect(stats.trendPercent, closeTo(100, 0.0001));
    expect(stats.trend.name, 'up');
    expect(stats.daysWithData, 3);
    vm.dispose();
  });
}
