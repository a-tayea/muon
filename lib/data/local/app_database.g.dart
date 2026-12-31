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

class $ChatsTable extends Chats with TableInfo<$ChatsTable, ChatRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _peerProfileKeyMeta = const VerificationMeta(
    'peerProfileKey',
  );
  @override
  late final GeneratedColumn<String> peerProfileKey = GeneratedColumn<String>(
    'peer_profile_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _circleIdMeta = const VerificationMeta(
    'circleId',
  );
  @override
  late final GeneratedColumn<String> circleId = GeneratedColumn<String>(
    'circle_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES circles (id)',
    ),
  );
  static const VerificationMeta _placeMeta = const VerificationMeta('place');
  @override
  late final GeneratedColumn<String> place = GeneratedColumn<String>(
    'place',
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
  static const VerificationMeta _myTagMeta = const VerificationMeta('myTag');
  @override
  late final GeneratedColumn<String> myTag = GeneratedColumn<String>(
    'my_tag',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _myRoleMeta = const VerificationMeta('myRole');
  @override
  late final GeneratedColumn<String> myRole = GeneratedColumn<String>(
    'my_role',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hideMyUsernameMeta = const VerificationMeta(
    'hideMyUsername',
  );
  @override
  late final GeneratedColumn<bool> hideMyUsername = GeneratedColumn<bool>(
    'hide_my_username',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hide_my_username" IN (0, 1))',
    ),
  );
  static const VerificationMeta _isVisibleMeta = const VerificationMeta(
    'isVisible',
  );
  @override
  late final GeneratedColumn<bool> isVisible = GeneratedColumn<bool>(
    'is_visible',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_visible" IN (0, 1))',
    ),
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sendBlockedMeta = const VerificationMeta(
    'sendBlocked',
  );
  @override
  late final GeneratedColumn<String> sendBlocked = GeneratedColumn<String>(
    'send_blocked',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastMessageIdMeta = const VerificationMeta(
    'lastMessageId',
  );
  @override
  late final GeneratedColumn<String> lastMessageId = GeneratedColumn<String>(
    'last_message_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastActivityAtMeta = const VerificationMeta(
    'lastActivityAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastActivityAt =
      GeneratedColumn<DateTime>(
        'last_activity_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _unreadCountMeta = const VerificationMeta(
    'unreadCount',
  );
  @override
  late final GeneratedColumn<int> unreadCount = GeneratedColumn<int>(
    'unread_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _draftMeta = const VerificationMeta('draft');
  @override
  late final GeneratedColumn<String> draft = GeneratedColumn<String>(
    'draft',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    peerProfileKey,
    circleId,
    place,
    title,
    photoPath,
    allowVoice,
    allowImage,
    allowFile,
    myTag,
    myRole,
    hideMyUsername,
    isVisible,
    state,
    sendBlocked,
    lastMessageId,
    lastActivityAt,
    unreadCount,
    draft,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chats';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChatRow> instance, {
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
    if (data.containsKey('peer_profile_key')) {
      context.handle(
        _peerProfileKeyMeta,
        peerProfileKey.isAcceptableOrUnknown(
          data['peer_profile_key']!,
          _peerProfileKeyMeta,
        ),
      );
    }
    if (data.containsKey('circle_id')) {
      context.handle(
        _circleIdMeta,
        circleId.isAcceptableOrUnknown(data['circle_id']!, _circleIdMeta),
      );
    }
    if (data.containsKey('place')) {
      context.handle(
        _placeMeta,
        place.isAcceptableOrUnknown(data['place']!, _placeMeta),
      );
    } else if (isInserting) {
      context.missing(_placeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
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
    if (data.containsKey('my_tag')) {
      context.handle(
        _myTagMeta,
        myTag.isAcceptableOrUnknown(data['my_tag']!, _myTagMeta),
      );
    }
    if (data.containsKey('my_role')) {
      context.handle(
        _myRoleMeta,
        myRole.isAcceptableOrUnknown(data['my_role']!, _myRoleMeta),
      );
    }
    if (data.containsKey('hide_my_username')) {
      context.handle(
        _hideMyUsernameMeta,
        hideMyUsername.isAcceptableOrUnknown(
          data['hide_my_username']!,
          _hideMyUsernameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hideMyUsernameMeta);
    }
    if (data.containsKey('is_visible')) {
      context.handle(
        _isVisibleMeta,
        isVisible.isAcceptableOrUnknown(data['is_visible']!, _isVisibleMeta),
      );
    } else if (isInserting) {
      context.missing(_isVisibleMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('send_blocked')) {
      context.handle(
        _sendBlockedMeta,
        sendBlocked.isAcceptableOrUnknown(
          data['send_blocked']!,
          _sendBlockedMeta,
        ),
      );
    }
    if (data.containsKey('last_message_id')) {
      context.handle(
        _lastMessageIdMeta,
        lastMessageId.isAcceptableOrUnknown(
          data['last_message_id']!,
          _lastMessageIdMeta,
        ),
      );
    }
    if (data.containsKey('last_activity_at')) {
      context.handle(
        _lastActivityAtMeta,
        lastActivityAt.isAcceptableOrUnknown(
          data['last_activity_at']!,
          _lastActivityAtMeta,
        ),
      );
    }
    if (data.containsKey('unread_count')) {
      context.handle(
        _unreadCountMeta,
        unreadCount.isAcceptableOrUnknown(
          data['unread_count']!,
          _unreadCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unreadCountMeta);
    }
    if (data.containsKey('draft')) {
      context.handle(
        _draftMeta,
        draft.isAcceptableOrUnknown(data['draft']!, _draftMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChatRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      peerProfileKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peer_profile_key'],
      ),
      circleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}circle_id'],
      ),
      place: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}place'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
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
      myTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}my_tag'],
      ),
      myRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}my_role'],
      ),
      hideMyUsername: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hide_my_username'],
      )!,
      isVisible: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_visible'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      sendBlocked: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}send_blocked'],
      ),
      lastMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_message_id'],
      ),
      lastActivityAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_activity_at'],
      ),
      unreadCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unread_count'],
      )!,
      draft: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}draft'],
      ),
    );
  }

  @override
  $ChatsTable createAlias(String alias) {
    return $ChatsTable(attachedDatabase, alias);
  }
}

class ChatRow extends DataClass implements Insertable<ChatRow> {
  final String id;
  final String kind;
  final String? peerProfileKey;
  final String? circleId;
  final String place;
  final String? title;
  final String? photoPath;
  final bool allowVoice;
  final bool allowImage;
  final bool allowFile;
  final String? myTag;
  final String? myRole;
  final bool hideMyUsername;
  final bool isVisible;
  final String state;
  final String? sendBlocked;
  final String? lastMessageId;
  final DateTime? lastActivityAt;
  final int unreadCount;
  final String? draft;
  const ChatRow({
    required this.id,
    required this.kind,
    this.peerProfileKey,
    this.circleId,
    required this.place,
    this.title,
    this.photoPath,
    required this.allowVoice,
    required this.allowImage,
    required this.allowFile,
    this.myTag,
    this.myRole,
    required this.hideMyUsername,
    required this.isVisible,
    required this.state,
    this.sendBlocked,
    this.lastMessageId,
    this.lastActivityAt,
    required this.unreadCount,
    this.draft,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || peerProfileKey != null) {
      map['peer_profile_key'] = Variable<String>(peerProfileKey);
    }
    if (!nullToAbsent || circleId != null) {
      map['circle_id'] = Variable<String>(circleId);
    }
    map['place'] = Variable<String>(place);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['allow_voice'] = Variable<bool>(allowVoice);
    map['allow_image'] = Variable<bool>(allowImage);
    map['allow_file'] = Variable<bool>(allowFile);
    if (!nullToAbsent || myTag != null) {
      map['my_tag'] = Variable<String>(myTag);
    }
    if (!nullToAbsent || myRole != null) {
      map['my_role'] = Variable<String>(myRole);
    }
    map['hide_my_username'] = Variable<bool>(hideMyUsername);
    map['is_visible'] = Variable<bool>(isVisible);
    map['state'] = Variable<String>(state);
    if (!nullToAbsent || sendBlocked != null) {
      map['send_blocked'] = Variable<String>(sendBlocked);
    }
    if (!nullToAbsent || lastMessageId != null) {
      map['last_message_id'] = Variable<String>(lastMessageId);
    }
    if (!nullToAbsent || lastActivityAt != null) {
      map['last_activity_at'] = Variable<DateTime>(lastActivityAt);
    }
    map['unread_count'] = Variable<int>(unreadCount);
    if (!nullToAbsent || draft != null) {
      map['draft'] = Variable<String>(draft);
    }
    return map;
  }

