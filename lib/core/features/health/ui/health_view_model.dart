import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:signals/signals.dart';

/// Ближайшее вхождение процедуры категории «Здоровье».
final class HealthProcedureItem {
  const HealthProcedureItem({
    required this.procedure,
    required this.occurrence,
    required this.category,
  });

  final Procedure procedure;
  final ProcedureOccurrence occurrence;
  final ProcedureCategory category;
}

/// ViewModel страницы «Здоровье» активного питомца.
class HealthViewModel {
  HealthViewModel({
    required this.occurrenceRepository,
    required this.procedureRepository,
    required this.categoryRepository,
    required this.diaryRepository,
    required this.activePet,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final ProcedureOccurrenceRepository occurrenceRepository;
  final ProcedureRepository procedureRepository;
  final ProcedureCategoryRepository categoryRepository;
  final DiaryEntryRepository diaryRepository;
  final ActivePetController activePet;
  final DateTime Function() _clock;

  final Signal<List<ProcedureOccurrence>> occurrences = signal(const []);
  final Signal<Map<int, Procedure>> procedures = signal(const {});
  final Signal<Map<int, ProcedureCategory>> categories = signal(const {});
  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<ProcedureOccurrence>>? _occurrencesSub;
  StreamSubscription<List<Procedure>>? _proceduresSub;
  StreamSubscription<List<ProcedureCategory>>? _categoriesSub;
  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  int _initialPending = 4;
  bool _disposed = false;

  LocalDate get today => LocalDate.fromDateTime(_clock());

  int? get activePetId => activePet.activePetId.value;

  bool get hasPets => activePet.pets.value.isNotEmpty;

  Pet? get activePetValue => activePet.activePet;

  void init() {
    _disposed = false;
    activePet.init();
    _occurrencesSub?.cancel();
    _proceduresSub?.cancel();
    _categoriesSub?.cancel();
    _entriesSub?.cancel();
    _initialPending = 4;
    loading.value = true;
    failed.value = false;
    final now = _clock();
    final start = DateTime(now.year, now.month, now.day).toUtc();
    _occurrencesSub = occurrenceRepository.watchPlannedFrom(start).listen((
      list,
    ) {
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
    _entriesSub = diaryRepository.watchAll().listen((list) {
      if (_disposed) return;
      entries.value = list;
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

  /// Ближайшие запланированные вхождения процедур категории «Здоровье»
  /// активного питомца; повторяющиеся процедуры показываются один раз —
  /// ближайшим вхождением.
  List<HealthProcedureItem> get upcomingHealthProcedures {
    final id = activePetId;
    if (id == null) return const [];
    final current = today;
    final items = <HealthProcedureItem>[];
    for (final occurrence in occurrences.value) {
      if (!occurrence.isPlanned) continue;
      final procedure = procedures.value[occurrence.procedureId];
      if (procedure == null) continue;
      if (!procedure.active) continue;
      if (procedure.petId != id) continue;
      final category = categories.value[procedure.categoryId];
      if (category == null || !category.isHealth) continue;
      final date = LocalDate.fromDateTime(occurrence.scheduledAt.toLocal());
      if (date.compareTo(current) < 0) continue;
      items.add(
        HealthProcedureItem(
          procedure: procedure,
          occurrence: occurrence,
          category: category,
        ),
      );
    }
    items.sort(
      (a, b) => a.occurrence.scheduledAt.compareTo(b.occurrence.scheduledAt),
    );
    final seen = <int>{};
    return [
      for (final item in items)
        if (seen.add(item.procedure.id)) item,
    ];
  }

  List<DiaryEntry> get _activeEntries {
    final id = activePetId;
    if (id == null) return const [];
    return [
      for (final entry in entries.value)
        if (entry.petId == id) entry,
    ];
  }

  /// Последние записи дневника активного питомца видов «симптом» и «визит».
  List<DiaryEntry> get recentSymptomVetEntries {
    final list = [
      for (final entry in _activeEntries)
        if (entry.kind == DiaryEntryKind.symptom ||
            entry.kind == DiaryEntryKind.vet)
          entry,
    ];
    list.sort((a, b) {
      final byDate = b.occurredAt.compareTo(a.occurredAt);
      return byDate != 0 ? byDate : b.id.compareTo(a.id);
    });
    return list.take(5).toList();
  }

  void dispose() {
    _disposed = true;
    unawaited(_occurrencesSub?.cancel());
    unawaited(_proceduresSub?.cancel());
    unawaited(_categoriesSub?.cancel());
    unawaited(_entriesSub?.cancel());
    _occurrencesSub = null;
    _proceduresSub = null;
    _categoriesSub = null;
    _entriesSub = null;
  }
}
