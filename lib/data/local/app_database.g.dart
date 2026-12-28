// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MyAccountTable extends MyAccount
    with TableInfo<$MyAccountTable, MyAccountRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MyAccountTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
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
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usernameChangedAtMeta = const VerificationMeta(
    'usernameChangedAt',
  );
  @override
  late final GeneratedColumn<DateTime> usernameChangedAt =
      GeneratedColumn<DateTime>(
        'username_changed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _openMessagingMeta = const VerificationMeta(
    'openMessaging',
  );
  @override
  late final GeneratedColumn<bool> openMessaging = GeneratedColumn<bool>(
    'open_messaging',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("open_messaging" IN (0, 1))',
    ),
  );
  static const VerificationMeta _timeZoneMeta = const VerificationMeta(
    'timeZone',
  );
  @override
  late final GeneratedColumn<String> timeZone = GeneratedColumn<String>(
    'time_zone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _themeMeta = const VerificationMeta('theme');
  @override
  late final GeneratedColumn<String> theme = GeneratedColumn<String>(
    'theme',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assistantEnabledMeta = const VerificationMeta(
    'assistantEnabled',
  );
  @override
  late final GeneratedColumn<bool> assistantEnabled = GeneratedColumn<bool>(
    'assistant_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("assistant_enabled" IN (0, 1))',
    ),
  );
  static const VerificationMeta _identityPrivateKeyMeta =
      const VerificationMeta('identityPrivateKey');
  @override
  late final GeneratedColumn<Uint8List> identityPrivateKey =
      GeneratedColumn<Uint8List>(
        'identity_private_key',
        aliasedName,
        false,
        type: DriftSqlType.blob,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _identityPublicKeyMeta = const VerificationMeta(
    'identityPublicKey',
  );
  @override
  late final GeneratedColumn<Uint8List> identityPublicKey =
      GeneratedColumn<Uint8List>(
        'identity_public_key',
        aliasedName,
        false,
        type: DriftSqlType.blob,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _circleDataKeyMeta = const VerificationMeta(
    'circleDataKey',
  );
  @override
  late final GeneratedColumn<Uint8List> circleDataKey =
      GeneratedColumn<Uint8List>(
        'circle_data_key',
        aliasedName,
        false,
        type: DriftSqlType.blob,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _phoneStateMeta = const VerificationMeta(
    'phoneState',
  );
  @override
  late final GeneratedColumn<String> phoneState = GeneratedColumn<String>(
    'phone_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waitingUntilMeta = const VerificationMeta(
    'waitingUntil',
  );
  @override
  late final GeneratedColumn<DateTime> waitingUntil = GeneratedColumn<DateTime>(
    'waiting_until',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastBackupAtMeta = const VerificationMeta(
    'lastBackupAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastBackupAt = GeneratedColumn<DateTime>(
    'last_backup_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    deviceId,
    username,
    usernameChangedAt,
    displayName,
    phone,
    openMessaging,
    timeZone,
    theme,
    assistantEnabled,
    identityPrivateKey,
    identityPublicKey,
    circleDataKey,
    phoneState,
    waitingUntil,
    lastBackupAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'my_account';
  @override
  VerificationContext validateIntegrity(
    Insertable<MyAccountRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('username_changed_at')) {
      context.handle(
        _usernameChangedAtMeta,
        usernameChangedAt.isAcceptableOrUnknown(
          data['username_changed_at']!,
          _usernameChangedAtMeta,
        ),
      );
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('open_messaging')) {
      context.handle(
        _openMessagingMeta,
        openMessaging.isAcceptableOrUnknown(
          data['open_messaging']!,
          _openMessagingMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_openMessagingMeta);
    }
    if (data.containsKey('time_zone')) {
      context.handle(
        _timeZoneMeta,
        timeZone.isAcceptableOrUnknown(data['time_zone']!, _timeZoneMeta),
      );
    } else if (isInserting) {
      context.missing(_timeZoneMeta);
    }
    if (data.containsKey('theme')) {
      context.handle(
        _themeMeta,
        theme.isAcceptableOrUnknown(data['theme']!, _themeMeta),
      );
    } else if (isInserting) {
      context.missing(_themeMeta);
    }
    if (data.containsKey('assistant_enabled')) {
      context.handle(
        _assistantEnabledMeta,
        assistantEnabled.isAcceptableOrUnknown(
          data['assistant_enabled']!,
          _assistantEnabledMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_assistantEnabledMeta);
    }
    if (data.containsKey('identity_private_key')) {
      context.handle(
        _identityPrivateKeyMeta,
        identityPrivateKey.isAcceptableOrUnknown(
          data['identity_private_key']!,
          _identityPrivateKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_identityPrivateKeyMeta);
    }
    if (data.containsKey('identity_public_key')) {
      context.handle(
        _identityPublicKeyMeta,
        identityPublicKey.isAcceptableOrUnknown(
          data['identity_public_key']!,
          _identityPublicKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_identityPublicKeyMeta);
    }
    if (data.containsKey('circle_data_key')) {
      context.handle(
        _circleDataKeyMeta,
        circleDataKey.isAcceptableOrUnknown(
          data['circle_data_key']!,
          _circleDataKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_circleDataKeyMeta);
    }
    if (data.containsKey('phone_state')) {
      context.handle(
        _phoneStateMeta,
        phoneState.isAcceptableOrUnknown(data['phone_state']!, _phoneStateMeta),
      );
    } else if (isInserting) {
      context.missing(_phoneStateMeta);
    }
    if (data.containsKey('waiting_until')) {
      context.handle(
        _waitingUntilMeta,
        waitingUntil.isAcceptableOrUnknown(
          data['waiting_until']!,
          _waitingUntilMeta,
        ),
      );
    }
    if (data.containsKey('last_backup_at')) {
      context.handle(
        _lastBackupAtMeta,
        lastBackupAt.isAcceptableOrUnknown(
          data['last_backup_at']!,
          _lastBackupAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accountId};
  @override
  MyAccountRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MyAccountRow(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      usernameChangedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}username_changed_at'],
      ),
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      openMessaging: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}open_messaging'],
      )!,
      timeZone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time_zone'],
      )!,
      theme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme'],
      )!,
      assistantEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}assistant_enabled'],
      )!,
      identityPrivateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}identity_private_key'],
      )!,
      identityPublicKey: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}identity_public_key'],
      )!,
      circleDataKey: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}circle_data_key'],
      )!,
      phoneState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_state'],
      )!,
      waitingUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}waiting_until'],
      ),
      lastBackupAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_backup_at'],
      ),
    );
  }

  @override
  $MyAccountTable createAlias(String alias) {
    return $MyAccountTable(attachedDatabase, alias);
  }
}

