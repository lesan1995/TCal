// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tcal_database.dart';

// ignore_for_file: type=lint
class $EventsTable extends Events with TableInfo<$EventsTable, Event> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _calendarTypeMeta = const VerificationMeta(
    'calendarType',
  );
  @override
  late final GeneratedColumn<String> calendarType = GeneratedColumn<String>(
    'calendar_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _allDayMeta = const VerificationMeta('allDay');
  @override
  late final GeneratedColumn<bool> allDay = GeneratedColumn<bool>(
    'all_day',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("all_day" IN (0, 1))',
    ),
  );
  static const VerificationMeta _solarDateKeyMeta = const VerificationMeta(
    'solarDateKey',
  );
  @override
  late final GeneratedColumn<int> solarDateKey = GeneratedColumn<int>(
    'solar_date_key',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lunarYearMeta = const VerificationMeta(
    'lunarYear',
  );
  @override
  late final GeneratedColumn<int> lunarYear = GeneratedColumn<int>(
    'lunar_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lunarMonthMeta = const VerificationMeta(
    'lunarMonth',
  );
  @override
  late final GeneratedColumn<int> lunarMonth = GeneratedColumn<int>(
    'lunar_month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lunarDayMeta = const VerificationMeta(
    'lunarDay',
  );
  @override
  late final GeneratedColumn<int> lunarDay = GeneratedColumn<int>(
    'lunar_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lunarIsLeapMonthMeta = const VerificationMeta(
    'lunarIsLeapMonth',
  );
  @override
  late final GeneratedColumn<bool> lunarIsLeapMonth = GeneratedColumn<bool>(
    'lunar_is_leap_month',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("lunar_is_leap_month" IN (0, 1))',
    ),
  );
  static const VerificationMeta _recurrenceFrequencyMeta =
      const VerificationMeta('recurrenceFrequency');
  @override
  late final GeneratedColumn<String> recurrenceFrequency =
      GeneratedColumn<String>(
        'recurrence_frequency',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _createdAtUtcMillisMeta =
      const VerificationMeta('createdAtUtcMillis');
  @override
  late final GeneratedColumn<int> createdAtUtcMillis = GeneratedColumn<int>(
    'created_at_utc_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMillisMeta =
      const VerificationMeta('updatedAtUtcMillis');
  @override
  late final GeneratedColumn<int> updatedAtUtcMillis = GeneratedColumn<int>(
    'updated_at_utc_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtUtcMillisMeta =
      const VerificationMeta('deletedAtUtcMillis');
  @override
  late final GeneratedColumn<int> deletedAtUtcMillis = GeneratedColumn<int>(
    'deleted_at_utc_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    note,
    color,
    calendarType,
    allDay,
    solarDateKey,
    lunarYear,
    lunarMonth,
    lunarDay,
    lunarIsLeapMonth,
    recurrenceFrequency,
    createdAtUtcMillis,
    updatedAtUtcMillis,
    deletedAtUtcMillis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'events';
  @override
  VerificationContext validateIntegrity(
    Insertable<Event> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('calendar_type')) {
      context.handle(
        _calendarTypeMeta,
        calendarType.isAcceptableOrUnknown(
          data['calendar_type']!,
          _calendarTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_calendarTypeMeta);
    }
    if (data.containsKey('all_day')) {
      context.handle(
        _allDayMeta,
        allDay.isAcceptableOrUnknown(data['all_day']!, _allDayMeta),
      );
    } else if (isInserting) {
      context.missing(_allDayMeta);
    }
    if (data.containsKey('solar_date_key')) {
      context.handle(
        _solarDateKeyMeta,
        solarDateKey.isAcceptableOrUnknown(
          data['solar_date_key']!,
          _solarDateKeyMeta,
        ),
      );
    }
    if (data.containsKey('lunar_year')) {
      context.handle(
        _lunarYearMeta,
        lunarYear.isAcceptableOrUnknown(data['lunar_year']!, _lunarYearMeta),
      );
    }
    if (data.containsKey('lunar_month')) {
      context.handle(
        _lunarMonthMeta,
        lunarMonth.isAcceptableOrUnknown(data['lunar_month']!, _lunarMonthMeta),
      );
    }
    if (data.containsKey('lunar_day')) {
      context.handle(
        _lunarDayMeta,
        lunarDay.isAcceptableOrUnknown(data['lunar_day']!, _lunarDayMeta),
      );
    }
    if (data.containsKey('lunar_is_leap_month')) {
      context.handle(
        _lunarIsLeapMonthMeta,
        lunarIsLeapMonth.isAcceptableOrUnknown(
          data['lunar_is_leap_month']!,
          _lunarIsLeapMonthMeta,
        ),
      );
    }
    if (data.containsKey('recurrence_frequency')) {
      context.handle(
        _recurrenceFrequencyMeta,
        recurrenceFrequency.isAcceptableOrUnknown(
          data['recurrence_frequency']!,
          _recurrenceFrequencyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recurrenceFrequencyMeta);
    }
    if (data.containsKey('created_at_utc_millis')) {
      context.handle(
        _createdAtUtcMillisMeta,
        createdAtUtcMillis.isAcceptableOrUnknown(
          data['created_at_utc_millis']!,
          _createdAtUtcMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMillisMeta);
    }
    if (data.containsKey('updated_at_utc_millis')) {
      context.handle(
        _updatedAtUtcMillisMeta,
        updatedAtUtcMillis.isAcceptableOrUnknown(
          data['updated_at_utc_millis']!,
          _updatedAtUtcMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMillisMeta);
    }
    if (data.containsKey('deleted_at_utc_millis')) {
      context.handle(
        _deletedAtUtcMillisMeta,
        deletedAtUtcMillis.isAcceptableOrUnknown(
          data['deleted_at_utc_millis']!,
          _deletedAtUtcMillisMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Event map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Event(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      calendarType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}calendar_type'],
      )!,
      allDay: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}all_day'],
      )!,
      solarDateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}solar_date_key'],
      ),
      lunarYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lunar_year'],
      ),
      lunarMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lunar_month'],
      ),
      lunarDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lunar_day'],
      ),
      lunarIsLeapMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}lunar_is_leap_month'],
      ),
      recurrenceFrequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recurrence_frequency'],
      )!,
      createdAtUtcMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc_millis'],
      )!,
      updatedAtUtcMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc_millis'],
      )!,
      deletedAtUtcMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at_utc_millis'],
      ),
    );
  }

  @override
  $EventsTable createAlias(String alias) {
    return $EventsTable(attachedDatabase, alias);
  }
}

