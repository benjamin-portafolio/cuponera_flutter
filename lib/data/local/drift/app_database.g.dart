// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LocalInstallationsTable extends LocalInstallations
    with TableInfo<$LocalInstallationsTable, LocalInstallation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalInstallationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    check: () => id.equals('local'),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _operatorIdMeta = const VerificationMeta(
    'operatorId',
  );
  @override
  late final GeneratedColumn<String> operatorId = GeneratedColumn<String>(
    'operator_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, deviceId, operatorId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_installations';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalInstallation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('operator_id')) {
      context.handle(
        _operatorIdMeta,
        operatorId.isAcceptableOrUnknown(data['operator_id']!, _operatorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_operatorIdMeta);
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
  LocalInstallation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalInstallation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      operatorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operator_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LocalInstallationsTable createAlias(String alias) {
    return $LocalInstallationsTable(attachedDatabase, alias);
  }
}

class LocalInstallation extends DataClass
    implements Insertable<LocalInstallation> {
  final String id;
  final String deviceId;
  final String operatorId;
  final int createdAt;
  const LocalInstallation({
    required this.id,
    required this.deviceId,
    required this.operatorId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['device_id'] = Variable<String>(deviceId);
    map['operator_id'] = Variable<String>(operatorId);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  LocalInstallationsCompanion toCompanion(bool nullToAbsent) {
    return LocalInstallationsCompanion(
      id: Value(id),
      deviceId: Value(deviceId),
      operatorId: Value(operatorId),
      createdAt: Value(createdAt),
    );
  }

  factory LocalInstallation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalInstallation(
      id: serializer.fromJson<String>(json['id']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      operatorId: serializer.fromJson<String>(json['operatorId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'deviceId': serializer.toJson<String>(deviceId),
      'operatorId': serializer.toJson<String>(operatorId),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  LocalInstallation copyWith({
    String? id,
    String? deviceId,
    String? operatorId,
    int? createdAt,
  }) => LocalInstallation(
    id: id ?? this.id,
    deviceId: deviceId ?? this.deviceId,
    operatorId: operatorId ?? this.operatorId,
    createdAt: createdAt ?? this.createdAt,
  );
  LocalInstallation copyWithCompanion(LocalInstallationsCompanion data) {
    return LocalInstallation(
      id: data.id.present ? data.id.value : this.id,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      operatorId: data.operatorId.present
          ? data.operatorId.value
          : this.operatorId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalInstallation(')
          ..write('id: $id, ')
          ..write('deviceId: $deviceId, ')
          ..write('operatorId: $operatorId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, deviceId, operatorId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalInstallation &&
          other.id == this.id &&
          other.deviceId == this.deviceId &&
          other.operatorId == this.operatorId &&
          other.createdAt == this.createdAt);
}

class LocalInstallationsCompanion extends UpdateCompanion<LocalInstallation> {
  final Value<String> id;
  final Value<String> deviceId;
  final Value<String> operatorId;
  final Value<int> createdAt;
  final Value<int> rowid;
  const LocalInstallationsCompanion({
    this.id = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.operatorId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalInstallationsCompanion.insert({
    required String id,
    required String deviceId,
    required String operatorId,
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       deviceId = Value(deviceId),
       operatorId = Value(operatorId),
       createdAt = Value(createdAt);
  static Insertable<LocalInstallation> custom({
    Expression<String>? id,
    Expression<String>? deviceId,
    Expression<String>? operatorId,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deviceId != null) 'device_id': deviceId,
      if (operatorId != null) 'operator_id': operatorId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalInstallationsCompanion copyWith({
    Value<String>? id,
    Value<String>? deviceId,
    Value<String>? operatorId,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return LocalInstallationsCompanion(
      id: id ?? this.id,
      deviceId: deviceId ?? this.deviceId,
      operatorId: operatorId ?? this.operatorId,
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
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (operatorId.present) {
      map['operator_id'] = Variable<String>(operatorId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalInstallationsCompanion(')
          ..write('id: $id, ')
          ..write('deviceId: $deviceId, ')
          ..write('operatorId: $operatorId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EventsTable extends Events with TableInfo<$EventsTable, Event> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aggregateTypeMeta = const VerificationMeta(
    'aggregateType',
  );
  @override
  late final GeneratedColumn<String> aggregateType = GeneratedColumn<String>(
    'aggregate_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aggregateIdMeta = const VerificationMeta(
    'aggregateId',
  );
  @override
  late final GeneratedColumn<String> aggregateId = GeneratedColumn<String>(
    'aggregate_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadVersionMeta = const VerificationMeta(
    'payloadVersion',
  );
  @override
  late final GeneratedColumn<int> payloadVersion = GeneratedColumn<int>(
    'payload_version',
    aliasedName,
    false,
    check: () => ComparableExpr(payloadVersion).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES local_installations (device_id)',
    ),
  );
  static const VerificationMeta _operatorIdMeta = const VerificationMeta(
    'operatorId',
  );
  @override
  late final GeneratedColumn<String> operatorId = GeneratedColumn<String>(
    'operator_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localSequenceMeta = const VerificationMeta(
    'localSequence',
  );
  @override
  late final GeneratedColumn<int> localSequence = GeneratedColumn<int>(
    'local_sequence',
    aliasedName,
    false,
    check: () => ComparableExpr(localSequence).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtLocalMeta = const VerificationMeta(
    'createdAtLocal',
  );
  @override
  late final GeneratedColumn<int> createdAtLocal = GeneratedColumn<int>(
    'created_at_local',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseVersionMeta = const VerificationMeta(
    'baseVersion',
  );
  @override
  late final GeneratedColumn<int> baseVersion = GeneratedColumn<int>(
    'base_version',
    aliasedName,
    false,
    check: () => ComparableExpr(baseVersion).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _applicationStatusMeta = const VerificationMeta(
    'applicationStatus',
  );
  @override
  late final GeneratedColumn<String> applicationStatus =
      GeneratedColumn<String>(
        'application_status',
        aliasedName,
        false,
        check: () => applicationStatus.isIn(['applying', 'applied']),
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _deliveryStatusMeta = const VerificationMeta(
    'deliveryStatus',
  );
  @override
  late final GeneratedColumn<String> deliveryStatus = GeneratedColumn<String>(
    'delivery_status',
    aliasedName,
    false,
    check: () => deliveryStatus.equals('not_required'),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    eventId,
    aggregateType,
    aggregateId,
    eventType,
    payloadVersion,
    payloadJson,
    deviceId,
    operatorId,
    localSequence,
    createdAtLocal,
    baseVersion,
    applicationStatus,
    deliveryStatus,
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
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('aggregate_type')) {
      context.handle(
        _aggregateTypeMeta,
        aggregateType.isAcceptableOrUnknown(
          data['aggregate_type']!,
          _aggregateTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_aggregateTypeMeta);
    }
    if (data.containsKey('aggregate_id')) {
      context.handle(
        _aggregateIdMeta,
        aggregateId.isAcceptableOrUnknown(
          data['aggregate_id']!,
          _aggregateIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_aggregateIdMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('payload_version')) {
      context.handle(
        _payloadVersionMeta,
        payloadVersion.isAcceptableOrUnknown(
          data['payload_version']!,
          _payloadVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadVersionMeta);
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
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('operator_id')) {
      context.handle(
        _operatorIdMeta,
        operatorId.isAcceptableOrUnknown(data['operator_id']!, _operatorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_operatorIdMeta);
    }
    if (data.containsKey('local_sequence')) {
      context.handle(
        _localSequenceMeta,
        localSequence.isAcceptableOrUnknown(
          data['local_sequence']!,
          _localSequenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localSequenceMeta);
    }
    if (data.containsKey('created_at_local')) {
      context.handle(
        _createdAtLocalMeta,
        createdAtLocal.isAcceptableOrUnknown(
          data['created_at_local']!,
          _createdAtLocalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtLocalMeta);
    }
    if (data.containsKey('base_version')) {
      context.handle(
        _baseVersionMeta,
        baseVersion.isAcceptableOrUnknown(
          data['base_version']!,
          _baseVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_baseVersionMeta);
    }
    if (data.containsKey('application_status')) {
      context.handle(
        _applicationStatusMeta,
        applicationStatus.isAcceptableOrUnknown(
          data['application_status']!,
          _applicationStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_applicationStatusMeta);
    }
    if (data.containsKey('delivery_status')) {
      context.handle(
        _deliveryStatusMeta,
        deliveryStatus.isAcceptableOrUnknown(
          data['delivery_status']!,
          _deliveryStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_deliveryStatusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {eventId};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {deviceId, localSequence},
  ];
  @override
  Event map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Event(
      eventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_id'],
      )!,
      aggregateType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aggregate_type'],
      )!,
      aggregateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aggregate_id'],
      )!,
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      payloadVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payload_version'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      operatorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operator_id'],
      )!,
      localSequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}local_sequence'],
      )!,
      createdAtLocal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_local'],
      )!,
      baseVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_version'],
      )!,
      applicationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}application_status'],
      )!,
      deliveryStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivery_status'],
      )!,
    );
  }

  @override
  $EventsTable createAlias(String alias) {
    return $EventsTable(attachedDatabase, alias);
  }
}

class Event extends DataClass implements Insertable<Event> {
  final String eventId;
  final String aggregateType;
  final String aggregateId;
  final String eventType;
  final int payloadVersion;
  final String payloadJson;
  final String deviceId;
  final String operatorId;
  final int localSequence;
  final int createdAtLocal;
  final int baseVersion;
  final String applicationStatus;
  final String deliveryStatus;
  const Event({
    required this.eventId,
    required this.aggregateType,
    required this.aggregateId,
    required this.eventType,
    required this.payloadVersion,
    required this.payloadJson,
    required this.deviceId,
    required this.operatorId,
    required this.localSequence,
    required this.createdAtLocal,
    required this.baseVersion,
    required this.applicationStatus,
    required this.deliveryStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['event_id'] = Variable<String>(eventId);
    map['aggregate_type'] = Variable<String>(aggregateType);
    map['aggregate_id'] = Variable<String>(aggregateId);
    map['event_type'] = Variable<String>(eventType);
    map['payload_version'] = Variable<int>(payloadVersion);
    map['payload_json'] = Variable<String>(payloadJson);
    map['device_id'] = Variable<String>(deviceId);
    map['operator_id'] = Variable<String>(operatorId);
    map['local_sequence'] = Variable<int>(localSequence);
    map['created_at_local'] = Variable<int>(createdAtLocal);
    map['base_version'] = Variable<int>(baseVersion);
    map['application_status'] = Variable<String>(applicationStatus);
    map['delivery_status'] = Variable<String>(deliveryStatus);
    return map;
  }

  EventsCompanion toCompanion(bool nullToAbsent) {
    return EventsCompanion(
      eventId: Value(eventId),
      aggregateType: Value(aggregateType),
      aggregateId: Value(aggregateId),
      eventType: Value(eventType),
      payloadVersion: Value(payloadVersion),
      payloadJson: Value(payloadJson),
      deviceId: Value(deviceId),
      operatorId: Value(operatorId),
      localSequence: Value(localSequence),
      createdAtLocal: Value(createdAtLocal),
      baseVersion: Value(baseVersion),
      applicationStatus: Value(applicationStatus),
      deliveryStatus: Value(deliveryStatus),
    );
  }

  factory Event.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Event(
      eventId: serializer.fromJson<String>(json['eventId']),
      aggregateType: serializer.fromJson<String>(json['aggregateType']),
      aggregateId: serializer.fromJson<String>(json['aggregateId']),
      eventType: serializer.fromJson<String>(json['eventType']),
      payloadVersion: serializer.fromJson<int>(json['payloadVersion']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      operatorId: serializer.fromJson<String>(json['operatorId']),
      localSequence: serializer.fromJson<int>(json['localSequence']),
      createdAtLocal: serializer.fromJson<int>(json['createdAtLocal']),
      baseVersion: serializer.fromJson<int>(json['baseVersion']),
      applicationStatus: serializer.fromJson<String>(json['applicationStatus']),
      deliveryStatus: serializer.fromJson<String>(json['deliveryStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'eventId': serializer.toJson<String>(eventId),
      'aggregateType': serializer.toJson<String>(aggregateType),
      'aggregateId': serializer.toJson<String>(aggregateId),
      'eventType': serializer.toJson<String>(eventType),
      'payloadVersion': serializer.toJson<int>(payloadVersion),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'deviceId': serializer.toJson<String>(deviceId),
      'operatorId': serializer.toJson<String>(operatorId),
      'localSequence': serializer.toJson<int>(localSequence),
      'createdAtLocal': serializer.toJson<int>(createdAtLocal),
      'baseVersion': serializer.toJson<int>(baseVersion),
      'applicationStatus': serializer.toJson<String>(applicationStatus),
      'deliveryStatus': serializer.toJson<String>(deliveryStatus),
    };
  }

  Event copyWith({
    String? eventId,
    String? aggregateType,
    String? aggregateId,
    String? eventType,
    int? payloadVersion,
    String? payloadJson,
    String? deviceId,
    String? operatorId,
    int? localSequence,
    int? createdAtLocal,
    int? baseVersion,
    String? applicationStatus,
    String? deliveryStatus,
  }) => Event(
    eventId: eventId ?? this.eventId,
    aggregateType: aggregateType ?? this.aggregateType,
    aggregateId: aggregateId ?? this.aggregateId,
    eventType: eventType ?? this.eventType,
    payloadVersion: payloadVersion ?? this.payloadVersion,
    payloadJson: payloadJson ?? this.payloadJson,
    deviceId: deviceId ?? this.deviceId,
    operatorId: operatorId ?? this.operatorId,
    localSequence: localSequence ?? this.localSequence,
    createdAtLocal: createdAtLocal ?? this.createdAtLocal,
    baseVersion: baseVersion ?? this.baseVersion,
    applicationStatus: applicationStatus ?? this.applicationStatus,
    deliveryStatus: deliveryStatus ?? this.deliveryStatus,
  );
  Event copyWithCompanion(EventsCompanion data) {
    return Event(
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      aggregateType: data.aggregateType.present
          ? data.aggregateType.value
          : this.aggregateType,
      aggregateId: data.aggregateId.present
          ? data.aggregateId.value
          : this.aggregateId,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      payloadVersion: data.payloadVersion.present
          ? data.payloadVersion.value
          : this.payloadVersion,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      operatorId: data.operatorId.present
          ? data.operatorId.value
          : this.operatorId,
      localSequence: data.localSequence.present
          ? data.localSequence.value
          : this.localSequence,
      createdAtLocal: data.createdAtLocal.present
          ? data.createdAtLocal.value
          : this.createdAtLocal,
      baseVersion: data.baseVersion.present
          ? data.baseVersion.value
          : this.baseVersion,
      applicationStatus: data.applicationStatus.present
          ? data.applicationStatus.value
          : this.applicationStatus,
      deliveryStatus: data.deliveryStatus.present
          ? data.deliveryStatus.value
          : this.deliveryStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Event(')
          ..write('eventId: $eventId, ')
          ..write('aggregateType: $aggregateType, ')
          ..write('aggregateId: $aggregateId, ')
          ..write('eventType: $eventType, ')
          ..write('payloadVersion: $payloadVersion, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('deviceId: $deviceId, ')
          ..write('operatorId: $operatorId, ')
          ..write('localSequence: $localSequence, ')
          ..write('createdAtLocal: $createdAtLocal, ')
          ..write('baseVersion: $baseVersion, ')
          ..write('applicationStatus: $applicationStatus, ')
          ..write('deliveryStatus: $deliveryStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    eventId,
    aggregateType,
    aggregateId,
    eventType,
    payloadVersion,
    payloadJson,
    deviceId,
    operatorId,
    localSequence,
    createdAtLocal,
    baseVersion,
    applicationStatus,
    deliveryStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Event &&
          other.eventId == this.eventId &&
          other.aggregateType == this.aggregateType &&
          other.aggregateId == this.aggregateId &&
          other.eventType == this.eventType &&
          other.payloadVersion == this.payloadVersion &&
          other.payloadJson == this.payloadJson &&
          other.deviceId == this.deviceId &&
          other.operatorId == this.operatorId &&
          other.localSequence == this.localSequence &&
          other.createdAtLocal == this.createdAtLocal &&
          other.baseVersion == this.baseVersion &&
          other.applicationStatus == this.applicationStatus &&
          other.deliveryStatus == this.deliveryStatus);
}

class EventsCompanion extends UpdateCompanion<Event> {
  final Value<String> eventId;
  final Value<String> aggregateType;
  final Value<String> aggregateId;
  final Value<String> eventType;
  final Value<int> payloadVersion;
  final Value<String> payloadJson;
  final Value<String> deviceId;
  final Value<String> operatorId;
  final Value<int> localSequence;
  final Value<int> createdAtLocal;
  final Value<int> baseVersion;
  final Value<String> applicationStatus;
  final Value<String> deliveryStatus;
  final Value<int> rowid;
  const EventsCompanion({
    this.eventId = const Value.absent(),
    this.aggregateType = const Value.absent(),
    this.aggregateId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.payloadVersion = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.operatorId = const Value.absent(),
    this.localSequence = const Value.absent(),
    this.createdAtLocal = const Value.absent(),
    this.baseVersion = const Value.absent(),
    this.applicationStatus = const Value.absent(),
    this.deliveryStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EventsCompanion.insert({
    required String eventId,
    required String aggregateType,
    required String aggregateId,
    required String eventType,
    required int payloadVersion,
    required String payloadJson,
    required String deviceId,
    required String operatorId,
    required int localSequence,
    required int createdAtLocal,
    required int baseVersion,
    required String applicationStatus,
    required String deliveryStatus,
    this.rowid = const Value.absent(),
  }) : eventId = Value(eventId),
       aggregateType = Value(aggregateType),
       aggregateId = Value(aggregateId),
       eventType = Value(eventType),
       payloadVersion = Value(payloadVersion),
       payloadJson = Value(payloadJson),
       deviceId = Value(deviceId),
       operatorId = Value(operatorId),
       localSequence = Value(localSequence),
       createdAtLocal = Value(createdAtLocal),
       baseVersion = Value(baseVersion),
       applicationStatus = Value(applicationStatus),
       deliveryStatus = Value(deliveryStatus);
  static Insertable<Event> custom({
    Expression<String>? eventId,
    Expression<String>? aggregateType,
    Expression<String>? aggregateId,
    Expression<String>? eventType,
    Expression<int>? payloadVersion,
    Expression<String>? payloadJson,
    Expression<String>? deviceId,
    Expression<String>? operatorId,
    Expression<int>? localSequence,
    Expression<int>? createdAtLocal,
    Expression<int>? baseVersion,
    Expression<String>? applicationStatus,
    Expression<String>? deliveryStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (eventId != null) 'event_id': eventId,
      if (aggregateType != null) 'aggregate_type': aggregateType,
      if (aggregateId != null) 'aggregate_id': aggregateId,
      if (eventType != null) 'event_type': eventType,
      if (payloadVersion != null) 'payload_version': payloadVersion,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (deviceId != null) 'device_id': deviceId,
      if (operatorId != null) 'operator_id': operatorId,
      if (localSequence != null) 'local_sequence': localSequence,
      if (createdAtLocal != null) 'created_at_local': createdAtLocal,
      if (baseVersion != null) 'base_version': baseVersion,
      if (applicationStatus != null) 'application_status': applicationStatus,
      if (deliveryStatus != null) 'delivery_status': deliveryStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EventsCompanion copyWith({
    Value<String>? eventId,
    Value<String>? aggregateType,
    Value<String>? aggregateId,
    Value<String>? eventType,
    Value<int>? payloadVersion,
    Value<String>? payloadJson,
    Value<String>? deviceId,
    Value<String>? operatorId,
    Value<int>? localSequence,
    Value<int>? createdAtLocal,
    Value<int>? baseVersion,
    Value<String>? applicationStatus,
    Value<String>? deliveryStatus,
    Value<int>? rowid,
  }) {
    return EventsCompanion(
      eventId: eventId ?? this.eventId,
      aggregateType: aggregateType ?? this.aggregateType,
      aggregateId: aggregateId ?? this.aggregateId,
      eventType: eventType ?? this.eventType,
      payloadVersion: payloadVersion ?? this.payloadVersion,
      payloadJson: payloadJson ?? this.payloadJson,
      deviceId: deviceId ?? this.deviceId,
      operatorId: operatorId ?? this.operatorId,
      localSequence: localSequence ?? this.localSequence,
      createdAtLocal: createdAtLocal ?? this.createdAtLocal,
      baseVersion: baseVersion ?? this.baseVersion,
      applicationStatus: applicationStatus ?? this.applicationStatus,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (aggregateType.present) {
      map['aggregate_type'] = Variable<String>(aggregateType.value);
    }
    if (aggregateId.present) {
      map['aggregate_id'] = Variable<String>(aggregateId.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (payloadVersion.present) {
      map['payload_version'] = Variable<int>(payloadVersion.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (operatorId.present) {
      map['operator_id'] = Variable<String>(operatorId.value);
    }
    if (localSequence.present) {
      map['local_sequence'] = Variable<int>(localSequence.value);
    }
    if (createdAtLocal.present) {
      map['created_at_local'] = Variable<int>(createdAtLocal.value);
    }
    if (baseVersion.present) {
      map['base_version'] = Variable<int>(baseVersion.value);
    }
    if (applicationStatus.present) {
      map['application_status'] = Variable<String>(applicationStatus.value);
    }
    if (deliveryStatus.present) {
      map['delivery_status'] = Variable<String>(deliveryStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventsCompanion(')
          ..write('eventId: $eventId, ')
          ..write('aggregateType: $aggregateType, ')
          ..write('aggregateId: $aggregateId, ')
          ..write('eventType: $eventType, ')
          ..write('payloadVersion: $payloadVersion, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('deviceId: $deviceId, ')
          ..write('operatorId: $operatorId, ')
          ..write('localSequence: $localSequence, ')
          ..write('createdAtLocal: $createdAtLocal, ')
          ..write('baseVersion: $baseVersion, ')
          ..write('applicationStatus: $applicationStatus, ')
          ..write('deliveryStatus: $deliveryStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DistributorsTable extends Distributors
    with TableInfo<$DistributorsTable, Distributor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DistributorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    check: () => ComparableExpr(
      StringExpressionOperators(name).trim().length,
    ).isBiggerThanValue(0),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contactNameMeta = const VerificationMeta(
    'contactName',
  );
  @override
  late final GeneratedColumn<String> contactName = GeneratedColumn<String>(
    'contact_name',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    check: () => ComparableExpr(version).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdEventIdMeta = const VerificationMeta(
    'createdEventId',
  );
  @override
  late final GeneratedColumn<String> createdEventId = GeneratedColumn<String>(
    'created_event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES events (event_id)',
    ),
  );
  static const VerificationMeta _lastEventIdMeta = const VerificationMeta(
    'lastEventId',
  );
  @override
  late final GeneratedColumn<String> lastEventId = GeneratedColumn<String>(
    'last_event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES events (event_id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    address,
    phone,
    contactName,
    notes,
    active,
    version,
    createdAt,
    updatedAt,
    createdEventId,
    lastEventId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'distributors';
  @override
  VerificationContext validateIntegrity(
    Insertable<Distributor> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('contact_name')) {
      context.handle(
        _contactNameMeta,
        contactName.isAcceptableOrUnknown(
          data['contact_name']!,
          _contactNameMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    } else if (isInserting) {
      context.missing(_activeMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('created_event_id')) {
      context.handle(
        _createdEventIdMeta,
        createdEventId.isAcceptableOrUnknown(
          data['created_event_id']!,
          _createdEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdEventIdMeta);
    }
    if (data.containsKey('last_event_id')) {
      context.handle(
        _lastEventIdMeta,
        lastEventId.isAcceptableOrUnknown(
          data['last_event_id']!,
          _lastEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastEventIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Distributor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Distributor(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      contactName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_name'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      createdEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_event_id'],
      )!,
      lastEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_event_id'],
      )!,
    );
  }

  @override
  $DistributorsTable createAlias(String alias) {
    return $DistributorsTable(attachedDatabase, alias);
  }
}

class Distributor extends DataClass implements Insertable<Distributor> {
  final String id;
  final String name;
  final String? address;
  final String? phone;
  final String? contactName;
  final String? notes;
  final bool active;
  final int version;
  final int createdAt;
  final int updatedAt;
  final String createdEventId;
  final String lastEventId;
  const Distributor({
    required this.id,
    required this.name,
    this.address,
    this.phone,
    this.contactName,
    this.notes,
    required this.active,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    required this.createdEventId,
    required this.lastEventId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || contactName != null) {
      map['contact_name'] = Variable<String>(contactName);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['active'] = Variable<bool>(active);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['created_event_id'] = Variable<String>(createdEventId);
    map['last_event_id'] = Variable<String>(lastEventId);
    return map;
  }

  DistributorsCompanion toCompanion(bool nullToAbsent) {
    return DistributorsCompanion(
      id: Value(id),
      name: Value(name),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      contactName: contactName == null && nullToAbsent
          ? const Value.absent()
          : Value(contactName),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      active: Value(active),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdEventId: Value(createdEventId),
      lastEventId: Value(lastEventId),
    );
  }

  factory Distributor.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Distributor(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      address: serializer.fromJson<String?>(json['address']),
      phone: serializer.fromJson<String?>(json['phone']),
      contactName: serializer.fromJson<String?>(json['contactName']),
      notes: serializer.fromJson<String?>(json['notes']),
      active: serializer.fromJson<bool>(json['active']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      createdEventId: serializer.fromJson<String>(json['createdEventId']),
      lastEventId: serializer.fromJson<String>(json['lastEventId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'address': serializer.toJson<String?>(address),
      'phone': serializer.toJson<String?>(phone),
      'contactName': serializer.toJson<String?>(contactName),
      'notes': serializer.toJson<String?>(notes),
      'active': serializer.toJson<bool>(active),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'createdEventId': serializer.toJson<String>(createdEventId),
      'lastEventId': serializer.toJson<String>(lastEventId),
    };
  }

  Distributor copyWith({
    String? id,
    String? name,
    Value<String?> address = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<String?> contactName = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? active,
    int? version,
    int? createdAt,
    int? updatedAt,
    String? createdEventId,
    String? lastEventId,
  }) => Distributor(
    id: id ?? this.id,
    name: name ?? this.name,
    address: address.present ? address.value : this.address,
    phone: phone.present ? phone.value : this.phone,
    contactName: contactName.present ? contactName.value : this.contactName,
    notes: notes.present ? notes.value : this.notes,
    active: active ?? this.active,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    createdEventId: createdEventId ?? this.createdEventId,
    lastEventId: lastEventId ?? this.lastEventId,
  );
  Distributor copyWithCompanion(DistributorsCompanion data) {
    return Distributor(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      address: data.address.present ? data.address.value : this.address,
      phone: data.phone.present ? data.phone.value : this.phone,
      contactName: data.contactName.present
          ? data.contactName.value
          : this.contactName,
      notes: data.notes.present ? data.notes.value : this.notes,
      active: data.active.present ? data.active.value : this.active,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdEventId: data.createdEventId.present
          ? data.createdEventId.value
          : this.createdEventId,
      lastEventId: data.lastEventId.present
          ? data.lastEventId.value
          : this.lastEventId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Distributor(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('phone: $phone, ')
          ..write('contactName: $contactName, ')
          ..write('notes: $notes, ')
          ..write('active: $active, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdEventId: $createdEventId, ')
          ..write('lastEventId: $lastEventId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    address,
    phone,
    contactName,
    notes,
    active,
    version,
    createdAt,
    updatedAt,
    createdEventId,
    lastEventId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Distributor &&
          other.id == this.id &&
          other.name == this.name &&
          other.address == this.address &&
          other.phone == this.phone &&
          other.contactName == this.contactName &&
          other.notes == this.notes &&
          other.active == this.active &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdEventId == this.createdEventId &&
          other.lastEventId == this.lastEventId);
}

class DistributorsCompanion extends UpdateCompanion<Distributor> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> address;
  final Value<String?> phone;
  final Value<String?> contactName;
  final Value<String?> notes;
  final Value<bool> active;
  final Value<int> version;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> createdEventId;
  final Value<String> lastEventId;
  final Value<int> rowid;
  const DistributorsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.address = const Value.absent(),
    this.phone = const Value.absent(),
    this.contactName = const Value.absent(),
    this.notes = const Value.absent(),
    this.active = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdEventId = const Value.absent(),
    this.lastEventId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DistributorsCompanion.insert({
    required String id,
    required String name,
    this.address = const Value.absent(),
    this.phone = const Value.absent(),
    this.contactName = const Value.absent(),
    this.notes = const Value.absent(),
    required bool active,
    required int version,
    required int createdAt,
    required int updatedAt,
    required String createdEventId,
    required String lastEventId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       active = Value(active),
       version = Value(version),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       createdEventId = Value(createdEventId),
       lastEventId = Value(lastEventId);
  static Insertable<Distributor> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? address,
    Expression<String>? phone,
    Expression<String>? contactName,
    Expression<String>? notes,
    Expression<bool>? active,
    Expression<int>? version,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? createdEventId,
    Expression<String>? lastEventId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (address != null) 'address': address,
      if (phone != null) 'phone': phone,
      if (contactName != null) 'contact_name': contactName,
      if (notes != null) 'notes': notes,
      if (active != null) 'active': active,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdEventId != null) 'created_event_id': createdEventId,
      if (lastEventId != null) 'last_event_id': lastEventId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DistributorsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? address,
    Value<String?>? phone,
    Value<String?>? contactName,
    Value<String?>? notes,
    Value<bool>? active,
    Value<int>? version,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? createdEventId,
    Value<String>? lastEventId,
    Value<int>? rowid,
  }) {
    return DistributorsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      contactName: contactName ?? this.contactName,
      notes: notes ?? this.notes,
      active: active ?? this.active,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdEventId: createdEventId ?? this.createdEventId,
      lastEventId: lastEventId ?? this.lastEventId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (contactName.present) {
      map['contact_name'] = Variable<String>(contactName.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (createdEventId.present) {
      map['created_event_id'] = Variable<String>(createdEventId.value);
    }
    if (lastEventId.present) {
      map['last_event_id'] = Variable<String>(lastEventId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DistributorsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('phone: $phone, ')
          ..write('contactName: $contactName, ')
          ..write('notes: $notes, ')
          ..write('active: $active, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdEventId: $createdEventId, ')
          ..write('lastEventId: $lastEventId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BenefitsTable extends Benefits with TableInfo<$BenefitsTable, Benefit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BenefitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _benefitIdMeta = const VerificationMeta(
    'benefitId',
  );
  @override
  late final GeneratedColumn<String> benefitId = GeneratedColumn<String>(
    'benefit_id',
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
    check: () => ComparableExpr(
      StringExpressionOperators(name).trim().length,
    ).isBiggerThanValue(0),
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    check: () => ComparableExpr(version).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdEventIdMeta = const VerificationMeta(
    'createdEventId',
  );
  @override
  late final GeneratedColumn<String> createdEventId = GeneratedColumn<String>(
    'created_event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES events (event_id)',
    ),
  );
  static const VerificationMeta _lastEventIdMeta = const VerificationMeta(
    'lastEventId',
  );
  @override
  late final GeneratedColumn<String> lastEventId = GeneratedColumn<String>(
    'last_event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES events (event_id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    benefitId,
    name,
    description,
    active,
    version,
    createdAt,
    updatedAt,
    createdEventId,
    lastEventId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'benefits';
  @override
  VerificationContext validateIntegrity(
    Insertable<Benefit> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('benefit_id')) {
      context.handle(
        _benefitIdMeta,
        benefitId.isAcceptableOrUnknown(data['benefit_id']!, _benefitIdMeta),
      );
    } else if (isInserting) {
      context.missing(_benefitIdMeta);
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
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    } else if (isInserting) {
      context.missing(_activeMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('created_event_id')) {
      context.handle(
        _createdEventIdMeta,
        createdEventId.isAcceptableOrUnknown(
          data['created_event_id']!,
          _createdEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdEventIdMeta);
    }
    if (data.containsKey('last_event_id')) {
      context.handle(
        _lastEventIdMeta,
        lastEventId.isAcceptableOrUnknown(
          data['last_event_id']!,
          _lastEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastEventIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {benefitId};
  @override
  Benefit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Benefit(
      benefitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}benefit_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      createdEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_event_id'],
      )!,
      lastEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_event_id'],
      )!,
    );
  }

  @override
  $BenefitsTable createAlias(String alias) {
    return $BenefitsTable(attachedDatabase, alias);
  }
}

class Benefit extends DataClass implements Insertable<Benefit> {
  final String benefitId;
  final String name;
  final String description;
  final bool active;
  final int version;
  final int createdAt;
  final int updatedAt;
  final String createdEventId;
  final String lastEventId;
  const Benefit({
    required this.benefitId,
    required this.name,
    required this.description,
    required this.active,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    required this.createdEventId,
    required this.lastEventId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['benefit_id'] = Variable<String>(benefitId);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['active'] = Variable<bool>(active);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['created_event_id'] = Variable<String>(createdEventId);
    map['last_event_id'] = Variable<String>(lastEventId);
    return map;
  }

  BenefitsCompanion toCompanion(bool nullToAbsent) {
    return BenefitsCompanion(
      benefitId: Value(benefitId),
      name: Value(name),
      description: Value(description),
      active: Value(active),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdEventId: Value(createdEventId),
      lastEventId: Value(lastEventId),
    );
  }

  factory Benefit.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Benefit(
      benefitId: serializer.fromJson<String>(json['benefitId']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      active: serializer.fromJson<bool>(json['active']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      createdEventId: serializer.fromJson<String>(json['createdEventId']),
      lastEventId: serializer.fromJson<String>(json['lastEventId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'benefitId': serializer.toJson<String>(benefitId),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'active': serializer.toJson<bool>(active),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'createdEventId': serializer.toJson<String>(createdEventId),
      'lastEventId': serializer.toJson<String>(lastEventId),
    };
  }

  Benefit copyWith({
    String? benefitId,
    String? name,
    String? description,
    bool? active,
    int? version,
    int? createdAt,
    int? updatedAt,
    String? createdEventId,
    String? lastEventId,
  }) => Benefit(
    benefitId: benefitId ?? this.benefitId,
    name: name ?? this.name,
    description: description ?? this.description,
    active: active ?? this.active,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    createdEventId: createdEventId ?? this.createdEventId,
    lastEventId: lastEventId ?? this.lastEventId,
  );
  Benefit copyWithCompanion(BenefitsCompanion data) {
    return Benefit(
      benefitId: data.benefitId.present ? data.benefitId.value : this.benefitId,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      active: data.active.present ? data.active.value : this.active,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdEventId: data.createdEventId.present
          ? data.createdEventId.value
          : this.createdEventId,
      lastEventId: data.lastEventId.present
          ? data.lastEventId.value
          : this.lastEventId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Benefit(')
          ..write('benefitId: $benefitId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('active: $active, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdEventId: $createdEventId, ')
          ..write('lastEventId: $lastEventId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    benefitId,
    name,
    description,
    active,
    version,
    createdAt,
    updatedAt,
    createdEventId,
    lastEventId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Benefit &&
          other.benefitId == this.benefitId &&
          other.name == this.name &&
          other.description == this.description &&
          other.active == this.active &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdEventId == this.createdEventId &&
          other.lastEventId == this.lastEventId);
}

class BenefitsCompanion extends UpdateCompanion<Benefit> {
  final Value<String> benefitId;
  final Value<String> name;
  final Value<String> description;
  final Value<bool> active;
  final Value<int> version;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> createdEventId;
  final Value<String> lastEventId;
  final Value<int> rowid;
  const BenefitsCompanion({
    this.benefitId = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.active = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdEventId = const Value.absent(),
    this.lastEventId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BenefitsCompanion.insert({
    required String benefitId,
    required String name,
    required String description,
    required bool active,
    required int version,
    required int createdAt,
    required int updatedAt,
    required String createdEventId,
    required String lastEventId,
    this.rowid = const Value.absent(),
  }) : benefitId = Value(benefitId),
       name = Value(name),
       description = Value(description),
       active = Value(active),
       version = Value(version),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       createdEventId = Value(createdEventId),
       lastEventId = Value(lastEventId);
  static Insertable<Benefit> custom({
    Expression<String>? benefitId,
    Expression<String>? name,
    Expression<String>? description,
    Expression<bool>? active,
    Expression<int>? version,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? createdEventId,
    Expression<String>? lastEventId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (benefitId != null) 'benefit_id': benefitId,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (active != null) 'active': active,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdEventId != null) 'created_event_id': createdEventId,
      if (lastEventId != null) 'last_event_id': lastEventId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BenefitsCompanion copyWith({
    Value<String>? benefitId,
    Value<String>? name,
    Value<String>? description,
    Value<bool>? active,
    Value<int>? version,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? createdEventId,
    Value<String>? lastEventId,
    Value<int>? rowid,
  }) {
    return BenefitsCompanion(
      benefitId: benefitId ?? this.benefitId,
      name: name ?? this.name,
      description: description ?? this.description,
      active: active ?? this.active,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdEventId: createdEventId ?? this.createdEventId,
      lastEventId: lastEventId ?? this.lastEventId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (benefitId.present) {
      map['benefit_id'] = Variable<String>(benefitId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (createdEventId.present) {
      map['created_event_id'] = Variable<String>(createdEventId.value);
    }
    if (lastEventId.present) {
      map['last_event_id'] = Variable<String>(lastEventId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BenefitsCompanion(')
          ..write('benefitId: $benefitId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('active: $active, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdEventId: $createdEventId, ')
          ..write('lastEventId: $lastEventId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CampaignsTable extends Campaigns
    with TableInfo<$CampaignsTable, Campaign> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CampaignsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _campaignIdMeta = const VerificationMeta(
    'campaignId',
  );
  @override
  late final GeneratedColumn<String> campaignId = GeneratedColumn<String>(
    'campaign_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _benefitIdMeta = const VerificationMeta(
    'benefitId',
  );
  @override
  late final GeneratedColumn<String> benefitId = GeneratedColumn<String>(
    'benefit_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES benefits (benefit_id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    check: () => ComparableExpr(
      StringExpressionOperators(name).trim().length,
    ).isBiggerThanValue(0),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _termsMeta = const VerificationMeta('terms');
  @override
  late final GeneratedColumn<String> terms = GeneratedColumn<String>(
    'terms',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    check: () => ComparableExpr(version).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdEventIdMeta = const VerificationMeta(
    'createdEventId',
  );
  @override
  late final GeneratedColumn<String> createdEventId = GeneratedColumn<String>(
    'created_event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES events (event_id)',
    ),
  );
  static const VerificationMeta _lastEventIdMeta = const VerificationMeta(
    'lastEventId',
  );
  @override
  late final GeneratedColumn<String> lastEventId = GeneratedColumn<String>(
    'last_event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES events (event_id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    campaignId,
    benefitId,
    name,
    terms,
    active,
    version,
    createdAt,
    updatedAt,
    createdEventId,
    lastEventId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'campaigns';
  @override
  VerificationContext validateIntegrity(
    Insertable<Campaign> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('campaign_id')) {
      context.handle(
        _campaignIdMeta,
        campaignId.isAcceptableOrUnknown(data['campaign_id']!, _campaignIdMeta),
      );
    } else if (isInserting) {
      context.missing(_campaignIdMeta);
    }
    if (data.containsKey('benefit_id')) {
      context.handle(
        _benefitIdMeta,
        benefitId.isAcceptableOrUnknown(data['benefit_id']!, _benefitIdMeta),
      );
    } else if (isInserting) {
      context.missing(_benefitIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('terms')) {
      context.handle(
        _termsMeta,
        terms.isAcceptableOrUnknown(data['terms']!, _termsMeta),
      );
    } else if (isInserting) {
      context.missing(_termsMeta);
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    } else if (isInserting) {
      context.missing(_activeMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('created_event_id')) {
      context.handle(
        _createdEventIdMeta,
        createdEventId.isAcceptableOrUnknown(
          data['created_event_id']!,
          _createdEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdEventIdMeta);
    }
    if (data.containsKey('last_event_id')) {
      context.handle(
        _lastEventIdMeta,
        lastEventId.isAcceptableOrUnknown(
          data['last_event_id']!,
          _lastEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastEventIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {campaignId};
  @override
  Campaign map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Campaign(
      campaignId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}campaign_id'],
      )!,
      benefitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}benefit_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      terms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}terms'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      createdEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_event_id'],
      )!,
      lastEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_event_id'],
      )!,
    );
  }

  @override
  $CampaignsTable createAlias(String alias) {
    return $CampaignsTable(attachedDatabase, alias);
  }
}

class Campaign extends DataClass implements Insertable<Campaign> {
  final String campaignId;
  final String benefitId;
  final String name;
  final String terms;
  final bool active;
  final int version;
  final int createdAt;
  final int updatedAt;
  final String createdEventId;
  final String lastEventId;
  const Campaign({
    required this.campaignId,
    required this.benefitId,
    required this.name,
    required this.terms,
    required this.active,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    required this.createdEventId,
    required this.lastEventId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['campaign_id'] = Variable<String>(campaignId);
    map['benefit_id'] = Variable<String>(benefitId);
    map['name'] = Variable<String>(name);
    map['terms'] = Variable<String>(terms);
    map['active'] = Variable<bool>(active);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['created_event_id'] = Variable<String>(createdEventId);
    map['last_event_id'] = Variable<String>(lastEventId);
    return map;
  }

  CampaignsCompanion toCompanion(bool nullToAbsent) {
    return CampaignsCompanion(
      campaignId: Value(campaignId),
      benefitId: Value(benefitId),
      name: Value(name),
      terms: Value(terms),
      active: Value(active),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdEventId: Value(createdEventId),
      lastEventId: Value(lastEventId),
    );
  }

  factory Campaign.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Campaign(
      campaignId: serializer.fromJson<String>(json['campaignId']),
      benefitId: serializer.fromJson<String>(json['benefitId']),
      name: serializer.fromJson<String>(json['name']),
      terms: serializer.fromJson<String>(json['terms']),
      active: serializer.fromJson<bool>(json['active']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      createdEventId: serializer.fromJson<String>(json['createdEventId']),
      lastEventId: serializer.fromJson<String>(json['lastEventId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'campaignId': serializer.toJson<String>(campaignId),
      'benefitId': serializer.toJson<String>(benefitId),
      'name': serializer.toJson<String>(name),
      'terms': serializer.toJson<String>(terms),
      'active': serializer.toJson<bool>(active),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'createdEventId': serializer.toJson<String>(createdEventId),
      'lastEventId': serializer.toJson<String>(lastEventId),
    };
  }

  Campaign copyWith({
    String? campaignId,
    String? benefitId,
    String? name,
    String? terms,
    bool? active,
    int? version,
    int? createdAt,
    int? updatedAt,
    String? createdEventId,
    String? lastEventId,
  }) => Campaign(
    campaignId: campaignId ?? this.campaignId,
    benefitId: benefitId ?? this.benefitId,
    name: name ?? this.name,
    terms: terms ?? this.terms,
    active: active ?? this.active,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    createdEventId: createdEventId ?? this.createdEventId,
    lastEventId: lastEventId ?? this.lastEventId,
  );
  Campaign copyWithCompanion(CampaignsCompanion data) {
    return Campaign(
      campaignId: data.campaignId.present
          ? data.campaignId.value
          : this.campaignId,
      benefitId: data.benefitId.present ? data.benefitId.value : this.benefitId,
      name: data.name.present ? data.name.value : this.name,
      terms: data.terms.present ? data.terms.value : this.terms,
      active: data.active.present ? data.active.value : this.active,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdEventId: data.createdEventId.present
          ? data.createdEventId.value
          : this.createdEventId,
      lastEventId: data.lastEventId.present
          ? data.lastEventId.value
          : this.lastEventId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Campaign(')
          ..write('campaignId: $campaignId, ')
          ..write('benefitId: $benefitId, ')
          ..write('name: $name, ')
          ..write('terms: $terms, ')
          ..write('active: $active, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdEventId: $createdEventId, ')
          ..write('lastEventId: $lastEventId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    campaignId,
    benefitId,
    name,
    terms,
    active,
    version,
    createdAt,
    updatedAt,
    createdEventId,
    lastEventId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Campaign &&
          other.campaignId == this.campaignId &&
          other.benefitId == this.benefitId &&
          other.name == this.name &&
          other.terms == this.terms &&
          other.active == this.active &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdEventId == this.createdEventId &&
          other.lastEventId == this.lastEventId);
}

class CampaignsCompanion extends UpdateCompanion<Campaign> {
  final Value<String> campaignId;
  final Value<String> benefitId;
  final Value<String> name;
  final Value<String> terms;
  final Value<bool> active;
  final Value<int> version;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> createdEventId;
  final Value<String> lastEventId;
  final Value<int> rowid;
  const CampaignsCompanion({
    this.campaignId = const Value.absent(),
    this.benefitId = const Value.absent(),
    this.name = const Value.absent(),
    this.terms = const Value.absent(),
    this.active = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdEventId = const Value.absent(),
    this.lastEventId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CampaignsCompanion.insert({
    required String campaignId,
    required String benefitId,
    required String name,
    required String terms,
    required bool active,
    required int version,
    required int createdAt,
    required int updatedAt,
    required String createdEventId,
    required String lastEventId,
    this.rowid = const Value.absent(),
  }) : campaignId = Value(campaignId),
       benefitId = Value(benefitId),
       name = Value(name),
       terms = Value(terms),
       active = Value(active),
       version = Value(version),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       createdEventId = Value(createdEventId),
       lastEventId = Value(lastEventId);
  static Insertable<Campaign> custom({
    Expression<String>? campaignId,
    Expression<String>? benefitId,
    Expression<String>? name,
    Expression<String>? terms,
    Expression<bool>? active,
    Expression<int>? version,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? createdEventId,
    Expression<String>? lastEventId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (campaignId != null) 'campaign_id': campaignId,
      if (benefitId != null) 'benefit_id': benefitId,
      if (name != null) 'name': name,
      if (terms != null) 'terms': terms,
      if (active != null) 'active': active,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdEventId != null) 'created_event_id': createdEventId,
      if (lastEventId != null) 'last_event_id': lastEventId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CampaignsCompanion copyWith({
    Value<String>? campaignId,
    Value<String>? benefitId,
    Value<String>? name,
    Value<String>? terms,
    Value<bool>? active,
    Value<int>? version,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? createdEventId,
    Value<String>? lastEventId,
    Value<int>? rowid,
  }) {
    return CampaignsCompanion(
      campaignId: campaignId ?? this.campaignId,
      benefitId: benefitId ?? this.benefitId,
      name: name ?? this.name,
      terms: terms ?? this.terms,
      active: active ?? this.active,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdEventId: createdEventId ?? this.createdEventId,
      lastEventId: lastEventId ?? this.lastEventId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (campaignId.present) {
      map['campaign_id'] = Variable<String>(campaignId.value);
    }
    if (benefitId.present) {
      map['benefit_id'] = Variable<String>(benefitId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (terms.present) {
      map['terms'] = Variable<String>(terms.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (createdEventId.present) {
      map['created_event_id'] = Variable<String>(createdEventId.value);
    }
    if (lastEventId.present) {
      map['last_event_id'] = Variable<String>(lastEventId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CampaignsCompanion(')
          ..write('campaignId: $campaignId, ')
          ..write('benefitId: $benefitId, ')
          ..write('name: $name, ')
          ..write('terms: $terms, ')
          ..write('active: $active, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdEventId: $createdEventId, ')
          ..write('lastEventId: $lastEventId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CouponBatchesTable extends CouponBatches
    with TableInfo<$CouponBatchesTable, CouponBatche> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CouponBatchesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
    'batch_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _issuanceIdMeta = const VerificationMeta(
    'issuanceId',
  );
  @override
  late final GeneratedColumn<String> issuanceId = GeneratedColumn<String>(
    'issuance_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES events (event_id)',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    check: () => ComparableExpr(position).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _distributorIdMeta = const VerificationMeta(
    'distributorId',
  );
  @override
  late final GeneratedColumn<String> distributorId = GeneratedColumn<String>(
    'distributor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES distributors (id)',
    ),
  );
  static const VerificationMeta _distributorNameSnapshotMeta =
      const VerificationMeta('distributorNameSnapshot');
  @override
  late final GeneratedColumn<String> distributorNameSnapshot =
      GeneratedColumn<String>(
        'distributor_name_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _catalogEventIdMeta = const VerificationMeta(
    'catalogEventId',
  );
  @override
  late final GeneratedColumn<String> catalogEventId = GeneratedColumn<String>(
    'catalog_event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES events (event_id)',
    ),
  );
  static const VerificationMeta _issuedCountMeta = const VerificationMeta(
    'issuedCount',
  );
  @override
  late final GeneratedColumn<int> issuedCount = GeneratedColumn<int>(
    'issued_count',
    aliasedName,
    false,
    check: () => ComparableExpr(issuedCount).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _issuedAtMeta = const VerificationMeta(
    'issuedAt',
  );
  @override
  late final GeneratedColumn<int> issuedAt = GeneratedColumn<int>(
    'issued_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _validFromMeta = const VerificationMeta(
    'validFrom',
  );
  @override
  late final GeneratedColumn<int> validFrom = GeneratedColumn<int>(
    'valid_from',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<int> expiresAt = GeneratedColumn<int>(
    'expires_at',
    aliasedName,
    false,
    check: () => ComparableExpr(expiresAt).isBiggerThan(validFrom),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timezoneSnapshotMeta = const VerificationMeta(
    'timezoneSnapshot',
  );
  @override
  late final GeneratedColumn<String> timezoneSnapshot = GeneratedColumn<String>(
    'timezone_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _validityLabelSnapshotMeta =
      const VerificationMeta('validityLabelSnapshot');
  @override
  late final GeneratedColumn<String> validityLabelSnapshot =
      GeneratedColumn<String>(
        'validity_label_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _paperMeta = const VerificationMeta('paper');
  @override
  late final GeneratedColumn<String> paper = GeneratedColumn<String>(
    'paper',
    aliasedName,
    false,
    check: () => paper.isIn(['letter', 'a4']),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateVersionMeta = const VerificationMeta(
    'templateVersion',
  );
  @override
  late final GeneratedColumn<String> templateVersion = GeneratedColumn<String>(
    'template_version',
    aliasedName,
    false,
    check: () => templateVersion.isIn([
      'coupon-v1',
      'coupon-commercial-v1',
      'coupon-taqueria-folded-v1',
      'coupon-taqueria-folded-v2',
      'coupon-classic-folded-v1',
      'coupon-contemporary-folded-v1',
    ]),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _businessEventIdMeta = const VerificationMeta(
    'businessEventId',
  );
  @override
  late final GeneratedColumn<String> businessEventId = GeneratedColumn<String>(
    'business_event_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES events (event_id)',
    ),
  );
  static const VerificationMeta _businessNameSnapshotMeta =
      const VerificationMeta('businessNameSnapshot');
  @override
  late final GeneratedColumn<String> businessNameSnapshot =
      GeneratedColumn<String>(
        'business_name_snapshot',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _businessDescriptionSnapshotMeta =
      const VerificationMeta('businessDescriptionSnapshot');
  @override
  late final GeneratedColumn<String> businessDescriptionSnapshot =
      GeneratedColumn<String>(
        'business_description_snapshot',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _businessAddressSnapshotMeta =
      const VerificationMeta('businessAddressSnapshot');
  @override
  late final GeneratedColumn<String> businessAddressSnapshot =
      GeneratedColumn<String>(
        'business_address_snapshot',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _businessOpeningHoursSnapshotMeta =
      const VerificationMeta('businessOpeningHoursSnapshot');
  @override
  late final GeneratedColumn<String> businessOpeningHoursSnapshot =
      GeneratedColumn<String>(
        'business_opening_hours_snapshot',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _businessPhoneSnapshotMeta =
      const VerificationMeta('businessPhoneSnapshot');
  @override
  late final GeneratedColumn<String> businessPhoneSnapshot =
      GeneratedColumn<String>(
        'business_phone_snapshot',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _businessGoogleMapsUrlSnapshotMeta =
      const VerificationMeta('businessGoogleMapsUrlSnapshot');
  @override
  late final GeneratedColumn<String> businessGoogleMapsUrlSnapshot =
      GeneratedColumn<String>(
        'business_google_maps_url_snapshot',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    check: () => status.equals('prepared'),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    batchId,
    issuanceId,
    position,
    name,
    distributorId,
    distributorNameSnapshot,
    catalogEventId,
    issuedCount,
    issuedAt,
    validFrom,
    expiresAt,
    startDate,
    endDate,
    timezoneSnapshot,
    validityLabelSnapshot,
    paper,
    templateVersion,
    businessEventId,
    businessNameSnapshot,
    businessDescriptionSnapshot,
    businessAddressSnapshot,
    businessOpeningHoursSnapshot,
    businessPhoneSnapshot,
    businessGoogleMapsUrlSnapshot,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'coupon_batches';
  @override
  VerificationContext validateIntegrity(
    Insertable<CouponBatche> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_batchIdMeta);
    }
    if (data.containsKey('issuance_id')) {
      context.handle(
        _issuanceIdMeta,
        issuanceId.isAcceptableOrUnknown(data['issuance_id']!, _issuanceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_issuanceIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('distributor_id')) {
      context.handle(
        _distributorIdMeta,
        distributorId.isAcceptableOrUnknown(
          data['distributor_id']!,
          _distributorIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_distributorIdMeta);
    }
    if (data.containsKey('distributor_name_snapshot')) {
      context.handle(
        _distributorNameSnapshotMeta,
        distributorNameSnapshot.isAcceptableOrUnknown(
          data['distributor_name_snapshot']!,
          _distributorNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_distributorNameSnapshotMeta);
    }
    if (data.containsKey('catalog_event_id')) {
      context.handle(
        _catalogEventIdMeta,
        catalogEventId.isAcceptableOrUnknown(
          data['catalog_event_id']!,
          _catalogEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_catalogEventIdMeta);
    }
    if (data.containsKey('issued_count')) {
      context.handle(
        _issuedCountMeta,
        issuedCount.isAcceptableOrUnknown(
          data['issued_count']!,
          _issuedCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_issuedCountMeta);
    }
    if (data.containsKey('issued_at')) {
      context.handle(
        _issuedAtMeta,
        issuedAt.isAcceptableOrUnknown(data['issued_at']!, _issuedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_issuedAtMeta);
    }
    if (data.containsKey('valid_from')) {
      context.handle(
        _validFromMeta,
        validFrom.isAcceptableOrUnknown(data['valid_from']!, _validFromMeta),
      );
    } else if (isInserting) {
      context.missing(_validFromMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('timezone_snapshot')) {
      context.handle(
        _timezoneSnapshotMeta,
        timezoneSnapshot.isAcceptableOrUnknown(
          data['timezone_snapshot']!,
          _timezoneSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timezoneSnapshotMeta);
    }
    if (data.containsKey('validity_label_snapshot')) {
      context.handle(
        _validityLabelSnapshotMeta,
        validityLabelSnapshot.isAcceptableOrUnknown(
          data['validity_label_snapshot']!,
          _validityLabelSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_validityLabelSnapshotMeta);
    }
    if (data.containsKey('paper')) {
      context.handle(
        _paperMeta,
        paper.isAcceptableOrUnknown(data['paper']!, _paperMeta),
      );
    } else if (isInserting) {
      context.missing(_paperMeta);
    }
    if (data.containsKey('template_version')) {
      context.handle(
        _templateVersionMeta,
        templateVersion.isAcceptableOrUnknown(
          data['template_version']!,
          _templateVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_templateVersionMeta);
    }
    if (data.containsKey('business_event_id')) {
      context.handle(
        _businessEventIdMeta,
        businessEventId.isAcceptableOrUnknown(
          data['business_event_id']!,
          _businessEventIdMeta,
        ),
      );
    }
    if (data.containsKey('business_name_snapshot')) {
      context.handle(
        _businessNameSnapshotMeta,
        businessNameSnapshot.isAcceptableOrUnknown(
          data['business_name_snapshot']!,
          _businessNameSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('business_description_snapshot')) {
      context.handle(
        _businessDescriptionSnapshotMeta,
        businessDescriptionSnapshot.isAcceptableOrUnknown(
          data['business_description_snapshot']!,
          _businessDescriptionSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('business_address_snapshot')) {
      context.handle(
        _businessAddressSnapshotMeta,
        businessAddressSnapshot.isAcceptableOrUnknown(
          data['business_address_snapshot']!,
          _businessAddressSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('business_opening_hours_snapshot')) {
      context.handle(
        _businessOpeningHoursSnapshotMeta,
        businessOpeningHoursSnapshot.isAcceptableOrUnknown(
          data['business_opening_hours_snapshot']!,
          _businessOpeningHoursSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('business_phone_snapshot')) {
      context.handle(
        _businessPhoneSnapshotMeta,
        businessPhoneSnapshot.isAcceptableOrUnknown(
          data['business_phone_snapshot']!,
          _businessPhoneSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('business_google_maps_url_snapshot')) {
      context.handle(
        _businessGoogleMapsUrlSnapshotMeta,
        businessGoogleMapsUrlSnapshot.isAcceptableOrUnknown(
          data['business_google_maps_url_snapshot']!,
          _businessGoogleMapsUrlSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {batchId};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {issuanceId, distributorId},
    {issuanceId, position},
  ];
  @override
  CouponBatche map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CouponBatche(
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_id'],
      )!,
      issuanceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}issuance_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      distributorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}distributor_id'],
      )!,
      distributorNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}distributor_name_snapshot'],
      )!,
      catalogEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catalog_event_id'],
      )!,
      issuedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}issued_count'],
      )!,
      issuedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}issued_at'],
      )!,
      validFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}valid_from'],
      )!,
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expires_at'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date'],
      )!,
      timezoneSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone_snapshot'],
      )!,
      validityLabelSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}validity_label_snapshot'],
      )!,
      paper: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paper'],
      )!,
      templateVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_version'],
      )!,
      businessEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_event_id'],
      ),
      businessNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_name_snapshot'],
      ),
      businessDescriptionSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_description_snapshot'],
      ),
      businessAddressSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_address_snapshot'],
      ),
      businessOpeningHoursSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_opening_hours_snapshot'],
      ),
      businessPhoneSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_phone_snapshot'],
      ),
      businessGoogleMapsUrlSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_google_maps_url_snapshot'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $CouponBatchesTable createAlias(String alias) {
    return $CouponBatchesTable(attachedDatabase, alias);
  }
}

class CouponBatche extends DataClass implements Insertable<CouponBatche> {
  final String batchId;
  final String issuanceId;
  final int position;
  final String name;
  final String distributorId;
  final String distributorNameSnapshot;
  final String catalogEventId;
  final int issuedCount;
  final int issuedAt;
  final int validFrom;
  final int expiresAt;
  final String startDate;
  final String endDate;
  final String timezoneSnapshot;
  final String validityLabelSnapshot;
  final String paper;
  final String templateVersion;
  final String? businessEventId;
  final String? businessNameSnapshot;
  final String? businessDescriptionSnapshot;
  final String? businessAddressSnapshot;
  final String? businessOpeningHoursSnapshot;
  final String? businessPhoneSnapshot;
  final String? businessGoogleMapsUrlSnapshot;
  final String status;
  const CouponBatche({
    required this.batchId,
    required this.issuanceId,
    required this.position,
    required this.name,
    required this.distributorId,
    required this.distributorNameSnapshot,
    required this.catalogEventId,
    required this.issuedCount,
    required this.issuedAt,
    required this.validFrom,
    required this.expiresAt,
    required this.startDate,
    required this.endDate,
    required this.timezoneSnapshot,
    required this.validityLabelSnapshot,
    required this.paper,
    required this.templateVersion,
    this.businessEventId,
    this.businessNameSnapshot,
    this.businessDescriptionSnapshot,
    this.businessAddressSnapshot,
    this.businessOpeningHoursSnapshot,
    this.businessPhoneSnapshot,
    this.businessGoogleMapsUrlSnapshot,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['batch_id'] = Variable<String>(batchId);
    map['issuance_id'] = Variable<String>(issuanceId);
    map['position'] = Variable<int>(position);
    map['name'] = Variable<String>(name);
    map['distributor_id'] = Variable<String>(distributorId);
    map['distributor_name_snapshot'] = Variable<String>(
      distributorNameSnapshot,
    );
    map['catalog_event_id'] = Variable<String>(catalogEventId);
    map['issued_count'] = Variable<int>(issuedCount);
    map['issued_at'] = Variable<int>(issuedAt);
    map['valid_from'] = Variable<int>(validFrom);
    map['expires_at'] = Variable<int>(expiresAt);
    map['start_date'] = Variable<String>(startDate);
    map['end_date'] = Variable<String>(endDate);
    map['timezone_snapshot'] = Variable<String>(timezoneSnapshot);
    map['validity_label_snapshot'] = Variable<String>(validityLabelSnapshot);
    map['paper'] = Variable<String>(paper);
    map['template_version'] = Variable<String>(templateVersion);
    if (!nullToAbsent || businessEventId != null) {
      map['business_event_id'] = Variable<String>(businessEventId);
    }
    if (!nullToAbsent || businessNameSnapshot != null) {
      map['business_name_snapshot'] = Variable<String>(businessNameSnapshot);
    }
    if (!nullToAbsent || businessDescriptionSnapshot != null) {
      map['business_description_snapshot'] = Variable<String>(
        businessDescriptionSnapshot,
      );
    }
    if (!nullToAbsent || businessAddressSnapshot != null) {
      map['business_address_snapshot'] = Variable<String>(
        businessAddressSnapshot,
      );
    }
    if (!nullToAbsent || businessOpeningHoursSnapshot != null) {
      map['business_opening_hours_snapshot'] = Variable<String>(
        businessOpeningHoursSnapshot,
      );
    }
    if (!nullToAbsent || businessPhoneSnapshot != null) {
      map['business_phone_snapshot'] = Variable<String>(businessPhoneSnapshot);
    }
    if (!nullToAbsent || businessGoogleMapsUrlSnapshot != null) {
      map['business_google_maps_url_snapshot'] = Variable<String>(
        businessGoogleMapsUrlSnapshot,
      );
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  CouponBatchesCompanion toCompanion(bool nullToAbsent) {
    return CouponBatchesCompanion(
      batchId: Value(batchId),
      issuanceId: Value(issuanceId),
      position: Value(position),
      name: Value(name),
      distributorId: Value(distributorId),
      distributorNameSnapshot: Value(distributorNameSnapshot),
      catalogEventId: Value(catalogEventId),
      issuedCount: Value(issuedCount),
      issuedAt: Value(issuedAt),
      validFrom: Value(validFrom),
      expiresAt: Value(expiresAt),
      startDate: Value(startDate),
      endDate: Value(endDate),
      timezoneSnapshot: Value(timezoneSnapshot),
      validityLabelSnapshot: Value(validityLabelSnapshot),
      paper: Value(paper),
      templateVersion: Value(templateVersion),
      businessEventId: businessEventId == null && nullToAbsent
          ? const Value.absent()
          : Value(businessEventId),
      businessNameSnapshot: businessNameSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(businessNameSnapshot),
      businessDescriptionSnapshot:
          businessDescriptionSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(businessDescriptionSnapshot),
      businessAddressSnapshot: businessAddressSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(businessAddressSnapshot),
      businessOpeningHoursSnapshot:
          businessOpeningHoursSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(businessOpeningHoursSnapshot),
      businessPhoneSnapshot: businessPhoneSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(businessPhoneSnapshot),
      businessGoogleMapsUrlSnapshot:
          businessGoogleMapsUrlSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(businessGoogleMapsUrlSnapshot),
      status: Value(status),
    );
  }

  factory CouponBatche.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CouponBatche(
      batchId: serializer.fromJson<String>(json['batchId']),
      issuanceId: serializer.fromJson<String>(json['issuanceId']),
      position: serializer.fromJson<int>(json['position']),
      name: serializer.fromJson<String>(json['name']),
      distributorId: serializer.fromJson<String>(json['distributorId']),
      distributorNameSnapshot: serializer.fromJson<String>(
        json['distributorNameSnapshot'],
      ),
      catalogEventId: serializer.fromJson<String>(json['catalogEventId']),
      issuedCount: serializer.fromJson<int>(json['issuedCount']),
      issuedAt: serializer.fromJson<int>(json['issuedAt']),
      validFrom: serializer.fromJson<int>(json['validFrom']),
      expiresAt: serializer.fromJson<int>(json['expiresAt']),
      startDate: serializer.fromJson<String>(json['startDate']),
      endDate: serializer.fromJson<String>(json['endDate']),
      timezoneSnapshot: serializer.fromJson<String>(json['timezoneSnapshot']),
      validityLabelSnapshot: serializer.fromJson<String>(
        json['validityLabelSnapshot'],
      ),
      paper: serializer.fromJson<String>(json['paper']),
      templateVersion: serializer.fromJson<String>(json['templateVersion']),
      businessEventId: serializer.fromJson<String?>(json['businessEventId']),
      businessNameSnapshot: serializer.fromJson<String?>(
        json['businessNameSnapshot'],
      ),
      businessDescriptionSnapshot: serializer.fromJson<String?>(
        json['businessDescriptionSnapshot'],
      ),
      businessAddressSnapshot: serializer.fromJson<String?>(
        json['businessAddressSnapshot'],
      ),
      businessOpeningHoursSnapshot: serializer.fromJson<String?>(
        json['businessOpeningHoursSnapshot'],
      ),
      businessPhoneSnapshot: serializer.fromJson<String?>(
        json['businessPhoneSnapshot'],
      ),
      businessGoogleMapsUrlSnapshot: serializer.fromJson<String?>(
        json['businessGoogleMapsUrlSnapshot'],
      ),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'batchId': serializer.toJson<String>(batchId),
      'issuanceId': serializer.toJson<String>(issuanceId),
      'position': serializer.toJson<int>(position),
      'name': serializer.toJson<String>(name),
      'distributorId': serializer.toJson<String>(distributorId),
      'distributorNameSnapshot': serializer.toJson<String>(
        distributorNameSnapshot,
      ),
      'catalogEventId': serializer.toJson<String>(catalogEventId),
      'issuedCount': serializer.toJson<int>(issuedCount),
      'issuedAt': serializer.toJson<int>(issuedAt),
      'validFrom': serializer.toJson<int>(validFrom),
      'expiresAt': serializer.toJson<int>(expiresAt),
      'startDate': serializer.toJson<String>(startDate),
      'endDate': serializer.toJson<String>(endDate),
      'timezoneSnapshot': serializer.toJson<String>(timezoneSnapshot),
      'validityLabelSnapshot': serializer.toJson<String>(validityLabelSnapshot),
      'paper': serializer.toJson<String>(paper),
      'templateVersion': serializer.toJson<String>(templateVersion),
      'businessEventId': serializer.toJson<String?>(businessEventId),
      'businessNameSnapshot': serializer.toJson<String?>(businessNameSnapshot),
      'businessDescriptionSnapshot': serializer.toJson<String?>(
        businessDescriptionSnapshot,
      ),
      'businessAddressSnapshot': serializer.toJson<String?>(
        businessAddressSnapshot,
      ),
      'businessOpeningHoursSnapshot': serializer.toJson<String?>(
        businessOpeningHoursSnapshot,
      ),
      'businessPhoneSnapshot': serializer.toJson<String?>(
        businessPhoneSnapshot,
      ),
      'businessGoogleMapsUrlSnapshot': serializer.toJson<String?>(
        businessGoogleMapsUrlSnapshot,
      ),
      'status': serializer.toJson<String>(status),
    };
  }

  CouponBatche copyWith({
    String? batchId,
    String? issuanceId,
    int? position,
    String? name,
    String? distributorId,
    String? distributorNameSnapshot,
    String? catalogEventId,
    int? issuedCount,
    int? issuedAt,
    int? validFrom,
    int? expiresAt,
    String? startDate,
    String? endDate,
    String? timezoneSnapshot,
    String? validityLabelSnapshot,
    String? paper,
    String? templateVersion,
    Value<String?> businessEventId = const Value.absent(),
    Value<String?> businessNameSnapshot = const Value.absent(),
    Value<String?> businessDescriptionSnapshot = const Value.absent(),
    Value<String?> businessAddressSnapshot = const Value.absent(),
    Value<String?> businessOpeningHoursSnapshot = const Value.absent(),
    Value<String?> businessPhoneSnapshot = const Value.absent(),
    Value<String?> businessGoogleMapsUrlSnapshot = const Value.absent(),
    String? status,
  }) => CouponBatche(
    batchId: batchId ?? this.batchId,
    issuanceId: issuanceId ?? this.issuanceId,
    position: position ?? this.position,
    name: name ?? this.name,
    distributorId: distributorId ?? this.distributorId,
    distributorNameSnapshot:
        distributorNameSnapshot ?? this.distributorNameSnapshot,
    catalogEventId: catalogEventId ?? this.catalogEventId,
    issuedCount: issuedCount ?? this.issuedCount,
    issuedAt: issuedAt ?? this.issuedAt,
    validFrom: validFrom ?? this.validFrom,
    expiresAt: expiresAt ?? this.expiresAt,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    timezoneSnapshot: timezoneSnapshot ?? this.timezoneSnapshot,
    validityLabelSnapshot: validityLabelSnapshot ?? this.validityLabelSnapshot,
    paper: paper ?? this.paper,
    templateVersion: templateVersion ?? this.templateVersion,
    businessEventId: businessEventId.present
        ? businessEventId.value
        : this.businessEventId,
    businessNameSnapshot: businessNameSnapshot.present
        ? businessNameSnapshot.value
        : this.businessNameSnapshot,
    businessDescriptionSnapshot: businessDescriptionSnapshot.present
        ? businessDescriptionSnapshot.value
        : this.businessDescriptionSnapshot,
    businessAddressSnapshot: businessAddressSnapshot.present
        ? businessAddressSnapshot.value
        : this.businessAddressSnapshot,
    businessOpeningHoursSnapshot: businessOpeningHoursSnapshot.present
        ? businessOpeningHoursSnapshot.value
        : this.businessOpeningHoursSnapshot,
    businessPhoneSnapshot: businessPhoneSnapshot.present
        ? businessPhoneSnapshot.value
        : this.businessPhoneSnapshot,
    businessGoogleMapsUrlSnapshot: businessGoogleMapsUrlSnapshot.present
        ? businessGoogleMapsUrlSnapshot.value
        : this.businessGoogleMapsUrlSnapshot,
    status: status ?? this.status,
  );
  CouponBatche copyWithCompanion(CouponBatchesCompanion data) {
    return CouponBatche(
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      issuanceId: data.issuanceId.present
          ? data.issuanceId.value
          : this.issuanceId,
      position: data.position.present ? data.position.value : this.position,
      name: data.name.present ? data.name.value : this.name,
      distributorId: data.distributorId.present
          ? data.distributorId.value
          : this.distributorId,
      distributorNameSnapshot: data.distributorNameSnapshot.present
          ? data.distributorNameSnapshot.value
          : this.distributorNameSnapshot,
      catalogEventId: data.catalogEventId.present
          ? data.catalogEventId.value
          : this.catalogEventId,
      issuedCount: data.issuedCount.present
          ? data.issuedCount.value
          : this.issuedCount,
      issuedAt: data.issuedAt.present ? data.issuedAt.value : this.issuedAt,
      validFrom: data.validFrom.present ? data.validFrom.value : this.validFrom,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      timezoneSnapshot: data.timezoneSnapshot.present
          ? data.timezoneSnapshot.value
          : this.timezoneSnapshot,
      validityLabelSnapshot: data.validityLabelSnapshot.present
          ? data.validityLabelSnapshot.value
          : this.validityLabelSnapshot,
      paper: data.paper.present ? data.paper.value : this.paper,
      templateVersion: data.templateVersion.present
          ? data.templateVersion.value
          : this.templateVersion,
      businessEventId: data.businessEventId.present
          ? data.businessEventId.value
          : this.businessEventId,
      businessNameSnapshot: data.businessNameSnapshot.present
          ? data.businessNameSnapshot.value
          : this.businessNameSnapshot,
      businessDescriptionSnapshot: data.businessDescriptionSnapshot.present
          ? data.businessDescriptionSnapshot.value
          : this.businessDescriptionSnapshot,
      businessAddressSnapshot: data.businessAddressSnapshot.present
          ? data.businessAddressSnapshot.value
          : this.businessAddressSnapshot,
      businessOpeningHoursSnapshot: data.businessOpeningHoursSnapshot.present
          ? data.businessOpeningHoursSnapshot.value
          : this.businessOpeningHoursSnapshot,
      businessPhoneSnapshot: data.businessPhoneSnapshot.present
          ? data.businessPhoneSnapshot.value
          : this.businessPhoneSnapshot,
      businessGoogleMapsUrlSnapshot: data.businessGoogleMapsUrlSnapshot.present
          ? data.businessGoogleMapsUrlSnapshot.value
          : this.businessGoogleMapsUrlSnapshot,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CouponBatche(')
          ..write('batchId: $batchId, ')
          ..write('issuanceId: $issuanceId, ')
          ..write('position: $position, ')
          ..write('name: $name, ')
          ..write('distributorId: $distributorId, ')
          ..write('distributorNameSnapshot: $distributorNameSnapshot, ')
          ..write('catalogEventId: $catalogEventId, ')
          ..write('issuedCount: $issuedCount, ')
          ..write('issuedAt: $issuedAt, ')
          ..write('validFrom: $validFrom, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('timezoneSnapshot: $timezoneSnapshot, ')
          ..write('validityLabelSnapshot: $validityLabelSnapshot, ')
          ..write('paper: $paper, ')
          ..write('templateVersion: $templateVersion, ')
          ..write('businessEventId: $businessEventId, ')
          ..write('businessNameSnapshot: $businessNameSnapshot, ')
          ..write('businessDescriptionSnapshot: $businessDescriptionSnapshot, ')
          ..write('businessAddressSnapshot: $businessAddressSnapshot, ')
          ..write(
            'businessOpeningHoursSnapshot: $businessOpeningHoursSnapshot, ',
          )
          ..write('businessPhoneSnapshot: $businessPhoneSnapshot, ')
          ..write(
            'businessGoogleMapsUrlSnapshot: $businessGoogleMapsUrlSnapshot, ',
          )
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    batchId,
    issuanceId,
    position,
    name,
    distributorId,
    distributorNameSnapshot,
    catalogEventId,
    issuedCount,
    issuedAt,
    validFrom,
    expiresAt,
    startDate,
    endDate,
    timezoneSnapshot,
    validityLabelSnapshot,
    paper,
    templateVersion,
    businessEventId,
    businessNameSnapshot,
    businessDescriptionSnapshot,
    businessAddressSnapshot,
    businessOpeningHoursSnapshot,
    businessPhoneSnapshot,
    businessGoogleMapsUrlSnapshot,
    status,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CouponBatche &&
          other.batchId == this.batchId &&
          other.issuanceId == this.issuanceId &&
          other.position == this.position &&
          other.name == this.name &&
          other.distributorId == this.distributorId &&
          other.distributorNameSnapshot == this.distributorNameSnapshot &&
          other.catalogEventId == this.catalogEventId &&
          other.issuedCount == this.issuedCount &&
          other.issuedAt == this.issuedAt &&
          other.validFrom == this.validFrom &&
          other.expiresAt == this.expiresAt &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.timezoneSnapshot == this.timezoneSnapshot &&
          other.validityLabelSnapshot == this.validityLabelSnapshot &&
          other.paper == this.paper &&
          other.templateVersion == this.templateVersion &&
          other.businessEventId == this.businessEventId &&
          other.businessNameSnapshot == this.businessNameSnapshot &&
          other.businessDescriptionSnapshot ==
              this.businessDescriptionSnapshot &&
          other.businessAddressSnapshot == this.businessAddressSnapshot &&
          other.businessOpeningHoursSnapshot ==
              this.businessOpeningHoursSnapshot &&
          other.businessPhoneSnapshot == this.businessPhoneSnapshot &&
          other.businessGoogleMapsUrlSnapshot ==
              this.businessGoogleMapsUrlSnapshot &&
          other.status == this.status);
}

class CouponBatchesCompanion extends UpdateCompanion<CouponBatche> {
  final Value<String> batchId;
  final Value<String> issuanceId;
  final Value<int> position;
  final Value<String> name;
  final Value<String> distributorId;
  final Value<String> distributorNameSnapshot;
  final Value<String> catalogEventId;
  final Value<int> issuedCount;
  final Value<int> issuedAt;
  final Value<int> validFrom;
  final Value<int> expiresAt;
  final Value<String> startDate;
  final Value<String> endDate;
  final Value<String> timezoneSnapshot;
  final Value<String> validityLabelSnapshot;
  final Value<String> paper;
  final Value<String> templateVersion;
  final Value<String?> businessEventId;
  final Value<String?> businessNameSnapshot;
  final Value<String?> businessDescriptionSnapshot;
  final Value<String?> businessAddressSnapshot;
  final Value<String?> businessOpeningHoursSnapshot;
  final Value<String?> businessPhoneSnapshot;
  final Value<String?> businessGoogleMapsUrlSnapshot;
  final Value<String> status;
  final Value<int> rowid;
  const CouponBatchesCompanion({
    this.batchId = const Value.absent(),
    this.issuanceId = const Value.absent(),
    this.position = const Value.absent(),
    this.name = const Value.absent(),
    this.distributorId = const Value.absent(),
    this.distributorNameSnapshot = const Value.absent(),
    this.catalogEventId = const Value.absent(),
    this.issuedCount = const Value.absent(),
    this.issuedAt = const Value.absent(),
    this.validFrom = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.timezoneSnapshot = const Value.absent(),
    this.validityLabelSnapshot = const Value.absent(),
    this.paper = const Value.absent(),
    this.templateVersion = const Value.absent(),
    this.businessEventId = const Value.absent(),
    this.businessNameSnapshot = const Value.absent(),
    this.businessDescriptionSnapshot = const Value.absent(),
    this.businessAddressSnapshot = const Value.absent(),
    this.businessOpeningHoursSnapshot = const Value.absent(),
    this.businessPhoneSnapshot = const Value.absent(),
    this.businessGoogleMapsUrlSnapshot = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CouponBatchesCompanion.insert({
    required String batchId,
    required String issuanceId,
    required int position,
    required String name,
    required String distributorId,
    required String distributorNameSnapshot,
    required String catalogEventId,
    required int issuedCount,
    required int issuedAt,
    required int validFrom,
    required int expiresAt,
    required String startDate,
    required String endDate,
    required String timezoneSnapshot,
    required String validityLabelSnapshot,
    required String paper,
    required String templateVersion,
    this.businessEventId = const Value.absent(),
    this.businessNameSnapshot = const Value.absent(),
    this.businessDescriptionSnapshot = const Value.absent(),
    this.businessAddressSnapshot = const Value.absent(),
    this.businessOpeningHoursSnapshot = const Value.absent(),
    this.businessPhoneSnapshot = const Value.absent(),
    this.businessGoogleMapsUrlSnapshot = const Value.absent(),
    required String status,
    this.rowid = const Value.absent(),
  }) : batchId = Value(batchId),
       issuanceId = Value(issuanceId),
       position = Value(position),
       name = Value(name),
       distributorId = Value(distributorId),
       distributorNameSnapshot = Value(distributorNameSnapshot),
       catalogEventId = Value(catalogEventId),
       issuedCount = Value(issuedCount),
       issuedAt = Value(issuedAt),
       validFrom = Value(validFrom),
       expiresAt = Value(expiresAt),
       startDate = Value(startDate),
       endDate = Value(endDate),
       timezoneSnapshot = Value(timezoneSnapshot),
       validityLabelSnapshot = Value(validityLabelSnapshot),
       paper = Value(paper),
       templateVersion = Value(templateVersion),
       status = Value(status);
  static Insertable<CouponBatche> custom({
    Expression<String>? batchId,
    Expression<String>? issuanceId,
    Expression<int>? position,
    Expression<String>? name,
    Expression<String>? distributorId,
    Expression<String>? distributorNameSnapshot,
    Expression<String>? catalogEventId,
    Expression<int>? issuedCount,
    Expression<int>? issuedAt,
    Expression<int>? validFrom,
    Expression<int>? expiresAt,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<String>? timezoneSnapshot,
    Expression<String>? validityLabelSnapshot,
    Expression<String>? paper,
    Expression<String>? templateVersion,
    Expression<String>? businessEventId,
    Expression<String>? businessNameSnapshot,
    Expression<String>? businessDescriptionSnapshot,
    Expression<String>? businessAddressSnapshot,
    Expression<String>? businessOpeningHoursSnapshot,
    Expression<String>? businessPhoneSnapshot,
    Expression<String>? businessGoogleMapsUrlSnapshot,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (batchId != null) 'batch_id': batchId,
      if (issuanceId != null) 'issuance_id': issuanceId,
      if (position != null) 'position': position,
      if (name != null) 'name': name,
      if (distributorId != null) 'distributor_id': distributorId,
      if (distributorNameSnapshot != null)
        'distributor_name_snapshot': distributorNameSnapshot,
      if (catalogEventId != null) 'catalog_event_id': catalogEventId,
      if (issuedCount != null) 'issued_count': issuedCount,
      if (issuedAt != null) 'issued_at': issuedAt,
      if (validFrom != null) 'valid_from': validFrom,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (timezoneSnapshot != null) 'timezone_snapshot': timezoneSnapshot,
      if (validityLabelSnapshot != null)
        'validity_label_snapshot': validityLabelSnapshot,
      if (paper != null) 'paper': paper,
      if (templateVersion != null) 'template_version': templateVersion,
      if (businessEventId != null) 'business_event_id': businessEventId,
      if (businessNameSnapshot != null)
        'business_name_snapshot': businessNameSnapshot,
      if (businessDescriptionSnapshot != null)
        'business_description_snapshot': businessDescriptionSnapshot,
      if (businessAddressSnapshot != null)
        'business_address_snapshot': businessAddressSnapshot,
      if (businessOpeningHoursSnapshot != null)
        'business_opening_hours_snapshot': businessOpeningHoursSnapshot,
      if (businessPhoneSnapshot != null)
        'business_phone_snapshot': businessPhoneSnapshot,
      if (businessGoogleMapsUrlSnapshot != null)
        'business_google_maps_url_snapshot': businessGoogleMapsUrlSnapshot,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CouponBatchesCompanion copyWith({
    Value<String>? batchId,
    Value<String>? issuanceId,
    Value<int>? position,
    Value<String>? name,
    Value<String>? distributorId,
    Value<String>? distributorNameSnapshot,
    Value<String>? catalogEventId,
    Value<int>? issuedCount,
    Value<int>? issuedAt,
    Value<int>? validFrom,
    Value<int>? expiresAt,
    Value<String>? startDate,
    Value<String>? endDate,
    Value<String>? timezoneSnapshot,
    Value<String>? validityLabelSnapshot,
    Value<String>? paper,
    Value<String>? templateVersion,
    Value<String?>? businessEventId,
    Value<String?>? businessNameSnapshot,
    Value<String?>? businessDescriptionSnapshot,
    Value<String?>? businessAddressSnapshot,
    Value<String?>? businessOpeningHoursSnapshot,
    Value<String?>? businessPhoneSnapshot,
    Value<String?>? businessGoogleMapsUrlSnapshot,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return CouponBatchesCompanion(
      batchId: batchId ?? this.batchId,
      issuanceId: issuanceId ?? this.issuanceId,
      position: position ?? this.position,
      name: name ?? this.name,
      distributorId: distributorId ?? this.distributorId,
      distributorNameSnapshot:
          distributorNameSnapshot ?? this.distributorNameSnapshot,
      catalogEventId: catalogEventId ?? this.catalogEventId,
      issuedCount: issuedCount ?? this.issuedCount,
      issuedAt: issuedAt ?? this.issuedAt,
      validFrom: validFrom ?? this.validFrom,
      expiresAt: expiresAt ?? this.expiresAt,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      timezoneSnapshot: timezoneSnapshot ?? this.timezoneSnapshot,
      validityLabelSnapshot:
          validityLabelSnapshot ?? this.validityLabelSnapshot,
      paper: paper ?? this.paper,
      templateVersion: templateVersion ?? this.templateVersion,
      businessEventId: businessEventId ?? this.businessEventId,
      businessNameSnapshot: businessNameSnapshot ?? this.businessNameSnapshot,
      businessDescriptionSnapshot:
          businessDescriptionSnapshot ?? this.businessDescriptionSnapshot,
      businessAddressSnapshot:
          businessAddressSnapshot ?? this.businessAddressSnapshot,
      businessOpeningHoursSnapshot:
          businessOpeningHoursSnapshot ?? this.businessOpeningHoursSnapshot,
      businessPhoneSnapshot:
          businessPhoneSnapshot ?? this.businessPhoneSnapshot,
      businessGoogleMapsUrlSnapshot:
          businessGoogleMapsUrlSnapshot ?? this.businessGoogleMapsUrlSnapshot,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    if (issuanceId.present) {
      map['issuance_id'] = Variable<String>(issuanceId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (distributorId.present) {
      map['distributor_id'] = Variable<String>(distributorId.value);
    }
    if (distributorNameSnapshot.present) {
      map['distributor_name_snapshot'] = Variable<String>(
        distributorNameSnapshot.value,
      );
    }
    if (catalogEventId.present) {
      map['catalog_event_id'] = Variable<String>(catalogEventId.value);
    }
    if (issuedCount.present) {
      map['issued_count'] = Variable<int>(issuedCount.value);
    }
    if (issuedAt.present) {
      map['issued_at'] = Variable<int>(issuedAt.value);
    }
    if (validFrom.present) {
      map['valid_from'] = Variable<int>(validFrom.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<int>(expiresAt.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (timezoneSnapshot.present) {
      map['timezone_snapshot'] = Variable<String>(timezoneSnapshot.value);
    }
    if (validityLabelSnapshot.present) {
      map['validity_label_snapshot'] = Variable<String>(
        validityLabelSnapshot.value,
      );
    }
    if (paper.present) {
      map['paper'] = Variable<String>(paper.value);
    }
    if (templateVersion.present) {
      map['template_version'] = Variable<String>(templateVersion.value);
    }
    if (businessEventId.present) {
      map['business_event_id'] = Variable<String>(businessEventId.value);
    }
    if (businessNameSnapshot.present) {
      map['business_name_snapshot'] = Variable<String>(
        businessNameSnapshot.value,
      );
    }
    if (businessDescriptionSnapshot.present) {
      map['business_description_snapshot'] = Variable<String>(
        businessDescriptionSnapshot.value,
      );
    }
    if (businessAddressSnapshot.present) {
      map['business_address_snapshot'] = Variable<String>(
        businessAddressSnapshot.value,
      );
    }
    if (businessOpeningHoursSnapshot.present) {
      map['business_opening_hours_snapshot'] = Variable<String>(
        businessOpeningHoursSnapshot.value,
      );
    }
    if (businessPhoneSnapshot.present) {
      map['business_phone_snapshot'] = Variable<String>(
        businessPhoneSnapshot.value,
      );
    }
    if (businessGoogleMapsUrlSnapshot.present) {
      map['business_google_maps_url_snapshot'] = Variable<String>(
        businessGoogleMapsUrlSnapshot.value,
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CouponBatchesCompanion(')
          ..write('batchId: $batchId, ')
          ..write('issuanceId: $issuanceId, ')
          ..write('position: $position, ')
          ..write('name: $name, ')
          ..write('distributorId: $distributorId, ')
          ..write('distributorNameSnapshot: $distributorNameSnapshot, ')
          ..write('catalogEventId: $catalogEventId, ')
          ..write('issuedCount: $issuedCount, ')
          ..write('issuedAt: $issuedAt, ')
          ..write('validFrom: $validFrom, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('timezoneSnapshot: $timezoneSnapshot, ')
          ..write('validityLabelSnapshot: $validityLabelSnapshot, ')
          ..write('paper: $paper, ')
          ..write('templateVersion: $templateVersion, ')
          ..write('businessEventId: $businessEventId, ')
          ..write('businessNameSnapshot: $businessNameSnapshot, ')
          ..write('businessDescriptionSnapshot: $businessDescriptionSnapshot, ')
          ..write('businessAddressSnapshot: $businessAddressSnapshot, ')
          ..write(
            'businessOpeningHoursSnapshot: $businessOpeningHoursSnapshot, ',
          )
          ..write('businessPhoneSnapshot: $businessPhoneSnapshot, ')
          ..write(
            'businessGoogleMapsUrlSnapshot: $businessGoogleMapsUrlSnapshot, ',
          )
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CouponBatchPromotionsTable extends CouponBatchPromotions
    with TableInfo<$CouponBatchPromotionsTable, CouponBatchPromotion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CouponBatchPromotionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _batchPromotionIdMeta = const VerificationMeta(
    'batchPromotionId',
  );
  @override
  late final GeneratedColumn<String> batchPromotionId = GeneratedColumn<String>(
    'batch_promotion_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
    'batch_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES coupon_batches (batch_id)',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    check: () => ComparableExpr(position).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _campaignIdMeta = const VerificationMeta(
    'campaignId',
  );
  @override
  late final GeneratedColumn<String> campaignId = GeneratedColumn<String>(
    'campaign_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES campaigns (campaign_id)',
    ),
  );
  static const VerificationMeta _benefitIdSnapshotMeta = const VerificationMeta(
    'benefitIdSnapshot',
  );
  @override
  late final GeneratedColumn<String> benefitIdSnapshot =
      GeneratedColumn<String>(
        'benefit_id_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES benefits (benefit_id)',
        ),
      );
  static const VerificationMeta _catalogEventIdMeta = const VerificationMeta(
    'catalogEventId',
  );
  @override
  late final GeneratedColumn<String> catalogEventId = GeneratedColumn<String>(
    'catalog_event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES events (event_id)',
    ),
  );
  static const VerificationMeta _campaignNameSnapshotMeta =
      const VerificationMeta('campaignNameSnapshot');
  @override
  late final GeneratedColumn<String> campaignNameSnapshot =
      GeneratedColumn<String>(
        'campaign_name_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _benefitNameSnapshotMeta =
      const VerificationMeta('benefitNameSnapshot');
  @override
  late final GeneratedColumn<String> benefitNameSnapshot =
      GeneratedColumn<String>(
        'benefit_name_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _benefitDescriptionSnapshotMeta =
      const VerificationMeta('benefitDescriptionSnapshot');
  @override
  late final GeneratedColumn<String> benefitDescriptionSnapshot =
      GeneratedColumn<String>(
        'benefit_description_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _termsSnapshotMeta = const VerificationMeta(
    'termsSnapshot',
  );
  @override
  late final GeneratedColumn<String> termsSnapshot = GeneratedColumn<String>(
    'terms_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _issuedCountMeta = const VerificationMeta(
    'issuedCount',
  );
  @override
  late final GeneratedColumn<int> issuedCount = GeneratedColumn<int>(
    'issued_count',
    aliasedName,
    false,
    check: () => ComparableExpr(issuedCount).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    batchPromotionId,
    batchId,
    position,
    campaignId,
    benefitIdSnapshot,
    catalogEventId,
    campaignNameSnapshot,
    benefitNameSnapshot,
    benefitDescriptionSnapshot,
    termsSnapshot,
    issuedCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'coupon_batch_promotions';
  @override
  VerificationContext validateIntegrity(
    Insertable<CouponBatchPromotion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('batch_promotion_id')) {
      context.handle(
        _batchPromotionIdMeta,
        batchPromotionId.isAcceptableOrUnknown(
          data['batch_promotion_id']!,
          _batchPromotionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_batchPromotionIdMeta);
    }
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_batchIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('campaign_id')) {
      context.handle(
        _campaignIdMeta,
        campaignId.isAcceptableOrUnknown(data['campaign_id']!, _campaignIdMeta),
      );
    } else if (isInserting) {
      context.missing(_campaignIdMeta);
    }
    if (data.containsKey('benefit_id_snapshot')) {
      context.handle(
        _benefitIdSnapshotMeta,
        benefitIdSnapshot.isAcceptableOrUnknown(
          data['benefit_id_snapshot']!,
          _benefitIdSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_benefitIdSnapshotMeta);
    }
    if (data.containsKey('catalog_event_id')) {
      context.handle(
        _catalogEventIdMeta,
        catalogEventId.isAcceptableOrUnknown(
          data['catalog_event_id']!,
          _catalogEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_catalogEventIdMeta);
    }
    if (data.containsKey('campaign_name_snapshot')) {
      context.handle(
        _campaignNameSnapshotMeta,
        campaignNameSnapshot.isAcceptableOrUnknown(
          data['campaign_name_snapshot']!,
          _campaignNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_campaignNameSnapshotMeta);
    }
    if (data.containsKey('benefit_name_snapshot')) {
      context.handle(
        _benefitNameSnapshotMeta,
        benefitNameSnapshot.isAcceptableOrUnknown(
          data['benefit_name_snapshot']!,
          _benefitNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_benefitNameSnapshotMeta);
    }
    if (data.containsKey('benefit_description_snapshot')) {
      context.handle(
        _benefitDescriptionSnapshotMeta,
        benefitDescriptionSnapshot.isAcceptableOrUnknown(
          data['benefit_description_snapshot']!,
          _benefitDescriptionSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_benefitDescriptionSnapshotMeta);
    }
    if (data.containsKey('terms_snapshot')) {
      context.handle(
        _termsSnapshotMeta,
        termsSnapshot.isAcceptableOrUnknown(
          data['terms_snapshot']!,
          _termsSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_termsSnapshotMeta);
    }
    if (data.containsKey('issued_count')) {
      context.handle(
        _issuedCountMeta,
        issuedCount.isAcceptableOrUnknown(
          data['issued_count']!,
          _issuedCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_issuedCountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {batchPromotionId};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {batchId, campaignId},
    {batchId, position},
  ];
  @override
  CouponBatchPromotion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CouponBatchPromotion(
      batchPromotionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_promotion_id'],
      )!,
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      campaignId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}campaign_id'],
      )!,
      benefitIdSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}benefit_id_snapshot'],
      )!,
      catalogEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catalog_event_id'],
      )!,
      campaignNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}campaign_name_snapshot'],
      )!,
      benefitNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}benefit_name_snapshot'],
      )!,
      benefitDescriptionSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}benefit_description_snapshot'],
      )!,
      termsSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}terms_snapshot'],
      )!,
      issuedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}issued_count'],
      )!,
    );
  }

  @override
  $CouponBatchPromotionsTable createAlias(String alias) {
    return $CouponBatchPromotionsTable(attachedDatabase, alias);
  }
}

class CouponBatchPromotion extends DataClass
    implements Insertable<CouponBatchPromotion> {
  final String batchPromotionId;
  final String batchId;
  final int position;
  final String campaignId;
  final String benefitIdSnapshot;
  final String catalogEventId;
  final String campaignNameSnapshot;
  final String benefitNameSnapshot;
  final String benefitDescriptionSnapshot;
  final String termsSnapshot;
  final int issuedCount;
  const CouponBatchPromotion({
    required this.batchPromotionId,
    required this.batchId,
    required this.position,
    required this.campaignId,
    required this.benefitIdSnapshot,
    required this.catalogEventId,
    required this.campaignNameSnapshot,
    required this.benefitNameSnapshot,
    required this.benefitDescriptionSnapshot,
    required this.termsSnapshot,
    required this.issuedCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['batch_promotion_id'] = Variable<String>(batchPromotionId);
    map['batch_id'] = Variable<String>(batchId);
    map['position'] = Variable<int>(position);
    map['campaign_id'] = Variable<String>(campaignId);
    map['benefit_id_snapshot'] = Variable<String>(benefitIdSnapshot);
    map['catalog_event_id'] = Variable<String>(catalogEventId);
    map['campaign_name_snapshot'] = Variable<String>(campaignNameSnapshot);
    map['benefit_name_snapshot'] = Variable<String>(benefitNameSnapshot);
    map['benefit_description_snapshot'] = Variable<String>(
      benefitDescriptionSnapshot,
    );
    map['terms_snapshot'] = Variable<String>(termsSnapshot);
    map['issued_count'] = Variable<int>(issuedCount);
    return map;
  }

  CouponBatchPromotionsCompanion toCompanion(bool nullToAbsent) {
    return CouponBatchPromotionsCompanion(
      batchPromotionId: Value(batchPromotionId),
      batchId: Value(batchId),
      position: Value(position),
      campaignId: Value(campaignId),
      benefitIdSnapshot: Value(benefitIdSnapshot),
      catalogEventId: Value(catalogEventId),
      campaignNameSnapshot: Value(campaignNameSnapshot),
      benefitNameSnapshot: Value(benefitNameSnapshot),
      benefitDescriptionSnapshot: Value(benefitDescriptionSnapshot),
      termsSnapshot: Value(termsSnapshot),
      issuedCount: Value(issuedCount),
    );
  }

  factory CouponBatchPromotion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CouponBatchPromotion(
      batchPromotionId: serializer.fromJson<String>(json['batchPromotionId']),
      batchId: serializer.fromJson<String>(json['batchId']),
      position: serializer.fromJson<int>(json['position']),
      campaignId: serializer.fromJson<String>(json['campaignId']),
      benefitIdSnapshot: serializer.fromJson<String>(json['benefitIdSnapshot']),
      catalogEventId: serializer.fromJson<String>(json['catalogEventId']),
      campaignNameSnapshot: serializer.fromJson<String>(
        json['campaignNameSnapshot'],
      ),
      benefitNameSnapshot: serializer.fromJson<String>(
        json['benefitNameSnapshot'],
      ),
      benefitDescriptionSnapshot: serializer.fromJson<String>(
        json['benefitDescriptionSnapshot'],
      ),
      termsSnapshot: serializer.fromJson<String>(json['termsSnapshot']),
      issuedCount: serializer.fromJson<int>(json['issuedCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'batchPromotionId': serializer.toJson<String>(batchPromotionId),
      'batchId': serializer.toJson<String>(batchId),
      'position': serializer.toJson<int>(position),
      'campaignId': serializer.toJson<String>(campaignId),
      'benefitIdSnapshot': serializer.toJson<String>(benefitIdSnapshot),
      'catalogEventId': serializer.toJson<String>(catalogEventId),
      'campaignNameSnapshot': serializer.toJson<String>(campaignNameSnapshot),
      'benefitNameSnapshot': serializer.toJson<String>(benefitNameSnapshot),
      'benefitDescriptionSnapshot': serializer.toJson<String>(
        benefitDescriptionSnapshot,
      ),
      'termsSnapshot': serializer.toJson<String>(termsSnapshot),
      'issuedCount': serializer.toJson<int>(issuedCount),
    };
  }

  CouponBatchPromotion copyWith({
    String? batchPromotionId,
    String? batchId,
    int? position,
    String? campaignId,
    String? benefitIdSnapshot,
    String? catalogEventId,
    String? campaignNameSnapshot,
    String? benefitNameSnapshot,
    String? benefitDescriptionSnapshot,
    String? termsSnapshot,
    int? issuedCount,
  }) => CouponBatchPromotion(
    batchPromotionId: batchPromotionId ?? this.batchPromotionId,
    batchId: batchId ?? this.batchId,
    position: position ?? this.position,
    campaignId: campaignId ?? this.campaignId,
    benefitIdSnapshot: benefitIdSnapshot ?? this.benefitIdSnapshot,
    catalogEventId: catalogEventId ?? this.catalogEventId,
    campaignNameSnapshot: campaignNameSnapshot ?? this.campaignNameSnapshot,
    benefitNameSnapshot: benefitNameSnapshot ?? this.benefitNameSnapshot,
    benefitDescriptionSnapshot:
        benefitDescriptionSnapshot ?? this.benefitDescriptionSnapshot,
    termsSnapshot: termsSnapshot ?? this.termsSnapshot,
    issuedCount: issuedCount ?? this.issuedCount,
  );
  CouponBatchPromotion copyWithCompanion(CouponBatchPromotionsCompanion data) {
    return CouponBatchPromotion(
      batchPromotionId: data.batchPromotionId.present
          ? data.batchPromotionId.value
          : this.batchPromotionId,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      position: data.position.present ? data.position.value : this.position,
      campaignId: data.campaignId.present
          ? data.campaignId.value
          : this.campaignId,
      benefitIdSnapshot: data.benefitIdSnapshot.present
          ? data.benefitIdSnapshot.value
          : this.benefitIdSnapshot,
      catalogEventId: data.catalogEventId.present
          ? data.catalogEventId.value
          : this.catalogEventId,
      campaignNameSnapshot: data.campaignNameSnapshot.present
          ? data.campaignNameSnapshot.value
          : this.campaignNameSnapshot,
      benefitNameSnapshot: data.benefitNameSnapshot.present
          ? data.benefitNameSnapshot.value
          : this.benefitNameSnapshot,
      benefitDescriptionSnapshot: data.benefitDescriptionSnapshot.present
          ? data.benefitDescriptionSnapshot.value
          : this.benefitDescriptionSnapshot,
      termsSnapshot: data.termsSnapshot.present
          ? data.termsSnapshot.value
          : this.termsSnapshot,
      issuedCount: data.issuedCount.present
          ? data.issuedCount.value
          : this.issuedCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CouponBatchPromotion(')
          ..write('batchPromotionId: $batchPromotionId, ')
          ..write('batchId: $batchId, ')
          ..write('position: $position, ')
          ..write('campaignId: $campaignId, ')
          ..write('benefitIdSnapshot: $benefitIdSnapshot, ')
          ..write('catalogEventId: $catalogEventId, ')
          ..write('campaignNameSnapshot: $campaignNameSnapshot, ')
          ..write('benefitNameSnapshot: $benefitNameSnapshot, ')
          ..write('benefitDescriptionSnapshot: $benefitDescriptionSnapshot, ')
          ..write('termsSnapshot: $termsSnapshot, ')
          ..write('issuedCount: $issuedCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    batchPromotionId,
    batchId,
    position,
    campaignId,
    benefitIdSnapshot,
    catalogEventId,
    campaignNameSnapshot,
    benefitNameSnapshot,
    benefitDescriptionSnapshot,
    termsSnapshot,
    issuedCount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CouponBatchPromotion &&
          other.batchPromotionId == this.batchPromotionId &&
          other.batchId == this.batchId &&
          other.position == this.position &&
          other.campaignId == this.campaignId &&
          other.benefitIdSnapshot == this.benefitIdSnapshot &&
          other.catalogEventId == this.catalogEventId &&
          other.campaignNameSnapshot == this.campaignNameSnapshot &&
          other.benefitNameSnapshot == this.benefitNameSnapshot &&
          other.benefitDescriptionSnapshot == this.benefitDescriptionSnapshot &&
          other.termsSnapshot == this.termsSnapshot &&
          other.issuedCount == this.issuedCount);
}

class CouponBatchPromotionsCompanion
    extends UpdateCompanion<CouponBatchPromotion> {
  final Value<String> batchPromotionId;
  final Value<String> batchId;
  final Value<int> position;
  final Value<String> campaignId;
  final Value<String> benefitIdSnapshot;
  final Value<String> catalogEventId;
  final Value<String> campaignNameSnapshot;
  final Value<String> benefitNameSnapshot;
  final Value<String> benefitDescriptionSnapshot;
  final Value<String> termsSnapshot;
  final Value<int> issuedCount;
  final Value<int> rowid;
  const CouponBatchPromotionsCompanion({
    this.batchPromotionId = const Value.absent(),
    this.batchId = const Value.absent(),
    this.position = const Value.absent(),
    this.campaignId = const Value.absent(),
    this.benefitIdSnapshot = const Value.absent(),
    this.catalogEventId = const Value.absent(),
    this.campaignNameSnapshot = const Value.absent(),
    this.benefitNameSnapshot = const Value.absent(),
    this.benefitDescriptionSnapshot = const Value.absent(),
    this.termsSnapshot = const Value.absent(),
    this.issuedCount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CouponBatchPromotionsCompanion.insert({
    required String batchPromotionId,
    required String batchId,
    required int position,
    required String campaignId,
    required String benefitIdSnapshot,
    required String catalogEventId,
    required String campaignNameSnapshot,
    required String benefitNameSnapshot,
    required String benefitDescriptionSnapshot,
    required String termsSnapshot,
    required int issuedCount,
    this.rowid = const Value.absent(),
  }) : batchPromotionId = Value(batchPromotionId),
       batchId = Value(batchId),
       position = Value(position),
       campaignId = Value(campaignId),
       benefitIdSnapshot = Value(benefitIdSnapshot),
       catalogEventId = Value(catalogEventId),
       campaignNameSnapshot = Value(campaignNameSnapshot),
       benefitNameSnapshot = Value(benefitNameSnapshot),
       benefitDescriptionSnapshot = Value(benefitDescriptionSnapshot),
       termsSnapshot = Value(termsSnapshot),
       issuedCount = Value(issuedCount);
  static Insertable<CouponBatchPromotion> custom({
    Expression<String>? batchPromotionId,
    Expression<String>? batchId,
    Expression<int>? position,
    Expression<String>? campaignId,
    Expression<String>? benefitIdSnapshot,
    Expression<String>? catalogEventId,
    Expression<String>? campaignNameSnapshot,
    Expression<String>? benefitNameSnapshot,
    Expression<String>? benefitDescriptionSnapshot,
    Expression<String>? termsSnapshot,
    Expression<int>? issuedCount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (batchPromotionId != null) 'batch_promotion_id': batchPromotionId,
      if (batchId != null) 'batch_id': batchId,
      if (position != null) 'position': position,
      if (campaignId != null) 'campaign_id': campaignId,
      if (benefitIdSnapshot != null) 'benefit_id_snapshot': benefitIdSnapshot,
      if (catalogEventId != null) 'catalog_event_id': catalogEventId,
      if (campaignNameSnapshot != null)
        'campaign_name_snapshot': campaignNameSnapshot,
      if (benefitNameSnapshot != null)
        'benefit_name_snapshot': benefitNameSnapshot,
      if (benefitDescriptionSnapshot != null)
        'benefit_description_snapshot': benefitDescriptionSnapshot,
      if (termsSnapshot != null) 'terms_snapshot': termsSnapshot,
      if (issuedCount != null) 'issued_count': issuedCount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CouponBatchPromotionsCompanion copyWith({
    Value<String>? batchPromotionId,
    Value<String>? batchId,
    Value<int>? position,
    Value<String>? campaignId,
    Value<String>? benefitIdSnapshot,
    Value<String>? catalogEventId,
    Value<String>? campaignNameSnapshot,
    Value<String>? benefitNameSnapshot,
    Value<String>? benefitDescriptionSnapshot,
    Value<String>? termsSnapshot,
    Value<int>? issuedCount,
    Value<int>? rowid,
  }) {
    return CouponBatchPromotionsCompanion(
      batchPromotionId: batchPromotionId ?? this.batchPromotionId,
      batchId: batchId ?? this.batchId,
      position: position ?? this.position,
      campaignId: campaignId ?? this.campaignId,
      benefitIdSnapshot: benefitIdSnapshot ?? this.benefitIdSnapshot,
      catalogEventId: catalogEventId ?? this.catalogEventId,
      campaignNameSnapshot: campaignNameSnapshot ?? this.campaignNameSnapshot,
      benefitNameSnapshot: benefitNameSnapshot ?? this.benefitNameSnapshot,
      benefitDescriptionSnapshot:
          benefitDescriptionSnapshot ?? this.benefitDescriptionSnapshot,
      termsSnapshot: termsSnapshot ?? this.termsSnapshot,
      issuedCount: issuedCount ?? this.issuedCount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (batchPromotionId.present) {
      map['batch_promotion_id'] = Variable<String>(batchPromotionId.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (campaignId.present) {
      map['campaign_id'] = Variable<String>(campaignId.value);
    }
    if (benefitIdSnapshot.present) {
      map['benefit_id_snapshot'] = Variable<String>(benefitIdSnapshot.value);
    }
    if (catalogEventId.present) {
      map['catalog_event_id'] = Variable<String>(catalogEventId.value);
    }
    if (campaignNameSnapshot.present) {
      map['campaign_name_snapshot'] = Variable<String>(
        campaignNameSnapshot.value,
      );
    }
    if (benefitNameSnapshot.present) {
      map['benefit_name_snapshot'] = Variable<String>(
        benefitNameSnapshot.value,
      );
    }
    if (benefitDescriptionSnapshot.present) {
      map['benefit_description_snapshot'] = Variable<String>(
        benefitDescriptionSnapshot.value,
      );
    }
    if (termsSnapshot.present) {
      map['terms_snapshot'] = Variable<String>(termsSnapshot.value);
    }
    if (issuedCount.present) {
      map['issued_count'] = Variable<int>(issuedCount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CouponBatchPromotionsCompanion(')
          ..write('batchPromotionId: $batchPromotionId, ')
          ..write('batchId: $batchId, ')
          ..write('position: $position, ')
          ..write('campaignId: $campaignId, ')
          ..write('benefitIdSnapshot: $benefitIdSnapshot, ')
          ..write('catalogEventId: $catalogEventId, ')
          ..write('campaignNameSnapshot: $campaignNameSnapshot, ')
          ..write('benefitNameSnapshot: $benefitNameSnapshot, ')
          ..write('benefitDescriptionSnapshot: $benefitDescriptionSnapshot, ')
          ..write('termsSnapshot: $termsSnapshot, ')
          ..write('issuedCount: $issuedCount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CouponsTable extends Coupons with TableInfo<$CouponsTable, Coupon> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CouponsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _couponIdMeta = const VerificationMeta(
    'couponId',
  );
  @override
  late final GeneratedColumn<String> couponId = GeneratedColumn<String>(
    'coupon_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _batchPromotionIdMeta = const VerificationMeta(
    'batchPromotionId',
  );
  @override
  late final GeneratedColumn<String> batchPromotionId = GeneratedColumn<String>(
    'batch_promotion_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES coupon_batch_promotions (batch_promotion_id)',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    check: () => ComparableExpr(position).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _folioMeta = const VerificationMeta('folio');
  @override
  late final GeneratedColumn<String> folio = GeneratedColumn<String>(
    'folio',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _tokenMeta = const VerificationMeta('token');
  @override
  late final GeneratedColumn<String> token = GeneratedColumn<String>(
    'token',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    check: () => status.isIn(['available', 'redeemed']),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    couponId,
    batchPromotionId,
    position,
    folio,
    token,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'coupons';
  @override
  VerificationContext validateIntegrity(
    Insertable<Coupon> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('coupon_id')) {
      context.handle(
        _couponIdMeta,
        couponId.isAcceptableOrUnknown(data['coupon_id']!, _couponIdMeta),
      );
    } else if (isInserting) {
      context.missing(_couponIdMeta);
    }
    if (data.containsKey('batch_promotion_id')) {
      context.handle(
        _batchPromotionIdMeta,
        batchPromotionId.isAcceptableOrUnknown(
          data['batch_promotion_id']!,
          _batchPromotionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_batchPromotionIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('folio')) {
      context.handle(
        _folioMeta,
        folio.isAcceptableOrUnknown(data['folio']!, _folioMeta),
      );
    } else if (isInserting) {
      context.missing(_folioMeta);
    }
    if (data.containsKey('token')) {
      context.handle(
        _tokenMeta,
        token.isAcceptableOrUnknown(data['token']!, _tokenMeta),
      );
    } else if (isInserting) {
      context.missing(_tokenMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {couponId};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {batchPromotionId, position},
  ];
  @override
  Coupon map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Coupon(
      couponId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}coupon_id'],
      )!,
      batchPromotionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_promotion_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      folio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}folio'],
      )!,
      token: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}token'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $CouponsTable createAlias(String alias) {
    return $CouponsTable(attachedDatabase, alias);
  }
}

class Coupon extends DataClass implements Insertable<Coupon> {
  final String couponId;
  final String batchPromotionId;
  final int position;
  final String folio;
  final String token;
  final String status;
  const Coupon({
    required this.couponId,
    required this.batchPromotionId,
    required this.position,
    required this.folio,
    required this.token,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['coupon_id'] = Variable<String>(couponId);
    map['batch_promotion_id'] = Variable<String>(batchPromotionId);
    map['position'] = Variable<int>(position);
    map['folio'] = Variable<String>(folio);
    map['token'] = Variable<String>(token);
    map['status'] = Variable<String>(status);
    return map;
  }

  CouponsCompanion toCompanion(bool nullToAbsent) {
    return CouponsCompanion(
      couponId: Value(couponId),
      batchPromotionId: Value(batchPromotionId),
      position: Value(position),
      folio: Value(folio),
      token: Value(token),
      status: Value(status),
    );
  }

  factory Coupon.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Coupon(
      couponId: serializer.fromJson<String>(json['couponId']),
      batchPromotionId: serializer.fromJson<String>(json['batchPromotionId']),
      position: serializer.fromJson<int>(json['position']),
      folio: serializer.fromJson<String>(json['folio']),
      token: serializer.fromJson<String>(json['token']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'couponId': serializer.toJson<String>(couponId),
      'batchPromotionId': serializer.toJson<String>(batchPromotionId),
      'position': serializer.toJson<int>(position),
      'folio': serializer.toJson<String>(folio),
      'token': serializer.toJson<String>(token),
      'status': serializer.toJson<String>(status),
    };
  }

  Coupon copyWith({
    String? couponId,
    String? batchPromotionId,
    int? position,
    String? folio,
    String? token,
    String? status,
  }) => Coupon(
    couponId: couponId ?? this.couponId,
    batchPromotionId: batchPromotionId ?? this.batchPromotionId,
    position: position ?? this.position,
    folio: folio ?? this.folio,
    token: token ?? this.token,
    status: status ?? this.status,
  );
  Coupon copyWithCompanion(CouponsCompanion data) {
    return Coupon(
      couponId: data.couponId.present ? data.couponId.value : this.couponId,
      batchPromotionId: data.batchPromotionId.present
          ? data.batchPromotionId.value
          : this.batchPromotionId,
      position: data.position.present ? data.position.value : this.position,
      folio: data.folio.present ? data.folio.value : this.folio,
      token: data.token.present ? data.token.value : this.token,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Coupon(')
          ..write('couponId: $couponId, ')
          ..write('batchPromotionId: $batchPromotionId, ')
          ..write('position: $position, ')
          ..write('folio: $folio, ')
          ..write('token: $token, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(couponId, batchPromotionId, position, folio, token, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Coupon &&
          other.couponId == this.couponId &&
          other.batchPromotionId == this.batchPromotionId &&
          other.position == this.position &&
          other.folio == this.folio &&
          other.token == this.token &&
          other.status == this.status);
}

class CouponsCompanion extends UpdateCompanion<Coupon> {
  final Value<String> couponId;
  final Value<String> batchPromotionId;
  final Value<int> position;
  final Value<String> folio;
  final Value<String> token;
  final Value<String> status;
  final Value<int> rowid;
  const CouponsCompanion({
    this.couponId = const Value.absent(),
    this.batchPromotionId = const Value.absent(),
    this.position = const Value.absent(),
    this.folio = const Value.absent(),
    this.token = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CouponsCompanion.insert({
    required String couponId,
    required String batchPromotionId,
    required int position,
    required String folio,
    required String token,
    required String status,
    this.rowid = const Value.absent(),
  }) : couponId = Value(couponId),
       batchPromotionId = Value(batchPromotionId),
       position = Value(position),
       folio = Value(folio),
       token = Value(token),
       status = Value(status);
  static Insertable<Coupon> custom({
    Expression<String>? couponId,
    Expression<String>? batchPromotionId,
    Expression<int>? position,
    Expression<String>? folio,
    Expression<String>? token,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (couponId != null) 'coupon_id': couponId,
      if (batchPromotionId != null) 'batch_promotion_id': batchPromotionId,
      if (position != null) 'position': position,
      if (folio != null) 'folio': folio,
      if (token != null) 'token': token,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CouponsCompanion copyWith({
    Value<String>? couponId,
    Value<String>? batchPromotionId,
    Value<int>? position,
    Value<String>? folio,
    Value<String>? token,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return CouponsCompanion(
      couponId: couponId ?? this.couponId,
      batchPromotionId: batchPromotionId ?? this.batchPromotionId,
      position: position ?? this.position,
      folio: folio ?? this.folio,
      token: token ?? this.token,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (couponId.present) {
      map['coupon_id'] = Variable<String>(couponId.value);
    }
    if (batchPromotionId.present) {
      map['batch_promotion_id'] = Variable<String>(batchPromotionId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (folio.present) {
      map['folio'] = Variable<String>(folio.value);
    }
    if (token.present) {
      map['token'] = Variable<String>(token.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CouponsCompanion(')
          ..write('couponId: $couponId, ')
          ..write('batchPromotionId: $batchPromotionId, ')
          ..write('position: $position, ')
          ..write('folio: $folio, ')
          ..write('token: $token, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BusinessProfilesTable extends BusinessProfiles
    with TableInfo<$BusinessProfilesTable, BusinessProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BusinessProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    check: () => id.equals('main'),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    check: () => ComparableExpr(
      StringExpressionOperators(name).trim().length,
    ).isBiggerThanValue(0),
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openingHoursMeta = const VerificationMeta(
    'openingHours',
  );
  @override
  late final GeneratedColumn<String> openingHours = GeneratedColumn<String>(
    'opening_hours',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _googleMapsUrlMeta = const VerificationMeta(
    'googleMapsUrl',
  );
  @override
  late final GeneratedColumn<String> googleMapsUrl = GeneratedColumn<String>(
    'google_maps_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    check: () => ComparableExpr(version).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdEventIdMeta = const VerificationMeta(
    'createdEventId',
  );
  @override
  late final GeneratedColumn<String> createdEventId = GeneratedColumn<String>(
    'created_event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES events (event_id)',
    ),
  );
  static const VerificationMeta _lastEventIdMeta = const VerificationMeta(
    'lastEventId',
  );
  @override
  late final GeneratedColumn<String> lastEventId = GeneratedColumn<String>(
    'last_event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES events (event_id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    address,
    openingHours,
    phone,
    googleMapsUrl,
    version,
    createdAt,
    updatedAt,
    createdEventId,
    lastEventId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'business_profile';
  @override
  VerificationContext validateIntegrity(
    Insertable<BusinessProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('opening_hours')) {
      context.handle(
        _openingHoursMeta,
        openingHours.isAcceptableOrUnknown(
          data['opening_hours']!,
          _openingHoursMeta,
        ),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('google_maps_url')) {
      context.handle(
        _googleMapsUrlMeta,
        googleMapsUrl.isAcceptableOrUnknown(
          data['google_maps_url']!,
          _googleMapsUrlMeta,
        ),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('created_event_id')) {
      context.handle(
        _createdEventIdMeta,
        createdEventId.isAcceptableOrUnknown(
          data['created_event_id']!,
          _createdEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdEventIdMeta);
    }
    if (data.containsKey('last_event_id')) {
      context.handle(
        _lastEventIdMeta,
        lastEventId.isAcceptableOrUnknown(
          data['last_event_id']!,
          _lastEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastEventIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BusinessProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BusinessProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      openingHours: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}opening_hours'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      googleMapsUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}google_maps_url'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      createdEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_event_id'],
      )!,
      lastEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_event_id'],
      )!,
    );
  }

  @override
  $BusinessProfilesTable createAlias(String alias) {
    return $BusinessProfilesTable(attachedDatabase, alias);
  }
}

class BusinessProfile extends DataClass implements Insertable<BusinessProfile> {
  final String id;
  final String name;
  final String? description;
  final String? address;
  final String? openingHours;
  final String? phone;
  final String? googleMapsUrl;
  final int version;
  final int createdAt;
  final int updatedAt;
  final String createdEventId;
  final String lastEventId;
  const BusinessProfile({
    required this.id,
    required this.name,
    this.description,
    this.address,
    this.openingHours,
    this.phone,
    this.googleMapsUrl,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    required this.createdEventId,
    required this.lastEventId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || openingHours != null) {
      map['opening_hours'] = Variable<String>(openingHours);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || googleMapsUrl != null) {
      map['google_maps_url'] = Variable<String>(googleMapsUrl);
    }
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['created_event_id'] = Variable<String>(createdEventId);
    map['last_event_id'] = Variable<String>(lastEventId);
    return map;
  }

  BusinessProfilesCompanion toCompanion(bool nullToAbsent) {
    return BusinessProfilesCompanion(
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      openingHours: openingHours == null && nullToAbsent
          ? const Value.absent()
          : Value(openingHours),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      googleMapsUrl: googleMapsUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(googleMapsUrl),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdEventId: Value(createdEventId),
      lastEventId: Value(lastEventId),
    );
  }

  factory BusinessProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BusinessProfile(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      address: serializer.fromJson<String?>(json['address']),
      openingHours: serializer.fromJson<String?>(json['openingHours']),
      phone: serializer.fromJson<String?>(json['phone']),
      googleMapsUrl: serializer.fromJson<String?>(json['googleMapsUrl']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      createdEventId: serializer.fromJson<String>(json['createdEventId']),
      lastEventId: serializer.fromJson<String>(json['lastEventId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'address': serializer.toJson<String?>(address),
      'openingHours': serializer.toJson<String?>(openingHours),
      'phone': serializer.toJson<String?>(phone),
      'googleMapsUrl': serializer.toJson<String?>(googleMapsUrl),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'createdEventId': serializer.toJson<String>(createdEventId),
      'lastEventId': serializer.toJson<String>(lastEventId),
    };
  }

  BusinessProfile copyWith({
    String? id,
    String? name,
    Value<String?> description = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> openingHours = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<String?> googleMapsUrl = const Value.absent(),
    int? version,
    int? createdAt,
    int? updatedAt,
    String? createdEventId,
    String? lastEventId,
  }) => BusinessProfile(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    address: address.present ? address.value : this.address,
    openingHours: openingHours.present ? openingHours.value : this.openingHours,
    phone: phone.present ? phone.value : this.phone,
    googleMapsUrl: googleMapsUrl.present
        ? googleMapsUrl.value
        : this.googleMapsUrl,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    createdEventId: createdEventId ?? this.createdEventId,
    lastEventId: lastEventId ?? this.lastEventId,
  );
  BusinessProfile copyWithCompanion(BusinessProfilesCompanion data) {
    return BusinessProfile(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      address: data.address.present ? data.address.value : this.address,
      openingHours: data.openingHours.present
          ? data.openingHours.value
          : this.openingHours,
      phone: data.phone.present ? data.phone.value : this.phone,
      googleMapsUrl: data.googleMapsUrl.present
          ? data.googleMapsUrl.value
          : this.googleMapsUrl,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdEventId: data.createdEventId.present
          ? data.createdEventId.value
          : this.createdEventId,
      lastEventId: data.lastEventId.present
          ? data.lastEventId.value
          : this.lastEventId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BusinessProfile(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('address: $address, ')
          ..write('openingHours: $openingHours, ')
          ..write('phone: $phone, ')
          ..write('googleMapsUrl: $googleMapsUrl, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdEventId: $createdEventId, ')
          ..write('lastEventId: $lastEventId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    address,
    openingHours,
    phone,
    googleMapsUrl,
    version,
    createdAt,
    updatedAt,
    createdEventId,
    lastEventId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BusinessProfile &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.address == this.address &&
          other.openingHours == this.openingHours &&
          other.phone == this.phone &&
          other.googleMapsUrl == this.googleMapsUrl &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdEventId == this.createdEventId &&
          other.lastEventId == this.lastEventId);
}

class BusinessProfilesCompanion extends UpdateCompanion<BusinessProfile> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<String?> address;
  final Value<String?> openingHours;
  final Value<String?> phone;
  final Value<String?> googleMapsUrl;
  final Value<int> version;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> createdEventId;
  final Value<String> lastEventId;
  final Value<int> rowid;
  const BusinessProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.address = const Value.absent(),
    this.openingHours = const Value.absent(),
    this.phone = const Value.absent(),
    this.googleMapsUrl = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdEventId = const Value.absent(),
    this.lastEventId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BusinessProfilesCompanion.insert({
    required String id,
    required String name,
    this.description = const Value.absent(),
    this.address = const Value.absent(),
    this.openingHours = const Value.absent(),
    this.phone = const Value.absent(),
    this.googleMapsUrl = const Value.absent(),
    required int version,
    required int createdAt,
    required int updatedAt,
    required String createdEventId,
    required String lastEventId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       version = Value(version),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       createdEventId = Value(createdEventId),
       lastEventId = Value(lastEventId);
  static Insertable<BusinessProfile> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? address,
    Expression<String>? openingHours,
    Expression<String>? phone,
    Expression<String>? googleMapsUrl,
    Expression<int>? version,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? createdEventId,
    Expression<String>? lastEventId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (address != null) 'address': address,
      if (openingHours != null) 'opening_hours': openingHours,
      if (phone != null) 'phone': phone,
      if (googleMapsUrl != null) 'google_maps_url': googleMapsUrl,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdEventId != null) 'created_event_id': createdEventId,
      if (lastEventId != null) 'last_event_id': lastEventId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BusinessProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<String?>? address,
    Value<String?>? openingHours,
    Value<String?>? phone,
    Value<String?>? googleMapsUrl,
    Value<int>? version,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? createdEventId,
    Value<String>? lastEventId,
    Value<int>? rowid,
  }) {
    return BusinessProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      address: address ?? this.address,
      openingHours: openingHours ?? this.openingHours,
      phone: phone ?? this.phone,
      googleMapsUrl: googleMapsUrl ?? this.googleMapsUrl,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdEventId: createdEventId ?? this.createdEventId,
      lastEventId: lastEventId ?? this.lastEventId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (openingHours.present) {
      map['opening_hours'] = Variable<String>(openingHours.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (googleMapsUrl.present) {
      map['google_maps_url'] = Variable<String>(googleMapsUrl.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (createdEventId.present) {
      map['created_event_id'] = Variable<String>(createdEventId.value);
    }
    if (lastEventId.present) {
      map['last_event_id'] = Variable<String>(lastEventId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BusinessProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('address: $address, ')
          ..write('openingHours: $openingHours, ')
          ..write('phone: $phone, ')
          ..write('googleMapsUrl: $googleMapsUrl, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdEventId: $createdEventId, ')
          ..write('lastEventId: $lastEventId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RedemptionsTable extends Redemptions
    with TableInfo<$RedemptionsTable, Redemption> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RedemptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _couponIdMeta = const VerificationMeta(
    'couponId',
  );
  @override
  late final GeneratedColumn<String> couponId = GeneratedColumn<String>(
    'coupon_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES coupons (coupon_id)',
    ),
  );
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES events (event_id)',
    ),
  );
  static const VerificationMeta _redeemedAtMeta = const VerificationMeta(
    'redeemedAt',
  );
  @override
  late final GeneratedColumn<int> redeemedAt = GeneratedColumn<int>(
    'redeemed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [couponId, eventId, redeemedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'redemptions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Redemption> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('coupon_id')) {
      context.handle(
        _couponIdMeta,
        couponId.isAcceptableOrUnknown(data['coupon_id']!, _couponIdMeta),
      );
    } else if (isInserting) {
      context.missing(_couponIdMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('redeemed_at')) {
      context.handle(
        _redeemedAtMeta,
        redeemedAt.isAcceptableOrUnknown(data['redeemed_at']!, _redeemedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_redeemedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {couponId};
  @override
  Redemption map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Redemption(
      couponId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}coupon_id'],
      )!,
      eventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_id'],
      )!,
      redeemedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}redeemed_at'],
      )!,
    );
  }

  @override
  $RedemptionsTable createAlias(String alias) {
    return $RedemptionsTable(attachedDatabase, alias);
  }
}

class Redemption extends DataClass implements Insertable<Redemption> {
  final String couponId;
  final String eventId;
  final int redeemedAt;
  const Redemption({
    required this.couponId,
    required this.eventId,
    required this.redeemedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['coupon_id'] = Variable<String>(couponId);
    map['event_id'] = Variable<String>(eventId);
    map['redeemed_at'] = Variable<int>(redeemedAt);
    return map;
  }

  RedemptionsCompanion toCompanion(bool nullToAbsent) {
    return RedemptionsCompanion(
      couponId: Value(couponId),
      eventId: Value(eventId),
      redeemedAt: Value(redeemedAt),
    );
  }

  factory Redemption.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Redemption(
      couponId: serializer.fromJson<String>(json['couponId']),
      eventId: serializer.fromJson<String>(json['eventId']),
      redeemedAt: serializer.fromJson<int>(json['redeemedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'couponId': serializer.toJson<String>(couponId),
      'eventId': serializer.toJson<String>(eventId),
      'redeemedAt': serializer.toJson<int>(redeemedAt),
    };
  }

  Redemption copyWith({String? couponId, String? eventId, int? redeemedAt}) =>
      Redemption(
        couponId: couponId ?? this.couponId,
        eventId: eventId ?? this.eventId,
        redeemedAt: redeemedAt ?? this.redeemedAt,
      );
  Redemption copyWithCompanion(RedemptionsCompanion data) {
    return Redemption(
      couponId: data.couponId.present ? data.couponId.value : this.couponId,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      redeemedAt: data.redeemedAt.present
          ? data.redeemedAt.value
          : this.redeemedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Redemption(')
          ..write('couponId: $couponId, ')
          ..write('eventId: $eventId, ')
          ..write('redeemedAt: $redeemedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(couponId, eventId, redeemedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Redemption &&
          other.couponId == this.couponId &&
          other.eventId == this.eventId &&
          other.redeemedAt == this.redeemedAt);
}

class RedemptionsCompanion extends UpdateCompanion<Redemption> {
  final Value<String> couponId;
  final Value<String> eventId;
  final Value<int> redeemedAt;
  final Value<int> rowid;
  const RedemptionsCompanion({
    this.couponId = const Value.absent(),
    this.eventId = const Value.absent(),
    this.redeemedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RedemptionsCompanion.insert({
    required String couponId,
    required String eventId,
    required int redeemedAt,
    this.rowid = const Value.absent(),
  }) : couponId = Value(couponId),
       eventId = Value(eventId),
       redeemedAt = Value(redeemedAt);
  static Insertable<Redemption> custom({
    Expression<String>? couponId,
    Expression<String>? eventId,
    Expression<int>? redeemedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (couponId != null) 'coupon_id': couponId,
      if (eventId != null) 'event_id': eventId,
      if (redeemedAt != null) 'redeemed_at': redeemedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RedemptionsCompanion copyWith({
    Value<String>? couponId,
    Value<String>? eventId,
    Value<int>? redeemedAt,
    Value<int>? rowid,
  }) {
    return RedemptionsCompanion(
      couponId: couponId ?? this.couponId,
      eventId: eventId ?? this.eventId,
      redeemedAt: redeemedAt ?? this.redeemedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (couponId.present) {
      map['coupon_id'] = Variable<String>(couponId.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (redeemedAt.present) {
      map['redeemed_at'] = Variable<int>(redeemedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RedemptionsCompanion(')
          ..write('couponId: $couponId, ')
          ..write('eventId: $eventId, ')
          ..write('redeemedAt: $redeemedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LocalInstallationsTable localInstallations =
      $LocalInstallationsTable(this);
  late final $EventsTable events = $EventsTable(this);
  late final $DistributorsTable distributors = $DistributorsTable(this);
  late final $BenefitsTable benefits = $BenefitsTable(this);
  late final $CampaignsTable campaigns = $CampaignsTable(this);
  late final $CouponBatchesTable couponBatches = $CouponBatchesTable(this);
  late final $CouponBatchPromotionsTable couponBatchPromotions =
      $CouponBatchPromotionsTable(this);
  late final $CouponsTable coupons = $CouponsTable(this);
  late final $BusinessProfilesTable businessProfiles = $BusinessProfilesTable(
    this,
  );
  late final $RedemptionsTable redemptions = $RedemptionsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    localInstallations,
    events,
    distributors,
    benefits,
    campaigns,
    couponBatches,
    couponBatchPromotions,
    coupons,
    businessProfiles,
    redemptions,
  ];
}

typedef $$LocalInstallationsTableCreateCompanionBuilder =
    LocalInstallationsCompanion Function({
      required String id,
      required String deviceId,
      required String operatorId,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$LocalInstallationsTableUpdateCompanionBuilder =
    LocalInstallationsCompanion Function({
      Value<String> id,
      Value<String> deviceId,
      Value<String> operatorId,
      Value<int> createdAt,
      Value<int> rowid,
    });

final class $$LocalInstallationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LocalInstallationsTable,
          LocalInstallation
        > {
  $$LocalInstallationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$EventsTable, List<Event>> _eventsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.events,
    aliasName: 'local_installations__device_id__events__device_id',
  );

  $$EventsTableProcessedTableManager get eventsRefs {
    final manager = $$EventsTableTableManager($_db, $_db.events).filter(
      (f) => f.deviceId.deviceId.sqlEquals($_itemColumn<String>('device_id')!),
    );

    final cache = $_typedResult.readTableOrNull(_eventsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LocalInstallationsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalInstallationsTable> {
  $$LocalInstallationsTableFilterComposer({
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

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operatorId => $composableBuilder(
    column: $table.operatorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> eventsRefs(
    Expression<bool> Function($$EventsTableFilterComposer f) f,
  ) {
    final $$EventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deviceId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.deviceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableFilterComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LocalInstallationsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalInstallationsTable> {
  $$LocalInstallationsTableOrderingComposer({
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

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operatorId => $composableBuilder(
    column: $table.operatorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalInstallationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalInstallationsTable> {
  $$LocalInstallationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get operatorId => $composableBuilder(
    column: $table.operatorId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> eventsRefs<T extends Object>(
    Expression<T> Function($$EventsTableAnnotationComposer a) f,
  ) {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deviceId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.deviceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableAnnotationComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LocalInstallationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalInstallationsTable,
          LocalInstallation,
          $$LocalInstallationsTableFilterComposer,
          $$LocalInstallationsTableOrderingComposer,
          $$LocalInstallationsTableAnnotationComposer,
          $$LocalInstallationsTableCreateCompanionBuilder,
          $$LocalInstallationsTableUpdateCompanionBuilder,
          (LocalInstallation, $$LocalInstallationsTableReferences),
          LocalInstallation,
          PrefetchHooks Function({bool eventsRefs})
        > {
  $$LocalInstallationsTableTableManager(
    _$AppDatabase db,
    $LocalInstallationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalInstallationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalInstallationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalInstallationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> operatorId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalInstallationsCompanion(
                id: id,
                deviceId: deviceId,
                operatorId: operatorId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String deviceId,
                required String operatorId,
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => LocalInstallationsCompanion.insert(
                id: id,
                deviceId: deviceId,
                operatorId: operatorId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LocalInstallationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({eventsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (eventsRefs) db.events],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (eventsRefs)
                    await $_getPrefetchedData<
                      LocalInstallation,
                      $LocalInstallationsTable,
                      Event
                    >(
                      currentTable: table,
                      referencedTable: $$LocalInstallationsTableReferences
                          ._eventsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$LocalInstallationsTableReferences(
                            db,
                            table,
                            p0,
                          ).eventsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.deviceId == item.deviceId,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$LocalInstallationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalInstallationsTable,
      LocalInstallation,
      $$LocalInstallationsTableFilterComposer,
      $$LocalInstallationsTableOrderingComposer,
      $$LocalInstallationsTableAnnotationComposer,
      $$LocalInstallationsTableCreateCompanionBuilder,
      $$LocalInstallationsTableUpdateCompanionBuilder,
      (LocalInstallation, $$LocalInstallationsTableReferences),
      LocalInstallation,
      PrefetchHooks Function({bool eventsRefs})
    >;
typedef $$EventsTableCreateCompanionBuilder =
    EventsCompanion Function({
      required String eventId,
      required String aggregateType,
      required String aggregateId,
      required String eventType,
      required int payloadVersion,
      required String payloadJson,
      required String deviceId,
      required String operatorId,
      required int localSequence,
      required int createdAtLocal,
      required int baseVersion,
      required String applicationStatus,
      required String deliveryStatus,
      Value<int> rowid,
    });
typedef $$EventsTableUpdateCompanionBuilder =
    EventsCompanion Function({
      Value<String> eventId,
      Value<String> aggregateType,
      Value<String> aggregateId,
      Value<String> eventType,
      Value<int> payloadVersion,
      Value<String> payloadJson,
      Value<String> deviceId,
      Value<String> operatorId,
      Value<int> localSequence,
      Value<int> createdAtLocal,
      Value<int> baseVersion,
      Value<String> applicationStatus,
      Value<String> deliveryStatus,
      Value<int> rowid,
    });

final class $$EventsTableReferences
    extends BaseReferences<_$AppDatabase, $EventsTable, Event> {
  $$EventsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LocalInstallationsTable _deviceIdTable(_$AppDatabase db) => db
      .localInstallations
      .createAlias('events__device_id__local_installations__device_id');

  $$LocalInstallationsTableProcessedTableManager get deviceId {
    final $_column = $_itemColumn<String>('device_id')!;

    final manager = $$LocalInstallationsTableTableManager(
      $_db,
      $_db.localInstallations,
    ).filter((f) => f.deviceId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_deviceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$DistributorsTable, List<Distributor>>
  _createdDistributorsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.distributors,
    aliasName: 'events__event_id__distributors__created_event_id',
  );

  $$DistributorsTableProcessedTableManager get createdDistributors {
    final manager = $$DistributorsTableTableManager($_db, $_db.distributors)
        .filter(
          (f) => f.createdEventId.eventId.sqlEquals(
            $_itemColumn<String>('event_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _createdDistributorsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DistributorsTable, List<Distributor>>
  _lastChangedDistributorsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.distributors,
        aliasName: 'events__event_id__distributors__last_event_id',
      );

  $$DistributorsTableProcessedTableManager get lastChangedDistributors {
    final manager = $$DistributorsTableTableManager($_db, $_db.distributors)
        .filter(
          (f) => f.lastEventId.eventId.sqlEquals(
            $_itemColumn<String>('event_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _lastChangedDistributorsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BenefitsTable, List<Benefit>>
  _createdBenefitsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.benefits,
    aliasName: 'events__event_id__benefits__created_event_id',
  );

  $$BenefitsTableProcessedTableManager get createdBenefits {
    final manager = $$BenefitsTableTableManager($_db, $_db.benefits).filter(
      (f) =>
          f.createdEventId.eventId.sqlEquals($_itemColumn<String>('event_id')!),
    );

    final cache = $_typedResult.readTableOrNull(_createdBenefitsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BenefitsTable, List<Benefit>>
  _lastChangedBenefitsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.benefits,
    aliasName: 'events__event_id__benefits__last_event_id',
  );

  $$BenefitsTableProcessedTableManager get lastChangedBenefits {
    final manager = $$BenefitsTableTableManager($_db, $_db.benefits).filter(
      (f) => f.lastEventId.eventId.sqlEquals($_itemColumn<String>('event_id')!),
    );

    final cache = $_typedResult.readTableOrNull(
      _lastChangedBenefitsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CampaignsTable, List<Campaign>>
  _createdCampaignsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.campaigns,
    aliasName: 'events__event_id__campaigns__created_event_id',
  );

  $$CampaignsTableProcessedTableManager get createdCampaigns {
    final manager = $$CampaignsTableTableManager($_db, $_db.campaigns).filter(
      (f) =>
          f.createdEventId.eventId.sqlEquals($_itemColumn<String>('event_id')!),
    );

    final cache = $_typedResult.readTableOrNull(_createdCampaignsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CampaignsTable, List<Campaign>>
  _lastChangedCampaignsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.campaigns,
    aliasName: 'events__event_id__campaigns__last_event_id',
  );

  $$CampaignsTableProcessedTableManager get lastChangedCampaigns {
    final manager = $$CampaignsTableTableManager($_db, $_db.campaigns).filter(
      (f) => f.lastEventId.eventId.sqlEquals($_itemColumn<String>('event_id')!),
    );

    final cache = $_typedResult.readTableOrNull(
      _lastChangedCampaignsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CouponBatchesTable, List<CouponBatche>>
  _issuedCouponBatchesTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.couponBatches,
    aliasName: 'events__event_id__coupon_batches__issuance_id',
  );

  $$CouponBatchesTableProcessedTableManager get issuedCouponBatches {
    final manager = $$CouponBatchesTableTableManager($_db, $_db.couponBatches)
        .filter(
          (f) =>
              f.issuanceId.eventId.sqlEquals($_itemColumn<String>('event_id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _issuedCouponBatchesTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CouponBatchesTable, List<CouponBatche>>
  _couponBatchesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.couponBatches,
    aliasName: 'events__event_id__coupon_batches__catalog_event_id',
  );

  $$CouponBatchesTableProcessedTableManager get couponBatchesRefs {
    final manager = $$CouponBatchesTableTableManager($_db, $_db.couponBatches)
        .filter(
          (f) => f.catalogEventId.eventId.sqlEquals(
            $_itemColumn<String>('event_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(_couponBatchesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CouponBatchesTable, List<CouponBatche>>
  _businessSnapshotBatchesTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.couponBatches,
        aliasName: 'events__event_id__coupon_batches__business_event_id',
      );

  $$CouponBatchesTableProcessedTableManager get businessSnapshotBatches {
    final manager = $$CouponBatchesTableTableManager($_db, $_db.couponBatches)
        .filter(
          (f) => f.businessEventId.eventId.sqlEquals(
            $_itemColumn<String>('event_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _businessSnapshotBatchesTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CouponBatchPromotionsTable,
    List<CouponBatchPromotion>
  >
  _couponBatchPromotionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.couponBatchPromotions,
        aliasName:
            'events__event_id__coupon_batch_promotions__catalog_event_id',
      );

  $$CouponBatchPromotionsTableProcessedTableManager
  get couponBatchPromotionsRefs {
    final manager =
        $$CouponBatchPromotionsTableTableManager(
          $_db,
          $_db.couponBatchPromotions,
        ).filter(
          (f) => f.catalogEventId.eventId.sqlEquals(
            $_itemColumn<String>('event_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _couponBatchPromotionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BusinessProfilesTable, List<BusinessProfile>>
  _createdBusinessProfilesTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.businessProfiles,
        aliasName: 'events__event_id__business_profile__created_event_id',
      );

  $$BusinessProfilesTableProcessedTableManager get createdBusinessProfiles {
    final manager =
        $$BusinessProfilesTableTableManager($_db, $_db.businessProfiles).filter(
          (f) => f.createdEventId.eventId.sqlEquals(
            $_itemColumn<String>('event_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _createdBusinessProfilesTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BusinessProfilesTable, List<BusinessProfile>>
  _lastChangedBusinessProfilesTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.businessProfiles,
        aliasName: 'events__event_id__business_profile__last_event_id',
      );

  $$BusinessProfilesTableProcessedTableManager get lastChangedBusinessProfiles {
    final manager =
        $$BusinessProfilesTableTableManager($_db, $_db.businessProfiles).filter(
          (f) => f.lastEventId.eventId.sqlEquals(
            $_itemColumn<String>('event_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _lastChangedBusinessProfilesTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RedemptionsTable, List<Redemption>>
  _redemptionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.redemptions,
    aliasName: 'events__event_id__redemptions__event_id',
  );

  $$RedemptionsTableProcessedTableManager get redemptionsRefs {
    final manager = $$RedemptionsTableTableManager($_db, $_db.redemptions)
        .filter(
          (f) => f.eventId.eventId.sqlEquals($_itemColumn<String>('event_id')!),
        );

    final cache = $_typedResult.readTableOrNull(_redemptionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EventsTableFilterComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aggregateType => $composableBuilder(
    column: $table.aggregateType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aggregateId => $composableBuilder(
    column: $table.aggregateId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get payloadVersion => $composableBuilder(
    column: $table.payloadVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operatorId => $composableBuilder(
    column: $table.operatorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get localSequence => $composableBuilder(
    column: $table.localSequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtLocal => $composableBuilder(
    column: $table.createdAtLocal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get applicationStatus => $composableBuilder(
    column: $table.applicationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deliveryStatus => $composableBuilder(
    column: $table.deliveryStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$LocalInstallationsTableFilterComposer get deviceId {
    final $$LocalInstallationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deviceId,
      referencedTable: $db.localInstallations,
      getReferencedColumn: (t) => t.deviceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalInstallationsTableFilterComposer(
            $db: $db,
            $table: $db.localInstallations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> createdDistributors(
    Expression<bool> Function($$DistributorsTableFilterComposer f) f,
  ) {
    final $$DistributorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.distributors,
      getReferencedColumn: (t) => t.createdEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DistributorsTableFilterComposer(
            $db: $db,
            $table: $db.distributors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> lastChangedDistributors(
    Expression<bool> Function($$DistributorsTableFilterComposer f) f,
  ) {
    final $$DistributorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.distributors,
      getReferencedColumn: (t) => t.lastEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DistributorsTableFilterComposer(
            $db: $db,
            $table: $db.distributors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> createdBenefits(
    Expression<bool> Function($$BenefitsTableFilterComposer f) f,
  ) {
    final $$BenefitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.benefits,
      getReferencedColumn: (t) => t.createdEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BenefitsTableFilterComposer(
            $db: $db,
            $table: $db.benefits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> lastChangedBenefits(
    Expression<bool> Function($$BenefitsTableFilterComposer f) f,
  ) {
    final $$BenefitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.benefits,
      getReferencedColumn: (t) => t.lastEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BenefitsTableFilterComposer(
            $db: $db,
            $table: $db.benefits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> createdCampaigns(
    Expression<bool> Function($$CampaignsTableFilterComposer f) f,
  ) {
    final $$CampaignsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.createdEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CampaignsTableFilterComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> lastChangedCampaigns(
    Expression<bool> Function($$CampaignsTableFilterComposer f) f,
  ) {
    final $$CampaignsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.lastEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CampaignsTableFilterComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> issuedCouponBatches(
    Expression<bool> Function($$CouponBatchesTableFilterComposer f) f,
  ) {
    final $$CouponBatchesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.couponBatches,
      getReferencedColumn: (t) => t.issuanceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponBatchesTableFilterComposer(
            $db: $db,
            $table: $db.couponBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> couponBatchesRefs(
    Expression<bool> Function($$CouponBatchesTableFilterComposer f) f,
  ) {
    final $$CouponBatchesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.couponBatches,
      getReferencedColumn: (t) => t.catalogEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponBatchesTableFilterComposer(
            $db: $db,
            $table: $db.couponBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> businessSnapshotBatches(
    Expression<bool> Function($$CouponBatchesTableFilterComposer f) f,
  ) {
    final $$CouponBatchesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.couponBatches,
      getReferencedColumn: (t) => t.businessEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponBatchesTableFilterComposer(
            $db: $db,
            $table: $db.couponBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> couponBatchPromotionsRefs(
    Expression<bool> Function($$CouponBatchPromotionsTableFilterComposer f) f,
  ) {
    final $$CouponBatchPromotionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.eventId,
          referencedTable: $db.couponBatchPromotions,
          getReferencedColumn: (t) => t.catalogEventId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CouponBatchPromotionsTableFilterComposer(
                $db: $db,
                $table: $db.couponBatchPromotions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> createdBusinessProfiles(
    Expression<bool> Function($$BusinessProfilesTableFilterComposer f) f,
  ) {
    final $$BusinessProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.businessProfiles,
      getReferencedColumn: (t) => t.createdEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BusinessProfilesTableFilterComposer(
            $db: $db,
            $table: $db.businessProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> lastChangedBusinessProfiles(
    Expression<bool> Function($$BusinessProfilesTableFilterComposer f) f,
  ) {
    final $$BusinessProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.businessProfiles,
      getReferencedColumn: (t) => t.lastEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BusinessProfilesTableFilterComposer(
            $db: $db,
            $table: $db.businessProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> redemptionsRefs(
    Expression<bool> Function($$RedemptionsTableFilterComposer f) f,
  ) {
    final $$RedemptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.redemptions,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RedemptionsTableFilterComposer(
            $db: $db,
            $table: $db.redemptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EventsTableOrderingComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aggregateType => $composableBuilder(
    column: $table.aggregateType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aggregateId => $composableBuilder(
    column: $table.aggregateId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get payloadVersion => $composableBuilder(
    column: $table.payloadVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operatorId => $composableBuilder(
    column: $table.operatorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get localSequence => $composableBuilder(
    column: $table.localSequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtLocal => $composableBuilder(
    column: $table.createdAtLocal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get applicationStatus => $composableBuilder(
    column: $table.applicationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deliveryStatus => $composableBuilder(
    column: $table.deliveryStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$LocalInstallationsTableOrderingComposer get deviceId {
    final $$LocalInstallationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deviceId,
      referencedTable: $db.localInstallations,
      getReferencedColumn: (t) => t.deviceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalInstallationsTableOrderingComposer(
            $db: $db,
            $table: $db.localInstallations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<String> get aggregateType => $composableBuilder(
    column: $table.aggregateType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get aggregateId => $composableBuilder(
    column: $table.aggregateId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<int> get payloadVersion => $composableBuilder(
    column: $table.payloadVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get operatorId => $composableBuilder(
    column: $table.operatorId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get localSequence => $composableBuilder(
    column: $table.localSequence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtLocal => $composableBuilder(
    column: $table.createdAtLocal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseVersion => $composableBuilder(
    column: $table.baseVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get applicationStatus => $composableBuilder(
    column: $table.applicationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deliveryStatus => $composableBuilder(
    column: $table.deliveryStatus,
    builder: (column) => column,
  );

  $$LocalInstallationsTableAnnotationComposer get deviceId {
    final $$LocalInstallationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.deviceId,
          referencedTable: $db.localInstallations,
          getReferencedColumn: (t) => t.deviceId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LocalInstallationsTableAnnotationComposer(
                $db: $db,
                $table: $db.localInstallations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> createdDistributors<T extends Object>(
    Expression<T> Function($$DistributorsTableAnnotationComposer a) f,
  ) {
    final $$DistributorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.distributors,
      getReferencedColumn: (t) => t.createdEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DistributorsTableAnnotationComposer(
            $db: $db,
            $table: $db.distributors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> lastChangedDistributors<T extends Object>(
    Expression<T> Function($$DistributorsTableAnnotationComposer a) f,
  ) {
    final $$DistributorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.distributors,
      getReferencedColumn: (t) => t.lastEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DistributorsTableAnnotationComposer(
            $db: $db,
            $table: $db.distributors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> createdBenefits<T extends Object>(
    Expression<T> Function($$BenefitsTableAnnotationComposer a) f,
  ) {
    final $$BenefitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.benefits,
      getReferencedColumn: (t) => t.createdEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BenefitsTableAnnotationComposer(
            $db: $db,
            $table: $db.benefits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> lastChangedBenefits<T extends Object>(
    Expression<T> Function($$BenefitsTableAnnotationComposer a) f,
  ) {
    final $$BenefitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.benefits,
      getReferencedColumn: (t) => t.lastEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BenefitsTableAnnotationComposer(
            $db: $db,
            $table: $db.benefits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> createdCampaigns<T extends Object>(
    Expression<T> Function($$CampaignsTableAnnotationComposer a) f,
  ) {
    final $$CampaignsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.createdEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CampaignsTableAnnotationComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> lastChangedCampaigns<T extends Object>(
    Expression<T> Function($$CampaignsTableAnnotationComposer a) f,
  ) {
    final $$CampaignsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.lastEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CampaignsTableAnnotationComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> issuedCouponBatches<T extends Object>(
    Expression<T> Function($$CouponBatchesTableAnnotationComposer a) f,
  ) {
    final $$CouponBatchesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.couponBatches,
      getReferencedColumn: (t) => t.issuanceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponBatchesTableAnnotationComposer(
            $db: $db,
            $table: $db.couponBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> couponBatchesRefs<T extends Object>(
    Expression<T> Function($$CouponBatchesTableAnnotationComposer a) f,
  ) {
    final $$CouponBatchesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.couponBatches,
      getReferencedColumn: (t) => t.catalogEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponBatchesTableAnnotationComposer(
            $db: $db,
            $table: $db.couponBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> businessSnapshotBatches<T extends Object>(
    Expression<T> Function($$CouponBatchesTableAnnotationComposer a) f,
  ) {
    final $$CouponBatchesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.couponBatches,
      getReferencedColumn: (t) => t.businessEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponBatchesTableAnnotationComposer(
            $db: $db,
            $table: $db.couponBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> couponBatchPromotionsRefs<T extends Object>(
    Expression<T> Function($$CouponBatchPromotionsTableAnnotationComposer a) f,
  ) {
    final $$CouponBatchPromotionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.eventId,
          referencedTable: $db.couponBatchPromotions,
          getReferencedColumn: (t) => t.catalogEventId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CouponBatchPromotionsTableAnnotationComposer(
                $db: $db,
                $table: $db.couponBatchPromotions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> createdBusinessProfiles<T extends Object>(
    Expression<T> Function($$BusinessProfilesTableAnnotationComposer a) f,
  ) {
    final $$BusinessProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.businessProfiles,
      getReferencedColumn: (t) => t.createdEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BusinessProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.businessProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> lastChangedBusinessProfiles<T extends Object>(
    Expression<T> Function($$BusinessProfilesTableAnnotationComposer a) f,
  ) {
    final $$BusinessProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.businessProfiles,
      getReferencedColumn: (t) => t.lastEventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BusinessProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.businessProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> redemptionsRefs<T extends Object>(
    Expression<T> Function($$RedemptionsTableAnnotationComposer a) f,
  ) {
    final $$RedemptionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.redemptions,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RedemptionsTableAnnotationComposer(
            $db: $db,
            $table: $db.redemptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EventsTable,
          Event,
          $$EventsTableFilterComposer,
          $$EventsTableOrderingComposer,
          $$EventsTableAnnotationComposer,
          $$EventsTableCreateCompanionBuilder,
          $$EventsTableUpdateCompanionBuilder,
          (Event, $$EventsTableReferences),
          Event,
          PrefetchHooks Function({
            bool deviceId,
            bool createdDistributors,
            bool lastChangedDistributors,
            bool createdBenefits,
            bool lastChangedBenefits,
            bool createdCampaigns,
            bool lastChangedCampaigns,
            bool issuedCouponBatches,
            bool couponBatchesRefs,
            bool businessSnapshotBatches,
            bool couponBatchPromotionsRefs,
            bool createdBusinessProfiles,
            bool lastChangedBusinessProfiles,
            bool redemptionsRefs,
          })
        > {
  $$EventsTableTableManager(_$AppDatabase db, $EventsTable table)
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
                Value<String> eventId = const Value.absent(),
                Value<String> aggregateType = const Value.absent(),
                Value<String> aggregateId = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<int> payloadVersion = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> operatorId = const Value.absent(),
                Value<int> localSequence = const Value.absent(),
                Value<int> createdAtLocal = const Value.absent(),
                Value<int> baseVersion = const Value.absent(),
                Value<String> applicationStatus = const Value.absent(),
                Value<String> deliveryStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EventsCompanion(
                eventId: eventId,
                aggregateType: aggregateType,
                aggregateId: aggregateId,
                eventType: eventType,
                payloadVersion: payloadVersion,
                payloadJson: payloadJson,
                deviceId: deviceId,
                operatorId: operatorId,
                localSequence: localSequence,
                createdAtLocal: createdAtLocal,
                baseVersion: baseVersion,
                applicationStatus: applicationStatus,
                deliveryStatus: deliveryStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String eventId,
                required String aggregateType,
                required String aggregateId,
                required String eventType,
                required int payloadVersion,
                required String payloadJson,
                required String deviceId,
                required String operatorId,
                required int localSequence,
                required int createdAtLocal,
                required int baseVersion,
                required String applicationStatus,
                required String deliveryStatus,
                Value<int> rowid = const Value.absent(),
              }) => EventsCompanion.insert(
                eventId: eventId,
                aggregateType: aggregateType,
                aggregateId: aggregateId,
                eventType: eventType,
                payloadVersion: payloadVersion,
                payloadJson: payloadJson,
                deviceId: deviceId,
                operatorId: operatorId,
                localSequence: localSequence,
                createdAtLocal: createdAtLocal,
                baseVersion: baseVersion,
                applicationStatus: applicationStatus,
                deliveryStatus: deliveryStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$EventsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                deviceId = false,
                createdDistributors = false,
                lastChangedDistributors = false,
                createdBenefits = false,
                lastChangedBenefits = false,
                createdCampaigns = false,
                lastChangedCampaigns = false,
                issuedCouponBatches = false,
                couponBatchesRefs = false,
                businessSnapshotBatches = false,
                couponBatchPromotionsRefs = false,
                createdBusinessProfiles = false,
                lastChangedBusinessProfiles = false,
                redemptionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (createdDistributors) db.distributors,
                    if (lastChangedDistributors) db.distributors,
                    if (createdBenefits) db.benefits,
                    if (lastChangedBenefits) db.benefits,
                    if (createdCampaigns) db.campaigns,
                    if (lastChangedCampaigns) db.campaigns,
                    if (issuedCouponBatches) db.couponBatches,
                    if (couponBatchesRefs) db.couponBatches,
                    if (businessSnapshotBatches) db.couponBatches,
                    if (couponBatchPromotionsRefs) db.couponBatchPromotions,
                    if (createdBusinessProfiles) db.businessProfiles,
                    if (lastChangedBusinessProfiles) db.businessProfiles,
                    if (redemptionsRefs) db.redemptions,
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
                        if (deviceId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.deviceId,
                                    referencedTable: $$EventsTableReferences
                                        ._deviceIdTable(db),
                                    referencedColumn: $$EventsTableReferences
                                        ._deviceIdTable(db)
                                        .deviceId,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (createdDistributors)
                        await $_getPrefetchedData<
                          Event,
                          $EventsTable,
                          Distributor
                        >(
                          currentTable: table,
                          referencedTable: $$EventsTableReferences
                              ._createdDistributorsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EventsTableReferences(
                                db,
                                table,
                                p0,
                              ).createdDistributors,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.createdEventId == item.eventId,
                              ),
                          typedResults: items,
                        ),
                      if (lastChangedDistributors)
                        await $_getPrefetchedData<
                          Event,
                          $EventsTable,
                          Distributor
                        >(
                          currentTable: table,
                          referencedTable: $$EventsTableReferences
                              ._lastChangedDistributorsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EventsTableReferences(
                                db,
                                table,
                                p0,
                              ).lastChangedDistributors,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.lastEventId == item.eventId,
                              ),
                          typedResults: items,
                        ),
                      if (createdBenefits)
                        await $_getPrefetchedData<Event, $EventsTable, Benefit>(
                          currentTable: table,
                          referencedTable: $$EventsTableReferences
                              ._createdBenefitsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EventsTableReferences(
                                db,
                                table,
                                p0,
                              ).createdBenefits,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.createdEventId == item.eventId,
                              ),
                          typedResults: items,
                        ),
                      if (lastChangedBenefits)
                        await $_getPrefetchedData<Event, $EventsTable, Benefit>(
                          currentTable: table,
                          referencedTable: $$EventsTableReferences
                              ._lastChangedBenefitsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EventsTableReferences(
                                db,
                                table,
                                p0,
                              ).lastChangedBenefits,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.lastEventId == item.eventId,
                              ),
                          typedResults: items,
                        ),
                      if (createdCampaigns)
                        await $_getPrefetchedData<
                          Event,
                          $EventsTable,
                          Campaign
                        >(
                          currentTable: table,
                          referencedTable: $$EventsTableReferences
                              ._createdCampaignsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EventsTableReferences(
                                db,
                                table,
                                p0,
                              ).createdCampaigns,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.createdEventId == item.eventId,
                              ),
                          typedResults: items,
                        ),
                      if (lastChangedCampaigns)
                        await $_getPrefetchedData<
                          Event,
                          $EventsTable,
                          Campaign
                        >(
                          currentTable: table,
                          referencedTable: $$EventsTableReferences
                              ._lastChangedCampaignsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EventsTableReferences(
                                db,
                                table,
                                p0,
                              ).lastChangedCampaigns,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.lastEventId == item.eventId,
                              ),
                          typedResults: items,
                        ),
                      if (issuedCouponBatches)
                        await $_getPrefetchedData<
                          Event,
                          $EventsTable,
                          CouponBatche
                        >(
                          currentTable: table,
                          referencedTable: $$EventsTableReferences
                              ._issuedCouponBatchesTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EventsTableReferences(
                                db,
                                table,
                                p0,
                              ).issuedCouponBatches,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.issuanceId == item.eventId,
                              ),
                          typedResults: items,
                        ),
                      if (couponBatchesRefs)
                        await $_getPrefetchedData<
                          Event,
                          $EventsTable,
                          CouponBatche
                        >(
                          currentTable: table,
                          referencedTable: $$EventsTableReferences
                              ._couponBatchesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EventsTableReferences(
                                db,
                                table,
                                p0,
                              ).couponBatchesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.catalogEventId == item.eventId,
                              ),
                          typedResults: items,
                        ),
                      if (businessSnapshotBatches)
                        await $_getPrefetchedData<
                          Event,
                          $EventsTable,
                          CouponBatche
                        >(
                          currentTable: table,
                          referencedTable: $$EventsTableReferences
                              ._businessSnapshotBatchesTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EventsTableReferences(
                                db,
                                table,
                                p0,
                              ).businessSnapshotBatches,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.businessEventId == item.eventId,
                              ),
                          typedResults: items,
                        ),
                      if (couponBatchPromotionsRefs)
                        await $_getPrefetchedData<
                          Event,
                          $EventsTable,
                          CouponBatchPromotion
                        >(
                          currentTable: table,
                          referencedTable: $$EventsTableReferences
                              ._couponBatchPromotionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EventsTableReferences(
                                db,
                                table,
                                p0,
                              ).couponBatchPromotionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.catalogEventId == item.eventId,
                              ),
                          typedResults: items,
                        ),
                      if (createdBusinessProfiles)
                        await $_getPrefetchedData<
                          Event,
                          $EventsTable,
                          BusinessProfile
                        >(
                          currentTable: table,
                          referencedTable: $$EventsTableReferences
                              ._createdBusinessProfilesTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EventsTableReferences(
                                db,
                                table,
                                p0,
                              ).createdBusinessProfiles,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.createdEventId == item.eventId,
                              ),
                          typedResults: items,
                        ),
                      if (lastChangedBusinessProfiles)
                        await $_getPrefetchedData<
                          Event,
                          $EventsTable,
                          BusinessProfile
                        >(
                          currentTable: table,
                          referencedTable: $$EventsTableReferences
                              ._lastChangedBusinessProfilesTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EventsTableReferences(
                                db,
                                table,
                                p0,
                              ).lastChangedBusinessProfiles,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.lastEventId == item.eventId,
                              ),
                          typedResults: items,
                        ),
                      if (redemptionsRefs)
                        await $_getPrefetchedData<
                          Event,
                          $EventsTable,
                          Redemption
                        >(
                          currentTable: table,
                          referencedTable: $$EventsTableReferences
                              ._redemptionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EventsTableReferences(
                                db,
                                table,
                                p0,
                              ).redemptionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.eventId == item.eventId,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$EventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EventsTable,
      Event,
      $$EventsTableFilterComposer,
      $$EventsTableOrderingComposer,
      $$EventsTableAnnotationComposer,
      $$EventsTableCreateCompanionBuilder,
      $$EventsTableUpdateCompanionBuilder,
      (Event, $$EventsTableReferences),
      Event,
      PrefetchHooks Function({
        bool deviceId,
        bool createdDistributors,
        bool lastChangedDistributors,
        bool createdBenefits,
        bool lastChangedBenefits,
        bool createdCampaigns,
        bool lastChangedCampaigns,
        bool issuedCouponBatches,
        bool couponBatchesRefs,
        bool businessSnapshotBatches,
        bool couponBatchPromotionsRefs,
        bool createdBusinessProfiles,
        bool lastChangedBusinessProfiles,
        bool redemptionsRefs,
      })
    >;
typedef $$DistributorsTableCreateCompanionBuilder =
    DistributorsCompanion Function({
      required String id,
      required String name,
      Value<String?> address,
      Value<String?> phone,
      Value<String?> contactName,
      Value<String?> notes,
      required bool active,
      required int version,
      required int createdAt,
      required int updatedAt,
      required String createdEventId,
      required String lastEventId,
      Value<int> rowid,
    });
typedef $$DistributorsTableUpdateCompanionBuilder =
    DistributorsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> address,
      Value<String?> phone,
      Value<String?> contactName,
      Value<String?> notes,
      Value<bool> active,
      Value<int> version,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<String> createdEventId,
      Value<String> lastEventId,
      Value<int> rowid,
    });

final class $$DistributorsTableReferences
    extends BaseReferences<_$AppDatabase, $DistributorsTable, Distributor> {
  $$DistributorsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EventsTable _createdEventIdTable(_$AppDatabase db) =>
      db.events.createAlias('distributors__created_event_id__events__event_id');

  $$EventsTableProcessedTableManager get createdEventId {
    final $_column = $_itemColumn<String>('created_event_id')!;

    final manager = $$EventsTableTableManager(
      $_db,
      $_db.events,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_createdEventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EventsTable _lastEventIdTable(_$AppDatabase db) =>
      db.events.createAlias('distributors__last_event_id__events__event_id');

  $$EventsTableProcessedTableManager get lastEventId {
    final $_column = $_itemColumn<String>('last_event_id')!;

    final manager = $$EventsTableTableManager(
      $_db,
      $_db.events,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lastEventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CouponBatchesTable, List<CouponBatche>>
  _couponBatchesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.couponBatches,
    aliasName: 'distributors__id__coupon_batches__distributor_id',
  );

  $$CouponBatchesTableProcessedTableManager get couponBatchesRefs {
    final manager = $$CouponBatchesTableTableManager(
      $_db,
      $_db.couponBatches,
    ).filter((f) => f.distributorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_couponBatchesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DistributorsTableFilterComposer
    extends Composer<_$AppDatabase, $DistributorsTable> {
  $$DistributorsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$EventsTableFilterComposer get createdEventId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableFilterComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableFilterComposer get lastEventId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lastEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableFilterComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> couponBatchesRefs(
    Expression<bool> Function($$CouponBatchesTableFilterComposer f) f,
  ) {
    final $$CouponBatchesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.couponBatches,
      getReferencedColumn: (t) => t.distributorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponBatchesTableFilterComposer(
            $db: $db,
            $table: $db.couponBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DistributorsTableOrderingComposer
    extends Composer<_$AppDatabase, $DistributorsTable> {
  $$DistributorsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EventsTableOrderingComposer get createdEventId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableOrderingComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableOrderingComposer get lastEventId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lastEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableOrderingComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DistributorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DistributorsTable> {
  $$DistributorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get contactName => $composableBuilder(
    column: $table.contactName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$EventsTableAnnotationComposer get createdEventId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableAnnotationComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableAnnotationComposer get lastEventId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lastEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableAnnotationComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> couponBatchesRefs<T extends Object>(
    Expression<T> Function($$CouponBatchesTableAnnotationComposer a) f,
  ) {
    final $$CouponBatchesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.couponBatches,
      getReferencedColumn: (t) => t.distributorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponBatchesTableAnnotationComposer(
            $db: $db,
            $table: $db.couponBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DistributorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DistributorsTable,
          Distributor,
          $$DistributorsTableFilterComposer,
          $$DistributorsTableOrderingComposer,
          $$DistributorsTableAnnotationComposer,
          $$DistributorsTableCreateCompanionBuilder,
          $$DistributorsTableUpdateCompanionBuilder,
          (Distributor, $$DistributorsTableReferences),
          Distributor,
          PrefetchHooks Function({
            bool createdEventId,
            bool lastEventId,
            bool couponBatchesRefs,
          })
        > {
  $$DistributorsTableTableManager(_$AppDatabase db, $DistributorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DistributorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DistributorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DistributorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> contactName = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> createdEventId = const Value.absent(),
                Value<String> lastEventId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DistributorsCompanion(
                id: id,
                name: name,
                address: address,
                phone: phone,
                contactName: contactName,
                notes: notes,
                active: active,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                createdEventId: createdEventId,
                lastEventId: lastEventId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> address = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> contactName = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required bool active,
                required int version,
                required int createdAt,
                required int updatedAt,
                required String createdEventId,
                required String lastEventId,
                Value<int> rowid = const Value.absent(),
              }) => DistributorsCompanion.insert(
                id: id,
                name: name,
                address: address,
                phone: phone,
                contactName: contactName,
                notes: notes,
                active: active,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                createdEventId: createdEventId,
                lastEventId: lastEventId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DistributorsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                createdEventId = false,
                lastEventId = false,
                couponBatchesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (couponBatchesRefs) db.couponBatches,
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
                        if (createdEventId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.createdEventId,
                                    referencedTable:
                                        $$DistributorsTableReferences
                                            ._createdEventIdTable(db),
                                    referencedColumn:
                                        $$DistributorsTableReferences
                                            ._createdEventIdTable(db)
                                            .eventId,
                                  )
                                  as T;
                        }
                        if (lastEventId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.lastEventId,
                                    referencedTable:
                                        $$DistributorsTableReferences
                                            ._lastEventIdTable(db),
                                    referencedColumn:
                                        $$DistributorsTableReferences
                                            ._lastEventIdTable(db)
                                            .eventId,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (couponBatchesRefs)
                        await $_getPrefetchedData<
                          Distributor,
                          $DistributorsTable,
                          CouponBatche
                        >(
                          currentTable: table,
                          referencedTable: $$DistributorsTableReferences
                              ._couponBatchesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DistributorsTableReferences(
                                db,
                                table,
                                p0,
                              ).couponBatchesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.distributorId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DistributorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DistributorsTable,
      Distributor,
      $$DistributorsTableFilterComposer,
      $$DistributorsTableOrderingComposer,
      $$DistributorsTableAnnotationComposer,
      $$DistributorsTableCreateCompanionBuilder,
      $$DistributorsTableUpdateCompanionBuilder,
      (Distributor, $$DistributorsTableReferences),
      Distributor,
      PrefetchHooks Function({
        bool createdEventId,
        bool lastEventId,
        bool couponBatchesRefs,
      })
    >;
typedef $$BenefitsTableCreateCompanionBuilder =
    BenefitsCompanion Function({
      required String benefitId,
      required String name,
      required String description,
      required bool active,
      required int version,
      required int createdAt,
      required int updatedAt,
      required String createdEventId,
      required String lastEventId,
      Value<int> rowid,
    });
typedef $$BenefitsTableUpdateCompanionBuilder =
    BenefitsCompanion Function({
      Value<String> benefitId,
      Value<String> name,
      Value<String> description,
      Value<bool> active,
      Value<int> version,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<String> createdEventId,
      Value<String> lastEventId,
      Value<int> rowid,
    });

final class $$BenefitsTableReferences
    extends BaseReferences<_$AppDatabase, $BenefitsTable, Benefit> {
  $$BenefitsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EventsTable _createdEventIdTable(_$AppDatabase db) =>
      db.events.createAlias('benefits__created_event_id__events__event_id');

  $$EventsTableProcessedTableManager get createdEventId {
    final $_column = $_itemColumn<String>('created_event_id')!;

    final manager = $$EventsTableTableManager(
      $_db,
      $_db.events,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_createdEventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EventsTable _lastEventIdTable(_$AppDatabase db) =>
      db.events.createAlias('benefits__last_event_id__events__event_id');

  $$EventsTableProcessedTableManager get lastEventId {
    final $_column = $_itemColumn<String>('last_event_id')!;

    final manager = $$EventsTableTableManager(
      $_db,
      $_db.events,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lastEventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CampaignsTable, List<Campaign>>
  _campaignsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.campaigns,
    aliasName: 'benefits__benefit_id__campaigns__benefit_id',
  );

  $$CampaignsTableProcessedTableManager get campaignsRefs {
    final manager = $$CampaignsTableTableManager($_db, $_db.campaigns).filter(
      (f) =>
          f.benefitId.benefitId.sqlEquals($_itemColumn<String>('benefit_id')!),
    );

    final cache = $_typedResult.readTableOrNull(_campaignsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CouponBatchPromotionsTable,
    List<CouponBatchPromotion>
  >
  _couponBatchPromotionsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.couponBatchPromotions,
    aliasName:
        'benefits__benefit_id__coupon_batch_promotions__benefit_id_snapshot',
  );

  $$CouponBatchPromotionsTableProcessedTableManager
  get couponBatchPromotionsRefs {
    final manager =
        $$CouponBatchPromotionsTableTableManager(
          $_db,
          $_db.couponBatchPromotions,
        ).filter(
          (f) => f.benefitIdSnapshot.benefitId.sqlEquals(
            $_itemColumn<String>('benefit_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _couponBatchPromotionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BenefitsTableFilterComposer
    extends Composer<_$AppDatabase, $BenefitsTable> {
  $$BenefitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get benefitId => $composableBuilder(
    column: $table.benefitId,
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

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$EventsTableFilterComposer get createdEventId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableFilterComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableFilterComposer get lastEventId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lastEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableFilterComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> campaignsRefs(
    Expression<bool> Function($$CampaignsTableFilterComposer f) f,
  ) {
    final $$CampaignsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.benefitId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.benefitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CampaignsTableFilterComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> couponBatchPromotionsRefs(
    Expression<bool> Function($$CouponBatchPromotionsTableFilterComposer f) f,
  ) {
    final $$CouponBatchPromotionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.benefitId,
          referencedTable: $db.couponBatchPromotions,
          getReferencedColumn: (t) => t.benefitIdSnapshot,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CouponBatchPromotionsTableFilterComposer(
                $db: $db,
                $table: $db.couponBatchPromotions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$BenefitsTableOrderingComposer
    extends Composer<_$AppDatabase, $BenefitsTable> {
  $$BenefitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get benefitId => $composableBuilder(
    column: $table.benefitId,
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

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EventsTableOrderingComposer get createdEventId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableOrderingComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableOrderingComposer get lastEventId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lastEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableOrderingComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BenefitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BenefitsTable> {
  $$BenefitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get benefitId =>
      $composableBuilder(column: $table.benefitId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$EventsTableAnnotationComposer get createdEventId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableAnnotationComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableAnnotationComposer get lastEventId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lastEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableAnnotationComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> campaignsRefs<T extends Object>(
    Expression<T> Function($$CampaignsTableAnnotationComposer a) f,
  ) {
    final $$CampaignsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.benefitId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.benefitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CampaignsTableAnnotationComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> couponBatchPromotionsRefs<T extends Object>(
    Expression<T> Function($$CouponBatchPromotionsTableAnnotationComposer a) f,
  ) {
    final $$CouponBatchPromotionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.benefitId,
          referencedTable: $db.couponBatchPromotions,
          getReferencedColumn: (t) => t.benefitIdSnapshot,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CouponBatchPromotionsTableAnnotationComposer(
                $db: $db,
                $table: $db.couponBatchPromotions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$BenefitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BenefitsTable,
          Benefit,
          $$BenefitsTableFilterComposer,
          $$BenefitsTableOrderingComposer,
          $$BenefitsTableAnnotationComposer,
          $$BenefitsTableCreateCompanionBuilder,
          $$BenefitsTableUpdateCompanionBuilder,
          (Benefit, $$BenefitsTableReferences),
          Benefit,
          PrefetchHooks Function({
            bool createdEventId,
            bool lastEventId,
            bool campaignsRefs,
            bool couponBatchPromotionsRefs,
          })
        > {
  $$BenefitsTableTableManager(_$AppDatabase db, $BenefitsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BenefitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BenefitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BenefitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> benefitId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> createdEventId = const Value.absent(),
                Value<String> lastEventId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BenefitsCompanion(
                benefitId: benefitId,
                name: name,
                description: description,
                active: active,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                createdEventId: createdEventId,
                lastEventId: lastEventId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String benefitId,
                required String name,
                required String description,
                required bool active,
                required int version,
                required int createdAt,
                required int updatedAt,
                required String createdEventId,
                required String lastEventId,
                Value<int> rowid = const Value.absent(),
              }) => BenefitsCompanion.insert(
                benefitId: benefitId,
                name: name,
                description: description,
                active: active,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                createdEventId: createdEventId,
                lastEventId: lastEventId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$BenefitsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                createdEventId = false,
                lastEventId = false,
                campaignsRefs = false,
                couponBatchPromotionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (campaignsRefs) db.campaigns,
                    if (couponBatchPromotionsRefs) db.couponBatchPromotions,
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
                        if (createdEventId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.createdEventId,
                                    referencedTable: $$BenefitsTableReferences
                                        ._createdEventIdTable(db),
                                    referencedColumn: $$BenefitsTableReferences
                                        ._createdEventIdTable(db)
                                        .eventId,
                                  )
                                  as T;
                        }
                        if (lastEventId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.lastEventId,
                                    referencedTable: $$BenefitsTableReferences
                                        ._lastEventIdTable(db),
                                    referencedColumn: $$BenefitsTableReferences
                                        ._lastEventIdTable(db)
                                        .eventId,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (campaignsRefs)
                        await $_getPrefetchedData<
                          Benefit,
                          $BenefitsTable,
                          Campaign
                        >(
                          currentTable: table,
                          referencedTable: $$BenefitsTableReferences
                              ._campaignsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BenefitsTableReferences(
                                db,
                                table,
                                p0,
                              ).campaignsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.benefitId == item.benefitId,
                              ),
                          typedResults: items,
                        ),
                      if (couponBatchPromotionsRefs)
                        await $_getPrefetchedData<
                          Benefit,
                          $BenefitsTable,
                          CouponBatchPromotion
                        >(
                          currentTable: table,
                          referencedTable: $$BenefitsTableReferences
                              ._couponBatchPromotionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BenefitsTableReferences(
                                db,
                                table,
                                p0,
                              ).couponBatchPromotionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.benefitIdSnapshot == item.benefitId,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$BenefitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BenefitsTable,
      Benefit,
      $$BenefitsTableFilterComposer,
      $$BenefitsTableOrderingComposer,
      $$BenefitsTableAnnotationComposer,
      $$BenefitsTableCreateCompanionBuilder,
      $$BenefitsTableUpdateCompanionBuilder,
      (Benefit, $$BenefitsTableReferences),
      Benefit,
      PrefetchHooks Function({
        bool createdEventId,
        bool lastEventId,
        bool campaignsRefs,
        bool couponBatchPromotionsRefs,
      })
    >;
typedef $$CampaignsTableCreateCompanionBuilder =
    CampaignsCompanion Function({
      required String campaignId,
      required String benefitId,
      required String name,
      required String terms,
      required bool active,
      required int version,
      required int createdAt,
      required int updatedAt,
      required String createdEventId,
      required String lastEventId,
      Value<int> rowid,
    });
typedef $$CampaignsTableUpdateCompanionBuilder =
    CampaignsCompanion Function({
      Value<String> campaignId,
      Value<String> benefitId,
      Value<String> name,
      Value<String> terms,
      Value<bool> active,
      Value<int> version,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<String> createdEventId,
      Value<String> lastEventId,
      Value<int> rowid,
    });

final class $$CampaignsTableReferences
    extends BaseReferences<_$AppDatabase, $CampaignsTable, Campaign> {
  $$CampaignsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BenefitsTable _benefitIdTable(_$AppDatabase db) =>
      db.benefits.createAlias('campaigns__benefit_id__benefits__benefit_id');

  $$BenefitsTableProcessedTableManager get benefitId {
    final $_column = $_itemColumn<String>('benefit_id')!;

    final manager = $$BenefitsTableTableManager(
      $_db,
      $_db.benefits,
    ).filter((f) => f.benefitId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_benefitIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EventsTable _createdEventIdTable(_$AppDatabase db) =>
      db.events.createAlias('campaigns__created_event_id__events__event_id');

  $$EventsTableProcessedTableManager get createdEventId {
    final $_column = $_itemColumn<String>('created_event_id')!;

    final manager = $$EventsTableTableManager(
      $_db,
      $_db.events,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_createdEventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EventsTable _lastEventIdTable(_$AppDatabase db) =>
      db.events.createAlias('campaigns__last_event_id__events__event_id');

  $$EventsTableProcessedTableManager get lastEventId {
    final $_column = $_itemColumn<String>('last_event_id')!;

    final manager = $$EventsTableTableManager(
      $_db,
      $_db.events,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lastEventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $CouponBatchPromotionsTable,
    List<CouponBatchPromotion>
  >
  _couponBatchPromotionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.couponBatchPromotions,
        aliasName:
            'campaigns__campaign_id__coupon_batch_promotions__campaign_id',
      );

  $$CouponBatchPromotionsTableProcessedTableManager
  get couponBatchPromotionsRefs {
    final manager =
        $$CouponBatchPromotionsTableTableManager(
          $_db,
          $_db.couponBatchPromotions,
        ).filter(
          (f) => f.campaignId.campaignId.sqlEquals(
            $_itemColumn<String>('campaign_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _couponBatchPromotionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CampaignsTableFilterComposer
    extends Composer<_$AppDatabase, $CampaignsTable> {
  $$CampaignsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get terms => $composableBuilder(
    column: $table.terms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$BenefitsTableFilterComposer get benefitId {
    final $$BenefitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.benefitId,
      referencedTable: $db.benefits,
      getReferencedColumn: (t) => t.benefitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BenefitsTableFilterComposer(
            $db: $db,
            $table: $db.benefits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableFilterComposer get createdEventId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableFilterComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableFilterComposer get lastEventId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lastEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableFilterComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> couponBatchPromotionsRefs(
    Expression<bool> Function($$CouponBatchPromotionsTableFilterComposer f) f,
  ) {
    final $$CouponBatchPromotionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.campaignId,
          referencedTable: $db.couponBatchPromotions,
          getReferencedColumn: (t) => t.campaignId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CouponBatchPromotionsTableFilterComposer(
                $db: $db,
                $table: $db.couponBatchPromotions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CampaignsTableOrderingComposer
    extends Composer<_$AppDatabase, $CampaignsTable> {
  $$CampaignsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get terms => $composableBuilder(
    column: $table.terms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$BenefitsTableOrderingComposer get benefitId {
    final $$BenefitsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.benefitId,
      referencedTable: $db.benefits,
      getReferencedColumn: (t) => t.benefitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BenefitsTableOrderingComposer(
            $db: $db,
            $table: $db.benefits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableOrderingComposer get createdEventId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableOrderingComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableOrderingComposer get lastEventId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lastEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableOrderingComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CampaignsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CampaignsTable> {
  $$CampaignsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get terms =>
      $composableBuilder(column: $table.terms, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$BenefitsTableAnnotationComposer get benefitId {
    final $$BenefitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.benefitId,
      referencedTable: $db.benefits,
      getReferencedColumn: (t) => t.benefitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BenefitsTableAnnotationComposer(
            $db: $db,
            $table: $db.benefits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableAnnotationComposer get createdEventId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableAnnotationComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableAnnotationComposer get lastEventId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lastEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableAnnotationComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> couponBatchPromotionsRefs<T extends Object>(
    Expression<T> Function($$CouponBatchPromotionsTableAnnotationComposer a) f,
  ) {
    final $$CouponBatchPromotionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.campaignId,
          referencedTable: $db.couponBatchPromotions,
          getReferencedColumn: (t) => t.campaignId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CouponBatchPromotionsTableAnnotationComposer(
                $db: $db,
                $table: $db.couponBatchPromotions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CampaignsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CampaignsTable,
          Campaign,
          $$CampaignsTableFilterComposer,
          $$CampaignsTableOrderingComposer,
          $$CampaignsTableAnnotationComposer,
          $$CampaignsTableCreateCompanionBuilder,
          $$CampaignsTableUpdateCompanionBuilder,
          (Campaign, $$CampaignsTableReferences),
          Campaign,
          PrefetchHooks Function({
            bool benefitId,
            bool createdEventId,
            bool lastEventId,
            bool couponBatchPromotionsRefs,
          })
        > {
  $$CampaignsTableTableManager(_$AppDatabase db, $CampaignsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CampaignsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CampaignsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CampaignsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> campaignId = const Value.absent(),
                Value<String> benefitId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> terms = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> createdEventId = const Value.absent(),
                Value<String> lastEventId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CampaignsCompanion(
                campaignId: campaignId,
                benefitId: benefitId,
                name: name,
                terms: terms,
                active: active,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                createdEventId: createdEventId,
                lastEventId: lastEventId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String campaignId,
                required String benefitId,
                required String name,
                required String terms,
                required bool active,
                required int version,
                required int createdAt,
                required int updatedAt,
                required String createdEventId,
                required String lastEventId,
                Value<int> rowid = const Value.absent(),
              }) => CampaignsCompanion.insert(
                campaignId: campaignId,
                benefitId: benefitId,
                name: name,
                terms: terms,
                active: active,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                createdEventId: createdEventId,
                lastEventId: lastEventId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CampaignsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                benefitId = false,
                createdEventId = false,
                lastEventId = false,
                couponBatchPromotionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (couponBatchPromotionsRefs) db.couponBatchPromotions,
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
                        if (benefitId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.benefitId,
                                    referencedTable: $$CampaignsTableReferences
                                        ._benefitIdTable(db),
                                    referencedColumn: $$CampaignsTableReferences
                                        ._benefitIdTable(db)
                                        .benefitId,
                                  )
                                  as T;
                        }
                        if (createdEventId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.createdEventId,
                                    referencedTable: $$CampaignsTableReferences
                                        ._createdEventIdTable(db),
                                    referencedColumn: $$CampaignsTableReferences
                                        ._createdEventIdTable(db)
                                        .eventId,
                                  )
                                  as T;
                        }
                        if (lastEventId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.lastEventId,
                                    referencedTable: $$CampaignsTableReferences
                                        ._lastEventIdTable(db),
                                    referencedColumn: $$CampaignsTableReferences
                                        ._lastEventIdTable(db)
                                        .eventId,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (couponBatchPromotionsRefs)
                        await $_getPrefetchedData<
                          Campaign,
                          $CampaignsTable,
                          CouponBatchPromotion
                        >(
                          currentTable: table,
                          referencedTable: $$CampaignsTableReferences
                              ._couponBatchPromotionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CampaignsTableReferences(
                                db,
                                table,
                                p0,
                              ).couponBatchPromotionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.campaignId == item.campaignId,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CampaignsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CampaignsTable,
      Campaign,
      $$CampaignsTableFilterComposer,
      $$CampaignsTableOrderingComposer,
      $$CampaignsTableAnnotationComposer,
      $$CampaignsTableCreateCompanionBuilder,
      $$CampaignsTableUpdateCompanionBuilder,
      (Campaign, $$CampaignsTableReferences),
      Campaign,
      PrefetchHooks Function({
        bool benefitId,
        bool createdEventId,
        bool lastEventId,
        bool couponBatchPromotionsRefs,
      })
    >;
typedef $$CouponBatchesTableCreateCompanionBuilder =
    CouponBatchesCompanion Function({
      required String batchId,
      required String issuanceId,
      required int position,
      required String name,
      required String distributorId,
      required String distributorNameSnapshot,
      required String catalogEventId,
      required int issuedCount,
      required int issuedAt,
      required int validFrom,
      required int expiresAt,
      required String startDate,
      required String endDate,
      required String timezoneSnapshot,
      required String validityLabelSnapshot,
      required String paper,
      required String templateVersion,
      Value<String?> businessEventId,
      Value<String?> businessNameSnapshot,
      Value<String?> businessDescriptionSnapshot,
      Value<String?> businessAddressSnapshot,
      Value<String?> businessOpeningHoursSnapshot,
      Value<String?> businessPhoneSnapshot,
      Value<String?> businessGoogleMapsUrlSnapshot,
      required String status,
      Value<int> rowid,
    });
typedef $$CouponBatchesTableUpdateCompanionBuilder =
    CouponBatchesCompanion Function({
      Value<String> batchId,
      Value<String> issuanceId,
      Value<int> position,
      Value<String> name,
      Value<String> distributorId,
      Value<String> distributorNameSnapshot,
      Value<String> catalogEventId,
      Value<int> issuedCount,
      Value<int> issuedAt,
      Value<int> validFrom,
      Value<int> expiresAt,
      Value<String> startDate,
      Value<String> endDate,
      Value<String> timezoneSnapshot,
      Value<String> validityLabelSnapshot,
      Value<String> paper,
      Value<String> templateVersion,
      Value<String?> businessEventId,
      Value<String?> businessNameSnapshot,
      Value<String?> businessDescriptionSnapshot,
      Value<String?> businessAddressSnapshot,
      Value<String?> businessOpeningHoursSnapshot,
      Value<String?> businessPhoneSnapshot,
      Value<String?> businessGoogleMapsUrlSnapshot,
      Value<String> status,
      Value<int> rowid,
    });

final class $$CouponBatchesTableReferences
    extends BaseReferences<_$AppDatabase, $CouponBatchesTable, CouponBatche> {
  $$CouponBatchesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EventsTable _issuanceIdTable(_$AppDatabase db) =>
      db.events.createAlias('coupon_batches__issuance_id__events__event_id');

  $$EventsTableProcessedTableManager get issuanceId {
    final $_column = $_itemColumn<String>('issuance_id')!;

    final manager = $$EventsTableTableManager(
      $_db,
      $_db.events,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_issuanceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $DistributorsTable _distributorIdTable(_$AppDatabase db) => db
      .distributors
      .createAlias('coupon_batches__distributor_id__distributors__id');

  $$DistributorsTableProcessedTableManager get distributorId {
    final $_column = $_itemColumn<String>('distributor_id')!;

    final manager = $$DistributorsTableTableManager(
      $_db,
      $_db.distributors,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_distributorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EventsTable _catalogEventIdTable(_$AppDatabase db) => db.events
      .createAlias('coupon_batches__catalog_event_id__events__event_id');

  $$EventsTableProcessedTableManager get catalogEventId {
    final $_column = $_itemColumn<String>('catalog_event_id')!;

    final manager = $$EventsTableTableManager(
      $_db,
      $_db.events,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catalogEventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EventsTable _businessEventIdTable(_$AppDatabase db) => db.events
      .createAlias('coupon_batches__business_event_id__events__event_id');

  $$EventsTableProcessedTableManager? get businessEventId {
    final $_column = $_itemColumn<String>('business_event_id');
    if ($_column == null) return null;
    final manager = $$EventsTableTableManager(
      $_db,
      $_db.events,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_businessEventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $CouponBatchPromotionsTable,
    List<CouponBatchPromotion>
  >
  _couponBatchPromotionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.couponBatchPromotions,
        aliasName:
            'coupon_batches__batch_id__coupon_batch_promotions__batch_id',
      );

  $$CouponBatchPromotionsTableProcessedTableManager
  get couponBatchPromotionsRefs {
    final manager =
        $$CouponBatchPromotionsTableTableManager(
          $_db,
          $_db.couponBatchPromotions,
        ).filter(
          (f) => f.batchId.batchId.sqlEquals($_itemColumn<String>('batch_id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _couponBatchPromotionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CouponBatchesTableFilterComposer
    extends Composer<_$AppDatabase, $CouponBatchesTable> {
  $$CouponBatchesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get distributorNameSnapshot => $composableBuilder(
    column: $table.distributorNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get issuedCount => $composableBuilder(
    column: $table.issuedCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get issuedAt => $composableBuilder(
    column: $table.issuedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get validFrom => $composableBuilder(
    column: $table.validFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timezoneSnapshot => $composableBuilder(
    column: $table.timezoneSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get validityLabelSnapshot => $composableBuilder(
    column: $table.validityLabelSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paper => $composableBuilder(
    column: $table.paper,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateVersion => $composableBuilder(
    column: $table.templateVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get businessNameSnapshot => $composableBuilder(
    column: $table.businessNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get businessDescriptionSnapshot => $composableBuilder(
    column: $table.businessDescriptionSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get businessAddressSnapshot => $composableBuilder(
    column: $table.businessAddressSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get businessOpeningHoursSnapshot => $composableBuilder(
    column: $table.businessOpeningHoursSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get businessPhoneSnapshot => $composableBuilder(
    column: $table.businessPhoneSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get businessGoogleMapsUrlSnapshot => $composableBuilder(
    column: $table.businessGoogleMapsUrlSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$EventsTableFilterComposer get issuanceId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.issuanceId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableFilterComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DistributorsTableFilterComposer get distributorId {
    final $$DistributorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.distributorId,
      referencedTable: $db.distributors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DistributorsTableFilterComposer(
            $db: $db,
            $table: $db.distributors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableFilterComposer get catalogEventId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catalogEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableFilterComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableFilterComposer get businessEventId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.businessEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableFilterComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> couponBatchPromotionsRefs(
    Expression<bool> Function($$CouponBatchPromotionsTableFilterComposer f) f,
  ) {
    final $$CouponBatchPromotionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.batchId,
          referencedTable: $db.couponBatchPromotions,
          getReferencedColumn: (t) => t.batchId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CouponBatchPromotionsTableFilterComposer(
                $db: $db,
                $table: $db.couponBatchPromotions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CouponBatchesTableOrderingComposer
    extends Composer<_$AppDatabase, $CouponBatchesTable> {
  $$CouponBatchesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get distributorNameSnapshot => $composableBuilder(
    column: $table.distributorNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get issuedCount => $composableBuilder(
    column: $table.issuedCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get issuedAt => $composableBuilder(
    column: $table.issuedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get validFrom => $composableBuilder(
    column: $table.validFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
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

  ColumnOrderings<String> get timezoneSnapshot => $composableBuilder(
    column: $table.timezoneSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get validityLabelSnapshot => $composableBuilder(
    column: $table.validityLabelSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paper => $composableBuilder(
    column: $table.paper,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateVersion => $composableBuilder(
    column: $table.templateVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get businessNameSnapshot => $composableBuilder(
    column: $table.businessNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get businessDescriptionSnapshot => $composableBuilder(
    column: $table.businessDescriptionSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get businessAddressSnapshot => $composableBuilder(
    column: $table.businessAddressSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get businessOpeningHoursSnapshot =>
      $composableBuilder(
        column: $table.businessOpeningHoursSnapshot,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<String> get businessPhoneSnapshot => $composableBuilder(
    column: $table.businessPhoneSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get businessGoogleMapsUrlSnapshot =>
      $composableBuilder(
        column: $table.businessGoogleMapsUrlSnapshot,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$EventsTableOrderingComposer get issuanceId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.issuanceId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableOrderingComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DistributorsTableOrderingComposer get distributorId {
    final $$DistributorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.distributorId,
      referencedTable: $db.distributors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DistributorsTableOrderingComposer(
            $db: $db,
            $table: $db.distributors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableOrderingComposer get catalogEventId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catalogEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableOrderingComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableOrderingComposer get businessEventId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.businessEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableOrderingComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CouponBatchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CouponBatchesTable> {
  $$CouponBatchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get batchId =>
      $composableBuilder(column: $table.batchId, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get distributorNameSnapshot => $composableBuilder(
    column: $table.distributorNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get issuedCount => $composableBuilder(
    column: $table.issuedCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get issuedAt =>
      $composableBuilder(column: $table.issuedAt, builder: (column) => column);

  GeneratedColumn<int> get validFrom =>
      $composableBuilder(column: $table.validFrom, builder: (column) => column);

  GeneratedColumn<int> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get timezoneSnapshot => $composableBuilder(
    column: $table.timezoneSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get validityLabelSnapshot => $composableBuilder(
    column: $table.validityLabelSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paper =>
      $composableBuilder(column: $table.paper, builder: (column) => column);

  GeneratedColumn<String> get templateVersion => $composableBuilder(
    column: $table.templateVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get businessNameSnapshot => $composableBuilder(
    column: $table.businessNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get businessDescriptionSnapshot => $composableBuilder(
    column: $table.businessDescriptionSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get businessAddressSnapshot => $composableBuilder(
    column: $table.businessAddressSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get businessOpeningHoursSnapshot =>
      $composableBuilder(
        column: $table.businessOpeningHoursSnapshot,
        builder: (column) => column,
      );

  GeneratedColumn<String> get businessPhoneSnapshot => $composableBuilder(
    column: $table.businessPhoneSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get businessGoogleMapsUrlSnapshot =>
      $composableBuilder(
        column: $table.businessGoogleMapsUrlSnapshot,
        builder: (column) => column,
      );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$EventsTableAnnotationComposer get issuanceId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.issuanceId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableAnnotationComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DistributorsTableAnnotationComposer get distributorId {
    final $$DistributorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.distributorId,
      referencedTable: $db.distributors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DistributorsTableAnnotationComposer(
            $db: $db,
            $table: $db.distributors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableAnnotationComposer get catalogEventId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catalogEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableAnnotationComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableAnnotationComposer get businessEventId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.businessEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableAnnotationComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> couponBatchPromotionsRefs<T extends Object>(
    Expression<T> Function($$CouponBatchPromotionsTableAnnotationComposer a) f,
  ) {
    final $$CouponBatchPromotionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.batchId,
          referencedTable: $db.couponBatchPromotions,
          getReferencedColumn: (t) => t.batchId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CouponBatchPromotionsTableAnnotationComposer(
                $db: $db,
                $table: $db.couponBatchPromotions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CouponBatchesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CouponBatchesTable,
          CouponBatche,
          $$CouponBatchesTableFilterComposer,
          $$CouponBatchesTableOrderingComposer,
          $$CouponBatchesTableAnnotationComposer,
          $$CouponBatchesTableCreateCompanionBuilder,
          $$CouponBatchesTableUpdateCompanionBuilder,
          (CouponBatche, $$CouponBatchesTableReferences),
          CouponBatche,
          PrefetchHooks Function({
            bool issuanceId,
            bool distributorId,
            bool catalogEventId,
            bool businessEventId,
            bool couponBatchPromotionsRefs,
          })
        > {
  $$CouponBatchesTableTableManager(_$AppDatabase db, $CouponBatchesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CouponBatchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CouponBatchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CouponBatchesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> batchId = const Value.absent(),
                Value<String> issuanceId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> distributorId = const Value.absent(),
                Value<String> distributorNameSnapshot = const Value.absent(),
                Value<String> catalogEventId = const Value.absent(),
                Value<int> issuedCount = const Value.absent(),
                Value<int> issuedAt = const Value.absent(),
                Value<int> validFrom = const Value.absent(),
                Value<int> expiresAt = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String> endDate = const Value.absent(),
                Value<String> timezoneSnapshot = const Value.absent(),
                Value<String> validityLabelSnapshot = const Value.absent(),
                Value<String> paper = const Value.absent(),
                Value<String> templateVersion = const Value.absent(),
                Value<String?> businessEventId = const Value.absent(),
                Value<String?> businessNameSnapshot = const Value.absent(),
                Value<String?> businessDescriptionSnapshot =
                    const Value.absent(),
                Value<String?> businessAddressSnapshot = const Value.absent(),
                Value<String?> businessOpeningHoursSnapshot =
                    const Value.absent(),
                Value<String?> businessPhoneSnapshot = const Value.absent(),
                Value<String?> businessGoogleMapsUrlSnapshot =
                    const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CouponBatchesCompanion(
                batchId: batchId,
                issuanceId: issuanceId,
                position: position,
                name: name,
                distributorId: distributorId,
                distributorNameSnapshot: distributorNameSnapshot,
                catalogEventId: catalogEventId,
                issuedCount: issuedCount,
                issuedAt: issuedAt,
                validFrom: validFrom,
                expiresAt: expiresAt,
                startDate: startDate,
                endDate: endDate,
                timezoneSnapshot: timezoneSnapshot,
                validityLabelSnapshot: validityLabelSnapshot,
                paper: paper,
                templateVersion: templateVersion,
                businessEventId: businessEventId,
                businessNameSnapshot: businessNameSnapshot,
                businessDescriptionSnapshot: businessDescriptionSnapshot,
                businessAddressSnapshot: businessAddressSnapshot,
                businessOpeningHoursSnapshot: businessOpeningHoursSnapshot,
                businessPhoneSnapshot: businessPhoneSnapshot,
                businessGoogleMapsUrlSnapshot: businessGoogleMapsUrlSnapshot,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String batchId,
                required String issuanceId,
                required int position,
                required String name,
                required String distributorId,
                required String distributorNameSnapshot,
                required String catalogEventId,
                required int issuedCount,
                required int issuedAt,
                required int validFrom,
                required int expiresAt,
                required String startDate,
                required String endDate,
                required String timezoneSnapshot,
                required String validityLabelSnapshot,
                required String paper,
                required String templateVersion,
                Value<String?> businessEventId = const Value.absent(),
                Value<String?> businessNameSnapshot = const Value.absent(),
                Value<String?> businessDescriptionSnapshot =
                    const Value.absent(),
                Value<String?> businessAddressSnapshot = const Value.absent(),
                Value<String?> businessOpeningHoursSnapshot =
                    const Value.absent(),
                Value<String?> businessPhoneSnapshot = const Value.absent(),
                Value<String?> businessGoogleMapsUrlSnapshot =
                    const Value.absent(),
                required String status,
                Value<int> rowid = const Value.absent(),
              }) => CouponBatchesCompanion.insert(
                batchId: batchId,
                issuanceId: issuanceId,
                position: position,
                name: name,
                distributorId: distributorId,
                distributorNameSnapshot: distributorNameSnapshot,
                catalogEventId: catalogEventId,
                issuedCount: issuedCount,
                issuedAt: issuedAt,
                validFrom: validFrom,
                expiresAt: expiresAt,
                startDate: startDate,
                endDate: endDate,
                timezoneSnapshot: timezoneSnapshot,
                validityLabelSnapshot: validityLabelSnapshot,
                paper: paper,
                templateVersion: templateVersion,
                businessEventId: businessEventId,
                businessNameSnapshot: businessNameSnapshot,
                businessDescriptionSnapshot: businessDescriptionSnapshot,
                businessAddressSnapshot: businessAddressSnapshot,
                businessOpeningHoursSnapshot: businessOpeningHoursSnapshot,
                businessPhoneSnapshot: businessPhoneSnapshot,
                businessGoogleMapsUrlSnapshot: businessGoogleMapsUrlSnapshot,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CouponBatchesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                issuanceId = false,
                distributorId = false,
                catalogEventId = false,
                businessEventId = false,
                couponBatchPromotionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (couponBatchPromotionsRefs) db.couponBatchPromotions,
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
                        if (issuanceId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.issuanceId,
                                    referencedTable:
                                        $$CouponBatchesTableReferences
                                            ._issuanceIdTable(db),
                                    referencedColumn:
                                        $$CouponBatchesTableReferences
                                            ._issuanceIdTable(db)
                                            .eventId,
                                  )
                                  as T;
                        }
                        if (distributorId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.distributorId,
                                    referencedTable:
                                        $$CouponBatchesTableReferences
                                            ._distributorIdTable(db),
                                    referencedColumn:
                                        $$CouponBatchesTableReferences
                                            ._distributorIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (catalogEventId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.catalogEventId,
                                    referencedTable:
                                        $$CouponBatchesTableReferences
                                            ._catalogEventIdTable(db),
                                    referencedColumn:
                                        $$CouponBatchesTableReferences
                                            ._catalogEventIdTable(db)
                                            .eventId,
                                  )
                                  as T;
                        }
                        if (businessEventId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.businessEventId,
                                    referencedTable:
                                        $$CouponBatchesTableReferences
                                            ._businessEventIdTable(db),
                                    referencedColumn:
                                        $$CouponBatchesTableReferences
                                            ._businessEventIdTable(db)
                                            .eventId,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (couponBatchPromotionsRefs)
                        await $_getPrefetchedData<
                          CouponBatche,
                          $CouponBatchesTable,
                          CouponBatchPromotion
                        >(
                          currentTable: table,
                          referencedTable: $$CouponBatchesTableReferences
                              ._couponBatchPromotionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CouponBatchesTableReferences(
                                db,
                                table,
                                p0,
                              ).couponBatchPromotionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.batchId == item.batchId,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CouponBatchesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CouponBatchesTable,
      CouponBatche,
      $$CouponBatchesTableFilterComposer,
      $$CouponBatchesTableOrderingComposer,
      $$CouponBatchesTableAnnotationComposer,
      $$CouponBatchesTableCreateCompanionBuilder,
      $$CouponBatchesTableUpdateCompanionBuilder,
      (CouponBatche, $$CouponBatchesTableReferences),
      CouponBatche,
      PrefetchHooks Function({
        bool issuanceId,
        bool distributorId,
        bool catalogEventId,
        bool businessEventId,
        bool couponBatchPromotionsRefs,
      })
    >;
typedef $$CouponBatchPromotionsTableCreateCompanionBuilder =
    CouponBatchPromotionsCompanion Function({
      required String batchPromotionId,
      required String batchId,
      required int position,
      required String campaignId,
      required String benefitIdSnapshot,
      required String catalogEventId,
      required String campaignNameSnapshot,
      required String benefitNameSnapshot,
      required String benefitDescriptionSnapshot,
      required String termsSnapshot,
      required int issuedCount,
      Value<int> rowid,
    });
typedef $$CouponBatchPromotionsTableUpdateCompanionBuilder =
    CouponBatchPromotionsCompanion Function({
      Value<String> batchPromotionId,
      Value<String> batchId,
      Value<int> position,
      Value<String> campaignId,
      Value<String> benefitIdSnapshot,
      Value<String> catalogEventId,
      Value<String> campaignNameSnapshot,
      Value<String> benefitNameSnapshot,
      Value<String> benefitDescriptionSnapshot,
      Value<String> termsSnapshot,
      Value<int> issuedCount,
      Value<int> rowid,
    });

final class $$CouponBatchPromotionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CouponBatchPromotionsTable,
          CouponBatchPromotion
        > {
  $$CouponBatchPromotionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CouponBatchesTable _batchIdTable(_$AppDatabase db) =>
      db.couponBatches.createAlias(
        'coupon_batch_promotions__batch_id__coupon_batches__batch_id',
      );

  $$CouponBatchesTableProcessedTableManager get batchId {
    final $_column = $_itemColumn<String>('batch_id')!;

    final manager = $$CouponBatchesTableTableManager(
      $_db,
      $_db.couponBatches,
    ).filter((f) => f.batchId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_batchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CampaignsTable _campaignIdTable(_$AppDatabase db) =>
      db.campaigns.createAlias(
        'coupon_batch_promotions__campaign_id__campaigns__campaign_id',
      );

  $$CampaignsTableProcessedTableManager get campaignId {
    final $_column = $_itemColumn<String>('campaign_id')!;

    final manager = $$CampaignsTableTableManager(
      $_db,
      $_db.campaigns,
    ).filter((f) => f.campaignId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_campaignIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BenefitsTable _benefitIdSnapshotTable(_$AppDatabase db) =>
      db.benefits.createAlias(
        'coupon_batch_promotions__benefit_id_snapshot__benefits__benefit_id',
      );

  $$BenefitsTableProcessedTableManager get benefitIdSnapshot {
    final $_column = $_itemColumn<String>('benefit_id_snapshot')!;

    final manager = $$BenefitsTableTableManager(
      $_db,
      $_db.benefits,
    ).filter((f) => f.benefitId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_benefitIdSnapshotTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EventsTable _catalogEventIdTable(_$AppDatabase db) =>
      db.events.createAlias(
        'coupon_batch_promotions__catalog_event_id__events__event_id',
      );

  $$EventsTableProcessedTableManager get catalogEventId {
    final $_column = $_itemColumn<String>('catalog_event_id')!;

    final manager = $$EventsTableTableManager(
      $_db,
      $_db.events,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_catalogEventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CouponsTable, List<Coupon>> _couponsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.coupons,
    aliasName:
        'coupon_batch_promotions__batch_promotion_id__coupons__batch_promotion_id',
  );

  $$CouponsTableProcessedTableManager get couponsRefs {
    final manager = $$CouponsTableTableManager($_db, $_db.coupons).filter(
      (f) => f.batchPromotionId.batchPromotionId.sqlEquals(
        $_itemColumn<String>('batch_promotion_id')!,
      ),
    );

    final cache = $_typedResult.readTableOrNull(_couponsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CouponBatchPromotionsTableFilterComposer
    extends Composer<_$AppDatabase, $CouponBatchPromotionsTable> {
  $$CouponBatchPromotionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get batchPromotionId => $composableBuilder(
    column: $table.batchPromotionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get campaignNameSnapshot => $composableBuilder(
    column: $table.campaignNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get benefitNameSnapshot => $composableBuilder(
    column: $table.benefitNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get benefitDescriptionSnapshot => $composableBuilder(
    column: $table.benefitDescriptionSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get termsSnapshot => $composableBuilder(
    column: $table.termsSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get issuedCount => $composableBuilder(
    column: $table.issuedCount,
    builder: (column) => ColumnFilters(column),
  );

  $$CouponBatchesTableFilterComposer get batchId {
    final $$CouponBatchesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.couponBatches,
      getReferencedColumn: (t) => t.batchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponBatchesTableFilterComposer(
            $db: $db,
            $table: $db.couponBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CampaignsTableFilterComposer get campaignId {
    final $$CampaignsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.campaignId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.campaignId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CampaignsTableFilterComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BenefitsTableFilterComposer get benefitIdSnapshot {
    final $$BenefitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.benefitIdSnapshot,
      referencedTable: $db.benefits,
      getReferencedColumn: (t) => t.benefitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BenefitsTableFilterComposer(
            $db: $db,
            $table: $db.benefits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableFilterComposer get catalogEventId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catalogEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableFilterComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> couponsRefs(
    Expression<bool> Function($$CouponsTableFilterComposer f) f,
  ) {
    final $$CouponsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchPromotionId,
      referencedTable: $db.coupons,
      getReferencedColumn: (t) => t.batchPromotionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponsTableFilterComposer(
            $db: $db,
            $table: $db.coupons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CouponBatchPromotionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CouponBatchPromotionsTable> {
  $$CouponBatchPromotionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get batchPromotionId => $composableBuilder(
    column: $table.batchPromotionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get campaignNameSnapshot => $composableBuilder(
    column: $table.campaignNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get benefitNameSnapshot => $composableBuilder(
    column: $table.benefitNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get benefitDescriptionSnapshot => $composableBuilder(
    column: $table.benefitDescriptionSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get termsSnapshot => $composableBuilder(
    column: $table.termsSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get issuedCount => $composableBuilder(
    column: $table.issuedCount,
    builder: (column) => ColumnOrderings(column),
  );

  $$CouponBatchesTableOrderingComposer get batchId {
    final $$CouponBatchesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.couponBatches,
      getReferencedColumn: (t) => t.batchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponBatchesTableOrderingComposer(
            $db: $db,
            $table: $db.couponBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CampaignsTableOrderingComposer get campaignId {
    final $$CampaignsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.campaignId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.campaignId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CampaignsTableOrderingComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BenefitsTableOrderingComposer get benefitIdSnapshot {
    final $$BenefitsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.benefitIdSnapshot,
      referencedTable: $db.benefits,
      getReferencedColumn: (t) => t.benefitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BenefitsTableOrderingComposer(
            $db: $db,
            $table: $db.benefits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableOrderingComposer get catalogEventId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catalogEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableOrderingComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CouponBatchPromotionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CouponBatchPromotionsTable> {
  $$CouponBatchPromotionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get batchPromotionId => $composableBuilder(
    column: $table.batchPromotionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get campaignNameSnapshot => $composableBuilder(
    column: $table.campaignNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get benefitNameSnapshot => $composableBuilder(
    column: $table.benefitNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get benefitDescriptionSnapshot => $composableBuilder(
    column: $table.benefitDescriptionSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get termsSnapshot => $composableBuilder(
    column: $table.termsSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get issuedCount => $composableBuilder(
    column: $table.issuedCount,
    builder: (column) => column,
  );

  $$CouponBatchesTableAnnotationComposer get batchId {
    final $$CouponBatchesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.couponBatches,
      getReferencedColumn: (t) => t.batchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponBatchesTableAnnotationComposer(
            $db: $db,
            $table: $db.couponBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CampaignsTableAnnotationComposer get campaignId {
    final $$CampaignsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.campaignId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.campaignId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CampaignsTableAnnotationComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BenefitsTableAnnotationComposer get benefitIdSnapshot {
    final $$BenefitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.benefitIdSnapshot,
      referencedTable: $db.benefits,
      getReferencedColumn: (t) => t.benefitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BenefitsTableAnnotationComposer(
            $db: $db,
            $table: $db.benefits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableAnnotationComposer get catalogEventId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.catalogEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableAnnotationComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> couponsRefs<T extends Object>(
    Expression<T> Function($$CouponsTableAnnotationComposer a) f,
  ) {
    final $$CouponsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchPromotionId,
      referencedTable: $db.coupons,
      getReferencedColumn: (t) => t.batchPromotionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponsTableAnnotationComposer(
            $db: $db,
            $table: $db.coupons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CouponBatchPromotionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CouponBatchPromotionsTable,
          CouponBatchPromotion,
          $$CouponBatchPromotionsTableFilterComposer,
          $$CouponBatchPromotionsTableOrderingComposer,
          $$CouponBatchPromotionsTableAnnotationComposer,
          $$CouponBatchPromotionsTableCreateCompanionBuilder,
          $$CouponBatchPromotionsTableUpdateCompanionBuilder,
          (CouponBatchPromotion, $$CouponBatchPromotionsTableReferences),
          CouponBatchPromotion,
          PrefetchHooks Function({
            bool batchId,
            bool campaignId,
            bool benefitIdSnapshot,
            bool catalogEventId,
            bool couponsRefs,
          })
        > {
  $$CouponBatchPromotionsTableTableManager(
    _$AppDatabase db,
    $CouponBatchPromotionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CouponBatchPromotionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CouponBatchPromotionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CouponBatchPromotionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> batchPromotionId = const Value.absent(),
                Value<String> batchId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> campaignId = const Value.absent(),
                Value<String> benefitIdSnapshot = const Value.absent(),
                Value<String> catalogEventId = const Value.absent(),
                Value<String> campaignNameSnapshot = const Value.absent(),
                Value<String> benefitNameSnapshot = const Value.absent(),
                Value<String> benefitDescriptionSnapshot = const Value.absent(),
                Value<String> termsSnapshot = const Value.absent(),
                Value<int> issuedCount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CouponBatchPromotionsCompanion(
                batchPromotionId: batchPromotionId,
                batchId: batchId,
                position: position,
                campaignId: campaignId,
                benefitIdSnapshot: benefitIdSnapshot,
                catalogEventId: catalogEventId,
                campaignNameSnapshot: campaignNameSnapshot,
                benefitNameSnapshot: benefitNameSnapshot,
                benefitDescriptionSnapshot: benefitDescriptionSnapshot,
                termsSnapshot: termsSnapshot,
                issuedCount: issuedCount,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String batchPromotionId,
                required String batchId,
                required int position,
                required String campaignId,
                required String benefitIdSnapshot,
                required String catalogEventId,
                required String campaignNameSnapshot,
                required String benefitNameSnapshot,
                required String benefitDescriptionSnapshot,
                required String termsSnapshot,
                required int issuedCount,
                Value<int> rowid = const Value.absent(),
              }) => CouponBatchPromotionsCompanion.insert(
                batchPromotionId: batchPromotionId,
                batchId: batchId,
                position: position,
                campaignId: campaignId,
                benefitIdSnapshot: benefitIdSnapshot,
                catalogEventId: catalogEventId,
                campaignNameSnapshot: campaignNameSnapshot,
                benefitNameSnapshot: benefitNameSnapshot,
                benefitDescriptionSnapshot: benefitDescriptionSnapshot,
                termsSnapshot: termsSnapshot,
                issuedCount: issuedCount,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CouponBatchPromotionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                batchId = false,
                campaignId = false,
                benefitIdSnapshot = false,
                catalogEventId = false,
                couponsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (couponsRefs) db.coupons],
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
                        if (batchId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.batchId,
                                    referencedTable:
                                        $$CouponBatchPromotionsTableReferences
                                            ._batchIdTable(db),
                                    referencedColumn:
                                        $$CouponBatchPromotionsTableReferences
                                            ._batchIdTable(db)
                                            .batchId,
                                  )
                                  as T;
                        }
                        if (campaignId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.campaignId,
                                    referencedTable:
                                        $$CouponBatchPromotionsTableReferences
                                            ._campaignIdTable(db),
                                    referencedColumn:
                                        $$CouponBatchPromotionsTableReferences
                                            ._campaignIdTable(db)
                                            .campaignId,
                                  )
                                  as T;
                        }
                        if (benefitIdSnapshot) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.benefitIdSnapshot,
                                    referencedTable:
                                        $$CouponBatchPromotionsTableReferences
                                            ._benefitIdSnapshotTable(db),
                                    referencedColumn:
                                        $$CouponBatchPromotionsTableReferences
                                            ._benefitIdSnapshotTable(db)
                                            .benefitId,
                                  )
                                  as T;
                        }
                        if (catalogEventId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.catalogEventId,
                                    referencedTable:
                                        $$CouponBatchPromotionsTableReferences
                                            ._catalogEventIdTable(db),
                                    referencedColumn:
                                        $$CouponBatchPromotionsTableReferences
                                            ._catalogEventIdTable(db)
                                            .eventId,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (couponsRefs)
                        await $_getPrefetchedData<
                          CouponBatchPromotion,
                          $CouponBatchPromotionsTable,
                          Coupon
                        >(
                          currentTable: table,
                          referencedTable:
                              $$CouponBatchPromotionsTableReferences
                                  ._couponsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CouponBatchPromotionsTableReferences(
                                db,
                                table,
                                p0,
                              ).couponsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) =>
                                    e.batchPromotionId == item.batchPromotionId,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CouponBatchPromotionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CouponBatchPromotionsTable,
      CouponBatchPromotion,
      $$CouponBatchPromotionsTableFilterComposer,
      $$CouponBatchPromotionsTableOrderingComposer,
      $$CouponBatchPromotionsTableAnnotationComposer,
      $$CouponBatchPromotionsTableCreateCompanionBuilder,
      $$CouponBatchPromotionsTableUpdateCompanionBuilder,
      (CouponBatchPromotion, $$CouponBatchPromotionsTableReferences),
      CouponBatchPromotion,
      PrefetchHooks Function({
        bool batchId,
        bool campaignId,
        bool benefitIdSnapshot,
        bool catalogEventId,
        bool couponsRefs,
      })
    >;
typedef $$CouponsTableCreateCompanionBuilder =
    CouponsCompanion Function({
      required String couponId,
      required String batchPromotionId,
      required int position,
      required String folio,
      required String token,
      required String status,
      Value<int> rowid,
    });
typedef $$CouponsTableUpdateCompanionBuilder =
    CouponsCompanion Function({
      Value<String> couponId,
      Value<String> batchPromotionId,
      Value<int> position,
      Value<String> folio,
      Value<String> token,
      Value<String> status,
      Value<int> rowid,
    });

final class $$CouponsTableReferences
    extends BaseReferences<_$AppDatabase, $CouponsTable, Coupon> {
  $$CouponsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CouponBatchPromotionsTable _batchPromotionIdTable(
    _$AppDatabase db,
  ) => db.couponBatchPromotions.createAlias(
    'coupons__batch_promotion_id__coupon_batch_promotions__batch_promotion_id',
  );

  $$CouponBatchPromotionsTableProcessedTableManager get batchPromotionId {
    final $_column = $_itemColumn<String>('batch_promotion_id')!;

    final manager = $$CouponBatchPromotionsTableTableManager(
      $_db,
      $_db.couponBatchPromotions,
    ).filter((f) => f.batchPromotionId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_batchPromotionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$RedemptionsTable, List<Redemption>>
  _redemptionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.redemptions,
    aliasName: 'coupons__coupon_id__redemptions__coupon_id',
  );

  $$RedemptionsTableProcessedTableManager get redemptionsRefs {
    final manager = $$RedemptionsTableTableManager($_db, $_db.redemptions)
        .filter(
          (f) =>
              f.couponId.couponId.sqlEquals($_itemColumn<String>('coupon_id')!),
        );

    final cache = $_typedResult.readTableOrNull(_redemptionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CouponsTableFilterComposer
    extends Composer<_$AppDatabase, $CouponsTable> {
  $$CouponsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get couponId => $composableBuilder(
    column: $table.couponId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get folio => $composableBuilder(
    column: $table.folio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$CouponBatchPromotionsTableFilterComposer get batchPromotionId {
    final $$CouponBatchPromotionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.batchPromotionId,
          referencedTable: $db.couponBatchPromotions,
          getReferencedColumn: (t) => t.batchPromotionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CouponBatchPromotionsTableFilterComposer(
                $db: $db,
                $table: $db.couponBatchPromotions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<bool> redemptionsRefs(
    Expression<bool> Function($$RedemptionsTableFilterComposer f) f,
  ) {
    final $$RedemptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.couponId,
      referencedTable: $db.redemptions,
      getReferencedColumn: (t) => t.couponId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RedemptionsTableFilterComposer(
            $db: $db,
            $table: $db.redemptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CouponsTableOrderingComposer
    extends Composer<_$AppDatabase, $CouponsTable> {
  $$CouponsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get couponId => $composableBuilder(
    column: $table.couponId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get folio => $composableBuilder(
    column: $table.folio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$CouponBatchPromotionsTableOrderingComposer get batchPromotionId {
    final $$CouponBatchPromotionsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.batchPromotionId,
          referencedTable: $db.couponBatchPromotions,
          getReferencedColumn: (t) => t.batchPromotionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CouponBatchPromotionsTableOrderingComposer(
                $db: $db,
                $table: $db.couponBatchPromotions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$CouponsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CouponsTable> {
  $$CouponsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get couponId =>
      $composableBuilder(column: $table.couponId, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get folio =>
      $composableBuilder(column: $table.folio, builder: (column) => column);

  GeneratedColumn<String> get token =>
      $composableBuilder(column: $table.token, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$CouponBatchPromotionsTableAnnotationComposer get batchPromotionId {
    final $$CouponBatchPromotionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.batchPromotionId,
          referencedTable: $db.couponBatchPromotions,
          getReferencedColumn: (t) => t.batchPromotionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CouponBatchPromotionsTableAnnotationComposer(
                $db: $db,
                $table: $db.couponBatchPromotions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> redemptionsRefs<T extends Object>(
    Expression<T> Function($$RedemptionsTableAnnotationComposer a) f,
  ) {
    final $$RedemptionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.couponId,
      referencedTable: $db.redemptions,
      getReferencedColumn: (t) => t.couponId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RedemptionsTableAnnotationComposer(
            $db: $db,
            $table: $db.redemptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CouponsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CouponsTable,
          Coupon,
          $$CouponsTableFilterComposer,
          $$CouponsTableOrderingComposer,
          $$CouponsTableAnnotationComposer,
          $$CouponsTableCreateCompanionBuilder,
          $$CouponsTableUpdateCompanionBuilder,
          (Coupon, $$CouponsTableReferences),
          Coupon,
          PrefetchHooks Function({bool batchPromotionId, bool redemptionsRefs})
        > {
  $$CouponsTableTableManager(_$AppDatabase db, $CouponsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CouponsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CouponsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CouponsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> couponId = const Value.absent(),
                Value<String> batchPromotionId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> folio = const Value.absent(),
                Value<String> token = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CouponsCompanion(
                couponId: couponId,
                batchPromotionId: batchPromotionId,
                position: position,
                folio: folio,
                token: token,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String couponId,
                required String batchPromotionId,
                required int position,
                required String folio,
                required String token,
                required String status,
                Value<int> rowid = const Value.absent(),
              }) => CouponsCompanion.insert(
                couponId: couponId,
                batchPromotionId: batchPromotionId,
                position: position,
                folio: folio,
                token: token,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CouponsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({batchPromotionId = false, redemptionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (redemptionsRefs) db.redemptions,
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
                        if (batchPromotionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.batchPromotionId,
                                    referencedTable: $$CouponsTableReferences
                                        ._batchPromotionIdTable(db),
                                    referencedColumn: $$CouponsTableReferences
                                        ._batchPromotionIdTable(db)
                                        .batchPromotionId,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (redemptionsRefs)
                        await $_getPrefetchedData<
                          Coupon,
                          $CouponsTable,
                          Redemption
                        >(
                          currentTable: table,
                          referencedTable: $$CouponsTableReferences
                              ._redemptionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CouponsTableReferences(
                                db,
                                table,
                                p0,
                              ).redemptionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.couponId == item.couponId,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CouponsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CouponsTable,
      Coupon,
      $$CouponsTableFilterComposer,
      $$CouponsTableOrderingComposer,
      $$CouponsTableAnnotationComposer,
      $$CouponsTableCreateCompanionBuilder,
      $$CouponsTableUpdateCompanionBuilder,
      (Coupon, $$CouponsTableReferences),
      Coupon,
      PrefetchHooks Function({bool batchPromotionId, bool redemptionsRefs})
    >;
typedef $$BusinessProfilesTableCreateCompanionBuilder =
    BusinessProfilesCompanion Function({
      required String id,
      required String name,
      Value<String?> description,
      Value<String?> address,
      Value<String?> openingHours,
      Value<String?> phone,
      Value<String?> googleMapsUrl,
      required int version,
      required int createdAt,
      required int updatedAt,
      required String createdEventId,
      required String lastEventId,
      Value<int> rowid,
    });
typedef $$BusinessProfilesTableUpdateCompanionBuilder =
    BusinessProfilesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> description,
      Value<String?> address,
      Value<String?> openingHours,
      Value<String?> phone,
      Value<String?> googleMapsUrl,
      Value<int> version,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<String> createdEventId,
      Value<String> lastEventId,
      Value<int> rowid,
    });

final class $$BusinessProfilesTableReferences
    extends
        BaseReferences<_$AppDatabase, $BusinessProfilesTable, BusinessProfile> {
  $$BusinessProfilesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EventsTable _createdEventIdTable(_$AppDatabase db) => db.events
      .createAlias('business_profile__created_event_id__events__event_id');

  $$EventsTableProcessedTableManager get createdEventId {
    final $_column = $_itemColumn<String>('created_event_id')!;

    final manager = $$EventsTableTableManager(
      $_db,
      $_db.events,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_createdEventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EventsTable _lastEventIdTable(_$AppDatabase db) => db.events
      .createAlias('business_profile__last_event_id__events__event_id');

  $$EventsTableProcessedTableManager get lastEventId {
    final $_column = $_itemColumn<String>('last_event_id')!;

    final manager = $$EventsTableTableManager(
      $_db,
      $_db.events,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lastEventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BusinessProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $BusinessProfilesTable> {
  $$BusinessProfilesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get openingHours => $composableBuilder(
    column: $table.openingHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get googleMapsUrl => $composableBuilder(
    column: $table.googleMapsUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$EventsTableFilterComposer get createdEventId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableFilterComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableFilterComposer get lastEventId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lastEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableFilterComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BusinessProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $BusinessProfilesTable> {
  $$BusinessProfilesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get openingHours => $composableBuilder(
    column: $table.openingHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get googleMapsUrl => $composableBuilder(
    column: $table.googleMapsUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EventsTableOrderingComposer get createdEventId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableOrderingComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableOrderingComposer get lastEventId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lastEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableOrderingComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BusinessProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BusinessProfilesTable> {
  $$BusinessProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get openingHours => $composableBuilder(
    column: $table.openingHours,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get googleMapsUrl => $composableBuilder(
    column: $table.googleMapsUrl,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$EventsTableAnnotationComposer get createdEventId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableAnnotationComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableAnnotationComposer get lastEventId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lastEventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableAnnotationComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BusinessProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BusinessProfilesTable,
          BusinessProfile,
          $$BusinessProfilesTableFilterComposer,
          $$BusinessProfilesTableOrderingComposer,
          $$BusinessProfilesTableAnnotationComposer,
          $$BusinessProfilesTableCreateCompanionBuilder,
          $$BusinessProfilesTableUpdateCompanionBuilder,
          (BusinessProfile, $$BusinessProfilesTableReferences),
          BusinessProfile,
          PrefetchHooks Function({bool createdEventId, bool lastEventId})
        > {
  $$BusinessProfilesTableTableManager(
    _$AppDatabase db,
    $BusinessProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BusinessProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BusinessProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BusinessProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> openingHours = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> googleMapsUrl = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> createdEventId = const Value.absent(),
                Value<String> lastEventId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BusinessProfilesCompanion(
                id: id,
                name: name,
                description: description,
                address: address,
                openingHours: openingHours,
                phone: phone,
                googleMapsUrl: googleMapsUrl,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                createdEventId: createdEventId,
                lastEventId: lastEventId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> description = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> openingHours = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> googleMapsUrl = const Value.absent(),
                required int version,
                required int createdAt,
                required int updatedAt,
                required String createdEventId,
                required String lastEventId,
                Value<int> rowid = const Value.absent(),
              }) => BusinessProfilesCompanion.insert(
                id: id,
                name: name,
                description: description,
                address: address,
                openingHours: openingHours,
                phone: phone,
                googleMapsUrl: googleMapsUrl,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                createdEventId: createdEventId,
                lastEventId: lastEventId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$BusinessProfilesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({createdEventId = false, lastEventId = false}) {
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
                        if (createdEventId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.createdEventId,
                                    referencedTable:
                                        $$BusinessProfilesTableReferences
                                            ._createdEventIdTable(db),
                                    referencedColumn:
                                        $$BusinessProfilesTableReferences
                                            ._createdEventIdTable(db)
                                            .eventId,
                                  )
                                  as T;
                        }
                        if (lastEventId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.lastEventId,
                                    referencedTable:
                                        $$BusinessProfilesTableReferences
                                            ._lastEventIdTable(db),
                                    referencedColumn:
                                        $$BusinessProfilesTableReferences
                                            ._lastEventIdTable(db)
                                            .eventId,
                                  )
                                  as T;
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

typedef $$BusinessProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BusinessProfilesTable,
      BusinessProfile,
      $$BusinessProfilesTableFilterComposer,
      $$BusinessProfilesTableOrderingComposer,
      $$BusinessProfilesTableAnnotationComposer,
      $$BusinessProfilesTableCreateCompanionBuilder,
      $$BusinessProfilesTableUpdateCompanionBuilder,
      (BusinessProfile, $$BusinessProfilesTableReferences),
      BusinessProfile,
      PrefetchHooks Function({bool createdEventId, bool lastEventId})
    >;
typedef $$RedemptionsTableCreateCompanionBuilder =
    RedemptionsCompanion Function({
      required String couponId,
      required String eventId,
      required int redeemedAt,
      Value<int> rowid,
    });
typedef $$RedemptionsTableUpdateCompanionBuilder =
    RedemptionsCompanion Function({
      Value<String> couponId,
      Value<String> eventId,
      Value<int> redeemedAt,
      Value<int> rowid,
    });

final class $$RedemptionsTableReferences
    extends BaseReferences<_$AppDatabase, $RedemptionsTable, Redemption> {
  $$RedemptionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CouponsTable _couponIdTable(_$AppDatabase db) =>
      db.coupons.createAlias('redemptions__coupon_id__coupons__coupon_id');

  $$CouponsTableProcessedTableManager get couponId {
    final $_column = $_itemColumn<String>('coupon_id')!;

    final manager = $$CouponsTableTableManager(
      $_db,
      $_db.coupons,
    ).filter((f) => f.couponId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_couponIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EventsTable _eventIdTable(_$AppDatabase db) =>
      db.events.createAlias('redemptions__event_id__events__event_id');

  $$EventsTableProcessedTableManager get eventId {
    final $_column = $_itemColumn<String>('event_id')!;

    final manager = $$EventsTableTableManager(
      $_db,
      $_db.events,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_eventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RedemptionsTableFilterComposer
    extends Composer<_$AppDatabase, $RedemptionsTable> {
  $$RedemptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get redeemedAt => $composableBuilder(
    column: $table.redeemedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CouponsTableFilterComposer get couponId {
    final $$CouponsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.couponId,
      referencedTable: $db.coupons,
      getReferencedColumn: (t) => t.couponId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponsTableFilterComposer(
            $db: $db,
            $table: $db.coupons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableFilterComposer get eventId {
    final $$EventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableFilterComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RedemptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $RedemptionsTable> {
  $$RedemptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get redeemedAt => $composableBuilder(
    column: $table.redeemedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CouponsTableOrderingComposer get couponId {
    final $$CouponsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.couponId,
      referencedTable: $db.coupons,
      getReferencedColumn: (t) => t.couponId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponsTableOrderingComposer(
            $db: $db,
            $table: $db.coupons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableOrderingComposer get eventId {
    final $$EventsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableOrderingComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RedemptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RedemptionsTable> {
  $$RedemptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get redeemedAt => $composableBuilder(
    column: $table.redeemedAt,
    builder: (column) => column,
  );

  $$CouponsTableAnnotationComposer get couponId {
    final $$CouponsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.couponId,
      referencedTable: $db.coupons,
      getReferencedColumn: (t) => t.couponId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CouponsTableAnnotationComposer(
            $db: $db,
            $table: $db.coupons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EventsTableAnnotationComposer get eventId {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.events,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EventsTableAnnotationComposer(
            $db: $db,
            $table: $db.events,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RedemptionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RedemptionsTable,
          Redemption,
          $$RedemptionsTableFilterComposer,
          $$RedemptionsTableOrderingComposer,
          $$RedemptionsTableAnnotationComposer,
          $$RedemptionsTableCreateCompanionBuilder,
          $$RedemptionsTableUpdateCompanionBuilder,
          (Redemption, $$RedemptionsTableReferences),
          Redemption,
          PrefetchHooks Function({bool couponId, bool eventId})
        > {
  $$RedemptionsTableTableManager(_$AppDatabase db, $RedemptionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RedemptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RedemptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RedemptionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> couponId = const Value.absent(),
                Value<String> eventId = const Value.absent(),
                Value<int> redeemedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RedemptionsCompanion(
                couponId: couponId,
                eventId: eventId,
                redeemedAt: redeemedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String couponId,
                required String eventId,
                required int redeemedAt,
                Value<int> rowid = const Value.absent(),
              }) => RedemptionsCompanion.insert(
                couponId: couponId,
                eventId: eventId,
                redeemedAt: redeemedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RedemptionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({couponId = false, eventId = false}) {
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
                    if (couponId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.couponId,
                                referencedTable: $$RedemptionsTableReferences
                                    ._couponIdTable(db),
                                referencedColumn: $$RedemptionsTableReferences
                                    ._couponIdTable(db)
                                    .couponId,
                              )
                              as T;
                    }
                    if (eventId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.eventId,
                                referencedTable: $$RedemptionsTableReferences
                                    ._eventIdTable(db),
                                referencedColumn: $$RedemptionsTableReferences
                                    ._eventIdTable(db)
                                    .eventId,
                              )
                              as T;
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

typedef $$RedemptionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RedemptionsTable,
      Redemption,
      $$RedemptionsTableFilterComposer,
      $$RedemptionsTableOrderingComposer,
      $$RedemptionsTableAnnotationComposer,
      $$RedemptionsTableCreateCompanionBuilder,
      $$RedemptionsTableUpdateCompanionBuilder,
      (Redemption, $$RedemptionsTableReferences),
      Redemption,
      PrefetchHooks Function({bool couponId, bool eventId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LocalInstallationsTableTableManager get localInstallations =>
      $$LocalInstallationsTableTableManager(_db, _db.localInstallations);
  $$EventsTableTableManager get events =>
      $$EventsTableTableManager(_db, _db.events);
  $$DistributorsTableTableManager get distributors =>
      $$DistributorsTableTableManager(_db, _db.distributors);
  $$BenefitsTableTableManager get benefits =>
      $$BenefitsTableTableManager(_db, _db.benefits);
  $$CampaignsTableTableManager get campaigns =>
      $$CampaignsTableTableManager(_db, _db.campaigns);
  $$CouponBatchesTableTableManager get couponBatches =>
      $$CouponBatchesTableTableManager(_db, _db.couponBatches);
  $$CouponBatchPromotionsTableTableManager get couponBatchPromotions =>
      $$CouponBatchPromotionsTableTableManager(_db, _db.couponBatchPromotions);
  $$CouponsTableTableManager get coupons =>
      $$CouponsTableTableManager(_db, _db.coupons);
  $$BusinessProfilesTableTableManager get businessProfiles =>
      $$BusinessProfilesTableTableManager(_db, _db.businessProfiles);
  $$RedemptionsTableTableManager get redemptions =>
      $$RedemptionsTableTableManager(_db, _db.redemptions);
}
