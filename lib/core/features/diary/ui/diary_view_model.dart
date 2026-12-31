import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/health/domain/medicine.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:signals/signals.dart';

/// ViewModel журнала дневника активного питомца с поиском, фильтрами и
/// пагинацией.
class DiaryViewModel {
  DiaryViewModel({
    required this.repository,
    required this.petRepository,
    required this.medicineRepository,
    required this.activePet,
    this.initialHealthOnly = false,
    DateTime Function()? clock,
  }) : healthOnly = signal(initialHealthOnly),
       _clock = clock ?? DateTime.now;

  static const int pageSize = 20;

  final DiaryEntryRepository repository;
  final PetRepository petRepository;
  final MedicineRepository medicineRepository;
  final ActivePetController activePet;
  final DateTime Function() _clock;

  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<Map<int, Pet>> pets = signal(const {});
  final Signal<Map<int, Medicine>> medicines = signal(const {});
  final Signal<String> query = signal('');
  final Signal<DiaryEntryKind?> filterKind = signal(null);
  final Signal<bool> healthOnly;
  final bool initialHealthOnly;
  final Signal<AppPeriodPreset> datePreset = signal(AppPeriodPreset.all);
  final Signal<AppDateRange?> customRange = signal(null);
  final Signal<int> limit = signal(pageSize);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  StreamSubscription<List<Pet>>? _petsSub;
  StreamSubscription<List<Medicine>>? _medicinesSub;
  void Function()? _activePetEffect;
  bool _disposed = false;

  DateTime get today {
    final now = _clock();
    return DateTime(now.year, now.month, now.day);
  }

  int? get activePetId => activePet.activePetId.value;

  void init() {
    _disposed = false;
    _entriesSub?.cancel();
    _petsSub?.cancel();
    _medicinesSub?.cancel();
    _activePetEffect?.call();
    activePet.init();
    int? lastPet = activePet.activePetId.value;
    _activePetEffect = effect(() {
      final id = activePet.activePetId.value;
      if (id != lastPet) {
        lastPet = id;
        limit.value = pageSize;
      }
    });
    loading.value = true;
    failed.value = false;
    _medicinesSub = medicineRepository.watchAll().listen((list) {
      if (_disposed) return;
      medicines.value = {for (final medicine in list) medicine.id: medicine};
    }, onError: (Object _) {});
    _petsSub = petRepository.watchAll().listen(
      (list) {
        if (_disposed) return;
        pets.value = {for (final pet in list) pet.id: pet};
      },
      onError: (Object _) {
        if (_disposed) return;
        failed.value = true;
        loading.value = false;
      },
    );
    _entriesSub = repository.watchAll().listen(
      (list) {
        if (_disposed) return;
        entries.value = list;
        loading.value = false;
        failed.value = false;
      },
      onError: (Object _) {
        if (_disposed) return;
        failed.value = true;
        loading.value = false;
      },
    );
  }

  bool get hasActiveFilters =>
      query.value.trim().isNotEmpty ||
      filterKind.value != null ||
      healthOnly.value ||
      datePreset.value != AppPeriodPreset.all;

  int get activeFilterCount =>
      (query.value.trim().isNotEmpty ? 1 : 0) +
      (filterKind.value != null ? 1 : 0) +
      (healthOnly.value ? 1 : 0) +
      (datePreset.value != AppPeriodPreset.all ? 1 : 0);

  DateTime? get earliestEntryDate {
    DateTime? earliest;
    final petId = activePetId;
    if (petId == null) return null;
    for (final entry in entries.value) {
      if (entry.petId != petId) continue;
      final local = entry.occurredAt.toLocal();
      final date = DateTime(local.year, local.month, local.day);
      if (earliest == null || date.isBefore(earliest)) earliest = date;
    }
    return earliest;
  }

  AppDateRange? get _activeRange {
    final current = today;
    switch (datePreset.value) {
      case AppPeriodPreset.all:
        return null;
      case AppPeriodPreset.month:
        return AppDateRange(
          start: DateTime(current.year, current.month, 1),
          end: current,
        );
      case AppPeriodPreset.year:
        return AppDateRange(start: DateTime(current.year, 1, 1), end: current);
      case AppPeriodPreset.custom:
        return customRange.value;
    }
  }

  /// Диапазон для поля периода: для «Всё время» — от первой записи до сегодня.
  AppDateRange get displayedRange {
    final active = _activeRange;
    if (active != null) return active;
    final current = today;
    final earliest = earliestEntryDate ?? current;
    return AppDateRange(
      start: earliest.isAfter(current) ? current : earliest,
      end: current,
    );
  }

  bool _matchesDate(DateTime occurredAt) {
    final range = _activeRange;
    if (range == null) return true;
    return range.contains(occurredAt.toLocal());
  }

  /// Все записи активного питомца после фильтров (до пагинации).
  List<DiaryEntry> get filteredEntries {
    final petId = activePetId;
    if (petId == null) return const [];
    final kind = filterKind.value;
    final needle = query.value.trim().toLowerCase();
    final result = [
      for (final entry in entries.value)
        if (entry.petId == petId &&
            (kind == null || entry.kind == kind) &&
            (!healthOnly.value || entry.procedureId != null) &&
            (needle.isEmpty ||
                entry.title.toLowerCase().contains(needle) ||
                entry.notes.toLowerCase().contains(needle)) &&
            _matchesDate(entry.occurredAt))
          entry,
    ];
    result.sort((a, b) {
      final byDate = b.occurredAt.compareTo(a.occurredAt);
      return byDate != 0 ? byDate : b.id.compareTo(a.id);
    });
    return result;
  }

  /// Видимая страница записей (пагинация по 20).
  List<DiaryEntry> get visibleEntries {
    final all = filteredEntries;
    final current = limit.value;
    return all.length <= current ? all : all.sublist(0, current);
  }

  bool get hasMore => filteredEntries.length > limit.value;

  void loadMore() {
    if (!hasMore) return;
    limit.value = limit.value + pageSize;
  }

  void setQuery(String value) {
    query.value = value;
    limit.value = pageSize;
  }

  void setKind(DiaryEntryKind? kind) {
    filterKind.value = kind;
    limit.value = pageSize;
  }

  void setHealthOnly(bool value) {
    healthOnly.value = value;
    limit.value = pageSize;
  }

  void setPeriod(AppPeriodPreset preset, {AppDateRange? range}) {
    datePreset.value = preset;
    if (preset == AppPeriodPreset.custom) {
      final current = today;
      customRange.value =
          range ??
          customRange.value ??
          AppDateRange(
            start: current.subtract(const Duration(days: 29)),
            end: current,
          );
    }
    limit.value = pageSize;
  }

  void resetFilters() {
    query.value = '';
    filterKind.value = null;
    healthOnly.value = false;
    datePreset.value = AppPeriodPreset.all;
    customRange.value = null;
    limit.value = pageSize;
  }

  Future<void> delete(int id) => repository.delete(id);

  void dispose() {
    _disposed = true;
    _activePetEffect?.call();
    _activePetEffect = null;
    unawaited(_entriesSub?.cancel());
    unawaited(_petsSub?.cancel());
    unawaited(_medicinesSub?.cancel());
    _entriesSub = null;
    _petsSub = null;
    _medicinesSub = null;
  }
}
