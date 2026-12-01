// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CharacterRecordsTable extends CharacterRecords
    with TableInfo<$CharacterRecordsTable, CharacterRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharacterRecordsTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backstoryMeta = const VerificationMeta(
    'backstory',
  );
  @override
  late final GeneratedColumn<String> backstory = GeneratedColumn<String>(
    'backstory',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _classIdMeta = const VerificationMeta(
    'classId',
  );
  @override
  late final GeneratedColumn<String> classId = GeneratedColumn<String>(
    'class_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subclassIdMeta = const VerificationMeta(
    'subclassId',
  );
  @override
  late final GeneratedColumn<String> subclassId = GeneratedColumn<String>(
    'subclass_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _raceIdMeta = const VerificationMeta('raceId');
  @override
  late final GeneratedColumn<String> raceId = GeneratedColumn<String>(
    'race_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subraceIdMeta = const VerificationMeta(
    'subraceId',
  );
  @override
  late final GeneratedColumn<String> subraceId = GeneratedColumn<String>(
    'subrace_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _strengthMeta = const VerificationMeta(
    'strength',
  );
  @override
  late final GeneratedColumn<int> strength = GeneratedColumn<int>(
    'strength',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dexterityMeta = const VerificationMeta(
    'dexterity',
  );
  @override
  late final GeneratedColumn<int> dexterity = GeneratedColumn<int>(
    'dexterity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _constitutionMeta = const VerificationMeta(
    'constitution',
  );
  @override
  late final GeneratedColumn<int> constitution = GeneratedColumn<int>(
    'constitution',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intelligenceMeta = const VerificationMeta(
    'intelligence',
  );
  @override
  late final GeneratedColumn<int> intelligence = GeneratedColumn<int>(
    'intelligence',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wisdomMeta = const VerificationMeta('wisdom');
  @override
  late final GeneratedColumn<int> wisdom = GeneratedColumn<int>(
    'wisdom',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _charismaMeta = const VerificationMeta(
    'charisma',
  );
  @override
  late final GeneratedColumn<int> charisma = GeneratedColumn<int>(
    'charisma',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _copperMeta = const VerificationMeta('copper');
  @override
  late final GeneratedColumn<int> copper = GeneratedColumn<int>(
    'copper',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _silverMeta = const VerificationMeta('silver');
  @override
  late final GeneratedColumn<int> silver = GeneratedColumn<int>(
    'silver',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _electrumMeta = const VerificationMeta(
    'electrum',
  );
  @override
  late final GeneratedColumn<int> electrum = GeneratedColumn<int>(
    'electrum',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _goldMeta = const VerificationMeta('gold');
  @override
  late final GeneratedColumn<int> gold = GeneratedColumn<int>(
    'gold',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _platinumMeta = const VerificationMeta(
    'platinum',
  );
  @override
  late final GeneratedColumn<int> platinum = GeneratedColumn<int>(
    'platinum',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    backstory,
    classId,
    subclassId,
    raceId,
    subraceId,
    level,
    strength,
    dexterity,
    constitution,
    intelligence,
    wisdom,
    charisma,
    copper,
    silver,
    electrum,
    gold,
    platinum,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'character_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<CharacterRecord> instance, {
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
    if (data.containsKey('backstory')) {
      context.handle(
        _backstoryMeta,
        backstory.isAcceptableOrUnknown(data['backstory']!, _backstoryMeta),
      );
    }
    if (data.containsKey('class_id')) {
      context.handle(
        _classIdMeta,
        classId.isAcceptableOrUnknown(data['class_id']!, _classIdMeta),
      );
    } else if (isInserting) {
      context.missing(_classIdMeta);
    }
    if (data.containsKey('subclass_id')) {
      context.handle(
        _subclassIdMeta,
        subclassId.isAcceptableOrUnknown(data['subclass_id']!, _subclassIdMeta),
      );
    }
    if (data.containsKey('race_id')) {
      context.handle(
        _raceIdMeta,
        raceId.isAcceptableOrUnknown(data['race_id']!, _raceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_raceIdMeta);
    }
    if (data.containsKey('subrace_id')) {
      context.handle(
        _subraceIdMeta,
        subraceId.isAcceptableOrUnknown(data['subrace_id']!, _subraceIdMeta),
      );
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    }
    if (data.containsKey('strength')) {
      context.handle(
        _strengthMeta,
        strength.isAcceptableOrUnknown(data['strength']!, _strengthMeta),
      );
    } else if (isInserting) {
      context.missing(_strengthMeta);
    }
    if (data.containsKey('dexterity')) {
      context.handle(
        _dexterityMeta,
        dexterity.isAcceptableOrUnknown(data['dexterity']!, _dexterityMeta),
      );
    } else if (isInserting) {
      context.missing(_dexterityMeta);
    }
    if (data.containsKey('constitution')) {
      context.handle(
        _constitutionMeta,
        constitution.isAcceptableOrUnknown(
          data['constitution']!,
          _constitutionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_constitutionMeta);
    }
    if (data.containsKey('intelligence')) {
      context.handle(
        _intelligenceMeta,
        intelligence.isAcceptableOrUnknown(
          data['intelligence']!,
          _intelligenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_intelligenceMeta);
    }
    if (data.containsKey('wisdom')) {
      context.handle(
        _wisdomMeta,
        wisdom.isAcceptableOrUnknown(data['wisdom']!, _wisdomMeta),
      );
    } else if (isInserting) {
      context.missing(_wisdomMeta);
    }
    if (data.containsKey('charisma')) {
      context.handle(
        _charismaMeta,
        charisma.isAcceptableOrUnknown(data['charisma']!, _charismaMeta),
      );
    } else if (isInserting) {
      context.missing(_charismaMeta);
    }
    if (data.containsKey('copper')) {
      context.handle(
        _copperMeta,
        copper.isAcceptableOrUnknown(data['copper']!, _copperMeta),
      );
    }
    if (data.containsKey('silver')) {
      context.handle(
        _silverMeta,
        silver.isAcceptableOrUnknown(data['silver']!, _silverMeta),
      );
    }
    if (data.containsKey('electrum')) {
      context.handle(
        _electrumMeta,
        electrum.isAcceptableOrUnknown(data['electrum']!, _electrumMeta),
      );
    }
    if (data.containsKey('gold')) {
      context.handle(
        _goldMeta,
        gold.isAcceptableOrUnknown(data['gold']!, _goldMeta),
      );
    }
    if (data.containsKey('platinum')) {
      context.handle(
        _platinumMeta,
        platinum.isAcceptableOrUnknown(data['platinum']!, _platinumMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CharacterRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CharacterRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      backstory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backstory'],
      )!,
      classId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}class_id'],
      )!,
      subclassId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subclass_id'],
      ),
      raceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}race_id'],
      )!,
      subraceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subrace_id'],
      ),
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      strength: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}strength'],
      )!,
      dexterity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dexterity'],
      )!,
      constitution: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}constitution'],
      )!,
      intelligence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intelligence'],
      )!,
      wisdom: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wisdom'],
      )!,
      charisma: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}charisma'],
      )!,
      copper: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}copper'],
      )!,
      silver: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}silver'],
      )!,
      electrum: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}electrum'],
      )!,
      gold: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gold'],
      )!,
      platinum: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}platinum'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CharacterRecordsTable createAlias(String alias) {
    return $CharacterRecordsTable(attachedDatabase, alias);
  }
}

class CharacterRecord extends DataClass implements Insertable<CharacterRecord> {
  final int id;
  final String name;

  /// Свободный текст игрока. Пустая строка — нормальное значение.
  final String backstory;

  /// `DndClass.id`: `barbarian`, `wizard`…
  final String classId;

  /// `Subclass.id` или `null`, если подкласс не выбран.
  final String? subclassId;

  /// `Race.id`: `half-elf`, `dwarf`…
  final String raceId;