class MyAccountRow extends DataClass implements Insertable<MyAccountRow> {
  final String accountId;
  final String deviceId;
  final String username;
  final DateTime? usernameChangedAt;
  final String displayName;
  final String? phone;
  final bool openMessaging;
  final String timeZone;
  final String theme;
  final bool assistantEnabled;
  final Uint8List identityPrivateKey;
  final Uint8List identityPublicKey;
  final Uint8List circleDataKey;
  final String phoneState;
  final DateTime? waitingUntil;
  final DateTime? lastBackupAt;
  const MyAccountRow({
    required this.accountId,
    required this.deviceId,
    required this.username,
    this.usernameChangedAt,
    required this.displayName,
    this.phone,
    required this.openMessaging,
    required this.timeZone,
    required this.theme,
    required this.assistantEnabled,
    required this.identityPrivateKey,
    required this.identityPublicKey,
    required this.circleDataKey,
    required this.phoneState,
    this.waitingUntil,
    this.lastBackupAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<String>(accountId);
    map['device_id'] = Variable<String>(deviceId);
    map['username'] = Variable<String>(username);
    if (!nullToAbsent || usernameChangedAt != null) {
      map['username_changed_at'] = Variable<DateTime>(usernameChangedAt);
    }
    map['display_name'] = Variable<String>(displayName);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    map['open_messaging'] = Variable<bool>(openMessaging);
    map['time_zone'] = Variable<String>(timeZone);
    map['theme'] = Variable<String>(theme);
    map['assistant_enabled'] = Variable<bool>(assistantEnabled);
    map['identity_private_key'] = Variable<Uint8List>(identityPrivateKey);
    map['identity_public_key'] = Variable<Uint8List>(identityPublicKey);
    map['circle_data_key'] = Variable<Uint8List>(circleDataKey);
    map['phone_state'] = Variable<String>(phoneState);
    if (!nullToAbsent || waitingUntil != null) {
      map['waiting_until'] = Variable<DateTime>(waitingUntil);
    }
    if (!nullToAbsent || lastBackupAt != null) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt);
    }
    return map;
  }

  MyAccountCompanion toCompanion(bool nullToAbsent) {
    return MyAccountCompanion(
      accountId: Value(accountId),
      deviceId: Value(deviceId),
      username: Value(username),
      usernameChangedAt: usernameChangedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(usernameChangedAt),
      displayName: Value(displayName),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      openMessaging: Value(openMessaging),
      timeZone: Value(timeZone),
      theme: Value(theme),
      assistantEnabled: Value(assistantEnabled),
      identityPrivateKey: Value(identityPrivateKey),
      identityPublicKey: Value(identityPublicKey),
      circleDataKey: Value(circleDataKey),
      phoneState: Value(phoneState),
      waitingUntil: waitingUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(waitingUntil),
      lastBackupAt: lastBackupAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupAt),
    );
  }

  factory MyAccountRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MyAccountRow(
      accountId: serializer.fromJson<String>(json['accountId']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      username: serializer.fromJson<String>(json['username']),
      usernameChangedAt: serializer.fromJson<DateTime?>(
        json['usernameChangedAt'],
      ),
      displayName: serializer.fromJson<String>(json['displayName']),
      phone: serializer.fromJson<String?>(json['phone']),
      openMessaging: serializer.fromJson<bool>(json['openMessaging']),
      timeZone: serializer.fromJson<String>(json['timeZone']),
      theme: serializer.fromJson<String>(json['theme']),
      assistantEnabled: serializer.fromJson<bool>(json['assistantEnabled']),
      identityPrivateKey: serializer.fromJson<Uint8List>(
        json['identityPrivateKey'],
      ),
      identityPublicKey: serializer.fromJson<Uint8List>(
        json['identityPublicKey'],
      ),
      circleDataKey: serializer.fromJson<Uint8List>(json['circleDataKey']),
      phoneState: serializer.fromJson<String>(json['phoneState']),
      waitingUntil: serializer.fromJson<DateTime?>(json['waitingUntil']),
      lastBackupAt: serializer.fromJson<DateTime?>(json['lastBackupAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<String>(accountId),
      'deviceId': serializer.toJson<String>(deviceId),
      'username': serializer.toJson<String>(username),
      'usernameChangedAt': serializer.toJson<DateTime?>(usernameChangedAt),
      'displayName': serializer.toJson<String>(displayName),
      'phone': serializer.toJson<String?>(phone),
      'openMessaging': serializer.toJson<bool>(openMessaging),
      'timeZone': serializer.toJson<String>(timeZone),
      'theme': serializer.toJson<String>(theme),
      'assistantEnabled': serializer.toJson<bool>(assistantEnabled),
      'identityPrivateKey': serializer.toJson<Uint8List>(identityPrivateKey),
      'identityPublicKey': serializer.toJson<Uint8List>(identityPublicKey),
      'circleDataKey': serializer.toJson<Uint8List>(circleDataKey),
      'phoneState': serializer.toJson<String>(phoneState),
      'waitingUntil': serializer.toJson<DateTime?>(waitingUntil),
      'lastBackupAt': serializer.toJson<DateTime?>(lastBackupAt),
    };
  }

  MyAccountRow copyWith({
    String? accountId,
    String? deviceId,
    String? username,
    Value<DateTime?> usernameChangedAt = const Value.absent(),
    String? displayName,
    Value<String?> phone = const Value.absent(),
    bool? openMessaging,
    String? timeZone,
    String? theme,
    bool? assistantEnabled,
    Uint8List? identityPrivateKey,
    Uint8List? identityPublicKey,
    Uint8List? circleDataKey,
    String? phoneState,
    Value<DateTime?> waitingUntil = const Value.absent(),
    Value<DateTime?> lastBackupAt = const Value.absent(),
  }) => MyAccountRow(
    accountId: accountId ?? this.accountId,
    deviceId: deviceId ?? this.deviceId,
    username: username ?? this.username,
    usernameChangedAt: usernameChangedAt.present
        ? usernameChangedAt.value
        : this.usernameChangedAt,
    displayName: displayName ?? this.displayName,
    phone: phone.present ? phone.value : this.phone,
    openMessaging: openMessaging ?? this.openMessaging,
    timeZone: timeZone ?? this.timeZone,
    theme: theme ?? this.theme,
    assistantEnabled: assistantEnabled ?? this.assistantEnabled,
    identityPrivateKey: identityPrivateKey ?? this.identityPrivateKey,
    identityPublicKey: identityPublicKey ?? this.identityPublicKey,
    circleDataKey: circleDataKey ?? this.circleDataKey,
    phoneState: phoneState ?? this.phoneState,
    waitingUntil: waitingUntil.present ? waitingUntil.value : this.waitingUntil,
    lastBackupAt: lastBackupAt.present ? lastBackupAt.value : this.lastBackupAt,
  );
  MyAccountRow copyWithCompanion(MyAccountCompanion data) {
    return MyAccountRow(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      username: data.username.present ? data.username.value : this.username,
      usernameChangedAt: data.usernameChangedAt.present
          ? data.usernameChangedAt.value
          : this.usernameChangedAt,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      phone: data.phone.present ? data.phone.value : this.phone,
      openMessaging: data.openMessaging.present
          ? data.openMessaging.value
          : this.openMessaging,
      timeZone: data.timeZone.present ? data.timeZone.value : this.timeZone,
      theme: data.theme.present ? data.theme.value : this.theme,
      assistantEnabled: data.assistantEnabled.present
          ? data.assistantEnabled.value
          : this.assistantEnabled,
      identityPrivateKey: data.identityPrivateKey.present
          ? data.identityPrivateKey.value
          : this.identityPrivateKey,
      identityPublicKey: data.identityPublicKey.present
          ? data.identityPublicKey.value
          : this.identityPublicKey,
      circleDataKey: data.circleDataKey.present
          ? data.circleDataKey.value
          : this.circleDataKey,
      phoneState: data.phoneState.present
          ? data.phoneState.value
          : this.phoneState,
      waitingUntil: data.waitingUntil.present
          ? data.waitingUntil.value
          : this.waitingUntil,
      lastBackupAt: data.lastBackupAt.present
          ? data.lastBackupAt.value
          : this.lastBackupAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MyAccountRow(')
          ..write('accountId: $accountId, ')
          ..write('deviceId: $deviceId, ')
          ..write('username: $username, ')
          ..write('usernameChangedAt: $usernameChangedAt, ')
          ..write('displayName: $displayName, ')
          ..write('phone: $phone, ')
          ..write('openMessaging: $openMessaging, ')
          ..write('timeZone: $timeZone, ')
          ..write('theme: $theme, ')
          ..write('assistantEnabled: $assistantEnabled, ')
          ..write('identityPrivateKey: $identityPrivateKey, ')
          ..write('identityPublicKey: $identityPublicKey, ')
          ..write('circleDataKey: $circleDataKey, ')
          ..write('phoneState: $phoneState, ')
          ..write('waitingUntil: $waitingUntil, ')
          ..write('lastBackupAt: $lastBackupAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    deviceId,
    username,
    usernameChangedAt,
    displayName,
    phone,
    openMessaging,
    timeZone,
    theme,
    assistantEnabled,
    $driftBlobEquality.hash(identityPrivateKey),
    $driftBlobEquality.hash(identityPublicKey),
    $driftBlobEquality.hash(circleDataKey),
    phoneState,
    waitingUntil,
    lastBackupAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MyAccountRow &&
          other.accountId == this.accountId &&
          other.deviceId == this.deviceId &&
          other.username == this.username &&
          other.usernameChangedAt == this.usernameChangedAt &&
          other.displayName == this.displayName &&
          other.phone == this.phone &&
          other.openMessaging == this.openMessaging &&
          other.timeZone == this.timeZone &&
          other.theme == this.theme &&
          other.assistantEnabled == this.assistantEnabled &&
          $driftBlobEquality.equals(
            other.identityPrivateKey,
            this.identityPrivateKey,
          ) &&
          $driftBlobEquality.equals(
            other.identityPublicKey,
            this.identityPublicKey,
          ) &&
          $driftBlobEquality.equals(other.circleDataKey, this.circleDataKey) &&
          other.phoneState == this.phoneState &&
          other.waitingUntil == this.waitingUntil &&
          other.lastBackupAt == this.lastBackupAt);
}

class MyAccountCompanion extends UpdateCompanion<MyAccountRow> {
  final Value<String> accountId;
  final Value<String> deviceId;
  final Value<String> username;
  final Value<DateTime?> usernameChangedAt;
  final Value<String> displayName;
  final Value<String?> phone;
  final Value<bool> openMessaging;
  final Value<String> timeZone;
  final Value<String> theme;
  final Value<bool> assistantEnabled;
  final Value<Uint8List> identityPrivateKey;
  final Value<Uint8List> identityPublicKey;
  final Value<Uint8List> circleDataKey;
  final Value<String> phoneState;
  final Value<DateTime?> waitingUntil;
  final Value<DateTime?> lastBackupAt;
  final Value<int> rowid;
  const MyAccountCompanion({
    this.accountId = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.username = const Value.absent(),
    this.usernameChangedAt = const Value.absent(),
    this.displayName = const Value.absent(),
    this.phone = const Value.absent(),
    this.openMessaging = const Value.absent(),
    this.timeZone = const Value.absent(),
    this.theme = const Value.absent(),
    this.assistantEnabled = const Value.absent(),
    this.identityPrivateKey = const Value.absent(),
    this.identityPublicKey = const Value.absent(),
    this.circleDataKey = const Value.absent(),
    this.phoneState = const Value.absent(),
    this.waitingUntil = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MyAccountCompanion.insert({
    required String accountId,
    required String deviceId,
    required String username,
    this.usernameChangedAt = const Value.absent(),
    required String displayName,
    this.phone = const Value.absent(),
    required bool openMessaging,
    required String timeZone,
    required String theme,
    required bool assistantEnabled,
    required Uint8List identityPrivateKey,
    required Uint8List identityPublicKey,
    required Uint8List circleDataKey,
    required String phoneState,
    this.waitingUntil = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : accountId = Value(accountId),
       deviceId = Value(deviceId),
       username = Value(username),
       displayName = Value(displayName),
       openMessaging = Value(openMessaging),
       timeZone = Value(timeZone),
       theme = Value(theme),
       assistantEnabled = Value(assistantEnabled),
       identityPrivateKey = Value(identityPrivateKey),
       identityPublicKey = Value(identityPublicKey),
       circleDataKey = Value(circleDataKey),
       phoneState = Value(phoneState);
  static Insertable<MyAccountRow> custom({
    Expression<String>? accountId,
    Expression<String>? deviceId,
    Expression<String>? username,
    Expression<DateTime>? usernameChangedAt,
    Expression<String>? displayName,
    Expression<String>? phone,
    Expression<bool>? openMessaging,
    Expression<String>? timeZone,
    Expression<String>? theme,
    Expression<bool>? assistantEnabled,
    Expression<Uint8List>? identityPrivateKey,
    Expression<Uint8List>? identityPublicKey,
    Expression<Uint8List>? circleDataKey,
    Expression<String>? phoneState,
    Expression<DateTime>? waitingUntil,
    Expression<DateTime>? lastBackupAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (deviceId != null) 'device_id': deviceId,
      if (username != null) 'username': username,
      if (usernameChangedAt != null) 'username_changed_at': usernameChangedAt,
      if (displayName != null) 'display_name': displayName,
      if (phone != null) 'phone': phone,
      if (openMessaging != null) 'open_messaging': openMessaging,
      if (timeZone != null) 'time_zone': timeZone,
      if (theme != null) 'theme': theme,
      if (assistantEnabled != null) 'assistant_enabled': assistantEnabled,
      if (identityPrivateKey != null)
        'identity_private_key': identityPrivateKey,
      if (identityPublicKey != null) 'identity_public_key': identityPublicKey,
      if (circleDataKey != null) 'circle_data_key': circleDataKey,
      if (phoneState != null) 'phone_state': phoneState,
      if (waitingUntil != null) 'waiting_until': waitingUntil,
      if (lastBackupAt != null) 'last_backup_at': lastBackupAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MyAccountCompanion copyWith({
    Value<String>? accountId,
    Value<String>? deviceId,
    Value<String>? username,
    Value<DateTime?>? usernameChangedAt,
    Value<String>? displayName,
    Value<String?>? phone,
    Value<bool>? openMessaging,
    Value<String>? timeZone,
    Value<String>? theme,
    Value<bool>? assistantEnabled,
    Value<Uint8List>? identityPrivateKey,
    Value<Uint8List>? identityPublicKey,
    Value<Uint8List>? circleDataKey,
    Value<String>? phoneState,
    Value<DateTime?>? waitingUntil,
    Value<DateTime?>? lastBackupAt,
    Value<int>? rowid,
  }) {
    return MyAccountCompanion(
      accountId: accountId ?? this.accountId,
      deviceId: deviceId ?? this.deviceId,
      username: username ?? this.username,
      usernameChangedAt: usernameChangedAt ?? this.usernameChangedAt,
      displayName: displayName ?? this.displayName,
      phone: phone ?? this.phone,
      openMessaging: openMessaging ?? this.openMessaging,
      timeZone: timeZone ?? this.timeZone,
      theme: theme ?? this.theme,
      assistantEnabled: assistantEnabled ?? this.assistantEnabled,
      identityPrivateKey: identityPrivateKey ?? this.identityPrivateKey,
      identityPublicKey: identityPublicKey ?? this.identityPublicKey,
      circleDataKey: circleDataKey ?? this.circleDataKey,
      phoneState: phoneState ?? this.phoneState,
      waitingUntil: waitingUntil ?? this.waitingUntil,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (usernameChangedAt.present) {
      map['username_changed_at'] = Variable<DateTime>(usernameChangedAt.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (openMessaging.present) {
      map['open_messaging'] = Variable<bool>(openMessaging.value);
    }
    if (timeZone.present) {
      map['time_zone'] = Variable<String>(timeZone.value);
    }
    if (theme.present) {
      map['theme'] = Variable<String>(theme.value);
    }
    if (assistantEnabled.present) {
      map['assistant_enabled'] = Variable<bool>(assistantEnabled.value);
    }
    if (identityPrivateKey.present) {
      map['identity_private_key'] = Variable<Uint8List>(
        identityPrivateKey.value,
      );
    }
    if (identityPublicKey.present) {
      map['identity_public_key'] = Variable<Uint8List>(identityPublicKey.value);
    }
    if (circleDataKey.present) {
      map['circle_data_key'] = Variable<Uint8List>(circleDataKey.value);
    }
    if (phoneState.present) {
      map['phone_state'] = Variable<String>(phoneState.value);
    }
    if (waitingUntil.present) {
      map['waiting_until'] = Variable<DateTime>(waitingUntil.value);
    }
    if (lastBackupAt.present) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MyAccountCompanion(')
          ..write('accountId: $accountId, ')
          ..write('deviceId: $deviceId, ')
          ..write('username: $username, ')
          ..write('usernameChangedAt: $usernameChangedAt, ')
          ..write('displayName: $displayName, ')
          ..write('phone: $phone, ')
          ..write('openMessaging: $openMessaging, ')
          ..write('timeZone: $timeZone, ')
          ..write('theme: $theme, ')
          ..write('assistantEnabled: $assistantEnabled, ')
          ..write('identityPrivateKey: $identityPrivateKey, ')
          ..write('identityPublicKey: $identityPublicKey, ')
          ..write('circleDataKey: $circleDataKey, ')
          ..write('phoneState: $phoneState, ')
          ..write('waitingUntil: $waitingUntil, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CirclesTable extends Circles with TableInfo<$CirclesTable, CircleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CirclesTable(this.attachedDatabase, [this._alias]);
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
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colourMeta = const VerificationMeta('colour');
  @override
  late final GeneratedColumn<String> colour = GeneratedColumn<String>(
    'colour',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isMainMeta = const VerificationMeta('isMain');
  @override
  late final GeneratedColumn<bool> isMain = GeneratedColumn<bool>(
    'is_main',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_main" IN (0, 1))',
    ),
  );
  static const VerificationMeta _bioMeta = const VerificationMeta('bio');
  @override
  late final GeneratedColumn<String> bio = GeneratedColumn<String>(
    'bio',
    aliasedName,
    true,
    type: DriftSqlType.string,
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
  static const VerificationMeta _photoLocalPathMeta = const VerificationMeta(
    'photoLocalPath',
  );
  @override
  late final GeneratedColumn<String> photoLocalPath = GeneratedColumn<String>(
    'photo_local_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoPublicMeta = const VerificationMeta(
    'photoPublic',
  );
  @override
  late final GeneratedColumn<bool> photoPublic = GeneratedColumn<bool>(
    'photo_public',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("photo_public" IN (0, 1))',
    ),
  );
  static const VerificationMeta _showPhoneMeta = const VerificationMeta(
    'showPhone',
  );
  @override
  late final GeneratedColumn<bool> showPhone = GeneratedColumn<bool>(
    'show_phone',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_phone" IN (0, 1))',
    ),
  );
  static const VerificationMeta _showLastSeenMeta = const VerificationMeta(
    'showLastSeen',
  );
  @override
  late final GeneratedColumn<bool> showLastSeen = GeneratedColumn<bool>(
    'show_last_seen',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_last_seen" IN (0, 1))',
    ),
  );
  static const VerificationMeta _showTypingMeta = const VerificationMeta(
    'showTyping',
  );
  @override
  late final GeneratedColumn<bool> showTyping = GeneratedColumn<bool>(
    'show_typing',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_typing" IN (0, 1))',
    ),
  );
  static const VerificationMeta _showReadReceiptsMeta = const VerificationMeta(
    'showReadReceipts',
  );
  @override
  late final GeneratedColumn<bool> showReadReceipts = GeneratedColumn<bool>(
    'show_read_receipts',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_read_receipts" IN (0, 1))',
    ),
  );
  static const VerificationMeta _showHoldUntilMeta = const VerificationMeta(
    'showHoldUntil',
  );
  @override
  late final GeneratedColumn<bool> showHoldUntil = GeneratedColumn<bool>(
    'show_hold_until',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_hold_until" IN (0, 1))',
    ),
  );
  static const VerificationMeta _allowVoiceMeta = const VerificationMeta(
    'allowVoice',
  );
  @override
  late final GeneratedColumn<bool> allowVoice = GeneratedColumn<bool>(
    'allow_voice',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("allow_voice" IN (0, 1))',
    ),
  );
  static const VerificationMeta _allowImageMeta = const VerificationMeta(
    'allowImage',
  );
  @override
  late final GeneratedColumn<bool> allowImage = GeneratedColumn<bool>(
    'allow_image',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("allow_image" IN (0, 1))',
    ),
  );
  static const VerificationMeta _allowFileMeta = const VerificationMeta(
    'allowFile',
  );
  @override
  late final GeneratedColumn<bool> allowFile = GeneratedColumn<bool>(
    'allow_file',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("allow_file" IN (0, 1))',
    ),
  );
  static const VerificationMeta _autoDownloadImagesMeta =
      const VerificationMeta('autoDownloadImages');
  @override
  late final GeneratedColumn<bool> autoDownloadImages = GeneratedColumn<bool>(
    'auto_download_images',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_download_images" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _autoDownloadFilesMeta = const VerificationMeta(
    'autoDownloadFiles',
  );
  @override
  late final GeneratedColumn<bool> autoDownloadFiles = GeneratedColumn<bool>(
    'auto_download_files',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_download_files" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _overrideModeMeta = const VerificationMeta(
    'overrideMode',
  );
  @override
  late final GeneratedColumn<String> overrideMode = GeneratedColumn<String>(
    'override_mode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _overrideEndsAtMeta = const VerificationMeta(
    'overrideEndsAt',
  );
  @override
  late final GeneratedColumn<DateTime> overrideEndsAt =
      GeneratedColumn<DateTime>(
        'override_ends_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nextChangeAtMeta = const VerificationMeta(
    'nextChangeAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextChangeAt = GeneratedColumn<DateTime>(
    'next_change_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    colour,
    icon,
    sortOrder,
    isMain,
    bio,
    photoPath,
    photoLocalPath,
    photoPublic,
    showPhone,
    showLastSeen,
    showTyping,
    showReadReceipts,
    showHoldUntil,
    allowVoice,
    allowImage,
    allowFile,
    autoDownloadImages,
    autoDownloadFiles,
    mode,
    overrideMode,
    overrideEndsAt,
    nextChangeAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'circles';
  @override
  VerificationContext validateIntegrity(
    Insertable<CircleRow> instance, {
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
    if (data.containsKey('colour')) {
      context.handle(
        _colourMeta,
        colour.isAcceptableOrUnknown(data['colour']!, _colourMeta),
      );
    } else if (isInserting) {
      context.missing(_colourMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('is_main')) {
      context.handle(
        _isMainMeta,
        isMain.isAcceptableOrUnknown(data['is_main']!, _isMainMeta),
      );
    } else if (isInserting) {
      context.missing(_isMainMeta);
    }
    if (data.containsKey('bio')) {
      context.handle(
        _bioMeta,
        bio.isAcceptableOrUnknown(data['bio']!, _bioMeta),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('photo_local_path')) {
      context.handle(
        _photoLocalPathMeta,
        photoLocalPath.isAcceptableOrUnknown(
          data['photo_local_path']!,
          _photoLocalPathMeta,
        ),
      );
    }
    if (data.containsKey('photo_public')) {
      context.handle(
        _photoPublicMeta,
        photoPublic.isAcceptableOrUnknown(
          data['photo_public']!,
          _photoPublicMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_photoPublicMeta);
    }
    if (data.containsKey('show_phone')) {
      context.handle(
        _showPhoneMeta,
        showPhone.isAcceptableOrUnknown(data['show_phone']!, _showPhoneMeta),
      );
    } else if (isInserting) {
      context.missing(_showPhoneMeta);
    }
    if (data.containsKey('show_last_seen')) {
      context.handle(
        _showLastSeenMeta,
        showLastSeen.isAcceptableOrUnknown(
          data['show_last_seen']!,
          _showLastSeenMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_showLastSeenMeta);
    }
    if (data.containsKey('show_typing')) {
      context.handle(
        _showTypingMeta,
        showTyping.isAcceptableOrUnknown(data['show_typing']!, _showTypingMeta),
      );
    } else if (isInserting) {
      context.missing(_showTypingMeta);
    }
    if (data.containsKey('show_read_receipts')) {
      context.handle(
        _showReadReceiptsMeta,
        showReadReceipts.isAcceptableOrUnknown(
          data['show_read_receipts']!,
          _showReadReceiptsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_showReadReceiptsMeta);
    }
    if (data.containsKey('show_hold_until')) {
      context.handle(
        _showHoldUntilMeta,
        showHoldUntil.isAcceptableOrUnknown(
          data['show_hold_until']!,
          _showHoldUntilMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_showHoldUntilMeta);
    }
    if (data.containsKey('allow_voice')) {
      context.handle(
        _allowVoiceMeta,
        allowVoice.isAcceptableOrUnknown(data['allow_voice']!, _allowVoiceMeta),
      );
    } else if (isInserting) {
      context.missing(_allowVoiceMeta);
    }
    if (data.containsKey('allow_image')) {
      context.handle(
        _allowImageMeta,
        allowImage.isAcceptableOrUnknown(data['allow_image']!, _allowImageMeta),
      );
    } else if (isInserting) {
      context.missing(_allowImageMeta);
    }
    if (data.containsKey('allow_file')) {
      context.handle(
        _allowFileMeta,
        allowFile.isAcceptableOrUnknown(data['allow_file']!, _allowFileMeta),
      );
    } else if (isInserting) {
      context.missing(_allowFileMeta);
    }
    if (data.containsKey('auto_download_images')) {
      context.handle(
        _autoDownloadImagesMeta,
        autoDownloadImages.isAcceptableOrUnknown(
          data['auto_download_images']!,
          _autoDownloadImagesMeta,
        ),
      );
    }
    if (data.containsKey('auto_download_files')) {
      context.handle(
        _autoDownloadFilesMeta,
        autoDownloadFiles.isAcceptableOrUnknown(
          data['auto_download_files']!,
          _autoDownloadFilesMeta,
        ),
      );
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('override_mode')) {
      context.handle(
        _overrideModeMeta,
        overrideMode.isAcceptableOrUnknown(
          data['override_mode']!,
          _overrideModeMeta,
        ),
      );
    }
    if (data.containsKey('override_ends_at')) {
      context.handle(
        _overrideEndsAtMeta,
        overrideEndsAt.isAcceptableOrUnknown(
          data['override_ends_at']!,
          _overrideEndsAtMeta,
        ),
      );
    }
    if (data.containsKey('next_change_at')) {
      context.handle(
        _nextChangeAtMeta,
        nextChangeAt.isAcceptableOrUnknown(
          data['next_change_at']!,
          _nextChangeAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CircleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CircleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      colour: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}colour'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      isMain: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_main'],
      )!,
      bio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bio'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      photoLocalPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_local_path'],
      ),
      photoPublic: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}photo_public'],
      )!,
      showPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_phone'],
      )!,
      showLastSeen: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_last_seen'],
      )!,
      showTyping: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_typing'],
      )!,
      showReadReceipts: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_read_receipts'],
      )!,
      showHoldUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_hold_until'],
      )!,
      allowVoice: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allow_voice'],
      )!,
      allowImage: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allow_image'],
      )!,
      allowFile: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allow_file'],
      )!,
      autoDownloadImages: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_download_images'],
      )!,
      autoDownloadFiles: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_download_files'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      overrideMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}override_mode'],
      ),
      overrideEndsAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}override_ends_at'],
      ),
      nextChangeAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_change_at'],
      ),
    );
  }

  @override
  $CirclesTable createAlias(String alias) {
    return $CirclesTable(attachedDatabase, alias);
  }
}

class CircleRow extends DataClass implements Insertable<CircleRow> {
  final String id;
  final String name;
  final String colour;
  final String icon;
  final int sortOrder;
  final bool isMain;
  final String? bio;
  final String? photoPath;
  final String? photoLocalPath;
  final bool photoPublic;
  final bool showPhone;
  final bool showLastSeen;
  final bool showTyping;
  final bool showReadReceipts;
  final bool showHoldUntil;
  final bool allowVoice;
  final bool allowImage;
  final bool allowFile;
  final bool autoDownloadImages;
  final bool autoDownloadFiles;
  final String mode;
  final String? overrideMode;
  final DateTime? overrideEndsAt;
  final DateTime? nextChangeAt;
  const CircleRow({
    required this.id,
    required this.name,
    required this.colour,
    required this.icon,
    required this.sortOrder,
    required this.isMain,
    this.bio,
    this.photoPath,
    this.photoLocalPath,
    required this.photoPublic,
    required this.showPhone,
    required this.showLastSeen,
    required this.showTyping,
    required this.showReadReceipts,
    required this.showHoldUntil,
    required this.allowVoice,
    required this.allowImage,
    required this.allowFile,
    required this.autoDownloadImages,
    required this.autoDownloadFiles,
    required this.mode,
    this.overrideMode,
    this.overrideEndsAt,
    this.nextChangeAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['colour'] = Variable<String>(colour);
    map['icon'] = Variable<String>(icon);
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_main'] = Variable<bool>(isMain);
    if (!nullToAbsent || bio != null) {
      map['bio'] = Variable<String>(bio);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    if (!nullToAbsent || photoLocalPath != null) {
      map['photo_local_path'] = Variable<String>(photoLocalPath);
    }
    map['photo_public'] = Variable<bool>(photoPublic);
    map['show_phone'] = Variable<bool>(showPhone);
    map['show_last_seen'] = Variable<bool>(showLastSeen);
    map['show_typing'] = Variable<bool>(showTyping);
    map['show_read_receipts'] = Variable<bool>(showReadReceipts);
    map['show_hold_until'] = Variable<bool>(showHoldUntil);
    map['allow_voice'] = Variable<bool>(allowVoice);
    map['allow_image'] = Variable<bool>(allowImage);
    map['allow_file'] = Variable<bool>(allowFile);
    map['auto_download_images'] = Variable<bool>(autoDownloadImages);
    map['auto_download_files'] = Variable<bool>(autoDownloadFiles);
    map['mode'] = Variable<String>(mode);
    if (!nullToAbsent || overrideMode != null) {
      map['override_mode'] = Variable<String>(overrideMode);
    }
    if (!nullToAbsent || overrideEndsAt != null) {
      map['override_ends_at'] = Variable<DateTime>(overrideEndsAt);
    }
    if (!nullToAbsent || nextChangeAt != null) {
      map['next_change_at'] = Variable<DateTime>(nextChangeAt);
    }
    return map;
  }

  CirclesCompanion toCompanion(bool nullToAbsent) {
    return CirclesCompanion(
      id: Value(id),
      name: Value(name),
      colour: Value(colour),
      icon: Value(icon),
      sortOrder: Value(sortOrder),
      isMain: Value(isMain),
      bio: bio == null && nullToAbsent ? const Value.absent() : Value(bio),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      photoLocalPath: photoLocalPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoLocalPath),
      photoPublic: Value(photoPublic),
      showPhone: Value(showPhone),
      showLastSeen: Value(showLastSeen),
      showTyping: Value(showTyping),
      showReadReceipts: Value(showReadReceipts),
      showHoldUntil: Value(showHoldUntil),
      allowVoice: Value(allowVoice),
      allowImage: Value(allowImage),
      allowFile: Value(allowFile),
      autoDownloadImages: Value(autoDownloadImages),
      autoDownloadFiles: Value(autoDownloadFiles),
      mode: Value(mode),
      overrideMode: overrideMode == null && nullToAbsent
          ? const Value.absent()
          : Value(overrideMode),
      overrideEndsAt: overrideEndsAt == null && nullToAbsent
          ? const Value.absent()
          : Value(overrideEndsAt),
      nextChangeAt: nextChangeAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextChangeAt),
    );
  }

