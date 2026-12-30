import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:signals/signals.dart';

/// Период истории кормлений.
enum FeedingHistoryPeriod { all, week, month, quarter, custom }

/// ViewModel отдельной страницы истории кормлений активного питомца.
class FeedingHistoryViewModel {
  FeedingHistoryViewModel({
    required this.diaryRepository,
    required this.activePet,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final DiaryEntryRepository diaryRepository;
  final ActivePetController activePet;
  final DateTime Function() _clock;

  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<FeedingHistoryPeriod> period = signal(FeedingHistoryPeriod.all);
  final Signal<LocalDate?> dateFrom = signal(null);
  final Signal<LocalDate?> dateTo = signal(null);
  final Signal<int> limit = signal(pageSize);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  static const int pageSize = 20;

  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  bool _disposed = false;

  LocalDate get today => LocalDate.fromDateTime(_clock());

  void init() {
    _disposed = false;
    _entriesSub?.cancel();
    activePet.init();
    loading.value = true;
    failed.value = false;
    _entriesSub = diaryRepository.watchAll().listen(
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

  int? get selectedPetId => activePet.activePetId.value;

  bool get hasPets => activePet.pets.value.isNotEmpty;

  bool _inPeriod(LocalDate date) {
    final current = today;
    switch (period.value) {
      case FeedingHistoryPeriod.all:
        return true;
      case FeedingHistoryPeriod.week:
        return date.compareTo(current.addDays(-6)) >= 0 &&
            date.compareTo(current) <= 0;
      case FeedingHistoryPeriod.month:
        return date.compareTo(current.addDays(-29)) >= 0 &&
            date.compareTo(current) <= 0;
      case FeedingHistoryPeriod.quarter:
        return date.compareTo(current.addDays(-89)) >= 0 &&
            date.compareTo(current) <= 0;
      case FeedingHistoryPeriod.custom:
        final from = dateFrom.value;
        final to = dateTo.value;
        if (from != null && date.compareTo(from) < 0) return false;
        if (to != null && date.compareTo(to) > 0) return false;
        return true;
    }
  }

  /// Все записи кормления активного питомца за выбранный период (новые сверху).
  List<DiaryEntry> get filteredEntries {
    final id = selectedPetId;
    if (id == null) return const [];
    final result = [
      for (final entry in entries.value)
        if (entry.petId == id &&
            entry.kind == DiaryEntryKind.feeding &&
            _inPeriod(LocalDate.fromDateTime(entry.occurredAt.toLocal())))
          entry,
    ];
    result.sort((a, b) {
      final byDate = b.occurredAt.compareTo(a.occurredAt);
      return byDate != 0 ? byDate : b.id.compareTo(a.id);
    });
    return result;
  }

  /// Видимая страница (пагинация по 20).
  List<DiaryEntry> get visibleEntries {
    final filtered = filteredEntries;
    final currentLimit = limit.value;
    return filtered.length <= currentLimit
        ? filtered
        : filtered.sublist(0, currentLimit);
  }

  bool get hasMore => filteredEntries.length > limit.value;

  /// Сумма грамм за выбранный период.
  int get gramsTotal {
    var sum = 0;
    for (final entry in filteredEntries) {
      sum += entry.amountGrams ?? 0;
    }
    return sum;
  }

  void setPeriod(FeedingHistoryPeriod value) {
    period.value = value;
    if (value == FeedingHistoryPeriod.custom) {
      final current = today;
      dateFrom.value ??= current.addDays(-29);
      dateTo.value ??= current;
    }
    limit.value = pageSize;
  }

  void setDateFrom(LocalDate value) {
    dateFrom.value = value;
    period.value = FeedingHistoryPeriod.custom;
    limit.value = pageSize;
  }

  void setDateTo(LocalDate value) {
    dateTo.value = value;
    period.value = FeedingHistoryPeriod.custom;
    limit.value = pageSize;
  }

  void loadMore() {
    if (!hasMore) return;
    limit.value = limit.value + pageSize;
  }

  void dispose() {
    _disposed = true;
    unawaited(_entriesSub?.cancel());
    _entriesSub = null;
  }
}