class Event extends DataClass implements Insertable<Event> {
  final String id;
  final String title;
  final String? note;
  final String? color;
  final String calendarType;
  final bool allDay;
  final int? solarDateKey;
  final int? lunarYear;
  final int? lunarMonth;
  final int? lunarDay;
  final bool? lunarIsLeapMonth;
  final String recurrenceFrequency;
  final int createdAtUtcMillis;
  final int updatedAtUtcMillis;
  final int? deletedAtUtcMillis;
  const Event({
    required this.id,
    required this.title,
    this.note,
    this.color,
    required this.calendarType,
    required this.allDay,
    this.solarDateKey,
    this.lunarYear,
    this.lunarMonth,
    this.lunarDay,
    this.lunarIsLeapMonth,
    required this.recurrenceFrequency,
    required this.createdAtUtcMillis,
    required this.updatedAtUtcMillis,
    this.deletedAtUtcMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    map['calendar_type'] = Variable<String>(calendarType);
    map['all_day'] = Variable<bool>(allDay);
    if (!nullToAbsent || solarDateKey != null) {
      map['solar_date_key'] = Variable<int>(solarDateKey);
    }
    if (!nullToAbsent || lunarYear != null) {
      map['lunar_year'] = Variable<int>(lunarYear);
    }
    if (!nullToAbsent || lunarMonth != null) {
      map['lunar_month'] = Variable<int>(lunarMonth);
    }
    if (!nullToAbsent || lunarDay != null) {
      map['lunar_day'] = Variable<int>(lunarDay);
    }
    if (!nullToAbsent || lunarIsLeapMonth != null) {
      map['lunar_is_leap_month'] = Variable<bool>(lunarIsLeapMonth);
    }
    map['recurrence_frequency'] = Variable<String>(recurrenceFrequency);
    map['created_at_utc_millis'] = Variable<int>(createdAtUtcMillis);
    map['updated_at_utc_millis'] = Variable<int>(updatedAtUtcMillis);
    if (!nullToAbsent || deletedAtUtcMillis != null) {
      map['deleted_at_utc_millis'] = Variable<int>(deletedAtUtcMillis);
    }
    return map;
  }

  EventsCompanion toCompanion(bool nullToAbsent) {
    return EventsCompanion(
      id: Value(id),
      title: Value(title),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      calendarType: Value(calendarType),
      allDay: Value(allDay),
      solarDateKey: solarDateKey == null && nullToAbsent
          ? const Value.absent()
          : Value(solarDateKey),
      lunarYear: lunarYear == null && nullToAbsent
          ? const Value.absent()
          : Value(lunarYear),
      lunarMonth: lunarMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(lunarMonth),
      lunarDay: lunarDay == null && nullToAbsent
          ? const Value.absent()
          : Value(lunarDay),
      lunarIsLeapMonth: lunarIsLeapMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(lunarIsLeapMonth),
      recurrenceFrequency: Value(recurrenceFrequency),
      createdAtUtcMillis: Value(createdAtUtcMillis),
      updatedAtUtcMillis: Value(updatedAtUtcMillis),
      deletedAtUtcMillis: deletedAtUtcMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAtUtcMillis),
    );
  }

