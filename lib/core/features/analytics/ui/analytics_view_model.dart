import 'dart:async';

import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:signals/signals.dart';

/// Период статистики.
enum AnalyticsPeriod { week, month, all }

/// ViewModel аналитики по записям дневника.
class AnalyticsViewModel {
  AnalyticsViewModel({
    required this.diaryRepository,
    required this.petRepository,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final DiaryEntryRepository diaryRepository;
  final PetRepository petRepository;
  final DateTime Function() _clock;

  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<List<Pet>> pets = signal(const []);
  final Signal<AnalyticsPeriod> period = signal(AnalyticsPeriod.week);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  StreamSubscription<List<Pet>>? _petsSub;
  int _initialPending = 2;
  bool _disposed = false;

  void init() {
    _entriesSub?.cancel();
    _petsSub?.cancel();
    _initialPending = 2;
    loading.value = true;
    failed.value = false;
    _petsSub = petRepository.watchAll().listen((list) {
      if (_disposed) return;
      pets.value = list;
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

  List<DiaryEntry> get filteredEntries {
    final selected = period.value;
    if (selected == AnalyticsPeriod.all) return entries.value;
    final now = _clock();
    final days = selected == AnalyticsPeriod.week ? 7 : 30;
    final from = DateTime(now.year, now.month, now.day - (days - 1));
    return [
      for (final entry in entries.value)
        if (!entry.occurredAt.toLocal().isBefore(from)) entry,
    ];
  }

  int countKind(DiaryEntryKind kind) =>
      filteredEntries.where((entry) => entry.kind == kind).length;

  Map<DiaryEntryKind, int> get byKind {
    final result = <DiaryEntryKind, int>{};
    for (final entry in filteredEntries) {
      result[entry.kind] = (result[entry.kind] ?? 0) + 1;
    }
    return result;
  }

  Map<int, int> get byPet {
    final result = <int, int>{};
    for (final entry in filteredEntries) {
      result[entry.petId] = (result[entry.petId] ?? 0) + 1;
    }
    return result;
  }

  void setPeriod(AnalyticsPeriod value) => period.value = value;

  void dispose() {
    _disposed = true;
    unawaited(_entriesSub?.cancel());
    unawaited(_petsSub?.cancel());
    _entriesSub = null;
    _petsSub = null;
  }
}
