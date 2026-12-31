// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LocalMedicinesTable extends LocalMedicines
    with TableInfo<$LocalMedicinesTable, LocalMedicine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalMedicinesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _itemSeqMeta = const VerificationMeta(
    'itemSeq',
  );
  @override
  late final GeneratedColumn<String> itemSeq = GeneratedColumn<String>(
    'item_seq',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageChangeStateMeta = const VerificationMeta(
    'imageChangeState',
  );
  @override
  late final GeneratedColumn<String> imageChangeState = GeneratedColumn<String>(
    'image_change_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _pendingImagePathMeta = const VerificationMeta(
    'pendingImagePath',
  );
  @override
  late final GeneratedColumn<String> pendingImagePath = GeneratedColumn<String>(
    'pending_image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _registrationSourceMeta =
      const VerificationMeta('registrationSource');
  @override
  late final GeneratedColumn<String> registrationSource =
      GeneratedColumn<String>(
        'registration_source',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _dosageModeMeta = const VerificationMeta(
    'dosageMode',
  );
  @override
  late final GeneratedColumn<String> dosageMode = GeneratedColumn<String>(
    'dosage_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalStepsMeta = const VerificationMeta(
    'totalSteps',
  );
  @override
  late final GeneratedColumn<int> totalSteps = GeneratedColumn<int>(
    'total_steps',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentStepMeta = const VerificationMeta(
    'currentStep',
  );
  @override
  late final GeneratedColumn<int> currentStep = GeneratedColumn<int>(
    'current_step',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _lastTakenAtMeta = const VerificationMeta(
    'lastTakenAt',
  );
  @override
  late final GeneratedColumn<int> lastTakenAt = GeneratedColumn<int>(
    'last_taken_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _efcyQesitmMeta = const VerificationMeta(
    'efcyQesitm',
  );
  @override
  late final GeneratedColumn<String> efcyQesitm = GeneratedColumn<String>(
    'efcy_qesitm',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _useMethodQesitmMeta = const VerificationMeta(
    'useMethodQesitm',
  );
  @override
  late final GeneratedColumn<String> useMethodQesitm = GeneratedColumn<String>(
    'use_method_qesitm',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _atpnWarnQesitmMeta = const VerificationMeta(
    'atpnWarnQesitm',
  );
  @override
  late final GeneratedColumn<String> atpnWarnQesitm = GeneratedColumn<String>(
    'atpn_warn_qesitm',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _atpnQesitmMeta = const VerificationMeta(
    'atpnQesitm',
  );
  @override
  late final GeneratedColumn<String> atpnQesitm = GeneratedColumn<String>(
    'atpn_qesitm',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _intrcQesitmMeta = const VerificationMeta(
    'intrcQesitm',
  );
  @override
  late final GeneratedColumn<String> intrcQesitm = GeneratedColumn<String>(
    'intrc_qesitm',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seQesitmMeta = const VerificationMeta(
    'seQesitm',
  );
  @override
  late final GeneratedColumn<String> seQesitm = GeneratedColumn<String>(
    'se_qesitm',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _depositMethodQesitmMeta =
      const VerificationMeta('depositMethodQesitm');
  @override
  late final GeneratedColumn<String> depositMethodQesitm =
      GeneratedColumn<String>(
        'deposit_method_qesitm',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lastUpdatedAtMeta = const VerificationMeta(
    'lastUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> lastUpdatedAt = GeneratedColumn<int>(
    'last_updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localRevisionMeta = const VerificationMeta(
    'localRevision',
  );
  @override
  late final GeneratedColumn<int> localRevision = GeneratedColumn<int>(
    'local_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncId,
    serverId,
    itemSeq,
    name,
    imageUrl,
    imageChangeState,
    pendingImagePath,
    registrationSource,
    dosageMode,
    totalSteps,
    currentStep,
    status,
    lastTakenAt,
    efcyQesitm,
    useMethodQesitm,
    atpnWarnQesitm,
    atpnQesitm,
    intrcQesitm,
    seQesitm,
    depositMethodQesitm,
    lastUpdatedAt,
    localRevision,
    isSynced,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_medicines';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalMedicine> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    } else if (isInserting) {
      context.missing(_syncIdMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('item_seq')) {
      context.handle(
        _itemSeqMeta,
        itemSeq.isAcceptableOrUnknown(data['item_seq']!, _itemSeqMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('image_change_state')) {
      context.handle(
        _imageChangeStateMeta,
        imageChangeState.isAcceptableOrUnknown(
          data['image_change_state']!,
          _imageChangeStateMeta,
        ),
      );
    }
    if (data.containsKey('pending_image_path')) {
      context.handle(
        _pendingImagePathMeta,
        pendingImagePath.isAcceptableOrUnknown(
          data['pending_image_path']!,
          _pendingImagePathMeta,
        ),
      );
    }
    if (data.containsKey('registration_source')) {
      context.handle(
        _registrationSourceMeta,
        registrationSource.isAcceptableOrUnknown(
          data['registration_source']!,
          _registrationSourceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_registrationSourceMeta);
    }
    if (data.containsKey('dosage_mode')) {
      context.handle(
        _dosageModeMeta,
        dosageMode.isAcceptableOrUnknown(data['dosage_mode']!, _dosageModeMeta),
      );
    } else if (isInserting) {
      context.missing(_dosageModeMeta);
    }
    if (data.containsKey('total_steps')) {
      context.handle(
        _totalStepsMeta,
        totalSteps.isAcceptableOrUnknown(data['total_steps']!, _totalStepsMeta),
      );
    }
    if (data.containsKey('current_step')) {
      context.handle(
        _currentStepMeta,
        currentStep.isAcceptableOrUnknown(
          data['current_step']!,
          _currentStepMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('last_taken_at')) {
      context.handle(
        _lastTakenAtMeta,
        lastTakenAt.isAcceptableOrUnknown(
          data['last_taken_at']!,
          _lastTakenAtMeta,
        ),
      );
    }
    if (data.containsKey('efcy_qesitm')) {
      context.handle(
        _efcyQesitmMeta,
        efcyQesitm.isAcceptableOrUnknown(data['efcy_qesitm']!, _efcyQesitmMeta),
      );
    }
    if (data.containsKey('use_method_qesitm')) {
      context.handle(
        _useMethodQesitmMeta,
        useMethodQesitm.isAcceptableOrUnknown(
          data['use_method_qesitm']!,
          _useMethodQesitmMeta,
        ),
      );
    }
    if (data.containsKey('atpn_warn_qesitm')) {
      context.handle(
        _atpnWarnQesitmMeta,
        atpnWarnQesitm.isAcceptableOrUnknown(
          data['atpn_warn_qesitm']!,
          _atpnWarnQesitmMeta,
        ),
      );
    }
    if (data.containsKey('atpn_qesitm')) {
      context.handle(
        _atpnQesitmMeta,
        atpnQesitm.isAcceptableOrUnknown(data['atpn_qesitm']!, _atpnQesitmMeta),
      );
    }
    if (data.containsKey('intrc_qesitm')) {
      context.handle(
        _intrcQesitmMeta,
        intrcQesitm.isAcceptableOrUnknown(
          data['intrc_qesitm']!,
          _intrcQesitmMeta,
        ),
      );
    }
    if (data.containsKey('se_qesitm')) {
      context.handle(
        _seQesitmMeta,
        seQesitm.isAcceptableOrUnknown(data['se_qesitm']!, _seQesitmMeta),
      );
    }
    if (data.containsKey('deposit_method_qesitm')) {
      context.handle(
        _depositMethodQesitmMeta,
        depositMethodQesitm.isAcceptableOrUnknown(
          data['deposit_method_qesitm']!,
          _depositMethodQesitmMeta,
        ),
      );
    }
    if (data.containsKey('last_updated_at')) {
      context.handle(
        _lastUpdatedAtMeta,
        lastUpdatedAt.isAcceptableOrUnknown(
          data['last_updated_at']!,
          _lastUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastUpdatedAtMeta);
    }
    if (data.containsKey('local_revision')) {
      context.handle(
        _localRevisionMeta,
        localRevision.isAcceptableOrUnknown(
          data['local_revision']!,
          _localRevisionMeta,
        ),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalMedicine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalMedicine(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_id'],
      ),
      itemSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_seq'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      imageChangeState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_change_state'],
      )!,
      pendingImagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pending_image_path'],
      ),
      registrationSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}registration_source'],
      )!,
      dosageMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dosage_mode'],
      )!,
      totalSteps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_steps'],
      ),
      currentStep: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_step'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      lastTakenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_taken_at'],
      ),
      efcyQesitm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}efcy_qesitm'],
      ),
      useMethodQesitm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}use_method_qesitm'],
      ),
      atpnWarnQesitm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}atpn_warn_qesitm'],
      ),
      atpnQesitm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}atpn_qesitm'],
      ),
      intrcQesitm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}intrc_qesitm'],
      ),
      seQesitm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}se_qesitm'],
      ),
      depositMethodQesitm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deposit_method_qesitm'],
      ),
      lastUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_updated_at'],
      )!,
      localRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}local_revision'],
      )!,
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $LocalMedicinesTable createAlias(String alias) {
    return $LocalMedicinesTable(attachedDatabase, alias);
  }
}

