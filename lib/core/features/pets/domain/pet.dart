import 'package:petdiary/core/domain/local_date.dart';

/// Пол питомца.
enum PetSex { male, female, unknown }

/// Профиль питомца (собаки) и ветеринарные данные владельца.
final class Pet {
  const Pet({
    required this.id,
    required this.name,
    required this.breed,
    required this.birthDate,
    required this.weightGrams,
    required this.notes,
    required this.emoji,
    required this.createdAt,
    required this.updatedAt,
    this.sex = PetSex.unknown,
    this.chipNumber = '',
    this.vetPassportNumber = '',
    this.color = '',
    this.sterilized = false,
    this.allergies = '',
    this.chronicDiseases = '',
    this.feedingNotes = '',
    this.ownerContact = '',
    this.vetContact = '',
    this.birthWeightGrams,
    this.targetWeightGrams,
    this.heightCm,
    this.chestCm,
    this.neckCm,
    this.backLengthCm,
    this.photoPath,
  });

  final int id;
  final String name;
  final String breed;
  final LocalDate? birthDate;
  final int? weightGrams;
  final String notes;
  final String emoji;
  final PetSex sex;
  final String chipNumber;
  final String vetPassportNumber;
  final String color;
  final bool sterilized;
  final String allergies;
  final String chronicDiseases;
  final String feedingNotes;
  final String ownerContact;
  final String vetContact;
  final int? birthWeightGrams;
  final int? targetWeightGrams;
  final int? heightCm;
  final int? chestCm;
  final int? neckCm;
  final int? backLengthCm;
  final String? photoPath;
  final DateTime createdAt;
  final DateTime updatedAt;

  Pet copyWith({
    String? name,
    String? breed,
    LocalDate? birthDate,
    bool clearBirthDate = false,
    int? weightGrams,
    bool clearWeight = false,
    String? notes,
    String? emoji,
    PetSex? sex,
    String? chipNumber,
    String? vetPassportNumber,
    String? color,
    bool? sterilized,
    String? allergies,
    String? chronicDiseases,
    String? feedingNotes,
    String? ownerContact,
    String? vetContact,
    int? birthWeightGrams,
    bool clearBirthWeight = false,
    int? targetWeightGrams,
    bool clearTargetWeight = false,
    int? heightCm,
    bool clearHeight = false,
    int? chestCm,
    bool clearChest = false,
    int? neckCm,
    bool clearNeck = false,
    int? backLengthCm,
    bool clearBackLength = false,
    String? photoPath,
    bool clearPhoto = false,
  }) => Pet(
    id: id,
    name: name ?? this.name,
    breed: breed ?? this.breed,
    birthDate: clearBirthDate ? null : birthDate ?? this.birthDate,
    weightGrams: clearWeight ? null : weightGrams ?? this.weightGrams,
    notes: notes ?? this.notes,
    emoji: emoji ?? this.emoji,
    sex: sex ?? this.sex,
    chipNumber: chipNumber ?? this.chipNumber,
    vetPassportNumber: vetPassportNumber ?? this.vetPassportNumber,
    color: color ?? this.color,
    sterilized: sterilized ?? this.sterilized,
    allergies: allergies ?? this.allergies,
    chronicDiseases: chronicDiseases ?? this.chronicDiseases,
    feedingNotes: feedingNotes ?? this.feedingNotes,
    ownerContact: ownerContact ?? this.ownerContact,
    vetContact: vetContact ?? this.vetContact,
    birthWeightGrams: clearBirthWeight
        ? null
        : birthWeightGrams ?? this.birthWeightGrams,
    targetWeightGrams: clearTargetWeight
        ? null
        : targetWeightGrams ?? this.targetWeightGrams,
    heightCm: clearHeight ? null : heightCm ?? this.heightCm,
    chestCm: clearChest ? null : chestCm ?? this.chestCm,
    neckCm: clearNeck ? null : neckCm ?? this.neckCm,
    backLengthCm: clearBackLength ? null : backLengthCm ?? this.backLengthCm,
    photoPath: clearPhoto ? null : photoPath ?? this.photoPath,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}
