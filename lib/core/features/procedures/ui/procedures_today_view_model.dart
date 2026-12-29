import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_scheduler.dart';
import 'package:signals/signals.dart';

/// Запись «процедура на сегодня» с раскрытыми связями.
final class TodayProcedureItem {
  const TodayProcedureItem({
    required this.occurrence,
    required this.procedure,
    required this.category,
    this.pet,
  });

  final ProcedureOccurrence occurrence;
  final Procedure procedure;
  final ProcedureCategory category;
  final Pet? pet;
}

/// ViewModel блока «Процедуры на сегодня» на Главной.
class ProceduresTodayViewModel {
  ProceduresTodayViewModel({
    required this.occurrenceRepository,
    required this.procedureRepository,
    required this.categoryRepository,
    required this.petRepository,
    required this.scheduler,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final ProcedureOccurrenceRepository occurrenceRepository;
  final ProcedureRepository procedureRepository;
  final ProcedureCategoryRepository categoryRepository;
  final PetRepository petRepository;
  final ProcedureScheduler scheduler;
  final DateTime Function() _clock;

  final Signal<List<ProcedureOccurrence>> occurrences = signal(const []);
  final Signal<Map<int, Procedure>> procedures = signal(const {});
  final Signal<Map<int, ProcedureCategory>> categories = signal(const {});
  final Signal<Map<int, Pet>> pets = signal(const {});
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<ProcedureOccurrence>>? _occurrencesSub;
  StreamSubscription<List<Procedure>>? _proceduresSub;
  StreamSubscription<List<ProcedureCategory>>? _categoriesSub;
  StreamSubscription<List<Pet>>? _petsSub;
  int _initialPending = 4;
  bool _disposed = false;

  void init() {
    _occurrencesSub?.cancel();
    _proceduresSub?.cancel();
    _categoriesSub?.cancel();
    _petsSub?.cancel();
    _initialPending = 4;
    loading.value = true;
    failed.value = false;
    final dayStart = DateTime(
      _clock().year,
      _clock().month,
      _clock().day,
    ).toUtc();
    final dayEnd = DateTime(
      _clock().year,
      _clock().month,
      _clock().day + 1,
    ).toUtc();
    _occurrencesSub = occurrenceRepository
        .watchBetween(dayStart, dayEnd)
        .listen((list) {
          if (_disposed) return;
          occurrences.value = list;
          _markLoaded();
        }, onError: _onError);
    _proceduresSub = procedureRepository.watchAll().listen((list) {
      if (_disposed) return;
      procedures.value = {for (final p in list) p.id: p};
      _markLoaded();
    }, onError: _onError);
    _categoriesSub = categoryRepository.watchAll().listen((list) {
      if (_disposed) return;
      categories.value = {for (final c in list) c.id: c};
      _markLoaded();
    }, onError: _onError);
    _petsSub = petRepository.watchAll().listen((list) {
      if (_disposed) return;
      pets.value = {for (final p in list) p.id: p};
      _markLoaded();
    }, onError: _onError);
  }

  void _markLoaded() {
    if (_initialPending > 0) _initialPending--;
    if (_initialPending <= 0) loading.value = false;
  }

  void _onError(Object _) {
    if (_disposed) return;
    failed.value = true;
    loading.value = false;
  }

  List<TodayProcedureItem> get items {
    final result = <TodayProcedureItem>[];
    for (final occ in occurrences.value) {
      final procedure = procedures.value[occ.procedureId];
      if (procedure == null) continue;
      if (!procedure.active && occ.isPlanned) continue;
      final category = categories.value[procedure.categoryId];
      if (category == null) continue;
      final pet = procedure.petId == null ? null : pets.value[procedure.petId];
      result.add(
        TodayProcedureItem(
          occurrence: occ,
          procedure: procedure,
          category: category,
          pet: pet,
        ),
      );
    }
    result.sort(
      (a, b) => a.occurrence.scheduledAt.compareTo(b.occurrence.scheduledAt),
    );
    return result;
  }

  LocalDate get today => LocalDate.fromDateTime(_clock());

  Future<void> markDone(
    TodayProcedureItem item, {
    String? note,
    required String notificationBody,
  }) => scheduler.resolveOccurrence(
    procedure: item.procedure,
    occurrence: item.occurrence,
    status: ProcedureOccurrenceStatus.done,
    notificationBody: notificationBody,
    note: note,
  );

  Future<void> markSkipped(
    TodayProcedureItem item, {
    required String notificationBody,
  }) => scheduler.resolveOccurrence(
    procedure: item.procedure,
    occurrence: item.occurrence,
    status: ProcedureOccurrenceStatus.skipped,
    notificationBody: notificationBody,
  );

  void dispose() {
    _disposed = true;
    unawaited(_occurrencesSub?.cancel());
    unawaited(_proceduresSub?.cancel());
    unawaited(_categoriesSub?.cancel());
    unawaited(_petsSub?.cancel());
    _occurrencesSub = null;
    _proceduresSub = null;
    _categoriesSub = null;
    _petsSub = null;
  }
}