  ChatsCompanion toCompanion(bool nullToAbsent) {
    return ChatsCompanion(
      id: Value(id),
      kind: Value(kind),
      peerProfileKey: peerProfileKey == null && nullToAbsent
          ? const Value.absent()
          : Value(peerProfileKey),
      circleId: circleId == null && nullToAbsent
          ? const Value.absent()
          : Value(circleId),
      place: Value(place),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      allowVoice: Value(allowVoice),
      allowImage: Value(allowImage),
      allowFile: Value(allowFile),
      myTag: myTag == null && nullToAbsent
          ? const Value.absent()
          : Value(myTag),
      myRole: myRole == null && nullToAbsent
          ? const Value.absent()
          : Value(myRole),
      hideMyUsername: Value(hideMyUsername),
      isVisible: Value(isVisible),
      state: Value(state),
      sendBlocked: sendBlocked == null && nullToAbsent
          ? const Value.absent()
          : Value(sendBlocked),
      lastMessageId: lastMessageId == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMessageId),
      lastActivityAt: lastActivityAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastActivityAt),
      unreadCount: Value(unreadCount),
      draft: draft == null && nullToAbsent
          ? const Value.absent()
          : Value(draft),
    );
  }

  factory ChatRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatRow(
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      peerProfileKey: serializer.fromJson<String?>(json['peerProfileKey']),
      circleId: serializer.fromJson<String?>(json['circleId']),
      place: serializer.fromJson<String>(json['place']),
      title: serializer.fromJson<String?>(json['title']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      allowVoice: serializer.fromJson<bool>(json['allowVoice']),
      allowImage: serializer.fromJson<bool>(json['allowImage']),
      allowFile: serializer.fromJson<bool>(json['allowFile']),
      myTag: serializer.fromJson<String?>(json['myTag']),
      myRole: serializer.fromJson<String?>(json['myRole']),
      hideMyUsername: serializer.fromJson<bool>(json['hideMyUsername']),
      isVisible: serializer.fromJson<bool>(json['isVisible']),
      state: serializer.fromJson<String>(json['state']),
      sendBlocked: serializer.fromJson<String?>(json['sendBlocked']),
      lastMessageId: serializer.fromJson<String?>(json['lastMessageId']),
      lastActivityAt: serializer.fromJson<DateTime?>(json['lastActivityAt']),
      unreadCount: serializer.fromJson<int>(json['unreadCount']),
      draft: serializer.fromJson<String?>(json['draft']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'peerProfileKey': serializer.toJson<String?>(peerProfileKey),
      'circleId': serializer.toJson<String?>(circleId),
      'place': serializer.toJson<String>(place),
      'title': serializer.toJson<String?>(title),
      'photoPath': serializer.toJson<String?>(photoPath),
      'allowVoice': serializer.toJson<bool>(allowVoice),
      'allowImage': serializer.toJson<bool>(allowImage),
      'allowFile': serializer.toJson<bool>(allowFile),
      'myTag': serializer.toJson<String?>(myTag),
      'myRole': serializer.toJson<String?>(myRole),
      'hideMyUsername': serializer.toJson<bool>(hideMyUsername),
      'isVisible': serializer.toJson<bool>(isVisible),
      'state': serializer.toJson<String>(state),
      'sendBlocked': serializer.toJson<String?>(sendBlocked),
      'lastMessageId': serializer.toJson<String?>(lastMessageId),
      'lastActivityAt': serializer.toJson<DateTime?>(lastActivityAt),
      'unreadCount': serializer.toJson<int>(unreadCount),
      'draft': serializer.toJson<String?>(draft),
    };
  }

  ChatRow copyWith({
    String? id,
    String? kind,
    Value<String?> peerProfileKey = const Value.absent(),
    Value<String?> circleId = const Value.absent(),
    String? place,
    Value<String?> title = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
    bool? allowVoice,
    bool? allowImage,
    bool? allowFile,
    Value<String?> myTag = const Value.absent(),
    Value<String?> myRole = const Value.absent(),
    bool? hideMyUsername,
    bool? isVisible,
    String? state,
    Value<String?> sendBlocked = const Value.absent(),
    Value<String?> lastMessageId = const Value.absent(),
    Value<DateTime?> lastActivityAt = const Value.absent(),
    int? unreadCount,
    Value<String?> draft = const Value.absent(),
  }) => ChatRow(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    peerProfileKey: peerProfileKey.present
        ? peerProfileKey.value
        : this.peerProfileKey,
    circleId: circleId.present ? circleId.value : this.circleId,
    place: place ?? this.place,
    title: title.present ? title.value : this.title,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    allowVoice: allowVoice ?? this.allowVoice,
    allowImage: allowImage ?? this.allowImage,
    allowFile: allowFile ?? this.allowFile,
    myTag: myTag.present ? myTag.value : this.myTag,
    myRole: myRole.present ? myRole.value : this.myRole,
    hideMyUsername: hideMyUsername ?? this.hideMyUsername,
    isVisible: isVisible ?? this.isVisible,
    state: state ?? this.state,
    sendBlocked: sendBlocked.present ? sendBlocked.value : this.sendBlocked,
    lastMessageId: lastMessageId.present
        ? lastMessageId.value
        : this.lastMessageId,
    lastActivityAt: lastActivityAt.present
        ? lastActivityAt.value
        : this.lastActivityAt,
    unreadCount: unreadCount ?? this.unreadCount,
    draft: draft.present ? draft.value : this.draft,
  );
  ChatRow copyWithCompanion(ChatsCompanion data) {
    return ChatRow(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      peerProfileKey: data.peerProfileKey.present
          ? data.peerProfileKey.value
          : this.peerProfileKey,
      circleId: data.circleId.present ? data.circleId.value : this.circleId,
      place: data.place.present ? data.place.value : this.place,
      title: data.title.present ? data.title.value : this.title,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      allowVoice: data.allowVoice.present
          ? data.allowVoice.value
          : this.allowVoice,
      allowImage: data.allowImage.present
          ? data.allowImage.value
          : this.allowImage,
      allowFile: data.allowFile.present ? data.allowFile.value : this.allowFile,
      myTag: data.myTag.present ? data.myTag.value : this.myTag,
      myRole: data.myRole.present ? data.myRole.value : this.myRole,
      hideMyUsername: data.hideMyUsername.present
          ? data.hideMyUsername.value
          : this.hideMyUsername,
      isVisible: data.isVisible.present ? data.isVisible.value : this.isVisible,
      state: data.state.present ? data.state.value : this.state,
      sendBlocked: data.sendBlocked.present
          ? data.sendBlocked.value
          : this.sendBlocked,
      lastMessageId: data.lastMessageId.present
          ? data.lastMessageId.value
          : this.lastMessageId,
      lastActivityAt: data.lastActivityAt.present
          ? data.lastActivityAt.value
          : this.lastActivityAt,
      unreadCount: data.unreadCount.present
          ? data.unreadCount.value
          : this.unreadCount,
      draft: data.draft.present ? data.draft.value : this.draft,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatRow(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('peerProfileKey: $peerProfileKey, ')
          ..write('circleId: $circleId, ')
          ..write('place: $place, ')
          ..write('title: $title, ')
          ..write('photoPath: $photoPath, ')
          ..write('allowVoice: $allowVoice, ')
          ..write('allowImage: $allowImage, ')
          ..write('allowFile: $allowFile, ')
          ..write('myTag: $myTag, ')
          ..write('myRole: $myRole, ')
          ..write('hideMyUsername: $hideMyUsername, ')
          ..write('isVisible: $isVisible, ')
          ..write('state: $state, ')
          ..write('sendBlocked: $sendBlocked, ')
          ..write('lastMessageId: $lastMessageId, ')
          ..write('lastActivityAt: $lastActivityAt, ')
          ..write('unreadCount: $unreadCount, ')
          ..write('draft: $draft')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    peerProfileKey,
    circleId,
    place,
    title,
    photoPath,
    allowVoice,
    allowImage,
    allowFile,
    myTag,
    myRole,
    hideMyUsername,
    isVisible,
    state,
    sendBlocked,
    lastMessageId,
    lastActivityAt,
    unreadCount,
    draft,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatRow &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.peerProfileKey == this.peerProfileKey &&
          other.circleId == this.circleId &&
          other.place == this.place &&
          other.title == this.title &&
          other.photoPath == this.photoPath &&
          other.allowVoice == this.allowVoice &&
          other.allowImage == this.allowImage &&
          other.allowFile == this.allowFile &&
          other.myTag == this.myTag &&
          other.myRole == this.myRole &&
          other.hideMyUsername == this.hideMyUsername &&
          other.isVisible == this.isVisible &&
          other.state == this.state &&
          other.sendBlocked == this.sendBlocked &&
          other.lastMessageId == this.lastMessageId &&
          other.lastActivityAt == this.lastActivityAt &&
          other.unreadCount == this.unreadCount &&
          other.draft == this.draft);
}

class ChatsCompanion extends UpdateCompanion<ChatRow> {
  final Value<String> id;
  final Value<String> kind;
  final Value<String?> peerProfileKey;
  final Value<String?> circleId;
  final Value<String> place;
  final Value<String?> title;
  final Value<String?> photoPath;
  final Value<bool> allowVoice;
  final Value<bool> allowImage;
  final Value<bool> allowFile;
  final Value<String?> myTag;
  final Value<String?> myRole;
  final Value<bool> hideMyUsername;
  final Value<bool> isVisible;
  final Value<String> state;
  final Value<String?> sendBlocked;
  final Value<String?> lastMessageId;
  final Value<DateTime?> lastActivityAt;
  final Value<int> unreadCount;
  final Value<String?> draft;
  final Value<int> rowid;
  const ChatsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.peerProfileKey = const Value.absent(),
    this.circleId = const Value.absent(),
    this.place = const Value.absent(),
    this.title = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.allowVoice = const Value.absent(),
    this.allowImage = const Value.absent(),
    this.allowFile = const Value.absent(),
    this.myTag = const Value.absent(),
    this.myRole = const Value.absent(),
    this.hideMyUsername = const Value.absent(),
    this.isVisible = const Value.absent(),
    this.state = const Value.absent(),
    this.sendBlocked = const Value.absent(),
    this.lastMessageId = const Value.absent(),
    this.lastActivityAt = const Value.absent(),
    this.unreadCount = const Value.absent(),
    this.draft = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChatsCompanion.insert({
    required String id,
    required String kind,
    this.peerProfileKey = const Value.absent(),
    this.circleId = const Value.absent(),
    required String place,
    this.title = const Value.absent(),
    this.photoPath = const Value.absent(),
    required bool allowVoice,
    required bool allowImage,
    required bool allowFile,
    this.myTag = const Value.absent(),
    this.myRole = const Value.absent(),
    required bool hideMyUsername,
    required bool isVisible,
    required String state,
    this.sendBlocked = const Value.absent(),
    this.lastMessageId = const Value.absent(),
    this.lastActivityAt = const Value.absent(),
    required int unreadCount,
    this.draft = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       place = Value(place),
       allowVoice = Value(allowVoice),
       allowImage = Value(allowImage),
       allowFile = Value(allowFile),
       hideMyUsername = Value(hideMyUsername),
       isVisible = Value(isVisible),
       state = Value(state),
       unreadCount = Value(unreadCount);
  static Insertable<ChatRow> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? peerProfileKey,
    Expression<String>? circleId,
    Expression<String>? place,
    Expression<String>? title,
    Expression<String>? photoPath,
    Expression<bool>? allowVoice,
    Expression<bool>? allowImage,
    Expression<bool>? allowFile,
    Expression<String>? myTag,
    Expression<String>? myRole,
    Expression<bool>? hideMyUsername,
    Expression<bool>? isVisible,
    Expression<String>? state,
    Expression<String>? sendBlocked,
    Expression<String>? lastMessageId,
    Expression<DateTime>? lastActivityAt,
    Expression<int>? unreadCount,
    Expression<String>? draft,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (peerProfileKey != null) 'peer_profile_key': peerProfileKey,
      if (circleId != null) 'circle_id': circleId,
      if (place != null) 'place': place,
      if (title != null) 'title': title,
      if (photoPath != null) 'photo_path': photoPath,
      if (allowVoice != null) 'allow_voice': allowVoice,
      if (allowImage != null) 'allow_image': allowImage,
      if (allowFile != null) 'allow_file': allowFile,
      if (myTag != null) 'my_tag': myTag,
      if (myRole != null) 'my_role': myRole,
      if (hideMyUsername != null) 'hide_my_username': hideMyUsername,
      if (isVisible != null) 'is_visible': isVisible,
      if (state != null) 'state': state,
      if (sendBlocked != null) 'send_blocked': sendBlocked,
      if (lastMessageId != null) 'last_message_id': lastMessageId,
      if (lastActivityAt != null) 'last_activity_at': lastActivityAt,
      if (unreadCount != null) 'unread_count': unreadCount,
      if (draft != null) 'draft': draft,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChatsCompanion copyWith({
    Value<String>? id,
    Value<String>? kind,
    Value<String?>? peerProfileKey,
    Value<String?>? circleId,
    Value<String>? place,
    Value<String?>? title,
    Value<String?>? photoPath,
    Value<bool>? allowVoice,
    Value<bool>? allowImage,
    Value<bool>? allowFile,
    Value<String?>? myTag,
    Value<String?>? myRole,
    Value<bool>? hideMyUsername,
    Value<bool>? isVisible,
    Value<String>? state,
    Value<String?>? sendBlocked,
    Value<String?>? lastMessageId,
    Value<DateTime?>? lastActivityAt,
    Value<int>? unreadCount,
    Value<String?>? draft,
    Value<int>? rowid,
  }) {
    return ChatsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      peerProfileKey: peerProfileKey ?? this.peerProfileKey,
      circleId: circleId ?? this.circleId,
      place: place ?? this.place,
      title: title ?? this.title,
      photoPath: photoPath ?? this.photoPath,
      allowVoice: allowVoice ?? this.allowVoice,
      allowImage: allowImage ?? this.allowImage,
      allowFile: allowFile ?? this.allowFile,
      myTag: myTag ?? this.myTag,
      myRole: myRole ?? this.myRole,
      hideMyUsername: hideMyUsername ?? this.hideMyUsername,
      isVisible: isVisible ?? this.isVisible,
      state: state ?? this.state,
      sendBlocked: sendBlocked ?? this.sendBlocked,
      lastMessageId: lastMessageId ?? this.lastMessageId,
      lastActivityAt: lastActivityAt ?? this.lastActivityAt,
      unreadCount: unreadCount ?? this.unreadCount,
      draft: draft ?? this.draft,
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
    if (peerProfileKey.present) {
      map['peer_profile_key'] = Variable<String>(peerProfileKey.value);
    }
    if (circleId.present) {
      map['circle_id'] = Variable<String>(circleId.value);
    }
    if (place.present) {
      map['place'] = Variable<String>(place.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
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
    if (myTag.present) {
      map['my_tag'] = Variable<String>(myTag.value);
    }
    if (myRole.present) {
      map['my_role'] = Variable<String>(myRole.value);
    }
    if (hideMyUsername.present) {
      map['hide_my_username'] = Variable<bool>(hideMyUsername.value);
    }
    if (isVisible.present) {
      map['is_visible'] = Variable<bool>(isVisible.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (sendBlocked.present) {
      map['send_blocked'] = Variable<String>(sendBlocked.value);
    }
    if (lastMessageId.present) {
      map['last_message_id'] = Variable<String>(lastMessageId.value);
    }
    if (lastActivityAt.present) {
      map['last_activity_at'] = Variable<DateTime>(lastActivityAt.value);
    }
    if (unreadCount.present) {
      map['unread_count'] = Variable<int>(unreadCount.value);
    }
    if (draft.present) {
      map['draft'] = Variable<String>(draft.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('peerProfileKey: $peerProfileKey, ')
          ..write('circleId: $circleId, ')
          ..write('place: $place, ')
          ..write('title: $title, ')
          ..write('photoPath: $photoPath, ')
          ..write('allowVoice: $allowVoice, ')
          ..write('allowImage: $allowImage, ')
          ..write('allowFile: $allowFile, ')
          ..write('myTag: $myTag, ')
          ..write('myRole: $myRole, ')
          ..write('hideMyUsername: $hideMyUsername, ')
          ..write('isVisible: $isVisible, ')
          ..write('state: $state, ')
          ..write('sendBlocked: $sendBlocked, ')
          ..write('lastMessageId: $lastMessageId, ')
          ..write('lastActivityAt: $lastActivityAt, ')
          ..write('unreadCount: $unreadCount, ')
          ..write('draft: $draft, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChatMembersTable extends ChatMembers
    with TableInfo<$ChatMembersTable, ChatMemberRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatMembersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _chatIdMeta = const VerificationMeta('chatId');
  @override
  late final GeneratedColumn<String> chatId = GeneratedColumn<String>(
    'chat_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chats (id)',
    ),
  );
  static const VerificationMeta _memberTagMeta = const VerificationMeta(
    'memberTag',
  );
  @override
  late final GeneratedColumn<String> memberTag = GeneratedColumn<String>(
    'member_tag',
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
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _joinedAtMeta = const VerificationMeta(
    'joinedAt',
  );
  @override
  late final GeneratedColumn<DateTime> joinedAt = GeneratedColumn<DateTime>(
    'joined_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _leftAtMeta = const VerificationMeta('leftAt');
  @override
  late final GeneratedColumn<DateTime> leftAt = GeneratedColumn<DateTime>(
    'left_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    chatId,
    memberTag,
    profileKey,
    role,
    joinedAt,
    leftAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chat_members';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChatMemberRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('chat_id')) {
      context.handle(
        _chatIdMeta,
        chatId.isAcceptableOrUnknown(data['chat_id']!, _chatIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chatIdMeta);
    }
    if (data.containsKey('member_tag')) {
      context.handle(
        _memberTagMeta,
        memberTag.isAcceptableOrUnknown(data['member_tag']!, _memberTagMeta),
      );
    } else if (isInserting) {
      context.missing(_memberTagMeta);
    }
    if (data.containsKey('profile_key')) {
      context.handle(
        _profileKeyMeta,
        profileKey.isAcceptableOrUnknown(data['profile_key']!, _profileKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_profileKeyMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('joined_at')) {
      context.handle(
        _joinedAtMeta,
        joinedAt.isAcceptableOrUnknown(data['joined_at']!, _joinedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_joinedAtMeta);
    }
    if (data.containsKey('left_at')) {
      context.handle(
        _leftAtMeta,
        leftAt.isAcceptableOrUnknown(data['left_at']!, _leftAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {chatId, memberTag};
  @override
  ChatMemberRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatMemberRow(
      chatId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chat_id'],
      )!,
      memberTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_tag'],
      )!,
      profileKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_key'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      joinedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}joined_at'],
      )!,
      leftAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}left_at'],
      ),
    );
  }

  @override
  $ChatMembersTable createAlias(String alias) {
    return $ChatMembersTable(attachedDatabase, alias);
  }
}

class ChatMemberRow extends DataClass implements Insertable<ChatMemberRow> {
  final String chatId;
  final String memberTag;
  final String profileKey;
  final String role;
  final DateTime joinedAt;
  final DateTime? leftAt;
  const ChatMemberRow({
    required this.chatId,
    required this.memberTag,
    required this.profileKey,
    required this.role,
    required this.joinedAt,
    this.leftAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['chat_id'] = Variable<String>(chatId);
    map['member_tag'] = Variable<String>(memberTag);
    map['profile_key'] = Variable<String>(profileKey);
    map['role'] = Variable<String>(role);
    map['joined_at'] = Variable<DateTime>(joinedAt);
    if (!nullToAbsent || leftAt != null) {
      map['left_at'] = Variable<DateTime>(leftAt);
    }
    return map;
  }

  ChatMembersCompanion toCompanion(bool nullToAbsent) {
    return ChatMembersCompanion(
      chatId: Value(chatId),
      memberTag: Value(memberTag),
      profileKey: Value(profileKey),
      role: Value(role),
      joinedAt: Value(joinedAt),
      leftAt: leftAt == null && nullToAbsent
          ? const Value.absent()
          : Value(leftAt),
    );
  }

  factory ChatMemberRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatMemberRow(
      chatId: serializer.fromJson<String>(json['chatId']),
      memberTag: serializer.fromJson<String>(json['memberTag']),
      profileKey: serializer.fromJson<String>(json['profileKey']),
      role: serializer.fromJson<String>(json['role']),
      joinedAt: serializer.fromJson<DateTime>(json['joinedAt']),
      leftAt: serializer.fromJson<DateTime?>(json['leftAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'chatId': serializer.toJson<String>(chatId),
      'memberTag': serializer.toJson<String>(memberTag),
      'profileKey': serializer.toJson<String>(profileKey),
      'role': serializer.toJson<String>(role),
      'joinedAt': serializer.toJson<DateTime>(joinedAt),
      'leftAt': serializer.toJson<DateTime?>(leftAt),
    };
  }

  ChatMemberRow copyWith({
    String? chatId,
    String? memberTag,
    String? profileKey,
    String? role,
    DateTime? joinedAt,
    Value<DateTime?> leftAt = const Value.absent(),
  }) => ChatMemberRow(
    chatId: chatId ?? this.chatId,
    memberTag: memberTag ?? this.memberTag,
    profileKey: profileKey ?? this.profileKey,
    role: role ?? this.role,
    joinedAt: joinedAt ?? this.joinedAt,
    leftAt: leftAt.present ? leftAt.value : this.leftAt,
  );
  ChatMemberRow copyWithCompanion(ChatMembersCompanion data) {
    return ChatMemberRow(
      chatId: data.chatId.present ? data.chatId.value : this.chatId,
      memberTag: data.memberTag.present ? data.memberTag.value : this.memberTag,
      profileKey: data.profileKey.present
          ? data.profileKey.value
          : this.profileKey,
      role: data.role.present ? data.role.value : this.role,
      joinedAt: data.joinedAt.present ? data.joinedAt.value : this.joinedAt,
      leftAt: data.leftAt.present ? data.leftAt.value : this.leftAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatMemberRow(')
          ..write('chatId: $chatId, ')
          ..write('memberTag: $memberTag, ')
          ..write('profileKey: $profileKey, ')
          ..write('role: $role, ')
          ..write('joinedAt: $joinedAt, ')
          ..write('leftAt: $leftAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(chatId, memberTag, profileKey, role, joinedAt, leftAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatMemberRow &&
          other.chatId == this.chatId &&
          other.memberTag == this.memberTag &&
          other.profileKey == this.profileKey &&
          other.role == this.role &&
          other.joinedAt == this.joinedAt &&
          other.leftAt == this.leftAt);
}

class ChatMembersCompanion extends UpdateCompanion<ChatMemberRow> {
  final Value<String> chatId;
  final Value<String> memberTag;
  final Value<String> profileKey;
  final Value<String> role;
  final Value<DateTime> joinedAt;
  final Value<DateTime?> leftAt;
  final Value<int> rowid;
  const ChatMembersCompanion({
    this.chatId = const Value.absent(),
    this.memberTag = const Value.absent(),
    this.profileKey = const Value.absent(),
    this.role = const Value.absent(),
    this.joinedAt = const Value.absent(),
    this.leftAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChatMembersCompanion.insert({
    required String chatId,
    required String memberTag,
    required String profileKey,
    required String role,
    required DateTime joinedAt,
    this.leftAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : chatId = Value(chatId),
       memberTag = Value(memberTag),
       profileKey = Value(profileKey),
       role = Value(role),
       joinedAt = Value(joinedAt);
  static Insertable<ChatMemberRow> custom({
    Expression<String>? chatId,
    Expression<String>? memberTag,
    Expression<String>? profileKey,
    Expression<String>? role,
    Expression<DateTime>? joinedAt,
    Expression<DateTime>? leftAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (chatId != null) 'chat_id': chatId,
      if (memberTag != null) 'member_tag': memberTag,
      if (profileKey != null) 'profile_key': profileKey,
      if (role != null) 'role': role,
      if (joinedAt != null) 'joined_at': joinedAt,
      if (leftAt != null) 'left_at': leftAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChatMembersCompanion copyWith({
    Value<String>? chatId,
    Value<String>? memberTag,
    Value<String>? profileKey,
    Value<String>? role,
    Value<DateTime>? joinedAt,
    Value<DateTime?>? leftAt,
    Value<int>? rowid,
  }) {
    return ChatMembersCompanion(
      chatId: chatId ?? this.chatId,
      memberTag: memberTag ?? this.memberTag,
      profileKey: profileKey ?? this.profileKey,
      role: role ?? this.role,
      joinedAt: joinedAt ?? this.joinedAt,
      leftAt: leftAt ?? this.leftAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (chatId.present) {
      map['chat_id'] = Variable<String>(chatId.value);
    }
    if (memberTag.present) {
      map['member_tag'] = Variable<String>(memberTag.value);
    }
    if (profileKey.present) {
      map['profile_key'] = Variable<String>(profileKey.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (joinedAt.present) {
      map['joined_at'] = Variable<DateTime>(joinedAt.value);
    }
    if (leftAt.present) {
      map['left_at'] = Variable<DateTime>(leftAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatMembersCompanion(')
          ..write('chatId: $chatId, ')
          ..write('memberTag: $memberTag, ')
          ..write('profileKey: $profileKey, ')
          ..write('role: $role, ')
          ..write('joinedAt: $joinedAt, ')
          ..write('leftAt: $leftAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MediaFilesTable extends MediaFiles
    with TableInfo<$MediaFilesTable, MediaFileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MediaFilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _mediaIdMeta = const VerificationMeta(
    'mediaId',
  );
  @override
  late final GeneratedColumn<String> mediaId = GeneratedColumn<String>(
    'media_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileKeyMeta = const VerificationMeta(
    'fileKey',
  );
  @override
  late final GeneratedColumn<Uint8List> fileKey = GeneratedColumn<Uint8List>(
    'file_key',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileHashMeta = const VerificationMeta(
    'fileHash',
  );
  @override
  late final GeneratedColumn<Uint8List> fileHash = GeneratedColumn<Uint8List>(
    'file_hash',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _widthMeta = const VerificationMeta('width');
  @override
  late final GeneratedColumn<int> width = GeneratedColumn<int>(
    'width',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<int> height = GeneratedColumn<int>(
    'height',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
    'expires_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    mediaId,
    fileKey,
    fileHash,
    mimeType,
    fileName,
    sizeBytes,
    durationMs,
    width,
    height,
    localPath,
    state,
    expiresAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media_files';
  @override
  VerificationContext validateIntegrity(
    Insertable<MediaFileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('media_id')) {
      context.handle(
        _mediaIdMeta,
        mediaId.isAcceptableOrUnknown(data['media_id']!, _mediaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mediaIdMeta);
    }
    if (data.containsKey('file_key')) {
      context.handle(
        _fileKeyMeta,
        fileKey.isAcceptableOrUnknown(data['file_key']!, _fileKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_fileKeyMeta);
    }
    if (data.containsKey('file_hash')) {
      context.handle(
        _fileHashMeta,
        fileHash.isAcceptableOrUnknown(data['file_hash']!, _fileHashMeta),
      );
    } else if (isInserting) {
      context.missing(_fileHashMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mimeTypeMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('width')) {
      context.handle(
        _widthMeta,
        width.isAcceptableOrUnknown(data['width']!, _widthMeta),
      );
    }
    if (data.containsKey('height')) {
      context.handle(
        _heightMeta,
        height.isAcceptableOrUnknown(data['height']!, _heightMeta),
      );
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {mediaId};
  @override
  MediaFileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaFileRow(
      mediaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_id'],
      )!,
      fileKey: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}file_key'],
      )!,
      fileHash: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}file_hash'],
      )!,
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      ),
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      ),
      width: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}width'],
      ),
      height: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}height'],
      ),
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      ),
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expires_at'],
      )!,
    );
  }

  @override
  $MediaFilesTable createAlias(String alias) {
    return $MediaFilesTable(attachedDatabase, alias);
  }
}

class MediaFileRow extends DataClass implements Insertable<MediaFileRow> {
  final String mediaId;
  final Uint8List fileKey;
  final Uint8List fileHash;
  final String mimeType;
  final String? fileName;
  final int sizeBytes;
  final int? durationMs;
  final int? width;
  final int? height;
  final String? localPath;
  final String state;
  final DateTime expiresAt;
  const MediaFileRow({
    required this.mediaId,
    required this.fileKey,
    required this.fileHash,
    required this.mimeType,
    this.fileName,
    required this.sizeBytes,
    this.durationMs,
    this.width,
    this.height,
    this.localPath,
    required this.state,
    required this.expiresAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['media_id'] = Variable<String>(mediaId);
    map['file_key'] = Variable<Uint8List>(fileKey);
    map['file_hash'] = Variable<Uint8List>(fileHash);
    map['mime_type'] = Variable<String>(mimeType);
    if (!nullToAbsent || fileName != null) {
      map['file_name'] = Variable<String>(fileName);
    }
    map['size_bytes'] = Variable<int>(sizeBytes);
    if (!nullToAbsent || durationMs != null) {
      map['duration_ms'] = Variable<int>(durationMs);
    }
    if (!nullToAbsent || width != null) {
      map['width'] = Variable<int>(width);
    }
    if (!nullToAbsent || height != null) {
      map['height'] = Variable<int>(height);
    }
    if (!nullToAbsent || localPath != null) {
      map['local_path'] = Variable<String>(localPath);
    }
    map['state'] = Variable<String>(state);
    map['expires_at'] = Variable<DateTime>(expiresAt);
    return map;
  }

  MediaFilesCompanion toCompanion(bool nullToAbsent) {
    return MediaFilesCompanion(
      mediaId: Value(mediaId),
      fileKey: Value(fileKey),
      fileHash: Value(fileHash),
      mimeType: Value(mimeType),
      fileName: fileName == null && nullToAbsent
          ? const Value.absent()
          : Value(fileName),
      sizeBytes: Value(sizeBytes),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      width: width == null && nullToAbsent
          ? const Value.absent()
          : Value(width),
      height: height == null && nullToAbsent
          ? const Value.absent()
          : Value(height),
      localPath: localPath == null && nullToAbsent
          ? const Value.absent()
          : Value(localPath),
      state: Value(state),
      expiresAt: Value(expiresAt),
    );
  }

  factory MediaFileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MediaFileRow(
      mediaId: serializer.fromJson<String>(json['mediaId']),
      fileKey: serializer.fromJson<Uint8List>(json['fileKey']),
      fileHash: serializer.fromJson<Uint8List>(json['fileHash']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      fileName: serializer.fromJson<String?>(json['fileName']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      durationMs: serializer.fromJson<int?>(json['durationMs']),
      width: serializer.fromJson<int?>(json['width']),
      height: serializer.fromJson<int?>(json['height']),
      localPath: serializer.fromJson<String?>(json['localPath']),
      state: serializer.fromJson<String>(json['state']),
      expiresAt: serializer.fromJson<DateTime>(json['expiresAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'mediaId': serializer.toJson<String>(mediaId),
      'fileKey': serializer.toJson<Uint8List>(fileKey),
      'fileHash': serializer.toJson<Uint8List>(fileHash),
      'mimeType': serializer.toJson<String>(mimeType),
      'fileName': serializer.toJson<String?>(fileName),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'durationMs': serializer.toJson<int?>(durationMs),
      'width': serializer.toJson<int?>(width),
      'height': serializer.toJson<int?>(height),
      'localPath': serializer.toJson<String?>(localPath),
      'state': serializer.toJson<String>(state),
      'expiresAt': serializer.toJson<DateTime>(expiresAt),
    };
  }

  MediaFileRow copyWith({
    String? mediaId,
    Uint8List? fileKey,
    Uint8List? fileHash,
    String? mimeType,
    Value<String?> fileName = const Value.absent(),
    int? sizeBytes,
    Value<int?> durationMs = const Value.absent(),
    Value<int?> width = const Value.absent(),
    Value<int?> height = const Value.absent(),
    Value<String?> localPath = const Value.absent(),
    String? state,
    DateTime? expiresAt,
  }) => MediaFileRow(
    mediaId: mediaId ?? this.mediaId,
    fileKey: fileKey ?? this.fileKey,
    fileHash: fileHash ?? this.fileHash,
    mimeType: mimeType ?? this.mimeType,
    fileName: fileName.present ? fileName.value : this.fileName,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    durationMs: durationMs.present ? durationMs.value : this.durationMs,
    width: width.present ? width.value : this.width,
    height: height.present ? height.value : this.height,
    localPath: localPath.present ? localPath.value : this.localPath,
    state: state ?? this.state,
    expiresAt: expiresAt ?? this.expiresAt,
  );
  MediaFileRow copyWithCompanion(MediaFilesCompanion data) {
    return MediaFileRow(
      mediaId: data.mediaId.present ? data.mediaId.value : this.mediaId,
      fileKey: data.fileKey.present ? data.fileKey.value : this.fileKey,
      fileHash: data.fileHash.present ? data.fileHash.value : this.fileHash,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      width: data.width.present ? data.width.value : this.width,
      height: data.height.present ? data.height.value : this.height,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      state: data.state.present ? data.state.value : this.state,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MediaFileRow(')
          ..write('mediaId: $mediaId, ')
          ..write('fileKey: $fileKey, ')
          ..write('fileHash: $fileHash, ')
          ..write('mimeType: $mimeType, ')
          ..write('fileName: $fileName, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('durationMs: $durationMs, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('localPath: $localPath, ')
          ..write('state: $state, ')
          ..write('expiresAt: $expiresAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    mediaId,
    $driftBlobEquality.hash(fileKey),
    $driftBlobEquality.hash(fileHash),
    mimeType,
    fileName,
    sizeBytes,
    durationMs,
    width,
    height,
    localPath,
    state,
    expiresAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaFileRow &&
          other.mediaId == this.mediaId &&
          $driftBlobEquality.equals(other.fileKey, this.fileKey) &&
          $driftBlobEquality.equals(other.fileHash, this.fileHash) &&
          other.mimeType == this.mimeType &&
          other.fileName == this.fileName &&
          other.sizeBytes == this.sizeBytes &&
          other.durationMs == this.durationMs &&
          other.width == this.width &&
          other.height == this.height &&
          other.localPath == this.localPath &&
          other.state == this.state &&
          other.expiresAt == this.expiresAt);
}

class MediaFilesCompanion extends UpdateCompanion<MediaFileRow> {
  final Value<String> mediaId;
  final Value<Uint8List> fileKey;
  final Value<Uint8List> fileHash;
  final Value<String> mimeType;
  final Value<String?> fileName;
  final Value<int> sizeBytes;
  final Value<int?> durationMs;
  final Value<int?> width;
  final Value<int?> height;
  final Value<String?> localPath;
  final Value<String> state;
  final Value<DateTime> expiresAt;
  final Value<int> rowid;
  const MediaFilesCompanion({
    this.mediaId = const Value.absent(),
    this.fileKey = const Value.absent(),
    this.fileHash = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.fileName = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.localPath = const Value.absent(),
    this.state = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MediaFilesCompanion.insert({
    required String mediaId,
    required Uint8List fileKey,
    required Uint8List fileHash,
    required String mimeType,
    this.fileName = const Value.absent(),
    required int sizeBytes,
    this.durationMs = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.localPath = const Value.absent(),
    required String state,
    required DateTime expiresAt,
    this.rowid = const Value.absent(),
  }) : mediaId = Value(mediaId),
       fileKey = Value(fileKey),
       fileHash = Value(fileHash),
       mimeType = Value(mimeType),
       sizeBytes = Value(sizeBytes),
       state = Value(state),
       expiresAt = Value(expiresAt);
  static Insertable<MediaFileRow> custom({
    Expression<String>? mediaId,
    Expression<Uint8List>? fileKey,
    Expression<Uint8List>? fileHash,
    Expression<String>? mimeType,
    Expression<String>? fileName,
    Expression<int>? sizeBytes,
    Expression<int>? durationMs,
    Expression<int>? width,
    Expression<int>? height,
    Expression<String>? localPath,
    Expression<String>? state,
    Expression<DateTime>? expiresAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (mediaId != null) 'media_id': mediaId,
      if (fileKey != null) 'file_key': fileKey,
      if (fileHash != null) 'file_hash': fileHash,
      if (mimeType != null) 'mime_type': mimeType,
      if (fileName != null) 'file_name': fileName,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (durationMs != null) 'duration_ms': durationMs,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (localPath != null) 'local_path': localPath,
      if (state != null) 'state': state,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MediaFilesCompanion copyWith({
    Value<String>? mediaId,
    Value<Uint8List>? fileKey,
    Value<Uint8List>? fileHash,
    Value<String>? mimeType,
    Value<String?>? fileName,
    Value<int>? sizeBytes,
    Value<int?>? durationMs,
    Value<int?>? width,
    Value<int?>? height,
    Value<String?>? localPath,
    Value<String>? state,
    Value<DateTime>? expiresAt,
    Value<int>? rowid,
  }) {
    return MediaFilesCompanion(
      mediaId: mediaId ?? this.mediaId,
      fileKey: fileKey ?? this.fileKey,
      fileHash: fileHash ?? this.fileHash,
      mimeType: mimeType ?? this.mimeType,
      fileName: fileName ?? this.fileName,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      durationMs: durationMs ?? this.durationMs,
      width: width ?? this.width,
      height: height ?? this.height,
      localPath: localPath ?? this.localPath,
      state: state ?? this.state,
      expiresAt: expiresAt ?? this.expiresAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (mediaId.present) {
      map['media_id'] = Variable<String>(mediaId.value);
    }
    if (fileKey.present) {
      map['file_key'] = Variable<Uint8List>(fileKey.value);
    }
    if (fileHash.present) {
      map['file_hash'] = Variable<Uint8List>(fileHash.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaFilesCompanion(')
          ..write('mediaId: $mediaId, ')
          ..write('fileKey: $fileKey, ')
          ..write('fileHash: $fileHash, ')
          ..write('mimeType: $mimeType, ')
          ..write('fileName: $fileName, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('durationMs: $durationMs, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('localPath: $localPath, ')
          ..write('state: $state, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MessagesTable extends Messages
    with TableInfo<$MessagesTable, MessageRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chats (id)',
    ),
  );
  static const VerificationMeta _senderTagMeta = const VerificationMeta(
    'senderTag',
  );
  @override
  late final GeneratedColumn<String> senderTag = GeneratedColumn<String>(
    'sender_tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isMineMeta = const VerificationMeta('isMine');
  @override
  late final GeneratedColumn<bool> isMine = GeneratedColumn<bool>(
    'is_mine',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_mine" IN (0, 1))',
    ),
  );
  static const VerificationMeta _serverSeqMeta = const VerificationMeta(
    'serverSeq',
  );
  @override
  late final GeneratedColumn<int> serverSeq = GeneratedColumn<int>(
    'server_seq',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mediaIdMeta = const VerificationMeta(
    'mediaId',
  );
  @override
  late final GeneratedColumn<String> mediaId = GeneratedColumn<String>(
    'media_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES media_files (media_id)',
    ),
  );
  static const VerificationMeta _sentAtMeta = const VerificationMeta('sentAt');
  @override
  late final GeneratedColumn<DateTime> sentAt = GeneratedColumn<DateTime>(
    'sent_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _receivedAtMeta = const VerificationMeta(
    'receivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> receivedAt = GeneratedColumn<DateTime>(
    'received_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortKeyMeta = const VerificationMeta(
    'sortKey',
  );
  @override
  late final GeneratedColumn<int> sortKey = GeneratedColumn<int>(
    'sort_key',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _failReasonMeta = const VerificationMeta(
    'failReason',
  );
  @override
  late final GeneratedColumn<String> failReason = GeneratedColumn<String>(
    'fail_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    chatId,
    senderTag,
    isMine,
    serverSeq,
    label,
    body,
    mediaId,
    sentAt,
    receivedAt,
    sortKey,
    state,
    failReason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<MessageRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('chat_id')) {
      context.handle(
        _chatIdMeta,
        chatId.isAcceptableOrUnknown(data['chat_id']!, _chatIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chatIdMeta);
    }
    if (data.containsKey('sender_tag')) {
      context.handle(
        _senderTagMeta,
        senderTag.isAcceptableOrUnknown(data['sender_tag']!, _senderTagMeta),
      );
    } else if (isInserting) {
      context.missing(_senderTagMeta);
    }
    if (data.containsKey('is_mine')) {
      context.handle(
        _isMineMeta,
        isMine.isAcceptableOrUnknown(data['is_mine']!, _isMineMeta),
      );
    } else if (isInserting) {
      context.missing(_isMineMeta);
    }
    if (data.containsKey('server_seq')) {
      context.handle(
        _serverSeqMeta,
        serverSeq.isAcceptableOrUnknown(data['server_seq']!, _serverSeqMeta),
      );
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    }
    if (data.containsKey('media_id')) {
      context.handle(
        _mediaIdMeta,
        mediaId.isAcceptableOrUnknown(data['media_id']!, _mediaIdMeta),
      );
    }
    if (data.containsKey('sent_at')) {
      context.handle(
        _sentAtMeta,
        sentAt.isAcceptableOrUnknown(data['sent_at']!, _sentAtMeta),
      );
    }
    if (data.containsKey('received_at')) {
      context.handle(
        _receivedAtMeta,
        receivedAt.isAcceptableOrUnknown(data['received_at']!, _receivedAtMeta),
      );
    }
    if (data.containsKey('sort_key')) {
      context.handle(
        _sortKeyMeta,
        sortKey.isAcceptableOrUnknown(data['sort_key']!, _sortKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_sortKeyMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('fail_reason')) {
      context.handle(
        _failReasonMeta,
        failReason.isAcceptableOrUnknown(data['fail_reason']!, _failReasonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MessageRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessageRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      chatId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chat_id'],
      )!,
      senderTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sender_tag'],
      )!,
      isMine: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_mine'],
      )!,
      serverSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_seq'],
      ),
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      ),
      mediaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_id'],
      ),
      sentAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}sent_at'],
      ),
      receivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}received_at'],
      ),
      sortKey: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_key'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      failReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fail_reason'],
      ),
    );
  }

  @override
  $MessagesTable createAlias(String alias) {
    return $MessagesTable(attachedDatabase, alias);
  }
}

class MessageRow extends DataClass implements Insertable<MessageRow> {
  final String id;
  final String chatId;
  final String senderTag;
  final bool isMine;
  final int? serverSeq;
  final String label;
  final String? body;
  final String? mediaId;
  final DateTime? sentAt;
  final DateTime? receivedAt;
  final int sortKey;
  final String state;
  final String? failReason;
  const MessageRow({
    required this.id,
    required this.chatId,
    required this.senderTag,
    required this.isMine,
    this.serverSeq,
    required this.label,
    this.body,
    this.mediaId,
    this.sentAt,
    this.receivedAt,
    required this.sortKey,
    required this.state,
    this.failReason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['chat_id'] = Variable<String>(chatId);
    map['sender_tag'] = Variable<String>(senderTag);
    map['is_mine'] = Variable<bool>(isMine);
    if (!nullToAbsent || serverSeq != null) {
      map['server_seq'] = Variable<int>(serverSeq);
    }
    map['label'] = Variable<String>(label);
    if (!nullToAbsent || body != null) {
      map['body'] = Variable<String>(body);
    }
    if (!nullToAbsent || mediaId != null) {
      map['media_id'] = Variable<String>(mediaId);
    }
    if (!nullToAbsent || sentAt != null) {
      map['sent_at'] = Variable<DateTime>(sentAt);
    }
    if (!nullToAbsent || receivedAt != null) {
      map['received_at'] = Variable<DateTime>(receivedAt);
    }
    map['sort_key'] = Variable<int>(sortKey);
    map['state'] = Variable<String>(state);
    if (!nullToAbsent || failReason != null) {
      map['fail_reason'] = Variable<String>(failReason);
    }
    return map;
  }

  MessagesCompanion toCompanion(bool nullToAbsent) {
    return MessagesCompanion(
      id: Value(id),
      chatId: Value(chatId),
      senderTag: Value(senderTag),
      isMine: Value(isMine),
      serverSeq: serverSeq == null && nullToAbsent
          ? const Value.absent()
          : Value(serverSeq),
      label: Value(label),
      body: body == null && nullToAbsent ? const Value.absent() : Value(body),
      mediaId: mediaId == null && nullToAbsent
          ? const Value.absent()
          : Value(mediaId),
      sentAt: sentAt == null && nullToAbsent
          ? const Value.absent()
          : Value(sentAt),
      receivedAt: receivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(receivedAt),
      sortKey: Value(sortKey),
      state: Value(state),
      failReason: failReason == null && nullToAbsent
          ? const Value.absent()
          : Value(failReason),
    );
  }

  factory MessageRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessageRow(
      id: serializer.fromJson<String>(json['id']),
      chatId: serializer.fromJson<String>(json['chatId']),
      senderTag: serializer.fromJson<String>(json['senderTag']),
      isMine: serializer.fromJson<bool>(json['isMine']),
      serverSeq: serializer.fromJson<int?>(json['serverSeq']),
      label: serializer.fromJson<String>(json['label']),
      body: serializer.fromJson<String?>(json['body']),
      mediaId: serializer.fromJson<String?>(json['mediaId']),
      sentAt: serializer.fromJson<DateTime?>(json['sentAt']),
      receivedAt: serializer.fromJson<DateTime?>(json['receivedAt']),
      sortKey: serializer.fromJson<int>(json['sortKey']),
      state: serializer.fromJson<String>(json['state']),
      failReason: serializer.fromJson<String?>(json['failReason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'chatId': serializer.toJson<String>(chatId),
      'senderTag': serializer.toJson<String>(senderTag),
      'isMine': serializer.toJson<bool>(isMine),
      'serverSeq': serializer.toJson<int?>(serverSeq),
      'label': serializer.toJson<String>(label),
      'body': serializer.toJson<String?>(body),
      'mediaId': serializer.toJson<String?>(mediaId),
      'sentAt': serializer.toJson<DateTime?>(sentAt),
      'receivedAt': serializer.toJson<DateTime?>(receivedAt),
      'sortKey': serializer.toJson<int>(sortKey),
      'state': serializer.toJson<String>(state),
      'failReason': serializer.toJson<String?>(failReason),
    };
  }

  MessageRow copyWith({
    String? id,
    String? chatId,
    String? senderTag,
    bool? isMine,
    Value<int?> serverSeq = const Value.absent(),
    String? label,
    Value<String?> body = const Value.absent(),
    Value<String?> mediaId = const Value.absent(),
    Value<DateTime?> sentAt = const Value.absent(),
    Value<DateTime?> receivedAt = const Value.absent(),
    int? sortKey,
    String? state,
    Value<String?> failReason = const Value.absent(),
  }) => MessageRow(
    id: id ?? this.id,
    chatId: chatId ?? this.chatId,
    senderTag: senderTag ?? this.senderTag,
    isMine: isMine ?? this.isMine,
    serverSeq: serverSeq.present ? serverSeq.value : this.serverSeq,
    label: label ?? this.label,
    body: body.present ? body.value : this.body,
    mediaId: mediaId.present ? mediaId.value : this.mediaId,
    sentAt: sentAt.present ? sentAt.value : this.sentAt,
    receivedAt: receivedAt.present ? receivedAt.value : this.receivedAt,
    sortKey: sortKey ?? this.sortKey,
    state: state ?? this.state,
    failReason: failReason.present ? failReason.value : this.failReason,
  );
  MessageRow copyWithCompanion(MessagesCompanion data) {
    return MessageRow(
      id: data.id.present ? data.id.value : this.id,
      chatId: data.chatId.present ? data.chatId.value : this.chatId,
      senderTag: data.senderTag.present ? data.senderTag.value : this.senderTag,
      isMine: data.isMine.present ? data.isMine.value : this.isMine,
      serverSeq: data.serverSeq.present ? data.serverSeq.value : this.serverSeq,
      label: data.label.present ? data.label.value : this.label,
      body: data.body.present ? data.body.value : this.body,
      mediaId: data.mediaId.present ? data.mediaId.value : this.mediaId,
      sentAt: data.sentAt.present ? data.sentAt.value : this.sentAt,
      receivedAt: data.receivedAt.present
          ? data.receivedAt.value
          : this.receivedAt,
      sortKey: data.sortKey.present ? data.sortKey.value : this.sortKey,
      state: data.state.present ? data.state.value : this.state,
      failReason: data.failReason.present
          ? data.failReason.value
          : this.failReason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageRow(')
          ..write('id: $id, ')
          ..write('chatId: $chatId, ')
          ..write('senderTag: $senderTag, ')
          ..write('isMine: $isMine, ')
          ..write('serverSeq: $serverSeq, ')
          ..write('label: $label, ')
          ..write('body: $body, ')
          ..write('mediaId: $mediaId, ')
          ..write('sentAt: $sentAt, ')
          ..write('receivedAt: $receivedAt, ')
          ..write('sortKey: $sortKey, ')
          ..write('state: $state, ')
          ..write('failReason: $failReason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    chatId,
    senderTag,
    isMine,
    serverSeq,
    label,
    body,
    mediaId,
    sentAt,
    receivedAt,
    sortKey,
    state,
    failReason,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageRow &&
          other.id == this.id &&
          other.chatId == this.chatId &&
          other.senderTag == this.senderTag &&
          other.isMine == this.isMine &&
          other.serverSeq == this.serverSeq &&
          other.label == this.label &&
          other.body == this.body &&
          other.mediaId == this.mediaId &&
          other.sentAt == this.sentAt &&
          other.receivedAt == this.receivedAt &&
          other.sortKey == this.sortKey &&
          other.state == this.state &&
          other.failReason == this.failReason);
}

class MessagesCompanion extends UpdateCompanion<MessageRow> {
  final Value<String> id;
  final Value<String> chatId;
  final Value<String> senderTag;
  final Value<bool> isMine;
  final Value<int?> serverSeq;
  final Value<String> label;
  final Value<String?> body;
  final Value<String?> mediaId;
  final Value<DateTime?> sentAt;
  final Value<DateTime?> receivedAt;
  final Value<int> sortKey;
  final Value<String> state;
  final Value<String?> failReason;
  final Value<int> rowid;
  const MessagesCompanion({
    this.id = const Value.absent(),
    this.chatId = const Value.absent(),
    this.senderTag = const Value.absent(),
    this.isMine = const Value.absent(),
    this.serverSeq = const Value.absent(),
    this.label = const Value.absent(),
    this.body = const Value.absent(),
    this.mediaId = const Value.absent(),
    this.sentAt = const Value.absent(),
    this.receivedAt = const Value.absent(),
    this.sortKey = const Value.absent(),
    this.state = const Value.absent(),
    this.failReason = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MessagesCompanion.insert({
    required String id,
    required String chatId,
    required String senderTag,
    required bool isMine,
    this.serverSeq = const Value.absent(),
    required String label,
    this.body = const Value.absent(),
    this.mediaId = const Value.absent(),
    this.sentAt = const Value.absent(),
    this.receivedAt = const Value.absent(),
    required int sortKey,
    required String state,
    this.failReason = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       chatId = Value(chatId),
       senderTag = Value(senderTag),
       isMine = Value(isMine),
       label = Value(label),
       sortKey = Value(sortKey),
       state = Value(state);
  static Insertable<MessageRow> custom({
    Expression<String>? id,
    Expression<String>? chatId,
    Expression<String>? senderTag,
    Expression<bool>? isMine,
    Expression<int>? serverSeq,
    Expression<String>? label,
    Expression<String>? body,
    Expression<String>? mediaId,
    Expression<DateTime>? sentAt,
    Expression<DateTime>? receivedAt,
    Expression<int>? sortKey,
    Expression<String>? state,
    Expression<String>? failReason,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chatId != null) 'chat_id': chatId,
      if (senderTag != null) 'sender_tag': senderTag,
      if (isMine != null) 'is_mine': isMine,
      if (serverSeq != null) 'server_seq': serverSeq,
      if (label != null) 'label': label,
      if (body != null) 'body': body,
      if (mediaId != null) 'media_id': mediaId,
      if (sentAt != null) 'sent_at': sentAt,
      if (receivedAt != null) 'received_at': receivedAt,
      if (sortKey != null) 'sort_key': sortKey,
      if (state != null) 'state': state,
      if (failReason != null) 'fail_reason': failReason,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MessagesCompanion copyWith({
    Value<String>? id,
    Value<String>? chatId,
    Value<String>? senderTag,
    Value<bool>? isMine,
    Value<int?>? serverSeq,
    Value<String>? label,
    Value<String?>? body,
    Value<String?>? mediaId,
    Value<DateTime?>? sentAt,
    Value<DateTime?>? receivedAt,
    Value<int>? sortKey,
    Value<String>? state,
    Value<String?>? failReason,
    Value<int>? rowid,
  }) {
    return MessagesCompanion(
      id: id ?? this.id,
      chatId: chatId ?? this.chatId,
      senderTag: senderTag ?? this.senderTag,
      isMine: isMine ?? this.isMine,
      serverSeq: serverSeq ?? this.serverSeq,
      label: label ?? this.label,
      body: body ?? this.body,
      mediaId: mediaId ?? this.mediaId,
      sentAt: sentAt ?? this.sentAt,
      receivedAt: receivedAt ?? this.receivedAt,
      sortKey: sortKey ?? this.sortKey,
      state: state ?? this.state,
      failReason: failReason ?? this.failReason,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (chatId.present) {
      map['chat_id'] = Variable<String>(chatId.value);
    }
    if (senderTag.present) {
      map['sender_tag'] = Variable<String>(senderTag.value);
    }
    if (isMine.present) {
      map['is_mine'] = Variable<bool>(isMine.value);
    }
    if (serverSeq.present) {
      map['server_seq'] = Variable<int>(serverSeq.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (mediaId.present) {
      map['media_id'] = Variable<String>(mediaId.value);
    }
    if (sentAt.present) {
      map['sent_at'] = Variable<DateTime>(sentAt.value);
    }
    if (receivedAt.present) {
      map['received_at'] = Variable<DateTime>(receivedAt.value);
    }
    if (sortKey.present) {
      map['sort_key'] = Variable<int>(sortKey.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (failReason.present) {
      map['fail_reason'] = Variable<String>(failReason.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessagesCompanion(')
          ..write('id: $id, ')
          ..write('chatId: $chatId, ')
          ..write('senderTag: $senderTag, ')
          ..write('isMine: $isMine, ')
          ..write('serverSeq: $serverSeq, ')
          ..write('label: $label, ')
          ..write('body: $body, ')
          ..write('mediaId: $mediaId, ')
          ..write('sentAt: $sentAt, ')
          ..write('receivedAt: $receivedAt, ')
          ..write('sortKey: $sortKey, ')
          ..write('state: $state, ')
          ..write('failReason: $failReason, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutboxTable extends Outbox with TableInfo<$OutboxTable, OutboxRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutboxTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _messageIdMeta = const VerificationMeta(
    'messageId',
  );
  @override
  late final GeneratedColumn<String> messageId = GeneratedColumn<String>(
    'message_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES messages (id)',
    ),
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextAttemptAtMeta = const VerificationMeta(
    'nextAttemptAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextAttemptAt =
      GeneratedColumn<DateTime>(
        'next_attempt_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _uploadDoneMeta = const VerificationMeta(
    'uploadDone',
  );
  @override
  late final GeneratedColumn<bool> uploadDone = GeneratedColumn<bool>(
    'upload_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("upload_done" IN (0, 1))',
    ),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    messageId,
    attempts,
    nextAttemptAt,
    uploadDone,
    lastError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outbox';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutboxRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('message_id')) {
      context.handle(
        _messageIdMeta,
        messageId.isAcceptableOrUnknown(data['message_id']!, _messageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messageIdMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    } else if (isInserting) {
      context.missing(_attemptsMeta);
    }
    if (data.containsKey('next_attempt_at')) {
      context.handle(
        _nextAttemptAtMeta,
        nextAttemptAt.isAcceptableOrUnknown(
          data['next_attempt_at']!,
          _nextAttemptAtMeta,
        ),
      );
    }
    if (data.containsKey('upload_done')) {
      context.handle(
        _uploadDoneMeta,
        uploadDone.isAcceptableOrUnknown(data['upload_done']!, _uploadDoneMeta),
      );
    } else if (isInserting) {
      context.missing(_uploadDoneMeta);
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {messageId};
  @override
  OutboxRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutboxRow(
      messageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message_id'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      nextAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_attempt_at'],
      ),
      uploadDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}upload_done'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
    );
  }

  @override
  $OutboxTable createAlias(String alias) {
    return $OutboxTable(attachedDatabase, alias);
  }
}

class OutboxRow extends DataClass implements Insertable<OutboxRow> {
  final String messageId;
  final int attempts;
  final DateTime? nextAttemptAt;
  final bool uploadDone;
  final String? lastError;
  const OutboxRow({
    required this.messageId,
    required this.attempts,
    this.nextAttemptAt,
    required this.uploadDone,
    this.lastError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['message_id'] = Variable<String>(messageId);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || nextAttemptAt != null) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt);
    }
    map['upload_done'] = Variable<bool>(uploadDone);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    return map;
  }

  OutboxCompanion toCompanion(bool nullToAbsent) {
    return OutboxCompanion(
      messageId: Value(messageId),
      attempts: Value(attempts),
      nextAttemptAt: nextAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextAttemptAt),
      uploadDone: Value(uploadDone),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
    );
  }

  factory OutboxRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutboxRow(
      messageId: serializer.fromJson<String>(json['messageId']),
      attempts: serializer.fromJson<int>(json['attempts']),
      nextAttemptAt: serializer.fromJson<DateTime?>(json['nextAttemptAt']),
      uploadDone: serializer.fromJson<bool>(json['uploadDone']),
      lastError: serializer.fromJson<String?>(json['lastError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'messageId': serializer.toJson<String>(messageId),
      'attempts': serializer.toJson<int>(attempts),
      'nextAttemptAt': serializer.toJson<DateTime?>(nextAttemptAt),
      'uploadDone': serializer.toJson<bool>(uploadDone),
      'lastError': serializer.toJson<String?>(lastError),
    };
  }

  OutboxRow copyWith({
    String? messageId,
    int? attempts,
    Value<DateTime?> nextAttemptAt = const Value.absent(),
    bool? uploadDone,
    Value<String?> lastError = const Value.absent(),
  }) => OutboxRow(
    messageId: messageId ?? this.messageId,
    attempts: attempts ?? this.attempts,
    nextAttemptAt: nextAttemptAt.present
        ? nextAttemptAt.value
        : this.nextAttemptAt,
    uploadDone: uploadDone ?? this.uploadDone,
    lastError: lastError.present ? lastError.value : this.lastError,
  );
  OutboxRow copyWithCompanion(OutboxCompanion data) {
    return OutboxRow(
      messageId: data.messageId.present ? data.messageId.value : this.messageId,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      nextAttemptAt: data.nextAttemptAt.present
          ? data.nextAttemptAt.value
          : this.nextAttemptAt,
      uploadDone: data.uploadDone.present
          ? data.uploadDone.value
          : this.uploadDone,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutboxRow(')
          ..write('messageId: $messageId, ')
          ..write('attempts: $attempts, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('uploadDone: $uploadDone, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(messageId, attempts, nextAttemptAt, uploadDone, lastError);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutboxRow &&
          other.messageId == this.messageId &&
          other.attempts == this.attempts &&
          other.nextAttemptAt == this.nextAttemptAt &&
          other.uploadDone == this.uploadDone &&
          other.lastError == this.lastError);
}

class OutboxCompanion extends UpdateCompanion<OutboxRow> {
  final Value<String> messageId;
  final Value<int> attempts;
  final Value<DateTime?> nextAttemptAt;
  final Value<bool> uploadDone;
  final Value<String?> lastError;
  final Value<int> rowid;
  const OutboxCompanion({
    this.messageId = const Value.absent(),
    this.attempts = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    this.uploadDone = const Value.absent(),
    this.lastError = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutboxCompanion.insert({
    required String messageId,
    required int attempts,
    this.nextAttemptAt = const Value.absent(),
    required bool uploadDone,
    this.lastError = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : messageId = Value(messageId),
       attempts = Value(attempts),
       uploadDone = Value(uploadDone);
  static Insertable<OutboxRow> custom({
    Expression<String>? messageId,
    Expression<int>? attempts,
    Expression<DateTime>? nextAttemptAt,
    Expression<bool>? uploadDone,
    Expression<String>? lastError,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (messageId != null) 'message_id': messageId,
      if (attempts != null) 'attempts': attempts,
      if (nextAttemptAt != null) 'next_attempt_at': nextAttemptAt,
      if (uploadDone != null) 'upload_done': uploadDone,
      if (lastError != null) 'last_error': lastError,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutboxCompanion copyWith({
    Value<String>? messageId,
    Value<int>? attempts,
    Value<DateTime?>? nextAttemptAt,
    Value<bool>? uploadDone,
    Value<String?>? lastError,
    Value<int>? rowid,
  }) {
    return OutboxCompanion(
      messageId: messageId ?? this.messageId,
      attempts: attempts ?? this.attempts,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      uploadDone: uploadDone ?? this.uploadDone,
      lastError: lastError ?? this.lastError,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (messageId.present) {
      map['message_id'] = Variable<String>(messageId.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (nextAttemptAt.present) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt.value);
    }
    if (uploadDone.present) {
      map['upload_done'] = Variable<bool>(uploadDone.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutboxCompanion(')
          ..write('messageId: $messageId, ')
          ..write('attempts: $attempts, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('uploadDone: $uploadDone, ')
          ..write('lastError: $lastError, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChatKeysTable extends ChatKeys
    with TableInfo<$ChatKeysTable, ChatKeyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatKeysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _chatIdMeta = const VerificationMeta('chatId');
  @override
  late final GeneratedColumn<String> chatId = GeneratedColumn<String>(
    'chat_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chats (id)',
    ),
  );
  static const VerificationMeta _generationMeta = const VerificationMeta(
    'generation',
  );
  @override
  late final GeneratedColumn<int> generation = GeneratedColumn<int>(
    'generation',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cryptoGroupIdMeta = const VerificationMeta(
    'cryptoGroupId',
  );
  @override
  late final GeneratedColumn<Uint8List> cryptoGroupId =
      GeneratedColumn<Uint8List>(
        'crypto_group_id',
        aliasedName,
        false,
        type: DriftSqlType.blob,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _epochMeta = const VerificationMeta('epoch');
  @override
  late final GeneratedColumn<int> epoch = GeneratedColumn<int>(
    'epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCurrentMeta = const VerificationMeta(
    'isCurrent',
  );
  @override
  late final GeneratedColumn<bool> isCurrent = GeneratedColumn<bool>(
    'is_current',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_current" IN (0, 1))',
    ),
  );
  static const VerificationMeta _mySignerMeta = const VerificationMeta(
    'mySigner',
  );
  @override
  late final GeneratedColumn<Uint8List> mySigner = GeneratedColumn<Uint8List>(
    'my_signer',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hasOldKeysMeta = const VerificationMeta(
    'hasOldKeys',
  );
  @override
  late final GeneratedColumn<bool> hasOldKeys = GeneratedColumn<bool>(
    'has_old_keys',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_old_keys" IN (0, 1))',
    ),
  );
  static const VerificationMeta _needsRejoinMeta = const VerificationMeta(
    'needsRejoin',
  );
  @override
  late final GeneratedColumn<bool> needsRejoin = GeneratedColumn<bool>(
    'needs_rejoin',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("needs_rejoin" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    chatId,
    generation,
    cryptoGroupId,
    epoch,
    isCurrent,
    mySigner,
    hasOldKeys,
    needsRejoin,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chat_keys';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChatKeyRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('chat_id')) {
      context.handle(
        _chatIdMeta,
        chatId.isAcceptableOrUnknown(data['chat_id']!, _chatIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chatIdMeta);
    }
    if (data.containsKey('generation')) {
      context.handle(
        _generationMeta,
        generation.isAcceptableOrUnknown(data['generation']!, _generationMeta),
      );
    } else if (isInserting) {
      context.missing(_generationMeta);
    }
    if (data.containsKey('crypto_group_id')) {
      context.handle(
        _cryptoGroupIdMeta,
        cryptoGroupId.isAcceptableOrUnknown(
          data['crypto_group_id']!,
          _cryptoGroupIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cryptoGroupIdMeta);
    }
    if (data.containsKey('epoch')) {
      context.handle(
        _epochMeta,
        epoch.isAcceptableOrUnknown(data['epoch']!, _epochMeta),
      );
    } else if (isInserting) {
      context.missing(_epochMeta);
    }
    if (data.containsKey('is_current')) {
      context.handle(
        _isCurrentMeta,
        isCurrent.isAcceptableOrUnknown(data['is_current']!, _isCurrentMeta),
      );
    } else if (isInserting) {
      context.missing(_isCurrentMeta);
    }
    if (data.containsKey('my_signer')) {
      context.handle(
        _mySignerMeta,
        mySigner.isAcceptableOrUnknown(data['my_signer']!, _mySignerMeta),
      );
    } else if (isInserting) {
      context.missing(_mySignerMeta);
    }
    if (data.containsKey('has_old_keys')) {
      context.handle(
        _hasOldKeysMeta,
        hasOldKeys.isAcceptableOrUnknown(
          data['has_old_keys']!,
          _hasOldKeysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hasOldKeysMeta);
    }
    if (data.containsKey('needs_rejoin')) {
      context.handle(
        _needsRejoinMeta,
        needsRejoin.isAcceptableOrUnknown(
          data['needs_rejoin']!,
          _needsRejoinMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_needsRejoinMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {chatId, generation};
  @override
  ChatKeyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatKeyRow(
      chatId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chat_id'],
      )!,
      generation: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}generation'],
      )!,
      cryptoGroupId: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}crypto_group_id'],
      )!,
      epoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}epoch'],
      )!,
      isCurrent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_current'],
      )!,
      mySigner: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}my_signer'],
      )!,
      hasOldKeys: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_old_keys'],
      )!,
      needsRejoin: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}needs_rejoin'],
      )!,
    );
  }

  @override
  $ChatKeysTable createAlias(String alias) {
    return $ChatKeysTable(attachedDatabase, alias);
  }
}

class ChatKeyRow extends DataClass implements Insertable<ChatKeyRow> {
  final String chatId;
  final int generation;
  final Uint8List cryptoGroupId;
  final int epoch;
  final bool isCurrent;
  final Uint8List mySigner;
  final bool hasOldKeys;
  final bool needsRejoin;
  const ChatKeyRow({
    required this.chatId,
    required this.generation,
    required this.cryptoGroupId,
    required this.epoch,
    required this.isCurrent,
    required this.mySigner,
    required this.hasOldKeys,
    required this.needsRejoin,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['chat_id'] = Variable<String>(chatId);
    map['generation'] = Variable<int>(generation);
    map['crypto_group_id'] = Variable<Uint8List>(cryptoGroupId);
    map['epoch'] = Variable<int>(epoch);
    map['is_current'] = Variable<bool>(isCurrent);
    map['my_signer'] = Variable<Uint8List>(mySigner);
    map['has_old_keys'] = Variable<bool>(hasOldKeys);
    map['needs_rejoin'] = Variable<bool>(needsRejoin);
    return map;
  }

  ChatKeysCompanion toCompanion(bool nullToAbsent) {
    return ChatKeysCompanion(
      chatId: Value(chatId),
      generation: Value(generation),
      cryptoGroupId: Value(cryptoGroupId),
      epoch: Value(epoch),
      isCurrent: Value(isCurrent),
      mySigner: Value(mySigner),
      hasOldKeys: Value(hasOldKeys),
      needsRejoin: Value(needsRejoin),
    );
  }

  factory ChatKeyRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatKeyRow(
      chatId: serializer.fromJson<String>(json['chatId']),
      generation: serializer.fromJson<int>(json['generation']),
      cryptoGroupId: serializer.fromJson<Uint8List>(json['cryptoGroupId']),
      epoch: serializer.fromJson<int>(json['epoch']),
      isCurrent: serializer.fromJson<bool>(json['isCurrent']),
      mySigner: serializer.fromJson<Uint8List>(json['mySigner']),
      hasOldKeys: serializer.fromJson<bool>(json['hasOldKeys']),
      needsRejoin: serializer.fromJson<bool>(json['needsRejoin']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'chatId': serializer.toJson<String>(chatId),
      'generation': serializer.toJson<int>(generation),
      'cryptoGroupId': serializer.toJson<Uint8List>(cryptoGroupId),
      'epoch': serializer.toJson<int>(epoch),
      'isCurrent': serializer.toJson<bool>(isCurrent),
      'mySigner': serializer.toJson<Uint8List>(mySigner),
      'hasOldKeys': serializer.toJson<bool>(hasOldKeys),
      'needsRejoin': serializer.toJson<bool>(needsRejoin),
    };
  }

  ChatKeyRow copyWith({
    String? chatId,
    int? generation,
    Uint8List? cryptoGroupId,
    int? epoch,
    bool? isCurrent,
    Uint8List? mySigner,
    bool? hasOldKeys,
    bool? needsRejoin,
  }) => ChatKeyRow(
    chatId: chatId ?? this.chatId,
    generation: generation ?? this.generation,
    cryptoGroupId: cryptoGroupId ?? this.cryptoGroupId,
    epoch: epoch ?? this.epoch,
    isCurrent: isCurrent ?? this.isCurrent,
    mySigner: mySigner ?? this.mySigner,
    hasOldKeys: hasOldKeys ?? this.hasOldKeys,
    needsRejoin: needsRejoin ?? this.needsRejoin,
  );
  ChatKeyRow copyWithCompanion(ChatKeysCompanion data) {
    return ChatKeyRow(
      chatId: data.chatId.present ? data.chatId.value : this.chatId,
      generation: data.generation.present
          ? data.generation.value
          : this.generation,
      cryptoGroupId: data.cryptoGroupId.present
          ? data.cryptoGroupId.value
          : this.cryptoGroupId,
      epoch: data.epoch.present ? data.epoch.value : this.epoch,
      isCurrent: data.isCurrent.present ? data.isCurrent.value : this.isCurrent,
      mySigner: data.mySigner.present ? data.mySigner.value : this.mySigner,
      hasOldKeys: data.hasOldKeys.present
          ? data.hasOldKeys.value
          : this.hasOldKeys,
      needsRejoin: data.needsRejoin.present
          ? data.needsRejoin.value
          : this.needsRejoin,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatKeyRow(')
          ..write('chatId: $chatId, ')
          ..write('generation: $generation, ')
          ..write('cryptoGroupId: $cryptoGroupId, ')
          ..write('epoch: $epoch, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('mySigner: $mySigner, ')
          ..write('hasOldKeys: $hasOldKeys, ')
          ..write('needsRejoin: $needsRejoin')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    chatId,
    generation,
    $driftBlobEquality.hash(cryptoGroupId),
    epoch,
    isCurrent,
    $driftBlobEquality.hash(mySigner),
    hasOldKeys,
    needsRejoin,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatKeyRow &&
          other.chatId == this.chatId &&
          other.generation == this.generation &&
          $driftBlobEquality.equals(other.cryptoGroupId, this.cryptoGroupId) &&
          other.epoch == this.epoch &&
          other.isCurrent == this.isCurrent &&
          $driftBlobEquality.equals(other.mySigner, this.mySigner) &&
          other.hasOldKeys == this.hasOldKeys &&
          other.needsRejoin == this.needsRejoin);
}

class ChatKeysCompanion extends UpdateCompanion<ChatKeyRow> {
  final Value<String> chatId;
  final Value<int> generation;
  final Value<Uint8List> cryptoGroupId;
  final Value<int> epoch;
  final Value<bool> isCurrent;
  final Value<Uint8List> mySigner;
  final Value<bool> hasOldKeys;
  final Value<bool> needsRejoin;
  final Value<int> rowid;
  const ChatKeysCompanion({
    this.chatId = const Value.absent(),
    this.generation = const Value.absent(),
    this.cryptoGroupId = const Value.absent(),
    this.epoch = const Value.absent(),
    this.isCurrent = const Value.absent(),
    this.mySigner = const Value.absent(),
    this.hasOldKeys = const Value.absent(),
    this.needsRejoin = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChatKeysCompanion.insert({
    required String chatId,
    required int generation,
    required Uint8List cryptoGroupId,
    required int epoch,
    required bool isCurrent,
    required Uint8List mySigner,
    required bool hasOldKeys,
    required bool needsRejoin,
    this.rowid = const Value.absent(),
  }) : chatId = Value(chatId),
       generation = Value(generation),
       cryptoGroupId = Value(cryptoGroupId),
       epoch = Value(epoch),
       isCurrent = Value(isCurrent),
       mySigner = Value(mySigner),
       hasOldKeys = Value(hasOldKeys),
       needsRejoin = Value(needsRejoin);
  static Insertable<ChatKeyRow> custom({
    Expression<String>? chatId,
    Expression<int>? generation,
    Expression<Uint8List>? cryptoGroupId,
    Expression<int>? epoch,
    Expression<bool>? isCurrent,
    Expression<Uint8List>? mySigner,
    Expression<bool>? hasOldKeys,
    Expression<bool>? needsRejoin,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (chatId != null) 'chat_id': chatId,
      if (generation != null) 'generation': generation,
      if (cryptoGroupId != null) 'crypto_group_id': cryptoGroupId,
      if (epoch != null) 'epoch': epoch,
      if (isCurrent != null) 'is_current': isCurrent,
      if (mySigner != null) 'my_signer': mySigner,
      if (hasOldKeys != null) 'has_old_keys': hasOldKeys,
      if (needsRejoin != null) 'needs_rejoin': needsRejoin,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChatKeysCompanion copyWith({
    Value<String>? chatId,
    Value<int>? generation,
    Value<Uint8List>? cryptoGroupId,
    Value<int>? epoch,
    Value<bool>? isCurrent,
    Value<Uint8List>? mySigner,
    Value<bool>? hasOldKeys,
    Value<bool>? needsRejoin,
    Value<int>? rowid,
  }) {
    return ChatKeysCompanion(
      chatId: chatId ?? this.chatId,
      generation: generation ?? this.generation,
      cryptoGroupId: cryptoGroupId ?? this.cryptoGroupId,
      epoch: epoch ?? this.epoch,
      isCurrent: isCurrent ?? this.isCurrent,
      mySigner: mySigner ?? this.mySigner,
      hasOldKeys: hasOldKeys ?? this.hasOldKeys,
      needsRejoin: needsRejoin ?? this.needsRejoin,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (chatId.present) {
      map['chat_id'] = Variable<String>(chatId.value);
    }
    if (generation.present) {
      map['generation'] = Variable<int>(generation.value);
    }
    if (cryptoGroupId.present) {
      map['crypto_group_id'] = Variable<Uint8List>(cryptoGroupId.value);
    }
    if (epoch.present) {
      map['epoch'] = Variable<int>(epoch.value);
    }
    if (isCurrent.present) {
      map['is_current'] = Variable<bool>(isCurrent.value);
    }
    if (mySigner.present) {
      map['my_signer'] = Variable<Uint8List>(mySigner.value);
    }
    if (hasOldKeys.present) {
      map['has_old_keys'] = Variable<bool>(hasOldKeys.value);
    }
    if (needsRejoin.present) {
      map['needs_rejoin'] = Variable<bool>(needsRejoin.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatKeysCompanion(')
          ..write('chatId: $chatId, ')
          ..write('generation: $generation, ')
          ..write('cryptoGroupId: $cryptoGroupId, ')
          ..write('epoch: $epoch, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('mySigner: $mySigner, ')
          ..write('hasOldKeys: $hasOldKeys, ')
          ..write('needsRejoin: $needsRejoin, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UsedInvitesTable extends UsedInvites
    with TableInfo<$UsedInvitesTable, UsedInviteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsedInvitesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _oneTimePublicKeyMeta = const VerificationMeta(
    'oneTimePublicKey',
  );
  @override
  late final GeneratedColumn<Uint8List> oneTimePublicKey =
      GeneratedColumn<Uint8List>(
        'one_time_public_key',
        aliasedName,
        false,
        type: DriftSqlType.blob,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _chatIdMeta = const VerificationMeta('chatId');
  @override
  late final GeneratedColumn<String> chatId = GeneratedColumn<String>(
    'chat_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [oneTimePublicKey, chatId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'used_invites';
  @override
  VerificationContext validateIntegrity(
    Insertable<UsedInviteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('one_time_public_key')) {
      context.handle(
        _oneTimePublicKeyMeta,
        oneTimePublicKey.isAcceptableOrUnknown(
          data['one_time_public_key']!,
          _oneTimePublicKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_oneTimePublicKeyMeta);
    }
    if (data.containsKey('chat_id')) {
      context.handle(
        _chatIdMeta,
        chatId.isAcceptableOrUnknown(data['chat_id']!, _chatIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chatIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {oneTimePublicKey};
  @override
  UsedInviteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UsedInviteRow(
      oneTimePublicKey: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}one_time_public_key'],
      )!,
      chatId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chat_id'],
      )!,
    );
  }

  @override
  $UsedInvitesTable createAlias(String alias) {
    return $UsedInvitesTable(attachedDatabase, alias);
  }
}

class UsedInviteRow extends DataClass implements Insertable<UsedInviteRow> {
  final Uint8List oneTimePublicKey;
  final String chatId;
  const UsedInviteRow({required this.oneTimePublicKey, required this.chatId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['one_time_public_key'] = Variable<Uint8List>(oneTimePublicKey);
    map['chat_id'] = Variable<String>(chatId);
    return map;
  }

  UsedInvitesCompanion toCompanion(bool nullToAbsent) {
    return UsedInvitesCompanion(
      oneTimePublicKey: Value(oneTimePublicKey),
      chatId: Value(chatId),
    );
  }

  factory UsedInviteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UsedInviteRow(
      oneTimePublicKey: serializer.fromJson<Uint8List>(
        json['oneTimePublicKey'],
      ),
      chatId: serializer.fromJson<String>(json['chatId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'oneTimePublicKey': serializer.toJson<Uint8List>(oneTimePublicKey),
      'chatId': serializer.toJson<String>(chatId),
    };
  }

  UsedInviteRow copyWith({Uint8List? oneTimePublicKey, String? chatId}) =>
      UsedInviteRow(
        oneTimePublicKey: oneTimePublicKey ?? this.oneTimePublicKey,
        chatId: chatId ?? this.chatId,
      );
  UsedInviteRow copyWithCompanion(UsedInvitesCompanion data) {
    return UsedInviteRow(
      oneTimePublicKey: data.oneTimePublicKey.present
          ? data.oneTimePublicKey.value
          : this.oneTimePublicKey,
      chatId: data.chatId.present ? data.chatId.value : this.chatId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UsedInviteRow(')
          ..write('oneTimePublicKey: $oneTimePublicKey, ')
          ..write('chatId: $chatId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash($driftBlobEquality.hash(oneTimePublicKey), chatId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UsedInviteRow &&
          $driftBlobEquality.equals(
            other.oneTimePublicKey,
            this.oneTimePublicKey,
          ) &&
          other.chatId == this.chatId);
}

class UsedInvitesCompanion extends UpdateCompanion<UsedInviteRow> {
  final Value<Uint8List> oneTimePublicKey;
  final Value<String> chatId;
  final Value<int> rowid;
  const UsedInvitesCompanion({
    this.oneTimePublicKey = const Value.absent(),
    this.chatId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsedInvitesCompanion.insert({
    required Uint8List oneTimePublicKey,
    required String chatId,
    this.rowid = const Value.absent(),
  }) : oneTimePublicKey = Value(oneTimePublicKey),
       chatId = Value(chatId);
  static Insertable<UsedInviteRow> custom({
    Expression<Uint8List>? oneTimePublicKey,
    Expression<String>? chatId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (oneTimePublicKey != null) 'one_time_public_key': oneTimePublicKey,
      if (chatId != null) 'chat_id': chatId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsedInvitesCompanion copyWith({
    Value<Uint8List>? oneTimePublicKey,
    Value<String>? chatId,
    Value<int>? rowid,
  }) {
    return UsedInvitesCompanion(
      oneTimePublicKey: oneTimePublicKey ?? this.oneTimePublicKey,
      chatId: chatId ?? this.chatId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (oneTimePublicKey.present) {
      map['one_time_public_key'] = Variable<Uint8List>(oneTimePublicKey.value);
    }
    if (chatId.present) {
      map['chat_id'] = Variable<String>(chatId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsedInvitesCompanion(')
          ..write('oneTimePublicKey: $oneTimePublicKey, ')
          ..write('chatId: $chatId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PendingInviteKeysTable extends PendingInviteKeys
    with TableInfo<$PendingInviteKeysTable, PendingInviteKeyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingInviteKeysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _inviteIdMeta = const VerificationMeta(
    'inviteId',
  );
  @override
  late final GeneratedColumn<String> inviteId = GeneratedColumn<String>(
    'invite_id',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _signedInviteMeta = const VerificationMeta(
    'signedInvite',
  );
  @override
  late final GeneratedColumn<Uint8List> signedInvite =
      GeneratedColumn<Uint8List>(
        'signed_invite',
        aliasedName,
        false,
        type: DriftSqlType.blob,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _oneTimePrivateKeyMeta = const VerificationMeta(
    'oneTimePrivateKey',
  );
  @override
  late final GeneratedColumn<Uint8List> oneTimePrivateKey =
      GeneratedColumn<Uint8List>(
        'one_time_private_key',
        aliasedName,
        false,
        type: DriftSqlType.blob,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
    'expires_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    inviteId,
    chatId,
    signedInvite,
    oneTimePrivateKey,
    expiresAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_invite_keys';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingInviteKeyRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('invite_id')) {
      context.handle(
        _inviteIdMeta,
        inviteId.isAcceptableOrUnknown(data['invite_id']!, _inviteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_inviteIdMeta);
    }
    if (data.containsKey('chat_id')) {
      context.handle(
        _chatIdMeta,
        chatId.isAcceptableOrUnknown(data['chat_id']!, _chatIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chatIdMeta);
    }
    if (data.containsKey('signed_invite')) {
      context.handle(
        _signedInviteMeta,
        signedInvite.isAcceptableOrUnknown(
          data['signed_invite']!,
          _signedInviteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_signedInviteMeta);
    }
    if (data.containsKey('one_time_private_key')) {
      context.handle(
        _oneTimePrivateKeyMeta,
        oneTimePrivateKey.isAcceptableOrUnknown(
          data['one_time_private_key']!,
          _oneTimePrivateKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_oneTimePrivateKeyMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {inviteId};
  @override
  PendingInviteKeyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingInviteKeyRow(
      inviteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invite_id'],
      )!,
      chatId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chat_id'],
      )!,
      signedInvite: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}signed_invite'],
      )!,
      oneTimePrivateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}one_time_private_key'],
      )!,
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expires_at'],
      )!,
    );
  }

  @override
  $PendingInviteKeysTable createAlias(String alias) {
    return $PendingInviteKeysTable(attachedDatabase, alias);
  }
}

class PendingInviteKeyRow extends DataClass
    implements Insertable<PendingInviteKeyRow> {
  final String inviteId;
  final String chatId;
  final Uint8List signedInvite;
  final Uint8List oneTimePrivateKey;
  final DateTime expiresAt;
  const PendingInviteKeyRow({
    required this.inviteId,
    required this.chatId,
    required this.signedInvite,
    required this.oneTimePrivateKey,
    required this.expiresAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['invite_id'] = Variable<String>(inviteId);
    map['chat_id'] = Variable<String>(chatId);
    map['signed_invite'] = Variable<Uint8List>(signedInvite);
    map['one_time_private_key'] = Variable<Uint8List>(oneTimePrivateKey);
    map['expires_at'] = Variable<DateTime>(expiresAt);
    return map;
  }

  PendingInviteKeysCompanion toCompanion(bool nullToAbsent) {
    return PendingInviteKeysCompanion(
      inviteId: Value(inviteId),
      chatId: Value(chatId),
      signedInvite: Value(signedInvite),
      oneTimePrivateKey: Value(oneTimePrivateKey),
      expiresAt: Value(expiresAt),
    );
  }

  factory PendingInviteKeyRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingInviteKeyRow(
      inviteId: serializer.fromJson<String>(json['inviteId']),
      chatId: serializer.fromJson<String>(json['chatId']),
      signedInvite: serializer.fromJson<Uint8List>(json['signedInvite']),
      oneTimePrivateKey: serializer.fromJson<Uint8List>(
        json['oneTimePrivateKey'],
      ),
      expiresAt: serializer.fromJson<DateTime>(json['expiresAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'inviteId': serializer.toJson<String>(inviteId),
      'chatId': serializer.toJson<String>(chatId),
      'signedInvite': serializer.toJson<Uint8List>(signedInvite),
      'oneTimePrivateKey': serializer.toJson<Uint8List>(oneTimePrivateKey),
      'expiresAt': serializer.toJson<DateTime>(expiresAt),
    };
  }

  PendingInviteKeyRow copyWith({
    String? inviteId,
    String? chatId,
    Uint8List? signedInvite,
    Uint8List? oneTimePrivateKey,
    DateTime? expiresAt,
  }) => PendingInviteKeyRow(
    inviteId: inviteId ?? this.inviteId,
    chatId: chatId ?? this.chatId,
    signedInvite: signedInvite ?? this.signedInvite,
    oneTimePrivateKey: oneTimePrivateKey ?? this.oneTimePrivateKey,
    expiresAt: expiresAt ?? this.expiresAt,
  );
  PendingInviteKeyRow copyWithCompanion(PendingInviteKeysCompanion data) {
    return PendingInviteKeyRow(
      inviteId: data.inviteId.present ? data.inviteId.value : this.inviteId,
      chatId: data.chatId.present ? data.chatId.value : this.chatId,
      signedInvite: data.signedInvite.present
          ? data.signedInvite.value
          : this.signedInvite,
      oneTimePrivateKey: data.oneTimePrivateKey.present
          ? data.oneTimePrivateKey.value
          : this.oneTimePrivateKey,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingInviteKeyRow(')
          ..write('inviteId: $inviteId, ')
          ..write('chatId: $chatId, ')
          ..write('signedInvite: $signedInvite, ')
          ..write('oneTimePrivateKey: $oneTimePrivateKey, ')
          ..write('expiresAt: $expiresAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    inviteId,
    chatId,
    $driftBlobEquality.hash(signedInvite),
    $driftBlobEquality.hash(oneTimePrivateKey),
    expiresAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingInviteKeyRow &&
          other.inviteId == this.inviteId &&
          other.chatId == this.chatId &&
          $driftBlobEquality.equals(other.signedInvite, this.signedInvite) &&
          $driftBlobEquality.equals(
            other.oneTimePrivateKey,
            this.oneTimePrivateKey,
          ) &&
          other.expiresAt == this.expiresAt);
}

class PendingInviteKeysCompanion extends UpdateCompanion<PendingInviteKeyRow> {
  final Value<String> inviteId;
  final Value<String> chatId;
  final Value<Uint8List> signedInvite;
  final Value<Uint8List> oneTimePrivateKey;
  final Value<DateTime> expiresAt;
  final Value<int> rowid;
  const PendingInviteKeysCompanion({
    this.inviteId = const Value.absent(),
    this.chatId = const Value.absent(),
    this.signedInvite = const Value.absent(),
    this.oneTimePrivateKey = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingInviteKeysCompanion.insert({
    required String inviteId,
    required String chatId,
    required Uint8List signedInvite,
    required Uint8List oneTimePrivateKey,
    required DateTime expiresAt,
    this.rowid = const Value.absent(),
  }) : inviteId = Value(inviteId),
       chatId = Value(chatId),
       signedInvite = Value(signedInvite),
       oneTimePrivateKey = Value(oneTimePrivateKey),
       expiresAt = Value(expiresAt);
  static Insertable<PendingInviteKeyRow> custom({
    Expression<String>? inviteId,
    Expression<String>? chatId,
    Expression<Uint8List>? signedInvite,
    Expression<Uint8List>? oneTimePrivateKey,
    Expression<DateTime>? expiresAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (inviteId != null) 'invite_id': inviteId,
      if (chatId != null) 'chat_id': chatId,
      if (signedInvite != null) 'signed_invite': signedInvite,
      if (oneTimePrivateKey != null) 'one_time_private_key': oneTimePrivateKey,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingInviteKeysCompanion copyWith({
    Value<String>? inviteId,
    Value<String>? chatId,
    Value<Uint8List>? signedInvite,
    Value<Uint8List>? oneTimePrivateKey,
    Value<DateTime>? expiresAt,
    Value<int>? rowid,
  }) {
    return PendingInviteKeysCompanion(
      inviteId: inviteId ?? this.inviteId,
      chatId: chatId ?? this.chatId,
      signedInvite: signedInvite ?? this.signedInvite,
      oneTimePrivateKey: oneTimePrivateKey ?? this.oneTimePrivateKey,
      expiresAt: expiresAt ?? this.expiresAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (inviteId.present) {
      map['invite_id'] = Variable<String>(inviteId.value);
    }
    if (chatId.present) {
      map['chat_id'] = Variable<String>(chatId.value);
    }
    if (signedInvite.present) {
      map['signed_invite'] = Variable<Uint8List>(signedInvite.value);
    }
    if (oneTimePrivateKey.present) {
      map['one_time_private_key'] = Variable<Uint8List>(
        oneTimePrivateKey.value,
      );
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingInviteKeysCompanion(')
          ..write('inviteId: $inviteId, ')
          ..write('chatId: $chatId, ')
          ..write('signedInvite: $signedInvite, ')
          ..write('oneTimePrivateKey: $oneTimePrivateKey, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncStateTable extends SyncState
    with TableInfo<$SyncStateTable, SyncStateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _lastEventSeqMeta = const VerificationMeta(
    'lastEventSeq',
  );
  @override
  late final GeneratedColumn<int> lastEventSeq = GeneratedColumn<int>(
    'last_event_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastFullSyncAtMeta = const VerificationMeta(
    'lastFullSyncAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastFullSyncAt =
      GeneratedColumn<DateTime>(
        'last_full_sync_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lastPushAtMeta = const VerificationMeta(
    'lastPushAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastPushAt = GeneratedColumn<DateTime>(
    'last_push_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clockOffsetMsMeta = const VerificationMeta(
    'clockOffsetMs',
  );
  @override
  late final GeneratedColumn<int> clockOffsetMs = GeneratedColumn<int>(
    'clock_offset_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    lastEventSeq,
    lastFullSyncAt,
    lastPushAt,
    clockOffsetMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncStateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('last_event_seq')) {
      context.handle(
        _lastEventSeqMeta,
        lastEventSeq.isAcceptableOrUnknown(
          data['last_event_seq']!,
          _lastEventSeqMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastEventSeqMeta);
    }
    if (data.containsKey('last_full_sync_at')) {
      context.handle(
        _lastFullSyncAtMeta,
        lastFullSyncAt.isAcceptableOrUnknown(
          data['last_full_sync_at']!,
          _lastFullSyncAtMeta,
        ),
      );
    }
    if (data.containsKey('last_push_at')) {
      context.handle(
        _lastPushAtMeta,
        lastPushAt.isAcceptableOrUnknown(
          data['last_push_at']!,
          _lastPushAtMeta,
        ),
      );
    }
    if (data.containsKey('clock_offset_ms')) {
      context.handle(
        _clockOffsetMsMeta,
        clockOffsetMs.isAcceptableOrUnknown(
          data['clock_offset_ms']!,
          _clockOffsetMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clockOffsetMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  SyncStateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncStateRow(
      lastEventSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_event_seq'],
      )!,
      lastFullSyncAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_full_sync_at'],
      ),
      lastPushAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_push_at'],
      ),
      clockOffsetMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}clock_offset_ms'],
      )!,
    );
  }

  @override
  $SyncStateTable createAlias(String alias) {
    return $SyncStateTable(attachedDatabase, alias);
  }
}

class SyncStateRow extends DataClass implements Insertable<SyncStateRow> {
  final int lastEventSeq;
  final DateTime? lastFullSyncAt;
  final DateTime? lastPushAt;
  final int clockOffsetMs;
  const SyncStateRow({
    required this.lastEventSeq,
    this.lastFullSyncAt,
    this.lastPushAt,
    required this.clockOffsetMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['last_event_seq'] = Variable<int>(lastEventSeq);
    if (!nullToAbsent || lastFullSyncAt != null) {
      map['last_full_sync_at'] = Variable<DateTime>(lastFullSyncAt);
    }
    if (!nullToAbsent || lastPushAt != null) {
      map['last_push_at'] = Variable<DateTime>(lastPushAt);
    }
    map['clock_offset_ms'] = Variable<int>(clockOffsetMs);
    return map;
  }

  SyncStateCompanion toCompanion(bool nullToAbsent) {
    return SyncStateCompanion(
      lastEventSeq: Value(lastEventSeq),
      lastFullSyncAt: lastFullSyncAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastFullSyncAt),
      lastPushAt: lastPushAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPushAt),
      clockOffsetMs: Value(clockOffsetMs),
    );
  }

  factory SyncStateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncStateRow(
      lastEventSeq: serializer.fromJson<int>(json['lastEventSeq']),
      lastFullSyncAt: serializer.fromJson<DateTime?>(json['lastFullSyncAt']),
      lastPushAt: serializer.fromJson<DateTime?>(json['lastPushAt']),
      clockOffsetMs: serializer.fromJson<int>(json['clockOffsetMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'lastEventSeq': serializer.toJson<int>(lastEventSeq),
      'lastFullSyncAt': serializer.toJson<DateTime?>(lastFullSyncAt),
      'lastPushAt': serializer.toJson<DateTime?>(lastPushAt),
      'clockOffsetMs': serializer.toJson<int>(clockOffsetMs),
    };
  }

  SyncStateRow copyWith({
    int? lastEventSeq,
    Value<DateTime?> lastFullSyncAt = const Value.absent(),
    Value<DateTime?> lastPushAt = const Value.absent(),
    int? clockOffsetMs,
  }) => SyncStateRow(
    lastEventSeq: lastEventSeq ?? this.lastEventSeq,
    lastFullSyncAt: lastFullSyncAt.present
        ? lastFullSyncAt.value
        : this.lastFullSyncAt,
    lastPushAt: lastPushAt.present ? lastPushAt.value : this.lastPushAt,
    clockOffsetMs: clockOffsetMs ?? this.clockOffsetMs,
  );
  SyncStateRow copyWithCompanion(SyncStateCompanion data) {
    return SyncStateRow(
      lastEventSeq: data.lastEventSeq.present
          ? data.lastEventSeq.value
          : this.lastEventSeq,
      lastFullSyncAt: data.lastFullSyncAt.present
          ? data.lastFullSyncAt.value
          : this.lastFullSyncAt,
      lastPushAt: data.lastPushAt.present
          ? data.lastPushAt.value
          : this.lastPushAt,
      clockOffsetMs: data.clockOffsetMs.present
          ? data.clockOffsetMs.value
          : this.clockOffsetMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateRow(')
          ..write('lastEventSeq: $lastEventSeq, ')
          ..write('lastFullSyncAt: $lastFullSyncAt, ')
          ..write('lastPushAt: $lastPushAt, ')
          ..write('clockOffsetMs: $clockOffsetMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(lastEventSeq, lastFullSyncAt, lastPushAt, clockOffsetMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncStateRow &&
          other.lastEventSeq == this.lastEventSeq &&
          other.lastFullSyncAt == this.lastFullSyncAt &&
          other.lastPushAt == this.lastPushAt &&
          other.clockOffsetMs == this.clockOffsetMs);
}

class SyncStateCompanion extends UpdateCompanion<SyncStateRow> {
  final Value<int> lastEventSeq;
  final Value<DateTime?> lastFullSyncAt;
  final Value<DateTime?> lastPushAt;
  final Value<int> clockOffsetMs;
  final Value<int> rowid;
  const SyncStateCompanion({
    this.lastEventSeq = const Value.absent(),
    this.lastFullSyncAt = const Value.absent(),
    this.lastPushAt = const Value.absent(),
    this.clockOffsetMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncStateCompanion.insert({
    required int lastEventSeq,
    this.lastFullSyncAt = const Value.absent(),
    this.lastPushAt = const Value.absent(),
    required int clockOffsetMs,
    this.rowid = const Value.absent(),
  }) : lastEventSeq = Value(lastEventSeq),
       clockOffsetMs = Value(clockOffsetMs);
  static Insertable<SyncStateRow> custom({
    Expression<int>? lastEventSeq,
    Expression<DateTime>? lastFullSyncAt,
    Expression<DateTime>? lastPushAt,
    Expression<int>? clockOffsetMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (lastEventSeq != null) 'last_event_seq': lastEventSeq,
      if (lastFullSyncAt != null) 'last_full_sync_at': lastFullSyncAt,
      if (lastPushAt != null) 'last_push_at': lastPushAt,
      if (clockOffsetMs != null) 'clock_offset_ms': clockOffsetMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncStateCompanion copyWith({
    Value<int>? lastEventSeq,
    Value<DateTime?>? lastFullSyncAt,
    Value<DateTime?>? lastPushAt,
    Value<int>? clockOffsetMs,
    Value<int>? rowid,
  }) {
    return SyncStateCompanion(
      lastEventSeq: lastEventSeq ?? this.lastEventSeq,
      lastFullSyncAt: lastFullSyncAt ?? this.lastFullSyncAt,
      lastPushAt: lastPushAt ?? this.lastPushAt,
      clockOffsetMs: clockOffsetMs ?? this.clockOffsetMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (lastEventSeq.present) {
      map['last_event_seq'] = Variable<int>(lastEventSeq.value);
    }
    if (lastFullSyncAt.present) {
      map['last_full_sync_at'] = Variable<DateTime>(lastFullSyncAt.value);
    }
    if (lastPushAt.present) {
      map['last_push_at'] = Variable<DateTime>(lastPushAt.value);
    }
    if (clockOffsetMs.present) {
      map['clock_offset_ms'] = Variable<int>(clockOffsetMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateCompanion(')
          ..write('lastEventSeq: $lastEventSeq, ')
          ..write('lastFullSyncAt: $lastFullSyncAt, ')
          ..write('lastPushAt: $lastPushAt, ')
          ..write('clockOffsetMs: $clockOffsetMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PendingConfirmsTable extends PendingConfirms
    with TableInfo<$PendingConfirmsTable, PendingConfirmRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingConfirmsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _serverSeqMeta = const VerificationMeta(
    'serverSeq',
  );
  @override
  late final GeneratedColumn<int> serverSeq = GeneratedColumn<int>(
    'server_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resultMeta = const VerificationMeta('result');
  @override
  late final GeneratedColumn<String> result = GeneratedColumn<String>(
    'result',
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
  List<GeneratedColumn> get $columns => [serverSeq, result, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_confirms';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingConfirmRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('server_seq')) {
      context.handle(
        _serverSeqMeta,
        serverSeq.isAcceptableOrUnknown(data['server_seq']!, _serverSeqMeta),
      );
    } else if (isInserting) {
      context.missing(_serverSeqMeta);
    }
    if (data.containsKey('result')) {
      context.handle(
        _resultMeta,
        result.isAcceptableOrUnknown(data['result']!, _resultMeta),
      );
    } else if (isInserting) {
      context.missing(_resultMeta);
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
  Set<GeneratedColumn> get $primaryKey => {serverSeq};
  @override
  PendingConfirmRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingConfirmRow(
      serverSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_seq'],
      )!,
      result: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}result'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PendingConfirmsTable createAlias(String alias) {
    return $PendingConfirmsTable(attachedDatabase, alias);
  }

  @override
  bool get withoutRowId => true;
}

class PendingConfirmRow extends DataClass
    implements Insertable<PendingConfirmRow> {
  final int serverSeq;
  final String result;
  final DateTime createdAt;
  const PendingConfirmRow({
    required this.serverSeq,
    required this.result,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['server_seq'] = Variable<int>(serverSeq);
    map['result'] = Variable<String>(result);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PendingConfirmsCompanion toCompanion(bool nullToAbsent) {
    return PendingConfirmsCompanion(
      serverSeq: Value(serverSeq),
      result: Value(result),
      createdAt: Value(createdAt),
    );
  }

  factory PendingConfirmRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingConfirmRow(
      serverSeq: serializer.fromJson<int>(json['serverSeq']),
      result: serializer.fromJson<String>(json['result']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'serverSeq': serializer.toJson<int>(serverSeq),
      'result': serializer.toJson<String>(result),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PendingConfirmRow copyWith({
    int? serverSeq,
    String? result,
    DateTime? createdAt,
  }) => PendingConfirmRow(
    serverSeq: serverSeq ?? this.serverSeq,
    result: result ?? this.result,
    createdAt: createdAt ?? this.createdAt,
  );
  PendingConfirmRow copyWithCompanion(PendingConfirmsCompanion data) {
    return PendingConfirmRow(
      serverSeq: data.serverSeq.present ? data.serverSeq.value : this.serverSeq,
      result: data.result.present ? data.result.value : this.result,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingConfirmRow(')
          ..write('serverSeq: $serverSeq, ')
          ..write('result: $result, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(serverSeq, result, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingConfirmRow &&
          other.serverSeq == this.serverSeq &&
          other.result == this.result &&
          other.createdAt == this.createdAt);
}

class PendingConfirmsCompanion extends UpdateCompanion<PendingConfirmRow> {
  final Value<int> serverSeq;
  final Value<String> result;
  final Value<DateTime> createdAt;
  const PendingConfirmsCompanion({
    this.serverSeq = const Value.absent(),
    this.result = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PendingConfirmsCompanion.insert({
    required int serverSeq,
    required String result,
    required DateTime createdAt,
  }) : serverSeq = Value(serverSeq),
       result = Value(result),
       createdAt = Value(createdAt);
  static Insertable<PendingConfirmRow> custom({
    Expression<int>? serverSeq,
    Expression<String>? result,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (serverSeq != null) 'server_seq': serverSeq,
      if (result != null) 'result': result,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PendingConfirmsCompanion copyWith({
    Value<int>? serverSeq,
    Value<String>? result,
    Value<DateTime>? createdAt,
  }) {
    return PendingConfirmsCompanion(
      serverSeq: serverSeq ?? this.serverSeq,
      result: result ?? this.result,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (serverSeq.present) {
      map['server_seq'] = Variable<int>(serverSeq.value);
    }
    if (result.present) {
      map['result'] = Variable<String>(result.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingConfirmsCompanion(')
          ..write('serverSeq: $serverSeq, ')
          ..write('result: $result, ')
          ..write('createdAt: $createdAt')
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
  late final $ChatsTable chats = $ChatsTable(this);
  late final $ChatMembersTable chatMembers = $ChatMembersTable(this);
  late final $MediaFilesTable mediaFiles = $MediaFilesTable(this);
  late final $MessagesTable messages = $MessagesTable(this);
  late final $OutboxTable outbox = $OutboxTable(this);
  late final $ChatKeysTable chatKeys = $ChatKeysTable(this);
  late final $UsedInvitesTable usedInvites = $UsedInvitesTable(this);
  late final $PendingInviteKeysTable pendingInviteKeys =
      $PendingInviteKeysTable(this);
  late final $SyncStateTable syncState = $SyncStateTable(this);
  late final $PendingConfirmsTable pendingConfirms = $PendingConfirmsTable(
    this,
  );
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
    chats,
    chatMembers,
    mediaFiles,
    messages,
    outbox,
    chatKeys,
    usedInvites,
    pendingInviteKeys,
    syncState,
    pendingConfirms,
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

  static MultiTypedResultKey<$ChatsTable, List<ChatRow>> _chatsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.chats,
    aliasName: 'circles__id__chats__circle_id',
  );

  $$ChatsTableProcessedTableManager get chatsRefs {
    final manager = $$ChatsTableTableManager(
      $_db,
      $_db.chats,
    ).filter((f) => f.circleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_chatsRefsTable($_db));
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

  Expression<bool> chatsRefs(
    Expression<bool> Function($$ChatsTableFilterComposer f) f,
  ) {
    final $$ChatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.circleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableFilterComposer(
            $db: $db,
            $table: $db.chats,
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

  Expression<T> chatsRefs<T extends Object>(
    Expression<T> Function($$ChatsTableAnnotationComposer a) f,
  ) {
    final $$ChatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.circleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableAnnotationComposer(
            $db: $db,
            $table: $db.chats,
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
            bool chatsRefs,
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
                chatsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (modeSchedulesRefs) db.modeSchedules,
                    if (catchUpTimesRefs) db.catchUpTimes,
                    if (contactsRefs) db.contacts,
                    if (chatsRefs) db.chats,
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
                      if (chatsRefs)
                        await $_getPrefetchedDataByColumns<
                          CircleRow,
                          $CirclesTable,
                          ChatRow,
                          $ChatsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CirclesTableReferences
                              ._chatsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CirclesTableReferences(db, table, p0).chatsRefs,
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
        bool chatsRefs,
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
typedef $$ChatsTableCreateCompanionBuilder = ChatsCompanion Function({
  required String id,
  required String kind,
  Value<String?> peerProfileKey,
  Value<String?> circleId,
  required String place,
  Value<String?> title,
  Value<String?> photoPath,
  required bool allowVoice,
  required bool allowImage,
  required bool allowFile,
  Value<String?> myTag,
  Value<String?> myRole,
  required bool hideMyUsername,
  required bool isVisible,
  required String state,
  Value<String?> sendBlocked,
  Value<String?> lastMessageId,
  Value<DateTime?> lastActivityAt,
  required int unreadCount,
  Value<String?> draft,
  Value<int> rowid,
});
typedef $$ChatsTableUpdateCompanionBuilder = ChatsCompanion Function({
  Value<String> id,
  Value<String> kind,
  Value<String?> peerProfileKey,
  Value<String?> circleId,
  Value<String> place,
  Value<String?> title,
  Value<String?> photoPath,
  Value<bool> allowVoice,
  Value<bool> allowImage,
  Value<bool> allowFile,
  Value<String?> myTag,
  Value<String?> myRole,
  Value<bool> hideMyUsername,
  Value<bool> isVisible,
  Value<String> state,
  Value<String?> sendBlocked,
  Value<String?> lastMessageId,
  Value<DateTime?> lastActivityAt,
  Value<int> unreadCount,
  Value<String?> draft,
  Value<int> rowid,
});

final class $$ChatsTableReferences
    extends BaseReferences<_$AppDatabase, $ChatsTable, ChatRow> {
  $$ChatsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CirclesTable _circleIdTable(_$AppDatabase db) =>
      db.circles.createAlias('chats__circle_id__circles__id');

  $$CirclesTableProcessedTableManager? get circleId {
    final $_column = $_itemColumn<String>('circle_id');
    if ($_column == null) return null;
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

  static MultiTypedResultKey<$ChatMembersTable, List<ChatMemberRow>>
  _chatMembersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.chatMembers,
    aliasName: 'chats__id__chat_members__chat_id',
  );

  $$ChatMembersTableProcessedTableManager get chatMembersRefs {
    final manager = $$ChatMembersTableTableManager(
      $_db,
      $_db.chatMembers,
    ).filter((f) => f.chatId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_chatMembersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MessagesTable, List<MessageRow>>
  _messagesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.messages,
    aliasName: 'chats__id__messages__chat_id',
  );

  $$MessagesTableProcessedTableManager get messagesRefs {
    final manager = $$MessagesTableTableManager(
      $_db,
      $_db.messages,
    ).filter((f) => f.chatId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_messagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ChatKeysTable, List<ChatKeyRow>>
  _chatKeysRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.chatKeys,
    aliasName: 'chats__id__chat_keys__chat_id',
  );

  $$ChatKeysTableProcessedTableManager get chatKeysRefs {
    final manager = $$ChatKeysTableTableManager(
      $_db,
      $_db.chatKeys,
    ).filter((f) => f.chatId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_chatKeysRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ChatsTableFilterComposer extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableFilterComposer({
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

  ColumnFilters<String> get peerProfileKey => $composableBuilder(
    column: $table.peerProfileKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get place => $composableBuilder(
    column: $table.place,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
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

  ColumnFilters<String> get myTag => $composableBuilder(
    column: $table.myTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get myRole => $composableBuilder(
    column: $table.myRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hideMyUsername => $composableBuilder(
    column: $table.hideMyUsername,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVisible => $composableBuilder(
    column: $table.isVisible,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sendBlocked => $composableBuilder(
    column: $table.sendBlocked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastMessageId => $composableBuilder(
    column: $table.lastMessageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastActivityAt => $composableBuilder(
    column: $table.lastActivityAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unreadCount => $composableBuilder(
    column: $table.unreadCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get draft => $composableBuilder(
    column: $table.draft,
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

  Expression<bool> chatMembersRefs(
    Expression<bool> Function($$ChatMembersTableFilterComposer f) f,
  ) {
    final $$ChatMembersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chatMembers,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatMembersTableFilterComposer(
            $db: $db,
            $table: $db.chatMembers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> messagesRefs(
    Expression<bool> Function($$MessagesTableFilterComposer f) f,
  ) {
    final $$MessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableFilterComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> chatKeysRefs(
    Expression<bool> Function($$ChatKeysTableFilterComposer f) f,
  ) {
    final $$ChatKeysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chatKeys,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatKeysTableFilterComposer(
            $db: $db,
            $table: $db.chatKeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChatsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableOrderingComposer({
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

  ColumnOrderings<String> get peerProfileKey => $composableBuilder(
    column: $table.peerProfileKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get place => $composableBuilder(
    column: $table.place,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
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

  ColumnOrderings<String> get myTag => $composableBuilder(
    column: $table.myTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get myRole => $composableBuilder(
    column: $table.myRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hideMyUsername => $composableBuilder(
    column: $table.hideMyUsername,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVisible => $composableBuilder(
    column: $table.isVisible,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sendBlocked => $composableBuilder(
    column: $table.sendBlocked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastMessageId => $composableBuilder(
    column: $table.lastMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastActivityAt => $composableBuilder(
    column: $table.lastActivityAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unreadCount => $composableBuilder(
    column: $table.unreadCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get draft => $composableBuilder(
    column: $table.draft,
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

class $$ChatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableAnnotationComposer({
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

  GeneratedColumn<String> get peerProfileKey => $composableBuilder(
    column: $table.peerProfileKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get place =>
      $composableBuilder(column: $table.place, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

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

  GeneratedColumn<String> get myTag =>
      $composableBuilder(column: $table.myTag, builder: (column) => column);

  GeneratedColumn<String> get myRole =>
      $composableBuilder(column: $table.myRole, builder: (column) => column);

  GeneratedColumn<bool> get hideMyUsername => $composableBuilder(
    column: $table.hideMyUsername,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isVisible =>
      $composableBuilder(column: $table.isVisible, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get sendBlocked => $composableBuilder(
    column: $table.sendBlocked,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastMessageId => $composableBuilder(
    column: $table.lastMessageId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastActivityAt => $composableBuilder(
    column: $table.lastActivityAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unreadCount => $composableBuilder(
    column: $table.unreadCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get draft =>
      $composableBuilder(column: $table.draft, builder: (column) => column);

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

  Expression<T> chatMembersRefs<T extends Object>(
    Expression<T> Function($$ChatMembersTableAnnotationComposer a) f,
  ) {
    final $$ChatMembersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chatMembers,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatMembersTableAnnotationComposer(
            $db: $db,
            $table: $db.chatMembers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> messagesRefs<T extends Object>(
    Expression<T> Function($$MessagesTableAnnotationComposer a) f,
  ) {
    final $$MessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> chatKeysRefs<T extends Object>(
    Expression<T> Function($$ChatKeysTableAnnotationComposer a) f,
  ) {
    final $$ChatKeysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chatKeys,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatKeysTableAnnotationComposer(
            $db: $db,
            $table: $db.chatKeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChatsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChatsTable,
          ChatRow,
          $$ChatsTableFilterComposer,
          $$ChatsTableOrderingComposer,
          $$ChatsTableAnnotationComposer,
          $$ChatsTableCreateCompanionBuilder,
          $$ChatsTableUpdateCompanionBuilder,
          (ChatRow, $$ChatsTableReferences),
          ChatRow,
          PrefetchHooks Function({
            bool circleId,
            bool chatMembersRefs,
            bool messagesRefs,
            bool chatKeysRefs,
          })
        > {
  $$ChatsTableTableManager(_$AppDatabase db, $ChatsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> peerProfileKey = const Value.absent(),
                Value<String?> circleId = const Value.absent(),
                Value<String> place = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<bool> allowVoice = const Value.absent(),
                Value<bool> allowImage = const Value.absent(),
                Value<bool> allowFile = const Value.absent(),
                Value<String?> myTag = const Value.absent(),
                Value<String?> myRole = const Value.absent(),
                Value<bool> hideMyUsername = const Value.absent(),
                Value<bool> isVisible = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<String?> sendBlocked = const Value.absent(),
                Value<String?> lastMessageId = const Value.absent(),
                Value<DateTime?> lastActivityAt = const Value.absent(),
                Value<int> unreadCount = const Value.absent(),
                Value<String?> draft = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatsCompanion(
                id: id,
                kind: kind,
                peerProfileKey: peerProfileKey,
                circleId: circleId,
                place: place,
                title: title,
                photoPath: photoPath,
                allowVoice: allowVoice,
                allowImage: allowImage,
                allowFile: allowFile,
                myTag: myTag,
                myRole: myRole,
                hideMyUsername: hideMyUsername,
                isVisible: isVisible,
                state: state,
                sendBlocked: sendBlocked,
                lastMessageId: lastMessageId,
                lastActivityAt: lastActivityAt,
                unreadCount: unreadCount,
                draft: draft,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kind,
                Value<String?> peerProfileKey = const Value.absent(),
                Value<String?> circleId = const Value.absent(),
                required String place,
                Value<String?> title = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                required bool allowVoice,
                required bool allowImage,
                required bool allowFile,
                Value<String?> myTag = const Value.absent(),
                Value<String?> myRole = const Value.absent(),
                required bool hideMyUsername,
                required bool isVisible,
                required String state,
                Value<String?> sendBlocked = const Value.absent(),
                Value<String?> lastMessageId = const Value.absent(),
                Value<DateTime?> lastActivityAt = const Value.absent(),
                required int unreadCount,
                Value<String?> draft = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatsCompanion.insert(
                id: id,
                kind: kind,
                peerProfileKey: peerProfileKey,
                circleId: circleId,
                place: place,
                title: title,
                photoPath: photoPath,
                allowVoice: allowVoice,
                allowImage: allowImage,
                allowFile: allowFile,
                myTag: myTag,
                myRole: myRole,
                hideMyUsername: hideMyUsername,
                isVisible: isVisible,
                state: state,
                sendBlocked: sendBlocked,
                lastMessageId: lastMessageId,
                lastActivityAt: lastActivityAt,
                unreadCount: unreadCount,
                draft: draft,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChatsTable, ChatRow>(table),
                  $$ChatsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                circleId = false,
                chatMembersRefs = false,
                messagesRefs = false,
                chatKeysRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (chatMembersRefs) db.chatMembers,
                    if (messagesRefs) db.messages,
                    if (chatKeysRefs) db.chatKeys,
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
                        if (circleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.circleId,
                            referencedTable: $$ChatsTableReferences
                                ._circleIdTable(db),
                            referencedColumn: $$ChatsTableReferences
                                ._circleIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (chatMembersRefs)
                        await $_getPrefetchedDataByColumns<
                          ChatRow,
                          $ChatsTable,
                          ChatMemberRow,
                          $ChatMembersTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChatsTableReferences
                              ._chatMembersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChatsTableReferences(
                                db,
                                table,
                                p0,
                              ).chatMembersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'chat_id',
                          typedResults: items,
                        ),
                      if (messagesRefs)
                        await $_getPrefetchedDataByColumns<
                          ChatRow,
                          $ChatsTable,
                          MessageRow,
                          $MessagesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChatsTableReferences
                              ._messagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChatsTableReferences(
                                db,
                                table,
                                p0,
                              ).messagesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'chat_id',
                          typedResults: items,
                        ),
                      if (chatKeysRefs)
                        await $_getPrefetchedDataByColumns<
                          ChatRow,
                          $ChatsTable,
                          ChatKeyRow,
                          $ChatKeysTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChatsTableReferences
                              ._chatKeysRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ChatsTableReferences(
                                db,
                                table,
                                p0,
                              ).chatKeysRefs,
                          currentColumn: 'id',
                          referencedColumn: 'chat_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ChatsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChatsTable,
      ChatRow,
      $$ChatsTableFilterComposer,
      $$ChatsTableOrderingComposer,
      $$ChatsTableAnnotationComposer,
      $$ChatsTableCreateCompanionBuilder,
      $$ChatsTableUpdateCompanionBuilder,
      (ChatRow, $$ChatsTableReferences),
      ChatRow,
      PrefetchHooks Function({
        bool circleId,
        bool chatMembersRefs,
        bool messagesRefs,
        bool chatKeysRefs,
      })
    >;
typedef $$ChatMembersTableCreateCompanionBuilder =
    ChatMembersCompanion Function({
      required String chatId,
      required String memberTag,
      required String profileKey,
      required String role,
      required DateTime joinedAt,
      Value<DateTime?> leftAt,
      Value<int> rowid,
    });
typedef $$ChatMembersTableUpdateCompanionBuilder =
    ChatMembersCompanion Function({
      Value<String> chatId,
      Value<String> memberTag,
      Value<String> profileKey,
      Value<String> role,
      Value<DateTime> joinedAt,
      Value<DateTime?> leftAt,
      Value<int> rowid,
    });

final class $$ChatMembersTableReferences
    extends BaseReferences<_$AppDatabase, $ChatMembersTable, ChatMemberRow> {
  $$ChatMembersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChatsTable _chatIdTable(_$AppDatabase db) =>
      db.chats.createAlias('chat_members__chat_id__chats__id');

  $$ChatsTableProcessedTableManager get chatId {
    final $_column = $_itemColumn<String>('chat_id')!;

    final manager = $$ChatsTableTableManager(
      $_db,
      $_db.chats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_chatIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ChatMembersTableFilterComposer
    extends Composer<_$AppDatabase, $ChatMembersTable> {
  $$ChatMembersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get memberTag => $composableBuilder(
    column: $table.memberTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileKey => $composableBuilder(
    column: $table.profileKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get leftAt => $composableBuilder(
    column: $table.leftAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ChatsTableFilterComposer get chatId {
    final $$ChatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableFilterComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChatMembersTableOrderingComposer
    extends Composer<_$AppDatabase, $ChatMembersTable> {
  $$ChatMembersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get memberTag => $composableBuilder(
    column: $table.memberTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileKey => $composableBuilder(
    column: $table.profileKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get leftAt => $composableBuilder(
    column: $table.leftAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChatsTableOrderingComposer get chatId {
    final $$ChatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableOrderingComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChatMembersTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChatMembersTable> {
  $$ChatMembersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get memberTag =>
      $composableBuilder(column: $table.memberTag, builder: (column) => column);

  GeneratedColumn<String> get profileKey => $composableBuilder(
    column: $table.profileKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<DateTime> get joinedAt =>
      $composableBuilder(column: $table.joinedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get leftAt =>
      $composableBuilder(column: $table.leftAt, builder: (column) => column);

  $$ChatsTableAnnotationComposer get chatId {
    final $$ChatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableAnnotationComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChatMembersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChatMembersTable,
          ChatMemberRow,
          $$ChatMembersTableFilterComposer,
          $$ChatMembersTableOrderingComposer,
          $$ChatMembersTableAnnotationComposer,
          $$ChatMembersTableCreateCompanionBuilder,
          $$ChatMembersTableUpdateCompanionBuilder,
          (ChatMemberRow, $$ChatMembersTableReferences),
          ChatMemberRow,
          PrefetchHooks Function({bool chatId})
        > {
  $$ChatMembersTableTableManager(_$AppDatabase db, $ChatMembersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatMembersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatMembersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatMembersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> chatId = const Value.absent(),
                Value<String> memberTag = const Value.absent(),
                Value<String> profileKey = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<DateTime> joinedAt = const Value.absent(),
                Value<DateTime?> leftAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatMembersCompanion(
                chatId: chatId,
                memberTag: memberTag,
                profileKey: profileKey,
                role: role,
                joinedAt: joinedAt,
                leftAt: leftAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String chatId,
                required String memberTag,
                required String profileKey,
                required String role,
                required DateTime joinedAt,
                Value<DateTime?> leftAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatMembersCompanion.insert(
                chatId: chatId,
                memberTag: memberTag,
                profileKey: profileKey,
                role: role,
                joinedAt: joinedAt,
                leftAt: leftAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChatMembersTable, ChatMemberRow>(table),
                  $$ChatMembersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({chatId = false}) {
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
                    if (chatId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.chatId,
                        referencedTable: $$ChatMembersTableReferences
                            ._chatIdTable(db),
                        referencedColumn: $$ChatMembersTableReferences
                            ._chatIdTable(db)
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

typedef $$ChatMembersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChatMembersTable,
      ChatMemberRow,
      $$ChatMembersTableFilterComposer,
      $$ChatMembersTableOrderingComposer,
      $$ChatMembersTableAnnotationComposer,
      $$ChatMembersTableCreateCompanionBuilder,
      $$ChatMembersTableUpdateCompanionBuilder,
      (ChatMemberRow, $$ChatMembersTableReferences),
      ChatMemberRow,
      PrefetchHooks Function({bool chatId})
    >;
typedef $$MediaFilesTableCreateCompanionBuilder = MediaFilesCompanion Function({
  required String mediaId,
  required Uint8List fileKey,
  required Uint8List fileHash,
  required String mimeType,
  Value<String?> fileName,
  required int sizeBytes,
  Value<int?> durationMs,
  Value<int?> width,
  Value<int?> height,
  Value<String?> localPath,
  required String state,
  required DateTime expiresAt,
  Value<int> rowid,
});
typedef $$MediaFilesTableUpdateCompanionBuilder = MediaFilesCompanion Function({
  Value<String> mediaId,
  Value<Uint8List> fileKey,
  Value<Uint8List> fileHash,
  Value<String> mimeType,
  Value<String?> fileName,
  Value<int> sizeBytes,
  Value<int?> durationMs,
  Value<int?> width,
  Value<int?> height,
  Value<String?> localPath,
  Value<String> state,
  Value<DateTime> expiresAt,
  Value<int> rowid,
});

final class $$MediaFilesTableReferences
    extends BaseReferences<_$AppDatabase, $MediaFilesTable, MediaFileRow> {
  $$MediaFilesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MessagesTable, List<MessageRow>>
  _messagesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.messages,
    aliasName: 'media_files__media_id__messages__media_id',
  );

  $$MessagesTableProcessedTableManager get messagesRefs {
    final manager = $$MessagesTableTableManager($_db, $_db.messages).filter(
      (f) => f.mediaId.mediaId.sqlEquals($_itemColumn<String>('media_id')!),
    );

    final cache = $_typedResult.readTableOrNull(_messagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MediaFilesTableFilterComposer
    extends Composer<_$AppDatabase, $MediaFilesTable> {
  $$MediaFilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get mediaId => $composableBuilder(
    column: $table.mediaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get fileKey => $composableBuilder(
    column: $table.fileKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get fileHash => $composableBuilder(
    column: $table.fileHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> messagesRefs(
    Expression<bool> Function($$MessagesTableFilterComposer f) f,
  ) {
    final $$MessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mediaId,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.mediaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableFilterComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MediaFilesTableOrderingComposer
    extends Composer<_$AppDatabase, $MediaFilesTable> {
  $$MediaFilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get mediaId => $composableBuilder(
    column: $table.mediaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get fileKey => $composableBuilder(
    column: $table.fileKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get fileHash => $composableBuilder(
    column: $table.fileHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MediaFilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MediaFilesTable> {
  $$MediaFilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get mediaId =>
      $composableBuilder(column: $table.mediaId, builder: (column) => column);

  GeneratedColumn<Uint8List> get fileKey =>
      $composableBuilder(column: $table.fileKey, builder: (column) => column);

  GeneratedColumn<Uint8List> get fileHash =>
      $composableBuilder(column: $table.fileHash, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get width =>
      $composableBuilder(column: $table.width, builder: (column) => column);

  GeneratedColumn<int> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  Expression<T> messagesRefs<T extends Object>(
    Expression<T> Function($$MessagesTableAnnotationComposer a) f,
  ) {
    final $$MessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mediaId,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.mediaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MediaFilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MediaFilesTable,
          MediaFileRow,
          $$MediaFilesTableFilterComposer,
          $$MediaFilesTableOrderingComposer,
          $$MediaFilesTableAnnotationComposer,
          $$MediaFilesTableCreateCompanionBuilder,
          $$MediaFilesTableUpdateCompanionBuilder,
          (MediaFileRow, $$MediaFilesTableReferences),
          MediaFileRow,
          PrefetchHooks Function({bool messagesRefs})
        > {
  $$MediaFilesTableTableManager(_$AppDatabase db, $MediaFilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MediaFilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MediaFilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MediaFilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> mediaId = const Value.absent(),
                Value<Uint8List> fileKey = const Value.absent(),
                Value<Uint8List> fileHash = const Value.absent(),
                Value<String> mimeType = const Value.absent(),
                Value<String?> fileName = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<int?> width = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<String?> localPath = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<DateTime> expiresAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MediaFilesCompanion(
                mediaId: mediaId,
                fileKey: fileKey,
                fileHash: fileHash,
                mimeType: mimeType,
                fileName: fileName,
                sizeBytes: sizeBytes,
                durationMs: durationMs,
                width: width,
                height: height,
                localPath: localPath,
                state: state,
                expiresAt: expiresAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String mediaId,
                required Uint8List fileKey,
                required Uint8List fileHash,
                required String mimeType,
                Value<String?> fileName = const Value.absent(),
                required int sizeBytes,
                Value<int?> durationMs = const Value.absent(),
                Value<int?> width = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<String?> localPath = const Value.absent(),
                required String state,
                required DateTime expiresAt,
                Value<int> rowid = const Value.absent(),
              }) => MediaFilesCompanion.insert(
                mediaId: mediaId,
                fileKey: fileKey,
                fileHash: fileHash,
                mimeType: mimeType,
                fileName: fileName,
                sizeBytes: sizeBytes,
                durationMs: durationMs,
                width: width,
                height: height,
                localPath: localPath,
                state: state,
                expiresAt: expiresAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MediaFilesTable, MediaFileRow>(table),
                  $$MediaFilesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({messagesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (messagesRefs) db.messages],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (messagesRefs)
                    await $_getPrefetchedDataByColumns<
                      MediaFileRow,
                      $MediaFilesTable,
                      MessageRow,
                      $MessagesTable
                    >(
                      currentTable: table,
                      referencedTable: $$MediaFilesTableReferences
                          ._messagesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MediaFilesTableReferences(
                            db,
                            table,
                            p0,
                          ).messagesRefs,
                      currentColumn: 'media_id',
                      referencedColumn: 'media_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MediaFilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MediaFilesTable,
      MediaFileRow,
      $$MediaFilesTableFilterComposer,
      $$MediaFilesTableOrderingComposer,
      $$MediaFilesTableAnnotationComposer,
      $$MediaFilesTableCreateCompanionBuilder,
      $$MediaFilesTableUpdateCompanionBuilder,
      (MediaFileRow, $$MediaFilesTableReferences),
      MediaFileRow,
      PrefetchHooks Function({bool messagesRefs})
    >;
typedef $$MessagesTableCreateCompanionBuilder = MessagesCompanion Function({
  required String id,
  required String chatId,
  required String senderTag,
  required bool isMine,
  Value<int?> serverSeq,
  required String label,
  Value<String?> body,
  Value<String?> mediaId,
  Value<DateTime?> sentAt,
  Value<DateTime?> receivedAt,
  required int sortKey,
  required String state,
  Value<String?> failReason,
  Value<int> rowid,
});
typedef $$MessagesTableUpdateCompanionBuilder = MessagesCompanion Function({
  Value<String> id,
  Value<String> chatId,
  Value<String> senderTag,
  Value<bool> isMine,
  Value<int?> serverSeq,
  Value<String> label,
  Value<String?> body,
  Value<String?> mediaId,
  Value<DateTime?> sentAt,
  Value<DateTime?> receivedAt,
  Value<int> sortKey,
  Value<String> state,
  Value<String?> failReason,
  Value<int> rowid,
});

final class $$MessagesTableReferences
    extends BaseReferences<_$AppDatabase, $MessagesTable, MessageRow> {
  $$MessagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChatsTable _chatIdTable(_$AppDatabase db) =>
      db.chats.createAlias('messages__chat_id__chats__id');

  $$ChatsTableProcessedTableManager get chatId {
    final $_column = $_itemColumn<String>('chat_id')!;

    final manager = $$ChatsTableTableManager(
      $_db,
      $_db.chats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_chatIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MediaFilesTable _mediaIdTable(_$AppDatabase db) =>
      db.mediaFiles.createAlias('messages__media_id__media_files__media_id');

  $$MediaFilesTableProcessedTableManager? get mediaId {
    final $_column = $_itemColumn<String>('media_id');
    if ($_column == null) return null;
    final manager = $$MediaFilesTableTableManager(
      $_db,
      $_db.mediaFiles,
    ).filter((f) => f.mediaId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mediaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$OutboxTable, List<OutboxRow>> _outboxRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.outbox,
    aliasName: 'messages__id__outbox__message_id',
  );

  $$OutboxTableProcessedTableManager get outboxRefs {
    final manager = $$OutboxTableTableManager(
      $_db,
      $_db.outbox,
    ).filter((f) => f.messageId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_outboxRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MessagesTableFilterComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableFilterComposer({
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

  ColumnFilters<String> get senderTag => $composableBuilder(
    column: $table.senderTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isMine => $composableBuilder(
    column: $table.isMine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverSeq => $composableBuilder(
    column: $table.serverSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sentAt => $composableBuilder(
    column: $table.sentAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get receivedAt => $composableBuilder(
    column: $table.receivedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortKey => $composableBuilder(
    column: $table.sortKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get failReason => $composableBuilder(
    column: $table.failReason,
    builder: (column) => ColumnFilters(column),
  );

  $$ChatsTableFilterComposer get chatId {
    final $$ChatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableFilterComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MediaFilesTableFilterComposer get mediaId {
    final $$MediaFilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mediaId,
      referencedTable: $db.mediaFiles,
      getReferencedColumn: (t) => t.mediaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaFilesTableFilterComposer(
            $db: $db,
            $table: $db.mediaFiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> outboxRefs(
    Expression<bool> Function($$OutboxTableFilterComposer f) f,
  ) {
    final $$OutboxTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.outbox,
      getReferencedColumn: (t) => t.messageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutboxTableFilterComposer(
            $db: $db,
            $table: $db.outbox,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableOrderingComposer({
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

  ColumnOrderings<String> get senderTag => $composableBuilder(
    column: $table.senderTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isMine => $composableBuilder(
    column: $table.isMine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverSeq => $composableBuilder(
    column: $table.serverSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sentAt => $composableBuilder(
    column: $table.sentAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get receivedAt => $composableBuilder(
    column: $table.receivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortKey => $composableBuilder(
    column: $table.sortKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get failReason => $composableBuilder(
    column: $table.failReason,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChatsTableOrderingComposer get chatId {
    final $$ChatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableOrderingComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MediaFilesTableOrderingComposer get mediaId {
    final $$MediaFilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mediaId,
      referencedTable: $db.mediaFiles,
      getReferencedColumn: (t) => t.mediaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaFilesTableOrderingComposer(
            $db: $db,
            $table: $db.mediaFiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get senderTag =>
      $composableBuilder(column: $table.senderTag, builder: (column) => column);

  GeneratedColumn<bool> get isMine =>
      $composableBuilder(column: $table.isMine, builder: (column) => column);

  GeneratedColumn<int> get serverSeq =>
      $composableBuilder(column: $table.serverSeq, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<DateTime> get sentAt =>
      $composableBuilder(column: $table.sentAt, builder: (column) => column);

  GeneratedColumn<DateTime> get receivedAt => $composableBuilder(
    column: $table.receivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortKey =>
      $composableBuilder(column: $table.sortKey, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get failReason => $composableBuilder(
    column: $table.failReason,
    builder: (column) => column,
  );

  $$ChatsTableAnnotationComposer get chatId {
    final $$ChatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableAnnotationComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MediaFilesTableAnnotationComposer get mediaId {
    final $$MediaFilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mediaId,
      referencedTable: $db.mediaFiles,
      getReferencedColumn: (t) => t.mediaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaFilesTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaFiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> outboxRefs<T extends Object>(
    Expression<T> Function($$OutboxTableAnnotationComposer a) f,
  ) {
    final $$OutboxTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.outbox,
      getReferencedColumn: (t) => t.messageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OutboxTableAnnotationComposer(
            $db: $db,
            $table: $db.outbox,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MessagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MessagesTable,
          MessageRow,
          $$MessagesTableFilterComposer,
          $$MessagesTableOrderingComposer,
          $$MessagesTableAnnotationComposer,
          $$MessagesTableCreateCompanionBuilder,
          $$MessagesTableUpdateCompanionBuilder,
          (MessageRow, $$MessagesTableReferences),
          MessageRow,
          PrefetchHooks Function({bool chatId, bool mediaId, bool outboxRefs})
        > {
  $$MessagesTableTableManager(_$AppDatabase db, $MessagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> chatId = const Value.absent(),
                Value<String> senderTag = const Value.absent(),
                Value<bool> isMine = const Value.absent(),
                Value<int?> serverSeq = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String?> body = const Value.absent(),
                Value<String?> mediaId = const Value.absent(),
                Value<DateTime?> sentAt = const Value.absent(),
                Value<DateTime?> receivedAt = const Value.absent(),
                Value<int> sortKey = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<String?> failReason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MessagesCompanion(
                id: id,
                chatId: chatId,
                senderTag: senderTag,
                isMine: isMine,
                serverSeq: serverSeq,
                label: label,
                body: body,
                mediaId: mediaId,
                sentAt: sentAt,
                receivedAt: receivedAt,
                sortKey: sortKey,
                state: state,
                failReason: failReason,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String chatId,
                required String senderTag,
                required bool isMine,
                Value<int?> serverSeq = const Value.absent(),
                required String label,
                Value<String?> body = const Value.absent(),
                Value<String?> mediaId = const Value.absent(),
                Value<DateTime?> sentAt = const Value.absent(),
                Value<DateTime?> receivedAt = const Value.absent(),
                required int sortKey,
                required String state,
                Value<String?> failReason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MessagesCompanion.insert(
                id: id,
                chatId: chatId,
                senderTag: senderTag,
                isMine: isMine,
                serverSeq: serverSeq,
                label: label,
                body: body,
                mediaId: mediaId,
                sentAt: sentAt,
                receivedAt: receivedAt,
                sortKey: sortKey,
                state: state,
                failReason: failReason,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MessagesTable, MessageRow>(table),
                  $$MessagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({chatId = false, mediaId = false, outboxRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (outboxRefs) db.outbox],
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
                        if (chatId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.chatId,
                            referencedTable: $$MessagesTableReferences
                                ._chatIdTable(db),
                            referencedColumn: $$MessagesTableReferences
                                ._chatIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (mediaId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.mediaId,
                            referencedTable: $$MessagesTableReferences
                                ._mediaIdTable(db),
                            referencedColumn: $$MessagesTableReferences
                                ._mediaIdTable(db)
                                .mediaId,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (outboxRefs)
                        await $_getPrefetchedDataByColumns<
                          MessageRow,
                          $MessagesTable,
                          OutboxRow,
                          $OutboxTable
                        >(
                          currentTable: table,
                          referencedTable: $$MessagesTableReferences
                              ._outboxRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MessagesTableReferences(
                                db,
                                table,
                                p0,
                              ).outboxRefs,
                          currentColumn: 'id',
                          referencedColumn: 'message_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MessagesTable,
      MessageRow,
      $$MessagesTableFilterComposer,
      $$MessagesTableOrderingComposer,
      $$MessagesTableAnnotationComposer,
      $$MessagesTableCreateCompanionBuilder,
      $$MessagesTableUpdateCompanionBuilder,
      (MessageRow, $$MessagesTableReferences),
      MessageRow,
      PrefetchHooks Function({bool chatId, bool mediaId, bool outboxRefs})
    >;
typedef $$OutboxTableCreateCompanionBuilder = OutboxCompanion Function({
  required String messageId,
  required int attempts,
  Value<DateTime?> nextAttemptAt,
  required bool uploadDone,
  Value<String?> lastError,
  Value<int> rowid,
});
typedef $$OutboxTableUpdateCompanionBuilder = OutboxCompanion Function({
  Value<String> messageId,
  Value<int> attempts,
  Value<DateTime?> nextAttemptAt,
  Value<bool> uploadDone,
  Value<String?> lastError,
  Value<int> rowid,
});

final class $$OutboxTableReferences
    extends BaseReferences<_$AppDatabase, $OutboxTable, OutboxRow> {
  $$OutboxTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MessagesTable _messageIdTable(_$AppDatabase db) =>
      db.messages.createAlias('outbox__message_id__messages__id');

  $$MessagesTableProcessedTableManager get messageId {
    final $_column = $_itemColumn<String>('message_id')!;

    final manager = $$MessagesTableTableManager(
      $_db,
      $_db.messages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_messageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$OutboxTableFilterComposer
    extends Composer<_$AppDatabase, $OutboxTable> {
  $$OutboxTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get uploadDone => $composableBuilder(
    column: $table.uploadDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  $$MessagesTableFilterComposer get messageId {
    final $$MessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messageId,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableFilterComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OutboxTableOrderingComposer
    extends Composer<_$AppDatabase, $OutboxTable> {
  $$OutboxTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get uploadDone => $composableBuilder(
    column: $table.uploadDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  $$MessagesTableOrderingComposer get messageId {
    final $$MessagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messageId,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableOrderingComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OutboxTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutboxTable> {
  $$OutboxTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get uploadDone => $composableBuilder(
    column: $table.uploadDone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  $$MessagesTableAnnotationComposer get messageId {
    final $$MessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messageId,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OutboxTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutboxTable,
          OutboxRow,
          $$OutboxTableFilterComposer,
          $$OutboxTableOrderingComposer,
          $$OutboxTableAnnotationComposer,
          $$OutboxTableCreateCompanionBuilder,
          $$OutboxTableUpdateCompanionBuilder,
          (OutboxRow, $$OutboxTableReferences),
          OutboxRow,
          PrefetchHooks Function({bool messageId})
        > {
  $$OutboxTableTableManager(_$AppDatabase db, $OutboxTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutboxTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutboxTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutboxTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> messageId = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<DateTime?> nextAttemptAt = const Value.absent(),
                Value<bool> uploadDone = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxCompanion(
                messageId: messageId,
                attempts: attempts,
                nextAttemptAt: nextAttemptAt,
                uploadDone: uploadDone,
                lastError: lastError,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String messageId,
                required int attempts,
                Value<DateTime?> nextAttemptAt = const Value.absent(),
                required bool uploadDone,
                Value<String?> lastError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxCompanion.insert(
                messageId: messageId,
                attempts: attempts,
                nextAttemptAt: nextAttemptAt,
                uploadDone: uploadDone,
                lastError: lastError,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OutboxTable, OutboxRow>(table),
                  $$OutboxTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({messageId = false}) {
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
                    if (messageId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.messageId,
                        referencedTable: $$OutboxTableReferences
                            ._messageIdTable(db),
                        referencedColumn: $$OutboxTableReferences
                            ._messageIdTable(db)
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

typedef $$OutboxTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutboxTable,
      OutboxRow,
      $$OutboxTableFilterComposer,
      $$OutboxTableOrderingComposer,
      $$OutboxTableAnnotationComposer,
      $$OutboxTableCreateCompanionBuilder,
      $$OutboxTableUpdateCompanionBuilder,
      (OutboxRow, $$OutboxTableReferences),
      OutboxRow,
      PrefetchHooks Function({bool messageId})
    >;
typedef $$ChatKeysTableCreateCompanionBuilder = ChatKeysCompanion Function({
  required String chatId,
  required int generation,
  required Uint8List cryptoGroupId,
  required int epoch,
  required bool isCurrent,
  required Uint8List mySigner,
  required bool hasOldKeys,
  required bool needsRejoin,
  Value<int> rowid,
});
typedef $$ChatKeysTableUpdateCompanionBuilder = ChatKeysCompanion Function({
  Value<String> chatId,
  Value<int> generation,
  Value<Uint8List> cryptoGroupId,
  Value<int> epoch,
  Value<bool> isCurrent,
  Value<Uint8List> mySigner,
  Value<bool> hasOldKeys,
  Value<bool> needsRejoin,
  Value<int> rowid,
});

final class $$ChatKeysTableReferences
    extends BaseReferences<_$AppDatabase, $ChatKeysTable, ChatKeyRow> {
  $$ChatKeysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChatsTable _chatIdTable(_$AppDatabase db) =>
      db.chats.createAlias('chat_keys__chat_id__chats__id');

  $$ChatsTableProcessedTableManager get chatId {
    final $_column = $_itemColumn<String>('chat_id')!;

    final manager = $$ChatsTableTableManager(
      $_db,
      $_db.chats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_chatIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ChatKeysTableFilterComposer
    extends Composer<_$AppDatabase, $ChatKeysTable> {
  $$ChatKeysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get generation => $composableBuilder(
    column: $table.generation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get cryptoGroupId => $composableBuilder(
    column: $table.cryptoGroupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get epoch => $composableBuilder(
    column: $table.epoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCurrent => $composableBuilder(
    column: $table.isCurrent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get mySigner => $composableBuilder(
    column: $table.mySigner,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasOldKeys => $composableBuilder(
    column: $table.hasOldKeys,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get needsRejoin => $composableBuilder(
    column: $table.needsRejoin,
    builder: (column) => ColumnFilters(column),
  );

  $$ChatsTableFilterComposer get chatId {
    final $$ChatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableFilterComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChatKeysTableOrderingComposer
    extends Composer<_$AppDatabase, $ChatKeysTable> {
  $$ChatKeysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get generation => $composableBuilder(
    column: $table.generation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get cryptoGroupId => $composableBuilder(
    column: $table.cryptoGroupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get epoch => $composableBuilder(
    column: $table.epoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCurrent => $composableBuilder(
    column: $table.isCurrent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get mySigner => $composableBuilder(
    column: $table.mySigner,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasOldKeys => $composableBuilder(
    column: $table.hasOldKeys,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get needsRejoin => $composableBuilder(
    column: $table.needsRejoin,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChatsTableOrderingComposer get chatId {
    final $$ChatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableOrderingComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChatKeysTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChatKeysTable> {
  $$ChatKeysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get generation => $composableBuilder(
    column: $table.generation,
    builder: (column) => column,
  );

  GeneratedColumn<Uint8List> get cryptoGroupId => $composableBuilder(
    column: $table.cryptoGroupId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get epoch =>
      $composableBuilder(column: $table.epoch, builder: (column) => column);

  GeneratedColumn<bool> get isCurrent =>
      $composableBuilder(column: $table.isCurrent, builder: (column) => column);

  GeneratedColumn<Uint8List> get mySigner =>
      $composableBuilder(column: $table.mySigner, builder: (column) => column);

  GeneratedColumn<bool> get hasOldKeys => $composableBuilder(
    column: $table.hasOldKeys,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get needsRejoin => $composableBuilder(
    column: $table.needsRejoin,
    builder: (column) => column,
  );

  $$ChatsTableAnnotationComposer get chatId {
    final $$ChatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableAnnotationComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChatKeysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChatKeysTable,
          ChatKeyRow,
          $$ChatKeysTableFilterComposer,
          $$ChatKeysTableOrderingComposer,
          $$ChatKeysTableAnnotationComposer,
          $$ChatKeysTableCreateCompanionBuilder,
          $$ChatKeysTableUpdateCompanionBuilder,
          (ChatKeyRow, $$ChatKeysTableReferences),
          ChatKeyRow,
          PrefetchHooks Function({bool chatId})
        > {
  $$ChatKeysTableTableManager(_$AppDatabase db, $ChatKeysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatKeysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatKeysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatKeysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> chatId = const Value.absent(),
                Value<int> generation = const Value.absent(),
                Value<Uint8List> cryptoGroupId = const Value.absent(),
                Value<int> epoch = const Value.absent(),
                Value<bool> isCurrent = const Value.absent(),
                Value<Uint8List> mySigner = const Value.absent(),
                Value<bool> hasOldKeys = const Value.absent(),
                Value<bool> needsRejoin = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatKeysCompanion(
                chatId: chatId,
                generation: generation,
                cryptoGroupId: cryptoGroupId,
                epoch: epoch,
                isCurrent: isCurrent,
                mySigner: mySigner,
                hasOldKeys: hasOldKeys,
                needsRejoin: needsRejoin,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String chatId,
                required int generation,
                required Uint8List cryptoGroupId,
                required int epoch,
                required bool isCurrent,
                required Uint8List mySigner,
                required bool hasOldKeys,
                required bool needsRejoin,
                Value<int> rowid = const Value.absent(),
              }) => ChatKeysCompanion.insert(
                chatId: chatId,
                generation: generation,
                cryptoGroupId: cryptoGroupId,
                epoch: epoch,
                isCurrent: isCurrent,
                mySigner: mySigner,
                hasOldKeys: hasOldKeys,
                needsRejoin: needsRejoin,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChatKeysTable, ChatKeyRow>(table),
                  $$ChatKeysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({chatId = false}) {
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
                    if (chatId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.chatId,
                        referencedTable: $$ChatKeysTableReferences._chatIdTable(
                          db,
                        ),
                        referencedColumn: $$ChatKeysTableReferences
                            ._chatIdTable(db)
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

typedef $$ChatKeysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChatKeysTable,
      ChatKeyRow,
      $$ChatKeysTableFilterComposer,
      $$ChatKeysTableOrderingComposer,
      $$ChatKeysTableAnnotationComposer,
      $$ChatKeysTableCreateCompanionBuilder,
      $$ChatKeysTableUpdateCompanionBuilder,
      (ChatKeyRow, $$ChatKeysTableReferences),
      ChatKeyRow,
      PrefetchHooks Function({bool chatId})
    >;
typedef $$UsedInvitesTableCreateCompanionBuilder =
    UsedInvitesCompanion Function({
      required Uint8List oneTimePublicKey,
      required String chatId,
      Value<int> rowid,
    });
typedef $$UsedInvitesTableUpdateCompanionBuilder =
    UsedInvitesCompanion Function({
      Value<Uint8List> oneTimePublicKey,
      Value<String> chatId,
      Value<int> rowid,
    });

class $$UsedInvitesTableFilterComposer
    extends Composer<_$AppDatabase, $UsedInvitesTable> {
  $$UsedInvitesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<Uint8List> get oneTimePublicKey => $composableBuilder(
    column: $table.oneTimePublicKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chatId => $composableBuilder(
    column: $table.chatId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UsedInvitesTableOrderingComposer
    extends Composer<_$AppDatabase, $UsedInvitesTable> {
  $$UsedInvitesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<Uint8List> get oneTimePublicKey => $composableBuilder(
    column: $table.oneTimePublicKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chatId => $composableBuilder(
    column: $table.chatId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsedInvitesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsedInvitesTable> {
  $$UsedInvitesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<Uint8List> get oneTimePublicKey => $composableBuilder(
    column: $table.oneTimePublicKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get chatId =>
      $composableBuilder(column: $table.chatId, builder: (column) => column);
}

class $$UsedInvitesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsedInvitesTable,
          UsedInviteRow,
          $$UsedInvitesTableFilterComposer,
          $$UsedInvitesTableOrderingComposer,
          $$UsedInvitesTableAnnotationComposer,
          $$UsedInvitesTableCreateCompanionBuilder,
          $$UsedInvitesTableUpdateCompanionBuilder,
          (
            UsedInviteRow,
            BaseReferences<_$AppDatabase, $UsedInvitesTable, UsedInviteRow>,
          ),
          UsedInviteRow,
          PrefetchHooks Function()
        > {
  $$UsedInvitesTableTableManager(_$AppDatabase db, $UsedInvitesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsedInvitesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsedInvitesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsedInvitesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<Uint8List> oneTimePublicKey = const Value.absent(),
                Value<String> chatId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsedInvitesCompanion(
                oneTimePublicKey: oneTimePublicKey,
                chatId: chatId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required Uint8List oneTimePublicKey,
                required String chatId,
                Value<int> rowid = const Value.absent(),
              }) => UsedInvitesCompanion.insert(
                oneTimePublicKey: oneTimePublicKey,
                chatId: chatId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UsedInvitesTable, UsedInviteRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UsedInvitesTable,
                    UsedInviteRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsedInvitesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsedInvitesTable,
      UsedInviteRow,
      $$UsedInvitesTableFilterComposer,
      $$UsedInvitesTableOrderingComposer,
      $$UsedInvitesTableAnnotationComposer,
      $$UsedInvitesTableCreateCompanionBuilder,
      $$UsedInvitesTableUpdateCompanionBuilder,
      (
        UsedInviteRow,
        BaseReferences<_$AppDatabase, $UsedInvitesTable, UsedInviteRow>,
      ),
      UsedInviteRow,
      PrefetchHooks Function()
    >;
typedef $$PendingInviteKeysTableCreateCompanionBuilder =
    PendingInviteKeysCompanion Function({
      required String inviteId,
      required String chatId,
      required Uint8List signedInvite,
      required Uint8List oneTimePrivateKey,
      required DateTime expiresAt,
      Value<int> rowid,
    });
typedef $$PendingInviteKeysTableUpdateCompanionBuilder =
    PendingInviteKeysCompanion Function({
      Value<String> inviteId,
      Value<String> chatId,
      Value<Uint8List> signedInvite,
      Value<Uint8List> oneTimePrivateKey,
      Value<DateTime> expiresAt,
      Value<int> rowid,
    });

class $$PendingInviteKeysTableFilterComposer
    extends Composer<_$AppDatabase, $PendingInviteKeysTable> {
  $$PendingInviteKeysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get inviteId => $composableBuilder(
    column: $table.inviteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chatId => $composableBuilder(
    column: $table.chatId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get signedInvite => $composableBuilder(
    column: $table.signedInvite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get oneTimePrivateKey => $composableBuilder(
    column: $table.oneTimePrivateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PendingInviteKeysTableOrderingComposer
    extends Composer<_$AppDatabase, $PendingInviteKeysTable> {
  $$PendingInviteKeysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get inviteId => $composableBuilder(
    column: $table.inviteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chatId => $composableBuilder(
    column: $table.chatId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get signedInvite => $composableBuilder(
    column: $table.signedInvite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get oneTimePrivateKey => $composableBuilder(
    column: $table.oneTimePrivateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PendingInviteKeysTableAnnotationComposer
    extends Composer<_$AppDatabase, $PendingInviteKeysTable> {
  $$PendingInviteKeysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get inviteId =>
      $composableBuilder(column: $table.inviteId, builder: (column) => column);

  GeneratedColumn<String> get chatId =>
      $composableBuilder(column: $table.chatId, builder: (column) => column);

  GeneratedColumn<Uint8List> get signedInvite => $composableBuilder(
    column: $table.signedInvite,
    builder: (column) => column,
  );

  GeneratedColumn<Uint8List> get oneTimePrivateKey => $composableBuilder(
    column: $table.oneTimePrivateKey,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);
}

class $$PendingInviteKeysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PendingInviteKeysTable,
          PendingInviteKeyRow,
          $$PendingInviteKeysTableFilterComposer,
          $$PendingInviteKeysTableOrderingComposer,
          $$PendingInviteKeysTableAnnotationComposer,
          $$PendingInviteKeysTableCreateCompanionBuilder,
          $$PendingInviteKeysTableUpdateCompanionBuilder,
          (
            PendingInviteKeyRow,
            BaseReferences<
              _$AppDatabase,
              $PendingInviteKeysTable,
              PendingInviteKeyRow
            >,
          ),
          PendingInviteKeyRow,
          PrefetchHooks Function()
        > {
  $$PendingInviteKeysTableTableManager(
    _$AppDatabase db,
    $PendingInviteKeysTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingInviteKeysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PendingInviteKeysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PendingInviteKeysTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> inviteId = const Value.absent(),
                Value<String> chatId = const Value.absent(),
                Value<Uint8List> signedInvite = const Value.absent(),
                Value<Uint8List> oneTimePrivateKey = const Value.absent(),
                Value<DateTime> expiresAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PendingInviteKeysCompanion(
                inviteId: inviteId,
                chatId: chatId,
                signedInvite: signedInvite,
                oneTimePrivateKey: oneTimePrivateKey,
                expiresAt: expiresAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String inviteId,
                required String chatId,
                required Uint8List signedInvite,
                required Uint8List oneTimePrivateKey,
                required DateTime expiresAt,
                Value<int> rowid = const Value.absent(),
              }) => PendingInviteKeysCompanion.insert(
                inviteId: inviteId,
                chatId: chatId,
                signedInvite: signedInvite,
                oneTimePrivateKey: oneTimePrivateKey,
                expiresAt: expiresAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PendingInviteKeysTable, PendingInviteKeyRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $PendingInviteKeysTable,
                    PendingInviteKeyRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PendingInviteKeysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PendingInviteKeysTable,
      PendingInviteKeyRow,
      $$PendingInviteKeysTableFilterComposer,
      $$PendingInviteKeysTableOrderingComposer,
      $$PendingInviteKeysTableAnnotationComposer,
      $$PendingInviteKeysTableCreateCompanionBuilder,
      $$PendingInviteKeysTableUpdateCompanionBuilder,
      (
        PendingInviteKeyRow,
        BaseReferences<
          _$AppDatabase,
          $PendingInviteKeysTable,
          PendingInviteKeyRow
        >,
      ),
      PendingInviteKeyRow,
      PrefetchHooks Function()
    >;
typedef $$SyncStateTableCreateCompanionBuilder = SyncStateCompanion Function({
  required int lastEventSeq,
  Value<DateTime?> lastFullSyncAt,
  Value<DateTime?> lastPushAt,
  required int clockOffsetMs,
  Value<int> rowid,
});
typedef $$SyncStateTableUpdateCompanionBuilder = SyncStateCompanion Function({
  Value<int> lastEventSeq,
  Value<DateTime?> lastFullSyncAt,
  Value<DateTime?> lastPushAt,
  Value<int> clockOffsetMs,
  Value<int> rowid,
});

class $$SyncStateTableFilterComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get lastEventSeq => $composableBuilder(
    column: $table.lastEventSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastFullSyncAt => $composableBuilder(
    column: $table.lastFullSyncAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastPushAt => $composableBuilder(
    column: $table.lastPushAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get clockOffsetMs => $composableBuilder(
    column: $table.clockOffsetMs,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncStateTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get lastEventSeq => $composableBuilder(
    column: $table.lastEventSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastFullSyncAt => $composableBuilder(
    column: $table.lastFullSyncAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastPushAt => $composableBuilder(
    column: $table.lastPushAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get clockOffsetMs => $composableBuilder(
    column: $table.clockOffsetMs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get lastEventSeq => $composableBuilder(
    column: $table.lastEventSeq,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastFullSyncAt => $composableBuilder(
    column: $table.lastFullSyncAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastPushAt => $composableBuilder(
    column: $table.lastPushAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get clockOffsetMs => $composableBuilder(
    column: $table.clockOffsetMs,
    builder: (column) => column,
  );
}

class $$SyncStateTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncStateTable,
          SyncStateRow,
          $$SyncStateTableFilterComposer,
          $$SyncStateTableOrderingComposer,
          $$SyncStateTableAnnotationComposer,
          $$SyncStateTableCreateCompanionBuilder,
          $$SyncStateTableUpdateCompanionBuilder,
          (
            SyncStateRow,
            BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateRow>,
          ),
          SyncStateRow,
          PrefetchHooks Function()
        > {
  $$SyncStateTableTableManager(_$AppDatabase db, $SyncStateTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> lastEventSeq = const Value.absent(),
                Value<DateTime?> lastFullSyncAt = const Value.absent(),
                Value<DateTime?> lastPushAt = const Value.absent(),
                Value<int> clockOffsetMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStateCompanion(
                lastEventSeq: lastEventSeq,
                lastFullSyncAt: lastFullSyncAt,
                lastPushAt: lastPushAt,
                clockOffsetMs: clockOffsetMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int lastEventSeq,
                Value<DateTime?> lastFullSyncAt = const Value.absent(),
                Value<DateTime?> lastPushAt = const Value.absent(),
                required int clockOffsetMs,
                Value<int> rowid = const Value.absent(),
              }) => SyncStateCompanion.insert(
                lastEventSeq: lastEventSeq,
                lastFullSyncAt: lastFullSyncAt,
                lastPushAt: lastPushAt,
                clockOffsetMs: clockOffsetMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncStateTable, SyncStateRow>(table),
                  BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateRow>(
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

typedef $$SyncStateTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncStateTable,
      SyncStateRow,
      $$SyncStateTableFilterComposer,
      $$SyncStateTableOrderingComposer,
      $$SyncStateTableAnnotationComposer,
      $$SyncStateTableCreateCompanionBuilder,
      $$SyncStateTableUpdateCompanionBuilder,
      (
        SyncStateRow,
        BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateRow>,
      ),
      SyncStateRow,
      PrefetchHooks Function()
    >;
typedef $$PendingConfirmsTableCreateCompanionBuilder =
    PendingConfirmsCompanion Function({
      required int serverSeq,
      required String result,
      required DateTime createdAt,
    });
typedef $$PendingConfirmsTableUpdateCompanionBuilder =
    PendingConfirmsCompanion Function({
      Value<int> serverSeq,
      Value<String> result,
      Value<DateTime> createdAt,
    });

class $$PendingConfirmsTableFilterComposer
    extends Composer<_$AppDatabase, $PendingConfirmsTable> {
  $$PendingConfirmsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get serverSeq => $composableBuilder(
    column: $table.serverSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PendingConfirmsTableOrderingComposer
    extends Composer<_$AppDatabase, $PendingConfirmsTable> {
  $$PendingConfirmsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get serverSeq => $composableBuilder(
    column: $table.serverSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PendingConfirmsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PendingConfirmsTable> {
  $$PendingConfirmsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get serverSeq =>
      $composableBuilder(column: $table.serverSeq, builder: (column) => column);

  GeneratedColumn<String> get result =>
      $composableBuilder(column: $table.result, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$PendingConfirmsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PendingConfirmsTable,
          PendingConfirmRow,
          $$PendingConfirmsTableFilterComposer,
          $$PendingConfirmsTableOrderingComposer,
          $$PendingConfirmsTableAnnotationComposer,
          $$PendingConfirmsTableCreateCompanionBuilder,
          $$PendingConfirmsTableUpdateCompanionBuilder,
          (
            PendingConfirmRow,
            BaseReferences<
              _$AppDatabase,
              $PendingConfirmsTable,
              PendingConfirmRow
            >,
          ),
          PendingConfirmRow,
          PrefetchHooks Function()
        > {
  $$PendingConfirmsTableTableManager(
    _$AppDatabase db,
    $PendingConfirmsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingConfirmsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PendingConfirmsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PendingConfirmsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> serverSeq = const Value.absent(),
                Value<String> result = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => PendingConfirmsCompanion(
                serverSeq: serverSeq,
                result: result,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                required int serverSeq,
                required String result,
                required DateTime createdAt,
              }) => PendingConfirmsCompanion.insert(
                serverSeq: serverSeq,
                result: result,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PendingConfirmsTable, PendingConfirmRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PendingConfirmsTable,
                    PendingConfirmRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PendingConfirmsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PendingConfirmsTable,
      PendingConfirmRow,
      $$PendingConfirmsTableFilterComposer,
      $$PendingConfirmsTableOrderingComposer,
      $$PendingConfirmsTableAnnotationComposer,
      $$PendingConfirmsTableCreateCompanionBuilder,
      $$PendingConfirmsTableUpdateCompanionBuilder,
      (
        PendingConfirmRow,
        BaseReferences<_$AppDatabase, $PendingConfirmsTable, PendingConfirmRow>,
      ),
      PendingConfirmRow,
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
  $$ChatsTableTableManager get chats =>
      $$ChatsTableTableManager(_db, _db.chats);
  $$ChatMembersTableTableManager get chatMembers =>
      $$ChatMembersTableTableManager(_db, _db.chatMembers);
  $$MediaFilesTableTableManager get mediaFiles =>
      $$MediaFilesTableTableManager(_db, _db.mediaFiles);
  $$MessagesTableTableManager get messages =>
      $$MessagesTableTableManager(_db, _db.messages);
  $$OutboxTableTableManager get outbox =>
      $$OutboxTableTableManager(_db, _db.outbox);
  $$ChatKeysTableTableManager get chatKeys =>
      $$ChatKeysTableTableManager(_db, _db.chatKeys);
  $$UsedInvitesTableTableManager get usedInvites =>
      $$UsedInvitesTableTableManager(_db, _db.usedInvites);
  $$PendingInviteKeysTableTableManager get pendingInviteKeys =>
      $$PendingInviteKeysTableTableManager(_db, _db.pendingInviteKeys);
  $$SyncStateTableTableManager get syncState =>
      $$SyncStateTableTableManager(_db, _db.syncState);
  $$PendingConfirmsTableTableManager get pendingConfirms =>
      $$PendingConfirmsTableTableManager(_db, _db.pendingConfirms);
}
