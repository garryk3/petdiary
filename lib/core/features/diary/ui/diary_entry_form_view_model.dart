import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/health/domain/medicine.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/notifications/domain/notification.dart';
import 'package:petdiary/core/features/notifications/domain/notification_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:signals/signals.dart';

/// ViewModel формы записи дневника.
class DiaryEntryFormViewModel {
  DiaryEntryFormViewModel({
    required this.repository,
    required this.petRepository,
    required this.medicineRepository,
    required this.notifications,
    this.entryId,
    this.initialPetId,
  });

  final DiaryEntryRepository repository;
  final PetRepository petRepository;
  final MedicineRepository medicineRepository;
  final NotificationRepository notifications;
  final int? entryId;
  final int? initialPetId;

  final Signal<DiaryEntry?> existing = signal(null);
  final Signal<List<Pet>> pets = signal(const []);
  final Signal<List<Medicine>> medicines = signal(const []);
  final Signal<bool> loading = signal(false);
  final Signal<bool> saving = signal(false);
  final Signal<bool> petInvalid = signal(false);
  final Signal<bool> durationInvalid = signal(false);
  final Signal<bool> amountInvalid = signal(false);
  final Signal<bool> saveFailed = signal(false);

  StreamSubscription<List<Medicine>>? _medicinesSub;
  bool _disposed = false;
  bool get isEditing => entryId != null;

  Future<void> init() async {
    loading.value = true;
    try {
      final loadedPets = await petRepository.getAll();
      if (_disposed) return;
      pets.value = loadedPets;
      final loadedMedicines = await medicineRepository.getAll();
      if (_disposed) return;
      medicines.value = loadedMedicines;
      _medicinesSub?.cancel();
      _medicinesSub = medicineRepository.watchAll().listen((list) {
        if (!_disposed) medicines.value = list;
      }, onError: (Object _) {});
      if (entryId != null) {
        final entry = await _findEntry();
        if (_disposed) return;
        existing.value = entry;
      }
    } catch (_) {
      if (!_disposed) saveFailed.value = true;
    } finally {
      if (!_disposed) loading.value = false;
    }
  }

  Future<DiaryEntry?> _findEntry() async {
    final all = await repository.watchAll().first;
    for (final entry in all) {
      if (entry.id == entryId) return entry;
    }
    return null;
  }

  Future<bool> save({
    required int? petId,
    required DiaryEntryKind kind,
    required String title,
    required String notes,
    required String durationRaw,
    required String amountRaw,
    int? medicineId,
    required DateTime occurredAt,
  }) async {
    if (_disposed || saving.value) return false;
    petInvalid.value = petId == null;
    final showDuration = kind == DiaryEntryKind.walk;
    final showAmount = kind == DiaryEntryKind.feeding;
    final duration = showDuration ? _parseDuration(durationRaw) : null;
    durationInvalid.value =
        showDuration && durationRaw.trim().isNotEmpty && duration == null;
    final amount = showAmount ? _parseGrams(amountRaw) : null;
    amountInvalid.value =
        showAmount && amountRaw.trim().isNotEmpty && amount == null;
    if (petInvalid.value || durationInvalid.value || amountInvalid.value) {
      return false;
    }
    saving.value = true;
    saveFailed.value = false;
    final effectiveMedicineId = kind == DiaryEntryKind.medication
        ? medicineId
        : null;
    try {
      final current = existing.value;
      if (current == null) {
        final id = await repository.create(
          petId: petId!,
          kind: kind,
          title: title,
          notes: notes.trim(),
          durationMinutes: duration,
          amountGrams: amount,
          medicineId: effectiveMedicineId,
          occurredAt: occurredAt,
        );
        await notifications.addIfAbsent(
          type: AppNotificationType.entryAdded,
          occurredOn: LocalDate.fromDateTime(occurredAt.toLocal()),
          dedupeKey: 'entry_added_$id',
          payload: {'title': title},
        );
      } else {
        await repository.update(
          current.copyWith(
            petId: petId!,
            kind: kind,
            title: title,
            notes: notes.trim(),
            durationMinutes: duration,
            clearDuration: duration == null,
            amountGrams: amount,
            clearAmount: amount == null,
            medicineId: effectiveMedicineId,
            clearMedicine: effectiveMedicineId == null,
            occurredAt: occurredAt.toUtc(),
          ),
        );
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
    final id = entryId;
    if (id == null) return;
    await repository.delete(id);
  }

  static int? _parseDuration(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return null;
    final value = int.tryParse(text);
    if (value == null || value <= 0 || value > 1440) return null;
    return value;
  }

  static int? _parseGrams(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return null;
    final value = int.tryParse(text);
    if (value == null || value <= 0 || value > 10000) return null;
    return value;
  }

  void dispose() {
    _disposed = true;
    unawaited(_medicinesSub?.cancel());
    _medicinesSub = null;
  }
}