  factory Event.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Event(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      note: serializer.fromJson<String?>(json['note']),
      color: serializer.fromJson<String?>(json['color']),
      calendarType: serializer.fromJson<String>(json['calendarType']),
      allDay: serializer.fromJson<bool>(json['allDay']),
      solarDateKey: serializer.fromJson<int?>(json['solarDateKey']),
      lunarYear: serializer.fromJson<int?>(json['lunarYear']),
      lunarMonth: serializer.fromJson<int?>(json['lunarMonth']),
      lunarDay: serializer.fromJson<int?>(json['lunarDay']),
      lunarIsLeapMonth: serializer.fromJson<bool?>(json['lunarIsLeapMonth']),
      recurrenceFrequency: serializer.fromJson<String>(
        json['recurrenceFrequency'],
      ),
      createdAtUtcMillis: serializer.fromJson<int>(json['createdAtUtcMillis']),
      updatedAtUtcMillis: serializer.fromJson<int>(json['updatedAtUtcMillis']),
      deletedAtUtcMillis: serializer.fromJson<int?>(json['deletedAtUtcMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'note': serializer.toJson<String?>(note),
      'color': serializer.toJson<String?>(color),
      'calendarType': serializer.toJson<String>(calendarType),
      'allDay': serializer.toJson<bool>(allDay),
      'solarDateKey': serializer.toJson<int?>(solarDateKey),
      'lunarYear': serializer.toJson<int?>(lunarYear),
      'lunarMonth': serializer.toJson<int?>(lunarMonth),
      'lunarDay': serializer.toJson<int?>(lunarDay),
      'lunarIsLeapMonth': serializer.toJson<bool?>(lunarIsLeapMonth),
      'recurrenceFrequency': serializer.toJson<String>(recurrenceFrequency),
      'createdAtUtcMillis': serializer.toJson<int>(createdAtUtcMillis),
      'updatedAtUtcMillis': serializer.toJson<int>(updatedAtUtcMillis),
      'deletedAtUtcMillis': serializer.toJson<int?>(deletedAtUtcMillis),
    };
  }

  Event copyWith({
    String? id,
    String? title,
    Value<String?> note = const Value.absent(),
    Value<String?> color = const Value.absent(),
    String? calendarType,
    bool? allDay,
    Value<int?> solarDateKey = const Value.absent(),
    Value<int?> lunarYear = const Value.absent(),
    Value<int?> lunarMonth = const Value.absent(),
    Value<int?> lunarDay = const Value.absent(),
    Value<bool?> lunarIsLeapMonth = const Value.absent(),
    String? recurrenceFrequency,
    int? createdAtUtcMillis,
    int? updatedAtUtcMillis,
    Value<int?> deletedAtUtcMillis = const Value.absent(),
  }) => Event(
    id: id ?? this.id,
    title: title ?? this.title,
    note: note.present ? note.value : this.note,
    color: color.present ? color.value : this.color,
    calendarType: calendarType ?? this.calendarType,
    allDay: allDay ?? this.allDay,
    solarDateKey: solarDateKey.present ? solarDateKey.value : this.solarDateKey,
    lunarYear: lunarYear.present ? lunarYear.value : this.lunarYear,
    lunarMonth: lunarMonth.present ? lunarMonth.value : this.lunarMonth,
    lunarDay: lunarDay.present ? lunarDay.value : this.lunarDay,
    lunarIsLeapMonth: lunarIsLeapMonth.present
        ? lunarIsLeapMonth.value
        : this.lunarIsLeapMonth,
    recurrenceFrequency: recurrenceFrequency ?? this.recurrenceFrequency,
    createdAtUtcMillis: createdAtUtcMillis ?? this.createdAtUtcMillis,
    updatedAtUtcMillis: updatedAtUtcMillis ?? this.updatedAtUtcMillis,
    deletedAtUtcMillis: deletedAtUtcMillis.present
        ? deletedAtUtcMillis.value
        : this.deletedAtUtcMillis,
  );
  Event copyWithCompanion(EventsCompanion data) {
    return Event(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      note: data.note.present ? data.note.value : this.note,
      color: data.color.present ? data.color.value : this.color,
      calendarType: data.calendarType.present
          ? data.calendarType.value
          : this.calendarType,
      allDay: data.allDay.present ? data.allDay.value : this.allDay,
      solarDateKey: data.solarDateKey.present
          ? data.solarDateKey.value
          : this.solarDateKey,
      lunarYear: data.lunarYear.present ? data.lunarYear.value : this.lunarYear,
      lunarMonth: data.lunarMonth.present
          ? data.lunarMonth.value
          : this.lunarMonth,
      lunarDay: data.lunarDay.present ? data.lunarDay.value : this.lunarDay,
      lunarIsLeapMonth: data.lunarIsLeapMonth.present
          ? data.lunarIsLeapMonth.value
          : this.lunarIsLeapMonth,
      recurrenceFrequency: data.recurrenceFrequency.present
          ? data.recurrenceFrequency.value
          : this.recurrenceFrequency,
      createdAtUtcMillis: data.createdAtUtcMillis.present
          ? data.createdAtUtcMillis.value
          : this.createdAtUtcMillis,
      updatedAtUtcMillis: data.updatedAtUtcMillis.present
          ? data.updatedAtUtcMillis.value
          : this.updatedAtUtcMillis,
      deletedAtUtcMillis: data.deletedAtUtcMillis.present
          ? data.deletedAtUtcMillis.value
          : this.deletedAtUtcMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Event(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('note: $note, ')
          ..write('color: $color, ')
          ..write('calendarType: $calendarType, ')
          ..write('allDay: $allDay, ')
          ..write('solarDateKey: $solarDateKey, ')
          ..write('lunarYear: $lunarYear, ')
          ..write('lunarMonth: $lunarMonth, ')
          ..write('lunarDay: $lunarDay, ')
          ..write('lunarIsLeapMonth: $lunarIsLeapMonth, ')
          ..write('recurrenceFrequency: $recurrenceFrequency, ')
          ..write('createdAtUtcMillis: $createdAtUtcMillis, ')
          ..write('updatedAtUtcMillis: $updatedAtUtcMillis, ')
          ..write('deletedAtUtcMillis: $deletedAtUtcMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    note,
    color,
    calendarType,
    allDay,
    solarDateKey,
    lunarYear,
    lunarMonth,
    lunarDay,
    lunarIsLeapMonth,
    recurrenceFrequency,
    createdAtUtcMillis,
    updatedAtUtcMillis,
    deletedAtUtcMillis,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Event &&
          other.id == this.id &&
          other.title == this.title &&
          other.note == this.note &&
          other.color == this.color &&
          other.calendarType == this.calendarType &&
          other.allDay == this.allDay &&
          other.solarDateKey == this.solarDateKey &&
          other.lunarYear == this.lunarYear &&
          other.lunarMonth == this.lunarMonth &&
          other.lunarDay == this.lunarDay &&
          other.lunarIsLeapMonth == this.lunarIsLeapMonth &&
          other.recurrenceFrequency == this.recurrenceFrequency &&
          other.createdAtUtcMillis == this.createdAtUtcMillis &&
          other.updatedAtUtcMillis == this.updatedAtUtcMillis &&
          other.deletedAtUtcMillis == this.deletedAtUtcMillis);
}

class EventsCompanion extends UpdateCompanion<Event> {
  final Value<String> id;
  final Value<String> title;
  final Value<String?> note;
  final Value<String?> color;
  final Value<String> calendarType;
  final Value<bool> allDay;
  final Value<int?> solarDateKey;
  final Value<int?> lunarYear;
  final Value<int?> lunarMonth;
  final Value<int?> lunarDay;
  final Value<bool?> lunarIsLeapMonth;
  final Value<String> recurrenceFrequency;
  final Value<int> createdAtUtcMillis;
  final Value<int> updatedAtUtcMillis;
  final Value<int?> deletedAtUtcMillis;
  final Value<int> rowid;
  const EventsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.note = const Value.absent(),
    this.color = const Value.absent(),
    this.calendarType = const Value.absent(),
    this.allDay = const Value.absent(),
    this.solarDateKey = const Value.absent(),
    this.lunarYear = const Value.absent(),
    this.lunarMonth = const Value.absent(),
    this.lunarDay = const Value.absent(),
    this.lunarIsLeapMonth = const Value.absent(),
    this.recurrenceFrequency = const Value.absent(),
    this.createdAtUtcMillis = const Value.absent(),
    this.updatedAtUtcMillis = const Value.absent(),
    this.deletedAtUtcMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EventsCompanion.insert({
    required String id,
    required String title,
    this.note = const Value.absent(),
    this.color = const Value.absent(),
    required String calendarType,
    required bool allDay,
    this.solarDateKey = const Value.absent(),
    this.lunarYear = const Value.absent(),
    this.lunarMonth = const Value.absent(),
    this.lunarDay = const Value.absent(),
    this.lunarIsLeapMonth = const Value.absent(),
    required String recurrenceFrequency,
    required int createdAtUtcMillis,
    required int updatedAtUtcMillis,
    this.deletedAtUtcMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       calendarType = Value(calendarType),
       allDay = Value(allDay),
       recurrenceFrequency = Value(recurrenceFrequency),
       createdAtUtcMillis = Value(createdAtUtcMillis),
       updatedAtUtcMillis = Value(updatedAtUtcMillis);
  static Insertable<Event> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? note,
    Expression<String>? color,
    Expression<String>? calendarType,
    Expression<bool>? allDay,
    Expression<int>? solarDateKey,
    Expression<int>? lunarYear,
    Expression<int>? lunarMonth,
    Expression<int>? lunarDay,
    Expression<bool>? lunarIsLeapMonth,
    Expression<String>? recurrenceFrequency,
    Expression<int>? createdAtUtcMillis,
    Expression<int>? updatedAtUtcMillis,
    Expression<int>? deletedAtUtcMillis,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (note != null) 'note': note,
      if (color != null) 'color': color,
      if (calendarType != null) 'calendar_type': calendarType,
      if (allDay != null) 'all_day': allDay,
      if (solarDateKey != null) 'solar_date_key': solarDateKey,
      if (lunarYear != null) 'lunar_year': lunarYear,
      if (lunarMonth != null) 'lunar_month': lunarMonth,
      if (lunarDay != null) 'lunar_day': lunarDay,
      if (lunarIsLeapMonth != null) 'lunar_is_leap_month': lunarIsLeapMonth,
      if (recurrenceFrequency != null)
        'recurrence_frequency': recurrenceFrequency,
      if (createdAtUtcMillis != null)
        'created_at_utc_millis': createdAtUtcMillis,
      if (updatedAtUtcMillis != null)
        'updated_at_utc_millis': updatedAtUtcMillis,
      if (deletedAtUtcMillis != null)
        'deleted_at_utc_millis': deletedAtUtcMillis,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EventsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String?>? note,
    Value<String?>? color,
    Value<String>? calendarType,
    Value<bool>? allDay,
    Value<int?>? solarDateKey,
    Value<int?>? lunarYear,
    Value<int?>? lunarMonth,
    Value<int?>? lunarDay,
    Value<bool?>? lunarIsLeapMonth,
    Value<String>? recurrenceFrequency,
    Value<int>? createdAtUtcMillis,
    Value<int>? updatedAtUtcMillis,
    Value<int?>? deletedAtUtcMillis,
    Value<int>? rowid,
  }) {
    return EventsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      note: note ?? this.note,
      color: color ?? this.color,
      calendarType: calendarType ?? this.calendarType,
      allDay: allDay ?? this.allDay,
      solarDateKey: solarDateKey ?? this.solarDateKey,
      lunarYear: lunarYear ?? this.lunarYear,
      lunarMonth: lunarMonth ?? this.lunarMonth,
      lunarDay: lunarDay ?? this.lunarDay,
      lunarIsLeapMonth: lunarIsLeapMonth ?? this.lunarIsLeapMonth,
      recurrenceFrequency: recurrenceFrequency ?? this.recurrenceFrequency,
      createdAtUtcMillis: createdAtUtcMillis ?? this.createdAtUtcMillis,
      updatedAtUtcMillis: updatedAtUtcMillis ?? this.updatedAtUtcMillis,
      deletedAtUtcMillis: deletedAtUtcMillis ?? this.deletedAtUtcMillis,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (calendarType.present) {
      map['calendar_type'] = Variable<String>(calendarType.value);
    }
    if (allDay.present) {
      map['all_day'] = Variable<bool>(allDay.value);
    }
    if (solarDateKey.present) {
      map['solar_date_key'] = Variable<int>(solarDateKey.value);
    }
    if (lunarYear.present) {
      map['lunar_year'] = Variable<int>(lunarYear.value);
    }
    if (lunarMonth.present) {
      map['lunar_month'] = Variable<int>(lunarMonth.value);
    }
    if (lunarDay.present) {
      map['lunar_day'] = Variable<int>(lunarDay.value);
    }
    if (lunarIsLeapMonth.present) {
      map['lunar_is_leap_month'] = Variable<bool>(lunarIsLeapMonth.value);
    }
    if (recurrenceFrequency.present) {
      map['recurrence_frequency'] = Variable<String>(recurrenceFrequency.value);
    }
    if (createdAtUtcMillis.present) {
      map['created_at_utc_millis'] = Variable<int>(createdAtUtcMillis.value);
    }
    if (updatedAtUtcMillis.present) {
      map['updated_at_utc_millis'] = Variable<int>(updatedAtUtcMillis.value);
    }
    if (deletedAtUtcMillis.present) {
      map['deleted_at_utc_millis'] = Variable<int>(deletedAtUtcMillis.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('note: $note, ')
          ..write('color: $color, ')
          ..write('calendarType: $calendarType, ')
          ..write('allDay: $allDay, ')
          ..write('solarDateKey: $solarDateKey, ')
          ..write('lunarYear: $lunarYear, ')
          ..write('lunarMonth: $lunarMonth, ')
          ..write('lunarDay: $lunarDay, ')
          ..write('lunarIsLeapMonth: $lunarIsLeapMonth, ')
          ..write('recurrenceFrequency: $recurrenceFrequency, ')
          ..write('createdAtUtcMillis: $createdAtUtcMillis, ')
          ..write('updatedAtUtcMillis: $updatedAtUtcMillis, ')
          ..write('deletedAtUtcMillis: $deletedAtUtcMillis, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NotificationReconcileOutboxTable extends NotificationReconcileOutbox
    with
        TableInfo<
          $NotificationReconcileOutboxTable,
          NotificationReconcileOutboxData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotificationReconcileOutboxTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requestedAtUtcMillisMeta =
      const VerificationMeta('requestedAtUtcMillis');
  @override
  late final GeneratedColumn<int> requestedAtUtcMillis = GeneratedColumn<int>(
    'requested_at_utc_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, reason, requestedAtUtcMillis];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notification_reconcile_outbox';
  @override
  VerificationContext validateIntegrity(
    Insertable<NotificationReconcileOutboxData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('requested_at_utc_millis')) {
      context.handle(
        _requestedAtUtcMillisMeta,
        requestedAtUtcMillis.isAcceptableOrUnknown(
          data['requested_at_utc_millis']!,
          _requestedAtUtcMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requestedAtUtcMillisMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotificationReconcileOutboxData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotificationReconcileOutboxData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      requestedAtUtcMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}requested_at_utc_millis'],
      )!,
    );
  }

  @override
  $NotificationReconcileOutboxTable createAlias(String alias) {
    return $NotificationReconcileOutboxTable(attachedDatabase, alias);
  }
}

class NotificationReconcileOutboxData extends DataClass
    implements Insertable<NotificationReconcileOutboxData> {
  final String id;
  final String reason;
  final int requestedAtUtcMillis;
  const NotificationReconcileOutboxData({
    required this.id,
    required this.reason,
    required this.requestedAtUtcMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['reason'] = Variable<String>(reason);
    map['requested_at_utc_millis'] = Variable<int>(requestedAtUtcMillis);
    return map;
  }

  NotificationReconcileOutboxCompanion toCompanion(bool nullToAbsent) {
    return NotificationReconcileOutboxCompanion(
      id: Value(id),
      reason: Value(reason),
      requestedAtUtcMillis: Value(requestedAtUtcMillis),
    );
  }

  factory NotificationReconcileOutboxData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotificationReconcileOutboxData(
      id: serializer.fromJson<String>(json['id']),
      reason: serializer.fromJson<String>(json['reason']),
      requestedAtUtcMillis: serializer.fromJson<int>(
        json['requestedAtUtcMillis'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'reason': serializer.toJson<String>(reason),
      'requestedAtUtcMillis': serializer.toJson<int>(requestedAtUtcMillis),
    };
  }

  NotificationReconcileOutboxData copyWith({
    String? id,
    String? reason,
    int? requestedAtUtcMillis,
  }) => NotificationReconcileOutboxData(
    id: id ?? this.id,
    reason: reason ?? this.reason,
    requestedAtUtcMillis: requestedAtUtcMillis ?? this.requestedAtUtcMillis,
  );
  NotificationReconcileOutboxData copyWithCompanion(
    NotificationReconcileOutboxCompanion data,
  ) {
    return NotificationReconcileOutboxData(
      id: data.id.present ? data.id.value : this.id,
      reason: data.reason.present ? data.reason.value : this.reason,
      requestedAtUtcMillis: data.requestedAtUtcMillis.present
          ? data.requestedAtUtcMillis.value
          : this.requestedAtUtcMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotificationReconcileOutboxData(')
          ..write('id: $id, ')
          ..write('reason: $reason, ')
          ..write('requestedAtUtcMillis: $requestedAtUtcMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, reason, requestedAtUtcMillis);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationReconcileOutboxData &&
          other.id == this.id &&
          other.reason == this.reason &&
          other.requestedAtUtcMillis == this.requestedAtUtcMillis);
}

class NotificationReconcileOutboxCompanion
    extends UpdateCompanion<NotificationReconcileOutboxData> {
  final Value<String> id;
  final Value<String> reason;
  final Value<int> requestedAtUtcMillis;
  final Value<int> rowid;
  const NotificationReconcileOutboxCompanion({
    this.id = const Value.absent(),
    this.reason = const Value.absent(),
    this.requestedAtUtcMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NotificationReconcileOutboxCompanion.insert({
    required String id,
    required String reason,
    required int requestedAtUtcMillis,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       reason = Value(reason),
       requestedAtUtcMillis = Value(requestedAtUtcMillis);
  static Insertable<NotificationReconcileOutboxData> custom({
    Expression<String>? id,
    Expression<String>? reason,
    Expression<int>? requestedAtUtcMillis,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reason != null) 'reason': reason,
      if (requestedAtUtcMillis != null)
        'requested_at_utc_millis': requestedAtUtcMillis,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NotificationReconcileOutboxCompanion copyWith({
    Value<String>? id,
    Value<String>? reason,
    Value<int>? requestedAtUtcMillis,
    Value<int>? rowid,
  }) {
    return NotificationReconcileOutboxCompanion(
      id: id ?? this.id,
      reason: reason ?? this.reason,
      requestedAtUtcMillis: requestedAtUtcMillis ?? this.requestedAtUtcMillis,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (requestedAtUtcMillis.present) {
      map['requested_at_utc_millis'] = Variable<int>(
        requestedAtUtcMillis.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotificationReconcileOutboxCompanion(')
          ..write('id: $id, ')
          ..write('reason: $reason, ')
          ..write('requestedAtUtcMillis: $requestedAtUtcMillis, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$TCalDatabase extends GeneratedDatabase {
  _$TCalDatabase(QueryExecutor e) : super(e);
  $TCalDatabaseManager get managers => $TCalDatabaseManager(this);
  late final $EventsTable events = $EventsTable(this);
  late final $NotificationReconcileOutboxTable notificationReconcileOutbox =
      $NotificationReconcileOutboxTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    events,
    notificationReconcileOutbox,
  ];
}

typedef $$EventsTableCreateCompanionBuilder = EventsCompanion Function({
  required String id,
  required String title,
  Value<String?> note,
  Value<String?> color,
  required String calendarType,
  required bool allDay,
  Value<int?> solarDateKey,
  Value<int?> lunarYear,
  Value<int?> lunarMonth,
  Value<int?> lunarDay,
  Value<bool?> lunarIsLeapMonth,
  required String recurrenceFrequency,
  required int createdAtUtcMillis,
  required int updatedAtUtcMillis,
  Value<int?> deletedAtUtcMillis,
  Value<int> rowid,
});
typedef $$EventsTableUpdateCompanionBuilder = EventsCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<String?> note,
  Value<String?> color,
  Value<String> calendarType,
  Value<bool> allDay,
  Value<int?> solarDateKey,
  Value<int?> lunarYear,
  Value<int?> lunarMonth,
  Value<int?> lunarDay,
  Value<bool?> lunarIsLeapMonth,
  Value<String> recurrenceFrequency,
  Value<int> createdAtUtcMillis,
  Value<int> updatedAtUtcMillis,
  Value<int?> deletedAtUtcMillis,
  Value<int> rowid,
});

class $$EventsTableFilterComposer
    extends Composer<_$TCalDatabase, $EventsTable> {
  $$EventsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get calendarType => $composableBuilder(
    column: $table.calendarType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allDay => $composableBuilder(
    column: $table.allDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get solarDateKey => $composableBuilder(
    column: $table.solarDateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lunarYear => $composableBuilder(
    column: $table.lunarYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lunarMonth => $composableBuilder(
    column: $table.lunarMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lunarDay => $composableBuilder(
    column: $table.lunarDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get lunarIsLeapMonth => $composableBuilder(
    column: $table.lunarIsLeapMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recurrenceFrequency => $composableBuilder(
    column: $table.recurrenceFrequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtcMillis => $composableBuilder(
    column: $table.createdAtUtcMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtcMillis => $composableBuilder(
    column: $table.updatedAtUtcMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAtUtcMillis => $composableBuilder(
    column: $table.deletedAtUtcMillis,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EventsTableOrderingComposer
    extends Composer<_$TCalDatabase, $EventsTable> {
  $$EventsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get calendarType => $composableBuilder(
    column: $table.calendarType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allDay => $composableBuilder(
    column: $table.allDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get solarDateKey => $composableBuilder(
    column: $table.solarDateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lunarYear => $composableBuilder(
    column: $table.lunarYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lunarMonth => $composableBuilder(
    column: $table.lunarMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lunarDay => $composableBuilder(
    column: $table.lunarDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get lunarIsLeapMonth => $composableBuilder(
    column: $table.lunarIsLeapMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recurrenceFrequency => $composableBuilder(
    column: $table.recurrenceFrequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtcMillis => $composableBuilder(
    column: $table.createdAtUtcMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtcMillis => $composableBuilder(
    column: $table.updatedAtUtcMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAtUtcMillis => $composableBuilder(
    column: $table.deletedAtUtcMillis,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EventsTableAnnotationComposer
    extends Composer<_$TCalDatabase, $EventsTable> {
  $$EventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get calendarType => $composableBuilder(
    column: $table.calendarType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allDay =>
      $composableBuilder(column: $table.allDay, builder: (column) => column);

  GeneratedColumn<int> get solarDateKey => $composableBuilder(
    column: $table.solarDateKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lunarYear =>
      $composableBuilder(column: $table.lunarYear, builder: (column) => column);

  GeneratedColumn<int> get lunarMonth => $composableBuilder(
    column: $table.lunarMonth,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lunarDay =>
      $composableBuilder(column: $table.lunarDay, builder: (column) => column);

  GeneratedColumn<bool> get lunarIsLeapMonth => $composableBuilder(
    column: $table.lunarIsLeapMonth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recurrenceFrequency => $composableBuilder(
    column: $table.recurrenceFrequency,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtcMillis => $composableBuilder(
    column: $table.createdAtUtcMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtcMillis => $composableBuilder(
    column: $table.updatedAtUtcMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAtUtcMillis => $composableBuilder(
    column: $table.deletedAtUtcMillis,
    builder: (column) => column,
  );
}

class $$EventsTableTableManager
    extends
        RootTableManager<
          _$TCalDatabase,
          $EventsTable,
          Event,
          $$EventsTableFilterComposer,
          $$EventsTableOrderingComposer,
          $$EventsTableAnnotationComposer,
          $$EventsTableCreateCompanionBuilder,
          $$EventsTableUpdateCompanionBuilder,
          (Event, BaseReferences<_$TCalDatabase, $EventsTable, Event>),
          Event,
          PrefetchHooks Function()
        > {
  $$EventsTableTableManager(_$TCalDatabase db, $EventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String> calendarType = const Value.absent(),
                Value<bool> allDay = const Value.absent(),
                Value<int?> solarDateKey = const Value.absent(),
                Value<int?> lunarYear = const Value.absent(),
                Value<int?> lunarMonth = const Value.absent(),
                Value<int?> lunarDay = const Value.absent(),
                Value<bool?> lunarIsLeapMonth = const Value.absent(),
                Value<String> recurrenceFrequency = const Value.absent(),
                Value<int> createdAtUtcMillis = const Value.absent(),
                Value<int> updatedAtUtcMillis = const Value.absent(),
                Value<int?> deletedAtUtcMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EventsCompanion(
                id: id,
                title: title,
                note: note,
                color: color,
                calendarType: calendarType,
                allDay: allDay,
                solarDateKey: solarDateKey,
                lunarYear: lunarYear,
                lunarMonth: lunarMonth,
                lunarDay: lunarDay,
                lunarIsLeapMonth: lunarIsLeapMonth,
                recurrenceFrequency: recurrenceFrequency,
                createdAtUtcMillis: createdAtUtcMillis,
                updatedAtUtcMillis: updatedAtUtcMillis,
                deletedAtUtcMillis: deletedAtUtcMillis,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String?> note = const Value.absent(),
                Value<String?> color = const Value.absent(),
                required String calendarType,
                required bool allDay,
                Value<int?> solarDateKey = const Value.absent(),
                Value<int?> lunarYear = const Value.absent(),
                Value<int?> lunarMonth = const Value.absent(),
                Value<int?> lunarDay = const Value.absent(),
                Value<bool?> lunarIsLeapMonth = const Value.absent(),
                required String recurrenceFrequency,
                required int createdAtUtcMillis,
                required int updatedAtUtcMillis,
                Value<int?> deletedAtUtcMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EventsCompanion.insert(
                id: id,
                title: title,
                note: note,
                color: color,
                calendarType: calendarType,
                allDay: allDay,
                solarDateKey: solarDateKey,
                lunarYear: lunarYear,
                lunarMonth: lunarMonth,
                lunarDay: lunarDay,
                lunarIsLeapMonth: lunarIsLeapMonth,
                recurrenceFrequency: recurrenceFrequency,
                createdAtUtcMillis: createdAtUtcMillis,
                updatedAtUtcMillis: updatedAtUtcMillis,
                deletedAtUtcMillis: deletedAtUtcMillis,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EventsTableProcessedTableManager =
    ProcessedTableManager<
      _$TCalDatabase,
      $EventsTable,
      Event,
      $$EventsTableFilterComposer,
      $$EventsTableOrderingComposer,
      $$EventsTableAnnotationComposer,
      $$EventsTableCreateCompanionBuilder,
      $$EventsTableUpdateCompanionBuilder,
      (Event, BaseReferences<_$TCalDatabase, $EventsTable, Event>),
      Event,
      PrefetchHooks Function()
    >;
typedef $$NotificationReconcileOutboxTableCreateCompanionBuilder =
    NotificationReconcileOutboxCompanion Function({
      required String id,
      required String reason,
      required int requestedAtUtcMillis,
      Value<int> rowid,
    });
typedef $$NotificationReconcileOutboxTableUpdateCompanionBuilder =
    NotificationReconcileOutboxCompanion Function({
      Value<String> id,
      Value<String> reason,
      Value<int> requestedAtUtcMillis,
      Value<int> rowid,
    });

class $$NotificationReconcileOutboxTableFilterComposer
    extends Composer<_$TCalDatabase, $NotificationReconcileOutboxTable> {
  $$NotificationReconcileOutboxTableFilterComposer({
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

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get requestedAtUtcMillis => $composableBuilder(
    column: $table.requestedAtUtcMillis,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NotificationReconcileOutboxTableOrderingComposer
    extends Composer<_$TCalDatabase, $NotificationReconcileOutboxTable> {
  $$NotificationReconcileOutboxTableOrderingComposer({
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

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get requestedAtUtcMillis => $composableBuilder(
    column: $table.requestedAtUtcMillis,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotificationReconcileOutboxTableAnnotationComposer
    extends Composer<_$TCalDatabase, $NotificationReconcileOutboxTable> {
  $$NotificationReconcileOutboxTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<int> get requestedAtUtcMillis => $composableBuilder(
    column: $table.requestedAtUtcMillis,
    builder: (column) => column,
  );
}

class $$NotificationReconcileOutboxTableTableManager
    extends
        RootTableManager<
          _$TCalDatabase,
          $NotificationReconcileOutboxTable,
          NotificationReconcileOutboxData,
          $$NotificationReconcileOutboxTableFilterComposer,
          $$NotificationReconcileOutboxTableOrderingComposer,
          $$NotificationReconcileOutboxTableAnnotationComposer,
          $$NotificationReconcileOutboxTableCreateCompanionBuilder,
          $$NotificationReconcileOutboxTableUpdateCompanionBuilder,
          (
            NotificationReconcileOutboxData,
            BaseReferences<
              _$TCalDatabase,
              $NotificationReconcileOutboxTable,
              NotificationReconcileOutboxData
            >,
          ),
          NotificationReconcileOutboxData,
          PrefetchHooks Function()
        > {
  $$NotificationReconcileOutboxTableTableManager(
    _$TCalDatabase db,
    $NotificationReconcileOutboxTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotificationReconcileOutboxTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$NotificationReconcileOutboxTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$NotificationReconcileOutboxTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<int> requestedAtUtcMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotificationReconcileOutboxCompanion(
                id: id,
                reason: reason,
                requestedAtUtcMillis: requestedAtUtcMillis,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String reason,
                required int requestedAtUtcMillis,
                Value<int> rowid = const Value.absent(),
              }) => NotificationReconcileOutboxCompanion.insert(
                id: id,
                reason: reason,
                requestedAtUtcMillis: requestedAtUtcMillis,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NotificationReconcileOutboxTableProcessedTableManager =
    ProcessedTableManager<
      _$TCalDatabase,
      $NotificationReconcileOutboxTable,
      NotificationReconcileOutboxData,
      $$NotificationReconcileOutboxTableFilterComposer,
      $$NotificationReconcileOutboxTableOrderingComposer,
      $$NotificationReconcileOutboxTableAnnotationComposer,
      $$NotificationReconcileOutboxTableCreateCompanionBuilder,
      $$NotificationReconcileOutboxTableUpdateCompanionBuilder,
      (
        NotificationReconcileOutboxData,
        BaseReferences<
          _$TCalDatabase,
          $NotificationReconcileOutboxTable,
          NotificationReconcileOutboxData
        >,
      ),
      NotificationReconcileOutboxData,
      PrefetchHooks Function()
    >;

class $TCalDatabaseManager {
  final _$TCalDatabase _db;
  $TCalDatabaseManager(this._db);
  $$EventsTableTableManager get events =>
      $$EventsTableTableManager(_db, _db.events);
  $$NotificationReconcileOutboxTableTableManager
  get notificationReconcileOutbox =>
      $$NotificationReconcileOutboxTableTableManager(
        _db,
        _db.notificationReconcileOutbox,
      );
}