  /// `Subrace.id` или `null`, если у расы нет подрас.
  final String? subraceId;
  final int level;
  final int strength;
  final int dexterity;
  final int constitution;
  final int intelligence;
  final int wisdom;
  final int charisma;
  final int copper;
  final int silver;
  final int electrum;
  final int gold;
  final int platinum;
  final DateTime createdAt;
  const CharacterRecord({
    required this.id,
    required this.name,
    required this.backstory,
    required this.classId,
    this.subclassId,
    required this.raceId,
    this.subraceId,
    required this.level,
    required this.strength,
    required this.dexterity,
    required this.constitution,
    required this.intelligence,
    required this.wisdom,
    required this.charisma,
    required this.copper,
    required this.silver,
    required this.electrum,
    required this.gold,
    required this.platinum,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['backstory'] = Variable<String>(backstory);
    map['class_id'] = Variable<String>(classId);
    if (!nullToAbsent || subclassId != null) {
      map['subclass_id'] = Variable<String>(subclassId);
    }
    map['race_id'] = Variable<String>(raceId);
    if (!nullToAbsent || subraceId != null) {
      map['subrace_id'] = Variable<String>(subraceId);
    }
    map['level'] = Variable<int>(level);
    map['strength'] = Variable<int>(strength);
    map['dexterity'] = Variable<int>(dexterity);
    map['constitution'] = Variable<int>(constitution);
    map['intelligence'] = Variable<int>(intelligence);
    map['wisdom'] = Variable<int>(wisdom);
    map['charisma'] = Variable<int>(charisma);
    map['copper'] = Variable<int>(copper);
    map['silver'] = Variable<int>(silver);
    map['electrum'] = Variable<int>(electrum);
    map['gold'] = Variable<int>(gold);
    map['platinum'] = Variable<int>(platinum);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CharacterRecordsCompanion toCompanion(bool nullToAbsent) {
    return CharacterRecordsCompanion(
      id: Value(id),
      name: Value(name),
      backstory: Value(backstory),
      classId: Value(classId),
      subclassId: subclassId == null && nullToAbsent
          ? const Value.absent()
          : Value(subclassId),
      raceId: Value(raceId),
      subraceId: subraceId == null && nullToAbsent
          ? const Value.absent()
          : Value(subraceId),
      level: Value(level),
      strength: Value(strength),
      dexterity: Value(dexterity),
      constitution: Value(constitution),
      intelligence: Value(intelligence),
      wisdom: Value(wisdom),
      charisma: Value(charisma),
      copper: Value(copper),
      silver: Value(silver),
      electrum: Value(electrum),
      gold: Value(gold),
      platinum: Value(platinum),
      createdAt: Value(createdAt),
    );
  }

  factory CharacterRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CharacterRecord(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      backstory: serializer.fromJson<String>(json['backstory']),
      classId: serializer.fromJson<String>(json['classId']),
      subclassId: serializer.fromJson<String?>(json['subclassId']),
      raceId: serializer.fromJson<String>(json['raceId']),
      subraceId: serializer.fromJson<String?>(json['subraceId']),
      level: serializer.fromJson<int>(json['level']),
      strength: serializer.fromJson<int>(json['strength']),
      dexterity: serializer.fromJson<int>(json['dexterity']),
      constitution: serializer.fromJson<int>(json['constitution']),
      intelligence: serializer.fromJson<int>(json['intelligence']),
      wisdom: serializer.fromJson<int>(json['wisdom']),
      charisma: serializer.fromJson<int>(json['charisma']),
      copper: serializer.fromJson<int>(json['copper']),
      silver: serializer.fromJson<int>(json['silver']),
      electrum: serializer.fromJson<int>(json['electrum']),
      gold: serializer.fromJson<int>(json['gold']),
      platinum: serializer.fromJson<int>(json['platinum']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'backstory': serializer.toJson<String>(backstory),
      'classId': serializer.toJson<String>(classId),
      'subclassId': serializer.toJson<String?>(subclassId),
      'raceId': serializer.toJson<String>(raceId),
      'subraceId': serializer.toJson<String?>(subraceId),
      'level': serializer.toJson<int>(level),
      'strength': serializer.toJson<int>(strength),
      'dexterity': serializer.toJson<int>(dexterity),
      'constitution': serializer.toJson<int>(constitution),
      'intelligence': serializer.toJson<int>(intelligence),
      'wisdom': serializer.toJson<int>(wisdom),
      'charisma': serializer.toJson<int>(charisma),
      'copper': serializer.toJson<int>(copper),
      'silver': serializer.toJson<int>(silver),
      'electrum': serializer.toJson<int>(electrum),
      'gold': serializer.toJson<int>(gold),
      'platinum': serializer.toJson<int>(platinum),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CharacterRecord copyWith({
    int? id,
    String? name,
    String? backstory,
    String? classId,
    Value<String?> subclassId = const Value.absent(),
    String? raceId,
    Value<String?> subraceId = const Value.absent(),
    int? level,
    int? strength,
    int? dexterity,
    int? constitution,
    int? intelligence,
    int? wisdom,
    int? charisma,
    int? copper,
    int? silver,
    int? electrum,
    int? gold,
    int? platinum,
    DateTime? createdAt,
  }) => CharacterRecord(
    id: id ?? this.id,
    name: name ?? this.name,
    backstory: backstory ?? this.backstory,
    classId: classId ?? this.classId,
    subclassId: subclassId.present ? subclassId.value : this.subclassId,
    raceId: raceId ?? this.raceId,
    subraceId: subraceId.present ? subraceId.value : this.subraceId,
    level: level ?? this.level,
    strength: strength ?? this.strength,
    dexterity: dexterity ?? this.dexterity,
    constitution: constitution ?? this.constitution,
    intelligence: intelligence ?? this.intelligence,
    wisdom: wisdom ?? this.wisdom,
    charisma: charisma ?? this.charisma,
    copper: copper ?? this.copper,
    silver: silver ?? this.silver,
    electrum: electrum ?? this.electrum,
    gold: gold ?? this.gold,
    platinum: platinum ?? this.platinum,
    createdAt: createdAt ?? this.createdAt,
  );
  CharacterRecord copyWithCompanion(CharacterRecordsCompanion data) {
    return CharacterRecord(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      backstory: data.backstory.present ? data.backstory.value : this.backstory,
      classId: data.classId.present ? data.classId.value : this.classId,
      subclassId: data.subclassId.present
          ? data.subclassId.value
          : this.subclassId,
      raceId: data.raceId.present ? data.raceId.value : this.raceId,
      subraceId: data.subraceId.present ? data.subraceId.value : this.subraceId,
      level: data.level.present ? data.level.value : this.level,
      strength: data.strength.present ? data.strength.value : this.strength,
      dexterity: data.dexterity.present ? data.dexterity.value : this.dexterity,
      constitution: data.constitution.present
          ? data.constitution.value
          : this.constitution,
      intelligence: data.intelligence.present
          ? data.intelligence.value
          : this.intelligence,
      wisdom: data.wisdom.present ? data.wisdom.value : this.wisdom,
      charisma: data.charisma.present ? data.charisma.value : this.charisma,
      copper: data.copper.present ? data.copper.value : this.copper,
      silver: data.silver.present ? data.silver.value : this.silver,
      electrum: data.electrum.present ? data.electrum.value : this.electrum,
      gold: data.gold.present ? data.gold.value : this.gold,
      platinum: data.platinum.present ? data.platinum.value : this.platinum,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CharacterRecord(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('backstory: $backstory, ')
          ..write('classId: $classId, ')
          ..write('subclassId: $subclassId, ')
          ..write('raceId: $raceId, ')
          ..write('subraceId: $subraceId, ')
          ..write('level: $level, ')
          ..write('strength: $strength, ')
          ..write('dexterity: $dexterity, ')
          ..write('constitution: $constitution, ')
          ..write('intelligence: $intelligence, ')
          ..write('wisdom: $wisdom, ')
          ..write('charisma: $charisma, ')
          ..write('copper: $copper, ')
          ..write('silver: $silver, ')
          ..write('electrum: $electrum, ')
          ..write('gold: $gold, ')
          ..write('platinum: $platinum, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    backstory,
    classId,
    subclassId,
    raceId,
    subraceId,
    level,
    strength,
    dexterity,
    constitution,
    intelligence,
    wisdom,
    charisma,
    copper,
    silver,
    electrum,
    gold,
    platinum,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CharacterRecord &&
          other.id == this.id &&
          other.name == this.name &&
          other.backstory == this.backstory &&
          other.classId == this.classId &&
          other.subclassId == this.subclassId &&
          other.raceId == this.raceId &&
          other.subraceId == this.subraceId &&
          other.level == this.level &&
          other.strength == this.strength &&
          other.dexterity == this.dexterity &&
          other.constitution == this.constitution &&
          other.intelligence == this.intelligence &&
          other.wisdom == this.wisdom &&
          other.charisma == this.charisma &&
          other.copper == this.copper &&
          other.silver == this.silver &&
          other.electrum == this.electrum &&
          other.gold == this.gold &&
          other.platinum == this.platinum &&
          other.createdAt == this.createdAt);
}

class CharacterRecordsCompanion extends UpdateCompanion<CharacterRecord> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> backstory;
  final Value<String> classId;
  final Value<String?> subclassId;
  final Value<String> raceId;
  final Value<String?> subraceId;
  final Value<int> level;
  final Value<int> strength;
  final Value<int> dexterity;
  final Value<int> constitution;
  final Value<int> intelligence;
  final Value<int> wisdom;
  final Value<int> charisma;
  final Value<int> copper;
  final Value<int> silver;
  final Value<int> electrum;
  final Value<int> gold;
  final Value<int> platinum;
  final Value<DateTime> createdAt;
  const CharacterRecordsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.backstory = const Value.absent(),
    this.classId = const Value.absent(),
    this.subclassId = const Value.absent(),
    this.raceId = const Value.absent(),
    this.subraceId = const Value.absent(),
    this.level = const Value.absent(),
    this.strength = const Value.absent(),
    this.dexterity = const Value.absent(),
    this.constitution = const Value.absent(),
    this.intelligence = const Value.absent(),
    this.wisdom = const Value.absent(),
    this.charisma = const Value.absent(),
    this.copper = const Value.absent(),
    this.silver = const Value.absent(),
    this.electrum = const Value.absent(),
    this.gold = const Value.absent(),
    this.platinum = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  CharacterRecordsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.backstory = const Value.absent(),
    required String classId,
    this.subclassId = const Value.absent(),
    required String raceId,
    this.subraceId = const Value.absent(),
    this.level = const Value.absent(),
    required int strength,
    required int dexterity,
    required int constitution,
    required int intelligence,
    required int wisdom,
    required int charisma,
    this.copper = const Value.absent(),
    this.silver = const Value.absent(),
    this.electrum = const Value.absent(),
    this.gold = const Value.absent(),
    this.platinum = const Value.absent(),
    required DateTime createdAt,
  }) : name = Value(name),
       classId = Value(classId),
       raceId = Value(raceId),
       strength = Value(strength),
       dexterity = Value(dexterity),
       constitution = Value(constitution),
       intelligence = Value(intelligence),
       wisdom = Value(wisdom),
       charisma = Value(charisma),
       createdAt = Value(createdAt);
  static Insertable<CharacterRecord> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? backstory,
    Expression<String>? classId,
    Expression<String>? subclassId,
    Expression<String>? raceId,
    Expression<String>? subraceId,
    Expression<int>? level,
    Expression<int>? strength,
    Expression<int>? dexterity,
    Expression<int>? constitution,
    Expression<int>? intelligence,
    Expression<int>? wisdom,
    Expression<int>? charisma,
    Expression<int>? copper,
    Expression<int>? silver,
    Expression<int>? electrum,
    Expression<int>? gold,
    Expression<int>? platinum,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (backstory != null) 'backstory': backstory,
      if (classId != null) 'class_id': classId,
      if (subclassId != null) 'subclass_id': subclassId,
      if (raceId != null) 'race_id': raceId,
      if (subraceId != null) 'subrace_id': subraceId,
      if (level != null) 'level': level,
      if (strength != null) 'strength': strength,
      if (dexterity != null) 'dexterity': dexterity,
      if (constitution != null) 'constitution': constitution,
      if (intelligence != null) 'intelligence': intelligence,
      if (wisdom != null) 'wisdom': wisdom,
      if (charisma != null) 'charisma': charisma,
      if (copper != null) 'copper': copper,
      if (silver != null) 'silver': silver,
      if (electrum != null) 'electrum': electrum,
      if (gold != null) 'gold': gold,
      if (platinum != null) 'platinum': platinum,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  CharacterRecordsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? backstory,
    Value<String>? classId,
    Value<String?>? subclassId,
    Value<String>? raceId,
    Value<String?>? subraceId,
    Value<int>? level,
    Value<int>? strength,
    Value<int>? dexterity,
    Value<int>? constitution,
    Value<int>? intelligence,
    Value<int>? wisdom,
    Value<int>? charisma,
    Value<int>? copper,
    Value<int>? silver,
    Value<int>? electrum,
    Value<int>? gold,
    Value<int>? platinum,
    Value<DateTime>? createdAt,
  }) {
    return CharacterRecordsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      backstory: backstory ?? this.backstory,
      classId: classId ?? this.classId,
      subclassId: subclassId ?? this.subclassId,
      raceId: raceId ?? this.raceId,
      subraceId: subraceId ?? this.subraceId,
      level: level ?? this.level,
      strength: strength ?? this.strength,
      dexterity: dexterity ?? this.dexterity,
      constitution: constitution ?? this.constitution,
      intelligence: intelligence ?? this.intelligence,
      wisdom: wisdom ?? this.wisdom,
      charisma: charisma ?? this.charisma,
      copper: copper ?? this.copper,
      silver: silver ?? this.silver,
      electrum: electrum ?? this.electrum,
      gold: gold ?? this.gold,
      platinum: platinum ?? this.platinum,
      createdAt: createdAt ?? this.createdAt,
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
    if (backstory.present) {
      map['backstory'] = Variable<String>(backstory.value);
    }
    if (classId.present) {
      map['class_id'] = Variable<String>(classId.value);
    }
    if (subclassId.present) {
      map['subclass_id'] = Variable<String>(subclassId.value);
    }
    if (raceId.present) {
      map['race_id'] = Variable<String>(raceId.value);
    }
    if (subraceId.present) {
      map['subrace_id'] = Variable<String>(subraceId.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (strength.present) {
      map['strength'] = Variable<int>(strength.value);
    }
    if (dexterity.present) {
      map['dexterity'] = Variable<int>(dexterity.value);
    }
    if (constitution.present) {
      map['constitution'] = Variable<int>(constitution.value);
    }
    if (intelligence.present) {
      map['intelligence'] = Variable<int>(intelligence.value);
    }
    if (wisdom.present) {
      map['wisdom'] = Variable<int>(wisdom.value);
    }
    if (charisma.present) {
      map['charisma'] = Variable<int>(charisma.value);
    }
    if (copper.present) {
      map['copper'] = Variable<int>(copper.value);
    }
    if (silver.present) {
      map['silver'] = Variable<int>(silver.value);
    }
    if (electrum.present) {
      map['electrum'] = Variable<int>(electrum.value);
    }
    if (gold.present) {
      map['gold'] = Variable<int>(gold.value);
    }
    if (platinum.present) {
      map['platinum'] = Variable<int>(platinum.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharacterRecordsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('backstory: $backstory, ')
          ..write('classId: $classId, ')
          ..write('subclassId: $subclassId, ')
          ..write('raceId: $raceId, ')
          ..write('subraceId: $subraceId, ')
          ..write('level: $level, ')
          ..write('strength: $strength, ')
          ..write('dexterity: $dexterity, ')
          ..write('constitution: $constitution, ')
          ..write('intelligence: $intelligence, ')
          ..write('wisdom: $wisdom, ')
          ..write('charisma: $charisma, ')
          ..write('copper: $copper, ')
          ..write('silver: $silver, ')
          ..write('electrum: $electrum, ')
          ..write('gold: $gold, ')
          ..write('platinum: $platinum, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $CustomContentsTable extends CustomContents
    with TableInfo<$CustomContentsTable, CustomContent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomContentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hitDieMeta = const VerificationMeta('hitDie');
  @override
  late final GeneratedColumn<int> hitDie = GeneratedColumn<int>(
    'hit_die',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _savingThrowsMeta = const VerificationMeta(
    'savingThrows',
  );
  @override
  late final GeneratedColumn<String> savingThrows = GeneratedColumn<String>(
    'saving_throws',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _manaKindMeta = const VerificationMeta(
    'manaKind',
  );
  @override
  late final GeneratedColumn<String> manaKind = GeneratedColumn<String>(
    'mana_kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _bonusesMeta = const VerificationMeta(
    'bonuses',
  );
  @override
  late final GeneratedColumn<String> bonuses = GeneratedColumn<String>(
    'bonuses',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    label,
    parentId,
    hitDie,
    savingThrows,
    manaKind,
    bonuses,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_contents';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomContent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('hit_die')) {
      context.handle(
        _hitDieMeta,
        hitDie.isAcceptableOrUnknown(data['hit_die']!, _hitDieMeta),
      );
    }
    if (data.containsKey('saving_throws')) {
      context.handle(
        _savingThrowsMeta,
        savingThrows.isAcceptableOrUnknown(
          data['saving_throws']!,
          _savingThrowsMeta,
        ),
      );
    }
    if (data.containsKey('mana_kind')) {
      context.handle(
        _manaKindMeta,
        manaKind.isAcceptableOrUnknown(data['mana_kind']!, _manaKindMeta),
      );
    }
    if (data.containsKey('bonuses')) {
      context.handle(
        _bonusesMeta,
        bonuses.isAcceptableOrUnknown(data['bonuses']!, _bonusesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomContent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomContent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      hitDie: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hit_die'],
      ),
      savingThrows: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}saving_throws'],
      ),
      manaKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mana_kind'],
      )!,
      bonuses: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bonuses'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CustomContentsTable createAlias(String alias) {
    return $CustomContentsTable(attachedDatabase, alias);
  }
}

class CustomContent extends DataClass implements Insertable<CustomContent> {
  final String id;

  /// `race` | `class` | `subclass` — см. [CustomContentKind] в маппере.
  final String kind;
  final String label;

  /// Для подкласса — id класса, к которому он привязан.
  final String? parentId;

  /// Только для класса: 6, 8, 10 или 12.
  final int? hitDie;

  /// Только для класса: `strength,constitution`.
  final String? savingThrows;

  /// Только для класса: имя [ManaKind] — какая таблица ячеек применяется.
  /// Старым записям миграция ставит `none`: класс без ячеек.
  final String manaKind;

  /// Только для расы: `strength:2,dexterity:1`.
  final String? bonuses;
  final DateTime createdAt;
  const CustomContent({
    required this.id,
    required this.kind,
    required this.label,
    this.parentId,
    this.hitDie,
    this.savingThrows,
    required this.manaKind,
    this.bonuses,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    map['label'] = Variable<String>(label);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    if (!nullToAbsent || hitDie != null) {
      map['hit_die'] = Variable<int>(hitDie);
    }
    if (!nullToAbsent || savingThrows != null) {
      map['saving_throws'] = Variable<String>(savingThrows);
    }
    map['mana_kind'] = Variable<String>(manaKind);
    if (!nullToAbsent || bonuses != null) {
      map['bonuses'] = Variable<String>(bonuses);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CustomContentsCompanion toCompanion(bool nullToAbsent) {
    return CustomContentsCompanion(
      id: Value(id),
      kind: Value(kind),
      label: Value(label),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      hitDie: hitDie == null && nullToAbsent
          ? const Value.absent()
          : Value(hitDie),
      savingThrows: savingThrows == null && nullToAbsent
          ? const Value.absent()
          : Value(savingThrows),
      manaKind: Value(manaKind),
      bonuses: bonuses == null && nullToAbsent
          ? const Value.absent()
          : Value(bonuses),
      createdAt: Value(createdAt),
    );
  }

  factory CustomContent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomContent(
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      label: serializer.fromJson<String>(json['label']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      hitDie: serializer.fromJson<int?>(json['hitDie']),
      savingThrows: serializer.fromJson<String?>(json['savingThrows']),
      manaKind: serializer.fromJson<String>(json['manaKind']),
      bonuses: serializer.fromJson<String?>(json['bonuses']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'label': serializer.toJson<String>(label),
      'parentId': serializer.toJson<String?>(parentId),
      'hitDie': serializer.toJson<int?>(hitDie),
      'savingThrows': serializer.toJson<String?>(savingThrows),
      'manaKind': serializer.toJson<String>(manaKind),
      'bonuses': serializer.toJson<String?>(bonuses),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CustomContent copyWith({
    String? id,
    String? kind,
    String? label,
    Value<String?> parentId = const Value.absent(),
    Value<int?> hitDie = const Value.absent(),
    Value<String?> savingThrows = const Value.absent(),
    String? manaKind,
    Value<String?> bonuses = const Value.absent(),
    DateTime? createdAt,
  }) => CustomContent(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    label: label ?? this.label,
    parentId: parentId.present ? parentId.value : this.parentId,
    hitDie: hitDie.present ? hitDie.value : this.hitDie,
    savingThrows: savingThrows.present ? savingThrows.value : this.savingThrows,
    manaKind: manaKind ?? this.manaKind,
    bonuses: bonuses.present ? bonuses.value : this.bonuses,
    createdAt: createdAt ?? this.createdAt,
  );
  CustomContent copyWithCompanion(CustomContentsCompanion data) {
    return CustomContent(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      label: data.label.present ? data.label.value : this.label,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      hitDie: data.hitDie.present ? data.hitDie.value : this.hitDie,
      savingThrows: data.savingThrows.present
          ? data.savingThrows.value
          : this.savingThrows,
      manaKind: data.manaKind.present ? data.manaKind.value : this.manaKind,
      bonuses: data.bonuses.present ? data.bonuses.value : this.bonuses,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomContent(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('label: $label, ')
          ..write('parentId: $parentId, ')
          ..write('hitDie: $hitDie, ')
          ..write('savingThrows: $savingThrows, ')
          ..write('manaKind: $manaKind, ')
          ..write('bonuses: $bonuses, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    label,
    parentId,
    hitDie,
    savingThrows,
    manaKind,
    bonuses,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomContent &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.label == this.label &&
          other.parentId == this.parentId &&
          other.hitDie == this.hitDie &&
          other.savingThrows == this.savingThrows &&
          other.manaKind == this.manaKind &&
          other.bonuses == this.bonuses &&
          other.createdAt == this.createdAt);
}

class CustomContentsCompanion extends UpdateCompanion<CustomContent> {
  final Value<String> id;
  final Value<String> kind;
  final Value<String> label;
  final Value<String?> parentId;
  final Value<int?> hitDie;
  final Value<String?> savingThrows;
  final Value<String> manaKind;
  final Value<String?> bonuses;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const CustomContentsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.label = const Value.absent(),
    this.parentId = const Value.absent(),
    this.hitDie = const Value.absent(),
    this.savingThrows = const Value.absent(),
    this.manaKind = const Value.absent(),
    this.bonuses = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomContentsCompanion.insert({
    required String id,
    required String kind,
    required String label,
    this.parentId = const Value.absent(),
    this.hitDie = const Value.absent(),
    this.savingThrows = const Value.absent(),
    this.manaKind = const Value.absent(),
    this.bonuses = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       label = Value(label),
       createdAt = Value(createdAt);
  static Insertable<CustomContent> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? label,
    Expression<String>? parentId,
    Expression<int>? hitDie,
    Expression<String>? savingThrows,
    Expression<String>? manaKind,
    Expression<String>? bonuses,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (label != null) 'label': label,
      if (parentId != null) 'parent_id': parentId,
      if (hitDie != null) 'hit_die': hitDie,
      if (savingThrows != null) 'saving_throws': savingThrows,
      if (manaKind != null) 'mana_kind': manaKind,
      if (bonuses != null) 'bonuses': bonuses,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomContentsCompanion copyWith({
    Value<String>? id,
    Value<String>? kind,
    Value<String>? label,
    Value<String?>? parentId,
    Value<int?>? hitDie,
    Value<String?>? savingThrows,
    Value<String>? manaKind,
    Value<String?>? bonuses,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return CustomContentsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      label: label ?? this.label,
      parentId: parentId ?? this.parentId,
      hitDie: hitDie ?? this.hitDie,
      savingThrows: savingThrows ?? this.savingThrows,
      manaKind: manaKind ?? this.manaKind,
      bonuses: bonuses ?? this.bonuses,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (hitDie.present) {
      map['hit_die'] = Variable<int>(hitDie.value);
    }
    if (savingThrows.present) {
      map['saving_throws'] = Variable<String>(savingThrows.value);
    }
    if (manaKind.present) {
      map['mana_kind'] = Variable<String>(manaKind.value);
    }
    if (bonuses.present) {
      map['bonuses'] = Variable<String>(bonuses.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomContentsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('label: $label, ')
          ..write('parentId: $parentId, ')
          ..write('hitDie: $hitDie, ')
          ..write('savingThrows: $savingThrows, ')
          ..write('manaKind: $manaKind, ')
          ..write('bonuses: $bonuses, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InventoryRecordsTable extends InventoryRecords
    with TableInfo<$InventoryRecordsTable, InventoryRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<int> characterId = GeneratedColumn<int>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconIdMeta = const VerificationMeta('iconId');
  @override
  late final GeneratedColumn<String> iconId = GeneratedColumn<String>(
    'icon_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightLbMeta = const VerificationMeta(
    'weightLb',
  );
  @override
  late final GeneratedColumn<double> weightLb = GeneratedColumn<double>(
    'weight_lb',
    aliasedName,
    false,
    type: DriftSqlType.double,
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
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<String> price = GeneratedColumn<String>(
    'price',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    characterId,
    iconId,
    name,
    weightLb,
    description,
    price,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<InventoryRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    if (data.containsKey('icon_id')) {
      context.handle(
        _iconIdMeta,
        iconId.isAcceptableOrUnknown(data['icon_id']!, _iconIdMeta),
      );
    } else if (isInserting) {
      context.missing(_iconIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('weight_lb')) {
      context.handle(
        _weightLbMeta,
        weightLb.isAcceptableOrUnknown(data['weight_lb']!, _weightLbMeta),
      );
    } else if (isInserting) {
      context.missing(_weightLbMeta);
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
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}character_id'],
      )!,
      iconId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      weightLb: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_lb'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}price'],
      ),
    );
  }

  @override
  $InventoryRecordsTable createAlias(String alias) {
    return $InventoryRecordsTable(attachedDatabase, alias);
  }
}

class InventoryRecord extends DataClass implements Insertable<InventoryRecord> {
  final int id;
  final int characterId;

  /// `ItemIcon.id`. Строка, а не ordinal: порядок enum можно менять.
  final String iconId;
  final String name;

  /// Родная единица SRD: 1 фунт = 0.45359237 кг.
  final double weightLb;
  final String description;

  /// Необязательная цена свободным текстом («5 зм», «торг неуместен»).
  final String? price;
  const InventoryRecord({
    required this.id,
    required this.characterId,
    required this.iconId,
    required this.name,
    required this.weightLb,
    required this.description,
    this.price,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['character_id'] = Variable<int>(characterId);
    map['icon_id'] = Variable<String>(iconId);
    map['name'] = Variable<String>(name);
    map['weight_lb'] = Variable<double>(weightLb);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || price != null) {
      map['price'] = Variable<String>(price);
    }
    return map;
  }

  InventoryRecordsCompanion toCompanion(bool nullToAbsent) {
    return InventoryRecordsCompanion(
      id: Value(id),
      characterId: Value(characterId),
      iconId: Value(iconId),
      name: Value(name),
      weightLb: Value(weightLb),
      description: Value(description),
      price: price == null && nullToAbsent
          ? const Value.absent()
          : Value(price),
    );
  }

  factory InventoryRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryRecord(
      id: serializer.fromJson<int>(json['id']),
      characterId: serializer.fromJson<int>(json['characterId']),
      iconId: serializer.fromJson<String>(json['iconId']),
      name: serializer.fromJson<String>(json['name']),
      weightLb: serializer.fromJson<double>(json['weightLb']),
      description: serializer.fromJson<String>(json['description']),
      price: serializer.fromJson<String?>(json['price']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'characterId': serializer.toJson<int>(characterId),
      'iconId': serializer.toJson<String>(iconId),
      'name': serializer.toJson<String>(name),
      'weightLb': serializer.toJson<double>(weightLb),
      'description': serializer.toJson<String>(description),
      'price': serializer.toJson<String?>(price),
    };
  }

  InventoryRecord copyWith({
    int? id,
    int? characterId,
    String? iconId,
    String? name,
    double? weightLb,
    String? description,
    Value<String?> price = const Value.absent(),
  }) => InventoryRecord(
    id: id ?? this.id,
    characterId: characterId ?? this.characterId,
    iconId: iconId ?? this.iconId,
    name: name ?? this.name,
    weightLb: weightLb ?? this.weightLb,
    description: description ?? this.description,
    price: price.present ? price.value : this.price,
  );
  InventoryRecord copyWithCompanion(InventoryRecordsCompanion data) {
    return InventoryRecord(
      id: data.id.present ? data.id.value : this.id,
      characterId: data.characterId.present
          ? data.characterId.value
          : this.characterId,
      iconId: data.iconId.present ? data.iconId.value : this.iconId,
      name: data.name.present ? data.name.value : this.name,
      weightLb: data.weightLb.present ? data.weightLb.value : this.weightLb,
      description: data.description.present
          ? data.description.value
          : this.description,
      price: data.price.present ? data.price.value : this.price,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryRecord(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('iconId: $iconId, ')
          ..write('name: $name, ')
          ..write('weightLb: $weightLb, ')
          ..write('description: $description, ')
          ..write('price: $price')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, characterId, iconId, name, weightLb, description, price);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryRecord &&
          other.id == this.id &&
          other.characterId == this.characterId &&
          other.iconId == this.iconId &&
          other.name == this.name &&
          other.weightLb == this.weightLb &&
          other.description == this.description &&
          other.price == this.price);
}

class InventoryRecordsCompanion extends UpdateCompanion<InventoryRecord> {
  final Value<int> id;
  final Value<int> characterId;
  final Value<String> iconId;
  final Value<String> name;
  final Value<double> weightLb;
  final Value<String> description;
  final Value<String?> price;
  const InventoryRecordsCompanion({
    this.id = const Value.absent(),
    this.characterId = const Value.absent(),
    this.iconId = const Value.absent(),
    this.name = const Value.absent(),
    this.weightLb = const Value.absent(),
    this.description = const Value.absent(),
    this.price = const Value.absent(),
  });
  InventoryRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int characterId,
    required String iconId,
    required String name,
    required double weightLb,
    this.description = const Value.absent(),
    this.price = const Value.absent(),
  }) : characterId = Value(characterId),
       iconId = Value(iconId),
       name = Value(name),
       weightLb = Value(weightLb);
  static Insertable<InventoryRecord> custom({
    Expression<int>? id,
    Expression<int>? characterId,
    Expression<String>? iconId,
    Expression<String>? name,
    Expression<double>? weightLb,
    Expression<String>? description,
    Expression<String>? price,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (characterId != null) 'character_id': characterId,
      if (iconId != null) 'icon_id': iconId,
      if (name != null) 'name': name,
      if (weightLb != null) 'weight_lb': weightLb,
      if (description != null) 'description': description,
      if (price != null) 'price': price,
    });
  }

  InventoryRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? characterId,
    Value<String>? iconId,
    Value<String>? name,
    Value<double>? weightLb,
    Value<String>? description,
    Value<String?>? price,
  }) {
    return InventoryRecordsCompanion(
      id: id ?? this.id,
      characterId: characterId ?? this.characterId,
      iconId: iconId ?? this.iconId,
      name: name ?? this.name,
      weightLb: weightLb ?? this.weightLb,
      description: description ?? this.description,
      price: price ?? this.price,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<int>(characterId.value);
    }
    if (iconId.present) {
      map['icon_id'] = Variable<String>(iconId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (weightLb.present) {
      map['weight_lb'] = Variable<double>(weightLb.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (price.present) {
      map['price'] = Variable<String>(price.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryRecordsCompanion(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('iconId: $iconId, ')
          ..write('name: $name, ')
          ..write('weightLb: $weightLb, ')
          ..write('description: $description, ')
          ..write('price: $price')
          ..write(')'))
        .toString();
  }
}

class $SelectedSpellRecordsTable extends SelectedSpellRecords
    with TableInfo<$SelectedSpellRecordsTable, SelectedSpellRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SelectedSpellRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<int> characterId = GeneratedColumn<int>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _spellIdMeta = const VerificationMeta(
    'spellId',
  );
  @override
  late final GeneratedColumn<String> spellId = GeneratedColumn<String>(
    'spell_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, characterId, spellId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'selected_spell_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<SelectedSpellRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    if (data.containsKey('spell_id')) {
      context.handle(
        _spellIdMeta,
        spellId.isAcceptableOrUnknown(data['spell_id']!, _spellIdMeta),
      );
    } else if (isInserting) {
      context.missing(_spellIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SelectedSpellRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SelectedSpellRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}character_id'],
      )!,
      spellId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}spell_id'],
      )!,
    );
  }

  @override
  $SelectedSpellRecordsTable createAlias(String alias) {
    return $SelectedSpellRecordsTable(attachedDatabase, alias);
  }
}

class SelectedSpellRecord extends DataClass
    implements Insertable<SelectedSpellRecord> {
  final int id;
  final int characterId;

  /// `Spell.id` из SRD 5.2.1. Стабильнее порядкового номера в каталоге.
  final String spellId;
  const SelectedSpellRecord({
    required this.id,
    required this.characterId,
    required this.spellId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['character_id'] = Variable<int>(characterId);
    map['spell_id'] = Variable<String>(spellId);
    return map;
  }

  SelectedSpellRecordsCompanion toCompanion(bool nullToAbsent) {
    return SelectedSpellRecordsCompanion(
      id: Value(id),
      characterId: Value(characterId),
      spellId: Value(spellId),
    );
  }

  factory SelectedSpellRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SelectedSpellRecord(
      id: serializer.fromJson<int>(json['id']),
      characterId: serializer.fromJson<int>(json['characterId']),
      spellId: serializer.fromJson<String>(json['spellId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'characterId': serializer.toJson<int>(characterId),
      'spellId': serializer.toJson<String>(spellId),
    };
  }

  SelectedSpellRecord copyWith({int? id, int? characterId, String? spellId}) =>
      SelectedSpellRecord(
        id: id ?? this.id,
        characterId: characterId ?? this.characterId,
        spellId: spellId ?? this.spellId,
      );
  SelectedSpellRecord copyWithCompanion(SelectedSpellRecordsCompanion data) {
    return SelectedSpellRecord(
      id: data.id.present ? data.id.value : this.id,
      characterId: data.characterId.present
          ? data.characterId.value
          : this.characterId,
      spellId: data.spellId.present ? data.spellId.value : this.spellId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SelectedSpellRecord(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('spellId: $spellId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, characterId, spellId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SelectedSpellRecord &&
          other.id == this.id &&
          other.characterId == this.characterId &&
          other.spellId == this.spellId);
}

class SelectedSpellRecordsCompanion
    extends UpdateCompanion<SelectedSpellRecord> {
  final Value<int> id;
  final Value<int> characterId;
  final Value<String> spellId;
  const SelectedSpellRecordsCompanion({
    this.id = const Value.absent(),
    this.characterId = const Value.absent(),
    this.spellId = const Value.absent(),
  });
  SelectedSpellRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int characterId,
    required String spellId,
  }) : characterId = Value(characterId),
       spellId = Value(spellId);
  static Insertable<SelectedSpellRecord> custom({
    Expression<int>? id,
    Expression<int>? characterId,
    Expression<String>? spellId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (characterId != null) 'character_id': characterId,
      if (spellId != null) 'spell_id': spellId,
    });
  }

  SelectedSpellRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? characterId,
    Value<String>? spellId,
  }) {
    return SelectedSpellRecordsCompanion(
      id: id ?? this.id,
      characterId: characterId ?? this.characterId,
      spellId: spellId ?? this.spellId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<int>(characterId.value);
    }
    if (spellId.present) {
      map['spell_id'] = Variable<String>(spellId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SelectedSpellRecordsCompanion(')
          ..write('id: $id, ')
          ..write('characterId: $characterId, ')
          ..write('spellId: $spellId')
          ..write(')'))
        .toString();
  }
}

class $CharacterResourceRecordsTable extends CharacterResourceRecords
    with TableInfo<$CharacterResourceRecordsTable, CharacterResourceRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharacterResourceRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<int> characterId = GeneratedColumn<int>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentHpMeta = const VerificationMeta(
    'currentHp',
  );
  @override
  late final GeneratedColumn<int> currentHp = GeneratedColumn<int>(
    'current_hp',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tempHpMeta = const VerificationMeta('tempHp');
  @override
  late final GeneratedColumn<int> tempHp = GeneratedColumn<int>(
    'temp_hp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _availableCellsMeta = const VerificationMeta(
    'availableCells',
  );
  @override
  late final GeneratedColumn<String> availableCells = GeneratedColumn<String>(
    'available_cells',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _cellCountMeta = const VerificationMeta(
    'cellCount',
  );
  @override
  late final GeneratedColumn<int> cellCount = GeneratedColumn<int>(
    'cell_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _rageUsedMeta = const VerificationMeta(
    'rageUsed',
  );
  @override
  late final GeneratedColumn<int> rageUsed = GeneratedColumn<int>(
    'rage_used',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hitDiceSpentMeta = const VerificationMeta(
    'hitDiceSpent',
  );
  @override
  late final GeneratedColumn<int> hitDiceSpent = GeneratedColumn<int>(
    'hit_dice_spent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _deathSuccessesMeta = const VerificationMeta(
    'deathSuccesses',
  );
  @override
  late final GeneratedColumn<int> deathSuccesses = GeneratedColumn<int>(
    'death_successes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _deathFailuresMeta = const VerificationMeta(
    'deathFailures',
  );
  @override
  late final GeneratedColumn<int> deathFailures = GeneratedColumn<int>(
    'death_failures',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _conditionsMeta = const VerificationMeta(
    'conditions',
  );
  @override
  late final GeneratedColumn<String> conditions = GeneratedColumn<String>(
    'conditions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _proficientSkillsMeta = const VerificationMeta(
    'proficientSkills',
  );
  @override
  late final GeneratedColumn<String> proficientSkills = GeneratedColumn<String>(
    'proficient_skills',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    characterId,
    currentHp,
    tempHp,
    availableCells,
    cellCount,
    rageUsed,
    hitDiceSpent,
    deathSuccesses,
    deathFailures,
    conditions,
    proficientSkills,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'character_resource_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<CharacterResourceRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    }
    if (data.containsKey('current_hp')) {
      context.handle(
        _currentHpMeta,
        currentHp.isAcceptableOrUnknown(data['current_hp']!, _currentHpMeta),
      );
    }
    if (data.containsKey('temp_hp')) {
      context.handle(
        _tempHpMeta,
        tempHp.isAcceptableOrUnknown(data['temp_hp']!, _tempHpMeta),
      );
    }
    if (data.containsKey('available_cells')) {
      context.handle(
        _availableCellsMeta,
        availableCells.isAcceptableOrUnknown(
          data['available_cells']!,
          _availableCellsMeta,
        ),
      );
    }
    if (data.containsKey('cell_count')) {
      context.handle(
        _cellCountMeta,
        cellCount.isAcceptableOrUnknown(data['cell_count']!, _cellCountMeta),
      );
    }
    if (data.containsKey('rage_used')) {
      context.handle(
        _rageUsedMeta,
        rageUsed.isAcceptableOrUnknown(data['rage_used']!, _rageUsedMeta),
      );
    }
    if (data.containsKey('hit_dice_spent')) {
      context.handle(
        _hitDiceSpentMeta,
        hitDiceSpent.isAcceptableOrUnknown(
          data['hit_dice_spent']!,
          _hitDiceSpentMeta,
        ),
      );
    }
    if (data.containsKey('death_successes')) {
      context.handle(
        _deathSuccessesMeta,
        deathSuccesses.isAcceptableOrUnknown(
          data['death_successes']!,
          _deathSuccessesMeta,
        ),
      );
    }
    if (data.containsKey('death_failures')) {
      context.handle(
        _deathFailuresMeta,
        deathFailures.isAcceptableOrUnknown(
          data['death_failures']!,
          _deathFailuresMeta,
        ),
      );
    }
    if (data.containsKey('conditions')) {
      context.handle(
        _conditionsMeta,
        conditions.isAcceptableOrUnknown(data['conditions']!, _conditionsMeta),
      );
    }
    if (data.containsKey('proficient_skills')) {
      context.handle(
        _proficientSkillsMeta,
        proficientSkills.isAcceptableOrUnknown(
          data['proficient_skills']!,
          _proficientSkillsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {characterId};
  @override
  CharacterResourceRecord map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CharacterResourceRecord(
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}character_id'],
      )!,
      currentHp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_hp'],
      ),
      tempHp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}temp_hp'],
      )!,
      availableCells: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}available_cells'],
      )!,
      cellCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cell_count'],
      )!,
      rageUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rage_used'],
      )!,
      hitDiceSpent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hit_dice_spent'],
      )!,
      deathSuccesses: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}death_successes'],
      )!,
      deathFailures: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}death_failures'],
      )!,
      conditions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conditions'],
      )!,
      proficientSkills: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}proficient_skills'],
      )!,
    );
  }

  @override
  $CharacterResourceRecordsTable createAlias(String alias) {
    return $CharacterResourceRecordsTable(attachedDatabase, alias);
  }
}

class CharacterResourceRecord extends DataClass
    implements Insertable<CharacterResourceRecord> {
  final int characterId;

  /// `null` — ещё не сохраняли, лист показывает максимум.
  final int? currentHp;
  final int tempHp;

  /// Индексы доступных ячеек через запятую. Пустая строка — все потрачены.
  final String availableCells;

  /// Число ячеек на момент сохранения: позволяет отличить «все потрачены»
  /// от «уровень вырос» при чтении из базы.
  final int cellCount;
  final int rageUsed;
  final int hitDiceSpent;
  final int deathSuccesses;
  final int deathFailures;

  /// id состояний и навыков через запятую: id не содержат запятых.
  final String conditions;
  final String proficientSkills;
  const CharacterResourceRecord({
    required this.characterId,
    this.currentHp,
    required this.tempHp,
    required this.availableCells,
    required this.cellCount,
    required this.rageUsed,
    required this.hitDiceSpent,
    required this.deathSuccesses,
    required this.deathFailures,
    required this.conditions,
    required this.proficientSkills,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['character_id'] = Variable<int>(characterId);
    if (!nullToAbsent || currentHp != null) {
      map['current_hp'] = Variable<int>(currentHp);
    }
    map['temp_hp'] = Variable<int>(tempHp);
    map['available_cells'] = Variable<String>(availableCells);
    map['cell_count'] = Variable<int>(cellCount);
    map['rage_used'] = Variable<int>(rageUsed);
    map['hit_dice_spent'] = Variable<int>(hitDiceSpent);
    map['death_successes'] = Variable<int>(deathSuccesses);
    map['death_failures'] = Variable<int>(deathFailures);
    map['conditions'] = Variable<String>(conditions);
    map['proficient_skills'] = Variable<String>(proficientSkills);
    return map;
  }

  CharacterResourceRecordsCompanion toCompanion(bool nullToAbsent) {
    return CharacterResourceRecordsCompanion(
      characterId: Value(characterId),
      currentHp: currentHp == null && nullToAbsent
          ? const Value.absent()
          : Value(currentHp),
      tempHp: Value(tempHp),
      availableCells: Value(availableCells),
      cellCount: Value(cellCount),
      rageUsed: Value(rageUsed),
      hitDiceSpent: Value(hitDiceSpent),
      deathSuccesses: Value(deathSuccesses),
      deathFailures: Value(deathFailures),
      conditions: Value(conditions),
      proficientSkills: Value(proficientSkills),
    );
  }

  factory CharacterResourceRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CharacterResourceRecord(
      characterId: serializer.fromJson<int>(json['characterId']),
      currentHp: serializer.fromJson<int?>(json['currentHp']),
      tempHp: serializer.fromJson<int>(json['tempHp']),
      availableCells: serializer.fromJson<String>(json['availableCells']),
      cellCount: serializer.fromJson<int>(json['cellCount']),
      rageUsed: serializer.fromJson<int>(json['rageUsed']),
      hitDiceSpent: serializer.fromJson<int>(json['hitDiceSpent']),
      deathSuccesses: serializer.fromJson<int>(json['deathSuccesses']),
      deathFailures: serializer.fromJson<int>(json['deathFailures']),
      conditions: serializer.fromJson<String>(json['conditions']),
      proficientSkills: serializer.fromJson<String>(json['proficientSkills']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'characterId': serializer.toJson<int>(characterId),
      'currentHp': serializer.toJson<int?>(currentHp),
      'tempHp': serializer.toJson<int>(tempHp),
      'availableCells': serializer.toJson<String>(availableCells),
      'cellCount': serializer.toJson<int>(cellCount),
      'rageUsed': serializer.toJson<int>(rageUsed),
      'hitDiceSpent': serializer.toJson<int>(hitDiceSpent),
      'deathSuccesses': serializer.toJson<int>(deathSuccesses),
      'deathFailures': serializer.toJson<int>(deathFailures),
      'conditions': serializer.toJson<String>(conditions),
      'proficientSkills': serializer.toJson<String>(proficientSkills),
    };
  }

  CharacterResourceRecord copyWith({
    int? characterId,
    Value<int?> currentHp = const Value.absent(),
    int? tempHp,
    String? availableCells,
    int? cellCount,
    int? rageUsed,
    int? hitDiceSpent,
    int? deathSuccesses,
    int? deathFailures,
    String? conditions,
    String? proficientSkills,
  }) => CharacterResourceRecord(
    characterId: characterId ?? this.characterId,
    currentHp: currentHp.present ? currentHp.value : this.currentHp,
    tempHp: tempHp ?? this.tempHp,
    availableCells: availableCells ?? this.availableCells,
    cellCount: cellCount ?? this.cellCount,
    rageUsed: rageUsed ?? this.rageUsed,
    hitDiceSpent: hitDiceSpent ?? this.hitDiceSpent,
    deathSuccesses: deathSuccesses ?? this.deathSuccesses,
    deathFailures: deathFailures ?? this.deathFailures,
    conditions: conditions ?? this.conditions,
    proficientSkills: proficientSkills ?? this.proficientSkills,
  );
  CharacterResourceRecord copyWithCompanion(
    CharacterResourceRecordsCompanion data,
  ) {
    return CharacterResourceRecord(
      characterId: data.characterId.present
          ? data.characterId.value
          : this.characterId,
      currentHp: data.currentHp.present ? data.currentHp.value : this.currentHp,
      tempHp: data.tempHp.present ? data.tempHp.value : this.tempHp,
      availableCells: data.availableCells.present
          ? data.availableCells.value
          : this.availableCells,
      cellCount: data.cellCount.present ? data.cellCount.value : this.cellCount,
      rageUsed: data.rageUsed.present ? data.rageUsed.value : this.rageUsed,
      hitDiceSpent: data.hitDiceSpent.present
          ? data.hitDiceSpent.value
          : this.hitDiceSpent,
      deathSuccesses: data.deathSuccesses.present
          ? data.deathSuccesses.value
          : this.deathSuccesses,
      deathFailures: data.deathFailures.present
          ? data.deathFailures.value
          : this.deathFailures,
      conditions: data.conditions.present
          ? data.conditions.value
          : this.conditions,
      proficientSkills: data.proficientSkills.present
          ? data.proficientSkills.value
          : this.proficientSkills,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CharacterResourceRecord(')
          ..write('characterId: $characterId, ')
          ..write('currentHp: $currentHp, ')
          ..write('tempHp: $tempHp, ')
          ..write('availableCells: $availableCells, ')
          ..write('cellCount: $cellCount, ')
          ..write('rageUsed: $rageUsed, ')
          ..write('hitDiceSpent: $hitDiceSpent, ')
          ..write('deathSuccesses: $deathSuccesses, ')
          ..write('deathFailures: $deathFailures, ')
          ..write('conditions: $conditions, ')
          ..write('proficientSkills: $proficientSkills')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    characterId,
    currentHp,
    tempHp,
    availableCells,
    cellCount,
    rageUsed,
    hitDiceSpent,
    deathSuccesses,
    deathFailures,
    conditions,
    proficientSkills,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CharacterResourceRecord &&
          other.characterId == this.characterId &&
          other.currentHp == this.currentHp &&
          other.tempHp == this.tempHp &&
          other.availableCells == this.availableCells &&
          other.cellCount == this.cellCount &&
          other.rageUsed == this.rageUsed &&
          other.hitDiceSpent == this.hitDiceSpent &&
          other.deathSuccesses == this.deathSuccesses &&
          other.deathFailures == this.deathFailures &&
          other.conditions == this.conditions &&
          other.proficientSkills == this.proficientSkills);
}

class CharacterResourceRecordsCompanion
    extends UpdateCompanion<CharacterResourceRecord> {
  final Value<int> characterId;
  final Value<int?> currentHp;
  final Value<int> tempHp;
  final Value<String> availableCells;
  final Value<int> cellCount;
  final Value<int> rageUsed;
  final Value<int> hitDiceSpent;
  final Value<int> deathSuccesses;
  final Value<int> deathFailures;
  final Value<String> conditions;
  final Value<String> proficientSkills;
  const CharacterResourceRecordsCompanion({
    this.characterId = const Value.absent(),
    this.currentHp = const Value.absent(),
    this.tempHp = const Value.absent(),
    this.availableCells = const Value.absent(),
    this.cellCount = const Value.absent(),
    this.rageUsed = const Value.absent(),
    this.hitDiceSpent = const Value.absent(),
    this.deathSuccesses = const Value.absent(),
    this.deathFailures = const Value.absent(),
    this.conditions = const Value.absent(),
    this.proficientSkills = const Value.absent(),
  });
  CharacterResourceRecordsCompanion.insert({
    this.characterId = const Value.absent(),
    this.currentHp = const Value.absent(),
    this.tempHp = const Value.absent(),
    this.availableCells = const Value.absent(),
    this.cellCount = const Value.absent(),
    this.rageUsed = const Value.absent(),
    this.hitDiceSpent = const Value.absent(),
    this.deathSuccesses = const Value.absent(),
    this.deathFailures = const Value.absent(),
    this.conditions = const Value.absent(),
    this.proficientSkills = const Value.absent(),
  });
  static Insertable<CharacterResourceRecord> custom({
    Expression<int>? characterId,
    Expression<int>? currentHp,
    Expression<int>? tempHp,
    Expression<String>? availableCells,
    Expression<int>? cellCount,
    Expression<int>? rageUsed,
    Expression<int>? hitDiceSpent,
    Expression<int>? deathSuccesses,
    Expression<int>? deathFailures,
    Expression<String>? conditions,
    Expression<String>? proficientSkills,
  }) {
    return RawValuesInsertable({
      if (characterId != null) 'character_id': characterId,
      if (currentHp != null) 'current_hp': currentHp,
      if (tempHp != null) 'temp_hp': tempHp,
      if (availableCells != null) 'available_cells': availableCells,
      if (cellCount != null) 'cell_count': cellCount,
      if (rageUsed != null) 'rage_used': rageUsed,
      if (hitDiceSpent != null) 'hit_dice_spent': hitDiceSpent,
      if (deathSuccesses != null) 'death_successes': deathSuccesses,
      if (deathFailures != null) 'death_failures': deathFailures,
      if (conditions != null) 'conditions': conditions,
      if (proficientSkills != null) 'proficient_skills': proficientSkills,
    });
  }

  CharacterResourceRecordsCompanion copyWith({
    Value<int>? characterId,
    Value<int?>? currentHp,
    Value<int>? tempHp,
    Value<String>? availableCells,
    Value<int>? cellCount,
    Value<int>? rageUsed,
    Value<int>? hitDiceSpent,
    Value<int>? deathSuccesses,
    Value<int>? deathFailures,
    Value<String>? conditions,
    Value<String>? proficientSkills,
  }) {
    return CharacterResourceRecordsCompanion(
      characterId: characterId ?? this.characterId,
      currentHp: currentHp ?? this.currentHp,
      tempHp: tempHp ?? this.tempHp,
      availableCells: availableCells ?? this.availableCells,
      cellCount: cellCount ?? this.cellCount,
      rageUsed: rageUsed ?? this.rageUsed,
      hitDiceSpent: hitDiceSpent ?? this.hitDiceSpent,
      deathSuccesses: deathSuccesses ?? this.deathSuccesses,
      deathFailures: deathFailures ?? this.deathFailures,
      conditions: conditions ?? this.conditions,
      proficientSkills: proficientSkills ?? this.proficientSkills,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (characterId.present) {
      map['character_id'] = Variable<int>(characterId.value);
    }
    if (currentHp.present) {
      map['current_hp'] = Variable<int>(currentHp.value);
    }
    if (tempHp.present) {
      map['temp_hp'] = Variable<int>(tempHp.value);
    }
    if (availableCells.present) {
      map['available_cells'] = Variable<String>(availableCells.value);
    }
    if (cellCount.present) {
      map['cell_count'] = Variable<int>(cellCount.value);
    }
    if (rageUsed.present) {
      map['rage_used'] = Variable<int>(rageUsed.value);
    }
    if (hitDiceSpent.present) {
      map['hit_dice_spent'] = Variable<int>(hitDiceSpent.value);
    }
    if (deathSuccesses.present) {
      map['death_successes'] = Variable<int>(deathSuccesses.value);
    }
    if (deathFailures.present) {
      map['death_failures'] = Variable<int>(deathFailures.value);
    }
    if (conditions.present) {
      map['conditions'] = Variable<String>(conditions.value);
    }
    if (proficientSkills.present) {
      map['proficient_skills'] = Variable<String>(proficientSkills.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharacterResourceRecordsCompanion(')
          ..write('characterId: $characterId, ')
          ..write('currentHp: $currentHp, ')
          ..write('tempHp: $tempHp, ')
          ..write('availableCells: $availableCells, ')
          ..write('cellCount: $cellCount, ')
          ..write('rageUsed: $rageUsed, ')
          ..write('hitDiceSpent: $hitDiceSpent, ')
          ..write('deathSuccesses: $deathSuccesses, ')
          ..write('deathFailures: $deathFailures, ')
          ..write('conditions: $conditions, ')
          ..write('proficientSkills: $proficientSkills')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CharacterRecordsTable characterRecords = $CharacterRecordsTable(
    this,
  );
  late final $CustomContentsTable customContents = $CustomContentsTable(this);
  late final $InventoryRecordsTable inventoryRecords = $InventoryRecordsTable(
    this,
  );
  late final $SelectedSpellRecordsTable selectedSpellRecords =
      $SelectedSpellRecordsTable(this);
  late final $CharacterResourceRecordsTable characterResourceRecords =
      $CharacterResourceRecordsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    characterRecords,
    customContents,
    inventoryRecords,
    selectedSpellRecords,
    characterResourceRecords,
  ];
}

typedef $$CharacterRecordsTableCreateCompanionBuilder =
    CharacterRecordsCompanion Function({
      Value<int> id,
      required String name,
      Value<String> backstory,
      required String classId,
      Value<String?> subclassId,
      required String raceId,
      Value<String?> subraceId,
      Value<int> level,
      required int strength,
      required int dexterity,
      required int constitution,
      required int intelligence,
      required int wisdom,
      required int charisma,
      Value<int> copper,
      Value<int> silver,
      Value<int> electrum,
      Value<int> gold,
      Value<int> platinum,
      required DateTime createdAt,
    });
typedef $$CharacterRecordsTableUpdateCompanionBuilder =
    CharacterRecordsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> backstory,
      Value<String> classId,
      Value<String?> subclassId,
      Value<String> raceId,
      Value<String?> subraceId,
      Value<int> level,
      Value<int> strength,
      Value<int> dexterity,
      Value<int> constitution,
      Value<int> intelligence,
      Value<int> wisdom,
      Value<int> charisma,
      Value<int> copper,
      Value<int> silver,
      Value<int> electrum,
      Value<int> gold,
      Value<int> platinum,
      Value<DateTime> createdAt,
    });

class $$CharacterRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $CharacterRecordsTable> {
  $$CharacterRecordsTableFilterComposer({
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

  ColumnFilters<String> get backstory => $composableBuilder(
    column: $table.backstory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get classId => $composableBuilder(
    column: $table.classId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subclassId => $composableBuilder(
    column: $table.subclassId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get raceId => $composableBuilder(
    column: $table.raceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subraceId => $composableBuilder(
    column: $table.subraceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get strength => $composableBuilder(
    column: $table.strength,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dexterity => $composableBuilder(
    column: $table.dexterity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get constitution => $composableBuilder(
    column: $table.constitution,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intelligence => $composableBuilder(
    column: $table.intelligence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wisdom => $composableBuilder(
    column: $table.wisdom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get charisma => $composableBuilder(
    column: $table.charisma,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get copper => $composableBuilder(
    column: $table.copper,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get silver => $composableBuilder(
    column: $table.silver,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get electrum => $composableBuilder(
    column: $table.electrum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gold => $composableBuilder(
    column: $table.gold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get platinum => $composableBuilder(
    column: $table.platinum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CharacterRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $CharacterRecordsTable> {
  $$CharacterRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get backstory => $composableBuilder(
    column: $table.backstory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get classId => $composableBuilder(
    column: $table.classId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subclassId => $composableBuilder(
    column: $table.subclassId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get raceId => $composableBuilder(
    column: $table.raceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subraceId => $composableBuilder(
    column: $table.subraceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get strength => $composableBuilder(
    column: $table.strength,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dexterity => $composableBuilder(
    column: $table.dexterity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get constitution => $composableBuilder(
    column: $table.constitution,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intelligence => $composableBuilder(
    column: $table.intelligence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wisdom => $composableBuilder(
    column: $table.wisdom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get charisma => $composableBuilder(
    column: $table.charisma,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get copper => $composableBuilder(
    column: $table.copper,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get silver => $composableBuilder(
    column: $table.silver,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get electrum => $composableBuilder(
    column: $table.electrum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gold => $composableBuilder(
    column: $table.gold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get platinum => $composableBuilder(
    column: $table.platinum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CharacterRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CharacterRecordsTable> {
  $$CharacterRecordsTableAnnotationComposer({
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

  GeneratedColumn<String> get backstory =>
      $composableBuilder(column: $table.backstory, builder: (column) => column);

  GeneratedColumn<String> get classId =>
      $composableBuilder(column: $table.classId, builder: (column) => column);

  GeneratedColumn<String> get subclassId => $composableBuilder(
    column: $table.subclassId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get raceId =>
      $composableBuilder(column: $table.raceId, builder: (column) => column);

  GeneratedColumn<String> get subraceId =>
      $composableBuilder(column: $table.subraceId, builder: (column) => column);

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<int> get strength =>
      $composableBuilder(column: $table.strength, builder: (column) => column);

  GeneratedColumn<int> get dexterity =>
      $composableBuilder(column: $table.dexterity, builder: (column) => column);

  GeneratedColumn<int> get constitution => $composableBuilder(
    column: $table.constitution,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intelligence => $composableBuilder(
    column: $table.intelligence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get wisdom =>
      $composableBuilder(column: $table.wisdom, builder: (column) => column);

  GeneratedColumn<int> get charisma =>
      $composableBuilder(column: $table.charisma, builder: (column) => column);

  GeneratedColumn<int> get copper =>
      $composableBuilder(column: $table.copper, builder: (column) => column);

  GeneratedColumn<int> get silver =>
      $composableBuilder(column: $table.silver, builder: (column) => column);

  GeneratedColumn<int> get electrum =>
      $composableBuilder(column: $table.electrum, builder: (column) => column);

  GeneratedColumn<int> get gold =>
      $composableBuilder(column: $table.gold, builder: (column) => column);

  GeneratedColumn<int> get platinum =>
      $composableBuilder(column: $table.platinum, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CharacterRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CharacterRecordsTable,
          CharacterRecord,
          $$CharacterRecordsTableFilterComposer,
          $$CharacterRecordsTableOrderingComposer,
          $$CharacterRecordsTableAnnotationComposer,
          $$CharacterRecordsTableCreateCompanionBuilder,
          $$CharacterRecordsTableUpdateCompanionBuilder,
          (
            CharacterRecord,
            BaseReferences<
              _$AppDatabase,
              $CharacterRecordsTable,
              CharacterRecord
            >,
          ),
          CharacterRecord,
          PrefetchHooks Function()
        > {
  $$CharacterRecordsTableTableManager(
    _$AppDatabase db,
    $CharacterRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharacterRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharacterRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharacterRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> backstory = const Value.absent(),
                Value<String> classId = const Value.absent(),
                Value<String?> subclassId = const Value.absent(),
                Value<String> raceId = const Value.absent(),
                Value<String?> subraceId = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<int> strength = const Value.absent(),
                Value<int> dexterity = const Value.absent(),
                Value<int> constitution = const Value.absent(),
                Value<int> intelligence = const Value.absent(),
                Value<int> wisdom = const Value.absent(),
                Value<int> charisma = const Value.absent(),
                Value<int> copper = const Value.absent(),
                Value<int> silver = const Value.absent(),
                Value<int> electrum = const Value.absent(),
                Value<int> gold = const Value.absent(),
                Value<int> platinum = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => CharacterRecordsCompanion(
                id: id,
                name: name,
                backstory: backstory,
                classId: classId,
                subclassId: subclassId,
                raceId: raceId,
                subraceId: subraceId,
                level: level,
                strength: strength,
                dexterity: dexterity,
                constitution: constitution,
                intelligence: intelligence,
                wisdom: wisdom,
                charisma: charisma,
                copper: copper,
                silver: silver,
                electrum: electrum,
                gold: gold,
                platinum: platinum,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> backstory = const Value.absent(),
                required String classId,
                Value<String?> subclassId = const Value.absent(),
                required String raceId,
                Value<String?> subraceId = const Value.absent(),
                Value<int> level = const Value.absent(),
                required int strength,
                required int dexterity,
                required int constitution,
                required int intelligence,
                required int wisdom,
                required int charisma,
                Value<int> copper = const Value.absent(),
                Value<int> silver = const Value.absent(),
                Value<int> electrum = const Value.absent(),
                Value<int> gold = const Value.absent(),
                Value<int> platinum = const Value.absent(),
                required DateTime createdAt,
              }) => CharacterRecordsCompanion.insert(
                id: id,
                name: name,
                backstory: backstory,
                classId: classId,
                subclassId: subclassId,
                raceId: raceId,
                subraceId: subraceId,
                level: level,
                strength: strength,
                dexterity: dexterity,
                constitution: constitution,
                intelligence: intelligence,
                wisdom: wisdom,
                charisma: charisma,
                copper: copper,
                silver: silver,
                electrum: electrum,
                gold: gold,
                platinum: platinum,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CharacterRecordsTable, CharacterRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CharacterRecordsTable,
                    CharacterRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CharacterRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CharacterRecordsTable,
      CharacterRecord,
      $$CharacterRecordsTableFilterComposer,
      $$CharacterRecordsTableOrderingComposer,
      $$CharacterRecordsTableAnnotationComposer,
      $$CharacterRecordsTableCreateCompanionBuilder,
      $$CharacterRecordsTableUpdateCompanionBuilder,
      (
        CharacterRecord,
        BaseReferences<_$AppDatabase, $CharacterRecordsTable, CharacterRecord>,
      ),
      CharacterRecord,
      PrefetchHooks Function()
    >;
typedef $$CustomContentsTableCreateCompanionBuilder =
    CustomContentsCompanion Function({
      required String id,
      required String kind,
      required String label,
      Value<String?> parentId,
      Value<int?> hitDie,
      Value<String?> savingThrows,
      Value<String> manaKind,
      Value<String?> bonuses,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$CustomContentsTableUpdateCompanionBuilder =
    CustomContentsCompanion Function({
      Value<String> id,
      Value<String> kind,
      Value<String> label,
      Value<String?> parentId,
      Value<int?> hitDie,
      Value<String?> savingThrows,
      Value<String> manaKind,
      Value<String?> bonuses,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$CustomContentsTableFilterComposer
    extends Composer<_$AppDatabase, $CustomContentsTable> {
  $$CustomContentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hitDie => $composableBuilder(
    column: $table.hitDie,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get savingThrows => $composableBuilder(
    column: $table.savingThrows,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manaKind => $composableBuilder(
    column: $table.manaKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bonuses => $composableBuilder(
    column: $table.bonuses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CustomContentsTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomContentsTable> {
  $$CustomContentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hitDie => $composableBuilder(
    column: $table.hitDie,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get savingThrows => $composableBuilder(
    column: $table.savingThrows,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manaKind => $composableBuilder(
    column: $table.manaKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bonuses => $composableBuilder(
    column: $table.bonuses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomContentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomContentsTable> {
  $$CustomContentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<int> get hitDie =>
      $composableBuilder(column: $table.hitDie, builder: (column) => column);

  GeneratedColumn<String> get savingThrows => $composableBuilder(
    column: $table.savingThrows,
    builder: (column) => column,
  );

  GeneratedColumn<String> get manaKind =>
      $composableBuilder(column: $table.manaKind, builder: (column) => column);

  GeneratedColumn<String> get bonuses =>
      $composableBuilder(column: $table.bonuses, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CustomContentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomContentsTable,
          CustomContent,
          $$CustomContentsTableFilterComposer,
          $$CustomContentsTableOrderingComposer,
          $$CustomContentsTableAnnotationComposer,
          $$CustomContentsTableCreateCompanionBuilder,
          $$CustomContentsTableUpdateCompanionBuilder,
          (
            CustomContent,
            BaseReferences<_$AppDatabase, $CustomContentsTable, CustomContent>,
          ),
          CustomContent,
          PrefetchHooks Function()
        > {
  $$CustomContentsTableTableManager(
    _$AppDatabase db,
    $CustomContentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomContentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomContentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomContentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<int?> hitDie = const Value.absent(),
                Value<String?> savingThrows = const Value.absent(),
                Value<String> manaKind = const Value.absent(),
                Value<String?> bonuses = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomContentsCompanion(
                id: id,
                kind: kind,
                label: label,
                parentId: parentId,
                hitDie: hitDie,
                savingThrows: savingThrows,
                manaKind: manaKind,
                bonuses: bonuses,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kind,
                required String label,
                Value<String?> parentId = const Value.absent(),
                Value<int?> hitDie = const Value.absent(),
                Value<String?> savingThrows = const Value.absent(),
                Value<String> manaKind = const Value.absent(),
                Value<String?> bonuses = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => CustomContentsCompanion.insert(
                id: id,
                kind: kind,
                label: label,
                parentId: parentId,
                hitDie: hitDie,
                savingThrows: savingThrows,
                manaKind: manaKind,
                bonuses: bonuses,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomContentsTable, CustomContent>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CustomContentsTable,
                    CustomContent
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CustomContentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomContentsTable,
      CustomContent,
      $$CustomContentsTableFilterComposer,
      $$CustomContentsTableOrderingComposer,
      $$CustomContentsTableAnnotationComposer,
      $$CustomContentsTableCreateCompanionBuilder,
      $$CustomContentsTableUpdateCompanionBuilder,
      (
        CustomContent,
        BaseReferences<_$AppDatabase, $CustomContentsTable, CustomContent>,
      ),
      CustomContent,
      PrefetchHooks Function()
    >;
typedef $$InventoryRecordsTableCreateCompanionBuilder =
    InventoryRecordsCompanion Function({
      Value<int> id,
      required int characterId,
      required String iconId,
      required String name,
      required double weightLb,
      Value<String> description,
      Value<String?> price,
    });
typedef $$InventoryRecordsTableUpdateCompanionBuilder =
    InventoryRecordsCompanion Function({
      Value<int> id,
      Value<int> characterId,
      Value<String> iconId,
      Value<String> name,
      Value<double> weightLb,
      Value<String> description,
      Value<String?> price,
    });

class $$InventoryRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryRecordsTable> {
  $$InventoryRecordsTableFilterComposer({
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

  ColumnFilters<int> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconId => $composableBuilder(
    column: $table.iconId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightLb => $composableBuilder(
    column: $table.weightLb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InventoryRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryRecordsTable> {
  $$InventoryRecordsTableOrderingComposer({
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

  ColumnOrderings<int> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconId => $composableBuilder(
    column: $table.iconId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightLb => $composableBuilder(
    column: $table.weightLb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InventoryRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryRecordsTable> {
  $$InventoryRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iconId =>
      $composableBuilder(column: $table.iconId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get weightLb =>
      $composableBuilder(column: $table.weightLb, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);
}

class $$InventoryRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InventoryRecordsTable,
          InventoryRecord,
          $$InventoryRecordsTableFilterComposer,
          $$InventoryRecordsTableOrderingComposer,
          $$InventoryRecordsTableAnnotationComposer,
          $$InventoryRecordsTableCreateCompanionBuilder,
          $$InventoryRecordsTableUpdateCompanionBuilder,
          (
            InventoryRecord,
            BaseReferences<
              _$AppDatabase,
              $InventoryRecordsTable,
              InventoryRecord
            >,
          ),
          InventoryRecord,
          PrefetchHooks Function()
        > {
  $$InventoryRecordsTableTableManager(
    _$AppDatabase db,
    $InventoryRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> characterId = const Value.absent(),
                Value<String> iconId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> weightLb = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> price = const Value.absent(),
              }) => InventoryRecordsCompanion(
                id: id,
                characterId: characterId,
                iconId: iconId,
                name: name,
                weightLb: weightLb,
                description: description,
                price: price,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int characterId,
                required String iconId,
                required String name,
                required double weightLb,
                Value<String> description = const Value.absent(),
                Value<String?> price = const Value.absent(),
              }) => InventoryRecordsCompanion.insert(
                id: id,
                characterId: characterId,
                iconId: iconId,
                name: name,
                weightLb: weightLb,
                description: description,
                price: price,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InventoryRecordsTable, InventoryRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $InventoryRecordsTable,
                    InventoryRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InventoryRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InventoryRecordsTable,
      InventoryRecord,
      $$InventoryRecordsTableFilterComposer,
      $$InventoryRecordsTableOrderingComposer,
      $$InventoryRecordsTableAnnotationComposer,
      $$InventoryRecordsTableCreateCompanionBuilder,
      $$InventoryRecordsTableUpdateCompanionBuilder,
      (
        InventoryRecord,
        BaseReferences<_$AppDatabase, $InventoryRecordsTable, InventoryRecord>,
      ),
      InventoryRecord,
      PrefetchHooks Function()
    >;
typedef $$SelectedSpellRecordsTableCreateCompanionBuilder =
    SelectedSpellRecordsCompanion Function({
      Value<int> id,
      required int characterId,
      required String spellId,
    });
typedef $$SelectedSpellRecordsTableUpdateCompanionBuilder =
    SelectedSpellRecordsCompanion Function({
      Value<int> id,
      Value<int> characterId,
      Value<String> spellId,
    });

class $$SelectedSpellRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $SelectedSpellRecordsTable> {
  $$SelectedSpellRecordsTableFilterComposer({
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

  ColumnFilters<int> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get spellId => $composableBuilder(
    column: $table.spellId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SelectedSpellRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $SelectedSpellRecordsTable> {
  $$SelectedSpellRecordsTableOrderingComposer({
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

  ColumnOrderings<int> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spellId => $composableBuilder(
    column: $table.spellId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SelectedSpellRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SelectedSpellRecordsTable> {
  $$SelectedSpellRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get spellId =>
      $composableBuilder(column: $table.spellId, builder: (column) => column);
}

class $$SelectedSpellRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SelectedSpellRecordsTable,
          SelectedSpellRecord,
          $$SelectedSpellRecordsTableFilterComposer,
          $$SelectedSpellRecordsTableOrderingComposer,
          $$SelectedSpellRecordsTableAnnotationComposer,
          $$SelectedSpellRecordsTableCreateCompanionBuilder,
          $$SelectedSpellRecordsTableUpdateCompanionBuilder,
          (
            SelectedSpellRecord,
            BaseReferences<
              _$AppDatabase,
              $SelectedSpellRecordsTable,
              SelectedSpellRecord
            >,
          ),
          SelectedSpellRecord,
          PrefetchHooks Function()
        > {
  $$SelectedSpellRecordsTableTableManager(
    _$AppDatabase db,
    $SelectedSpellRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SelectedSpellRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SelectedSpellRecordsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SelectedSpellRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> characterId = const Value.absent(),
                Value<String> spellId = const Value.absent(),
              }) => SelectedSpellRecordsCompanion(
                id: id,
                characterId: characterId,
                spellId: spellId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int characterId,
                required String spellId,
              }) => SelectedSpellRecordsCompanion.insert(
                id: id,
                characterId: characterId,
                spellId: spellId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SelectedSpellRecordsTable, SelectedSpellRecord>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $SelectedSpellRecordsTable,
                    SelectedSpellRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SelectedSpellRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SelectedSpellRecordsTable,
      SelectedSpellRecord,
      $$SelectedSpellRecordsTableFilterComposer,
      $$SelectedSpellRecordsTableOrderingComposer,
      $$SelectedSpellRecordsTableAnnotationComposer,
      $$SelectedSpellRecordsTableCreateCompanionBuilder,
      $$SelectedSpellRecordsTableUpdateCompanionBuilder,
      (
        SelectedSpellRecord,
        BaseReferences<
          _$AppDatabase,
          $SelectedSpellRecordsTable,
          SelectedSpellRecord
        >,
      ),
      SelectedSpellRecord,
      PrefetchHooks Function()
    >;
typedef $$CharacterResourceRecordsTableCreateCompanionBuilder =
    CharacterResourceRecordsCompanion Function({
      Value<int> characterId,
      Value<int?> currentHp,
      Value<int> tempHp,
      Value<String> availableCells,
      Value<int> cellCount,
      Value<int> rageUsed,
      Value<int> hitDiceSpent,
      Value<int> deathSuccesses,
      Value<int> deathFailures,
      Value<String> conditions,
      Value<String> proficientSkills,
    });
typedef $$CharacterResourceRecordsTableUpdateCompanionBuilder =
    CharacterResourceRecordsCompanion Function({
      Value<int> characterId,
      Value<int?> currentHp,
      Value<int> tempHp,
      Value<String> availableCells,
      Value<int> cellCount,
      Value<int> rageUsed,
      Value<int> hitDiceSpent,
      Value<int> deathSuccesses,
      Value<int> deathFailures,
      Value<String> conditions,
      Value<String> proficientSkills,
    });

class $$CharacterResourceRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $CharacterResourceRecordsTable> {
  $$CharacterResourceRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentHp => $composableBuilder(
    column: $table.currentHp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tempHp => $composableBuilder(
    column: $table.tempHp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get availableCells => $composableBuilder(
    column: $table.availableCells,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cellCount => $composableBuilder(
    column: $table.cellCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rageUsed => $composableBuilder(
    column: $table.rageUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hitDiceSpent => $composableBuilder(
    column: $table.hitDiceSpent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deathSuccesses => $composableBuilder(
    column: $table.deathSuccesses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deathFailures => $composableBuilder(
    column: $table.deathFailures,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conditions => $composableBuilder(
    column: $table.conditions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get proficientSkills => $composableBuilder(
    column: $table.proficientSkills,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CharacterResourceRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $CharacterResourceRecordsTable> {
  $$CharacterResourceRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentHp => $composableBuilder(
    column: $table.currentHp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tempHp => $composableBuilder(
    column: $table.tempHp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get availableCells => $composableBuilder(
    column: $table.availableCells,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cellCount => $composableBuilder(
    column: $table.cellCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rageUsed => $composableBuilder(
    column: $table.rageUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hitDiceSpent => $composableBuilder(
    column: $table.hitDiceSpent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deathSuccesses => $composableBuilder(
    column: $table.deathSuccesses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deathFailures => $composableBuilder(
    column: $table.deathFailures,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conditions => $composableBuilder(
    column: $table.conditions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get proficientSkills => $composableBuilder(
    column: $table.proficientSkills,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CharacterResourceRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CharacterResourceRecordsTable> {
  $$CharacterResourceRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentHp =>
      $composableBuilder(column: $table.currentHp, builder: (column) => column);

  GeneratedColumn<int> get tempHp =>
      $composableBuilder(column: $table.tempHp, builder: (column) => column);

  GeneratedColumn<String> get availableCells => $composableBuilder(
    column: $table.availableCells,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cellCount =>
      $composableBuilder(column: $table.cellCount, builder: (column) => column);

  GeneratedColumn<int> get rageUsed =>
      $composableBuilder(column: $table.rageUsed, builder: (column) => column);

  GeneratedColumn<int> get hitDiceSpent => $composableBuilder(
    column: $table.hitDiceSpent,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deathSuccesses => $composableBuilder(
    column: $table.deathSuccesses,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deathFailures => $composableBuilder(
    column: $table.deathFailures,
    builder: (column) => column,
  );

  GeneratedColumn<String> get conditions => $composableBuilder(
    column: $table.conditions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get proficientSkills => $composableBuilder(
    column: $table.proficientSkills,
    builder: (column) => column,
  );
}

class $$CharacterResourceRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CharacterResourceRecordsTable,
          CharacterResourceRecord,
          $$CharacterResourceRecordsTableFilterComposer,
          $$CharacterResourceRecordsTableOrderingComposer,
          $$CharacterResourceRecordsTableAnnotationComposer,
          $$CharacterResourceRecordsTableCreateCompanionBuilder,
          $$CharacterResourceRecordsTableUpdateCompanionBuilder,
          (
            CharacterResourceRecord,
            BaseReferences<
              _$AppDatabase,
              $CharacterResourceRecordsTable,
              CharacterResourceRecord
            >,
          ),
          CharacterResourceRecord,
          PrefetchHooks Function()
        > {
  $$CharacterResourceRecordsTableTableManager(
    _$AppDatabase db,
    $CharacterResourceRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharacterResourceRecordsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CharacterResourceRecordsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CharacterResourceRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> characterId = const Value.absent(),
                Value<int?> currentHp = const Value.absent(),
                Value<int> tempHp = const Value.absent(),
                Value<String> availableCells = const Value.absent(),
                Value<int> cellCount = const Value.absent(),
                Value<int> rageUsed = const Value.absent(),
                Value<int> hitDiceSpent = const Value.absent(),
                Value<int> deathSuccesses = const Value.absent(),
                Value<int> deathFailures = const Value.absent(),
                Value<String> conditions = const Value.absent(),
                Value<String> proficientSkills = const Value.absent(),
              }) => CharacterResourceRecordsCompanion(
                characterId: characterId,
                currentHp: currentHp,
                tempHp: tempHp,
                availableCells: availableCells,
                cellCount: cellCount,
                rageUsed: rageUsed,
                hitDiceSpent: hitDiceSpent,
                deathSuccesses: deathSuccesses,
                deathFailures: deathFailures,
                conditions: conditions,
                proficientSkills: proficientSkills,
              ),
          createCompanionCallback:
              ({
                Value<int> characterId = const Value.absent(),
                Value<int?> currentHp = const Value.absent(),
                Value<int> tempHp = const Value.absent(),
                Value<String> availableCells = const Value.absent(),
                Value<int> cellCount = const Value.absent(),
                Value<int> rageUsed = const Value.absent(),
                Value<int> hitDiceSpent = const Value.absent(),
                Value<int> deathSuccesses = const Value.absent(),
                Value<int> deathFailures = const Value.absent(),
                Value<String> conditions = const Value.absent(),
                Value<String> proficientSkills = const Value.absent(),
              }) => CharacterResourceRecordsCompanion.insert(
                characterId: characterId,
                currentHp: currentHp,
                tempHp: tempHp,
                availableCells: availableCells,
                cellCount: cellCount,
                rageUsed: rageUsed,
                hitDiceSpent: hitDiceSpent,
                deathSuccesses: deathSuccesses,
                deathFailures: deathFailures,
                conditions: conditions,
                proficientSkills: proficientSkills,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $CharacterResourceRecordsTable,
                    CharacterResourceRecord
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CharacterResourceRecordsTable,
                    CharacterResourceRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CharacterResourceRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CharacterResourceRecordsTable,
      CharacterResourceRecord,
      $$CharacterResourceRecordsTableFilterComposer,
      $$CharacterResourceRecordsTableOrderingComposer,
      $$CharacterResourceRecordsTableAnnotationComposer,
      $$CharacterResourceRecordsTableCreateCompanionBuilder,
      $$CharacterResourceRecordsTableUpdateCompanionBuilder,
      (
        CharacterResourceRecord,
        BaseReferences<
          _$AppDatabase,
          $CharacterResourceRecordsTable,
          CharacterResourceRecord
        >,
      ),
      CharacterResourceRecord,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CharacterRecordsTableTableManager get characterRecords =>
      $$CharacterRecordsTableTableManager(_db, _db.characterRecords);
  $$CustomContentsTableTableManager get customContents =>
      $$CustomContentsTableTableManager(_db, _db.customContents);
  $$InventoryRecordsTableTableManager get inventoryRecords =>
      $$InventoryRecordsTableTableManager(_db, _db.inventoryRecords);
  $$SelectedSpellRecordsTableTableManager get selectedSpellRecords =>
      $$SelectedSpellRecordsTableTableManager(_db, _db.selectedSpellRecords);
  $$CharacterResourceRecordsTableTableManager get characterResourceRecords =>
      $$CharacterResourceRecordsTableTableManager(
        _db,
        _db.characterResourceRecords,
      );
}
