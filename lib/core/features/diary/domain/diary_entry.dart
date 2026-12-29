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
    occurredAt: occurredAt ?? this.occurredAt,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
