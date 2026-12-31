import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/daos/procedure_occurrences_dao.dart';
import 'package:petdiary/core/database/daos/procedures_dao.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';

/// Реализация репозитория процедур.
final class ProcedureRepositoryImpl implements ProcedureRepository {
  const ProcedureRepositoryImpl({
    required this.dao,
    required this.occurrences,
    required this.db,
  });

  final ProceduresDao dao;
  final ProcedureOccurrencesDao occurrences;
  final AppDatabase db;

  @override
  Stream<List<Procedure>> watchAll() =>
      dao.watchAll().map((rows) => [for (final row in rows) _map(row)]);

  @override
  Future<List<Procedure>> getAll() async => [
    for (final row in await dao.all()) _map(row),
  ];

  @override
  Future<Procedure?> findById(int id) async {
    final row = await dao.findById(id);
    return row == null ? null : _map(row);
  }

  @override
  Future<int> create(ProcedureDraft draft) {
    final now = db.clock();
    return dao.insertOne(
      ProceduresCompanion.insert(
        categoryId: draft.categoryId,
        petId: Value(draft.petId),
        medicineId: Value(draft.medicineId),
        healthKind: Value(draft.healthKind?.name),
        title: draft.title,
        notes: Value(draft.notes),
        scheduleType: draft.scheduleType.name,
        intervalValue: Value(draft.intervalValue),
        intervalUnit: Value(draft.intervalUnit?.name),
        intervalAnchor: Value(draft.intervalAnchor?.name),
        weekdaysMask: Value(draft.weekdaysMask),
        timesJson: Value(_encodeTimes(draft.times)),
        startDate: draft.startDate,
        endDate: Value(draft.endDate),
        active: Value(draft.active),
        requiresData: Value(draft.requiresData),
        showOnHome: Value(draft.showOnHome),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  @override
  Future<void> update(ProcedureDraft draft, int id) async {
    final existing = await dao.findById(id);
    if (existing == null) return;
    await dao.updateOne(
      ProcedureRow(
        id: id,
        categoryId: draft.categoryId,
        petId: draft.petId,
        medicineId: draft.medicineId,
        healthKind: draft.healthKind?.name,
        title: draft.title,
        notes: draft.notes,
        scheduleType: draft.scheduleType.name,
        intervalValue: draft.intervalValue,
        intervalUnit: draft.intervalUnit?.name,
        intervalAnchor: draft.intervalAnchor?.name,
        weekdaysMask: draft.weekdaysMask,
        timesJson: _encodeTimes(draft.times),
        startDate: draft.startDate,
        endDate: draft.endDate,
        active: draft.active,
        requiresData: draft.requiresData,
        showOnHome: draft.showOnHome,
        createdAt: existing.createdAt,
        updatedAt: db.clock(),
      ),
    );
  }

  @override
  Future<void> setActive(int id, bool active) async {
    final existing = await dao.findById(id);
    if (existing == null) return;
    await dao.updateOne(
      ProcedureRow(
        id: existing.id,
        categoryId: existing.categoryId,
        petId: existing.petId,
        medicineId: existing.medicineId,
        healthKind: existing.healthKind,
        title: existing.title,
        notes: existing.notes,
        scheduleType: existing.scheduleType,
        intervalValue: existing.intervalValue,
        intervalUnit: existing.intervalUnit,
        intervalAnchor: existing.intervalAnchor,
        weekdaysMask: existing.weekdaysMask,
        timesJson: existing.timesJson,
        startDate: existing.startDate,
        endDate: existing.endDate,
        active: active,
        requiresData: existing.requiresData,
        showOnHome: existing.showOnHome,
        createdAt: existing.createdAt,
        updatedAt: db.clock(),
      ),
    );
  }

  @override
  Future<void> delete(int id) => db.transaction(() async {
    await occurrences.deleteForProcedure(id);
    await (db.update(db.diaryEntries)..where((e) => e.procedureId.equals(id)))
        .write(const DiaryEntriesCompanion(procedureId: Value(null)));
    await dao.deleteById(id);
  });

  static String _encodeTimes(List<ClockTime> times) =>
      jsonEncode([for (final time in times) time.formatted]);

  static Procedure _map(ProcedureRow row) => Procedure(
    id: row.id,
    categoryId: row.categoryId,
    petId: row.petId,
    medicineId: row.medicineId,
    healthKind: row.healthKind == null
        ? null
        : HealthProcedureKind.values.firstWhere(
            (value) => value.name == row.healthKind,
            orElse: () => HealthProcedureKind.other,
          ),
    title: row.title,
    notes: row.notes,
    scheduleType: ProcedureScheduleType.values.firstWhere(
      (value) => value.name == row.scheduleType,
      orElse: () => ProcedureScheduleType.daily,
    ),
    intervalValue: row.intervalValue,
    intervalUnit: row.intervalUnit == null
        ? null
        : ProcedureIntervalUnit.values.firstWhere(
            (value) => value.name == row.intervalUnit,
            orElse: () => ProcedureIntervalUnit.days,
          ),
    intervalAnchor: row.intervalAnchor == null
        ? null
        : ProcedureIntervalAnchor.values.firstWhere(
            (value) => value.name == row.intervalAnchor,
            orElse: () => ProcedureIntervalAnchor.fixed,
          ),
    weekdaysMask: row.weekdaysMask,
    times: _decodeTimes(row.timesJson),
    startDate: row.startDate,
    endDate: row.endDate,
    active: row.active,
    requiresData: row.requiresData,
    showOnHome: row.showOnHome,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  static List<ClockTime> _decodeTimes(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        final result = <ClockTime>[];
        for (final item in decoded) {
          if (item is String) {
            final parsed = ClockTime.parse(item);
            if (parsed != null) result.add(parsed);
          }
        }
        result.sort();
        return result;
      }
    } on FormatException {
      // повреждённый JSON не роняет список
    }
    return const [];
  }
}
