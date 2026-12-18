// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $AccountsTable extends Accounts with TableInfo<$AccountsTable, Account> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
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
  static const VerificationMeta _passwordMeta = const VerificationMeta(
    'password',
  );
  @override
  late final GeneratedColumn<String> password = GeneratedColumn<String>(
    'password',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    type,
    url,
    username,
    password,
    isActive,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Account> instance, {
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
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    }
    if (data.containsKey('password')) {
      context.handle(
        _passwordMeta,
        password.isAcceptableOrUnknown(data['password']!, _passwordMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Account map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Account(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      ),
      password: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AccountsTable createAlias(String alias) {
    return $AccountsTable(attachedDatabase, alias);
  }
}

class Account extends DataClass implements Insertable<Account> {
  final int id;
  final String name;
  final String type;
  final String url;
  final String? username;
  final String? password;
  final bool isActive;
  final DateTime createdAt;
  const Account({
    required this.id,
    required this.name,
    required this.type,
    required this.url,
    this.username,
    this.password,
    required this.isActive,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['url'] = Variable<String>(url);
    if (!nullToAbsent || username != null) {
      map['username'] = Variable<String>(username);
    }
    if (!nullToAbsent || password != null) {
      map['password'] = Variable<String>(password);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AccountsCompanion toCompanion(bool nullToAbsent) {
    return AccountsCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      url: Value(url),
      username: username == null && nullToAbsent
          ? const Value.absent()
          : Value(username),
      password: password == null && nullToAbsent
          ? const Value.absent()
          : Value(password),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
    );
  }

  factory Account.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Account(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      url: serializer.fromJson<String>(json['url']),
      username: serializer.fromJson<String?>(json['username']),
      password: serializer.fromJson<String?>(json['password']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'url': serializer.toJson<String>(url),
      'username': serializer.toJson<String?>(username),
      'password': serializer.toJson<String?>(password),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Account copyWith({
    int? id,
    String? name,
    String? type,
    String? url,
    Value<String?> username = const Value.absent(),
    Value<String?> password = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
  }) => Account(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    url: url ?? this.url,
    username: username.present ? username.value : this.username,
    password: password.present ? password.value : this.password,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
  );
  Account copyWithCompanion(AccountsCompanion data) {
    return Account(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      url: data.url.present ? data.url.value : this.url,
      username: data.username.present ? data.username.value : this.username,
      password: data.password.present ? data.password.value : this.password,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Account(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('url: $url, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, type, url, username, password, isActive, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Account &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.url == this.url &&
          other.username == this.username &&
          other.password == this.password &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt);
}

class AccountsCompanion extends UpdateCompanion<Account> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String> url;
  final Value<String?> username;
  final Value<String?> password;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  const AccountsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.url = const Value.absent(),
    this.username = const Value.absent(),
    this.password = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AccountsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String type,
    required String url,
    this.username = const Value.absent(),
    this.password = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       type = Value(type),
       url = Value(url);
  static Insertable<Account> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? url,
    Expression<String>? username,
    Expression<String>? password,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (url != null) 'url': url,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AccountsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? type,
    Value<String>? url,
    Value<String?>? username,
    Value<String?>? password,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
  }) {
    return AccountsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      url: url ?? this.url,
      username: username ?? this.username,
      password: password ?? this.password,
      isActive: isActive ?? this.isActive,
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
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (password.present) {
      map['password'] = Variable<String>(password.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('url: $url, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ProfilesTable extends Profiles with TableInfo<$ProfilesTable, Profile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _avatarKeyMeta = const VerificationMeta(
    'avatarKey',
  );
  @override
  late final GeneratedColumn<String> avatarKey = GeneratedColumn<String>(
    'avatar_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('default'),
  );
  static const VerificationMeta _isKidsMeta = const VerificationMeta('isKids');
  @override
  late final GeneratedColumn<bool> isKids = GeneratedColumn<bool>(
    'is_kids',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_kids" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _pinMeta = const VerificationMeta('pin');
  @override
  late final GeneratedColumn<String> pin = GeneratedColumn<String>(
    'pin',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    avatarKey,
    isKids,
    pin,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Profile> instance, {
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
    if (data.containsKey('avatar_key')) {
      context.handle(
        _avatarKeyMeta,
        avatarKey.isAcceptableOrUnknown(data['avatar_key']!, _avatarKeyMeta),
      );
    }
    if (data.containsKey('is_kids')) {
      context.handle(
        _isKidsMeta,
        isKids.isAcceptableOrUnknown(data['is_kids']!, _isKidsMeta),
      );
    }
    if (data.containsKey('pin')) {
      context.handle(
        _pinMeta,
        pin.isAcceptableOrUnknown(data['pin']!, _pinMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      avatarKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_key'],
      )!,
      isKids: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_kids'],
      )!,
      pin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }
}

class Profile extends DataClass implements Insertable<Profile> {
  final int id;
  final String name;
  final String avatarKey;
  final bool isKids;

  /// Optional 4-digit PIN gating the switch INTO this profile. Set
  /// only on kids profiles by parents; null elsewhere.
  final String? pin;
  final DateTime createdAt;
  const Profile({
    required this.id,
    required this.name,
    required this.avatarKey,
    required this.isKids,
    this.pin,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['avatar_key'] = Variable<String>(avatarKey);
    map['is_kids'] = Variable<bool>(isKids);
    if (!nullToAbsent || pin != null) {
      map['pin'] = Variable<String>(pin);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      id: Value(id),
      name: Value(name),
      avatarKey: Value(avatarKey),
      isKids: Value(isKids),
      pin: pin == null && nullToAbsent ? const Value.absent() : Value(pin),
      createdAt: Value(createdAt),
    );
  }

  factory Profile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Profile(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      avatarKey: serializer.fromJson<String>(json['avatarKey']),
      isKids: serializer.fromJson<bool>(json['isKids']),
      pin: serializer.fromJson<String?>(json['pin']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'avatarKey': serializer.toJson<String>(avatarKey),
      'isKids': serializer.toJson<bool>(isKids),
      'pin': serializer.toJson<String?>(pin),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Profile copyWith({
    int? id,
    String? name,
    String? avatarKey,
    bool? isKids,
    Value<String?> pin = const Value.absent(),
    DateTime? createdAt,
  }) => Profile(
    id: id ?? this.id,
    name: name ?? this.name,
    avatarKey: avatarKey ?? this.avatarKey,
    isKids: isKids ?? this.isKids,
    pin: pin.present ? pin.value : this.pin,
    createdAt: createdAt ?? this.createdAt,
  );
  Profile copyWithCompanion(ProfilesCompanion data) {
    return Profile(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      avatarKey: data.avatarKey.present ? data.avatarKey.value : this.avatarKey,
      isKids: data.isKids.present ? data.isKids.value : this.isKids,
      pin: data.pin.present ? data.pin.value : this.pin,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Profile(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('avatarKey: $avatarKey, ')
          ..write('isKids: $isKids, ')
          ..write('pin: $pin, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, avatarKey, isKids, pin, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Profile &&
          other.id == this.id &&
          other.name == this.name &&
          other.avatarKey == this.avatarKey &&
          other.isKids == this.isKids &&
          other.pin == this.pin &&
          other.createdAt == this.createdAt);
}

class ProfilesCompanion extends UpdateCompanion<Profile> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> avatarKey;
  final Value<bool> isKids;
  final Value<String?> pin;
  final Value<DateTime> createdAt;
  const ProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.avatarKey = const Value.absent(),
    this.isKids = const Value.absent(),
    this.pin = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ProfilesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.avatarKey = const Value.absent(),
    this.isKids = const Value.absent(),
    this.pin = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Profile> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? avatarKey,
    Expression<bool>? isKids,
    Expression<String>? pin,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (avatarKey != null) 'avatar_key': avatarKey,
      if (isKids != null) 'is_kids': isKids,
      if (pin != null) 'pin': pin,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ProfilesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? avatarKey,
    Value<bool>? isKids,
    Value<String?>? pin,
    Value<DateTime>? createdAt,
  }) {
    return ProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarKey: avatarKey ?? this.avatarKey,
      isKids: isKids ?? this.isKids,
      pin: pin ?? this.pin,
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
    if (avatarKey.present) {
      map['avatar_key'] = Variable<String>(avatarKey.value);
    }
    if (isKids.present) {
      map['is_kids'] = Variable<bool>(isKids.value);
    }
    if (pin.present) {
      map['pin'] = Variable<String>(pin.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('avatarKey: $avatarKey, ')
          ..write('isKids: $isKids, ')
          ..write('pin: $pin, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isHiddenMeta = const VerificationMeta(
    'isHidden',
  );
  @override
  late final GeneratedColumn<bool> isHidden = GeneratedColumn<bool>(
    'is_hidden',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_hidden" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [accountId, id, name, type, isHidden];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<Category> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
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
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('is_hidden')) {
      context.handle(
        _isHiddenMeta,
        isHidden.isAcceptableOrUnknown(data['is_hidden']!, _isHiddenMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id, type, accountId};
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      isHidden: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_hidden'],
      )!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final int accountId;
  final String id;
  final String name;
  final String type;
  final bool isHidden;
  const Category({
    required this.accountId,
    required this.id,
    required this.name,
    required this.type,
    required this.isHidden,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['is_hidden'] = Variable<bool>(isHidden);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      accountId: Value(accountId),
      id: Value(id),
      name: Value(name),
      type: Value(type),
      isHidden: Value(isHidden),
    );
  }

  factory Category.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      accountId: serializer.fromJson<int>(json['accountId']),
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      isHidden: serializer.fromJson<bool>(json['isHidden']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'isHidden': serializer.toJson<bool>(isHidden),
    };
  }

  Category copyWith({
    int? accountId,
    String? id,
    String? name,
    String? type,
    bool? isHidden,
  }) => Category(
    accountId: accountId ?? this.accountId,
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    isHidden: isHidden ?? this.isHidden,
  );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      isHidden: data.isHidden.present ? data.isHidden.value : this.isHidden,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('accountId: $accountId, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('isHidden: $isHidden')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(accountId, id, name, type, isHidden);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.accountId == this.accountId &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.isHidden == this.isHidden);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<int> accountId;
  final Value<String> id;
  final Value<String> name;
  final Value<String> type;
  final Value<bool> isHidden;
  final Value<int> rowid;
  const CategoriesCompanion({
    this.accountId = const Value.absent(),
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.isHidden = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriesCompanion.insert({
    this.accountId = const Value.absent(),
    required String id,
    required String name,
    required String type,
    this.isHidden = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       type = Value(type);
  static Insertable<Category> custom({
    Expression<int>? accountId,
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<bool>? isHidden,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (isHidden != null) 'is_hidden': isHidden,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriesCompanion copyWith({
    Value<int>? accountId,
    Value<String>? id,
    Value<String>? name,
    Value<String>? type,
    Value<bool>? isHidden,
    Value<int>? rowid,
  }) {
    return CategoriesCompanion(
      accountId: accountId ?? this.accountId,
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      isHidden: isHidden ?? this.isHidden,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (isHidden.present) {
      map['is_hidden'] = Variable<bool>(isHidden.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('accountId: $accountId, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('isHidden: $isHidden, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChannelsTable extends Channels with TableInfo<$ChannelsTable, Channel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChannelsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _streamIdMeta = const VerificationMeta(
    'streamId',
  );
  @override
  late final GeneratedColumn<int> streamId = GeneratedColumn<int>(
    'stream_id',
    aliasedName,
    false,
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id)',
    ),
  );
  static const VerificationMeta _streamIconMeta = const VerificationMeta(
    'streamIcon',
  );
  @override
  late final GeneratedColumn<String> streamIcon = GeneratedColumn<String>(
    'stream_icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<double> rating = GeneratedColumn<double>(
    'rating',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<String> year = GeneratedColumn<String>(
    'year',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addedMeta = const VerificationMeta('added');
  @override
  late final GeneratedColumn<String> added = GeneratedColumn<String>(
    'added',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _backdropPathMeta = const VerificationMeta(
    'backdropPath',
  );
  @override
  late final GeneratedColumn<String> backdropPath = GeneratedColumn<String>(
    'backdrop_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _youtubeTrailerMeta = const VerificationMeta(
    'youtubeTrailer',
  );
  @override
  late final GeneratedColumn<String> youtubeTrailer = GeneratedColumn<String>(
    'youtube_trailer',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genreMeta = const VerificationMeta('genre');
  @override
  late final GeneratedColumn<String> genre = GeneratedColumn<String>(
    'genre',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _plotMeta = const VerificationMeta('plot');
  @override
  late final GeneratedColumn<String> plot = GeneratedColumn<String>(
    'plot',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _directorMeta = const VerificationMeta(
    'director',
  );
  @override
  late final GeneratedColumn<String> director = GeneratedColumn<String>(
    'director',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _castMeta = const VerificationMeta('cast');
  @override
  late final GeneratedColumn<String> cast = GeneratedColumn<String>(
    'cast',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _streamUrlMeta = const VerificationMeta(
    'streamUrl',
  );
  @override
  late final GeneratedColumn<String> streamUrl = GeneratedColumn<String>(
    'stream_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _playbackHeadersMeta = const VerificationMeta(
    'playbackHeaders',
  );
  @override
  late final GeneratedColumn<String> playbackHeaders = GeneratedColumn<String>(
    'playback_headers',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catchupMetadataMeta = const VerificationMeta(
    'catchupMetadata',
  );
  @override
  late final GeneratedColumn<String> catchupMetadata = GeneratedColumn<String>(
    'catchup_metadata',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _containerExtensionMeta =
      const VerificationMeta('containerExtension');
  @override
  late final GeneratedColumn<String> containerExtension =
      GeneratedColumn<String>(
        'container_extension',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _epgChannelIdMeta = const VerificationMeta(
    'epgChannelId',
  );
  @override
  late final GeneratedColumn<String> epgChannelId = GeneratedColumn<String>(
    'epg_channel_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _searchTextMeta = const VerificationMeta(
    'searchText',
  );
  @override
  late final GeneratedColumn<String> searchText = GeneratedColumn<String>(
    'search_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _workKeyMeta = const VerificationMeta(
    'workKey',
  );
  @override
  late final GeneratedColumn<String> workKey = GeneratedColumn<String>(
    'work_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    streamId,
    name,
    type,
    categoryId,
    streamIcon,
    rating,
    year,
    added,
    backdropPath,
    youtubeTrailer,
    genre,
    plot,
    director,
    cast,
    streamUrl,
    playbackHeaders,
    catchupMetadata,
    containerExtension,
    epgChannelId,
    searchText,
    workKey,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'channels';
  @override
  VerificationContext validateIntegrity(
    Insertable<Channel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('stream_id')) {
      context.handle(
        _streamIdMeta,
        streamId.isAcceptableOrUnknown(data['stream_id']!, _streamIdMeta),
      );
    } else if (isInserting) {
      context.missing(_streamIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('stream_icon')) {
      context.handle(
        _streamIconMeta,
        streamIcon.isAcceptableOrUnknown(data['stream_icon']!, _streamIconMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    }
    if (data.containsKey('added')) {
      context.handle(
        _addedMeta,
        added.isAcceptableOrUnknown(data['added']!, _addedMeta),
      );
    }
    if (data.containsKey('backdrop_path')) {
      context.handle(
        _backdropPathMeta,
        backdropPath.isAcceptableOrUnknown(
          data['backdrop_path']!,
          _backdropPathMeta,
        ),
      );
    }
    if (data.containsKey('youtube_trailer')) {
      context.handle(
        _youtubeTrailerMeta,
        youtubeTrailer.isAcceptableOrUnknown(
          data['youtube_trailer']!,
          _youtubeTrailerMeta,
        ),
      );
    }
    if (data.containsKey('genre')) {
      context.handle(
        _genreMeta,
        genre.isAcceptableOrUnknown(data['genre']!, _genreMeta),
      );
    }
    if (data.containsKey('plot')) {
      context.handle(
        _plotMeta,
        plot.isAcceptableOrUnknown(data['plot']!, _plotMeta),
      );
    }
    if (data.containsKey('director')) {
      context.handle(
        _directorMeta,
        director.isAcceptableOrUnknown(data['director']!, _directorMeta),
      );
    }
    if (data.containsKey('cast')) {
      context.handle(
        _castMeta,
        cast.isAcceptableOrUnknown(data['cast']!, _castMeta),
      );
    }
    if (data.containsKey('stream_url')) {
      context.handle(
        _streamUrlMeta,
        streamUrl.isAcceptableOrUnknown(data['stream_url']!, _streamUrlMeta),
      );
    }
    if (data.containsKey('playback_headers')) {
      context.handle(
        _playbackHeadersMeta,
        playbackHeaders.isAcceptableOrUnknown(
          data['playback_headers']!,
          _playbackHeadersMeta,
        ),
      );
    }
    if (data.containsKey('catchup_metadata')) {
      context.handle(
        _catchupMetadataMeta,
        catchupMetadata.isAcceptableOrUnknown(
          data['catchup_metadata']!,
          _catchupMetadataMeta,
        ),
      );
    }
    if (data.containsKey('container_extension')) {
      context.handle(
        _containerExtensionMeta,
        containerExtension.isAcceptableOrUnknown(
          data['container_extension']!,
          _containerExtensionMeta,
        ),
      );
    }
    if (data.containsKey('epg_channel_id')) {
      context.handle(
        _epgChannelIdMeta,
        epgChannelId.isAcceptableOrUnknown(
          data['epg_channel_id']!,
          _epgChannelIdMeta,
        ),
      );
    }
    if (data.containsKey('search_text')) {
      context.handle(
        _searchTextMeta,
        searchText.isAcceptableOrUnknown(data['search_text']!, _searchTextMeta),
      );
    }
    if (data.containsKey('work_key')) {
      context.handle(
        _workKeyMeta,
        workKey.isAcceptableOrUnknown(data['work_key']!, _workKeyMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {streamId, type, accountId};
  @override
  Channel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Channel(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      streamId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stream_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      streamIcon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stream_icon'],
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating'],
      ),
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}year'],
      ),
      added: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}added'],
      ),
      backdropPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backdrop_path'],
      ),
      youtubeTrailer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}youtube_trailer'],
      ),
      genre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}genre'],
      ),
      plot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plot'],
      ),
      director: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}director'],
      ),
      cast: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cast'],
      ),
      streamUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stream_url'],
      ),
      playbackHeaders: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}playback_headers'],
      ),
      catchupMetadata: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catchup_metadata'],
      ),
      containerExtension: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}container_extension'],
      ),
      epgChannelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}epg_channel_id'],
      ),
      searchText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text'],
      ),
      workKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}work_key'],
      ),
    );
  }

  @override
  $ChannelsTable createAlias(String alias) {
    return $ChannelsTable(attachedDatabase, alias);
  }
}

class Channel extends DataClass implements Insertable<Channel> {
  final int accountId;
  final int streamId;
  final String name;
  final String type;
  final String categoryId;
  final String? streamIcon;
  final double? rating;
  final String? year;
  final String? added;
  final String? backdropPath;
  final String? youtubeTrailer;
  final String? genre;
  final String? plot;
  final String? director;
  final String? cast;
  final String? streamUrl;
  final String? playbackHeaders;
  final String? catchupMetadata;
  final String? containerExtension;
  final String? epgChannelId;
  final String? searchText;
  final String? workKey;
  const Channel({
    required this.accountId,
    required this.streamId,
    required this.name,
    required this.type,
    required this.categoryId,
    this.streamIcon,
    this.rating,
    this.year,
    this.added,
    this.backdropPath,
    this.youtubeTrailer,
    this.genre,
    this.plot,
    this.director,
    this.cast,
    this.streamUrl,
    this.playbackHeaders,
    this.catchupMetadata,
    this.containerExtension,
    this.epgChannelId,
    this.searchText,
    this.workKey,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['stream_id'] = Variable<int>(streamId);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['category_id'] = Variable<String>(categoryId);
    if (!nullToAbsent || streamIcon != null) {
      map['stream_icon'] = Variable<String>(streamIcon);
    }
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<double>(rating);
    }
    if (!nullToAbsent || year != null) {
      map['year'] = Variable<String>(year);
    }
    if (!nullToAbsent || added != null) {
      map['added'] = Variable<String>(added);
    }
    if (!nullToAbsent || backdropPath != null) {
      map['backdrop_path'] = Variable<String>(backdropPath);
    }
    if (!nullToAbsent || youtubeTrailer != null) {
      map['youtube_trailer'] = Variable<String>(youtubeTrailer);
    }
    if (!nullToAbsent || genre != null) {
      map['genre'] = Variable<String>(genre);
    }
    if (!nullToAbsent || plot != null) {
      map['plot'] = Variable<String>(plot);
    }
    if (!nullToAbsent || director != null) {
      map['director'] = Variable<String>(director);
    }
    if (!nullToAbsent || cast != null) {
      map['cast'] = Variable<String>(cast);
    }
    if (!nullToAbsent || streamUrl != null) {
      map['stream_url'] = Variable<String>(streamUrl);
    }
    if (!nullToAbsent || playbackHeaders != null) {
      map['playback_headers'] = Variable<String>(playbackHeaders);
    }
    if (!nullToAbsent || catchupMetadata != null) {
      map['catchup_metadata'] = Variable<String>(catchupMetadata);
    }
    if (!nullToAbsent || containerExtension != null) {
      map['container_extension'] = Variable<String>(containerExtension);
    }
    if (!nullToAbsent || epgChannelId != null) {
      map['epg_channel_id'] = Variable<String>(epgChannelId);
    }
    if (!nullToAbsent || searchText != null) {
      map['search_text'] = Variable<String>(searchText);
    }
    if (!nullToAbsent || workKey != null) {
      map['work_key'] = Variable<String>(workKey);
    }
    return map;
  }

  ChannelsCompanion toCompanion(bool nullToAbsent) {
    return ChannelsCompanion(
      accountId: Value(accountId),
      streamId: Value(streamId),
      name: Value(name),
      type: Value(type),
      categoryId: Value(categoryId),
      streamIcon: streamIcon == null && nullToAbsent
          ? const Value.absent()
          : Value(streamIcon),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      year: year == null && nullToAbsent ? const Value.absent() : Value(year),
      added: added == null && nullToAbsent
          ? const Value.absent()
          : Value(added),
      backdropPath: backdropPath == null && nullToAbsent
          ? const Value.absent()
          : Value(backdropPath),
      youtubeTrailer: youtubeTrailer == null && nullToAbsent
          ? const Value.absent()
          : Value(youtubeTrailer),
      genre: genre == null && nullToAbsent
          ? const Value.absent()
          : Value(genre),
      plot: plot == null && nullToAbsent ? const Value.absent() : Value(plot),
      director: director == null && nullToAbsent
          ? const Value.absent()
          : Value(director),
      cast: cast == null && nullToAbsent ? const Value.absent() : Value(cast),
      streamUrl: streamUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(streamUrl),
      playbackHeaders: playbackHeaders == null && nullToAbsent
          ? const Value.absent()
          : Value(playbackHeaders),
      catchupMetadata: catchupMetadata == null && nullToAbsent
          ? const Value.absent()
          : Value(catchupMetadata),
      containerExtension: containerExtension == null && nullToAbsent
          ? const Value.absent()
          : Value(containerExtension),
      epgChannelId: epgChannelId == null && nullToAbsent
          ? const Value.absent()
          : Value(epgChannelId),
      searchText: searchText == null && nullToAbsent
          ? const Value.absent()
          : Value(searchText),
      workKey: workKey == null && nullToAbsent
          ? const Value.absent()
          : Value(workKey),
    );
  }

  factory Channel.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Channel(
      accountId: serializer.fromJson<int>(json['accountId']),
      streamId: serializer.fromJson<int>(json['streamId']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      streamIcon: serializer.fromJson<String?>(json['streamIcon']),
      rating: serializer.fromJson<double?>(json['rating']),
      year: serializer.fromJson<String?>(json['year']),
      added: serializer.fromJson<String?>(json['added']),
      backdropPath: serializer.fromJson<String?>(json['backdropPath']),
      youtubeTrailer: serializer.fromJson<String?>(json['youtubeTrailer']),
      genre: serializer.fromJson<String?>(json['genre']),
      plot: serializer.fromJson<String?>(json['plot']),
      director: serializer.fromJson<String?>(json['director']),
      cast: serializer.fromJson<String?>(json['cast']),
      streamUrl: serializer.fromJson<String?>(json['streamUrl']),
      playbackHeaders: serializer.fromJson<String?>(json['playbackHeaders']),
      catchupMetadata: serializer.fromJson<String?>(json['catchupMetadata']),
      containerExtension: serializer.fromJson<String?>(
        json['containerExtension'],
      ),
      epgChannelId: serializer.fromJson<String?>(json['epgChannelId']),
      searchText: serializer.fromJson<String?>(json['searchText']),
      workKey: serializer.fromJson<String?>(json['workKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'streamId': serializer.toJson<int>(streamId),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'categoryId': serializer.toJson<String>(categoryId),
      'streamIcon': serializer.toJson<String?>(streamIcon),
      'rating': serializer.toJson<double?>(rating),
      'year': serializer.toJson<String?>(year),
      'added': serializer.toJson<String?>(added),
      'backdropPath': serializer.toJson<String?>(backdropPath),
      'youtubeTrailer': serializer.toJson<String?>(youtubeTrailer),
      'genre': serializer.toJson<String?>(genre),
      'plot': serializer.toJson<String?>(plot),
      'director': serializer.toJson<String?>(director),
      'cast': serializer.toJson<String?>(cast),
      'streamUrl': serializer.toJson<String?>(streamUrl),
      'playbackHeaders': serializer.toJson<String?>(playbackHeaders),
      'catchupMetadata': serializer.toJson<String?>(catchupMetadata),
      'containerExtension': serializer.toJson<String?>(containerExtension),
      'epgChannelId': serializer.toJson<String?>(epgChannelId),
      'searchText': serializer.toJson<String?>(searchText),
      'workKey': serializer.toJson<String?>(workKey),
    };
  }

  Channel copyWith({
    int? accountId,
    int? streamId,
    String? name,
    String? type,
    String? categoryId,
    Value<String?> streamIcon = const Value.absent(),
    Value<double?> rating = const Value.absent(),
    Value<String?> year = const Value.absent(),
    Value<String?> added = const Value.absent(),
    Value<String?> backdropPath = const Value.absent(),
    Value<String?> youtubeTrailer = const Value.absent(),
    Value<String?> genre = const Value.absent(),
    Value<String?> plot = const Value.absent(),
    Value<String?> director = const Value.absent(),
    Value<String?> cast = const Value.absent(),
    Value<String?> streamUrl = const Value.absent(),
    Value<String?> playbackHeaders = const Value.absent(),
    Value<String?> catchupMetadata = const Value.absent(),
    Value<String?> containerExtension = const Value.absent(),
    Value<String?> epgChannelId = const Value.absent(),
    Value<String?> searchText = const Value.absent(),
    Value<String?> workKey = const Value.absent(),
  }) => Channel(
    accountId: accountId ?? this.accountId,
    streamId: streamId ?? this.streamId,
    name: name ?? this.name,
    type: type ?? this.type,
    categoryId: categoryId ?? this.categoryId,
    streamIcon: streamIcon.present ? streamIcon.value : this.streamIcon,
    rating: rating.present ? rating.value : this.rating,
    year: year.present ? year.value : this.year,
    added: added.present ? added.value : this.added,
    backdropPath: backdropPath.present ? backdropPath.value : this.backdropPath,
    youtubeTrailer: youtubeTrailer.present
        ? youtubeTrailer.value
        : this.youtubeTrailer,
    genre: genre.present ? genre.value : this.genre,
    plot: plot.present ? plot.value : this.plot,
    director: director.present ? director.value : this.director,
    cast: cast.present ? cast.value : this.cast,
    streamUrl: streamUrl.present ? streamUrl.value : this.streamUrl,
    playbackHeaders: playbackHeaders.present
        ? playbackHeaders.value
        : this.playbackHeaders,
    catchupMetadata: catchupMetadata.present
        ? catchupMetadata.value
        : this.catchupMetadata,
    containerExtension: containerExtension.present
        ? containerExtension.value
        : this.containerExtension,
    epgChannelId: epgChannelId.present ? epgChannelId.value : this.epgChannelId,
    searchText: searchText.present ? searchText.value : this.searchText,
    workKey: workKey.present ? workKey.value : this.workKey,
  );
  Channel copyWithCompanion(ChannelsCompanion data) {
    return Channel(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      streamId: data.streamId.present ? data.streamId.value : this.streamId,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      streamIcon: data.streamIcon.present
          ? data.streamIcon.value
          : this.streamIcon,
      rating: data.rating.present ? data.rating.value : this.rating,
      year: data.year.present ? data.year.value : this.year,
      added: data.added.present ? data.added.value : this.added,
      backdropPath: data.backdropPath.present
          ? data.backdropPath.value
          : this.backdropPath,
      youtubeTrailer: data.youtubeTrailer.present
          ? data.youtubeTrailer.value
          : this.youtubeTrailer,
      genre: data.genre.present ? data.genre.value : this.genre,
      plot: data.plot.present ? data.plot.value : this.plot,
      director: data.director.present ? data.director.value : this.director,
      cast: data.cast.present ? data.cast.value : this.cast,
      streamUrl: data.streamUrl.present ? data.streamUrl.value : this.streamUrl,
      playbackHeaders: data.playbackHeaders.present
          ? data.playbackHeaders.value
          : this.playbackHeaders,
      catchupMetadata: data.catchupMetadata.present
          ? data.catchupMetadata.value
          : this.catchupMetadata,
      containerExtension: data.containerExtension.present
          ? data.containerExtension.value
          : this.containerExtension,
      epgChannelId: data.epgChannelId.present
          ? data.epgChannelId.value
          : this.epgChannelId,
      searchText: data.searchText.present
          ? data.searchText.value
          : this.searchText,
      workKey: data.workKey.present ? data.workKey.value : this.workKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Channel(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('categoryId: $categoryId, ')
          ..write('streamIcon: $streamIcon, ')
          ..write('rating: $rating, ')
          ..write('year: $year, ')
          ..write('added: $added, ')
          ..write('backdropPath: $backdropPath, ')
          ..write('youtubeTrailer: $youtubeTrailer, ')
          ..write('genre: $genre, ')
          ..write('plot: $plot, ')
          ..write('director: $director, ')
          ..write('cast: $cast, ')
          ..write('streamUrl: $streamUrl, ')
          ..write('playbackHeaders: $playbackHeaders, ')
          ..write('catchupMetadata: $catchupMetadata, ')
          ..write('containerExtension: $containerExtension, ')
          ..write('epgChannelId: $epgChannelId, ')
          ..write('searchText: $searchText, ')
          ..write('workKey: $workKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    accountId,
    streamId,
    name,
    type,
    categoryId,
    streamIcon,
    rating,
    year,
    added,
    backdropPath,
    youtubeTrailer,
    genre,
    plot,
    director,
    cast,
    streamUrl,
    playbackHeaders,
    catchupMetadata,
    containerExtension,
    epgChannelId,
    searchText,
    workKey,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Channel &&
          other.accountId == this.accountId &&
          other.streamId == this.streamId &&
          other.name == this.name &&
          other.type == this.type &&
          other.categoryId == this.categoryId &&
          other.streamIcon == this.streamIcon &&
          other.rating == this.rating &&
          other.year == this.year &&
          other.added == this.added &&
          other.backdropPath == this.backdropPath &&
          other.youtubeTrailer == this.youtubeTrailer &&
          other.genre == this.genre &&
          other.plot == this.plot &&
          other.director == this.director &&
          other.cast == this.cast &&
          other.streamUrl == this.streamUrl &&
          other.playbackHeaders == this.playbackHeaders &&
          other.catchupMetadata == this.catchupMetadata &&
          other.containerExtension == this.containerExtension &&
          other.epgChannelId == this.epgChannelId &&
          other.searchText == this.searchText &&
          other.workKey == this.workKey);
}

class ChannelsCompanion extends UpdateCompanion<Channel> {
  final Value<int> accountId;
  final Value<int> streamId;
  final Value<String> name;
  final Value<String> type;
  final Value<String> categoryId;
  final Value<String?> streamIcon;
  final Value<double?> rating;
  final Value<String?> year;
  final Value<String?> added;
  final Value<String?> backdropPath;
  final Value<String?> youtubeTrailer;
  final Value<String?> genre;
  final Value<String?> plot;
  final Value<String?> director;
  final Value<String?> cast;
  final Value<String?> streamUrl;
  final Value<String?> playbackHeaders;
  final Value<String?> catchupMetadata;
  final Value<String?> containerExtension;
  final Value<String?> epgChannelId;
  final Value<String?> searchText;
  final Value<String?> workKey;
  final Value<int> rowid;
  const ChannelsCompanion({
    this.accountId = const Value.absent(),
    this.streamId = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.streamIcon = const Value.absent(),
    this.rating = const Value.absent(),
    this.year = const Value.absent(),
    this.added = const Value.absent(),
    this.backdropPath = const Value.absent(),
    this.youtubeTrailer = const Value.absent(),
    this.genre = const Value.absent(),
    this.plot = const Value.absent(),
    this.director = const Value.absent(),
    this.cast = const Value.absent(),
    this.streamUrl = const Value.absent(),
    this.playbackHeaders = const Value.absent(),
    this.catchupMetadata = const Value.absent(),
    this.containerExtension = const Value.absent(),
    this.epgChannelId = const Value.absent(),
    this.searchText = const Value.absent(),
    this.workKey = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChannelsCompanion.insert({
    this.accountId = const Value.absent(),
    required int streamId,
    required String name,
    required String type,
    required String categoryId,
    this.streamIcon = const Value.absent(),
    this.rating = const Value.absent(),
    this.year = const Value.absent(),
    this.added = const Value.absent(),
    this.backdropPath = const Value.absent(),
    this.youtubeTrailer = const Value.absent(),
    this.genre = const Value.absent(),
    this.plot = const Value.absent(),
    this.director = const Value.absent(),
    this.cast = const Value.absent(),
    this.streamUrl = const Value.absent(),
    this.playbackHeaders = const Value.absent(),
    this.catchupMetadata = const Value.absent(),
    this.containerExtension = const Value.absent(),
    this.epgChannelId = const Value.absent(),
    this.searchText = const Value.absent(),
    this.workKey = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : streamId = Value(streamId),
       name = Value(name),
       type = Value(type),
       categoryId = Value(categoryId);
  static Insertable<Channel> custom({
    Expression<int>? accountId,
    Expression<int>? streamId,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? categoryId,
    Expression<String>? streamIcon,
    Expression<double>? rating,
    Expression<String>? year,
    Expression<String>? added,
    Expression<String>? backdropPath,
    Expression<String>? youtubeTrailer,
    Expression<String>? genre,
    Expression<String>? plot,
    Expression<String>? director,
    Expression<String>? cast,
    Expression<String>? streamUrl,
    Expression<String>? playbackHeaders,
    Expression<String>? catchupMetadata,
    Expression<String>? containerExtension,
    Expression<String>? epgChannelId,
    Expression<String>? searchText,
    Expression<String>? workKey,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (streamId != null) 'stream_id': streamId,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (categoryId != null) 'category_id': categoryId,
      if (streamIcon != null) 'stream_icon': streamIcon,
      if (rating != null) 'rating': rating,
      if (year != null) 'year': year,
      if (added != null) 'added': added,
      if (backdropPath != null) 'backdrop_path': backdropPath,
      if (youtubeTrailer != null) 'youtube_trailer': youtubeTrailer,
      if (genre != null) 'genre': genre,
      if (plot != null) 'plot': plot,
      if (director != null) 'director': director,
      if (cast != null) 'cast': cast,
      if (streamUrl != null) 'stream_url': streamUrl,
      if (playbackHeaders != null) 'playback_headers': playbackHeaders,
      if (catchupMetadata != null) 'catchup_metadata': catchupMetadata,
      if (containerExtension != null) 'container_extension': containerExtension,
      if (epgChannelId != null) 'epg_channel_id': epgChannelId,
      if (searchText != null) 'search_text': searchText,
      if (workKey != null) 'work_key': workKey,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChannelsCompanion copyWith({
    Value<int>? accountId,
    Value<int>? streamId,
    Value<String>? name,
    Value<String>? type,
    Value<String>? categoryId,
    Value<String?>? streamIcon,
    Value<double?>? rating,
    Value<String?>? year,
    Value<String?>? added,
    Value<String?>? backdropPath,
    Value<String?>? youtubeTrailer,
    Value<String?>? genre,
    Value<String?>? plot,
    Value<String?>? director,
    Value<String?>? cast,
    Value<String?>? streamUrl,
    Value<String?>? playbackHeaders,
    Value<String?>? catchupMetadata,
    Value<String?>? containerExtension,
    Value<String?>? epgChannelId,
    Value<String?>? searchText,
    Value<String?>? workKey,
    Value<int>? rowid,
  }) {
    return ChannelsCompanion(
      accountId: accountId ?? this.accountId,
      streamId: streamId ?? this.streamId,
      name: name ?? this.name,
      type: type ?? this.type,
      categoryId: categoryId ?? this.categoryId,
      streamIcon: streamIcon ?? this.streamIcon,
      rating: rating ?? this.rating,
      year: year ?? this.year,
      added: added ?? this.added,
      backdropPath: backdropPath ?? this.backdropPath,
      youtubeTrailer: youtubeTrailer ?? this.youtubeTrailer,
      genre: genre ?? this.genre,
      plot: plot ?? this.plot,
      director: director ?? this.director,
      cast: cast ?? this.cast,
      streamUrl: streamUrl ?? this.streamUrl,
      playbackHeaders: playbackHeaders ?? this.playbackHeaders,
      catchupMetadata: catchupMetadata ?? this.catchupMetadata,
      containerExtension: containerExtension ?? this.containerExtension,
      epgChannelId: epgChannelId ?? this.epgChannelId,
      searchText: searchText ?? this.searchText,
      workKey: workKey ?? this.workKey,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (streamId.present) {
      map['stream_id'] = Variable<int>(streamId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (streamIcon.present) {
      map['stream_icon'] = Variable<String>(streamIcon.value);
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    if (year.present) {
      map['year'] = Variable<String>(year.value);
    }
    if (added.present) {
      map['added'] = Variable<String>(added.value);
    }
    if (backdropPath.present) {
      map['backdrop_path'] = Variable<String>(backdropPath.value);
    }
    if (youtubeTrailer.present) {
      map['youtube_trailer'] = Variable<String>(youtubeTrailer.value);
    }
    if (genre.present) {
      map['genre'] = Variable<String>(genre.value);
    }
    if (plot.present) {
      map['plot'] = Variable<String>(plot.value);
    }
    if (director.present) {
      map['director'] = Variable<String>(director.value);
    }
    if (cast.present) {
      map['cast'] = Variable<String>(cast.value);
    }
    if (streamUrl.present) {
      map['stream_url'] = Variable<String>(streamUrl.value);
    }
    if (playbackHeaders.present) {
      map['playback_headers'] = Variable<String>(playbackHeaders.value);
    }
    if (catchupMetadata.present) {
      map['catchup_metadata'] = Variable<String>(catchupMetadata.value);
    }
    if (containerExtension.present) {
      map['container_extension'] = Variable<String>(containerExtension.value);
    }
    if (epgChannelId.present) {
      map['epg_channel_id'] = Variable<String>(epgChannelId.value);
    }
    if (searchText.present) {
      map['search_text'] = Variable<String>(searchText.value);
    }
    if (workKey.present) {
      map['work_key'] = Variable<String>(workKey.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChannelsCompanion(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('categoryId: $categoryId, ')
          ..write('streamIcon: $streamIcon, ')
          ..write('rating: $rating, ')
          ..write('year: $year, ')
          ..write('added: $added, ')
          ..write('backdropPath: $backdropPath, ')
          ..write('youtubeTrailer: $youtubeTrailer, ')
          ..write('genre: $genre, ')
          ..write('plot: $plot, ')
          ..write('director: $director, ')
          ..write('cast: $cast, ')
          ..write('streamUrl: $streamUrl, ')
          ..write('playbackHeaders: $playbackHeaders, ')
          ..write('catchupMetadata: $catchupMetadata, ')
          ..write('containerExtension: $containerExtension, ')
          ..write('epgChannelId: $epgChannelId, ')
          ..write('searchText: $searchText, ')
          ..write('workKey: $workKey, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProgramsTable extends Programs with TableInfo<$ProgramsTable, Program> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgramsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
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
  static const VerificationMeta _channelIdMeta = const VerificationMeta(
    'channelId',
  );
  @override
  late final GeneratedColumn<int> channelId = GeneratedColumn<int>(
    'channel_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES channels (stream_id)',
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
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<DateTime> start = GeneratedColumn<DateTime>(
    'start',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stopMeta = const VerificationMeta('stop');
  @override
  late final GeneratedColumn<DateTime> stop = GeneratedColumn<DateTime>(
    'stop',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    id,
    channelId,
    title,
    description,
    start,
    stop,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'programs';
  @override
  VerificationContext validateIntegrity(
    Insertable<Program> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('channel_id')) {
      context.handle(
        _channelIdMeta,
        channelId.isAcceptableOrUnknown(data['channel_id']!, _channelIdMeta),
      );
    } else if (isInserting) {
      context.missing(_channelIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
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
    if (data.containsKey('start')) {
      context.handle(
        _startMeta,
        start.isAcceptableOrUnknown(data['start']!, _startMeta),
      );
    } else if (isInserting) {
      context.missing(_startMeta);
    }
    if (data.containsKey('stop')) {
      context.handle(
        _stopMeta,
        stop.isAcceptableOrUnknown(data['stop']!, _stopMeta),
      );
    } else if (isInserting) {
      context.missing(_stopMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Program map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Program(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      channelId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}channel_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      start: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start'],
      )!,
      stop: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}stop'],
      )!,
    );
  }

  @override
  $ProgramsTable createAlias(String alias) {
    return $ProgramsTable(attachedDatabase, alias);
  }
}

class Program extends DataClass implements Insertable<Program> {
  final int accountId;
  final int id;
  final int channelId;
  final String title;
  final String? description;
  final DateTime start;
  final DateTime stop;
  const Program({
    required this.accountId,
    required this.id,
    required this.channelId,
    required this.title,
    this.description,
    required this.start,
    required this.stop,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['id'] = Variable<int>(id);
    map['channel_id'] = Variable<int>(channelId);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['start'] = Variable<DateTime>(start);
    map['stop'] = Variable<DateTime>(stop);
    return map;
  }

  ProgramsCompanion toCompanion(bool nullToAbsent) {
    return ProgramsCompanion(
      accountId: Value(accountId),
      id: Value(id),
      channelId: Value(channelId),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      start: Value(start),
      stop: Value(stop),
    );
  }

  factory Program.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Program(
      accountId: serializer.fromJson<int>(json['accountId']),
      id: serializer.fromJson<int>(json['id']),
      channelId: serializer.fromJson<int>(json['channelId']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      start: serializer.fromJson<DateTime>(json['start']),
      stop: serializer.fromJson<DateTime>(json['stop']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'id': serializer.toJson<int>(id),
      'channelId': serializer.toJson<int>(channelId),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'start': serializer.toJson<DateTime>(start),
      'stop': serializer.toJson<DateTime>(stop),
    };
  }

  Program copyWith({
    int? accountId,
    int? id,
    int? channelId,
    String? title,
    Value<String?> description = const Value.absent(),
    DateTime? start,
    DateTime? stop,
  }) => Program(
    accountId: accountId ?? this.accountId,
    id: id ?? this.id,
    channelId: channelId ?? this.channelId,
    title: title ?? this.title,
    description: description.present ? description.value : this.description,
    start: start ?? this.start,
    stop: stop ?? this.stop,
  );
  Program copyWithCompanion(ProgramsCompanion data) {
    return Program(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      id: data.id.present ? data.id.value : this.id,
      channelId: data.channelId.present ? data.channelId.value : this.channelId,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      start: data.start.present ? data.start.value : this.start,
      stop: data.stop.present ? data.stop.value : this.stop,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Program(')
          ..write('accountId: $accountId, ')
          ..write('id: $id, ')
          ..write('channelId: $channelId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('start: $start, ')
          ..write('stop: $stop')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(accountId, id, channelId, title, description, start, stop);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Program &&
          other.accountId == this.accountId &&
          other.id == this.id &&
          other.channelId == this.channelId &&
          other.title == this.title &&
          other.description == this.description &&
          other.start == this.start &&
          other.stop == this.stop);
}

class ProgramsCompanion extends UpdateCompanion<Program> {
  final Value<int> accountId;
  final Value<int> id;
  final Value<int> channelId;
  final Value<String> title;
  final Value<String?> description;
  final Value<DateTime> start;
  final Value<DateTime> stop;
  const ProgramsCompanion({
    this.accountId = const Value.absent(),
    this.id = const Value.absent(),
    this.channelId = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.start = const Value.absent(),
    this.stop = const Value.absent(),
  });
  ProgramsCompanion.insert({
    this.accountId = const Value.absent(),
    this.id = const Value.absent(),
    required int channelId,
    required String title,
    this.description = const Value.absent(),
    required DateTime start,
    required DateTime stop,
  }) : channelId = Value(channelId),
       title = Value(title),
       start = Value(start),
       stop = Value(stop);
  static Insertable<Program> custom({
    Expression<int>? accountId,
    Expression<int>? id,
    Expression<int>? channelId,
    Expression<String>? title,
    Expression<String>? description,
    Expression<DateTime>? start,
    Expression<DateTime>? stop,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (id != null) 'id': id,
      if (channelId != null) 'channel_id': channelId,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (start != null) 'start': start,
      if (stop != null) 'stop': stop,
    });
  }

  ProgramsCompanion copyWith({
    Value<int>? accountId,
    Value<int>? id,
    Value<int>? channelId,
    Value<String>? title,
    Value<String?>? description,
    Value<DateTime>? start,
    Value<DateTime>? stop,
  }) {
    return ProgramsCompanion(
      accountId: accountId ?? this.accountId,
      id: id ?? this.id,
      channelId: channelId ?? this.channelId,
      title: title ?? this.title,
      description: description ?? this.description,
      start: start ?? this.start,
      stop: stop ?? this.stop,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (channelId.present) {
      map['channel_id'] = Variable<int>(channelId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (start.present) {
      map['start'] = Variable<DateTime>(start.value);
    }
    if (stop.present) {
      map['stop'] = Variable<DateTime>(stop.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgramsCompanion(')
          ..write('accountId: $accountId, ')
          ..write('id: $id, ')
          ..write('channelId: $channelId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('start: $start, ')
          ..write('stop: $stop')
          ..write(')'))
        .toString();
  }
}

class $PlaybackProgressTable extends PlaybackProgress
    with TableInfo<$PlaybackProgressTable, PlaybackProgressData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaybackProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _streamIdMeta = const VerificationMeta(
    'streamId',
  );
  @override
  late final GeneratedColumn<int> streamId = GeneratedColumn<int>(
    'stream_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMeta = const VerificationMeta(
    'duration',
  );
  @override
  late final GeneratedColumn<int> duration = GeneratedColumn<int>(
    'duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _isFinishedMeta = const VerificationMeta(
    'isFinished',
  );
  @override
  late final GeneratedColumn<bool> isFinished = GeneratedColumn<bool>(
    'is_finished',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_finished" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    streamId,
    type,
    position,
    duration,
    updatedAt,
    isFinished,
    profileId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'playback_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlaybackProgressData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('stream_id')) {
      context.handle(
        _streamIdMeta,
        streamId.isAcceptableOrUnknown(data['stream_id']!, _streamIdMeta),
      );
    } else if (isInserting) {
      context.missing(_streamIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('duration')) {
      context.handle(
        _durationMeta,
        duration.isAcceptableOrUnknown(data['duration']!, _durationMeta),
      );
    } else if (isInserting) {
      context.missing(_durationMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_finished')) {
      context.handle(
        _isFinishedMeta,
        isFinished.isAcceptableOrUnknown(data['is_finished']!, _isFinishedMeta),
      );
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {
    streamId,
    type,
    profileId,
    accountId,
  };
  @override
  PlaybackProgressData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaybackProgressData(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      streamId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stream_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      duration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isFinished: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_finished'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profile_id'],
      )!,
    );
  }

  @override
  $PlaybackProgressTable createAlias(String alias) {
    return $PlaybackProgressTable(attachedDatabase, alias);
  }
}

class PlaybackProgressData extends DataClass
    implements Insertable<PlaybackProgressData> {
  final int accountId;
  final int streamId;
  final String type;
  final int position;
  final int duration;
  final DateTime updatedAt;
  final bool isFinished;

  /// Owning profile. See [Favorites.profileId] for rationale.
  final int profileId;
  const PlaybackProgressData({
    required this.accountId,
    required this.streamId,
    required this.type,
    required this.position,
    required this.duration,
    required this.updatedAt,
    required this.isFinished,
    required this.profileId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['stream_id'] = Variable<int>(streamId);
    map['type'] = Variable<String>(type);
    map['position'] = Variable<int>(position);
    map['duration'] = Variable<int>(duration);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_finished'] = Variable<bool>(isFinished);
    map['profile_id'] = Variable<int>(profileId);
    return map;
  }

  PlaybackProgressCompanion toCompanion(bool nullToAbsent) {
    return PlaybackProgressCompanion(
      accountId: Value(accountId),
      streamId: Value(streamId),
      type: Value(type),
      position: Value(position),
      duration: Value(duration),
      updatedAt: Value(updatedAt),
      isFinished: Value(isFinished),
      profileId: Value(profileId),
    );
  }

  factory PlaybackProgressData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlaybackProgressData(
      accountId: serializer.fromJson<int>(json['accountId']),
      streamId: serializer.fromJson<int>(json['streamId']),
      type: serializer.fromJson<String>(json['type']),
      position: serializer.fromJson<int>(json['position']),
      duration: serializer.fromJson<int>(json['duration']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isFinished: serializer.fromJson<bool>(json['isFinished']),
      profileId: serializer.fromJson<int>(json['profileId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'streamId': serializer.toJson<int>(streamId),
      'type': serializer.toJson<String>(type),
      'position': serializer.toJson<int>(position),
      'duration': serializer.toJson<int>(duration),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isFinished': serializer.toJson<bool>(isFinished),
      'profileId': serializer.toJson<int>(profileId),
    };
  }

  PlaybackProgressData copyWith({
    int? accountId,
    int? streamId,
    String? type,
    int? position,
    int? duration,
    DateTime? updatedAt,
    bool? isFinished,
    int? profileId,
  }) => PlaybackProgressData(
    accountId: accountId ?? this.accountId,
    streamId: streamId ?? this.streamId,
    type: type ?? this.type,
    position: position ?? this.position,
    duration: duration ?? this.duration,
    updatedAt: updatedAt ?? this.updatedAt,
    isFinished: isFinished ?? this.isFinished,
    profileId: profileId ?? this.profileId,
  );
  PlaybackProgressData copyWithCompanion(PlaybackProgressCompanion data) {
    return PlaybackProgressData(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      streamId: data.streamId.present ? data.streamId.value : this.streamId,
      type: data.type.present ? data.type.value : this.type,
      position: data.position.present ? data.position.value : this.position,
      duration: data.duration.present ? data.duration.value : this.duration,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isFinished: data.isFinished.present
          ? data.isFinished.value
          : this.isFinished,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlaybackProgressData(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('type: $type, ')
          ..write('position: $position, ')
          ..write('duration: $duration, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isFinished: $isFinished, ')
          ..write('profileId: $profileId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    streamId,
    type,
    position,
    duration,
    updatedAt,
    isFinished,
    profileId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlaybackProgressData &&
          other.accountId == this.accountId &&
          other.streamId == this.streamId &&
          other.type == this.type &&
          other.position == this.position &&
          other.duration == this.duration &&
          other.updatedAt == this.updatedAt &&
          other.isFinished == this.isFinished &&
          other.profileId == this.profileId);
}

class PlaybackProgressCompanion extends UpdateCompanion<PlaybackProgressData> {
  final Value<int> accountId;
  final Value<int> streamId;
  final Value<String> type;
  final Value<int> position;
  final Value<int> duration;
  final Value<DateTime> updatedAt;
  final Value<bool> isFinished;
  final Value<int> profileId;
  final Value<int> rowid;
  const PlaybackProgressCompanion({
    this.accountId = const Value.absent(),
    this.streamId = const Value.absent(),
    this.type = const Value.absent(),
    this.position = const Value.absent(),
    this.duration = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isFinished = const Value.absent(),
    this.profileId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlaybackProgressCompanion.insert({
    this.accountId = const Value.absent(),
    required int streamId,
    required String type,
    required int position,
    required int duration,
    this.updatedAt = const Value.absent(),
    this.isFinished = const Value.absent(),
    this.profileId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : streamId = Value(streamId),
       type = Value(type),
       position = Value(position),
       duration = Value(duration);
  static Insertable<PlaybackProgressData> custom({
    Expression<int>? accountId,
    Expression<int>? streamId,
    Expression<String>? type,
    Expression<int>? position,
    Expression<int>? duration,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isFinished,
    Expression<int>? profileId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (streamId != null) 'stream_id': streamId,
      if (type != null) 'type': type,
      if (position != null) 'position': position,
      if (duration != null) 'duration': duration,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isFinished != null) 'is_finished': isFinished,
      if (profileId != null) 'profile_id': profileId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlaybackProgressCompanion copyWith({
    Value<int>? accountId,
    Value<int>? streamId,
    Value<String>? type,
    Value<int>? position,
    Value<int>? duration,
    Value<DateTime>? updatedAt,
    Value<bool>? isFinished,
    Value<int>? profileId,
    Value<int>? rowid,
  }) {
    return PlaybackProgressCompanion(
      accountId: accountId ?? this.accountId,
      streamId: streamId ?? this.streamId,
      type: type ?? this.type,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      updatedAt: updatedAt ?? this.updatedAt,
      isFinished: isFinished ?? this.isFinished,
      profileId: profileId ?? this.profileId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (streamId.present) {
      map['stream_id'] = Variable<int>(streamId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (duration.present) {
      map['duration'] = Variable<int>(duration.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isFinished.present) {
      map['is_finished'] = Variable<bool>(isFinished.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlaybackProgressCompanion(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('type: $type, ')
          ..write('position: $position, ')
          ..write('duration: $duration, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isFinished: $isFinished, ')
          ..write('profileId: $profileId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FavoritesTable extends Favorites
    with TableInfo<$FavoritesTable, Favorite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoritesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _streamIdMeta = const VerificationMeta(
    'streamId',
  );
  @override
  late final GeneratedColumn<int> streamId = GeneratedColumn<int>(
    'stream_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _streamTypeMeta = const VerificationMeta(
    'streamType',
  );
  @override
  late final GeneratedColumn<String> streamType = GeneratedColumn<String>(
    'stream_type',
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
  static const VerificationMeta _thumbnailMeta = const VerificationMeta(
    'thumbnail',
  );
  @override
  late final GeneratedColumn<String> thumbnail = GeneratedColumn<String>(
    'thumbnail',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    streamId,
    streamType,
    name,
    thumbnail,
    addedAt,
    profileId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorites';
  @override
  VerificationContext validateIntegrity(
    Insertable<Favorite> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('stream_id')) {
      context.handle(
        _streamIdMeta,
        streamId.isAcceptableOrUnknown(data['stream_id']!, _streamIdMeta),
      );
    } else if (isInserting) {
      context.missing(_streamIdMeta);
    }
    if (data.containsKey('stream_type')) {
      context.handle(
        _streamTypeMeta,
        streamType.isAcceptableOrUnknown(data['stream_type']!, _streamTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_streamTypeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('thumbnail')) {
      context.handle(
        _thumbnailMeta,
        thumbnail.isAcceptableOrUnknown(data['thumbnail']!, _thumbnailMeta),
      );
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {
    streamId,
    streamType,
    profileId,
    accountId,
  };
  @override
  Favorite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Favorite(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      streamId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stream_id'],
      )!,
      streamType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stream_type'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      thumbnail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail'],
      ),
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profile_id'],
      )!,
    );
  }

  @override
  $FavoritesTable createAlias(String alias) {
    return $FavoritesTable(attachedDatabase, alias);
  }
}

class Favorite extends DataClass implements Insertable<Favorite> {
  final int accountId;
  final int streamId;
  final String streamType;
  final String name;
  final String? thumbnail;
  final DateTime addedAt;

  /// Owning profile. Drift v18 migration backfills every existing row
  /// to profileId=1 (the seeded "Varsayılan" profile) so single-user
  /// installs upgrade in place. Added to the primary key so the same
  /// title can independently appear in two profiles' favourites.
  final int profileId;
  const Favorite({
    required this.accountId,
    required this.streamId,
    required this.streamType,
    required this.name,
    this.thumbnail,
    required this.addedAt,
    required this.profileId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['stream_id'] = Variable<int>(streamId);
    map['stream_type'] = Variable<String>(streamType);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || thumbnail != null) {
      map['thumbnail'] = Variable<String>(thumbnail);
    }
    map['added_at'] = Variable<DateTime>(addedAt);
    map['profile_id'] = Variable<int>(profileId);
    return map;
  }

  FavoritesCompanion toCompanion(bool nullToAbsent) {
    return FavoritesCompanion(
      accountId: Value(accountId),
      streamId: Value(streamId),
      streamType: Value(streamType),
      name: Value(name),
      thumbnail: thumbnail == null && nullToAbsent
          ? const Value.absent()
          : Value(thumbnail),
      addedAt: Value(addedAt),
      profileId: Value(profileId),
    );
  }

  factory Favorite.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Favorite(
      accountId: serializer.fromJson<int>(json['accountId']),
      streamId: serializer.fromJson<int>(json['streamId']),
      streamType: serializer.fromJson<String>(json['streamType']),
      name: serializer.fromJson<String>(json['name']),
      thumbnail: serializer.fromJson<String?>(json['thumbnail']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
      profileId: serializer.fromJson<int>(json['profileId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'streamId': serializer.toJson<int>(streamId),
      'streamType': serializer.toJson<String>(streamType),
      'name': serializer.toJson<String>(name),
      'thumbnail': serializer.toJson<String?>(thumbnail),
      'addedAt': serializer.toJson<DateTime>(addedAt),
      'profileId': serializer.toJson<int>(profileId),
    };
  }

  Favorite copyWith({
    int? accountId,
    int? streamId,
    String? streamType,
    String? name,
    Value<String?> thumbnail = const Value.absent(),
    DateTime? addedAt,
    int? profileId,
  }) => Favorite(
    accountId: accountId ?? this.accountId,
    streamId: streamId ?? this.streamId,
    streamType: streamType ?? this.streamType,
    name: name ?? this.name,
    thumbnail: thumbnail.present ? thumbnail.value : this.thumbnail,
    addedAt: addedAt ?? this.addedAt,
    profileId: profileId ?? this.profileId,
  );
  Favorite copyWithCompanion(FavoritesCompanion data) {
    return Favorite(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      streamId: data.streamId.present ? data.streamId.value : this.streamId,
      streamType: data.streamType.present
          ? data.streamType.value
          : this.streamType,
      name: data.name.present ? data.name.value : this.name,
      thumbnail: data.thumbnail.present ? data.thumbnail.value : this.thumbnail,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Favorite(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('streamType: $streamType, ')
          ..write('name: $name, ')
          ..write('thumbnail: $thumbnail, ')
          ..write('addedAt: $addedAt, ')
          ..write('profileId: $profileId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    streamId,
    streamType,
    name,
    thumbnail,
    addedAt,
    profileId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Favorite &&
          other.accountId == this.accountId &&
          other.streamId == this.streamId &&
          other.streamType == this.streamType &&
          other.name == this.name &&
          other.thumbnail == this.thumbnail &&
          other.addedAt == this.addedAt &&
          other.profileId == this.profileId);
}

class FavoritesCompanion extends UpdateCompanion<Favorite> {
  final Value<int> accountId;
  final Value<int> streamId;
  final Value<String> streamType;
  final Value<String> name;
  final Value<String?> thumbnail;
  final Value<DateTime> addedAt;
  final Value<int> profileId;
  final Value<int> rowid;
  const FavoritesCompanion({
    this.accountId = const Value.absent(),
    this.streamId = const Value.absent(),
    this.streamType = const Value.absent(),
    this.name = const Value.absent(),
    this.thumbnail = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.profileId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FavoritesCompanion.insert({
    this.accountId = const Value.absent(),
    required int streamId,
    required String streamType,
    required String name,
    this.thumbnail = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.profileId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : streamId = Value(streamId),
       streamType = Value(streamType),
       name = Value(name);
  static Insertable<Favorite> custom({
    Expression<int>? accountId,
    Expression<int>? streamId,
    Expression<String>? streamType,
    Expression<String>? name,
    Expression<String>? thumbnail,
    Expression<DateTime>? addedAt,
    Expression<int>? profileId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (streamId != null) 'stream_id': streamId,
      if (streamType != null) 'stream_type': streamType,
      if (name != null) 'name': name,
      if (thumbnail != null) 'thumbnail': thumbnail,
      if (addedAt != null) 'added_at': addedAt,
      if (profileId != null) 'profile_id': profileId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FavoritesCompanion copyWith({
    Value<int>? accountId,
    Value<int>? streamId,
    Value<String>? streamType,
    Value<String>? name,
    Value<String?>? thumbnail,
    Value<DateTime>? addedAt,
    Value<int>? profileId,
    Value<int>? rowid,
  }) {
    return FavoritesCompanion(
      accountId: accountId ?? this.accountId,
      streamId: streamId ?? this.streamId,
      streamType: streamType ?? this.streamType,
      name: name ?? this.name,
      thumbnail: thumbnail ?? this.thumbnail,
      addedAt: addedAt ?? this.addedAt,
      profileId: profileId ?? this.profileId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (streamId.present) {
      map['stream_id'] = Variable<int>(streamId.value);
    }
    if (streamType.present) {
      map['stream_type'] = Variable<String>(streamType.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (thumbnail.present) {
      map['thumbnail'] = Variable<String>(thumbnail.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoritesCompanion(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('streamType: $streamType, ')
          ..write('name: $name, ')
          ..write('thumbnail: $thumbnail, ')
          ..write('addedAt: $addedAt, ')
          ..write('profileId: $profileId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WatchlistTable extends Watchlist
    with TableInfo<$WatchlistTable, WatchlistData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WatchlistTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _streamIdMeta = const VerificationMeta(
    'streamId',
  );
  @override
  late final GeneratedColumn<int> streamId = GeneratedColumn<int>(
    'stream_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _streamTypeMeta = const VerificationMeta(
    'streamType',
  );
  @override
  late final GeneratedColumn<String> streamType = GeneratedColumn<String>(
    'stream_type',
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
  static const VerificationMeta _thumbnailMeta = const VerificationMeta(
    'thumbnail',
  );
  @override
  late final GeneratedColumn<String> thumbnail = GeneratedColumn<String>(
    'thumbnail',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    streamId,
    streamType,
    name,
    thumbnail,
    addedAt,
    profileId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'watchlist';
  @override
  VerificationContext validateIntegrity(
    Insertable<WatchlistData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('stream_id')) {
      context.handle(
        _streamIdMeta,
        streamId.isAcceptableOrUnknown(data['stream_id']!, _streamIdMeta),
      );
    } else if (isInserting) {
      context.missing(_streamIdMeta);
    }
    if (data.containsKey('stream_type')) {
      context.handle(
        _streamTypeMeta,
        streamType.isAcceptableOrUnknown(data['stream_type']!, _streamTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_streamTypeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('thumbnail')) {
      context.handle(
        _thumbnailMeta,
        thumbnail.isAcceptableOrUnknown(data['thumbnail']!, _thumbnailMeta),
      );
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {
    streamId,
    streamType,
    profileId,
    accountId,
  };
  @override
  WatchlistData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WatchlistData(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      streamId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stream_id'],
      )!,
      streamType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stream_type'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      thumbnail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail'],
      ),
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profile_id'],
      )!,
    );
  }

  @override
  $WatchlistTable createAlias(String alias) {
    return $WatchlistTable(attachedDatabase, alias);
  }
}

class WatchlistData extends DataClass implements Insertable<WatchlistData> {
  final int accountId;
  final int streamId;
  final String streamType;
  final String name;
  final String? thumbnail;
  final DateTime addedAt;

  /// Owning profile. See [Favorites.profileId].
  final int profileId;
  const WatchlistData({
    required this.accountId,
    required this.streamId,
    required this.streamType,
    required this.name,
    this.thumbnail,
    required this.addedAt,
    required this.profileId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['stream_id'] = Variable<int>(streamId);
    map['stream_type'] = Variable<String>(streamType);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || thumbnail != null) {
      map['thumbnail'] = Variable<String>(thumbnail);
    }
    map['added_at'] = Variable<DateTime>(addedAt);
    map['profile_id'] = Variable<int>(profileId);
    return map;
  }

  WatchlistCompanion toCompanion(bool nullToAbsent) {
    return WatchlistCompanion(
      accountId: Value(accountId),
      streamId: Value(streamId),
      streamType: Value(streamType),
      name: Value(name),
      thumbnail: thumbnail == null && nullToAbsent
          ? const Value.absent()
          : Value(thumbnail),
      addedAt: Value(addedAt),
      profileId: Value(profileId),
    );
  }

  factory WatchlistData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WatchlistData(
      accountId: serializer.fromJson<int>(json['accountId']),
      streamId: serializer.fromJson<int>(json['streamId']),
      streamType: serializer.fromJson<String>(json['streamType']),
      name: serializer.fromJson<String>(json['name']),
      thumbnail: serializer.fromJson<String?>(json['thumbnail']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
      profileId: serializer.fromJson<int>(json['profileId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'streamId': serializer.toJson<int>(streamId),
      'streamType': serializer.toJson<String>(streamType),
      'name': serializer.toJson<String>(name),
      'thumbnail': serializer.toJson<String?>(thumbnail),
      'addedAt': serializer.toJson<DateTime>(addedAt),
      'profileId': serializer.toJson<int>(profileId),
    };
  }

  WatchlistData copyWith({
    int? accountId,
    int? streamId,
    String? streamType,
    String? name,
    Value<String?> thumbnail = const Value.absent(),
    DateTime? addedAt,
    int? profileId,
  }) => WatchlistData(
    accountId: accountId ?? this.accountId,
    streamId: streamId ?? this.streamId,
    streamType: streamType ?? this.streamType,
    name: name ?? this.name,
    thumbnail: thumbnail.present ? thumbnail.value : this.thumbnail,
    addedAt: addedAt ?? this.addedAt,
    profileId: profileId ?? this.profileId,
  );
  WatchlistData copyWithCompanion(WatchlistCompanion data) {
    return WatchlistData(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      streamId: data.streamId.present ? data.streamId.value : this.streamId,
      streamType: data.streamType.present
          ? data.streamType.value
          : this.streamType,
      name: data.name.present ? data.name.value : this.name,
      thumbnail: data.thumbnail.present ? data.thumbnail.value : this.thumbnail,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WatchlistData(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('streamType: $streamType, ')
          ..write('name: $name, ')
          ..write('thumbnail: $thumbnail, ')
          ..write('addedAt: $addedAt, ')
          ..write('profileId: $profileId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    streamId,
    streamType,
    name,
    thumbnail,
    addedAt,
    profileId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WatchlistData &&
          other.accountId == this.accountId &&
          other.streamId == this.streamId &&
          other.streamType == this.streamType &&
          other.name == this.name &&
          other.thumbnail == this.thumbnail &&
          other.addedAt == this.addedAt &&
          other.profileId == this.profileId);
}

class WatchlistCompanion extends UpdateCompanion<WatchlistData> {
  final Value<int> accountId;
  final Value<int> streamId;
  final Value<String> streamType;
  final Value<String> name;
  final Value<String?> thumbnail;
  final Value<DateTime> addedAt;
  final Value<int> profileId;
  final Value<int> rowid;
  const WatchlistCompanion({
    this.accountId = const Value.absent(),
    this.streamId = const Value.absent(),
    this.streamType = const Value.absent(),
    this.name = const Value.absent(),
    this.thumbnail = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.profileId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WatchlistCompanion.insert({
    this.accountId = const Value.absent(),
    required int streamId,
    required String streamType,
    required String name,
    this.thumbnail = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.profileId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : streamId = Value(streamId),
       streamType = Value(streamType),
       name = Value(name);
  static Insertable<WatchlistData> custom({
    Expression<int>? accountId,
    Expression<int>? streamId,
    Expression<String>? streamType,
    Expression<String>? name,
    Expression<String>? thumbnail,
    Expression<DateTime>? addedAt,
    Expression<int>? profileId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (streamId != null) 'stream_id': streamId,
      if (streamType != null) 'stream_type': streamType,
      if (name != null) 'name': name,
      if (thumbnail != null) 'thumbnail': thumbnail,
      if (addedAt != null) 'added_at': addedAt,
      if (profileId != null) 'profile_id': profileId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WatchlistCompanion copyWith({
    Value<int>? accountId,
    Value<int>? streamId,
    Value<String>? streamType,
    Value<String>? name,
    Value<String?>? thumbnail,
    Value<DateTime>? addedAt,
    Value<int>? profileId,
    Value<int>? rowid,
  }) {
    return WatchlistCompanion(
      accountId: accountId ?? this.accountId,
      streamId: streamId ?? this.streamId,
      streamType: streamType ?? this.streamType,
      name: name ?? this.name,
      thumbnail: thumbnail ?? this.thumbnail,
      addedAt: addedAt ?? this.addedAt,
      profileId: profileId ?? this.profileId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (streamId.present) {
      map['stream_id'] = Variable<int>(streamId.value);
    }
    if (streamType.present) {
      map['stream_type'] = Variable<String>(streamType.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (thumbnail.present) {
      map['thumbnail'] = Variable<String>(thumbnail.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WatchlistCompanion(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('streamType: $streamType, ')
          ..write('name: $name, ')
          ..write('thumbnail: $thumbnail, ')
          ..write('addedAt: $addedAt, ')
          ..write('profileId: $profileId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SeriesTrackingTable extends SeriesTracking
    with TableInfo<$SeriesTrackingTable, SeriesTrackingData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SeriesTrackingTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _seriesIdMeta = const VerificationMeta(
    'seriesId',
  );
  @override
  late final GeneratedColumn<int> seriesId = GeneratedColumn<int>(
    'series_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _knownEpisodeCountMeta = const VerificationMeta(
    'knownEpisodeCount',
  );
  @override
  late final GeneratedColumn<int> knownEpisodeCount = GeneratedColumn<int>(
    'known_episode_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _newEpisodeCountMeta = const VerificationMeta(
    'newEpisodeCount',
  );
  @override
  late final GeneratedColumn<int> newEpisodeCount = GeneratedColumn<int>(
    'new_episode_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hasNewEpisodesMeta = const VerificationMeta(
    'hasNewEpisodes',
  );
  @override
  late final GeneratedColumn<bool> hasNewEpisodes = GeneratedColumn<bool>(
    'has_new_episodes',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_new_episodes" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastCheckedAtMeta = const VerificationMeta(
    'lastCheckedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastCheckedAt =
      GeneratedColumn<DateTime>(
        'last_checked_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    seriesId,
    knownEpisodeCount,
    newEpisodeCount,
    hasNewEpisodes,
    lastCheckedAt,
    profileId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'series_tracking';
  @override
  VerificationContext validateIntegrity(
    Insertable<SeriesTrackingData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('series_id')) {
      context.handle(
        _seriesIdMeta,
        seriesId.isAcceptableOrUnknown(data['series_id']!, _seriesIdMeta),
      );
    } else if (isInserting) {
      context.missing(_seriesIdMeta);
    }
    if (data.containsKey('known_episode_count')) {
      context.handle(
        _knownEpisodeCountMeta,
        knownEpisodeCount.isAcceptableOrUnknown(
          data['known_episode_count']!,
          _knownEpisodeCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_knownEpisodeCountMeta);
    }
    if (data.containsKey('new_episode_count')) {
      context.handle(
        _newEpisodeCountMeta,
        newEpisodeCount.isAcceptableOrUnknown(
          data['new_episode_count']!,
          _newEpisodeCountMeta,
        ),
      );
    }
    if (data.containsKey('has_new_episodes')) {
      context.handle(
        _hasNewEpisodesMeta,
        hasNewEpisodes.isAcceptableOrUnknown(
          data['has_new_episodes']!,
          _hasNewEpisodesMeta,
        ),
      );
    }
    if (data.containsKey('last_checked_at')) {
      context.handle(
        _lastCheckedAtMeta,
        lastCheckedAt.isAcceptableOrUnknown(
          data['last_checked_at']!,
          _lastCheckedAtMeta,
        ),
      );
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {seriesId, profileId, accountId};
  @override
  SeriesTrackingData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SeriesTrackingData(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      seriesId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}series_id'],
      )!,
      knownEpisodeCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}known_episode_count'],
      )!,
      newEpisodeCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}new_episode_count'],
      )!,
      hasNewEpisodes: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_new_episodes'],
      )!,
      lastCheckedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_checked_at'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profile_id'],
      )!,
    );
  }

  @override
  $SeriesTrackingTable createAlias(String alias) {
    return $SeriesTrackingTable(attachedDatabase, alias);
  }
}

class SeriesTrackingData extends DataClass
    implements Insertable<SeriesTrackingData> {
  final int accountId;
  final int seriesId;
  final int knownEpisodeCount;
  final int newEpisodeCount;
  final bool hasNewEpisodes;
  final DateTime lastCheckedAt;

  /// Owning profile. Different profiles can be at different episode
  /// counts on the same series — kids may finish a season faster
  /// than the parent.
  final int profileId;
  const SeriesTrackingData({
    required this.accountId,
    required this.seriesId,
    required this.knownEpisodeCount,
    required this.newEpisodeCount,
    required this.hasNewEpisodes,
    required this.lastCheckedAt,
    required this.profileId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['series_id'] = Variable<int>(seriesId);
    map['known_episode_count'] = Variable<int>(knownEpisodeCount);
    map['new_episode_count'] = Variable<int>(newEpisodeCount);
    map['has_new_episodes'] = Variable<bool>(hasNewEpisodes);
    map['last_checked_at'] = Variable<DateTime>(lastCheckedAt);
    map['profile_id'] = Variable<int>(profileId);
    return map;
  }

  SeriesTrackingCompanion toCompanion(bool nullToAbsent) {
    return SeriesTrackingCompanion(
      accountId: Value(accountId),
      seriesId: Value(seriesId),
      knownEpisodeCount: Value(knownEpisodeCount),
      newEpisodeCount: Value(newEpisodeCount),
      hasNewEpisodes: Value(hasNewEpisodes),
      lastCheckedAt: Value(lastCheckedAt),
      profileId: Value(profileId),
    );
  }

  factory SeriesTrackingData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SeriesTrackingData(
      accountId: serializer.fromJson<int>(json['accountId']),
      seriesId: serializer.fromJson<int>(json['seriesId']),
      knownEpisodeCount: serializer.fromJson<int>(json['knownEpisodeCount']),
      newEpisodeCount: serializer.fromJson<int>(json['newEpisodeCount']),
      hasNewEpisodes: serializer.fromJson<bool>(json['hasNewEpisodes']),
      lastCheckedAt: serializer.fromJson<DateTime>(json['lastCheckedAt']),
      profileId: serializer.fromJson<int>(json['profileId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'seriesId': serializer.toJson<int>(seriesId),
      'knownEpisodeCount': serializer.toJson<int>(knownEpisodeCount),
      'newEpisodeCount': serializer.toJson<int>(newEpisodeCount),
      'hasNewEpisodes': serializer.toJson<bool>(hasNewEpisodes),
      'lastCheckedAt': serializer.toJson<DateTime>(lastCheckedAt),
      'profileId': serializer.toJson<int>(profileId),
    };
  }

  SeriesTrackingData copyWith({
    int? accountId,
    int? seriesId,
    int? knownEpisodeCount,
    int? newEpisodeCount,
    bool? hasNewEpisodes,
    DateTime? lastCheckedAt,
    int? profileId,
  }) => SeriesTrackingData(
    accountId: accountId ?? this.accountId,
    seriesId: seriesId ?? this.seriesId,
    knownEpisodeCount: knownEpisodeCount ?? this.knownEpisodeCount,
    newEpisodeCount: newEpisodeCount ?? this.newEpisodeCount,
    hasNewEpisodes: hasNewEpisodes ?? this.hasNewEpisodes,
    lastCheckedAt: lastCheckedAt ?? this.lastCheckedAt,
    profileId: profileId ?? this.profileId,
  );
  SeriesTrackingData copyWithCompanion(SeriesTrackingCompanion data) {
    return SeriesTrackingData(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      seriesId: data.seriesId.present ? data.seriesId.value : this.seriesId,
      knownEpisodeCount: data.knownEpisodeCount.present
          ? data.knownEpisodeCount.value
          : this.knownEpisodeCount,
      newEpisodeCount: data.newEpisodeCount.present
          ? data.newEpisodeCount.value
          : this.newEpisodeCount,
      hasNewEpisodes: data.hasNewEpisodes.present
          ? data.hasNewEpisodes.value
          : this.hasNewEpisodes,
      lastCheckedAt: data.lastCheckedAt.present
          ? data.lastCheckedAt.value
          : this.lastCheckedAt,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SeriesTrackingData(')
          ..write('accountId: $accountId, ')
          ..write('seriesId: $seriesId, ')
          ..write('knownEpisodeCount: $knownEpisodeCount, ')
          ..write('newEpisodeCount: $newEpisodeCount, ')
          ..write('hasNewEpisodes: $hasNewEpisodes, ')
          ..write('lastCheckedAt: $lastCheckedAt, ')
          ..write('profileId: $profileId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    seriesId,
    knownEpisodeCount,
    newEpisodeCount,
    hasNewEpisodes,
    lastCheckedAt,
    profileId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SeriesTrackingData &&
          other.accountId == this.accountId &&
          other.seriesId == this.seriesId &&
          other.knownEpisodeCount == this.knownEpisodeCount &&
          other.newEpisodeCount == this.newEpisodeCount &&
          other.hasNewEpisodes == this.hasNewEpisodes &&
          other.lastCheckedAt == this.lastCheckedAt &&
          other.profileId == this.profileId);
}

class SeriesTrackingCompanion extends UpdateCompanion<SeriesTrackingData> {
  final Value<int> accountId;
  final Value<int> seriesId;
  final Value<int> knownEpisodeCount;
  final Value<int> newEpisodeCount;
  final Value<bool> hasNewEpisodes;
  final Value<DateTime> lastCheckedAt;
  final Value<int> profileId;
  final Value<int> rowid;
  const SeriesTrackingCompanion({
    this.accountId = const Value.absent(),
    this.seriesId = const Value.absent(),
    this.knownEpisodeCount = const Value.absent(),
    this.newEpisodeCount = const Value.absent(),
    this.hasNewEpisodes = const Value.absent(),
    this.lastCheckedAt = const Value.absent(),
    this.profileId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SeriesTrackingCompanion.insert({
    this.accountId = const Value.absent(),
    required int seriesId,
    required int knownEpisodeCount,
    this.newEpisodeCount = const Value.absent(),
    this.hasNewEpisodes = const Value.absent(),
    this.lastCheckedAt = const Value.absent(),
    this.profileId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : seriesId = Value(seriesId),
       knownEpisodeCount = Value(knownEpisodeCount);
  static Insertable<SeriesTrackingData> custom({
    Expression<int>? accountId,
    Expression<int>? seriesId,
    Expression<int>? knownEpisodeCount,
    Expression<int>? newEpisodeCount,
    Expression<bool>? hasNewEpisodes,
    Expression<DateTime>? lastCheckedAt,
    Expression<int>? profileId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (seriesId != null) 'series_id': seriesId,
      if (knownEpisodeCount != null) 'known_episode_count': knownEpisodeCount,
      if (newEpisodeCount != null) 'new_episode_count': newEpisodeCount,
      if (hasNewEpisodes != null) 'has_new_episodes': hasNewEpisodes,
      if (lastCheckedAt != null) 'last_checked_at': lastCheckedAt,
      if (profileId != null) 'profile_id': profileId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SeriesTrackingCompanion copyWith({
    Value<int>? accountId,
    Value<int>? seriesId,
    Value<int>? knownEpisodeCount,
    Value<int>? newEpisodeCount,
    Value<bool>? hasNewEpisodes,
    Value<DateTime>? lastCheckedAt,
    Value<int>? profileId,
    Value<int>? rowid,
  }) {
    return SeriesTrackingCompanion(
      accountId: accountId ?? this.accountId,
      seriesId: seriesId ?? this.seriesId,
      knownEpisodeCount: knownEpisodeCount ?? this.knownEpisodeCount,
      newEpisodeCount: newEpisodeCount ?? this.newEpisodeCount,
      hasNewEpisodes: hasNewEpisodes ?? this.hasNewEpisodes,
      lastCheckedAt: lastCheckedAt ?? this.lastCheckedAt,
      profileId: profileId ?? this.profileId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (seriesId.present) {
      map['series_id'] = Variable<int>(seriesId.value);
    }
    if (knownEpisodeCount.present) {
      map['known_episode_count'] = Variable<int>(knownEpisodeCount.value);
    }
    if (newEpisodeCount.present) {
      map['new_episode_count'] = Variable<int>(newEpisodeCount.value);
    }
    if (hasNewEpisodes.present) {
      map['has_new_episodes'] = Variable<bool>(hasNewEpisodes.value);
    }
    if (lastCheckedAt.present) {
      map['last_checked_at'] = Variable<DateTime>(lastCheckedAt.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SeriesTrackingCompanion(')
          ..write('accountId: $accountId, ')
          ..write('seriesId: $seriesId, ')
          ..write('knownEpisodeCount: $knownEpisodeCount, ')
          ..write('newEpisodeCount: $newEpisodeCount, ')
          ..write('hasNewEpisodes: $hasNewEpisodes, ')
          ..write('lastCheckedAt: $lastCheckedAt, ')
          ..write('profileId: $profileId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IntroMarkersTable extends IntroMarkers
    with TableInfo<$IntroMarkersTable, IntroMarker> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IntroMarkersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _seriesIdMeta = const VerificationMeta(
    'seriesId',
  );
  @override
  late final GeneratedColumn<int> seriesId = GeneratedColumn<int>(
    'series_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seasonMeta = const VerificationMeta('season');
  @override
  late final GeneratedColumn<int> season = GeneratedColumn<int>(
    'season',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _episodeIdMeta = const VerificationMeta(
    'episodeId',
  );
  @override
  late final GeneratedColumn<int> episodeId = GeneratedColumn<int>(
    'episode_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _introStartMsMeta = const VerificationMeta(
    'introStartMs',
  );
  @override
  late final GeneratedColumn<int> introStartMs = GeneratedColumn<int>(
    'intro_start_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _introEndMsMeta = const VerificationMeta(
    'introEndMs',
  );
  @override
  late final GeneratedColumn<int> introEndMs = GeneratedColumn<int>(
    'intro_end_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manual'),
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
    'confidence',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    seriesId,
    season,
    episodeId,
    introStartMs,
    introEndMs,
    source,
    confidence,
    isDeleted,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'intro_markers';
  @override
  VerificationContext validateIntegrity(
    Insertable<IntroMarker> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('series_id')) {
      context.handle(
        _seriesIdMeta,
        seriesId.isAcceptableOrUnknown(data['series_id']!, _seriesIdMeta),
      );
    } else if (isInserting) {
      context.missing(_seriesIdMeta);
    }
    if (data.containsKey('season')) {
      context.handle(
        _seasonMeta,
        season.isAcceptableOrUnknown(data['season']!, _seasonMeta),
      );
    }
    if (data.containsKey('episode_id')) {
      context.handle(
        _episodeIdMeta,
        episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta),
      );
    }
    if (data.containsKey('intro_start_ms')) {
      context.handle(
        _introStartMsMeta,
        introStartMs.isAcceptableOrUnknown(
          data['intro_start_ms']!,
          _introStartMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_introStartMsMeta);
    }
    if (data.containsKey('intro_end_ms')) {
      context.handle(
        _introEndMsMeta,
        introEndMs.isAcceptableOrUnknown(
          data['intro_end_ms']!,
          _introEndMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_introEndMsMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {
    seriesId,
    accountId,
    season,
    episodeId,
  };
  @override
  IntroMarker map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IntroMarker(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      seriesId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}series_id'],
      )!,
      season: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}season'],
      )!,
      episodeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}episode_id'],
      )!,
      introStartMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intro_start_ms'],
      )!,
      introEndMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intro_end_ms'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $IntroMarkersTable createAlias(String alias) {
    return $IntroMarkersTable(attachedDatabase, alias);
  }
}

class IntroMarker extends DataClass implements Insertable<IntroMarker> {
  final int accountId;
  final int seriesId;
  final int season;
  final int episodeId;
  final int introStartMs;
  final int introEndMs;
  final String source;
  final double confidence;
  final bool isDeleted;
  final DateTime updatedAt;
  const IntroMarker({
    required this.accountId,
    required this.seriesId,
    required this.season,
    required this.episodeId,
    required this.introStartMs,
    required this.introEndMs,
    required this.source,
    required this.confidence,
    required this.isDeleted,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['series_id'] = Variable<int>(seriesId);
    map['season'] = Variable<int>(season);
    map['episode_id'] = Variable<int>(episodeId);
    map['intro_start_ms'] = Variable<int>(introStartMs);
    map['intro_end_ms'] = Variable<int>(introEndMs);
    map['source'] = Variable<String>(source);
    map['confidence'] = Variable<double>(confidence);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  IntroMarkersCompanion toCompanion(bool nullToAbsent) {
    return IntroMarkersCompanion(
      accountId: Value(accountId),
      seriesId: Value(seriesId),
      season: Value(season),
      episodeId: Value(episodeId),
      introStartMs: Value(introStartMs),
      introEndMs: Value(introEndMs),
      source: Value(source),
      confidence: Value(confidence),
      isDeleted: Value(isDeleted),
      updatedAt: Value(updatedAt),
    );
  }

  factory IntroMarker.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IntroMarker(
      accountId: serializer.fromJson<int>(json['accountId']),
      seriesId: serializer.fromJson<int>(json['seriesId']),
      season: serializer.fromJson<int>(json['season']),
      episodeId: serializer.fromJson<int>(json['episodeId']),
      introStartMs: serializer.fromJson<int>(json['introStartMs']),
      introEndMs: serializer.fromJson<int>(json['introEndMs']),
      source: serializer.fromJson<String>(json['source']),
      confidence: serializer.fromJson<double>(json['confidence']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'seriesId': serializer.toJson<int>(seriesId),
      'season': serializer.toJson<int>(season),
      'episodeId': serializer.toJson<int>(episodeId),
      'introStartMs': serializer.toJson<int>(introStartMs),
      'introEndMs': serializer.toJson<int>(introEndMs),
      'source': serializer.toJson<String>(source),
      'confidence': serializer.toJson<double>(confidence),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  IntroMarker copyWith({
    int? accountId,
    int? seriesId,
    int? season,
    int? episodeId,
    int? introStartMs,
    int? introEndMs,
    String? source,
    double? confidence,
    bool? isDeleted,
    DateTime? updatedAt,
  }) => IntroMarker(
    accountId: accountId ?? this.accountId,
    seriesId: seriesId ?? this.seriesId,
    season: season ?? this.season,
    episodeId: episodeId ?? this.episodeId,
    introStartMs: introStartMs ?? this.introStartMs,
    introEndMs: introEndMs ?? this.introEndMs,
    source: source ?? this.source,
    confidence: confidence ?? this.confidence,
    isDeleted: isDeleted ?? this.isDeleted,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  IntroMarker copyWithCompanion(IntroMarkersCompanion data) {
    return IntroMarker(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      seriesId: data.seriesId.present ? data.seriesId.value : this.seriesId,
      season: data.season.present ? data.season.value : this.season,
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      introStartMs: data.introStartMs.present
          ? data.introStartMs.value
          : this.introStartMs,
      introEndMs: data.introEndMs.present
          ? data.introEndMs.value
          : this.introEndMs,
      source: data.source.present ? data.source.value : this.source,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IntroMarker(')
          ..write('accountId: $accountId, ')
          ..write('seriesId: $seriesId, ')
          ..write('season: $season, ')
          ..write('episodeId: $episodeId, ')
          ..write('introStartMs: $introStartMs, ')
          ..write('introEndMs: $introEndMs, ')
          ..write('source: $source, ')
          ..write('confidence: $confidence, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    seriesId,
    season,
    episodeId,
    introStartMs,
    introEndMs,
    source,
    confidence,
    isDeleted,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IntroMarker &&
          other.accountId == this.accountId &&
          other.seriesId == this.seriesId &&
          other.season == this.season &&
          other.episodeId == this.episodeId &&
          other.introStartMs == this.introStartMs &&
          other.introEndMs == this.introEndMs &&
          other.source == this.source &&
          other.confidence == this.confidence &&
          other.isDeleted == this.isDeleted &&
          other.updatedAt == this.updatedAt);
}

class IntroMarkersCompanion extends UpdateCompanion<IntroMarker> {
  final Value<int> accountId;
  final Value<int> seriesId;
  final Value<int> season;
  final Value<int> episodeId;
  final Value<int> introStartMs;
  final Value<int> introEndMs;
  final Value<String> source;
  final Value<double> confidence;
  final Value<bool> isDeleted;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const IntroMarkersCompanion({
    this.accountId = const Value.absent(),
    this.seriesId = const Value.absent(),
    this.season = const Value.absent(),
    this.episodeId = const Value.absent(),
    this.introStartMs = const Value.absent(),
    this.introEndMs = const Value.absent(),
    this.source = const Value.absent(),
    this.confidence = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IntroMarkersCompanion.insert({
    this.accountId = const Value.absent(),
    required int seriesId,
    this.season = const Value.absent(),
    this.episodeId = const Value.absent(),
    required int introStartMs,
    required int introEndMs,
    this.source = const Value.absent(),
    this.confidence = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : seriesId = Value(seriesId),
       introStartMs = Value(introStartMs),
       introEndMs = Value(introEndMs);
  static Insertable<IntroMarker> custom({
    Expression<int>? accountId,
    Expression<int>? seriesId,
    Expression<int>? season,
    Expression<int>? episodeId,
    Expression<int>? introStartMs,
    Expression<int>? introEndMs,
    Expression<String>? source,
    Expression<double>? confidence,
    Expression<bool>? isDeleted,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (seriesId != null) 'series_id': seriesId,
      if (season != null) 'season': season,
      if (episodeId != null) 'episode_id': episodeId,
      if (introStartMs != null) 'intro_start_ms': introStartMs,
      if (introEndMs != null) 'intro_end_ms': introEndMs,
      if (source != null) 'source': source,
      if (confidence != null) 'confidence': confidence,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IntroMarkersCompanion copyWith({
    Value<int>? accountId,
    Value<int>? seriesId,
    Value<int>? season,
    Value<int>? episodeId,
    Value<int>? introStartMs,
    Value<int>? introEndMs,
    Value<String>? source,
    Value<double>? confidence,
    Value<bool>? isDeleted,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return IntroMarkersCompanion(
      accountId: accountId ?? this.accountId,
      seriesId: seriesId ?? this.seriesId,
      season: season ?? this.season,
      episodeId: episodeId ?? this.episodeId,
      introStartMs: introStartMs ?? this.introStartMs,
      introEndMs: introEndMs ?? this.introEndMs,
      source: source ?? this.source,
      confidence: confidence ?? this.confidence,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (seriesId.present) {
      map['series_id'] = Variable<int>(seriesId.value);
    }
    if (season.present) {
      map['season'] = Variable<int>(season.value);
    }
    if (episodeId.present) {
      map['episode_id'] = Variable<int>(episodeId.value);
    }
    if (introStartMs.present) {
      map['intro_start_ms'] = Variable<int>(introStartMs.value);
    }
    if (introEndMs.present) {
      map['intro_end_ms'] = Variable<int>(introEndMs.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IntroMarkersCompanion(')
          ..write('accountId: $accountId, ')
          ..write('seriesId: $seriesId, ')
          ..write('season: $season, ')
          ..write('episodeId: $episodeId, ')
          ..write('introStartMs: $introStartMs, ')
          ..write('introEndMs: $introEndMs, ')
          ..write('source: $source, ')
          ..write('confidence: $confidence, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlotAiCacheTable extends PlotAiCache
    with TableInfo<$PlotAiCacheTable, PlotAiCacheData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlotAiCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _streamIdMeta = const VerificationMeta(
    'streamId',
  );
  @override
  late final GeneratedColumn<int> streamId = GeneratedColumn<int>(
    'stream_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _targetLanguageMeta = const VerificationMeta(
    'targetLanguage',
  );
  @override
  late final GeneratedColumn<String> targetLanguage = GeneratedColumn<String>(
    'target_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceHashMeta = const VerificationMeta(
    'sourceHash',
  );
  @override
  late final GeneratedColumn<String> sourceHash = GeneratedColumn<String>(
    'source_hash',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    streamId,
    mode,
    targetLanguage,
    content,
    sourceHash,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plot_ai_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlotAiCacheData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('stream_id')) {
      context.handle(
        _streamIdMeta,
        streamId.isAcceptableOrUnknown(data['stream_id']!, _streamIdMeta),
      );
    } else if (isInserting) {
      context.missing(_streamIdMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('target_language')) {
      context.handle(
        _targetLanguageMeta,
        targetLanguage.isAcceptableOrUnknown(
          data['target_language']!,
          _targetLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetLanguageMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('source_hash')) {
      context.handle(
        _sourceHashMeta,
        sourceHash.isAcceptableOrUnknown(data['source_hash']!, _sourceHashMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceHashMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {
    streamId,
    mode,
    targetLanguage,
    accountId,
  };
  @override
  PlotAiCacheData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlotAiCacheData(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      streamId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stream_id'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      targetLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_language'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      sourceHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_hash'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PlotAiCacheTable createAlias(String alias) {
    return $PlotAiCacheTable(attachedDatabase, alias);
  }
}

class PlotAiCacheData extends DataClass implements Insertable<PlotAiCacheData> {
  final int accountId;

  /// `Channel.streamId` of the title this enrichment was generated for.
  final int streamId;

  /// One of the [PlotEnrichMode] enum names — kept as a string so the
  /// table doesn't break when modes are added/renamed.
  final String mode;

  /// ISO-639-1 code (e.g. "tr", "en") of the response language. Cached
  /// separately per language because translate(tr) and translate(en)
  /// of the same plot are different outputs.
  final String targetLanguage;

  /// The AI-produced text. Whatever `enrichPlot` returned.
  final String content;

  /// Cheap fingerprint of the metadata we fed Gemini (title, year,
  /// genre, director, cast, rating, originalPlot). Changing any of
  /// those changes the hash, invalidating the row on next read.
  final String sourceHash;
  final DateTime createdAt;
  const PlotAiCacheData({
    required this.accountId,
    required this.streamId,
    required this.mode,
    required this.targetLanguage,
    required this.content,
    required this.sourceHash,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['stream_id'] = Variable<int>(streamId);
    map['mode'] = Variable<String>(mode);
    map['target_language'] = Variable<String>(targetLanguage);
    map['content'] = Variable<String>(content);
    map['source_hash'] = Variable<String>(sourceHash);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PlotAiCacheCompanion toCompanion(bool nullToAbsent) {
    return PlotAiCacheCompanion(
      accountId: Value(accountId),
      streamId: Value(streamId),
      mode: Value(mode),
      targetLanguage: Value(targetLanguage),
      content: Value(content),
      sourceHash: Value(sourceHash),
      createdAt: Value(createdAt),
    );
  }

  factory PlotAiCacheData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlotAiCacheData(
      accountId: serializer.fromJson<int>(json['accountId']),
      streamId: serializer.fromJson<int>(json['streamId']),
      mode: serializer.fromJson<String>(json['mode']),
      targetLanguage: serializer.fromJson<String>(json['targetLanguage']),
      content: serializer.fromJson<String>(json['content']),
      sourceHash: serializer.fromJson<String>(json['sourceHash']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'streamId': serializer.toJson<int>(streamId),
      'mode': serializer.toJson<String>(mode),
      'targetLanguage': serializer.toJson<String>(targetLanguage),
      'content': serializer.toJson<String>(content),
      'sourceHash': serializer.toJson<String>(sourceHash),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PlotAiCacheData copyWith({
    int? accountId,
    int? streamId,
    String? mode,
    String? targetLanguage,
    String? content,
    String? sourceHash,
    DateTime? createdAt,
  }) => PlotAiCacheData(
    accountId: accountId ?? this.accountId,
    streamId: streamId ?? this.streamId,
    mode: mode ?? this.mode,
    targetLanguage: targetLanguage ?? this.targetLanguage,
    content: content ?? this.content,
    sourceHash: sourceHash ?? this.sourceHash,
    createdAt: createdAt ?? this.createdAt,
  );
  PlotAiCacheData copyWithCompanion(PlotAiCacheCompanion data) {
    return PlotAiCacheData(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      streamId: data.streamId.present ? data.streamId.value : this.streamId,
      mode: data.mode.present ? data.mode.value : this.mode,
      targetLanguage: data.targetLanguage.present
          ? data.targetLanguage.value
          : this.targetLanguage,
      content: data.content.present ? data.content.value : this.content,
      sourceHash: data.sourceHash.present
          ? data.sourceHash.value
          : this.sourceHash,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlotAiCacheData(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('mode: $mode, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('content: $content, ')
          ..write('sourceHash: $sourceHash, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    streamId,
    mode,
    targetLanguage,
    content,
    sourceHash,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlotAiCacheData &&
          other.accountId == this.accountId &&
          other.streamId == this.streamId &&
          other.mode == this.mode &&
          other.targetLanguage == this.targetLanguage &&
          other.content == this.content &&
          other.sourceHash == this.sourceHash &&
          other.createdAt == this.createdAt);
}

class PlotAiCacheCompanion extends UpdateCompanion<PlotAiCacheData> {
  final Value<int> accountId;
  final Value<int> streamId;
  final Value<String> mode;
  final Value<String> targetLanguage;
  final Value<String> content;
  final Value<String> sourceHash;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PlotAiCacheCompanion({
    this.accountId = const Value.absent(),
    this.streamId = const Value.absent(),
    this.mode = const Value.absent(),
    this.targetLanguage = const Value.absent(),
    this.content = const Value.absent(),
    this.sourceHash = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlotAiCacheCompanion.insert({
    this.accountId = const Value.absent(),
    required int streamId,
    required String mode,
    required String targetLanguage,
    required String content,
    required String sourceHash,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : streamId = Value(streamId),
       mode = Value(mode),
       targetLanguage = Value(targetLanguage),
       content = Value(content),
       sourceHash = Value(sourceHash);
  static Insertable<PlotAiCacheData> custom({
    Expression<int>? accountId,
    Expression<int>? streamId,
    Expression<String>? mode,
    Expression<String>? targetLanguage,
    Expression<String>? content,
    Expression<String>? sourceHash,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (streamId != null) 'stream_id': streamId,
      if (mode != null) 'mode': mode,
      if (targetLanguage != null) 'target_language': targetLanguage,
      if (content != null) 'content': content,
      if (sourceHash != null) 'source_hash': sourceHash,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlotAiCacheCompanion copyWith({
    Value<int>? accountId,
    Value<int>? streamId,
    Value<String>? mode,
    Value<String>? targetLanguage,
    Value<String>? content,
    Value<String>? sourceHash,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return PlotAiCacheCompanion(
      accountId: accountId ?? this.accountId,
      streamId: streamId ?? this.streamId,
      mode: mode ?? this.mode,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      content: content ?? this.content,
      sourceHash: sourceHash ?? this.sourceHash,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (streamId.present) {
      map['stream_id'] = Variable<int>(streamId.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (targetLanguage.present) {
      map['target_language'] = Variable<String>(targetLanguage.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (sourceHash.present) {
      map['source_hash'] = Variable<String>(sourceHash.value);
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
    return (StringBuffer('PlotAiCacheCompanion(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('mode: $mode, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('content: $content, ')
          ..write('sourceHash: $sourceHash, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PersonalizedPicksCacheTable extends PersonalizedPicksCache
    with TableInfo<$PersonalizedPicksCacheTable, PersonalizedPicksCacheData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PersonalizedPicksCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _picksJsonMeta = const VerificationMeta(
    'picksJson',
  );
  @override
  late final GeneratedColumn<String> picksJson = GeneratedColumn<String>(
    'picks_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceHashMeta = const VerificationMeta(
    'sourceHash',
  );
  @override
  late final GeneratedColumn<String> sourceHash = GeneratedColumn<String>(
    'source_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _generatedAtMeta = const VerificationMeta(
    'generatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> generatedAt = GeneratedColumn<DateTime>(
    'generated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    id,
    picksJson,
    sourceHash,
    generatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'personalized_picks_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<PersonalizedPicksCacheData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('picks_json')) {
      context.handle(
        _picksJsonMeta,
        picksJson.isAcceptableOrUnknown(data['picks_json']!, _picksJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_picksJsonMeta);
    }
    if (data.containsKey('source_hash')) {
      context.handle(
        _sourceHashMeta,
        sourceHash.isAcceptableOrUnknown(data['source_hash']!, _sourceHashMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceHashMeta);
    }
    if (data.containsKey('generated_at')) {
      context.handle(
        _generatedAtMeta,
        generatedAt.isAcceptableOrUnknown(
          data['generated_at']!,
          _generatedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id, accountId};
  @override
  PersonalizedPicksCacheData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PersonalizedPicksCacheData(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      picksJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}picks_json'],
      )!,
      sourceHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_hash'],
      )!,
      generatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}generated_at'],
      )!,
    );
  }

  @override
  $PersonalizedPicksCacheTable createAlias(String alias) {
    return $PersonalizedPicksCacheTable(attachedDatabase, alias);
  }
}

class PersonalizedPicksCacheData extends DataClass
    implements Insertable<PersonalizedPicksCacheData> {
  final int accountId;

  /// Singleton row — always 0. Avoids accidental multi-row state.
  final int id;

  /// JSON-encoded `[{streamId: int, reason: string}, ...]` —
  /// preserves order so the rail renders best-first as Gemini
  /// ranked it.
  final String picksJson;

  /// FNV-1a fingerprint of (history-ids + favourite-ids + prompt
  /// version). Mismatch on read invalidates the row.
  final String sourceHash;
  final DateTime generatedAt;
  const PersonalizedPicksCacheData({
    required this.accountId,
    required this.id,
    required this.picksJson,
    required this.sourceHash,
    required this.generatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['id'] = Variable<int>(id);
    map['picks_json'] = Variable<String>(picksJson);
    map['source_hash'] = Variable<String>(sourceHash);
    map['generated_at'] = Variable<DateTime>(generatedAt);
    return map;
  }

  PersonalizedPicksCacheCompanion toCompanion(bool nullToAbsent) {
    return PersonalizedPicksCacheCompanion(
      accountId: Value(accountId),
      id: Value(id),
      picksJson: Value(picksJson),
      sourceHash: Value(sourceHash),
      generatedAt: Value(generatedAt),
    );
  }

  factory PersonalizedPicksCacheData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PersonalizedPicksCacheData(
      accountId: serializer.fromJson<int>(json['accountId']),
      id: serializer.fromJson<int>(json['id']),
      picksJson: serializer.fromJson<String>(json['picksJson']),
      sourceHash: serializer.fromJson<String>(json['sourceHash']),
      generatedAt: serializer.fromJson<DateTime>(json['generatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'id': serializer.toJson<int>(id),
      'picksJson': serializer.toJson<String>(picksJson),
      'sourceHash': serializer.toJson<String>(sourceHash),
      'generatedAt': serializer.toJson<DateTime>(generatedAt),
    };
  }

  PersonalizedPicksCacheData copyWith({
    int? accountId,
    int? id,
    String? picksJson,
    String? sourceHash,
    DateTime? generatedAt,
  }) => PersonalizedPicksCacheData(
    accountId: accountId ?? this.accountId,
    id: id ?? this.id,
    picksJson: picksJson ?? this.picksJson,
    sourceHash: sourceHash ?? this.sourceHash,
    generatedAt: generatedAt ?? this.generatedAt,
  );
  PersonalizedPicksCacheData copyWithCompanion(
    PersonalizedPicksCacheCompanion data,
  ) {
    return PersonalizedPicksCacheData(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      id: data.id.present ? data.id.value : this.id,
      picksJson: data.picksJson.present ? data.picksJson.value : this.picksJson,
      sourceHash: data.sourceHash.present
          ? data.sourceHash.value
          : this.sourceHash,
      generatedAt: data.generatedAt.present
          ? data.generatedAt.value
          : this.generatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PersonalizedPicksCacheData(')
          ..write('accountId: $accountId, ')
          ..write('id: $id, ')
          ..write('picksJson: $picksJson, ')
          ..write('sourceHash: $sourceHash, ')
          ..write('generatedAt: $generatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(accountId, id, picksJson, sourceHash, generatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PersonalizedPicksCacheData &&
          other.accountId == this.accountId &&
          other.id == this.id &&
          other.picksJson == this.picksJson &&
          other.sourceHash == this.sourceHash &&
          other.generatedAt == this.generatedAt);
}

class PersonalizedPicksCacheCompanion
    extends UpdateCompanion<PersonalizedPicksCacheData> {
  final Value<int> accountId;
  final Value<int> id;
  final Value<String> picksJson;
  final Value<String> sourceHash;
  final Value<DateTime> generatedAt;
  final Value<int> rowid;
  const PersonalizedPicksCacheCompanion({
    this.accountId = const Value.absent(),
    this.id = const Value.absent(),
    this.picksJson = const Value.absent(),
    this.sourceHash = const Value.absent(),
    this.generatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PersonalizedPicksCacheCompanion.insert({
    this.accountId = const Value.absent(),
    required int id,
    required String picksJson,
    required String sourceHash,
    this.generatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       picksJson = Value(picksJson),
       sourceHash = Value(sourceHash);
  static Insertable<PersonalizedPicksCacheData> custom({
    Expression<int>? accountId,
    Expression<int>? id,
    Expression<String>? picksJson,
    Expression<String>? sourceHash,
    Expression<DateTime>? generatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (id != null) 'id': id,
      if (picksJson != null) 'picks_json': picksJson,
      if (sourceHash != null) 'source_hash': sourceHash,
      if (generatedAt != null) 'generated_at': generatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PersonalizedPicksCacheCompanion copyWith({
    Value<int>? accountId,
    Value<int>? id,
    Value<String>? picksJson,
    Value<String>? sourceHash,
    Value<DateTime>? generatedAt,
    Value<int>? rowid,
  }) {
    return PersonalizedPicksCacheCompanion(
      accountId: accountId ?? this.accountId,
      id: id ?? this.id,
      picksJson: picksJson ?? this.picksJson,
      sourceHash: sourceHash ?? this.sourceHash,
      generatedAt: generatedAt ?? this.generatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (picksJson.present) {
      map['picks_json'] = Variable<String>(picksJson.value);
    }
    if (sourceHash.present) {
      map['source_hash'] = Variable<String>(sourceHash.value);
    }
    if (generatedAt.present) {
      map['generated_at'] = Variable<DateTime>(generatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersonalizedPicksCacheCompanion(')
          ..write('accountId: $accountId, ')
          ..write('id: $id, ')
          ..write('picksJson: $picksJson, ')
          ..write('sourceHash: $sourceHash, ')
          ..write('generatedAt: $generatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AiCallLogsTable extends AiCallLogs
    with TableInfo<$AiCallLogsTable, AiCallLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AiCallLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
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
  static const VerificationMeta _featureMeta = const VerificationMeta(
    'feature',
  );
  @override
  late final GeneratedColumn<String> feature = GeneratedColumn<String>(
    'feature',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latencyMsMeta = const VerificationMeta(
    'latencyMs',
  );
  @override
  late final GeneratedColumn<int> latencyMs = GeneratedColumn<int>(
    'latency_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _successMeta = const VerificationMeta(
    'success',
  );
  @override
  late final GeneratedColumn<bool> success = GeneratedColumn<bool>(
    'success',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("success" IN (0, 1))',
    ),
  );
  static const VerificationMeta _timedOutMeta = const VerificationMeta(
    'timedOut',
  );
  @override
  late final GeneratedColumn<bool> timedOut = GeneratedColumn<bool>(
    'timed_out',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("timed_out" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _candidateCountMeta = const VerificationMeta(
    'candidateCount',
  );
  @override
  late final GeneratedColumn<int> candidateCount = GeneratedColumn<int>(
    'candidate_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _outputCountMeta = const VerificationMeta(
    'outputCount',
  );
  @override
  late final GeneratedColumn<int> outputCount = GeneratedColumn<int>(
    'output_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _errorCodeMeta = const VerificationMeta(
    'errorCode',
  );
  @override
  late final GeneratedColumn<String> errorCode = GeneratedColumn<String>(
    'error_code',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    id,
    feature,
    model,
    latencyMs,
    success,
    timedOut,
    candidateCount,
    outputCount,
    errorCode,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ai_call_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AiCallLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('feature')) {
      context.handle(
        _featureMeta,
        feature.isAcceptableOrUnknown(data['feature']!, _featureMeta),
      );
    } else if (isInserting) {
      context.missing(_featureMeta);
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    } else if (isInserting) {
      context.missing(_modelMeta);
    }
    if (data.containsKey('latency_ms')) {
      context.handle(
        _latencyMsMeta,
        latencyMs.isAcceptableOrUnknown(data['latency_ms']!, _latencyMsMeta),
      );
    } else if (isInserting) {
      context.missing(_latencyMsMeta);
    }
    if (data.containsKey('success')) {
      context.handle(
        _successMeta,
        success.isAcceptableOrUnknown(data['success']!, _successMeta),
      );
    } else if (isInserting) {
      context.missing(_successMeta);
    }
    if (data.containsKey('timed_out')) {
      context.handle(
        _timedOutMeta,
        timedOut.isAcceptableOrUnknown(data['timed_out']!, _timedOutMeta),
      );
    }
    if (data.containsKey('candidate_count')) {
      context.handle(
        _candidateCountMeta,
        candidateCount.isAcceptableOrUnknown(
          data['candidate_count']!,
          _candidateCountMeta,
        ),
      );
    }
    if (data.containsKey('output_count')) {
      context.handle(
        _outputCountMeta,
        outputCount.isAcceptableOrUnknown(
          data['output_count']!,
          _outputCountMeta,
        ),
      );
    }
    if (data.containsKey('error_code')) {
      context.handle(
        _errorCodeMeta,
        errorCode.isAcceptableOrUnknown(data['error_code']!, _errorCodeMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AiCallLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AiCallLog(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      feature: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feature'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      )!,
      latencyMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}latency_ms'],
      )!,
      success: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}success'],
      )!,
      timedOut: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}timed_out'],
      )!,
      candidateCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}candidate_count'],
      )!,
      outputCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}output_count'],
      )!,
      errorCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_code'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AiCallLogsTable createAlias(String alias) {
    return $AiCallLogsTable(attachedDatabase, alias);
  }
}

class AiCallLog extends DataClass implements Insertable<AiCallLog> {
  final int accountId;
  final int id;
  final String feature;
  final String model;
  final int latencyMs;
  final bool success;
  final bool timedOut;
  final int candidateCount;
  final int outputCount;
  final String? errorCode;
  final DateTime createdAt;
  const AiCallLog({
    required this.accountId,
    required this.id,
    required this.feature,
    required this.model,
    required this.latencyMs,
    required this.success,
    required this.timedOut,
    required this.candidateCount,
    required this.outputCount,
    this.errorCode,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['id'] = Variable<int>(id);
    map['feature'] = Variable<String>(feature);
    map['model'] = Variable<String>(model);
    map['latency_ms'] = Variable<int>(latencyMs);
    map['success'] = Variable<bool>(success);
    map['timed_out'] = Variable<bool>(timedOut);
    map['candidate_count'] = Variable<int>(candidateCount);
    map['output_count'] = Variable<int>(outputCount);
    if (!nullToAbsent || errorCode != null) {
      map['error_code'] = Variable<String>(errorCode);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AiCallLogsCompanion toCompanion(bool nullToAbsent) {
    return AiCallLogsCompanion(
      accountId: Value(accountId),
      id: Value(id),
      feature: Value(feature),
      model: Value(model),
      latencyMs: Value(latencyMs),
      success: Value(success),
      timedOut: Value(timedOut),
      candidateCount: Value(candidateCount),
      outputCount: Value(outputCount),
      errorCode: errorCode == null && nullToAbsent
          ? const Value.absent()
          : Value(errorCode),
      createdAt: Value(createdAt),
    );
  }

  factory AiCallLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AiCallLog(
      accountId: serializer.fromJson<int>(json['accountId']),
      id: serializer.fromJson<int>(json['id']),
      feature: serializer.fromJson<String>(json['feature']),
      model: serializer.fromJson<String>(json['model']),
      latencyMs: serializer.fromJson<int>(json['latencyMs']),
      success: serializer.fromJson<bool>(json['success']),
      timedOut: serializer.fromJson<bool>(json['timedOut']),
      candidateCount: serializer.fromJson<int>(json['candidateCount']),
      outputCount: serializer.fromJson<int>(json['outputCount']),
      errorCode: serializer.fromJson<String?>(json['errorCode']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'id': serializer.toJson<int>(id),
      'feature': serializer.toJson<String>(feature),
      'model': serializer.toJson<String>(model),
      'latencyMs': serializer.toJson<int>(latencyMs),
      'success': serializer.toJson<bool>(success),
      'timedOut': serializer.toJson<bool>(timedOut),
      'candidateCount': serializer.toJson<int>(candidateCount),
      'outputCount': serializer.toJson<int>(outputCount),
      'errorCode': serializer.toJson<String?>(errorCode),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AiCallLog copyWith({
    int? accountId,
    int? id,
    String? feature,
    String? model,
    int? latencyMs,
    bool? success,
    bool? timedOut,
    int? candidateCount,
    int? outputCount,
    Value<String?> errorCode = const Value.absent(),
    DateTime? createdAt,
  }) => AiCallLog(
    accountId: accountId ?? this.accountId,
    id: id ?? this.id,
    feature: feature ?? this.feature,
    model: model ?? this.model,
    latencyMs: latencyMs ?? this.latencyMs,
    success: success ?? this.success,
    timedOut: timedOut ?? this.timedOut,
    candidateCount: candidateCount ?? this.candidateCount,
    outputCount: outputCount ?? this.outputCount,
    errorCode: errorCode.present ? errorCode.value : this.errorCode,
    createdAt: createdAt ?? this.createdAt,
  );
  AiCallLog copyWithCompanion(AiCallLogsCompanion data) {
    return AiCallLog(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      id: data.id.present ? data.id.value : this.id,
      feature: data.feature.present ? data.feature.value : this.feature,
      model: data.model.present ? data.model.value : this.model,
      latencyMs: data.latencyMs.present ? data.latencyMs.value : this.latencyMs,
      success: data.success.present ? data.success.value : this.success,
      timedOut: data.timedOut.present ? data.timedOut.value : this.timedOut,
      candidateCount: data.candidateCount.present
          ? data.candidateCount.value
          : this.candidateCount,
      outputCount: data.outputCount.present
          ? data.outputCount.value
          : this.outputCount,
      errorCode: data.errorCode.present ? data.errorCode.value : this.errorCode,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AiCallLog(')
          ..write('accountId: $accountId, ')
          ..write('id: $id, ')
          ..write('feature: $feature, ')
          ..write('model: $model, ')
          ..write('latencyMs: $latencyMs, ')
          ..write('success: $success, ')
          ..write('timedOut: $timedOut, ')
          ..write('candidateCount: $candidateCount, ')
          ..write('outputCount: $outputCount, ')
          ..write('errorCode: $errorCode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    id,
    feature,
    model,
    latencyMs,
    success,
    timedOut,
    candidateCount,
    outputCount,
    errorCode,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AiCallLog &&
          other.accountId == this.accountId &&
          other.id == this.id &&
          other.feature == this.feature &&
          other.model == this.model &&
          other.latencyMs == this.latencyMs &&
          other.success == this.success &&
          other.timedOut == this.timedOut &&
          other.candidateCount == this.candidateCount &&
          other.outputCount == this.outputCount &&
          other.errorCode == this.errorCode &&
          other.createdAt == this.createdAt);
}

class AiCallLogsCompanion extends UpdateCompanion<AiCallLog> {
  final Value<int> accountId;
  final Value<int> id;
  final Value<String> feature;
  final Value<String> model;
  final Value<int> latencyMs;
  final Value<bool> success;
  final Value<bool> timedOut;
  final Value<int> candidateCount;
  final Value<int> outputCount;
  final Value<String?> errorCode;
  final Value<DateTime> createdAt;
  const AiCallLogsCompanion({
    this.accountId = const Value.absent(),
    this.id = const Value.absent(),
    this.feature = const Value.absent(),
    this.model = const Value.absent(),
    this.latencyMs = const Value.absent(),
    this.success = const Value.absent(),
    this.timedOut = const Value.absent(),
    this.candidateCount = const Value.absent(),
    this.outputCount = const Value.absent(),
    this.errorCode = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AiCallLogsCompanion.insert({
    this.accountId = const Value.absent(),
    this.id = const Value.absent(),
    required String feature,
    required String model,
    required int latencyMs,
    required bool success,
    this.timedOut = const Value.absent(),
    this.candidateCount = const Value.absent(),
    this.outputCount = const Value.absent(),
    this.errorCode = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : feature = Value(feature),
       model = Value(model),
       latencyMs = Value(latencyMs),
       success = Value(success);
  static Insertable<AiCallLog> custom({
    Expression<int>? accountId,
    Expression<int>? id,
    Expression<String>? feature,
    Expression<String>? model,
    Expression<int>? latencyMs,
    Expression<bool>? success,
    Expression<bool>? timedOut,
    Expression<int>? candidateCount,
    Expression<int>? outputCount,
    Expression<String>? errorCode,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (id != null) 'id': id,
      if (feature != null) 'feature': feature,
      if (model != null) 'model': model,
      if (latencyMs != null) 'latency_ms': latencyMs,
      if (success != null) 'success': success,
      if (timedOut != null) 'timed_out': timedOut,
      if (candidateCount != null) 'candidate_count': candidateCount,
      if (outputCount != null) 'output_count': outputCount,
      if (errorCode != null) 'error_code': errorCode,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AiCallLogsCompanion copyWith({
    Value<int>? accountId,
    Value<int>? id,
    Value<String>? feature,
    Value<String>? model,
    Value<int>? latencyMs,
    Value<bool>? success,
    Value<bool>? timedOut,
    Value<int>? candidateCount,
    Value<int>? outputCount,
    Value<String?>? errorCode,
    Value<DateTime>? createdAt,
  }) {
    return AiCallLogsCompanion(
      accountId: accountId ?? this.accountId,
      id: id ?? this.id,
      feature: feature ?? this.feature,
      model: model ?? this.model,
      latencyMs: latencyMs ?? this.latencyMs,
      success: success ?? this.success,
      timedOut: timedOut ?? this.timedOut,
      candidateCount: candidateCount ?? this.candidateCount,
      outputCount: outputCount ?? this.outputCount,
      errorCode: errorCode ?? this.errorCode,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (feature.present) {
      map['feature'] = Variable<String>(feature.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (latencyMs.present) {
      map['latency_ms'] = Variable<int>(latencyMs.value);
    }
    if (success.present) {
      map['success'] = Variable<bool>(success.value);
    }
    if (timedOut.present) {
      map['timed_out'] = Variable<bool>(timedOut.value);
    }
    if (candidateCount.present) {
      map['candidate_count'] = Variable<int>(candidateCount.value);
    }
    if (outputCount.present) {
      map['output_count'] = Variable<int>(outputCount.value);
    }
    if (errorCode.present) {
      map['error_code'] = Variable<String>(errorCode.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AiCallLogsCompanion(')
          ..write('accountId: $accountId, ')
          ..write('id: $id, ')
          ..write('feature: $feature, ')
          ..write('model: $model, ')
          ..write('latencyMs: $latencyMs, ')
          ..write('success: $success, ')
          ..write('timedOut: $timedOut, ')
          ..write('candidateCount: $candidateCount, ')
          ..write('outputCount: $outputCount, ')
          ..write('errorCode: $errorCode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AiFeedbackTable extends AiFeedback
    with TableInfo<$AiFeedbackTable, AiFeedbackData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AiFeedbackTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _streamIdMeta = const VerificationMeta(
    'streamId',
  );
  @override
  late final GeneratedColumn<int> streamId = GeneratedColumn<int>(
    'stream_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _featureMeta = const VerificationMeta(
    'feature',
  );
  @override
  late final GeneratedColumn<String> feature = GeneratedColumn<String>(
    'feature',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    streamId,
    type,
    action,
    feature,
    createdAt,
    profileId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ai_feedback';
  @override
  VerificationContext validateIntegrity(
    Insertable<AiFeedbackData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('stream_id')) {
      context.handle(
        _streamIdMeta,
        streamId.isAcceptableOrUnknown(data['stream_id']!, _streamIdMeta),
      );
    } else if (isInserting) {
      context.missing(_streamIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('feature')) {
      context.handle(
        _featureMeta,
        feature.isAcceptableOrUnknown(data['feature']!, _featureMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {
    streamId,
    type,
    action,
    profileId,
    accountId,
  };
  @override
  AiFeedbackData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AiFeedbackData(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      streamId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stream_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      feature: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feature'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profile_id'],
      )!,
    );
  }

  @override
  $AiFeedbackTable createAlias(String alias) {
    return $AiFeedbackTable(attachedDatabase, alias);
  }
}

class AiFeedbackData extends DataClass implements Insertable<AiFeedbackData> {
  final int accountId;
  final int streamId;
  final String type;

  /// One of: 'dislike', 'moreLike'.
  ///
  /// `dislike` — never show in any AI surface again. Hard filter.
  /// `moreLike` — boost in AI prompts as a taste anchor. Soft signal.
  ///
  /// "Hide for now" stays in-memory in the rail; not persisted.
  final String action;

  /// Optional feature tag — useful for analytics ("most disliked
  /// rail = mood"). Nullable because some feedback comes from
  /// generic surfaces. Not used in filtering.
  final String? feature;
  final DateTime createdAt;

  /// Owning profile. Feedback (dislike / moreLike) is per-person —
  /// the father saying "show me less of this" must not affect the
  /// child's rail.
  final int profileId;
  const AiFeedbackData({
    required this.accountId,
    required this.streamId,
    required this.type,
    required this.action,
    this.feature,
    required this.createdAt,
    required this.profileId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['stream_id'] = Variable<int>(streamId);
    map['type'] = Variable<String>(type);
    map['action'] = Variable<String>(action);
    if (!nullToAbsent || feature != null) {
      map['feature'] = Variable<String>(feature);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['profile_id'] = Variable<int>(profileId);
    return map;
  }

  AiFeedbackCompanion toCompanion(bool nullToAbsent) {
    return AiFeedbackCompanion(
      accountId: Value(accountId),
      streamId: Value(streamId),
      type: Value(type),
      action: Value(action),
      feature: feature == null && nullToAbsent
          ? const Value.absent()
          : Value(feature),
      createdAt: Value(createdAt),
      profileId: Value(profileId),
    );
  }

  factory AiFeedbackData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AiFeedbackData(
      accountId: serializer.fromJson<int>(json['accountId']),
      streamId: serializer.fromJson<int>(json['streamId']),
      type: serializer.fromJson<String>(json['type']),
      action: serializer.fromJson<String>(json['action']),
      feature: serializer.fromJson<String?>(json['feature']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      profileId: serializer.fromJson<int>(json['profileId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'streamId': serializer.toJson<int>(streamId),
      'type': serializer.toJson<String>(type),
      'action': serializer.toJson<String>(action),
      'feature': serializer.toJson<String?>(feature),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'profileId': serializer.toJson<int>(profileId),
    };
  }

  AiFeedbackData copyWith({
    int? accountId,
    int? streamId,
    String? type,
    String? action,
    Value<String?> feature = const Value.absent(),
    DateTime? createdAt,
    int? profileId,
  }) => AiFeedbackData(
    accountId: accountId ?? this.accountId,
    streamId: streamId ?? this.streamId,
    type: type ?? this.type,
    action: action ?? this.action,
    feature: feature.present ? feature.value : this.feature,
    createdAt: createdAt ?? this.createdAt,
    profileId: profileId ?? this.profileId,
  );
  AiFeedbackData copyWithCompanion(AiFeedbackCompanion data) {
    return AiFeedbackData(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      streamId: data.streamId.present ? data.streamId.value : this.streamId,
      type: data.type.present ? data.type.value : this.type,
      action: data.action.present ? data.action.value : this.action,
      feature: data.feature.present ? data.feature.value : this.feature,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AiFeedbackData(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('type: $type, ')
          ..write('action: $action, ')
          ..write('feature: $feature, ')
          ..write('createdAt: $createdAt, ')
          ..write('profileId: $profileId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    streamId,
    type,
    action,
    feature,
    createdAt,
    profileId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AiFeedbackData &&
          other.accountId == this.accountId &&
          other.streamId == this.streamId &&
          other.type == this.type &&
          other.action == this.action &&
          other.feature == this.feature &&
          other.createdAt == this.createdAt &&
          other.profileId == this.profileId);
}

class AiFeedbackCompanion extends UpdateCompanion<AiFeedbackData> {
  final Value<int> accountId;
  final Value<int> streamId;
  final Value<String> type;
  final Value<String> action;
  final Value<String?> feature;
  final Value<DateTime> createdAt;
  final Value<int> profileId;
  final Value<int> rowid;
  const AiFeedbackCompanion({
    this.accountId = const Value.absent(),
    this.streamId = const Value.absent(),
    this.type = const Value.absent(),
    this.action = const Value.absent(),
    this.feature = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.profileId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AiFeedbackCompanion.insert({
    this.accountId = const Value.absent(),
    required int streamId,
    required String type,
    required String action,
    this.feature = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.profileId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : streamId = Value(streamId),
       type = Value(type),
       action = Value(action);
  static Insertable<AiFeedbackData> custom({
    Expression<int>? accountId,
    Expression<int>? streamId,
    Expression<String>? type,
    Expression<String>? action,
    Expression<String>? feature,
    Expression<DateTime>? createdAt,
    Expression<int>? profileId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (streamId != null) 'stream_id': streamId,
      if (type != null) 'type': type,
      if (action != null) 'action': action,
      if (feature != null) 'feature': feature,
      if (createdAt != null) 'created_at': createdAt,
      if (profileId != null) 'profile_id': profileId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AiFeedbackCompanion copyWith({
    Value<int>? accountId,
    Value<int>? streamId,
    Value<String>? type,
    Value<String>? action,
    Value<String?>? feature,
    Value<DateTime>? createdAt,
    Value<int>? profileId,
    Value<int>? rowid,
  }) {
    return AiFeedbackCompanion(
      accountId: accountId ?? this.accountId,
      streamId: streamId ?? this.streamId,
      type: type ?? this.type,
      action: action ?? this.action,
      feature: feature ?? this.feature,
      createdAt: createdAt ?? this.createdAt,
      profileId: profileId ?? this.profileId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (streamId.present) {
      map['stream_id'] = Variable<int>(streamId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (feature.present) {
      map['feature'] = Variable<String>(feature.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AiFeedbackCompanion(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('type: $type, ')
          ..write('action: $action, ')
          ..write('feature: $feature, ')
          ..write('createdAt: $createdAt, ')
          ..write('profileId: $profileId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SearchHistoryTable extends SearchHistory
    with TableInfo<$SearchHistoryTable, SearchHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SearchHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _queryMeta = const VerificationMeta('query');
  @override
  late final GeneratedColumn<String> query = GeneratedColumn<String>(
    'query',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastUsedAtMeta = const VerificationMeta(
    'lastUsedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastUsedAt = GeneratedColumn<DateTime>(
    'last_used_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _useCountMeta = const VerificationMeta(
    'useCount',
  );
  @override
  late final GeneratedColumn<int> useCount = GeneratedColumn<int>(
    'use_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    query,
    lastUsedAt,
    useCount,
    profileId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'search_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<SearchHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('query')) {
      context.handle(
        _queryMeta,
        query.isAcceptableOrUnknown(data['query']!, _queryMeta),
      );
    } else if (isInserting) {
      context.missing(_queryMeta);
    }
    if (data.containsKey('last_used_at')) {
      context.handle(
        _lastUsedAtMeta,
        lastUsedAt.isAcceptableOrUnknown(
          data['last_used_at']!,
          _lastUsedAtMeta,
        ),
      );
    }
    if (data.containsKey('use_count')) {
      context.handle(
        _useCountMeta,
        useCount.isAcceptableOrUnknown(data['use_count']!, _useCountMeta),
      );
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {query, profileId, accountId};
  @override
  SearchHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SearchHistoryData(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      query: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}query'],
      )!,
      lastUsedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_used_at'],
      )!,
      useCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}use_count'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profile_id'],
      )!,
    );
  }

  @override
  $SearchHistoryTable createAlias(String alias) {
    return $SearchHistoryTable(attachedDatabase, alias);
  }
}

class SearchHistoryData extends DataClass
    implements Insertable<SearchHistoryData> {
  final int accountId;

  /// Normalised search query — lower-cased, trimmed, multi-space
  /// collapsed. Display layer re-cases for the chip label.
  final String query;

  /// Last time this query was submitted. Drives the "recent" sort.
  final DateTime lastUsedAt;

  /// How many times this query has been submitted. Drives the
  /// "trending" sort within the rolling 7-day window.
  final int useCount;

  /// Owning profile. Search history is private to each profile — a
  /// kid's chip rail shouldn't show the parent's "korku gerilim"
  /// queries.
  final int profileId;
  const SearchHistoryData({
    required this.accountId,
    required this.query,
    required this.lastUsedAt,
    required this.useCount,
    required this.profileId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['query'] = Variable<String>(query);
    map['last_used_at'] = Variable<DateTime>(lastUsedAt);
    map['use_count'] = Variable<int>(useCount);
    map['profile_id'] = Variable<int>(profileId);
    return map;
  }

  SearchHistoryCompanion toCompanion(bool nullToAbsent) {
    return SearchHistoryCompanion(
      accountId: Value(accountId),
      query: Value(query),
      lastUsedAt: Value(lastUsedAt),
      useCount: Value(useCount),
      profileId: Value(profileId),
    );
  }

  factory SearchHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SearchHistoryData(
      accountId: serializer.fromJson<int>(json['accountId']),
      query: serializer.fromJson<String>(json['query']),
      lastUsedAt: serializer.fromJson<DateTime>(json['lastUsedAt']),
      useCount: serializer.fromJson<int>(json['useCount']),
      profileId: serializer.fromJson<int>(json['profileId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'query': serializer.toJson<String>(query),
      'lastUsedAt': serializer.toJson<DateTime>(lastUsedAt),
      'useCount': serializer.toJson<int>(useCount),
      'profileId': serializer.toJson<int>(profileId),
    };
  }

  SearchHistoryData copyWith({
    int? accountId,
    String? query,
    DateTime? lastUsedAt,
    int? useCount,
    int? profileId,
  }) => SearchHistoryData(
    accountId: accountId ?? this.accountId,
    query: query ?? this.query,
    lastUsedAt: lastUsedAt ?? this.lastUsedAt,
    useCount: useCount ?? this.useCount,
    profileId: profileId ?? this.profileId,
  );
  SearchHistoryData copyWithCompanion(SearchHistoryCompanion data) {
    return SearchHistoryData(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      query: data.query.present ? data.query.value : this.query,
      lastUsedAt: data.lastUsedAt.present
          ? data.lastUsedAt.value
          : this.lastUsedAt,
      useCount: data.useCount.present ? data.useCount.value : this.useCount,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SearchHistoryData(')
          ..write('accountId: $accountId, ')
          ..write('query: $query, ')
          ..write('lastUsedAt: $lastUsedAt, ')
          ..write('useCount: $useCount, ')
          ..write('profileId: $profileId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(accountId, query, lastUsedAt, useCount, profileId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SearchHistoryData &&
          other.accountId == this.accountId &&
          other.query == this.query &&
          other.lastUsedAt == this.lastUsedAt &&
          other.useCount == this.useCount &&
          other.profileId == this.profileId);
}

class SearchHistoryCompanion extends UpdateCompanion<SearchHistoryData> {
  final Value<int> accountId;
  final Value<String> query;
  final Value<DateTime> lastUsedAt;
  final Value<int> useCount;
  final Value<int> profileId;
  final Value<int> rowid;
  const SearchHistoryCompanion({
    this.accountId = const Value.absent(),
    this.query = const Value.absent(),
    this.lastUsedAt = const Value.absent(),
    this.useCount = const Value.absent(),
    this.profileId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SearchHistoryCompanion.insert({
    this.accountId = const Value.absent(),
    required String query,
    this.lastUsedAt = const Value.absent(),
    this.useCount = const Value.absent(),
    this.profileId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : query = Value(query);
  static Insertable<SearchHistoryData> custom({
    Expression<int>? accountId,
    Expression<String>? query,
    Expression<DateTime>? lastUsedAt,
    Expression<int>? useCount,
    Expression<int>? profileId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (query != null) 'query': query,
      if (lastUsedAt != null) 'last_used_at': lastUsedAt,
      if (useCount != null) 'use_count': useCount,
      if (profileId != null) 'profile_id': profileId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SearchHistoryCompanion copyWith({
    Value<int>? accountId,
    Value<String>? query,
    Value<DateTime>? lastUsedAt,
    Value<int>? useCount,
    Value<int>? profileId,
    Value<int>? rowid,
  }) {
    return SearchHistoryCompanion(
      accountId: accountId ?? this.accountId,
      query: query ?? this.query,
      lastUsedAt: lastUsedAt ?? this.lastUsedAt,
      useCount: useCount ?? this.useCount,
      profileId: profileId ?? this.profileId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (query.present) {
      map['query'] = Variable<String>(query.value);
    }
    if (lastUsedAt.present) {
      map['last_used_at'] = Variable<DateTime>(lastUsedAt.value);
    }
    if (useCount.present) {
      map['use_count'] = Variable<int>(useCount.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SearchHistoryCompanion(')
          ..write('accountId: $accountId, ')
          ..write('query: $query, ')
          ..write('lastUsedAt: $lastUsedAt, ')
          ..write('useCount: $useCount, ')
          ..write('profileId: $profileId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AiSimilarCacheTable extends AiSimilarCache
    with TableInfo<$AiSimilarCacheTable, AiSimilarCacheData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AiSimilarCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _streamIdMeta = const VerificationMeta(
    'streamId',
  );
  @override
  late final GeneratedColumn<int> streamId = GeneratedColumn<int>(
    'stream_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _sourceHashMeta = const VerificationMeta(
    'sourceHash',
  );
  @override
  late final GeneratedColumn<String> sourceHash = GeneratedColumn<String>(
    'source_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _generatedAtMeta = const VerificationMeta(
    'generatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> generatedAt = GeneratedColumn<DateTime>(
    'generated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    streamId,
    type,
    payloadJson,
    sourceHash,
    generatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ai_similar_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<AiSimilarCacheData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('stream_id')) {
      context.handle(
        _streamIdMeta,
        streamId.isAcceptableOrUnknown(data['stream_id']!, _streamIdMeta),
      );
    } else if (isInserting) {
      context.missing(_streamIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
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
    if (data.containsKey('source_hash')) {
      context.handle(
        _sourceHashMeta,
        sourceHash.isAcceptableOrUnknown(data['source_hash']!, _sourceHashMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceHashMeta);
    }
    if (data.containsKey('generated_at')) {
      context.handle(
        _generatedAtMeta,
        generatedAt.isAcceptableOrUnknown(
          data['generated_at']!,
          _generatedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {streamId, type, accountId};
  @override
  AiSimilarCacheData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AiSimilarCacheData(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      streamId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stream_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      sourceHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_hash'],
      )!,
      generatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}generated_at'],
      )!,
    );
  }

  @override
  $AiSimilarCacheTable createAlias(String alias) {
    return $AiSimilarCacheTable(attachedDatabase, alias);
  }
}

class AiSimilarCacheData extends DataClass
    implements Insertable<AiSimilarCacheData> {
  final int accountId;

  /// `Channel.streamId` of the title the user opened.
  final int streamId;

  /// `Channel.type` — movie / series / live. Same id can coexist
  /// across types in some Xtream catalogues, so it's part of the PK.
  final String type;

  /// JSON-encoded `[{label, items: [{streamId, reason}, ...]}, ...]`
  /// — the SimilarGroup payload, ready to be deserialised straight
  /// into the existing UI.
  final String payloadJson;

  /// Fingerprint of the inputs that would change the AI's answer:
  /// current title + favourites-snapshot-hash + prompt-version.
  /// Mismatch on read forces a refresh.
  final String sourceHash;
  final DateTime generatedAt;
  const AiSimilarCacheData({
    required this.accountId,
    required this.streamId,
    required this.type,
    required this.payloadJson,
    required this.sourceHash,
    required this.generatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['stream_id'] = Variable<int>(streamId);
    map['type'] = Variable<String>(type);
    map['payload_json'] = Variable<String>(payloadJson);
    map['source_hash'] = Variable<String>(sourceHash);
    map['generated_at'] = Variable<DateTime>(generatedAt);
    return map;
  }

  AiSimilarCacheCompanion toCompanion(bool nullToAbsent) {
    return AiSimilarCacheCompanion(
      accountId: Value(accountId),
      streamId: Value(streamId),
      type: Value(type),
      payloadJson: Value(payloadJson),
      sourceHash: Value(sourceHash),
      generatedAt: Value(generatedAt),
    );
  }

  factory AiSimilarCacheData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AiSimilarCacheData(
      accountId: serializer.fromJson<int>(json['accountId']),
      streamId: serializer.fromJson<int>(json['streamId']),
      type: serializer.fromJson<String>(json['type']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      sourceHash: serializer.fromJson<String>(json['sourceHash']),
      generatedAt: serializer.fromJson<DateTime>(json['generatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'streamId': serializer.toJson<int>(streamId),
      'type': serializer.toJson<String>(type),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'sourceHash': serializer.toJson<String>(sourceHash),
      'generatedAt': serializer.toJson<DateTime>(generatedAt),
    };
  }

  AiSimilarCacheData copyWith({
    int? accountId,
    int? streamId,
    String? type,
    String? payloadJson,
    String? sourceHash,
    DateTime? generatedAt,
  }) => AiSimilarCacheData(
    accountId: accountId ?? this.accountId,
    streamId: streamId ?? this.streamId,
    type: type ?? this.type,
    payloadJson: payloadJson ?? this.payloadJson,
    sourceHash: sourceHash ?? this.sourceHash,
    generatedAt: generatedAt ?? this.generatedAt,
  );
  AiSimilarCacheData copyWithCompanion(AiSimilarCacheCompanion data) {
    return AiSimilarCacheData(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      streamId: data.streamId.present ? data.streamId.value : this.streamId,
      type: data.type.present ? data.type.value : this.type,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      sourceHash: data.sourceHash.present
          ? data.sourceHash.value
          : this.sourceHash,
      generatedAt: data.generatedAt.present
          ? data.generatedAt.value
          : this.generatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AiSimilarCacheData(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('type: $type, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('sourceHash: $sourceHash, ')
          ..write('generatedAt: $generatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    streamId,
    type,
    payloadJson,
    sourceHash,
    generatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AiSimilarCacheData &&
          other.accountId == this.accountId &&
          other.streamId == this.streamId &&
          other.type == this.type &&
          other.payloadJson == this.payloadJson &&
          other.sourceHash == this.sourceHash &&
          other.generatedAt == this.generatedAt);
}

class AiSimilarCacheCompanion extends UpdateCompanion<AiSimilarCacheData> {
  final Value<int> accountId;
  final Value<int> streamId;
  final Value<String> type;
  final Value<String> payloadJson;
  final Value<String> sourceHash;
  final Value<DateTime> generatedAt;
  final Value<int> rowid;
  const AiSimilarCacheCompanion({
    this.accountId = const Value.absent(),
    this.streamId = const Value.absent(),
    this.type = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.sourceHash = const Value.absent(),
    this.generatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AiSimilarCacheCompanion.insert({
    this.accountId = const Value.absent(),
    required int streamId,
    required String type,
    required String payloadJson,
    required String sourceHash,
    this.generatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : streamId = Value(streamId),
       type = Value(type),
       payloadJson = Value(payloadJson),
       sourceHash = Value(sourceHash);
  static Insertable<AiSimilarCacheData> custom({
    Expression<int>? accountId,
    Expression<int>? streamId,
    Expression<String>? type,
    Expression<String>? payloadJson,
    Expression<String>? sourceHash,
    Expression<DateTime>? generatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (streamId != null) 'stream_id': streamId,
      if (type != null) 'type': type,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (sourceHash != null) 'source_hash': sourceHash,
      if (generatedAt != null) 'generated_at': generatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AiSimilarCacheCompanion copyWith({
    Value<int>? accountId,
    Value<int>? streamId,
    Value<String>? type,
    Value<String>? payloadJson,
    Value<String>? sourceHash,
    Value<DateTime>? generatedAt,
    Value<int>? rowid,
  }) {
    return AiSimilarCacheCompanion(
      accountId: accountId ?? this.accountId,
      streamId: streamId ?? this.streamId,
      type: type ?? this.type,
      payloadJson: payloadJson ?? this.payloadJson,
      sourceHash: sourceHash ?? this.sourceHash,
      generatedAt: generatedAt ?? this.generatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (streamId.present) {
      map['stream_id'] = Variable<int>(streamId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (sourceHash.present) {
      map['source_hash'] = Variable<String>(sourceHash.value);
    }
    if (generatedAt.present) {
      map['generated_at'] = Variable<DateTime>(generatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AiSimilarCacheCompanion(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('type: $type, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('sourceHash: $sourceHash, ')
          ..write('generatedAt: $generatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ContentEnrichmentTable extends ContentEnrichment
    with TableInfo<$ContentEnrichmentTable, ContentEnrichmentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContentEnrichmentTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _streamIdMeta = const VerificationMeta(
    'streamId',
  );
  @override
  late final GeneratedColumn<int> streamId = GeneratedColumn<int>(
    'stream_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _genresMeta = const VerificationMeta('genres');
  @override
  late final GeneratedColumn<String> genres = GeneratedColumn<String>(
    'genres',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _moodTagsMeta = const VerificationMeta(
    'moodTags',
  );
  @override
  late final GeneratedColumn<String> moodTags = GeneratedColumn<String>(
    'mood_tags',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _themesMeta = const VerificationMeta('themes');
  @override
  late final GeneratedColumn<String> themes = GeneratedColumn<String>(
    'themes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentWarningsMeta = const VerificationMeta(
    'contentWarnings',
  );
  @override
  late final GeneratedColumn<String> contentWarnings = GeneratedColumn<String>(
    'content_warnings',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ageRatingMeta = const VerificationMeta(
    'ageRating',
  );
  @override
  late final GeneratedColumn<String> ageRating = GeneratedColumn<String>(
    'age_rating',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
    'confidence',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    streamId,
    type,
    genres,
    year,
    moodTags,
    themes,
    contentWarnings,
    ageRating,
    confidence,
    source,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'content_enrichment';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContentEnrichmentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('stream_id')) {
      context.handle(
        _streamIdMeta,
        streamId.isAcceptableOrUnknown(data['stream_id']!, _streamIdMeta),
      );
    } else if (isInserting) {
      context.missing(_streamIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('genres')) {
      context.handle(
        _genresMeta,
        genres.isAcceptableOrUnknown(data['genres']!, _genresMeta),
      );
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    }
    if (data.containsKey('mood_tags')) {
      context.handle(
        _moodTagsMeta,
        moodTags.isAcceptableOrUnknown(data['mood_tags']!, _moodTagsMeta),
      );
    }
    if (data.containsKey('themes')) {
      context.handle(
        _themesMeta,
        themes.isAcceptableOrUnknown(data['themes']!, _themesMeta),
      );
    }
    if (data.containsKey('content_warnings')) {
      context.handle(
        _contentWarningsMeta,
        contentWarnings.isAcceptableOrUnknown(
          data['content_warnings']!,
          _contentWarningsMeta,
        ),
      );
    }
    if (data.containsKey('age_rating')) {
      context.handle(
        _ageRatingMeta,
        ageRating.isAcceptableOrUnknown(data['age_rating']!, _ageRatingMeta),
      );
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {streamId, type, accountId};
  @override
  ContentEnrichmentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContentEnrichmentData(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      streamId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stream_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      genres: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}genres'],
      ),
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      ),
      moodTags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mood_tags'],
      ),
      themes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}themes'],
      ),
      contentWarnings: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_warnings'],
      ),
      ageRating: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}age_rating'],
      ),
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ContentEnrichmentTable createAlias(String alias) {
    return $ContentEnrichmentTable(attachedDatabase, alias);
  }
}

class ContentEnrichmentData extends DataClass
    implements Insertable<ContentEnrichmentData> {
  final int accountId;
  final int streamId;
  final String type;

  /// Comma-separated genres ("Aksiyon, Gerilim").
  final String? genres;
  final int? year;

  /// Comma-separated mood adjectives ("gergin, karanlık, hızlı") —
  /// drives the dashboard "Ruh haline göre" rail.
  final String? moodTags;

  /// Comma-separated themes / keywords ("intikam, yapay zeka").
  final String? themes;

  /// Comma-separated content warnings ("şiddet, küfür").
  final String? contentWarnings;

  /// Coarse age suitability ("7+", "13+", "16+", "18+").
  final String? ageRating;

  /// Model self-reported 0..1 confidence — low values can be re-run.
  final double? confidence;

  /// How it was produced: 'text' (title-only) or 'vision' (poster).
  final String? source;
  final DateTime updatedAt;
  const ContentEnrichmentData({
    required this.accountId,
    required this.streamId,
    required this.type,
    this.genres,
    this.year,
    this.moodTags,
    this.themes,
    this.contentWarnings,
    this.ageRating,
    this.confidence,
    this.source,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['stream_id'] = Variable<int>(streamId);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || genres != null) {
      map['genres'] = Variable<String>(genres);
    }
    if (!nullToAbsent || year != null) {
      map['year'] = Variable<int>(year);
    }
    if (!nullToAbsent || moodTags != null) {
      map['mood_tags'] = Variable<String>(moodTags);
    }
    if (!nullToAbsent || themes != null) {
      map['themes'] = Variable<String>(themes);
    }
    if (!nullToAbsent || contentWarnings != null) {
      map['content_warnings'] = Variable<String>(contentWarnings);
    }
    if (!nullToAbsent || ageRating != null) {
      map['age_rating'] = Variable<String>(ageRating);
    }
    if (!nullToAbsent || confidence != null) {
      map['confidence'] = Variable<double>(confidence);
    }
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ContentEnrichmentCompanion toCompanion(bool nullToAbsent) {
    return ContentEnrichmentCompanion(
      accountId: Value(accountId),
      streamId: Value(streamId),
      type: Value(type),
      genres: genres == null && nullToAbsent
          ? const Value.absent()
          : Value(genres),
      year: year == null && nullToAbsent ? const Value.absent() : Value(year),
      moodTags: moodTags == null && nullToAbsent
          ? const Value.absent()
          : Value(moodTags),
      themes: themes == null && nullToAbsent
          ? const Value.absent()
          : Value(themes),
      contentWarnings: contentWarnings == null && nullToAbsent
          ? const Value.absent()
          : Value(contentWarnings),
      ageRating: ageRating == null && nullToAbsent
          ? const Value.absent()
          : Value(ageRating),
      confidence: confidence == null && nullToAbsent
          ? const Value.absent()
          : Value(confidence),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
      updatedAt: Value(updatedAt),
    );
  }

  factory ContentEnrichmentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContentEnrichmentData(
      accountId: serializer.fromJson<int>(json['accountId']),
      streamId: serializer.fromJson<int>(json['streamId']),
      type: serializer.fromJson<String>(json['type']),
      genres: serializer.fromJson<String?>(json['genres']),
      year: serializer.fromJson<int?>(json['year']),
      moodTags: serializer.fromJson<String?>(json['moodTags']),
      themes: serializer.fromJson<String?>(json['themes']),
      contentWarnings: serializer.fromJson<String?>(json['contentWarnings']),
      ageRating: serializer.fromJson<String?>(json['ageRating']),
      confidence: serializer.fromJson<double?>(json['confidence']),
      source: serializer.fromJson<String?>(json['source']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'streamId': serializer.toJson<int>(streamId),
      'type': serializer.toJson<String>(type),
      'genres': serializer.toJson<String?>(genres),
      'year': serializer.toJson<int?>(year),
      'moodTags': serializer.toJson<String?>(moodTags),
      'themes': serializer.toJson<String?>(themes),
      'contentWarnings': serializer.toJson<String?>(contentWarnings),
      'ageRating': serializer.toJson<String?>(ageRating),
      'confidence': serializer.toJson<double?>(confidence),
      'source': serializer.toJson<String?>(source),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ContentEnrichmentData copyWith({
    int? accountId,
    int? streamId,
    String? type,
    Value<String?> genres = const Value.absent(),
    Value<int?> year = const Value.absent(),
    Value<String?> moodTags = const Value.absent(),
    Value<String?> themes = const Value.absent(),
    Value<String?> contentWarnings = const Value.absent(),
    Value<String?> ageRating = const Value.absent(),
    Value<double?> confidence = const Value.absent(),
    Value<String?> source = const Value.absent(),
    DateTime? updatedAt,
  }) => ContentEnrichmentData(
    accountId: accountId ?? this.accountId,
    streamId: streamId ?? this.streamId,
    type: type ?? this.type,
    genres: genres.present ? genres.value : this.genres,
    year: year.present ? year.value : this.year,
    moodTags: moodTags.present ? moodTags.value : this.moodTags,
    themes: themes.present ? themes.value : this.themes,
    contentWarnings: contentWarnings.present
        ? contentWarnings.value
        : this.contentWarnings,
    ageRating: ageRating.present ? ageRating.value : this.ageRating,
    confidence: confidence.present ? confidence.value : this.confidence,
    source: source.present ? source.value : this.source,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ContentEnrichmentData copyWithCompanion(ContentEnrichmentCompanion data) {
    return ContentEnrichmentData(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      streamId: data.streamId.present ? data.streamId.value : this.streamId,
      type: data.type.present ? data.type.value : this.type,
      genres: data.genres.present ? data.genres.value : this.genres,
      year: data.year.present ? data.year.value : this.year,
      moodTags: data.moodTags.present ? data.moodTags.value : this.moodTags,
      themes: data.themes.present ? data.themes.value : this.themes,
      contentWarnings: data.contentWarnings.present
          ? data.contentWarnings.value
          : this.contentWarnings,
      ageRating: data.ageRating.present ? data.ageRating.value : this.ageRating,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      source: data.source.present ? data.source.value : this.source,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContentEnrichmentData(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('type: $type, ')
          ..write('genres: $genres, ')
          ..write('year: $year, ')
          ..write('moodTags: $moodTags, ')
          ..write('themes: $themes, ')
          ..write('contentWarnings: $contentWarnings, ')
          ..write('ageRating: $ageRating, ')
          ..write('confidence: $confidence, ')
          ..write('source: $source, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    streamId,
    type,
    genres,
    year,
    moodTags,
    themes,
    contentWarnings,
    ageRating,
    confidence,
    source,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentEnrichmentData &&
          other.accountId == this.accountId &&
          other.streamId == this.streamId &&
          other.type == this.type &&
          other.genres == this.genres &&
          other.year == this.year &&
          other.moodTags == this.moodTags &&
          other.themes == this.themes &&
          other.contentWarnings == this.contentWarnings &&
          other.ageRating == this.ageRating &&
          other.confidence == this.confidence &&
          other.source == this.source &&
          other.updatedAt == this.updatedAt);
}

class ContentEnrichmentCompanion
    extends UpdateCompanion<ContentEnrichmentData> {
  final Value<int> accountId;
  final Value<int> streamId;
  final Value<String> type;
  final Value<String?> genres;
  final Value<int?> year;
  final Value<String?> moodTags;
  final Value<String?> themes;
  final Value<String?> contentWarnings;
  final Value<String?> ageRating;
  final Value<double?> confidence;
  final Value<String?> source;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ContentEnrichmentCompanion({
    this.accountId = const Value.absent(),
    this.streamId = const Value.absent(),
    this.type = const Value.absent(),
    this.genres = const Value.absent(),
    this.year = const Value.absent(),
    this.moodTags = const Value.absent(),
    this.themes = const Value.absent(),
    this.contentWarnings = const Value.absent(),
    this.ageRating = const Value.absent(),
    this.confidence = const Value.absent(),
    this.source = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContentEnrichmentCompanion.insert({
    this.accountId = const Value.absent(),
    required int streamId,
    required String type,
    this.genres = const Value.absent(),
    this.year = const Value.absent(),
    this.moodTags = const Value.absent(),
    this.themes = const Value.absent(),
    this.contentWarnings = const Value.absent(),
    this.ageRating = const Value.absent(),
    this.confidence = const Value.absent(),
    this.source = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : streamId = Value(streamId),
       type = Value(type);
  static Insertable<ContentEnrichmentData> custom({
    Expression<int>? accountId,
    Expression<int>? streamId,
    Expression<String>? type,
    Expression<String>? genres,
    Expression<int>? year,
    Expression<String>? moodTags,
    Expression<String>? themes,
    Expression<String>? contentWarnings,
    Expression<String>? ageRating,
    Expression<double>? confidence,
    Expression<String>? source,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (streamId != null) 'stream_id': streamId,
      if (type != null) 'type': type,
      if (genres != null) 'genres': genres,
      if (year != null) 'year': year,
      if (moodTags != null) 'mood_tags': moodTags,
      if (themes != null) 'themes': themes,
      if (contentWarnings != null) 'content_warnings': contentWarnings,
      if (ageRating != null) 'age_rating': ageRating,
      if (confidence != null) 'confidence': confidence,
      if (source != null) 'source': source,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContentEnrichmentCompanion copyWith({
    Value<int>? accountId,
    Value<int>? streamId,
    Value<String>? type,
    Value<String?>? genres,
    Value<int?>? year,
    Value<String?>? moodTags,
    Value<String?>? themes,
    Value<String?>? contentWarnings,
    Value<String?>? ageRating,
    Value<double?>? confidence,
    Value<String?>? source,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ContentEnrichmentCompanion(
      accountId: accountId ?? this.accountId,
      streamId: streamId ?? this.streamId,
      type: type ?? this.type,
      genres: genres ?? this.genres,
      year: year ?? this.year,
      moodTags: moodTags ?? this.moodTags,
      themes: themes ?? this.themes,
      contentWarnings: contentWarnings ?? this.contentWarnings,
      ageRating: ageRating ?? this.ageRating,
      confidence: confidence ?? this.confidence,
      source: source ?? this.source,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (streamId.present) {
      map['stream_id'] = Variable<int>(streamId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (genres.present) {
      map['genres'] = Variable<String>(genres.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (moodTags.present) {
      map['mood_tags'] = Variable<String>(moodTags.value);
    }
    if (themes.present) {
      map['themes'] = Variable<String>(themes.value);
    }
    if (contentWarnings.present) {
      map['content_warnings'] = Variable<String>(contentWarnings.value);
    }
    if (ageRating.present) {
      map['age_rating'] = Variable<String>(ageRating.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContentEnrichmentCompanion(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('type: $type, ')
          ..write('genres: $genres, ')
          ..write('year: $year, ')
          ..write('moodTags: $moodTags, ')
          ..write('themes: $themes, ')
          ..write('contentWarnings: $contentWarnings, ')
          ..write('ageRating: $ageRating, ')
          ..write('confidence: $confidence, ')
          ..write('source: $source, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ContentEmbeddingsTable extends ContentEmbeddings
    with TableInfo<$ContentEmbeddingsTable, ContentEmbedding> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContentEmbeddingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _streamIdMeta = const VerificationMeta(
    'streamId',
  );
  @override
  late final GeneratedColumn<int> streamId = GeneratedColumn<int>(
    'stream_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _vectorMeta = const VerificationMeta('vector');
  @override
  late final GeneratedColumn<Uint8List> vector = GeneratedColumn<Uint8List>(
    'vector',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dimsMeta = const VerificationMeta('dims');
  @override
  late final GeneratedColumn<int> dims = GeneratedColumn<int>(
    'dims',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    streamId,
    type,
    vector,
    dims,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'content_embeddings';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContentEmbedding> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('stream_id')) {
      context.handle(
        _streamIdMeta,
        streamId.isAcceptableOrUnknown(data['stream_id']!, _streamIdMeta),
      );
    } else if (isInserting) {
      context.missing(_streamIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('vector')) {
      context.handle(
        _vectorMeta,
        vector.isAcceptableOrUnknown(data['vector']!, _vectorMeta),
      );
    } else if (isInserting) {
      context.missing(_vectorMeta);
    }
    if (data.containsKey('dims')) {
      context.handle(
        _dimsMeta,
        dims.isAcceptableOrUnknown(data['dims']!, _dimsMeta),
      );
    } else if (isInserting) {
      context.missing(_dimsMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {streamId, type, accountId};
  @override
  ContentEmbedding map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContentEmbedding(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      streamId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stream_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      vector: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}vector'],
      )!,
      dims: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dims'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ContentEmbeddingsTable createAlias(String alias) {
    return $ContentEmbeddingsTable(attachedDatabase, alias);
  }
}

class ContentEmbedding extends DataClass
    implements Insertable<ContentEmbedding> {
  final int accountId;
  final int streamId;
  final String type;

  /// Float32 vector, length [dims], L2-normalised on write so cosine
  /// similarity reduces to a plain dot product. Stored as raw bytes.
  final Uint8List vector;
  final int dims;
  final DateTime updatedAt;
  const ContentEmbedding({
    required this.accountId,
    required this.streamId,
    required this.type,
    required this.vector,
    required this.dims,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['stream_id'] = Variable<int>(streamId);
    map['type'] = Variable<String>(type);
    map['vector'] = Variable<Uint8List>(vector);
    map['dims'] = Variable<int>(dims);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ContentEmbeddingsCompanion toCompanion(bool nullToAbsent) {
    return ContentEmbeddingsCompanion(
      accountId: Value(accountId),
      streamId: Value(streamId),
      type: Value(type),
      vector: Value(vector),
      dims: Value(dims),
      updatedAt: Value(updatedAt),
    );
  }

  factory ContentEmbedding.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContentEmbedding(
      accountId: serializer.fromJson<int>(json['accountId']),
      streamId: serializer.fromJson<int>(json['streamId']),
      type: serializer.fromJson<String>(json['type']),
      vector: serializer.fromJson<Uint8List>(json['vector']),
      dims: serializer.fromJson<int>(json['dims']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'streamId': serializer.toJson<int>(streamId),
      'type': serializer.toJson<String>(type),
      'vector': serializer.toJson<Uint8List>(vector),
      'dims': serializer.toJson<int>(dims),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ContentEmbedding copyWith({
    int? accountId,
    int? streamId,
    String? type,
    Uint8List? vector,
    int? dims,
    DateTime? updatedAt,
  }) => ContentEmbedding(
    accountId: accountId ?? this.accountId,
    streamId: streamId ?? this.streamId,
    type: type ?? this.type,
    vector: vector ?? this.vector,
    dims: dims ?? this.dims,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ContentEmbedding copyWithCompanion(ContentEmbeddingsCompanion data) {
    return ContentEmbedding(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      streamId: data.streamId.present ? data.streamId.value : this.streamId,
      type: data.type.present ? data.type.value : this.type,
      vector: data.vector.present ? data.vector.value : this.vector,
      dims: data.dims.present ? data.dims.value : this.dims,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContentEmbedding(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('type: $type, ')
          ..write('vector: $vector, ')
          ..write('dims: $dims, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    streamId,
    type,
    $driftBlobEquality.hash(vector),
    dims,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentEmbedding &&
          other.accountId == this.accountId &&
          other.streamId == this.streamId &&
          other.type == this.type &&
          $driftBlobEquality.equals(other.vector, this.vector) &&
          other.dims == this.dims &&
          other.updatedAt == this.updatedAt);
}

class ContentEmbeddingsCompanion extends UpdateCompanion<ContentEmbedding> {
  final Value<int> accountId;
  final Value<int> streamId;
  final Value<String> type;
  final Value<Uint8List> vector;
  final Value<int> dims;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ContentEmbeddingsCompanion({
    this.accountId = const Value.absent(),
    this.streamId = const Value.absent(),
    this.type = const Value.absent(),
    this.vector = const Value.absent(),
    this.dims = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContentEmbeddingsCompanion.insert({
    this.accountId = const Value.absent(),
    required int streamId,
    required String type,
    required Uint8List vector,
    required int dims,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : streamId = Value(streamId),
       type = Value(type),
       vector = Value(vector),
       dims = Value(dims);
  static Insertable<ContentEmbedding> custom({
    Expression<int>? accountId,
    Expression<int>? streamId,
    Expression<String>? type,
    Expression<Uint8List>? vector,
    Expression<int>? dims,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (streamId != null) 'stream_id': streamId,
      if (type != null) 'type': type,
      if (vector != null) 'vector': vector,
      if (dims != null) 'dims': dims,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContentEmbeddingsCompanion copyWith({
    Value<int>? accountId,
    Value<int>? streamId,
    Value<String>? type,
    Value<Uint8List>? vector,
    Value<int>? dims,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ContentEmbeddingsCompanion(
      accountId: accountId ?? this.accountId,
      streamId: streamId ?? this.streamId,
      type: type ?? this.type,
      vector: vector ?? this.vector,
      dims: dims ?? this.dims,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (streamId.present) {
      map['stream_id'] = Variable<int>(streamId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (vector.present) {
      map['vector'] = Variable<Uint8List>(vector.value);
    }
    if (dims.present) {
      map['dims'] = Variable<int>(dims.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContentEmbeddingsCompanion(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('type: $type, ')
          ..write('vector: $vector, ')
          ..write('dims: $dims, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncTombstonesTable extends SyncTombstones
    with TableInfo<$SyncTombstonesTable, SyncTombstone> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncTombstonesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _entityMeta = const VerificationMeta('entity');
  @override
  late final GeneratedColumn<String> entity = GeneratedColumn<String>(
    'entity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _streamIdMeta = const VerificationMeta(
    'streamId',
  );
  @override
  late final GeneratedColumn<int> streamId = GeneratedColumn<int>(
    'stream_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _streamTypeMeta = const VerificationMeta(
    'streamType',
  );
  @override
  late final GeneratedColumn<String> streamType = GeneratedColumn<String>(
    'stream_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    entity,
    streamId,
    streamType,
    profileId,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_tombstones';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncTombstone> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('entity')) {
      context.handle(
        _entityMeta,
        entity.isAcceptableOrUnknown(data['entity']!, _entityMeta),
      );
    } else if (isInserting) {
      context.missing(_entityMeta);
    }
    if (data.containsKey('stream_id')) {
      context.handle(
        _streamIdMeta,
        streamId.isAcceptableOrUnknown(data['stream_id']!, _streamIdMeta),
      );
    } else if (isInserting) {
      context.missing(_streamIdMeta);
    }
    if (data.containsKey('stream_type')) {
      context.handle(
        _streamTypeMeta,
        streamType.isAcceptableOrUnknown(data['stream_type']!, _streamTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_streamTypeMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {
    entity,
    streamId,
    streamType,
    profileId,
    accountId,
  };
  @override
  SyncTombstone map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncTombstone(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      entity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity'],
      )!,
      streamId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stream_id'],
      )!,
      streamType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stream_type'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profile_id'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      )!,
    );
  }

  @override
  $SyncTombstonesTable createAlias(String alias) {
    return $SyncTombstonesTable(attachedDatabase, alias);
  }
}

class SyncTombstone extends DataClass implements Insertable<SyncTombstone> {
  final int accountId;
  final String entity;
  final int streamId;
  final String streamType;
  final int profileId;
  final DateTime deletedAt;
  const SyncTombstone({
    required this.accountId,
    required this.entity,
    required this.streamId,
    required this.streamType,
    required this.profileId,
    required this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['entity'] = Variable<String>(entity);
    map['stream_id'] = Variable<int>(streamId);
    map['stream_type'] = Variable<String>(streamType);
    map['profile_id'] = Variable<int>(profileId);
    map['deleted_at'] = Variable<DateTime>(deletedAt);
    return map;
  }

  SyncTombstonesCompanion toCompanion(bool nullToAbsent) {
    return SyncTombstonesCompanion(
      accountId: Value(accountId),
      entity: Value(entity),
      streamId: Value(streamId),
      streamType: Value(streamType),
      profileId: Value(profileId),
      deletedAt: Value(deletedAt),
    );
  }

  factory SyncTombstone.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncTombstone(
      accountId: serializer.fromJson<int>(json['accountId']),
      entity: serializer.fromJson<String>(json['entity']),
      streamId: serializer.fromJson<int>(json['streamId']),
      streamType: serializer.fromJson<String>(json['streamType']),
      profileId: serializer.fromJson<int>(json['profileId']),
      deletedAt: serializer.fromJson<DateTime>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'entity': serializer.toJson<String>(entity),
      'streamId': serializer.toJson<int>(streamId),
      'streamType': serializer.toJson<String>(streamType),
      'profileId': serializer.toJson<int>(profileId),
      'deletedAt': serializer.toJson<DateTime>(deletedAt),
    };
  }

  SyncTombstone copyWith({
    int? accountId,
    String? entity,
    int? streamId,
    String? streamType,
    int? profileId,
    DateTime? deletedAt,
  }) => SyncTombstone(
    accountId: accountId ?? this.accountId,
    entity: entity ?? this.entity,
    streamId: streamId ?? this.streamId,
    streamType: streamType ?? this.streamType,
    profileId: profileId ?? this.profileId,
    deletedAt: deletedAt ?? this.deletedAt,
  );
  SyncTombstone copyWithCompanion(SyncTombstonesCompanion data) {
    return SyncTombstone(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      entity: data.entity.present ? data.entity.value : this.entity,
      streamId: data.streamId.present ? data.streamId.value : this.streamId,
      streamType: data.streamType.present
          ? data.streamType.value
          : this.streamType,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncTombstone(')
          ..write('accountId: $accountId, ')
          ..write('entity: $entity, ')
          ..write('streamId: $streamId, ')
          ..write('streamType: $streamType, ')
          ..write('profileId: $profileId, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountId,
    entity,
    streamId,
    streamType,
    profileId,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncTombstone &&
          other.accountId == this.accountId &&
          other.entity == this.entity &&
          other.streamId == this.streamId &&
          other.streamType == this.streamType &&
          other.profileId == this.profileId &&
          other.deletedAt == this.deletedAt);
}

class SyncTombstonesCompanion extends UpdateCompanion<SyncTombstone> {
  final Value<int> accountId;
  final Value<String> entity;
  final Value<int> streamId;
  final Value<String> streamType;
  final Value<int> profileId;
  final Value<DateTime> deletedAt;
  final Value<int> rowid;
  const SyncTombstonesCompanion({
    this.accountId = const Value.absent(),
    this.entity = const Value.absent(),
    this.streamId = const Value.absent(),
    this.streamType = const Value.absent(),
    this.profileId = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncTombstonesCompanion.insert({
    this.accountId = const Value.absent(),
    required String entity,
    required int streamId,
    required String streamType,
    this.profileId = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : entity = Value(entity),
       streamId = Value(streamId),
       streamType = Value(streamType);
  static Insertable<SyncTombstone> custom({
    Expression<int>? accountId,
    Expression<String>? entity,
    Expression<int>? streamId,
    Expression<String>? streamType,
    Expression<int>? profileId,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (entity != null) 'entity': entity,
      if (streamId != null) 'stream_id': streamId,
      if (streamType != null) 'stream_type': streamType,
      if (profileId != null) 'profile_id': profileId,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncTombstonesCompanion copyWith({
    Value<int>? accountId,
    Value<String>? entity,
    Value<int>? streamId,
    Value<String>? streamType,
    Value<int>? profileId,
    Value<DateTime>? deletedAt,
    Value<int>? rowid,
  }) {
    return SyncTombstonesCompanion(
      accountId: accountId ?? this.accountId,
      entity: entity ?? this.entity,
      streamId: streamId ?? this.streamId,
      streamType: streamType ?? this.streamType,
      profileId: profileId ?? this.profileId,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (entity.present) {
      map['entity'] = Variable<String>(entity.value);
    }
    if (streamId.present) {
      map['stream_id'] = Variable<int>(streamId.value);
    }
    if (streamType.present) {
      map['stream_type'] = Variable<String>(streamType.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncTombstonesCompanion(')
          ..write('accountId: $accountId, ')
          ..write('entity: $entity, ')
          ..write('streamId: $streamId, ')
          ..write('streamType: $streamType, ')
          ..write('profileId: $profileId, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoryPrefsTable extends CategoryPrefs
    with TableInfo<$CategoryPrefsTable, CategoryPref> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoryPrefsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _isHiddenMeta = const VerificationMeta(
    'isHidden',
  );
  @override
  late final GeneratedColumn<bool> isHidden = GeneratedColumn<bool>(
    'is_hidden',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_hidden" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    categoryId,
    type,
    isHidden,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'category_prefs';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoryPref> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('is_hidden')) {
      context.handle(
        _isHiddenMeta,
        isHidden.isAcceptableOrUnknown(data['is_hidden']!, _isHiddenMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {categoryId, type, accountId};
  @override
  CategoryPref map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryPref(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      isHidden: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_hidden'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CategoryPrefsTable createAlias(String alias) {
    return $CategoryPrefsTable(attachedDatabase, alias);
  }
}

class CategoryPref extends DataClass implements Insertable<CategoryPref> {
  final int accountId;
  final String categoryId;
  final String type;
  final bool isHidden;
  final DateTime updatedAt;
  const CategoryPref({
    required this.accountId,
    required this.categoryId,
    required this.type,
    required this.isHidden,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['category_id'] = Variable<String>(categoryId);
    map['type'] = Variable<String>(type);
    map['is_hidden'] = Variable<bool>(isHidden);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CategoryPrefsCompanion toCompanion(bool nullToAbsent) {
    return CategoryPrefsCompanion(
      accountId: Value(accountId),
      categoryId: Value(categoryId),
      type: Value(type),
      isHidden: Value(isHidden),
      updatedAt: Value(updatedAt),
    );
  }

  factory CategoryPref.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryPref(
      accountId: serializer.fromJson<int>(json['accountId']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      type: serializer.fromJson<String>(json['type']),
      isHidden: serializer.fromJson<bool>(json['isHidden']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'categoryId': serializer.toJson<String>(categoryId),
      'type': serializer.toJson<String>(type),
      'isHidden': serializer.toJson<bool>(isHidden),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CategoryPref copyWith({
    int? accountId,
    String? categoryId,
    String? type,
    bool? isHidden,
    DateTime? updatedAt,
  }) => CategoryPref(
    accountId: accountId ?? this.accountId,
    categoryId: categoryId ?? this.categoryId,
    type: type ?? this.type,
    isHidden: isHidden ?? this.isHidden,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CategoryPref copyWithCompanion(CategoryPrefsCompanion data) {
    return CategoryPref(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      type: data.type.present ? data.type.value : this.type,
      isHidden: data.isHidden.present ? data.isHidden.value : this.isHidden,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryPref(')
          ..write('accountId: $accountId, ')
          ..write('categoryId: $categoryId, ')
          ..write('type: $type, ')
          ..write('isHidden: $isHidden, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(accountId, categoryId, type, isHidden, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryPref &&
          other.accountId == this.accountId &&
          other.categoryId == this.categoryId &&
          other.type == this.type &&
          other.isHidden == this.isHidden &&
          other.updatedAt == this.updatedAt);
}

class CategoryPrefsCompanion extends UpdateCompanion<CategoryPref> {
  final Value<int> accountId;
  final Value<String> categoryId;
  final Value<String> type;
  final Value<bool> isHidden;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CategoryPrefsCompanion({
    this.accountId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.type = const Value.absent(),
    this.isHidden = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoryPrefsCompanion.insert({
    this.accountId = const Value.absent(),
    required String categoryId,
    required String type,
    this.isHidden = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : categoryId = Value(categoryId),
       type = Value(type);
  static Insertable<CategoryPref> custom({
    Expression<int>? accountId,
    Expression<String>? categoryId,
    Expression<String>? type,
    Expression<bool>? isHidden,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (categoryId != null) 'category_id': categoryId,
      if (type != null) 'type': type,
      if (isHidden != null) 'is_hidden': isHidden,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoryPrefsCompanion copyWith({
    Value<int>? accountId,
    Value<String>? categoryId,
    Value<String>? type,
    Value<bool>? isHidden,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CategoryPrefsCompanion(
      accountId: accountId ?? this.accountId,
      categoryId: categoryId ?? this.categoryId,
      type: type ?? this.type,
      isHidden: isHidden ?? this.isHidden,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (isHidden.present) {
      map['is_hidden'] = Variable<bool>(isHidden.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoryPrefsCompanion(')
          ..write('accountId: $accountId, ')
          ..write('categoryId: $categoryId, ')
          ..write('type: $type, ')
          ..write('isHidden: $isHidden, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BackupRestoreJournalTable extends BackupRestoreJournal
    with TableInfo<$BackupRestoreJournalTable, BackupRestoreJournalData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BackupRestoreJournalTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _preferencesJsonMeta = const VerificationMeta(
    'preferencesJson',
  );
  @override
  late final GeneratedColumn<String> preferencesJson = GeneratedColumn<String>(
    'preferences_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, preferencesJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'backup_restore_journal';
  @override
  VerificationContext validateIntegrity(
    Insertable<BackupRestoreJournalData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('preferences_json')) {
      context.handle(
        _preferencesJsonMeta,
        preferencesJson.isAcceptableOrUnknown(
          data['preferences_json']!,
          _preferencesJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_preferencesJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BackupRestoreJournalData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BackupRestoreJournalData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      preferencesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferences_json'],
      )!,
    );
  }

  @override
  $BackupRestoreJournalTable createAlias(String alias) {
    return $BackupRestoreJournalTable(attachedDatabase, alias);
  }
}

class BackupRestoreJournalData extends DataClass
    implements Insertable<BackupRestoreJournalData> {
  final int id;
  final String preferencesJson;
  const BackupRestoreJournalData({
    required this.id,
    required this.preferencesJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['preferences_json'] = Variable<String>(preferencesJson);
    return map;
  }

  BackupRestoreJournalCompanion toCompanion(bool nullToAbsent) {
    return BackupRestoreJournalCompanion(
      id: Value(id),
      preferencesJson: Value(preferencesJson),
    );
  }

  factory BackupRestoreJournalData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BackupRestoreJournalData(
      id: serializer.fromJson<int>(json['id']),
      preferencesJson: serializer.fromJson<String>(json['preferencesJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'preferencesJson': serializer.toJson<String>(preferencesJson),
    };
  }

  BackupRestoreJournalData copyWith({int? id, String? preferencesJson}) =>
      BackupRestoreJournalData(
        id: id ?? this.id,
        preferencesJson: preferencesJson ?? this.preferencesJson,
      );
  BackupRestoreJournalData copyWithCompanion(
    BackupRestoreJournalCompanion data,
  ) {
    return BackupRestoreJournalData(
      id: data.id.present ? data.id.value : this.id,
      preferencesJson: data.preferencesJson.present
          ? data.preferencesJson.value
          : this.preferencesJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BackupRestoreJournalData(')
          ..write('id: $id, ')
          ..write('preferencesJson: $preferencesJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, preferencesJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackupRestoreJournalData &&
          other.id == this.id &&
          other.preferencesJson == this.preferencesJson);
}

class BackupRestoreJournalCompanion
    extends UpdateCompanion<BackupRestoreJournalData> {
  final Value<int> id;
  final Value<String> preferencesJson;
  const BackupRestoreJournalCompanion({
    this.id = const Value.absent(),
    this.preferencesJson = const Value.absent(),
  });
  BackupRestoreJournalCompanion.insert({
    this.id = const Value.absent(),
    required String preferencesJson,
  }) : preferencesJson = Value(preferencesJson);
  static Insertable<BackupRestoreJournalData> custom({
    Expression<int>? id,
    Expression<String>? preferencesJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (preferencesJson != null) 'preferences_json': preferencesJson,
    });
  }

  BackupRestoreJournalCompanion copyWith({
    Value<int>? id,
    Value<String>? preferencesJson,
  }) {
    return BackupRestoreJournalCompanion(
      id: id ?? this.id,
      preferencesJson: preferencesJson ?? this.preferencesJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (preferencesJson.present) {
      map['preferences_json'] = Variable<String>(preferencesJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BackupRestoreJournalCompanion(')
          ..write('id: $id, ')
          ..write('preferencesJson: $preferencesJson')
          ..write(')'))
        .toString();
  }
}

class $M3uIdentitiesTable extends M3uIdentities
    with TableInfo<$M3uIdentitiesTable, M3uIdentity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $M3uIdentitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _streamIdMeta = const VerificationMeta(
    'streamId',
  );
  @override
  late final GeneratedColumn<int> streamId = GeneratedColumn<int>(
    'stream_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  static const VerificationMeta _sourceKeyMeta = const VerificationMeta(
    'sourceKey',
  );
  @override
  late final GeneratedColumn<String> sourceKey = GeneratedColumn<String>(
    'source_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceUrlMeta = const VerificationMeta(
    'sourceUrl',
  );
  @override
  late final GeneratedColumn<String> sourceUrl = GeneratedColumn<String>(
    'source_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountId,
    streamId,
    type,
    sourceKey,
    sourceUrl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'm3u_identities';
  @override
  VerificationContext validateIntegrity(
    Insertable<M3uIdentity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('stream_id')) {
      context.handle(
        _streamIdMeta,
        streamId.isAcceptableOrUnknown(data['stream_id']!, _streamIdMeta),
      );
    } else if (isInserting) {
      context.missing(_streamIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('source_key')) {
      context.handle(
        _sourceKeyMeta,
        sourceKey.isAcceptableOrUnknown(data['source_key']!, _sourceKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceKeyMeta);
    }
    if (data.containsKey('source_url')) {
      context.handle(
        _sourceUrlMeta,
        sourceUrl.isAcceptableOrUnknown(data['source_url']!, _sourceUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceUrlMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {streamId, type, accountId};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {sourceKey, type, accountId},
  ];
  @override
  M3uIdentity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return M3uIdentity(
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      streamId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stream_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      sourceKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_key'],
      )!,
      sourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_url'],
      )!,
    );
  }

  @override
  $M3uIdentitiesTable createAlias(String alias) {
    return $M3uIdentitiesTable(attachedDatabase, alias);
  }
}

class M3uIdentity extends DataClass implements Insertable<M3uIdentity> {
  final int accountId;
  final int streamId;
  final String type;
  final String sourceKey;
  final String sourceUrl;
  const M3uIdentity({
    required this.accountId,
    required this.streamId,
    required this.type,
    required this.sourceKey,
    required this.sourceUrl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_id'] = Variable<int>(accountId);
    map['stream_id'] = Variable<int>(streamId);
    map['type'] = Variable<String>(type);
    map['source_key'] = Variable<String>(sourceKey);
    map['source_url'] = Variable<String>(sourceUrl);
    return map;
  }

  M3uIdentitiesCompanion toCompanion(bool nullToAbsent) {
    return M3uIdentitiesCompanion(
      accountId: Value(accountId),
      streamId: Value(streamId),
      type: Value(type),
      sourceKey: Value(sourceKey),
      sourceUrl: Value(sourceUrl),
    );
  }

  factory M3uIdentity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return M3uIdentity(
      accountId: serializer.fromJson<int>(json['accountId']),
      streamId: serializer.fromJson<int>(json['streamId']),
      type: serializer.fromJson<String>(json['type']),
      sourceKey: serializer.fromJson<String>(json['sourceKey']),
      sourceUrl: serializer.fromJson<String>(json['sourceUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountId': serializer.toJson<int>(accountId),
      'streamId': serializer.toJson<int>(streamId),
      'type': serializer.toJson<String>(type),
      'sourceKey': serializer.toJson<String>(sourceKey),
      'sourceUrl': serializer.toJson<String>(sourceUrl),
    };
  }

  M3uIdentity copyWith({
    int? accountId,
    int? streamId,
    String? type,
    String? sourceKey,
    String? sourceUrl,
  }) => M3uIdentity(
    accountId: accountId ?? this.accountId,
    streamId: streamId ?? this.streamId,
    type: type ?? this.type,
    sourceKey: sourceKey ?? this.sourceKey,
    sourceUrl: sourceUrl ?? this.sourceUrl,
  );
  M3uIdentity copyWithCompanion(M3uIdentitiesCompanion data) {
    return M3uIdentity(
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      streamId: data.streamId.present ? data.streamId.value : this.streamId,
      type: data.type.present ? data.type.value : this.type,
      sourceKey: data.sourceKey.present ? data.sourceKey.value : this.sourceKey,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('M3uIdentity(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('type: $type, ')
          ..write('sourceKey: $sourceKey, ')
          ..write('sourceUrl: $sourceUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(accountId, streamId, type, sourceKey, sourceUrl);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is M3uIdentity &&
          other.accountId == this.accountId &&
          other.streamId == this.streamId &&
          other.type == this.type &&
          other.sourceKey == this.sourceKey &&
          other.sourceUrl == this.sourceUrl);
}

class M3uIdentitiesCompanion extends UpdateCompanion<M3uIdentity> {
  final Value<int> accountId;
  final Value<int> streamId;
  final Value<String> type;
  final Value<String> sourceKey;
  final Value<String> sourceUrl;
  final Value<int> rowid;
  const M3uIdentitiesCompanion({
    this.accountId = const Value.absent(),
    this.streamId = const Value.absent(),
    this.type = const Value.absent(),
    this.sourceKey = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  M3uIdentitiesCompanion.insert({
    this.accountId = const Value.absent(),
    required int streamId,
    required String type,
    required String sourceKey,
    required String sourceUrl,
    this.rowid = const Value.absent(),
  }) : streamId = Value(streamId),
       type = Value(type),
       sourceKey = Value(sourceKey),
       sourceUrl = Value(sourceUrl);
  static Insertable<M3uIdentity> custom({
    Expression<int>? accountId,
    Expression<int>? streamId,
    Expression<String>? type,
    Expression<String>? sourceKey,
    Expression<String>? sourceUrl,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountId != null) 'account_id': accountId,
      if (streamId != null) 'stream_id': streamId,
      if (type != null) 'type': type,
      if (sourceKey != null) 'source_key': sourceKey,
      if (sourceUrl != null) 'source_url': sourceUrl,
      if (rowid != null) 'rowid': rowid,
    });
  }

  M3uIdentitiesCompanion copyWith({
    Value<int>? accountId,
    Value<int>? streamId,
    Value<String>? type,
    Value<String>? sourceKey,
    Value<String>? sourceUrl,
    Value<int>? rowid,
  }) {
    return M3uIdentitiesCompanion(
      accountId: accountId ?? this.accountId,
      streamId: streamId ?? this.streamId,
      type: type ?? this.type,
      sourceKey: sourceKey ?? this.sourceKey,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (streamId.present) {
      map['stream_id'] = Variable<int>(streamId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (sourceKey.present) {
      map['source_key'] = Variable<String>(sourceKey.value);
    }
    if (sourceUrl.present) {
      map['source_url'] = Variable<String>(sourceUrl.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('M3uIdentitiesCompanion(')
          ..write('accountId: $accountId, ')
          ..write('streamId: $streamId, ')
          ..write('type: $type, ')
          ..write('sourceKey: $sourceKey, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkEnrichmentTable extends WorkEnrichment
    with TableInfo<$WorkEnrichmentTable, WorkEnrichmentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkEnrichmentTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _workKeyMeta = const VerificationMeta(
    'workKey',
  );
  @override
  late final GeneratedColumn<String> workKey = GeneratedColumn<String>(
    'work_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originalTitleMeta = const VerificationMeta(
    'originalTitle',
  );
  @override
  late final GeneratedColumn<String> originalTitle = GeneratedColumn<String>(
    'original_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genreIdsMeta = const VerificationMeta(
    'genreIds',
  );
  @override
  late final GeneratedColumn<String> genreIds = GeneratedColumn<String>(
    'genre_ids',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _moodsMeta = const VerificationMeta('moods');
  @override
  late final GeneratedColumn<String> moods = GeneratedColumn<String>(
    'moods',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _themesMeta = const VerificationMeta('themes');
  @override
  late final GeneratedColumn<String> themes = GeneratedColumn<String>(
    'themes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _keywordsMeta = const VerificationMeta(
    'keywords',
  );
  @override
  late final GeneratedColumn<String> keywords = GeneratedColumn<String>(
    'keywords',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _directorMeta = const VerificationMeta(
    'director',
  );
  @override
  late final GeneratedColumn<String> director = GeneratedColumn<String>(
    'director',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _castNamesMeta = const VerificationMeta(
    'castNames',
  );
  @override
  late final GeneratedColumn<String> castNames = GeneratedColumn<String>(
    'cast_names',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _franchiseMeta = const VerificationMeta(
    'franchise',
  );
  @override
  late final GeneratedColumn<String> franchise = GeneratedColumn<String>(
    'franchise',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _franchiseOrderMeta = const VerificationMeta(
    'franchiseOrder',
  );
  @override
  late final GeneratedColumn<int> franchiseOrder = GeneratedColumn<int>(
    'franchise_order',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _warnViolenceMeta = const VerificationMeta(
    'warnViolence',
  );
  @override
  late final GeneratedColumn<int> warnViolence = GeneratedColumn<int>(
    'warn_violence',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _warnSexMeta = const VerificationMeta(
    'warnSex',
  );
  @override
  late final GeneratedColumn<int> warnSex = GeneratedColumn<int>(
    'warn_sex',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _warnLanguageMeta = const VerificationMeta(
    'warnLanguage',
  );
  @override
  late final GeneratedColumn<int> warnLanguage = GeneratedColumn<int>(
    'warn_language',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _warnFearMeta = const VerificationMeta(
    'warnFear',
  );
  @override
  late final GeneratedColumn<int> warnFear = GeneratedColumn<int>(
    'warn_fear',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ageRatingMeta = const VerificationMeta(
    'ageRating',
  );
  @override
  late final GeneratedColumn<String> ageRating = GeneratedColumn<String>(
    'age_rating',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _summaryLangMeta = const VerificationMeta(
    'summaryLang',
  );
  @override
  late final GeneratedColumn<String> summaryLang = GeneratedColumn<String>(
    'summary_lang',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
    'confidence',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ai'),
  );
  static const VerificationMeta _userEditedMeta = const VerificationMeta(
    'userEdited',
  );
  @override
  late final GeneratedColumn<bool> userEdited = GeneratedColumn<bool>(
    'user_edited',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("user_edited" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    workKey,
    type,
    title,
    originalTitle,
    year,
    genreIds,
    moods,
    themes,
    keywords,
    director,
    castNames,
    franchise,
    franchiseOrder,
    warnViolence,
    warnSex,
    warnLanguage,
    warnFear,
    ageRating,
    summary,
    summaryLang,
    confidence,
    source,
    userEdited,
    model,
    schemaVersion,
    deviceId,
    updatedAt,
    changedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'work_enrichment';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkEnrichmentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('work_key')) {
      context.handle(
        _workKeyMeta,
        workKey.isAcceptableOrUnknown(data['work_key']!, _workKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_workKeyMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('original_title')) {
      context.handle(
        _originalTitleMeta,
        originalTitle.isAcceptableOrUnknown(
          data['original_title']!,
          _originalTitleMeta,
        ),
      );
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    }
    if (data.containsKey('genre_ids')) {
      context.handle(
        _genreIdsMeta,
        genreIds.isAcceptableOrUnknown(data['genre_ids']!, _genreIdsMeta),
      );
    }
    if (data.containsKey('moods')) {
      context.handle(
        _moodsMeta,
        moods.isAcceptableOrUnknown(data['moods']!, _moodsMeta),
      );
    }
    if (data.containsKey('themes')) {
      context.handle(
        _themesMeta,
        themes.isAcceptableOrUnknown(data['themes']!, _themesMeta),
      );
    }
    if (data.containsKey('keywords')) {
      context.handle(
        _keywordsMeta,
        keywords.isAcceptableOrUnknown(data['keywords']!, _keywordsMeta),
      );
    }
    if (data.containsKey('director')) {
      context.handle(
        _directorMeta,
        director.isAcceptableOrUnknown(data['director']!, _directorMeta),
      );
    }
    if (data.containsKey('cast_names')) {
      context.handle(
        _castNamesMeta,
        castNames.isAcceptableOrUnknown(data['cast_names']!, _castNamesMeta),
      );
    }
    if (data.containsKey('franchise')) {
      context.handle(
        _franchiseMeta,
        franchise.isAcceptableOrUnknown(data['franchise']!, _franchiseMeta),
      );
    }
    if (data.containsKey('franchise_order')) {
      context.handle(
        _franchiseOrderMeta,
        franchiseOrder.isAcceptableOrUnknown(
          data['franchise_order']!,
          _franchiseOrderMeta,
        ),
      );
    }
    if (data.containsKey('warn_violence')) {
      context.handle(
        _warnViolenceMeta,
        warnViolence.isAcceptableOrUnknown(
          data['warn_violence']!,
          _warnViolenceMeta,
        ),
      );
    }
    if (data.containsKey('warn_sex')) {
      context.handle(
        _warnSexMeta,
        warnSex.isAcceptableOrUnknown(data['warn_sex']!, _warnSexMeta),
      );
    }
    if (data.containsKey('warn_language')) {
      context.handle(
        _warnLanguageMeta,
        warnLanguage.isAcceptableOrUnknown(
          data['warn_language']!,
          _warnLanguageMeta,
        ),
      );
    }
    if (data.containsKey('warn_fear')) {
      context.handle(
        _warnFearMeta,
        warnFear.isAcceptableOrUnknown(data['warn_fear']!, _warnFearMeta),
      );
    }
    if (data.containsKey('age_rating')) {
      context.handle(
        _ageRatingMeta,
        ageRating.isAcceptableOrUnknown(data['age_rating']!, _ageRatingMeta),
      );
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    }
    if (data.containsKey('summary_lang')) {
      context.handle(
        _summaryLangMeta,
        summaryLang.isAcceptableOrUnknown(
          data['summary_lang']!,
          _summaryLangMeta,
        ),
      );
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('user_edited')) {
      context.handle(
        _userEditedMeta,
        userEdited.isAcceptableOrUnknown(data['user_edited']!, _userEditedMeta),
      );
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {workKey};
  @override
  WorkEnrichmentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkEnrichmentData(
      workKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}work_key'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      originalTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_title'],
      ),
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      ),
      genreIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}genre_ids'],
      ),
      moods: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}moods'],
      ),
      themes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}themes'],
      ),
      keywords: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keywords'],
      ),
      director: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}director'],
      ),
      castNames: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cast_names'],
      ),
      franchise: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}franchise'],
      ),
      franchiseOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}franchise_order'],
      ),
      warnViolence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}warn_violence'],
      ),
      warnSex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}warn_sex'],
      ),
      warnLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}warn_language'],
      ),
      warnFear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}warn_fear'],
      ),
      ageRating: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}age_rating'],
      ),
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      ),
      summaryLang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary_lang'],
      ),
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      userEdited: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}user_edited'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      ),
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
    );
  }

  @override
  $WorkEnrichmentTable createAlias(String alias) {
    return $WorkEnrichmentTable(attachedDatabase, alias);
  }
}

class WorkEnrichmentData extends DataClass
    implements Insertable<WorkEnrichmentData> {
  final String workKey;
  final String type;
  final String title;
  final String? originalTitle;
  final int? year;

  /// Canonical genre ids (utils/genre_catalog.dart), comma-separated.
  final String? genreIds;
  final String? moods;
  final String? themes;
  final String? keywords;
  final String? director;
  final String? castNames;

  /// Series/saga the work belongs to and its watch order in it.
  final String? franchise;
  final int? franchiseOrder;

  /// 0 none … 3 strong.
  final int? warnViolence;
  final int? warnSex;
  final int? warnLanguage;
  final int? warnFear;
  final String? ageRating;

  /// One or two spoiler-free sentences in [summaryLang].
  final String? summary;
  final String? summaryLang;
  final double? confidence;

  /// 'ai' | 'user'. User edits always win when devices merge.
  final String source;
  final bool userEdited;

  /// e.g. 'claude:sonnet', 'gemini:gemini-3.8-flash'.
  final String? model;
  final int schemaVersion;
  final String? deviceId;

  /// When the knowledge was produced (AI answer or user edit). Travels
  /// with the row between devices unchanged.
  final DateTime updatedAt;

  /// Local write time in ms (this device's clock), the sync cursor: a
  /// peer is sent the rows changed since it last heard from us.
  final int changedAt;
  const WorkEnrichmentData({
    required this.workKey,
    required this.type,
    required this.title,
    this.originalTitle,
    this.year,
    this.genreIds,
    this.moods,
    this.themes,
    this.keywords,
    this.director,
    this.castNames,
    this.franchise,
    this.franchiseOrder,
    this.warnViolence,
    this.warnSex,
    this.warnLanguage,
    this.warnFear,
    this.ageRating,
    this.summary,
    this.summaryLang,
    this.confidence,
    required this.source,
    required this.userEdited,
    this.model,
    required this.schemaVersion,
    this.deviceId,
    required this.updatedAt,
    required this.changedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['work_key'] = Variable<String>(workKey);
    map['type'] = Variable<String>(type);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || originalTitle != null) {
      map['original_title'] = Variable<String>(originalTitle);
    }
    if (!nullToAbsent || year != null) {
      map['year'] = Variable<int>(year);
    }
    if (!nullToAbsent || genreIds != null) {
      map['genre_ids'] = Variable<String>(genreIds);
    }
    if (!nullToAbsent || moods != null) {
      map['moods'] = Variable<String>(moods);
    }
    if (!nullToAbsent || themes != null) {
      map['themes'] = Variable<String>(themes);
    }
    if (!nullToAbsent || keywords != null) {
      map['keywords'] = Variable<String>(keywords);
    }
    if (!nullToAbsent || director != null) {
      map['director'] = Variable<String>(director);
    }
    if (!nullToAbsent || castNames != null) {
      map['cast_names'] = Variable<String>(castNames);
    }
    if (!nullToAbsent || franchise != null) {
      map['franchise'] = Variable<String>(franchise);
    }
    if (!nullToAbsent || franchiseOrder != null) {
      map['franchise_order'] = Variable<int>(franchiseOrder);
    }
    if (!nullToAbsent || warnViolence != null) {
      map['warn_violence'] = Variable<int>(warnViolence);
    }
    if (!nullToAbsent || warnSex != null) {
      map['warn_sex'] = Variable<int>(warnSex);
    }
    if (!nullToAbsent || warnLanguage != null) {
      map['warn_language'] = Variable<int>(warnLanguage);
    }
    if (!nullToAbsent || warnFear != null) {
      map['warn_fear'] = Variable<int>(warnFear);
    }
    if (!nullToAbsent || ageRating != null) {
      map['age_rating'] = Variable<String>(ageRating);
    }
    if (!nullToAbsent || summary != null) {
      map['summary'] = Variable<String>(summary);
    }
    if (!nullToAbsent || summaryLang != null) {
      map['summary_lang'] = Variable<String>(summaryLang);
    }
    if (!nullToAbsent || confidence != null) {
      map['confidence'] = Variable<double>(confidence);
    }
    map['source'] = Variable<String>(source);
    map['user_edited'] = Variable<bool>(userEdited);
    if (!nullToAbsent || model != null) {
      map['model'] = Variable<String>(model);
    }
    map['schema_version'] = Variable<int>(schemaVersion);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['changed_at'] = Variable<int>(changedAt);
    return map;
  }

  WorkEnrichmentCompanion toCompanion(bool nullToAbsent) {
    return WorkEnrichmentCompanion(
      workKey: Value(workKey),
      type: Value(type),
      title: Value(title),
      originalTitle: originalTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(originalTitle),
      year: year == null && nullToAbsent ? const Value.absent() : Value(year),
      genreIds: genreIds == null && nullToAbsent
          ? const Value.absent()
          : Value(genreIds),
      moods: moods == null && nullToAbsent
          ? const Value.absent()
          : Value(moods),
      themes: themes == null && nullToAbsent
          ? const Value.absent()
          : Value(themes),
      keywords: keywords == null && nullToAbsent
          ? const Value.absent()
          : Value(keywords),
      director: director == null && nullToAbsent
          ? const Value.absent()
          : Value(director),
      castNames: castNames == null && nullToAbsent
          ? const Value.absent()
          : Value(castNames),
      franchise: franchise == null && nullToAbsent
          ? const Value.absent()
          : Value(franchise),
      franchiseOrder: franchiseOrder == null && nullToAbsent
          ? const Value.absent()
          : Value(franchiseOrder),
      warnViolence: warnViolence == null && nullToAbsent
          ? const Value.absent()
          : Value(warnViolence),
      warnSex: warnSex == null && nullToAbsent
          ? const Value.absent()
          : Value(warnSex),
      warnLanguage: warnLanguage == null && nullToAbsent
          ? const Value.absent()
          : Value(warnLanguage),
      warnFear: warnFear == null && nullToAbsent
          ? const Value.absent()
          : Value(warnFear),
      ageRating: ageRating == null && nullToAbsent
          ? const Value.absent()
          : Value(ageRating),
      summary: summary == null && nullToAbsent
          ? const Value.absent()
          : Value(summary),
      summaryLang: summaryLang == null && nullToAbsent
          ? const Value.absent()
          : Value(summaryLang),
      confidence: confidence == null && nullToAbsent
          ? const Value.absent()
          : Value(confidence),
      source: Value(source),
      userEdited: Value(userEdited),
      model: model == null && nullToAbsent
          ? const Value.absent()
          : Value(model),
      schemaVersion: Value(schemaVersion),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      updatedAt: Value(updatedAt),
      changedAt: Value(changedAt),
    );
  }

  factory WorkEnrichmentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkEnrichmentData(
      workKey: serializer.fromJson<String>(json['workKey']),
      type: serializer.fromJson<String>(json['type']),
      title: serializer.fromJson<String>(json['title']),
      originalTitle: serializer.fromJson<String?>(json['originalTitle']),
      year: serializer.fromJson<int?>(json['year']),
      genreIds: serializer.fromJson<String?>(json['genreIds']),
      moods: serializer.fromJson<String?>(json['moods']),
      themes: serializer.fromJson<String?>(json['themes']),
      keywords: serializer.fromJson<String?>(json['keywords']),
      director: serializer.fromJson<String?>(json['director']),
      castNames: serializer.fromJson<String?>(json['castNames']),
      franchise: serializer.fromJson<String?>(json['franchise']),
      franchiseOrder: serializer.fromJson<int?>(json['franchiseOrder']),
      warnViolence: serializer.fromJson<int?>(json['warnViolence']),
      warnSex: serializer.fromJson<int?>(json['warnSex']),
      warnLanguage: serializer.fromJson<int?>(json['warnLanguage']),
      warnFear: serializer.fromJson<int?>(json['warnFear']),
      ageRating: serializer.fromJson<String?>(json['ageRating']),
      summary: serializer.fromJson<String?>(json['summary']),
      summaryLang: serializer.fromJson<String?>(json['summaryLang']),
      confidence: serializer.fromJson<double?>(json['confidence']),
      source: serializer.fromJson<String>(json['source']),
      userEdited: serializer.fromJson<bool>(json['userEdited']),
      model: serializer.fromJson<String?>(json['model']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workKey': serializer.toJson<String>(workKey),
      'type': serializer.toJson<String>(type),
      'title': serializer.toJson<String>(title),
      'originalTitle': serializer.toJson<String?>(originalTitle),
      'year': serializer.toJson<int?>(year),
      'genreIds': serializer.toJson<String?>(genreIds),
      'moods': serializer.toJson<String?>(moods),
      'themes': serializer.toJson<String?>(themes),
      'keywords': serializer.toJson<String?>(keywords),
      'director': serializer.toJson<String?>(director),
      'castNames': serializer.toJson<String?>(castNames),
      'franchise': serializer.toJson<String?>(franchise),
      'franchiseOrder': serializer.toJson<int?>(franchiseOrder),
      'warnViolence': serializer.toJson<int?>(warnViolence),
      'warnSex': serializer.toJson<int?>(warnSex),
      'warnLanguage': serializer.toJson<int?>(warnLanguage),
      'warnFear': serializer.toJson<int?>(warnFear),
      'ageRating': serializer.toJson<String?>(ageRating),
      'summary': serializer.toJson<String?>(summary),
      'summaryLang': serializer.toJson<String?>(summaryLang),
      'confidence': serializer.toJson<double?>(confidence),
      'source': serializer.toJson<String>(source),
      'userEdited': serializer.toJson<bool>(userEdited),
      'model': serializer.toJson<String?>(model),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'deviceId': serializer.toJson<String?>(deviceId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'changedAt': serializer.toJson<int>(changedAt),
    };
  }

  WorkEnrichmentData copyWith({
    String? workKey,
    String? type,
    String? title,
    Value<String?> originalTitle = const Value.absent(),
    Value<int?> year = const Value.absent(),
    Value<String?> genreIds = const Value.absent(),
    Value<String?> moods = const Value.absent(),
    Value<String?> themes = const Value.absent(),
    Value<String?> keywords = const Value.absent(),
    Value<String?> director = const Value.absent(),
    Value<String?> castNames = const Value.absent(),
    Value<String?> franchise = const Value.absent(),
    Value<int?> franchiseOrder = const Value.absent(),
    Value<int?> warnViolence = const Value.absent(),
    Value<int?> warnSex = const Value.absent(),
    Value<int?> warnLanguage = const Value.absent(),
    Value<int?> warnFear = const Value.absent(),
    Value<String?> ageRating = const Value.absent(),
    Value<String?> summary = const Value.absent(),
    Value<String?> summaryLang = const Value.absent(),
    Value<double?> confidence = const Value.absent(),
    String? source,
    bool? userEdited,
    Value<String?> model = const Value.absent(),
    int? schemaVersion,
    Value<String?> deviceId = const Value.absent(),
    DateTime? updatedAt,
    int? changedAt,
  }) => WorkEnrichmentData(
    workKey: workKey ?? this.workKey,
    type: type ?? this.type,
    title: title ?? this.title,
    originalTitle: originalTitle.present
        ? originalTitle.value
        : this.originalTitle,
    year: year.present ? year.value : this.year,
    genreIds: genreIds.present ? genreIds.value : this.genreIds,
    moods: moods.present ? moods.value : this.moods,
    themes: themes.present ? themes.value : this.themes,
    keywords: keywords.present ? keywords.value : this.keywords,
    director: director.present ? director.value : this.director,
    castNames: castNames.present ? castNames.value : this.castNames,
    franchise: franchise.present ? franchise.value : this.franchise,
    franchiseOrder: franchiseOrder.present
        ? franchiseOrder.value
        : this.franchiseOrder,
    warnViolence: warnViolence.present ? warnViolence.value : this.warnViolence,
    warnSex: warnSex.present ? warnSex.value : this.warnSex,
    warnLanguage: warnLanguage.present ? warnLanguage.value : this.warnLanguage,
    warnFear: warnFear.present ? warnFear.value : this.warnFear,
    ageRating: ageRating.present ? ageRating.value : this.ageRating,
    summary: summary.present ? summary.value : this.summary,
    summaryLang: summaryLang.present ? summaryLang.value : this.summaryLang,
    confidence: confidence.present ? confidence.value : this.confidence,
    source: source ?? this.source,
    userEdited: userEdited ?? this.userEdited,
    model: model.present ? model.value : this.model,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    updatedAt: updatedAt ?? this.updatedAt,
    changedAt: changedAt ?? this.changedAt,
  );
  WorkEnrichmentData copyWithCompanion(WorkEnrichmentCompanion data) {
    return WorkEnrichmentData(
      workKey: data.workKey.present ? data.workKey.value : this.workKey,
      type: data.type.present ? data.type.value : this.type,
      title: data.title.present ? data.title.value : this.title,
      originalTitle: data.originalTitle.present
          ? data.originalTitle.value
          : this.originalTitle,
      year: data.year.present ? data.year.value : this.year,
      genreIds: data.genreIds.present ? data.genreIds.value : this.genreIds,
      moods: data.moods.present ? data.moods.value : this.moods,
      themes: data.themes.present ? data.themes.value : this.themes,
      keywords: data.keywords.present ? data.keywords.value : this.keywords,
      director: data.director.present ? data.director.value : this.director,
      castNames: data.castNames.present ? data.castNames.value : this.castNames,
      franchise: data.franchise.present ? data.franchise.value : this.franchise,
      franchiseOrder: data.franchiseOrder.present
          ? data.franchiseOrder.value
          : this.franchiseOrder,
      warnViolence: data.warnViolence.present
          ? data.warnViolence.value
          : this.warnViolence,
      warnSex: data.warnSex.present ? data.warnSex.value : this.warnSex,
      warnLanguage: data.warnLanguage.present
          ? data.warnLanguage.value
          : this.warnLanguage,
      warnFear: data.warnFear.present ? data.warnFear.value : this.warnFear,
      ageRating: data.ageRating.present ? data.ageRating.value : this.ageRating,
      summary: data.summary.present ? data.summary.value : this.summary,
      summaryLang: data.summaryLang.present
          ? data.summaryLang.value
          : this.summaryLang,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      source: data.source.present ? data.source.value : this.source,
      userEdited: data.userEdited.present
          ? data.userEdited.value
          : this.userEdited,
      model: data.model.present ? data.model.value : this.model,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkEnrichmentData(')
          ..write('workKey: $workKey, ')
          ..write('type: $type, ')
          ..write('title: $title, ')
          ..write('originalTitle: $originalTitle, ')
          ..write('year: $year, ')
          ..write('genreIds: $genreIds, ')
          ..write('moods: $moods, ')
          ..write('themes: $themes, ')
          ..write('keywords: $keywords, ')
          ..write('director: $director, ')
          ..write('castNames: $castNames, ')
          ..write('franchise: $franchise, ')
          ..write('franchiseOrder: $franchiseOrder, ')
          ..write('warnViolence: $warnViolence, ')
          ..write('warnSex: $warnSex, ')
          ..write('warnLanguage: $warnLanguage, ')
          ..write('warnFear: $warnFear, ')
          ..write('ageRating: $ageRating, ')
          ..write('summary: $summary, ')
          ..write('summaryLang: $summaryLang, ')
          ..write('confidence: $confidence, ')
          ..write('source: $source, ')
          ..write('userEdited: $userEdited, ')
          ..write('model: $model, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('deviceId: $deviceId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('changedAt: $changedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    workKey,
    type,
    title,
    originalTitle,
    year,
    genreIds,
    moods,
    themes,
    keywords,
    director,
    castNames,
    franchise,
    franchiseOrder,
    warnViolence,
    warnSex,
    warnLanguage,
    warnFear,
    ageRating,
    summary,
    summaryLang,
    confidence,
    source,
    userEdited,
    model,
    schemaVersion,
    deviceId,
    updatedAt,
    changedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkEnrichmentData &&
          other.workKey == this.workKey &&
          other.type == this.type &&
          other.title == this.title &&
          other.originalTitle == this.originalTitle &&
          other.year == this.year &&
          other.genreIds == this.genreIds &&
          other.moods == this.moods &&
          other.themes == this.themes &&
          other.keywords == this.keywords &&
          other.director == this.director &&
          other.castNames == this.castNames &&
          other.franchise == this.franchise &&
          other.franchiseOrder == this.franchiseOrder &&
          other.warnViolence == this.warnViolence &&
          other.warnSex == this.warnSex &&
          other.warnLanguage == this.warnLanguage &&
          other.warnFear == this.warnFear &&
          other.ageRating == this.ageRating &&
          other.summary == this.summary &&
          other.summaryLang == this.summaryLang &&
          other.confidence == this.confidence &&
          other.source == this.source &&
          other.userEdited == this.userEdited &&
          other.model == this.model &&
          other.schemaVersion == this.schemaVersion &&
          other.deviceId == this.deviceId &&
          other.updatedAt == this.updatedAt &&
          other.changedAt == this.changedAt);
}

class WorkEnrichmentCompanion extends UpdateCompanion<WorkEnrichmentData> {
  final Value<String> workKey;
  final Value<String> type;
  final Value<String> title;
  final Value<String?> originalTitle;
  final Value<int?> year;
  final Value<String?> genreIds;
  final Value<String?> moods;
  final Value<String?> themes;
  final Value<String?> keywords;
  final Value<String?> director;
  final Value<String?> castNames;
  final Value<String?> franchise;
  final Value<int?> franchiseOrder;
  final Value<int?> warnViolence;
  final Value<int?> warnSex;
  final Value<int?> warnLanguage;
  final Value<int?> warnFear;
  final Value<String?> ageRating;
  final Value<String?> summary;
  final Value<String?> summaryLang;
  final Value<double?> confidence;
  final Value<String> source;
  final Value<bool> userEdited;
  final Value<String?> model;
  final Value<int> schemaVersion;
  final Value<String?> deviceId;
  final Value<DateTime> updatedAt;
  final Value<int> changedAt;
  final Value<int> rowid;
  const WorkEnrichmentCompanion({
    this.workKey = const Value.absent(),
    this.type = const Value.absent(),
    this.title = const Value.absent(),
    this.originalTitle = const Value.absent(),
    this.year = const Value.absent(),
    this.genreIds = const Value.absent(),
    this.moods = const Value.absent(),
    this.themes = const Value.absent(),
    this.keywords = const Value.absent(),
    this.director = const Value.absent(),
    this.castNames = const Value.absent(),
    this.franchise = const Value.absent(),
    this.franchiseOrder = const Value.absent(),
    this.warnViolence = const Value.absent(),
    this.warnSex = const Value.absent(),
    this.warnLanguage = const Value.absent(),
    this.warnFear = const Value.absent(),
    this.ageRating = const Value.absent(),
    this.summary = const Value.absent(),
    this.summaryLang = const Value.absent(),
    this.confidence = const Value.absent(),
    this.source = const Value.absent(),
    this.userEdited = const Value.absent(),
    this.model = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkEnrichmentCompanion.insert({
    required String workKey,
    required String type,
    required String title,
    this.originalTitle = const Value.absent(),
    this.year = const Value.absent(),
    this.genreIds = const Value.absent(),
    this.moods = const Value.absent(),
    this.themes = const Value.absent(),
    this.keywords = const Value.absent(),
    this.director = const Value.absent(),
    this.castNames = const Value.absent(),
    this.franchise = const Value.absent(),
    this.franchiseOrder = const Value.absent(),
    this.warnViolence = const Value.absent(),
    this.warnSex = const Value.absent(),
    this.warnLanguage = const Value.absent(),
    this.warnFear = const Value.absent(),
    this.ageRating = const Value.absent(),
    this.summary = const Value.absent(),
    this.summaryLang = const Value.absent(),
    this.confidence = const Value.absent(),
    this.source = const Value.absent(),
    this.userEdited = const Value.absent(),
    this.model = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : workKey = Value(workKey),
       type = Value(type),
       title = Value(title);
  static Insertable<WorkEnrichmentData> custom({
    Expression<String>? workKey,
    Expression<String>? type,
    Expression<String>? title,
    Expression<String>? originalTitle,
    Expression<int>? year,
    Expression<String>? genreIds,
    Expression<String>? moods,
    Expression<String>? themes,
    Expression<String>? keywords,
    Expression<String>? director,
    Expression<String>? castNames,
    Expression<String>? franchise,
    Expression<int>? franchiseOrder,
    Expression<int>? warnViolence,
    Expression<int>? warnSex,
    Expression<int>? warnLanguage,
    Expression<int>? warnFear,
    Expression<String>? ageRating,
    Expression<String>? summary,
    Expression<String>? summaryLang,
    Expression<double>? confidence,
    Expression<String>? source,
    Expression<bool>? userEdited,
    Expression<String>? model,
    Expression<int>? schemaVersion,
    Expression<String>? deviceId,
    Expression<DateTime>? updatedAt,
    Expression<int>? changedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (workKey != null) 'work_key': workKey,
      if (type != null) 'type': type,
      if (title != null) 'title': title,
      if (originalTitle != null) 'original_title': originalTitle,
      if (year != null) 'year': year,
      if (genreIds != null) 'genre_ids': genreIds,
      if (moods != null) 'moods': moods,
      if (themes != null) 'themes': themes,
      if (keywords != null) 'keywords': keywords,
      if (director != null) 'director': director,
      if (castNames != null) 'cast_names': castNames,
      if (franchise != null) 'franchise': franchise,
      if (franchiseOrder != null) 'franchise_order': franchiseOrder,
      if (warnViolence != null) 'warn_violence': warnViolence,
      if (warnSex != null) 'warn_sex': warnSex,
      if (warnLanguage != null) 'warn_language': warnLanguage,
      if (warnFear != null) 'warn_fear': warnFear,
      if (ageRating != null) 'age_rating': ageRating,
      if (summary != null) 'summary': summary,
      if (summaryLang != null) 'summary_lang': summaryLang,
      if (confidence != null) 'confidence': confidence,
      if (source != null) 'source': source,
      if (userEdited != null) 'user_edited': userEdited,
      if (model != null) 'model': model,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (deviceId != null) 'device_id': deviceId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (changedAt != null) 'changed_at': changedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkEnrichmentCompanion copyWith({
    Value<String>? workKey,
    Value<String>? type,
    Value<String>? title,
    Value<String?>? originalTitle,
    Value<int?>? year,
    Value<String?>? genreIds,
    Value<String?>? moods,
    Value<String?>? themes,
    Value<String?>? keywords,
    Value<String?>? director,
    Value<String?>? castNames,
    Value<String?>? franchise,
    Value<int?>? franchiseOrder,
    Value<int?>? warnViolence,
    Value<int?>? warnSex,
    Value<int?>? warnLanguage,
    Value<int?>? warnFear,
    Value<String?>? ageRating,
    Value<String?>? summary,
    Value<String?>? summaryLang,
    Value<double?>? confidence,
    Value<String>? source,
    Value<bool>? userEdited,
    Value<String?>? model,
    Value<int>? schemaVersion,
    Value<String?>? deviceId,
    Value<DateTime>? updatedAt,
    Value<int>? changedAt,
    Value<int>? rowid,
  }) {
    return WorkEnrichmentCompanion(
      workKey: workKey ?? this.workKey,
      type: type ?? this.type,
      title: title ?? this.title,
      originalTitle: originalTitle ?? this.originalTitle,
      year: year ?? this.year,
      genreIds: genreIds ?? this.genreIds,
      moods: moods ?? this.moods,
      themes: themes ?? this.themes,
      keywords: keywords ?? this.keywords,
      director: director ?? this.director,
      castNames: castNames ?? this.castNames,
      franchise: franchise ?? this.franchise,
      franchiseOrder: franchiseOrder ?? this.franchiseOrder,
      warnViolence: warnViolence ?? this.warnViolence,
      warnSex: warnSex ?? this.warnSex,
      warnLanguage: warnLanguage ?? this.warnLanguage,
      warnFear: warnFear ?? this.warnFear,
      ageRating: ageRating ?? this.ageRating,
      summary: summary ?? this.summary,
      summaryLang: summaryLang ?? this.summaryLang,
      confidence: confidence ?? this.confidence,
      source: source ?? this.source,
      userEdited: userEdited ?? this.userEdited,
      model: model ?? this.model,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      deviceId: deviceId ?? this.deviceId,
      updatedAt: updatedAt ?? this.updatedAt,
      changedAt: changedAt ?? this.changedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (workKey.present) {
      map['work_key'] = Variable<String>(workKey.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (originalTitle.present) {
      map['original_title'] = Variable<String>(originalTitle.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (genreIds.present) {
      map['genre_ids'] = Variable<String>(genreIds.value);
    }
    if (moods.present) {
      map['moods'] = Variable<String>(moods.value);
    }
    if (themes.present) {
      map['themes'] = Variable<String>(themes.value);
    }
    if (keywords.present) {
      map['keywords'] = Variable<String>(keywords.value);
    }
    if (director.present) {
      map['director'] = Variable<String>(director.value);
    }
    if (castNames.present) {
      map['cast_names'] = Variable<String>(castNames.value);
    }
    if (franchise.present) {
      map['franchise'] = Variable<String>(franchise.value);
    }
    if (franchiseOrder.present) {
      map['franchise_order'] = Variable<int>(franchiseOrder.value);
    }
    if (warnViolence.present) {
      map['warn_violence'] = Variable<int>(warnViolence.value);
    }
    if (warnSex.present) {
      map['warn_sex'] = Variable<int>(warnSex.value);
    }
    if (warnLanguage.present) {
      map['warn_language'] = Variable<int>(warnLanguage.value);
    }
    if (warnFear.present) {
      map['warn_fear'] = Variable<int>(warnFear.value);
    }
    if (ageRating.present) {
      map['age_rating'] = Variable<String>(ageRating.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (summaryLang.present) {
      map['summary_lang'] = Variable<String>(summaryLang.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (userEdited.present) {
      map['user_edited'] = Variable<bool>(userEdited.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkEnrichmentCompanion(')
          ..write('workKey: $workKey, ')
          ..write('type: $type, ')
          ..write('title: $title, ')
          ..write('originalTitle: $originalTitle, ')
          ..write('year: $year, ')
          ..write('genreIds: $genreIds, ')
          ..write('moods: $moods, ')
          ..write('themes: $themes, ')
          ..write('keywords: $keywords, ')
          ..write('director: $director, ')
          ..write('castNames: $castNames, ')
          ..write('franchise: $franchise, ')
          ..write('franchiseOrder: $franchiseOrder, ')
          ..write('warnViolence: $warnViolence, ')
          ..write('warnSex: $warnSex, ')
          ..write('warnLanguage: $warnLanguage, ')
          ..write('warnFear: $warnFear, ')
          ..write('ageRating: $ageRating, ')
          ..write('summary: $summary, ')
          ..write('summaryLang: $summaryLang, ')
          ..write('confidence: $confidence, ')
          ..write('source: $source, ')
          ..write('userEdited: $userEdited, ')
          ..write('model: $model, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('deviceId: $deviceId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('changedAt: $changedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkSimilarTable extends WorkSimilar
    with TableInfo<$WorkSimilarTable, WorkSimilarData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkSimilarTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _workKeyMeta = const VerificationMeta(
    'workKey',
  );
  @override
  late final GeneratedColumn<String> workKey = GeneratedColumn<String>(
    'work_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _similarKeyMeta = const VerificationMeta(
    'similarKey',
  );
  @override
  late final GeneratedColumn<String> similarKey = GeneratedColumn<String>(
    'similar_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<double> score = GeneratedColumn<double>(
    'score',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rankMeta = const VerificationMeta('rank');
  @override
  late final GeneratedColumn<int> rank = GeneratedColumn<int>(
    'rank',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _basisMeta = const VerificationMeta('basis');
  @override
  late final GeneratedColumn<String> basis = GeneratedColumn<String>(
    'basis',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceStampMeta = const VerificationMeta(
    'sourceStamp',
  );
  @override
  late final GeneratedColumn<int> sourceStamp = GeneratedColumn<int>(
    'source_stamp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _computedAtMeta = const VerificationMeta(
    'computedAt',
  );
  @override
  late final GeneratedColumn<int> computedAt = GeneratedColumn<int>(
    'computed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    workKey,
    similarKey,
    score,
    rank,
    basis,
    sourceStamp,
    computedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'work_similar';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkSimilarData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('work_key')) {
      context.handle(
        _workKeyMeta,
        workKey.isAcceptableOrUnknown(data['work_key']!, _workKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_workKeyMeta);
    }
    if (data.containsKey('similar_key')) {
      context.handle(
        _similarKeyMeta,
        similarKey.isAcceptableOrUnknown(data['similar_key']!, _similarKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_similarKeyMeta);
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreMeta);
    }
    if (data.containsKey('rank')) {
      context.handle(
        _rankMeta,
        rank.isAcceptableOrUnknown(data['rank']!, _rankMeta),
      );
    } else if (isInserting) {
      context.missing(_rankMeta);
    }
    if (data.containsKey('basis')) {
      context.handle(
        _basisMeta,
        basis.isAcceptableOrUnknown(data['basis']!, _basisMeta),
      );
    }
    if (data.containsKey('source_stamp')) {
      context.handle(
        _sourceStampMeta,
        sourceStamp.isAcceptableOrUnknown(
          data['source_stamp']!,
          _sourceStampMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceStampMeta);
    }
    if (data.containsKey('computed_at')) {
      context.handle(
        _computedAtMeta,
        computedAt.isAcceptableOrUnknown(data['computed_at']!, _computedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_computedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {workKey, similarKey};
  @override
  WorkSimilarData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkSimilarData(
      workKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}work_key'],
      )!,
      similarKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}similar_key'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}score'],
      )!,
      rank: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rank'],
      )!,
      basis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}basis'],
      ),
      sourceStamp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_stamp'],
      )!,
      computedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}computed_at'],
      )!,
    );
  }

  @override
  $WorkSimilarTable createAlias(String alias) {
    return $WorkSimilarTable(attachedDatabase, alias);
  }
}

class WorkSimilarData extends DataClass implements Insertable<WorkSimilarData> {
  final String workKey;
  final String similarKey;
  final double score;
  final int rank;

  /// Why they match: comma-separated axes ("franchise,director,genre").
  final String? basis;
  final int sourceStamp;
  final int computedAt;
  const WorkSimilarData({
    required this.workKey,
    required this.similarKey,
    required this.score,
    required this.rank,
    this.basis,
    required this.sourceStamp,
    required this.computedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['work_key'] = Variable<String>(workKey);
    map['similar_key'] = Variable<String>(similarKey);
    map['score'] = Variable<double>(score);
    map['rank'] = Variable<int>(rank);
    if (!nullToAbsent || basis != null) {
      map['basis'] = Variable<String>(basis);
    }
    map['source_stamp'] = Variable<int>(sourceStamp);
    map['computed_at'] = Variable<int>(computedAt);
    return map;
  }

  WorkSimilarCompanion toCompanion(bool nullToAbsent) {
    return WorkSimilarCompanion(
      workKey: Value(workKey),
      similarKey: Value(similarKey),
      score: Value(score),
      rank: Value(rank),
      basis: basis == null && nullToAbsent
          ? const Value.absent()
          : Value(basis),
      sourceStamp: Value(sourceStamp),
      computedAt: Value(computedAt),
    );
  }

  factory WorkSimilarData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkSimilarData(
      workKey: serializer.fromJson<String>(json['workKey']),
      similarKey: serializer.fromJson<String>(json['similarKey']),
      score: serializer.fromJson<double>(json['score']),
      rank: serializer.fromJson<int>(json['rank']),
      basis: serializer.fromJson<String?>(json['basis']),
      sourceStamp: serializer.fromJson<int>(json['sourceStamp']),
      computedAt: serializer.fromJson<int>(json['computedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workKey': serializer.toJson<String>(workKey),
      'similarKey': serializer.toJson<String>(similarKey),
      'score': serializer.toJson<double>(score),
      'rank': serializer.toJson<int>(rank),
      'basis': serializer.toJson<String?>(basis),
      'sourceStamp': serializer.toJson<int>(sourceStamp),
      'computedAt': serializer.toJson<int>(computedAt),
    };
  }

  WorkSimilarData copyWith({
    String? workKey,
    String? similarKey,
    double? score,
    int? rank,
    Value<String?> basis = const Value.absent(),
    int? sourceStamp,
    int? computedAt,
  }) => WorkSimilarData(
    workKey: workKey ?? this.workKey,
    similarKey: similarKey ?? this.similarKey,
    score: score ?? this.score,
    rank: rank ?? this.rank,
    basis: basis.present ? basis.value : this.basis,
    sourceStamp: sourceStamp ?? this.sourceStamp,
    computedAt: computedAt ?? this.computedAt,
  );
  WorkSimilarData copyWithCompanion(WorkSimilarCompanion data) {
    return WorkSimilarData(
      workKey: data.workKey.present ? data.workKey.value : this.workKey,
      similarKey: data.similarKey.present
          ? data.similarKey.value
          : this.similarKey,
      score: data.score.present ? data.score.value : this.score,
      rank: data.rank.present ? data.rank.value : this.rank,
      basis: data.basis.present ? data.basis.value : this.basis,
      sourceStamp: data.sourceStamp.present
          ? data.sourceStamp.value
          : this.sourceStamp,
      computedAt: data.computedAt.present
          ? data.computedAt.value
          : this.computedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkSimilarData(')
          ..write('workKey: $workKey, ')
          ..write('similarKey: $similarKey, ')
          ..write('score: $score, ')
          ..write('rank: $rank, ')
          ..write('basis: $basis, ')
          ..write('sourceStamp: $sourceStamp, ')
          ..write('computedAt: $computedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    workKey,
    similarKey,
    score,
    rank,
    basis,
    sourceStamp,
    computedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkSimilarData &&
          other.workKey == this.workKey &&
          other.similarKey == this.similarKey &&
          other.score == this.score &&
          other.rank == this.rank &&
          other.basis == this.basis &&
          other.sourceStamp == this.sourceStamp &&
          other.computedAt == this.computedAt);
}

class WorkSimilarCompanion extends UpdateCompanion<WorkSimilarData> {
  final Value<String> workKey;
  final Value<String> similarKey;
  final Value<double> score;
  final Value<int> rank;
  final Value<String?> basis;
  final Value<int> sourceStamp;
  final Value<int> computedAt;
  final Value<int> rowid;
  const WorkSimilarCompanion({
    this.workKey = const Value.absent(),
    this.similarKey = const Value.absent(),
    this.score = const Value.absent(),
    this.rank = const Value.absent(),
    this.basis = const Value.absent(),
    this.sourceStamp = const Value.absent(),
    this.computedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkSimilarCompanion.insert({
    required String workKey,
    required String similarKey,
    required double score,
    required int rank,
    this.basis = const Value.absent(),
    required int sourceStamp,
    required int computedAt,
    this.rowid = const Value.absent(),
  }) : workKey = Value(workKey),
       similarKey = Value(similarKey),
       score = Value(score),
       rank = Value(rank),
       sourceStamp = Value(sourceStamp),
       computedAt = Value(computedAt);
  static Insertable<WorkSimilarData> custom({
    Expression<String>? workKey,
    Expression<String>? similarKey,
    Expression<double>? score,
    Expression<int>? rank,
    Expression<String>? basis,
    Expression<int>? sourceStamp,
    Expression<int>? computedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (workKey != null) 'work_key': workKey,
      if (similarKey != null) 'similar_key': similarKey,
      if (score != null) 'score': score,
      if (rank != null) 'rank': rank,
      if (basis != null) 'basis': basis,
      if (sourceStamp != null) 'source_stamp': sourceStamp,
      if (computedAt != null) 'computed_at': computedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkSimilarCompanion copyWith({
    Value<String>? workKey,
    Value<String>? similarKey,
    Value<double>? score,
    Value<int>? rank,
    Value<String?>? basis,
    Value<int>? sourceStamp,
    Value<int>? computedAt,
    Value<int>? rowid,
  }) {
    return WorkSimilarCompanion(
      workKey: workKey ?? this.workKey,
      similarKey: similarKey ?? this.similarKey,
      score: score ?? this.score,
      rank: rank ?? this.rank,
      basis: basis ?? this.basis,
      sourceStamp: sourceStamp ?? this.sourceStamp,
      computedAt: computedAt ?? this.computedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (workKey.present) {
      map['work_key'] = Variable<String>(workKey.value);
    }
    if (similarKey.present) {
      map['similar_key'] = Variable<String>(similarKey.value);
    }
    if (score.present) {
      map['score'] = Variable<double>(score.value);
    }
    if (rank.present) {
      map['rank'] = Variable<int>(rank.value);
    }
    if (basis.present) {
      map['basis'] = Variable<String>(basis.value);
    }
    if (sourceStamp.present) {
      map['source_stamp'] = Variable<int>(sourceStamp.value);
    }
    if (computedAt.present) {
      map['computed_at'] = Variable<int>(computedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkSimilarCompanion(')
          ..write('workKey: $workKey, ')
          ..write('similarKey: $similarKey, ')
          ..write('score: $score, ')
          ..write('rank: $rank, ')
          ..write('basis: $basis, ')
          ..write('sourceStamp: $sourceStamp, ')
          ..write('computedAt: $computedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AiListsTable extends AiLists with TableInfo<$AiListsTable, AiList> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AiListsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _promptMeta = const VerificationMeta('prompt');
  @override
  late final GeneratedColumn<String> prompt = GeneratedColumn<String>(
    'prompt',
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
    requiredDuringInsert: false,
    defaultValue: const Constant('mixed'),
  );
  static const VerificationMeta _pinnedMeta = const VerificationMeta('pinned');
  @override
  late final GeneratedColumn<bool> pinned = GeneratedColumn<bool>(
    'pinned',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pinned" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    prompt,
    kind,
    pinned,
    deleted,
    model,
    deviceId,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ai_lists';
  @override
  VerificationContext validateIntegrity(
    Insertable<AiList> instance, {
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
    if (data.containsKey('prompt')) {
      context.handle(
        _promptMeta,
        prompt.isAcceptableOrUnknown(data['prompt']!, _promptMeta),
      );
    } else if (isInserting) {
      context.missing(_promptMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('pinned')) {
      context.handle(
        _pinnedMeta,
        pinned.isAcceptableOrUnknown(data['pinned']!, _pinnedMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AiList map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AiList(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      prompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      pinned: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pinned'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AiListsTable createAlias(String alias) {
    return $AiListsTable(attachedDatabase, alias);
  }
}

class AiList extends DataClass implements Insertable<AiList> {
  final String id;
  final String title;
  final String prompt;

  /// 'movie' | 'series' | 'mixed'.
  final String kind;
  final bool pinned;
  final bool deleted;
  final String? model;
  final String? deviceId;
  final DateTime createdAt;
  final DateTime updatedAt;
  const AiList({
    required this.id,
    required this.title,
    required this.prompt,
    required this.kind,
    required this.pinned,
    required this.deleted,
    this.model,
    this.deviceId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['prompt'] = Variable<String>(prompt);
    map['kind'] = Variable<String>(kind);
    map['pinned'] = Variable<bool>(pinned);
    map['deleted'] = Variable<bool>(deleted);
    if (!nullToAbsent || model != null) {
      map['model'] = Variable<String>(model);
    }
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AiListsCompanion toCompanion(bool nullToAbsent) {
    return AiListsCompanion(
      id: Value(id),
      title: Value(title),
      prompt: Value(prompt),
      kind: Value(kind),
      pinned: Value(pinned),
      deleted: Value(deleted),
      model: model == null && nullToAbsent
          ? const Value.absent()
          : Value(model),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory AiList.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AiList(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      prompt: serializer.fromJson<String>(json['prompt']),
      kind: serializer.fromJson<String>(json['kind']),
      pinned: serializer.fromJson<bool>(json['pinned']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      model: serializer.fromJson<String?>(json['model']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'prompt': serializer.toJson<String>(prompt),
      'kind': serializer.toJson<String>(kind),
      'pinned': serializer.toJson<bool>(pinned),
      'deleted': serializer.toJson<bool>(deleted),
      'model': serializer.toJson<String?>(model),
      'deviceId': serializer.toJson<String?>(deviceId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AiList copyWith({
    String? id,
    String? title,
    String? prompt,
    String? kind,
    bool? pinned,
    bool? deleted,
    Value<String?> model = const Value.absent(),
    Value<String?> deviceId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => AiList(
    id: id ?? this.id,
    title: title ?? this.title,
    prompt: prompt ?? this.prompt,
    kind: kind ?? this.kind,
    pinned: pinned ?? this.pinned,
    deleted: deleted ?? this.deleted,
    model: model.present ? model.value : this.model,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AiList copyWithCompanion(AiListsCompanion data) {
    return AiList(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      prompt: data.prompt.present ? data.prompt.value : this.prompt,
      kind: data.kind.present ? data.kind.value : this.kind,
      pinned: data.pinned.present ? data.pinned.value : this.pinned,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      model: data.model.present ? data.model.value : this.model,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AiList(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('prompt: $prompt, ')
          ..write('kind: $kind, ')
          ..write('pinned: $pinned, ')
          ..write('deleted: $deleted, ')
          ..write('model: $model, ')
          ..write('deviceId: $deviceId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    prompt,
    kind,
    pinned,
    deleted,
    model,
    deviceId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AiList &&
          other.id == this.id &&
          other.title == this.title &&
          other.prompt == this.prompt &&
          other.kind == this.kind &&
          other.pinned == this.pinned &&
          other.deleted == this.deleted &&
          other.model == this.model &&
          other.deviceId == this.deviceId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AiListsCompanion extends UpdateCompanion<AiList> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> prompt;
  final Value<String> kind;
  final Value<bool> pinned;
  final Value<bool> deleted;
  final Value<String?> model;
  final Value<String?> deviceId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AiListsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.prompt = const Value.absent(),
    this.kind = const Value.absent(),
    this.pinned = const Value.absent(),
    this.deleted = const Value.absent(),
    this.model = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AiListsCompanion.insert({
    required String id,
    required String title,
    required String prompt,
    this.kind = const Value.absent(),
    this.pinned = const Value.absent(),
    this.deleted = const Value.absent(),
    this.model = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       prompt = Value(prompt);
  static Insertable<AiList> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? prompt,
    Expression<String>? kind,
    Expression<bool>? pinned,
    Expression<bool>? deleted,
    Expression<String>? model,
    Expression<String>? deviceId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (prompt != null) 'prompt': prompt,
      if (kind != null) 'kind': kind,
      if (pinned != null) 'pinned': pinned,
      if (deleted != null) 'deleted': deleted,
      if (model != null) 'model': model,
      if (deviceId != null) 'device_id': deviceId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AiListsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? prompt,
    Value<String>? kind,
    Value<bool>? pinned,
    Value<bool>? deleted,
    Value<String?>? model,
    Value<String?>? deviceId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AiListsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      prompt: prompt ?? this.prompt,
      kind: kind ?? this.kind,
      pinned: pinned ?? this.pinned,
      deleted: deleted ?? this.deleted,
      model: model ?? this.model,
      deviceId: deviceId ?? this.deviceId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (prompt.present) {
      map['prompt'] = Variable<String>(prompt.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (pinned.present) {
      map['pinned'] = Variable<bool>(pinned.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AiListsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('prompt: $prompt, ')
          ..write('kind: $kind, ')
          ..write('pinned: $pinned, ')
          ..write('deleted: $deleted, ')
          ..write('model: $model, ')
          ..write('deviceId: $deviceId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AiListItemsTable extends AiListItems
    with TableInfo<$AiListItemsTable, AiListItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AiListItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _listIdMeta = const VerificationMeta('listId');
  @override
  late final GeneratedColumn<String> listId = GeneratedColumn<String>(
    'list_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workKeyMeta = const VerificationMeta(
    'workKey',
  );
  @override
  late final GeneratedColumn<String> workKey = GeneratedColumn<String>(
    'work_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [listId, workKey, position, reason];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ai_list_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<AiListItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('list_id')) {
      context.handle(
        _listIdMeta,
        listId.isAcceptableOrUnknown(data['list_id']!, _listIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listIdMeta);
    }
    if (data.containsKey('work_key')) {
      context.handle(
        _workKeyMeta,
        workKey.isAcceptableOrUnknown(data['work_key']!, _workKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_workKeyMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {listId, workKey};
  @override
  AiListItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AiListItem(
      listId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}list_id'],
      )!,
      workKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}work_key'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
    );
  }

  @override
  $AiListItemsTable createAlias(String alias) {
    return $AiListItemsTable(attachedDatabase, alias);
  }
}

class AiListItem extends DataClass implements Insertable<AiListItem> {
  final String listId;
  final String workKey;
  final int position;

  /// One short line on why it is in the list, in the app language.
  final String? reason;
  const AiListItem({
    required this.listId,
    required this.workKey,
    required this.position,
    this.reason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['list_id'] = Variable<String>(listId);
    map['work_key'] = Variable<String>(workKey);
    map['position'] = Variable<int>(position);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    return map;
  }

  AiListItemsCompanion toCompanion(bool nullToAbsent) {
    return AiListItemsCompanion(
      listId: Value(listId),
      workKey: Value(workKey),
      position: Value(position),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
    );
  }

  factory AiListItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AiListItem(
      listId: serializer.fromJson<String>(json['listId']),
      workKey: serializer.fromJson<String>(json['workKey']),
      position: serializer.fromJson<int>(json['position']),
      reason: serializer.fromJson<String?>(json['reason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'listId': serializer.toJson<String>(listId),
      'workKey': serializer.toJson<String>(workKey),
      'position': serializer.toJson<int>(position),
      'reason': serializer.toJson<String?>(reason),
    };
  }

  AiListItem copyWith({
    String? listId,
    String? workKey,
    int? position,
    Value<String?> reason = const Value.absent(),
  }) => AiListItem(
    listId: listId ?? this.listId,
    workKey: workKey ?? this.workKey,
    position: position ?? this.position,
    reason: reason.present ? reason.value : this.reason,
  );
  AiListItem copyWithCompanion(AiListItemsCompanion data) {
    return AiListItem(
      listId: data.listId.present ? data.listId.value : this.listId,
      workKey: data.workKey.present ? data.workKey.value : this.workKey,
      position: data.position.present ? data.position.value : this.position,
      reason: data.reason.present ? data.reason.value : this.reason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AiListItem(')
          ..write('listId: $listId, ')
          ..write('workKey: $workKey, ')
          ..write('position: $position, ')
          ..write('reason: $reason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(listId, workKey, position, reason);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AiListItem &&
          other.listId == this.listId &&
          other.workKey == this.workKey &&
          other.position == this.position &&
          other.reason == this.reason);
}

class AiListItemsCompanion extends UpdateCompanion<AiListItem> {
  final Value<String> listId;
  final Value<String> workKey;
  final Value<int> position;
  final Value<String?> reason;
  final Value<int> rowid;
  const AiListItemsCompanion({
    this.listId = const Value.absent(),
    this.workKey = const Value.absent(),
    this.position = const Value.absent(),
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AiListItemsCompanion.insert({
    required String listId,
    required String workKey,
    required int position,
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : listId = Value(listId),
       workKey = Value(workKey),
       position = Value(position);
  static Insertable<AiListItem> custom({
    Expression<String>? listId,
    Expression<String>? workKey,
    Expression<int>? position,
    Expression<String>? reason,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (listId != null) 'list_id': listId,
      if (workKey != null) 'work_key': workKey,
      if (position != null) 'position': position,
      if (reason != null) 'reason': reason,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AiListItemsCompanion copyWith({
    Value<String>? listId,
    Value<String>? workKey,
    Value<int>? position,
    Value<String?>? reason,
    Value<int>? rowid,
  }) {
    return AiListItemsCompanion(
      listId: listId ?? this.listId,
      workKey: workKey ?? this.workKey,
      position: position ?? this.position,
      reason: reason ?? this.reason,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (listId.present) {
      map['list_id'] = Variable<String>(listId.value);
    }
    if (workKey.present) {
      map['work_key'] = Variable<String>(workKey.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AiListItemsCompanion(')
          ..write('listId: $listId, ')
          ..write('workKey: $workKey, ')
          ..write('position: $position, ')
          ..write('reason: $reason, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AccountsTable accounts = $AccountsTable(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $ChannelsTable channels = $ChannelsTable(this);
  late final $ProgramsTable programs = $ProgramsTable(this);
  late final $PlaybackProgressTable playbackProgress = $PlaybackProgressTable(
    this,
  );
  late final $FavoritesTable favorites = $FavoritesTable(this);
  late final $WatchlistTable watchlist = $WatchlistTable(this);
  late final $SeriesTrackingTable seriesTracking = $SeriesTrackingTable(this);
  late final $IntroMarkersTable introMarkers = $IntroMarkersTable(this);
  late final $PlotAiCacheTable plotAiCache = $PlotAiCacheTable(this);
  late final $PersonalizedPicksCacheTable personalizedPicksCache =
      $PersonalizedPicksCacheTable(this);
  late final $AiCallLogsTable aiCallLogs = $AiCallLogsTable(this);
  late final $AiFeedbackTable aiFeedback = $AiFeedbackTable(this);
  late final $SearchHistoryTable searchHistory = $SearchHistoryTable(this);
  late final $AiSimilarCacheTable aiSimilarCache = $AiSimilarCacheTable(this);
  late final $ContentEnrichmentTable contentEnrichment =
      $ContentEnrichmentTable(this);
  late final $ContentEmbeddingsTable contentEmbeddings =
      $ContentEmbeddingsTable(this);
  late final $SyncTombstonesTable syncTombstones = $SyncTombstonesTable(this);
  late final $CategoryPrefsTable categoryPrefs = $CategoryPrefsTable(this);
  late final $BackupRestoreJournalTable backupRestoreJournal =
      $BackupRestoreJournalTable(this);
  late final $M3uIdentitiesTable m3uIdentities = $M3uIdentitiesTable(this);
  late final $WorkEnrichmentTable workEnrichment = $WorkEnrichmentTable(this);
  late final $WorkSimilarTable workSimilar = $WorkSimilarTable(this);
  late final $AiListsTable aiLists = $AiListsTable(this);
  late final $AiListItemsTable aiListItems = $AiListItemsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    accounts,
    profiles,
    categories,
    channels,
    programs,
    playbackProgress,
    favorites,
    watchlist,
    seriesTracking,
    introMarkers,
    plotAiCache,
    personalizedPicksCache,
    aiCallLogs,
    aiFeedback,
    searchHistory,
    aiSimilarCache,
    contentEnrichment,
    contentEmbeddings,
    syncTombstones,
    categoryPrefs,
    backupRestoreJournal,
    m3uIdentities,
    workEnrichment,
    workSimilar,
    aiLists,
    aiListItems,
  ];
}

typedef $$AccountsTableCreateCompanionBuilder =
    AccountsCompanion Function({
      Value<int> id,
      required String name,
      required String type,
      required String url,
      Value<String?> username,
      Value<String?> password,
      Value<bool> isActive,
      Value<DateTime> createdAt,
    });
typedef $$AccountsTableUpdateCompanionBuilder =
    AccountsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> type,
      Value<String> url,
      Value<String?> username,
      Value<String?> password,
      Value<bool> isActive,
      Value<DateTime> createdAt,
    });

class $$AccountsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableAnnotationComposer({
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

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get password =>
      $composableBuilder(column: $table.password, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountsTable,
          Account,
          $$AccountsTableFilterComposer,
          $$AccountsTableOrderingComposer,
          $$AccountsTableAnnotationComposer,
          $$AccountsTableCreateCompanionBuilder,
          $$AccountsTableUpdateCompanionBuilder,
          (Account, BaseReferences<_$AppDatabase, $AccountsTable, Account>),
          Account,
          PrefetchHooks Function()
        > {
  $$AccountsTableTableManager(_$AppDatabase db, $AccountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<String?> password = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AccountsCompanion(
                id: id,
                name: name,
                type: type,
                url: url,
                username: username,
                password: password,
                isActive: isActive,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String type,
                required String url,
                Value<String?> username = const Value.absent(),
                Value<String?> password = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AccountsCompanion.insert(
                id: id,
                name: name,
                type: type,
                url: url,
                username: username,
                password: password,
                isActive: isActive,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountsTable,
      Account,
      $$AccountsTableFilterComposer,
      $$AccountsTableOrderingComposer,
      $$AccountsTableAnnotationComposer,
      $$AccountsTableCreateCompanionBuilder,
      $$AccountsTableUpdateCompanionBuilder,
      (Account, BaseReferences<_$AppDatabase, $AccountsTable, Account>),
      Account,
      PrefetchHooks Function()
    >;
typedef $$ProfilesTableCreateCompanionBuilder =
    ProfilesCompanion Function({
      Value<int> id,
      required String name,
      Value<String> avatarKey,
      Value<bool> isKids,
      Value<String?> pin,
      Value<DateTime> createdAt,
    });
typedef $$ProfilesTableUpdateCompanionBuilder =
    ProfilesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> avatarKey,
      Value<bool> isKids,
      Value<String?> pin,
      Value<DateTime> createdAt,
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
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarKey => $composableBuilder(
    column: $table.avatarKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isKids => $composableBuilder(
    column: $table.isKids,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pin => $composableBuilder(
    column: $table.pin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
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
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarKey => $composableBuilder(
    column: $table.avatarKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isKids => $composableBuilder(
    column: $table.isKids,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pin => $composableBuilder(
    column: $table.pin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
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
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get avatarKey =>
      $composableBuilder(column: $table.avatarKey, builder: (column) => column);

  GeneratedColumn<bool> get isKids =>
      $composableBuilder(column: $table.isKids, builder: (column) => column);

  GeneratedColumn<String> get pin =>
      $composableBuilder(column: $table.pin, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfilesTable,
          Profile,
          $$ProfilesTableFilterComposer,
          $$ProfilesTableOrderingComposer,
          $$ProfilesTableAnnotationComposer,
          $$ProfilesTableCreateCompanionBuilder,
          $$ProfilesTableUpdateCompanionBuilder,
          (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
          Profile,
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
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> avatarKey = const Value.absent(),
                Value<bool> isKids = const Value.absent(),
                Value<String?> pin = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ProfilesCompanion(
                id: id,
                name: name,
                avatarKey: avatarKey,
                isKids: isKids,
                pin: pin,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> avatarKey = const Value.absent(),
                Value<bool> isKids = const Value.absent(),
                Value<String?> pin = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ProfilesCompanion.insert(
                id: id,
                name: name,
                avatarKey: avatarKey,
                isKids: isKids,
                pin: pin,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfilesTable,
      Profile,
      $$ProfilesTableFilterComposer,
      $$ProfilesTableOrderingComposer,
      $$ProfilesTableAnnotationComposer,
      $$ProfilesTableCreateCompanionBuilder,
      $$ProfilesTableUpdateCompanionBuilder,
      (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
      Profile,
      PrefetchHooks Function()
    >;
typedef $$CategoriesTableCreateCompanionBuilder =
    CategoriesCompanion Function({
      Value<int> accountId,
      required String id,
      required String name,
      required String type,
      Value<bool> isHidden,
      Value<int> rowid,
    });
typedef $$CategoriesTableUpdateCompanionBuilder =
    CategoriesCompanion Function({
      Value<int> accountId,
      Value<String> id,
      Value<String> name,
      Value<String> type,
      Value<bool> isHidden,
      Value<int> rowid,
    });

final class $$CategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTable, Category> {
  $$CategoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ChannelsTable, List<Channel>> _channelsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.channels,
    aliasName: $_aliasNameGenerator(db.categories.id, db.channels.categoryId),
  );

  $$ChannelsTableProcessedTableManager get channelsRefs {
    final manager = $$ChannelsTableTableManager(
      $_db,
      $_db.channels,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_channelsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isHidden => $composableBuilder(
    column: $table.isHidden,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> channelsRefs(
    Expression<bool> Function($$ChannelsTableFilterComposer f) f,
  ) {
    final $$ChannelsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableFilterComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isHidden => $composableBuilder(
    column: $table.isHidden,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<bool> get isHidden =>
      $composableBuilder(column: $table.isHidden, builder: (column) => column);

  Expression<T> channelsRefs<T extends Object>(
    Expression<T> Function($$ChannelsTableAnnotationComposer a) f,
  ) {
    final $$ChannelsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableAnnotationComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          Category,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (Category, $$CategoriesTableReferences),
          Category,
          PrefetchHooks Function({bool channelsRefs})
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<bool> isHidden = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion(
                accountId: accountId,
                id: id,
                name: name,
                type: type,
                isHidden: isHidden,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required String id,
                required String name,
                required String type,
                Value<bool> isHidden = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion.insert(
                accountId: accountId,
                id: id,
                name: name,
                type: type,
                isHidden: isHidden,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({channelsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (channelsRefs) db.channels],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (channelsRefs)
                    await $_getPrefetchedData<
                      Category,
                      $CategoriesTable,
                      Channel
                    >(
                      currentTable: table,
                      referencedTable: $$CategoriesTableReferences
                          ._channelsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).channelsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.categoryId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      Category,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (Category, $$CategoriesTableReferences),
      Category,
      PrefetchHooks Function({bool channelsRefs})
    >;
typedef $$ChannelsTableCreateCompanionBuilder =
    ChannelsCompanion Function({
      Value<int> accountId,
      required int streamId,
      required String name,
      required String type,
      required String categoryId,
      Value<String?> streamIcon,
      Value<double?> rating,
      Value<String?> year,
      Value<String?> added,
      Value<String?> backdropPath,
      Value<String?> youtubeTrailer,
      Value<String?> genre,
      Value<String?> plot,
      Value<String?> director,
      Value<String?> cast,
      Value<String?> streamUrl,
      Value<String?> playbackHeaders,
      Value<String?> catchupMetadata,
      Value<String?> containerExtension,
      Value<String?> epgChannelId,
      Value<String?> searchText,
      Value<String?> workKey,
      Value<int> rowid,
    });
typedef $$ChannelsTableUpdateCompanionBuilder =
    ChannelsCompanion Function({
      Value<int> accountId,
      Value<int> streamId,
      Value<String> name,
      Value<String> type,
      Value<String> categoryId,
      Value<String?> streamIcon,
      Value<double?> rating,
      Value<String?> year,
      Value<String?> added,
      Value<String?> backdropPath,
      Value<String?> youtubeTrailer,
      Value<String?> genre,
      Value<String?> plot,
      Value<String?> director,
      Value<String?> cast,
      Value<String?> streamUrl,
      Value<String?> playbackHeaders,
      Value<String?> catchupMetadata,
      Value<String?> containerExtension,
      Value<String?> epgChannelId,
      Value<String?> searchText,
      Value<String?> workKey,
      Value<int> rowid,
    });

final class $$ChannelsTableReferences
    extends BaseReferences<_$AppDatabase, $ChannelsTable, Channel> {
  $$ChannelsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias(
        $_aliasNameGenerator(db.channels.categoryId, db.categories.id),
      );

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<String>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ProgramsTable, List<Program>> _programsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.programs,
    aliasName: $_aliasNameGenerator(
      db.channels.streamId,
      db.programs.channelId,
    ),
  );

  $$ProgramsTableProcessedTableManager get programsRefs {
    final manager = $$ProgramsTableTableManager($_db, $_db.programs).filter(
      (f) => f.channelId.streamId.sqlEquals($_itemColumn<int>('stream_id')!),
    );

    final cache = $_typedResult.readTableOrNull(_programsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ChannelsTableFilterComposer
    extends Composer<_$AppDatabase, $ChannelsTable> {
  $$ChannelsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get streamIcon => $composableBuilder(
    column: $table.streamIcon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get added => $composableBuilder(
    column: $table.added,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backdropPath => $composableBuilder(
    column: $table.backdropPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get youtubeTrailer => $composableBuilder(
    column: $table.youtubeTrailer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genre => $composableBuilder(
    column: $table.genre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plot => $composableBuilder(
    column: $table.plot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get director => $composableBuilder(
    column: $table.director,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cast => $composableBuilder(
    column: $table.cast,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get streamUrl => $composableBuilder(
    column: $table.streamUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get playbackHeaders => $composableBuilder(
    column: $table.playbackHeaders,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catchupMetadata => $composableBuilder(
    column: $table.catchupMetadata,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get containerExtension => $composableBuilder(
    column: $table.containerExtension,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get epgChannelId => $composableBuilder(
    column: $table.epgChannelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get workKey => $composableBuilder(
    column: $table.workKey,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> programsRefs(
    Expression<bool> Function($$ProgramsTableFilterComposer f) f,
  ) {
    final $$ProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.streamId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.channelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableFilterComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChannelsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChannelsTable> {
  $$ChannelsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get streamIcon => $composableBuilder(
    column: $table.streamIcon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get added => $composableBuilder(
    column: $table.added,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backdropPath => $composableBuilder(
    column: $table.backdropPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get youtubeTrailer => $composableBuilder(
    column: $table.youtubeTrailer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genre => $composableBuilder(
    column: $table.genre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plot => $composableBuilder(
    column: $table.plot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get director => $composableBuilder(
    column: $table.director,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cast => $composableBuilder(
    column: $table.cast,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get streamUrl => $composableBuilder(
    column: $table.streamUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get playbackHeaders => $composableBuilder(
    column: $table.playbackHeaders,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catchupMetadata => $composableBuilder(
    column: $table.catchupMetadata,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get containerExtension => $composableBuilder(
    column: $table.containerExtension,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get epgChannelId => $composableBuilder(
    column: $table.epgChannelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get workKey => $composableBuilder(
    column: $table.workKey,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChannelsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChannelsTable> {
  $$ChannelsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get streamId =>
      $composableBuilder(column: $table.streamId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get streamIcon => $composableBuilder(
    column: $table.streamIcon,
    builder: (column) => column,
  );

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<String> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<String> get added =>
      $composableBuilder(column: $table.added, builder: (column) => column);

  GeneratedColumn<String> get backdropPath => $composableBuilder(
    column: $table.backdropPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get youtubeTrailer => $composableBuilder(
    column: $table.youtubeTrailer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get genre =>
      $composableBuilder(column: $table.genre, builder: (column) => column);

  GeneratedColumn<String> get plot =>
      $composableBuilder(column: $table.plot, builder: (column) => column);

  GeneratedColumn<String> get director =>
      $composableBuilder(column: $table.director, builder: (column) => column);

  GeneratedColumn<String> get cast =>
      $composableBuilder(column: $table.cast, builder: (column) => column);

  GeneratedColumn<String> get streamUrl =>
      $composableBuilder(column: $table.streamUrl, builder: (column) => column);

  GeneratedColumn<String> get playbackHeaders => $composableBuilder(
    column: $table.playbackHeaders,
    builder: (column) => column,
  );

  GeneratedColumn<String> get catchupMetadata => $composableBuilder(
    column: $table.catchupMetadata,
    builder: (column) => column,
  );

  GeneratedColumn<String> get containerExtension => $composableBuilder(
    column: $table.containerExtension,
    builder: (column) => column,
  );

  GeneratedColumn<String> get epgChannelId => $composableBuilder(
    column: $table.epgChannelId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get workKey =>
      $composableBuilder(column: $table.workKey, builder: (column) => column);

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> programsRefs<T extends Object>(
    Expression<T> Function($$ProgramsTableAnnotationComposer a) f,
  ) {
    final $$ProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.streamId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.channelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChannelsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChannelsTable,
          Channel,
          $$ChannelsTableFilterComposer,
          $$ChannelsTableOrderingComposer,
          $$ChannelsTableAnnotationComposer,
          $$ChannelsTableCreateCompanionBuilder,
          $$ChannelsTableUpdateCompanionBuilder,
          (Channel, $$ChannelsTableReferences),
          Channel,
          PrefetchHooks Function({bool categoryId, bool programsRefs})
        > {
  $$ChannelsTableTableManager(_$AppDatabase db, $ChannelsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChannelsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChannelsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChannelsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> streamId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String?> streamIcon = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<String?> year = const Value.absent(),
                Value<String?> added = const Value.absent(),
                Value<String?> backdropPath = const Value.absent(),
                Value<String?> youtubeTrailer = const Value.absent(),
                Value<String?> genre = const Value.absent(),
                Value<String?> plot = const Value.absent(),
                Value<String?> director = const Value.absent(),
                Value<String?> cast = const Value.absent(),
                Value<String?> streamUrl = const Value.absent(),
                Value<String?> playbackHeaders = const Value.absent(),
                Value<String?> catchupMetadata = const Value.absent(),
                Value<String?> containerExtension = const Value.absent(),
                Value<String?> epgChannelId = const Value.absent(),
                Value<String?> searchText = const Value.absent(),
                Value<String?> workKey = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChannelsCompanion(
                accountId: accountId,
                streamId: streamId,
                name: name,
                type: type,
                categoryId: categoryId,
                streamIcon: streamIcon,
                rating: rating,
                year: year,
                added: added,
                backdropPath: backdropPath,
                youtubeTrailer: youtubeTrailer,
                genre: genre,
                plot: plot,
                director: director,
                cast: cast,
                streamUrl: streamUrl,
                playbackHeaders: playbackHeaders,
                catchupMetadata: catchupMetadata,
                containerExtension: containerExtension,
                epgChannelId: epgChannelId,
                searchText: searchText,
                workKey: workKey,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required int streamId,
                required String name,
                required String type,
                required String categoryId,
                Value<String?> streamIcon = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<String?> year = const Value.absent(),
                Value<String?> added = const Value.absent(),
                Value<String?> backdropPath = const Value.absent(),
                Value<String?> youtubeTrailer = const Value.absent(),
                Value<String?> genre = const Value.absent(),
                Value<String?> plot = const Value.absent(),
                Value<String?> director = const Value.absent(),
                Value<String?> cast = const Value.absent(),
                Value<String?> streamUrl = const Value.absent(),
                Value<String?> playbackHeaders = const Value.absent(),
                Value<String?> catchupMetadata = const Value.absent(),
                Value<String?> containerExtension = const Value.absent(),
                Value<String?> epgChannelId = const Value.absent(),
                Value<String?> searchText = const Value.absent(),
                Value<String?> workKey = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChannelsCompanion.insert(
                accountId: accountId,
                streamId: streamId,
                name: name,
                type: type,
                categoryId: categoryId,
                streamIcon: streamIcon,
                rating: rating,
                year: year,
                added: added,
                backdropPath: backdropPath,
                youtubeTrailer: youtubeTrailer,
                genre: genre,
                plot: plot,
                director: director,
                cast: cast,
                streamUrl: streamUrl,
                playbackHeaders: playbackHeaders,
                catchupMetadata: catchupMetadata,
                containerExtension: containerExtension,
                epgChannelId: epgChannelId,
                searchText: searchText,
                workKey: workKey,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ChannelsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoryId = false, programsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (programsRefs) db.programs],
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
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.categoryId,
                                referencedTable: $$ChannelsTableReferences
                                    ._categoryIdTable(db),
                                referencedColumn: $$ChannelsTableReferences
                                    ._categoryIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (programsRefs)
                    await $_getPrefetchedData<Channel, $ChannelsTable, Program>(
                      currentTable: table,
                      referencedTable: $$ChannelsTableReferences
                          ._programsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ChannelsTableReferences(db, table, p0).programsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.channelId == item.streamId,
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

typedef $$ChannelsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChannelsTable,
      Channel,
      $$ChannelsTableFilterComposer,
      $$ChannelsTableOrderingComposer,
      $$ChannelsTableAnnotationComposer,
      $$ChannelsTableCreateCompanionBuilder,
      $$ChannelsTableUpdateCompanionBuilder,
      (Channel, $$ChannelsTableReferences),
      Channel,
      PrefetchHooks Function({bool categoryId, bool programsRefs})
    >;
typedef $$ProgramsTableCreateCompanionBuilder =
    ProgramsCompanion Function({
      Value<int> accountId,
      Value<int> id,
      required int channelId,
      required String title,
      Value<String?> description,
      required DateTime start,
      required DateTime stop,
    });
typedef $$ProgramsTableUpdateCompanionBuilder =
    ProgramsCompanion Function({
      Value<int> accountId,
      Value<int> id,
      Value<int> channelId,
      Value<String> title,
      Value<String?> description,
      Value<DateTime> start,
      Value<DateTime> stop,
    });

final class $$ProgramsTableReferences
    extends BaseReferences<_$AppDatabase, $ProgramsTable, Program> {
  $$ProgramsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChannelsTable _channelIdTable(_$AppDatabase db) =>
      db.channels.createAlias(
        $_aliasNameGenerator(db.programs.channelId, db.channels.streamId),
      );

  $$ChannelsTableProcessedTableManager get channelId {
    final $_column = $_itemColumn<int>('channel_id')!;

    final manager = $$ChannelsTableTableManager(
      $_db,
      $_db.channels,
    ).filter((f) => f.streamId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_channelIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProgramsTableFilterComposer
    extends Composer<_$AppDatabase, $ProgramsTable> {
  $$ProgramsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get stop => $composableBuilder(
    column: $table.stop,
    builder: (column) => ColumnFilters(column),
  );

  $$ChannelsTableFilterComposer get channelId {
    final $$ChannelsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelId,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.streamId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableFilterComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgramsTable> {
  $$ProgramsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get stop => $composableBuilder(
    column: $table.stop,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChannelsTableOrderingComposer get channelId {
    final $$ChannelsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelId,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.streamId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableOrderingComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgramsTable> {
  $$ProgramsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get start =>
      $composableBuilder(column: $table.start, builder: (column) => column);

  GeneratedColumn<DateTime> get stop =>
      $composableBuilder(column: $table.stop, builder: (column) => column);

  $$ChannelsTableAnnotationComposer get channelId {
    final $$ChannelsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelId,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.streamId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableAnnotationComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgramsTable,
          Program,
          $$ProgramsTableFilterComposer,
          $$ProgramsTableOrderingComposer,
          $$ProgramsTableAnnotationComposer,
          $$ProgramsTableCreateCompanionBuilder,
          $$ProgramsTableUpdateCompanionBuilder,
          (Program, $$ProgramsTableReferences),
          Program,
          PrefetchHooks Function({bool channelId})
        > {
  $$ProgramsTableTableManager(_$AppDatabase db, $ProgramsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgramsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgramsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgramsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> channelId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<DateTime> start = const Value.absent(),
                Value<DateTime> stop = const Value.absent(),
              }) => ProgramsCompanion(
                accountId: accountId,
                id: id,
                channelId: channelId,
                title: title,
                description: description,
                start: start,
                stop: stop,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int channelId,
                required String title,
                Value<String?> description = const Value.absent(),
                required DateTime start,
                required DateTime stop,
              }) => ProgramsCompanion.insert(
                accountId: accountId,
                id: id,
                channelId: channelId,
                title: title,
                description: description,
                start: start,
                stop: stop,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProgramsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({channelId = false}) {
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
                    if (channelId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.channelId,
                                referencedTable: $$ProgramsTableReferences
                                    ._channelIdTable(db),
                                referencedColumn: $$ProgramsTableReferences
                                    ._channelIdTable(db)
                                    .streamId,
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

typedef $$ProgramsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgramsTable,
      Program,
      $$ProgramsTableFilterComposer,
      $$ProgramsTableOrderingComposer,
      $$ProgramsTableAnnotationComposer,
      $$ProgramsTableCreateCompanionBuilder,
      $$ProgramsTableUpdateCompanionBuilder,
      (Program, $$ProgramsTableReferences),
      Program,
      PrefetchHooks Function({bool channelId})
    >;
typedef $$PlaybackProgressTableCreateCompanionBuilder =
    PlaybackProgressCompanion Function({
      Value<int> accountId,
      required int streamId,
      required String type,
      required int position,
      required int duration,
      Value<DateTime> updatedAt,
      Value<bool> isFinished,
      Value<int> profileId,
      Value<int> rowid,
    });
typedef $$PlaybackProgressTableUpdateCompanionBuilder =
    PlaybackProgressCompanion Function({
      Value<int> accountId,
      Value<int> streamId,
      Value<String> type,
      Value<int> position,
      Value<int> duration,
      Value<DateTime> updatedAt,
      Value<bool> isFinished,
      Value<int> profileId,
      Value<int> rowid,
    });

class $$PlaybackProgressTableFilterComposer
    extends Composer<_$AppDatabase, $PlaybackProgressTable> {
  $$PlaybackProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFinished => $composableBuilder(
    column: $table.isFinished,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlaybackProgressTableOrderingComposer
    extends Composer<_$AppDatabase, $PlaybackProgressTable> {
  $$PlaybackProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFinished => $composableBuilder(
    column: $table.isFinished,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlaybackProgressTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlaybackProgressTable> {
  $$PlaybackProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get streamId =>
      $composableBuilder(column: $table.streamId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get duration =>
      $composableBuilder(column: $table.duration, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isFinished => $composableBuilder(
    column: $table.isFinished,
    builder: (column) => column,
  );

  GeneratedColumn<int> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);
}

class $$PlaybackProgressTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlaybackProgressTable,
          PlaybackProgressData,
          $$PlaybackProgressTableFilterComposer,
          $$PlaybackProgressTableOrderingComposer,
          $$PlaybackProgressTableAnnotationComposer,
          $$PlaybackProgressTableCreateCompanionBuilder,
          $$PlaybackProgressTableUpdateCompanionBuilder,
          (
            PlaybackProgressData,
            BaseReferences<
              _$AppDatabase,
              $PlaybackProgressTable,
              PlaybackProgressData
            >,
          ),
          PlaybackProgressData,
          PrefetchHooks Function()
        > {
  $$PlaybackProgressTableTableManager(
    _$AppDatabase db,
    $PlaybackProgressTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlaybackProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlaybackProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlaybackProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> streamId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> duration = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isFinished = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlaybackProgressCompanion(
                accountId: accountId,
                streamId: streamId,
                type: type,
                position: position,
                duration: duration,
                updatedAt: updatedAt,
                isFinished: isFinished,
                profileId: profileId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required int streamId,
                required String type,
                required int position,
                required int duration,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isFinished = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlaybackProgressCompanion.insert(
                accountId: accountId,
                streamId: streamId,
                type: type,
                position: position,
                duration: duration,
                updatedAt: updatedAt,
                isFinished: isFinished,
                profileId: profileId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlaybackProgressTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlaybackProgressTable,
      PlaybackProgressData,
      $$PlaybackProgressTableFilterComposer,
      $$PlaybackProgressTableOrderingComposer,
      $$PlaybackProgressTableAnnotationComposer,
      $$PlaybackProgressTableCreateCompanionBuilder,
      $$PlaybackProgressTableUpdateCompanionBuilder,
      (
        PlaybackProgressData,
        BaseReferences<
          _$AppDatabase,
          $PlaybackProgressTable,
          PlaybackProgressData
        >,
      ),
      PlaybackProgressData,
      PrefetchHooks Function()
    >;
typedef $$FavoritesTableCreateCompanionBuilder =
    FavoritesCompanion Function({
      Value<int> accountId,
      required int streamId,
      required String streamType,
      required String name,
      Value<String?> thumbnail,
      Value<DateTime> addedAt,
      Value<int> profileId,
      Value<int> rowid,
    });
typedef $$FavoritesTableUpdateCompanionBuilder =
    FavoritesCompanion Function({
      Value<int> accountId,
      Value<int> streamId,
      Value<String> streamType,
      Value<String> name,
      Value<String?> thumbnail,
      Value<DateTime> addedAt,
      Value<int> profileId,
      Value<int> rowid,
    });

class $$FavoritesTableFilterComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get streamType => $composableBuilder(
    column: $table.streamType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnail => $composableBuilder(
    column: $table.thumbnail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoritesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get streamType => $composableBuilder(
    column: $table.streamType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnail => $composableBuilder(
    column: $table.thumbnail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoritesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get streamId =>
      $composableBuilder(column: $table.streamId, builder: (column) => column);

  GeneratedColumn<String> get streamType => $composableBuilder(
    column: $table.streamType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get thumbnail =>
      $composableBuilder(column: $table.thumbnail, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumn<int> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);
}

class $$FavoritesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoritesTable,
          Favorite,
          $$FavoritesTableFilterComposer,
          $$FavoritesTableOrderingComposer,
          $$FavoritesTableAnnotationComposer,
          $$FavoritesTableCreateCompanionBuilder,
          $$FavoritesTableUpdateCompanionBuilder,
          (Favorite, BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>),
          Favorite,
          PrefetchHooks Function()
        > {
  $$FavoritesTableTableManager(_$AppDatabase db, $FavoritesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> streamId = const Value.absent(),
                Value<String> streamType = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> thumbnail = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FavoritesCompanion(
                accountId: accountId,
                streamId: streamId,
                streamType: streamType,
                name: name,
                thumbnail: thumbnail,
                addedAt: addedAt,
                profileId: profileId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required int streamId,
                required String streamType,
                required String name,
                Value<String?> thumbnail = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FavoritesCompanion.insert(
                accountId: accountId,
                streamId: streamId,
                streamType: streamType,
                name: name,
                thumbnail: thumbnail,
                addedAt: addedAt,
                profileId: profileId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoritesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoritesTable,
      Favorite,
      $$FavoritesTableFilterComposer,
      $$FavoritesTableOrderingComposer,
      $$FavoritesTableAnnotationComposer,
      $$FavoritesTableCreateCompanionBuilder,
      $$FavoritesTableUpdateCompanionBuilder,
      (Favorite, BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>),
      Favorite,
      PrefetchHooks Function()
    >;
typedef $$WatchlistTableCreateCompanionBuilder =
    WatchlistCompanion Function({
      Value<int> accountId,
      required int streamId,
      required String streamType,
      required String name,
      Value<String?> thumbnail,
      Value<DateTime> addedAt,
      Value<int> profileId,
      Value<int> rowid,
    });
typedef $$WatchlistTableUpdateCompanionBuilder =
    WatchlistCompanion Function({
      Value<int> accountId,
      Value<int> streamId,
      Value<String> streamType,
      Value<String> name,
      Value<String?> thumbnail,
      Value<DateTime> addedAt,
      Value<int> profileId,
      Value<int> rowid,
    });

class $$WatchlistTableFilterComposer
    extends Composer<_$AppDatabase, $WatchlistTable> {
  $$WatchlistTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get streamType => $composableBuilder(
    column: $table.streamType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnail => $composableBuilder(
    column: $table.thumbnail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WatchlistTableOrderingComposer
    extends Composer<_$AppDatabase, $WatchlistTable> {
  $$WatchlistTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get streamType => $composableBuilder(
    column: $table.streamType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnail => $composableBuilder(
    column: $table.thumbnail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WatchlistTableAnnotationComposer
    extends Composer<_$AppDatabase, $WatchlistTable> {
  $$WatchlistTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get streamId =>
      $composableBuilder(column: $table.streamId, builder: (column) => column);

  GeneratedColumn<String> get streamType => $composableBuilder(
    column: $table.streamType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get thumbnail =>
      $composableBuilder(column: $table.thumbnail, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumn<int> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);
}

class $$WatchlistTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WatchlistTable,
          WatchlistData,
          $$WatchlistTableFilterComposer,
          $$WatchlistTableOrderingComposer,
          $$WatchlistTableAnnotationComposer,
          $$WatchlistTableCreateCompanionBuilder,
          $$WatchlistTableUpdateCompanionBuilder,
          (
            WatchlistData,
            BaseReferences<_$AppDatabase, $WatchlistTable, WatchlistData>,
          ),
          WatchlistData,
          PrefetchHooks Function()
        > {
  $$WatchlistTableTableManager(_$AppDatabase db, $WatchlistTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WatchlistTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WatchlistTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WatchlistTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> streamId = const Value.absent(),
                Value<String> streamType = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> thumbnail = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WatchlistCompanion(
                accountId: accountId,
                streamId: streamId,
                streamType: streamType,
                name: name,
                thumbnail: thumbnail,
                addedAt: addedAt,
                profileId: profileId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required int streamId,
                required String streamType,
                required String name,
                Value<String?> thumbnail = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WatchlistCompanion.insert(
                accountId: accountId,
                streamId: streamId,
                streamType: streamType,
                name: name,
                thumbnail: thumbnail,
                addedAt: addedAt,
                profileId: profileId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WatchlistTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WatchlistTable,
      WatchlistData,
      $$WatchlistTableFilterComposer,
      $$WatchlistTableOrderingComposer,
      $$WatchlistTableAnnotationComposer,
      $$WatchlistTableCreateCompanionBuilder,
      $$WatchlistTableUpdateCompanionBuilder,
      (
        WatchlistData,
        BaseReferences<_$AppDatabase, $WatchlistTable, WatchlistData>,
      ),
      WatchlistData,
      PrefetchHooks Function()
    >;
typedef $$SeriesTrackingTableCreateCompanionBuilder =
    SeriesTrackingCompanion Function({
      Value<int> accountId,
      required int seriesId,
      required int knownEpisodeCount,
      Value<int> newEpisodeCount,
      Value<bool> hasNewEpisodes,
      Value<DateTime> lastCheckedAt,
      Value<int> profileId,
      Value<int> rowid,
    });
typedef $$SeriesTrackingTableUpdateCompanionBuilder =
    SeriesTrackingCompanion Function({
      Value<int> accountId,
      Value<int> seriesId,
      Value<int> knownEpisodeCount,
      Value<int> newEpisodeCount,
      Value<bool> hasNewEpisodes,
      Value<DateTime> lastCheckedAt,
      Value<int> profileId,
      Value<int> rowid,
    });

class $$SeriesTrackingTableFilterComposer
    extends Composer<_$AppDatabase, $SeriesTrackingTable> {
  $$SeriesTrackingTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seriesId => $composableBuilder(
    column: $table.seriesId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get knownEpisodeCount => $composableBuilder(
    column: $table.knownEpisodeCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get newEpisodeCount => $composableBuilder(
    column: $table.newEpisodeCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasNewEpisodes => $composableBuilder(
    column: $table.hasNewEpisodes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastCheckedAt => $composableBuilder(
    column: $table.lastCheckedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SeriesTrackingTableOrderingComposer
    extends Composer<_$AppDatabase, $SeriesTrackingTable> {
  $$SeriesTrackingTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seriesId => $composableBuilder(
    column: $table.seriesId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get knownEpisodeCount => $composableBuilder(
    column: $table.knownEpisodeCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get newEpisodeCount => $composableBuilder(
    column: $table.newEpisodeCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasNewEpisodes => $composableBuilder(
    column: $table.hasNewEpisodes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCheckedAt => $composableBuilder(
    column: $table.lastCheckedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SeriesTrackingTableAnnotationComposer
    extends Composer<_$AppDatabase, $SeriesTrackingTable> {
  $$SeriesTrackingTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get seriesId =>
      $composableBuilder(column: $table.seriesId, builder: (column) => column);

  GeneratedColumn<int> get knownEpisodeCount => $composableBuilder(
    column: $table.knownEpisodeCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get newEpisodeCount => $composableBuilder(
    column: $table.newEpisodeCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasNewEpisodes => $composableBuilder(
    column: $table.hasNewEpisodes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastCheckedAt => $composableBuilder(
    column: $table.lastCheckedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);
}

class $$SeriesTrackingTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SeriesTrackingTable,
          SeriesTrackingData,
          $$SeriesTrackingTableFilterComposer,
          $$SeriesTrackingTableOrderingComposer,
          $$SeriesTrackingTableAnnotationComposer,
          $$SeriesTrackingTableCreateCompanionBuilder,
          $$SeriesTrackingTableUpdateCompanionBuilder,
          (
            SeriesTrackingData,
            BaseReferences<
              _$AppDatabase,
              $SeriesTrackingTable,
              SeriesTrackingData
            >,
          ),
          SeriesTrackingData,
          PrefetchHooks Function()
        > {
  $$SeriesTrackingTableTableManager(
    _$AppDatabase db,
    $SeriesTrackingTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SeriesTrackingTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SeriesTrackingTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SeriesTrackingTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> seriesId = const Value.absent(),
                Value<int> knownEpisodeCount = const Value.absent(),
                Value<int> newEpisodeCount = const Value.absent(),
                Value<bool> hasNewEpisodes = const Value.absent(),
                Value<DateTime> lastCheckedAt = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SeriesTrackingCompanion(
                accountId: accountId,
                seriesId: seriesId,
                knownEpisodeCount: knownEpisodeCount,
                newEpisodeCount: newEpisodeCount,
                hasNewEpisodes: hasNewEpisodes,
                lastCheckedAt: lastCheckedAt,
                profileId: profileId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required int seriesId,
                required int knownEpisodeCount,
                Value<int> newEpisodeCount = const Value.absent(),
                Value<bool> hasNewEpisodes = const Value.absent(),
                Value<DateTime> lastCheckedAt = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SeriesTrackingCompanion.insert(
                accountId: accountId,
                seriesId: seriesId,
                knownEpisodeCount: knownEpisodeCount,
                newEpisodeCount: newEpisodeCount,
                hasNewEpisodes: hasNewEpisodes,
                lastCheckedAt: lastCheckedAt,
                profileId: profileId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SeriesTrackingTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SeriesTrackingTable,
      SeriesTrackingData,
      $$SeriesTrackingTableFilterComposer,
      $$SeriesTrackingTableOrderingComposer,
      $$SeriesTrackingTableAnnotationComposer,
      $$SeriesTrackingTableCreateCompanionBuilder,
      $$SeriesTrackingTableUpdateCompanionBuilder,
      (
        SeriesTrackingData,
        BaseReferences<_$AppDatabase, $SeriesTrackingTable, SeriesTrackingData>,
      ),
      SeriesTrackingData,
      PrefetchHooks Function()
    >;
typedef $$IntroMarkersTableCreateCompanionBuilder =
    IntroMarkersCompanion Function({
      Value<int> accountId,
      required int seriesId,
      Value<int> season,
      Value<int> episodeId,
      required int introStartMs,
      required int introEndMs,
      Value<String> source,
      Value<double> confidence,
      Value<bool> isDeleted,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$IntroMarkersTableUpdateCompanionBuilder =
    IntroMarkersCompanion Function({
      Value<int> accountId,
      Value<int> seriesId,
      Value<int> season,
      Value<int> episodeId,
      Value<int> introStartMs,
      Value<int> introEndMs,
      Value<String> source,
      Value<double> confidence,
      Value<bool> isDeleted,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$IntroMarkersTableFilterComposer
    extends Composer<_$AppDatabase, $IntroMarkersTable> {
  $$IntroMarkersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seriesId => $composableBuilder(
    column: $table.seriesId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get season => $composableBuilder(
    column: $table.season,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get episodeId => $composableBuilder(
    column: $table.episodeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get introStartMs => $composableBuilder(
    column: $table.introStartMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get introEndMs => $composableBuilder(
    column: $table.introEndMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$IntroMarkersTableOrderingComposer
    extends Composer<_$AppDatabase, $IntroMarkersTable> {
  $$IntroMarkersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seriesId => $composableBuilder(
    column: $table.seriesId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get season => $composableBuilder(
    column: $table.season,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get episodeId => $composableBuilder(
    column: $table.episodeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get introStartMs => $composableBuilder(
    column: $table.introStartMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get introEndMs => $composableBuilder(
    column: $table.introEndMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IntroMarkersTableAnnotationComposer
    extends Composer<_$AppDatabase, $IntroMarkersTable> {
  $$IntroMarkersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get seriesId =>
      $composableBuilder(column: $table.seriesId, builder: (column) => column);

  GeneratedColumn<int> get season =>
      $composableBuilder(column: $table.season, builder: (column) => column);

  GeneratedColumn<int> get episodeId =>
      $composableBuilder(column: $table.episodeId, builder: (column) => column);

  GeneratedColumn<int> get introStartMs => $composableBuilder(
    column: $table.introStartMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get introEndMs => $composableBuilder(
    column: $table.introEndMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$IntroMarkersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IntroMarkersTable,
          IntroMarker,
          $$IntroMarkersTableFilterComposer,
          $$IntroMarkersTableOrderingComposer,
          $$IntroMarkersTableAnnotationComposer,
          $$IntroMarkersTableCreateCompanionBuilder,
          $$IntroMarkersTableUpdateCompanionBuilder,
          (
            IntroMarker,
            BaseReferences<_$AppDatabase, $IntroMarkersTable, IntroMarker>,
          ),
          IntroMarker,
          PrefetchHooks Function()
        > {
  $$IntroMarkersTableTableManager(_$AppDatabase db, $IntroMarkersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IntroMarkersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IntroMarkersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IntroMarkersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> seriesId = const Value.absent(),
                Value<int> season = const Value.absent(),
                Value<int> episodeId = const Value.absent(),
                Value<int> introStartMs = const Value.absent(),
                Value<int> introEndMs = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<double> confidence = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => IntroMarkersCompanion(
                accountId: accountId,
                seriesId: seriesId,
                season: season,
                episodeId: episodeId,
                introStartMs: introStartMs,
                introEndMs: introEndMs,
                source: source,
                confidence: confidence,
                isDeleted: isDeleted,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required int seriesId,
                Value<int> season = const Value.absent(),
                Value<int> episodeId = const Value.absent(),
                required int introStartMs,
                required int introEndMs,
                Value<String> source = const Value.absent(),
                Value<double> confidence = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => IntroMarkersCompanion.insert(
                accountId: accountId,
                seriesId: seriesId,
                season: season,
                episodeId: episodeId,
                introStartMs: introStartMs,
                introEndMs: introEndMs,
                source: source,
                confidence: confidence,
                isDeleted: isDeleted,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$IntroMarkersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IntroMarkersTable,
      IntroMarker,
      $$IntroMarkersTableFilterComposer,
      $$IntroMarkersTableOrderingComposer,
      $$IntroMarkersTableAnnotationComposer,
      $$IntroMarkersTableCreateCompanionBuilder,
      $$IntroMarkersTableUpdateCompanionBuilder,
      (
        IntroMarker,
        BaseReferences<_$AppDatabase, $IntroMarkersTable, IntroMarker>,
      ),
      IntroMarker,
      PrefetchHooks Function()
    >;
typedef $$PlotAiCacheTableCreateCompanionBuilder =
    PlotAiCacheCompanion Function({
      Value<int> accountId,
      required int streamId,
      required String mode,
      required String targetLanguage,
      required String content,
      required String sourceHash,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$PlotAiCacheTableUpdateCompanionBuilder =
    PlotAiCacheCompanion Function({
      Value<int> accountId,
      Value<int> streamId,
      Value<String> mode,
      Value<String> targetLanguage,
      Value<String> content,
      Value<String> sourceHash,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$PlotAiCacheTableFilterComposer
    extends Composer<_$AppDatabase, $PlotAiCacheTable> {
  $$PlotAiCacheTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceHash => $composableBuilder(
    column: $table.sourceHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlotAiCacheTableOrderingComposer
    extends Composer<_$AppDatabase, $PlotAiCacheTable> {
  $$PlotAiCacheTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceHash => $composableBuilder(
    column: $table.sourceHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlotAiCacheTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlotAiCacheTable> {
  $$PlotAiCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get streamId =>
      $composableBuilder(column: $table.streamId, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get targetLanguage => $composableBuilder(
    column: $table.targetLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get sourceHash => $composableBuilder(
    column: $table.sourceHash,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$PlotAiCacheTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlotAiCacheTable,
          PlotAiCacheData,
          $$PlotAiCacheTableFilterComposer,
          $$PlotAiCacheTableOrderingComposer,
          $$PlotAiCacheTableAnnotationComposer,
          $$PlotAiCacheTableCreateCompanionBuilder,
          $$PlotAiCacheTableUpdateCompanionBuilder,
          (
            PlotAiCacheData,
            BaseReferences<_$AppDatabase, $PlotAiCacheTable, PlotAiCacheData>,
          ),
          PlotAiCacheData,
          PrefetchHooks Function()
        > {
  $$PlotAiCacheTableTableManager(_$AppDatabase db, $PlotAiCacheTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlotAiCacheTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlotAiCacheTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlotAiCacheTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> streamId = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<String> targetLanguage = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String> sourceHash = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlotAiCacheCompanion(
                accountId: accountId,
                streamId: streamId,
                mode: mode,
                targetLanguage: targetLanguage,
                content: content,
                sourceHash: sourceHash,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required int streamId,
                required String mode,
                required String targetLanguage,
                required String content,
                required String sourceHash,
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlotAiCacheCompanion.insert(
                accountId: accountId,
                streamId: streamId,
                mode: mode,
                targetLanguage: targetLanguage,
                content: content,
                sourceHash: sourceHash,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlotAiCacheTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlotAiCacheTable,
      PlotAiCacheData,
      $$PlotAiCacheTableFilterComposer,
      $$PlotAiCacheTableOrderingComposer,
      $$PlotAiCacheTableAnnotationComposer,
      $$PlotAiCacheTableCreateCompanionBuilder,
      $$PlotAiCacheTableUpdateCompanionBuilder,
      (
        PlotAiCacheData,
        BaseReferences<_$AppDatabase, $PlotAiCacheTable, PlotAiCacheData>,
      ),
      PlotAiCacheData,
      PrefetchHooks Function()
    >;
typedef $$PersonalizedPicksCacheTableCreateCompanionBuilder =
    PersonalizedPicksCacheCompanion Function({
      Value<int> accountId,
      required int id,
      required String picksJson,
      required String sourceHash,
      Value<DateTime> generatedAt,
      Value<int> rowid,
    });
typedef $$PersonalizedPicksCacheTableUpdateCompanionBuilder =
    PersonalizedPicksCacheCompanion Function({
      Value<int> accountId,
      Value<int> id,
      Value<String> picksJson,
      Value<String> sourceHash,
      Value<DateTime> generatedAt,
      Value<int> rowid,
    });

class $$PersonalizedPicksCacheTableFilterComposer
    extends Composer<_$AppDatabase, $PersonalizedPicksCacheTable> {
  $$PersonalizedPicksCacheTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get picksJson => $composableBuilder(
    column: $table.picksJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceHash => $composableBuilder(
    column: $table.sourceHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PersonalizedPicksCacheTableOrderingComposer
    extends Composer<_$AppDatabase, $PersonalizedPicksCacheTable> {
  $$PersonalizedPicksCacheTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get picksJson => $composableBuilder(
    column: $table.picksJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceHash => $composableBuilder(
    column: $table.sourceHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PersonalizedPicksCacheTableAnnotationComposer
    extends Composer<_$AppDatabase, $PersonalizedPicksCacheTable> {
  $$PersonalizedPicksCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get picksJson =>
      $composableBuilder(column: $table.picksJson, builder: (column) => column);

  GeneratedColumn<String> get sourceHash => $composableBuilder(
    column: $table.sourceHash,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => column,
  );
}

class $$PersonalizedPicksCacheTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PersonalizedPicksCacheTable,
          PersonalizedPicksCacheData,
          $$PersonalizedPicksCacheTableFilterComposer,
          $$PersonalizedPicksCacheTableOrderingComposer,
          $$PersonalizedPicksCacheTableAnnotationComposer,
          $$PersonalizedPicksCacheTableCreateCompanionBuilder,
          $$PersonalizedPicksCacheTableUpdateCompanionBuilder,
          (
            PersonalizedPicksCacheData,
            BaseReferences<
              _$AppDatabase,
              $PersonalizedPicksCacheTable,
              PersonalizedPicksCacheData
            >,
          ),
          PersonalizedPicksCacheData,
          PrefetchHooks Function()
        > {
  $$PersonalizedPicksCacheTableTableManager(
    _$AppDatabase db,
    $PersonalizedPicksCacheTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PersonalizedPicksCacheTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PersonalizedPicksCacheTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PersonalizedPicksCacheTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String> picksJson = const Value.absent(),
                Value<String> sourceHash = const Value.absent(),
                Value<DateTime> generatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersonalizedPicksCacheCompanion(
                accountId: accountId,
                id: id,
                picksJson: picksJson,
                sourceHash: sourceHash,
                generatedAt: generatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required int id,
                required String picksJson,
                required String sourceHash,
                Value<DateTime> generatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersonalizedPicksCacheCompanion.insert(
                accountId: accountId,
                id: id,
                picksJson: picksJson,
                sourceHash: sourceHash,
                generatedAt: generatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PersonalizedPicksCacheTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PersonalizedPicksCacheTable,
      PersonalizedPicksCacheData,
      $$PersonalizedPicksCacheTableFilterComposer,
      $$PersonalizedPicksCacheTableOrderingComposer,
      $$PersonalizedPicksCacheTableAnnotationComposer,
      $$PersonalizedPicksCacheTableCreateCompanionBuilder,
      $$PersonalizedPicksCacheTableUpdateCompanionBuilder,
      (
        PersonalizedPicksCacheData,
        BaseReferences<
          _$AppDatabase,
          $PersonalizedPicksCacheTable,
          PersonalizedPicksCacheData
        >,
      ),
      PersonalizedPicksCacheData,
      PrefetchHooks Function()
    >;
typedef $$AiCallLogsTableCreateCompanionBuilder =
    AiCallLogsCompanion Function({
      Value<int> accountId,
      Value<int> id,
      required String feature,
      required String model,
      required int latencyMs,
      required bool success,
      Value<bool> timedOut,
      Value<int> candidateCount,
      Value<int> outputCount,
      Value<String?> errorCode,
      Value<DateTime> createdAt,
    });
typedef $$AiCallLogsTableUpdateCompanionBuilder =
    AiCallLogsCompanion Function({
      Value<int> accountId,
      Value<int> id,
      Value<String> feature,
      Value<String> model,
      Value<int> latencyMs,
      Value<bool> success,
      Value<bool> timedOut,
      Value<int> candidateCount,
      Value<int> outputCount,
      Value<String?> errorCode,
      Value<DateTime> createdAt,
    });

class $$AiCallLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AiCallLogsTable> {
  $$AiCallLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get feature => $composableBuilder(
    column: $table.feature,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get latencyMs => $composableBuilder(
    column: $table.latencyMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get success => $composableBuilder(
    column: $table.success,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get timedOut => $composableBuilder(
    column: $table.timedOut,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get candidateCount => $composableBuilder(
    column: $table.candidateCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get outputCount => $composableBuilder(
    column: $table.outputCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorCode => $composableBuilder(
    column: $table.errorCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AiCallLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $AiCallLogsTable> {
  $$AiCallLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feature => $composableBuilder(
    column: $table.feature,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get latencyMs => $composableBuilder(
    column: $table.latencyMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get success => $composableBuilder(
    column: $table.success,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get timedOut => $composableBuilder(
    column: $table.timedOut,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get candidateCount => $composableBuilder(
    column: $table.candidateCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get outputCount => $composableBuilder(
    column: $table.outputCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorCode => $composableBuilder(
    column: $table.errorCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AiCallLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AiCallLogsTable> {
  $$AiCallLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get feature =>
      $composableBuilder(column: $table.feature, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<int> get latencyMs =>
      $composableBuilder(column: $table.latencyMs, builder: (column) => column);

  GeneratedColumn<bool> get success =>
      $composableBuilder(column: $table.success, builder: (column) => column);

  GeneratedColumn<bool> get timedOut =>
      $composableBuilder(column: $table.timedOut, builder: (column) => column);

  GeneratedColumn<int> get candidateCount => $composableBuilder(
    column: $table.candidateCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get outputCount => $composableBuilder(
    column: $table.outputCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get errorCode =>
      $composableBuilder(column: $table.errorCode, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AiCallLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AiCallLogsTable,
          AiCallLog,
          $$AiCallLogsTableFilterComposer,
          $$AiCallLogsTableOrderingComposer,
          $$AiCallLogsTableAnnotationComposer,
          $$AiCallLogsTableCreateCompanionBuilder,
          $$AiCallLogsTableUpdateCompanionBuilder,
          (
            AiCallLog,
            BaseReferences<_$AppDatabase, $AiCallLogsTable, AiCallLog>,
          ),
          AiCallLog,
          PrefetchHooks Function()
        > {
  $$AiCallLogsTableTableManager(_$AppDatabase db, $AiCallLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AiCallLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AiCallLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AiCallLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String> feature = const Value.absent(),
                Value<String> model = const Value.absent(),
                Value<int> latencyMs = const Value.absent(),
                Value<bool> success = const Value.absent(),
                Value<bool> timedOut = const Value.absent(),
                Value<int> candidateCount = const Value.absent(),
                Value<int> outputCount = const Value.absent(),
                Value<String?> errorCode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AiCallLogsCompanion(
                accountId: accountId,
                id: id,
                feature: feature,
                model: model,
                latencyMs: latencyMs,
                success: success,
                timedOut: timedOut,
                candidateCount: candidateCount,
                outputCount: outputCount,
                errorCode: errorCode,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> id = const Value.absent(),
                required String feature,
                required String model,
                required int latencyMs,
                required bool success,
                Value<bool> timedOut = const Value.absent(),
                Value<int> candidateCount = const Value.absent(),
                Value<int> outputCount = const Value.absent(),
                Value<String?> errorCode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AiCallLogsCompanion.insert(
                accountId: accountId,
                id: id,
                feature: feature,
                model: model,
                latencyMs: latencyMs,
                success: success,
                timedOut: timedOut,
                candidateCount: candidateCount,
                outputCount: outputCount,
                errorCode: errorCode,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AiCallLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AiCallLogsTable,
      AiCallLog,
      $$AiCallLogsTableFilterComposer,
      $$AiCallLogsTableOrderingComposer,
      $$AiCallLogsTableAnnotationComposer,
      $$AiCallLogsTableCreateCompanionBuilder,
      $$AiCallLogsTableUpdateCompanionBuilder,
      (AiCallLog, BaseReferences<_$AppDatabase, $AiCallLogsTable, AiCallLog>),
      AiCallLog,
      PrefetchHooks Function()
    >;
typedef $$AiFeedbackTableCreateCompanionBuilder =
    AiFeedbackCompanion Function({
      Value<int> accountId,
      required int streamId,
      required String type,
      required String action,
      Value<String?> feature,
      Value<DateTime> createdAt,
      Value<int> profileId,
      Value<int> rowid,
    });
typedef $$AiFeedbackTableUpdateCompanionBuilder =
    AiFeedbackCompanion Function({
      Value<int> accountId,
      Value<int> streamId,
      Value<String> type,
      Value<String> action,
      Value<String?> feature,
      Value<DateTime> createdAt,
      Value<int> profileId,
      Value<int> rowid,
    });

class $$AiFeedbackTableFilterComposer
    extends Composer<_$AppDatabase, $AiFeedbackTable> {
  $$AiFeedbackTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get feature => $composableBuilder(
    column: $table.feature,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AiFeedbackTableOrderingComposer
    extends Composer<_$AppDatabase, $AiFeedbackTable> {
  $$AiFeedbackTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feature => $composableBuilder(
    column: $table.feature,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AiFeedbackTableAnnotationComposer
    extends Composer<_$AppDatabase, $AiFeedbackTable> {
  $$AiFeedbackTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get streamId =>
      $composableBuilder(column: $table.streamId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get feature =>
      $composableBuilder(column: $table.feature, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);
}

class $$AiFeedbackTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AiFeedbackTable,
          AiFeedbackData,
          $$AiFeedbackTableFilterComposer,
          $$AiFeedbackTableOrderingComposer,
          $$AiFeedbackTableAnnotationComposer,
          $$AiFeedbackTableCreateCompanionBuilder,
          $$AiFeedbackTableUpdateCompanionBuilder,
          (
            AiFeedbackData,
            BaseReferences<_$AppDatabase, $AiFeedbackTable, AiFeedbackData>,
          ),
          AiFeedbackData,
          PrefetchHooks Function()
        > {
  $$AiFeedbackTableTableManager(_$AppDatabase db, $AiFeedbackTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AiFeedbackTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AiFeedbackTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AiFeedbackTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> streamId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<String?> feature = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AiFeedbackCompanion(
                accountId: accountId,
                streamId: streamId,
                type: type,
                action: action,
                feature: feature,
                createdAt: createdAt,
                profileId: profileId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required int streamId,
                required String type,
                required String action,
                Value<String?> feature = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AiFeedbackCompanion.insert(
                accountId: accountId,
                streamId: streamId,
                type: type,
                action: action,
                feature: feature,
                createdAt: createdAt,
                profileId: profileId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AiFeedbackTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AiFeedbackTable,
      AiFeedbackData,
      $$AiFeedbackTableFilterComposer,
      $$AiFeedbackTableOrderingComposer,
      $$AiFeedbackTableAnnotationComposer,
      $$AiFeedbackTableCreateCompanionBuilder,
      $$AiFeedbackTableUpdateCompanionBuilder,
      (
        AiFeedbackData,
        BaseReferences<_$AppDatabase, $AiFeedbackTable, AiFeedbackData>,
      ),
      AiFeedbackData,
      PrefetchHooks Function()
    >;
typedef $$SearchHistoryTableCreateCompanionBuilder =
    SearchHistoryCompanion Function({
      Value<int> accountId,
      required String query,
      Value<DateTime> lastUsedAt,
      Value<int> useCount,
      Value<int> profileId,
      Value<int> rowid,
    });
typedef $$SearchHistoryTableUpdateCompanionBuilder =
    SearchHistoryCompanion Function({
      Value<int> accountId,
      Value<String> query,
      Value<DateTime> lastUsedAt,
      Value<int> useCount,
      Value<int> profileId,
      Value<int> rowid,
    });

class $$SearchHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $SearchHistoryTable> {
  $$SearchHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get query => $composableBuilder(
    column: $table.query,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get useCount => $composableBuilder(
    column: $table.useCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SearchHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $SearchHistoryTable> {
  $$SearchHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get query => $composableBuilder(
    column: $table.query,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get useCount => $composableBuilder(
    column: $table.useCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SearchHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $SearchHistoryTable> {
  $$SearchHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get query =>
      $composableBuilder(column: $table.query, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get useCount =>
      $composableBuilder(column: $table.useCount, builder: (column) => column);

  GeneratedColumn<int> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);
}

class $$SearchHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SearchHistoryTable,
          SearchHistoryData,
          $$SearchHistoryTableFilterComposer,
          $$SearchHistoryTableOrderingComposer,
          $$SearchHistoryTableAnnotationComposer,
          $$SearchHistoryTableCreateCompanionBuilder,
          $$SearchHistoryTableUpdateCompanionBuilder,
          (
            SearchHistoryData,
            BaseReferences<
              _$AppDatabase,
              $SearchHistoryTable,
              SearchHistoryData
            >,
          ),
          SearchHistoryData,
          PrefetchHooks Function()
        > {
  $$SearchHistoryTableTableManager(_$AppDatabase db, $SearchHistoryTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SearchHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SearchHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SearchHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<String> query = const Value.absent(),
                Value<DateTime> lastUsedAt = const Value.absent(),
                Value<int> useCount = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SearchHistoryCompanion(
                accountId: accountId,
                query: query,
                lastUsedAt: lastUsedAt,
                useCount: useCount,
                profileId: profileId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required String query,
                Value<DateTime> lastUsedAt = const Value.absent(),
                Value<int> useCount = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SearchHistoryCompanion.insert(
                accountId: accountId,
                query: query,
                lastUsedAt: lastUsedAt,
                useCount: useCount,
                profileId: profileId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SearchHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SearchHistoryTable,
      SearchHistoryData,
      $$SearchHistoryTableFilterComposer,
      $$SearchHistoryTableOrderingComposer,
      $$SearchHistoryTableAnnotationComposer,
      $$SearchHistoryTableCreateCompanionBuilder,
      $$SearchHistoryTableUpdateCompanionBuilder,
      (
        SearchHistoryData,
        BaseReferences<_$AppDatabase, $SearchHistoryTable, SearchHistoryData>,
      ),
      SearchHistoryData,
      PrefetchHooks Function()
    >;
typedef $$AiSimilarCacheTableCreateCompanionBuilder =
    AiSimilarCacheCompanion Function({
      Value<int> accountId,
      required int streamId,
      required String type,
      required String payloadJson,
      required String sourceHash,
      Value<DateTime> generatedAt,
      Value<int> rowid,
    });
typedef $$AiSimilarCacheTableUpdateCompanionBuilder =
    AiSimilarCacheCompanion Function({
      Value<int> accountId,
      Value<int> streamId,
      Value<String> type,
      Value<String> payloadJson,
      Value<String> sourceHash,
      Value<DateTime> generatedAt,
      Value<int> rowid,
    });

class $$AiSimilarCacheTableFilterComposer
    extends Composer<_$AppDatabase, $AiSimilarCacheTable> {
  $$AiSimilarCacheTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceHash => $composableBuilder(
    column: $table.sourceHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AiSimilarCacheTableOrderingComposer
    extends Composer<_$AppDatabase, $AiSimilarCacheTable> {
  $$AiSimilarCacheTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceHash => $composableBuilder(
    column: $table.sourceHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AiSimilarCacheTableAnnotationComposer
    extends Composer<_$AppDatabase, $AiSimilarCacheTable> {
  $$AiSimilarCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get streamId =>
      $composableBuilder(column: $table.streamId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceHash => $composableBuilder(
    column: $table.sourceHash,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => column,
  );
}

class $$AiSimilarCacheTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AiSimilarCacheTable,
          AiSimilarCacheData,
          $$AiSimilarCacheTableFilterComposer,
          $$AiSimilarCacheTableOrderingComposer,
          $$AiSimilarCacheTableAnnotationComposer,
          $$AiSimilarCacheTableCreateCompanionBuilder,
          $$AiSimilarCacheTableUpdateCompanionBuilder,
          (
            AiSimilarCacheData,
            BaseReferences<
              _$AppDatabase,
              $AiSimilarCacheTable,
              AiSimilarCacheData
            >,
          ),
          AiSimilarCacheData,
          PrefetchHooks Function()
        > {
  $$AiSimilarCacheTableTableManager(
    _$AppDatabase db,
    $AiSimilarCacheTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AiSimilarCacheTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AiSimilarCacheTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AiSimilarCacheTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> streamId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<String> sourceHash = const Value.absent(),
                Value<DateTime> generatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AiSimilarCacheCompanion(
                accountId: accountId,
                streamId: streamId,
                type: type,
                payloadJson: payloadJson,
                sourceHash: sourceHash,
                generatedAt: generatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required int streamId,
                required String type,
                required String payloadJson,
                required String sourceHash,
                Value<DateTime> generatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AiSimilarCacheCompanion.insert(
                accountId: accountId,
                streamId: streamId,
                type: type,
                payloadJson: payloadJson,
                sourceHash: sourceHash,
                generatedAt: generatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AiSimilarCacheTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AiSimilarCacheTable,
      AiSimilarCacheData,
      $$AiSimilarCacheTableFilterComposer,
      $$AiSimilarCacheTableOrderingComposer,
      $$AiSimilarCacheTableAnnotationComposer,
      $$AiSimilarCacheTableCreateCompanionBuilder,
      $$AiSimilarCacheTableUpdateCompanionBuilder,
      (
        AiSimilarCacheData,
        BaseReferences<_$AppDatabase, $AiSimilarCacheTable, AiSimilarCacheData>,
      ),
      AiSimilarCacheData,
      PrefetchHooks Function()
    >;
typedef $$ContentEnrichmentTableCreateCompanionBuilder =
    ContentEnrichmentCompanion Function({
      Value<int> accountId,
      required int streamId,
      required String type,
      Value<String?> genres,
      Value<int?> year,
      Value<String?> moodTags,
      Value<String?> themes,
      Value<String?> contentWarnings,
      Value<String?> ageRating,
      Value<double?> confidence,
      Value<String?> source,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$ContentEnrichmentTableUpdateCompanionBuilder =
    ContentEnrichmentCompanion Function({
      Value<int> accountId,
      Value<int> streamId,
      Value<String> type,
      Value<String?> genres,
      Value<int?> year,
      Value<String?> moodTags,
      Value<String?> themes,
      Value<String?> contentWarnings,
      Value<String?> ageRating,
      Value<double?> confidence,
      Value<String?> source,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ContentEnrichmentTableFilterComposer
    extends Composer<_$AppDatabase, $ContentEnrichmentTable> {
  $$ContentEnrichmentTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genres => $composableBuilder(
    column: $table.genres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moodTags => $composableBuilder(
    column: $table.moodTags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themes => $composableBuilder(
    column: $table.themes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentWarnings => $composableBuilder(
    column: $table.contentWarnings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ageRating => $composableBuilder(
    column: $table.ageRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ContentEnrichmentTableOrderingComposer
    extends Composer<_$AppDatabase, $ContentEnrichmentTable> {
  $$ContentEnrichmentTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genres => $composableBuilder(
    column: $table.genres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moodTags => $composableBuilder(
    column: $table.moodTags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themes => $composableBuilder(
    column: $table.themes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentWarnings => $composableBuilder(
    column: $table.contentWarnings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ageRating => $composableBuilder(
    column: $table.ageRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContentEnrichmentTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContentEnrichmentTable> {
  $$ContentEnrichmentTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get streamId =>
      $composableBuilder(column: $table.streamId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get genres =>
      $composableBuilder(column: $table.genres, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<String> get moodTags =>
      $composableBuilder(column: $table.moodTags, builder: (column) => column);

  GeneratedColumn<String> get themes =>
      $composableBuilder(column: $table.themes, builder: (column) => column);

  GeneratedColumn<String> get contentWarnings => $composableBuilder(
    column: $table.contentWarnings,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ageRating =>
      $composableBuilder(column: $table.ageRating, builder: (column) => column);

  GeneratedColumn<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ContentEnrichmentTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContentEnrichmentTable,
          ContentEnrichmentData,
          $$ContentEnrichmentTableFilterComposer,
          $$ContentEnrichmentTableOrderingComposer,
          $$ContentEnrichmentTableAnnotationComposer,
          $$ContentEnrichmentTableCreateCompanionBuilder,
          $$ContentEnrichmentTableUpdateCompanionBuilder,
          (
            ContentEnrichmentData,
            BaseReferences<
              _$AppDatabase,
              $ContentEnrichmentTable,
              ContentEnrichmentData
            >,
          ),
          ContentEnrichmentData,
          PrefetchHooks Function()
        > {
  $$ContentEnrichmentTableTableManager(
    _$AppDatabase db,
    $ContentEnrichmentTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContentEnrichmentTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContentEnrichmentTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContentEnrichmentTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> streamId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> genres = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<String?> moodTags = const Value.absent(),
                Value<String?> themes = const Value.absent(),
                Value<String?> contentWarnings = const Value.absent(),
                Value<String?> ageRating = const Value.absent(),
                Value<double?> confidence = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContentEnrichmentCompanion(
                accountId: accountId,
                streamId: streamId,
                type: type,
                genres: genres,
                year: year,
                moodTags: moodTags,
                themes: themes,
                contentWarnings: contentWarnings,
                ageRating: ageRating,
                confidence: confidence,
                source: source,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required int streamId,
                required String type,
                Value<String?> genres = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<String?> moodTags = const Value.absent(),
                Value<String?> themes = const Value.absent(),
                Value<String?> contentWarnings = const Value.absent(),
                Value<String?> ageRating = const Value.absent(),
                Value<double?> confidence = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContentEnrichmentCompanion.insert(
                accountId: accountId,
                streamId: streamId,
                type: type,
                genres: genres,
                year: year,
                moodTags: moodTags,
                themes: themes,
                contentWarnings: contentWarnings,
                ageRating: ageRating,
                confidence: confidence,
                source: source,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ContentEnrichmentTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContentEnrichmentTable,
      ContentEnrichmentData,
      $$ContentEnrichmentTableFilterComposer,
      $$ContentEnrichmentTableOrderingComposer,
      $$ContentEnrichmentTableAnnotationComposer,
      $$ContentEnrichmentTableCreateCompanionBuilder,
      $$ContentEnrichmentTableUpdateCompanionBuilder,
      (
        ContentEnrichmentData,
        BaseReferences<
          _$AppDatabase,
          $ContentEnrichmentTable,
          ContentEnrichmentData
        >,
      ),
      ContentEnrichmentData,
      PrefetchHooks Function()
    >;
typedef $$ContentEmbeddingsTableCreateCompanionBuilder =
    ContentEmbeddingsCompanion Function({
      Value<int> accountId,
      required int streamId,
      required String type,
      required Uint8List vector,
      required int dims,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$ContentEmbeddingsTableUpdateCompanionBuilder =
    ContentEmbeddingsCompanion Function({
      Value<int> accountId,
      Value<int> streamId,
      Value<String> type,
      Value<Uint8List> vector,
      Value<int> dims,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ContentEmbeddingsTableFilterComposer
    extends Composer<_$AppDatabase, $ContentEmbeddingsTable> {
  $$ContentEmbeddingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get vector => $composableBuilder(
    column: $table.vector,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dims => $composableBuilder(
    column: $table.dims,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ContentEmbeddingsTableOrderingComposer
    extends Composer<_$AppDatabase, $ContentEmbeddingsTable> {
  $$ContentEmbeddingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get vector => $composableBuilder(
    column: $table.vector,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dims => $composableBuilder(
    column: $table.dims,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContentEmbeddingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContentEmbeddingsTable> {
  $$ContentEmbeddingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get streamId =>
      $composableBuilder(column: $table.streamId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<Uint8List> get vector =>
      $composableBuilder(column: $table.vector, builder: (column) => column);

  GeneratedColumn<int> get dims =>
      $composableBuilder(column: $table.dims, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ContentEmbeddingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContentEmbeddingsTable,
          ContentEmbedding,
          $$ContentEmbeddingsTableFilterComposer,
          $$ContentEmbeddingsTableOrderingComposer,
          $$ContentEmbeddingsTableAnnotationComposer,
          $$ContentEmbeddingsTableCreateCompanionBuilder,
          $$ContentEmbeddingsTableUpdateCompanionBuilder,
          (
            ContentEmbedding,
            BaseReferences<
              _$AppDatabase,
              $ContentEmbeddingsTable,
              ContentEmbedding
            >,
          ),
          ContentEmbedding,
          PrefetchHooks Function()
        > {
  $$ContentEmbeddingsTableTableManager(
    _$AppDatabase db,
    $ContentEmbeddingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContentEmbeddingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContentEmbeddingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContentEmbeddingsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> streamId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<Uint8List> vector = const Value.absent(),
                Value<int> dims = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContentEmbeddingsCompanion(
                accountId: accountId,
                streamId: streamId,
                type: type,
                vector: vector,
                dims: dims,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required int streamId,
                required String type,
                required Uint8List vector,
                required int dims,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContentEmbeddingsCompanion.insert(
                accountId: accountId,
                streamId: streamId,
                type: type,
                vector: vector,
                dims: dims,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ContentEmbeddingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContentEmbeddingsTable,
      ContentEmbedding,
      $$ContentEmbeddingsTableFilterComposer,
      $$ContentEmbeddingsTableOrderingComposer,
      $$ContentEmbeddingsTableAnnotationComposer,
      $$ContentEmbeddingsTableCreateCompanionBuilder,
      $$ContentEmbeddingsTableUpdateCompanionBuilder,
      (
        ContentEmbedding,
        BaseReferences<
          _$AppDatabase,
          $ContentEmbeddingsTable,
          ContentEmbedding
        >,
      ),
      ContentEmbedding,
      PrefetchHooks Function()
    >;
typedef $$SyncTombstonesTableCreateCompanionBuilder =
    SyncTombstonesCompanion Function({
      Value<int> accountId,
      required String entity,
      required int streamId,
      required String streamType,
      Value<int> profileId,
      Value<DateTime> deletedAt,
      Value<int> rowid,
    });
typedef $$SyncTombstonesTableUpdateCompanionBuilder =
    SyncTombstonesCompanion Function({
      Value<int> accountId,
      Value<String> entity,
      Value<int> streamId,
      Value<String> streamType,
      Value<int> profileId,
      Value<DateTime> deletedAt,
      Value<int> rowid,
    });

class $$SyncTombstonesTableFilterComposer
    extends Composer<_$AppDatabase, $SyncTombstonesTable> {
  $$SyncTombstonesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entity => $composableBuilder(
    column: $table.entity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get streamType => $composableBuilder(
    column: $table.streamType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncTombstonesTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncTombstonesTable> {
  $$SyncTombstonesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entity => $composableBuilder(
    column: $table.entity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get streamType => $composableBuilder(
    column: $table.streamType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncTombstonesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncTombstonesTable> {
  $$SyncTombstonesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get entity =>
      $composableBuilder(column: $table.entity, builder: (column) => column);

  GeneratedColumn<int> get streamId =>
      $composableBuilder(column: $table.streamId, builder: (column) => column);

  GeneratedColumn<String> get streamType => $composableBuilder(
    column: $table.streamType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$SyncTombstonesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncTombstonesTable,
          SyncTombstone,
          $$SyncTombstonesTableFilterComposer,
          $$SyncTombstonesTableOrderingComposer,
          $$SyncTombstonesTableAnnotationComposer,
          $$SyncTombstonesTableCreateCompanionBuilder,
          $$SyncTombstonesTableUpdateCompanionBuilder,
          (
            SyncTombstone,
            BaseReferences<_$AppDatabase, $SyncTombstonesTable, SyncTombstone>,
          ),
          SyncTombstone,
          PrefetchHooks Function()
        > {
  $$SyncTombstonesTableTableManager(
    _$AppDatabase db,
    $SyncTombstonesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncTombstonesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncTombstonesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncTombstonesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<String> entity = const Value.absent(),
                Value<int> streamId = const Value.absent(),
                Value<String> streamType = const Value.absent(),
                Value<int> profileId = const Value.absent(),
                Value<DateTime> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncTombstonesCompanion(
                accountId: accountId,
                entity: entity,
                streamId: streamId,
                streamType: streamType,
                profileId: profileId,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required String entity,
                required int streamId,
                required String streamType,
                Value<int> profileId = const Value.absent(),
                Value<DateTime> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncTombstonesCompanion.insert(
                accountId: accountId,
                entity: entity,
                streamId: streamId,
                streamType: streamType,
                profileId: profileId,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncTombstonesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncTombstonesTable,
      SyncTombstone,
      $$SyncTombstonesTableFilterComposer,
      $$SyncTombstonesTableOrderingComposer,
      $$SyncTombstonesTableAnnotationComposer,
      $$SyncTombstonesTableCreateCompanionBuilder,
      $$SyncTombstonesTableUpdateCompanionBuilder,
      (
        SyncTombstone,
        BaseReferences<_$AppDatabase, $SyncTombstonesTable, SyncTombstone>,
      ),
      SyncTombstone,
      PrefetchHooks Function()
    >;
typedef $$CategoryPrefsTableCreateCompanionBuilder =
    CategoryPrefsCompanion Function({
      Value<int> accountId,
      required String categoryId,
      required String type,
      Value<bool> isHidden,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$CategoryPrefsTableUpdateCompanionBuilder =
    CategoryPrefsCompanion Function({
      Value<int> accountId,
      Value<String> categoryId,
      Value<String> type,
      Value<bool> isHidden,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$CategoryPrefsTableFilterComposer
    extends Composer<_$AppDatabase, $CategoryPrefsTable> {
  $$CategoryPrefsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isHidden => $composableBuilder(
    column: $table.isHidden,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CategoryPrefsTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoryPrefsTable> {
  $$CategoryPrefsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isHidden => $composableBuilder(
    column: $table.isHidden,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoryPrefsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoryPrefsTable> {
  $$CategoryPrefsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<bool> get isHidden =>
      $composableBuilder(column: $table.isHidden, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CategoryPrefsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoryPrefsTable,
          CategoryPref,
          $$CategoryPrefsTableFilterComposer,
          $$CategoryPrefsTableOrderingComposer,
          $$CategoryPrefsTableAnnotationComposer,
          $$CategoryPrefsTableCreateCompanionBuilder,
          $$CategoryPrefsTableUpdateCompanionBuilder,
          (
            CategoryPref,
            BaseReferences<_$AppDatabase, $CategoryPrefsTable, CategoryPref>,
          ),
          CategoryPref,
          PrefetchHooks Function()
        > {
  $$CategoryPrefsTableTableManager(_$AppDatabase db, $CategoryPrefsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoryPrefsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoryPrefsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoryPrefsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<bool> isHidden = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoryPrefsCompanion(
                accountId: accountId,
                categoryId: categoryId,
                type: type,
                isHidden: isHidden,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required String categoryId,
                required String type,
                Value<bool> isHidden = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoryPrefsCompanion.insert(
                accountId: accountId,
                categoryId: categoryId,
                type: type,
                isHidden: isHidden,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CategoryPrefsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoryPrefsTable,
      CategoryPref,
      $$CategoryPrefsTableFilterComposer,
      $$CategoryPrefsTableOrderingComposer,
      $$CategoryPrefsTableAnnotationComposer,
      $$CategoryPrefsTableCreateCompanionBuilder,
      $$CategoryPrefsTableUpdateCompanionBuilder,
      (
        CategoryPref,
        BaseReferences<_$AppDatabase, $CategoryPrefsTable, CategoryPref>,
      ),
      CategoryPref,
      PrefetchHooks Function()
    >;
typedef $$BackupRestoreJournalTableCreateCompanionBuilder =
    BackupRestoreJournalCompanion Function({
      Value<int> id,
      required String preferencesJson,
    });
typedef $$BackupRestoreJournalTableUpdateCompanionBuilder =
    BackupRestoreJournalCompanion Function({
      Value<int> id,
      Value<String> preferencesJson,
    });

class $$BackupRestoreJournalTableFilterComposer
    extends Composer<_$AppDatabase, $BackupRestoreJournalTable> {
  $$BackupRestoreJournalTableFilterComposer({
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

  ColumnFilters<String> get preferencesJson => $composableBuilder(
    column: $table.preferencesJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BackupRestoreJournalTableOrderingComposer
    extends Composer<_$AppDatabase, $BackupRestoreJournalTable> {
  $$BackupRestoreJournalTableOrderingComposer({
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

  ColumnOrderings<String> get preferencesJson => $composableBuilder(
    column: $table.preferencesJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BackupRestoreJournalTableAnnotationComposer
    extends Composer<_$AppDatabase, $BackupRestoreJournalTable> {
  $$BackupRestoreJournalTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get preferencesJson => $composableBuilder(
    column: $table.preferencesJson,
    builder: (column) => column,
  );
}

class $$BackupRestoreJournalTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BackupRestoreJournalTable,
          BackupRestoreJournalData,
          $$BackupRestoreJournalTableFilterComposer,
          $$BackupRestoreJournalTableOrderingComposer,
          $$BackupRestoreJournalTableAnnotationComposer,
          $$BackupRestoreJournalTableCreateCompanionBuilder,
          $$BackupRestoreJournalTableUpdateCompanionBuilder,
          (
            BackupRestoreJournalData,
            BaseReferences<
              _$AppDatabase,
              $BackupRestoreJournalTable,
              BackupRestoreJournalData
            >,
          ),
          BackupRestoreJournalData,
          PrefetchHooks Function()
        > {
  $$BackupRestoreJournalTableTableManager(
    _$AppDatabase db,
    $BackupRestoreJournalTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BackupRestoreJournalTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BackupRestoreJournalTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$BackupRestoreJournalTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> preferencesJson = const Value.absent(),
              }) => BackupRestoreJournalCompanion(
                id: id,
                preferencesJson: preferencesJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String preferencesJson,
              }) => BackupRestoreJournalCompanion.insert(
                id: id,
                preferencesJson: preferencesJson,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BackupRestoreJournalTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BackupRestoreJournalTable,
      BackupRestoreJournalData,
      $$BackupRestoreJournalTableFilterComposer,
      $$BackupRestoreJournalTableOrderingComposer,
      $$BackupRestoreJournalTableAnnotationComposer,
      $$BackupRestoreJournalTableCreateCompanionBuilder,
      $$BackupRestoreJournalTableUpdateCompanionBuilder,
      (
        BackupRestoreJournalData,
        BaseReferences<
          _$AppDatabase,
          $BackupRestoreJournalTable,
          BackupRestoreJournalData
        >,
      ),
      BackupRestoreJournalData,
      PrefetchHooks Function()
    >;
typedef $$M3uIdentitiesTableCreateCompanionBuilder =
    M3uIdentitiesCompanion Function({
      Value<int> accountId,
      required int streamId,
      required String type,
      required String sourceKey,
      required String sourceUrl,
      Value<int> rowid,
    });
typedef $$M3uIdentitiesTableUpdateCompanionBuilder =
    M3uIdentitiesCompanion Function({
      Value<int> accountId,
      Value<int> streamId,
      Value<String> type,
      Value<String> sourceKey,
      Value<String> sourceUrl,
      Value<int> rowid,
    });

class $$M3uIdentitiesTableFilterComposer
    extends Composer<_$AppDatabase, $M3uIdentitiesTable> {
  $$M3uIdentitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceKey => $composableBuilder(
    column: $table.sourceKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnFilters(column),
  );
}

class $$M3uIdentitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $M3uIdentitiesTable> {
  $$M3uIdentitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streamId => $composableBuilder(
    column: $table.streamId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceKey => $composableBuilder(
    column: $table.sourceKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$M3uIdentitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $M3uIdentitiesTable> {
  $$M3uIdentitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<int> get streamId =>
      $composableBuilder(column: $table.streamId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get sourceKey =>
      $composableBuilder(column: $table.sourceKey, builder: (column) => column);

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);
}

class $$M3uIdentitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $M3uIdentitiesTable,
          M3uIdentity,
          $$M3uIdentitiesTableFilterComposer,
          $$M3uIdentitiesTableOrderingComposer,
          $$M3uIdentitiesTableAnnotationComposer,
          $$M3uIdentitiesTableCreateCompanionBuilder,
          $$M3uIdentitiesTableUpdateCompanionBuilder,
          (
            M3uIdentity,
            BaseReferences<_$AppDatabase, $M3uIdentitiesTable, M3uIdentity>,
          ),
          M3uIdentity,
          PrefetchHooks Function()
        > {
  $$M3uIdentitiesTableTableManager(_$AppDatabase db, $M3uIdentitiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$M3uIdentitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$M3uIdentitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$M3uIdentitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                Value<int> streamId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> sourceKey = const Value.absent(),
                Value<String> sourceUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => M3uIdentitiesCompanion(
                accountId: accountId,
                streamId: streamId,
                type: type,
                sourceKey: sourceKey,
                sourceUrl: sourceUrl,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> accountId = const Value.absent(),
                required int streamId,
                required String type,
                required String sourceKey,
                required String sourceUrl,
                Value<int> rowid = const Value.absent(),
              }) => M3uIdentitiesCompanion.insert(
                accountId: accountId,
                streamId: streamId,
                type: type,
                sourceKey: sourceKey,
                sourceUrl: sourceUrl,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$M3uIdentitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $M3uIdentitiesTable,
      M3uIdentity,
      $$M3uIdentitiesTableFilterComposer,
      $$M3uIdentitiesTableOrderingComposer,
      $$M3uIdentitiesTableAnnotationComposer,
      $$M3uIdentitiesTableCreateCompanionBuilder,
      $$M3uIdentitiesTableUpdateCompanionBuilder,
      (
        M3uIdentity,
        BaseReferences<_$AppDatabase, $M3uIdentitiesTable, M3uIdentity>,
      ),
      M3uIdentity,
      PrefetchHooks Function()
    >;
typedef $$WorkEnrichmentTableCreateCompanionBuilder =
    WorkEnrichmentCompanion Function({
      required String workKey,
      required String type,
      required String title,
      Value<String?> originalTitle,
      Value<int?> year,
      Value<String?> genreIds,
      Value<String?> moods,
      Value<String?> themes,
      Value<String?> keywords,
      Value<String?> director,
      Value<String?> castNames,
      Value<String?> franchise,
      Value<int?> franchiseOrder,
      Value<int?> warnViolence,
      Value<int?> warnSex,
      Value<int?> warnLanguage,
      Value<int?> warnFear,
      Value<String?> ageRating,
      Value<String?> summary,
      Value<String?> summaryLang,
      Value<double?> confidence,
      Value<String> source,
      Value<bool> userEdited,
      Value<String?> model,
      Value<int> schemaVersion,
      Value<String?> deviceId,
      Value<DateTime> updatedAt,
      Value<int> changedAt,
      Value<int> rowid,
    });
typedef $$WorkEnrichmentTableUpdateCompanionBuilder =
    WorkEnrichmentCompanion Function({
      Value<String> workKey,
      Value<String> type,
      Value<String> title,
      Value<String?> originalTitle,
      Value<int?> year,
      Value<String?> genreIds,
      Value<String?> moods,
      Value<String?> themes,
      Value<String?> keywords,
      Value<String?> director,
      Value<String?> castNames,
      Value<String?> franchise,
      Value<int?> franchiseOrder,
      Value<int?> warnViolence,
      Value<int?> warnSex,
      Value<int?> warnLanguage,
      Value<int?> warnFear,
      Value<String?> ageRating,
      Value<String?> summary,
      Value<String?> summaryLang,
      Value<double?> confidence,
      Value<String> source,
      Value<bool> userEdited,
      Value<String?> model,
      Value<int> schemaVersion,
      Value<String?> deviceId,
      Value<DateTime> updatedAt,
      Value<int> changedAt,
      Value<int> rowid,
    });

class $$WorkEnrichmentTableFilterComposer
    extends Composer<_$AppDatabase, $WorkEnrichmentTable> {
  $$WorkEnrichmentTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get workKey => $composableBuilder(
    column: $table.workKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalTitle => $composableBuilder(
    column: $table.originalTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genreIds => $composableBuilder(
    column: $table.genreIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moods => $composableBuilder(
    column: $table.moods,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themes => $composableBuilder(
    column: $table.themes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keywords => $composableBuilder(
    column: $table.keywords,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get director => $composableBuilder(
    column: $table.director,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get castNames => $composableBuilder(
    column: $table.castNames,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get franchise => $composableBuilder(
    column: $table.franchise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get franchiseOrder => $composableBuilder(
    column: $table.franchiseOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get warnViolence => $composableBuilder(
    column: $table.warnViolence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get warnSex => $composableBuilder(
    column: $table.warnSex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get warnLanguage => $composableBuilder(
    column: $table.warnLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get warnFear => $composableBuilder(
    column: $table.warnFear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ageRating => $composableBuilder(
    column: $table.ageRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summaryLang => $composableBuilder(
    column: $table.summaryLang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get userEdited => $composableBuilder(
    column: $table.userEdited,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WorkEnrichmentTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkEnrichmentTable> {
  $$WorkEnrichmentTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get workKey => $composableBuilder(
    column: $table.workKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalTitle => $composableBuilder(
    column: $table.originalTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genreIds => $composableBuilder(
    column: $table.genreIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moods => $composableBuilder(
    column: $table.moods,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themes => $composableBuilder(
    column: $table.themes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keywords => $composableBuilder(
    column: $table.keywords,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get director => $composableBuilder(
    column: $table.director,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get castNames => $composableBuilder(
    column: $table.castNames,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get franchise => $composableBuilder(
    column: $table.franchise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get franchiseOrder => $composableBuilder(
    column: $table.franchiseOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get warnViolence => $composableBuilder(
    column: $table.warnViolence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get warnSex => $composableBuilder(
    column: $table.warnSex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get warnLanguage => $composableBuilder(
    column: $table.warnLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get warnFear => $composableBuilder(
    column: $table.warnFear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ageRating => $composableBuilder(
    column: $table.ageRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summaryLang => $composableBuilder(
    column: $table.summaryLang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get userEdited => $composableBuilder(
    column: $table.userEdited,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkEnrichmentTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkEnrichmentTable> {
  $$WorkEnrichmentTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get workKey =>
      $composableBuilder(column: $table.workKey, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get originalTitle => $composableBuilder(
    column: $table.originalTitle,
    builder: (column) => column,
  );

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<String> get genreIds =>
      $composableBuilder(column: $table.genreIds, builder: (column) => column);

  GeneratedColumn<String> get moods =>
      $composableBuilder(column: $table.moods, builder: (column) => column);

  GeneratedColumn<String> get themes =>
      $composableBuilder(column: $table.themes, builder: (column) => column);

  GeneratedColumn<String> get keywords =>
      $composableBuilder(column: $table.keywords, builder: (column) => column);

  GeneratedColumn<String> get director =>
      $composableBuilder(column: $table.director, builder: (column) => column);

  GeneratedColumn<String> get castNames =>
      $composableBuilder(column: $table.castNames, builder: (column) => column);

  GeneratedColumn<String> get franchise =>
      $composableBuilder(column: $table.franchise, builder: (column) => column);

  GeneratedColumn<int> get franchiseOrder => $composableBuilder(
    column: $table.franchiseOrder,
    builder: (column) => column,
  );

  GeneratedColumn<int> get warnViolence => $composableBuilder(
    column: $table.warnViolence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get warnSex =>
      $composableBuilder(column: $table.warnSex, builder: (column) => column);

  GeneratedColumn<int> get warnLanguage => $composableBuilder(
    column: $table.warnLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<int> get warnFear =>
      $composableBuilder(column: $table.warnFear, builder: (column) => column);

  GeneratedColumn<String> get ageRating =>
      $composableBuilder(column: $table.ageRating, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<String> get summaryLang => $composableBuilder(
    column: $table.summaryLang,
    builder: (column) => column,
  );

  GeneratedColumn<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<bool> get userEdited => $composableBuilder(
    column: $table.userEdited,
    builder: (column) => column,
  );

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);
}

class $$WorkEnrichmentTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkEnrichmentTable,
          WorkEnrichmentData,
          $$WorkEnrichmentTableFilterComposer,
          $$WorkEnrichmentTableOrderingComposer,
          $$WorkEnrichmentTableAnnotationComposer,
          $$WorkEnrichmentTableCreateCompanionBuilder,
          $$WorkEnrichmentTableUpdateCompanionBuilder,
          (
            WorkEnrichmentData,
            BaseReferences<
              _$AppDatabase,
              $WorkEnrichmentTable,
              WorkEnrichmentData
            >,
          ),
          WorkEnrichmentData,
          PrefetchHooks Function()
        > {
  $$WorkEnrichmentTableTableManager(
    _$AppDatabase db,
    $WorkEnrichmentTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkEnrichmentTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkEnrichmentTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkEnrichmentTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> workKey = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> originalTitle = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<String?> genreIds = const Value.absent(),
                Value<String?> moods = const Value.absent(),
                Value<String?> themes = const Value.absent(),
                Value<String?> keywords = const Value.absent(),
                Value<String?> director = const Value.absent(),
                Value<String?> castNames = const Value.absent(),
                Value<String?> franchise = const Value.absent(),
                Value<int?> franchiseOrder = const Value.absent(),
                Value<int?> warnViolence = const Value.absent(),
                Value<int?> warnSex = const Value.absent(),
                Value<int?> warnLanguage = const Value.absent(),
                Value<int?> warnFear = const Value.absent(),
                Value<String?> ageRating = const Value.absent(),
                Value<String?> summary = const Value.absent(),
                Value<String?> summaryLang = const Value.absent(),
                Value<double?> confidence = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<bool> userEdited = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkEnrichmentCompanion(
                workKey: workKey,
                type: type,
                title: title,
                originalTitle: originalTitle,
                year: year,
                genreIds: genreIds,
                moods: moods,
                themes: themes,
                keywords: keywords,
                director: director,
                castNames: castNames,
                franchise: franchise,
                franchiseOrder: franchiseOrder,
                warnViolence: warnViolence,
                warnSex: warnSex,
                warnLanguage: warnLanguage,
                warnFear: warnFear,
                ageRating: ageRating,
                summary: summary,
                summaryLang: summaryLang,
                confidence: confidence,
                source: source,
                userEdited: userEdited,
                model: model,
                schemaVersion: schemaVersion,
                deviceId: deviceId,
                updatedAt: updatedAt,
                changedAt: changedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String workKey,
                required String type,
                required String title,
                Value<String?> originalTitle = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<String?> genreIds = const Value.absent(),
                Value<String?> moods = const Value.absent(),
                Value<String?> themes = const Value.absent(),
                Value<String?> keywords = const Value.absent(),
                Value<String?> director = const Value.absent(),
                Value<String?> castNames = const Value.absent(),
                Value<String?> franchise = const Value.absent(),
                Value<int?> franchiseOrder = const Value.absent(),
                Value<int?> warnViolence = const Value.absent(),
                Value<int?> warnSex = const Value.absent(),
                Value<int?> warnLanguage = const Value.absent(),
                Value<int?> warnFear = const Value.absent(),
                Value<String?> ageRating = const Value.absent(),
                Value<String?> summary = const Value.absent(),
                Value<String?> summaryLang = const Value.absent(),
                Value<double?> confidence = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<bool> userEdited = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkEnrichmentCompanion.insert(
                workKey: workKey,
                type: type,
                title: title,
                originalTitle: originalTitle,
                year: year,
                genreIds: genreIds,
                moods: moods,
                themes: themes,
                keywords: keywords,
                director: director,
                castNames: castNames,
                franchise: franchise,
                franchiseOrder: franchiseOrder,
                warnViolence: warnViolence,
                warnSex: warnSex,
                warnLanguage: warnLanguage,
                warnFear: warnFear,
                ageRating: ageRating,
                summary: summary,
                summaryLang: summaryLang,
                confidence: confidence,
                source: source,
                userEdited: userEdited,
                model: model,
                schemaVersion: schemaVersion,
                deviceId: deviceId,
                updatedAt: updatedAt,
                changedAt: changedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WorkEnrichmentTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkEnrichmentTable,
      WorkEnrichmentData,
      $$WorkEnrichmentTableFilterComposer,
      $$WorkEnrichmentTableOrderingComposer,
      $$WorkEnrichmentTableAnnotationComposer,
      $$WorkEnrichmentTableCreateCompanionBuilder,
      $$WorkEnrichmentTableUpdateCompanionBuilder,
      (
        WorkEnrichmentData,
        BaseReferences<_$AppDatabase, $WorkEnrichmentTable, WorkEnrichmentData>,
      ),
      WorkEnrichmentData,
      PrefetchHooks Function()
    >;
typedef $$WorkSimilarTableCreateCompanionBuilder =
    WorkSimilarCompanion Function({
      required String workKey,
      required String similarKey,
      required double score,
      required int rank,
      Value<String?> basis,
      required int sourceStamp,
      required int computedAt,
      Value<int> rowid,
    });
typedef $$WorkSimilarTableUpdateCompanionBuilder =
    WorkSimilarCompanion Function({
      Value<String> workKey,
      Value<String> similarKey,
      Value<double> score,
      Value<int> rank,
      Value<String?> basis,
      Value<int> sourceStamp,
      Value<int> computedAt,
      Value<int> rowid,
    });

class $$WorkSimilarTableFilterComposer
    extends Composer<_$AppDatabase, $WorkSimilarTable> {
  $$WorkSimilarTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get workKey => $composableBuilder(
    column: $table.workKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get similarKey => $composableBuilder(
    column: $table.similarKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rank => $composableBuilder(
    column: $table.rank,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get basis => $composableBuilder(
    column: $table.basis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceStamp => $composableBuilder(
    column: $table.sourceStamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get computedAt => $composableBuilder(
    column: $table.computedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WorkSimilarTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkSimilarTable> {
  $$WorkSimilarTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get workKey => $composableBuilder(
    column: $table.workKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get similarKey => $composableBuilder(
    column: $table.similarKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rank => $composableBuilder(
    column: $table.rank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get basis => $composableBuilder(
    column: $table.basis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceStamp => $composableBuilder(
    column: $table.sourceStamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get computedAt => $composableBuilder(
    column: $table.computedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkSimilarTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkSimilarTable> {
  $$WorkSimilarTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get workKey =>
      $composableBuilder(column: $table.workKey, builder: (column) => column);

  GeneratedColumn<String> get similarKey => $composableBuilder(
    column: $table.similarKey,
    builder: (column) => column,
  );

  GeneratedColumn<double> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<int> get rank =>
      $composableBuilder(column: $table.rank, builder: (column) => column);

  GeneratedColumn<String> get basis =>
      $composableBuilder(column: $table.basis, builder: (column) => column);

  GeneratedColumn<int> get sourceStamp => $composableBuilder(
    column: $table.sourceStamp,
    builder: (column) => column,
  );

  GeneratedColumn<int> get computedAt => $composableBuilder(
    column: $table.computedAt,
    builder: (column) => column,
  );
}

class $$WorkSimilarTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkSimilarTable,
          WorkSimilarData,
          $$WorkSimilarTableFilterComposer,
          $$WorkSimilarTableOrderingComposer,
          $$WorkSimilarTableAnnotationComposer,
          $$WorkSimilarTableCreateCompanionBuilder,
          $$WorkSimilarTableUpdateCompanionBuilder,
          (
            WorkSimilarData,
            BaseReferences<_$AppDatabase, $WorkSimilarTable, WorkSimilarData>,
          ),
          WorkSimilarData,
          PrefetchHooks Function()
        > {
  $$WorkSimilarTableTableManager(_$AppDatabase db, $WorkSimilarTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkSimilarTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkSimilarTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkSimilarTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> workKey = const Value.absent(),
                Value<String> similarKey = const Value.absent(),
                Value<double> score = const Value.absent(),
                Value<int> rank = const Value.absent(),
                Value<String?> basis = const Value.absent(),
                Value<int> sourceStamp = const Value.absent(),
                Value<int> computedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkSimilarCompanion(
                workKey: workKey,
                similarKey: similarKey,
                score: score,
                rank: rank,
                basis: basis,
                sourceStamp: sourceStamp,
                computedAt: computedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String workKey,
                required String similarKey,
                required double score,
                required int rank,
                Value<String?> basis = const Value.absent(),
                required int sourceStamp,
                required int computedAt,
                Value<int> rowid = const Value.absent(),
              }) => WorkSimilarCompanion.insert(
                workKey: workKey,
                similarKey: similarKey,
                score: score,
                rank: rank,
                basis: basis,
                sourceStamp: sourceStamp,
                computedAt: computedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WorkSimilarTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkSimilarTable,
      WorkSimilarData,
      $$WorkSimilarTableFilterComposer,
      $$WorkSimilarTableOrderingComposer,
      $$WorkSimilarTableAnnotationComposer,
      $$WorkSimilarTableCreateCompanionBuilder,
      $$WorkSimilarTableUpdateCompanionBuilder,
      (
        WorkSimilarData,
        BaseReferences<_$AppDatabase, $WorkSimilarTable, WorkSimilarData>,
      ),
      WorkSimilarData,
      PrefetchHooks Function()
    >;
typedef $$AiListsTableCreateCompanionBuilder =
    AiListsCompanion Function({
      required String id,
      required String title,
      required String prompt,
      Value<String> kind,
      Value<bool> pinned,
      Value<bool> deleted,
      Value<String?> model,
      Value<String?> deviceId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$AiListsTableUpdateCompanionBuilder =
    AiListsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> prompt,
      Value<String> kind,
      Value<bool> pinned,
      Value<bool> deleted,
      Value<String?> model,
      Value<String?> deviceId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$AiListsTableFilterComposer
    extends Composer<_$AppDatabase, $AiListsTable> {
  $$AiListsTableFilterComposer({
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

  ColumnFilters<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pinned => $composableBuilder(
    column: $table.pinned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AiListsTableOrderingComposer
    extends Composer<_$AppDatabase, $AiListsTable> {
  $$AiListsTableOrderingComposer({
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

  ColumnOrderings<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pinned => $composableBuilder(
    column: $table.pinned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AiListsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AiListsTable> {
  $$AiListsTableAnnotationComposer({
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

  GeneratedColumn<String> get prompt =>
      $composableBuilder(column: $table.prompt, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<bool> get pinned =>
      $composableBuilder(column: $table.pinned, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AiListsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AiListsTable,
          AiList,
          $$AiListsTableFilterComposer,
          $$AiListsTableOrderingComposer,
          $$AiListsTableAnnotationComposer,
          $$AiListsTableCreateCompanionBuilder,
          $$AiListsTableUpdateCompanionBuilder,
          (AiList, BaseReferences<_$AppDatabase, $AiListsTable, AiList>),
          AiList,
          PrefetchHooks Function()
        > {
  $$AiListsTableTableManager(_$AppDatabase db, $AiListsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AiListsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AiListsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AiListsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> prompt = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<bool> pinned = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AiListsCompanion(
                id: id,
                title: title,
                prompt: prompt,
                kind: kind,
                pinned: pinned,
                deleted: deleted,
                model: model,
                deviceId: deviceId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String prompt,
                Value<String> kind = const Value.absent(),
                Value<bool> pinned = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AiListsCompanion.insert(
                id: id,
                title: title,
                prompt: prompt,
                kind: kind,
                pinned: pinned,
                deleted: deleted,
                model: model,
                deviceId: deviceId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AiListsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AiListsTable,
      AiList,
      $$AiListsTableFilterComposer,
      $$AiListsTableOrderingComposer,
      $$AiListsTableAnnotationComposer,
      $$AiListsTableCreateCompanionBuilder,
      $$AiListsTableUpdateCompanionBuilder,
      (AiList, BaseReferences<_$AppDatabase, $AiListsTable, AiList>),
      AiList,
      PrefetchHooks Function()
    >;
typedef $$AiListItemsTableCreateCompanionBuilder =
    AiListItemsCompanion Function({
      required String listId,
      required String workKey,
      required int position,
      Value<String?> reason,
      Value<int> rowid,
    });
typedef $$AiListItemsTableUpdateCompanionBuilder =
    AiListItemsCompanion Function({
      Value<String> listId,
      Value<String> workKey,
      Value<int> position,
      Value<String?> reason,
      Value<int> rowid,
    });

class $$AiListItemsTableFilterComposer
    extends Composer<_$AppDatabase, $AiListItemsTable> {
  $$AiListItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get listId => $composableBuilder(
    column: $table.listId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get workKey => $composableBuilder(
    column: $table.workKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AiListItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $AiListItemsTable> {
  $$AiListItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get listId => $composableBuilder(
    column: $table.listId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get workKey => $composableBuilder(
    column: $table.workKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AiListItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AiListItemsTable> {
  $$AiListItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get listId =>
      $composableBuilder(column: $table.listId, builder: (column) => column);

  GeneratedColumn<String> get workKey =>
      $composableBuilder(column: $table.workKey, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);
}

class $$AiListItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AiListItemsTable,
          AiListItem,
          $$AiListItemsTableFilterComposer,
          $$AiListItemsTableOrderingComposer,
          $$AiListItemsTableAnnotationComposer,
          $$AiListItemsTableCreateCompanionBuilder,
          $$AiListItemsTableUpdateCompanionBuilder,
          (
            AiListItem,
            BaseReferences<_$AppDatabase, $AiListItemsTable, AiListItem>,
          ),
          AiListItem,
          PrefetchHooks Function()
        > {
  $$AiListItemsTableTableManager(_$AppDatabase db, $AiListItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AiListItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AiListItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AiListItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> listId = const Value.absent(),
                Value<String> workKey = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AiListItemsCompanion(
                listId: listId,
                workKey: workKey,
                position: position,
                reason: reason,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String listId,
                required String workKey,
                required int position,
                Value<String?> reason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AiListItemsCompanion.insert(
                listId: listId,
                workKey: workKey,
                position: position,
                reason: reason,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AiListItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AiListItemsTable,
      AiListItem,
      $$AiListItemsTableFilterComposer,
      $$AiListItemsTableOrderingComposer,
      $$AiListItemsTableAnnotationComposer,
      $$AiListItemsTableCreateCompanionBuilder,
      $$AiListItemsTableUpdateCompanionBuilder,
      (
        AiListItem,
        BaseReferences<_$AppDatabase, $AiListItemsTable, AiListItem>,
      ),
      AiListItem,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db, _db.accounts);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$ChannelsTableTableManager get channels =>
      $$ChannelsTableTableManager(_db, _db.channels);
  $$ProgramsTableTableManager get programs =>
      $$ProgramsTableTableManager(_db, _db.programs);
  $$PlaybackProgressTableTableManager get playbackProgress =>
      $$PlaybackProgressTableTableManager(_db, _db.playbackProgress);
  $$FavoritesTableTableManager get favorites =>
      $$FavoritesTableTableManager(_db, _db.favorites);
  $$WatchlistTableTableManager get watchlist =>
      $$WatchlistTableTableManager(_db, _db.watchlist);
  $$SeriesTrackingTableTableManager get seriesTracking =>
      $$SeriesTrackingTableTableManager(_db, _db.seriesTracking);
  $$IntroMarkersTableTableManager get introMarkers =>
      $$IntroMarkersTableTableManager(_db, _db.introMarkers);
  $$PlotAiCacheTableTableManager get plotAiCache =>
      $$PlotAiCacheTableTableManager(_db, _db.plotAiCache);
  $$PersonalizedPicksCacheTableTableManager get personalizedPicksCache =>
      $$PersonalizedPicksCacheTableTableManager(
        _db,
        _db.personalizedPicksCache,
      );
  $$AiCallLogsTableTableManager get aiCallLogs =>
      $$AiCallLogsTableTableManager(_db, _db.aiCallLogs);
  $$AiFeedbackTableTableManager get aiFeedback =>
      $$AiFeedbackTableTableManager(_db, _db.aiFeedback);
  $$SearchHistoryTableTableManager get searchHistory =>
      $$SearchHistoryTableTableManager(_db, _db.searchHistory);
  $$AiSimilarCacheTableTableManager get aiSimilarCache =>
      $$AiSimilarCacheTableTableManager(_db, _db.aiSimilarCache);
  $$ContentEnrichmentTableTableManager get contentEnrichment =>
      $$ContentEnrichmentTableTableManager(_db, _db.contentEnrichment);
  $$ContentEmbeddingsTableTableManager get contentEmbeddings =>
      $$ContentEmbeddingsTableTableManager(_db, _db.contentEmbeddings);
  $$SyncTombstonesTableTableManager get syncTombstones =>
      $$SyncTombstonesTableTableManager(_db, _db.syncTombstones);
  $$CategoryPrefsTableTableManager get categoryPrefs =>
      $$CategoryPrefsTableTableManager(_db, _db.categoryPrefs);
  $$BackupRestoreJournalTableTableManager get backupRestoreJournal =>
      $$BackupRestoreJournalTableTableManager(_db, _db.backupRestoreJournal);
  $$M3uIdentitiesTableTableManager get m3uIdentities =>
      $$M3uIdentitiesTableTableManager(_db, _db.m3uIdentities);
  $$WorkEnrichmentTableTableManager get workEnrichment =>
      $$WorkEnrichmentTableTableManager(_db, _db.workEnrichment);
  $$WorkSimilarTableTableManager get workSimilar =>
      $$WorkSimilarTableTableManager(_db, _db.workSimilar);
  $$AiListsTableTableManager get aiLists =>
      $$AiListsTableTableManager(_db, _db.aiLists);
  $$AiListItemsTableTableManager get aiListItems =>
      $$AiListItemsTableTableManager(_db, _db.aiListItems);
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appDatabase)
final appDatabaseProvider = AppDatabaseProvider._();

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'80f0ca8b0305f4d0507c18711a45a73053606622';
