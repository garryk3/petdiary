import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/documents/domain/document_repository.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
import 'package:petdiary/core/features/notifications/domain/notification.dart';
import 'package:petdiary/core/features/notifications/domain/notification_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/weight/domain/weight_entry.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';
import 'package:petdiary/core/media/attachment_service.dart';
import 'package:signals/signals.dart';

/// ViewModel паспорта питомца: профиль, промеры, вес, процедуры.
class PetFormViewModel {
  PetFormViewModel({
    required this.repository,
    required this.notifications,
    required this.attachments,
    this.weightRepository,
    this.healthRepository,
    this.documentRepository,
    this.petId,
  });

  final PetRepository repository;
  final NotificationRepository notifications;
  final AttachmentGateway attachments;
  final WeightRepository? weightRepository;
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
  final Signal<List<WeightEntry>> weights = signal(const []);
  final Signal<List<HealthRecord>> healthRecords = signal(const []);
  final Signal<bool> weightEntryInvalid = signal(false);

  StreamSubscription<List<WeightEntry>>? _weightsSub;
  StreamSubscription<List<HealthRecord>>? _healthSub;
  bool _disposed = false;
  bool get isEditing => petId != null;

  Future<void> init() async {
    if (petId == null) return;
    loading.value = true;
    try {
      final pet = await repository.findById(petId!);
      if (!_disposed) existing.value = pet;
      final weightsRepo = weightRepository;
      if (weightsRepo != null && !_disposed) {
        _weightsSub?.cancel();
        _weightsSub = weightsRepo.watchAll().listen((list) {
          if (!_disposed) weights.value = list;
        }, onError: (Object _) {});
      }
      final healthRepo = healthRepository;
      if (healthRepo != null && !_disposed) {
        _healthSub?.cancel();
        _healthSub = healthRepo.watchAll().listen((list) {
          if (!_disposed) healthRecords.value = list;
        }, onError: (Object _) {});
      }
    } catch (_) {
      if (!_disposed) saveFailed.value = true;
    } finally {
      if (!_disposed) loading.value = false;
    }
  }

  List<WeightEntry> get weightsForPet {
    final id = petId;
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

  List<HealthRecord> get healthRecordsForPet {
    final id = petId;
    if (id == null) return const [];
    final list = [
      for (final record in healthRecords.value)
        if (record.petId == id) record,
    ];
    list.sort((a, b) => b.performedOn.compareTo(a.performedOn));
    return list;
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

  Future<bool> addWeight({
    required LocalDate measuredOn,
    required String weightRaw,
    required String note,
  }) async {
    final id = petId;
    final repo = weightRepository;
    if (_disposed || id == null || repo == null) return false;
    final grams = _parseWeight(weightRaw);
    weightEntryInvalid.value = grams == null;
    if (grams == null) return false;
    try {
      await repo.create(
        petId: id,
        measuredOn: measuredOn,
        weightGrams: grams,
        note: note.trim(),
      );
      await syncLatestWeight();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> syncLatestWeight() async {
    final id = petId;
    final repo = weightRepository;
    final pet = await repository.findById(id ?? -1);
    if (pet == null || repo == null) return;
    final all = await repo.getAll();
    final list = all.where((e) => e.petId == pet.id).toList();
    if (list.isEmpty) return;
    list.sort((a, b) {
      final byDate = a.measuredOn.compareTo(b.measuredOn);
      return byDate != 0 ? byDate : a.id.compareTo(b.id);
    });
    final latest = list.last;
    if (pet.weightGrams == latest.weightGrams) return;
    await repository.update(pet.copyWith(weightGrams: latest.weightGrams));
    final updated = await repository.findById(pet.id);
    if (!_disposed && updated != null) existing.value = updated;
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
    unawaited(_weightsSub?.cancel());
    unawaited(_healthSub?.cancel());
    _weightsSub = null;
    _healthSub = null;
  }
}
