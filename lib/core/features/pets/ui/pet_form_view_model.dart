import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/documents/domain/document_repository.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
import 'package:petdiary/core/features/notifications/domain/notification.dart';
import 'package:petdiary/core/features/notifications/domain/notification_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_scheduler.dart';
import 'package:petdiary/core/media/attachment_service.dart';
import 'package:signals/signals.dart';

/// ViewModel паспорта питомца: профиль, промеры, вес, процедуры.
class PetFormViewModel {
  PetFormViewModel({
    required this.repository,
    required this.notifications,
    required this.attachments,
    this.procedureRepository,
    this.procedureScheduler,
    this.healthRepository,
    this.documentRepository,
    this.petId,
  });

  final PetRepository repository;
  final NotificationRepository notifications;
  final AttachmentGateway attachments;
  final ProcedureRepository? procedureRepository;
  final ProcedureScheduler? procedureScheduler;
  final HealthRecordRepository? healthRepository;
  final DocumentRepository? documentRepository;
  final int? petId;

  final Signal<Pet?> existing = signal(null);
  final Signal<bool> loading = signal(false);
  final Signal<bool> saving = signal(false);
  final Signal<bool> nameInvalid = signal(false);
  final Signal<bool> weightInvalid = signal(false);
  final Signal<bool> birthWeightInvalid = signal(false);
  final Signal<bool> targetWeightInvalid = signal(false);
  final Signal<bool> heightInvalid = signal(false);
  final Signal<bool> chestInvalid = signal(false);
  final Signal<bool> neckInvalid = signal(false);
  final Signal<bool> backLengthInvalid = signal(false);
  final Signal<bool> saveFailed = signal(false);
  bool _disposed = false;
  bool get isEditing => petId != null;

  Future<void> init() async {
    if (petId == null) return;
    loading.value = true;
    try {
      final pet = await repository.findById(petId!);
      if (!_disposed) existing.value = pet;
    } catch (_) {
      if (!_disposed) saveFailed.value = true;
    } finally {
      if (!_disposed) loading.value = false;
    }
  }

