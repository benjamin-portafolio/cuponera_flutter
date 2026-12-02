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

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LocalInstallationsTable localInstallations =
      $LocalInstallationsTable(this);
  late final $EventsTable events = $EventsTable(this);
  late final $DistributorsTable distributors = $DistributorsTable(this);
  late final $BenefitsTable benefits = $BenefitsTable(this);
  late final $CampaignsTable campaigns = $CampaignsTable(this);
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
          PrefetchHooks Function({bool createdEventId, bool lastEventId})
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
                    return [];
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
      PrefetchHooks Function({bool createdEventId, bool lastEventId})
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
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (campaignsRefs) db.campaigns],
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
              }) {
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
                    return [];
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
      })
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
}