  factory CircleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CircleRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      colour: serializer.fromJson<String>(json['colour']),
      icon: serializer.fromJson<String>(json['icon']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isMain: serializer.fromJson<bool>(json['isMain']),
      bio: serializer.fromJson<String?>(json['bio']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      photoLocalPath: serializer.fromJson<String?>(json['photoLocalPath']),
      photoPublic: serializer.fromJson<bool>(json['photoPublic']),
      showPhone: serializer.fromJson<bool>(json['showPhone']),
      showLastSeen: serializer.fromJson<bool>(json['showLastSeen']),
      showTyping: serializer.fromJson<bool>(json['showTyping']),
      showReadReceipts: serializer.fromJson<bool>(json['showReadReceipts']),
      showHoldUntil: serializer.fromJson<bool>(json['showHoldUntil']),
      allowVoice: serializer.fromJson<bool>(json['allowVoice']),
      allowImage: serializer.fromJson<bool>(json['allowImage']),
      allowFile: serializer.fromJson<bool>(json['allowFile']),
      autoDownloadImages: serializer.fromJson<bool>(json['autoDownloadImages']),
      autoDownloadFiles: serializer.fromJson<bool>(json['autoDownloadFiles']),
      mode: serializer.fromJson<String>(json['mode']),
      overrideMode: serializer.fromJson<String?>(json['overrideMode']),
      overrideEndsAt: serializer.fromJson<DateTime?>(json['overrideEndsAt']),
      nextChangeAt: serializer.fromJson<DateTime?>(json['nextChangeAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'colour': serializer.toJson<String>(colour),
      'icon': serializer.toJson<String>(icon),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isMain': serializer.toJson<bool>(isMain),
      'bio': serializer.toJson<String?>(bio),
      'photoPath': serializer.toJson<String?>(photoPath),
      'photoLocalPath': serializer.toJson<String?>(photoLocalPath),
      'photoPublic': serializer.toJson<bool>(photoPublic),
      'showPhone': serializer.toJson<bool>(showPhone),
      'showLastSeen': serializer.toJson<bool>(showLastSeen),
      'showTyping': serializer.toJson<bool>(showTyping),
      'showReadReceipts': serializer.toJson<bool>(showReadReceipts),
      'showHoldUntil': serializer.toJson<bool>(showHoldUntil),
      'allowVoice': serializer.toJson<bool>(allowVoice),
      'allowImage': serializer.toJson<bool>(allowImage),
      'allowFile': serializer.toJson<bool>(allowFile),
      'autoDownloadImages': serializer.toJson<bool>(autoDownloadImages),
      'autoDownloadFiles': serializer.toJson<bool>(autoDownloadFiles),
      'mode': serializer.toJson<String>(mode),
      'overrideMode': serializer.toJson<String?>(overrideMode),
      'overrideEndsAt': serializer.toJson<DateTime?>(overrideEndsAt),
      'nextChangeAt': serializer.toJson<DateTime?>(nextChangeAt),
    };
  }

  CircleRow copyWith({
    String? id,
    String? name,
    String? colour,
    String? icon,
    int? sortOrder,
    bool? isMain,
    Value<String?> bio = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
    Value<String?> photoLocalPath = const Value.absent(),
    bool? photoPublic,
    bool? showPhone,
    bool? showLastSeen,
    bool? showTyping,
    bool? showReadReceipts,
    bool? showHoldUntil,
    bool? allowVoice,
    bool? allowImage,
    bool? allowFile,
    bool? autoDownloadImages,
    bool? autoDownloadFiles,
    String? mode,
    Value<String?> overrideMode = const Value.absent(),
    Value<DateTime?> overrideEndsAt = const Value.absent(),
    Value<DateTime?> nextChangeAt = const Value.absent(),
  }) => CircleRow(
    id: id ?? this.id,
    name: name ?? this.name,
    colour: colour ?? this.colour,
    icon: icon ?? this.icon,
    sortOrder: sortOrder ?? this.sortOrder,
    isMain: isMain ?? this.isMain,
    bio: bio.present ? bio.value : this.bio,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    photoLocalPath: photoLocalPath.present
        ? photoLocalPath.value
        : this.photoLocalPath,
    photoPublic: photoPublic ?? this.photoPublic,
    showPhone: showPhone ?? this.showPhone,
    showLastSeen: showLastSeen ?? this.showLastSeen,
    showTyping: showTyping ?? this.showTyping,
    showReadReceipts: showReadReceipts ?? this.showReadReceipts,
    showHoldUntil: showHoldUntil ?? this.showHoldUntil,
    allowVoice: allowVoice ?? this.allowVoice,
    allowImage: allowImage ?? this.allowImage,
    allowFile: allowFile ?? this.allowFile,
    autoDownloadImages: autoDownloadImages ?? this.autoDownloadImages,
    autoDownloadFiles: autoDownloadFiles ?? this.autoDownloadFiles,
    mode: mode ?? this.mode,
    overrideMode: overrideMode.present ? overrideMode.value : this.overrideMode,
    overrideEndsAt: overrideEndsAt.present
        ? overrideEndsAt.value
        : this.overrideEndsAt,
    nextChangeAt: nextChangeAt.present ? nextChangeAt.value : this.nextChangeAt,
  );
  CircleRow copyWithCompanion(CirclesCompanion data) {
    return CircleRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      colour: data.colour.present ? data.colour.value : this.colour,
      icon: data.icon.present ? data.icon.value : this.icon,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isMain: data.isMain.present ? data.isMain.value : this.isMain,
      bio: data.bio.present ? data.bio.value : this.bio,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      photoLocalPath: data.photoLocalPath.present
          ? data.photoLocalPath.value
          : this.photoLocalPath,
      photoPublic: data.photoPublic.present
          ? data.photoPublic.value
          : this.photoPublic,
      showPhone: data.showPhone.present ? data.showPhone.value : this.showPhone,
      showLastSeen: data.showLastSeen.present
          ? data.showLastSeen.value
          : this.showLastSeen,
      showTyping: data.showTyping.present
          ? data.showTyping.value
          : this.showTyping,
      showReadReceipts: data.showReadReceipts.present
          ? data.showReadReceipts.value
          : this.showReadReceipts,
      showHoldUntil: data.showHoldUntil.present
          ? data.showHoldUntil.value
          : this.showHoldUntil,
      allowVoice: data.allowVoice.present
          ? data.allowVoice.value
          : this.allowVoice,
      allowImage: data.allowImage.present
          ? data.allowImage.value
          : this.allowImage,
      allowFile: data.allowFile.present ? data.allowFile.value : this.allowFile,
      autoDownloadImages: data.autoDownloadImages.present
          ? data.autoDownloadImages.value
          : this.autoDownloadImages,
      autoDownloadFiles: data.autoDownloadFiles.present
          ? data.autoDownloadFiles.value
          : this.autoDownloadFiles,
      mode: data.mode.present ? data.mode.value : this.mode,
      overrideMode: data.overrideMode.present
          ? data.overrideMode.value
          : this.overrideMode,
      overrideEndsAt: data.overrideEndsAt.present
          ? data.overrideEndsAt.value
          : this.overrideEndsAt,
      nextChangeAt: data.nextChangeAt.present
          ? data.nextChangeAt.value
          : this.nextChangeAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CircleRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colour: $colour, ')
          ..write('icon: $icon, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isMain: $isMain, ')
          ..write('bio: $bio, ')
          ..write('photoPath: $photoPath, ')
          ..write('photoLocalPath: $photoLocalPath, ')
          ..write('photoPublic: $photoPublic, ')
          ..write('showPhone: $showPhone, ')
          ..write('showLastSeen: $showLastSeen, ')
          ..write('showTyping: $showTyping, ')
          ..write('showReadReceipts: $showReadReceipts, ')
          ..write('showHoldUntil: $showHoldUntil, ')
          ..write('allowVoice: $allowVoice, ')
          ..write('allowImage: $allowImage, ')
          ..write('allowFile: $allowFile, ')
          ..write('autoDownloadImages: $autoDownloadImages, ')
          ..write('autoDownloadFiles: $autoDownloadFiles, ')
          ..write('mode: $mode, ')
          ..write('overrideMode: $overrideMode, ')
          ..write('overrideEndsAt: $overrideEndsAt, ')
          ..write('nextChangeAt: $nextChangeAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    colour,
    icon,
    sortOrder,
    isMain,
    bio,
    photoPath,
    photoLocalPath,
    photoPublic,
    showPhone,
    showLastSeen,
    showTyping,
    showReadReceipts,
    showHoldUntil,
    allowVoice,
    allowImage,
    allowFile,
    autoDownloadImages,
    autoDownloadFiles,
    mode,
    overrideMode,
    overrideEndsAt,
    nextChangeAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CircleRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.colour == this.colour &&
          other.icon == this.icon &&
          other.sortOrder == this.sortOrder &&
          other.isMain == this.isMain &&
          other.bio == this.bio &&
          other.photoPath == this.photoPath &&
          other.photoLocalPath == this.photoLocalPath &&
          other.photoPublic == this.photoPublic &&
          other.showPhone == this.showPhone &&
          other.showLastSeen == this.showLastSeen &&
          other.showTyping == this.showTyping &&
          other.showReadReceipts == this.showReadReceipts &&
          other.showHoldUntil == this.showHoldUntil &&
          other.allowVoice == this.allowVoice &&
          other.allowImage == this.allowImage &&
          other.allowFile == this.allowFile &&
          other.autoDownloadImages == this.autoDownloadImages &&
          other.autoDownloadFiles == this.autoDownloadFiles &&
          other.mode == this.mode &&
          other.overrideMode == this.overrideMode &&
          other.overrideEndsAt == this.overrideEndsAt &&
          other.nextChangeAt == this.nextChangeAt);
}

class CirclesCompanion extends UpdateCompanion<CircleRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> colour;
  final Value<String> icon;
  final Value<int> sortOrder;
  final Value<bool> isMain;
  final Value<String?> bio;
  final Value<String?> photoPath;
  final Value<String?> photoLocalPath;
  final Value<bool> photoPublic;
  final Value<bool> showPhone;
  final Value<bool> showLastSeen;
  final Value<bool> showTyping;
  final Value<bool> showReadReceipts;
  final Value<bool> showHoldUntil;
  final Value<bool> allowVoice;
  final Value<bool> allowImage;
  final Value<bool> allowFile;
  final Value<bool> autoDownloadImages;
  final Value<bool> autoDownloadFiles;
  final Value<String> mode;
  final Value<String?> overrideMode;
  final Value<DateTime?> overrideEndsAt;
  final Value<DateTime?> nextChangeAt;
  final Value<int> rowid;
  const CirclesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.colour = const Value.absent(),
    this.icon = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isMain = const Value.absent(),
    this.bio = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.photoLocalPath = const Value.absent(),
    this.photoPublic = const Value.absent(),
    this.showPhone = const Value.absent(),
    this.showLastSeen = const Value.absent(),
    this.showTyping = const Value.absent(),
    this.showReadReceipts = const Value.absent(),
    this.showHoldUntil = const Value.absent(),
    this.allowVoice = const Value.absent(),
    this.allowImage = const Value.absent(),
    this.allowFile = const Value.absent(),
    this.autoDownloadImages = const Value.absent(),
    this.autoDownloadFiles = const Value.absent(),
    this.mode = const Value.absent(),
    this.overrideMode = const Value.absent(),
    this.overrideEndsAt = const Value.absent(),
    this.nextChangeAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CirclesCompanion.insert({
    required String id,
    required String name,
    required String colour,
    required String icon,
    required int sortOrder,
    required bool isMain,
    this.bio = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.photoLocalPath = const Value.absent(),
    required bool photoPublic,
    required bool showPhone,
    required bool showLastSeen,
    required bool showTyping,
    required bool showReadReceipts,
    required bool showHoldUntil,
    required bool allowVoice,
    required bool allowImage,
    required bool allowFile,
    this.autoDownloadImages = const Value.absent(),
    this.autoDownloadFiles = const Value.absent(),
    required String mode,
    this.overrideMode = const Value.absent(),
    this.overrideEndsAt = const Value.absent(),
    this.nextChangeAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       colour = Value(colour),
       icon = Value(icon),
       sortOrder = Value(sortOrder),
       isMain = Value(isMain),
       photoPublic = Value(photoPublic),
       showPhone = Value(showPhone),
       showLastSeen = Value(showLastSeen),
       showTyping = Value(showTyping),
       showReadReceipts = Value(showReadReceipts),
       showHoldUntil = Value(showHoldUntil),
       allowVoice = Value(allowVoice),
       allowImage = Value(allowImage),
       allowFile = Value(allowFile),
       mode = Value(mode);
  static Insertable<CircleRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? colour,
    Expression<String>? icon,
    Expression<int>? sortOrder,
    Expression<bool>? isMain,
    Expression<String>? bio,
    Expression<String>? photoPath,
    Expression<String>? photoLocalPath,
    Expression<bool>? photoPublic,
    Expression<bool>? showPhone,
    Expression<bool>? showLastSeen,
    Expression<bool>? showTyping,
    Expression<bool>? showReadReceipts,
    Expression<bool>? showHoldUntil,
    Expression<bool>? allowVoice,
    Expression<bool>? allowImage,
    Expression<bool>? allowFile,
    Expression<bool>? autoDownloadImages,
    Expression<bool>? autoDownloadFiles,
    Expression<String>? mode,
    Expression<String>? overrideMode,
    Expression<DateTime>? overrideEndsAt,
    Expression<DateTime>? nextChangeAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (colour != null) 'colour': colour,
      if (icon != null) 'icon': icon,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isMain != null) 'is_main': isMain,
      if (bio != null) 'bio': bio,
      if (photoPath != null) 'photo_path': photoPath,
      if (photoLocalPath != null) 'photo_local_path': photoLocalPath,
      if (photoPublic != null) 'photo_public': photoPublic,
      if (showPhone != null) 'show_phone': showPhone,
      if (showLastSeen != null) 'show_last_seen': showLastSeen,
      if (showTyping != null) 'show_typing': showTyping,
      if (showReadReceipts != null) 'show_read_receipts': showReadReceipts,
      if (showHoldUntil != null) 'show_hold_until': showHoldUntil,
      if (allowVoice != null) 'allow_voice': allowVoice,
      if (allowImage != null) 'allow_image': allowImage,
      if (allowFile != null) 'allow_file': allowFile,
      if (autoDownloadImages != null)
        'auto_download_images': autoDownloadImages,
      if (autoDownloadFiles != null) 'auto_download_files': autoDownloadFiles,
      if (mode != null) 'mode': mode,
      if (overrideMode != null) 'override_mode': overrideMode,
      if (overrideEndsAt != null) 'override_ends_at': overrideEndsAt,
      if (nextChangeAt != null) 'next_change_at': nextChangeAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CirclesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? colour,
    Value<String>? icon,
    Value<int>? sortOrder,
    Value<bool>? isMain,
    Value<String?>? bio,
    Value<String?>? photoPath,
    Value<String?>? photoLocalPath,
    Value<bool>? photoPublic,
    Value<bool>? showPhone,
    Value<bool>? showLastSeen,
    Value<bool>? showTyping,
    Value<bool>? showReadReceipts,
    Value<bool>? showHoldUntil,
    Value<bool>? allowVoice,
    Value<bool>? allowImage,
    Value<bool>? allowFile,
    Value<bool>? autoDownloadImages,
    Value<bool>? autoDownloadFiles,
    Value<String>? mode,
    Value<String?>? overrideMode,
    Value<DateTime?>? overrideEndsAt,
    Value<DateTime?>? nextChangeAt,
    Value<int>? rowid,
  }) {
    return CirclesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      colour: colour ?? this.colour,
      icon: icon ?? this.icon,
      sortOrder: sortOrder ?? this.sortOrder,
      isMain: isMain ?? this.isMain,
      bio: bio ?? this.bio,
      photoPath: photoPath ?? this.photoPath,
      photoLocalPath: photoLocalPath ?? this.photoLocalPath,
      photoPublic: photoPublic ?? this.photoPublic,
      showPhone: showPhone ?? this.showPhone,
      showLastSeen: showLastSeen ?? this.showLastSeen,
      showTyping: showTyping ?? this.showTyping,
      showReadReceipts: showReadReceipts ?? this.showReadReceipts,
      showHoldUntil: showHoldUntil ?? this.showHoldUntil,
      allowVoice: allowVoice ?? this.allowVoice,
      allowImage: allowImage ?? this.allowImage,
      allowFile: allowFile ?? this.allowFile,
      autoDownloadImages: autoDownloadImages ?? this.autoDownloadImages,
      autoDownloadFiles: autoDownloadFiles ?? this.autoDownloadFiles,
      mode: mode ?? this.mode,
      overrideMode: overrideMode ?? this.overrideMode,
      overrideEndsAt: overrideEndsAt ?? this.overrideEndsAt,
      nextChangeAt: nextChangeAt ?? this.nextChangeAt,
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
    if (colour.present) {
      map['colour'] = Variable<String>(colour.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isMain.present) {
      map['is_main'] = Variable<bool>(isMain.value);
    }
    if (bio.present) {
      map['bio'] = Variable<String>(bio.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (photoLocalPath.present) {
      map['photo_local_path'] = Variable<String>(photoLocalPath.value);
    }
    if (photoPublic.present) {
      map['photo_public'] = Variable<bool>(photoPublic.value);
    }
    if (showPhone.present) {
      map['show_phone'] = Variable<bool>(showPhone.value);
    }
    if (showLastSeen.present) {
      map['show_last_seen'] = Variable<bool>(showLastSeen.value);
    }
    if (showTyping.present) {
      map['show_typing'] = Variable<bool>(showTyping.value);
    }
    if (showReadReceipts.present) {
      map['show_read_receipts'] = Variable<bool>(showReadReceipts.value);
    }
    if (showHoldUntil.present) {
      map['show_hold_until'] = Variable<bool>(showHoldUntil.value);
    }
    if (allowVoice.present) {
      map['allow_voice'] = Variable<bool>(allowVoice.value);
    }
    if (allowImage.present) {
      map['allow_image'] = Variable<bool>(allowImage.value);
    }
    if (allowFile.present) {
      map['allow_file'] = Variable<bool>(allowFile.value);
    }
    if (autoDownloadImages.present) {
      map['auto_download_images'] = Variable<bool>(autoDownloadImages.value);
    }
    if (autoDownloadFiles.present) {
      map['auto_download_files'] = Variable<bool>(autoDownloadFiles.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (overrideMode.present) {
      map['override_mode'] = Variable<String>(overrideMode.value);
    }
    if (overrideEndsAt.present) {
      map['override_ends_at'] = Variable<DateTime>(overrideEndsAt.value);
    }
    if (nextChangeAt.present) {
      map['next_change_at'] = Variable<DateTime>(nextChangeAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CirclesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colour: $colour, ')
          ..write('icon: $icon, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isMain: $isMain, ')
          ..write('bio: $bio, ')
          ..write('photoPath: $photoPath, ')
          ..write('photoLocalPath: $photoLocalPath, ')
          ..write('photoPublic: $photoPublic, ')
          ..write('showPhone: $showPhone, ')
          ..write('showLastSeen: $showLastSeen, ')
          ..write('showTyping: $showTyping, ')
          ..write('showReadReceipts: $showReadReceipts, ')
          ..write('showHoldUntil: $showHoldUntil, ')
          ..write('allowVoice: $allowVoice, ')
          ..write('allowImage: $allowImage, ')
          ..write('allowFile: $allowFile, ')
          ..write('autoDownloadImages: $autoDownloadImages, ')
          ..write('autoDownloadFiles: $autoDownloadFiles, ')
          ..write('mode: $mode, ')
          ..write('overrideMode: $overrideMode, ')
          ..write('overrideEndsAt: $overrideEndsAt, ')
          ..write('nextChangeAt: $nextChangeAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ModeSchedulesTable extends ModeSchedules
    with TableInfo<$ModeSchedulesTable, ModeScheduleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ModeSchedulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _circleIdMeta = const VerificationMeta(
    'circleId',
  );
  @override
  late final GeneratedColumn<String> circleId = GeneratedColumn<String>(
    'circle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES circles (id)',
    ),
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _daysMeta = const VerificationMeta('days');
  @override
  late final GeneratedColumn<int> days = GeneratedColumn<int>(
    'days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startsAtMeta = const VerificationMeta(
    'startsAt',
  );
  @override
  late final GeneratedColumn<String> startsAt = GeneratedColumn<String>(
    'starts_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endsAtMeta = const VerificationMeta('endsAt');
  @override
  late final GeneratedColumn<String> endsAt = GeneratedColumn<String>(
    'ends_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    circleId,
    mode,
    days,
    startsAt,
    endsAt,
    enabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mode_schedules';
  @override
  VerificationContext validateIntegrity(
    Insertable<ModeScheduleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('circle_id')) {
      context.handle(
        _circleIdMeta,
        circleId.isAcceptableOrUnknown(data['circle_id']!, _circleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_circleIdMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('days')) {
      context.handle(
        _daysMeta,
        days.isAcceptableOrUnknown(data['days']!, _daysMeta),
      );
    } else if (isInserting) {
      context.missing(_daysMeta);
    }
    if (data.containsKey('starts_at')) {
      context.handle(
        _startsAtMeta,
        startsAt.isAcceptableOrUnknown(data['starts_at']!, _startsAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startsAtMeta);
    }
    if (data.containsKey('ends_at')) {
      context.handle(
        _endsAtMeta,
        endsAt.isAcceptableOrUnknown(data['ends_at']!, _endsAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endsAtMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    } else if (isInserting) {
      context.missing(_enabledMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ModeScheduleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ModeScheduleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      circleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}circle_id'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      days: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days'],
      )!,
      startsAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}starts_at'],
      )!,
      endsAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ends_at'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
    );
  }

  @override
  $ModeSchedulesTable createAlias(String alias) {
    return $ModeSchedulesTable(attachedDatabase, alias);
  }
}

class ModeScheduleRow extends DataClass implements Insertable<ModeScheduleRow> {
  final String id;
  final String circleId;
  final String mode;
  final int days;

  /// Local clock time `HH:MM` in the account zone. SQLite has no TIME type.
  final String startsAt;

  /// Local clock time `HH:MM`. End earlier than start crosses midnight.
  final String endsAt;
  final bool enabled;
  const ModeScheduleRow({
    required this.id,
    required this.circleId,
    required this.mode,
    required this.days,
    required this.startsAt,
    required this.endsAt,
    required this.enabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['circle_id'] = Variable<String>(circleId);
    map['mode'] = Variable<String>(mode);
    map['days'] = Variable<int>(days);
    map['starts_at'] = Variable<String>(startsAt);
    map['ends_at'] = Variable<String>(endsAt);
    map['enabled'] = Variable<bool>(enabled);
    return map;
  }

  ModeSchedulesCompanion toCompanion(bool nullToAbsent) {
    return ModeSchedulesCompanion(
      id: Value(id),
      circleId: Value(circleId),
      mode: Value(mode),
      days: Value(days),
      startsAt: Value(startsAt),
      endsAt: Value(endsAt),
      enabled: Value(enabled),
    );
  }

  factory ModeScheduleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ModeScheduleRow(
      id: serializer.fromJson<String>(json['id']),
      circleId: serializer.fromJson<String>(json['circleId']),
      mode: serializer.fromJson<String>(json['mode']),
      days: serializer.fromJson<int>(json['days']),
      startsAt: serializer.fromJson<String>(json['startsAt']),
      endsAt: serializer.fromJson<String>(json['endsAt']),
      enabled: serializer.fromJson<bool>(json['enabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'circleId': serializer.toJson<String>(circleId),
      'mode': serializer.toJson<String>(mode),
      'days': serializer.toJson<int>(days),
      'startsAt': serializer.toJson<String>(startsAt),
      'endsAt': serializer.toJson<String>(endsAt),
      'enabled': serializer.toJson<bool>(enabled),
    };
  }

  ModeScheduleRow copyWith({
    String? id,
    String? circleId,
    String? mode,
    int? days,
    String? startsAt,
    String? endsAt,
    bool? enabled,
  }) => ModeScheduleRow(
    id: id ?? this.id,
    circleId: circleId ?? this.circleId,
    mode: mode ?? this.mode,
    days: days ?? this.days,
    startsAt: startsAt ?? this.startsAt,
    endsAt: endsAt ?? this.endsAt,
    enabled: enabled ?? this.enabled,
  );
  ModeScheduleRow copyWithCompanion(ModeSchedulesCompanion data) {
    return ModeScheduleRow(
      id: data.id.present ? data.id.value : this.id,
      circleId: data.circleId.present ? data.circleId.value : this.circleId,
      mode: data.mode.present ? data.mode.value : this.mode,
      days: data.days.present ? data.days.value : this.days,
      startsAt: data.startsAt.present ? data.startsAt.value : this.startsAt,
      endsAt: data.endsAt.present ? data.endsAt.value : this.endsAt,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ModeScheduleRow(')
          ..write('id: $id, ')
          ..write('circleId: $circleId, ')
          ..write('mode: $mode, ')
          ..write('days: $days, ')
          ..write('startsAt: $startsAt, ')
          ..write('endsAt: $endsAt, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, circleId, mode, days, startsAt, endsAt, enabled);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ModeScheduleRow &&
          other.id == this.id &&
          other.circleId == this.circleId &&
          other.mode == this.mode &&
          other.days == this.days &&
          other.startsAt == this.startsAt &&
          other.endsAt == this.endsAt &&
          other.enabled == this.enabled);
}

class ModeSchedulesCompanion extends UpdateCompanion<ModeScheduleRow> {
  final Value<String> id;
  final Value<String> circleId;
  final Value<String> mode;
  final Value<int> days;
  final Value<String> startsAt;
  final Value<String> endsAt;
  final Value<bool> enabled;
  final Value<int> rowid;
  const ModeSchedulesCompanion({
    this.id = const Value.absent(),
    this.circleId = const Value.absent(),
    this.mode = const Value.absent(),
    this.days = const Value.absent(),
    this.startsAt = const Value.absent(),
    this.endsAt = const Value.absent(),
    this.enabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ModeSchedulesCompanion.insert({
    required String id,
    required String circleId,
    required String mode,
    required int days,
    required String startsAt,
    required String endsAt,
    required bool enabled,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       circleId = Value(circleId),
       mode = Value(mode),
       days = Value(days),
       startsAt = Value(startsAt),
       endsAt = Value(endsAt),
       enabled = Value(enabled);
  static Insertable<ModeScheduleRow> custom({
    Expression<String>? id,
    Expression<String>? circleId,
    Expression<String>? mode,
    Expression<int>? days,
    Expression<String>? startsAt,
    Expression<String>? endsAt,
    Expression<bool>? enabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (circleId != null) 'circle_id': circleId,
      if (mode != null) 'mode': mode,
      if (days != null) 'days': days,
      if (startsAt != null) 'starts_at': startsAt,
      if (endsAt != null) 'ends_at': endsAt,
      if (enabled != null) 'enabled': enabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ModeSchedulesCompanion copyWith({
    Value<String>? id,
    Value<String>? circleId,
    Value<String>? mode,
    Value<int>? days,
    Value<String>? startsAt,
    Value<String>? endsAt,
    Value<bool>? enabled,
    Value<int>? rowid,
  }) {
    return ModeSchedulesCompanion(
      id: id ?? this.id,
      circleId: circleId ?? this.circleId,
      mode: mode ?? this.mode,
      days: days ?? this.days,
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
      enabled: enabled ?? this.enabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (circleId.present) {
      map['circle_id'] = Variable<String>(circleId.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (days.present) {
      map['days'] = Variable<int>(days.value);
    }
    if (startsAt.present) {
      map['starts_at'] = Variable<String>(startsAt.value);
    }
    if (endsAt.present) {
      map['ends_at'] = Variable<String>(endsAt.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ModeSchedulesCompanion(')
          ..write('id: $id, ')
          ..write('circleId: $circleId, ')
          ..write('mode: $mode, ')
          ..write('days: $days, ')
          ..write('startsAt: $startsAt, ')
          ..write('endsAt: $endsAt, ')
          ..write('enabled: $enabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CatchUpTimesTable extends CatchUpTimes
    with TableInfo<$CatchUpTimesTable, CatchUpTimeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatchUpTimesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _circleIdMeta = const VerificationMeta(
    'circleId',
  );
  @override
  late final GeneratedColumn<String> circleId = GeneratedColumn<String>(
    'circle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES circles (id)',
    ),
  );
  static const VerificationMeta _daysMeta = const VerificationMeta('days');
  @override
  late final GeneratedColumn<int> days = GeneratedColumn<int>(
    'days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _releaseAtMeta = const VerificationMeta(
    'releaseAt',
  );
  @override
  late final GeneratedColumn<String> releaseAt = GeneratedColumn<String>(
    'release_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, circleId, days, releaseAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catch_up_times';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatchUpTimeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('circle_id')) {
      context.handle(
        _circleIdMeta,
        circleId.isAcceptableOrUnknown(data['circle_id']!, _circleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_circleIdMeta);
    }
    if (data.containsKey('days')) {
      context.handle(
        _daysMeta,
        days.isAcceptableOrUnknown(data['days']!, _daysMeta),
      );
    } else if (isInserting) {
      context.missing(_daysMeta);
    }
    if (data.containsKey('release_at')) {
      context.handle(
        _releaseAtMeta,
        releaseAt.isAcceptableOrUnknown(data['release_at']!, _releaseAtMeta),
      );
    } else if (isInserting) {
      context.missing(_releaseAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CatchUpTimeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatchUpTimeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      circleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}circle_id'],
      )!,
      days: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days'],
      )!,
      releaseAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}release_at'],
      )!,
    );
  }

  @override
  $CatchUpTimesTable createAlias(String alias) {
    return $CatchUpTimesTable(attachedDatabase, alias);
  }
}

class CatchUpTimeRow extends DataClass implements Insertable<CatchUpTimeRow> {
  final String id;
  final String circleId;
  final int days;

  /// Local clock time `HH:MM` in the account zone. SQLite has no TIME type.
  final String releaseAt;
  const CatchUpTimeRow({
    required this.id,
    required this.circleId,
    required this.days,
    required this.releaseAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['circle_id'] = Variable<String>(circleId);
    map['days'] = Variable<int>(days);
    map['release_at'] = Variable<String>(releaseAt);
    return map;
  }

  CatchUpTimesCompanion toCompanion(bool nullToAbsent) {
    return CatchUpTimesCompanion(
      id: Value(id),
      circleId: Value(circleId),
      days: Value(days),
      releaseAt: Value(releaseAt),
    );
  }

  factory CatchUpTimeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatchUpTimeRow(
      id: serializer.fromJson<String>(json['id']),
      circleId: serializer.fromJson<String>(json['circleId']),
      days: serializer.fromJson<int>(json['days']),
      releaseAt: serializer.fromJson<String>(json['releaseAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'circleId': serializer.toJson<String>(circleId),
      'days': serializer.toJson<int>(days),
      'releaseAt': serializer.toJson<String>(releaseAt),
    };
  }

  CatchUpTimeRow copyWith({
    String? id,
    String? circleId,
    int? days,
    String? releaseAt,
  }) => CatchUpTimeRow(
    id: id ?? this.id,
    circleId: circleId ?? this.circleId,
    days: days ?? this.days,
    releaseAt: releaseAt ?? this.releaseAt,
  );
  CatchUpTimeRow copyWithCompanion(CatchUpTimesCompanion data) {
    return CatchUpTimeRow(
      id: data.id.present ? data.id.value : this.id,
      circleId: data.circleId.present ? data.circleId.value : this.circleId,
      days: data.days.present ? data.days.value : this.days,
      releaseAt: data.releaseAt.present ? data.releaseAt.value : this.releaseAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatchUpTimeRow(')
          ..write('id: $id, ')
          ..write('circleId: $circleId, ')
          ..write('days: $days, ')
          ..write('releaseAt: $releaseAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, circleId, days, releaseAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatchUpTimeRow &&
          other.id == this.id &&
          other.circleId == this.circleId &&
          other.days == this.days &&
          other.releaseAt == this.releaseAt);
}

class CatchUpTimesCompanion extends UpdateCompanion<CatchUpTimeRow> {
  final Value<String> id;
  final Value<String> circleId;
  final Value<int> days;
  final Value<String> releaseAt;
  final Value<int> rowid;
  const CatchUpTimesCompanion({
    this.id = const Value.absent(),
    this.circleId = const Value.absent(),
    this.days = const Value.absent(),
    this.releaseAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CatchUpTimesCompanion.insert({
    required String id,
    required String circleId,
    required int days,
    required String releaseAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       circleId = Value(circleId),
       days = Value(days),
       releaseAt = Value(releaseAt);
  static Insertable<CatchUpTimeRow> custom({
    Expression<String>? id,
    Expression<String>? circleId,
    Expression<int>? days,
    Expression<String>? releaseAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (circleId != null) 'circle_id': circleId,
      if (days != null) 'days': days,
      if (releaseAt != null) 'release_at': releaseAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CatchUpTimesCompanion copyWith({
    Value<String>? id,
    Value<String>? circleId,
    Value<int>? days,
    Value<String>? releaseAt,
    Value<int>? rowid,
  }) {
    return CatchUpTimesCompanion(
      id: id ?? this.id,
      circleId: circleId ?? this.circleId,
      days: days ?? this.days,
      releaseAt: releaseAt ?? this.releaseAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (circleId.present) {
      map['circle_id'] = Variable<String>(circleId.value);
    }
    if (days.present) {
      map['days'] = Variable<int>(days.value);
    }
    if (releaseAt.present) {
      map['release_at'] = Variable<String>(releaseAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatchUpTimesCompanion(')
          ..write('id: $id, ')
          ..write('circleId: $circleId, ')
          ..write('days: $days, ')
          ..write('releaseAt: $releaseAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProfilesTable extends Profiles
    with TableInfo<$ProfilesTable, ProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileKeyMeta = const VerificationMeta(
    'profileKey',
  );
  @override
  late final GeneratedColumn<String> profileKey = GeneratedColumn<String>(
    'profile_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bioMeta = const VerificationMeta('bio');
  @override
  late final GeneratedColumn<String> bio = GeneratedColumn<String>(
    'bio',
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
  static const VerificationMeta _lastSeenAtMeta = const VerificationMeta(
    'lastSeenAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSeenAt = GeneratedColumn<DateTime>(
    'last_seen_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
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
  static const VerificationMeta _photoLocalPathMeta = const VerificationMeta(
    'photoLocalPath',
  );
  @override
  late final GeneratedColumn<String> photoLocalPath = GeneratedColumn<String>(
    'photo_local_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fetchedAtMeta = const VerificationMeta(
    'fetchedAt',
  );
  @override
  late final GeneratedColumn<DateTime> fetchedAt = GeneratedColumn<DateTime>(
    'fetched_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    profileKey,
    username,
    displayName,
    bio,
    phone,
    lastSeenAt,
    photoPath,
    photoLocalPath,
    fetchedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_key')) {
      context.handle(
        _profileKeyMeta,
        profileKey.isAcceptableOrUnknown(data['profile_key']!, _profileKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_profileKeyMeta);
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    }
    if (data.containsKey('bio')) {
      context.handle(
        _bioMeta,
        bio.isAcceptableOrUnknown(data['bio']!, _bioMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('last_seen_at')) {
      context.handle(
        _lastSeenAtMeta,
        lastSeenAt.isAcceptableOrUnknown(
          data['last_seen_at']!,
          _lastSeenAtMeta,
        ),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('photo_local_path')) {
      context.handle(
        _photoLocalPathMeta,
        photoLocalPath.isAcceptableOrUnknown(
          data['photo_local_path']!,
          _photoLocalPathMeta,
        ),
      );
    }
    if (data.containsKey('fetched_at')) {
      context.handle(
        _fetchedAtMeta,
        fetchedAt.isAcceptableOrUnknown(data['fetched_at']!, _fetchedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_fetchedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileKey};
  @override
  ProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfileRow(
      profileKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_key'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      ),
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      ),
      bio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bio'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      lastSeenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_seen_at'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      photoLocalPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_local_path'],
      ),
      fetchedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fetched_at'],
      )!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }
}

class ProfileRow extends DataClass implements Insertable<ProfileRow> {
  final String profileKey;
  final String? username;
  final String? displayName;
  final String? bio;
  final String? phone;
  final DateTime? lastSeenAt;
  final String? photoPath;
  final String? photoLocalPath;
  final DateTime fetchedAt;
  const ProfileRow({
    required this.profileKey,
    this.username,
    this.displayName,
    this.bio,
    this.phone,
    this.lastSeenAt,
    this.photoPath,
    this.photoLocalPath,
    required this.fetchedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_key'] = Variable<String>(profileKey);
    if (!nullToAbsent || username != null) {
      map['username'] = Variable<String>(username);
    }
    if (!nullToAbsent || displayName != null) {
      map['display_name'] = Variable<String>(displayName);
    }
    if (!nullToAbsent || bio != null) {
      map['bio'] = Variable<String>(bio);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || lastSeenAt != null) {
      map['last_seen_at'] = Variable<DateTime>(lastSeenAt);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    if (!nullToAbsent || photoLocalPath != null) {
      map['photo_local_path'] = Variable<String>(photoLocalPath);
    }
    map['fetched_at'] = Variable<DateTime>(fetchedAt);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      profileKey: Value(profileKey),
      username: username == null && nullToAbsent
          ? const Value.absent()
          : Value(username),
      displayName: displayName == null && nullToAbsent
          ? const Value.absent()
          : Value(displayName),
      bio: bio == null && nullToAbsent ? const Value.absent() : Value(bio),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      lastSeenAt: lastSeenAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSeenAt),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      photoLocalPath: photoLocalPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoLocalPath),
      fetchedAt: Value(fetchedAt),
    );
  }

  factory ProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfileRow(
      profileKey: serializer.fromJson<String>(json['profileKey']),
      username: serializer.fromJson<String?>(json['username']),
      displayName: serializer.fromJson<String?>(json['displayName']),
      bio: serializer.fromJson<String?>(json['bio']),
      phone: serializer.fromJson<String?>(json['phone']),
      lastSeenAt: serializer.fromJson<DateTime?>(json['lastSeenAt']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      photoLocalPath: serializer.fromJson<String?>(json['photoLocalPath']),
      fetchedAt: serializer.fromJson<DateTime>(json['fetchedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileKey': serializer.toJson<String>(profileKey),
      'username': serializer.toJson<String?>(username),
      'displayName': serializer.toJson<String?>(displayName),
      'bio': serializer.toJson<String?>(bio),
      'phone': serializer.toJson<String?>(phone),
      'lastSeenAt': serializer.toJson<DateTime?>(lastSeenAt),
      'photoPath': serializer.toJson<String?>(photoPath),
      'photoLocalPath': serializer.toJson<String?>(photoLocalPath),
      'fetchedAt': serializer.toJson<DateTime>(fetchedAt),
    };
  }

  ProfileRow copyWith({
    String? profileKey,
    Value<String?> username = const Value.absent(),
    Value<String?> displayName = const Value.absent(),
    Value<String?> bio = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<DateTime?> lastSeenAt = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
    Value<String?> photoLocalPath = const Value.absent(),
    DateTime? fetchedAt,
  }) => ProfileRow(
    profileKey: profileKey ?? this.profileKey,
    username: username.present ? username.value : this.username,
    displayName: displayName.present ? displayName.value : this.displayName,
    bio: bio.present ? bio.value : this.bio,
    phone: phone.present ? phone.value : this.phone,
    lastSeenAt: lastSeenAt.present ? lastSeenAt.value : this.lastSeenAt,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    photoLocalPath: photoLocalPath.present
        ? photoLocalPath.value
        : this.photoLocalPath,
    fetchedAt: fetchedAt ?? this.fetchedAt,
  );
  ProfileRow copyWithCompanion(ProfilesCompanion data) {
    return ProfileRow(
      profileKey: data.profileKey.present
          ? data.profileKey.value
          : this.profileKey,
      username: data.username.present ? data.username.value : this.username,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      bio: data.bio.present ? data.bio.value : this.bio,
      phone: data.phone.present ? data.phone.value : this.phone,
      lastSeenAt: data.lastSeenAt.present
          ? data.lastSeenAt.value
          : this.lastSeenAt,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      photoLocalPath: data.photoLocalPath.present
          ? data.photoLocalPath.value
          : this.photoLocalPath,
      fetchedAt: data.fetchedAt.present ? data.fetchedAt.value : this.fetchedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfileRow(')
          ..write('profileKey: $profileKey, ')
          ..write('username: $username, ')
          ..write('displayName: $displayName, ')
          ..write('bio: $bio, ')
          ..write('phone: $phone, ')
          ..write('lastSeenAt: $lastSeenAt, ')
          ..write('photoPath: $photoPath, ')
          ..write('photoLocalPath: $photoLocalPath, ')
          ..write('fetchedAt: $fetchedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    profileKey,
    username,
    displayName,
    bio,
    phone,
    lastSeenAt,
    photoPath,
    photoLocalPath,
    fetchedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfileRow &&
          other.profileKey == this.profileKey &&
          other.username == this.username &&
          other.displayName == this.displayName &&
          other.bio == this.bio &&
          other.phone == this.phone &&
          other.lastSeenAt == this.lastSeenAt &&
          other.photoPath == this.photoPath &&
          other.photoLocalPath == this.photoLocalPath &&
          other.fetchedAt == this.fetchedAt);
}

class ProfilesCompanion extends UpdateCompanion<ProfileRow> {
  final Value<String> profileKey;
  final Value<String?> username;
  final Value<String?> displayName;
  final Value<String?> bio;
  final Value<String?> phone;
  final Value<DateTime?> lastSeenAt;
  final Value<String?> photoPath;
  final Value<String?> photoLocalPath;
  final Value<DateTime> fetchedAt;
  final Value<int> rowid;
  const ProfilesCompanion({
    this.profileKey = const Value.absent(),
    this.username = const Value.absent(),
    this.displayName = const Value.absent(),
    this.bio = const Value.absent(),
    this.phone = const Value.absent(),
    this.lastSeenAt = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.photoLocalPath = const Value.absent(),
    this.fetchedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilesCompanion.insert({
    required String profileKey,
    this.username = const Value.absent(),
    this.displayName = const Value.absent(),
    this.bio = const Value.absent(),
    this.phone = const Value.absent(),
    this.lastSeenAt = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.photoLocalPath = const Value.absent(),
    required DateTime fetchedAt,
    this.rowid = const Value.absent(),
  }) : profileKey = Value(profileKey),
       fetchedAt = Value(fetchedAt);
  static Insertable<ProfileRow> custom({
    Expression<String>? profileKey,
    Expression<String>? username,
    Expression<String>? displayName,
    Expression<String>? bio,
    Expression<String>? phone,
    Expression<DateTime>? lastSeenAt,
    Expression<String>? photoPath,
    Expression<String>? photoLocalPath,
    Expression<DateTime>? fetchedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileKey != null) 'profile_key': profileKey,
      if (username != null) 'username': username,
      if (displayName != null) 'display_name': displayName,
      if (bio != null) 'bio': bio,
      if (phone != null) 'phone': phone,
      if (lastSeenAt != null) 'last_seen_at': lastSeenAt,
      if (photoPath != null) 'photo_path': photoPath,
      if (photoLocalPath != null) 'photo_local_path': photoLocalPath,
      if (fetchedAt != null) 'fetched_at': fetchedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilesCompanion copyWith({
    Value<String>? profileKey,
    Value<String?>? username,
    Value<String?>? displayName,
    Value<String?>? bio,
    Value<String?>? phone,
    Value<DateTime?>? lastSeenAt,
    Value<String?>? photoPath,
    Value<String?>? photoLocalPath,
    Value<DateTime>? fetchedAt,
    Value<int>? rowid,
  }) {
    return ProfilesCompanion(
      profileKey: profileKey ?? this.profileKey,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      bio: bio ?? this.bio,
      phone: phone ?? this.phone,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      photoPath: photoPath ?? this.photoPath,
      photoLocalPath: photoLocalPath ?? this.photoLocalPath,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileKey.present) {
      map['profile_key'] = Variable<String>(profileKey.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (bio.present) {
      map['bio'] = Variable<String>(bio.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (lastSeenAt.present) {
      map['last_seen_at'] = Variable<DateTime>(lastSeenAt.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (photoLocalPath.present) {
      map['photo_local_path'] = Variable<String>(photoLocalPath.value);
    }
    if (fetchedAt.present) {
      map['fetched_at'] = Variable<DateTime>(fetchedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('profileKey: $profileKey, ')
          ..write('username: $username, ')
          ..write('displayName: $displayName, ')
          ..write('bio: $bio, ')
          ..write('phone: $phone, ')
          ..write('lastSeenAt: $lastSeenAt, ')
          ..write('photoPath: $photoPath, ')
          ..write('photoLocalPath: $photoLocalPath, ')
          ..write('fetchedAt: $fetchedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ContactsTable extends Contacts
    with TableInfo<$ContactsTable, ContactRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContactsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _circleIdMeta = const VerificationMeta(
    'circleId',
  );
  @override
  late final GeneratedColumn<String> circleId = GeneratedColumn<String>(
    'circle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES circles (id)',
    ),
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [accountId, circleId, addedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contacts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContactRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('circle_id')) {
      context.handle(
        _circleIdMeta,
        circleId.isAcceptableOrUnknown(data['circle_id']!, _circleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_circleIdMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accountId};
  @override
  ContactRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContactRow(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      circleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}circle_id'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $ContactsTable createAlias(String alias) {
    return $ContactsTable(attachedDatabase, alias);
  }
}

class ContactRow extends DataClass implements Insertable<ContactRow> {
  final String accountId;
  final String circleId;
  final DateTime addedAt;
  const ContactRow({
    required this.accountId,
    required this.circleId,
    required this.addedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<String>(accountId);
    map['circle_id'] = Variable<String>(circleId);
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  ContactsCompanion toCompanion(bool nullToAbsent) {
    return ContactsCompanion(
      accountId: Value(accountId),
      circleId: Value(circleId),
      addedAt: Value(addedAt),
    );
  }

  factory ContactRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContactRow(
      accountId: serializer.fromJson<String>(json['accountId']),
      circleId: serializer.fromJson<String>(json['circleId']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<String>(accountId),
      'circleId': serializer.toJson<String>(circleId),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  ContactRow copyWith({
    String? accountId,
    String? circleId,
    DateTime? addedAt,
  }) => ContactRow(
    accountId: accountId ?? this.accountId,
    circleId: circleId ?? this.circleId,
    addedAt: addedAt ?? this.addedAt,
  );
  ContactRow copyWithCompanion(ContactsCompanion data) {
    return ContactRow(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      circleId: data.circleId.present ? data.circleId.value : this.circleId,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContactRow(')
          ..write('accountId: $accountId, ')
          ..write('circleId: $circleId, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(accountId, circleId, addedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContactRow &&
          other.accountId == this.accountId &&
          other.circleId == this.circleId &&
          other.addedAt == this.addedAt);
}

class ContactsCompanion extends UpdateCompanion<ContactRow> {
  final Value<String> accountId;
  final Value<String> circleId;
  final Value<DateTime> addedAt;
  final Value<int> rowid;
  const ContactsCompanion({
    this.accountId = const Value.absent(),
    this.circleId = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContactsCompanion.insert({
    required String accountId,
    required String circleId,
    required DateTime addedAt,
    this.rowid = const Value.absent(),
  }) : accountId = Value(accountId),
       circleId = Value(circleId),
       addedAt = Value(addedAt);
  static Insertable<ContactRow> custom({
    Expression<String>? accountId,
    Expression<String>? circleId,
    Expression<DateTime>? addedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (circleId != null) 'circle_id': circleId,
      if (addedAt != null) 'added_at': addedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContactsCompanion copyWith({
    Value<String>? accountId,
    Value<String>? circleId,
    Value<DateTime>? addedAt,
    Value<int>? rowid,
  }) {
    return ContactsCompanion(
      accountId: accountId ?? this.accountId,
      circleId: circleId ?? this.circleId,
      addedAt: addedAt ?? this.addedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (circleId.present) {
      map['circle_id'] = Variable<String>(circleId.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContactsCompanion(')
          ..write('accountId: $accountId, ')
          ..write('circleId: $circleId, ')
          ..write('addedAt: $addedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PeerKeysTable extends PeerKeys
    with TableInfo<$PeerKeysTable, PeerKeyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PeerKeysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _identityPublicKeyMeta = const VerificationMeta(
    'identityPublicKey',
  );
  @override
  late final GeneratedColumn<Uint8List> identityPublicKey =
      GeneratedColumn<Uint8List>(
        'identity_public_key',
        aliasedName,
        false,
        type: DriftSqlType.blob,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _verifiedAtMeta = const VerificationMeta(
    'verifiedAt',
  );
  @override
  late final GeneratedColumn<DateTime> verifiedAt = GeneratedColumn<DateTime>(
    'verified_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<DateTime> changedAt = GeneratedColumn<DateTime>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    identityPublicKey,
    verifiedAt,
    changedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'peer_keys';
  @override
  VerificationContext validateIntegrity(
    Insertable<PeerKeyRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('identity_public_key')) {
      context.handle(
        _identityPublicKeyMeta,
        identityPublicKey.isAcceptableOrUnknown(
          data['identity_public_key']!,
          _identityPublicKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_identityPublicKeyMeta);
    }
    if (data.containsKey('verified_at')) {
      context.handle(
        _verifiedAtMeta,
        verifiedAt.isAcceptableOrUnknown(data['verified_at']!, _verifiedAtMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_changedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accountId};
  @override
  PeerKeyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PeerKeyRow(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      identityPublicKey: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}identity_public_key'],
      )!,
      verifiedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}verified_at'],
      ),
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}changed_at'],
      )!,
    );
  }

  @override
  $PeerKeysTable createAlias(String alias) {
    return $PeerKeysTable(attachedDatabase, alias);
  }
}

class PeerKeyRow extends DataClass implements Insertable<PeerKeyRow> {
  final String accountId;
  final Uint8List identityPublicKey;
  final DateTime? verifiedAt;
  final DateTime changedAt;
  const PeerKeyRow({
    required this.accountId,
    required this.identityPublicKey,
    this.verifiedAt,
    required this.changedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<String>(accountId);
    map['identity_public_key'] = Variable<Uint8List>(identityPublicKey);
    if (!nullToAbsent || verifiedAt != null) {
      map['verified_at'] = Variable<DateTime>(verifiedAt);
    }
    map['changed_at'] = Variable<DateTime>(changedAt);
    return map;
  }

  PeerKeysCompanion toCompanion(bool nullToAbsent) {
    return PeerKeysCompanion(
      accountId: Value(accountId),
      identityPublicKey: Value(identityPublicKey),
      verifiedAt: verifiedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(verifiedAt),
      changedAt: Value(changedAt),
    );
  }

  factory PeerKeyRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PeerKeyRow(
      accountId: serializer.fromJson<String>(json['accountId']),
      identityPublicKey: serializer.fromJson<Uint8List>(
        json['identityPublicKey'],
      ),
      verifiedAt: serializer.fromJson<DateTime?>(json['verifiedAt']),
      changedAt: serializer.fromJson<DateTime>(json['changedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<String>(accountId),
      'identityPublicKey': serializer.toJson<Uint8List>(identityPublicKey),
      'verifiedAt': serializer.toJson<DateTime?>(verifiedAt),
      'changedAt': serializer.toJson<DateTime>(changedAt),
    };
  }

  PeerKeyRow copyWith({
    String? accountId,
    Uint8List? identityPublicKey,
    Value<DateTime?> verifiedAt = const Value.absent(),
    DateTime? changedAt,
  }) => PeerKeyRow(
    accountId: accountId ?? this.accountId,
    identityPublicKey: identityPublicKey ?? this.identityPublicKey,
    verifiedAt: verifiedAt.present ? verifiedAt.value : this.verifiedAt,
    changedAt: changedAt ?? this.changedAt,
  );
  PeerKeyRow copyWithCompanion(PeerKeysCompanion data) {
    return PeerKeyRow(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      identityPublicKey: data.identityPublicKey.present
          ? data.identityPublicKey.value
          : this.identityPublicKey,
      verifiedAt: data.verifiedAt.present
          ? data.verifiedAt.value
          : this.verifiedAt,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PeerKeyRow(')
          ..write('accountId: $accountId, ')
          ..write('identityPublicKey: $identityPublicKey, ')
          ..write('verifiedAt: $verifiedAt, ')
          ..write('changedAt: $changedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    $driftBlobEquality.hash(identityPublicKey),
    verifiedAt,
    changedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PeerKeyRow &&
          other.accountId == this.accountId &&
          $driftBlobEquality.equals(
            other.identityPublicKey,
            this.identityPublicKey,
          ) &&
          other.verifiedAt == this.verifiedAt &&
          other.changedAt == this.changedAt);
}

class PeerKeysCompanion extends UpdateCompanion<PeerKeyRow> {
  final Value<String> accountId;
  final Value<Uint8List> identityPublicKey;
  final Value<DateTime?> verifiedAt;
  final Value<DateTime> changedAt;
  final Value<int> rowid;
  const PeerKeysCompanion({
    this.accountId = const Value.absent(),
    this.identityPublicKey = const Value.absent(),
    this.verifiedAt = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PeerKeysCompanion.insert({
    required String accountId,
    required Uint8List identityPublicKey,
    this.verifiedAt = const Value.absent(),
    required DateTime changedAt,
    this.rowid = const Value.absent(),
  }) : accountId = Value(accountId),
       identityPublicKey = Value(identityPublicKey),
       changedAt = Value(changedAt);
  static Insertable<PeerKeyRow> custom({
    Expression<String>? accountId,
    Expression<Uint8List>? identityPublicKey,
    Expression<DateTime>? verifiedAt,
    Expression<DateTime>? changedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (identityPublicKey != null) 'identity_public_key': identityPublicKey,
      if (verifiedAt != null) 'verified_at': verifiedAt,
      if (changedAt != null) 'changed_at': changedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PeerKeysCompanion copyWith({
    Value<String>? accountId,
    Value<Uint8List>? identityPublicKey,
    Value<DateTime?>? verifiedAt,
    Value<DateTime>? changedAt,
    Value<int>? rowid,
  }) {
    return PeerKeysCompanion(
      accountId: accountId ?? this.accountId,
      identityPublicKey: identityPublicKey ?? this.identityPublicKey,
      verifiedAt: verifiedAt ?? this.verifiedAt,
      changedAt: changedAt ?? this.changedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (identityPublicKey.present) {
      map['identity_public_key'] = Variable<Uint8List>(identityPublicKey.value);
    }
    if (verifiedAt.present) {
      map['verified_at'] = Variable<DateTime>(verifiedAt.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<DateTime>(changedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PeerKeysCompanion(')
          ..write('accountId: $accountId, ')
          ..write('identityPublicKey: $identityPublicKey, ')
          ..write('verifiedAt: $verifiedAt, ')
          ..write('changedAt: $changedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RequestsTable extends Requests
    with TableInfo<$RequestsTable, RequestRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RequestsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _profileKeyMeta = const VerificationMeta(
    'profileKey',
  );
  @override
  late final GeneratedColumn<String> profileKey = GeneratedColumn<String>(
    'profile_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chatIdMeta = const VerificationMeta('chatId');
  @override
  late final GeneratedColumn<String> chatId = GeneratedColumn<String>(
    'chat_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _groupNameMeta = const VerificationMeta(
    'groupName',
  );
  @override
  late final GeneratedColumn<String> groupName = GeneratedColumn<String>(
    'group_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _groupPhotoPathMeta = const VerificationMeta(
    'groupPhotoPath',
  );
  @override
  late final GeneratedColumn<String> groupPhotoPath = GeneratedColumn<String>(
    'group_photo_path',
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
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    profileKey,
    chatId,
    groupName,
    groupPhotoPath,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'requests';
  @override
  VerificationContext validateIntegrity(
    Insertable<RequestRow> instance, {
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
    if (data.containsKey('profile_key')) {
      context.handle(
        _profileKeyMeta,
        profileKey.isAcceptableOrUnknown(data['profile_key']!, _profileKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_profileKeyMeta);
    }
    if (data.containsKey('chat_id')) {
      context.handle(
        _chatIdMeta,
        chatId.isAcceptableOrUnknown(data['chat_id']!, _chatIdMeta),
      );
    }
    if (data.containsKey('group_name')) {
      context.handle(
        _groupNameMeta,
        groupName.isAcceptableOrUnknown(data['group_name']!, _groupNameMeta),
      );
    }
    if (data.containsKey('group_photo_path')) {
      context.handle(
        _groupPhotoPathMeta,
        groupPhotoPath.isAcceptableOrUnknown(
          data['group_photo_path']!,
          _groupPhotoPathMeta,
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
  RequestRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RequestRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      profileKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_key'],
      )!,
      chatId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chat_id'],
      ),
      groupName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_name'],
      ),
      groupPhotoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_photo_path'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $RequestsTable createAlias(String alias) {
    return $RequestsTable(attachedDatabase, alias);
  }
}

class RequestRow extends DataClass implements Insertable<RequestRow> {
  final String id;
  final String kind;
  final String profileKey;
  final String? chatId;
  final String? groupName;
  final String? groupPhotoPath;
  final String status;
  final DateTime createdAt;
  const RequestRow({
    required this.id,
    required this.kind,
    required this.profileKey,
    this.chatId,
    this.groupName,
    this.groupPhotoPath,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    map['profile_key'] = Variable<String>(profileKey);
    if (!nullToAbsent || chatId != null) {
      map['chat_id'] = Variable<String>(chatId);
    }
    if (!nullToAbsent || groupName != null) {
      map['group_name'] = Variable<String>(groupName);
    }
    if (!nullToAbsent || groupPhotoPath != null) {
      map['group_photo_path'] = Variable<String>(groupPhotoPath);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RequestsCompanion toCompanion(bool nullToAbsent) {
    return RequestsCompanion(
      id: Value(id),
      kind: Value(kind),
      profileKey: Value(profileKey),
      chatId: chatId == null && nullToAbsent
          ? const Value.absent()
          : Value(chatId),
      groupName: groupName == null && nullToAbsent
          ? const Value.absent()
          : Value(groupName),
      groupPhotoPath: groupPhotoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(groupPhotoPath),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory RequestRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RequestRow(
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      profileKey: serializer.fromJson<String>(json['profileKey']),
      chatId: serializer.fromJson<String?>(json['chatId']),
      groupName: serializer.fromJson<String?>(json['groupName']),
      groupPhotoPath: serializer.fromJson<String?>(json['groupPhotoPath']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'profileKey': serializer.toJson<String>(profileKey),
      'chatId': serializer.toJson<String?>(chatId),
      'groupName': serializer.toJson<String?>(groupName),
      'groupPhotoPath': serializer.toJson<String?>(groupPhotoPath),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RequestRow copyWith({
    String? id,
    String? kind,
    String? profileKey,
    Value<String?> chatId = const Value.absent(),
    Value<String?> groupName = const Value.absent(),
    Value<String?> groupPhotoPath = const Value.absent(),
    String? status,
    DateTime? createdAt,
  }) => RequestRow(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    profileKey: profileKey ?? this.profileKey,
    chatId: chatId.present ? chatId.value : this.chatId,
    groupName: groupName.present ? groupName.value : this.groupName,
    groupPhotoPath: groupPhotoPath.present
        ? groupPhotoPath.value
        : this.groupPhotoPath,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  RequestRow copyWithCompanion(RequestsCompanion data) {
    return RequestRow(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      profileKey: data.profileKey.present
          ? data.profileKey.value
          : this.profileKey,
      chatId: data.chatId.present ? data.chatId.value : this.chatId,
      groupName: data.groupName.present ? data.groupName.value : this.groupName,
      groupPhotoPath: data.groupPhotoPath.present
          ? data.groupPhotoPath.value
          : this.groupPhotoPath,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RequestRow(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('profileKey: $profileKey, ')
          ..write('chatId: $chatId, ')
          ..write('groupName: $groupName, ')
          ..write('groupPhotoPath: $groupPhotoPath, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    profileKey,
    chatId,
    groupName,
    groupPhotoPath,
    status,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestRow &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.profileKey == this.profileKey &&
          other.chatId == this.chatId &&
          other.groupName == this.groupName &&
          other.groupPhotoPath == this.groupPhotoPath &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class RequestsCompanion extends UpdateCompanion<RequestRow> {
  final Value<String> id;
  final Value<String> kind;
  final Value<String> profileKey;
  final Value<String?> chatId;
  final Value<String?> groupName;
  final Value<String?> groupPhotoPath;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const RequestsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.profileKey = const Value.absent(),
    this.chatId = const Value.absent(),
    this.groupName = const Value.absent(),
    this.groupPhotoPath = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RequestsCompanion.insert({
    required String id,
    required String kind,
    required String profileKey,
    this.chatId = const Value.absent(),
    this.groupName = const Value.absent(),
    this.groupPhotoPath = const Value.absent(),
    required String status,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       profileKey = Value(profileKey),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<RequestRow> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? profileKey,
    Expression<String>? chatId,
    Expression<String>? groupName,
    Expression<String>? groupPhotoPath,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (profileKey != null) 'profile_key': profileKey,
      if (chatId != null) 'chat_id': chatId,
      if (groupName != null) 'group_name': groupName,
      if (groupPhotoPath != null) 'group_photo_path': groupPhotoPath,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RequestsCompanion copyWith({
    Value<String>? id,
    Value<String>? kind,
    Value<String>? profileKey,
    Value<String?>? chatId,
    Value<String?>? groupName,
    Value<String?>? groupPhotoPath,
    Value<String>? status,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return RequestsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      profileKey: profileKey ?? this.profileKey,
      chatId: chatId ?? this.chatId,
      groupName: groupName ?? this.groupName,
      groupPhotoPath: groupPhotoPath ?? this.groupPhotoPath,
      status: status ?? this.status,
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
    if (profileKey.present) {
      map['profile_key'] = Variable<String>(profileKey.value);
    }
    if (chatId.present) {
      map['chat_id'] = Variable<String>(chatId.value);
    }
    if (groupName.present) {
      map['group_name'] = Variable<String>(groupName.value);
    }
    if (groupPhotoPath.present) {
      map['group_photo_path'] = Variable<String>(groupPhotoPath.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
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
    return (StringBuffer('RequestsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('profileKey: $profileKey, ')
          ..write('chatId: $chatId, ')
          ..write('groupName: $groupName, ')
          ..write('groupPhotoPath: $groupPhotoPath, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BlocksTable extends Blocks with TableInfo<$BlocksTable, BlockRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BlocksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shownNameMeta = const VerificationMeta(
    'shownName',
  );
  @override
  late final GeneratedColumn<String> shownName = GeneratedColumn<String>(
    'shown_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromChatNameMeta = const VerificationMeta(
    'fromChatName',
  );
  @override
  late final GeneratedColumn<String> fromChatName = GeneratedColumn<String>(
    'from_chat_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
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
    shownName,
    fromChatName,
    username,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'blocks';
  @override
  VerificationContext validateIntegrity(
    Insertable<BlockRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('shown_name')) {
      context.handle(
        _shownNameMeta,
        shownName.isAcceptableOrUnknown(data['shown_name']!, _shownNameMeta),
      );
    } else if (isInserting) {
      context.missing(_shownNameMeta);
    }
    if (data.containsKey('from_chat_name')) {
      context.handle(
        _fromChatNameMeta,
        fromChatName.isAcceptableOrUnknown(
          data['from_chat_name']!,
          _fromChatNameMeta,
        ),
      );
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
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
  BlockRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BlockRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      shownName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shown_name'],
      )!,
      fromChatName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_chat_name'],
      ),
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BlocksTable createAlias(String alias) {
    return $BlocksTable(attachedDatabase, alias);
  }
}

class BlockRow extends DataClass implements Insertable<BlockRow> {
  final String id;
  final String shownName;
  final String? fromChatName;
  final String? username;
  final DateTime createdAt;
  const BlockRow({
    required this.id,
    required this.shownName,
    this.fromChatName,
    this.username,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['shown_name'] = Variable<String>(shownName);
    if (!nullToAbsent || fromChatName != null) {
      map['from_chat_name'] = Variable<String>(fromChatName);
    }
    if (!nullToAbsent || username != null) {
      map['username'] = Variable<String>(username);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BlocksCompanion toCompanion(bool nullToAbsent) {
    return BlocksCompanion(
      id: Value(id),
      shownName: Value(shownName),
      fromChatName: fromChatName == null && nullToAbsent
          ? const Value.absent()
          : Value(fromChatName),
      username: username == null && nullToAbsent
          ? const Value.absent()
          : Value(username),
      createdAt: Value(createdAt),
    );
  }

  factory BlockRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BlockRow(
      id: serializer.fromJson<String>(json['id']),
      shownName: serializer.fromJson<String>(json['shownName']),
      fromChatName: serializer.fromJson<String?>(json['fromChatName']),
      username: serializer.fromJson<String?>(json['username']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'shownName': serializer.toJson<String>(shownName),
      'fromChatName': serializer.toJson<String?>(fromChatName),
      'username': serializer.toJson<String?>(username),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  BlockRow copyWith({
    String? id,
    String? shownName,
    Value<String?> fromChatName = const Value.absent(),
    Value<String?> username = const Value.absent(),
    DateTime? createdAt,
  }) => BlockRow(
    id: id ?? this.id,
    shownName: shownName ?? this.shownName,
    fromChatName: fromChatName.present ? fromChatName.value : this.fromChatName,
    username: username.present ? username.value : this.username,
    createdAt: createdAt ?? this.createdAt,
  );
  BlockRow copyWithCompanion(BlocksCompanion data) {
    return BlockRow(
      id: data.id.present ? data.id.value : this.id,
      shownName: data.shownName.present ? data.shownName.value : this.shownName,
      fromChatName: data.fromChatName.present
          ? data.fromChatName.value
          : this.fromChatName,
      username: data.username.present ? data.username.value : this.username,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BlockRow(')
          ..write('id: $id, ')
          ..write('shownName: $shownName, ')
          ..write('fromChatName: $fromChatName, ')
          ..write('username: $username, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, shownName, fromChatName, username, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BlockRow &&
          other.id == this.id &&
          other.shownName == this.shownName &&
          other.fromChatName == this.fromChatName &&
          other.username == this.username &&
          other.createdAt == this.createdAt);
}

class BlocksCompanion extends UpdateCompanion<BlockRow> {
  final Value<String> id;
  final Value<String> shownName;
  final Value<String?> fromChatName;
  final Value<String?> username;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const BlocksCompanion({
    this.id = const Value.absent(),
    this.shownName = const Value.absent(),
    this.fromChatName = const Value.absent(),
    this.username = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BlocksCompanion.insert({
    required String id,
    required String shownName,
    this.fromChatName = const Value.absent(),
    this.username = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       shownName = Value(shownName),
       createdAt = Value(createdAt);
  static Insertable<BlockRow> custom({
    Expression<String>? id,
    Expression<String>? shownName,
    Expression<String>? fromChatName,
    Expression<String>? username,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (shownName != null) 'shown_name': shownName,
      if (fromChatName != null) 'from_chat_name': fromChatName,
      if (username != null) 'username': username,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BlocksCompanion copyWith({
    Value<String>? id,
    Value<String>? shownName,
    Value<String?>? fromChatName,
    Value<String?>? username,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return BlocksCompanion(
      id: id ?? this.id,
      shownName: shownName ?? this.shownName,
      fromChatName: fromChatName ?? this.fromChatName,
      username: username ?? this.username,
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
    if (shownName.present) {
      map['shown_name'] = Variable<String>(shownName.value);
    }
    if (fromChatName.present) {
      map['from_chat_name'] = Variable<String>(fromChatName.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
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
    return (StringBuffer('BlocksCompanion(')
          ..write('id: $id, ')
          ..write('shownName: $shownName, ')
          ..write('fromChatName: $fromChatName, ')
          ..write('username: $username, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MyAccountTable myAccount = $MyAccountTable(this);
  late final $CirclesTable circles = $CirclesTable(this);
  late final $ModeSchedulesTable modeSchedules = $ModeSchedulesTable(this);
  late final $CatchUpTimesTable catchUpTimes = $CatchUpTimesTable(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $ContactsTable contacts = $ContactsTable(this);
  late final $PeerKeysTable peerKeys = $PeerKeysTable(this);
  late final $RequestsTable requests = $RequestsTable(this);
  late final $BlocksTable blocks = $BlocksTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    myAccount,
    circles,
    modeSchedules,
    catchUpTimes,
    profiles,
    contacts,
    peerKeys,
    requests,
    blocks,
  ];
}

typedef $$MyAccountTableCreateCompanionBuilder = MyAccountCompanion Function({
  required String accountId,
  required String deviceId,
  required String username,
  Value<DateTime?> usernameChangedAt,
  required String displayName,
  Value<String?> phone,
  required bool openMessaging,
  required String timeZone,
  required String theme,
  required bool assistantEnabled,
  required Uint8List identityPrivateKey,
  required Uint8List identityPublicKey,
  required Uint8List circleDataKey,
  required String phoneState,
  Value<DateTime?> waitingUntil,
  Value<DateTime?> lastBackupAt,
  Value<int> rowid,
});
typedef $$MyAccountTableUpdateCompanionBuilder = MyAccountCompanion Function({
  Value<String> accountId,
  Value<String> deviceId,
  Value<String> username,
  Value<DateTime?> usernameChangedAt,
  Value<String> displayName,
  Value<String?> phone,
  Value<bool> openMessaging,
  Value<String> timeZone,
  Value<String> theme,
  Value<bool> assistantEnabled,
  Value<Uint8List> identityPrivateKey,
  Value<Uint8List> identityPublicKey,
  Value<Uint8List> circleDataKey,
  Value<String> phoneState,
  Value<DateTime?> waitingUntil,
  Value<DateTime?> lastBackupAt,
  Value<int> rowid,
});

class $$MyAccountTableFilterComposer
    extends Composer<_$AppDatabase, $MyAccountTable> {
  $$MyAccountTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get usernameChangedAt => $composableBuilder(
    column: $table.usernameChangedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get openMessaging => $composableBuilder(
    column: $table.openMessaging,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeZone => $composableBuilder(
    column: $table.timeZone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get assistantEnabled => $composableBuilder(
    column: $table.assistantEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get identityPrivateKey => $composableBuilder(
    column: $table.identityPrivateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get identityPublicKey => $composableBuilder(
    column: $table.identityPublicKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get circleDataKey => $composableBuilder(
    column: $table.circleDataKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneState => $composableBuilder(
    column: $table.phoneState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get waitingUntil => $composableBuilder(
    column: $table.waitingUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MyAccountTableOrderingComposer
    extends Composer<_$AppDatabase, $MyAccountTable> {
  $$MyAccountTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get usernameChangedAt => $composableBuilder(
    column: $table.usernameChangedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get openMessaging => $composableBuilder(
    column: $table.openMessaging,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeZone => $composableBuilder(
    column: $table.timeZone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get assistantEnabled => $composableBuilder(
    column: $table.assistantEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get identityPrivateKey => $composableBuilder(
    column: $table.identityPrivateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get identityPublicKey => $composableBuilder(
    column: $table.identityPublicKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get circleDataKey => $composableBuilder(
    column: $table.circleDataKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneState => $composableBuilder(
    column: $table.phoneState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get waitingUntil => $composableBuilder(
    column: $table.waitingUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MyAccountTableAnnotationComposer
    extends Composer<_$AppDatabase, $MyAccountTable> {
  $$MyAccountTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<DateTime> get usernameChangedAt => $composableBuilder(
    column: $table.usernameChangedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<bool> get openMessaging => $composableBuilder(
    column: $table.openMessaging,
    builder: (column) => column,
  );

  GeneratedColumn<String> get timeZone =>
      $composableBuilder(column: $table.timeZone, builder: (column) => column);

  GeneratedColumn<String> get theme =>
      $composableBuilder(column: $table.theme, builder: (column) => column);

  GeneratedColumn<bool> get assistantEnabled => $composableBuilder(
    column: $table.assistantEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<Uint8List> get identityPrivateKey => $composableBuilder(
    column: $table.identityPrivateKey,
    builder: (column) => column,
  );

  GeneratedColumn<Uint8List> get identityPublicKey => $composableBuilder(
    column: $table.identityPublicKey,
    builder: (column) => column,
  );

  GeneratedColumn<Uint8List> get circleDataKey => $composableBuilder(
    column: $table.circleDataKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phoneState => $composableBuilder(
    column: $table.phoneState,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get waitingUntil => $composableBuilder(
    column: $table.waitingUntil,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => column,
  );
}

class $$MyAccountTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MyAccountTable,
          MyAccountRow,
          $$MyAccountTableFilterComposer,
          $$MyAccountTableOrderingComposer,
          $$MyAccountTableAnnotationComposer,
          $$MyAccountTableCreateCompanionBuilder,
          $$MyAccountTableUpdateCompanionBuilder,
          (
            MyAccountRow,
            BaseReferences<_$AppDatabase, $MyAccountTable, MyAccountRow>,
          ),
          MyAccountRow,
          PrefetchHooks Function()
        > {
  $$MyAccountTableTableManager(_$AppDatabase db, $MyAccountTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MyAccountTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MyAccountTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MyAccountTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> accountId = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<DateTime?> usernameChangedAt = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<bool> openMessaging = const Value.absent(),
                Value<String> timeZone = const Value.absent(),
                Value<String> theme = const Value.absent(),
                Value<bool> assistantEnabled = const Value.absent(),
                Value<Uint8List> identityPrivateKey = const Value.absent(),
                Value<Uint8List> identityPublicKey = const Value.absent(),
                Value<Uint8List> circleDataKey = const Value.absent(),
                Value<String> phoneState = const Value.absent(),
                Value<DateTime?> waitingUntil = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MyAccountCompanion(
                accountId: accountId,
                deviceId: deviceId,
                username: username,
                usernameChangedAt: usernameChangedAt,
                displayName: displayName,
                phone: phone,
                openMessaging: openMessaging,
                timeZone: timeZone,
                theme: theme,
                assistantEnabled: assistantEnabled,
                identityPrivateKey: identityPrivateKey,
                identityPublicKey: identityPublicKey,
                circleDataKey: circleDataKey,
                phoneState: phoneState,
                waitingUntil: waitingUntil,
                lastBackupAt: lastBackupAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountId,
                required String deviceId,
                required String username,
                Value<DateTime?> usernameChangedAt = const Value.absent(),
                required String displayName,
                Value<String?> phone = const Value.absent(),
                required bool openMessaging,
                required String timeZone,
                required String theme,
                required bool assistantEnabled,
                required Uint8List identityPrivateKey,
                required Uint8List identityPublicKey,
                required Uint8List circleDataKey,
                required String phoneState,
                Value<DateTime?> waitingUntil = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MyAccountCompanion.insert(
                accountId: accountId,
                deviceId: deviceId,
                username: username,
                usernameChangedAt: usernameChangedAt,
                displayName: displayName,
                phone: phone,
                openMessaging: openMessaging,
                timeZone: timeZone,
                theme: theme,
                assistantEnabled: assistantEnabled,
                identityPrivateKey: identityPrivateKey,
                identityPublicKey: identityPublicKey,
                circleDataKey: circleDataKey,
                phoneState: phoneState,
                waitingUntil: waitingUntil,
                lastBackupAt: lastBackupAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MyAccountTable, MyAccountRow>(table),
                  BaseReferences<_$AppDatabase, $MyAccountTable, MyAccountRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MyAccountTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MyAccountTable,
      MyAccountRow,
      $$MyAccountTableFilterComposer,
      $$MyAccountTableOrderingComposer,
      $$MyAccountTableAnnotationComposer,
      $$MyAccountTableCreateCompanionBuilder,
      $$MyAccountTableUpdateCompanionBuilder,
      (
        MyAccountRow,
        BaseReferences<_$AppDatabase, $MyAccountTable, MyAccountRow>,
      ),
      MyAccountRow,
      PrefetchHooks Function()
    >;
typedef $$CirclesTableCreateCompanionBuilder = CirclesCompanion Function({
  required String id,
  required String name,
  required String colour,
  required String icon,
  required int sortOrder,
  required bool isMain,
  Value<String?> bio,
  Value<String?> photoPath,
  Value<String?> photoLocalPath,
  required bool photoPublic,
  required bool showPhone,
  required bool showLastSeen,
  required bool showTyping,
  required bool showReadReceipts,
  required bool showHoldUntil,
  required bool allowVoice,
  required bool allowImage,
  required bool allowFile,
  Value<bool> autoDownloadImages,
  Value<bool> autoDownloadFiles,
  required String mode,
  Value<String?> overrideMode,
  Value<DateTime?> overrideEndsAt,
  Value<DateTime?> nextChangeAt,
  Value<int> rowid,
});
typedef $$CirclesTableUpdateCompanionBuilder = CirclesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> colour,
  Value<String> icon,
  Value<int> sortOrder,
  Value<bool> isMain,
  Value<String?> bio,
  Value<String?> photoPath,
  Value<String?> photoLocalPath,
  Value<bool> photoPublic,
  Value<bool> showPhone,
  Value<bool> showLastSeen,
  Value<bool> showTyping,
  Value<bool> showReadReceipts,
  Value<bool> showHoldUntil,
  Value<bool> allowVoice,
  Value<bool> allowImage,
  Value<bool> allowFile,
  Value<bool> autoDownloadImages,
  Value<bool> autoDownloadFiles,
  Value<String> mode,
  Value<String?> overrideMode,
  Value<DateTime?> overrideEndsAt,
  Value<DateTime?> nextChangeAt,
  Value<int> rowid,
});

final class $$CirclesTableReferences
    extends BaseReferences<_$AppDatabase, $CirclesTable, CircleRow> {
  $$CirclesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ModeSchedulesTable, List<ModeScheduleRow>>
  _modeSchedulesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.modeSchedules,
    aliasName: 'circles__id__mode_schedules__circle_id',
  );

  $$ModeSchedulesTableProcessedTableManager get modeSchedulesRefs {
    final manager = $$ModeSchedulesTableTableManager(
      $_db,
      $_db.modeSchedules,
    ).filter((f) => f.circleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_modeSchedulesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CatchUpTimesTable, List<CatchUpTimeRow>>
  _catchUpTimesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.catchUpTimes,
    aliasName: 'circles__id__catch_up_times__circle_id',
  );

  $$CatchUpTimesTableProcessedTableManager get catchUpTimesRefs {
    final manager = $$CatchUpTimesTableTableManager(
      $_db,
      $_db.catchUpTimes,
    ).filter((f) => f.circleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_catchUpTimesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ContactsTable, List<ContactRow>>
  _contactsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.contacts,
    aliasName: 'circles__id__contacts__circle_id',
  );

  $$ContactsTableProcessedTableManager get contactsRefs {
    final manager = $$ContactsTableTableManager(
      $_db,
      $_db.contacts,
    ).filter((f) => f.circleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_contactsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CirclesTableFilterComposer
    extends Composer<_$AppDatabase, $CirclesTable> {
  $$CirclesTableFilterComposer({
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

  ColumnFilters<String> get colour => $composableBuilder(
    column: $table.colour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isMain => $composableBuilder(
    column: $table.isMain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bio => $composableBuilder(
    column: $table.bio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoLocalPath => $composableBuilder(
    column: $table.photoLocalPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get photoPublic => $composableBuilder(
    column: $table.photoPublic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showPhone => $composableBuilder(
    column: $table.showPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showLastSeen => $composableBuilder(
    column: $table.showLastSeen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showTyping => $composableBuilder(
    column: $table.showTyping,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showReadReceipts => $composableBuilder(
    column: $table.showReadReceipts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showHoldUntil => $composableBuilder(
    column: $table.showHoldUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowVoice => $composableBuilder(
    column: $table.allowVoice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowImage => $composableBuilder(
    column: $table.allowImage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowFile => $composableBuilder(
    column: $table.allowFile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoDownloadImages => $composableBuilder(
    column: $table.autoDownloadImages,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoDownloadFiles => $composableBuilder(
    column: $table.autoDownloadFiles,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get overrideMode => $composableBuilder(
    column: $table.overrideMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get overrideEndsAt => $composableBuilder(
    column: $table.overrideEndsAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextChangeAt => $composableBuilder(
    column: $table.nextChangeAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> modeSchedulesRefs(
    Expression<bool> Function($$ModeSchedulesTableFilterComposer f) f,
  ) {
    final $$ModeSchedulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.modeSchedules,
      getReferencedColumn: (t) => t.circleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModeSchedulesTableFilterComposer(
            $db: $db,
            $table: $db.modeSchedules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> catchUpTimesRefs(
    Expression<bool> Function($$CatchUpTimesTableFilterComposer f) f,
  ) {
    final $$CatchUpTimesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.catchUpTimes,
      getReferencedColumn: (t) => t.circleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatchUpTimesTableFilterComposer(
            $db: $db,
            $table: $db.catchUpTimes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> contactsRefs(
    Expression<bool> Function($$ContactsTableFilterComposer f) f,
  ) {
    final $$ContactsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contacts,
      getReferencedColumn: (t) => t.circleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContactsTableFilterComposer(
            $db: $db,
            $table: $db.contacts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CirclesTableOrderingComposer
    extends Composer<_$AppDatabase, $CirclesTable> {
  $$CirclesTableOrderingComposer({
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

  ColumnOrderings<String> get colour => $composableBuilder(
    column: $table.colour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isMain => $composableBuilder(
    column: $table.isMain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bio => $composableBuilder(
    column: $table.bio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoLocalPath => $composableBuilder(
    column: $table.photoLocalPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get photoPublic => $composableBuilder(
    column: $table.photoPublic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showPhone => $composableBuilder(
    column: $table.showPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showLastSeen => $composableBuilder(
    column: $table.showLastSeen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showTyping => $composableBuilder(
    column: $table.showTyping,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showReadReceipts => $composableBuilder(
    column: $table.showReadReceipts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showHoldUntil => $composableBuilder(
    column: $table.showHoldUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowVoice => $composableBuilder(
    column: $table.allowVoice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowImage => $composableBuilder(
    column: $table.allowImage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowFile => $composableBuilder(
    column: $table.allowFile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoDownloadImages => $composableBuilder(
    column: $table.autoDownloadImages,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoDownloadFiles => $composableBuilder(
    column: $table.autoDownloadFiles,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get overrideMode => $composableBuilder(
    column: $table.overrideMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get overrideEndsAt => $composableBuilder(
    column: $table.overrideEndsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextChangeAt => $composableBuilder(
    column: $table.nextChangeAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CirclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CirclesTable> {
  $$CirclesTableAnnotationComposer({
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

  GeneratedColumn<String> get colour =>
      $composableBuilder(column: $table.colour, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isMain =>
      $composableBuilder(column: $table.isMain, builder: (column) => column);

  GeneratedColumn<String> get bio =>
      $composableBuilder(column: $table.bio, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get photoLocalPath => $composableBuilder(
    column: $table.photoLocalPath,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get photoPublic => $composableBuilder(
    column: $table.photoPublic,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get showPhone =>
      $composableBuilder(column: $table.showPhone, builder: (column) => column);

  GeneratedColumn<bool> get showLastSeen => $composableBuilder(
    column: $table.showLastSeen,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get showTyping => $composableBuilder(
    column: $table.showTyping,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get showReadReceipts => $composableBuilder(
    column: $table.showReadReceipts,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get showHoldUntil => $composableBuilder(
    column: $table.showHoldUntil,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allowVoice => $composableBuilder(
    column: $table.allowVoice,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allowImage => $composableBuilder(
    column: $table.allowImage,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allowFile =>
      $composableBuilder(column: $table.allowFile, builder: (column) => column);

  GeneratedColumn<bool> get autoDownloadImages => $composableBuilder(
    column: $table.autoDownloadImages,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get autoDownloadFiles => $composableBuilder(
    column: $table.autoDownloadFiles,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get overrideMode => $composableBuilder(
    column: $table.overrideMode,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get overrideEndsAt => $composableBuilder(
    column: $table.overrideEndsAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextChangeAt => $composableBuilder(
    column: $table.nextChangeAt,
    builder: (column) => column,
  );

  Expression<T> modeSchedulesRefs<T extends Object>(
    Expression<T> Function($$ModeSchedulesTableAnnotationComposer a) f,
  ) {
    final $$ModeSchedulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.modeSchedules,
      getReferencedColumn: (t) => t.circleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModeSchedulesTableAnnotationComposer(
            $db: $db,
            $table: $db.modeSchedules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> catchUpTimesRefs<T extends Object>(
    Expression<T> Function($$CatchUpTimesTableAnnotationComposer a) f,
  ) {
    final $$CatchUpTimesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.catchUpTimes,
      getReferencedColumn: (t) => t.circleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatchUpTimesTableAnnotationComposer(
            $db: $db,
            $table: $db.catchUpTimes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> contactsRefs<T extends Object>(
    Expression<T> Function($$ContactsTableAnnotationComposer a) f,
  ) {
    final $$ContactsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contacts,
      getReferencedColumn: (t) => t.circleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContactsTableAnnotationComposer(
            $db: $db,
            $table: $db.contacts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CirclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CirclesTable,
          CircleRow,
          $$CirclesTableFilterComposer,
          $$CirclesTableOrderingComposer,
          $$CirclesTableAnnotationComposer,
          $$CirclesTableCreateCompanionBuilder,
          $$CirclesTableUpdateCompanionBuilder,
          (CircleRow, $$CirclesTableReferences),
          CircleRow,
          PrefetchHooks Function({
            bool modeSchedulesRefs,
            bool catchUpTimesRefs,
            bool contactsRefs,
          })
        > {
  $$CirclesTableTableManager(_$AppDatabase db, $CirclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CirclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CirclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CirclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> colour = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isMain = const Value.absent(),
                Value<String?> bio = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> photoLocalPath = const Value.absent(),
                Value<bool> photoPublic = const Value.absent(),
                Value<bool> showPhone = const Value.absent(),
                Value<bool> showLastSeen = const Value.absent(),
                Value<bool> showTyping = const Value.absent(),
                Value<bool> showReadReceipts = const Value.absent(),
                Value<bool> showHoldUntil = const Value.absent(),
                Value<bool> allowVoice = const Value.absent(),
                Value<bool> allowImage = const Value.absent(),
                Value<bool> allowFile = const Value.absent(),
                Value<bool> autoDownloadImages = const Value.absent(),
                Value<bool> autoDownloadFiles = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<String?> overrideMode = const Value.absent(),
                Value<DateTime?> overrideEndsAt = const Value.absent(),
                Value<DateTime?> nextChangeAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CirclesCompanion(
                id: id,
                name: name,
                colour: colour,
                icon: icon,
                sortOrder: sortOrder,
                isMain: isMain,
                bio: bio,
                photoPath: photoPath,
                photoLocalPath: photoLocalPath,
                photoPublic: photoPublic,
                showPhone: showPhone,
                showLastSeen: showLastSeen,
                showTyping: showTyping,
                showReadReceipts: showReadReceipts,
                showHoldUntil: showHoldUntil,
                allowVoice: allowVoice,
                allowImage: allowImage,
                allowFile: allowFile,
                autoDownloadImages: autoDownloadImages,
                autoDownloadFiles: autoDownloadFiles,
                mode: mode,
                overrideMode: overrideMode,
                overrideEndsAt: overrideEndsAt,
                nextChangeAt: nextChangeAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String colour,
                required String icon,
                required int sortOrder,
                required bool isMain,
                Value<String?> bio = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> photoLocalPath = const Value.absent(),
                required bool photoPublic,
                required bool showPhone,
                required bool showLastSeen,
                required bool showTyping,
                required bool showReadReceipts,
                required bool showHoldUntil,
                required bool allowVoice,
                required bool allowImage,
                required bool allowFile,
                Value<bool> autoDownloadImages = const Value.absent(),
                Value<bool> autoDownloadFiles = const Value.absent(),
                required String mode,
                Value<String?> overrideMode = const Value.absent(),
                Value<DateTime?> overrideEndsAt = const Value.absent(),
                Value<DateTime?> nextChangeAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CirclesCompanion.insert(
                id: id,
                name: name,
                colour: colour,
                icon: icon,
                sortOrder: sortOrder,
                isMain: isMain,
                bio: bio,
                photoPath: photoPath,
                photoLocalPath: photoLocalPath,
                photoPublic: photoPublic,
                showPhone: showPhone,
                showLastSeen: showLastSeen,
                showTyping: showTyping,
                showReadReceipts: showReadReceipts,
                showHoldUntil: showHoldUntil,
                allowVoice: allowVoice,
                allowImage: allowImage,
                allowFile: allowFile,
                autoDownloadImages: autoDownloadImages,
                autoDownloadFiles: autoDownloadFiles,
                mode: mode,
                overrideMode: overrideMode,
                overrideEndsAt: overrideEndsAt,
                nextChangeAt: nextChangeAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CirclesTable, CircleRow>(table),
                  $$CirclesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                modeSchedulesRefs = false,
                catchUpTimesRefs = false,
                contactsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (modeSchedulesRefs) db.modeSchedules,
                    if (catchUpTimesRefs) db.catchUpTimes,
                    if (contactsRefs) db.contacts,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (modeSchedulesRefs)
                        await $_getPrefetchedDataByColumns<
                          CircleRow,
                          $CirclesTable,
                          ModeScheduleRow,
                          $ModeSchedulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CirclesTableReferences
                              ._modeSchedulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CirclesTableReferences(
                                db,
                                table,
                                p0,
                              ).modeSchedulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'circle_id',
                          typedResults: items,
                        ),
                      if (catchUpTimesRefs)
                        await $_getPrefetchedDataByColumns<
                          CircleRow,
                          $CirclesTable,
                          CatchUpTimeRow,
                          $CatchUpTimesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CirclesTableReferences
                              ._catchUpTimesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CirclesTableReferences(
                                db,
                                table,
                                p0,
                              ).catchUpTimesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'circle_id',
                          typedResults: items,
                        ),
                      if (contactsRefs)
                        await $_getPrefetchedDataByColumns<
                          CircleRow,
                          $CirclesTable,
                          ContactRow,
                          $ContactsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CirclesTableReferences
                              ._contactsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CirclesTableReferences(
                                db,
                                table,
                                p0,
                              ).contactsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'circle_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CirclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CirclesTable,
      CircleRow,
      $$CirclesTableFilterComposer,
      $$CirclesTableOrderingComposer,
      $$CirclesTableAnnotationComposer,
      $$CirclesTableCreateCompanionBuilder,
      $$CirclesTableUpdateCompanionBuilder,
      (CircleRow, $$CirclesTableReferences),
      CircleRow,
      PrefetchHooks Function({
        bool modeSchedulesRefs,
        bool catchUpTimesRefs,
        bool contactsRefs,
      })
    >;
typedef $$ModeSchedulesTableCreateCompanionBuilder =
    ModeSchedulesCompanion Function({
      required String id,
      required String circleId,
      required String mode,
      required int days,
      required String startsAt,
      required String endsAt,
      required bool enabled,
      Value<int> rowid,
    });
typedef $$ModeSchedulesTableUpdateCompanionBuilder =
    ModeSchedulesCompanion Function({
      Value<String> id,
      Value<String> circleId,
      Value<String> mode,
      Value<int> days,
      Value<String> startsAt,
      Value<String> endsAt,
      Value<bool> enabled,
      Value<int> rowid,
    });

final class $$ModeSchedulesTableReferences
    extends
        BaseReferences<_$AppDatabase, $ModeSchedulesTable, ModeScheduleRow> {
  $$ModeSchedulesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CirclesTable _circleIdTable(_$AppDatabase db) =>
      db.circles.createAlias('mode_schedules__circle_id__circles__id');

  $$CirclesTableProcessedTableManager get circleId {
    final $_column = $_itemColumn<String>('circle_id')!;

    final manager = $$CirclesTableTableManager(
      $_db,
      $_db.circles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_circleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ModeSchedulesTableFilterComposer
    extends Composer<_$AppDatabase, $ModeSchedulesTable> {
  $$ModeSchedulesTableFilterComposer({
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

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get days => $composableBuilder(
    column: $table.days,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startsAt => $composableBuilder(
    column: $table.startsAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  $$CirclesTableFilterComposer get circleId {
    final $$CirclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.circleId,
      referencedTable: $db.circles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CirclesTableFilterComposer(
            $db: $db,
            $table: $db.circles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ModeSchedulesTableOrderingComposer
    extends Composer<_$AppDatabase, $ModeSchedulesTable> {
  $$ModeSchedulesTableOrderingComposer({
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

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get days => $composableBuilder(
    column: $table.days,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startsAt => $composableBuilder(
    column: $table.startsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  $$CirclesTableOrderingComposer get circleId {
    final $$CirclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.circleId,
      referencedTable: $db.circles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CirclesTableOrderingComposer(
            $db: $db,
            $table: $db.circles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ModeSchedulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ModeSchedulesTable> {
  $$ModeSchedulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<int> get days =>
      $composableBuilder(column: $table.days, builder: (column) => column);

  GeneratedColumn<String> get startsAt =>
      $composableBuilder(column: $table.startsAt, builder: (column) => column);

  GeneratedColumn<String> get endsAt =>
      $composableBuilder(column: $table.endsAt, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  $$CirclesTableAnnotationComposer get circleId {
    final $$CirclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.circleId,
      referencedTable: $db.circles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CirclesTableAnnotationComposer(
            $db: $db,
            $table: $db.circles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ModeSchedulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ModeSchedulesTable,
          ModeScheduleRow,
          $$ModeSchedulesTableFilterComposer,
          $$ModeSchedulesTableOrderingComposer,
          $$ModeSchedulesTableAnnotationComposer,
          $$ModeSchedulesTableCreateCompanionBuilder,
          $$ModeSchedulesTableUpdateCompanionBuilder,
          (ModeScheduleRow, $$ModeSchedulesTableReferences),
          ModeScheduleRow,
          PrefetchHooks Function({bool circleId})
        > {
  $$ModeSchedulesTableTableManager(_$AppDatabase db, $ModeSchedulesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ModeSchedulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ModeSchedulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ModeSchedulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> circleId = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<int> days = const Value.absent(),
                Value<String> startsAt = const Value.absent(),
                Value<String> endsAt = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ModeSchedulesCompanion(
                id: id,
                circleId: circleId,
                mode: mode,
                days: days,
                startsAt: startsAt,
                endsAt: endsAt,
                enabled: enabled,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String circleId,
                required String mode,
                required int days,
                required String startsAt,
                required String endsAt,
                required bool enabled,
                Value<int> rowid = const Value.absent(),
              }) => ModeSchedulesCompanion.insert(
                id: id,
                circleId: circleId,
                mode: mode,
                days: days,
                startsAt: startsAt,
                endsAt: endsAt,
                enabled: enabled,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ModeSchedulesTable, ModeScheduleRow>(table),
                  $$ModeSchedulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({circleId = false}) {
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
                    if (circleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.circleId,
                        referencedTable: $$ModeSchedulesTableReferences
                            ._circleIdTable(db),
                        referencedColumn: $$ModeSchedulesTableReferences
                            ._circleIdTable(db)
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

typedef $$ModeSchedulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ModeSchedulesTable,
      ModeScheduleRow,
      $$ModeSchedulesTableFilterComposer,
      $$ModeSchedulesTableOrderingComposer,
      $$ModeSchedulesTableAnnotationComposer,
      $$ModeSchedulesTableCreateCompanionBuilder,
      $$ModeSchedulesTableUpdateCompanionBuilder,
      (ModeScheduleRow, $$ModeSchedulesTableReferences),
      ModeScheduleRow,
      PrefetchHooks Function({bool circleId})
    >;
typedef $$CatchUpTimesTableCreateCompanionBuilder =
    CatchUpTimesCompanion Function({
      required String id,
      required String circleId,
      required int days,
      required String releaseAt,
      Value<int> rowid,
    });
typedef $$CatchUpTimesTableUpdateCompanionBuilder =
    CatchUpTimesCompanion Function({
      Value<String> id,
      Value<String> circleId,
      Value<int> days,
      Value<String> releaseAt,
      Value<int> rowid,
    });

final class $$CatchUpTimesTableReferences
    extends BaseReferences<_$AppDatabase, $CatchUpTimesTable, CatchUpTimeRow> {
  $$CatchUpTimesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CirclesTable _circleIdTable(_$AppDatabase db) =>
      db.circles.createAlias('catch_up_times__circle_id__circles__id');

  $$CirclesTableProcessedTableManager get circleId {
    final $_column = $_itemColumn<String>('circle_id')!;

    final manager = $$CirclesTableTableManager(
      $_db,
      $_db.circles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_circleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CatchUpTimesTableFilterComposer
    extends Composer<_$AppDatabase, $CatchUpTimesTable> {
  $$CatchUpTimesTableFilterComposer({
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

  ColumnFilters<int> get days => $composableBuilder(
    column: $table.days,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get releaseAt => $composableBuilder(
    column: $table.releaseAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CirclesTableFilterComposer get circleId {
    final $$CirclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.circleId,
      referencedTable: $db.circles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CirclesTableFilterComposer(
            $db: $db,
            $table: $db.circles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CatchUpTimesTableOrderingComposer
    extends Composer<_$AppDatabase, $CatchUpTimesTable> {
  $$CatchUpTimesTableOrderingComposer({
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

  ColumnOrderings<int> get days => $composableBuilder(
    column: $table.days,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get releaseAt => $composableBuilder(
    column: $table.releaseAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CirclesTableOrderingComposer get circleId {
    final $$CirclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.circleId,
      referencedTable: $db.circles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CirclesTableOrderingComposer(
            $db: $db,
            $table: $db.circles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CatchUpTimesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CatchUpTimesTable> {
  $$CatchUpTimesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get days =>
      $composableBuilder(column: $table.days, builder: (column) => column);

  GeneratedColumn<String> get releaseAt =>
      $composableBuilder(column: $table.releaseAt, builder: (column) => column);

  $$CirclesTableAnnotationComposer get circleId {
    final $$CirclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.circleId,
      referencedTable: $db.circles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CirclesTableAnnotationComposer(
            $db: $db,
            $table: $db.circles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CatchUpTimesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CatchUpTimesTable,
          CatchUpTimeRow,
          $$CatchUpTimesTableFilterComposer,
          $$CatchUpTimesTableOrderingComposer,
          $$CatchUpTimesTableAnnotationComposer,
          $$CatchUpTimesTableCreateCompanionBuilder,
          $$CatchUpTimesTableUpdateCompanionBuilder,
          (CatchUpTimeRow, $$CatchUpTimesTableReferences),
          CatchUpTimeRow,
          PrefetchHooks Function({bool circleId})
        > {
  $$CatchUpTimesTableTableManager(_$AppDatabase db, $CatchUpTimesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatchUpTimesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatchUpTimesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatchUpTimesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> circleId = const Value.absent(),
                Value<int> days = const Value.absent(),
                Value<String> releaseAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatchUpTimesCompanion(
                id: id,
                circleId: circleId,
                days: days,
                releaseAt: releaseAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String circleId,
                required int days,
                required String releaseAt,
                Value<int> rowid = const Value.absent(),
              }) => CatchUpTimesCompanion.insert(
                id: id,
                circleId: circleId,
                days: days,
                releaseAt: releaseAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatchUpTimesTable, CatchUpTimeRow>(table),
                  $$CatchUpTimesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({circleId = false}) {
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
                    if (circleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.circleId,
                        referencedTable: $$CatchUpTimesTableReferences
                            ._circleIdTable(db),
                        referencedColumn: $$CatchUpTimesTableReferences
                            ._circleIdTable(db)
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

typedef $$CatchUpTimesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CatchUpTimesTable,
      CatchUpTimeRow,
      $$CatchUpTimesTableFilterComposer,
      $$CatchUpTimesTableOrderingComposer,
      $$CatchUpTimesTableAnnotationComposer,
      $$CatchUpTimesTableCreateCompanionBuilder,
      $$CatchUpTimesTableUpdateCompanionBuilder,
      (CatchUpTimeRow, $$CatchUpTimesTableReferences),
      CatchUpTimeRow,
      PrefetchHooks Function({bool circleId})
    >;
typedef $$ProfilesTableCreateCompanionBuilder = ProfilesCompanion Function({
  required String profileKey,
  Value<String?> username,
  Value<String?> displayName,
  Value<String?> bio,
  Value<String?> phone,
  Value<DateTime?> lastSeenAt,
  Value<String?> photoPath,
  Value<String?> photoLocalPath,
  required DateTime fetchedAt,
  Value<int> rowid,
});
typedef $$ProfilesTableUpdateCompanionBuilder = ProfilesCompanion Function({
  Value<String> profileKey,
  Value<String?> username,
  Value<String?> displayName,
  Value<String?> bio,
  Value<String?> phone,
  Value<DateTime?> lastSeenAt,
  Value<String?> photoPath,
  Value<String?> photoLocalPath,
  Value<DateTime> fetchedAt,
  Value<int> rowid,
});

class $$ProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get profileKey => $composableBuilder(
    column: $table.profileKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bio => $composableBuilder(
    column: $table.bio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoLocalPath => $composableBuilder(
    column: $table.photoLocalPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get profileKey => $composableBuilder(
    column: $table.profileKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bio => $composableBuilder(
    column: $table.bio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoLocalPath => $composableBuilder(
    column: $table.photoLocalPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get profileKey => $composableBuilder(
    column: $table.profileKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bio =>
      $composableBuilder(column: $table.bio, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get photoLocalPath => $composableBuilder(
    column: $table.photoLocalPath,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fetchedAt =>
      $composableBuilder(column: $table.fetchedAt, builder: (column) => column);
}

class $$ProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfilesTable,
          ProfileRow,
          $$ProfilesTableFilterComposer,
          $$ProfilesTableOrderingComposer,
          $$ProfilesTableAnnotationComposer,
          $$ProfilesTableCreateCompanionBuilder,
          $$ProfilesTableUpdateCompanionBuilder,
          (
            ProfileRow,
            BaseReferences<_$AppDatabase, $ProfilesTable, ProfileRow>,
          ),
          ProfileRow,
          PrefetchHooks Function()
        > {
  $$ProfilesTableTableManager(_$AppDatabase db, $ProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> profileKey = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<String?> bio = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<DateTime?> lastSeenAt = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> photoLocalPath = const Value.absent(),
                Value<DateTime> fetchedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion(
                profileKey: profileKey,
                username: username,
                displayName: displayName,
                bio: bio,
                phone: phone,
                lastSeenAt: lastSeenAt,
                photoPath: photoPath,
                photoLocalPath: photoLocalPath,
                fetchedAt: fetchedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String profileKey,
                Value<String?> username = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<String?> bio = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<DateTime?> lastSeenAt = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> photoLocalPath = const Value.absent(),
                required DateTime fetchedAt,
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion.insert(
                profileKey: profileKey,
                username: username,
                displayName: displayName,
                bio: bio,
                phone: phone,
                lastSeenAt: lastSeenAt,
                photoPath: photoPath,
                photoLocalPath: photoLocalPath,
                fetchedAt: fetchedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfilesTable, ProfileRow>(table),
                  BaseReferences<_$AppDatabase, $ProfilesTable, ProfileRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfilesTable,
      ProfileRow,
      $$ProfilesTableFilterComposer,
      $$ProfilesTableOrderingComposer,
      $$ProfilesTableAnnotationComposer,
      $$ProfilesTableCreateCompanionBuilder,
      $$ProfilesTableUpdateCompanionBuilder,
      (ProfileRow, BaseReferences<_$AppDatabase, $ProfilesTable, ProfileRow>),
      ProfileRow,
      PrefetchHooks Function()
    >;
typedef $$ContactsTableCreateCompanionBuilder = ContactsCompanion Function({
  required String accountId,
  required String circleId,
  required DateTime addedAt,
  Value<int> rowid,
});
typedef $$ContactsTableUpdateCompanionBuilder = ContactsCompanion Function({
  Value<String> accountId,
  Value<String> circleId,
  Value<DateTime> addedAt,
  Value<int> rowid,
});

final class $$ContactsTableReferences
    extends BaseReferences<_$AppDatabase, $ContactsTable, ContactRow> {
  $$ContactsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CirclesTable _circleIdTable(_$AppDatabase db) =>
      db.circles.createAlias('contacts__circle_id__circles__id');

  $$CirclesTableProcessedTableManager get circleId {
    final $_column = $_itemColumn<String>('circle_id')!;

    final manager = $$CirclesTableTableManager(
      $_db,
      $_db.circles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_circleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ContactsTableFilterComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CirclesTableFilterComposer get circleId {
    final $$CirclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.circleId,
      referencedTable: $db.circles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CirclesTableFilterComposer(
            $db: $db,
            $table: $db.circles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContactsTableOrderingComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CirclesTableOrderingComposer get circleId {
    final $$CirclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.circleId,
      referencedTable: $db.circles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CirclesTableOrderingComposer(
            $db: $db,
            $table: $db.circles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContactsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  $$CirclesTableAnnotationComposer get circleId {
    final $$CirclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.circleId,
      referencedTable: $db.circles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CirclesTableAnnotationComposer(
            $db: $db,
            $table: $db.circles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContactsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContactsTable,
          ContactRow,
          $$ContactsTableFilterComposer,
          $$ContactsTableOrderingComposer,
          $$ContactsTableAnnotationComposer,
          $$ContactsTableCreateCompanionBuilder,
          $$ContactsTableUpdateCompanionBuilder,
          (ContactRow, $$ContactsTableReferences),
          ContactRow,
          PrefetchHooks Function({bool circleId})
        > {
  $$ContactsTableTableManager(_$AppDatabase db, $ContactsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContactsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContactsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContactsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> accountId = const Value.absent(),
                Value<String> circleId = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContactsCompanion(
                accountId: accountId,
                circleId: circleId,
                addedAt: addedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountId,
                required String circleId,
                required DateTime addedAt,
                Value<int> rowid = const Value.absent(),
              }) => ContactsCompanion.insert(
                accountId: accountId,
                circleId: circleId,
                addedAt: addedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContactsTable, ContactRow>(table),
                  $$ContactsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({circleId = false}) {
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
                    if (circleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.circleId,
                        referencedTable: $$ContactsTableReferences
                            ._circleIdTable(db),
                        referencedColumn: $$ContactsTableReferences
                            ._circleIdTable(db)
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

typedef $$ContactsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContactsTable,
      ContactRow,
      $$ContactsTableFilterComposer,
      $$ContactsTableOrderingComposer,
      $$ContactsTableAnnotationComposer,
      $$ContactsTableCreateCompanionBuilder,
      $$ContactsTableUpdateCompanionBuilder,
      (ContactRow, $$ContactsTableReferences),
      ContactRow,
      PrefetchHooks Function({bool circleId})
    >;
typedef $$PeerKeysTableCreateCompanionBuilder = PeerKeysCompanion Function({
  required String accountId,
  required Uint8List identityPublicKey,
  Value<DateTime?> verifiedAt,
  required DateTime changedAt,
  Value<int> rowid,
});
typedef $$PeerKeysTableUpdateCompanionBuilder = PeerKeysCompanion Function({
  Value<String> accountId,
  Value<Uint8List> identityPublicKey,
  Value<DateTime?> verifiedAt,
  Value<DateTime> changedAt,
  Value<int> rowid,
});

class $$PeerKeysTableFilterComposer
    extends Composer<_$AppDatabase, $PeerKeysTable> {
  $$PeerKeysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get identityPublicKey => $composableBuilder(
    column: $table.identityPublicKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get verifiedAt => $composableBuilder(
    column: $table.verifiedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PeerKeysTableOrderingComposer
    extends Composer<_$AppDatabase, $PeerKeysTable> {
  $$PeerKeysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get identityPublicKey => $composableBuilder(
    column: $table.identityPublicKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get verifiedAt => $composableBuilder(
    column: $table.verifiedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PeerKeysTableAnnotationComposer
    extends Composer<_$AppDatabase, $PeerKeysTable> {
  $$PeerKeysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<Uint8List> get identityPublicKey => $composableBuilder(
    column: $table.identityPublicKey,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get verifiedAt => $composableBuilder(
    column: $table.verifiedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);
}

class $$PeerKeysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PeerKeysTable,
          PeerKeyRow,
          $$PeerKeysTableFilterComposer,
          $$PeerKeysTableOrderingComposer,
          $$PeerKeysTableAnnotationComposer,
          $$PeerKeysTableCreateCompanionBuilder,
          $$PeerKeysTableUpdateCompanionBuilder,
          (
            PeerKeyRow,
            BaseReferences<_$AppDatabase, $PeerKeysTable, PeerKeyRow>,
          ),
          PeerKeyRow,
          PrefetchHooks Function()
        > {
  $$PeerKeysTableTableManager(_$AppDatabase db, $PeerKeysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PeerKeysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PeerKeysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PeerKeysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> accountId = const Value.absent(),
                Value<Uint8List> identityPublicKey = const Value.absent(),
                Value<DateTime?> verifiedAt = const Value.absent(),
                Value<DateTime> changedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PeerKeysCompanion(
                accountId: accountId,
                identityPublicKey: identityPublicKey,
                verifiedAt: verifiedAt,
                changedAt: changedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountId,
                required Uint8List identityPublicKey,
                Value<DateTime?> verifiedAt = const Value.absent(),
                required DateTime changedAt,
                Value<int> rowid = const Value.absent(),
              }) => PeerKeysCompanion.insert(
                accountId: accountId,
                identityPublicKey: identityPublicKey,
                verifiedAt: verifiedAt,
                changedAt: changedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PeerKeysTable, PeerKeyRow>(table),
                  BaseReferences<_$AppDatabase, $PeerKeysTable, PeerKeyRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PeerKeysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PeerKeysTable,
      PeerKeyRow,
      $$PeerKeysTableFilterComposer,
      $$PeerKeysTableOrderingComposer,
      $$PeerKeysTableAnnotationComposer,
      $$PeerKeysTableCreateCompanionBuilder,
      $$PeerKeysTableUpdateCompanionBuilder,
      (PeerKeyRow, BaseReferences<_$AppDatabase, $PeerKeysTable, PeerKeyRow>),
      PeerKeyRow,
      PrefetchHooks Function()
    >;
typedef $$RequestsTableCreateCompanionBuilder = RequestsCompanion Function({
  required String id,
  required String kind,
  required String profileKey,
  Value<String?> chatId,
  Value<String?> groupName,
  Value<String?> groupPhotoPath,
  required String status,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$RequestsTableUpdateCompanionBuilder = RequestsCompanion Function({
  Value<String> id,
  Value<String> kind,
  Value<String> profileKey,
  Value<String?> chatId,
  Value<String?> groupName,
  Value<String?> groupPhotoPath,
  Value<String> status,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$RequestsTableFilterComposer
    extends Composer<_$AppDatabase, $RequestsTable> {
  $$RequestsTableFilterComposer({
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

  ColumnFilters<String> get profileKey => $composableBuilder(
    column: $table.profileKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chatId => $composableBuilder(
    column: $table.chatId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get groupName => $composableBuilder(
    column: $table.groupName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get groupPhotoPath => $composableBuilder(
    column: $table.groupPhotoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RequestsTableOrderingComposer
    extends Composer<_$AppDatabase, $RequestsTable> {
  $$RequestsTableOrderingComposer({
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

  ColumnOrderings<String> get profileKey => $composableBuilder(
    column: $table.profileKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chatId => $composableBuilder(
    column: $table.chatId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get groupName => $composableBuilder(
    column: $table.groupName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get groupPhotoPath => $composableBuilder(
    column: $table.groupPhotoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RequestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RequestsTable> {
  $$RequestsTableAnnotationComposer({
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

  GeneratedColumn<String> get profileKey => $composableBuilder(
    column: $table.profileKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get chatId =>
      $composableBuilder(column: $table.chatId, builder: (column) => column);

  GeneratedColumn<String> get groupName =>
      $composableBuilder(column: $table.groupName, builder: (column) => column);

  GeneratedColumn<String> get groupPhotoPath => $composableBuilder(
    column: $table.groupPhotoPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$RequestsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RequestsTable,
          RequestRow,
          $$RequestsTableFilterComposer,
          $$RequestsTableOrderingComposer,
          $$RequestsTableAnnotationComposer,
          $$RequestsTableCreateCompanionBuilder,
          $$RequestsTableUpdateCompanionBuilder,
          (
            RequestRow,
            BaseReferences<_$AppDatabase, $RequestsTable, RequestRow>,
          ),
          RequestRow,
          PrefetchHooks Function()
        > {
  $$RequestsTableTableManager(_$AppDatabase db, $RequestsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RequestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RequestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RequestsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> profileKey = const Value.absent(),
                Value<String?> chatId = const Value.absent(),
                Value<String?> groupName = const Value.absent(),
                Value<String?> groupPhotoPath = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RequestsCompanion(
                id: id,
                kind: kind,
                profileKey: profileKey,
                chatId: chatId,
                groupName: groupName,
                groupPhotoPath: groupPhotoPath,
                status: status,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kind,
                required String profileKey,
                Value<String?> chatId = const Value.absent(),
                Value<String?> groupName = const Value.absent(),
                Value<String?> groupPhotoPath = const Value.absent(),
                required String status,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => RequestsCompanion.insert(
                id: id,
                kind: kind,
                profileKey: profileKey,
                chatId: chatId,
                groupName: groupName,
                groupPhotoPath: groupPhotoPath,
                status: status,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RequestsTable, RequestRow>(table),
                  BaseReferences<_$AppDatabase, $RequestsTable, RequestRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RequestsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RequestsTable,
      RequestRow,
      $$RequestsTableFilterComposer,
      $$RequestsTableOrderingComposer,
      $$RequestsTableAnnotationComposer,
      $$RequestsTableCreateCompanionBuilder,
      $$RequestsTableUpdateCompanionBuilder,
      (RequestRow, BaseReferences<_$AppDatabase, $RequestsTable, RequestRow>),
      RequestRow,
      PrefetchHooks Function()
    >;
typedef $$BlocksTableCreateCompanionBuilder = BlocksCompanion Function({
  required String id,
  required String shownName,
  Value<String?> fromChatName,
  Value<String?> username,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$BlocksTableUpdateCompanionBuilder = BlocksCompanion Function({
  Value<String> id,
  Value<String> shownName,
  Value<String?> fromChatName,
  Value<String?> username,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$BlocksTableFilterComposer
    extends Composer<_$AppDatabase, $BlocksTable> {
  $$BlocksTableFilterComposer({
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

  ColumnFilters<String> get shownName => $composableBuilder(
    column: $table.shownName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromChatName => $composableBuilder(
    column: $table.fromChatName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BlocksTableOrderingComposer
    extends Composer<_$AppDatabase, $BlocksTable> {
  $$BlocksTableOrderingComposer({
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

  ColumnOrderings<String> get shownName => $composableBuilder(
    column: $table.shownName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromChatName => $composableBuilder(
    column: $table.fromChatName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BlocksTableAnnotationComposer
    extends Composer<_$AppDatabase, $BlocksTable> {
  $$BlocksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get shownName =>
      $composableBuilder(column: $table.shownName, builder: (column) => column);

  GeneratedColumn<String> get fromChatName => $composableBuilder(
    column: $table.fromChatName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BlocksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BlocksTable,
          BlockRow,
          $$BlocksTableFilterComposer,
          $$BlocksTableOrderingComposer,
          $$BlocksTableAnnotationComposer,
          $$BlocksTableCreateCompanionBuilder,
          $$BlocksTableUpdateCompanionBuilder,
          (BlockRow, BaseReferences<_$AppDatabase, $BlocksTable, BlockRow>),
          BlockRow,
          PrefetchHooks Function()
        > {
  $$BlocksTableTableManager(_$AppDatabase db, $BlocksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BlocksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BlocksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BlocksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> shownName = const Value.absent(),
                Value<String?> fromChatName = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BlocksCompanion(
                id: id,
                shownName: shownName,
                fromChatName: fromChatName,
                username: username,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String shownName,
                Value<String?> fromChatName = const Value.absent(),
                Value<String?> username = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => BlocksCompanion.insert(
                id: id,
                shownName: shownName,
                fromChatName: fromChatName,
                username: username,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BlocksTable, BlockRow>(table),
                  BaseReferences<_$AppDatabase, $BlocksTable, BlockRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BlocksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BlocksTable,
      BlockRow,
      $$BlocksTableFilterComposer,
      $$BlocksTableOrderingComposer,
      $$BlocksTableAnnotationComposer,
      $$BlocksTableCreateCompanionBuilder,
      $$BlocksTableUpdateCompanionBuilder,
      (BlockRow, BaseReferences<_$AppDatabase, $BlocksTable, BlockRow>),
      BlockRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MyAccountTableTableManager get myAccount =>
      $$MyAccountTableTableManager(_db, _db.myAccount);
  $$CirclesTableTableManager get circles =>
      $$CirclesTableTableManager(_db, _db.circles);
  $$ModeSchedulesTableTableManager get modeSchedules =>
      $$ModeSchedulesTableTableManager(_db, _db.modeSchedules);
  $$CatchUpTimesTableTableManager get catchUpTimes =>
      $$CatchUpTimesTableTableManager(_db, _db.catchUpTimes);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$ContactsTableTableManager get contacts =>
      $$ContactsTableTableManager(_db, _db.contacts);
  $$PeerKeysTableTableManager get peerKeys =>
      $$PeerKeysTableTableManager(_db, _db.peerKeys);
  $$RequestsTableTableManager get requests =>
      $$RequestsTableTableManager(_db, _db.requests);
  $$BlocksTableTableManager get blocks =>
      $$BlocksTableTableManager(_db, _db.blocks);
}
