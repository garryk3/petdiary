import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/health/domain/medicine.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/notifications/domain/notification.dart';
import 'package:petdiary/core/features/notifications/domain/notification_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_scheduler.dart';
import 'package:signals/signals.dart';

/// ViewModel формы процедуры (создание/редактирование).
class ProcedureFormViewModel {
  ProcedureFormViewModel({
    required this.repository,
    required this.categoryRepository,
    required this.petRepository,
    required this.notifications,
    required this.scheduler,
    required this.medicineRepository,
    required this.occurrenceRepository,
    required this.diaryRepository,
    this.procedureId,
    this.initialCategoryKey,
    this.initialPetId,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final ProcedureRepository repository;
  final ProcedureCategoryRepository categoryRepository;
  final PetRepository petRepository;
  final NotificationRepository notifications;
  final ProcedureScheduler scheduler;
  final MedicineRepository medicineRepository;
  final ProcedureOccurrenceRepository occurrenceRepository;
  final DiaryEntryRepository diaryRepository;
  final int? procedureId;
  final String? initialCategoryKey;
  final int? initialPetId;
  final DateTime Function() _clock;

  final Signal<Procedure?> existing = signal(null);
  final Signal<List<ProcedureCategory>> categories = signal(const []);
  final Signal<List<Pet>> pets = signal(const []);
  final Signal<List<Medicine>> medicines = signal(const []);
  final Signal<bool> loading = signal(false);
  final Signal<bool> saving = signal(false);
  final Signal<bool> categoryInvalid = signal(false);
  final Signal<bool> medicineInvalid = signal(false);
  final Signal<bool> timesInvalid = signal(false);
  final Signal<bool> weekdaysInvalid = signal(false);
  final Signal<bool> intervalInvalid = signal(false);
  final Signal<bool> endBeforeStart = signal(false);
  final Signal<bool> saveFailed = signal(false);

  StreamSubscription<List<Medicine>>? _medicinesSub;
  bool _disposed = false;
  bool get isEditing => procedureId != null;

  Future<void> init() async {
    loading.value = true;
    saveFailed.value = false;
    _medicinesSub?.cancel();
    _medicinesSub = medicineRepository.watchAll().listen((list) {
      if (_disposed) return;
      medicines.value = list;
    }, onError: (Object _) {});
    try {
      final loadedCategories = await categoryRepository.getAll();
      if (!_disposed) categories.value = loadedCategories;
      final loadedPets = await petRepository.getAll();
      if (!_disposed) pets.value = loadedPets;
      final loadedMedicines = await medicineRepository.getAll();
      if (!_disposed) medicines.value = loadedMedicines;
      if (procedureId != null) {
        final procedure = await repository.findById(procedureId!);
        if (!_disposed) existing.value = procedure;
      }
    } catch (_) {
      if (!_disposed) saveFailed.value = true;
    } finally {
      if (!_disposed) loading.value = false;
    }
  }

  Future<bool> save({
    required int? categoryId,
    required int? petId,
    required int? medicineId,
    HealthProcedureKind? healthKind,
    required String title,
    required String notes,
    required ProcedureScheduleType scheduleType,
    required String intervalValueRaw,
    required ProcedureIntervalUnit? intervalUnit,
    required ProcedureIntervalAnchor? intervalAnchor,
    required int weekdaysMask,
    required List<ClockTime> times,
    required LocalDate startDate,
    required LocalDate? endDate,
    required bool active,
    required bool requiresData,
    required bool showOnHome,
    required String notificationBody,
    bool markDoneOnCreate = false,
  }) async {
    if (_disposed || saving.value) return false;
    ProcedureCategory? category;
    if (categoryId != null) {
      for (final item in categories.value) {
        if (item.id == categoryId) {
          category = item;
          break;
        }
      }
    }
    categoryInvalid.value = category == null;
    final isHealth = category?.isHealth ?? false;
    final resolvedMedicineId = isHealth ? medicineId : null;
    final resolvedHealthKind = isHealth ? healthKind : null;
    medicineInvalid.value =
        resolvedMedicineId != null &&
        !medicines.value.any((medicine) => medicine.id == resolvedMedicineId);
    final sortedTimes = [...times]..sort();
    final uniqueTimes = <ClockTime>[];
    for (final time in sortedTimes) {
      if (!uniqueTimes.contains(time)) uniqueTimes.add(time);
    }
    timesInvalid.value =
        uniqueTimes.isEmpty || uniqueTimes.length > Procedure.maxTimesPerDay;
    weekdaysInvalid.value =
        scheduleType == ProcedureScheduleType.weekly && weekdaysMask == 0;

    int? intervalValue;
    if (scheduleType == ProcedureScheduleType.interval) {
      final parsed = int.tryParse(intervalValueRaw.trim());
      if (parsed == null || parsed < 1 || parsed > 365) {
        intervalInvalid.value = true;
      } else {
        intervalValue = parsed;
        intervalInvalid.value = intervalUnit == null || intervalAnchor == null;
      }
    } else {
      intervalInvalid.value = false;
    }
    final resolvedEndDate = scheduleType == ProcedureScheduleType.once
        ? null
        : endDate;
    endBeforeStart.value =
        resolvedEndDate != null && resolvedEndDate.compareTo(startDate) < 0;

    if (categoryInvalid.value ||
        medicineInvalid.value ||
        timesInvalid.value ||
        weekdaysInvalid.value ||
        intervalInvalid.value ||
        endBeforeStart.value) {
      return false;
    }

    final resolvedTitle = title.trim().isEmpty
        ? category!.name.trim()
        : title.trim();
    final draft = ProcedureDraft(
      categoryId: categoryId!,
      petId: petId,
      medicineId: resolvedMedicineId,
      healthKind: resolvedHealthKind,
      title: resolvedTitle,
      notes: notes.trim(),
      scheduleType: scheduleType,
      intervalValue: intervalValue,
      intervalUnit: scheduleType == ProcedureScheduleType.interval
          ? intervalUnit
          : null,
      intervalAnchor: scheduleType == ProcedureScheduleType.interval
          ? intervalAnchor
          : null,
      weekdaysMask: scheduleType == ProcedureScheduleType.weekly
          ? weekdaysMask
          : 0,
      times: uniqueTimes,
      startDate: startDate,
      endDate: resolvedEndDate,
      active: active,
      requiresData: requiresData,
      showOnHome: showOnHome,
    );

    saving.value = true;
    saveFailed.value = false;
    try {
      if (existing.value == null) {
        final id = await repository.create(draft);
        final created = await repository.findById(id);
        if (created == null) {
          throw StateError('Procedure not found after create');
        }
        await notifications.addIfAbsent(
          type: AppNotificationType.procedureCreated,
          occurredOn: LocalDate.fromDateTime(_clock()),
          dedupeKey: 'procedure_created_$id',
          payload: {'title': resolvedTitle},
        );
        await scheduler.syncProcedure(
          created,
          notificationBody: notificationBody,
          regenerate: true,
        );
        if (markDoneOnCreate && isHealth) {
          await _markDoneOnCreate(
            created,
            category: category!,
            title: resolvedTitle,
            notes: notes.trim(),
            medicineId: resolvedMedicineId,
            startDate: startDate,
            times: uniqueTimes,
            notificationBody: notificationBody,
          );
        }
      } else {
        await repository.update(draft, procedureId!);
        final updated = await repository.findById(procedureId!);
        if (updated == null) {
          throw StateError('Procedure not found after update');
        }
        await scheduler.syncProcedure(
          updated,
          notificationBody: notificationBody,
          regenerate: true,
        );
      }
      return true;
    } catch (_) {
      saveFailed.value = true;
      return false;
    } finally {
      saving.value = false;
    }
  }

  Future<void> _markDoneOnCreate(
    Procedure procedure, {
    required ProcedureCategory category,
    required String title,
    required String notes,
    required int? medicineId,
    required LocalDate startDate,
    required List<ClockTime> times,
    required String notificationBody,
  }) async {
    final now = _clock();
    final today = LocalDate.fromDateTime(now);
    final list = await occurrenceRepository.forProcedure(procedure.id);
    final planned = [
      for (final occurrence in list)
        if (occurrence.isPlanned) occurrence,
    ]..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
    ProcedureOccurrence? target;
    for (final occurrence in planned) {
      if (occurrence.dueDate == today) {
        target = occurrence;
        break;
      }
    }
    if (target == null) {
      for (final occurrence in planned) {
        if (occurrence.dueDate.compareTo(today) > 0) {
          target = occurrence;
          break;
        }
      }
    }
    target ??= planned.isNotEmpty ? planned.last : null;
    if (target != null) {
      await scheduler.resolveOccurrence(
        procedure: procedure,
        occurrence: target,
        status: ProcedureOccurrenceStatus.done,
        notificationBody: notificationBody,
        note: notes,
      );
    }
    final petId = procedure.petId;
    if (petId == null) return;
    final firstTime = times.isEmpty ? const ClockTime(9, 0) : times.first;
    final occurredAt = DateTime(
      startDate.year,
      startDate.month,
      startDate.day,
      firstTime.hour,
      firstTime.minute,
    );
    await diaryRepository.create(
      petId: petId,
      kind: medicineId != null ? DiaryEntryKind.medication : DiaryEntryKind.vet,
      title: title,
      notes: notes,
      medicineId: medicineId,
      procedureId: procedure.id,
      occurredAt: occurredAt,
    );
  }

  Future<void> delete({required String notificationBody}) async {
    final id = procedureId;
    if (id == null) return;
    final current = existing.value ?? await repository.findById(id);
    if (current != null) await scheduler.cancelProcedure(current);
    await repository.delete(id);
  }

  void dispose() {
    _disposed = true;
    unawaited(_medicinesSub?.cancel());
    _medicinesSub = null;
  }
}
