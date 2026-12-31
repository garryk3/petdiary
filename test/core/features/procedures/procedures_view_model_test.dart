import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/pets/data/pet_repository_impl.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:petdiary/core/features/procedures/data/procedure_category_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_occurrence_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_repository_impl.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_scheduler.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_view_model.dart';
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
  late ProcedureCategoryRepository categoryRepository;
  late ProcedureRepository procedureRepository;
  late ProcedureOccurrenceRepository occurrenceRepository;
  late ActivePetController activePet;
  late ProceduresViewModel vm;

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
    activePet = ActivePetController(repository: petRepository);
    vm = ProceduresViewModel(
      repository: procedureRepository,
      categoryRepository: categoryRepository,
      petRepository: petRepository,
      activePet: activePet,
      scheduler: ProcedureScheduler(
        occurrences: occurrenceRepository,
        notifications: _NoopNotifications(),
      ),
    );
  });

  tearDown(() async {
    vm.dispose();
    activePet.dispose();
    await db.close();
  });

  test(
    'список процедур привязан к активному питомцу и меняется при переключении',
    () async {
      final petA = await petRepository.create(
        name: 'Рекс',
        breed: '',
        weightGrams: 10000,
        notes: '',
        emoji: '🐶',
      );
      final petB = await petRepository.create(
        name: 'Бим',
        breed: '',
        weightGrams: 8000,
        notes: '',
        emoji: '🐕',
      );
      final categoryId = (await categoryRepository.getAll()).first.id;
      await procedureRepository.create(
        ProcedureDraft(
          categoryId: categoryId,
          petId: petA,
          title: 'Прогулка A',
          scheduleType: ProcedureScheduleType.daily,
          times: const [ClockTime(8, 0)],
          startDate: const LocalDate(2026, 12, 30),
        ),
      );
      await procedureRepository.create(
        ProcedureDraft(
          categoryId: categoryId,
          petId: petB,
          title: 'Прогулка B',
          scheduleType: ProcedureScheduleType.daily,
          times: const [ClockTime(9, 0)],
          startDate: const LocalDate(2026, 12, 30),
        ),
      );
      vm.init();
      await _waitFor(
        () => !vm.loading.value && vm.procedures.value.length == 1,
      );
      expect(vm.procedures.value.single.title, 'Прогулка A');

      activePet.select(petB);
      await _waitFor(
        () =>
            vm.procedures.value.length == 1 &&
            vm.procedures.value.single.title == 'Прогулка B',
      );
      expect(vm.procedures.value.single.petId, petB);
    },
  );
}