  Future<bool> save({
    required String name,
    required String breed,
    required LocalDate? birthDate,
    required String weightRaw,
    required String notes,
    required String emoji,
    PetSex sex = PetSex.unknown,
    String chipNumber = '',
    String vetPassportNumber = '',
    String color = '',
    bool sterilized = false,
    String allergies = '',
    String chronicDiseases = '',
    String feedingNotes = '',
    String ownerContact = '',
    String vetContact = '',
    String birthWeightRaw = '',
    String targetWeightRaw = '',
    String heightRaw = '',
    String chestRaw = '',
    String neckRaw = '',
    String backLengthRaw = '',
    String? photoPath,
  }) async {
    if (_disposed || saving.value) return false;
    final trimmedName = name.trim();
    nameInvalid.value = trimmedName.isEmpty;
    final weightGrams = _parseWeight(weightRaw);
    weightInvalid.value = weightRaw.trim().isNotEmpty && weightGrams == null;
    final birthWeight = _parseWeight(birthWeightRaw);
    birthWeightInvalid.value =
        birthWeightRaw.trim().isNotEmpty && birthWeight == null;
    final targetWeight = _parseWeight(targetWeightRaw);
    targetWeightInvalid.value =
        targetWeightRaw.trim().isNotEmpty && targetWeight == null;
    final height = _parseMeasure(heightRaw);
    heightInvalid.value = heightRaw.trim().isNotEmpty && height == null;
    final chest = _parseMeasure(chestRaw);
    chestInvalid.value = chestRaw.trim().isNotEmpty && chest == null;
    final neck = _parseMeasure(neckRaw);
    neckInvalid.value = neckRaw.trim().isNotEmpty && neck == null;
    final backLength = _parseMeasure(backLengthRaw);
    backLengthInvalid.value =
        backLengthRaw.trim().isNotEmpty && backLength == null;
    if (nameInvalid.value ||
        weightInvalid.value ||
        birthWeightInvalid.value ||
        targetWeightInvalid.value ||
        heightInvalid.value ||
        chestInvalid.value ||
        neckInvalid.value ||
        backLengthInvalid.value) {
      return false;
    }
    saving.value = true;
    saveFailed.value = false;
    try {
      final current = existing.value;
      final effectiveEmoji = emoji.trim().isEmpty ? '🐶' : emoji.trim();
      if (current == null) {
        final id = await repository.create(
          name: trimmedName,
          breed: breed.trim(),
          birthDate: birthDate,
          weightGrams: weightGrams,
          notes: notes.trim(),
          emoji: effectiveEmoji,
          sex: sex,
          chipNumber: chipNumber.trim(),
          vetPassportNumber: vetPassportNumber.trim(),
          color: color.trim(),
          sterilized: sterilized,
          allergies: allergies.trim(),
          chronicDiseases: chronicDiseases.trim(),
          feedingNotes: feedingNotes.trim(),
          ownerContact: ownerContact.trim(),
          vetContact: vetContact.trim(),
          birthWeightGrams: birthWeight,
          targetWeightGrams: targetWeight,
          heightCm: height,
          chestCm: chest,
          neckCm: neck,
          backLengthCm: backLength,
          photoPath: photoPath,
        );
        await notifications.addIfAbsent(
          type: AppNotificationType.petAdded,
          occurredOn: LocalDate.fromDateTime(DateTime.now()),
          dedupeKey: 'pet_added_$id',
          payload: {'name': trimmedName},
        );
      } else {
        await repository.update(
          current.copyWith(
            name: trimmedName,
            breed: breed.trim(),
            birthDate: birthDate,
            clearBirthDate: birthDate == null,
            weightGrams: weightGrams,
            clearWeight: weightGrams == null,
            notes: notes.trim(),
            emoji: effectiveEmoji,
            sex: sex,
            chipNumber: chipNumber.trim(),
            vetPassportNumber: vetPassportNumber.trim(),
            color: color.trim(),
            sterilized: sterilized,
            allergies: allergies.trim(),
            chronicDiseases: chronicDiseases.trim(),
            feedingNotes: feedingNotes.trim(),
            ownerContact: ownerContact.trim(),
            vetContact: vetContact.trim(),
            birthWeightGrams: birthWeight,
            clearBirthWeight: birthWeight == null,
            targetWeightGrams: targetWeight,
            clearTargetWeight: targetWeight == null,
            heightCm: height,
            clearHeight: height == null,
            chestCm: chest,
            clearChest: chest == null,
            neckCm: neck,
            clearNeck: neck == null,
            backLengthCm: backLength,
            clearBackLength: backLength == null,
            photoPath: photoPath,
            clearPhoto: photoPath == null,
          ),
        );
        final oldPhoto = current.photoPath;
        if (oldPhoto != null && oldPhoto != photoPath) {
          try {
            await attachments.delete(oldPhoto);
          } catch (_) {
            // Старое вложение удаляется best effort.
          }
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
    final id = petId;
    if (id == null) return;
    final current = existing.value ?? await repository.findById(id);
    // Вложения каскадно удаляемых записей собираем до удаления питомца.
    final paths = <String>{?current?.photoPath};
    final health = healthRepository;
    if (health != null) {
      try {
        for (final record in await health.getAll()) {
          final path = record.attachmentPath;
          if (record.petId == id && path != null) paths.add(path);
        }
      } catch (_) {
        // Сбор вложений каскада — best effort.
      }
    }
    final documents = documentRepository;
    if (documents != null) {
      try {
        for (final document in await documents.getAll()) {
          final path = document.filePath;
          if (document.petId == id && path != null) paths.add(path);
        }
      } catch (_) {
        // Сбор вложений каскада — best effort.
      }
    }
    final proceduresRepo = procedureRepository;
    final scheduler = procedureScheduler;
    if (proceduresRepo != null && scheduler != null) {
      try {
        for (final procedure in await proceduresRepo.getAll()) {
          if (procedure.petId == id) {
            await scheduler.cancelProcedure(procedure);
          }
        }
      } catch (_) {
        // Отмена уведомлений — best effort; процедуры удалит репозиторий.
      }
    }
    await repository.delete(id);
    for (final path in paths) {
      try {
        await attachments.delete(path);
      } catch (_) {
        // Вложение удаляется best effort.
      }
    }
  }

  static int? _parseWeight(String raw) {
    final text = raw.trim().replaceAll(',', '.');
    if (text.isEmpty) return null;
    final value = double.tryParse(text);
    if (value == null || value <= 0 || value > 500) return null;
    return (value * 1000).round();
  }

  static int? _parseMeasure(String raw) {
    final text = raw.trim().replaceAll(',', '.');
    if (text.isEmpty) return null;
    final value = int.tryParse(text);
    if (value == null || value < 1 || value > 300) return null;
    return value;
  }

  void dispose() {
    _disposed = true;
  }
}