class LocalMedicine extends DataClass implements Insertable<LocalMedicine> {
  final int id;
  final String syncId;
  final String? serverId;
  final String? itemSeq;
  final String name;
  final String? imageUrl;
  final String imageChangeState;
  final String? pendingImagePath;
  final String registrationSource;
  final String dosageMode;
  final int? totalSteps;
  final int currentStep;
  final String status;
  final int? lastTakenAt;
  final String? efcyQesitm;
  final String? useMethodQesitm;
  final String? atpnWarnQesitm;
  final String? atpnQesitm;
  final String? intrcQesitm;
  final String? seQesitm;
  final String? depositMethodQesitm;
  final int lastUpdatedAt;
  final int localRevision;
  final bool isSynced;
  final bool isDeleted;
  const LocalMedicine({
    required this.id,
    required this.syncId,
    this.serverId,
    this.itemSeq,
    required this.name,
    this.imageUrl,
    required this.imageChangeState,
    this.pendingImagePath,
    required this.registrationSource,
    required this.dosageMode,
    this.totalSteps,
    required this.currentStep,
    required this.status,
    this.lastTakenAt,
    this.efcyQesitm,
    this.useMethodQesitm,
    this.atpnWarnQesitm,
    this.atpnQesitm,
    this.intrcQesitm,
    this.seQesitm,
    this.depositMethodQesitm,
    required this.lastUpdatedAt,
    required this.localRevision,
    required this.isSynced,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sync_id'] = Variable<String>(syncId);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<String>(serverId);
    }
    if (!nullToAbsent || itemSeq != null) {
      map['item_seq'] = Variable<String>(itemSeq);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    map['image_change_state'] = Variable<String>(imageChangeState);
    if (!nullToAbsent || pendingImagePath != null) {
      map['pending_image_path'] = Variable<String>(pendingImagePath);
    }
    map['registration_source'] = Variable<String>(registrationSource);
    map['dosage_mode'] = Variable<String>(dosageMode);
    if (!nullToAbsent || totalSteps != null) {
      map['total_steps'] = Variable<int>(totalSteps);
    }
    map['current_step'] = Variable<int>(currentStep);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || lastTakenAt != null) {
      map['last_taken_at'] = Variable<int>(lastTakenAt);
    }
    if (!nullToAbsent || efcyQesitm != null) {
      map['efcy_qesitm'] = Variable<String>(efcyQesitm);
    }
    if (!nullToAbsent || useMethodQesitm != null) {
      map['use_method_qesitm'] = Variable<String>(useMethodQesitm);
    }
    if (!nullToAbsent || atpnWarnQesitm != null) {
      map['atpn_warn_qesitm'] = Variable<String>(atpnWarnQesitm);
    }
    if (!nullToAbsent || atpnQesitm != null) {
      map['atpn_qesitm'] = Variable<String>(atpnQesitm);
    }
    if (!nullToAbsent || intrcQesitm != null) {
      map['intrc_qesitm'] = Variable<String>(intrcQesitm);
    }
    if (!nullToAbsent || seQesitm != null) {
      map['se_qesitm'] = Variable<String>(seQesitm);
    }
    if (!nullToAbsent || depositMethodQesitm != null) {
      map['deposit_method_qesitm'] = Variable<String>(depositMethodQesitm);
    }
    map['last_updated_at'] = Variable<int>(lastUpdatedAt);
    map['local_revision'] = Variable<int>(localRevision);
    map['is_synced'] = Variable<bool>(isSynced);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  LocalMedicinesCompanion toCompanion(bool nullToAbsent) {
    return LocalMedicinesCompanion(
      id: Value(id),
      syncId: Value(syncId),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      itemSeq: itemSeq == null && nullToAbsent
          ? const Value.absent()
          : Value(itemSeq),
      name: Value(name),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      imageChangeState: Value(imageChangeState),
      pendingImagePath: pendingImagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(pendingImagePath),
      registrationSource: Value(registrationSource),
      dosageMode: Value(dosageMode),
      totalSteps: totalSteps == null && nullToAbsent
          ? const Value.absent()
          : Value(totalSteps),
      currentStep: Value(currentStep),
      status: Value(status),
      lastTakenAt: lastTakenAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastTakenAt),
      efcyQesitm: efcyQesitm == null && nullToAbsent
          ? const Value.absent()
          : Value(efcyQesitm),
      useMethodQesitm: useMethodQesitm == null && nullToAbsent
          ? const Value.absent()
          : Value(useMethodQesitm),
      atpnWarnQesitm: atpnWarnQesitm == null && nullToAbsent
          ? const Value.absent()
          : Value(atpnWarnQesitm),
      atpnQesitm: atpnQesitm == null && nullToAbsent
          ? const Value.absent()
          : Value(atpnQesitm),
      intrcQesitm: intrcQesitm == null && nullToAbsent
          ? const Value.absent()
          : Value(intrcQesitm),
      seQesitm: seQesitm == null && nullToAbsent
          ? const Value.absent()
          : Value(seQesitm),
      depositMethodQesitm: depositMethodQesitm == null && nullToAbsent
          ? const Value.absent()
          : Value(depositMethodQesitm),
      lastUpdatedAt: Value(lastUpdatedAt),
      localRevision: Value(localRevision),
      isSynced: Value(isSynced),
      isDeleted: Value(isDeleted),
    );
  }

