import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
import 'package:petdiary/core/features/notifications/domain/notification.dart';
import 'package:petdiary/core/features/notifications/domain/notification_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/health/logic/health_reminder_scheduler.dart';
import 'package:petdiary/core/media/attachment_service.dart';
import 'package:signals/signals.dart';

/// ViewModel формы записи ветпаспорта.
class HealthFormViewModel {
  HealthFormViewModel({
    required this.repository,
    required this.petRepository,
    required this.notifications,
    required this.scheduler,
    required this.attachments,
    this.recordId,
    this.initialPetId,
  });

  final HealthRecordRepository repository;
  final PetRepository petRepository;
  final NotificationRepository notifications;
  final HealthReminderScheduler scheduler;
  final AttachmentGateway attachments;
  final int? recordId;
  final int? initialPetId;

  final Signal<HealthRecord?> existing = signal(null);
  final Signal<List<Pet>> pets = signal(const []);
  final Signal<bool> loading = signal(false);
  final Signal<bool> saving = signal(false);
  final Signal<bool> titleInvalid = signal(false);
  final Signal<bool> petInvalid = signal(false);
  final Signal<bool> nextBeforePerformed = signal(false);
  final Signal<bool> reminderDaysInvalid = signal(false);
  final Signal<bool> saveFailed = signal(false);

  bool _disposed = false;
  bool get isEditing => recordId != null;

  Future<void> init() async {
    loading.value = true;
    try {
      final loadedPets = await petRepository.getAll();
      if (!_disposed) pets.value = loadedPets;
      if (recordId != null) {
        final record = await repository.findById(recordId!);
        if (!_disposed) existing.value = record;
      }
    } catch (_) {
      if (!_disposed) saveFailed.value = true;
    } finally {
      if (!_disposed) loading.value = false;
    }
  }

  Future<bool> save({
    required int? petId,
    required HealthRecordKind kind,
    required String title,
    required LocalDate performedOn,
    required LocalDate? nextDate,
    required String reminderDaysRaw,
    required String dose,
    required String clinic,
    required String doctor,
    required String notes,
    required String? attachmentPath,
    required String notificationBody,
  }) async {
    if (_disposed || saving.value) return false;
    final trimmed = title.trim();
    titleInvalid.value = trimmed.isEmpty;
    petInvalid.value = petId == null;
    final reminderDays = int.tryParse(reminderDaysRaw.trim());
    reminderDaysInvalid.value =
        reminderDays == null || reminderDays < 0 || reminderDays > 365;
    nextBeforePerformed.value =
        nextDate != null && nextDate.compareTo(performedOn) < 0;
    if (titleInvalid.value ||
        petInvalid.value ||
        reminderDaysInvalid.value ||
        nextBeforePerformed.value) {
      return false;
    }
    saving.value = true;
    saveFailed.value = false;
    try {
      final current = existing.value;
      final HealthRecord saved;
      if (current == null) {
        final id = await repository.create(
          petId: petId!,
          kind: kind,
          title: trimmed,
          performedOn: performedOn,
          nextDate: nextDate,
          dose: dose.trim(),
          clinic: clinic.trim(),
          doctor: doctor.trim(),
          notes: notes.trim(),
          attachmentPath: attachmentPath,
          reminderDaysBefore: reminderDays!,
        );
        final created = await repository.findById(id);
        if (created == null) {
          throw StateError('Health record not found after create');
        }
        saved = created;
        await notifications.addIfAbsent(
          type: AppNotificationType.healthAdded,
          occurredOn: LocalDate.fromDateTime(DateTime.now()),
          dedupeKey: 'health_added_$id',
          payload: {'title': trimmed},
        );
      } else {
        saved = current.copyWith(
          petId: petId!,
          kind: kind,
          title: trimmed,
          performedOn: performedOn,
          nextDate: nextDate,
          clearNextDate: nextDate == null,
          dose: dose.trim(),
          clinic: clinic.trim(),
          doctor: doctor.trim(),
          notes: notes.trim(),
          attachmentPath: attachmentPath,
          clearAttachment: attachmentPath == null,
          reminderDaysBefore: reminderDays,
        );
        await repository.update(saved);
      }
      await scheduler.syncHealthRecord(saved, body: notificationBody);
      if (current != null &&
          current.attachmentPath != attachmentPath &&
          current.attachmentPath != null) {
        try {
          await attachments.delete(current.attachmentPath);
        } catch (_) {
          // Старое вложение удаляется best effort.
        }
      }
      return true;
    } catch (_) {
      saveFailed.value = true;
      return false;
    } finally {
      saving.value = false;
    }
  }

  Future<void> delete() async {
    final id = recordId;
    if (id == null) return;
    final current = existing.value ?? await repository.findById(id);
    await repository.delete(id);
    await scheduler.cancelHealthRecord(id);
    final attachment = current?.attachmentPath;
    if (attachment != null) {
      try {
        await attachments.delete(attachment);
      } catch (_) {
        // Вложение удаляется best effort.
      }
    }
  }

  void dispose() {
    _disposed = true;
  }
}
