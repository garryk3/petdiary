import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/pets/data/pet_repository_impl.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/procedures/data/procedure_category_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_occurrence_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_repository_impl.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_scheduler.dart';
import 'package:petdiary/core/notifications/system_notification_service.dart';

final class _RecordingNotifications extends SystemNotificationService {
  final List<int> dailyIds = [];
  final List<int> weeklyIds = [];
  final List<int> oneShotIds = [];
  final List<int> cancelledIds = [];

  @override
  Future<void> scheduleDaily({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
    required String payload,
  }) async {
    dailyIds.add(id);
  }

  @override
  Future<void> scheduleWeekly({
    required int id,
    required String title,
    required String body,
    required int weekday,
    required int hour,
    required int minute,
    required String payload,
  }) async {
    weeklyIds.add(id);
  }

  @override
  Future<void> scheduleOneShot({
    required int id,
    required String title,
    required String body,
    required DateTime date,
    required int hour,
    required int minute,
    required String payload,
  }) async {
    oneShotIds.add(id);
  }

  @override
  Future<void> cancel(int id) async {
    cancelledIds.add(id);
  }
}

void main() {
  late AppDatabase db;
  late ProcedureCategoryRepository categoryRepo;
  late ProcedureRepository procedureRepo;
  late ProcedureOccurrenceRepository occurrenceRepo;
  late _RecordingNotifications notifications;
  late ProcedureScheduler scheduler;
  late PetRepository petRepository;
  late int petId;
  const clock = LocalDate(2026, 12, 29);

  setUp(() {
    db = AppDatabase(executor: NativeDatabase.memory());
    categoryRepo = ProcedureCategoryRepositoryImpl(
      categories: db.procedureCategoriesDao,
      procedures: db.proceduresDao,
      db: db,
    );
    procedureRepo = ProcedureRepositoryImpl(
      dao: db.proceduresDao,
      occurrences: db.procedureOccurrencesDao,
      db: db,
    );
    occurrenceRepo = ProcedureOccurrenceRepositoryImpl(
      dao: db.procedureOccurrencesDao,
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
    notifications = _RecordingNotifications();
    scheduler = ProcedureScheduler(
      occurrences: occurrenceRepo,
      notifications: notifications,
      clock: () => DateTime(2026, 12, 29, 10),
    );
  });

  tearDown(() => db.close());

  Future<void> ensurePet() async {
    petId = await petRepository.create(
      name: 'Рекс',
      breed: '',
      weightGrams: 10000,
      notes: '',
      emoji: '🐶',
    );
  }

  Future<(int, int)> seed() async {
    final categoryId = await categoryRepo.create(
      name: 'Прогулка',
      iconKey: 'pawPrint',
    );
    return (categoryId, 0);
  }

  test(
    'daily 3 раза в день создаёт 3 вхождения и 3 ежедневных уведомления',
    () async {
      await ensurePet();
      final (categoryId, _) = await seed();
      final id = await procedureRepo.create(
        ProcedureDraft(
          categoryId: categoryId,
          petId: petId,
          title: 'Прогулка',
          scheduleType: ProcedureScheduleType.daily,
          times: const [ClockTime(8, 0), ClockTime(14, 0), ClockTime(20, 0)],
          startDate: clock,
        ),
      );
      final procedure = (await procedureRepo.findById(id))!;
      await scheduler.syncProcedure(
        procedure,
        notificationBody: 'Пора гулять',
        regenerate: true,
      );

      final todayOccurrences = await occurrenceRepo.between(
        DateTime(2026, 12, 29).toUtc(),
        DateTime(2026, 12, 30).toUtc(),
      );
      expect(todayOccurrences, hasLength(3));
      expect(todayOccurrences.every((o) => o.isPlanned), isTrue);
      expect(notifications.dailyIds, hasLength(3));
    },
  );

  test(
    'weekly по дням недели планирует уведомления только для выбранных дней',
    () async {
      await ensurePet();
      final (categoryId, _) = await seed();
      final id = await procedureRepo.create(
        ProcedureDraft(
          categoryId: categoryId,
          petId: petId,
          title: 'Кормление',
          scheduleType: ProcedureScheduleType.weekly,
          weekdaysMask: Procedure.maskOf([1, 3, 5]),
          times: const [ClockTime(9, 0)],
          startDate: clock,
        ),
      );
      final procedure = (await procedureRepo.findById(id))!;
      await scheduler.syncProcedure(
        procedure,
        notificationBody: 'Пора кормить',
        regenerate: true,
      );
      expect(notifications.weeklyIds, hasLength(3));
    },
  );

  test('один тап: выполнено и пропущено меняют статус', () async {
    await ensurePet();
    final (categoryId, _) = await seed();
    final id = await procedureRepo.create(
      ProcedureDraft(
        categoryId: categoryId,
        petId: petId,
        title: 'Прогулка',
        scheduleType: ProcedureScheduleType.daily,
        times: const [ClockTime(8, 0), ClockTime(14, 0)],
        startDate: clock,
      ),
    );
    final procedure = (await procedureRepo.findById(id))!;
    await scheduler.syncProcedure(
      procedure,
      notificationBody: 'Пора гулять',
      regenerate: true,
    );
    final occurrences = await occurrenceRepo.between(
      DateTime(2026, 12, 29).toUtc(),
      DateTime(2026, 12, 30).toUtc(),
    );
    await scheduler.resolveOccurrence(
      procedure: procedure,
      occurrence: occurrences[0],
      status: ProcedureOccurrenceStatus.done,
      notificationBody: 'Пора гулять',
    );
    await scheduler.resolveOccurrence(
      procedure: procedure,
      occurrence: occurrences[1],
      status: ProcedureOccurrenceStatus.skipped,
      notificationBody: 'Пора гулять',
    );
    final updated = await occurrenceRepo.between(
      DateTime(2026, 12, 29).toUtc(),
      DateTime(2026, 12, 30).toUtc(),
    );
    expect(updated[0].status, ProcedureOccurrenceStatus.done);
    expect(updated[0].completedAt, isNotNull);
    expect(updated[1].status, ProcedureOccurrenceStatus.skipped);
  });

  test('интервал от выполнения: следующая дата через 2 месяца', () async {
    await ensurePet();
    final (categoryId, _) = await seed();
    final id = await procedureRepo.create(
      ProcedureDraft(
        categoryId: categoryId,
        petId: petId,
        title: 'Мытьё',
        scheduleType: ProcedureScheduleType.interval,
        intervalValue: 2,
        intervalUnit: ProcedureIntervalUnit.months,
        intervalAnchor: ProcedureIntervalAnchor.completion,
        times: const [ClockTime(12, 0)],
        startDate: clock,
      ),
    );
    final procedure = (await procedureRepo.findById(id))!;
    await scheduler.syncProcedure(
      procedure,
      notificationBody: 'Пора мыть',
      regenerate: true,
    );
    final initial = await occurrenceRepo.forProcedure(id);
    expect(initial, hasLength(1));
    await scheduler.resolveOccurrence(
      procedure: procedure,
      occurrence: initial.single,
      status: ProcedureOccurrenceStatus.done,
      notificationBody: 'Пора мыть',
    );
    final after = await occurrenceRepo.forProcedure(id);
    final planned = after.where((o) => o.isPlanned).toList();
    expect(planned, hasLength(1));
    expect(planned.single.dueDate, const LocalDate(2027, 2, 28));
  });

  test('интервал по календарю: следующая дата от плановой', () async {
    await ensurePet();
    final (categoryId, _) = await seed();
    final id = await procedureRepo.create(
      ProcedureDraft(
        categoryId: categoryId,
        petId: petId,
        title: 'Мытьё',
        scheduleType: ProcedureScheduleType.interval,
        intervalValue: 2,
        intervalUnit: ProcedureIntervalUnit.months,
        intervalAnchor: ProcedureIntervalAnchor.fixed,
        times: const [ClockTime(12, 0)],
        startDate: clock,
      ),
    );
    final procedure = (await procedureRepo.findById(id))!;
    await scheduler.syncProcedure(
      procedure,
      notificationBody: 'Пора мыть',
      regenerate: true,
    );
    final initial = await occurrenceRepo.forProcedure(id);
    expect(initial, hasLength(1));
    await scheduler.resolveOccurrence(
      procedure: procedure,
      occurrence: initial.single,
      status: ProcedureOccurrenceStatus.skipped,
      notificationBody: 'Пора мыть',
    );
    final after = await occurrenceRepo.forProcedure(id);
    final planned = after.where((o) => o.isPlanned).toList();
    expect(planned.single.dueDate, const LocalDate(2027, 2, 28));
  });

  test('категория с процедурами не удаляется', () async {
    await ensurePet();
    final (categoryId, _) = await seed();
    final id = await procedureRepo.create(
      ProcedureDraft(
        categoryId: categoryId,
        petId: petId,
        title: 'Прогулка',
        scheduleType: ProcedureScheduleType.daily,
        times: const [ClockTime(9, 0)],
        startDate: clock,
      ),
    );
    await expectLater(
      categoryRepo.delete(categoryId),
      throwsA(
        isA<ProcedureCategoryInUseException>().having(
          (e) => e.proceduresCount,
          'proceduresCount',
          1,
        ),
      ),
    );
    await procedureRepo.delete(id);
    await categoryRepo.delete(categoryId);
    final remaining = await categoryRepo.getAll();
    expect(remaining.where((c) => c.id == categoryId), isEmpty);
    expect(remaining.every((c) => c.isSystem), isTrue);
  });
}
