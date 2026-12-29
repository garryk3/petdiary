import 'package:petdiary/core/domain/local_date.dart';

/// Измерение веса питомца.
final class WeightEntry {
  const WeightEntry({
    required this.id,
    required this.petId,
    required this.measuredOn,
    required this.weightGrams,
    required this.note,
    required this.createdAt,
  });

  final int id;
  final int petId;
  final LocalDate measuredOn;
  final int weightGrams;
  final String note;
  final DateTime createdAt;

  WeightEntry copyWith({
    int? petId,
    LocalDate? measuredOn,
    int? weightGrams,
    String? note,
  }) => WeightEntry(
    id: id,
    petId: petId ?? this.petId,
    measuredOn: measuredOn ?? this.measuredOn,
    weightGrams: weightGrams ?? this.weightGrams,
    note: note ?? this.note,
    createdAt: createdAt,
  );
}
