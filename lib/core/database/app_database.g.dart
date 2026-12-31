// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PetsTable extends Pets with TableInfo<$PetsTable, PetRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _breedMeta = const VerificationMeta('breed');
  @override
  late final GeneratedColumn<String> breed = GeneratedColumn<String>(
    'breed',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate?, String> birthDate =
      GeneratedColumn<String>(
        'birth_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<LocalDate?>($PetsTable.$converterbirthDaten);
  static const VerificationMeta _weightGramsMeta = const VerificationMeta(
    'weightGrams',
  );
  @override
  late final GeneratedColumn<int> weightGrams = GeneratedColumn<int>(
    'weight_grams',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _emojiMeta = const VerificationMeta('emoji');
  @override
  late final GeneratedColumn<String> emoji = GeneratedColumn<String>(
    'emoji',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('🐶'),
  );
  static const VerificationMeta _sexMeta = const VerificationMeta('sex');
  @override
  late final GeneratedColumn<String> sex = GeneratedColumn<String>(
    'sex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('unknown'),
  );
  static const VerificationMeta _chipNumberMeta = const VerificationMeta(
    'chipNumber',
  );
  @override
  late final GeneratedColumn<String> chipNumber = GeneratedColumn<String>(
    'chip_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _vetPassportNumberMeta = const VerificationMeta(
    'vetPassportNumber',
  );
  @override
  late final GeneratedColumn<String> vetPassportNumber =
      GeneratedColumn<String>(
        'vet_passport_number',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _sterilizedMeta = const VerificationMeta(
    'sterilized',
  );
  @override
  late final GeneratedColumn<bool> sterilized = GeneratedColumn<bool>(
    'sterilized',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sterilized" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _allergiesMeta = const VerificationMeta(
    'allergies',
  );
  @override
  late final GeneratedColumn<String> allergies = GeneratedColumn<String>(
    'allergies',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _chronicDiseasesMeta = const VerificationMeta(
    'chronicDiseases',
  );
  @override
  late final GeneratedColumn<String> chronicDiseases = GeneratedColumn<String>(
    'chronic_diseases',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _feedingNotesMeta = const VerificationMeta(
    'feedingNotes',
  );
  @override
  late final GeneratedColumn<String> feedingNotes = GeneratedColumn<String>(
    'feeding_notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _ownerContactMeta = const VerificationMeta(
    'ownerContact',
  );
  @override
  late final GeneratedColumn<String> ownerContact = GeneratedColumn<String>(
    'owner_contact',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _vetContactMeta = const VerificationMeta(
    'vetContact',
  );
  @override
  late final GeneratedColumn<String> vetContact = GeneratedColumn<String>(
    'vet_contact',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _birthWeightGramsMeta = const VerificationMeta(
    'birthWeightGrams',
  );
  @override
  late final GeneratedColumn<int> birthWeightGrams = GeneratedColumn<int>(
    'birth_weight_grams',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetWeightGramsMeta = const VerificationMeta(
    'targetWeightGrams',
  );
  @override
  late final GeneratedColumn<int> targetWeightGrams = GeneratedColumn<int>(
    'target_weight_grams',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightCmMeta = const VerificationMeta(
    'heightCm',
  );
  @override
  late final GeneratedColumn<int> heightCm = GeneratedColumn<int>(
    'height_cm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chestCmMeta = const VerificationMeta(
    'chestCm',
  );
  @override
  late final GeneratedColumn<int> chestCm = GeneratedColumn<int>(
    'chest_cm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _neckCmMeta = const VerificationMeta('neckCm');
  @override
  late final GeneratedColumn<int> neckCm = GeneratedColumn<int>(
    'neck_cm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _backLengthCmMeta = const VerificationMeta(
    'backLengthCm',
  );
  @override
  late final GeneratedColumn<int> backLengthCm = GeneratedColumn<int>(
    'back_length_cm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PetsTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PetsTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    breed,
    birthDate,
    weightGrams,
    notes,
    emoji,
    sex,
    chipNumber,
    vetPassportNumber,
    color,
    sterilized,
    allergies,
    chronicDiseases,
    feedingNotes,
    ownerContact,
    vetContact,
    birthWeightGrams,
    targetWeightGrams,
    heightCm,
    chestCm,
    neckCm,
    backLengthCm,
    photoPath,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pets';
  @override
  VerificationContext validateIntegrity(
    Insertable<PetRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('breed')) {
      context.handle(
        _breedMeta,
        breed.isAcceptableOrUnknown(data['breed']!, _breedMeta),
      );
    }
    if (data.containsKey('weight_grams')) {
      context.handle(
        _weightGramsMeta,
        weightGrams.isAcceptableOrUnknown(
          data['weight_grams']!,
          _weightGramsMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('emoji')) {
      context.handle(
        _emojiMeta,
        emoji.isAcceptableOrUnknown(data['emoji']!, _emojiMeta),
      );
    }
    if (data.containsKey('sex')) {
      context.handle(
        _sexMeta,
        sex.isAcceptableOrUnknown(data['sex']!, _sexMeta),
      );
    }
    if (data.containsKey('chip_number')) {
      context.handle(
        _chipNumberMeta,
        chipNumber.isAcceptableOrUnknown(data['chip_number']!, _chipNumberMeta),
      );
    }
    if (data.containsKey('vet_passport_number')) {
      context.handle(
        _vetPassportNumberMeta,
        vetPassportNumber.isAcceptableOrUnknown(
          data['vet_passport_number']!,
          _vetPassportNumberMeta,
        ),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('sterilized')) {
      context.handle(
        _sterilizedMeta,
        sterilized.isAcceptableOrUnknown(data['sterilized']!, _sterilizedMeta),
      );
    }
    if (data.containsKey('allergies')) {
      context.handle(
        _allergiesMeta,
        allergies.isAcceptableOrUnknown(data['allergies']!, _allergiesMeta),
      );
    }
    if (data.containsKey('chronic_diseases')) {
      context.handle(
        _chronicDiseasesMeta,
        chronicDiseases.isAcceptableOrUnknown(
          data['chronic_diseases']!,
          _chronicDiseasesMeta,
        ),
      );
    }
    if (data.containsKey('feeding_notes')) {
      context.handle(
        _feedingNotesMeta,
        feedingNotes.isAcceptableOrUnknown(
          data['feeding_notes']!,
          _feedingNotesMeta,
        ),
      );
    }
    if (data.containsKey('owner_contact')) {
      context.handle(
        _ownerContactMeta,
        ownerContact.isAcceptableOrUnknown(
          data['owner_contact']!,
          _ownerContactMeta,
        ),
      );
    }
    if (data.containsKey('vet_contact')) {
      context.handle(
        _vetContactMeta,
        vetContact.isAcceptableOrUnknown(data['vet_contact']!, _vetContactMeta),
      );
    }
    if (data.containsKey('birth_weight_grams')) {
      context.handle(
        _birthWeightGramsMeta,
        birthWeightGrams.isAcceptableOrUnknown(
          data['birth_weight_grams']!,
          _birthWeightGramsMeta,
        ),
      );
    }
    if (data.containsKey('target_weight_grams')) {
      context.handle(
        _targetWeightGramsMeta,
        targetWeightGrams.isAcceptableOrUnknown(
          data['target_weight_grams']!,
          _targetWeightGramsMeta,
        ),
      );
    }
    if (data.containsKey('height_cm')) {
      context.handle(
        _heightCmMeta,
        heightCm.isAcceptableOrUnknown(data['height_cm']!, _heightCmMeta),
      );
    }
    if (data.containsKey('chest_cm')) {
      context.handle(
        _chestCmMeta,
        chestCm.isAcceptableOrUnknown(data['chest_cm']!, _chestCmMeta),
      );
    }
    if (data.containsKey('neck_cm')) {
      context.handle(
        _neckCmMeta,
        neckCm.isAcceptableOrUnknown(data['neck_cm']!, _neckCmMeta),
      );
    }
    if (data.containsKey('back_length_cm')) {
      context.handle(
        _backLengthCmMeta,
        backLengthCm.isAcceptableOrUnknown(
          data['back_length_cm']!,
          _backLengthCmMeta,
        ),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PetRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PetRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      breed: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}breed'],
      )!,
      birthDate: $PetsTable.$converterbirthDaten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}birth_date'],
        ),
      ),
      weightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weight_grams'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      emoji: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emoji'],
      )!,
      sex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sex'],
      )!,
      chipNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chip_number'],
      )!,
      vetPassportNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vet_passport_number'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      )!,
      sterilized: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sterilized'],
      )!,
      allergies: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergies'],
      )!,
      chronicDiseases: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chronic_diseases'],
      )!,
      feedingNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feeding_notes'],
      )!,
      ownerContact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_contact'],
      )!,
      vetContact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vet_contact'],
      )!,
      birthWeightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}birth_weight_grams'],
      ),
      targetWeightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_weight_grams'],
      ),
      heightCm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}height_cm'],
      ),
      chestCm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chest_cm'],
      ),
      neckCm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}neck_cm'],
      ),
      backLengthCm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}back_length_cm'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      createdAt: $PetsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $PetsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $PetsTable createAlias(String alias) {
    return $PetsTable(attachedDatabase, alias);
  }

  static TypeConverter<LocalDate, String> $converterbirthDate =
      const LocalDateConverter();
  static TypeConverter<LocalDate?, String?> $converterbirthDaten =
      NullAwareTypeConverter.wrap($converterbirthDate);
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcTimestampConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcTimestampConverter();
}

