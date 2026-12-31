/// Вид записи дневника ухода за питомцем.
enum DiaryEntryKind {
  walk,
  feeding,
  medication,
  vet,
  grooming,
  play,
  training,
  symptom,
  note,
}

/// Запись дневника: что произошло с питомцем и когда.
final class DiaryEntry {
  const DiaryEntry({
    required this.id,
    required this.petId,
    required this.kind,
    required this.title,
    required this.notes,
    required this.durationMinutes,
    this.amountGrams,
    this.medicineId,
    this.procedureId,
    required this.occurredAt,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final int petId;
  final DiaryEntryKind kind;
  final String title;
  final String notes;
  final int? durationMinutes;
  final int? amountGrams;

  /// Лекарство из справочника для записи вида «лекарство».
  final int? medicineId;

  /// Процедура, выполнением которой создана запись (для истории здоровья).
  final int? procedureId;
  final DateTime occurredAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  DiaryEntry copyWith({
    int? petId,
    DiaryEntryKind? kind,
    String? title,
    String? notes,
    int? durationMinutes,
    bool clearDuration = false,
    int? amountGrams,
    bool clearAmount = false,
    int? medicineId,
    bool clearMedicine = false,
    int? procedureId,
    bool clearProcedure = false,
    DateTime? occurredAt,
    DateTime? updatedAt,
  }) => DiaryEntry(
    id: id,
    petId: petId ?? this.petId,
    kind: kind ?? this.kind,
    title: title ?? this.title,
    notes: notes ?? this.notes,
    durationMinutes: clearDuration
        ? null
        : durationMinutes ?? this.durationMinutes,
    amountGrams: clearAmount ? null : amountGrams ?? this.amountGrams,
    medicineId: clearMedicine ? null : medicineId ?? this.medicineId,
    procedureId: clearProcedure ? null : procedureId ?? this.procedureId,
    occurredAt: occurredAt ?? this.occurredAt,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
