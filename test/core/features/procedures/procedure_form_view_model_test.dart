import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/data/diary_entry_repository_impl.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/health/data/medicine_repository_impl.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/notifications/data/notification_repository_impl.dart';
import 'package:petdiary/core/features/notifications/domain/notification_repository.dart';
import 'package:petdiary/core/features/pets/data/pet_repository_impl.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/procedures/data/procedure_category_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_occurrence_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_repository_impl.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_scheduler.dart';
import 'package:petdiary/core/features/procedures/ui/procedure_form_view_model.dart';
import 'package:petdiary/core/notifications/system_notification_service.dart';

final class _NoopNotifications extends SystemNotificationService {
  @override
  Future<void> scheduleDaily({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
    required String payload,
  }) async {}

  @override
  Future<void> scheduleWeekly({
    required int id,
    required String title,
    required String body,
    required int weekday,
    required int hour,
    required int minute,
    required String payload,
  }) async {}

  @override
  Future<void> scheduleOneShot({
    required int id,
    required String title,
    required String body,
    required DateTime date,
    required int hour,
    required int minute,
    required String payload,
  }) async {}

  @override
  Future<void> cancel(int id) async {}
}

void main() {
  late AppDatabase db;
  late PetRepository petRepository;
  late ProcedureCategoryRepository categoryRepository;
  late ProcedureRepository procedureRepository;
  late ProcedureOccurrenceRepository occurrenceRepository;
  late DiaryEntryRepository diaryRepository;
  late MedicineRepository medicineRepository;
  late NotificationRepository notificationRepository;
  late ProcedureScheduler scheduler;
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
    categoryRepository = ProcedureCategoryRepositoryImpl(
      categories: db.procedureCategoriesDao,
      procedures: db.proceduresDao,
      db: db,
    );
    procedureRepository = ProcedureRepositoryImpl(
      dao: db.proceduresDao,
      occurrences: db.procedureOccurrencesDao,
      db: db,
    );
    occurrenceRepository = ProcedureOccurrenceRepositoryImpl(
      dao: db.procedureOccurrencesDao,
      db: db,
    );
    diaryRepository = DiaryEntryRepositoryImpl(dao: db.diaryDao, db: db);
    medicineRepository = MedicineRepositoryImpl(
      medicines: db.medicinesDao,
      diary: db.diaryDao,
      db: db,
    );
    notificationRepository = NotificationRepositoryImpl(db.notificationsDao);
    scheduler = ProcedureScheduler(
      occurrences: occurrenceRepository,
      notifications: _NoopNotifications(),
      clock: () => now,
    );
  });

  tearDown(() => db.close());

  ProcedureFormViewModel buildVm({int? initialPetId}) => ProcedureFormViewModel(
    repository: procedureRepository,
    categoryRepository: categoryRepository,
    petRepository: petRepository,
    notifications: notificationRepository,
    scheduler: scheduler,
    medicineRepository: medicineRepository,
    occurrenceRepository: occurrenceRepository,
    diaryRepository: diaryRepository,
    initialPetId: initialPetId,
    clock: () => now,
  );

  test('процедура здоровья сохраняет лекарство, а «выполнена» создаёт запись дневника', () async {
    final petId = await petRepository.create(
      name: 'Рекс',
      breed: '',
      weightGrams: 10000,
      notes: '',
      emoji: '🐶',
    );
    final healthCategory = (await categoryRepository.getAll()).firstWhere(
      (category) => category.isHealth,
    );
    final medicineId = await medicineRepository.create(
      name: 'Антигельминтик',
      description: 'Раз в 3 месяца',
    );
    final vm = buildVm(initialPetId: petId);
    await vm.init();

    final ok = await vm.save(
      categoryId: healthCategory.id,
      petId: petId,
      medicineId: medicineId,
      healthKind: HealthProcedureKind.parasite,
      title: 'Обработка от клещей',
      notes: 'спина',
      scheduleType: ProcedureScheduleType.interval,
      intervalValueRaw: '3',
      intervalUnit: ProcedureIntervalUnit.months,
      intervalAnchor: ProcedureIntervalAnchor.fixed,
      weekdaysMask: 0,
      times: const [ClockTime(9, 0)],
      startDate: const LocalDate(2026, 12, 30),
      endDate: null,
      active: true,
      requiresData: false,
      showOnHome: true,
      notificationBody: 'Пора обработать',
      markDoneOnCreate: true,
    );
    expect(ok, isTrue);

    final procedure = (await procedureRepository.getAll()).single;
    expect(procedure.medicineId, medicineId);
    expect(procedure.petId, petId);
    final occurrences = await occurrenceRepository.forProcedure(procedure.id);
    expect(
      occurrences.any((o) => o.status == ProcedureOccurrenceStatus.done),
      isTrue,
    );
    final entry = (await diaryRepository.watchAll().first).single;
    expect(entry.procedureId, procedure.id);
    expect(entry.medicineId, medicineId);
    expect(entry.kind, DiaryEntryKind.medication);
    expect(entry.petId, petId);
    vm.dispose();
  });

  test(
    'запланированная процедура здоровья остаётся planned без записи дневника',
    () async {
      final petId = await petRepository.create(
        name: 'Рекс',
        breed: '',
        weightGrams: 10000,
        notes: '',
        emoji: '🐶',
      );
      final healthCategory = (await categoryRepository.getAll()).firstWhere(
        (category) => category.isHealth,
      );
      final medicineId = await medicineRepository.create(
        name: 'Вакцина',
        description: '',
      );
      final vm = buildVm(initialPetId: petId);
      await vm.init();
      final ok = await vm.save(
        categoryId: healthCategory.id,
        petId: petId,
        medicineId: medicineId,
        title: 'Вакцинация',
        notes: '',
        scheduleType: ProcedureScheduleType.interval,
        intervalValueRaw: '12',
        intervalUnit: ProcedureIntervalUnit.months,
        intervalAnchor: ProcedureIntervalAnchor.fixed,
        weekdaysMask: 0,
        times: const [ClockTime(10, 0)],
        startDate: const LocalDate(2026, 12, 30),
        endDate: null,
        active: true,
        requiresData: false,
        showOnHome: true,
        notificationBody: 'Пора вакцинировать',
      );
      expect(ok, isTrue);
      final procedure = (await procedureRepository.getAll()).single;
      final occurrences = await occurrenceRepository.forProcedure(procedure.id);
      expect(occurrences, isNotEmpty);
      expect(
        occurrences.every((o) => o.status == ProcedureOccurrenceStatus.planned),
        isTrue,
      );
      expect(await diaryRepository.watchAll().first, isEmpty);
      vm.dispose();
    },
  );

  test(
    'одиночная прошедшая запись здоровья сохраняется в истории с датой записи',
    () async {
      final petId = await petRepository.create(
        name: 'Рекс',
        breed: '',
        weightGrams: 10000,
        notes: '',
        emoji: '🐶',
      );
      final healthCategory = (await categoryRepository.getAll()).firstWhere(
        (category) => category.isHealth,
      );
      final medicineId = await medicineRepository.create(
        name: 'Вакцина',
        description: '',
      );
      final vm = buildVm(initialPetId: petId);
      await vm.init();
      final ok = await vm.save(
        categoryId: healthCategory.id,
        petId: petId,
        medicineId: medicineId,
        title: 'Прививка от бешенства',
        notes: 'клиника',
        scheduleType: ProcedureScheduleType.once,
        intervalValueRaw: '1',
        intervalUnit: null,
        intervalAnchor: null,
        weekdaysMask: 0,
        times: const [ClockTime(10, 30)],
        startDate: const LocalDate(2026, 12, 20),
        endDate: null,
        active: true,
        requiresData: false,
        showOnHome: true,
        notificationBody: 'Пора привить',
        markDoneOnCreate: true,
      );
      expect(ok, isTrue);
      final procedure = (await procedureRepository.getAll()).single;
      expect(procedure.scheduleType, ProcedureScheduleType.once);
      expect(procedure.startDate, const LocalDate(2026, 12, 20));
      expect(await occurrenceRepository.forProcedure(procedure.id), isEmpty);
      final entry = (await diaryRepository.watchAll().first).single;
      expect(entry.procedureId, procedure.id);
      expect(entry.medicineId, medicineId);
      expect(entry.kind, DiaryEntryKind.medication);
      final local = entry.occurredAt.toLocal();
      expect(
        DateTime(local.year, local.month, local.day, local.hour, local.minute),
        DateTime(2026, 12, 20, 10, 30),
      );
      vm.dispose();
    },
  );

  test(
    'одиночная будущая запись здоровья создаёт запланированное вхождение',
    () async {
      final petId = await petRepository.create(
        name: 'Рекс',
        breed: '',
        weightGrams: 10000,
        notes: '',
        emoji: '🐶',
      );
      final healthCategory = (await categoryRepository.getAll()).firstWhere(
        (category) => category.isHealth,
      );
      final vm = buildVm(initialPetId: petId);
      await vm.init();
      final ok = await vm.save(
        categoryId: healthCategory.id,
        petId: petId,
        medicineId: null,
        title: 'Операция',
        notes: '',
        scheduleType: ProcedureScheduleType.once,
        intervalValueRaw: '1',
        intervalUnit: null,
        intervalAnchor: null,
        weekdaysMask: 0,
        times: const [ClockTime(11, 0)],
        startDate: const LocalDate(2027, 1, 5),
        endDate: null,
        active: true,
        requiresData: false,
        showOnHome: true,
        notificationBody: 'Пора на операцию',
      );
      expect(ok, isTrue);
      final procedure = (await procedureRepository.getAll()).single;
      final occurrences = await occurrenceRepository.forProcedure(procedure.id);
      expect(occurrences, hasLength(1));
      expect(occurrences.single.status, ProcedureOccurrenceStatus.planned);
      expect(
        occurrences.single.scheduledAt.toLocal(),
        DateTime(2027, 1, 5, 11),
      );
      expect(await diaryRepository.watchAll().first, isEmpty);
      vm.dispose();
    },
  );
}
