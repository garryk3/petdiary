import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_schedule_calculator.dart';
import 'package:petdiary/core/notifications/system_notification_service.dart';

/// Генерирует вхождения периодических процедур и синхронизирует уведомления.
class ProcedureScheduler {
  ProcedureScheduler({
    required this.occurrences,
    required this.notifications,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final ProcedureOccurrenceRepository occurrences;
  final SystemNotificationService notifications;
  final DateTime Function() _clock;

  static const int _maxOneShotPerProcedure = 30;
  static const int _horizonDays = 60;

  /// Детерминированный id повторяющегося уведомления процедуры.
  static int repeatNotificationId(
    int procedureId,
    int slotIndex,
    int dayIndex,
  ) => procedureId * 100 + slotIndex * 8 + dayIndex;

  /// id одноразового уведомления конкретного вхождения.
  static int occurrenceNotificationId(int occurrenceId) =>
      1000000 + occurrenceId;

  LocalDate _today() => LocalDate.fromDateTime(_clock());

  DateTime _localDayStartUtc(LocalDate date) =>
      DateTime(date.year, date.month, date.day).toUtc();

  /// Синхронизирует одно расписание: вхождения + системные уведомления.
  ///
  /// [regenerate] = true используется при создании/редактировании/переключении
  /// активности (пересоздаёт будущие planned-вхождения); false — при старте и
  /// возврате в приложение (идемпотентно досоздаёт недостающее).
  Future<void> syncProcedure(
    Procedure procedure, {
    required String notificationBody,
    bool regenerate = false,
  }) async {
    // Процедура без питомца (legacy/осиротевшая) не должна планировать
    // уведомления: экраны показывают только процедуры активного питомца.
    if (procedure.petId == null) return;
    final oldOccurrences = await occurrences.forProcedure(procedure.id);

    if (!procedure.active) {
      await _cancelRepeatIds(procedure.id);
      await _cancelOccurrenceIds(oldOccurrences);
      await occurrences.deletePlannedFrom(
        procedure.id,
        DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      );
      return;
    }

    if (regenerate) {
      await _cancelRepeatIds(procedure.id);
      await _cancelOccurrenceIds(
        oldOccurrences.where((o) => o.isPlanned).toList(),
      );
      await occurrences.deletePlannedFrom(
        procedure.id,
        _localDayStartUtc(_today()),
      );
    }

    await _ensureOccurrences(procedure);
    final pending = await _pendingOccurrences(procedure.id);
    await _scheduleNotifications(procedure, pending, notificationBody);
  }

  /// Перепланирует все процедуры (старт/возврат в приложение).
  Future<void> syncAll(
    List<Procedure> procedures, {
    required String notificationBody,
  }) async {
    for (final procedure in procedures) {
      await syncProcedure(
        procedure,
        notificationBody: notificationBody,
        regenerate: false,
      );
    }
  }

  /// Отмечает вхождение выполненным/пропущенным и обновляет следующие.
  Future<void> resolveOccurrence({
    required Procedure procedure,
    required ProcedureOccurrence occurrence,
    required ProcedureOccurrenceStatus status,
    required String notificationBody,
    String? note,
    int? durationMinutes,
    int? amountGrams,
  }) async {
    await notifications.cancel(occurrenceNotificationId(occurrence.id));
    await occurrences.markStatus(
      occurrence.id,
      status,
      completedAt: _clock().toUtc(),
      note: note,
      durationMinutes: durationMinutes,
      amountGrams: amountGrams,
    );
    if (!procedure.active) return;

    if (procedure.scheduleType == ProcedureScheduleType.interval) {
      await _ensureNextInterval(procedure, occurrence);
      final pending = await _pendingOccurrences(procedure.id);
      await _scheduleNotificationForPending(
        procedure,
        pending,
        notificationBody,
      );
    }
  }

  /// Снимает все уведомления процедуры перед удалением.
  Future<void> cancelProcedure(Procedure procedure) async {
    await _cancelRepeatIds(procedure.id);
    final list = await occurrences.forProcedure(procedure.id);
    await _cancelOccurrenceIds(list);
  }

  Future<void> _ensureOccurrences(Procedure procedure) async {
    if (!procedure.active) return;
    final today = _today();
    final endDate = procedure.endDate;
    if (endDate != null && endDate.compareTo(today) < 0) return;

    if (procedure.scheduleType == ProcedureScheduleType.interval &&
        procedure.intervalAnchor == ProcedureIntervalAnchor.completion) {
      final existing = await occurrences.forProcedure(procedure.id);
      if (existing.any((o) => o.isPlanned)) return;
      LocalDate? latest;
      for (final occ in existing) {
        final resolvedDate = occ.completedAt == null
            ? occ.dueDate
            : LocalDate.fromDateTime(occ.completedAt!.toLocal());
        if (latest == null || resolvedDate.compareTo(latest) > 0) {
          latest = resolvedDate;
        }
      }
      final value = procedure.intervalValue;
      final unit = procedure.intervalUnit;
      if (value == null || value <= 0 || unit == null) return;
      final next = latest == null
          ? procedure.startDate
          : ProcedureScheduleCalculator.addInterval(latest, value, unit);
      if (endDate != null && next.compareTo(endDate) > 0) return;
      await _insertSlots(procedure, next);
      return;
    }

    final windowStart = today.addDays(-7);
    final windowEnd = today.addDays(_horizonDays);
    var dates = ProcedureScheduleCalculator.datesInWindow(
      procedure,
      windowStart,
      windowEnd,
    );
    if (dates.isEmpty) {
      if (procedure.scheduleType == ProcedureScheduleType.interval) {
        final next = ProcedureScheduleCalculator.nextFixedDateAfter(
          procedure,
          today,
          inclusive: true,
        );
        if (next != null) dates = [next];
      } else if (procedure.startDate.compareTo(windowEnd) > 0) {
        final start = procedure.startDate;
        if (endDate == null || start.compareTo(endDate) <= 0) {
          dates = [start];
        }
      }
    }
    for (final date in dates) {
      await _insertSlots(procedure, date);
    }
  }

  Future<void> _ensureNextInterval(
    Procedure procedure,
    ProcedureOccurrence resolved,
  ) async {
    if (!procedure.active) return;
    final pending = await _pendingOccurrences(procedure.id);
    if (pending.isNotEmpty) return;
    final value = procedure.intervalValue;
    final unit = procedure.intervalUnit;
    if (value == null || value <= 0 || unit == null) return;
    final base = procedure.intervalAnchor == ProcedureIntervalAnchor.completion
        ? LocalDate.fromDateTime(_clock())
        : resolved.dueDate;
    final next = ProcedureScheduleCalculator.addInterval(base, value, unit);
    final endDate = procedure.endDate;
    if (endDate != null && next.compareTo(endDate) > 0) return;
    await _insertSlots(procedure, next);
  }

  Future<void> _insertSlots(Procedure procedure, LocalDate date) async {
    final times = [...procedure.times]..sort();
    for (var index = 0; index < times.length; index++) {
      final time = times[index];
      final local = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
      await occurrences.insertIfAbsent(
        procedureId: procedure.id,
        scheduledAt: local.toUtc(),
        dueDate: date,
        slotIndex: index,
      );
    }
  }

  Future<List<ProcedureOccurrence>> _pendingOccurrences(int procedureId) async {
    final now = _clock().toUtc();
    final list = await occurrences.forProcedure(procedureId);
    final pending = [
      for (final occ in list)
        if (occ.isPlanned && occ.scheduledAt.isAfter(now)) occ,
    ];
    pending.sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
    return pending;
  }

  Future<void> _scheduleNotifications(
    Procedure procedure,
    List<ProcedureOccurrence> pending,
    String body,
  ) async {
    final today = _today();
    final endDate = procedure.endDate;
    final repeatsAllowed =
        procedure.scheduleType != ProcedureScheduleType.interval &&
        procedure.scheduleType != ProcedureScheduleType.once &&
        procedure.startDate.compareTo(today) <= 0 &&
        (endDate == null || endDate.compareTo(today) >= 0);

    if (repeatsAllowed) {
      final times = [...procedure.times]..sort();
      if (procedure.scheduleType == ProcedureScheduleType.daily) {
        for (var slot = 0; slot < times.length; slot++) {
          final time = times[slot];
          await notifications.scheduleDaily(
            id: repeatNotificationId(procedure.id, slot, 0),
            title: procedure.title,
            body: body,
            hour: time.hour,
            minute: time.minute,
            payload: 'procedure:${procedure.id}',
          );
        }
      } else if (procedure.scheduleType == ProcedureScheduleType.weekly) {
        for (var slot = 0; slot < times.length; slot++) {
          final time = times[slot];
          for (var day = 1; day <= 7; day++) {
            if (!procedure.isDayEnabled(day)) continue;
            await notifications.scheduleWeekly(
              id: repeatNotificationId(procedure.id, slot, day),
              title: procedure.title,
              body: body,
              weekday: day,
              hour: time.hour,
              minute: time.minute,
              payload: 'procedure:${procedure.id}',
            );
          }
        }
      }
      return;
    }

    await _scheduleNotificationForPending(procedure, pending, body);
  }

  Future<void> _scheduleNotificationForPending(
    Procedure procedure,
    List<ProcedureOccurrence> pending,
    String body,
  ) async {
    final limit = pending.length > _maxOneShotPerProcedure
        ? _maxOneShotPerProcedure
        : pending.length;
    for (var i = 0; i < limit; i++) {
      final occ = pending[i];
      final local = occ.scheduledAt.toLocal();
      await notifications.scheduleOneShot(
        id: occurrenceNotificationId(occ.id),
        title: procedure.title,
        body: body,
        date: DateTime(local.year, local.month, local.day),
        hour: local.hour,
        minute: local.minute,
        payload: 'procedure:${procedure.id}',
      );
    }
  }

  Future<void> _cancelRepeatIds(int procedureId) async {
    for (var slot = 0; slot < Procedure.maxTimesPerDay; slot++) {
      for (var day = 0; day <= 7; day++) {
        await notifications.cancel(
          repeatNotificationId(procedureId, slot, day),
        );
      }
    }
  }

  Future<void> _cancelOccurrenceIds(List<ProcedureOccurrence> list) async {
    for (final occ in list) {
      await notifications.cancel(occurrenceNotificationId(occ.id));
    }
  }
}
