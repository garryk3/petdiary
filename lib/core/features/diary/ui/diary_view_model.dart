import 'dart:async';

import 'package:petdiary/core/domain/date_range.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/health/domain/medicine.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:signals/signals.dart';

/// Пресет периода записей дневника (как в AppPeriodField).
enum DiaryDatePreset { all, month, year, custom }

/// ViewModel журнала дневника с поиском и фильтрами.
class DiaryViewModel {
  DiaryViewModel({
    required this.repository,
    required this.petRepository,
    required this.medicineRepository,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final DiaryEntryRepository repository;
  final PetRepository petRepository;
  final MedicineRepository medicineRepository;
  final DateTime Function() _clock;

  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<Map<int, Pet>> pets = signal(const {});
  final Signal<Map<int, Medicine>> medicines = signal(const {});
  final Signal<int?> filterPetId = signal(null);
  final Signal<String> query = signal('');
  final Signal<DiaryEntryKind?> filterKind = signal(null);
  final Signal<DiaryDatePreset> datePreset = signal(DiaryDatePreset.all);
  final Signal<DateRange?> customRange = signal(null);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  bool _filterTouched = false;
  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  StreamSubscription<List<Pet>>? _petsSub;
  StreamSubscription<List<Medicine>>? _medicinesSub;
  bool _disposed = false;

  LocalDate get today => LocalDate.fromDateTime(_clock());

  void init() {
    _disposed = false;
    _entriesSub?.cancel();
    _petsSub?.cancel();
    _medicinesSub?.cancel();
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
        final current = filterPetId.value;
        if (!_filterTouched && list.isNotEmpty) {
          filterPetId.value = list.first.id;
        } else if (current != null && !pets.value.containsKey(current)) {
          filterPetId.value = list.isEmpty ? null : list.first.id;
        }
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
      datePreset.value != DiaryDatePreset.all;

  int get activeFilterCount =>
      (query.value.trim().isNotEmpty ? 1 : 0) +
      (filterKind.value != null ? 1 : 0) +
      (datePreset.value != DiaryDatePreset.all ? 1 : 0);

  LocalDate? get earliestEntryDate {
    LocalDate? earliest;
    for (final entry in entries.value) {
      final date = LocalDate.fromDateTime(entry.occurredAt.toLocal());
      if (earliest == null || date.compareTo(earliest) < 0) earliest = date;
    }
    return earliest;
  }

  DateRange? get _activeRange {
    final current = today;
    switch (datePreset.value) {
      case DiaryDatePreset.all:
        return null;
      case DiaryDatePreset.month:
        return DateRange(
          start: LocalDate(current.year, current.month, 1),
          end: current,
        );
      case DiaryDatePreset.year:
        return DateRange(start: LocalDate(current.year, 1, 1), end: current);
      case DiaryDatePreset.custom:
        return customRange.value;
    }
  }

  /// Диапазон для поля периода: для «Всё время» — от первой записи до сегодня.
  DateRange get displayedRange {
    final active = _activeRange;
    if (active != null) return active;
    final current = today;
    final earliest = earliestEntryDate ?? current;
    return DateRange(
      start: earliest.compareTo(current) > 0 ? current : earliest,
      end: current,
    );
  }

  bool _matchesDate(LocalDate date) {
    final range = _activeRange;
    return range == null || range.contains(date);
  }

  List<DiaryEntry> get visibleEntries {
    final petId = filterPetId.value;
    final kind = filterKind.value;
    final needle = query.value.trim().toLowerCase();
    return [
      for (final entry in entries.value)
        if ((petId == null || entry.petId == petId) &&
            (kind == null || entry.kind == kind) &&
            (needle.isEmpty ||
                entry.title.toLowerCase().contains(needle) ||
                entry.notes.toLowerCase().contains(needle)) &&
            _matchesDate(LocalDate.fromDateTime(entry.occurredAt.toLocal())))
          entry,
    ];
  }

  void setFilter(int? petId) {
    _filterTouched = true;
    filterPetId.value = petId;
  }

  void setQuery(String value) => query.value = value;

  void setKind(DiaryEntryKind? kind) => filterKind.value = kind;

  void setPeriod(DiaryDatePreset preset, {DateRange? range}) {
    datePreset.value = preset;
    if (preset == DiaryDatePreset.custom) {
      final current = today;
      customRange.value =
          range ??
          customRange.value ??
          DateRange(start: current.addDays(-29), end: current);
    }
  }

  void resetFilters() {
    query.value = '';
    filterKind.value = null;
    datePreset.value = DiaryDatePreset.all;
    customRange.value = null;
  }

  Future<void> delete(int id) => repository.delete(id);

  void dispose() {
    _disposed = true;
    unawaited(_entriesSub?.cancel());
    unawaited(_petsSub?.cancel());
    unawaited(_medicinesSub?.cancel());
    _entriesSub = null;
    _petsSub = null;
    _medicinesSub = null;
  }
}