class PetRow extends DataClass implements Insertable<PetRow> {
  final int id;
  final String name;
  final String breed;
  final LocalDate? birthDate;
  final int? weightGrams;
  final String notes;
  final String emoji;
  final String sex;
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
  const PetRow({
    required this.id,
    required this.name,
    required this.breed,
    this.birthDate,
    this.weightGrams,
    required this.notes,
    required this.emoji,
    required this.sex,
    required this.chipNumber,
    required this.vetPassportNumber,
    required this.color,
    required this.sterilized,
    required this.allergies,
    required this.chronicDiseases,
    required this.feedingNotes,
    required this.ownerContact,
    required this.vetContact,
    this.birthWeightGrams,
    this.targetWeightGrams,
    this.heightCm,
    this.chestCm,
    this.neckCm,
    this.backLengthCm,
    this.photoPath,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['breed'] = Variable<String>(breed);
    if (!nullToAbsent || birthDate != null) {
      map['birth_date'] = Variable<String>(
        $PetsTable.$converterbirthDaten.toSql(birthDate),
      );
    }
    if (!nullToAbsent || weightGrams != null) {
      map['weight_grams'] = Variable<int>(weightGrams);
    }
    map['notes'] = Variable<String>(notes);
    map['emoji'] = Variable<String>(emoji);
    map['sex'] = Variable<String>(sex);
    map['chip_number'] = Variable<String>(chipNumber);
    map['vet_passport_number'] = Variable<String>(vetPassportNumber);
    map['color'] = Variable<String>(color);
    map['sterilized'] = Variable<bool>(sterilized);
    map['allergies'] = Variable<String>(allergies);
    map['chronic_diseases'] = Variable<String>(chronicDiseases);
    map['feeding_notes'] = Variable<String>(feedingNotes);
    map['owner_contact'] = Variable<String>(ownerContact);
    map['vet_contact'] = Variable<String>(vetContact);
    if (!nullToAbsent || birthWeightGrams != null) {
      map['birth_weight_grams'] = Variable<int>(birthWeightGrams);
    }
    if (!nullToAbsent || targetWeightGrams != null) {
      map['target_weight_grams'] = Variable<int>(targetWeightGrams);
    }
    if (!nullToAbsent || heightCm != null) {
      map['height_cm'] = Variable<int>(heightCm);
    }
    if (!nullToAbsent || chestCm != null) {
      map['chest_cm'] = Variable<int>(chestCm);
    }
    if (!nullToAbsent || neckCm != null) {
      map['neck_cm'] = Variable<int>(neckCm);
    }
    if (!nullToAbsent || backLengthCm != null) {
      map['back_length_cm'] = Variable<int>(backLengthCm);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    {
      map['created_at'] = Variable<String>(
        $PetsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $PetsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  PetsCompanion toCompanion(bool nullToAbsent) {
    return PetsCompanion(
      id: Value(id),
      name: Value(name),
      breed: Value(breed),
      birthDate: birthDate == null && nullToAbsent
          ? const Value.absent()
          : Value(birthDate),
      weightGrams: weightGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(weightGrams),
      notes: Value(notes),
      emoji: Value(emoji),
      sex: Value(sex),
      chipNumber: Value(chipNumber),
      vetPassportNumber: Value(vetPassportNumber),
      color: Value(color),
      sterilized: Value(sterilized),
      allergies: Value(allergies),
      chronicDiseases: Value(chronicDiseases),
      feedingNotes: Value(feedingNotes),
      ownerContact: Value(ownerContact),
      vetContact: Value(vetContact),
      birthWeightGrams: birthWeightGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(birthWeightGrams),
      targetWeightGrams: targetWeightGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(targetWeightGrams),
      heightCm: heightCm == null && nullToAbsent
          ? const Value.absent()
          : Value(heightCm),
      chestCm: chestCm == null && nullToAbsent
          ? const Value.absent()
          : Value(chestCm),
      neckCm: neckCm == null && nullToAbsent
          ? const Value.absent()
          : Value(neckCm),
      backLengthCm: backLengthCm == null && nullToAbsent
          ? const Value.absent()
          : Value(backLengthCm),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PetRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PetRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      breed: serializer.fromJson<String>(json['breed']),
      birthDate: serializer.fromJson<LocalDate?>(json['birthDate']),
      weightGrams: serializer.fromJson<int?>(json['weightGrams']),
      notes: serializer.fromJson<String>(json['notes']),
      emoji: serializer.fromJson<String>(json['emoji']),
      sex: serializer.fromJson<String>(json['sex']),
      chipNumber: serializer.fromJson<String>(json['chipNumber']),
      vetPassportNumber: serializer.fromJson<String>(json['vetPassportNumber']),
      color: serializer.fromJson<String>(json['color']),
      sterilized: serializer.fromJson<bool>(json['sterilized']),
      allergies: serializer.fromJson<String>(json['allergies']),
      chronicDiseases: serializer.fromJson<String>(json['chronicDiseases']),
      feedingNotes: serializer.fromJson<String>(json['feedingNotes']),
      ownerContact: serializer.fromJson<String>(json['ownerContact']),
      vetContact: serializer.fromJson<String>(json['vetContact']),
      birthWeightGrams: serializer.fromJson<int?>(json['birthWeightGrams']),
      targetWeightGrams: serializer.fromJson<int?>(json['targetWeightGrams']),
      heightCm: serializer.fromJson<int?>(json['heightCm']),
      chestCm: serializer.fromJson<int?>(json['chestCm']),
      neckCm: serializer.fromJson<int?>(json['neckCm']),
      backLengthCm: serializer.fromJson<int?>(json['backLengthCm']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'breed': serializer.toJson<String>(breed),
      'birthDate': serializer.toJson<LocalDate?>(birthDate),
      'weightGrams': serializer.toJson<int?>(weightGrams),
      'notes': serializer.toJson<String>(notes),
      'emoji': serializer.toJson<String>(emoji),
      'sex': serializer.toJson<String>(sex),
      'chipNumber': serializer.toJson<String>(chipNumber),
      'vetPassportNumber': serializer.toJson<String>(vetPassportNumber),
      'color': serializer.toJson<String>(color),
      'sterilized': serializer.toJson<bool>(sterilized),
      'allergies': serializer.toJson<String>(allergies),
      'chronicDiseases': serializer.toJson<String>(chronicDiseases),
      'feedingNotes': serializer.toJson<String>(feedingNotes),
      'ownerContact': serializer.toJson<String>(ownerContact),
      'vetContact': serializer.toJson<String>(vetContact),
      'birthWeightGrams': serializer.toJson<int?>(birthWeightGrams),
      'targetWeightGrams': serializer.toJson<int?>(targetWeightGrams),
      'heightCm': serializer.toJson<int?>(heightCm),
      'chestCm': serializer.toJson<int?>(chestCm),
      'neckCm': serializer.toJson<int?>(neckCm),
      'backLengthCm': serializer.toJson<int?>(backLengthCm),
      'photoPath': serializer.toJson<String?>(photoPath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PetRow copyWith({
    int? id,
    String? name,
    String? breed,
    Value<LocalDate?> birthDate = const Value.absent(),
    Value<int?> weightGrams = const Value.absent(),
    String? notes,
    String? emoji,
    String? sex,
    String? chipNumber,
    String? vetPassportNumber,
    String? color,
    bool? sterilized,
    String? allergies,
    String? chronicDiseases,
    String? feedingNotes,
    String? ownerContact,
    String? vetContact,
    Value<int?> birthWeightGrams = const Value.absent(),
    Value<int?> targetWeightGrams = const Value.absent(),
    Value<int?> heightCm = const Value.absent(),
    Value<int?> chestCm = const Value.absent(),
    Value<int?> neckCm = const Value.absent(),
    Value<int?> backLengthCm = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => PetRow(
    id: id ?? this.id,
    name: name ?? this.name,
    breed: breed ?? this.breed,
    birthDate: birthDate.present ? birthDate.value : this.birthDate,
    weightGrams: weightGrams.present ? weightGrams.value : this.weightGrams,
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
    birthWeightGrams: birthWeightGrams.present
        ? birthWeightGrams.value
        : this.birthWeightGrams,
    targetWeightGrams: targetWeightGrams.present
        ? targetWeightGrams.value
        : this.targetWeightGrams,
    heightCm: heightCm.present ? heightCm.value : this.heightCm,
    chestCm: chestCm.present ? chestCm.value : this.chestCm,
    neckCm: neckCm.present ? neckCm.value : this.neckCm,
    backLengthCm: backLengthCm.present ? backLengthCm.value : this.backLengthCm,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PetRow copyWithCompanion(PetsCompanion data) {
    return PetRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      breed: data.breed.present ? data.breed.value : this.breed,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      weightGrams: data.weightGrams.present
          ? data.weightGrams.value
          : this.weightGrams,
      notes: data.notes.present ? data.notes.value : this.notes,
      emoji: data.emoji.present ? data.emoji.value : this.emoji,
      sex: data.sex.present ? data.sex.value : this.sex,
      chipNumber: data.chipNumber.present
          ? data.chipNumber.value
          : this.chipNumber,
      vetPassportNumber: data.vetPassportNumber.present
          ? data.vetPassportNumber.value
          : this.vetPassportNumber,
      color: data.color.present ? data.color.value : this.color,
      sterilized: data.sterilized.present
          ? data.sterilized.value
          : this.sterilized,
      allergies: data.allergies.present ? data.allergies.value : this.allergies,
      chronicDiseases: data.chronicDiseases.present
          ? data.chronicDiseases.value
          : this.chronicDiseases,
      feedingNotes: data.feedingNotes.present
          ? data.feedingNotes.value
          : this.feedingNotes,
      ownerContact: data.ownerContact.present
          ? data.ownerContact.value
          : this.ownerContact,
      vetContact: data.vetContact.present
          ? data.vetContact.value
          : this.vetContact,
      birthWeightGrams: data.birthWeightGrams.present
          ? data.birthWeightGrams.value
          : this.birthWeightGrams,
      targetWeightGrams: data.targetWeightGrams.present
          ? data.targetWeightGrams.value
          : this.targetWeightGrams,
      heightCm: data.heightCm.present ? data.heightCm.value : this.heightCm,
      chestCm: data.chestCm.present ? data.chestCm.value : this.chestCm,
      neckCm: data.neckCm.present ? data.neckCm.value : this.neckCm,
      backLengthCm: data.backLengthCm.present
          ? data.backLengthCm.value
          : this.backLengthCm,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PetRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('breed: $breed, ')
          ..write('birthDate: $birthDate, ')
          ..write('weightGrams: $weightGrams, ')
          ..write('notes: $notes, ')
          ..write('emoji: $emoji, ')
          ..write('sex: $sex, ')
          ..write('chipNumber: $chipNumber, ')
          ..write('vetPassportNumber: $vetPassportNumber, ')
          ..write('color: $color, ')
          ..write('sterilized: $sterilized, ')
          ..write('allergies: $allergies, ')
          ..write('chronicDiseases: $chronicDiseases, ')
          ..write('feedingNotes: $feedingNotes, ')
          ..write('ownerContact: $ownerContact, ')
          ..write('vetContact: $vetContact, ')
          ..write('birthWeightGrams: $birthWeightGrams, ')
          ..write('targetWeightGrams: $targetWeightGrams, ')
          ..write('heightCm: $heightCm, ')
          ..write('chestCm: $chestCm, ')
          ..write('neckCm: $neckCm, ')
          ..write('backLengthCm: $backLengthCm, ')
          ..write('photoPath: $photoPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    breed,
    birthDate,
    weightGrams,
    notes,
    emoji,
    sex,
    chipNumber,
    vetPassportNumber,
    color,
    sterilized,
    allergies,
    chronicDiseases,
    feedingNotes,
    ownerContact,
    vetContact,
    birthWeightGrams,
    targetWeightGrams,
    heightCm,
    chestCm,
    neckCm,
    backLengthCm,
    photoPath,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PetRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.breed == this.breed &&
          other.birthDate == this.birthDate &&
          other.weightGrams == this.weightGrams &&
          other.notes == this.notes &&
          other.emoji == this.emoji &&
          other.sex == this.sex &&
          other.chipNumber == this.chipNumber &&
          other.vetPassportNumber == this.vetPassportNumber &&
          other.color == this.color &&
          other.sterilized == this.sterilized &&
          other.allergies == this.allergies &&
          other.chronicDiseases == this.chronicDiseases &&
          other.feedingNotes == this.feedingNotes &&
          other.ownerContact == this.ownerContact &&
          other.vetContact == this.vetContact &&
          other.birthWeightGrams == this.birthWeightGrams &&
          other.targetWeightGrams == this.targetWeightGrams &&
          other.heightCm == this.heightCm &&
          other.chestCm == this.chestCm &&
          other.neckCm == this.neckCm &&
          other.backLengthCm == this.backLengthCm &&
          other.photoPath == this.photoPath &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PetsCompanion extends UpdateCompanion<PetRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> breed;
  final Value<LocalDate?> birthDate;
  final Value<int?> weightGrams;
  final Value<String> notes;
  final Value<String> emoji;
  final Value<String> sex;
  final Value<String> chipNumber;
  final Value<String> vetPassportNumber;
  final Value<String> color;
  final Value<bool> sterilized;
  final Value<String> allergies;
  final Value<String> chronicDiseases;
  final Value<String> feedingNotes;
  final Value<String> ownerContact;
  final Value<String> vetContact;
  final Value<int?> birthWeightGrams;
  final Value<int?> targetWeightGrams;
  final Value<int?> heightCm;
  final Value<int?> chestCm;
  final Value<int?> neckCm;
  final Value<int?> backLengthCm;
  final Value<String?> photoPath;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const PetsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.breed = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.weightGrams = const Value.absent(),
    this.notes = const Value.absent(),
    this.emoji = const Value.absent(),
    this.sex = const Value.absent(),
    this.chipNumber = const Value.absent(),
    this.vetPassportNumber = const Value.absent(),
    this.color = const Value.absent(),
    this.sterilized = const Value.absent(),
    this.allergies = const Value.absent(),
    this.chronicDiseases = const Value.absent(),
    this.feedingNotes = const Value.absent(),
    this.ownerContact = const Value.absent(),
    this.vetContact = const Value.absent(),
    this.birthWeightGrams = const Value.absent(),
    this.targetWeightGrams = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.chestCm = const Value.absent(),
    this.neckCm = const Value.absent(),
    this.backLengthCm = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PetsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.breed = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.weightGrams = const Value.absent(),
    this.notes = const Value.absent(),
    this.emoji = const Value.absent(),
    this.sex = const Value.absent(),
    this.chipNumber = const Value.absent(),
    this.vetPassportNumber = const Value.absent(),
    this.color = const Value.absent(),
    this.sterilized = const Value.absent(),
    this.allergies = const Value.absent(),
    this.chronicDiseases = const Value.absent(),
    this.feedingNotes = const Value.absent(),
    this.ownerContact = const Value.absent(),
    this.vetContact = const Value.absent(),
    this.birthWeightGrams = const Value.absent(),
    this.targetWeightGrams = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.chestCm = const Value.absent(),
    this.neckCm = const Value.absent(),
    this.backLengthCm = const Value.absent(),
    this.photoPath = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PetRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? breed,
    Expression<String>? birthDate,
    Expression<int>? weightGrams,
    Expression<String>? notes,
    Expression<String>? emoji,
    Expression<String>? sex,
    Expression<String>? chipNumber,
    Expression<String>? vetPassportNumber,
    Expression<String>? color,
    Expression<bool>? sterilized,
    Expression<String>? allergies,
    Expression<String>? chronicDiseases,
    Expression<String>? feedingNotes,
    Expression<String>? ownerContact,
    Expression<String>? vetContact,
    Expression<int>? birthWeightGrams,
    Expression<int>? targetWeightGrams,
    Expression<int>? heightCm,
    Expression<int>? chestCm,
    Expression<int>? neckCm,
    Expression<int>? backLengthCm,
    Expression<String>? photoPath,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (breed != null) 'breed': breed,
      if (birthDate != null) 'birth_date': birthDate,
      if (weightGrams != null) 'weight_grams': weightGrams,
      if (notes != null) 'notes': notes,
      if (emoji != null) 'emoji': emoji,
      if (sex != null) 'sex': sex,
      if (chipNumber != null) 'chip_number': chipNumber,
      if (vetPassportNumber != null) 'vet_passport_number': vetPassportNumber,
      if (color != null) 'color': color,
      if (sterilized != null) 'sterilized': sterilized,
      if (allergies != null) 'allergies': allergies,
      if (chronicDiseases != null) 'chronic_diseases': chronicDiseases,
      if (feedingNotes != null) 'feeding_notes': feedingNotes,
      if (ownerContact != null) 'owner_contact': ownerContact,
      if (vetContact != null) 'vet_contact': vetContact,
      if (birthWeightGrams != null) 'birth_weight_grams': birthWeightGrams,
      if (targetWeightGrams != null) 'target_weight_grams': targetWeightGrams,
      if (heightCm != null) 'height_cm': heightCm,
      if (chestCm != null) 'chest_cm': chestCm,
      if (neckCm != null) 'neck_cm': neckCm,
      if (backLengthCm != null) 'back_length_cm': backLengthCm,
      if (photoPath != null) 'photo_path': photoPath,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PetsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? breed,
    Value<LocalDate?>? birthDate,
    Value<int?>? weightGrams,
    Value<String>? notes,
    Value<String>? emoji,
    Value<String>? sex,
    Value<String>? chipNumber,
    Value<String>? vetPassportNumber,
    Value<String>? color,
    Value<bool>? sterilized,
    Value<String>? allergies,
    Value<String>? chronicDiseases,
    Value<String>? feedingNotes,
    Value<String>? ownerContact,
    Value<String>? vetContact,
    Value<int?>? birthWeightGrams,
    Value<int?>? targetWeightGrams,
    Value<int?>? heightCm,
    Value<int?>? chestCm,
    Value<int?>? neckCm,
    Value<int?>? backLengthCm,
    Value<String?>? photoPath,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return PetsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      breed: breed ?? this.breed,
      birthDate: birthDate ?? this.birthDate,
      weightGrams: weightGrams ?? this.weightGrams,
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
      birthWeightGrams: birthWeightGrams ?? this.birthWeightGrams,
      targetWeightGrams: targetWeightGrams ?? this.targetWeightGrams,
      heightCm: heightCm ?? this.heightCm,
      chestCm: chestCm ?? this.chestCm,
      neckCm: neckCm ?? this.neckCm,
      backLengthCm: backLengthCm ?? this.backLengthCm,
      photoPath: photoPath ?? this.photoPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (breed.present) {
      map['breed'] = Variable<String>(breed.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<String>(
        $PetsTable.$converterbirthDaten.toSql(birthDate.value),
      );
    }
    if (weightGrams.present) {
      map['weight_grams'] = Variable<int>(weightGrams.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (emoji.present) {
      map['emoji'] = Variable<String>(emoji.value);
    }
    if (sex.present) {
      map['sex'] = Variable<String>(sex.value);
    }
    if (chipNumber.present) {
      map['chip_number'] = Variable<String>(chipNumber.value);
    }
    if (vetPassportNumber.present) {
      map['vet_passport_number'] = Variable<String>(vetPassportNumber.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (sterilized.present) {
      map['sterilized'] = Variable<bool>(sterilized.value);
    }
    if (allergies.present) {
      map['allergies'] = Variable<String>(allergies.value);
    }
    if (chronicDiseases.present) {
      map['chronic_diseases'] = Variable<String>(chronicDiseases.value);
    }
    if (feedingNotes.present) {
      map['feeding_notes'] = Variable<String>(feedingNotes.value);
    }
    if (ownerContact.present) {
      map['owner_contact'] = Variable<String>(ownerContact.value);
    }
    if (vetContact.present) {
      map['vet_contact'] = Variable<String>(vetContact.value);
    }
    if (birthWeightGrams.present) {
      map['birth_weight_grams'] = Variable<int>(birthWeightGrams.value);
    }
    if (targetWeightGrams.present) {
      map['target_weight_grams'] = Variable<int>(targetWeightGrams.value);
    }
    if (heightCm.present) {
      map['height_cm'] = Variable<int>(heightCm.value);
    }
    if (chestCm.present) {
      map['chest_cm'] = Variable<int>(chestCm.value);
    }
    if (neckCm.present) {
      map['neck_cm'] = Variable<int>(neckCm.value);
    }
    if (backLengthCm.present) {
      map['back_length_cm'] = Variable<int>(backLengthCm.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $PetsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $PetsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PetsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('breed: $breed, ')
          ..write('birthDate: $birthDate, ')
          ..write('weightGrams: $weightGrams, ')
          ..write('notes: $notes, ')
          ..write('emoji: $emoji, ')
          ..write('sex: $sex, ')
          ..write('chipNumber: $chipNumber, ')
          ..write('vetPassportNumber: $vetPassportNumber, ')
          ..write('color: $color, ')
          ..write('sterilized: $sterilized, ')
          ..write('allergies: $allergies, ')
          ..write('chronicDiseases: $chronicDiseases, ')
          ..write('feedingNotes: $feedingNotes, ')
          ..write('ownerContact: $ownerContact, ')
          ..write('vetContact: $vetContact, ')
          ..write('birthWeightGrams: $birthWeightGrams, ')
          ..write('targetWeightGrams: $targetWeightGrams, ')
          ..write('heightCm: $heightCm, ')
          ..write('chestCm: $chestCm, ')
          ..write('neckCm: $neckCm, ')
          ..write('backLengthCm: $backLengthCm, ')
          ..write('photoPath: $photoPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DiaryEntriesTable extends DiaryEntries
    with TableInfo<$DiaryEntriesTable, DiaryEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiaryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _petIdMeta = const VerificationMeta('petId');
  @override
  late final GeneratedColumn<int> petId = GeneratedColumn<int>(
    'pet_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pets (id)',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _durationMinutesMeta = const VerificationMeta(
    'durationMinutes',
  );
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
    'duration_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountGramsMeta = const VerificationMeta(
    'amountGrams',
  );
  @override
  late final GeneratedColumn<int> amountGrams = GeneratedColumn<int>(
    'amount_grams',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _medicineIdMeta = const VerificationMeta(
    'medicineId',
  );
  @override
  late final GeneratedColumn<int> medicineId = GeneratedColumn<int>(
    'medicine_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _procedureIdMeta = const VerificationMeta(
    'procedureId',
  );
  @override
  late final GeneratedColumn<int> procedureId = GeneratedColumn<int>(
    'procedure_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> occurredAt =
      GeneratedColumn<String>(
        'occurred_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($DiaryEntriesTable.$converteroccurredAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($DiaryEntriesTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($DiaryEntriesTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    petId,
    kind,
    title,
    notes,
    durationMinutes,
    amountGrams,
    medicineId,
    procedureId,
    occurredAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diary_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DiaryEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pet_id')) {
      context.handle(
        _petIdMeta,
        petId.isAcceptableOrUnknown(data['pet_id']!, _petIdMeta),
      );
    } else if (isInserting) {
      context.missing(_petIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
        _durationMinutesMeta,
        durationMinutes.isAcceptableOrUnknown(
          data['duration_minutes']!,
          _durationMinutesMeta,
        ),
      );
    }
    if (data.containsKey('amount_grams')) {
      context.handle(
        _amountGramsMeta,
        amountGrams.isAcceptableOrUnknown(
          data['amount_grams']!,
          _amountGramsMeta,
        ),
      );
    }
    if (data.containsKey('medicine_id')) {
      context.handle(
        _medicineIdMeta,
        medicineId.isAcceptableOrUnknown(data['medicine_id']!, _medicineIdMeta),
      );
    }
    if (data.containsKey('procedure_id')) {
      context.handle(
        _procedureIdMeta,
        procedureId.isAcceptableOrUnknown(
          data['procedure_id']!,
          _procedureIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DiaryEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiaryEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      petId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pet_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      durationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_minutes'],
      ),
      amountGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_grams'],
      ),
      medicineId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}medicine_id'],
      ),
      procedureId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}procedure_id'],
      ),
      occurredAt: $DiaryEntriesTable.$converteroccurredAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}occurred_at'],
        )!,
      ),
      createdAt: $DiaryEntriesTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $DiaryEntriesTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $DiaryEntriesTable createAlias(String alias) {
    return $DiaryEntriesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converteroccurredAt =
      const UtcTimestampConverter();
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcTimestampConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcTimestampConverter();
}

class DiaryEntryRow extends DataClass implements Insertable<DiaryEntryRow> {
  final int id;
  final int petId;
  final String kind;
  final String title;
  final String notes;
  final int? durationMinutes;
  final int? amountGrams;
  final int? medicineId;
  final int? procedureId;
  final DateTime occurredAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DiaryEntryRow({
    required this.id,
    required this.petId,
    required this.kind,
    required this.title,
    required this.notes,
    this.durationMinutes,
    this.amountGrams,
    this.medicineId,
    this.procedureId,
    required this.occurredAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['pet_id'] = Variable<int>(petId);
    map['kind'] = Variable<String>(kind);
    map['title'] = Variable<String>(title);
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || durationMinutes != null) {
      map['duration_minutes'] = Variable<int>(durationMinutes);
    }
    if (!nullToAbsent || amountGrams != null) {
      map['amount_grams'] = Variable<int>(amountGrams);
    }
    if (!nullToAbsent || medicineId != null) {
      map['medicine_id'] = Variable<int>(medicineId);
    }
    if (!nullToAbsent || procedureId != null) {
      map['procedure_id'] = Variable<int>(procedureId);
    }
    {
      map['occurred_at'] = Variable<String>(
        $DiaryEntriesTable.$converteroccurredAt.toSql(occurredAt),
      );
    }
    {
      map['created_at'] = Variable<String>(
        $DiaryEntriesTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $DiaryEntriesTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  DiaryEntriesCompanion toCompanion(bool nullToAbsent) {
    return DiaryEntriesCompanion(
      id: Value(id),
      petId: Value(petId),
      kind: Value(kind),
      title: Value(title),
      notes: Value(notes),
      durationMinutes: durationMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMinutes),
      amountGrams: amountGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(amountGrams),
      medicineId: medicineId == null && nullToAbsent
          ? const Value.absent()
          : Value(medicineId),
      procedureId: procedureId == null && nullToAbsent
          ? const Value.absent()
          : Value(procedureId),
      occurredAt: Value(occurredAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DiaryEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiaryEntryRow(
      id: serializer.fromJson<int>(json['id']),
      petId: serializer.fromJson<int>(json['petId']),
      kind: serializer.fromJson<String>(json['kind']),
      title: serializer.fromJson<String>(json['title']),
      notes: serializer.fromJson<String>(json['notes']),
      durationMinutes: serializer.fromJson<int?>(json['durationMinutes']),
      amountGrams: serializer.fromJson<int?>(json['amountGrams']),
      medicineId: serializer.fromJson<int?>(json['medicineId']),
      procedureId: serializer.fromJson<int?>(json['procedureId']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'petId': serializer.toJson<int>(petId),
      'kind': serializer.toJson<String>(kind),
      'title': serializer.toJson<String>(title),
      'notes': serializer.toJson<String>(notes),
      'durationMinutes': serializer.toJson<int?>(durationMinutes),
      'amountGrams': serializer.toJson<int?>(amountGrams),
      'medicineId': serializer.toJson<int?>(medicineId),
      'procedureId': serializer.toJson<int?>(procedureId),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DiaryEntryRow copyWith({
    int? id,
    int? petId,
    String? kind,
    String? title,
    String? notes,
    Value<int?> durationMinutes = const Value.absent(),
    Value<int?> amountGrams = const Value.absent(),
    Value<int?> medicineId = const Value.absent(),
    Value<int?> procedureId = const Value.absent(),
    DateTime? occurredAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DiaryEntryRow(
    id: id ?? this.id,
    petId: petId ?? this.petId,
    kind: kind ?? this.kind,
    title: title ?? this.title,
    notes: notes ?? this.notes,
    durationMinutes: durationMinutes.present
        ? durationMinutes.value
        : this.durationMinutes,
    amountGrams: amountGrams.present ? amountGrams.value : this.amountGrams,
    medicineId: medicineId.present ? medicineId.value : this.medicineId,
    procedureId: procedureId.present ? procedureId.value : this.procedureId,
    occurredAt: occurredAt ?? this.occurredAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DiaryEntryRow copyWithCompanion(DiaryEntriesCompanion data) {
    return DiaryEntryRow(
      id: data.id.present ? data.id.value : this.id,
      petId: data.petId.present ? data.petId.value : this.petId,
      kind: data.kind.present ? data.kind.value : this.kind,
      title: data.title.present ? data.title.value : this.title,
      notes: data.notes.present ? data.notes.value : this.notes,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      amountGrams: data.amountGrams.present
          ? data.amountGrams.value
          : this.amountGrams,
      medicineId: data.medicineId.present
          ? data.medicineId.value
          : this.medicineId,
      procedureId: data.procedureId.present
          ? data.procedureId.value
          : this.procedureId,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiaryEntryRow(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('notes: $notes, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('amountGrams: $amountGrams, ')
          ..write('medicineId: $medicineId, ')
          ..write('procedureId: $procedureId, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    petId,
    kind,
    title,
    notes,
    durationMinutes,
    amountGrams,
    medicineId,
    procedureId,
    occurredAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiaryEntryRow &&
          other.id == this.id &&
          other.petId == this.petId &&
          other.kind == this.kind &&
          other.title == this.title &&
          other.notes == this.notes &&
          other.durationMinutes == this.durationMinutes &&
          other.amountGrams == this.amountGrams &&
          other.medicineId == this.medicineId &&
          other.procedureId == this.procedureId &&
          other.occurredAt == this.occurredAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DiaryEntriesCompanion extends UpdateCompanion<DiaryEntryRow> {
  final Value<int> id;
  final Value<int> petId;
  final Value<String> kind;
  final Value<String> title;
  final Value<String> notes;
  final Value<int?> durationMinutes;
  final Value<int?> amountGrams;
  final Value<int?> medicineId;
  final Value<int?> procedureId;
  final Value<DateTime> occurredAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const DiaryEntriesCompanion({
    this.id = const Value.absent(),
    this.petId = const Value.absent(),
    this.kind = const Value.absent(),
    this.title = const Value.absent(),
    this.notes = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.amountGrams = const Value.absent(),
    this.medicineId = const Value.absent(),
    this.procedureId = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DiaryEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int petId,
    required String kind,
    required String title,
    this.notes = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.amountGrams = const Value.absent(),
    this.medicineId = const Value.absent(),
    this.procedureId = const Value.absent(),
    required DateTime occurredAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : petId = Value(petId),
       kind = Value(kind),
       title = Value(title),
       occurredAt = Value(occurredAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DiaryEntryRow> custom({
    Expression<int>? id,
    Expression<int>? petId,
    Expression<String>? kind,
    Expression<String>? title,
    Expression<String>? notes,
    Expression<int>? durationMinutes,
    Expression<int>? amountGrams,
    Expression<int>? medicineId,
    Expression<int>? procedureId,
    Expression<String>? occurredAt,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (petId != null) 'pet_id': petId,
      if (kind != null) 'kind': kind,
      if (title != null) 'title': title,
      if (notes != null) 'notes': notes,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (amountGrams != null) 'amount_grams': amountGrams,
      if (medicineId != null) 'medicine_id': medicineId,
      if (procedureId != null) 'procedure_id': procedureId,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DiaryEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? petId,
    Value<String>? kind,
    Value<String>? title,
    Value<String>? notes,
    Value<int?>? durationMinutes,
    Value<int?>? amountGrams,
    Value<int?>? medicineId,
    Value<int?>? procedureId,
    Value<DateTime>? occurredAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return DiaryEntriesCompanion(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      amountGrams: amountGrams ?? this.amountGrams,
      medicineId: medicineId ?? this.medicineId,
      procedureId: procedureId ?? this.procedureId,
      occurredAt: occurredAt ?? this.occurredAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (petId.present) {
      map['pet_id'] = Variable<int>(petId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (amountGrams.present) {
      map['amount_grams'] = Variable<int>(amountGrams.value);
    }
    if (medicineId.present) {
      map['medicine_id'] = Variable<int>(medicineId.value);
    }
    if (procedureId.present) {
      map['procedure_id'] = Variable<int>(procedureId.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<String>(
        $DiaryEntriesTable.$converteroccurredAt.toSql(occurredAt.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $DiaryEntriesTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $DiaryEntriesTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiaryEntriesCompanion(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('notes: $notes, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('amountGrams: $amountGrams, ')
          ..write('medicineId: $medicineId, ')
          ..write('procedureId: $procedureId, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $NotificationsTable extends Notifications
    with TableInfo<$NotificationsTable, NotificationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotificationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> occurredOn =
      GeneratedColumn<String>(
        'occurred_on',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($NotificationsTable.$converteroccurredOn);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($NotificationsTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> readAt =
      GeneratedColumn<String>(
        'read_at',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>($NotificationsTable.$converterreadAtn);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> clearedAt =
      GeneratedColumn<String>(
        'cleared_at',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>($NotificationsTable.$converterclearedAtn);
  static const VerificationMeta _dedupeKeyMeta = const VerificationMeta(
    'dedupeKey',
  );
  @override
  late final GeneratedColumn<String> dedupeKey = GeneratedColumn<String>(
    'dedupe_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    occurredOn,
    createdAt,
    readAt,
    clearedAt,
    dedupeKey,
    payloadJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notifications';
  @override
  VerificationContext validateIntegrity(
    Insertable<NotificationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('dedupe_key')) {
      context.handle(
        _dedupeKeyMeta,
        dedupeKey.isAcceptableOrUnknown(data['dedupe_key']!, _dedupeKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dedupeKeyMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotificationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotificationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      occurredOn: $NotificationsTable.$converteroccurredOn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}occurred_on'],
        )!,
      ),
      createdAt: $NotificationsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      readAt: $NotificationsTable.$converterreadAtn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}read_at'],
        ),
      ),
      clearedAt: $NotificationsTable.$converterclearedAtn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}cleared_at'],
        ),
      ),
      dedupeKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dedupe_key'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
    );
  }

  @override
  $NotificationsTable createAlias(String alias) {
    return $NotificationsTable(attachedDatabase, alias);
  }

  static TypeConverter<LocalDate, String> $converteroccurredOn =
      const LocalDateConverter();
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcTimestampConverter();
  static TypeConverter<DateTime, String> $converterreadAt =
      const UtcTimestampConverter();
  static TypeConverter<DateTime?, String?> $converterreadAtn =
      NullAwareTypeConverter.wrap($converterreadAt);
  static TypeConverter<DateTime, String> $converterclearedAt =
      const UtcTimestampConverter();
  static TypeConverter<DateTime?, String?> $converterclearedAtn =
      NullAwareTypeConverter.wrap($converterclearedAt);
}

class NotificationRow extends DataClass implements Insertable<NotificationRow> {
  final int id;
  final String type;
  final LocalDate occurredOn;
  final DateTime createdAt;
  final DateTime? readAt;
  final DateTime? clearedAt;
  final String dedupeKey;
  final String payloadJson;
  const NotificationRow({
    required this.id,
    required this.type,
    required this.occurredOn,
    required this.createdAt,
    this.readAt,
    this.clearedAt,
    required this.dedupeKey,
    required this.payloadJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type'] = Variable<String>(type);
    {
      map['occurred_on'] = Variable<String>(
        $NotificationsTable.$converteroccurredOn.toSql(occurredOn),
      );
    }
    {
      map['created_at'] = Variable<String>(
        $NotificationsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    if (!nullToAbsent || readAt != null) {
      map['read_at'] = Variable<String>(
        $NotificationsTable.$converterreadAtn.toSql(readAt),
      );
    }
    if (!nullToAbsent || clearedAt != null) {
      map['cleared_at'] = Variable<String>(
        $NotificationsTable.$converterclearedAtn.toSql(clearedAt),
      );
    }
    map['dedupe_key'] = Variable<String>(dedupeKey);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  NotificationsCompanion toCompanion(bool nullToAbsent) {
    return NotificationsCompanion(
      id: Value(id),
      type: Value(type),
      occurredOn: Value(occurredOn),
      createdAt: Value(createdAt),
      readAt: readAt == null && nullToAbsent
          ? const Value.absent()
          : Value(readAt),
      clearedAt: clearedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(clearedAt),
      dedupeKey: Value(dedupeKey),
      payloadJson: Value(payloadJson),
    );
  }

  factory NotificationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotificationRow(
      id: serializer.fromJson<int>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      occurredOn: serializer.fromJson<LocalDate>(json['occurredOn']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      readAt: serializer.fromJson<DateTime?>(json['readAt']),
      clearedAt: serializer.fromJson<DateTime?>(json['clearedAt']),
      dedupeKey: serializer.fromJson<String>(json['dedupeKey']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(type),
      'occurredOn': serializer.toJson<LocalDate>(occurredOn),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'readAt': serializer.toJson<DateTime?>(readAt),
      'clearedAt': serializer.toJson<DateTime?>(clearedAt),
      'dedupeKey': serializer.toJson<String>(dedupeKey),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  NotificationRow copyWith({
    int? id,
    String? type,
    LocalDate? occurredOn,
    DateTime? createdAt,
    Value<DateTime?> readAt = const Value.absent(),
    Value<DateTime?> clearedAt = const Value.absent(),
    String? dedupeKey,
    String? payloadJson,
  }) => NotificationRow(
    id: id ?? this.id,
    type: type ?? this.type,
    occurredOn: occurredOn ?? this.occurredOn,
    createdAt: createdAt ?? this.createdAt,
    readAt: readAt.present ? readAt.value : this.readAt,
    clearedAt: clearedAt.present ? clearedAt.value : this.clearedAt,
    dedupeKey: dedupeKey ?? this.dedupeKey,
    payloadJson: payloadJson ?? this.payloadJson,
  );
  NotificationRow copyWithCompanion(NotificationsCompanion data) {
    return NotificationRow(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      occurredOn: data.occurredOn.present
          ? data.occurredOn.value
          : this.occurredOn,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      readAt: data.readAt.present ? data.readAt.value : this.readAt,
      clearedAt: data.clearedAt.present ? data.clearedAt.value : this.clearedAt,
      dedupeKey: data.dedupeKey.present ? data.dedupeKey.value : this.dedupeKey,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotificationRow(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('occurredOn: $occurredOn, ')
          ..write('createdAt: $createdAt, ')
          ..write('readAt: $readAt, ')
          ..write('clearedAt: $clearedAt, ')
          ..write('dedupeKey: $dedupeKey, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    type,
    occurredOn,
    createdAt,
    readAt,
    clearedAt,
    dedupeKey,
    payloadJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationRow &&
          other.id == this.id &&
          other.type == this.type &&
          other.occurredOn == this.occurredOn &&
          other.createdAt == this.createdAt &&
          other.readAt == this.readAt &&
          other.clearedAt == this.clearedAt &&
          other.dedupeKey == this.dedupeKey &&
          other.payloadJson == this.payloadJson);
}

class NotificationsCompanion extends UpdateCompanion<NotificationRow> {
  final Value<int> id;
  final Value<String> type;
  final Value<LocalDate> occurredOn;
  final Value<DateTime> createdAt;
  final Value<DateTime?> readAt;
  final Value<DateTime?> clearedAt;
  final Value<String> dedupeKey;
  final Value<String> payloadJson;
  const NotificationsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.occurredOn = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.readAt = const Value.absent(),
    this.clearedAt = const Value.absent(),
    this.dedupeKey = const Value.absent(),
    this.payloadJson = const Value.absent(),
  });
  NotificationsCompanion.insert({
    this.id = const Value.absent(),
    required String type,
    required LocalDate occurredOn,
    required DateTime createdAt,
    this.readAt = const Value.absent(),
    this.clearedAt = const Value.absent(),
    required String dedupeKey,
    required String payloadJson,
  }) : type = Value(type),
       occurredOn = Value(occurredOn),
       createdAt = Value(createdAt),
       dedupeKey = Value(dedupeKey),
       payloadJson = Value(payloadJson);
  static Insertable<NotificationRow> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<String>? occurredOn,
    Expression<String>? createdAt,
    Expression<String>? readAt,
    Expression<String>? clearedAt,
    Expression<String>? dedupeKey,
    Expression<String>? payloadJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (occurredOn != null) 'occurred_on': occurredOn,
      if (createdAt != null) 'created_at': createdAt,
      if (readAt != null) 'read_at': readAt,
      if (clearedAt != null) 'cleared_at': clearedAt,
      if (dedupeKey != null) 'dedupe_key': dedupeKey,
      if (payloadJson != null) 'payload_json': payloadJson,
    });
  }

  NotificationsCompanion copyWith({
    Value<int>? id,
    Value<String>? type,
    Value<LocalDate>? occurredOn,
    Value<DateTime>? createdAt,
    Value<DateTime?>? readAt,
    Value<DateTime?>? clearedAt,
    Value<String>? dedupeKey,
    Value<String>? payloadJson,
  }) {
    return NotificationsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      occurredOn: occurredOn ?? this.occurredOn,
      createdAt: createdAt ?? this.createdAt,
      readAt: readAt ?? this.readAt,
      clearedAt: clearedAt ?? this.clearedAt,
      dedupeKey: dedupeKey ?? this.dedupeKey,
      payloadJson: payloadJson ?? this.payloadJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (occurredOn.present) {
      map['occurred_on'] = Variable<String>(
        $NotificationsTable.$converteroccurredOn.toSql(occurredOn.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $NotificationsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (readAt.present) {
      map['read_at'] = Variable<String>(
        $NotificationsTable.$converterreadAtn.toSql(readAt.value),
      );
    }
    if (clearedAt.present) {
      map['cleared_at'] = Variable<String>(
        $NotificationsTable.$converterclearedAtn.toSql(clearedAt.value),
      );
    }
    if (dedupeKey.present) {
      map['dedupe_key'] = Variable<String>(dedupeKey.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotificationsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('occurredOn: $occurredOn, ')
          ..write('createdAt: $createdAt, ')
          ..write('readAt: $readAt, ')
          ..write('clearedAt: $clearedAt, ')
          ..write('dedupeKey: $dedupeKey, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($AppSettingsTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [key, value, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      updatedAt: $AppSettingsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcTimestampConverter();
}

class AppSettingRow extends DataClass implements Insertable<AppSettingRow> {
  final String key;
  final String value;
  final DateTime updatedAt;
  const AppSettingRow({
    required this.key,
    required this.value,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    {
      map['updated_at'] = Variable<String>(
        $AppSettingsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      key: Value(key),
      value: Value(value),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppSettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppSettingRow copyWith({String? key, String? value, DateTime? updatedAt}) =>
      AppSettingRow(
        key: key ?? this.key,
        value: value ?? this.value,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AppSettingRow copyWithCompanion(AppSettingsCompanion data) {
    return AppSettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingRow(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingRow &&
          other.key == this.key &&
          other.value == this.value &&
          other.updatedAt == this.updatedAt);
}

class AppSettingsCompanion extends UpdateCompanion<AppSettingRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value),
       updatedAt = Value(updatedAt);
  static Insertable<AppSettingRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $AppSettingsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttachmentsTable extends Attachments
    with TableInfo<$AttachmentsTable, AttachmentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttachmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _bytesMeta = const VerificationMeta('bytes');
  @override
  late final GeneratedColumn<Uint8List> bytes = GeneratedColumn<Uint8List>(
    'bytes',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($AttachmentsTable.$convertercreatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fileName,
    mimeType,
    sizeBytes,
    bytes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attachments';
  @override
  VerificationContext validateIntegrity(
    Insertable<AttachmentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    }
    if (data.containsKey('bytes')) {
      context.handle(
        _bytesMeta,
        bytes.isAcceptableOrUnknown(data['bytes']!, _bytesMeta),
      );
    } else if (isInserting) {
      context.missing(_bytesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AttachmentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttachmentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      bytes: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}bytes'],
      )!,
      createdAt: $AttachmentsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
    );
  }

  @override
  $AttachmentsTable createAlias(String alias) {
    return $AttachmentsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcTimestampConverter();
}

class AttachmentRow extends DataClass implements Insertable<AttachmentRow> {
  final int id;
  final String fileName;
  final String mimeType;
  final int sizeBytes;
  final Uint8List bytes;
  final DateTime createdAt;
  const AttachmentRow({
    required this.id,
    required this.fileName,
    required this.mimeType,
    required this.sizeBytes,
    required this.bytes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['file_name'] = Variable<String>(fileName);
    map['mime_type'] = Variable<String>(mimeType);
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['bytes'] = Variable<Uint8List>(bytes);
    {
      map['created_at'] = Variable<String>(
        $AttachmentsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    return map;
  }

  AttachmentsCompanion toCompanion(bool nullToAbsent) {
    return AttachmentsCompanion(
      id: Value(id),
      fileName: Value(fileName),
      mimeType: Value(mimeType),
      sizeBytes: Value(sizeBytes),
      bytes: Value(bytes),
      createdAt: Value(createdAt),
    );
  }

  factory AttachmentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttachmentRow(
      id: serializer.fromJson<int>(json['id']),
      fileName: serializer.fromJson<String>(json['fileName']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      bytes: serializer.fromJson<Uint8List>(json['bytes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fileName': serializer.toJson<String>(fileName),
      'mimeType': serializer.toJson<String>(mimeType),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'bytes': serializer.toJson<Uint8List>(bytes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AttachmentRow copyWith({
    int? id,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    Uint8List? bytes,
    DateTime? createdAt,
  }) => AttachmentRow(
    id: id ?? this.id,
    fileName: fileName ?? this.fileName,
    mimeType: mimeType ?? this.mimeType,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    bytes: bytes ?? this.bytes,
    createdAt: createdAt ?? this.createdAt,
  );
  AttachmentRow copyWithCompanion(AttachmentsCompanion data) {
    return AttachmentRow(
      id: data.id.present ? data.id.value : this.id,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      bytes: data.bytes.present ? data.bytes.value : this.bytes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentRow(')
          ..write('id: $id, ')
          ..write('fileName: $fileName, ')
          ..write('mimeType: $mimeType, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('bytes: $bytes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fileName,
    mimeType,
    sizeBytes,
    $driftBlobEquality.hash(bytes),
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttachmentRow &&
          other.id == this.id &&
          other.fileName == this.fileName &&
          other.mimeType == this.mimeType &&
          other.sizeBytes == this.sizeBytes &&
          $driftBlobEquality.equals(other.bytes, this.bytes) &&
          other.createdAt == this.createdAt);
}

class AttachmentsCompanion extends UpdateCompanion<AttachmentRow> {
  final Value<int> id;
  final Value<String> fileName;
  final Value<String> mimeType;
  final Value<int> sizeBytes;
  final Value<Uint8List> bytes;
  final Value<DateTime> createdAt;
  const AttachmentsCompanion({
    this.id = const Value.absent(),
    this.fileName = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.bytes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AttachmentsCompanion.insert({
    this.id = const Value.absent(),
    this.fileName = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    required Uint8List bytes,
    required DateTime createdAt,
  }) : bytes = Value(bytes),
       createdAt = Value(createdAt);
  static Insertable<AttachmentRow> custom({
    Expression<int>? id,
    Expression<String>? fileName,
    Expression<String>? mimeType,
    Expression<int>? sizeBytes,
    Expression<Uint8List>? bytes,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fileName != null) 'file_name': fileName,
      if (mimeType != null) 'mime_type': mimeType,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (bytes != null) 'bytes': bytes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AttachmentsCompanion copyWith({
    Value<int>? id,
    Value<String>? fileName,
    Value<String>? mimeType,
    Value<int>? sizeBytes,
    Value<Uint8List>? bytes,
    Value<DateTime>? createdAt,
  }) {
    return AttachmentsCompanion(
      id: id ?? this.id,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      bytes: bytes ?? this.bytes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (bytes.present) {
      map['bytes'] = Variable<Uint8List>(bytes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $AttachmentsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentsCompanion(')
          ..write('id: $id, ')
          ..write('fileName: $fileName, ')
          ..write('mimeType: $mimeType, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('bytes: $bytes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $HealthRecordsTable extends HealthRecords
    with TableInfo<$HealthRecordsTable, HealthRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _petIdMeta = const VerificationMeta('petId');
  @override
  late final GeneratedColumn<int> petId = GeneratedColumn<int>(
    'pet_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pets (id)',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> performedOn =
      GeneratedColumn<String>(
        'performed_on',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($HealthRecordsTable.$converterperformedOn);
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate?, String> nextDate =
      GeneratedColumn<String>(
        'next_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<LocalDate?>($HealthRecordsTable.$converternextDaten);
  static const VerificationMeta _doseMeta = const VerificationMeta('dose');
  @override
  late final GeneratedColumn<String> dose = GeneratedColumn<String>(
    'dose',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _clinicMeta = const VerificationMeta('clinic');
  @override
  late final GeneratedColumn<String> clinic = GeneratedColumn<String>(
    'clinic',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _doctorMeta = const VerificationMeta('doctor');
  @override
  late final GeneratedColumn<String> doctor = GeneratedColumn<String>(
    'doctor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _attachmentPathMeta = const VerificationMeta(
    'attachmentPath',
  );
  @override
  late final GeneratedColumn<String> attachmentPath = GeneratedColumn<String>(
    'attachment_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderDaysBeforeMeta =
      const VerificationMeta('reminderDaysBefore');
  @override
  late final GeneratedColumn<int> reminderDaysBefore = GeneratedColumn<int>(
    'reminder_days_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($HealthRecordsTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($HealthRecordsTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    petId,
    kind,
    title,
    performedOn,
    nextDate,
    dose,
    clinic,
    doctor,
    notes,
    attachmentPath,
    reminderDaysBefore,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pet_id')) {
      context.handle(
        _petIdMeta,
        petId.isAcceptableOrUnknown(data['pet_id']!, _petIdMeta),
      );
    } else if (isInserting) {
      context.missing(_petIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('dose')) {
      context.handle(
        _doseMeta,
        dose.isAcceptableOrUnknown(data['dose']!, _doseMeta),
      );
    }
    if (data.containsKey('clinic')) {
      context.handle(
        _clinicMeta,
        clinic.isAcceptableOrUnknown(data['clinic']!, _clinicMeta),
      );
    }
    if (data.containsKey('doctor')) {
      context.handle(
        _doctorMeta,
        doctor.isAcceptableOrUnknown(data['doctor']!, _doctorMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('attachment_path')) {
      context.handle(
        _attachmentPathMeta,
        attachmentPath.isAcceptableOrUnknown(
          data['attachment_path']!,
          _attachmentPathMeta,
        ),
      );
    }
    if (data.containsKey('reminder_days_before')) {
      context.handle(
        _reminderDaysBeforeMeta,
        reminderDaysBefore.isAcceptableOrUnknown(
          data['reminder_days_before']!,
          _reminderDaysBeforeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      petId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pet_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      performedOn: $HealthRecordsTable.$converterperformedOn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}performed_on'],
        )!,
      ),
      nextDate: $HealthRecordsTable.$converternextDaten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}next_date'],
        ),
      ),
      dose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dose'],
      )!,
      clinic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clinic'],
      )!,
      doctor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}doctor'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      attachmentPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attachment_path'],
      ),
      reminderDaysBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_days_before'],
      )!,
      createdAt: $HealthRecordsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $HealthRecordsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $HealthRecordsTable createAlias(String alias) {
    return $HealthRecordsTable(attachedDatabase, alias);
  }

  static TypeConverter<LocalDate, String> $converterperformedOn =
      const LocalDateConverter();
  static TypeConverter<LocalDate, String> $converternextDate =
      const LocalDateConverter();
  static TypeConverter<LocalDate?, String?> $converternextDaten =
      NullAwareTypeConverter.wrap($converternextDate);
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcTimestampConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcTimestampConverter();
}

class HealthRecordRow extends DataClass implements Insertable<HealthRecordRow> {
  final int id;
  final int petId;
  final String kind;
  final String title;
  final LocalDate performedOn;
  final LocalDate? nextDate;
  final String dose;
  final String clinic;
  final String doctor;
  final String notes;
  final String? attachmentPath;
  final int reminderDaysBefore;
  final DateTime createdAt;
  final DateTime updatedAt;
  const HealthRecordRow({
    required this.id,
    required this.petId,
    required this.kind,
    required this.title,
    required this.performedOn,
    this.nextDate,
    required this.dose,
    required this.clinic,
    required this.doctor,
    required this.notes,
    this.attachmentPath,
    required this.reminderDaysBefore,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['pet_id'] = Variable<int>(petId);
    map['kind'] = Variable<String>(kind);
    map['title'] = Variable<String>(title);
    {
      map['performed_on'] = Variable<String>(
        $HealthRecordsTable.$converterperformedOn.toSql(performedOn),
      );
    }
    if (!nullToAbsent || nextDate != null) {
      map['next_date'] = Variable<String>(
        $HealthRecordsTable.$converternextDaten.toSql(nextDate),
      );
    }
    map['dose'] = Variable<String>(dose);
    map['clinic'] = Variable<String>(clinic);
    map['doctor'] = Variable<String>(doctor);
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || attachmentPath != null) {
      map['attachment_path'] = Variable<String>(attachmentPath);
    }
    map['reminder_days_before'] = Variable<int>(reminderDaysBefore);
    {
      map['created_at'] = Variable<String>(
        $HealthRecordsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $HealthRecordsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  HealthRecordsCompanion toCompanion(bool nullToAbsent) {
    return HealthRecordsCompanion(
      id: Value(id),
      petId: Value(petId),
      kind: Value(kind),
      title: Value(title),
      performedOn: Value(performedOn),
      nextDate: nextDate == null && nullToAbsent
          ? const Value.absent()
          : Value(nextDate),
      dose: Value(dose),
      clinic: Value(clinic),
      doctor: Value(doctor),
      notes: Value(notes),
      attachmentPath: attachmentPath == null && nullToAbsent
          ? const Value.absent()
          : Value(attachmentPath),
      reminderDaysBefore: Value(reminderDaysBefore),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory HealthRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthRecordRow(
      id: serializer.fromJson<int>(json['id']),
      petId: serializer.fromJson<int>(json['petId']),
      kind: serializer.fromJson<String>(json['kind']),
      title: serializer.fromJson<String>(json['title']),
      performedOn: serializer.fromJson<LocalDate>(json['performedOn']),
      nextDate: serializer.fromJson<LocalDate?>(json['nextDate']),
      dose: serializer.fromJson<String>(json['dose']),
      clinic: serializer.fromJson<String>(json['clinic']),
      doctor: serializer.fromJson<String>(json['doctor']),
      notes: serializer.fromJson<String>(json['notes']),
      attachmentPath: serializer.fromJson<String?>(json['attachmentPath']),
      reminderDaysBefore: serializer.fromJson<int>(json['reminderDaysBefore']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'petId': serializer.toJson<int>(petId),
      'kind': serializer.toJson<String>(kind),
      'title': serializer.toJson<String>(title),
      'performedOn': serializer.toJson<LocalDate>(performedOn),
      'nextDate': serializer.toJson<LocalDate?>(nextDate),
      'dose': serializer.toJson<String>(dose),
      'clinic': serializer.toJson<String>(clinic),
      'doctor': serializer.toJson<String>(doctor),
      'notes': serializer.toJson<String>(notes),
      'attachmentPath': serializer.toJson<String?>(attachmentPath),
      'reminderDaysBefore': serializer.toJson<int>(reminderDaysBefore),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  HealthRecordRow copyWith({
    int? id,
    int? petId,
    String? kind,
    String? title,
    LocalDate? performedOn,
    Value<LocalDate?> nextDate = const Value.absent(),
    String? dose,
    String? clinic,
    String? doctor,
    String? notes,
    Value<String?> attachmentPath = const Value.absent(),
    int? reminderDaysBefore,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => HealthRecordRow(
    id: id ?? this.id,
    petId: petId ?? this.petId,
    kind: kind ?? this.kind,
    title: title ?? this.title,
    performedOn: performedOn ?? this.performedOn,
    nextDate: nextDate.present ? nextDate.value : this.nextDate,
    dose: dose ?? this.dose,
    clinic: clinic ?? this.clinic,
    doctor: doctor ?? this.doctor,
    notes: notes ?? this.notes,
    attachmentPath: attachmentPath.present
        ? attachmentPath.value
        : this.attachmentPath,
    reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  HealthRecordRow copyWithCompanion(HealthRecordsCompanion data) {
    return HealthRecordRow(
      id: data.id.present ? data.id.value : this.id,
      petId: data.petId.present ? data.petId.value : this.petId,
      kind: data.kind.present ? data.kind.value : this.kind,
      title: data.title.present ? data.title.value : this.title,
      performedOn: data.performedOn.present
          ? data.performedOn.value
          : this.performedOn,
      nextDate: data.nextDate.present ? data.nextDate.value : this.nextDate,
      dose: data.dose.present ? data.dose.value : this.dose,
      clinic: data.clinic.present ? data.clinic.value : this.clinic,
      doctor: data.doctor.present ? data.doctor.value : this.doctor,
      notes: data.notes.present ? data.notes.value : this.notes,
      attachmentPath: data.attachmentPath.present
          ? data.attachmentPath.value
          : this.attachmentPath,
      reminderDaysBefore: data.reminderDaysBefore.present
          ? data.reminderDaysBefore.value
          : this.reminderDaysBefore,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthRecordRow(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('performedOn: $performedOn, ')
          ..write('nextDate: $nextDate, ')
          ..write('dose: $dose, ')
          ..write('clinic: $clinic, ')
          ..write('doctor: $doctor, ')
          ..write('notes: $notes, ')
          ..write('attachmentPath: $attachmentPath, ')
          ..write('reminderDaysBefore: $reminderDaysBefore, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    petId,
    kind,
    title,
    performedOn,
    nextDate,
    dose,
    clinic,
    doctor,
    notes,
    attachmentPath,
    reminderDaysBefore,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthRecordRow &&
          other.id == this.id &&
          other.petId == this.petId &&
          other.kind == this.kind &&
          other.title == this.title &&
          other.performedOn == this.performedOn &&
          other.nextDate == this.nextDate &&
          other.dose == this.dose &&
          other.clinic == this.clinic &&
          other.doctor == this.doctor &&
          other.notes == this.notes &&
          other.attachmentPath == this.attachmentPath &&
          other.reminderDaysBefore == this.reminderDaysBefore &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class HealthRecordsCompanion extends UpdateCompanion<HealthRecordRow> {
  final Value<int> id;
  final Value<int> petId;
  final Value<String> kind;
  final Value<String> title;
  final Value<LocalDate> performedOn;
  final Value<LocalDate?> nextDate;
  final Value<String> dose;
  final Value<String> clinic;
  final Value<String> doctor;
  final Value<String> notes;
  final Value<String?> attachmentPath;
  final Value<int> reminderDaysBefore;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const HealthRecordsCompanion({
    this.id = const Value.absent(),
    this.petId = const Value.absent(),
    this.kind = const Value.absent(),
    this.title = const Value.absent(),
    this.performedOn = const Value.absent(),
    this.nextDate = const Value.absent(),
    this.dose = const Value.absent(),
    this.clinic = const Value.absent(),
    this.doctor = const Value.absent(),
    this.notes = const Value.absent(),
    this.attachmentPath = const Value.absent(),
    this.reminderDaysBefore = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  HealthRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int petId,
    required String kind,
    required String title,
    required LocalDate performedOn,
    this.nextDate = const Value.absent(),
    this.dose = const Value.absent(),
    this.clinic = const Value.absent(),
    this.doctor = const Value.absent(),
    this.notes = const Value.absent(),
    this.attachmentPath = const Value.absent(),
    this.reminderDaysBefore = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : petId = Value(petId),
       kind = Value(kind),
       title = Value(title),
       performedOn = Value(performedOn),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<HealthRecordRow> custom({
    Expression<int>? id,
    Expression<int>? petId,
    Expression<String>? kind,
    Expression<String>? title,
    Expression<String>? performedOn,
    Expression<String>? nextDate,
    Expression<String>? dose,
    Expression<String>? clinic,
    Expression<String>? doctor,
    Expression<String>? notes,
    Expression<String>? attachmentPath,
    Expression<int>? reminderDaysBefore,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (petId != null) 'pet_id': petId,
      if (kind != null) 'kind': kind,
      if (title != null) 'title': title,
      if (performedOn != null) 'performed_on': performedOn,
      if (nextDate != null) 'next_date': nextDate,
      if (dose != null) 'dose': dose,
      if (clinic != null) 'clinic': clinic,
      if (doctor != null) 'doctor': doctor,
      if (notes != null) 'notes': notes,
      if (attachmentPath != null) 'attachment_path': attachmentPath,
      if (reminderDaysBefore != null)
        'reminder_days_before': reminderDaysBefore,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  HealthRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? petId,
    Value<String>? kind,
    Value<String>? title,
    Value<LocalDate>? performedOn,
    Value<LocalDate?>? nextDate,
    Value<String>? dose,
    Value<String>? clinic,
    Value<String>? doctor,
    Value<String>? notes,
    Value<String?>? attachmentPath,
    Value<int>? reminderDaysBefore,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return HealthRecordsCompanion(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      performedOn: performedOn ?? this.performedOn,
      nextDate: nextDate ?? this.nextDate,
      dose: dose ?? this.dose,
      clinic: clinic ?? this.clinic,
      doctor: doctor ?? this.doctor,
      notes: notes ?? this.notes,
      attachmentPath: attachmentPath ?? this.attachmentPath,
      reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (petId.present) {
      map['pet_id'] = Variable<int>(petId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (performedOn.present) {
      map['performed_on'] = Variable<String>(
        $HealthRecordsTable.$converterperformedOn.toSql(performedOn.value),
      );
    }
    if (nextDate.present) {
      map['next_date'] = Variable<String>(
        $HealthRecordsTable.$converternextDaten.toSql(nextDate.value),
      );
    }
    if (dose.present) {
      map['dose'] = Variable<String>(dose.value);
    }
    if (clinic.present) {
      map['clinic'] = Variable<String>(clinic.value);
    }
    if (doctor.present) {
      map['doctor'] = Variable<String>(doctor.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (attachmentPath.present) {
      map['attachment_path'] = Variable<String>(attachmentPath.value);
    }
    if (reminderDaysBefore.present) {
      map['reminder_days_before'] = Variable<int>(reminderDaysBefore.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $HealthRecordsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $HealthRecordsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthRecordsCompanion(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('performedOn: $performedOn, ')
          ..write('nextDate: $nextDate, ')
          ..write('dose: $dose, ')
          ..write('clinic: $clinic, ')
          ..write('doctor: $doctor, ')
          ..write('notes: $notes, ')
          ..write('attachmentPath: $attachmentPath, ')
          ..write('reminderDaysBefore: $reminderDaysBefore, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $WeightEntriesTable extends WeightEntries
    with TableInfo<$WeightEntriesTable, WeightEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeightEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _petIdMeta = const VerificationMeta('petId');
  @override
  late final GeneratedColumn<int> petId = GeneratedColumn<int>(
    'pet_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pets (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> measuredOn =
      GeneratedColumn<String>(
        'measured_on',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($WeightEntriesTable.$convertermeasuredOn);
  static const VerificationMeta _weightGramsMeta = const VerificationMeta(
    'weightGrams',
  );
  @override
  late final GeneratedColumn<int> weightGrams = GeneratedColumn<int>(
    'weight_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($WeightEntriesTable.$convertercreatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    petId,
    measuredOn,
    weightGrams,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weight_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeightEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pet_id')) {
      context.handle(
        _petIdMeta,
        petId.isAcceptableOrUnknown(data['pet_id']!, _petIdMeta),
      );
    } else if (isInserting) {
      context.missing(_petIdMeta);
    }
    if (data.containsKey('weight_grams')) {
      context.handle(
        _weightGramsMeta,
        weightGrams.isAcceptableOrUnknown(
          data['weight_grams']!,
          _weightGramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weightGramsMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeightEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeightEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      petId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pet_id'],
      )!,
      measuredOn: $WeightEntriesTable.$convertermeasuredOn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}measured_on'],
        )!,
      ),
      weightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weight_grams'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      createdAt: $WeightEntriesTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
    );
  }

  @override
  $WeightEntriesTable createAlias(String alias) {
    return $WeightEntriesTable(attachedDatabase, alias);
  }

  static TypeConverter<LocalDate, String> $convertermeasuredOn =
      const LocalDateConverter();
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcTimestampConverter();
}

class WeightEntryRow extends DataClass implements Insertable<WeightEntryRow> {
  final int id;
  final int petId;
  final LocalDate measuredOn;
  final int weightGrams;
  final String note;
  final DateTime createdAt;
  const WeightEntryRow({
    required this.id,
    required this.petId,
    required this.measuredOn,
    required this.weightGrams,
    required this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['pet_id'] = Variable<int>(petId);
    {
      map['measured_on'] = Variable<String>(
        $WeightEntriesTable.$convertermeasuredOn.toSql(measuredOn),
      );
    }
    map['weight_grams'] = Variable<int>(weightGrams);
    map['note'] = Variable<String>(note);
    {
      map['created_at'] = Variable<String>(
        $WeightEntriesTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    return map;
  }

  WeightEntriesCompanion toCompanion(bool nullToAbsent) {
    return WeightEntriesCompanion(
      id: Value(id),
      petId: Value(petId),
      measuredOn: Value(measuredOn),
      weightGrams: Value(weightGrams),
      note: Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory WeightEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeightEntryRow(
      id: serializer.fromJson<int>(json['id']),
      petId: serializer.fromJson<int>(json['petId']),
      measuredOn: serializer.fromJson<LocalDate>(json['measuredOn']),
      weightGrams: serializer.fromJson<int>(json['weightGrams']),
      note: serializer.fromJson<String>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'petId': serializer.toJson<int>(petId),
      'measuredOn': serializer.toJson<LocalDate>(measuredOn),
      'weightGrams': serializer.toJson<int>(weightGrams),
      'note': serializer.toJson<String>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  WeightEntryRow copyWith({
    int? id,
    int? petId,
    LocalDate? measuredOn,
    int? weightGrams,
    String? note,
    DateTime? createdAt,
  }) => WeightEntryRow(
    id: id ?? this.id,
    petId: petId ?? this.petId,
    measuredOn: measuredOn ?? this.measuredOn,
    weightGrams: weightGrams ?? this.weightGrams,
    note: note ?? this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  WeightEntryRow copyWithCompanion(WeightEntriesCompanion data) {
    return WeightEntryRow(
      id: data.id.present ? data.id.value : this.id,
      petId: data.petId.present ? data.petId.value : this.petId,
      measuredOn: data.measuredOn.present
          ? data.measuredOn.value
          : this.measuredOn,
      weightGrams: data.weightGrams.present
          ? data.weightGrams.value
          : this.weightGrams,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeightEntryRow(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('measuredOn: $measuredOn, ')
          ..write('weightGrams: $weightGrams, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, petId, measuredOn, weightGrams, note, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeightEntryRow &&
          other.id == this.id &&
          other.petId == this.petId &&
          other.measuredOn == this.measuredOn &&
          other.weightGrams == this.weightGrams &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class WeightEntriesCompanion extends UpdateCompanion<WeightEntryRow> {
  final Value<int> id;
  final Value<int> petId;
  final Value<LocalDate> measuredOn;
  final Value<int> weightGrams;
  final Value<String> note;
  final Value<DateTime> createdAt;
  const WeightEntriesCompanion({
    this.id = const Value.absent(),
    this.petId = const Value.absent(),
    this.measuredOn = const Value.absent(),
    this.weightGrams = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  WeightEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int petId,
    required LocalDate measuredOn,
    required int weightGrams,
    this.note = const Value.absent(),
    required DateTime createdAt,
  }) : petId = Value(petId),
       measuredOn = Value(measuredOn),
       weightGrams = Value(weightGrams),
       createdAt = Value(createdAt);
  static Insertable<WeightEntryRow> custom({
    Expression<int>? id,
    Expression<int>? petId,
    Expression<String>? measuredOn,
    Expression<int>? weightGrams,
    Expression<String>? note,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (petId != null) 'pet_id': petId,
      if (measuredOn != null) 'measured_on': measuredOn,
      if (weightGrams != null) 'weight_grams': weightGrams,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  WeightEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? petId,
    Value<LocalDate>? measuredOn,
    Value<int>? weightGrams,
    Value<String>? note,
    Value<DateTime>? createdAt,
  }) {
    return WeightEntriesCompanion(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      measuredOn: measuredOn ?? this.measuredOn,
      weightGrams: weightGrams ?? this.weightGrams,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (petId.present) {
      map['pet_id'] = Variable<int>(petId.value);
    }
    if (measuredOn.present) {
      map['measured_on'] = Variable<String>(
        $WeightEntriesTable.$convertermeasuredOn.toSql(measuredOn.value),
      );
    }
    if (weightGrams.present) {
      map['weight_grams'] = Variable<int>(weightGrams.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $WeightEntriesTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeightEntriesCompanion(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('measuredOn: $measuredOn, ')
          ..write('weightGrams: $weightGrams, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FeedingPlansTable extends FeedingPlans
    with TableInfo<$FeedingPlansTable, FeedingPlanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeedingPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _petIdMeta = const VerificationMeta('petId');
  @override
  late final GeneratedColumn<int> petId = GeneratedColumn<int>(
    'pet_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pets (id)',
    ),
  );
  static const VerificationMeta _foodKindMeta = const VerificationMeta(
    'foodKind',
  );
  @override
  late final GeneratedColumn<String> foodKind = GeneratedColumn<String>(
    'food_kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('dry'),
  );
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _caloriesPer100gMeta = const VerificationMeta(
    'caloriesPer100g',
  );
  @override
  late final GeneratedColumn<int> caloriesPer100g = GeneratedColumn<int>(
    'calories_per100g',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _packageWeightGramsMeta =
      const VerificationMeta('packageWeightGrams');
  @override
  late final GeneratedColumn<int> packageWeightGrams = GeneratedColumn<int>(
    'package_weight_grams',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activityLevelMeta = const VerificationMeta(
    'activityLevel',
  );
  @override
  late final GeneratedColumn<String> activityLevel = GeneratedColumn<String>(
    'activity_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('normal'),
  );
  static const VerificationMeta _manualNormGramsPerDayMeta =
      const VerificationMeta('manualNormGramsPerDay');
  @override
  late final GeneratedColumn<int> manualNormGramsPerDay = GeneratedColumn<int>(
    'manual_norm_grams_per_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mealsPerDayMeta = const VerificationMeta(
    'mealsPerDay',
  );
  @override
  late final GeneratedColumn<int> mealsPerDay = GeneratedColumn<int>(
    'meals_per_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _portionGramsJsonMeta = const VerificationMeta(
    'portionGramsJson',
  );
  @override
  late final GeneratedColumn<String> portionGramsJson = GeneratedColumn<String>(
    'portion_grams_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($FeedingPlansTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($FeedingPlansTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    petId,
    foodKind,
    brand,
    caloriesPer100g,
    packageWeightGrams,
    activityLevel,
    manualNormGramsPerDay,
    mealsPerDay,
    portionGramsJson,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feeding_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeedingPlanRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pet_id')) {
      context.handle(
        _petIdMeta,
        petId.isAcceptableOrUnknown(data['pet_id']!, _petIdMeta),
      );
    } else if (isInserting) {
      context.missing(_petIdMeta);
    }
    if (data.containsKey('food_kind')) {
      context.handle(
        _foodKindMeta,
        foodKind.isAcceptableOrUnknown(data['food_kind']!, _foodKindMeta),
      );
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    }
    if (data.containsKey('calories_per100g')) {
      context.handle(
        _caloriesPer100gMeta,
        caloriesPer100g.isAcceptableOrUnknown(
          data['calories_per100g']!,
          _caloriesPer100gMeta,
        ),
      );
    }
    if (data.containsKey('package_weight_grams')) {
      context.handle(
        _packageWeightGramsMeta,
        packageWeightGrams.isAcceptableOrUnknown(
          data['package_weight_grams']!,
          _packageWeightGramsMeta,
        ),
      );
    }
    if (data.containsKey('activity_level')) {
      context.handle(
        _activityLevelMeta,
        activityLevel.isAcceptableOrUnknown(
          data['activity_level']!,
          _activityLevelMeta,
        ),
      );
    }
    if (data.containsKey('manual_norm_grams_per_day')) {
      context.handle(
        _manualNormGramsPerDayMeta,
        manualNormGramsPerDay.isAcceptableOrUnknown(
          data['manual_norm_grams_per_day']!,
          _manualNormGramsPerDayMeta,
        ),
      );
    }
    if (data.containsKey('meals_per_day')) {
      context.handle(
        _mealsPerDayMeta,
        mealsPerDay.isAcceptableOrUnknown(
          data['meals_per_day']!,
          _mealsPerDayMeta,
        ),
      );
    }
    if (data.containsKey('portion_grams_json')) {
      context.handle(
        _portionGramsJsonMeta,
        portionGramsJson.isAcceptableOrUnknown(
          data['portion_grams_json']!,
          _portionGramsJsonMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FeedingPlanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeedingPlanRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      petId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pet_id'],
      )!,
      foodKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_kind'],
      )!,
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      )!,
      caloriesPer100g: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}calories_per100g'],
      ),
      packageWeightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}package_weight_grams'],
      ),
      activityLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activity_level'],
      )!,
      manualNormGramsPerDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}manual_norm_grams_per_day'],
      ),
      mealsPerDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}meals_per_day'],
      )!,
      portionGramsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}portion_grams_json'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAt: $FeedingPlansTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $FeedingPlansTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $FeedingPlansTable createAlias(String alias) {
    return $FeedingPlansTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcTimestampConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcTimestampConverter();
}

class FeedingPlanRow extends DataClass implements Insertable<FeedingPlanRow> {
  final int id;
  final int petId;
  final String foodKind;
  final String brand;
  final int? caloriesPer100g;
  final int? packageWeightGrams;
  final String activityLevel;
  final int? manualNormGramsPerDay;

  /// Сколько раз в день кормить.
  final int mealsPerDay;

  /// Размеры разовых порций в граммах JSON `[120, 80]`.
  final String portionGramsJson;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const FeedingPlanRow({
    required this.id,
    required this.petId,
    required this.foodKind,
    required this.brand,
    this.caloriesPer100g,
    this.packageWeightGrams,
    required this.activityLevel,
    this.manualNormGramsPerDay,
    required this.mealsPerDay,
    required this.portionGramsJson,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['pet_id'] = Variable<int>(petId);
    map['food_kind'] = Variable<String>(foodKind);
    map['brand'] = Variable<String>(brand);
    if (!nullToAbsent || caloriesPer100g != null) {
      map['calories_per100g'] = Variable<int>(caloriesPer100g);
    }
    if (!nullToAbsent || packageWeightGrams != null) {
      map['package_weight_grams'] = Variable<int>(packageWeightGrams);
    }
    map['activity_level'] = Variable<String>(activityLevel);
    if (!nullToAbsent || manualNormGramsPerDay != null) {
      map['manual_norm_grams_per_day'] = Variable<int>(manualNormGramsPerDay);
    }
    map['meals_per_day'] = Variable<int>(mealsPerDay);
    map['portion_grams_json'] = Variable<String>(portionGramsJson);
    map['notes'] = Variable<String>(notes);
    {
      map['created_at'] = Variable<String>(
        $FeedingPlansTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $FeedingPlansTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  FeedingPlansCompanion toCompanion(bool nullToAbsent) {
    return FeedingPlansCompanion(
      id: Value(id),
      petId: Value(petId),
      foodKind: Value(foodKind),
      brand: Value(brand),
      caloriesPer100g: caloriesPer100g == null && nullToAbsent
          ? const Value.absent()
          : Value(caloriesPer100g),
      packageWeightGrams: packageWeightGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(packageWeightGrams),
      activityLevel: Value(activityLevel),
      manualNormGramsPerDay: manualNormGramsPerDay == null && nullToAbsent
          ? const Value.absent()
          : Value(manualNormGramsPerDay),
      mealsPerDay: Value(mealsPerDay),
      portionGramsJson: Value(portionGramsJson),
      notes: Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory FeedingPlanRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeedingPlanRow(
      id: serializer.fromJson<int>(json['id']),
      petId: serializer.fromJson<int>(json['petId']),
      foodKind: serializer.fromJson<String>(json['foodKind']),
      brand: serializer.fromJson<String>(json['brand']),
      caloriesPer100g: serializer.fromJson<int?>(json['caloriesPer100g']),
      packageWeightGrams: serializer.fromJson<int?>(json['packageWeightGrams']),
      activityLevel: serializer.fromJson<String>(json['activityLevel']),
      manualNormGramsPerDay: serializer.fromJson<int?>(
        json['manualNormGramsPerDay'],
      ),
      mealsPerDay: serializer.fromJson<int>(json['mealsPerDay']),
      portionGramsJson: serializer.fromJson<String>(json['portionGramsJson']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'petId': serializer.toJson<int>(petId),
      'foodKind': serializer.toJson<String>(foodKind),
      'brand': serializer.toJson<String>(brand),
      'caloriesPer100g': serializer.toJson<int?>(caloriesPer100g),
      'packageWeightGrams': serializer.toJson<int?>(packageWeightGrams),
      'activityLevel': serializer.toJson<String>(activityLevel),
      'manualNormGramsPerDay': serializer.toJson<int?>(manualNormGramsPerDay),
      'mealsPerDay': serializer.toJson<int>(mealsPerDay),
      'portionGramsJson': serializer.toJson<String>(portionGramsJson),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  FeedingPlanRow copyWith({
    int? id,
    int? petId,
    String? foodKind,
    String? brand,
    Value<int?> caloriesPer100g = const Value.absent(),
    Value<int?> packageWeightGrams = const Value.absent(),
    String? activityLevel,
    Value<int?> manualNormGramsPerDay = const Value.absent(),
    int? mealsPerDay,
    String? portionGramsJson,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => FeedingPlanRow(
    id: id ?? this.id,
    petId: petId ?? this.petId,
    foodKind: foodKind ?? this.foodKind,
    brand: brand ?? this.brand,
    caloriesPer100g: caloriesPer100g.present
        ? caloriesPer100g.value
        : this.caloriesPer100g,
    packageWeightGrams: packageWeightGrams.present
        ? packageWeightGrams.value
        : this.packageWeightGrams,
    activityLevel: activityLevel ?? this.activityLevel,
    manualNormGramsPerDay: manualNormGramsPerDay.present
        ? manualNormGramsPerDay.value
        : this.manualNormGramsPerDay,
    mealsPerDay: mealsPerDay ?? this.mealsPerDay,
    portionGramsJson: portionGramsJson ?? this.portionGramsJson,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FeedingPlanRow copyWithCompanion(FeedingPlansCompanion data) {
    return FeedingPlanRow(
      id: data.id.present ? data.id.value : this.id,
      petId: data.petId.present ? data.petId.value : this.petId,
      foodKind: data.foodKind.present ? data.foodKind.value : this.foodKind,
      brand: data.brand.present ? data.brand.value : this.brand,
      caloriesPer100g: data.caloriesPer100g.present
          ? data.caloriesPer100g.value
          : this.caloriesPer100g,
      packageWeightGrams: data.packageWeightGrams.present
          ? data.packageWeightGrams.value
          : this.packageWeightGrams,
      activityLevel: data.activityLevel.present
          ? data.activityLevel.value
          : this.activityLevel,
      manualNormGramsPerDay: data.manualNormGramsPerDay.present
          ? data.manualNormGramsPerDay.value
          : this.manualNormGramsPerDay,
      mealsPerDay: data.mealsPerDay.present
          ? data.mealsPerDay.value
          : this.mealsPerDay,
      portionGramsJson: data.portionGramsJson.present
          ? data.portionGramsJson.value
          : this.portionGramsJson,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeedingPlanRow(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('foodKind: $foodKind, ')
          ..write('brand: $brand, ')
          ..write('caloriesPer100g: $caloriesPer100g, ')
          ..write('packageWeightGrams: $packageWeightGrams, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('manualNormGramsPerDay: $manualNormGramsPerDay, ')
          ..write('mealsPerDay: $mealsPerDay, ')
          ..write('portionGramsJson: $portionGramsJson, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    petId,
    foodKind,
    brand,
    caloriesPer100g,
    packageWeightGrams,
    activityLevel,
    manualNormGramsPerDay,
    mealsPerDay,
    portionGramsJson,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeedingPlanRow &&
          other.id == this.id &&
          other.petId == this.petId &&
          other.foodKind == this.foodKind &&
          other.brand == this.brand &&
          other.caloriesPer100g == this.caloriesPer100g &&
          other.packageWeightGrams == this.packageWeightGrams &&
          other.activityLevel == this.activityLevel &&
          other.manualNormGramsPerDay == this.manualNormGramsPerDay &&
          other.mealsPerDay == this.mealsPerDay &&
          other.portionGramsJson == this.portionGramsJson &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class FeedingPlansCompanion extends UpdateCompanion<FeedingPlanRow> {
  final Value<int> id;
  final Value<int> petId;
  final Value<String> foodKind;
  final Value<String> brand;
  final Value<int?> caloriesPer100g;
  final Value<int?> packageWeightGrams;
  final Value<String> activityLevel;
  final Value<int?> manualNormGramsPerDay;
  final Value<int> mealsPerDay;
  final Value<String> portionGramsJson;
  final Value<String> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const FeedingPlansCompanion({
    this.id = const Value.absent(),
    this.petId = const Value.absent(),
    this.foodKind = const Value.absent(),
    this.brand = const Value.absent(),
    this.caloriesPer100g = const Value.absent(),
    this.packageWeightGrams = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.manualNormGramsPerDay = const Value.absent(),
    this.mealsPerDay = const Value.absent(),
    this.portionGramsJson = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  FeedingPlansCompanion.insert({
    this.id = const Value.absent(),
    required int petId,
    this.foodKind = const Value.absent(),
    this.brand = const Value.absent(),
    this.caloriesPer100g = const Value.absent(),
    this.packageWeightGrams = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.manualNormGramsPerDay = const Value.absent(),
    this.mealsPerDay = const Value.absent(),
    this.portionGramsJson = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : petId = Value(petId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<FeedingPlanRow> custom({
    Expression<int>? id,
    Expression<int>? petId,
    Expression<String>? foodKind,
    Expression<String>? brand,
    Expression<int>? caloriesPer100g,
    Expression<int>? packageWeightGrams,
    Expression<String>? activityLevel,
    Expression<int>? manualNormGramsPerDay,
    Expression<int>? mealsPerDay,
    Expression<String>? portionGramsJson,
    Expression<String>? notes,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (petId != null) 'pet_id': petId,
      if (foodKind != null) 'food_kind': foodKind,
      if (brand != null) 'brand': brand,
      if (caloriesPer100g != null) 'calories_per100g': caloriesPer100g,
      if (packageWeightGrams != null)
        'package_weight_grams': packageWeightGrams,
      if (activityLevel != null) 'activity_level': activityLevel,
      if (manualNormGramsPerDay != null)
        'manual_norm_grams_per_day': manualNormGramsPerDay,
      if (mealsPerDay != null) 'meals_per_day': mealsPerDay,
      if (portionGramsJson != null) 'portion_grams_json': portionGramsJson,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  FeedingPlansCompanion copyWith({
    Value<int>? id,
    Value<int>? petId,
    Value<String>? foodKind,
    Value<String>? brand,
    Value<int?>? caloriesPer100g,
    Value<int?>? packageWeightGrams,
    Value<String>? activityLevel,
    Value<int?>? manualNormGramsPerDay,
    Value<int>? mealsPerDay,
    Value<String>? portionGramsJson,
    Value<String>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return FeedingPlansCompanion(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      foodKind: foodKind ?? this.foodKind,
      brand: brand ?? this.brand,
      caloriesPer100g: caloriesPer100g ?? this.caloriesPer100g,
      packageWeightGrams: packageWeightGrams ?? this.packageWeightGrams,
      activityLevel: activityLevel ?? this.activityLevel,
      manualNormGramsPerDay:
          manualNormGramsPerDay ?? this.manualNormGramsPerDay,
      mealsPerDay: mealsPerDay ?? this.mealsPerDay,
      portionGramsJson: portionGramsJson ?? this.portionGramsJson,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (petId.present) {
      map['pet_id'] = Variable<int>(petId.value);
    }
    if (foodKind.present) {
      map['food_kind'] = Variable<String>(foodKind.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (caloriesPer100g.present) {
      map['calories_per100g'] = Variable<int>(caloriesPer100g.value);
    }
    if (packageWeightGrams.present) {
      map['package_weight_grams'] = Variable<int>(packageWeightGrams.value);
    }
    if (activityLevel.present) {
      map['activity_level'] = Variable<String>(activityLevel.value);
    }
    if (manualNormGramsPerDay.present) {
      map['manual_norm_grams_per_day'] = Variable<int>(
        manualNormGramsPerDay.value,
      );
    }
    if (mealsPerDay.present) {
      map['meals_per_day'] = Variable<int>(mealsPerDay.value);
    }
    if (portionGramsJson.present) {
      map['portion_grams_json'] = Variable<String>(portionGramsJson.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $FeedingPlansTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $FeedingPlansTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeedingPlansCompanion(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('foodKind: $foodKind, ')
          ..write('brand: $brand, ')
          ..write('caloriesPer100g: $caloriesPer100g, ')
          ..write('packageWeightGrams: $packageWeightGrams, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('manualNormGramsPerDay: $manualNormGramsPerDay, ')
          ..write('mealsPerDay: $mealsPerDay, ')
          ..write('portionGramsJson: $portionGramsJson, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DocumentsTable extends Documents
    with TableInfo<$DocumentsTable, DocumentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _petIdMeta = const VerificationMeta('petId');
  @override
  late final GeneratedColumn<int> petId = GeneratedColumn<int>(
    'pet_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pets (id)',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> documentDate =
      GeneratedColumn<String>(
        'document_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($DocumentsTable.$converterdocumentDate);
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate?, String> expiresOn =
      GeneratedColumn<String>(
        'expires_on',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<LocalDate?>($DocumentsTable.$converterexpiresOnn);
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($DocumentsTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($DocumentsTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    petId,
    title,
    kind,
    documentDate,
    expiresOn,
    filePath,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<DocumentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pet_id')) {
      context.handle(
        _petIdMeta,
        petId.isAcceptableOrUnknown(data['pet_id']!, _petIdMeta),
      );
    } else if (isInserting) {
      context.missing(_petIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DocumentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      petId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pet_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      documentDate: $DocumentsTable.$converterdocumentDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}document_date'],
        )!,
      ),
      expiresOn: $DocumentsTable.$converterexpiresOnn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}expires_on'],
        ),
      ),
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAt: $DocumentsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $DocumentsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $DocumentsTable createAlias(String alias) {
    return $DocumentsTable(attachedDatabase, alias);
  }

  static TypeConverter<LocalDate, String> $converterdocumentDate =
      const LocalDateConverter();
  static TypeConverter<LocalDate, String> $converterexpiresOn =
      const LocalDateConverter();
  static TypeConverter<LocalDate?, String?> $converterexpiresOnn =
      NullAwareTypeConverter.wrap($converterexpiresOn);
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcTimestampConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcTimestampConverter();
}

class DocumentRow extends DataClass implements Insertable<DocumentRow> {
  final int id;
  final int petId;
  final String title;
  final String kind;
  final LocalDate documentDate;
  final LocalDate? expiresOn;
  final String? filePath;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DocumentRow({
    required this.id,
    required this.petId,
    required this.title,
    required this.kind,
    required this.documentDate,
    this.expiresOn,
    this.filePath,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['pet_id'] = Variable<int>(petId);
    map['title'] = Variable<String>(title);
    map['kind'] = Variable<String>(kind);
    {
      map['document_date'] = Variable<String>(
        $DocumentsTable.$converterdocumentDate.toSql(documentDate),
      );
    }
    if (!nullToAbsent || expiresOn != null) {
      map['expires_on'] = Variable<String>(
        $DocumentsTable.$converterexpiresOnn.toSql(expiresOn),
      );
    }
    if (!nullToAbsent || filePath != null) {
      map['file_path'] = Variable<String>(filePath);
    }
    map['notes'] = Variable<String>(notes);
    {
      map['created_at'] = Variable<String>(
        $DocumentsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $DocumentsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  DocumentsCompanion toCompanion(bool nullToAbsent) {
    return DocumentsCompanion(
      id: Value(id),
      petId: Value(petId),
      title: Value(title),
      kind: Value(kind),
      documentDate: Value(documentDate),
      expiresOn: expiresOn == null && nullToAbsent
          ? const Value.absent()
          : Value(expiresOn),
      filePath: filePath == null && nullToAbsent
          ? const Value.absent()
          : Value(filePath),
      notes: Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DocumentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentRow(
      id: serializer.fromJson<int>(json['id']),
      petId: serializer.fromJson<int>(json['petId']),
      title: serializer.fromJson<String>(json['title']),
      kind: serializer.fromJson<String>(json['kind']),
      documentDate: serializer.fromJson<LocalDate>(json['documentDate']),
      expiresOn: serializer.fromJson<LocalDate?>(json['expiresOn']),
      filePath: serializer.fromJson<String?>(json['filePath']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'petId': serializer.toJson<int>(petId),
      'title': serializer.toJson<String>(title),
      'kind': serializer.toJson<String>(kind),
      'documentDate': serializer.toJson<LocalDate>(documentDate),
      'expiresOn': serializer.toJson<LocalDate?>(expiresOn),
      'filePath': serializer.toJson<String?>(filePath),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DocumentRow copyWith({
    int? id,
    int? petId,
    String? title,
    String? kind,
    LocalDate? documentDate,
    Value<LocalDate?> expiresOn = const Value.absent(),
    Value<String?> filePath = const Value.absent(),
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DocumentRow(
    id: id ?? this.id,
    petId: petId ?? this.petId,
    title: title ?? this.title,
    kind: kind ?? this.kind,
    documentDate: documentDate ?? this.documentDate,
    expiresOn: expiresOn.present ? expiresOn.value : this.expiresOn,
    filePath: filePath.present ? filePath.value : this.filePath,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DocumentRow copyWithCompanion(DocumentsCompanion data) {
    return DocumentRow(
      id: data.id.present ? data.id.value : this.id,
      petId: data.petId.present ? data.petId.value : this.petId,
      title: data.title.present ? data.title.value : this.title,
      kind: data.kind.present ? data.kind.value : this.kind,
      documentDate: data.documentDate.present
          ? data.documentDate.value
          : this.documentDate,
      expiresOn: data.expiresOn.present ? data.expiresOn.value : this.expiresOn,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentRow(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('title: $title, ')
          ..write('kind: $kind, ')
          ..write('documentDate: $documentDate, ')
          ..write('expiresOn: $expiresOn, ')
          ..write('filePath: $filePath, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    petId,
    title,
    kind,
    documentDate,
    expiresOn,
    filePath,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentRow &&
          other.id == this.id &&
          other.petId == this.petId &&
          other.title == this.title &&
          other.kind == this.kind &&
          other.documentDate == this.documentDate &&
          other.expiresOn == this.expiresOn &&
          other.filePath == this.filePath &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DocumentsCompanion extends UpdateCompanion<DocumentRow> {
  final Value<int> id;
  final Value<int> petId;
  final Value<String> title;
  final Value<String> kind;
  final Value<LocalDate> documentDate;
  final Value<LocalDate?> expiresOn;
  final Value<String?> filePath;
  final Value<String> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const DocumentsCompanion({
    this.id = const Value.absent(),
    this.petId = const Value.absent(),
    this.title = const Value.absent(),
    this.kind = const Value.absent(),
    this.documentDate = const Value.absent(),
    this.expiresOn = const Value.absent(),
    this.filePath = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DocumentsCompanion.insert({
    this.id = const Value.absent(),
    required int petId,
    required String title,
    required String kind,
    required LocalDate documentDate,
    this.expiresOn = const Value.absent(),
    this.filePath = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : petId = Value(petId),
       title = Value(title),
       kind = Value(kind),
       documentDate = Value(documentDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DocumentRow> custom({
    Expression<int>? id,
    Expression<int>? petId,
    Expression<String>? title,
    Expression<String>? kind,
    Expression<String>? documentDate,
    Expression<String>? expiresOn,
    Expression<String>? filePath,
    Expression<String>? notes,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (petId != null) 'pet_id': petId,
      if (title != null) 'title': title,
      if (kind != null) 'kind': kind,
      if (documentDate != null) 'document_date': documentDate,
      if (expiresOn != null) 'expires_on': expiresOn,
      if (filePath != null) 'file_path': filePath,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DocumentsCompanion copyWith({
    Value<int>? id,
    Value<int>? petId,
    Value<String>? title,
    Value<String>? kind,
    Value<LocalDate>? documentDate,
    Value<LocalDate?>? expiresOn,
    Value<String?>? filePath,
    Value<String>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return DocumentsCompanion(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      title: title ?? this.title,
      kind: kind ?? this.kind,
      documentDate: documentDate ?? this.documentDate,
      expiresOn: expiresOn ?? this.expiresOn,
      filePath: filePath ?? this.filePath,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (petId.present) {
      map['pet_id'] = Variable<int>(petId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (documentDate.present) {
      map['document_date'] = Variable<String>(
        $DocumentsTable.$converterdocumentDate.toSql(documentDate.value),
      );
    }
    if (expiresOn.present) {
      map['expires_on'] = Variable<String>(
        $DocumentsTable.$converterexpiresOnn.toSql(expiresOn.value),
      );
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $DocumentsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $DocumentsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentsCompanion(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('title: $title, ')
          ..write('kind: $kind, ')
          ..write('documentDate: $documentDate, ')
          ..write('expiresOn: $expiresOn, ')
          ..write('filePath: $filePath, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ProcedureCategoriesTable extends ProcedureCategories
    with TableInfo<$ProcedureCategoriesTable, ProcedureCategoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProcedureCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emojiMeta = const VerificationMeta('emoji');
  @override
  late final GeneratedColumn<String> emoji = GeneratedColumn<String>(
    'emoji',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('📋'),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('other'),
  );
  static const VerificationMeta _systemKeyMeta = const VerificationMeta(
    'systemKey',
  );
  @override
  late final GeneratedColumn<String> systemKey = GeneratedColumn<String>(
    'system_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ProcedureCategoriesTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ProcedureCategoriesTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    emoji,
    kind,
    systemKey,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'procedure_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProcedureCategoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('emoji')) {
      context.handle(
        _emojiMeta,
        emoji.isAcceptableOrUnknown(data['emoji']!, _emojiMeta),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('system_key')) {
      context.handle(
        _systemKeyMeta,
        systemKey.isAcceptableOrUnknown(data['system_key']!, _systemKeyMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProcedureCategoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProcedureCategoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      emoji: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emoji'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      systemKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}system_key'],
      ),
      createdAt: $ProcedureCategoriesTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $ProcedureCategoriesTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $ProcedureCategoriesTable createAlias(String alias) {
    return $ProcedureCategoriesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcTimestampConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcTimestampConverter();
}

class ProcedureCategoryRow extends DataClass
    implements Insertable<ProcedureCategoryRow> {
  final int id;
  final String name;
  final String emoji;

  /// Тип для аналитики и выполнения: `walk | feeding | other`.
  final String kind;

  /// Ключ предустановленной категории: `walk | feeding | health`; null у кастомных.
  final String? systemKey;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ProcedureCategoryRow({
    required this.id,
    required this.name,
    required this.emoji,
    required this.kind,
    this.systemKey,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['emoji'] = Variable<String>(emoji);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || systemKey != null) {
      map['system_key'] = Variable<String>(systemKey);
    }
    {
      map['created_at'] = Variable<String>(
        $ProcedureCategoriesTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $ProcedureCategoriesTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  ProcedureCategoriesCompanion toCompanion(bool nullToAbsent) {
    return ProcedureCategoriesCompanion(
      id: Value(id),
      name: Value(name),
      emoji: Value(emoji),
      kind: Value(kind),
      systemKey: systemKey == null && nullToAbsent
          ? const Value.absent()
          : Value(systemKey),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProcedureCategoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProcedureCategoryRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      emoji: serializer.fromJson<String>(json['emoji']),
      kind: serializer.fromJson<String>(json['kind']),
      systemKey: serializer.fromJson<String?>(json['systemKey']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'emoji': serializer.toJson<String>(emoji),
      'kind': serializer.toJson<String>(kind),
      'systemKey': serializer.toJson<String?>(systemKey),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ProcedureCategoryRow copyWith({
    int? id,
    String? name,
    String? emoji,
    String? kind,
    Value<String?> systemKey = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ProcedureCategoryRow(
    id: id ?? this.id,
    name: name ?? this.name,
    emoji: emoji ?? this.emoji,
    kind: kind ?? this.kind,
    systemKey: systemKey.present ? systemKey.value : this.systemKey,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ProcedureCategoryRow copyWithCompanion(ProcedureCategoriesCompanion data) {
    return ProcedureCategoryRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      emoji: data.emoji.present ? data.emoji.value : this.emoji,
      kind: data.kind.present ? data.kind.value : this.kind,
      systemKey: data.systemKey.present ? data.systemKey.value : this.systemKey,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProcedureCategoryRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('emoji: $emoji, ')
          ..write('kind: $kind, ')
          ..write('systemKey: $systemKey, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, emoji, kind, systemKey, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProcedureCategoryRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.emoji == this.emoji &&
          other.kind == this.kind &&
          other.systemKey == this.systemKey &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProcedureCategoriesCompanion
    extends UpdateCompanion<ProcedureCategoryRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> emoji;
  final Value<String> kind;
  final Value<String?> systemKey;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ProcedureCategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.emoji = const Value.absent(),
    this.kind = const Value.absent(),
    this.systemKey = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ProcedureCategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.emoji = const Value.absent(),
    this.kind = const Value.absent(),
    this.systemKey = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ProcedureCategoryRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? emoji,
    Expression<String>? kind,
    Expression<String>? systemKey,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (emoji != null) 'emoji': emoji,
      if (kind != null) 'kind': kind,
      if (systemKey != null) 'system_key': systemKey,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ProcedureCategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? emoji,
    Value<String>? kind,
    Value<String?>? systemKey,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ProcedureCategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      emoji: emoji ?? this.emoji,
      kind: kind ?? this.kind,
      systemKey: systemKey ?? this.systemKey,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (emoji.present) {
      map['emoji'] = Variable<String>(emoji.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (systemKey.present) {
      map['system_key'] = Variable<String>(systemKey.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $ProcedureCategoriesTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $ProcedureCategoriesTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProcedureCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('emoji: $emoji, ')
          ..write('kind: $kind, ')
          ..write('systemKey: $systemKey, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $MedicinesTable extends Medicines
    with TableInfo<$MedicinesTable, MedicineRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($MedicinesTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($MedicinesTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medicines';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicineRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicineRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicineRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      createdAt: $MedicinesTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $MedicinesTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $MedicinesTable createAlias(String alias) {
    return $MedicinesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcTimestampConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcTimestampConverter();
}

class MedicineRow extends DataClass implements Insertable<MedicineRow> {
  final int id;
  final String name;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;
  const MedicineRow({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    {
      map['created_at'] = Variable<String>(
        $MedicinesTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $MedicinesTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  MedicinesCompanion toCompanion(bool nullToAbsent) {
    return MedicinesCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MedicineRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicineRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MedicineRow copyWith({
    int? id,
    String? name,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => MedicineRow(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MedicineRow copyWithCompanion(MedicinesCompanion data) {
    return MedicineRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicineRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, description, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicineRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MedicinesCompanion extends UpdateCompanion<MedicineRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> description;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const MedicinesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MedicinesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MedicineRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MedicinesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? description,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return MedicinesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $MedicinesTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $MedicinesTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicinesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ProceduresTable extends Procedures
    with TableInfo<$ProceduresTable, ProcedureRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProceduresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES procedure_categories (id)',
    ),
  );
  static const VerificationMeta _petIdMeta = const VerificationMeta('petId');
  @override
  late final GeneratedColumn<int> petId = GeneratedColumn<int>(
    'pet_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pets (id)',
    ),
  );
  static const VerificationMeta _medicineIdMeta = const VerificationMeta(
    'medicineId',
  );
  @override
  late final GeneratedColumn<int> medicineId = GeneratedColumn<int>(
    'medicine_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES medicines (id)',
    ),
  );
  static const VerificationMeta _healthKindMeta = const VerificationMeta(
    'healthKind',
  );
  @override
  late final GeneratedColumn<String> healthKind = GeneratedColumn<String>(
    'health_kind',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _scheduleTypeMeta = const VerificationMeta(
    'scheduleType',
  );
  @override
  late final GeneratedColumn<String> scheduleType = GeneratedColumn<String>(
    'schedule_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intervalValueMeta = const VerificationMeta(
    'intervalValue',
  );
  @override
  late final GeneratedColumn<int> intervalValue = GeneratedColumn<int>(
    'interval_value',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _intervalUnitMeta = const VerificationMeta(
    'intervalUnit',
  );
  @override
  late final GeneratedColumn<String> intervalUnit = GeneratedColumn<String>(
    'interval_unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _intervalAnchorMeta = const VerificationMeta(
    'intervalAnchor',
  );
  @override
  late final GeneratedColumn<String> intervalAnchor = GeneratedColumn<String>(
    'interval_anchor',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weekdaysMaskMeta = const VerificationMeta(
    'weekdaysMask',
  );
  @override
  late final GeneratedColumn<int> weekdaysMask = GeneratedColumn<int>(
    'weekdays_mask',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _timesJsonMeta = const VerificationMeta(
    'timesJson',
  );
  @override
  late final GeneratedColumn<String> timesJson = GeneratedColumn<String>(
    'times_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> startDate =
      GeneratedColumn<String>(
        'start_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($ProceduresTable.$converterstartDate);
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate?, String> endDate =
      GeneratedColumn<String>(
        'end_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<LocalDate?>($ProceduresTable.$converterendDaten);
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _requiresDataMeta = const VerificationMeta(
    'requiresData',
  );
  @override
  late final GeneratedColumn<bool> requiresData = GeneratedColumn<bool>(
    'requires_data',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("requires_data" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _showOnHomeMeta = const VerificationMeta(
    'showOnHome',
  );
  @override
  late final GeneratedColumn<bool> showOnHome = GeneratedColumn<bool>(
    'show_on_home',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_on_home" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ProceduresTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> updatedAt =
      GeneratedColumn<String>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ProceduresTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    petId,
    medicineId,
    healthKind,
    title,
    notes,
    scheduleType,
    intervalValue,
    intervalUnit,
    intervalAnchor,
    weekdaysMask,
    timesJson,
    startDate,
    endDate,
    active,
    requiresData,
    showOnHome,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'procedures';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProcedureRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('pet_id')) {
      context.handle(
        _petIdMeta,
        petId.isAcceptableOrUnknown(data['pet_id']!, _petIdMeta),
      );
    }
    if (data.containsKey('medicine_id')) {
      context.handle(
        _medicineIdMeta,
        medicineId.isAcceptableOrUnknown(data['medicine_id']!, _medicineIdMeta),
      );
    }
    if (data.containsKey('health_kind')) {
      context.handle(
        _healthKindMeta,
        healthKind.isAcceptableOrUnknown(data['health_kind']!, _healthKindMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('schedule_type')) {
      context.handle(
        _scheduleTypeMeta,
        scheduleType.isAcceptableOrUnknown(
          data['schedule_type']!,
          _scheduleTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduleTypeMeta);
    }
    if (data.containsKey('interval_value')) {
      context.handle(
        _intervalValueMeta,
        intervalValue.isAcceptableOrUnknown(
          data['interval_value']!,
          _intervalValueMeta,
        ),
      );
    }
    if (data.containsKey('interval_unit')) {
      context.handle(
        _intervalUnitMeta,
        intervalUnit.isAcceptableOrUnknown(
          data['interval_unit']!,
          _intervalUnitMeta,
        ),
      );
    }
    if (data.containsKey('interval_anchor')) {
      context.handle(
        _intervalAnchorMeta,
        intervalAnchor.isAcceptableOrUnknown(
          data['interval_anchor']!,
          _intervalAnchorMeta,
        ),
      );
    }
    if (data.containsKey('weekdays_mask')) {
      context.handle(
        _weekdaysMaskMeta,
        weekdaysMask.isAcceptableOrUnknown(
          data['weekdays_mask']!,
          _weekdaysMaskMeta,
        ),
      );
    }
    if (data.containsKey('times_json')) {
      context.handle(
        _timesJsonMeta,
        timesJson.isAcceptableOrUnknown(data['times_json']!, _timesJsonMeta),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    if (data.containsKey('requires_data')) {
      context.handle(
        _requiresDataMeta,
        requiresData.isAcceptableOrUnknown(
          data['requires_data']!,
          _requiresDataMeta,
        ),
      );
    }
    if (data.containsKey('show_on_home')) {
      context.handle(
        _showOnHomeMeta,
        showOnHome.isAcceptableOrUnknown(
          data['show_on_home']!,
          _showOnHomeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProcedureRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProcedureRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      petId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pet_id'],
      ),
      medicineId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}medicine_id'],
      ),
      healthKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}health_kind'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      scheduleType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_type'],
      )!,
      intervalValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_value'],
      ),
      intervalUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}interval_unit'],
      ),
      intervalAnchor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}interval_anchor'],
      ),
      weekdaysMask: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekdays_mask'],
      )!,
      timesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}times_json'],
      )!,
      startDate: $ProceduresTable.$converterstartDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}start_date'],
        )!,
      ),
      endDate: $ProceduresTable.$converterendDaten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}end_date'],
        ),
      ),
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      requiresData: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}requires_data'],
      )!,
      showOnHome: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_on_home'],
      )!,
      createdAt: $ProceduresTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $ProceduresTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $ProceduresTable createAlias(String alias) {
    return $ProceduresTable(attachedDatabase, alias);
  }

  static TypeConverter<LocalDate, String> $converterstartDate =
      const LocalDateConverter();
  static TypeConverter<LocalDate, String> $converterendDate =
      const LocalDateConverter();
  static TypeConverter<LocalDate?, String?> $converterendDaten =
      NullAwareTypeConverter.wrap($converterendDate);
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcTimestampConverter();
  static TypeConverter<DateTime, String> $converterupdatedAt =
      const UtcTimestampConverter();
}

class ProcedureRow extends DataClass implements Insertable<ProcedureRow> {
  final int id;
  final int categoryId;
  final int? petId;
  final int? medicineId;

  /// Подкатегория процедуры здоровья: `vaccination | deworming | parasite | checkup | other`.
  final String? healthKind;
  final String title;
  final String notes;

  /// `daily | weekly | interval`.
  final String scheduleType;

  /// Интервал: каждые N дней/недель/месяцев.
  final int? intervalValue;
  final String? intervalUnit;

  /// Для интервала: `fixed` (от даты старта) или `completion` (от выполнения).
  final String? intervalAnchor;

  /// Битовая маска дней недели для `weekly` (бит 0 — пн … бит 6 — вс).
  final int weekdaysMask;

  /// Времена слотов в формате JSON `["08:00","14:00"]`.
  final String timesJson;
  final LocalDate startDate;
  final LocalDate? endDate;
  final bool active;
  final bool requiresData;
  final bool showOnHome;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ProcedureRow({
    required this.id,
    required this.categoryId,
    this.petId,
    this.medicineId,
    this.healthKind,
    required this.title,
    required this.notes,
    required this.scheduleType,
    this.intervalValue,
    this.intervalUnit,
    this.intervalAnchor,
    required this.weekdaysMask,
    required this.timesJson,
    required this.startDate,
    this.endDate,
    required this.active,
    required this.requiresData,
    required this.showOnHome,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['category_id'] = Variable<int>(categoryId);
    if (!nullToAbsent || petId != null) {
      map['pet_id'] = Variable<int>(petId);
    }
    if (!nullToAbsent || medicineId != null) {
      map['medicine_id'] = Variable<int>(medicineId);
    }
    if (!nullToAbsent || healthKind != null) {
      map['health_kind'] = Variable<String>(healthKind);
    }
    map['title'] = Variable<String>(title);
    map['notes'] = Variable<String>(notes);
    map['schedule_type'] = Variable<String>(scheduleType);
    if (!nullToAbsent || intervalValue != null) {
      map['interval_value'] = Variable<int>(intervalValue);
    }
    if (!nullToAbsent || intervalUnit != null) {
      map['interval_unit'] = Variable<String>(intervalUnit);
    }
    if (!nullToAbsent || intervalAnchor != null) {
      map['interval_anchor'] = Variable<String>(intervalAnchor);
    }
    map['weekdays_mask'] = Variable<int>(weekdaysMask);
    map['times_json'] = Variable<String>(timesJson);
    {
      map['start_date'] = Variable<String>(
        $ProceduresTable.$converterstartDate.toSql(startDate),
      );
    }
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<String>(
        $ProceduresTable.$converterendDaten.toSql(endDate),
      );
    }
    map['active'] = Variable<bool>(active);
    map['requires_data'] = Variable<bool>(requiresData);
    map['show_on_home'] = Variable<bool>(showOnHome);
    {
      map['created_at'] = Variable<String>(
        $ProceduresTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<String>(
        $ProceduresTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  ProceduresCompanion toCompanion(bool nullToAbsent) {
    return ProceduresCompanion(
      id: Value(id),
      categoryId: Value(categoryId),
      petId: petId == null && nullToAbsent
          ? const Value.absent()
          : Value(petId),
      medicineId: medicineId == null && nullToAbsent
          ? const Value.absent()
          : Value(medicineId),
      healthKind: healthKind == null && nullToAbsent
          ? const Value.absent()
          : Value(healthKind),
      title: Value(title),
      notes: Value(notes),
      scheduleType: Value(scheduleType),
      intervalValue: intervalValue == null && nullToAbsent
          ? const Value.absent()
          : Value(intervalValue),
      intervalUnit: intervalUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(intervalUnit),
      intervalAnchor: intervalAnchor == null && nullToAbsent
          ? const Value.absent()
          : Value(intervalAnchor),
      weekdaysMask: Value(weekdaysMask),
      timesJson: Value(timesJson),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      active: Value(active),
      requiresData: Value(requiresData),
      showOnHome: Value(showOnHome),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProcedureRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProcedureRow(
      id: serializer.fromJson<int>(json['id']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      petId: serializer.fromJson<int?>(json['petId']),
      medicineId: serializer.fromJson<int?>(json['medicineId']),
      healthKind: serializer.fromJson<String?>(json['healthKind']),
      title: serializer.fromJson<String>(json['title']),
      notes: serializer.fromJson<String>(json['notes']),
      scheduleType: serializer.fromJson<String>(json['scheduleType']),
      intervalValue: serializer.fromJson<int?>(json['intervalValue']),
      intervalUnit: serializer.fromJson<String?>(json['intervalUnit']),
      intervalAnchor: serializer.fromJson<String?>(json['intervalAnchor']),
      weekdaysMask: serializer.fromJson<int>(json['weekdaysMask']),
      timesJson: serializer.fromJson<String>(json['timesJson']),
      startDate: serializer.fromJson<LocalDate>(json['startDate']),
      endDate: serializer.fromJson<LocalDate?>(json['endDate']),
      active: serializer.fromJson<bool>(json['active']),
      requiresData: serializer.fromJson<bool>(json['requiresData']),
      showOnHome: serializer.fromJson<bool>(json['showOnHome']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'categoryId': serializer.toJson<int>(categoryId),
      'petId': serializer.toJson<int?>(petId),
      'medicineId': serializer.toJson<int?>(medicineId),
      'healthKind': serializer.toJson<String?>(healthKind),
      'title': serializer.toJson<String>(title),
      'notes': serializer.toJson<String>(notes),
      'scheduleType': serializer.toJson<String>(scheduleType),
      'intervalValue': serializer.toJson<int?>(intervalValue),
      'intervalUnit': serializer.toJson<String?>(intervalUnit),
      'intervalAnchor': serializer.toJson<String?>(intervalAnchor),
      'weekdaysMask': serializer.toJson<int>(weekdaysMask),
      'timesJson': serializer.toJson<String>(timesJson),
      'startDate': serializer.toJson<LocalDate>(startDate),
      'endDate': serializer.toJson<LocalDate?>(endDate),
      'active': serializer.toJson<bool>(active),
      'requiresData': serializer.toJson<bool>(requiresData),
      'showOnHome': serializer.toJson<bool>(showOnHome),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ProcedureRow copyWith({
    int? id,
    int? categoryId,
    Value<int?> petId = const Value.absent(),
    Value<int?> medicineId = const Value.absent(),
    Value<String?> healthKind = const Value.absent(),
    String? title,
    String? notes,
    String? scheduleType,
    Value<int?> intervalValue = const Value.absent(),
    Value<String?> intervalUnit = const Value.absent(),
    Value<String?> intervalAnchor = const Value.absent(),
    int? weekdaysMask,
    String? timesJson,
    LocalDate? startDate,
    Value<LocalDate?> endDate = const Value.absent(),
    bool? active,
    bool? requiresData,
    bool? showOnHome,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ProcedureRow(
    id: id ?? this.id,
    categoryId: categoryId ?? this.categoryId,
    petId: petId.present ? petId.value : this.petId,
    medicineId: medicineId.present ? medicineId.value : this.medicineId,
    healthKind: healthKind.present ? healthKind.value : this.healthKind,
    title: title ?? this.title,
    notes: notes ?? this.notes,
    scheduleType: scheduleType ?? this.scheduleType,
    intervalValue: intervalValue.present
        ? intervalValue.value
        : this.intervalValue,
    intervalUnit: intervalUnit.present ? intervalUnit.value : this.intervalUnit,
    intervalAnchor: intervalAnchor.present
        ? intervalAnchor.value
        : this.intervalAnchor,
    weekdaysMask: weekdaysMask ?? this.weekdaysMask,
    timesJson: timesJson ?? this.timesJson,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    active: active ?? this.active,
    requiresData: requiresData ?? this.requiresData,
    showOnHome: showOnHome ?? this.showOnHome,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ProcedureRow copyWithCompanion(ProceduresCompanion data) {
    return ProcedureRow(
      id: data.id.present ? data.id.value : this.id,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      petId: data.petId.present ? data.petId.value : this.petId,
      medicineId: data.medicineId.present
          ? data.medicineId.value
          : this.medicineId,
      healthKind: data.healthKind.present
          ? data.healthKind.value
          : this.healthKind,
      title: data.title.present ? data.title.value : this.title,
      notes: data.notes.present ? data.notes.value : this.notes,
      scheduleType: data.scheduleType.present
          ? data.scheduleType.value
          : this.scheduleType,
      intervalValue: data.intervalValue.present
          ? data.intervalValue.value
          : this.intervalValue,
      intervalUnit: data.intervalUnit.present
          ? data.intervalUnit.value
          : this.intervalUnit,
      intervalAnchor: data.intervalAnchor.present
          ? data.intervalAnchor.value
          : this.intervalAnchor,
      weekdaysMask: data.weekdaysMask.present
          ? data.weekdaysMask.value
          : this.weekdaysMask,
      timesJson: data.timesJson.present ? data.timesJson.value : this.timesJson,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      active: data.active.present ? data.active.value : this.active,
      requiresData: data.requiresData.present
          ? data.requiresData.value
          : this.requiresData,
      showOnHome: data.showOnHome.present
          ? data.showOnHome.value
          : this.showOnHome,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProcedureRow(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('petId: $petId, ')
          ..write('medicineId: $medicineId, ')
          ..write('healthKind: $healthKind, ')
          ..write('title: $title, ')
          ..write('notes: $notes, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('intervalValue: $intervalValue, ')
          ..write('intervalUnit: $intervalUnit, ')
          ..write('intervalAnchor: $intervalAnchor, ')
          ..write('weekdaysMask: $weekdaysMask, ')
          ..write('timesJson: $timesJson, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('active: $active, ')
          ..write('requiresData: $requiresData, ')
          ..write('showOnHome: $showOnHome, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    categoryId,
    petId,
    medicineId,
    healthKind,
    title,
    notes,
    scheduleType,
    intervalValue,
    intervalUnit,
    intervalAnchor,
    weekdaysMask,
    timesJson,
    startDate,
    endDate,
    active,
    requiresData,
    showOnHome,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProcedureRow &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.petId == this.petId &&
          other.medicineId == this.medicineId &&
          other.healthKind == this.healthKind &&
          other.title == this.title &&
          other.notes == this.notes &&
          other.scheduleType == this.scheduleType &&
          other.intervalValue == this.intervalValue &&
          other.intervalUnit == this.intervalUnit &&
          other.intervalAnchor == this.intervalAnchor &&
          other.weekdaysMask == this.weekdaysMask &&
          other.timesJson == this.timesJson &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.active == this.active &&
          other.requiresData == this.requiresData &&
          other.showOnHome == this.showOnHome &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProceduresCompanion extends UpdateCompanion<ProcedureRow> {
  final Value<int> id;
  final Value<int> categoryId;
  final Value<int?> petId;
  final Value<int?> medicineId;
  final Value<String?> healthKind;
  final Value<String> title;
  final Value<String> notes;
  final Value<String> scheduleType;
  final Value<int?> intervalValue;
  final Value<String?> intervalUnit;
  final Value<String?> intervalAnchor;
  final Value<int> weekdaysMask;
  final Value<String> timesJson;
  final Value<LocalDate> startDate;
  final Value<LocalDate?> endDate;
  final Value<bool> active;
  final Value<bool> requiresData;
  final Value<bool> showOnHome;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ProceduresCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.petId = const Value.absent(),
    this.medicineId = const Value.absent(),
    this.healthKind = const Value.absent(),
    this.title = const Value.absent(),
    this.notes = const Value.absent(),
    this.scheduleType = const Value.absent(),
    this.intervalValue = const Value.absent(),
    this.intervalUnit = const Value.absent(),
    this.intervalAnchor = const Value.absent(),
    this.weekdaysMask = const Value.absent(),
    this.timesJson = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.active = const Value.absent(),
    this.requiresData = const Value.absent(),
    this.showOnHome = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ProceduresCompanion.insert({
    this.id = const Value.absent(),
    required int categoryId,
    this.petId = const Value.absent(),
    this.medicineId = const Value.absent(),
    this.healthKind = const Value.absent(),
    required String title,
    this.notes = const Value.absent(),
    required String scheduleType,
    this.intervalValue = const Value.absent(),
    this.intervalUnit = const Value.absent(),
    this.intervalAnchor = const Value.absent(),
    this.weekdaysMask = const Value.absent(),
    this.timesJson = const Value.absent(),
    required LocalDate startDate,
    this.endDate = const Value.absent(),
    this.active = const Value.absent(),
    this.requiresData = const Value.absent(),
    this.showOnHome = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : categoryId = Value(categoryId),
       title = Value(title),
       scheduleType = Value(scheduleType),
       startDate = Value(startDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ProcedureRow> custom({
    Expression<int>? id,
    Expression<int>? categoryId,
    Expression<int>? petId,
    Expression<int>? medicineId,
    Expression<String>? healthKind,
    Expression<String>? title,
    Expression<String>? notes,
    Expression<String>? scheduleType,
    Expression<int>? intervalValue,
    Expression<String>? intervalUnit,
    Expression<String>? intervalAnchor,
    Expression<int>? weekdaysMask,
    Expression<String>? timesJson,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<bool>? active,
    Expression<bool>? requiresData,
    Expression<bool>? showOnHome,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (petId != null) 'pet_id': petId,
      if (medicineId != null) 'medicine_id': medicineId,
      if (healthKind != null) 'health_kind': healthKind,
      if (title != null) 'title': title,
      if (notes != null) 'notes': notes,
      if (scheduleType != null) 'schedule_type': scheduleType,
      if (intervalValue != null) 'interval_value': intervalValue,
      if (intervalUnit != null) 'interval_unit': intervalUnit,
      if (intervalAnchor != null) 'interval_anchor': intervalAnchor,
      if (weekdaysMask != null) 'weekdays_mask': weekdaysMask,
      if (timesJson != null) 'times_json': timesJson,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (active != null) 'active': active,
      if (requiresData != null) 'requires_data': requiresData,
      if (showOnHome != null) 'show_on_home': showOnHome,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ProceduresCompanion copyWith({
    Value<int>? id,
    Value<int>? categoryId,
    Value<int?>? petId,
    Value<int?>? medicineId,
    Value<String?>? healthKind,
    Value<String>? title,
    Value<String>? notes,
    Value<String>? scheduleType,
    Value<int?>? intervalValue,
    Value<String?>? intervalUnit,
    Value<String?>? intervalAnchor,
    Value<int>? weekdaysMask,
    Value<String>? timesJson,
    Value<LocalDate>? startDate,
    Value<LocalDate?>? endDate,
    Value<bool>? active,
    Value<bool>? requiresData,
    Value<bool>? showOnHome,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ProceduresCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      petId: petId ?? this.petId,
      medicineId: medicineId ?? this.medicineId,
      healthKind: healthKind ?? this.healthKind,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      scheduleType: scheduleType ?? this.scheduleType,
      intervalValue: intervalValue ?? this.intervalValue,
      intervalUnit: intervalUnit ?? this.intervalUnit,
      intervalAnchor: intervalAnchor ?? this.intervalAnchor,
      weekdaysMask: weekdaysMask ?? this.weekdaysMask,
      timesJson: timesJson ?? this.timesJson,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      active: active ?? this.active,
      requiresData: requiresData ?? this.requiresData,
      showOnHome: showOnHome ?? this.showOnHome,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (petId.present) {
      map['pet_id'] = Variable<int>(petId.value);
    }
    if (medicineId.present) {
      map['medicine_id'] = Variable<int>(medicineId.value);
    }
    if (healthKind.present) {
      map['health_kind'] = Variable<String>(healthKind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (scheduleType.present) {
      map['schedule_type'] = Variable<String>(scheduleType.value);
    }
    if (intervalValue.present) {
      map['interval_value'] = Variable<int>(intervalValue.value);
    }
    if (intervalUnit.present) {
      map['interval_unit'] = Variable<String>(intervalUnit.value);
    }
    if (intervalAnchor.present) {
      map['interval_anchor'] = Variable<String>(intervalAnchor.value);
    }
    if (weekdaysMask.present) {
      map['weekdays_mask'] = Variable<int>(weekdaysMask.value);
    }
    if (timesJson.present) {
      map['times_json'] = Variable<String>(timesJson.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(
        $ProceduresTable.$converterstartDate.toSql(startDate.value),
      );
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(
        $ProceduresTable.$converterendDaten.toSql(endDate.value),
      );
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (requiresData.present) {
      map['requires_data'] = Variable<bool>(requiresData.value);
    }
    if (showOnHome.present) {
      map['show_on_home'] = Variable<bool>(showOnHome.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $ProceduresTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(
        $ProceduresTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProceduresCompanion(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('petId: $petId, ')
          ..write('medicineId: $medicineId, ')
          ..write('healthKind: $healthKind, ')
          ..write('title: $title, ')
          ..write('notes: $notes, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('intervalValue: $intervalValue, ')
          ..write('intervalUnit: $intervalUnit, ')
          ..write('intervalAnchor: $intervalAnchor, ')
          ..write('weekdaysMask: $weekdaysMask, ')
          ..write('timesJson: $timesJson, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('active: $active, ')
          ..write('requiresData: $requiresData, ')
          ..write('showOnHome: $showOnHome, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ProcedureOccurrencesTable extends ProcedureOccurrences
    with TableInfo<$ProcedureOccurrencesTable, ProcedureOccurrenceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProcedureOccurrencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _procedureIdMeta = const VerificationMeta(
    'procedureId',
  );
  @override
  late final GeneratedColumn<int> procedureId = GeneratedColumn<int>(
    'procedure_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES procedures (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> scheduledAt =
      GeneratedColumn<String>(
        'scheduled_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>(
        $ProcedureOccurrencesTable.$converterscheduledAt,
      );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> dueDate =
      GeneratedColumn<String>(
        'due_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($ProcedureOccurrencesTable.$converterdueDate);
  static const VerificationMeta _slotIndexMeta = const VerificationMeta(
    'slotIndex',
  );
  @override
  late final GeneratedColumn<int> slotIndex = GeneratedColumn<int>(
    'slot_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('planned'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> completedAt =
      GeneratedColumn<String>(
        'completed_at',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>(
        $ProcedureOccurrencesTable.$convertercompletedAtn,
      );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _durationMinutesMeta = const VerificationMeta(
    'durationMinutes',
  );
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
    'duration_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountGramsMeta = const VerificationMeta(
    'amountGrams',
  );
  @override
  late final GeneratedColumn<int> amountGrams = GeneratedColumn<int>(
    'amount_grams',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> createdAt =
      GeneratedColumn<String>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ProcedureOccurrencesTable.$convertercreatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    procedureId,
    scheduledAt,
    dueDate,
    slotIndex,
    status,
    completedAt,
    note,
    durationMinutes,
    amountGrams,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'procedure_occurrences';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProcedureOccurrenceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('procedure_id')) {
      context.handle(
        _procedureIdMeta,
        procedureId.isAcceptableOrUnknown(
          data['procedure_id']!,
          _procedureIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_procedureIdMeta);
    }
    if (data.containsKey('slot_index')) {
      context.handle(
        _slotIndexMeta,
        slotIndex.isAcceptableOrUnknown(data['slot_index']!, _slotIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_slotIndexMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
        _durationMinutesMeta,
        durationMinutes.isAcceptableOrUnknown(
          data['duration_minutes']!,
          _durationMinutesMeta,
        ),
      );
    }
    if (data.containsKey('amount_grams')) {
      context.handle(
        _amountGramsMeta,
        amountGrams.isAcceptableOrUnknown(
          data['amount_grams']!,
          _amountGramsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProcedureOccurrenceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProcedureOccurrenceRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      procedureId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}procedure_id'],
      )!,
      scheduledAt: $ProcedureOccurrencesTable.$converterscheduledAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}scheduled_at'],
        )!,
      ),
      dueDate: $ProcedureOccurrencesTable.$converterdueDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}due_date'],
        )!,
      ),
      slotIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slot_index'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      completedAt: $ProcedureOccurrencesTable.$convertercompletedAtn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}completed_at'],
        ),
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      durationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_minutes'],
      ),
      amountGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_grams'],
      ),
      createdAt: $ProcedureOccurrencesTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}created_at'],
        )!,
      ),
    );
  }

  @override
  $ProcedureOccurrencesTable createAlias(String alias) {
    return $ProcedureOccurrencesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterscheduledAt =
      const UtcTimestampConverter();
  static TypeConverter<LocalDate, String> $converterdueDate =
      const LocalDateConverter();
  static TypeConverter<DateTime, String> $convertercompletedAt =
      const UtcTimestampConverter();
  static TypeConverter<DateTime?, String?> $convertercompletedAtn =
      NullAwareTypeConverter.wrap($convertercompletedAt);
  static TypeConverter<DateTime, String> $convertercreatedAt =
      const UtcTimestampConverter();
}

class ProcedureOccurrenceRow extends DataClass
    implements Insertable<ProcedureOccurrenceRow> {
  final int id;
  final int procedureId;
  final DateTime scheduledAt;
  final LocalDate dueDate;
  final int slotIndex;

  /// `planned | done | skipped`.
  final String status;
  final DateTime? completedAt;
  final String note;

  /// Введено при выполнении прогулки (минуты).
  final int? durationMinutes;

  /// Введено при выполнении кормления (граммы).
  final int? amountGrams;
  final DateTime createdAt;
  const ProcedureOccurrenceRow({
    required this.id,
    required this.procedureId,
    required this.scheduledAt,
    required this.dueDate,
    required this.slotIndex,
    required this.status,
    this.completedAt,
    required this.note,
    this.durationMinutes,
    this.amountGrams,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['procedure_id'] = Variable<int>(procedureId);
    {
      map['scheduled_at'] = Variable<String>(
        $ProcedureOccurrencesTable.$converterscheduledAt.toSql(scheduledAt),
      );
    }
    {
      map['due_date'] = Variable<String>(
        $ProcedureOccurrencesTable.$converterdueDate.toSql(dueDate),
      );
    }
    map['slot_index'] = Variable<int>(slotIndex);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<String>(
        $ProcedureOccurrencesTable.$convertercompletedAtn.toSql(completedAt),
      );
    }
    map['note'] = Variable<String>(note);
    if (!nullToAbsent || durationMinutes != null) {
      map['duration_minutes'] = Variable<int>(durationMinutes);
    }
    if (!nullToAbsent || amountGrams != null) {
      map['amount_grams'] = Variable<int>(amountGrams);
    }
    {
      map['created_at'] = Variable<String>(
        $ProcedureOccurrencesTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    return map;
  }

  ProcedureOccurrencesCompanion toCompanion(bool nullToAbsent) {
    return ProcedureOccurrencesCompanion(
      id: Value(id),
      procedureId: Value(procedureId),
      scheduledAt: Value(scheduledAt),
      dueDate: Value(dueDate),
      slotIndex: Value(slotIndex),
      status: Value(status),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      note: Value(note),
      durationMinutes: durationMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMinutes),
      amountGrams: amountGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(amountGrams),
      createdAt: Value(createdAt),
    );
  }

  factory ProcedureOccurrenceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProcedureOccurrenceRow(
      id: serializer.fromJson<int>(json['id']),
      procedureId: serializer.fromJson<int>(json['procedureId']),
      scheduledAt: serializer.fromJson<DateTime>(json['scheduledAt']),
      dueDate: serializer.fromJson<LocalDate>(json['dueDate']),
      slotIndex: serializer.fromJson<int>(json['slotIndex']),
      status: serializer.fromJson<String>(json['status']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      note: serializer.fromJson<String>(json['note']),
      durationMinutes: serializer.fromJson<int?>(json['durationMinutes']),
      amountGrams: serializer.fromJson<int?>(json['amountGrams']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'procedureId': serializer.toJson<int>(procedureId),
      'scheduledAt': serializer.toJson<DateTime>(scheduledAt),
      'dueDate': serializer.toJson<LocalDate>(dueDate),
      'slotIndex': serializer.toJson<int>(slotIndex),
      'status': serializer.toJson<String>(status),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'note': serializer.toJson<String>(note),
      'durationMinutes': serializer.toJson<int?>(durationMinutes),
      'amountGrams': serializer.toJson<int?>(amountGrams),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ProcedureOccurrenceRow copyWith({
    int? id,
    int? procedureId,
    DateTime? scheduledAt,
    LocalDate? dueDate,
    int? slotIndex,
    String? status,
    Value<DateTime?> completedAt = const Value.absent(),
    String? note,
    Value<int?> durationMinutes = const Value.absent(),
    Value<int?> amountGrams = const Value.absent(),
    DateTime? createdAt,
  }) => ProcedureOccurrenceRow(
    id: id ?? this.id,
    procedureId: procedureId ?? this.procedureId,
    scheduledAt: scheduledAt ?? this.scheduledAt,
    dueDate: dueDate ?? this.dueDate,
    slotIndex: slotIndex ?? this.slotIndex,
    status: status ?? this.status,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    note: note ?? this.note,
    durationMinutes: durationMinutes.present
        ? durationMinutes.value
        : this.durationMinutes,
    amountGrams: amountGrams.present ? amountGrams.value : this.amountGrams,
    createdAt: createdAt ?? this.createdAt,
  );
  ProcedureOccurrenceRow copyWithCompanion(ProcedureOccurrencesCompanion data) {
    return ProcedureOccurrenceRow(
      id: data.id.present ? data.id.value : this.id,
      procedureId: data.procedureId.present
          ? data.procedureId.value
          : this.procedureId,
      scheduledAt: data.scheduledAt.present
          ? data.scheduledAt.value
          : this.scheduledAt,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      slotIndex: data.slotIndex.present ? data.slotIndex.value : this.slotIndex,
      status: data.status.present ? data.status.value : this.status,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      note: data.note.present ? data.note.value : this.note,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      amountGrams: data.amountGrams.present
          ? data.amountGrams.value
          : this.amountGrams,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProcedureOccurrenceRow(')
          ..write('id: $id, ')
          ..write('procedureId: $procedureId, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('dueDate: $dueDate, ')
          ..write('slotIndex: $slotIndex, ')
          ..write('status: $status, ')
          ..write('completedAt: $completedAt, ')
          ..write('note: $note, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('amountGrams: $amountGrams, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    procedureId,
    scheduledAt,
    dueDate,
    slotIndex,
    status,
    completedAt,
    note,
    durationMinutes,
    amountGrams,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProcedureOccurrenceRow &&
          other.id == this.id &&
          other.procedureId == this.procedureId &&
          other.scheduledAt == this.scheduledAt &&
          other.dueDate == this.dueDate &&
          other.slotIndex == this.slotIndex &&
          other.status == this.status &&
          other.completedAt == this.completedAt &&
          other.note == this.note &&
          other.durationMinutes == this.durationMinutes &&
          other.amountGrams == this.amountGrams &&
          other.createdAt == this.createdAt);
}

class ProcedureOccurrencesCompanion
    extends UpdateCompanion<ProcedureOccurrenceRow> {
  final Value<int> id;
  final Value<int> procedureId;
  final Value<DateTime> scheduledAt;
  final Value<LocalDate> dueDate;
  final Value<int> slotIndex;
  final Value<String> status;
  final Value<DateTime?> completedAt;
  final Value<String> note;
  final Value<int?> durationMinutes;
  final Value<int?> amountGrams;
  final Value<DateTime> createdAt;
  const ProcedureOccurrencesCompanion({
    this.id = const Value.absent(),
    this.procedureId = const Value.absent(),
    this.scheduledAt = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.slotIndex = const Value.absent(),
    this.status = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.note = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.amountGrams = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ProcedureOccurrencesCompanion.insert({
    this.id = const Value.absent(),
    required int procedureId,
    required DateTime scheduledAt,
    required LocalDate dueDate,
    required int slotIndex,
    this.status = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.note = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.amountGrams = const Value.absent(),
    required DateTime createdAt,
  }) : procedureId = Value(procedureId),
       scheduledAt = Value(scheduledAt),
       dueDate = Value(dueDate),
       slotIndex = Value(slotIndex),
       createdAt = Value(createdAt);
  static Insertable<ProcedureOccurrenceRow> custom({
    Expression<int>? id,
    Expression<int>? procedureId,
    Expression<String>? scheduledAt,
    Expression<String>? dueDate,
    Expression<int>? slotIndex,
    Expression<String>? status,
    Expression<String>? completedAt,
    Expression<String>? note,
    Expression<int>? durationMinutes,
    Expression<int>? amountGrams,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (procedureId != null) 'procedure_id': procedureId,
      if (scheduledAt != null) 'scheduled_at': scheduledAt,
      if (dueDate != null) 'due_date': dueDate,
      if (slotIndex != null) 'slot_index': slotIndex,
      if (status != null) 'status': status,
      if (completedAt != null) 'completed_at': completedAt,
      if (note != null) 'note': note,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (amountGrams != null) 'amount_grams': amountGrams,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ProcedureOccurrencesCompanion copyWith({
    Value<int>? id,
    Value<int>? procedureId,
    Value<DateTime>? scheduledAt,
    Value<LocalDate>? dueDate,
    Value<int>? slotIndex,
    Value<String>? status,
    Value<DateTime?>? completedAt,
    Value<String>? note,
    Value<int?>? durationMinutes,
    Value<int?>? amountGrams,
    Value<DateTime>? createdAt,
  }) {
    return ProcedureOccurrencesCompanion(
      id: id ?? this.id,
      procedureId: procedureId ?? this.procedureId,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      dueDate: dueDate ?? this.dueDate,
      slotIndex: slotIndex ?? this.slotIndex,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
      note: note ?? this.note,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      amountGrams: amountGrams ?? this.amountGrams,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (procedureId.present) {
      map['procedure_id'] = Variable<int>(procedureId.value);
    }
    if (scheduledAt.present) {
      map['scheduled_at'] = Variable<String>(
        $ProcedureOccurrencesTable.$converterscheduledAt.toSql(
          scheduledAt.value,
        ),
      );
    }
    if (dueDate.present) {
      map['due_date'] = Variable<String>(
        $ProcedureOccurrencesTable.$converterdueDate.toSql(dueDate.value),
      );
    }
    if (slotIndex.present) {
      map['slot_index'] = Variable<int>(slotIndex.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<String>(
        $ProcedureOccurrencesTable.$convertercompletedAtn.toSql(
          completedAt.value,
        ),
      );
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (amountGrams.present) {
      map['amount_grams'] = Variable<int>(amountGrams.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(
        $ProcedureOccurrencesTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProcedureOccurrencesCompanion(')
          ..write('id: $id, ')
          ..write('procedureId: $procedureId, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('dueDate: $dueDate, ')
          ..write('slotIndex: $slotIndex, ')
          ..write('status: $status, ')
          ..write('completedAt: $completedAt, ')
          ..write('note: $note, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('amountGrams: $amountGrams, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PetsTable pets = $PetsTable(this);
  late final $DiaryEntriesTable diaryEntries = $DiaryEntriesTable(this);
  late final $NotificationsTable notifications = $NotificationsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $AttachmentsTable attachments = $AttachmentsTable(this);
  late final $HealthRecordsTable healthRecords = $HealthRecordsTable(this);
  late final $WeightEntriesTable weightEntries = $WeightEntriesTable(this);
  late final $FeedingPlansTable feedingPlans = $FeedingPlansTable(this);
  late final $DocumentsTable documents = $DocumentsTable(this);
  late final $ProcedureCategoriesTable procedureCategories =
      $ProcedureCategoriesTable(this);
  late final $MedicinesTable medicines = $MedicinesTable(this);
  late final $ProceduresTable procedures = $ProceduresTable(this);
  late final $ProcedureOccurrencesTable procedureOccurrences =
      $ProcedureOccurrencesTable(this);
  late final Index diaryEntriesPetOccurred = Index(
    'diary_entries_pet_occurred',
    'CREATE INDEX diary_entries_pet_occurred ON diary_entries (pet_id, occurred_at)',
  );
  late final Index diaryEntriesMedicine = Index(
    'diary_entries_medicine',
    'CREATE INDEX diary_entries_medicine ON diary_entries (medicine_id)',
  );
  late final Index diaryEntriesProcedure = Index(
    'diary_entries_procedure',
    'CREATE INDEX diary_entries_procedure ON diary_entries (procedure_id)',
  );
  late final Index notificationsReadAt = Index(
    'notifications_read_at',
    'CREATE INDEX notifications_read_at ON notifications (read_at)',
  );
  late final Index healthRecordsPetNext = Index(
    'health_records_pet_next',
    'CREATE INDEX health_records_pet_next ON health_records (pet_id, next_date)',
  );
  late final Index weightEntriesPetDate = Index(
    'weight_entries_pet_date',
    'CREATE INDEX weight_entries_pet_date ON weight_entries (pet_id, measured_on)',
  );
  late final Index feedingPlansPet = Index(
    'feeding_plans_pet',
    'CREATE INDEX feeding_plans_pet ON feeding_plans (pet_id)',
  );
  late final Index documentsPetDate = Index(
    'documents_pet_date',
    'CREATE INDEX documents_pet_date ON documents (pet_id, document_date)',
  );
  late final Index proceduresCategory = Index(
    'procedures_category',
    'CREATE INDEX procedures_category ON procedures (category_id)',
  );
  late final Index proceduresPet = Index(
    'procedures_pet',
    'CREATE INDEX procedures_pet ON procedures (pet_id)',
  );
  late final Index proceduresMedicine = Index(
    'procedures_medicine',
    'CREATE INDEX procedures_medicine ON procedures (medicine_id)',
  );
  late final Index procedureOccurrencesUnique = Index(
    'procedure_occurrences_unique',
    'CREATE UNIQUE INDEX procedure_occurrences_unique ON procedure_occurrences (procedure_id, scheduled_at)',
  );
  late final Index procedureOccurrencesScheduled = Index(
    'procedure_occurrences_scheduled',
    'CREATE INDEX procedure_occurrences_scheduled ON procedure_occurrences (scheduled_at)',
  );
  late final PetsDao petsDao = PetsDao(this as AppDatabase);
  late final DiaryDao diaryDao = DiaryDao(this as AppDatabase);
  late final NotificationsDao notificationsDao = NotificationsDao(
    this as AppDatabase,
  );
  late final AttachmentsDao attachmentsDao = AttachmentsDao(
    this as AppDatabase,
  );
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  late final HealthDao healthDao = HealthDao(this as AppDatabase);
  late final WeightDao weightDao = WeightDao(this as AppDatabase);
  late final FeedingDao feedingDao = FeedingDao(this as AppDatabase);
  late final DocumentsDao documentsDao = DocumentsDao(this as AppDatabase);
  late final ProcedureCategoriesDao procedureCategoriesDao =
      ProcedureCategoriesDao(this as AppDatabase);
  late final ProceduresDao proceduresDao = ProceduresDao(this as AppDatabase);
  late final ProcedureOccurrencesDao procedureOccurrencesDao =
      ProcedureOccurrencesDao(this as AppDatabase);
  late final MedicinesDao medicinesDao = MedicinesDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    pets,
    diaryEntries,
    notifications,
    appSettings,
    attachments,
    healthRecords,
    weightEntries,
    feedingPlans,
    documents,
    procedureCategories,
    medicines,
    procedures,
    procedureOccurrences,
    diaryEntriesPetOccurred,
    diaryEntriesMedicine,
    diaryEntriesProcedure,
    notificationsReadAt,
    healthRecordsPetNext,
    weightEntriesPetDate,
    feedingPlansPet,
    documentsPetDate,
    proceduresCategory,
    proceduresPet,
    proceduresMedicine,
    procedureOccurrencesUnique,
    procedureOccurrencesScheduled,
  ];
}

typedef $$PetsTableCreateCompanionBuilder = PetsCompanion Function({
  Value<int> id,
  required String name,
  Value<String> breed,
  Value<LocalDate?> birthDate,
  Value<int?> weightGrams,
  Value<String> notes,
  Value<String> emoji,
  Value<String> sex,
  Value<String> chipNumber,
  Value<String> vetPassportNumber,
  Value<String> color,
  Value<bool> sterilized,
  Value<String> allergies,
  Value<String> chronicDiseases,
  Value<String> feedingNotes,
  Value<String> ownerContact,
  Value<String> vetContact,
  Value<int?> birthWeightGrams,
  Value<int?> targetWeightGrams,
  Value<int?> heightCm,
  Value<int?> chestCm,
  Value<int?> neckCm,
  Value<int?> backLengthCm,
  Value<String?> photoPath,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$PetsTableUpdateCompanionBuilder = PetsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> breed,
  Value<LocalDate?> birthDate,
  Value<int?> weightGrams,
  Value<String> notes,
  Value<String> emoji,
  Value<String> sex,
  Value<String> chipNumber,
  Value<String> vetPassportNumber,
  Value<String> color,
  Value<bool> sterilized,
  Value<String> allergies,
  Value<String> chronicDiseases,
  Value<String> feedingNotes,
  Value<String> ownerContact,
  Value<String> vetContact,
  Value<int?> birthWeightGrams,
  Value<int?> targetWeightGrams,
  Value<int?> heightCm,
  Value<int?> chestCm,
  Value<int?> neckCm,
  Value<int?> backLengthCm,
  Value<String?> photoPath,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$PetsTableReferences
    extends BaseReferences<_$AppDatabase, $PetsTable, PetRow> {
  $$PetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$DiaryEntriesTable, List<DiaryEntryRow>>
  _diaryEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.diaryEntries,
    aliasName: 'pets__id__diary_entries__pet_id',
  );

  $$DiaryEntriesTableProcessedTableManager get diaryEntriesRefs {
    final manager = $$DiaryEntriesTableTableManager(
      $_db,
      $_db.diaryEntries,
    ).filter((f) => f.petId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_diaryEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HealthRecordsTable, List<HealthRecordRow>>
  _healthRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.healthRecords,
    aliasName: 'pets__id__health_records__pet_id',
  );

  $$HealthRecordsTableProcessedTableManager get healthRecordsRefs {
    final manager = $$HealthRecordsTableTableManager(
      $_db,
      $_db.healthRecords,
    ).filter((f) => f.petId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_healthRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WeightEntriesTable, List<WeightEntryRow>>
  _weightEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.weightEntries,
    aliasName: 'pets__id__weight_entries__pet_id',
  );

  $$WeightEntriesTableProcessedTableManager get weightEntriesRefs {
    final manager = $$WeightEntriesTableTableManager(
      $_db,
      $_db.weightEntries,
    ).filter((f) => f.petId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_weightEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FeedingPlansTable, List<FeedingPlanRow>>
  _feedingPlansRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.feedingPlans,
    aliasName: 'pets__id__feeding_plans__pet_id',
  );

  $$FeedingPlansTableProcessedTableManager get feedingPlansRefs {
    final manager = $$FeedingPlansTableTableManager(
      $_db,
      $_db.feedingPlans,
    ).filter((f) => f.petId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_feedingPlansRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DocumentsTable, List<DocumentRow>>
  _documentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.documents,
    aliasName: 'pets__id__documents__pet_id',
  );

  $$DocumentsTableProcessedTableManager get documentsRefs {
    final manager = $$DocumentsTableTableManager(
      $_db,
      $_db.documents,
    ).filter((f) => f.petId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_documentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProceduresTable, List<ProcedureRow>>
  _proceduresRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.procedures,
    aliasName: 'pets__id__procedures__pet_id',
  );

  $$ProceduresTableProcessedTableManager get proceduresRefs {
    final manager = $$ProceduresTableTableManager(
      $_db,
      $_db.procedures,
    ).filter((f) => f.petId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_proceduresRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PetsTableFilterComposer extends Composer<_$AppDatabase, $PetsTable> {
  $$PetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get breed => $composableBuilder(
    column: $table.breed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate?, LocalDate, String> get birthDate =>
      $composableBuilder(
        column: $table.birthDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chipNumber => $composableBuilder(
    column: $table.chipNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vetPassportNumber => $composableBuilder(
    column: $table.vetPassportNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sterilized => $composableBuilder(
    column: $table.sterilized,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chronicDiseases => $composableBuilder(
    column: $table.chronicDiseases,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get feedingNotes => $composableBuilder(
    column: $table.feedingNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerContact => $composableBuilder(
    column: $table.ownerContact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vetContact => $composableBuilder(
    column: $table.vetContact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get birthWeightGrams => $composableBuilder(
    column: $table.birthWeightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetWeightGrams => $composableBuilder(
    column: $table.targetWeightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get chestCm => $composableBuilder(
    column: $table.chestCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get neckCm => $composableBuilder(
    column: $table.neckCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get backLengthCm => $composableBuilder(
    column: $table.backLengthCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  Expression<bool> diaryEntriesRefs(
    Expression<bool> Function($$DiaryEntriesTableFilterComposer f) f,
  ) {
    final $$DiaryEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.diaryEntries,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiaryEntriesTableFilterComposer(
            $db: $db,
            $table: $db.diaryEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> healthRecordsRefs(
    Expression<bool> Function($$HealthRecordsTableFilterComposer f) f,
  ) {
    final $$HealthRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.healthRecords,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HealthRecordsTableFilterComposer(
            $db: $db,
            $table: $db.healthRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> weightEntriesRefs(
    Expression<bool> Function($$WeightEntriesTableFilterComposer f) f,
  ) {
    final $$WeightEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.weightEntries,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeightEntriesTableFilterComposer(
            $db: $db,
            $table: $db.weightEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> feedingPlansRefs(
    Expression<bool> Function($$FeedingPlansTableFilterComposer f) f,
  ) {
    final $$FeedingPlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedingPlans,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedingPlansTableFilterComposer(
            $db: $db,
            $table: $db.feedingPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> documentsRefs(
    Expression<bool> Function($$DocumentsTableFilterComposer f) f,
  ) {
    final $$DocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentsTableFilterComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> proceduresRefs(
    Expression<bool> Function($$ProceduresTableFilterComposer f) f,
  ) {
    final $$ProceduresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.procedures,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProceduresTableFilterComposer(
            $db: $db,
            $table: $db.procedures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PetsTableOrderingComposer extends Composer<_$AppDatabase, $PetsTable> {
  $$PetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get breed => $composableBuilder(
    column: $table.breed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chipNumber => $composableBuilder(
    column: $table.chipNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vetPassportNumber => $composableBuilder(
    column: $table.vetPassportNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sterilized => $composableBuilder(
    column: $table.sterilized,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chronicDiseases => $composableBuilder(
    column: $table.chronicDiseases,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feedingNotes => $composableBuilder(
    column: $table.feedingNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerContact => $composableBuilder(
    column: $table.ownerContact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vetContact => $composableBuilder(
    column: $table.vetContact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get birthWeightGrams => $composableBuilder(
    column: $table.birthWeightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetWeightGrams => $composableBuilder(
    column: $table.targetWeightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chestCm => $composableBuilder(
    column: $table.chestCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get neckCm => $composableBuilder(
    column: $table.neckCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get backLengthCm => $composableBuilder(
    column: $table.backLengthCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PetsTable> {
  $$PetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get breed =>
      $composableBuilder(column: $table.breed, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate?, String> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get emoji =>
      $composableBuilder(column: $table.emoji, builder: (column) => column);

  GeneratedColumn<String> get sex =>
      $composableBuilder(column: $table.sex, builder: (column) => column);

  GeneratedColumn<String> get chipNumber => $composableBuilder(
    column: $table.chipNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vetPassportNumber => $composableBuilder(
    column: $table.vetPassportNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<bool> get sterilized => $composableBuilder(
    column: $table.sterilized,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allergies =>
      $composableBuilder(column: $table.allergies, builder: (column) => column);

  GeneratedColumn<String> get chronicDiseases => $composableBuilder(
    column: $table.chronicDiseases,
    builder: (column) => column,
  );

  GeneratedColumn<String> get feedingNotes => $composableBuilder(
    column: $table.feedingNotes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ownerContact => $composableBuilder(
    column: $table.ownerContact,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vetContact => $composableBuilder(
    column: $table.vetContact,
    builder: (column) => column,
  );

  GeneratedColumn<int> get birthWeightGrams => $composableBuilder(
    column: $table.birthWeightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetWeightGrams => $composableBuilder(
    column: $table.targetWeightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get heightCm =>
      $composableBuilder(column: $table.heightCm, builder: (column) => column);

  GeneratedColumn<int> get chestCm =>
      $composableBuilder(column: $table.chestCm, builder: (column) => column);

  GeneratedColumn<int> get neckCm =>
      $composableBuilder(column: $table.neckCm, builder: (column) => column);

  GeneratedColumn<int> get backLengthCm => $composableBuilder(
    column: $table.backLengthCm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> diaryEntriesRefs<T extends Object>(
    Expression<T> Function($$DiaryEntriesTableAnnotationComposer a) f,
  ) {
    final $$DiaryEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.diaryEntries,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiaryEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.diaryEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> healthRecordsRefs<T extends Object>(
    Expression<T> Function($$HealthRecordsTableAnnotationComposer a) f,
  ) {
    final $$HealthRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.healthRecords,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HealthRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.healthRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> weightEntriesRefs<T extends Object>(
    Expression<T> Function($$WeightEntriesTableAnnotationComposer a) f,
  ) {
    final $$WeightEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.weightEntries,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WeightEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.weightEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> feedingPlansRefs<T extends Object>(
    Expression<T> Function($$FeedingPlansTableAnnotationComposer a) f,
  ) {
    final $$FeedingPlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedingPlans,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedingPlansTableAnnotationComposer(
            $db: $db,
            $table: $db.feedingPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> documentsRefs<T extends Object>(
    Expression<T> Function($$DocumentsTableAnnotationComposer a) f,
  ) {
    final $$DocumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DocumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> proceduresRefs<T extends Object>(
    Expression<T> Function($$ProceduresTableAnnotationComposer a) f,
  ) {
    final $$ProceduresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.procedures,
      getReferencedColumn: (t) => t.petId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProceduresTableAnnotationComposer(
            $db: $db,
            $table: $db.procedures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PetsTable,
          PetRow,
          $$PetsTableFilterComposer,
          $$PetsTableOrderingComposer,
          $$PetsTableAnnotationComposer,
          $$PetsTableCreateCompanionBuilder,
          $$PetsTableUpdateCompanionBuilder,
          (PetRow, $$PetsTableReferences),
          PetRow,
          PrefetchHooks Function({
            bool diaryEntriesRefs,
            bool healthRecordsRefs,
            bool weightEntriesRefs,
            bool feedingPlansRefs,
            bool documentsRefs,
            bool proceduresRefs,
          })
        > {
  $$PetsTableTableManager(_$AppDatabase db, $PetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> breed = const Value.absent(),
                Value<LocalDate?> birthDate = const Value.absent(),
                Value<int?> weightGrams = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> emoji = const Value.absent(),
                Value<String> sex = const Value.absent(),
                Value<String> chipNumber = const Value.absent(),
                Value<String> vetPassportNumber = const Value.absent(),
                Value<String> color = const Value.absent(),
                Value<bool> sterilized = const Value.absent(),
                Value<String> allergies = const Value.absent(),
                Value<String> chronicDiseases = const Value.absent(),
                Value<String> feedingNotes = const Value.absent(),
                Value<String> ownerContact = const Value.absent(),
                Value<String> vetContact = const Value.absent(),
                Value<int?> birthWeightGrams = const Value.absent(),
                Value<int?> targetWeightGrams = const Value.absent(),
                Value<int?> heightCm = const Value.absent(),
                Value<int?> chestCm = const Value.absent(),
                Value<int?> neckCm = const Value.absent(),
                Value<int?> backLengthCm = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => PetsCompanion(
                id: id,
                name: name,
                breed: breed,
                birthDate: birthDate,
                weightGrams: weightGrams,
                notes: notes,
                emoji: emoji,
                sex: sex,
                chipNumber: chipNumber,
                vetPassportNumber: vetPassportNumber,
                color: color,
                sterilized: sterilized,
                allergies: allergies,
                chronicDiseases: chronicDiseases,
                feedingNotes: feedingNotes,
                ownerContact: ownerContact,
                vetContact: vetContact,
                birthWeightGrams: birthWeightGrams,
                targetWeightGrams: targetWeightGrams,
                heightCm: heightCm,
                chestCm: chestCm,
                neckCm: neckCm,
                backLengthCm: backLengthCm,
                photoPath: photoPath,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> breed = const Value.absent(),
                Value<LocalDate?> birthDate = const Value.absent(),
                Value<int?> weightGrams = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> emoji = const Value.absent(),
                Value<String> sex = const Value.absent(),
                Value<String> chipNumber = const Value.absent(),
                Value<String> vetPassportNumber = const Value.absent(),
                Value<String> color = const Value.absent(),
                Value<bool> sterilized = const Value.absent(),
                Value<String> allergies = const Value.absent(),
                Value<String> chronicDiseases = const Value.absent(),
                Value<String> feedingNotes = const Value.absent(),
                Value<String> ownerContact = const Value.absent(),
                Value<String> vetContact = const Value.absent(),
                Value<int?> birthWeightGrams = const Value.absent(),
                Value<int?> targetWeightGrams = const Value.absent(),
                Value<int?> heightCm = const Value.absent(),
                Value<int?> chestCm = const Value.absent(),
                Value<int?> neckCm = const Value.absent(),
                Value<int?> backLengthCm = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => PetsCompanion.insert(
                id: id,
                name: name,
                breed: breed,
                birthDate: birthDate,
                weightGrams: weightGrams,
                notes: notes,
                emoji: emoji,
                sex: sex,
                chipNumber: chipNumber,
                vetPassportNumber: vetPassportNumber,
                color: color,
                sterilized: sterilized,
                allergies: allergies,
                chronicDiseases: chronicDiseases,
                feedingNotes: feedingNotes,
                ownerContact: ownerContact,
                vetContact: vetContact,
                birthWeightGrams: birthWeightGrams,
                targetWeightGrams: targetWeightGrams,
                heightCm: heightCm,
                chestCm: chestCm,
                neckCm: neckCm,
                backLengthCm: backLengthCm,
                photoPath: photoPath,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PetsTable, PetRow>(table),
                  $$PetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                diaryEntriesRefs = false,
                healthRecordsRefs = false,
                weightEntriesRefs = false,
                feedingPlansRefs = false,
                documentsRefs = false,
                proceduresRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (diaryEntriesRefs) db.diaryEntries,
                    if (healthRecordsRefs) db.healthRecords,
                    if (weightEntriesRefs) db.weightEntries,
                    if (feedingPlansRefs) db.feedingPlans,
                    if (documentsRefs) db.documents,
                    if (proceduresRefs) db.procedures,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (diaryEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          PetRow,
                          $PetsTable,
                          DiaryEntryRow,
                          $DiaryEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PetsTableReferences
                              ._diaryEntriesRefsTable(db),
                          managerFromTypedResult: (p0) => $$PetsTableReferences(
                            db,
                            table,
                            p0,
                          ).diaryEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pet_id',
                          typedResults: items,
                        ),
                      if (healthRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          PetRow,
                          $PetsTable,
                          HealthRecordRow,
                          $HealthRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PetsTableReferences
                              ._healthRecordsRefsTable(db),
                          managerFromTypedResult: (p0) => $$PetsTableReferences(
                            db,
                            table,
                            p0,
                          ).healthRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pet_id',
                          typedResults: items,
                        ),
                      if (weightEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          PetRow,
                          $PetsTable,
                          WeightEntryRow,
                          $WeightEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PetsTableReferences
                              ._weightEntriesRefsTable(db),
                          managerFromTypedResult: (p0) => $$PetsTableReferences(
                            db,
                            table,
                            p0,
                          ).weightEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pet_id',
                          typedResults: items,
                        ),
                      if (feedingPlansRefs)
                        await $_getPrefetchedDataByColumns<
                          PetRow,
                          $PetsTable,
                          FeedingPlanRow,
                          $FeedingPlansTable
                        >(
                          currentTable: table,
                          referencedTable: $$PetsTableReferences
                              ._feedingPlansRefsTable(db),
                          managerFromTypedResult: (p0) => $$PetsTableReferences(
                            db,
                            table,
                            p0,
                          ).feedingPlansRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pet_id',
                          typedResults: items,
                        ),
                      if (documentsRefs)
                        await $_getPrefetchedDataByColumns<
                          PetRow,
                          $PetsTable,
                          DocumentRow,
                          $DocumentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PetsTableReferences
                              ._documentsRefsTable(db),
                          managerFromTypedResult: (p0) => $$PetsTableReferences(
                            db,
                            table,
                            p0,
                          ).documentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pet_id',
                          typedResults: items,
                        ),
                      if (proceduresRefs)
                        await $_getPrefetchedDataByColumns<
                          PetRow,
                          $PetsTable,
                          ProcedureRow,
                          $ProceduresTable
                        >(
                          currentTable: table,
                          referencedTable: $$PetsTableReferences
                              ._proceduresRefsTable(db),
                          managerFromTypedResult: (p0) => $$PetsTableReferences(
                            db,
                            table,
                            p0,
                          ).proceduresRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pet_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PetsTable,
      PetRow,
      $$PetsTableFilterComposer,
      $$PetsTableOrderingComposer,
      $$PetsTableAnnotationComposer,
      $$PetsTableCreateCompanionBuilder,
      $$PetsTableUpdateCompanionBuilder,
      (PetRow, $$PetsTableReferences),
      PetRow,
      PrefetchHooks Function({
        bool diaryEntriesRefs,
        bool healthRecordsRefs,
        bool weightEntriesRefs,
        bool feedingPlansRefs,
        bool documentsRefs,
        bool proceduresRefs,
      })
    >;
typedef $$DiaryEntriesTableCreateCompanionBuilder =
    DiaryEntriesCompanion Function({
      Value<int> id,
      required int petId,
      required String kind,
      required String title,
      Value<String> notes,
      Value<int?> durationMinutes,
      Value<int?> amountGrams,
      Value<int?> medicineId,
      Value<int?> procedureId,
      required DateTime occurredAt,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$DiaryEntriesTableUpdateCompanionBuilder =
    DiaryEntriesCompanion Function({
      Value<int> id,
      Value<int> petId,
      Value<String> kind,
      Value<String> title,
      Value<String> notes,
      Value<int?> durationMinutes,
      Value<int?> amountGrams,
      Value<int?> medicineId,
      Value<int?> procedureId,
      Value<DateTime> occurredAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$DiaryEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $DiaryEntriesTable, DiaryEntryRow> {
  $$DiaryEntriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PetsTable _petIdTable(_$AppDatabase db) =>
      db.pets.createAlias('diary_entries__pet_id__pets__id');

  $$PetsTableProcessedTableManager get petId {
    final $_column = $_itemColumn<int>('pet_id')!;

    final manager = $$PetsTableTableManager(
      $_db,
      $_db.pets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_petIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DiaryEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $DiaryEntriesTable> {
  $$DiaryEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountGrams => $composableBuilder(
    column: $table.amountGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get medicineId => $composableBuilder(
    column: $table.medicineId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get procedureId => $composableBuilder(
    column: $table.procedureId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get occurredAt =>
      $composableBuilder(
        column: $table.occurredAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$PetsTableFilterComposer get petId {
    final $$PetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableFilterComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiaryEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DiaryEntriesTable> {
  $$DiaryEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountGrams => $composableBuilder(
    column: $table.amountGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get medicineId => $composableBuilder(
    column: $table.medicineId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get procedureId => $composableBuilder(
    column: $table.procedureId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PetsTableOrderingComposer get petId {
    final $$PetsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableOrderingComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiaryEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiaryEntriesTable> {
  $$DiaryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountGrams => $composableBuilder(
    column: $table.amountGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get medicineId => $composableBuilder(
    column: $table.medicineId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get procedureId => $composableBuilder(
    column: $table.procedureId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, String> get occurredAt =>
      $composableBuilder(
        column: $table.occurredAt,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$PetsTableAnnotationComposer get petId {
    final $$PetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableAnnotationComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiaryEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DiaryEntriesTable,
          DiaryEntryRow,
          $$DiaryEntriesTableFilterComposer,
          $$DiaryEntriesTableOrderingComposer,
          $$DiaryEntriesTableAnnotationComposer,
          $$DiaryEntriesTableCreateCompanionBuilder,
          $$DiaryEntriesTableUpdateCompanionBuilder,
          (DiaryEntryRow, $$DiaryEntriesTableReferences),
          DiaryEntryRow,
          PrefetchHooks Function({bool petId})
        > {
  $$DiaryEntriesTableTableManager(_$AppDatabase db, $DiaryEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiaryEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiaryEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiaryEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> petId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int?> durationMinutes = const Value.absent(),
                Value<int?> amountGrams = const Value.absent(),
                Value<int?> medicineId = const Value.absent(),
                Value<int?> procedureId = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => DiaryEntriesCompanion(
                id: id,
                petId: petId,
                kind: kind,
                title: title,
                notes: notes,
                durationMinutes: durationMinutes,
                amountGrams: amountGrams,
                medicineId: medicineId,
                procedureId: procedureId,
                occurredAt: occurredAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int petId,
                required String kind,
                required String title,
                Value<String> notes = const Value.absent(),
                Value<int?> durationMinutes = const Value.absent(),
                Value<int?> amountGrams = const Value.absent(),
                Value<int?> medicineId = const Value.absent(),
                Value<int?> procedureId = const Value.absent(),
                required DateTime occurredAt,
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => DiaryEntriesCompanion.insert(
                id: id,
                petId: petId,
                kind: kind,
                title: title,
                notes: notes,
                durationMinutes: durationMinutes,
                amountGrams: amountGrams,
                medicineId: medicineId,
                procedureId: procedureId,
                occurredAt: occurredAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DiaryEntriesTable, DiaryEntryRow>(table),
                  $$DiaryEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({petId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (petId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.petId,
                        referencedTable: $$DiaryEntriesTableReferences
                            ._petIdTable(db),
                        referencedColumn: $$DiaryEntriesTableReferences
                            ._petIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DiaryEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DiaryEntriesTable,
      DiaryEntryRow,
      $$DiaryEntriesTableFilterComposer,
      $$DiaryEntriesTableOrderingComposer,
      $$DiaryEntriesTableAnnotationComposer,
      $$DiaryEntriesTableCreateCompanionBuilder,
      $$DiaryEntriesTableUpdateCompanionBuilder,
      (DiaryEntryRow, $$DiaryEntriesTableReferences),
      DiaryEntryRow,
      PrefetchHooks Function({bool petId})
    >;
typedef $$NotificationsTableCreateCompanionBuilder =
    NotificationsCompanion Function({
      Value<int> id,
      required String type,
      required LocalDate occurredOn,
      required DateTime createdAt,
      Value<DateTime?> readAt,
      Value<DateTime?> clearedAt,
      required String dedupeKey,
      required String payloadJson,
    });
typedef $$NotificationsTableUpdateCompanionBuilder =
    NotificationsCompanion Function({
      Value<int> id,
      Value<String> type,
      Value<LocalDate> occurredOn,
      Value<DateTime> createdAt,
      Value<DateTime?> readAt,
      Value<DateTime?> clearedAt,
      Value<String> dedupeKey,
      Value<String> payloadJson,
    });

class $$NotificationsTableFilterComposer
    extends Composer<_$AppDatabase, $NotificationsTable> {
  $$NotificationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String> get occurredOn =>
      $composableBuilder(
        column: $table.occurredOn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String> get readAt =>
      $composableBuilder(
        column: $table.readAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String> get clearedAt =>
      $composableBuilder(
        column: $table.clearedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get dedupeKey => $composableBuilder(
    column: $table.dedupeKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NotificationsTableOrderingComposer
    extends Composer<_$AppDatabase, $NotificationsTable> {
  $$NotificationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get occurredOn => $composableBuilder(
    column: $table.occurredOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clearedAt => $composableBuilder(
    column: $table.clearedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dedupeKey => $composableBuilder(
    column: $table.dedupeKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotificationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotificationsTable> {
  $$NotificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate, String> get occurredOn =>
      $composableBuilder(
        column: $table.occurredOn,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, String> get readAt =>
      $composableBuilder(column: $table.readAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, String> get clearedAt =>
      $composableBuilder(column: $table.clearedAt, builder: (column) => column);

  GeneratedColumn<String> get dedupeKey =>
      $composableBuilder(column: $table.dedupeKey, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );
}

class $$NotificationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotificationsTable,
          NotificationRow,
          $$NotificationsTableFilterComposer,
          $$NotificationsTableOrderingComposer,
          $$NotificationsTableAnnotationComposer,
          $$NotificationsTableCreateCompanionBuilder,
          $$NotificationsTableUpdateCompanionBuilder,
          (
            NotificationRow,
            BaseReferences<_$AppDatabase, $NotificationsTable, NotificationRow>,
          ),
          NotificationRow,
          PrefetchHooks Function()
        > {
  $$NotificationsTableTableManager(_$AppDatabase db, $NotificationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotificationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotificationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NotificationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<LocalDate> occurredOn = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> readAt = const Value.absent(),
                Value<DateTime?> clearedAt = const Value.absent(),
                Value<String> dedupeKey = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
              }) => NotificationsCompanion(
                id: id,
                type: type,
                occurredOn: occurredOn,
                createdAt: createdAt,
                readAt: readAt,
                clearedAt: clearedAt,
                dedupeKey: dedupeKey,
                payloadJson: payloadJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String type,
                required LocalDate occurredOn,
                required DateTime createdAt,
                Value<DateTime?> readAt = const Value.absent(),
                Value<DateTime?> clearedAt = const Value.absent(),
                required String dedupeKey,
                required String payloadJson,
              }) => NotificationsCompanion.insert(
                id: id,
                type: type,
                occurredOn: occurredOn,
                createdAt: createdAt,
                readAt: readAt,
                clearedAt: clearedAt,
                dedupeKey: dedupeKey,
                payloadJson: payloadJson,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NotificationsTable, NotificationRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $NotificationsTable,
                    NotificationRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NotificationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotificationsTable,
      NotificationRow,
      $$NotificationsTableFilterComposer,
      $$NotificationsTableOrderingComposer,
      $$NotificationsTableAnnotationComposer,
      $$NotificationsTableCreateCompanionBuilder,
      $$NotificationsTableUpdateCompanionBuilder,
      (
        NotificationRow,
        BaseReferences<_$AppDatabase, $NotificationsTable, NotificationRow>,
      ),
      NotificationRow,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String key,
      required String value,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSettingRow,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSettingRow,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
          ),
          AppSettingRow,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(
                key: key,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSettingRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppSettingsTable,
                    AppSettingRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSettingRow,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSettingRow,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
      ),
      AppSettingRow,
      PrefetchHooks Function()
    >;
typedef $$AttachmentsTableCreateCompanionBuilder =
    AttachmentsCompanion Function({
      Value<int> id,
      Value<String> fileName,
      Value<String> mimeType,
      Value<int> sizeBytes,
      required Uint8List bytes,
      required DateTime createdAt,
    });
typedef $$AttachmentsTableUpdateCompanionBuilder =
    AttachmentsCompanion Function({
      Value<int> id,
      Value<String> fileName,
      Value<String> mimeType,
      Value<int> sizeBytes,
      Value<Uint8List> bytes,
      Value<DateTime> createdAt,
    });

class $$AttachmentsTableFilterComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$AttachmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AttachmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<Uint8List> get bytes =>
      $composableBuilder(column: $table.bytes, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AttachmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttachmentsTable,
          AttachmentRow,
          $$AttachmentsTableFilterComposer,
          $$AttachmentsTableOrderingComposer,
          $$AttachmentsTableAnnotationComposer,
          $$AttachmentsTableCreateCompanionBuilder,
          $$AttachmentsTableUpdateCompanionBuilder,
          (
            AttachmentRow,
            BaseReferences<_$AppDatabase, $AttachmentsTable, AttachmentRow>,
          ),
          AttachmentRow,
          PrefetchHooks Function()
        > {
  $$AttachmentsTableTableManager(_$AppDatabase db, $AttachmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttachmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttachmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttachmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String> mimeType = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<Uint8List> bytes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AttachmentsCompanion(
                id: id,
                fileName: fileName,
                mimeType: mimeType,
                sizeBytes: sizeBytes,
                bytes: bytes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String> mimeType = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                required Uint8List bytes,
                required DateTime createdAt,
              }) => AttachmentsCompanion.insert(
                id: id,
                fileName: fileName,
                mimeType: mimeType,
                sizeBytes: sizeBytes,
                bytes: bytes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AttachmentsTable, AttachmentRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AttachmentsTable,
                    AttachmentRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AttachmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttachmentsTable,
      AttachmentRow,
      $$AttachmentsTableFilterComposer,
      $$AttachmentsTableOrderingComposer,
      $$AttachmentsTableAnnotationComposer,
      $$AttachmentsTableCreateCompanionBuilder,
      $$AttachmentsTableUpdateCompanionBuilder,
      (
        AttachmentRow,
        BaseReferences<_$AppDatabase, $AttachmentsTable, AttachmentRow>,
      ),
      AttachmentRow,
      PrefetchHooks Function()
    >;
typedef $$HealthRecordsTableCreateCompanionBuilder =
    HealthRecordsCompanion Function({
      Value<int> id,
      required int petId,
      required String kind,
      required String title,
      required LocalDate performedOn,
      Value<LocalDate?> nextDate,
      Value<String> dose,
      Value<String> clinic,
      Value<String> doctor,
      Value<String> notes,
      Value<String?> attachmentPath,
      Value<int> reminderDaysBefore,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$HealthRecordsTableUpdateCompanionBuilder =
    HealthRecordsCompanion Function({
      Value<int> id,
      Value<int> petId,
      Value<String> kind,
      Value<String> title,
      Value<LocalDate> performedOn,
      Value<LocalDate?> nextDate,
      Value<String> dose,
      Value<String> clinic,
      Value<String> doctor,
      Value<String> notes,
      Value<String?> attachmentPath,
      Value<int> reminderDaysBefore,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$HealthRecordsTableReferences
    extends
        BaseReferences<_$AppDatabase, $HealthRecordsTable, HealthRecordRow> {
  $$HealthRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PetsTable _petIdTable(_$AppDatabase db) =>
      db.pets.createAlias('health_records__pet_id__pets__id');

  $$PetsTableProcessedTableManager get petId {
    final $_column = $_itemColumn<int>('pet_id')!;

    final manager = $$PetsTableTableManager(
      $_db,
      $_db.pets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_petIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HealthRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $HealthRecordsTable> {
  $$HealthRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String>
  get performedOn => $composableBuilder(
    column: $table.performedOn,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate?, LocalDate, String> get nextDate =>
      $composableBuilder(
        column: $table.nextDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clinic => $composableBuilder(
    column: $table.clinic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get doctor => $composableBuilder(
    column: $table.doctor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attachmentPath => $composableBuilder(
    column: $table.attachmentPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderDaysBefore => $composableBuilder(
    column: $table.reminderDaysBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$PetsTableFilterComposer get petId {
    final $$PetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableFilterComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HealthRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthRecordsTable> {
  $$HealthRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get performedOn => $composableBuilder(
    column: $table.performedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextDate => $composableBuilder(
    column: $table.nextDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clinic => $composableBuilder(
    column: $table.clinic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get doctor => $composableBuilder(
    column: $table.doctor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attachmentPath => $composableBuilder(
    column: $table.attachmentPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderDaysBefore => $composableBuilder(
    column: $table.reminderDaysBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PetsTableOrderingComposer get petId {
    final $$PetsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableOrderingComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HealthRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthRecordsTable> {
  $$HealthRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate, String> get performedOn =>
      $composableBuilder(
        column: $table.performedOn,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<LocalDate?, String> get nextDate =>
      $composableBuilder(column: $table.nextDate, builder: (column) => column);

  GeneratedColumn<String> get dose =>
      $composableBuilder(column: $table.dose, builder: (column) => column);

  GeneratedColumn<String> get clinic =>
      $composableBuilder(column: $table.clinic, builder: (column) => column);

  GeneratedColumn<String> get doctor =>
      $composableBuilder(column: $table.doctor, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get attachmentPath => $composableBuilder(
    column: $table.attachmentPath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderDaysBefore => $composableBuilder(
    column: $table.reminderDaysBefore,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$PetsTableAnnotationComposer get petId {
    final $$PetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableAnnotationComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HealthRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthRecordsTable,
          HealthRecordRow,
          $$HealthRecordsTableFilterComposer,
          $$HealthRecordsTableOrderingComposer,
          $$HealthRecordsTableAnnotationComposer,
          $$HealthRecordsTableCreateCompanionBuilder,
          $$HealthRecordsTableUpdateCompanionBuilder,
          (HealthRecordRow, $$HealthRecordsTableReferences),
          HealthRecordRow,
          PrefetchHooks Function({bool petId})
        > {
  $$HealthRecordsTableTableManager(_$AppDatabase db, $HealthRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> petId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<LocalDate> performedOn = const Value.absent(),
                Value<LocalDate?> nextDate = const Value.absent(),
                Value<String> dose = const Value.absent(),
                Value<String> clinic = const Value.absent(),
                Value<String> doctor = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String?> attachmentPath = const Value.absent(),
                Value<int> reminderDaysBefore = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => HealthRecordsCompanion(
                id: id,
                petId: petId,
                kind: kind,
                title: title,
                performedOn: performedOn,
                nextDate: nextDate,
                dose: dose,
                clinic: clinic,
                doctor: doctor,
                notes: notes,
                attachmentPath: attachmentPath,
                reminderDaysBefore: reminderDaysBefore,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int petId,
                required String kind,
                required String title,
                required LocalDate performedOn,
                Value<LocalDate?> nextDate = const Value.absent(),
                Value<String> dose = const Value.absent(),
                Value<String> clinic = const Value.absent(),
                Value<String> doctor = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String?> attachmentPath = const Value.absent(),
                Value<int> reminderDaysBefore = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => HealthRecordsCompanion.insert(
                id: id,
                petId: petId,
                kind: kind,
                title: title,
                performedOn: performedOn,
                nextDate: nextDate,
                dose: dose,
                clinic: clinic,
                doctor: doctor,
                notes: notes,
                attachmentPath: attachmentPath,
                reminderDaysBefore: reminderDaysBefore,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HealthRecordsTable, HealthRecordRow>(table),
                  $$HealthRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({petId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (petId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.petId,
                        referencedTable: $$HealthRecordsTableReferences
                            ._petIdTable(db),
                        referencedColumn: $$HealthRecordsTableReferences
                            ._petIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$HealthRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthRecordsTable,
      HealthRecordRow,
      $$HealthRecordsTableFilterComposer,
      $$HealthRecordsTableOrderingComposer,
      $$HealthRecordsTableAnnotationComposer,
      $$HealthRecordsTableCreateCompanionBuilder,
      $$HealthRecordsTableUpdateCompanionBuilder,
      (HealthRecordRow, $$HealthRecordsTableReferences),
      HealthRecordRow,
      PrefetchHooks Function({bool petId})
    >;
typedef $$WeightEntriesTableCreateCompanionBuilder =
    WeightEntriesCompanion Function({
      Value<int> id,
      required int petId,
      required LocalDate measuredOn,
      required int weightGrams,
      Value<String> note,
      required DateTime createdAt,
    });
typedef $$WeightEntriesTableUpdateCompanionBuilder =
    WeightEntriesCompanion Function({
      Value<int> id,
      Value<int> petId,
      Value<LocalDate> measuredOn,
      Value<int> weightGrams,
      Value<String> note,
      Value<DateTime> createdAt,
    });

final class $$WeightEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $WeightEntriesTable, WeightEntryRow> {
  $$WeightEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PetsTable _petIdTable(_$AppDatabase db) =>
      db.pets.createAlias('weight_entries__pet_id__pets__id');

  $$PetsTableProcessedTableManager get petId {
    final $_column = $_itemColumn<int>('pet_id')!;

    final manager = $$PetsTableTableManager(
      $_db,
      $_db.pets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_petIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WeightEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $WeightEntriesTable> {
  $$WeightEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String> get measuredOn =>
      $composableBuilder(
        column: $table.measuredOn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$PetsTableFilterComposer get petId {
    final $$PetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableFilterComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeightEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $WeightEntriesTable> {
  $$WeightEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get measuredOn => $composableBuilder(
    column: $table.measuredOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PetsTableOrderingComposer get petId {
    final $$PetsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableOrderingComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeightEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeightEntriesTable> {
  $$WeightEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate, String> get measuredOn =>
      $composableBuilder(
        column: $table.measuredOn,
        builder: (column) => column,
      );

  GeneratedColumn<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$PetsTableAnnotationComposer get petId {
    final $$PetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableAnnotationComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeightEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeightEntriesTable,
          WeightEntryRow,
          $$WeightEntriesTableFilterComposer,
          $$WeightEntriesTableOrderingComposer,
          $$WeightEntriesTableAnnotationComposer,
          $$WeightEntriesTableCreateCompanionBuilder,
          $$WeightEntriesTableUpdateCompanionBuilder,
          (WeightEntryRow, $$WeightEntriesTableReferences),
          WeightEntryRow,
          PrefetchHooks Function({bool petId})
        > {
  $$WeightEntriesTableTableManager(_$AppDatabase db, $WeightEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeightEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeightEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeightEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> petId = const Value.absent(),
                Value<LocalDate> measuredOn = const Value.absent(),
                Value<int> weightGrams = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => WeightEntriesCompanion(
                id: id,
                petId: petId,
                measuredOn: measuredOn,
                weightGrams: weightGrams,
                note: note,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int petId,
                required LocalDate measuredOn,
                required int weightGrams,
                Value<String> note = const Value.absent(),
                required DateTime createdAt,
              }) => WeightEntriesCompanion.insert(
                id: id,
                petId: petId,
                measuredOn: measuredOn,
                weightGrams: weightGrams,
                note: note,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WeightEntriesTable, WeightEntryRow>(table),
                  $$WeightEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({petId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (petId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.petId,
                        referencedTable: $$WeightEntriesTableReferences
                            ._petIdTable(db),
                        referencedColumn: $$WeightEntriesTableReferences
                            ._petIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$WeightEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeightEntriesTable,
      WeightEntryRow,
      $$WeightEntriesTableFilterComposer,
      $$WeightEntriesTableOrderingComposer,
      $$WeightEntriesTableAnnotationComposer,
      $$WeightEntriesTableCreateCompanionBuilder,
      $$WeightEntriesTableUpdateCompanionBuilder,
      (WeightEntryRow, $$WeightEntriesTableReferences),
      WeightEntryRow,
      PrefetchHooks Function({bool petId})
    >;
typedef $$FeedingPlansTableCreateCompanionBuilder =
    FeedingPlansCompanion Function({
      Value<int> id,
      required int petId,
      Value<String> foodKind,
      Value<String> brand,
      Value<int?> caloriesPer100g,
      Value<int?> packageWeightGrams,
      Value<String> activityLevel,
      Value<int?> manualNormGramsPerDay,
      Value<int> mealsPerDay,
      Value<String> portionGramsJson,
      Value<String> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$FeedingPlansTableUpdateCompanionBuilder =
    FeedingPlansCompanion Function({
      Value<int> id,
      Value<int> petId,
      Value<String> foodKind,
      Value<String> brand,
      Value<int?> caloriesPer100g,
      Value<int?> packageWeightGrams,
      Value<String> activityLevel,
      Value<int?> manualNormGramsPerDay,
      Value<int> mealsPerDay,
      Value<String> portionGramsJson,
      Value<String> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$FeedingPlansTableReferences
    extends BaseReferences<_$AppDatabase, $FeedingPlansTable, FeedingPlanRow> {
  $$FeedingPlansTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PetsTable _petIdTable(_$AppDatabase db) =>
      db.pets.createAlias('feeding_plans__pet_id__pets__id');

  $$PetsTableProcessedTableManager get petId {
    final $_column = $_itemColumn<int>('pet_id')!;

    final manager = $$PetsTableTableManager(
      $_db,
      $_db.pets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_petIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FeedingPlansTableFilterComposer
    extends Composer<_$AppDatabase, $FeedingPlansTable> {
  $$FeedingPlansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foodKind => $composableBuilder(
    column: $table.foodKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get caloriesPer100g => $composableBuilder(
    column: $table.caloriesPer100g,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get packageWeightGrams => $composableBuilder(
    column: $table.packageWeightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get manualNormGramsPerDay => $composableBuilder(
    column: $table.manualNormGramsPerDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mealsPerDay => $composableBuilder(
    column: $table.mealsPerDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get portionGramsJson => $composableBuilder(
    column: $table.portionGramsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$PetsTableFilterComposer get petId {
    final $$PetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableFilterComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedingPlansTableOrderingComposer
    extends Composer<_$AppDatabase, $FeedingPlansTable> {
  $$FeedingPlansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foodKind => $composableBuilder(
    column: $table.foodKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get caloriesPer100g => $composableBuilder(
    column: $table.caloriesPer100g,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get packageWeightGrams => $composableBuilder(
    column: $table.packageWeightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get manualNormGramsPerDay => $composableBuilder(
    column: $table.manualNormGramsPerDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mealsPerDay => $composableBuilder(
    column: $table.mealsPerDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get portionGramsJson => $composableBuilder(
    column: $table.portionGramsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PetsTableOrderingComposer get petId {
    final $$PetsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableOrderingComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedingPlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeedingPlansTable> {
  $$FeedingPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get foodKind =>
      $composableBuilder(column: $table.foodKind, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<int> get caloriesPer100g => $composableBuilder(
    column: $table.caloriesPer100g,
    builder: (column) => column,
  );

  GeneratedColumn<int> get packageWeightGrams => $composableBuilder(
    column: $table.packageWeightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get manualNormGramsPerDay => $composableBuilder(
    column: $table.manualNormGramsPerDay,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mealsPerDay => $composableBuilder(
    column: $table.mealsPerDay,
    builder: (column) => column,
  );

  GeneratedColumn<String> get portionGramsJson => $composableBuilder(
    column: $table.portionGramsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$PetsTableAnnotationComposer get petId {
    final $$PetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableAnnotationComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedingPlansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeedingPlansTable,
          FeedingPlanRow,
          $$FeedingPlansTableFilterComposer,
          $$FeedingPlansTableOrderingComposer,
          $$FeedingPlansTableAnnotationComposer,
          $$FeedingPlansTableCreateCompanionBuilder,
          $$FeedingPlansTableUpdateCompanionBuilder,
          (FeedingPlanRow, $$FeedingPlansTableReferences),
          FeedingPlanRow,
          PrefetchHooks Function({bool petId})
        > {
  $$FeedingPlansTableTableManager(_$AppDatabase db, $FeedingPlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeedingPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeedingPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeedingPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> petId = const Value.absent(),
                Value<String> foodKind = const Value.absent(),
                Value<String> brand = const Value.absent(),
                Value<int?> caloriesPer100g = const Value.absent(),
                Value<int?> packageWeightGrams = const Value.absent(),
                Value<String> activityLevel = const Value.absent(),
                Value<int?> manualNormGramsPerDay = const Value.absent(),
                Value<int> mealsPerDay = const Value.absent(),
                Value<String> portionGramsJson = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => FeedingPlansCompanion(
                id: id,
                petId: petId,
                foodKind: foodKind,
                brand: brand,
                caloriesPer100g: caloriesPer100g,
                packageWeightGrams: packageWeightGrams,
                activityLevel: activityLevel,
                manualNormGramsPerDay: manualNormGramsPerDay,
                mealsPerDay: mealsPerDay,
                portionGramsJson: portionGramsJson,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int petId,
                Value<String> foodKind = const Value.absent(),
                Value<String> brand = const Value.absent(),
                Value<int?> caloriesPer100g = const Value.absent(),
                Value<int?> packageWeightGrams = const Value.absent(),
                Value<String> activityLevel = const Value.absent(),
                Value<int?> manualNormGramsPerDay = const Value.absent(),
                Value<int> mealsPerDay = const Value.absent(),
                Value<String> portionGramsJson = const Value.absent(),
                Value<String> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => FeedingPlansCompanion.insert(
                id: id,
                petId: petId,
                foodKind: foodKind,
                brand: brand,
                caloriesPer100g: caloriesPer100g,
                packageWeightGrams: packageWeightGrams,
                activityLevel: activityLevel,
                manualNormGramsPerDay: manualNormGramsPerDay,
                mealsPerDay: mealsPerDay,
                portionGramsJson: portionGramsJson,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FeedingPlansTable, FeedingPlanRow>(table),
                  $$FeedingPlansTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({petId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (petId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.petId,
                        referencedTable: $$FeedingPlansTableReferences
                            ._petIdTable(db),
                        referencedColumn: $$FeedingPlansTableReferences
                            ._petIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FeedingPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeedingPlansTable,
      FeedingPlanRow,
      $$FeedingPlansTableFilterComposer,
      $$FeedingPlansTableOrderingComposer,
      $$FeedingPlansTableAnnotationComposer,
      $$FeedingPlansTableCreateCompanionBuilder,
      $$FeedingPlansTableUpdateCompanionBuilder,
      (FeedingPlanRow, $$FeedingPlansTableReferences),
      FeedingPlanRow,
      PrefetchHooks Function({bool petId})
    >;
typedef $$DocumentsTableCreateCompanionBuilder = DocumentsCompanion Function({
  Value<int> id,
  required int petId,
  required String title,
  required String kind,
  required LocalDate documentDate,
  Value<LocalDate?> expiresOn,
  Value<String?> filePath,
  Value<String> notes,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$DocumentsTableUpdateCompanionBuilder = DocumentsCompanion Function({
  Value<int> id,
  Value<int> petId,
  Value<String> title,
  Value<String> kind,
  Value<LocalDate> documentDate,
  Value<LocalDate?> expiresOn,
  Value<String?> filePath,
  Value<String> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$DocumentsTableReferences
    extends BaseReferences<_$AppDatabase, $DocumentsTable, DocumentRow> {
  $$DocumentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PetsTable _petIdTable(_$AppDatabase db) =>
      db.pets.createAlias('documents__pet_id__pets__id');

  $$PetsTableProcessedTableManager get petId {
    final $_column = $_itemColumn<int>('pet_id')!;

    final manager = $$PetsTableTableManager(
      $_db,
      $_db.pets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_petIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentsTable> {
  $$DocumentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String>
  get documentDate => $composableBuilder(
    column: $table.documentDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate?, LocalDate, String> get expiresOn =>
      $composableBuilder(
        column: $table.expiresOn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$PetsTableFilterComposer get petId {
    final $$PetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableFilterComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentsTable> {
  $$DocumentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get documentDate => $composableBuilder(
    column: $table.documentDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expiresOn => $composableBuilder(
    column: $table.expiresOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PetsTableOrderingComposer get petId {
    final $$PetsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableOrderingComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentsTable> {
  $$DocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate, String> get documentDate =>
      $composableBuilder(
        column: $table.documentDate,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<LocalDate?, String> get expiresOn =>
      $composableBuilder(column: $table.expiresOn, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$PetsTableAnnotationComposer get petId {
    final $$PetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableAnnotationComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DocumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DocumentsTable,
          DocumentRow,
          $$DocumentsTableFilterComposer,
          $$DocumentsTableOrderingComposer,
          $$DocumentsTableAnnotationComposer,
          $$DocumentsTableCreateCompanionBuilder,
          $$DocumentsTableUpdateCompanionBuilder,
          (DocumentRow, $$DocumentsTableReferences),
          DocumentRow,
          PrefetchHooks Function({bool petId})
        > {
  $$DocumentsTableTableManager(_$AppDatabase db, $DocumentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> petId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<LocalDate> documentDate = const Value.absent(),
                Value<LocalDate?> expiresOn = const Value.absent(),
                Value<String?> filePath = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => DocumentsCompanion(
                id: id,
                petId: petId,
                title: title,
                kind: kind,
                documentDate: documentDate,
                expiresOn: expiresOn,
                filePath: filePath,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int petId,
                required String title,
                required String kind,
                required LocalDate documentDate,
                Value<LocalDate?> expiresOn = const Value.absent(),
                Value<String?> filePath = const Value.absent(),
                Value<String> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => DocumentsCompanion.insert(
                id: id,
                petId: petId,
                title: title,
                kind: kind,
                documentDate: documentDate,
                expiresOn: expiresOn,
                filePath: filePath,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DocumentsTable, DocumentRow>(table),
                  $$DocumentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({petId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (petId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.petId,
                        referencedTable: $$DocumentsTableReferences._petIdTable(
                          db,
                        ),
                        referencedColumn: $$DocumentsTableReferences
                            ._petIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DocumentsTable,
      DocumentRow,
      $$DocumentsTableFilterComposer,
      $$DocumentsTableOrderingComposer,
      $$DocumentsTableAnnotationComposer,
      $$DocumentsTableCreateCompanionBuilder,
      $$DocumentsTableUpdateCompanionBuilder,
      (DocumentRow, $$DocumentsTableReferences),
      DocumentRow,
      PrefetchHooks Function({bool petId})
    >;
typedef $$ProcedureCategoriesTableCreateCompanionBuilder =
    ProcedureCategoriesCompanion Function({
      Value<int> id,
      required String name,
      Value<String> emoji,
      Value<String> kind,
      Value<String?> systemKey,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$ProcedureCategoriesTableUpdateCompanionBuilder =
    ProcedureCategoriesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> emoji,
      Value<String> kind,
      Value<String?> systemKey,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ProcedureCategoriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProcedureCategoriesTable,
          ProcedureCategoryRow
        > {
  $$ProcedureCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ProceduresTable, List<ProcedureRow>>
  _proceduresRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.procedures,
    aliasName: 'procedure_categories__id__procedures__category_id',
  );

  $$ProceduresTableProcessedTableManager get proceduresRefs {
    final manager = $$ProceduresTableTableManager(
      $_db,
      $_db.procedures,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_proceduresRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProcedureCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $ProcedureCategoriesTable> {
  $$ProcedureCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get systemKey => $composableBuilder(
    column: $table.systemKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  Expression<bool> proceduresRefs(
    Expression<bool> Function($$ProceduresTableFilterComposer f) f,
  ) {
    final $$ProceduresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.procedures,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProceduresTableFilterComposer(
            $db: $db,
            $table: $db.procedures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProcedureCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProcedureCategoriesTable> {
  $$ProcedureCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get systemKey => $composableBuilder(
    column: $table.systemKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProcedureCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProcedureCategoriesTable> {
  $$ProcedureCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get emoji =>
      $composableBuilder(column: $table.emoji, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get systemKey =>
      $composableBuilder(column: $table.systemKey, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> proceduresRefs<T extends Object>(
    Expression<T> Function($$ProceduresTableAnnotationComposer a) f,
  ) {
    final $$ProceduresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.procedures,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProceduresTableAnnotationComposer(
            $db: $db,
            $table: $db.procedures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProcedureCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProcedureCategoriesTable,
          ProcedureCategoryRow,
          $$ProcedureCategoriesTableFilterComposer,
          $$ProcedureCategoriesTableOrderingComposer,
          $$ProcedureCategoriesTableAnnotationComposer,
          $$ProcedureCategoriesTableCreateCompanionBuilder,
          $$ProcedureCategoriesTableUpdateCompanionBuilder,
          (ProcedureCategoryRow, $$ProcedureCategoriesTableReferences),
          ProcedureCategoryRow,
          PrefetchHooks Function({bool proceduresRefs})
        > {
  $$ProcedureCategoriesTableTableManager(
    _$AppDatabase db,
    $ProcedureCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProcedureCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProcedureCategoriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ProcedureCategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> emoji = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> systemKey = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ProcedureCategoriesCompanion(
                id: id,
                name: name,
                emoji: emoji,
                kind: kind,
                systemKey: systemKey,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> emoji = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> systemKey = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ProcedureCategoriesCompanion.insert(
                id: id,
                name: name,
                emoji: emoji,
                kind: kind,
                systemKey: systemKey,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProcedureCategoriesTable, ProcedureCategoryRow>(
                    table,
                  ),
                  $$ProcedureCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({proceduresRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (proceduresRefs) db.procedures],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (proceduresRefs)
                    await $_getPrefetchedDataByColumns<
                      ProcedureCategoryRow,
                      $ProcedureCategoriesTable,
                      ProcedureRow,
                      $ProceduresTable
                    >(
                      currentTable: table,
                      referencedTable: $$ProcedureCategoriesTableReferences
                          ._proceduresRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ProcedureCategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).proceduresRefs,
                      currentColumn: 'id',
                      referencedColumn: 'category_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ProcedureCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProcedureCategoriesTable,
      ProcedureCategoryRow,
      $$ProcedureCategoriesTableFilterComposer,
      $$ProcedureCategoriesTableOrderingComposer,
      $$ProcedureCategoriesTableAnnotationComposer,
      $$ProcedureCategoriesTableCreateCompanionBuilder,
      $$ProcedureCategoriesTableUpdateCompanionBuilder,
      (ProcedureCategoryRow, $$ProcedureCategoriesTableReferences),
      ProcedureCategoryRow,
      PrefetchHooks Function({bool proceduresRefs})
    >;
typedef $$MedicinesTableCreateCompanionBuilder = MedicinesCompanion Function({
  Value<int> id,
  required String name,
  Value<String> description,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$MedicinesTableUpdateCompanionBuilder = MedicinesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> description,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$MedicinesTableReferences
    extends BaseReferences<_$AppDatabase, $MedicinesTable, MedicineRow> {
  $$MedicinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ProceduresTable, List<ProcedureRow>>
  _proceduresRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.procedures,
    aliasName: 'medicines__id__procedures__medicine_id',
  );

  $$ProceduresTableProcessedTableManager get proceduresRefs {
    final manager = $$ProceduresTableTableManager(
      $_db,
      $_db.procedures,
    ).filter((f) => f.medicineId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_proceduresRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MedicinesTableFilterComposer
    extends Composer<_$AppDatabase, $MedicinesTable> {
  $$MedicinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  Expression<bool> proceduresRefs(
    Expression<bool> Function($$ProceduresTableFilterComposer f) f,
  ) {
    final $$ProceduresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.procedures,
      getReferencedColumn: (t) => t.medicineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProceduresTableFilterComposer(
            $db: $db,
            $table: $db.procedures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MedicinesTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicinesTable> {
  $$MedicinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedicinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicinesTable> {
  $$MedicinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> proceduresRefs<T extends Object>(
    Expression<T> Function($$ProceduresTableAnnotationComposer a) f,
  ) {
    final $$ProceduresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.procedures,
      getReferencedColumn: (t) => t.medicineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProceduresTableAnnotationComposer(
            $db: $db,
            $table: $db.procedures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MedicinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicinesTable,
          MedicineRow,
          $$MedicinesTableFilterComposer,
          $$MedicinesTableOrderingComposer,
          $$MedicinesTableAnnotationComposer,
          $$MedicinesTableCreateCompanionBuilder,
          $$MedicinesTableUpdateCompanionBuilder,
          (MedicineRow, $$MedicinesTableReferences),
          MedicineRow,
          PrefetchHooks Function({bool proceduresRefs})
        > {
  $$MedicinesTableTableManager(_$AppDatabase db, $MedicinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => MedicinesCompanion(
                id: id,
                name: name,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> description = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => MedicinesCompanion.insert(
                id: id,
                name: name,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MedicinesTable, MedicineRow>(table),
                  $$MedicinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({proceduresRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (proceduresRefs) db.procedures],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (proceduresRefs)
                    await $_getPrefetchedDataByColumns<
                      MedicineRow,
                      $MedicinesTable,
                      ProcedureRow,
                      $ProceduresTable
                    >(
                      currentTable: table,
                      referencedTable: $$MedicinesTableReferences
                          ._proceduresRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MedicinesTableReferences(
                            db,
                            table,
                            p0,
                          ).proceduresRefs,
                      currentColumn: 'id',
                      referencedColumn: 'medicine_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MedicinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicinesTable,
      MedicineRow,
      $$MedicinesTableFilterComposer,
      $$MedicinesTableOrderingComposer,
      $$MedicinesTableAnnotationComposer,
      $$MedicinesTableCreateCompanionBuilder,
      $$MedicinesTableUpdateCompanionBuilder,
      (MedicineRow, $$MedicinesTableReferences),
      MedicineRow,
      PrefetchHooks Function({bool proceduresRefs})
    >;
typedef $$ProceduresTableCreateCompanionBuilder = ProceduresCompanion Function({
  Value<int> id,
  required int categoryId,
  Value<int?> petId,
  Value<int?> medicineId,
  Value<String?> healthKind,
  required String title,
  Value<String> notes,
  required String scheduleType,
  Value<int?> intervalValue,
  Value<String?> intervalUnit,
  Value<String?> intervalAnchor,
  Value<int> weekdaysMask,
  Value<String> timesJson,
  required LocalDate startDate,
  Value<LocalDate?> endDate,
  Value<bool> active,
  Value<bool> requiresData,
  Value<bool> showOnHome,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$ProceduresTableUpdateCompanionBuilder = ProceduresCompanion Function({
  Value<int> id,
  Value<int> categoryId,
  Value<int?> petId,
  Value<int?> medicineId,
  Value<String?> healthKind,
  Value<String> title,
  Value<String> notes,
  Value<String> scheduleType,
  Value<int?> intervalValue,
  Value<String?> intervalUnit,
  Value<String?> intervalAnchor,
  Value<int> weekdaysMask,
  Value<String> timesJson,
  Value<LocalDate> startDate,
  Value<LocalDate?> endDate,
  Value<bool> active,
  Value<bool> requiresData,
  Value<bool> showOnHome,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$ProceduresTableReferences
    extends BaseReferences<_$AppDatabase, $ProceduresTable, ProcedureRow> {
  $$ProceduresTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProcedureCategoriesTable _categoryIdTable(_$AppDatabase db) => db
      .procedureCategories
      .createAlias('procedures__category_id__procedure_categories__id');

  $$ProcedureCategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$ProcedureCategoriesTableTableManager(
      $_db,
      $_db.procedureCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PetsTable _petIdTable(_$AppDatabase db) =>
      db.pets.createAlias('procedures__pet_id__pets__id');

  $$PetsTableProcessedTableManager? get petId {
    final $_column = $_itemColumn<int>('pet_id');
    if ($_column == null) return null;
    final manager = $$PetsTableTableManager(
      $_db,
      $_db.pets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_petIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MedicinesTable _medicineIdTable(_$AppDatabase db) =>
      db.medicines.createAlias('procedures__medicine_id__medicines__id');

  $$MedicinesTableProcessedTableManager? get medicineId {
    final $_column = $_itemColumn<int>('medicine_id');
    if ($_column == null) return null;
    final manager = $$MedicinesTableTableManager(
      $_db,
      $_db.medicines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_medicineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ProcedureOccurrencesTable,
    List<ProcedureOccurrenceRow>
  >
  _procedureOccurrencesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.procedureOccurrences,
        aliasName: 'procedures__id__procedure_occurrences__procedure_id',
      );

  $$ProcedureOccurrencesTableProcessedTableManager
  get procedureOccurrencesRefs {
    final manager = $$ProcedureOccurrencesTableTableManager(
      $_db,
      $_db.procedureOccurrences,
    ).filter((f) => f.procedureId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _procedureOccurrencesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProceduresTableFilterComposer
    extends Composer<_$AppDatabase, $ProceduresTable> {
  $$ProceduresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get healthKind => $composableBuilder(
    column: $table.healthKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalValue => $composableBuilder(
    column: $table.intervalValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get intervalUnit => $composableBuilder(
    column: $table.intervalUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get intervalAnchor => $composableBuilder(
    column: $table.intervalAnchor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timesJson => $composableBuilder(
    column: $table.timesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String> get startDate =>
      $composableBuilder(
        column: $table.startDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<LocalDate?, LocalDate, String> get endDate =>
      $composableBuilder(
        column: $table.endDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get requiresData => $composableBuilder(
    column: $table.requiresData,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showOnHome => $composableBuilder(
    column: $table.showOnHome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$ProcedureCategoriesTableFilterComposer get categoryId {
    final $$ProcedureCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.procedureCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProcedureCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.procedureCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PetsTableFilterComposer get petId {
    final $$PetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableFilterComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicinesTableFilterComposer get medicineId {
    final $$MedicinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicineId,
      referencedTable: $db.medicines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicinesTableFilterComposer(
            $db: $db,
            $table: $db.medicines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> procedureOccurrencesRefs(
    Expression<bool> Function($$ProcedureOccurrencesTableFilterComposer f) f,
  ) {
    final $$ProcedureOccurrencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.procedureOccurrences,
      getReferencedColumn: (t) => t.procedureId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProcedureOccurrencesTableFilterComposer(
            $db: $db,
            $table: $db.procedureOccurrences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProceduresTableOrderingComposer
    extends Composer<_$AppDatabase, $ProceduresTable> {
  $$ProceduresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get healthKind => $composableBuilder(
    column: $table.healthKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalValue => $composableBuilder(
    column: $table.intervalValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get intervalUnit => $composableBuilder(
    column: $table.intervalUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get intervalAnchor => $composableBuilder(
    column: $table.intervalAnchor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timesJson => $composableBuilder(
    column: $table.timesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get requiresData => $composableBuilder(
    column: $table.requiresData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showOnHome => $composableBuilder(
    column: $table.showOnHome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProcedureCategoriesTableOrderingComposer get categoryId {
    final $$ProcedureCategoriesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoryId,
          referencedTable: $db.procedureCategories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProcedureCategoriesTableOrderingComposer(
                $db: $db,
                $table: $db.procedureCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$PetsTableOrderingComposer get petId {
    final $$PetsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableOrderingComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicinesTableOrderingComposer get medicineId {
    final $$MedicinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicineId,
      referencedTable: $db.medicines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicinesTableOrderingComposer(
            $db: $db,
            $table: $db.medicines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProceduresTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProceduresTable> {
  $$ProceduresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get healthKind => $composableBuilder(
    column: $table.healthKind,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalValue => $composableBuilder(
    column: $table.intervalValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get intervalUnit => $composableBuilder(
    column: $table.intervalUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get intervalAnchor => $composableBuilder(
    column: $table.intervalAnchor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => column,
  );

  GeneratedColumn<String> get timesJson =>
      $composableBuilder(column: $table.timesJson, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate, String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate?, String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<bool> get requiresData => $composableBuilder(
    column: $table.requiresData,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get showOnHome => $composableBuilder(
    column: $table.showOnHome,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProcedureCategoriesTableAnnotationComposer get categoryId {
    final $$ProcedureCategoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoryId,
          referencedTable: $db.procedureCategories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProcedureCategoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.procedureCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$PetsTableAnnotationComposer get petId {
    final $$PetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.petId,
      referencedTable: $db.pets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PetsTableAnnotationComposer(
            $db: $db,
            $table: $db.pets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicinesTableAnnotationComposer get medicineId {
    final $$MedicinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicineId,
      referencedTable: $db.medicines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicinesTableAnnotationComposer(
            $db: $db,
            $table: $db.medicines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> procedureOccurrencesRefs<T extends Object>(
    Expression<T> Function($$ProcedureOccurrencesTableAnnotationComposer a) f,
  ) {
    final $$ProcedureOccurrencesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.procedureOccurrences,
          getReferencedColumn: (t) => t.procedureId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProcedureOccurrencesTableAnnotationComposer(
                $db: $db,
                $table: $db.procedureOccurrences,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProceduresTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProceduresTable,
          ProcedureRow,
          $$ProceduresTableFilterComposer,
          $$ProceduresTableOrderingComposer,
          $$ProceduresTableAnnotationComposer,
          $$ProceduresTableCreateCompanionBuilder,
          $$ProceduresTableUpdateCompanionBuilder,
          (ProcedureRow, $$ProceduresTableReferences),
          ProcedureRow,
          PrefetchHooks Function({
            bool categoryId,
            bool petId,
            bool medicineId,
            bool procedureOccurrencesRefs,
          })
        > {
  $$ProceduresTableTableManager(_$AppDatabase db, $ProceduresTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProceduresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProceduresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProceduresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<int?> petId = const Value.absent(),
                Value<int?> medicineId = const Value.absent(),
                Value<String?> healthKind = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> scheduleType = const Value.absent(),
                Value<int?> intervalValue = const Value.absent(),
                Value<String?> intervalUnit = const Value.absent(),
                Value<String?> intervalAnchor = const Value.absent(),
                Value<int> weekdaysMask = const Value.absent(),
                Value<String> timesJson = const Value.absent(),
                Value<LocalDate> startDate = const Value.absent(),
                Value<LocalDate?> endDate = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<bool> requiresData = const Value.absent(),
                Value<bool> showOnHome = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ProceduresCompanion(
                id: id,
                categoryId: categoryId,
                petId: petId,
                medicineId: medicineId,
                healthKind: healthKind,
                title: title,
                notes: notes,
                scheduleType: scheduleType,
                intervalValue: intervalValue,
                intervalUnit: intervalUnit,
                intervalAnchor: intervalAnchor,
                weekdaysMask: weekdaysMask,
                timesJson: timesJson,
                startDate: startDate,
                endDate: endDate,
                active: active,
                requiresData: requiresData,
                showOnHome: showOnHome,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int categoryId,
                Value<int?> petId = const Value.absent(),
                Value<int?> medicineId = const Value.absent(),
                Value<String?> healthKind = const Value.absent(),
                required String title,
                Value<String> notes = const Value.absent(),
                required String scheduleType,
                Value<int?> intervalValue = const Value.absent(),
                Value<String?> intervalUnit = const Value.absent(),
                Value<String?> intervalAnchor = const Value.absent(),
                Value<int> weekdaysMask = const Value.absent(),
                Value<String> timesJson = const Value.absent(),
                required LocalDate startDate,
                Value<LocalDate?> endDate = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<bool> requiresData = const Value.absent(),
                Value<bool> showOnHome = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ProceduresCompanion.insert(
                id: id,
                categoryId: categoryId,
                petId: petId,
                medicineId: medicineId,
                healthKind: healthKind,
                title: title,
                notes: notes,
                scheduleType: scheduleType,
                intervalValue: intervalValue,
                intervalUnit: intervalUnit,
                intervalAnchor: intervalAnchor,
                weekdaysMask: weekdaysMask,
                timesJson: timesJson,
                startDate: startDate,
                endDate: endDate,
                active: active,
                requiresData: requiresData,
                showOnHome: showOnHome,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProceduresTable, ProcedureRow>(table),
                  $$ProceduresTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                categoryId = false,
                petId = false,
                medicineId = false,
                procedureOccurrencesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (procedureOccurrencesRefs) db.procedureOccurrences,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (categoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.categoryId,
                            referencedTable: $$ProceduresTableReferences
                                ._categoryIdTable(db),
                            referencedColumn: $$ProceduresTableReferences
                                ._categoryIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (petId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.petId,
                            referencedTable: $$ProceduresTableReferences
                                ._petIdTable(db),
                            referencedColumn: $$ProceduresTableReferences
                                ._petIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (medicineId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.medicineId,
                            referencedTable: $$ProceduresTableReferences
                                ._medicineIdTable(db),
                            referencedColumn: $$ProceduresTableReferences
                                ._medicineIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (procedureOccurrencesRefs)
                        await $_getPrefetchedDataByColumns<
                          ProcedureRow,
                          $ProceduresTable,
                          ProcedureOccurrenceRow,
                          $ProcedureOccurrencesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProceduresTableReferences
                              ._procedureOccurrencesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProceduresTableReferences(
                                db,
                                table,
                                p0,
                              ).procedureOccurrencesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'procedure_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProceduresTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProceduresTable,
      ProcedureRow,
      $$ProceduresTableFilterComposer,
      $$ProceduresTableOrderingComposer,
      $$ProceduresTableAnnotationComposer,
      $$ProceduresTableCreateCompanionBuilder,
      $$ProceduresTableUpdateCompanionBuilder,
      (ProcedureRow, $$ProceduresTableReferences),
      ProcedureRow,
      PrefetchHooks Function({
        bool categoryId,
        bool petId,
        bool medicineId,
        bool procedureOccurrencesRefs,
      })
    >;
typedef $$ProcedureOccurrencesTableCreateCompanionBuilder =
    ProcedureOccurrencesCompanion Function({
      Value<int> id,
      required int procedureId,
      required DateTime scheduledAt,
      required LocalDate dueDate,
      required int slotIndex,
      Value<String> status,
      Value<DateTime?> completedAt,
      Value<String> note,
      Value<int?> durationMinutes,
      Value<int?> amountGrams,
      required DateTime createdAt,
    });
typedef $$ProcedureOccurrencesTableUpdateCompanionBuilder =
    ProcedureOccurrencesCompanion Function({
      Value<int> id,
      Value<int> procedureId,
      Value<DateTime> scheduledAt,
      Value<LocalDate> dueDate,
      Value<int> slotIndex,
      Value<String> status,
      Value<DateTime?> completedAt,
      Value<String> note,
      Value<int?> durationMinutes,
      Value<int?> amountGrams,
      Value<DateTime> createdAt,
    });

final class $$ProcedureOccurrencesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProcedureOccurrencesTable,
          ProcedureOccurrenceRow
        > {
  $$ProcedureOccurrencesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProceduresTable _procedureIdTable(_$AppDatabase db) => db.procedures
      .createAlias('procedure_occurrences__procedure_id__procedures__id');

  $$ProceduresTableProcessedTableManager get procedureId {
    final $_column = $_itemColumn<int>('procedure_id')!;

    final manager = $$ProceduresTableTableManager(
      $_db,
      $_db.procedures,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_procedureIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProcedureOccurrencesTableFilterComposer
    extends Composer<_$AppDatabase, $ProcedureOccurrencesTable> {
  $$ProcedureOccurrencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get scheduledAt =>
      $composableBuilder(
        column: $table.scheduledAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String> get dueDate =>
      $composableBuilder(
        column: $table.dueDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get slotIndex => $composableBuilder(
    column: $table.slotIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String> get completedAt =>
      $composableBuilder(
        column: $table.completedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountGrams => $composableBuilder(
    column: $table.amountGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$ProceduresTableFilterComposer get procedureId {
    final $$ProceduresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.procedureId,
      referencedTable: $db.procedures,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProceduresTableFilterComposer(
            $db: $db,
            $table: $db.procedures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProcedureOccurrencesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProcedureOccurrencesTable> {
  $$ProcedureOccurrencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get slotIndex => $composableBuilder(
    column: $table.slotIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountGrams => $composableBuilder(
    column: $table.amountGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProceduresTableOrderingComposer get procedureId {
    final $$ProceduresTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.procedureId,
      referencedTable: $db.procedures,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProceduresTableOrderingComposer(
            $db: $db,
            $table: $db.procedures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProcedureOccurrencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProcedureOccurrencesTable> {
  $$ProcedureOccurrencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get scheduledAt =>
      $composableBuilder(
        column: $table.scheduledAt,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<LocalDate, String> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<int> get slotIndex =>
      $composableBuilder(column: $table.slotIndex, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, String> get completedAt =>
      $composableBuilder(
        column: $table.completedAt,
        builder: (column) => column,
      );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountGrams => $composableBuilder(
    column: $table.amountGrams,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProceduresTableAnnotationComposer get procedureId {
    final $$ProceduresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.procedureId,
      referencedTable: $db.procedures,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProceduresTableAnnotationComposer(
            $db: $db,
            $table: $db.procedures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProcedureOccurrencesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProcedureOccurrencesTable,
          ProcedureOccurrenceRow,
          $$ProcedureOccurrencesTableFilterComposer,
          $$ProcedureOccurrencesTableOrderingComposer,
          $$ProcedureOccurrencesTableAnnotationComposer,
          $$ProcedureOccurrencesTableCreateCompanionBuilder,
          $$ProcedureOccurrencesTableUpdateCompanionBuilder,
          (ProcedureOccurrenceRow, $$ProcedureOccurrencesTableReferences),
          ProcedureOccurrenceRow,
          PrefetchHooks Function({bool procedureId})
        > {
  $$ProcedureOccurrencesTableTableManager(
    _$AppDatabase db,
    $ProcedureOccurrencesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProcedureOccurrencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProcedureOccurrencesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ProcedureOccurrencesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> procedureId = const Value.absent(),
                Value<DateTime> scheduledAt = const Value.absent(),
                Value<LocalDate> dueDate = const Value.absent(),
                Value<int> slotIndex = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int?> durationMinutes = const Value.absent(),
                Value<int?> amountGrams = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ProcedureOccurrencesCompanion(
                id: id,
                procedureId: procedureId,
                scheduledAt: scheduledAt,
                dueDate: dueDate,
                slotIndex: slotIndex,
                status: status,
                completedAt: completedAt,
                note: note,
                durationMinutes: durationMinutes,
                amountGrams: amountGrams,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int procedureId,
                required DateTime scheduledAt,
                required LocalDate dueDate,
                required int slotIndex,
                Value<String> status = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int?> durationMinutes = const Value.absent(),
                Value<int?> amountGrams = const Value.absent(),
                required DateTime createdAt,
              }) => ProcedureOccurrencesCompanion.insert(
                id: id,
                procedureId: procedureId,
                scheduledAt: scheduledAt,
                dueDate: dueDate,
                slotIndex: slotIndex,
                status: status,
                completedAt: completedAt,
                note: note,
                durationMinutes: durationMinutes,
                amountGrams: amountGrams,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ProcedureOccurrencesTable,
                    ProcedureOccurrenceRow
                  >(table),
                  $$ProcedureOccurrencesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({procedureId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (procedureId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.procedureId,
                        referencedTable: $$ProcedureOccurrencesTableReferences
                            ._procedureIdTable(db),
                        referencedColumn: $$ProcedureOccurrencesTableReferences
                            ._procedureIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProcedureOccurrencesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProcedureOccurrencesTable,
      ProcedureOccurrenceRow,
      $$ProcedureOccurrencesTableFilterComposer,
      $$ProcedureOccurrencesTableOrderingComposer,
      $$ProcedureOccurrencesTableAnnotationComposer,
      $$ProcedureOccurrencesTableCreateCompanionBuilder,
      $$ProcedureOccurrencesTableUpdateCompanionBuilder,
      (ProcedureOccurrenceRow, $$ProcedureOccurrencesTableReferences),
      ProcedureOccurrenceRow,
      PrefetchHooks Function({bool procedureId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PetsTableTableManager get pets => $$PetsTableTableManager(_db, _db.pets);
  $$DiaryEntriesTableTableManager get diaryEntries =>
      $$DiaryEntriesTableTableManager(_db, _db.diaryEntries);
  $$NotificationsTableTableManager get notifications =>
      $$NotificationsTableTableManager(_db, _db.notifications);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$AttachmentsTableTableManager get attachments =>
      $$AttachmentsTableTableManager(_db, _db.attachments);
  $$HealthRecordsTableTableManager get healthRecords =>
      $$HealthRecordsTableTableManager(_db, _db.healthRecords);
  $$WeightEntriesTableTableManager get weightEntries =>
      $$WeightEntriesTableTableManager(_db, _db.weightEntries);
  $$FeedingPlansTableTableManager get feedingPlans =>
      $$FeedingPlansTableTableManager(_db, _db.feedingPlans);
  $$DocumentsTableTableManager get documents =>
      $$DocumentsTableTableManager(_db, _db.documents);
  $$ProcedureCategoriesTableTableManager get procedureCategories =>
      $$ProcedureCategoriesTableTableManager(_db, _db.procedureCategories);
  $$MedicinesTableTableManager get medicines =>
      $$MedicinesTableTableManager(_db, _db.medicines);
  $$ProceduresTableTableManager get procedures =>
      $$ProceduresTableTableManager(_db, _db.procedures);
  $$ProcedureOccurrencesTableTableManager get procedureOccurrences =>
      $$ProcedureOccurrencesTableTableManager(_db, _db.procedureOccurrences);
}