  factory LocalMedicine.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalMedicine(
      id: serializer.fromJson<int>(json['id']),
      syncId: serializer.fromJson<String>(json['syncId']),
      serverId: serializer.fromJson<String?>(json['serverId']),
      itemSeq: serializer.fromJson<String?>(json['itemSeq']),
      name: serializer.fromJson<String>(json['name']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      imageChangeState: serializer.fromJson<String>(json['imageChangeState']),
      pendingImagePath: serializer.fromJson<String?>(json['pendingImagePath']),
      registrationSource: serializer.fromJson<String>(
        json['registrationSource'],
      ),
      dosageMode: serializer.fromJson<String>(json['dosageMode']),
      totalSteps: serializer.fromJson<int?>(json['totalSteps']),
      currentStep: serializer.fromJson<int>(json['currentStep']),
      status: serializer.fromJson<String>(json['status']),
      lastTakenAt: serializer.fromJson<int?>(json['lastTakenAt']),
      efcyQesitm: serializer.fromJson<String?>(json['efcyQesitm']),
      useMethodQesitm: serializer.fromJson<String?>(json['useMethodQesitm']),
      atpnWarnQesitm: serializer.fromJson<String?>(json['atpnWarnQesitm']),
      atpnQesitm: serializer.fromJson<String?>(json['atpnQesitm']),
      intrcQesitm: serializer.fromJson<String?>(json['intrcQesitm']),
      seQesitm: serializer.fromJson<String?>(json['seQesitm']),
      depositMethodQesitm: serializer.fromJson<String?>(
        json['depositMethodQesitm'],
      ),
      lastUpdatedAt: serializer.fromJson<int>(json['lastUpdatedAt']),
      localRevision: serializer.fromJson<int>(json['localRevision']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'syncId': serializer.toJson<String>(syncId),
      'serverId': serializer.toJson<String?>(serverId),
      'itemSeq': serializer.toJson<String?>(itemSeq),
      'name': serializer.toJson<String>(name),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'imageChangeState': serializer.toJson<String>(imageChangeState),
      'pendingImagePath': serializer.toJson<String?>(pendingImagePath),
      'registrationSource': serializer.toJson<String>(registrationSource),
      'dosageMode': serializer.toJson<String>(dosageMode),
      'totalSteps': serializer.toJson<int?>(totalSteps),
      'currentStep': serializer.toJson<int>(currentStep),
      'status': serializer.toJson<String>(status),
      'lastTakenAt': serializer.toJson<int?>(lastTakenAt),
      'efcyQesitm': serializer.toJson<String?>(efcyQesitm),
      'useMethodQesitm': serializer.toJson<String?>(useMethodQesitm),
      'atpnWarnQesitm': serializer.toJson<String?>(atpnWarnQesitm),
      'atpnQesitm': serializer.toJson<String?>(atpnQesitm),
      'intrcQesitm': serializer.toJson<String?>(intrcQesitm),
      'seQesitm': serializer.toJson<String?>(seQesitm),
      'depositMethodQesitm': serializer.toJson<String?>(depositMethodQesitm),
      'lastUpdatedAt': serializer.toJson<int>(lastUpdatedAt),
      'localRevision': serializer.toJson<int>(localRevision),
      'isSynced': serializer.toJson<bool>(isSynced),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  LocalMedicine copyWith({
    int? id,
    String? syncId,
    Value<String?> serverId = const Value.absent(),
    Value<String?> itemSeq = const Value.absent(),
    String? name,
    Value<String?> imageUrl = const Value.absent(),
    String? imageChangeState,
    Value<String?> pendingImagePath = const Value.absent(),
    String? registrationSource,
    String? dosageMode,
    Value<int?> totalSteps = const Value.absent(),
    int? currentStep,
    String? status,
    Value<int?> lastTakenAt = const Value.absent(),
    Value<String?> efcyQesitm = const Value.absent(),
    Value<String?> useMethodQesitm = const Value.absent(),
    Value<String?> atpnWarnQesitm = const Value.absent(),
    Value<String?> atpnQesitm = const Value.absent(),
    Value<String?> intrcQesitm = const Value.absent(),
    Value<String?> seQesitm = const Value.absent(),
    Value<String?> depositMethodQesitm = const Value.absent(),
    int? lastUpdatedAt,
    int? localRevision,
    bool? isSynced,
    bool? isDeleted,
  }) => LocalMedicine(
    id: id ?? this.id,
    syncId: syncId ?? this.syncId,
    serverId: serverId.present ? serverId.value : this.serverId,
    itemSeq: itemSeq.present ? itemSeq.value : this.itemSeq,
    name: name ?? this.name,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    imageChangeState: imageChangeState ?? this.imageChangeState,
    pendingImagePath: pendingImagePath.present
        ? pendingImagePath.value
        : this.pendingImagePath,
    registrationSource: registrationSource ?? this.registrationSource,
    dosageMode: dosageMode ?? this.dosageMode,
    totalSteps: totalSteps.present ? totalSteps.value : this.totalSteps,
    currentStep: currentStep ?? this.currentStep,
    status: status ?? this.status,
    lastTakenAt: lastTakenAt.present ? lastTakenAt.value : this.lastTakenAt,
    efcyQesitm: efcyQesitm.present ? efcyQesitm.value : this.efcyQesitm,
    useMethodQesitm: useMethodQesitm.present
        ? useMethodQesitm.value
        : this.useMethodQesitm,
    atpnWarnQesitm: atpnWarnQesitm.present
        ? atpnWarnQesitm.value
        : this.atpnWarnQesitm,
    atpnQesitm: atpnQesitm.present ? atpnQesitm.value : this.atpnQesitm,
    intrcQesitm: intrcQesitm.present ? intrcQesitm.value : this.intrcQesitm,
    seQesitm: seQesitm.present ? seQesitm.value : this.seQesitm,
    depositMethodQesitm: depositMethodQesitm.present
        ? depositMethodQesitm.value
        : this.depositMethodQesitm,
    lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
    localRevision: localRevision ?? this.localRevision,
    isSynced: isSynced ?? this.isSynced,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  LocalMedicine copyWithCompanion(LocalMedicinesCompanion data) {
    return LocalMedicine(
      id: data.id.present ? data.id.value : this.id,
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      itemSeq: data.itemSeq.present ? data.itemSeq.value : this.itemSeq,
      name: data.name.present ? data.name.value : this.name,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      imageChangeState: data.imageChangeState.present
          ? data.imageChangeState.value
          : this.imageChangeState,
      pendingImagePath: data.pendingImagePath.present
          ? data.pendingImagePath.value
          : this.pendingImagePath,
      registrationSource: data.registrationSource.present
          ? data.registrationSource.value
          : this.registrationSource,
      dosageMode: data.dosageMode.present
          ? data.dosageMode.value
          : this.dosageMode,
      totalSteps: data.totalSteps.present
          ? data.totalSteps.value
          : this.totalSteps,
      currentStep: data.currentStep.present
          ? data.currentStep.value
          : this.currentStep,
      status: data.status.present ? data.status.value : this.status,
      lastTakenAt: data.lastTakenAt.present
          ? data.lastTakenAt.value
          : this.lastTakenAt,
      efcyQesitm: data.efcyQesitm.present
          ? data.efcyQesitm.value
          : this.efcyQesitm,
      useMethodQesitm: data.useMethodQesitm.present
          ? data.useMethodQesitm.value
          : this.useMethodQesitm,
      atpnWarnQesitm: data.atpnWarnQesitm.present
          ? data.atpnWarnQesitm.value
          : this.atpnWarnQesitm,
      atpnQesitm: data.atpnQesitm.present
          ? data.atpnQesitm.value
          : this.atpnQesitm,
      intrcQesitm: data.intrcQesitm.present
          ? data.intrcQesitm.value
          : this.intrcQesitm,
      seQesitm: data.seQesitm.present ? data.seQesitm.value : this.seQesitm,
      depositMethodQesitm: data.depositMethodQesitm.present
          ? data.depositMethodQesitm.value
          : this.depositMethodQesitm,
      lastUpdatedAt: data.lastUpdatedAt.present
          ? data.lastUpdatedAt.value
          : this.lastUpdatedAt,
      localRevision: data.localRevision.present
          ? data.localRevision.value
          : this.localRevision,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalMedicine(')
          ..write('id: $id, ')
          ..write('syncId: $syncId, ')
          ..write('serverId: $serverId, ')
          ..write('itemSeq: $itemSeq, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('imageChangeState: $imageChangeState, ')
          ..write('pendingImagePath: $pendingImagePath, ')
          ..write('registrationSource: $registrationSource, ')
          ..write('dosageMode: $dosageMode, ')
          ..write('totalSteps: $totalSteps, ')
          ..write('currentStep: $currentStep, ')
          ..write('status: $status, ')
          ..write('lastTakenAt: $lastTakenAt, ')
          ..write('efcyQesitm: $efcyQesitm, ')
          ..write('useMethodQesitm: $useMethodQesitm, ')
          ..write('atpnWarnQesitm: $atpnWarnQesitm, ')
          ..write('atpnQesitm: $atpnQesitm, ')
          ..write('intrcQesitm: $intrcQesitm, ')
          ..write('seQesitm: $seQesitm, ')
          ..write('depositMethodQesitm: $depositMethodQesitm, ')
          ..write('lastUpdatedAt: $lastUpdatedAt, ')
          ..write('localRevision: $localRevision, ')
          ..write('isSynced: $isSynced, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    syncId,
    serverId,
    itemSeq,
    name,
    imageUrl,
    imageChangeState,
    pendingImagePath,
    registrationSource,
    dosageMode,
    totalSteps,
    currentStep,
    status,
    lastTakenAt,
    efcyQesitm,
    useMethodQesitm,
    atpnWarnQesitm,
    atpnQesitm,
    intrcQesitm,
    seQesitm,
    depositMethodQesitm,
    lastUpdatedAt,
    localRevision,
    isSynced,
    isDeleted,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalMedicine &&
          other.id == this.id &&
          other.syncId == this.syncId &&
          other.serverId == this.serverId &&
          other.itemSeq == this.itemSeq &&
          other.name == this.name &&
          other.imageUrl == this.imageUrl &&
          other.imageChangeState == this.imageChangeState &&
          other.pendingImagePath == this.pendingImagePath &&
          other.registrationSource == this.registrationSource &&
          other.dosageMode == this.dosageMode &&
          other.totalSteps == this.totalSteps &&
          other.currentStep == this.currentStep &&
          other.status == this.status &&
          other.lastTakenAt == this.lastTakenAt &&
          other.efcyQesitm == this.efcyQesitm &&
          other.useMethodQesitm == this.useMethodQesitm &&
          other.atpnWarnQesitm == this.atpnWarnQesitm &&
          other.atpnQesitm == this.atpnQesitm &&
          other.intrcQesitm == this.intrcQesitm &&
          other.seQesitm == this.seQesitm &&
          other.depositMethodQesitm == this.depositMethodQesitm &&
          other.lastUpdatedAt == this.lastUpdatedAt &&
          other.localRevision == this.localRevision &&
          other.isSynced == this.isSynced &&
          other.isDeleted == this.isDeleted);
}

class LocalMedicinesCompanion extends UpdateCompanion<LocalMedicine> {
  final Value<int> id;
  final Value<String> syncId;
  final Value<String?> serverId;
  final Value<String?> itemSeq;
  final Value<String> name;
  final Value<String?> imageUrl;
  final Value<String> imageChangeState;
  final Value<String?> pendingImagePath;
  final Value<String> registrationSource;
  final Value<String> dosageMode;
  final Value<int?> totalSteps;
  final Value<int> currentStep;
  final Value<String> status;
  final Value<int?> lastTakenAt;
  final Value<String?> efcyQesitm;
  final Value<String?> useMethodQesitm;
  final Value<String?> atpnWarnQesitm;
  final Value<String?> atpnQesitm;
  final Value<String?> intrcQesitm;
  final Value<String?> seQesitm;
  final Value<String?> depositMethodQesitm;
  final Value<int> lastUpdatedAt;
  final Value<int> localRevision;
  final Value<bool> isSynced;
  final Value<bool> isDeleted;
  const LocalMedicinesCompanion({
    this.id = const Value.absent(),
    this.syncId = const Value.absent(),
    this.serverId = const Value.absent(),
    this.itemSeq = const Value.absent(),
    this.name = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.imageChangeState = const Value.absent(),
    this.pendingImagePath = const Value.absent(),
    this.registrationSource = const Value.absent(),
    this.dosageMode = const Value.absent(),
    this.totalSteps = const Value.absent(),
    this.currentStep = const Value.absent(),
    this.status = const Value.absent(),
    this.lastTakenAt = const Value.absent(),
    this.efcyQesitm = const Value.absent(),
    this.useMethodQesitm = const Value.absent(),
    this.atpnWarnQesitm = const Value.absent(),
    this.atpnQesitm = const Value.absent(),
    this.intrcQesitm = const Value.absent(),
    this.seQesitm = const Value.absent(),
    this.depositMethodQesitm = const Value.absent(),
    this.lastUpdatedAt = const Value.absent(),
    this.localRevision = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.isDeleted = const Value.absent(),
  });
  LocalMedicinesCompanion.insert({
    this.id = const Value.absent(),
    required String syncId,
    this.serverId = const Value.absent(),
    this.itemSeq = const Value.absent(),
    required String name,
    this.imageUrl = const Value.absent(),
    this.imageChangeState = const Value.absent(),
    this.pendingImagePath = const Value.absent(),
    required String registrationSource,
    required String dosageMode,
    this.totalSteps = const Value.absent(),
    this.currentStep = const Value.absent(),
    this.status = const Value.absent(),
    this.lastTakenAt = const Value.absent(),
    this.efcyQesitm = const Value.absent(),
    this.useMethodQesitm = const Value.absent(),
    this.atpnWarnQesitm = const Value.absent(),
    this.atpnQesitm = const Value.absent(),
    this.intrcQesitm = const Value.absent(),
    this.seQesitm = const Value.absent(),
    this.depositMethodQesitm = const Value.absent(),
    required int lastUpdatedAt,
    this.localRevision = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.isDeleted = const Value.absent(),
  }) : syncId = Value(syncId),
       name = Value(name),
       registrationSource = Value(registrationSource),
       dosageMode = Value(dosageMode),
       lastUpdatedAt = Value(lastUpdatedAt);
  static Insertable<LocalMedicine> custom({
    Expression<int>? id,
    Expression<String>? syncId,
    Expression<String>? serverId,
    Expression<String>? itemSeq,
    Expression<String>? name,
    Expression<String>? imageUrl,
    Expression<String>? imageChangeState,
    Expression<String>? pendingImagePath,
    Expression<String>? registrationSource,
    Expression<String>? dosageMode,
    Expression<int>? totalSteps,
    Expression<int>? currentStep,
    Expression<String>? status,
    Expression<int>? lastTakenAt,
    Expression<String>? efcyQesitm,
    Expression<String>? useMethodQesitm,
    Expression<String>? atpnWarnQesitm,
    Expression<String>? atpnQesitm,
    Expression<String>? intrcQesitm,
    Expression<String>? seQesitm,
    Expression<String>? depositMethodQesitm,
    Expression<int>? lastUpdatedAt,
    Expression<int>? localRevision,
    Expression<bool>? isSynced,
    Expression<bool>? isDeleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncId != null) 'sync_id': syncId,
      if (serverId != null) 'server_id': serverId,
      if (itemSeq != null) 'item_seq': itemSeq,
      if (name != null) 'name': name,
      if (imageUrl != null) 'image_url': imageUrl,
      if (imageChangeState != null) 'image_change_state': imageChangeState,
      if (pendingImagePath != null) 'pending_image_path': pendingImagePath,
      if (registrationSource != null) 'registration_source': registrationSource,
      if (dosageMode != null) 'dosage_mode': dosageMode,
      if (totalSteps != null) 'total_steps': totalSteps,
      if (currentStep != null) 'current_step': currentStep,
      if (status != null) 'status': status,
      if (lastTakenAt != null) 'last_taken_at': lastTakenAt,
      if (efcyQesitm != null) 'efcy_qesitm': efcyQesitm,
      if (useMethodQesitm != null) 'use_method_qesitm': useMethodQesitm,
      if (atpnWarnQesitm != null) 'atpn_warn_qesitm': atpnWarnQesitm,
      if (atpnQesitm != null) 'atpn_qesitm': atpnQesitm,
      if (intrcQesitm != null) 'intrc_qesitm': intrcQesitm,
      if (seQesitm != null) 'se_qesitm': seQesitm,
      if (depositMethodQesitm != null)
        'deposit_method_qesitm': depositMethodQesitm,
      if (lastUpdatedAt != null) 'last_updated_at': lastUpdatedAt,
      if (localRevision != null) 'local_revision': localRevision,
      if (isSynced != null) 'is_synced': isSynced,
      if (isDeleted != null) 'is_deleted': isDeleted,
    });
  }

  LocalMedicinesCompanion copyWith({
    Value<int>? id,
    Value<String>? syncId,
    Value<String?>? serverId,
    Value<String?>? itemSeq,
    Value<String>? name,
    Value<String?>? imageUrl,
    Value<String>? imageChangeState,
    Value<String?>? pendingImagePath,
    Value<String>? registrationSource,
    Value<String>? dosageMode,
    Value<int?>? totalSteps,
    Value<int>? currentStep,
    Value<String>? status,
    Value<int?>? lastTakenAt,
    Value<String?>? efcyQesitm,
    Value<String?>? useMethodQesitm,
    Value<String?>? atpnWarnQesitm,
    Value<String?>? atpnQesitm,
    Value<String?>? intrcQesitm,
    Value<String?>? seQesitm,
    Value<String?>? depositMethodQesitm,
    Value<int>? lastUpdatedAt,
    Value<int>? localRevision,
    Value<bool>? isSynced,
    Value<bool>? isDeleted,
  }) {
    return LocalMedicinesCompanion(
      id: id ?? this.id,
      syncId: syncId ?? this.syncId,
      serverId: serverId ?? this.serverId,
      itemSeq: itemSeq ?? this.itemSeq,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      imageChangeState: imageChangeState ?? this.imageChangeState,
      pendingImagePath: pendingImagePath ?? this.pendingImagePath,
      registrationSource: registrationSource ?? this.registrationSource,
      dosageMode: dosageMode ?? this.dosageMode,
      totalSteps: totalSteps ?? this.totalSteps,
      currentStep: currentStep ?? this.currentStep,
      status: status ?? this.status,
      lastTakenAt: lastTakenAt ?? this.lastTakenAt,
      efcyQesitm: efcyQesitm ?? this.efcyQesitm,
      useMethodQesitm: useMethodQesitm ?? this.useMethodQesitm,
      atpnWarnQesitm: atpnWarnQesitm ?? this.atpnWarnQesitm,
      atpnQesitm: atpnQesitm ?? this.atpnQesitm,
      intrcQesitm: intrcQesitm ?? this.intrcQesitm,
      seQesitm: seQesitm ?? this.seQesitm,
      depositMethodQesitm: depositMethodQesitm ?? this.depositMethodQesitm,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
      localRevision: localRevision ?? this.localRevision,
      isSynced: isSynced ?? this.isSynced,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (itemSeq.present) {
      map['item_seq'] = Variable<String>(itemSeq.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (imageChangeState.present) {
      map['image_change_state'] = Variable<String>(imageChangeState.value);
    }
    if (pendingImagePath.present) {
      map['pending_image_path'] = Variable<String>(pendingImagePath.value);
    }
    if (registrationSource.present) {
      map['registration_source'] = Variable<String>(registrationSource.value);
    }
    if (dosageMode.present) {
      map['dosage_mode'] = Variable<String>(dosageMode.value);
    }
    if (totalSteps.present) {
      map['total_steps'] = Variable<int>(totalSteps.value);
    }
    if (currentStep.present) {
      map['current_step'] = Variable<int>(currentStep.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (lastTakenAt.present) {
      map['last_taken_at'] = Variable<int>(lastTakenAt.value);
    }
    if (efcyQesitm.present) {
      map['efcy_qesitm'] = Variable<String>(efcyQesitm.value);
    }
    if (useMethodQesitm.present) {
      map['use_method_qesitm'] = Variable<String>(useMethodQesitm.value);
    }
    if (atpnWarnQesitm.present) {
      map['atpn_warn_qesitm'] = Variable<String>(atpnWarnQesitm.value);
    }
    if (atpnQesitm.present) {
      map['atpn_qesitm'] = Variable<String>(atpnQesitm.value);
    }
    if (intrcQesitm.present) {
      map['intrc_qesitm'] = Variable<String>(intrcQesitm.value);
    }
    if (seQesitm.present) {
      map['se_qesitm'] = Variable<String>(seQesitm.value);
    }
    if (depositMethodQesitm.present) {
      map['deposit_method_qesitm'] = Variable<String>(
        depositMethodQesitm.value,
      );
    }
    if (lastUpdatedAt.present) {
      map['last_updated_at'] = Variable<int>(lastUpdatedAt.value);
    }
    if (localRevision.present) {
      map['local_revision'] = Variable<int>(localRevision.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalMedicinesCompanion(')
          ..write('id: $id, ')
          ..write('syncId: $syncId, ')
          ..write('serverId: $serverId, ')
          ..write('itemSeq: $itemSeq, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('imageChangeState: $imageChangeState, ')
          ..write('pendingImagePath: $pendingImagePath, ')
          ..write('registrationSource: $registrationSource, ')
          ..write('dosageMode: $dosageMode, ')
          ..write('totalSteps: $totalSteps, ')
          ..write('currentStep: $currentStep, ')
          ..write('status: $status, ')
          ..write('lastTakenAt: $lastTakenAt, ')
          ..write('efcyQesitm: $efcyQesitm, ')
          ..write('useMethodQesitm: $useMethodQesitm, ')
          ..write('atpnWarnQesitm: $atpnWarnQesitm, ')
          ..write('atpnQesitm: $atpnQesitm, ')
          ..write('intrcQesitm: $intrcQesitm, ')
          ..write('seQesitm: $seQesitm, ')
          ..write('depositMethodQesitm: $depositMethodQesitm, ')
          ..write('lastUpdatedAt: $lastUpdatedAt, ')
          ..write('localRevision: $localRevision, ')
          ..write('isSynced: $isSynced, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }
}

class $LocalMedicationLogsTable extends LocalMedicationLogs
    with TableInfo<$LocalMedicationLogsTable, LocalMedicationLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalMedicationLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _syncIdMeta = const VerificationMeta('syncId');
  @override
  late final GeneratedColumn<String> syncId = GeneratedColumn<String>(
    'sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _medicineSyncIdMeta = const VerificationMeta(
    'medicineSyncId',
  );
  @override
  late final GeneratedColumn<String> medicineSyncId = GeneratedColumn<String>(
    'medicine_sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES local_medicines (sync_id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _moodScoreMeta = const VerificationMeta(
    'moodScore',
  );
  @override
  late final GeneratedColumn<int> moodScore = GeneratedColumn<int>(
    'mood_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sideEffectNoteMeta = const VerificationMeta(
    'sideEffectNote',
  );
  @override
  late final GeneratedColumn<String> sideEffectNote = GeneratedColumn<String>(
    'side_effect_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<int> takenAt = GeneratedColumn<int>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastUpdatedAtMeta = const VerificationMeta(
    'lastUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> lastUpdatedAt = GeneratedColumn<int>(
    'last_updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localRevisionMeta = const VerificationMeta(
    'localRevision',
  );
  @override
  late final GeneratedColumn<int> localRevision = GeneratedColumn<int>(
    'local_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    syncId,
    serverId,
    medicineSyncId,
    moodScore,
    sideEffectNote,
    takenAt,
    lastUpdatedAt,
    localRevision,
    isSynced,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_medication_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalMedicationLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sync_id')) {
      context.handle(
        _syncIdMeta,
        syncId.isAcceptableOrUnknown(data['sync_id']!, _syncIdMeta),
      );
    } else if (isInserting) {
      context.missing(_syncIdMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('medicine_sync_id')) {
      context.handle(
        _medicineSyncIdMeta,
        medicineSyncId.isAcceptableOrUnknown(
          data['medicine_sync_id']!,
          _medicineSyncIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicineSyncIdMeta);
    }
    if (data.containsKey('mood_score')) {
      context.handle(
        _moodScoreMeta,
        moodScore.isAcceptableOrUnknown(data['mood_score']!, _moodScoreMeta),
      );
    } else if (isInserting) {
      context.missing(_moodScoreMeta);
    }
    if (data.containsKey('side_effect_note')) {
      context.handle(
        _sideEffectNoteMeta,
        sideEffectNote.isAcceptableOrUnknown(
          data['side_effect_note']!,
          _sideEffectNoteMeta,
        ),
      );
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('last_updated_at')) {
      context.handle(
        _lastUpdatedAtMeta,
        lastUpdatedAt.isAcceptableOrUnknown(
          data['last_updated_at']!,
          _lastUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastUpdatedAtMeta);
    }
    if (data.containsKey('local_revision')) {
      context.handle(
        _localRevisionMeta,
        localRevision.isAcceptableOrUnknown(
          data['local_revision']!,
          _localRevisionMeta,
        ),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalMedicationLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalMedicationLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      syncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_id'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_id'],
      ),
      medicineSyncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medicine_sync_id'],
      )!,
      moodScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mood_score'],
      )!,
      sideEffectNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}side_effect_note'],
      ),
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}taken_at'],
      )!,
      lastUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_updated_at'],
      )!,
      localRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}local_revision'],
      )!,
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $LocalMedicationLogsTable createAlias(String alias) {
    return $LocalMedicationLogsTable(attachedDatabase, alias);
  }
}

class LocalMedicationLog extends DataClass
    implements Insertable<LocalMedicationLog> {
  final int id;
  final String syncId;
  final String? serverId;
  final String medicineSyncId;
  final int moodScore;
  final String? sideEffectNote;
  final int takenAt;
  final int lastUpdatedAt;
  final int localRevision;
  final bool isSynced;
  final bool isDeleted;
  const LocalMedicationLog({
    required this.id,
    required this.syncId,
    this.serverId,
    required this.medicineSyncId,
    required this.moodScore,
    this.sideEffectNote,
    required this.takenAt,
    required this.lastUpdatedAt,
    required this.localRevision,
    required this.isSynced,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sync_id'] = Variable<String>(syncId);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<String>(serverId);
    }
    map['medicine_sync_id'] = Variable<String>(medicineSyncId);
    map['mood_score'] = Variable<int>(moodScore);
    if (!nullToAbsent || sideEffectNote != null) {
      map['side_effect_note'] = Variable<String>(sideEffectNote);
    }
    map['taken_at'] = Variable<int>(takenAt);
    map['last_updated_at'] = Variable<int>(lastUpdatedAt);
    map['local_revision'] = Variable<int>(localRevision);
    map['is_synced'] = Variable<bool>(isSynced);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  LocalMedicationLogsCompanion toCompanion(bool nullToAbsent) {
    return LocalMedicationLogsCompanion(
      id: Value(id),
      syncId: Value(syncId),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      medicineSyncId: Value(medicineSyncId),
      moodScore: Value(moodScore),
      sideEffectNote: sideEffectNote == null && nullToAbsent
          ? const Value.absent()
          : Value(sideEffectNote),
      takenAt: Value(takenAt),
      lastUpdatedAt: Value(lastUpdatedAt),
      localRevision: Value(localRevision),
      isSynced: Value(isSynced),
      isDeleted: Value(isDeleted),
    );
  }

  factory LocalMedicationLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalMedicationLog(
      id: serializer.fromJson<int>(json['id']),
      syncId: serializer.fromJson<String>(json['syncId']),
      serverId: serializer.fromJson<String?>(json['serverId']),
      medicineSyncId: serializer.fromJson<String>(json['medicineSyncId']),
      moodScore: serializer.fromJson<int>(json['moodScore']),
      sideEffectNote: serializer.fromJson<String?>(json['sideEffectNote']),
      takenAt: serializer.fromJson<int>(json['takenAt']),
      lastUpdatedAt: serializer.fromJson<int>(json['lastUpdatedAt']),
      localRevision: serializer.fromJson<int>(json['localRevision']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'syncId': serializer.toJson<String>(syncId),
      'serverId': serializer.toJson<String?>(serverId),
      'medicineSyncId': serializer.toJson<String>(medicineSyncId),
      'moodScore': serializer.toJson<int>(moodScore),
      'sideEffectNote': serializer.toJson<String?>(sideEffectNote),
      'takenAt': serializer.toJson<int>(takenAt),
      'lastUpdatedAt': serializer.toJson<int>(lastUpdatedAt),
      'localRevision': serializer.toJson<int>(localRevision),
      'isSynced': serializer.toJson<bool>(isSynced),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  LocalMedicationLog copyWith({
    int? id,
    String? syncId,
    Value<String?> serverId = const Value.absent(),
    String? medicineSyncId,
    int? moodScore,
    Value<String?> sideEffectNote = const Value.absent(),
    int? takenAt,
    int? lastUpdatedAt,
    int? localRevision,
    bool? isSynced,
    bool? isDeleted,
  }) => LocalMedicationLog(
    id: id ?? this.id,
    syncId: syncId ?? this.syncId,
    serverId: serverId.present ? serverId.value : this.serverId,
    medicineSyncId: medicineSyncId ?? this.medicineSyncId,
    moodScore: moodScore ?? this.moodScore,
    sideEffectNote: sideEffectNote.present
        ? sideEffectNote.value
        : this.sideEffectNote,
    takenAt: takenAt ?? this.takenAt,
    lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
    localRevision: localRevision ?? this.localRevision,
    isSynced: isSynced ?? this.isSynced,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  LocalMedicationLog copyWithCompanion(LocalMedicationLogsCompanion data) {
    return LocalMedicationLog(
      id: data.id.present ? data.id.value : this.id,
      syncId: data.syncId.present ? data.syncId.value : this.syncId,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      medicineSyncId: data.medicineSyncId.present
          ? data.medicineSyncId.value
          : this.medicineSyncId,
      moodScore: data.moodScore.present ? data.moodScore.value : this.moodScore,
      sideEffectNote: data.sideEffectNote.present
          ? data.sideEffectNote.value
          : this.sideEffectNote,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      lastUpdatedAt: data.lastUpdatedAt.present
          ? data.lastUpdatedAt.value
          : this.lastUpdatedAt,
      localRevision: data.localRevision.present
          ? data.localRevision.value
          : this.localRevision,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalMedicationLog(')
          ..write('id: $id, ')
          ..write('syncId: $syncId, ')
          ..write('serverId: $serverId, ')
          ..write('medicineSyncId: $medicineSyncId, ')
          ..write('moodScore: $moodScore, ')
          ..write('sideEffectNote: $sideEffectNote, ')
          ..write('takenAt: $takenAt, ')
          ..write('lastUpdatedAt: $lastUpdatedAt, ')
          ..write('localRevision: $localRevision, ')
          ..write('isSynced: $isSynced, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    syncId,
    serverId,
    medicineSyncId,
    moodScore,
    sideEffectNote,
    takenAt,
    lastUpdatedAt,
    localRevision,
    isSynced,
    isDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalMedicationLog &&
          other.id == this.id &&
          other.syncId == this.syncId &&
          other.serverId == this.serverId &&
          other.medicineSyncId == this.medicineSyncId &&
          other.moodScore == this.moodScore &&
          other.sideEffectNote == this.sideEffectNote &&
          other.takenAt == this.takenAt &&
          other.lastUpdatedAt == this.lastUpdatedAt &&
          other.localRevision == this.localRevision &&
          other.isSynced == this.isSynced &&
          other.isDeleted == this.isDeleted);
}

class LocalMedicationLogsCompanion extends UpdateCompanion<LocalMedicationLog> {
  final Value<int> id;
  final Value<String> syncId;
  final Value<String?> serverId;
  final Value<String> medicineSyncId;
  final Value<int> moodScore;
  final Value<String?> sideEffectNote;
  final Value<int> takenAt;
  final Value<int> lastUpdatedAt;
  final Value<int> localRevision;
  final Value<bool> isSynced;
  final Value<bool> isDeleted;
  const LocalMedicationLogsCompanion({
    this.id = const Value.absent(),
    this.syncId = const Value.absent(),
    this.serverId = const Value.absent(),
    this.medicineSyncId = const Value.absent(),
    this.moodScore = const Value.absent(),
    this.sideEffectNote = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.lastUpdatedAt = const Value.absent(),
    this.localRevision = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.isDeleted = const Value.absent(),
  });
  LocalMedicationLogsCompanion.insert({
    this.id = const Value.absent(),
    required String syncId,
    this.serverId = const Value.absent(),
    required String medicineSyncId,
    required int moodScore,
    this.sideEffectNote = const Value.absent(),
    required int takenAt,
    required int lastUpdatedAt,
    this.localRevision = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.isDeleted = const Value.absent(),
  }) : syncId = Value(syncId),
       medicineSyncId = Value(medicineSyncId),
       moodScore = Value(moodScore),
       takenAt = Value(takenAt),
       lastUpdatedAt = Value(lastUpdatedAt);
  static Insertable<LocalMedicationLog> custom({
    Expression<int>? id,
    Expression<String>? syncId,
    Expression<String>? serverId,
    Expression<String>? medicineSyncId,
    Expression<int>? moodScore,
    Expression<String>? sideEffectNote,
    Expression<int>? takenAt,
    Expression<int>? lastUpdatedAt,
    Expression<int>? localRevision,
    Expression<bool>? isSynced,
    Expression<bool>? isDeleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (syncId != null) 'sync_id': syncId,
      if (serverId != null) 'server_id': serverId,
      if (medicineSyncId != null) 'medicine_sync_id': medicineSyncId,
      if (moodScore != null) 'mood_score': moodScore,
      if (sideEffectNote != null) 'side_effect_note': sideEffectNote,
      if (takenAt != null) 'taken_at': takenAt,
      if (lastUpdatedAt != null) 'last_updated_at': lastUpdatedAt,
      if (localRevision != null) 'local_revision': localRevision,
      if (isSynced != null) 'is_synced': isSynced,
      if (isDeleted != null) 'is_deleted': isDeleted,
    });
  }

  LocalMedicationLogsCompanion copyWith({
    Value<int>? id,
    Value<String>? syncId,
    Value<String?>? serverId,
    Value<String>? medicineSyncId,
    Value<int>? moodScore,
    Value<String?>? sideEffectNote,
    Value<int>? takenAt,
    Value<int>? lastUpdatedAt,
    Value<int>? localRevision,
    Value<bool>? isSynced,
    Value<bool>? isDeleted,
  }) {
    return LocalMedicationLogsCompanion(
      id: id ?? this.id,
      syncId: syncId ?? this.syncId,
      serverId: serverId ?? this.serverId,
      medicineSyncId: medicineSyncId ?? this.medicineSyncId,
      moodScore: moodScore ?? this.moodScore,
      sideEffectNote: sideEffectNote ?? this.sideEffectNote,
      takenAt: takenAt ?? this.takenAt,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
      localRevision: localRevision ?? this.localRevision,
      isSynced: isSynced ?? this.isSynced,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (syncId.present) {
      map['sync_id'] = Variable<String>(syncId.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (medicineSyncId.present) {
      map['medicine_sync_id'] = Variable<String>(medicineSyncId.value);
    }
    if (moodScore.present) {
      map['mood_score'] = Variable<int>(moodScore.value);
    }
    if (sideEffectNote.present) {
      map['side_effect_note'] = Variable<String>(sideEffectNote.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<int>(takenAt.value);
    }
    if (lastUpdatedAt.present) {
      map['last_updated_at'] = Variable<int>(lastUpdatedAt.value);
    }
    if (localRevision.present) {
      map['local_revision'] = Variable<int>(localRevision.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalMedicationLogsCompanion(')
          ..write('id: $id, ')
          ..write('syncId: $syncId, ')
          ..write('serverId: $serverId, ')
          ..write('medicineSyncId: $medicineSyncId, ')
          ..write('moodScore: $moodScore, ')
          ..write('sideEffectNote: $sideEffectNote, ')
          ..write('takenAt: $takenAt, ')
          ..write('lastUpdatedAt: $lastUpdatedAt, ')
          ..write('localRevision: $localRevision, ')
          ..write('isSynced: $isSynced, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }
}

class $LocalMedicineRemindersTable extends LocalMedicineReminders
    with TableInfo<$LocalMedicineRemindersTable, LocalMedicineReminder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalMedicineRemindersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _medicineSyncIdMeta = const VerificationMeta(
    'medicineSyncId',
  );
  @override
  late final GeneratedColumn<String> medicineSyncId = GeneratedColumn<String>(
    'medicine_sync_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES local_medicines (sync_id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _hourMeta = const VerificationMeta('hour');
  @override
  late final GeneratedColumn<int> hour = GeneratedColumn<int>(
    'hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minuteMeta = const VerificationMeta('minute');
  @override
  late final GeneratedColumn<int> minute = GeneratedColumn<int>(
    'minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _repeatDaysMeta = const VerificationMeta(
    'repeatDays',
  );
  @override
  late final GeneratedColumn<String> repeatDays = GeneratedColumn<String>(
    'repeat_days',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('1,2,3,4,5,6,7'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    medicineSyncId,
    hour,
    minute,
    label,
    isEnabled,
    repeatDays,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_medicine_reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalMedicineReminder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('medicine_sync_id')) {
      context.handle(
        _medicineSyncIdMeta,
        medicineSyncId.isAcceptableOrUnknown(
          data['medicine_sync_id']!,
          _medicineSyncIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicineSyncIdMeta);
    }
    if (data.containsKey('hour')) {
      context.handle(
        _hourMeta,
        hour.isAcceptableOrUnknown(data['hour']!, _hourMeta),
      );
    } else if (isInserting) {
      context.missing(_hourMeta);
    }
    if (data.containsKey('minute')) {
      context.handle(
        _minuteMeta,
        minute.isAcceptableOrUnknown(data['minute']!, _minuteMeta),
      );
    } else if (isInserting) {
      context.missing(_minuteMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    if (data.containsKey('repeat_days')) {
      context.handle(
        _repeatDaysMeta,
        repeatDays.isAcceptableOrUnknown(data['repeat_days']!, _repeatDaysMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalMedicineReminder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalMedicineReminder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      medicineSyncId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medicine_sync_id'],
      )!,
      hour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hour'],
      )!,
      minute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minute'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      ),
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
      repeatDays: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}repeat_days'],
      )!,
    );
  }

  @override
  $LocalMedicineRemindersTable createAlias(String alias) {
    return $LocalMedicineRemindersTable(attachedDatabase, alias);
  }
}

class LocalMedicineReminder extends DataClass
    implements Insertable<LocalMedicineReminder> {
  final int id;
  final String medicineSyncId;
  final int hour;
  final int minute;
  final String? label;
  final bool isEnabled;
  final String repeatDays;
  const LocalMedicineReminder({
    required this.id,
    required this.medicineSyncId,
    required this.hour,
    required this.minute,
    this.label,
    required this.isEnabled,
    required this.repeatDays,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['medicine_sync_id'] = Variable<String>(medicineSyncId);
    map['hour'] = Variable<int>(hour);
    map['minute'] = Variable<int>(minute);
    if (!nullToAbsent || label != null) {
      map['label'] = Variable<String>(label);
    }
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['repeat_days'] = Variable<String>(repeatDays);
    return map;
  }

  LocalMedicineRemindersCompanion toCompanion(bool nullToAbsent) {
    return LocalMedicineRemindersCompanion(
      id: Value(id),
      medicineSyncId: Value(medicineSyncId),
      hour: Value(hour),
      minute: Value(minute),
      label: label == null && nullToAbsent
          ? const Value.absent()
          : Value(label),
      isEnabled: Value(isEnabled),
      repeatDays: Value(repeatDays),
    );
  }

  factory LocalMedicineReminder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalMedicineReminder(
      id: serializer.fromJson<int>(json['id']),
      medicineSyncId: serializer.fromJson<String>(json['medicineSyncId']),
      hour: serializer.fromJson<int>(json['hour']),
      minute: serializer.fromJson<int>(json['minute']),
      label: serializer.fromJson<String?>(json['label']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      repeatDays: serializer.fromJson<String>(json['repeatDays']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'medicineSyncId': serializer.toJson<String>(medicineSyncId),
      'hour': serializer.toJson<int>(hour),
      'minute': serializer.toJson<int>(minute),
      'label': serializer.toJson<String?>(label),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'repeatDays': serializer.toJson<String>(repeatDays),
    };
  }

  LocalMedicineReminder copyWith({
    int? id,
    String? medicineSyncId,
    int? hour,
    int? minute,
    Value<String?> label = const Value.absent(),
    bool? isEnabled,
    String? repeatDays,
  }) => LocalMedicineReminder(
    id: id ?? this.id,
    medicineSyncId: medicineSyncId ?? this.medicineSyncId,
    hour: hour ?? this.hour,
    minute: minute ?? this.minute,
    label: label.present ? label.value : this.label,
    isEnabled: isEnabled ?? this.isEnabled,
    repeatDays: repeatDays ?? this.repeatDays,
  );
  LocalMedicineReminder copyWithCompanion(
    LocalMedicineRemindersCompanion data,
  ) {
    return LocalMedicineReminder(
      id: data.id.present ? data.id.value : this.id,
      medicineSyncId: data.medicineSyncId.present
          ? data.medicineSyncId.value
          : this.medicineSyncId,
      hour: data.hour.present ? data.hour.value : this.hour,
      minute: data.minute.present ? data.minute.value : this.minute,
      label: data.label.present ? data.label.value : this.label,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      repeatDays: data.repeatDays.present
          ? data.repeatDays.value
          : this.repeatDays,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalMedicineReminder(')
          ..write('id: $id, ')
          ..write('medicineSyncId: $medicineSyncId, ')
          ..write('hour: $hour, ')
          ..write('minute: $minute, ')
          ..write('label: $label, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('repeatDays: $repeatDays')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    medicineSyncId,
    hour,
    minute,
    label,
    isEnabled,
    repeatDays,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalMedicineReminder &&
          other.id == this.id &&
          other.medicineSyncId == this.medicineSyncId &&
          other.hour == this.hour &&
          other.minute == this.minute &&
          other.label == this.label &&
          other.isEnabled == this.isEnabled &&
          other.repeatDays == this.repeatDays);
}

class LocalMedicineRemindersCompanion
    extends UpdateCompanion<LocalMedicineReminder> {
  final Value<int> id;
  final Value<String> medicineSyncId;
  final Value<int> hour;
  final Value<int> minute;
  final Value<String?> label;
  final Value<bool> isEnabled;
  final Value<String> repeatDays;
  const LocalMedicineRemindersCompanion({
    this.id = const Value.absent(),
    this.medicineSyncId = const Value.absent(),
    this.hour = const Value.absent(),
    this.minute = const Value.absent(),
    this.label = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.repeatDays = const Value.absent(),
  });
  LocalMedicineRemindersCompanion.insert({
    this.id = const Value.absent(),
    required String medicineSyncId,
    required int hour,
    required int minute,
    this.label = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.repeatDays = const Value.absent(),
  }) : medicineSyncId = Value(medicineSyncId),
       hour = Value(hour),
       minute = Value(minute);
  static Insertable<LocalMedicineReminder> custom({
    Expression<int>? id,
    Expression<String>? medicineSyncId,
    Expression<int>? hour,
    Expression<int>? minute,
    Expression<String>? label,
    Expression<bool>? isEnabled,
    Expression<String>? repeatDays,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicineSyncId != null) 'medicine_sync_id': medicineSyncId,
      if (hour != null) 'hour': hour,
      if (minute != null) 'minute': minute,
      if (label != null) 'label': label,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (repeatDays != null) 'repeat_days': repeatDays,
    });
  }

  LocalMedicineRemindersCompanion copyWith({
    Value<int>? id,
    Value<String>? medicineSyncId,
    Value<int>? hour,
    Value<int>? minute,
    Value<String?>? label,
    Value<bool>? isEnabled,
    Value<String>? repeatDays,
  }) {
    return LocalMedicineRemindersCompanion(
      id: id ?? this.id,
      medicineSyncId: medicineSyncId ?? this.medicineSyncId,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      label: label ?? this.label,
      isEnabled: isEnabled ?? this.isEnabled,
      repeatDays: repeatDays ?? this.repeatDays,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (medicineSyncId.present) {
      map['medicine_sync_id'] = Variable<String>(medicineSyncId.value);
    }
    if (hour.present) {
      map['hour'] = Variable<int>(hour.value);
    }
    if (minute.present) {
      map['minute'] = Variable<int>(minute.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (repeatDays.present) {
      map['repeat_days'] = Variable<String>(repeatDays.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalMedicineRemindersCompanion(')
          ..write('id: $id, ')
          ..write('medicineSyncId: $medicineSyncId, ')
          ..write('hour: $hour, ')
          ..write('minute: $minute, ')
          ..write('label: $label, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('repeatDays: $repeatDays')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LocalMedicinesTable localMedicines = $LocalMedicinesTable(this);
  late final $LocalMedicationLogsTable localMedicationLogs =
      $LocalMedicationLogsTable(this);
  late final $LocalMedicineRemindersTable localMedicineReminders =
      $LocalMedicineRemindersTable(this);
  late final Index logsMedicineSyncId = Index(
    'logs_medicine_sync_id',
    'CREATE INDEX logs_medicine_sync_id ON local_medication_logs (medicine_sync_id)',
  );
  late final Index remindersMedicineSyncId = Index(
    'reminders_medicine_sync_id',
    'CREATE INDEX reminders_medicine_sync_id ON local_medicine_reminders (medicine_sync_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    localMedicines,
    localMedicationLogs,
    localMedicineReminders,
    logsMedicineSyncId,
    remindersMedicineSyncId,
  ];
}

typedef $$LocalMedicinesTableCreateCompanionBuilder =
    LocalMedicinesCompanion Function({
      Value<int> id,
      required String syncId,
      Value<String?> serverId,
      Value<String?> itemSeq,
      required String name,
      Value<String?> imageUrl,
      Value<String> imageChangeState,
      Value<String?> pendingImagePath,
      required String registrationSource,
      required String dosageMode,
      Value<int?> totalSteps,
      Value<int> currentStep,
      Value<String> status,
      Value<int?> lastTakenAt,
      Value<String?> efcyQesitm,
      Value<String?> useMethodQesitm,
      Value<String?> atpnWarnQesitm,
      Value<String?> atpnQesitm,
      Value<String?> intrcQesitm,
      Value<String?> seQesitm,
      Value<String?> depositMethodQesitm,
      required int lastUpdatedAt,
      Value<int> localRevision,
      Value<bool> isSynced,
      Value<bool> isDeleted,
    });
typedef $$LocalMedicinesTableUpdateCompanionBuilder =
    LocalMedicinesCompanion Function({
      Value<int> id,
      Value<String> syncId,
      Value<String?> serverId,
      Value<String?> itemSeq,
      Value<String> name,
      Value<String?> imageUrl,
      Value<String> imageChangeState,
      Value<String?> pendingImagePath,
      Value<String> registrationSource,
      Value<String> dosageMode,
      Value<int?> totalSteps,
      Value<int> currentStep,
      Value<String> status,
      Value<int?> lastTakenAt,
      Value<String?> efcyQesitm,
      Value<String?> useMethodQesitm,
      Value<String?> atpnWarnQesitm,
      Value<String?> atpnQesitm,
      Value<String?> intrcQesitm,
      Value<String?> seQesitm,
      Value<String?> depositMethodQesitm,
      Value<int> lastUpdatedAt,
      Value<int> localRevision,
      Value<bool> isSynced,
      Value<bool> isDeleted,
    });

final class $$LocalMedicinesTableReferences
    extends BaseReferences<_$AppDatabase, $LocalMedicinesTable, LocalMedicine> {
  $$LocalMedicinesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $LocalMedicationLogsTable,
    List<LocalMedicationLog>
  >
  _localMedicationLogsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.localMedicationLogs,
        aliasName: $_aliasNameGenerator(
          db.localMedicines.syncId,
          db.localMedicationLogs.medicineSyncId,
        ),
      );

  $$LocalMedicationLogsTableProcessedTableManager get localMedicationLogsRefs {
    final manager =
        $$LocalMedicationLogsTableTableManager(
          $_db,
          $_db.localMedicationLogs,
        ).filter(
          (f) => f.medicineSyncId.syncId.sqlEquals(
            $_itemColumn<String>('sync_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _localMedicationLogsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $LocalMedicineRemindersTable,
    List<LocalMedicineReminder>
  >
  _localMedicineRemindersRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.localMedicineReminders,
        aliasName: $_aliasNameGenerator(
          db.localMedicines.syncId,
          db.localMedicineReminders.medicineSyncId,
        ),
      );

  $$LocalMedicineRemindersTableProcessedTableManager
  get localMedicineRemindersRefs {
    final manager =
        $$LocalMedicineRemindersTableTableManager(
          $_db,
          $_db.localMedicineReminders,
        ).filter(
          (f) => f.medicineSyncId.syncId.sqlEquals(
            $_itemColumn<String>('sync_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _localMedicineRemindersRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LocalMedicinesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalMedicinesTable> {
  $$LocalMedicinesTableFilterComposer({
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

  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemSeq => $composableBuilder(
    column: $table.itemSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageChangeState => $composableBuilder(
    column: $table.imageChangeState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pendingImagePath => $composableBuilder(
    column: $table.pendingImagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get registrationSource => $composableBuilder(
    column: $table.registrationSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dosageMode => $composableBuilder(
    column: $table.dosageMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalSteps => $composableBuilder(
    column: $table.totalSteps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentStep => $composableBuilder(
    column: $table.currentStep,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastTakenAt => $composableBuilder(
    column: $table.lastTakenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get efcyQesitm => $composableBuilder(
    column: $table.efcyQesitm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get useMethodQesitm => $composableBuilder(
    column: $table.useMethodQesitm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get atpnWarnQesitm => $composableBuilder(
    column: $table.atpnWarnQesitm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get atpnQesitm => $composableBuilder(
    column: $table.atpnQesitm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get intrcQesitm => $composableBuilder(
    column: $table.intrcQesitm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get seQesitm => $composableBuilder(
    column: $table.seQesitm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get depositMethodQesitm => $composableBuilder(
    column: $table.depositMethodQesitm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get localRevision => $composableBuilder(
    column: $table.localRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> localMedicationLogsRefs(
    Expression<bool> Function($$LocalMedicationLogsTableFilterComposer f) f,
  ) {
    final $$LocalMedicationLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.syncId,
      referencedTable: $db.localMedicationLogs,
      getReferencedColumn: (t) => t.medicineSyncId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalMedicationLogsTableFilterComposer(
            $db: $db,
            $table: $db.localMedicationLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> localMedicineRemindersRefs(
    Expression<bool> Function($$LocalMedicineRemindersTableFilterComposer f) f,
  ) {
    final $$LocalMedicineRemindersTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.syncId,
          referencedTable: $db.localMedicineReminders,
          getReferencedColumn: (t) => t.medicineSyncId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LocalMedicineRemindersTableFilterComposer(
                $db: $db,
                $table: $db.localMedicineReminders,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$LocalMedicinesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalMedicinesTable> {
  $$LocalMedicinesTableOrderingComposer({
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

  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemSeq => $composableBuilder(
    column: $table.itemSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageChangeState => $composableBuilder(
    column: $table.imageChangeState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pendingImagePath => $composableBuilder(
    column: $table.pendingImagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get registrationSource => $composableBuilder(
    column: $table.registrationSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dosageMode => $composableBuilder(
    column: $table.dosageMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalSteps => $composableBuilder(
    column: $table.totalSteps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentStep => $composableBuilder(
    column: $table.currentStep,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastTakenAt => $composableBuilder(
    column: $table.lastTakenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get efcyQesitm => $composableBuilder(
    column: $table.efcyQesitm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get useMethodQesitm => $composableBuilder(
    column: $table.useMethodQesitm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get atpnWarnQesitm => $composableBuilder(
    column: $table.atpnWarnQesitm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get atpnQesitm => $composableBuilder(
    column: $table.atpnQesitm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get intrcQesitm => $composableBuilder(
    column: $table.intrcQesitm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get seQesitm => $composableBuilder(
    column: $table.seQesitm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get depositMethodQesitm => $composableBuilder(
    column: $table.depositMethodQesitm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get localRevision => $composableBuilder(
    column: $table.localRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalMedicinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalMedicinesTable> {
  $$LocalMedicinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<String> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get itemSeq =>
      $composableBuilder(column: $table.itemSeq, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<String> get imageChangeState => $composableBuilder(
    column: $table.imageChangeState,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pendingImagePath => $composableBuilder(
    column: $table.pendingImagePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get registrationSource => $composableBuilder(
    column: $table.registrationSource,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dosageMode => $composableBuilder(
    column: $table.dosageMode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalSteps => $composableBuilder(
    column: $table.totalSteps,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentStep => $composableBuilder(
    column: $table.currentStep,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get lastTakenAt => $composableBuilder(
    column: $table.lastTakenAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get efcyQesitm => $composableBuilder(
    column: $table.efcyQesitm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get useMethodQesitm => $composableBuilder(
    column: $table.useMethodQesitm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get atpnWarnQesitm => $composableBuilder(
    column: $table.atpnWarnQesitm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get atpnQesitm => $composableBuilder(
    column: $table.atpnQesitm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get intrcQesitm => $composableBuilder(
    column: $table.intrcQesitm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get seQesitm =>
      $composableBuilder(column: $table.seQesitm, builder: (column) => column);

  GeneratedColumn<String> get depositMethodQesitm => $composableBuilder(
    column: $table.depositMethodQesitm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get localRevision => $composableBuilder(
    column: $table.localRevision,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  Expression<T> localMedicationLogsRefs<T extends Object>(
    Expression<T> Function($$LocalMedicationLogsTableAnnotationComposer a) f,
  ) {
    final $$LocalMedicationLogsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.syncId,
          referencedTable: $db.localMedicationLogs,
          getReferencedColumn: (t) => t.medicineSyncId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LocalMedicationLogsTableAnnotationComposer(
                $db: $db,
                $table: $db.localMedicationLogs,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> localMedicineRemindersRefs<T extends Object>(
    Expression<T> Function($$LocalMedicineRemindersTableAnnotationComposer a) f,
  ) {
    final $$LocalMedicineRemindersTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.syncId,
          referencedTable: $db.localMedicineReminders,
          getReferencedColumn: (t) => t.medicineSyncId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LocalMedicineRemindersTableAnnotationComposer(
                $db: $db,
                $table: $db.localMedicineReminders,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$LocalMedicinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalMedicinesTable,
          LocalMedicine,
          $$LocalMedicinesTableFilterComposer,
          $$LocalMedicinesTableOrderingComposer,
          $$LocalMedicinesTableAnnotationComposer,
          $$LocalMedicinesTableCreateCompanionBuilder,
          $$LocalMedicinesTableUpdateCompanionBuilder,
          (LocalMedicine, $$LocalMedicinesTableReferences),
          LocalMedicine,
          PrefetchHooks Function({
            bool localMedicationLogsRefs,
            bool localMedicineRemindersRefs,
          })
        > {
  $$LocalMedicinesTableTableManager(
    _$AppDatabase db,
    $LocalMedicinesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalMedicinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalMedicinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalMedicinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> syncId = const Value.absent(),
                Value<String?> serverId = const Value.absent(),
                Value<String?> itemSeq = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String> imageChangeState = const Value.absent(),
                Value<String?> pendingImagePath = const Value.absent(),
                Value<String> registrationSource = const Value.absent(),
                Value<String> dosageMode = const Value.absent(),
                Value<int?> totalSteps = const Value.absent(),
                Value<int> currentStep = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> lastTakenAt = const Value.absent(),
                Value<String?> efcyQesitm = const Value.absent(),
                Value<String?> useMethodQesitm = const Value.absent(),
                Value<String?> atpnWarnQesitm = const Value.absent(),
                Value<String?> atpnQesitm = const Value.absent(),
                Value<String?> intrcQesitm = const Value.absent(),
                Value<String?> seQesitm = const Value.absent(),
                Value<String?> depositMethodQesitm = const Value.absent(),
                Value<int> lastUpdatedAt = const Value.absent(),
                Value<int> localRevision = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => LocalMedicinesCompanion(
                id: id,
                syncId: syncId,
                serverId: serverId,
                itemSeq: itemSeq,
                name: name,
                imageUrl: imageUrl,
                imageChangeState: imageChangeState,
                pendingImagePath: pendingImagePath,
                registrationSource: registrationSource,
                dosageMode: dosageMode,
                totalSteps: totalSteps,
                currentStep: currentStep,
                status: status,
                lastTakenAt: lastTakenAt,
                efcyQesitm: efcyQesitm,
                useMethodQesitm: useMethodQesitm,
                atpnWarnQesitm: atpnWarnQesitm,
                atpnQesitm: atpnQesitm,
                intrcQesitm: intrcQesitm,
                seQesitm: seQesitm,
                depositMethodQesitm: depositMethodQesitm,
                lastUpdatedAt: lastUpdatedAt,
                localRevision: localRevision,
                isSynced: isSynced,
                isDeleted: isDeleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String syncId,
                Value<String?> serverId = const Value.absent(),
                Value<String?> itemSeq = const Value.absent(),
                required String name,
                Value<String?> imageUrl = const Value.absent(),
                Value<String> imageChangeState = const Value.absent(),
                Value<String?> pendingImagePath = const Value.absent(),
                required String registrationSource,
                required String dosageMode,
                Value<int?> totalSteps = const Value.absent(),
                Value<int> currentStep = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> lastTakenAt = const Value.absent(),
                Value<String?> efcyQesitm = const Value.absent(),
                Value<String?> useMethodQesitm = const Value.absent(),
                Value<String?> atpnWarnQesitm = const Value.absent(),
                Value<String?> atpnQesitm = const Value.absent(),
                Value<String?> intrcQesitm = const Value.absent(),
                Value<String?> seQesitm = const Value.absent(),
                Value<String?> depositMethodQesitm = const Value.absent(),
                required int lastUpdatedAt,
                Value<int> localRevision = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => LocalMedicinesCompanion.insert(
                id: id,
                syncId: syncId,
                serverId: serverId,
                itemSeq: itemSeq,
                name: name,
                imageUrl: imageUrl,
                imageChangeState: imageChangeState,
                pendingImagePath: pendingImagePath,
                registrationSource: registrationSource,
                dosageMode: dosageMode,
                totalSteps: totalSteps,
                currentStep: currentStep,
                status: status,
                lastTakenAt: lastTakenAt,
                efcyQesitm: efcyQesitm,
                useMethodQesitm: useMethodQesitm,
                atpnWarnQesitm: atpnWarnQesitm,
                atpnQesitm: atpnQesitm,
                intrcQesitm: intrcQesitm,
                seQesitm: seQesitm,
                depositMethodQesitm: depositMethodQesitm,
                lastUpdatedAt: lastUpdatedAt,
                localRevision: localRevision,
                isSynced: isSynced,
                isDeleted: isDeleted,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LocalMedicinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                localMedicationLogsRefs = false,
                localMedicineRemindersRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (localMedicationLogsRefs) db.localMedicationLogs,
                    if (localMedicineRemindersRefs) db.localMedicineReminders,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (localMedicationLogsRefs)
                        await $_getPrefetchedData<
                          LocalMedicine,
                          $LocalMedicinesTable,
                          LocalMedicationLog
                        >(
                          currentTable: table,
                          referencedTable: $$LocalMedicinesTableReferences
                              ._localMedicationLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LocalMedicinesTableReferences(
                                db,
                                table,
                                p0,
                              ).localMedicationLogsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.medicineSyncId == item.syncId,
                              ),
                          typedResults: items,
                        ),
                      if (localMedicineRemindersRefs)
                        await $_getPrefetchedData<
                          LocalMedicine,
                          $LocalMedicinesTable,
                          LocalMedicineReminder
                        >(
                          currentTable: table,
                          referencedTable: $$LocalMedicinesTableReferences
                              ._localMedicineRemindersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LocalMedicinesTableReferences(
                                db,
                                table,
                                p0,
                              ).localMedicineRemindersRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.medicineSyncId == item.syncId,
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

typedef $$LocalMedicinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalMedicinesTable,
      LocalMedicine,
      $$LocalMedicinesTableFilterComposer,
      $$LocalMedicinesTableOrderingComposer,
      $$LocalMedicinesTableAnnotationComposer,
      $$LocalMedicinesTableCreateCompanionBuilder,
      $$LocalMedicinesTableUpdateCompanionBuilder,
      (LocalMedicine, $$LocalMedicinesTableReferences),
      LocalMedicine,
      PrefetchHooks Function({
        bool localMedicationLogsRefs,
        bool localMedicineRemindersRefs,
      })
    >;
typedef $$LocalMedicationLogsTableCreateCompanionBuilder =
    LocalMedicationLogsCompanion Function({
      Value<int> id,
      required String syncId,
      Value<String?> serverId,
      required String medicineSyncId,
      required int moodScore,
      Value<String?> sideEffectNote,
      required int takenAt,
      required int lastUpdatedAt,
      Value<int> localRevision,
      Value<bool> isSynced,
      Value<bool> isDeleted,
    });
typedef $$LocalMedicationLogsTableUpdateCompanionBuilder =
    LocalMedicationLogsCompanion Function({
      Value<int> id,
      Value<String> syncId,
      Value<String?> serverId,
      Value<String> medicineSyncId,
      Value<int> moodScore,
      Value<String?> sideEffectNote,
      Value<int> takenAt,
      Value<int> lastUpdatedAt,
      Value<int> localRevision,
      Value<bool> isSynced,
      Value<bool> isDeleted,
    });

final class $$LocalMedicationLogsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LocalMedicationLogsTable,
          LocalMedicationLog
        > {
  $$LocalMedicationLogsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LocalMedicinesTable _medicineSyncIdTable(_$AppDatabase db) =>
      db.localMedicines.createAlias(
        $_aliasNameGenerator(
          db.localMedicationLogs.medicineSyncId,
          db.localMedicines.syncId,
        ),
      );

  $$LocalMedicinesTableProcessedTableManager get medicineSyncId {
    final $_column = $_itemColumn<String>('medicine_sync_id')!;

    final manager = $$LocalMedicinesTableTableManager(
      $_db,
      $_db.localMedicines,
    ).filter((f) => f.syncId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_medicineSyncIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LocalMedicationLogsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalMedicationLogsTable> {
  $$LocalMedicationLogsTableFilterComposer({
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

  ColumnFilters<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get moodScore => $composableBuilder(
    column: $table.moodScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sideEffectNote => $composableBuilder(
    column: $table.sideEffectNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get localRevision => $composableBuilder(
    column: $table.localRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  $$LocalMedicinesTableFilterComposer get medicineSyncId {
    final $$LocalMedicinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicineSyncId,
      referencedTable: $db.localMedicines,
      getReferencedColumn: (t) => t.syncId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalMedicinesTableFilterComposer(
            $db: $db,
            $table: $db.localMedicines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalMedicationLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalMedicationLogsTable> {
  $$LocalMedicationLogsTableOrderingComposer({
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

  ColumnOrderings<String> get syncId => $composableBuilder(
    column: $table.syncId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get moodScore => $composableBuilder(
    column: $table.moodScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sideEffectNote => $composableBuilder(
    column: $table.sideEffectNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get localRevision => $composableBuilder(
    column: $table.localRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  $$LocalMedicinesTableOrderingComposer get medicineSyncId {
    final $$LocalMedicinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicineSyncId,
      referencedTable: $db.localMedicines,
      getReferencedColumn: (t) => t.syncId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalMedicinesTableOrderingComposer(
            $db: $db,
            $table: $db.localMedicines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalMedicationLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalMedicationLogsTable> {
  $$LocalMedicationLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get syncId =>
      $composableBuilder(column: $table.syncId, builder: (column) => column);

  GeneratedColumn<String> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<int> get moodScore =>
      $composableBuilder(column: $table.moodScore, builder: (column) => column);

  GeneratedColumn<String> get sideEffectNote => $composableBuilder(
    column: $table.sideEffectNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<int> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get localRevision => $composableBuilder(
    column: $table.localRevision,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  $$LocalMedicinesTableAnnotationComposer get medicineSyncId {
    final $$LocalMedicinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicineSyncId,
      referencedTable: $db.localMedicines,
      getReferencedColumn: (t) => t.syncId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalMedicinesTableAnnotationComposer(
            $db: $db,
            $table: $db.localMedicines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalMedicationLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalMedicationLogsTable,
          LocalMedicationLog,
          $$LocalMedicationLogsTableFilterComposer,
          $$LocalMedicationLogsTableOrderingComposer,
          $$LocalMedicationLogsTableAnnotationComposer,
          $$LocalMedicationLogsTableCreateCompanionBuilder,
          $$LocalMedicationLogsTableUpdateCompanionBuilder,
          (LocalMedicationLog, $$LocalMedicationLogsTableReferences),
          LocalMedicationLog,
          PrefetchHooks Function({bool medicineSyncId})
        > {
  $$LocalMedicationLogsTableTableManager(
    _$AppDatabase db,
    $LocalMedicationLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalMedicationLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalMedicationLogsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalMedicationLogsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> syncId = const Value.absent(),
                Value<String?> serverId = const Value.absent(),
                Value<String> medicineSyncId = const Value.absent(),
                Value<int> moodScore = const Value.absent(),
                Value<String?> sideEffectNote = const Value.absent(),
                Value<int> takenAt = const Value.absent(),
                Value<int> lastUpdatedAt = const Value.absent(),
                Value<int> localRevision = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => LocalMedicationLogsCompanion(
                id: id,
                syncId: syncId,
                serverId: serverId,
                medicineSyncId: medicineSyncId,
                moodScore: moodScore,
                sideEffectNote: sideEffectNote,
                takenAt: takenAt,
                lastUpdatedAt: lastUpdatedAt,
                localRevision: localRevision,
                isSynced: isSynced,
                isDeleted: isDeleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String syncId,
                Value<String?> serverId = const Value.absent(),
                required String medicineSyncId,
                required int moodScore,
                Value<String?> sideEffectNote = const Value.absent(),
                required int takenAt,
                required int lastUpdatedAt,
                Value<int> localRevision = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => LocalMedicationLogsCompanion.insert(
                id: id,
                syncId: syncId,
                serverId: serverId,
                medicineSyncId: medicineSyncId,
                moodScore: moodScore,
                sideEffectNote: sideEffectNote,
                takenAt: takenAt,
                lastUpdatedAt: lastUpdatedAt,
                localRevision: localRevision,
                isSynced: isSynced,
                isDeleted: isDeleted,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LocalMedicationLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({medicineSyncId = false}) {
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
                    if (medicineSyncId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.medicineSyncId,
                                referencedTable:
                                    $$LocalMedicationLogsTableReferences
                                        ._medicineSyncIdTable(db),
                                referencedColumn:
                                    $$LocalMedicationLogsTableReferences
                                        ._medicineSyncIdTable(db)
                                        .syncId,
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

typedef $$LocalMedicationLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalMedicationLogsTable,
      LocalMedicationLog,
      $$LocalMedicationLogsTableFilterComposer,
      $$LocalMedicationLogsTableOrderingComposer,
      $$LocalMedicationLogsTableAnnotationComposer,
      $$LocalMedicationLogsTableCreateCompanionBuilder,
      $$LocalMedicationLogsTableUpdateCompanionBuilder,
      (LocalMedicationLog, $$LocalMedicationLogsTableReferences),
      LocalMedicationLog,
      PrefetchHooks Function({bool medicineSyncId})
    >;
typedef $$LocalMedicineRemindersTableCreateCompanionBuilder =
    LocalMedicineRemindersCompanion Function({
      Value<int> id,
      required String medicineSyncId,
      required int hour,
      required int minute,
      Value<String?> label,
      Value<bool> isEnabled,
      Value<String> repeatDays,
    });
typedef $$LocalMedicineRemindersTableUpdateCompanionBuilder =
    LocalMedicineRemindersCompanion Function({
      Value<int> id,
      Value<String> medicineSyncId,
      Value<int> hour,
      Value<int> minute,
      Value<String?> label,
      Value<bool> isEnabled,
      Value<String> repeatDays,
    });

final class $$LocalMedicineRemindersTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LocalMedicineRemindersTable,
          LocalMedicineReminder
        > {
  $$LocalMedicineRemindersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LocalMedicinesTable _medicineSyncIdTable(_$AppDatabase db) =>
      db.localMedicines.createAlias(
        $_aliasNameGenerator(
          db.localMedicineReminders.medicineSyncId,
          db.localMedicines.syncId,
        ),
      );

  $$LocalMedicinesTableProcessedTableManager get medicineSyncId {
    final $_column = $_itemColumn<String>('medicine_sync_id')!;

    final manager = $$LocalMedicinesTableTableManager(
      $_db,
      $_db.localMedicines,
    ).filter((f) => f.syncId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_medicineSyncIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LocalMedicineRemindersTableFilterComposer
    extends Composer<_$AppDatabase, $LocalMedicineRemindersTable> {
  $$LocalMedicineRemindersTableFilterComposer({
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

  ColumnFilters<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => ColumnFilters(column),
  );

  $$LocalMedicinesTableFilterComposer get medicineSyncId {
    final $$LocalMedicinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicineSyncId,
      referencedTable: $db.localMedicines,
      getReferencedColumn: (t) => t.syncId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalMedicinesTableFilterComposer(
            $db: $db,
            $table: $db.localMedicines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalMedicineRemindersTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalMedicineRemindersTable> {
  $$LocalMedicineRemindersTableOrderingComposer({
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

  ColumnOrderings<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => ColumnOrderings(column),
  );

  $$LocalMedicinesTableOrderingComposer get medicineSyncId {
    final $$LocalMedicinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicineSyncId,
      referencedTable: $db.localMedicines,
      getReferencedColumn: (t) => t.syncId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalMedicinesTableOrderingComposer(
            $db: $db,
            $table: $db.localMedicines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalMedicineRemindersTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalMedicineRemindersTable> {
  $$LocalMedicineRemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get hour =>
      $composableBuilder(column: $table.hour, builder: (column) => column);

  GeneratedColumn<int> get minute =>
      $composableBuilder(column: $table.minute, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<String> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => column,
  );

  $$LocalMedicinesTableAnnotationComposer get medicineSyncId {
    final $$LocalMedicinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicineSyncId,
      referencedTable: $db.localMedicines,
      getReferencedColumn: (t) => t.syncId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocalMedicinesTableAnnotationComposer(
            $db: $db,
            $table: $db.localMedicines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocalMedicineRemindersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalMedicineRemindersTable,
          LocalMedicineReminder,
          $$LocalMedicineRemindersTableFilterComposer,
          $$LocalMedicineRemindersTableOrderingComposer,
          $$LocalMedicineRemindersTableAnnotationComposer,
          $$LocalMedicineRemindersTableCreateCompanionBuilder,
          $$LocalMedicineRemindersTableUpdateCompanionBuilder,
          (LocalMedicineReminder, $$LocalMedicineRemindersTableReferences),
          LocalMedicineReminder,
          PrefetchHooks Function({bool medicineSyncId})
        > {
  $$LocalMedicineRemindersTableTableManager(
    _$AppDatabase db,
    $LocalMedicineRemindersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalMedicineRemindersTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$LocalMedicineRemindersTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalMedicineRemindersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> medicineSyncId = const Value.absent(),
                Value<int> hour = const Value.absent(),
                Value<int> minute = const Value.absent(),
                Value<String?> label = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<String> repeatDays = const Value.absent(),
              }) => LocalMedicineRemindersCompanion(
                id: id,
                medicineSyncId: medicineSyncId,
                hour: hour,
                minute: minute,
                label: label,
                isEnabled: isEnabled,
                repeatDays: repeatDays,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String medicineSyncId,
                required int hour,
                required int minute,
                Value<String?> label = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<String> repeatDays = const Value.absent(),
              }) => LocalMedicineRemindersCompanion.insert(
                id: id,
                medicineSyncId: medicineSyncId,
                hour: hour,
                minute: minute,
                label: label,
                isEnabled: isEnabled,
                repeatDays: repeatDays,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LocalMedicineRemindersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({medicineSyncId = false}) {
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
                    if (medicineSyncId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.medicineSyncId,
                                referencedTable:
                                    $$LocalMedicineRemindersTableReferences
                                        ._medicineSyncIdTable(db),
                                referencedColumn:
                                    $$LocalMedicineRemindersTableReferences
                                        ._medicineSyncIdTable(db)
                                        .syncId,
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

typedef $$LocalMedicineRemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalMedicineRemindersTable,
      LocalMedicineReminder,
      $$LocalMedicineRemindersTableFilterComposer,
      $$LocalMedicineRemindersTableOrderingComposer,
      $$LocalMedicineRemindersTableAnnotationComposer,
      $$LocalMedicineRemindersTableCreateCompanionBuilder,
      $$LocalMedicineRemindersTableUpdateCompanionBuilder,
      (LocalMedicineReminder, $$LocalMedicineRemindersTableReferences),
      LocalMedicineReminder,
      PrefetchHooks Function({bool medicineSyncId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LocalMedicinesTableTableManager get localMedicines =>
      $$LocalMedicinesTableTableManager(_db, _db.localMedicines);
  $$LocalMedicationLogsTableTableManager get localMedicationLogs =>
      $$LocalMedicationLogsTableTableManager(_db, _db.localMedicationLogs);
  $$LocalMedicineRemindersTableTableManager get localMedicineReminders =>
      $$LocalMedicineRemindersTableTableManager(
        _db,
        _db.localMedicineReminders,
      );
}
