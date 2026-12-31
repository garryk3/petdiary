import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/analytics/domain/analytics_trends.dart';
import 'package:petdiary/core/features/analytics/domain/weight_chart_buckets.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_repository.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/weight/domain/weight_entry.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';
import 'package:signals/signals.dart';

/// Период статистики.
enum AnalyticsPeriod { week, month, all }

/// Соотношение текущего веса с ожидаемым (целевым).
enum WeightGoalStatus { unknown, above, normal, below }

/// Ближайшая запланированная процедура.
typedef NearestProcedure = ({DateTime scheduledAt, String title});

/// ViewModel аналитики по активному питомцу.
class AnalyticsViewModel {
  AnalyticsViewModel({
    required this.diaryRepository,
    required this.activePet,
    required this.healthRepository,
    required this.weightRepository,
    required this.feedingRepository,
    required this.occurrenceRepository,
    required this.procedureRepository,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final DiaryEntryRepository diaryRepository;
  final ActivePetController activePet;
  final HealthRecordRepository healthRepository;
  final WeightRepository weightRepository;
  final FeedingRepository feedingRepository;
  final ProcedureOccurrenceRepository occurrenceRepository;
  final ProcedureRepository procedureRepository;
  final DateTime Function() _clock;

  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<List<HealthRecord>> healthRecords = signal(const []);
  final Signal<List<WeightEntry>> weights = signal(const []);
  final Signal<List<FeedingPlan>> feedingPlans = signal(const []);
  final Signal<List<ProcedureOccurrence>> occurrences = signal(const []);
  final Signal<List<Procedure>> procedures = signal(const []);
  final Signal<AnalyticsPeriod> period = signal(AnalyticsPeriod.week);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  StreamSubscription<List<HealthRecord>>? _healthSub;
  StreamSubscription<List<WeightEntry>>? _weightsSub;
  StreamSubscription<List<FeedingPlan>>? _plansSub;
  StreamSubscription<List<ProcedureOccurrence>>? _occurrencesSub;
  StreamSubscription<List<Procedure>>? _proceduresSub;
  int _initialPending = 6;
  bool _disposed = false;

  void init() {
    _entriesSub?.cancel();
    _healthSub?.cancel();
    _weightsSub?.cancel();
    _plansSub?.cancel();
    _occurrencesSub?.cancel();
    _proceduresSub?.cancel();
    activePet.init();
    _initialPending = 6;
    loading.value = true;
    failed.value = false;
    _entriesSub = diaryRepository.watchAll().listen((list) {
      if (_disposed) return;
      entries.value = list;
      _markLoaded();
    }, onError: _onError);
    _healthSub = healthRepository.watchAll().listen((list) {
      if (_disposed) return;
      healthRecords.value = list;
      _markLoaded();
    }, onError: _onError);
    _weightsSub = weightRepository.watchAll().listen((list) {
      if (_disposed) return;
      weights.value = list;
      _markLoaded();
    }, onError: _onError);
    _plansSub = feedingRepository.watchAll().listen((list) {
      if (_disposed) return;
      feedingPlans.value = list;
      _markLoaded();
    }, onError: _onError);
    _occurrencesSub = occurrenceRepository.watchAll().listen((list) {
      if (_disposed) return;
      occurrences.value = list;
      _markLoaded();
    }, onError: _onError);
    _proceduresSub = procedureRepository.watchAll().listen((list) {
      if (_disposed) return;
      procedures.value = list;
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

  int? get activePetId => activePet.activePetId.value;

  Pet? get activePetValue => activePet.activePet;

  LocalDate get today => LocalDate.fromDateTime(_clock());

  DateTime? get _periodStartLocal {
    final now = _clock();
    switch (period.value) {
      case AnalyticsPeriod.week:
        return DateTime(now.year, now.month, now.day - 6);
      case AnalyticsPeriod.month:
        return DateTime(now.year, now.month, now.day - 29);
      case AnalyticsPeriod.all:
        return null;
    }
  }

  List<DiaryEntry> get _activeEntries {
    final id = activePetId;
    if (id == null) return const [];
    return [
      for (final entry in entries.value)
        if (entry.petId == id) entry,
    ];
  }

  List<DiaryEntry> get filteredEntries {
    final start = _periodStartLocal;
    final active = _activeEntries;
    if (start == null) return active;
    return [
      for (final entry in active)
        if (!entry.occurredAt.toLocal().isBefore(start)) entry,
    ];
  }

  /// Число календарных дней в периоде (для средних значений).
  int get periodDays {
    if (period.value == AnalyticsPeriod.week) return 7;
    if (period.value == AnalyticsPeriod.month) return 30;
    final active = _activeEntries;
    if (active.isEmpty) return 1;
    LocalDate? earliest;
    for (final entry in active) {
      final date = LocalDate.fromDateTime(entry.occurredAt.toLocal());
      if (earliest == null || date.compareTo(earliest) < 0) earliest = date;
    }
    final days = earliest!.daysUntil(today) + 1;
    return days < 1 ? 1 : days;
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

  double get avgWalksPerDay => countKind(DiaryEntryKind.walk) / periodDays;

  double? get avgWalkDuration {
    var sum = 0;
    var count = 0;
    for (final entry in filteredEntries) {
      if (entry.kind != DiaryEntryKind.walk) continue;
      final duration = entry.durationMinutes;
      if (duration == null || duration <= 0) continue;
      sum += duration;
      count++;
    }
    if (count == 0) return null;
    return sum / count;
  }

  /// Дни периода, в которых есть записи кормления (опционально — с граммами).
  int _feedingDays({required bool withAmount}) {
    final days = <LocalDate>{};
    for (final entry in filteredEntries) {
      if (entry.kind != DiaryEntryKind.feeding) continue;
      final grams = entry.amountGrams;
      if (withAmount && (grams == null || grams <= 0)) continue;
      days.add(LocalDate.fromDateTime(entry.occurredAt.toLocal()));
    }
    return days.length;
  }

  double? get avgFoodPerDay {
    var sum = 0;
    for (final entry in filteredEntries) {
      if (entry.kind != DiaryEntryKind.feeding) continue;
      final grams = entry.amountGrams;
      if (grams == null || grams <= 0) continue;
      sum += grams;
    }
    final days = _feedingDays(withAmount: true);
    if (days == 0) return null;
    return sum / days;
  }

  double get avgFeedingsPerDay {
    final days = _feedingDays(withAmount: false);
    if (days == 0) return 0;
    return countKind(DiaryEntryKind.feeding) / days;
  }

  int? get bestWeekday {
    final counts = <int, int>{};
    for (final entry in filteredEntries) {
      if (entry.kind != DiaryEntryKind.walk) continue;
      final weekday = entry.occurredAt.toLocal().weekday;
      counts[weekday] = (counts[weekday] ?? 0) + 1;
    }
    if (counts.isEmpty) return null;
    var bestDay = counts.keys.first;
    var bestCount = counts[bestDay]!;
    for (final entry in counts.entries) {
      if (entry.value > bestCount) {
        bestDay = entry.key;
        bestCount = entry.value;
      }
    }
    return bestDay;
  }

  List<WeightEntry> get _activeWeights {
    final id = activePetId;
    if (id == null) return const [];
    final list = [
      for (final entry in weights.value)
        if (entry.petId == id) entry,
    ];
    list.sort((a, b) {
      final byDate = a.measuredOn.compareTo(b.measuredOn);
      return byDate != 0 ? byDate : a.id.compareTo(b.id);
    });
    return list;
  }

  /// Вся история взвешиваний активного питомца (для графика веса).
  List<WeightEntry> get allWeights => _activeWeights;

  List<WeightEntry> get filteredWeights {
    final active = _activeWeights;
    final start = _periodStartLocal;
    if (start == null) return active;
    final startDate = LocalDate.fromDateTime(start);
    return [
      for (final entry in active)
        if (entry.measuredOn.compareTo(startDate) >= 0) entry,
    ];
  }

  /// Данные графика веса с агрегацией по дням/месяцам/годам.
  ///
  /// Для 7/30 дней — взвешивания периода по дням; для «Всё время» — вся
  /// история с корзиной по диапазону. Если в периоде меньше 2 взвешиваний,
  /// но во всей истории их ≥ 2 — не скрываем график, а показываем всю историю.
  WeightChartData get weightChartData {
    final all = _activeWeights;
    final filtered = filteredWeights;
    final allTime = period.value == AnalyticsPeriod.all;
    if (!allTime) {
      if (filtered.length >= 2 || all.length < 2) {
        return buildWeightChartData(
          entries: filtered,
          granularity: WeightChartGranularity.day,
        );
      }
      return buildWeightChartData(
        entries: all,
        granularity: chooseWeightChartGranularity(
          first: all.first.measuredOn,
          last: all.last.measuredOn,
          allTime: true,
        ),
      );
    }
    final granularity = all.isEmpty
        ? WeightChartGranularity.day
        : chooseWeightChartGranularity(
            first: all.first.measuredOn,
            last: all.last.measuredOn,
            allTime: true,
          );
    return buildWeightChartData(entries: all, granularity: granularity);
  }

  /// Показан ли график по всей истории из-за нехватки данных в периоде.
  bool get weightChartUsesFullHistoryFallback {
    if (period.value == AnalyticsPeriod.all) return false;
    return filteredWeights.length < 2 && allWeights.length >= 2;
  }

  bool get weightChartHasEnoughData => weightChartData.measurementCount >= 2;

  /// Динамика суммарного времени прогулок за выбранный период.
  AnalyticsTrendData get walkDurationTrend => buildWalkDurationTrend(
    entries: filteredEntries,
    allTime: period.value == AnalyticsPeriod.all,
  );

  /// Динамика суммарного количества корма за выбранный период.
  AnalyticsTrendData get foodAmountTrend => buildFoodAmountTrend(
    entries: filteredEntries,
    allTime: period.value == AnalyticsPeriod.all,
  );

  int? get latestWeightGrams {
    final active = _activeWeights;
    if (active.isNotEmpty) return active.last.weightGrams;
    final fallback = activePetValue?.weightGrams;
    return fallback != null && fallback > 0 ? fallback : null;
  }

  int? get targetWeightGrams => activePetValue?.targetWeightGrams;

  int? get weightDiffGrams {
    final latest = latestWeightGrams;
    final target = targetWeightGrams;
    if (latest == null || target == null || target <= 0) return null;
    final diff = latest - target;
    return diff == 0 ? null : diff.abs();
  }

  WeightGoalStatus get weightGoalStatus {
    final latest = latestWeightGrams;
    final target = targetWeightGrams;
    if (latest == null || target == null || target <= 0) {
      return WeightGoalStatus.unknown;
    }
    final diff = latest - target;
    final threshold = target * 0.05;
    if (diff > threshold) return WeightGoalStatus.above;
    if (diff < -threshold) return WeightGoalStatus.below;
    return WeightGoalStatus.normal;
  }

  int? get weightDynamicsGrams {
    final list = filteredWeights;
    if (list.length < 2) return null;
    return list.last.weightGrams - list.first.weightGrams;
  }

  List<HealthRecord> get _activeHealthRecords {
    final id = activePetId;
    if (id == null) return const [];
    return [
      for (final record in healthRecords.value)
        if (record.petId == id) record,
    ];
  }

  LocalDate? get nearestVaccination {
    LocalDate? best;
    for (final record in _activeHealthRecords) {
      if (record.kind != HealthRecordKind.vaccination) continue;
      final next = record.nextDate;
      if (next == null || next.compareTo(today) < 0) continue;
      if (best == null || next.compareTo(best) < 0) best = next;
    }
    return best;
  }

  bool _procedureBelongsToActive(Procedure procedure) {
    final id = activePetId;
    if (id == null) return false;
    return procedure.petId == id;
  }

  int get skippedProcedures {
    final byId = {for (final p in procedures.value) p.id: p};
    final start = _periodStartLocal;
    var count = 0;
    for (final occurrence in occurrences.value) {
      if (occurrence.status != ProcedureOccurrenceStatus.skipped) continue;
      final procedure = byId[occurrence.procedureId];
      if (procedure == null || !_procedureBelongsToActive(procedure)) {
        continue;
      }
      if (start != null && occurrence.scheduledAt.toLocal().isBefore(start)) {
        continue;
      }
      count++;
    }
    return count;
  }

  NearestProcedure? get nearestProcedure {
    final byId = {for (final p in procedures.value) p.id: p};
    final now = _clock();
    final todayStart = DateTime(now.year, now.month, now.day);
    NearestProcedure? best;
    for (final occurrence in occurrences.value) {
      if (!occurrence.isPlanned) continue;
      final procedure = byId[occurrence.procedureId];
      if (procedure == null || !_procedureBelongsToActive(procedure)) {
        continue;
      }
      final local = occurrence.scheduledAt.toLocal();
      if (local.isBefore(todayStart)) continue;
      if (best == null || local.isBefore(best.scheduledAt)) {
        best = (scheduledAt: local, title: procedure.title);
      }
    }
    return best;
  }

  int get diaryRegularityPercent {
    final days = <LocalDate>{};
    for (final entry in filteredEntries) {
      days.add(LocalDate.fromDateTime(entry.occurredAt.toLocal()));
    }
    final total = periodDays;
    if (total <= 0) return 0;
    final percent = (days.length * 100 / total).round();
    return percent > 100 ? 100 : percent;
  }

  FeedingPlan? get _activePlan {
    final id = activePetId;
    if (id == null) return null;
    for (final plan in feedingPlans.value) {
      if (plan.petId == id) return plan;
    }
    return null;
  }

  int? get mealsPerDay => _activePlan?.mealsPerDay;

  void setPeriod(AnalyticsPeriod value) => period.value = value;

  void dispose() {
    _disposed = true;
    unawaited(_entriesSub?.cancel());
    unawaited(_healthSub?.cancel());
    unawaited(_weightsSub?.cancel());
    unawaited(_plansSub?.cancel());
    unawaited(_occurrencesSub?.cancel());
    unawaited(_proceduresSub?.cancel());
    _entriesSub = null;
    _healthSub = null;
    _weightsSub = null;
    _plansSub = null;
    _occurrencesSub = null;
    _proceduresSub = null;
  }
}
