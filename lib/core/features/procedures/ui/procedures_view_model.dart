import 'dart:async';

import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_scheduler.dart';
import 'package:signals/signals.dart';

/// ViewModel списка процедур.
class ProceduresViewModel {
  ProceduresViewModel({
    required this.repository,
    required this.categoryRepository,
    required this.petRepository,
    required this.scheduler,
  });

  final ProcedureRepository repository;
  final ProcedureCategoryRepository categoryRepository;
  final PetRepository petRepository;
  final ProcedureScheduler scheduler;

  final Signal<List<Procedure>> procedures = signal(const []);
  final Signal<Map<int, ProcedureCategory>> categories = signal(const {});
  final Signal<Map<int, Pet>> pets = signal(const {});
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<Procedure>>? _proceduresSub;
  StreamSubscription<List<ProcedureCategory>>? _categoriesSub;
  StreamSubscription<List<Pet>>? _petsSub;
  int _initialPending = 3;
  bool _disposed = false;

  void init() {
    _proceduresSub?.cancel();
    _categoriesSub?.cancel();
    _petsSub?.cancel();
    _initialPending = 3;
    loading.value = true;
    failed.value = false;
    _proceduresSub = repository.watchAll().listen((list) {
      if (_disposed) return;
      procedures.value = list;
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

  Future<void> toggle(
    Procedure procedure,
    bool active, {
    required String notificationBody,
  }) async {
    if (_disposed) return;
    try {
      await repository.setActive(procedure.id, active);
      final updated = procedure.copyWith(active: active);
      await scheduler.syncProcedure(
        updated,
        notificationBody: notificationBody,
        regenerate: true,
      );
    } on Exception {
      // Состояние обновится из потока.
    }
  }

  Future<void> delete(Procedure procedure) async {
    await scheduler.cancelProcedure(procedure);
    await repository.delete(procedure.id);
  }

  void dispose() {
    _disposed = true;
    unawaited(_proceduresSub?.cancel());
    unawaited(_categoriesSub?.cancel());
    unawaited(_petsSub?.cancel());
    _proceduresSub = null;
    _categoriesSub = null;
    _petsSub = null;
  }
}
