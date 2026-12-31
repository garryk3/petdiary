import 'dart:async';

import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_scheduler.dart';
import 'package:signals/signals.dart';

/// ViewModel списка процедур активного питомца.
class ProceduresViewModel {
  ProceduresViewModel({
    required this.repository,
    required this.categoryRepository,
    required this.petRepository,
    required this.activePet,
    required this.scheduler,
  });

  final ProcedureRepository repository;
  final ProcedureCategoryRepository categoryRepository;
  final PetRepository petRepository;
  final ActivePetController activePet;
  final ProcedureScheduler scheduler;

  final Signal<List<Procedure>> procedures = signal(const []);
  final Signal<Map<int, ProcedureCategory>> categories = signal(const {});
  final Signal<Map<int, Pet>> pets = signal(const {});
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<Procedure>>? _proceduresSub;
  StreamSubscription<List<ProcedureCategory>>? _categoriesSub;
  StreamSubscription<List<Pet>>? _petsSub;
  void Function()? _activePetEffect;
  List<Procedure> _allProcedures = const [];
  int _initialPending = 3;
  bool _disposed = false;

  void init() {
    _proceduresSub?.cancel();
    _categoriesSub?.cancel();
    _petsSub?.cancel();
    _activePetEffect?.call();
    activePet.init();
    _initialPending = 3;
    loading.value = true;
    failed.value = false;
    _activePetEffect = effect(() {
      activePet.activePetId.value;
      _refreshFiltered();
    });
    _proceduresSub = repository.watchAll().listen((list) {
      if (_disposed) return;
      _allProcedures = list;
      _refreshFiltered();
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

  void _refreshFiltered() {
    if (_disposed) return;
    final id = activePet.activePetId.value;
    if (id == null) {
      procedures.value = const [];
      return;
    }
    final filtered = [
      for (final procedure in _allProcedures)
        if (procedure.petId == id) procedure,
    ];
    filtered.sort((a, b) {
      if (a.active != b.active) return a.active ? -1 : 1;
      return a.id.compareTo(b.id);
    });
    procedures.value = filtered;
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
    _activePetEffect?.call();
    _activePetEffect = null;
    unawaited(_proceduresSub?.cancel());
    unawaited(_categoriesSub?.cancel());
    unawaited(_petsSub?.cancel());
    _proceduresSub = null;
    _categoriesSub = null;
    _petsSub = null;
  }
}
