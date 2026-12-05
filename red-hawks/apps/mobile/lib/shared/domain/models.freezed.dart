// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppUser {
  String get id;
  String get tenantId;
  String get displayName;
  String get email;
  String get preferredLocale;
  String get timeZone;
  List<String> get roles;

  /// Create a copy of AppUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AppUserCopyWith<AppUser> get copyWith =>
      _$AppUserCopyWithImpl<AppUser>(this as AppUser, _$identity);

  /// Serializes this AppUser to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as AppUser;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppUser &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.tenantId, _this.tenantId) ||
                other.tenantId == _this.tenantId) &&
            (identical(other.displayName, _this.displayName) ||
                other.displayName == _this.displayName) &&
            (identical(other.email, _this.email) ||
                other.email == _this.email) &&
            (identical(other.preferredLocale, _this.preferredLocale) ||
                other.preferredLocale == _this.preferredLocale) &&
            (identical(other.timeZone, _this.timeZone) ||
                other.timeZone == _this.timeZone) &&
            const DeepCollectionEquality().equals(other.roles, _this.roles));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as AppUser;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.tenantId,
      _this.displayName,
      _this.email,
      _this.preferredLocale,
      _this.timeZone,
      const DeepCollectionEquality().hash(_this.roles),
    );
  }

  @override
  String toString() {
    final _this = this as AppUser;
    return 'AppUser(id: ${_this.id}, tenantId: ${_this.tenantId}, displayName: ${_this.displayName}, email: ${_this.email}, preferredLocale: ${_this.preferredLocale}, timeZone: ${_this.timeZone}, roles: ${_this.roles})';
  }
}

/// @nodoc
abstract mixin class $AppUserCopyWith<$Res> {
  factory $AppUserCopyWith(AppUser value, $Res Function(AppUser) _then) =
      _$AppUserCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String tenantId,
    String displayName,
    String email,
    String preferredLocale,
    String timeZone,
    List<String> roles,
  });
}

/// @nodoc
class _$AppUserCopyWithImpl<$Res> implements $AppUserCopyWith<$Res> {
  _$AppUserCopyWithImpl(this._self, this._then);

  final AppUser _self;
  final $Res Function(AppUser) _then;

  /// Create a copy of AppUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tenantId = null,
    Object? displayName = null,
    Object? email = null,
    Object? preferredLocale = null,
    Object? timeZone = null,
    Object? roles = null,
  }) {
    return _then(
      AppUser(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        tenantId: null == tenantId
            ? _self.tenantId
            : tenantId // ignore: cast_nullable_to_non_nullable
                  as String,
        displayName: null == displayName
            ? _self.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        preferredLocale: null == preferredLocale
            ? _self.preferredLocale
            : preferredLocale // ignore: cast_nullable_to_non_nullable
                  as String,
        timeZone: null == timeZone
            ? _self.timeZone
            : timeZone // ignore: cast_nullable_to_non_nullable
                  as String,
        roles: null == roles
            ? _self.roles
            : roles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [AppUser].
extension AppUserPatterns on AppUser {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AppUser value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AppUser() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AppUser value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AppUser():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AppUser value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AppUser() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String id,
      String tenantId,
      String displayName,
      String email,
      String preferredLocale,
      String timeZone,
      List<String> roles,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AppUser() when $default != null:
        return $default(
          _that.id,
          _that.tenantId,
          _that.displayName,
          _that.email,
          _that.preferredLocale,
          _that.timeZone,
          _that.roles,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String id,
      String tenantId,
      String displayName,
      String email,
      String preferredLocale,
      String timeZone,
      List<String> roles,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AppUser():
        return $default(
          _that.id,
          _that.tenantId,
          _that.displayName,
          _that.email,
          _that.preferredLocale,
          _that.timeZone,
          _that.roles,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String id,
      String tenantId,
      String displayName,
      String email,
      String preferredLocale,
      String timeZone,
      List<String> roles,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AppUser() when $default != null:
        return $default(
          _that.id,
          _that.tenantId,
          _that.displayName,
          _that.email,
          _that.preferredLocale,
          _that.timeZone,
          _that.roles,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AppUser implements AppUser {
  const _AppUser({
    required this.id,
    required this.tenantId,
    required this.displayName,
    required this.email,
    required this.preferredLocale,
    required this.timeZone,
    List<String> roles = const <String>[],
  }) : _roles = roles;
  factory _AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);

  @override
  final String id;
  @override
  final String tenantId;
  @override
  final String displayName;
  @override
  final String email;
  @override
  final String preferredLocale;
  @override
  final String timeZone;
  final List<String> _roles;
  @override
  @JsonKey()
  List<String> get roles {
    if (_roles is EqualUnmodifiableListView) return _roles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_roles);
  }

  /// Create a copy of AppUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AppUserCopyWith<_AppUser> get copyWith =>
      __$AppUserCopyWithImpl<_AppUser>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AppUserToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AppUser &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.tenantId, tenantId) ||
                other.tenantId == tenantId) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.preferredLocale, preferredLocale) ||
                other.preferredLocale == preferredLocale) &&
            (identical(other.timeZone, timeZone) ||
                other.timeZone == timeZone) &&
            const DeepCollectionEquality().equals(other.roles, _roles));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      id,
      tenantId,
      displayName,
      email,
      preferredLocale,
      timeZone,
      const DeepCollectionEquality().hash(_roles),
    );
  }

  @override
  String toString() {
    return 'AppUser(id: $id, tenantId: $tenantId, displayName: $displayName, email: $email, preferredLocale: $preferredLocale, timeZone: $timeZone, roles: $roles)';
  }
}

/// @nodoc
abstract mixin class _$AppUserCopyWith<$Res> implements $AppUserCopyWith<$Res> {
  factory _$AppUserCopyWith(_AppUser value, $Res Function(_AppUser) _then) =
      __$AppUserCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String tenantId,
    String displayName,
    String email,
    String preferredLocale,
    String timeZone,
    List<String> roles,
  });
}

/// @nodoc
class __$AppUserCopyWithImpl<$Res> implements _$AppUserCopyWith<$Res> {
  __$AppUserCopyWithImpl(this._self, this._then);

  final _AppUser _self;
  final $Res Function(_AppUser) _then;

  /// Create a copy of AppUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? tenantId = null,
    Object? displayName = null,
    Object? email = null,
    Object? preferredLocale = null,
    Object? timeZone = null,
    Object? roles = null,
  }) {
    return _then(
      _AppUser(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        tenantId: null == tenantId
            ? _self.tenantId
            : tenantId // ignore: cast_nullable_to_non_nullable
                  as String,
        displayName: null == displayName
            ? _self.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _self.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        preferredLocale: null == preferredLocale
            ? _self.preferredLocale
            : preferredLocale // ignore: cast_nullable_to_non_nullable
                  as String,
        timeZone: null == timeZone
            ? _self.timeZone
            : timeZone // ignore: cast_nullable_to_non_nullable
                  as String,
        roles: null == roles
            ? _self._roles
            : roles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
mixin _$AuthSession {
  AppUser get user;
  DateTime get accessTokenExpiresAt;

  /// Create a copy of AuthSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AuthSessionCopyWith<AuthSession> get copyWith =>
      _$AuthSessionCopyWithImpl<AuthSession>(this as AuthSession, _$identity);

  /// Serializes this AuthSession to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as AuthSession;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AuthSession &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(
                  other.accessTokenExpiresAt,
                  _this.accessTokenExpiresAt,
                ) ||
                other.accessTokenExpiresAt == _this.accessTokenExpiresAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as AuthSession;
    return Object.hash(runtimeType, _this.user, _this.accessTokenExpiresAt);
  }

  @override
  String toString() {
    final _this = this as AuthSession;
    return 'AuthSession(user: ${_this.user}, accessTokenExpiresAt: ${_this.accessTokenExpiresAt})';
  }
}

/// @nodoc
abstract mixin class $AuthSessionCopyWith<$Res> {
  factory $AuthSessionCopyWith(
    AuthSession value,
    $Res Function(AuthSession) _then,
  ) = _$AuthSessionCopyWithImpl;
  @useResult
  $Res call({AppUser user, DateTime accessTokenExpiresAt});

  $AppUserCopyWith<$Res> get user;
}

/// @nodoc
class _$AuthSessionCopyWithImpl<$Res> implements $AuthSessionCopyWith<$Res> {
  _$AuthSessionCopyWithImpl(this._self, this._then);

  final AuthSession _self;
  final $Res Function(AuthSession) _then;

  /// Create a copy of AuthSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? user = null, Object? accessTokenExpiresAt = null}) {
    return _then(
      AuthSession(
        user: null == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as AppUser,
        accessTokenExpiresAt: null == accessTokenExpiresAt
            ? _self.accessTokenExpiresAt
            : accessTokenExpiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }

  /// Create a copy of AuthSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AppUserCopyWith<$Res> get user {
    return $AppUserCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// Adds pattern-matching-related methods to [AuthSession].
extension AuthSessionPatterns on AuthSession {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AuthSession value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuthSession() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AuthSession value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthSession():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AuthSession value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthSession() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(AppUser user, DateTime accessTokenExpiresAt)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuthSession() when $default != null:
        return $default(_that.user, _that.accessTokenExpiresAt);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(AppUser user, DateTime accessTokenExpiresAt) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthSession():
        return $default(_that.user, _that.accessTokenExpiresAt);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(AppUser user, DateTime accessTokenExpiresAt)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthSession() when $default != null:
        return $default(_that.user, _that.accessTokenExpiresAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AuthSession implements AuthSession {
  const _AuthSession({required this.user, required this.accessTokenExpiresAt});
  factory _AuthSession.fromJson(Map<String, dynamic> json) =>
      _$AuthSessionFromJson(json);

  @override
  final AppUser user;
  @override
  final DateTime accessTokenExpiresAt;

  /// Create a copy of AuthSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AuthSessionCopyWith<_AuthSession> get copyWith =>
      __$AuthSessionCopyWithImpl<_AuthSession>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AuthSessionToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AuthSession &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.accessTokenExpiresAt, accessTokenExpiresAt) ||
                other.accessTokenExpiresAt == accessTokenExpiresAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, user, accessTokenExpiresAt);
  }

  @override
  String toString() {
    return 'AuthSession(user: $user, accessTokenExpiresAt: $accessTokenExpiresAt)';
  }
}

/// @nodoc
abstract mixin class _$AuthSessionCopyWith<$Res>
    implements $AuthSessionCopyWith<$Res> {
  factory _$AuthSessionCopyWith(
    _AuthSession value,
    $Res Function(_AuthSession) _then,
  ) = __$AuthSessionCopyWithImpl;
  @override
  @useResult
  $Res call({AppUser user, DateTime accessTokenExpiresAt});

  @override
  $AppUserCopyWith<$Res> get user;
}

/// @nodoc
class __$AuthSessionCopyWithImpl<$Res> implements _$AuthSessionCopyWith<$Res> {
  __$AuthSessionCopyWithImpl(this._self, this._then);

  final _AuthSession _self;
  final $Res Function(_AuthSession) _then;

  /// Create a copy of AuthSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? user = null, Object? accessTokenExpiresAt = null}) {
    return _then(
      _AuthSession(
        user: null == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as AppUser,
        accessTokenExpiresAt: null == accessTokenExpiresAt
            ? _self.accessTokenExpiresAt
            : accessTokenExpiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }

  /// Create a copy of AuthSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AppUserCopyWith<$Res> get user {
    return $AppUserCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// @nodoc
mixin _$BootstrapData {
  AppUser get user;
  Map<String, bool> get featureFlags;
  int get unreadNotificationCount;
  String? get minimumSupportedVersion;

  /// Create a copy of BootstrapData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BootstrapDataCopyWith<BootstrapData> get copyWith =>
      _$BootstrapDataCopyWithImpl<BootstrapData>(
        this as BootstrapData,
        _$identity,
      );

  /// Serializes this BootstrapData to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as BootstrapData;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BootstrapData &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            const DeepCollectionEquality().equals(
              other.featureFlags,
              _this.featureFlags,
            ) &&
            (identical(
                  other.unreadNotificationCount,
                  _this.unreadNotificationCount,
                ) ||
                other.unreadNotificationCount ==
                    _this.unreadNotificationCount) &&
            (identical(
                  other.minimumSupportedVersion,
                  _this.minimumSupportedVersion,
                ) ||
                other.minimumSupportedVersion ==
                    _this.minimumSupportedVersion));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as BootstrapData;
    return Object.hash(
      runtimeType,
      _this.user,
      const DeepCollectionEquality().hash(_this.featureFlags),
      _this.unreadNotificationCount,
      _this.minimumSupportedVersion,
    );
  }

  @override
  String toString() {
    final _this = this as BootstrapData;
    return 'BootstrapData(user: ${_this.user}, featureFlags: ${_this.featureFlags}, unreadNotificationCount: ${_this.unreadNotificationCount}, minimumSupportedVersion: ${_this.minimumSupportedVersion})';
  }
}

/// @nodoc
abstract mixin class $BootstrapDataCopyWith<$Res> {
  factory $BootstrapDataCopyWith(
    BootstrapData value,
    $Res Function(BootstrapData) _then,
  ) = _$BootstrapDataCopyWithImpl;
  @useResult
  $Res call({
    AppUser user,
    Map<String, bool> featureFlags,
    int unreadNotificationCount,
    String? minimumSupportedVersion,
  });

  $AppUserCopyWith<$Res> get user;
}

/// @nodoc
class _$BootstrapDataCopyWithImpl<$Res>
    implements $BootstrapDataCopyWith<$Res> {
  _$BootstrapDataCopyWithImpl(this._self, this._then);

  final BootstrapData _self;
  final $Res Function(BootstrapData) _then;

  /// Create a copy of BootstrapData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? featureFlags = null,
    Object? unreadNotificationCount = null,
    Object? minimumSupportedVersion = freezed,
  }) {
    return _then(
      BootstrapData(
        user: null == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as AppUser,
        featureFlags: null == featureFlags
            ? _self.featureFlags
            : featureFlags // ignore: cast_nullable_to_non_nullable
                  as Map<String, bool>,
        unreadNotificationCount: null == unreadNotificationCount
            ? _self.unreadNotificationCount
            : unreadNotificationCount // ignore: cast_nullable_to_non_nullable
                  as int,
        minimumSupportedVersion: freezed == minimumSupportedVersion
            ? _self.minimumSupportedVersion
            : minimumSupportedVersion // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of BootstrapData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AppUserCopyWith<$Res> get user {
    return $AppUserCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// Adds pattern-matching-related methods to [BootstrapData].
extension BootstrapDataPatterns on BootstrapData {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_BootstrapData value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BootstrapData() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_BootstrapData value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BootstrapData():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_BootstrapData value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BootstrapData() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      AppUser user,
      Map<String, bool> featureFlags,
      int unreadNotificationCount,
      String? minimumSupportedVersion,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BootstrapData() when $default != null:
        return $default(
          _that.user,
          _that.featureFlags,
          _that.unreadNotificationCount,
          _that.minimumSupportedVersion,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      AppUser user,
      Map<String, bool> featureFlags,
      int unreadNotificationCount,
      String? minimumSupportedVersion,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BootstrapData():
        return $default(
          _that.user,
          _that.featureFlags,
          _that.unreadNotificationCount,
          _that.minimumSupportedVersion,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      AppUser user,
      Map<String, bool> featureFlags,
      int unreadNotificationCount,
      String? minimumSupportedVersion,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BootstrapData() when $default != null:
        return $default(
          _that.user,
          _that.featureFlags,
          _that.unreadNotificationCount,
          _that.minimumSupportedVersion,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _BootstrapData implements BootstrapData {
  const _BootstrapData({
    required this.user,
    Map<String, bool> featureFlags = const <String, bool>{},
    this.unreadNotificationCount = 0,
    this.minimumSupportedVersion,
  }) : _featureFlags = featureFlags;
  factory _BootstrapData.fromJson(Map<String, dynamic> json) =>
      _$BootstrapDataFromJson(json);

  @override
  final AppUser user;
  final Map<String, bool> _featureFlags;
  @override
  @JsonKey()
  Map<String, bool> get featureFlags {
    if (_featureFlags is EqualUnmodifiableMapView) return _featureFlags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_featureFlags);
  }

  @override
  @JsonKey()
  final int unreadNotificationCount;
  @override
  final String? minimumSupportedVersion;

  /// Create a copy of BootstrapData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BootstrapDataCopyWith<_BootstrapData> get copyWith =>
      __$BootstrapDataCopyWithImpl<_BootstrapData>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$BootstrapDataToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BootstrapData &&
            (identical(other.user, user) || other.user == user) &&
            const DeepCollectionEquality().equals(
              other.featureFlags,
              _featureFlags,
            ) &&
            (identical(
                  other.unreadNotificationCount,
                  unreadNotificationCount,
                ) ||
                other.unreadNotificationCount == unreadNotificationCount) &&
            (identical(
                  other.minimumSupportedVersion,
                  minimumSupportedVersion,
                ) ||
                other.minimumSupportedVersion == minimumSupportedVersion));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      user,
      const DeepCollectionEquality().hash(_featureFlags),
      unreadNotificationCount,
      minimumSupportedVersion,
    );
  }

  @override
  String toString() {
    return 'BootstrapData(user: $user, featureFlags: $featureFlags, unreadNotificationCount: $unreadNotificationCount, minimumSupportedVersion: $minimumSupportedVersion)';
  }
}

/// @nodoc
abstract mixin class _$BootstrapDataCopyWith<$Res>
    implements $BootstrapDataCopyWith<$Res> {
  factory _$BootstrapDataCopyWith(
    _BootstrapData value,
    $Res Function(_BootstrapData) _then,
  ) = __$BootstrapDataCopyWithImpl;
  @override
  @useResult
  $Res call({
    AppUser user,
    Map<String, bool> featureFlags,
    int unreadNotificationCount,
    String? minimumSupportedVersion,
  });

  @override
  $AppUserCopyWith<$Res> get user;
}

/// @nodoc
class __$BootstrapDataCopyWithImpl<$Res>
    implements _$BootstrapDataCopyWith<$Res> {
  __$BootstrapDataCopyWithImpl(this._self, this._then);

  final _BootstrapData _self;
  final $Res Function(_BootstrapData) _then;

  /// Create a copy of BootstrapData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? user = null,
    Object? featureFlags = null,
    Object? unreadNotificationCount = null,
    Object? minimumSupportedVersion = freezed,
  }) {
    return _then(
      _BootstrapData(
        user: null == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as AppUser,
        featureFlags: null == featureFlags
            ? _self._featureFlags
            : featureFlags // ignore: cast_nullable_to_non_nullable
                  as Map<String, bool>,
        unreadNotificationCount: null == unreadNotificationCount
            ? _self.unreadNotificationCount
            : unreadNotificationCount // ignore: cast_nullable_to_non_nullable
                  as int,
        minimumSupportedVersion: freezed == minimumSupportedVersion
            ? _self.minimumSupportedVersion
            : minimumSupportedVersion // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of BootstrapData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AppUserCopyWith<$Res> get user {
    return $AppUserCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// @nodoc
mixin _$DashboardItem {
  String get id;
  DashboardItemKind get kind;
  String get title;
  String get courseCode;
  AcademicTimeKind get timeKind;
  DateTime? get startsAt;
  DateTime? get date;
  String? get subtitle;
  String? get route;
  bool get completed;

  /// Create a copy of DashboardItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DashboardItemCopyWith<DashboardItem> get copyWith =>
      _$DashboardItemCopyWithImpl<DashboardItem>(
        this as DashboardItem,
        _$identity,
      );

  /// Serializes this DashboardItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as DashboardItem;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DashboardItem &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.kind, _this.kind) || other.kind == _this.kind) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.courseCode, _this.courseCode) ||
                other.courseCode == _this.courseCode) &&
            (identical(other.timeKind, _this.timeKind) ||
                other.timeKind == _this.timeKind) &&
            (identical(other.startsAt, _this.startsAt) ||
                other.startsAt == _this.startsAt) &&
            (identical(other.date, _this.date) || other.date == _this.date) &&
            (identical(other.subtitle, _this.subtitle) ||
                other.subtitle == _this.subtitle) &&
            (identical(other.route, _this.route) ||
                other.route == _this.route) &&
            (identical(other.completed, _this.completed) ||
                other.completed == _this.completed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as DashboardItem;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.kind,
      _this.title,
      _this.courseCode,
      _this.timeKind,
      _this.startsAt,
      _this.date,
      _this.subtitle,
      _this.route,
      _this.completed,
    );
  }

  @override
  String toString() {
    final _this = this as DashboardItem;
    return 'DashboardItem(id: ${_this.id}, kind: ${_this.kind}, title: ${_this.title}, courseCode: ${_this.courseCode}, timeKind: ${_this.timeKind}, startsAt: ${_this.startsAt}, date: ${_this.date}, subtitle: ${_this.subtitle}, route: ${_this.route}, completed: ${_this.completed})';
  }
}

/// @nodoc
abstract mixin class $DashboardItemCopyWith<$Res> {
  factory $DashboardItemCopyWith(
    DashboardItem value,
    $Res Function(DashboardItem) _then,
  ) = _$DashboardItemCopyWithImpl;
  @useResult
  $Res call({
    String id,
    DashboardItemKind kind,
    String title,
    String courseCode,
    AcademicTimeKind timeKind,
    DateTime? startsAt,
    DateTime? date,
    String? subtitle,
    String? route,
    bool completed,
  });
}

/// @nodoc
class _$DashboardItemCopyWithImpl<$Res>
    implements $DashboardItemCopyWith<$Res> {
  _$DashboardItemCopyWithImpl(this._self, this._then);

  final DashboardItem _self;
  final $Res Function(DashboardItem) _then;

  /// Create a copy of DashboardItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? kind = null,
    Object? title = null,
    Object? courseCode = null,
    Object? timeKind = null,
    Object? startsAt = freezed,
    Object? date = freezed,
    Object? subtitle = freezed,
    Object? route = freezed,
    Object? completed = null,
  }) {
    return _then(
      DashboardItem(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as DashboardItemKind,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        courseCode: null == courseCode
            ? _self.courseCode
            : courseCode // ignore: cast_nullable_to_non_nullable
                  as String,
        timeKind: null == timeKind
            ? _self.timeKind
            : timeKind // ignore: cast_nullable_to_non_nullable
                  as AcademicTimeKind,
        startsAt: freezed == startsAt
            ? _self.startsAt
            : startsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        date: freezed == date
            ? _self.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        subtitle: freezed == subtitle
            ? _self.subtitle
            : subtitle // ignore: cast_nullable_to_non_nullable
                  as String?,
        route: freezed == route
            ? _self.route
            : route // ignore: cast_nullable_to_non_nullable
                  as String?,
        completed: null == completed
            ? _self.completed
            : completed // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [DashboardItem].
extension DashboardItemPatterns on DashboardItem {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_DashboardItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DashboardItem() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_DashboardItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardItem():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_DashboardItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardItem() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String id,
      DashboardItemKind kind,
      String title,
      String courseCode,
      AcademicTimeKind timeKind,
      DateTime? startsAt,
      DateTime? date,
      String? subtitle,
      String? route,
      bool completed,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DashboardItem() when $default != null:
        return $default(
          _that.id,
          _that.kind,
          _that.title,
          _that.courseCode,
          _that.timeKind,
          _that.startsAt,
          _that.date,
          _that.subtitle,
          _that.route,
          _that.completed,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String id,
      DashboardItemKind kind,
      String title,
      String courseCode,
      AcademicTimeKind timeKind,
      DateTime? startsAt,
      DateTime? date,
      String? subtitle,
      String? route,
      bool completed,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardItem():
        return $default(
          _that.id,
          _that.kind,
          _that.title,
          _that.courseCode,
          _that.timeKind,
          _that.startsAt,
          _that.date,
          _that.subtitle,
          _that.route,
          _that.completed,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String id,
      DashboardItemKind kind,
      String title,
      String courseCode,
      AcademicTimeKind timeKind,
      DateTime? startsAt,
      DateTime? date,
      String? subtitle,
      String? route,
      bool completed,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardItem() when $default != null:
        return $default(
          _that.id,
          _that.kind,
          _that.title,
          _that.courseCode,
          _that.timeKind,
          _that.startsAt,
          _that.date,
          _that.subtitle,
          _that.route,
          _that.completed,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _DashboardItem implements DashboardItem {
  const _DashboardItem({
    required this.id,
    required this.kind,
    required this.title,
    required this.courseCode,
    required this.timeKind,
    this.startsAt,
    this.date,
    this.subtitle,
    this.route,
    this.completed = false,
  });
  factory _DashboardItem.fromJson(Map<String, dynamic> json) =>
      _$DashboardItemFromJson(json);

  @override
  final String id;
  @override
  final DashboardItemKind kind;
  @override
  final String title;
  @override
  final String courseCode;
  @override
  final AcademicTimeKind timeKind;
  @override
  final DateTime? startsAt;
  @override
  final DateTime? date;
  @override
  final String? subtitle;
  @override
  final String? route;
  @override
  @JsonKey()
  final bool completed;

  /// Create a copy of DashboardItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DashboardItemCopyWith<_DashboardItem> get copyWith =>
      __$DashboardItemCopyWithImpl<_DashboardItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DashboardItemToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DashboardItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.courseCode, courseCode) ||
                other.courseCode == courseCode) &&
            (identical(other.timeKind, timeKind) ||
                other.timeKind == timeKind) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.subtitle, subtitle) ||
                other.subtitle == subtitle) &&
            (identical(other.route, route) || other.route == route) &&
            (identical(other.completed, completed) ||
                other.completed == completed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      id,
      kind,
      title,
      courseCode,
      timeKind,
      startsAt,
      date,
      subtitle,
      route,
      completed,
    );
  }

  @override
  String toString() {
    return 'DashboardItem(id: $id, kind: $kind, title: $title, courseCode: $courseCode, timeKind: $timeKind, startsAt: $startsAt, date: $date, subtitle: $subtitle, route: $route, completed: $completed)';
  }
}

/// @nodoc
abstract mixin class _$DashboardItemCopyWith<$Res>
    implements $DashboardItemCopyWith<$Res> {
  factory _$DashboardItemCopyWith(
    _DashboardItem value,
    $Res Function(_DashboardItem) _then,
  ) = __$DashboardItemCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    DashboardItemKind kind,
    String title,
    String courseCode,
    AcademicTimeKind timeKind,
    DateTime? startsAt,
    DateTime? date,
    String? subtitle,
    String? route,
    bool completed,
  });
}

/// @nodoc
class __$DashboardItemCopyWithImpl<$Res>
    implements _$DashboardItemCopyWith<$Res> {
  __$DashboardItemCopyWithImpl(this._self, this._then);

  final _DashboardItem _self;
  final $Res Function(_DashboardItem) _then;

  /// Create a copy of DashboardItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? kind = null,
    Object? title = null,
    Object? courseCode = null,
    Object? timeKind = null,
    Object? startsAt = freezed,
    Object? date = freezed,
    Object? subtitle = freezed,
    Object? route = freezed,
    Object? completed = null,
  }) {
    return _then(
      _DashboardItem(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as DashboardItemKind,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        courseCode: null == courseCode
            ? _self.courseCode
            : courseCode // ignore: cast_nullable_to_non_nullable
                  as String,
        timeKind: null == timeKind
            ? _self.timeKind
            : timeKind // ignore: cast_nullable_to_non_nullable
                  as AcademicTimeKind,
        startsAt: freezed == startsAt
            ? _self.startsAt
            : startsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        date: freezed == date
            ? _self.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        subtitle: freezed == subtitle
            ? _self.subtitle
            : subtitle // ignore: cast_nullable_to_non_nullable
                  as String?,
        route: freezed == route
            ? _self.route
            : route // ignore: cast_nullable_to_non_nullable
                  as String?,
        completed: null == completed
            ? _self.completed
            : completed // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
mixin _$DashboardData {
  String get termName;
  int get weekNumber;
  int get totalWeeks;
  DateTime get rangeStart;
  DateTime get rangeEnd;
  List<DashboardItem> get upcoming;
  List<DashboardItem> get weeklyPlan;

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DashboardDataCopyWith<DashboardData> get copyWith =>
      _$DashboardDataCopyWithImpl<DashboardData>(
        this as DashboardData,
        _$identity,
      );

  /// Serializes this DashboardData to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as DashboardData;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DashboardData &&
            (identical(other.termName, _this.termName) ||
                other.termName == _this.termName) &&
            (identical(other.weekNumber, _this.weekNumber) ||
                other.weekNumber == _this.weekNumber) &&
            (identical(other.totalWeeks, _this.totalWeeks) ||
                other.totalWeeks == _this.totalWeeks) &&
            (identical(other.rangeStart, _this.rangeStart) ||
                other.rangeStart == _this.rangeStart) &&
            (identical(other.rangeEnd, _this.rangeEnd) ||
                other.rangeEnd == _this.rangeEnd) &&
            const DeepCollectionEquality().equals(
              other.upcoming,
              _this.upcoming,
            ) &&
            const DeepCollectionEquality().equals(
              other.weeklyPlan,
              _this.weeklyPlan,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as DashboardData;
    return Object.hash(
      runtimeType,
      _this.termName,
      _this.weekNumber,
      _this.totalWeeks,
      _this.rangeStart,
      _this.rangeEnd,
      const DeepCollectionEquality().hash(_this.upcoming),
      const DeepCollectionEquality().hash(_this.weeklyPlan),
    );
  }

  @override
  String toString() {
    final _this = this as DashboardData;
    return 'DashboardData(termName: ${_this.termName}, weekNumber: ${_this.weekNumber}, totalWeeks: ${_this.totalWeeks}, rangeStart: ${_this.rangeStart}, rangeEnd: ${_this.rangeEnd}, upcoming: ${_this.upcoming}, weeklyPlan: ${_this.weeklyPlan})';
  }
}

/// @nodoc
abstract mixin class $DashboardDataCopyWith<$Res> {
  factory $DashboardDataCopyWith(
    DashboardData value,
    $Res Function(DashboardData) _then,
  ) = _$DashboardDataCopyWithImpl;
  @useResult
  $Res call({
    String termName,
    int weekNumber,
    int totalWeeks,
    DateTime rangeStart,
    DateTime rangeEnd,
    List<DashboardItem> upcoming,
    List<DashboardItem> weeklyPlan,
  });
}

/// @nodoc
class _$DashboardDataCopyWithImpl<$Res>
    implements $DashboardDataCopyWith<$Res> {
  _$DashboardDataCopyWithImpl(this._self, this._then);

  final DashboardData _self;
  final $Res Function(DashboardData) _then;

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? termName = null,
    Object? weekNumber = null,
    Object? totalWeeks = null,
    Object? rangeStart = null,
    Object? rangeEnd = null,
    Object? upcoming = null,
    Object? weeklyPlan = null,
  }) {
    return _then(
      DashboardData(
        termName: null == termName
            ? _self.termName
            : termName // ignore: cast_nullable_to_non_nullable
                  as String,
        weekNumber: null == weekNumber
            ? _self.weekNumber
            : weekNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        totalWeeks: null == totalWeeks
            ? _self.totalWeeks
            : totalWeeks // ignore: cast_nullable_to_non_nullable
                  as int,
        rangeStart: null == rangeStart
            ? _self.rangeStart
            : rangeStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        rangeEnd: null == rangeEnd
            ? _self.rangeEnd
            : rangeEnd // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        upcoming: null == upcoming
            ? _self.upcoming
            : upcoming // ignore: cast_nullable_to_non_nullable
                  as List<DashboardItem>,
        weeklyPlan: null == weeklyPlan
            ? _self.weeklyPlan
            : weeklyPlan // ignore: cast_nullable_to_non_nullable
                  as List<DashboardItem>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [DashboardData].
extension DashboardDataPatterns on DashboardData {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_DashboardData value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DashboardData() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_DashboardData value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardData():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_DashboardData value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardData() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String termName,
      int weekNumber,
      int totalWeeks,
      DateTime rangeStart,
      DateTime rangeEnd,
      List<DashboardItem> upcoming,
      List<DashboardItem> weeklyPlan,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DashboardData() when $default != null:
        return $default(
          _that.termName,
          _that.weekNumber,
          _that.totalWeeks,
          _that.rangeStart,
          _that.rangeEnd,
          _that.upcoming,
          _that.weeklyPlan,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String termName,
      int weekNumber,
      int totalWeeks,
      DateTime rangeStart,
      DateTime rangeEnd,
      List<DashboardItem> upcoming,
      List<DashboardItem> weeklyPlan,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardData():
        return $default(
          _that.termName,
          _that.weekNumber,
          _that.totalWeeks,
          _that.rangeStart,
          _that.rangeEnd,
          _that.upcoming,
          _that.weeklyPlan,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String termName,
      int weekNumber,
      int totalWeeks,
      DateTime rangeStart,
      DateTime rangeEnd,
      List<DashboardItem> upcoming,
      List<DashboardItem> weeklyPlan,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DashboardData() when $default != null:
        return $default(
          _that.termName,
          _that.weekNumber,
          _that.totalWeeks,
          _that.rangeStart,
          _that.rangeEnd,
          _that.upcoming,
          _that.weeklyPlan,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _DashboardData implements DashboardData {
  const _DashboardData({
    required this.termName,
    required this.weekNumber,
    required this.totalWeeks,
    required this.rangeStart,
    required this.rangeEnd,
    List<DashboardItem> upcoming = const <DashboardItem>[],
    List<DashboardItem> weeklyPlan = const <DashboardItem>[],
  }) : _upcoming = upcoming,
       _weeklyPlan = weeklyPlan;
  factory _DashboardData.fromJson(Map<String, dynamic> json) =>
      _$DashboardDataFromJson(json);

  @override
  final String termName;
  @override
  final int weekNumber;
  @override
  final int totalWeeks;
  @override
  final DateTime rangeStart;
  @override
  final DateTime rangeEnd;
  final List<DashboardItem> _upcoming;
  @override
  @JsonKey()
  List<DashboardItem> get upcoming {
    if (_upcoming is EqualUnmodifiableListView) return _upcoming;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_upcoming);
  }

  final List<DashboardItem> _weeklyPlan;
  @override
  @JsonKey()
  List<DashboardItem> get weeklyPlan {
    if (_weeklyPlan is EqualUnmodifiableListView) return _weeklyPlan;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weeklyPlan);
  }

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DashboardDataCopyWith<_DashboardData> get copyWith =>
      __$DashboardDataCopyWithImpl<_DashboardData>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DashboardDataToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DashboardData &&
            (identical(other.termName, termName) ||
                other.termName == termName) &&
            (identical(other.weekNumber, weekNumber) ||
                other.weekNumber == weekNumber) &&
            (identical(other.totalWeeks, totalWeeks) ||
                other.totalWeeks == totalWeeks) &&
            (identical(other.rangeStart, rangeStart) ||
                other.rangeStart == rangeStart) &&
            (identical(other.rangeEnd, rangeEnd) ||
                other.rangeEnd == rangeEnd) &&
            const DeepCollectionEquality().equals(other.upcoming, _upcoming) &&
            const DeepCollectionEquality().equals(
              other.weeklyPlan,
              _weeklyPlan,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      termName,
      weekNumber,
      totalWeeks,
      rangeStart,
      rangeEnd,
      const DeepCollectionEquality().hash(_upcoming),
      const DeepCollectionEquality().hash(_weeklyPlan),
    );
  }

  @override
  String toString() {
    return 'DashboardData(termName: $termName, weekNumber: $weekNumber, totalWeeks: $totalWeeks, rangeStart: $rangeStart, rangeEnd: $rangeEnd, upcoming: $upcoming, weeklyPlan: $weeklyPlan)';
  }
}

/// @nodoc
abstract mixin class _$DashboardDataCopyWith<$Res>
    implements $DashboardDataCopyWith<$Res> {
  factory _$DashboardDataCopyWith(
    _DashboardData value,
    $Res Function(_DashboardData) _then,
  ) = __$DashboardDataCopyWithImpl;
  @override
  @useResult
  $Res call({
    String termName,
    int weekNumber,
    int totalWeeks,
    DateTime rangeStart,
    DateTime rangeEnd,
    List<DashboardItem> upcoming,
    List<DashboardItem> weeklyPlan,
  });
}

/// @nodoc
class __$DashboardDataCopyWithImpl<$Res>
    implements _$DashboardDataCopyWith<$Res> {
  __$DashboardDataCopyWithImpl(this._self, this._then);

  final _DashboardData _self;
  final $Res Function(_DashboardData) _then;

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? termName = null,
    Object? weekNumber = null,
    Object? totalWeeks = null,
    Object? rangeStart = null,
    Object? rangeEnd = null,
    Object? upcoming = null,
    Object? weeklyPlan = null,
  }) {
    return _then(
      _DashboardData(
        termName: null == termName
            ? _self.termName
            : termName // ignore: cast_nullable_to_non_nullable
                  as String,
        weekNumber: null == weekNumber
            ? _self.weekNumber
            : weekNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        totalWeeks: null == totalWeeks
            ? _self.totalWeeks
            : totalWeeks // ignore: cast_nullable_to_non_nullable
                  as int,
        rangeStart: null == rangeStart
            ? _self.rangeStart
            : rangeStart // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        rangeEnd: null == rangeEnd
            ? _self.rangeEnd
            : rangeEnd // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        upcoming: null == upcoming
            ? _self._upcoming
            : upcoming // ignore: cast_nullable_to_non_nullable
                  as List<DashboardItem>,
        weeklyPlan: null == weeklyPlan
            ? _self._weeklyPlan
            : weeklyPlan // ignore: cast_nullable_to_non_nullable
                  as List<DashboardItem>,
      ),
    );
  }
}

/// @nodoc
mixin _$CourseSummary {
  String get id;
  String get code;
  String get section;
  String get title;
  String get termName;
  String get status;
  String? get instructorName;
  String? get nextItemTitle;
  DateTime? get nextItemAt;
  DateTime? get nextItemDate;
  AcademicTimeKind? get nextItemTimeKind;

  /// Create a copy of CourseSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CourseSummaryCopyWith<CourseSummary> get copyWith =>
      _$CourseSummaryCopyWithImpl<CourseSummary>(
        this as CourseSummary,
        _$identity,
      );

  /// Serializes this CourseSummary to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as CourseSummary;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CourseSummary &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.code, _this.code) || other.code == _this.code) &&
            (identical(other.section, _this.section) ||
                other.section == _this.section) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.termName, _this.termName) ||
                other.termName == _this.termName) &&
            (identical(other.status, _this.status) ||
                other.status == _this.status) &&
            (identical(other.instructorName, _this.instructorName) ||
                other.instructorName == _this.instructorName) &&
            (identical(other.nextItemTitle, _this.nextItemTitle) ||
                other.nextItemTitle == _this.nextItemTitle) &&
            (identical(other.nextItemAt, _this.nextItemAt) ||
                other.nextItemAt == _this.nextItemAt) &&
            (identical(other.nextItemDate, _this.nextItemDate) ||
                other.nextItemDate == _this.nextItemDate) &&
            (identical(other.nextItemTimeKind, _this.nextItemTimeKind) ||
                other.nextItemTimeKind == _this.nextItemTimeKind));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as CourseSummary;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.code,
      _this.section,
      _this.title,
      _this.termName,
      _this.status,
      _this.instructorName,
      _this.nextItemTitle,
      _this.nextItemAt,
      _this.nextItemDate,
      _this.nextItemTimeKind,
    );
  }

  @override
  String toString() {
    final _this = this as CourseSummary;
    return 'CourseSummary(id: ${_this.id}, code: ${_this.code}, section: ${_this.section}, title: ${_this.title}, termName: ${_this.termName}, status: ${_this.status}, instructorName: ${_this.instructorName}, nextItemTitle: ${_this.nextItemTitle}, nextItemAt: ${_this.nextItemAt}, nextItemDate: ${_this.nextItemDate}, nextItemTimeKind: ${_this.nextItemTimeKind})';
  }
}

/// @nodoc
abstract mixin class $CourseSummaryCopyWith<$Res> {
  factory $CourseSummaryCopyWith(
    CourseSummary value,
    $Res Function(CourseSummary) _then,
  ) = _$CourseSummaryCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String code,
    String section,
    String title,
    String termName,
    String status,
    String? instructorName,
    String? nextItemTitle,
    DateTime? nextItemAt,
    DateTime? nextItemDate,
    AcademicTimeKind? nextItemTimeKind,
  });
}

/// @nodoc
class _$CourseSummaryCopyWithImpl<$Res>
    implements $CourseSummaryCopyWith<$Res> {
  _$CourseSummaryCopyWithImpl(this._self, this._then);

  final CourseSummary _self;
  final $Res Function(CourseSummary) _then;

  /// Create a copy of CourseSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? section = null,
    Object? title = null,
    Object? termName = null,
    Object? status = null,
    Object? instructorName = freezed,
    Object? nextItemTitle = freezed,
    Object? nextItemAt = freezed,
    Object? nextItemDate = freezed,
    Object? nextItemTimeKind = freezed,
  }) {
    return _then(
      CourseSummary(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        code: null == code
            ? _self.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        section: null == section
            ? _self.section
            : section // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        termName: null == termName
            ? _self.termName
            : termName // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        instructorName: freezed == instructorName
            ? _self.instructorName
            : instructorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        nextItemTitle: freezed == nextItemTitle
            ? _self.nextItemTitle
            : nextItemTitle // ignore: cast_nullable_to_non_nullable
                  as String?,
        nextItemAt: freezed == nextItemAt
            ? _self.nextItemAt
            : nextItemAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        nextItemDate: freezed == nextItemDate
            ? _self.nextItemDate
            : nextItemDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        nextItemTimeKind: freezed == nextItemTimeKind
            ? _self.nextItemTimeKind
            : nextItemTimeKind // ignore: cast_nullable_to_non_nullable
                  as AcademicTimeKind?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CourseSummary].
extension CourseSummaryPatterns on CourseSummary {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_CourseSummary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CourseSummary() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_CourseSummary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseSummary():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_CourseSummary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseSummary() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String id,
      String code,
      String section,
      String title,
      String termName,
      String status,
      String? instructorName,
      String? nextItemTitle,
      DateTime? nextItemAt,
      DateTime? nextItemDate,
      AcademicTimeKind? nextItemTimeKind,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CourseSummary() when $default != null:
        return $default(
          _that.id,
          _that.code,
          _that.section,
          _that.title,
          _that.termName,
          _that.status,
          _that.instructorName,
          _that.nextItemTitle,
          _that.nextItemAt,
          _that.nextItemDate,
          _that.nextItemTimeKind,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String id,
      String code,
      String section,
      String title,
      String termName,
      String status,
      String? instructorName,
      String? nextItemTitle,
      DateTime? nextItemAt,
      DateTime? nextItemDate,
      AcademicTimeKind? nextItemTimeKind,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseSummary():
        return $default(
          _that.id,
          _that.code,
          _that.section,
          _that.title,
          _that.termName,
          _that.status,
          _that.instructorName,
          _that.nextItemTitle,
          _that.nextItemAt,
          _that.nextItemDate,
          _that.nextItemTimeKind,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String id,
      String code,
      String section,
      String title,
      String termName,
      String status,
      String? instructorName,
      String? nextItemTitle,
      DateTime? nextItemAt,
      DateTime? nextItemDate,
      AcademicTimeKind? nextItemTimeKind,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseSummary() when $default != null:
        return $default(
          _that.id,
          _that.code,
          _that.section,
          _that.title,
          _that.termName,
          _that.status,
          _that.instructorName,
          _that.nextItemTitle,
          _that.nextItemAt,
          _that.nextItemDate,
          _that.nextItemTimeKind,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CourseSummary implements CourseSummary {
  const _CourseSummary({
    required this.id,
    required this.code,
    required this.section,
    required this.title,
    required this.termName,
    required this.status,
    this.instructorName,
    this.nextItemTitle,
    this.nextItemAt,
    this.nextItemDate,
    this.nextItemTimeKind,
  });
  factory _CourseSummary.fromJson(Map<String, dynamic> json) =>
      _$CourseSummaryFromJson(json);

  @override
  final String id;
  @override
  final String code;
  @override
  final String section;
  @override
  final String title;
  @override
  final String termName;
  @override
  final String status;
  @override
  final String? instructorName;
  @override
  final String? nextItemTitle;
  @override
  final DateTime? nextItemAt;
  @override
  final DateTime? nextItemDate;
  @override
  final AcademicTimeKind? nextItemTimeKind;

  /// Create a copy of CourseSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CourseSummaryCopyWith<_CourseSummary> get copyWith =>
      __$CourseSummaryCopyWithImpl<_CourseSummary>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CourseSummaryToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CourseSummary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.section, section) || other.section == section) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.termName, termName) ||
                other.termName == termName) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.instructorName, instructorName) ||
                other.instructorName == instructorName) &&
            (identical(other.nextItemTitle, nextItemTitle) ||
                other.nextItemTitle == nextItemTitle) &&
            (identical(other.nextItemAt, nextItemAt) ||
                other.nextItemAt == nextItemAt) &&
            (identical(other.nextItemDate, nextItemDate) ||
                other.nextItemDate == nextItemDate) &&
            (identical(other.nextItemTimeKind, nextItemTimeKind) ||
                other.nextItemTimeKind == nextItemTimeKind));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      id,
      code,
      section,
      title,
      termName,
      status,
      instructorName,
      nextItemTitle,
      nextItemAt,
      nextItemDate,
      nextItemTimeKind,
    );
  }

  @override
  String toString() {
    return 'CourseSummary(id: $id, code: $code, section: $section, title: $title, termName: $termName, status: $status, instructorName: $instructorName, nextItemTitle: $nextItemTitle, nextItemAt: $nextItemAt, nextItemDate: $nextItemDate, nextItemTimeKind: $nextItemTimeKind)';
  }
}

/// @nodoc
abstract mixin class _$CourseSummaryCopyWith<$Res>
    implements $CourseSummaryCopyWith<$Res> {
  factory _$CourseSummaryCopyWith(
    _CourseSummary value,
    $Res Function(_CourseSummary) _then,
  ) = __$CourseSummaryCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String code,
    String section,
    String title,
    String termName,
    String status,
    String? instructorName,
    String? nextItemTitle,
    DateTime? nextItemAt,
    DateTime? nextItemDate,
    AcademicTimeKind? nextItemTimeKind,
  });
}

/// @nodoc
class __$CourseSummaryCopyWithImpl<$Res>
    implements _$CourseSummaryCopyWith<$Res> {
  __$CourseSummaryCopyWithImpl(this._self, this._then);

  final _CourseSummary _self;
  final $Res Function(_CourseSummary) _then;

  /// Create a copy of CourseSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? section = null,
    Object? title = null,
    Object? termName = null,
    Object? status = null,
    Object? instructorName = freezed,
    Object? nextItemTitle = freezed,
    Object? nextItemAt = freezed,
    Object? nextItemDate = freezed,
    Object? nextItemTimeKind = freezed,
  }) {
    return _then(
      _CourseSummary(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        code: null == code
            ? _self.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        section: null == section
            ? _self.section
            : section // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        termName: null == termName
            ? _self.termName
            : termName // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        instructorName: freezed == instructorName
            ? _self.instructorName
            : instructorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        nextItemTitle: freezed == nextItemTitle
            ? _self.nextItemTitle
            : nextItemTitle // ignore: cast_nullable_to_non_nullable
                  as String?,
        nextItemAt: freezed == nextItemAt
            ? _self.nextItemAt
            : nextItemAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        nextItemDate: freezed == nextItemDate
            ? _self.nextItemDate
            : nextItemDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        nextItemTimeKind: freezed == nextItemTimeKind
            ? _self.nextItemTimeKind
            : nextItemTimeKind // ignore: cast_nullable_to_non_nullable
                  as AcademicTimeKind?,
      ),
    );
  }
}

/// @nodoc
mixin _$CourseDetail {
  CourseSummary get course;
  String? get description;
  String? get officeHoursSummary;
  String? get meetingSummary;
  String? get currentSyllabusId;
  List<Assignment> get assignments;
  List<Exam> get exams;

  /// Create a copy of CourseDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CourseDetailCopyWith<CourseDetail> get copyWith =>
      _$CourseDetailCopyWithImpl<CourseDetail>(
        this as CourseDetail,
        _$identity,
      );

  /// Serializes this CourseDetail to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as CourseDetail;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CourseDetail &&
            (identical(other.course, _this.course) ||
                other.course == _this.course) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.officeHoursSummary, _this.officeHoursSummary) ||
                other.officeHoursSummary == _this.officeHoursSummary) &&
            (identical(other.meetingSummary, _this.meetingSummary) ||
                other.meetingSummary == _this.meetingSummary) &&
            (identical(other.currentSyllabusId, _this.currentSyllabusId) ||
                other.currentSyllabusId == _this.currentSyllabusId) &&
            const DeepCollectionEquality().equals(
              other.assignments,
              _this.assignments,
            ) &&
            const DeepCollectionEquality().equals(other.exams, _this.exams));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as CourseDetail;
    return Object.hash(
      runtimeType,
      _this.course,
      _this.description,
      _this.officeHoursSummary,
      _this.meetingSummary,
      _this.currentSyllabusId,
      const DeepCollectionEquality().hash(_this.assignments),
      const DeepCollectionEquality().hash(_this.exams),
    );
  }

  @override
  String toString() {
    final _this = this as CourseDetail;
    return 'CourseDetail(course: ${_this.course}, description: ${_this.description}, officeHoursSummary: ${_this.officeHoursSummary}, meetingSummary: ${_this.meetingSummary}, currentSyllabusId: ${_this.currentSyllabusId}, assignments: ${_this.assignments}, exams: ${_this.exams})';
  }
}

/// @nodoc
abstract mixin class $CourseDetailCopyWith<$Res> {
  factory $CourseDetailCopyWith(
    CourseDetail value,
    $Res Function(CourseDetail) _then,
  ) = _$CourseDetailCopyWithImpl;
  @useResult
  $Res call({
    CourseSummary course,
    String? description,
    String? officeHoursSummary,
    String? meetingSummary,
    String? currentSyllabusId,
    List<Assignment> assignments,
    List<Exam> exams,
  });

  $CourseSummaryCopyWith<$Res> get course;
}

/// @nodoc
class _$CourseDetailCopyWithImpl<$Res> implements $CourseDetailCopyWith<$Res> {
  _$CourseDetailCopyWithImpl(this._self, this._then);

  final CourseDetail _self;
  final $Res Function(CourseDetail) _then;

  /// Create a copy of CourseDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? course = null,
    Object? description = freezed,
    Object? officeHoursSummary = freezed,
    Object? meetingSummary = freezed,
    Object? currentSyllabusId = freezed,
    Object? assignments = null,
    Object? exams = null,
  }) {
    return _then(
      CourseDetail(
        course: null == course
            ? _self.course
            : course // ignore: cast_nullable_to_non_nullable
                  as CourseSummary,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        officeHoursSummary: freezed == officeHoursSummary
            ? _self.officeHoursSummary
            : officeHoursSummary // ignore: cast_nullable_to_non_nullable
                  as String?,
        meetingSummary: freezed == meetingSummary
            ? _self.meetingSummary
            : meetingSummary // ignore: cast_nullable_to_non_nullable
                  as String?,
        currentSyllabusId: freezed == currentSyllabusId
            ? _self.currentSyllabusId
            : currentSyllabusId // ignore: cast_nullable_to_non_nullable
                  as String?,
        assignments: null == assignments
            ? _self.assignments
            : assignments // ignore: cast_nullable_to_non_nullable
                  as List<Assignment>,
        exams: null == exams
            ? _self.exams
            : exams // ignore: cast_nullable_to_non_nullable
                  as List<Exam>,
      ),
    );
  }

  /// Create a copy of CourseDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CourseSummaryCopyWith<$Res> get course {
    return $CourseSummaryCopyWith<$Res>(_self.course, (value) {
      return _then(_self.copyWith(course: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CourseDetail].
extension CourseDetailPatterns on CourseDetail {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_CourseDetail value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CourseDetail() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_CourseDetail value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseDetail():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_CourseDetail value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseDetail() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      CourseSummary course,
      String? description,
      String? officeHoursSummary,
      String? meetingSummary,
      String? currentSyllabusId,
      List<Assignment> assignments,
      List<Exam> exams,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CourseDetail() when $default != null:
        return $default(
          _that.course,
          _that.description,
          _that.officeHoursSummary,
          _that.meetingSummary,
          _that.currentSyllabusId,
          _that.assignments,
          _that.exams,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      CourseSummary course,
      String? description,
      String? officeHoursSummary,
      String? meetingSummary,
      String? currentSyllabusId,
      List<Assignment> assignments,
      List<Exam> exams,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseDetail():
        return $default(
          _that.course,
          _that.description,
          _that.officeHoursSummary,
          _that.meetingSummary,
          _that.currentSyllabusId,
          _that.assignments,
          _that.exams,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      CourseSummary course,
      String? description,
      String? officeHoursSummary,
      String? meetingSummary,
      String? currentSyllabusId,
      List<Assignment> assignments,
      List<Exam> exams,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CourseDetail() when $default != null:
        return $default(
          _that.course,
          _that.description,
          _that.officeHoursSummary,
          _that.meetingSummary,
          _that.currentSyllabusId,
          _that.assignments,
          _that.exams,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CourseDetail implements CourseDetail {
  const _CourseDetail({
    required this.course,
    this.description,
    this.officeHoursSummary,
    this.meetingSummary,
    this.currentSyllabusId,
    List<Assignment> assignments = const <Assignment>[],
    List<Exam> exams = const <Exam>[],
  }) : _assignments = assignments,
       _exams = exams;
  factory _CourseDetail.fromJson(Map<String, dynamic> json) =>
      _$CourseDetailFromJson(json);

  @override
  final CourseSummary course;
  @override
  final String? description;
  @override
  final String? officeHoursSummary;
  @override
  final String? meetingSummary;
  @override
  final String? currentSyllabusId;
  final List<Assignment> _assignments;
  @override
  @JsonKey()
  List<Assignment> get assignments {
    if (_assignments is EqualUnmodifiableListView) return _assignments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_assignments);
  }

  final List<Exam> _exams;
  @override
  @JsonKey()
  List<Exam> get exams {
    if (_exams is EqualUnmodifiableListView) return _exams;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_exams);
  }

  /// Create a copy of CourseDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CourseDetailCopyWith<_CourseDetail> get copyWith =>
      __$CourseDetailCopyWithImpl<_CourseDetail>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CourseDetailToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CourseDetail &&
            (identical(other.course, course) || other.course == course) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.officeHoursSummary, officeHoursSummary) ||
                other.officeHoursSummary == officeHoursSummary) &&
            (identical(other.meetingSummary, meetingSummary) ||
                other.meetingSummary == meetingSummary) &&
            (identical(other.currentSyllabusId, currentSyllabusId) ||
                other.currentSyllabusId == currentSyllabusId) &&
            const DeepCollectionEquality().equals(
              other.assignments,
              _assignments,
            ) &&
            const DeepCollectionEquality().equals(other.exams, _exams));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      course,
      description,
      officeHoursSummary,
      meetingSummary,
      currentSyllabusId,
      const DeepCollectionEquality().hash(_assignments),
      const DeepCollectionEquality().hash(_exams),
    );
  }

  @override
  String toString() {
    return 'CourseDetail(course: $course, description: $description, officeHoursSummary: $officeHoursSummary, meetingSummary: $meetingSummary, currentSyllabusId: $currentSyllabusId, assignments: $assignments, exams: $exams)';
  }
}

/// @nodoc
abstract mixin class _$CourseDetailCopyWith<$Res>
    implements $CourseDetailCopyWith<$Res> {
  factory _$CourseDetailCopyWith(
    _CourseDetail value,
    $Res Function(_CourseDetail) _then,
  ) = __$CourseDetailCopyWithImpl;
  @override
  @useResult
  $Res call({
    CourseSummary course,
    String? description,
    String? officeHoursSummary,
    String? meetingSummary,
    String? currentSyllabusId,
    List<Assignment> assignments,
    List<Exam> exams,
  });

  @override
  $CourseSummaryCopyWith<$Res> get course;
}

/// @nodoc
class __$CourseDetailCopyWithImpl<$Res>
    implements _$CourseDetailCopyWith<$Res> {
  __$CourseDetailCopyWithImpl(this._self, this._then);

  final _CourseDetail _self;
  final $Res Function(_CourseDetail) _then;

  /// Create a copy of CourseDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? course = null,
    Object? description = freezed,
    Object? officeHoursSummary = freezed,
    Object? meetingSummary = freezed,
    Object? currentSyllabusId = freezed,
    Object? assignments = null,
    Object? exams = null,
  }) {
    return _then(
      _CourseDetail(
        course: null == course
            ? _self.course
            : course // ignore: cast_nullable_to_non_nullable
                  as CourseSummary,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        officeHoursSummary: freezed == officeHoursSummary
            ? _self.officeHoursSummary
            : officeHoursSummary // ignore: cast_nullable_to_non_nullable
                  as String?,
        meetingSummary: freezed == meetingSummary
            ? _self.meetingSummary
            : meetingSummary // ignore: cast_nullable_to_non_nullable
                  as String?,
        currentSyllabusId: freezed == currentSyllabusId
            ? _self.currentSyllabusId
            : currentSyllabusId // ignore: cast_nullable_to_non_nullable
                  as String?,
        assignments: null == assignments
            ? _self._assignments
            : assignments // ignore: cast_nullable_to_non_nullable
                  as List<Assignment>,
        exams: null == exams
            ? _self._exams
            : exams // ignore: cast_nullable_to_non_nullable
                  as List<Exam>,
      ),
    );
  }

  /// Create a copy of CourseDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CourseSummaryCopyWith<$Res> get course {
    return $CourseSummaryCopyWith<$Res>(_self.course, (value) {
      return _then(_self.copyWith(course: value));
    });
  }
}

/// @nodoc
mixin _$Assignment {
  String get id;
  String get courseId;
  String get courseCode;
  String get title;
  AcademicTimeKind get dueTimeKind;
  DateTime? get dueAt;
  DateTime? get dueDate;
  String? get description;
  int? get estimatedMinutes;
  String get priority;
  bool get completed;
  String? get etag;

  /// Create a copy of Assignment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssignmentCopyWith<Assignment> get copyWith =>
      _$AssignmentCopyWithImpl<Assignment>(this as Assignment, _$identity);

  /// Serializes this Assignment to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as Assignment;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Assignment &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.courseId, _this.courseId) ||
                other.courseId == _this.courseId) &&
            (identical(other.courseCode, _this.courseCode) ||
                other.courseCode == _this.courseCode) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.dueTimeKind, _this.dueTimeKind) ||
                other.dueTimeKind == _this.dueTimeKind) &&
            (identical(other.dueAt, _this.dueAt) ||
                other.dueAt == _this.dueAt) &&
            (identical(other.dueDate, _this.dueDate) ||
                other.dueDate == _this.dueDate) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.estimatedMinutes, _this.estimatedMinutes) ||
                other.estimatedMinutes == _this.estimatedMinutes) &&
            (identical(other.priority, _this.priority) ||
                other.priority == _this.priority) &&
            (identical(other.completed, _this.completed) ||
                other.completed == _this.completed) &&
            (identical(other.etag, _this.etag) || other.etag == _this.etag));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Assignment;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.courseId,
      _this.courseCode,
      _this.title,
      _this.dueTimeKind,
      _this.dueAt,
      _this.dueDate,
      _this.description,
      _this.estimatedMinutes,
      _this.priority,
      _this.completed,
      _this.etag,
    );
  }

  @override
  String toString() {
    final _this = this as Assignment;
    return 'Assignment(id: ${_this.id}, courseId: ${_this.courseId}, courseCode: ${_this.courseCode}, title: ${_this.title}, dueTimeKind: ${_this.dueTimeKind}, dueAt: ${_this.dueAt}, dueDate: ${_this.dueDate}, description: ${_this.description}, estimatedMinutes: ${_this.estimatedMinutes}, priority: ${_this.priority}, completed: ${_this.completed}, etag: ${_this.etag})';
  }
}

/// @nodoc
abstract mixin class $AssignmentCopyWith<$Res> {
  factory $AssignmentCopyWith(
    Assignment value,
    $Res Function(Assignment) _then,
  ) = _$AssignmentCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String courseId,
    String courseCode,
    String title,
    AcademicTimeKind dueTimeKind,
    DateTime? dueAt,
    DateTime? dueDate,
    String? description,
    int? estimatedMinutes,
    String priority,
    bool completed,
    String? etag,
  });
}

/// @nodoc
class _$AssignmentCopyWithImpl<$Res> implements $AssignmentCopyWith<$Res> {
  _$AssignmentCopyWithImpl(this._self, this._then);

  final Assignment _self;
  final $Res Function(Assignment) _then;

  /// Create a copy of Assignment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? courseId = null,
    Object? courseCode = null,
    Object? title = null,
    Object? dueTimeKind = null,
    Object? dueAt = freezed,
    Object? dueDate = freezed,
    Object? description = freezed,
    Object? estimatedMinutes = freezed,
    Object? priority = null,
    Object? completed = null,
    Object? etag = freezed,
  }) {
    return _then(
      Assignment(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: null == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String,
        courseCode: null == courseCode
            ? _self.courseCode
            : courseCode // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        dueTimeKind: null == dueTimeKind
            ? _self.dueTimeKind
            : dueTimeKind // ignore: cast_nullable_to_non_nullable
                  as AcademicTimeKind,
        dueAt: freezed == dueAt
            ? _self.dueAt
            : dueAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        dueDate: freezed == dueDate
            ? _self.dueDate
            : dueDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        estimatedMinutes: freezed == estimatedMinutes
            ? _self.estimatedMinutes
            : estimatedMinutes // ignore: cast_nullable_to_non_nullable
                  as int?,
        priority: null == priority
            ? _self.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as String,
        completed: null == completed
            ? _self.completed
            : completed // ignore: cast_nullable_to_non_nullable
                  as bool,
        etag: freezed == etag
            ? _self.etag
            : etag // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Assignment].
extension AssignmentPatterns on Assignment {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Assignment value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Assignment() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Assignment value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Assignment():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Assignment value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Assignment() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String id,
      String courseId,
      String courseCode,
      String title,
      AcademicTimeKind dueTimeKind,
      DateTime? dueAt,
      DateTime? dueDate,
      String? description,
      int? estimatedMinutes,
      String priority,
      bool completed,
      String? etag,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Assignment() when $default != null:
        return $default(
          _that.id,
          _that.courseId,
          _that.courseCode,
          _that.title,
          _that.dueTimeKind,
          _that.dueAt,
          _that.dueDate,
          _that.description,
          _that.estimatedMinutes,
          _that.priority,
          _that.completed,
          _that.etag,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String id,
      String courseId,
      String courseCode,
      String title,
      AcademicTimeKind dueTimeKind,
      DateTime? dueAt,
      DateTime? dueDate,
      String? description,
      int? estimatedMinutes,
      String priority,
      bool completed,
      String? etag,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Assignment():
        return $default(
          _that.id,
          _that.courseId,
          _that.courseCode,
          _that.title,
          _that.dueTimeKind,
          _that.dueAt,
          _that.dueDate,
          _that.description,
          _that.estimatedMinutes,
          _that.priority,
          _that.completed,
          _that.etag,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String id,
      String courseId,
      String courseCode,
      String title,
      AcademicTimeKind dueTimeKind,
      DateTime? dueAt,
      DateTime? dueDate,
      String? description,
      int? estimatedMinutes,
      String priority,
      bool completed,
      String? etag,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Assignment() when $default != null:
        return $default(
          _that.id,
          _that.courseId,
          _that.courseCode,
          _that.title,
          _that.dueTimeKind,
          _that.dueAt,
          _that.dueDate,
          _that.description,
          _that.estimatedMinutes,
          _that.priority,
          _that.completed,
          _that.etag,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Assignment implements Assignment {
  const _Assignment({
    required this.id,
    required this.courseId,
    required this.courseCode,
    required this.title,
    required this.dueTimeKind,
    this.dueAt,
    this.dueDate,
    this.description,
    this.estimatedMinutes,
    this.priority = 'normal',
    this.completed = false,
    this.etag,
  });
  factory _Assignment.fromJson(Map<String, dynamic> json) =>
      _$AssignmentFromJson(json);

  @override
  final String id;
  @override
  final String courseId;
  @override
  final String courseCode;
  @override
  final String title;
  @override
  final AcademicTimeKind dueTimeKind;
  @override
  final DateTime? dueAt;
  @override
  final DateTime? dueDate;
  @override
  final String? description;
  @override
  final int? estimatedMinutes;
  @override
  @JsonKey()
  final String priority;
  @override
  @JsonKey()
  final bool completed;
  @override
  final String? etag;

  /// Create a copy of Assignment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AssignmentCopyWith<_Assignment> get copyWith =>
      __$AssignmentCopyWithImpl<_Assignment>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AssignmentToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Assignment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.courseCode, courseCode) ||
                other.courseCode == courseCode) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.dueTimeKind, dueTimeKind) ||
                other.dueTimeKind == dueTimeKind) &&
            (identical(other.dueAt, dueAt) || other.dueAt == dueAt) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.estimatedMinutes, estimatedMinutes) ||
                other.estimatedMinutes == estimatedMinutes) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.completed, completed) ||
                other.completed == completed) &&
            (identical(other.etag, etag) || other.etag == etag));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      id,
      courseId,
      courseCode,
      title,
      dueTimeKind,
      dueAt,
      dueDate,
      description,
      estimatedMinutes,
      priority,
      completed,
      etag,
    );
  }

  @override
  String toString() {
    return 'Assignment(id: $id, courseId: $courseId, courseCode: $courseCode, title: $title, dueTimeKind: $dueTimeKind, dueAt: $dueAt, dueDate: $dueDate, description: $description, estimatedMinutes: $estimatedMinutes, priority: $priority, completed: $completed, etag: $etag)';
  }
}

/// @nodoc
abstract mixin class _$AssignmentCopyWith<$Res>
    implements $AssignmentCopyWith<$Res> {
  factory _$AssignmentCopyWith(
    _Assignment value,
    $Res Function(_Assignment) _then,
  ) = __$AssignmentCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String courseId,
    String courseCode,
    String title,
    AcademicTimeKind dueTimeKind,
    DateTime? dueAt,
    DateTime? dueDate,
    String? description,
    int? estimatedMinutes,
    String priority,
    bool completed,
    String? etag,
  });
}

/// @nodoc
class __$AssignmentCopyWithImpl<$Res> implements _$AssignmentCopyWith<$Res> {
  __$AssignmentCopyWithImpl(this._self, this._then);

  final _Assignment _self;
  final $Res Function(_Assignment) _then;

  /// Create a copy of Assignment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? courseId = null,
    Object? courseCode = null,
    Object? title = null,
    Object? dueTimeKind = null,
    Object? dueAt = freezed,
    Object? dueDate = freezed,
    Object? description = freezed,
    Object? estimatedMinutes = freezed,
    Object? priority = null,
    Object? completed = null,
    Object? etag = freezed,
  }) {
    return _then(
      _Assignment(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: null == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String,
        courseCode: null == courseCode
            ? _self.courseCode
            : courseCode // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        dueTimeKind: null == dueTimeKind
            ? _self.dueTimeKind
            : dueTimeKind // ignore: cast_nullable_to_non_nullable
                  as AcademicTimeKind,
        dueAt: freezed == dueAt
            ? _self.dueAt
            : dueAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        dueDate: freezed == dueDate
            ? _self.dueDate
            : dueDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        estimatedMinutes: freezed == estimatedMinutes
            ? _self.estimatedMinutes
            : estimatedMinutes // ignore: cast_nullable_to_non_nullable
                  as int?,
        priority: null == priority
            ? _self.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as String,
        completed: null == completed
            ? _self.completed
            : completed // ignore: cast_nullable_to_non_nullable
                  as bool,
        etag: freezed == etag
            ? _self.etag
            : etag // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$Exam {
  String get id;
  String get courseId;
  String get courseCode;
  String get title;
  String get examType;
  AcademicTimeKind get scheduleKind;
  DateTime? get startsAt;
  DateTime? get examDate;
  String? get location;
  String? get sourceCitationLabel;

  /// Create a copy of Exam
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ExamCopyWith<Exam> get copyWith =>
      _$ExamCopyWithImpl<Exam>(this as Exam, _$identity);

  /// Serializes this Exam to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as Exam;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Exam &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.courseId, _this.courseId) ||
                other.courseId == _this.courseId) &&
            (identical(other.courseCode, _this.courseCode) ||
                other.courseCode == _this.courseCode) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.examType, _this.examType) ||
                other.examType == _this.examType) &&
            (identical(other.scheduleKind, _this.scheduleKind) ||
                other.scheduleKind == _this.scheduleKind) &&
            (identical(other.startsAt, _this.startsAt) ||
                other.startsAt == _this.startsAt) &&
            (identical(other.examDate, _this.examDate) ||
                other.examDate == _this.examDate) &&
            (identical(other.location, _this.location) ||
                other.location == _this.location) &&
            (identical(other.sourceCitationLabel, _this.sourceCitationLabel) ||
                other.sourceCitationLabel == _this.sourceCitationLabel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Exam;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.courseId,
      _this.courseCode,
      _this.title,
      _this.examType,
      _this.scheduleKind,
      _this.startsAt,
      _this.examDate,
      _this.location,
      _this.sourceCitationLabel,
    );
  }

  @override
  String toString() {
    final _this = this as Exam;
    return 'Exam(id: ${_this.id}, courseId: ${_this.courseId}, courseCode: ${_this.courseCode}, title: ${_this.title}, examType: ${_this.examType}, scheduleKind: ${_this.scheduleKind}, startsAt: ${_this.startsAt}, examDate: ${_this.examDate}, location: ${_this.location}, sourceCitationLabel: ${_this.sourceCitationLabel})';
  }
}

/// @nodoc
abstract mixin class $ExamCopyWith<$Res> {
  factory $ExamCopyWith(Exam value, $Res Function(Exam) _then) =
      _$ExamCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String courseId,
    String courseCode,
    String title,
    String examType,
    AcademicTimeKind scheduleKind,
    DateTime? startsAt,
    DateTime? examDate,
    String? location,
    String? sourceCitationLabel,
  });
}

/// @nodoc
class _$ExamCopyWithImpl<$Res> implements $ExamCopyWith<$Res> {
  _$ExamCopyWithImpl(this._self, this._then);

  final Exam _self;
  final $Res Function(Exam) _then;

  /// Create a copy of Exam
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? courseId = null,
    Object? courseCode = null,
    Object? title = null,
    Object? examType = null,
    Object? scheduleKind = null,
    Object? startsAt = freezed,
    Object? examDate = freezed,
    Object? location = freezed,
    Object? sourceCitationLabel = freezed,
  }) {
    return _then(
      Exam(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: null == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String,
        courseCode: null == courseCode
            ? _self.courseCode
            : courseCode // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        examType: null == examType
            ? _self.examType
            : examType // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduleKind: null == scheduleKind
            ? _self.scheduleKind
            : scheduleKind // ignore: cast_nullable_to_non_nullable
                  as AcademicTimeKind,
        startsAt: freezed == startsAt
            ? _self.startsAt
            : startsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        examDate: freezed == examDate
            ? _self.examDate
            : examDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        location: freezed == location
            ? _self.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        sourceCitationLabel: freezed == sourceCitationLabel
            ? _self.sourceCitationLabel
            : sourceCitationLabel // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Exam].
extension ExamPatterns on Exam {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Exam value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Exam() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(TResult Function(_Exam value) $default) {
    final _that = this;
    switch (_that) {
      case _Exam():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Exam value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Exam() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String id,
      String courseId,
      String courseCode,
      String title,
      String examType,
      AcademicTimeKind scheduleKind,
      DateTime? startsAt,
      DateTime? examDate,
      String? location,
      String? sourceCitationLabel,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Exam() when $default != null:
        return $default(
          _that.id,
          _that.courseId,
          _that.courseCode,
          _that.title,
          _that.examType,
          _that.scheduleKind,
          _that.startsAt,
          _that.examDate,
          _that.location,
          _that.sourceCitationLabel,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String id,
      String courseId,
      String courseCode,
      String title,
      String examType,
      AcademicTimeKind scheduleKind,
      DateTime? startsAt,
      DateTime? examDate,
      String? location,
      String? sourceCitationLabel,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Exam():
        return $default(
          _that.id,
          _that.courseId,
          _that.courseCode,
          _that.title,
          _that.examType,
          _that.scheduleKind,
          _that.startsAt,
          _that.examDate,
          _that.location,
          _that.sourceCitationLabel,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String id,
      String courseId,
      String courseCode,
      String title,
      String examType,
      AcademicTimeKind scheduleKind,
      DateTime? startsAt,
      DateTime? examDate,
      String? location,
      String? sourceCitationLabel,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Exam() when $default != null:
        return $default(
          _that.id,
          _that.courseId,
          _that.courseCode,
          _that.title,
          _that.examType,
          _that.scheduleKind,
          _that.startsAt,
          _that.examDate,
          _that.location,
          _that.sourceCitationLabel,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Exam implements Exam {
  const _Exam({
    required this.id,
    required this.courseId,
    required this.courseCode,
    required this.title,
    required this.examType,
    required this.scheduleKind,
    this.startsAt,
    this.examDate,
    this.location,
    this.sourceCitationLabel,
  });
  factory _Exam.fromJson(Map<String, dynamic> json) => _$ExamFromJson(json);

  @override
  final String id;
  @override
  final String courseId;
  @override
  final String courseCode;
  @override
  final String title;
  @override
  final String examType;
  @override
  final AcademicTimeKind scheduleKind;
  @override
  final DateTime? startsAt;
  @override
  final DateTime? examDate;
  @override
  final String? location;
  @override
  final String? sourceCitationLabel;

  /// Create a copy of Exam
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ExamCopyWith<_Exam> get copyWith =>
      __$ExamCopyWithImpl<_Exam>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ExamToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Exam &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.courseCode, courseCode) ||
                other.courseCode == courseCode) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.examType, examType) ||
                other.examType == examType) &&
            (identical(other.scheduleKind, scheduleKind) ||
                other.scheduleKind == scheduleKind) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.examDate, examDate) ||
                other.examDate == examDate) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.sourceCitationLabel, sourceCitationLabel) ||
                other.sourceCitationLabel == sourceCitationLabel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      id,
      courseId,
      courseCode,
      title,
      examType,
      scheduleKind,
      startsAt,
      examDate,
      location,
      sourceCitationLabel,
    );
  }

  @override
  String toString() {
    return 'Exam(id: $id, courseId: $courseId, courseCode: $courseCode, title: $title, examType: $examType, scheduleKind: $scheduleKind, startsAt: $startsAt, examDate: $examDate, location: $location, sourceCitationLabel: $sourceCitationLabel)';
  }
}

/// @nodoc
abstract mixin class _$ExamCopyWith<$Res> implements $ExamCopyWith<$Res> {
  factory _$ExamCopyWith(_Exam value, $Res Function(_Exam) _then) =
      __$ExamCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String courseId,
    String courseCode,
    String title,
    String examType,
    AcademicTimeKind scheduleKind,
    DateTime? startsAt,
    DateTime? examDate,
    String? location,
    String? sourceCitationLabel,
  });
}

/// @nodoc
class __$ExamCopyWithImpl<$Res> implements _$ExamCopyWith<$Res> {
  __$ExamCopyWithImpl(this._self, this._then);

  final _Exam _self;
  final $Res Function(_Exam) _then;

  /// Create a copy of Exam
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? courseId = null,
    Object? courseCode = null,
    Object? title = null,
    Object? examType = null,
    Object? scheduleKind = null,
    Object? startsAt = freezed,
    Object? examDate = freezed,
    Object? location = freezed,
    Object? sourceCitationLabel = freezed,
  }) {
    return _then(
      _Exam(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: null == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String,
        courseCode: null == courseCode
            ? _self.courseCode
            : courseCode // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        examType: null == examType
            ? _self.examType
            : examType // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduleKind: null == scheduleKind
            ? _self.scheduleKind
            : scheduleKind // ignore: cast_nullable_to_non_nullable
                  as AcademicTimeKind,
        startsAt: freezed == startsAt
            ? _self.startsAt
            : startsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        examDate: freezed == examDate
            ? _self.examDate
            : examDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        location: freezed == location
            ? _self.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        sourceCitationLabel: freezed == sourceCitationLabel
            ? _self.sourceCitationLabel
            : sourceCitationLabel // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$CalendarEvent {
  String get id;
  String get title;
  String get eventType;
  AcademicTimeKind get timeKind;
  DateTime? get startsAt;
  DateTime? get endsAt;
  DateTime? get startsOn;
  DateTime? get endsOn;
  String? get courseId;
  String? get courseCode;
  String? get description;
  String? get location;
  String? get etag;

  /// Create a copy of CalendarEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CalendarEventCopyWith<CalendarEvent> get copyWith =>
      _$CalendarEventCopyWithImpl<CalendarEvent>(
        this as CalendarEvent,
        _$identity,
      );

  /// Serializes this CalendarEvent to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as CalendarEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CalendarEvent &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.eventType, _this.eventType) ||
                other.eventType == _this.eventType) &&
            (identical(other.timeKind, _this.timeKind) ||
                other.timeKind == _this.timeKind) &&
            (identical(other.startsAt, _this.startsAt) ||
                other.startsAt == _this.startsAt) &&
            (identical(other.endsAt, _this.endsAt) ||
                other.endsAt == _this.endsAt) &&
            (identical(other.startsOn, _this.startsOn) ||
                other.startsOn == _this.startsOn) &&
            (identical(other.endsOn, _this.endsOn) ||
                other.endsOn == _this.endsOn) &&
            (identical(other.courseId, _this.courseId) ||
                other.courseId == _this.courseId) &&
            (identical(other.courseCode, _this.courseCode) ||
                other.courseCode == _this.courseCode) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.location, _this.location) ||
                other.location == _this.location) &&
            (identical(other.etag, _this.etag) || other.etag == _this.etag));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as CalendarEvent;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.title,
      _this.eventType,
      _this.timeKind,
      _this.startsAt,
      _this.endsAt,
      _this.startsOn,
      _this.endsOn,
      _this.courseId,
      _this.courseCode,
      _this.description,
      _this.location,
      _this.etag,
    );
  }

  @override
  String toString() {
    final _this = this as CalendarEvent;
    return 'CalendarEvent(id: ${_this.id}, title: ${_this.title}, eventType: ${_this.eventType}, timeKind: ${_this.timeKind}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, startsOn: ${_this.startsOn}, endsOn: ${_this.endsOn}, courseId: ${_this.courseId}, courseCode: ${_this.courseCode}, description: ${_this.description}, location: ${_this.location}, etag: ${_this.etag})';
  }
}

/// @nodoc
abstract mixin class $CalendarEventCopyWith<$Res> {
  factory $CalendarEventCopyWith(
    CalendarEvent value,
    $Res Function(CalendarEvent) _then,
  ) = _$CalendarEventCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String title,
    String eventType,
    AcademicTimeKind timeKind,
    DateTime? startsAt,
    DateTime? endsAt,
    DateTime? startsOn,
    DateTime? endsOn,
    String? courseId,
    String? courseCode,
    String? description,
    String? location,
    String? etag,
  });
}

/// @nodoc
class _$CalendarEventCopyWithImpl<$Res>
    implements $CalendarEventCopyWith<$Res> {
  _$CalendarEventCopyWithImpl(this._self, this._then);

  final CalendarEvent _self;
  final $Res Function(CalendarEvent) _then;

  /// Create a copy of CalendarEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? eventType = null,
    Object? timeKind = null,
    Object? startsAt = freezed,
    Object? endsAt = freezed,
    Object? startsOn = freezed,
    Object? endsOn = freezed,
    Object? courseId = freezed,
    Object? courseCode = freezed,
    Object? description = freezed,
    Object? location = freezed,
    Object? etag = freezed,
  }) {
    return _then(
      CalendarEvent(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        eventType: null == eventType
            ? _self.eventType
            : eventType // ignore: cast_nullable_to_non_nullable
                  as String,
        timeKind: null == timeKind
            ? _self.timeKind
            : timeKind // ignore: cast_nullable_to_non_nullable
                  as AcademicTimeKind,
        startsAt: freezed == startsAt
            ? _self.startsAt
            : startsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endsAt: freezed == endsAt
            ? _self.endsAt
            : endsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        startsOn: freezed == startsOn
            ? _self.startsOn
            : startsOn // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endsOn: freezed == endsOn
            ? _self.endsOn
            : endsOn // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        courseId: freezed == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String?,
        courseCode: freezed == courseCode
            ? _self.courseCode
            : courseCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _self.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        etag: freezed == etag
            ? _self.etag
            : etag // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CalendarEvent].
extension CalendarEventPatterns on CalendarEvent {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_CalendarEvent value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalendarEvent() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_CalendarEvent value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarEvent():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_CalendarEvent value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarEvent() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String id,
      String title,
      String eventType,
      AcademicTimeKind timeKind,
      DateTime? startsAt,
      DateTime? endsAt,
      DateTime? startsOn,
      DateTime? endsOn,
      String? courseId,
      String? courseCode,
      String? description,
      String? location,
      String? etag,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalendarEvent() when $default != null:
        return $default(
          _that.id,
          _that.title,
          _that.eventType,
          _that.timeKind,
          _that.startsAt,
          _that.endsAt,
          _that.startsOn,
          _that.endsOn,
          _that.courseId,
          _that.courseCode,
          _that.description,
          _that.location,
          _that.etag,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String id,
      String title,
      String eventType,
      AcademicTimeKind timeKind,
      DateTime? startsAt,
      DateTime? endsAt,
      DateTime? startsOn,
      DateTime? endsOn,
      String? courseId,
      String? courseCode,
      String? description,
      String? location,
      String? etag,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarEvent():
        return $default(
          _that.id,
          _that.title,
          _that.eventType,
          _that.timeKind,
          _that.startsAt,
          _that.endsAt,
          _that.startsOn,
          _that.endsOn,
          _that.courseId,
          _that.courseCode,
          _that.description,
          _that.location,
          _that.etag,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String id,
      String title,
      String eventType,
      AcademicTimeKind timeKind,
      DateTime? startsAt,
      DateTime? endsAt,
      DateTime? startsOn,
      DateTime? endsOn,
      String? courseId,
      String? courseCode,
      String? description,
      String? location,
      String? etag,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarEvent() when $default != null:
        return $default(
          _that.id,
          _that.title,
          _that.eventType,
          _that.timeKind,
          _that.startsAt,
          _that.endsAt,
          _that.startsOn,
          _that.endsOn,
          _that.courseId,
          _that.courseCode,
          _that.description,
          _that.location,
          _that.etag,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CalendarEvent implements CalendarEvent {
  const _CalendarEvent({
    required this.id,
    required this.title,
    required this.eventType,
    required this.timeKind,
    this.startsAt,
    this.endsAt,
    this.startsOn,
    this.endsOn,
    this.courseId,
    this.courseCode,
    this.description,
    this.location,
    this.etag,
  });
  factory _CalendarEvent.fromJson(Map<String, dynamic> json) =>
      _$CalendarEventFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String eventType;
  @override
  final AcademicTimeKind timeKind;
  @override
  final DateTime? startsAt;
  @override
  final DateTime? endsAt;
  @override
  final DateTime? startsOn;
  @override
  final DateTime? endsOn;
  @override
  final String? courseId;
  @override
  final String? courseCode;
  @override
  final String? description;
  @override
  final String? location;
  @override
  final String? etag;

  /// Create a copy of CalendarEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CalendarEventCopyWith<_CalendarEvent> get copyWith =>
      __$CalendarEventCopyWithImpl<_CalendarEvent>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CalendarEventToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CalendarEvent &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType) &&
            (identical(other.timeKind, timeKind) ||
                other.timeKind == timeKind) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.startsOn, startsOn) ||
                other.startsOn == startsOn) &&
            (identical(other.endsOn, endsOn) || other.endsOn == endsOn) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.courseCode, courseCode) ||
                other.courseCode == courseCode) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.etag, etag) || other.etag == etag));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      id,
      title,
      eventType,
      timeKind,
      startsAt,
      endsAt,
      startsOn,
      endsOn,
      courseId,
      courseCode,
      description,
      location,
      etag,
    );
  }

  @override
  String toString() {
    return 'CalendarEvent(id: $id, title: $title, eventType: $eventType, timeKind: $timeKind, startsAt: $startsAt, endsAt: $endsAt, startsOn: $startsOn, endsOn: $endsOn, courseId: $courseId, courseCode: $courseCode, description: $description, location: $location, etag: $etag)';
  }
}

/// @nodoc
abstract mixin class _$CalendarEventCopyWith<$Res>
    implements $CalendarEventCopyWith<$Res> {
  factory _$CalendarEventCopyWith(
    _CalendarEvent value,
    $Res Function(_CalendarEvent) _then,
  ) = __$CalendarEventCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String eventType,
    AcademicTimeKind timeKind,
    DateTime? startsAt,
    DateTime? endsAt,
    DateTime? startsOn,
    DateTime? endsOn,
    String? courseId,
    String? courseCode,
    String? description,
    String? location,
    String? etag,
  });
}

/// @nodoc
class __$CalendarEventCopyWithImpl<$Res>
    implements _$CalendarEventCopyWith<$Res> {
  __$CalendarEventCopyWithImpl(this._self, this._then);

  final _CalendarEvent _self;
  final $Res Function(_CalendarEvent) _then;

  /// Create a copy of CalendarEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? eventType = null,
    Object? timeKind = null,
    Object? startsAt = freezed,
    Object? endsAt = freezed,
    Object? startsOn = freezed,
    Object? endsOn = freezed,
    Object? courseId = freezed,
    Object? courseCode = freezed,
    Object? description = freezed,
    Object? location = freezed,
    Object? etag = freezed,
  }) {
    return _then(
      _CalendarEvent(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        eventType: null == eventType
            ? _self.eventType
            : eventType // ignore: cast_nullable_to_non_nullable
                  as String,
        timeKind: null == timeKind
            ? _self.timeKind
            : timeKind // ignore: cast_nullable_to_non_nullable
                  as AcademicTimeKind,
        startsAt: freezed == startsAt
            ? _self.startsAt
            : startsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endsAt: freezed == endsAt
            ? _self.endsAt
            : endsAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        startsOn: freezed == startsOn
            ? _self.startsOn
            : startsOn // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endsOn: freezed == endsOn
            ? _self.endsOn
            : endsOn // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        courseId: freezed == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String?,
        courseCode: freezed == courseCode
            ? _self.courseCode
            : courseCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _self.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        etag: freezed == etag
            ? _self.etag
            : etag // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$UploadGrant {
  String get uploadId;
  String get uploadUrl;
  DateTime get expiresAt;
  int get maxBytes;
  Map<String, String> get requiredHeaders;

  /// Create a copy of UploadGrant
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UploadGrantCopyWith<UploadGrant> get copyWith =>
      _$UploadGrantCopyWithImpl<UploadGrant>(this as UploadGrant, _$identity);

  /// Serializes this UploadGrant to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as UploadGrant;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UploadGrant &&
            (identical(other.uploadId, _this.uploadId) ||
                other.uploadId == _this.uploadId) &&
            (identical(other.uploadUrl, _this.uploadUrl) ||
                other.uploadUrl == _this.uploadUrl) &&
            (identical(other.expiresAt, _this.expiresAt) ||
                other.expiresAt == _this.expiresAt) &&
            (identical(other.maxBytes, _this.maxBytes) ||
                other.maxBytes == _this.maxBytes) &&
            const DeepCollectionEquality().equals(
              other.requiredHeaders,
              _this.requiredHeaders,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as UploadGrant;
    return Object.hash(
      runtimeType,
      _this.uploadId,
      _this.uploadUrl,
      _this.expiresAt,
      _this.maxBytes,
      const DeepCollectionEquality().hash(_this.requiredHeaders),
    );
  }

  @override
  String toString() {
    final _this = this as UploadGrant;
    return 'UploadGrant(uploadId: ${_this.uploadId}, uploadUrl: ${_this.uploadUrl}, expiresAt: ${_this.expiresAt}, maxBytes: ${_this.maxBytes}, requiredHeaders: ${_this.requiredHeaders})';
  }
}

/// @nodoc
abstract mixin class $UploadGrantCopyWith<$Res> {
  factory $UploadGrantCopyWith(
    UploadGrant value,
    $Res Function(UploadGrant) _then,
  ) = _$UploadGrantCopyWithImpl;
  @useResult
  $Res call({
    String uploadId,
    String uploadUrl,
    DateTime expiresAt,
    int maxBytes,
    Map<String, String> requiredHeaders,
  });
}

/// @nodoc
class _$UploadGrantCopyWithImpl<$Res> implements $UploadGrantCopyWith<$Res> {
  _$UploadGrantCopyWithImpl(this._self, this._then);

  final UploadGrant _self;
  final $Res Function(UploadGrant) _then;

  /// Create a copy of UploadGrant
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uploadId = null,
    Object? uploadUrl = null,
    Object? expiresAt = null,
    Object? maxBytes = null,
    Object? requiredHeaders = null,
  }) {
    return _then(
      UploadGrant(
        uploadId: null == uploadId
            ? _self.uploadId
            : uploadId // ignore: cast_nullable_to_non_nullable
                  as String,
        uploadUrl: null == uploadUrl
            ? _self.uploadUrl
            : uploadUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        expiresAt: null == expiresAt
            ? _self.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        maxBytes: null == maxBytes
            ? _self.maxBytes
            : maxBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        requiredHeaders: null == requiredHeaders
            ? _self.requiredHeaders
            : requiredHeaders // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [UploadGrant].
extension UploadGrantPatterns on UploadGrant {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_UploadGrant value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UploadGrant() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_UploadGrant value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UploadGrant():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_UploadGrant value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UploadGrant() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String uploadId,
      String uploadUrl,
      DateTime expiresAt,
      int maxBytes,
      Map<String, String> requiredHeaders,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UploadGrant() when $default != null:
        return $default(
          _that.uploadId,
          _that.uploadUrl,
          _that.expiresAt,
          _that.maxBytes,
          _that.requiredHeaders,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String uploadId,
      String uploadUrl,
      DateTime expiresAt,
      int maxBytes,
      Map<String, String> requiredHeaders,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UploadGrant():
        return $default(
          _that.uploadId,
          _that.uploadUrl,
          _that.expiresAt,
          _that.maxBytes,
          _that.requiredHeaders,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String uploadId,
      String uploadUrl,
      DateTime expiresAt,
      int maxBytes,
      Map<String, String> requiredHeaders,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UploadGrant() when $default != null:
        return $default(
          _that.uploadId,
          _that.uploadUrl,
          _that.expiresAt,
          _that.maxBytes,
          _that.requiredHeaders,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UploadGrant implements UploadGrant {
  const _UploadGrant({
    required this.uploadId,
    required this.uploadUrl,
    required this.expiresAt,
    required this.maxBytes,
    Map<String, String> requiredHeaders = const <String, String>{},
  }) : _requiredHeaders = requiredHeaders;
  factory _UploadGrant.fromJson(Map<String, dynamic> json) =>
      _$UploadGrantFromJson(json);

  @override
  final String uploadId;
  @override
  final String uploadUrl;
  @override
  final DateTime expiresAt;
  @override
  final int maxBytes;
  final Map<String, String> _requiredHeaders;
  @override
  @JsonKey()
  Map<String, String> get requiredHeaders {
    if (_requiredHeaders is EqualUnmodifiableMapView) return _requiredHeaders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_requiredHeaders);
  }

  /// Create a copy of UploadGrant
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UploadGrantCopyWith<_UploadGrant> get copyWith =>
      __$UploadGrantCopyWithImpl<_UploadGrant>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UploadGrantToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UploadGrant &&
            (identical(other.uploadId, uploadId) ||
                other.uploadId == uploadId) &&
            (identical(other.uploadUrl, uploadUrl) ||
                other.uploadUrl == uploadUrl) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.maxBytes, maxBytes) ||
                other.maxBytes == maxBytes) &&
            const DeepCollectionEquality().equals(
              other.requiredHeaders,
              _requiredHeaders,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      uploadId,
      uploadUrl,
      expiresAt,
      maxBytes,
      const DeepCollectionEquality().hash(_requiredHeaders),
    );
  }

  @override
  String toString() {
    return 'UploadGrant(uploadId: $uploadId, uploadUrl: $uploadUrl, expiresAt: $expiresAt, maxBytes: $maxBytes, requiredHeaders: $requiredHeaders)';
  }
}

/// @nodoc
abstract mixin class _$UploadGrantCopyWith<$Res>
    implements $UploadGrantCopyWith<$Res> {
  factory _$UploadGrantCopyWith(
    _UploadGrant value,
    $Res Function(_UploadGrant) _then,
  ) = __$UploadGrantCopyWithImpl;
  @override
  @useResult
  $Res call({
    String uploadId,
    String uploadUrl,
    DateTime expiresAt,
    int maxBytes,
    Map<String, String> requiredHeaders,
  });
}

/// @nodoc
class __$UploadGrantCopyWithImpl<$Res> implements _$UploadGrantCopyWith<$Res> {
  __$UploadGrantCopyWithImpl(this._self, this._then);

  final _UploadGrant _self;
  final $Res Function(_UploadGrant) _then;

  /// Create a copy of UploadGrant
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? uploadId = null,
    Object? uploadUrl = null,
    Object? expiresAt = null,
    Object? maxBytes = null,
    Object? requiredHeaders = null,
  }) {
    return _then(
      _UploadGrant(
        uploadId: null == uploadId
            ? _self.uploadId
            : uploadId // ignore: cast_nullable_to_non_nullable
                  as String,
        uploadUrl: null == uploadUrl
            ? _self.uploadUrl
            : uploadUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        expiresAt: null == expiresAt
            ? _self.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        maxBytes: null == maxBytes
            ? _self.maxBytes
            : maxBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        requiredHeaders: null == requiredHeaders
            ? _self._requiredHeaders
            : requiredHeaders // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>,
      ),
    );
  }
}

/// @nodoc
mixin _$SyllabusImportStatus {
  String get importId;
  ImportState get state;
  double get progressPercent;
  String? get safeMessage;
  String? get failureCode;
  DateTime? get updatedAt;

  /// Create a copy of SyllabusImportStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyllabusImportStatusCopyWith<SyllabusImportStatus> get copyWith =>
      _$SyllabusImportStatusCopyWithImpl<SyllabusImportStatus>(
        this as SyllabusImportStatus,
        _$identity,
      );

  /// Serializes this SyllabusImportStatus to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as SyllabusImportStatus;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyllabusImportStatus &&
            (identical(other.importId, _this.importId) ||
                other.importId == _this.importId) &&
            (identical(other.state, _this.state) ||
                other.state == _this.state) &&
            (identical(other.progressPercent, _this.progressPercent) ||
                other.progressPercent == _this.progressPercent) &&
            (identical(other.safeMessage, _this.safeMessage) ||
                other.safeMessage == _this.safeMessage) &&
            (identical(other.failureCode, _this.failureCode) ||
                other.failureCode == _this.failureCode) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as SyllabusImportStatus;
    return Object.hash(
      runtimeType,
      _this.importId,
      _this.state,
      _this.progressPercent,
      _this.safeMessage,
      _this.failureCode,
      _this.updatedAt,
    );
  }

  @override
  String toString() {
    final _this = this as SyllabusImportStatus;
    return 'SyllabusImportStatus(importId: ${_this.importId}, state: ${_this.state}, progressPercent: ${_this.progressPercent}, safeMessage: ${_this.safeMessage}, failureCode: ${_this.failureCode}, updatedAt: ${_this.updatedAt})';
  }
}

/// @nodoc
abstract mixin class $SyllabusImportStatusCopyWith<$Res> {
  factory $SyllabusImportStatusCopyWith(
    SyllabusImportStatus value,
    $Res Function(SyllabusImportStatus) _then,
  ) = _$SyllabusImportStatusCopyWithImpl;
  @useResult
  $Res call({
    String importId,
    ImportState state,
    double progressPercent,
    String? safeMessage,
    String? failureCode,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$SyllabusImportStatusCopyWithImpl<$Res>
    implements $SyllabusImportStatusCopyWith<$Res> {
  _$SyllabusImportStatusCopyWithImpl(this._self, this._then);

  final SyllabusImportStatus _self;
  final $Res Function(SyllabusImportStatus) _then;

  /// Create a copy of SyllabusImportStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? importId = null,
    Object? state = null,
    Object? progressPercent = null,
    Object? safeMessage = freezed,
    Object? failureCode = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      SyllabusImportStatus(
        importId: null == importId
            ? _self.importId
            : importId // ignore: cast_nullable_to_non_nullable
                  as String,
        state: null == state
            ? _self.state
            : state // ignore: cast_nullable_to_non_nullable
                  as ImportState,
        progressPercent: null == progressPercent
            ? _self.progressPercent
            : progressPercent // ignore: cast_nullable_to_non_nullable
                  as double,
        safeMessage: freezed == safeMessage
            ? _self.safeMessage
            : safeMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
        failureCode: freezed == failureCode
            ? _self.failureCode
            : failureCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [SyllabusImportStatus].
extension SyllabusImportStatusPatterns on SyllabusImportStatus {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_SyllabusImportStatus value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SyllabusImportStatus() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_SyllabusImportStatus value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyllabusImportStatus():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_SyllabusImportStatus value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyllabusImportStatus() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String importId,
      ImportState state,
      double progressPercent,
      String? safeMessage,
      String? failureCode,
      DateTime? updatedAt,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SyllabusImportStatus() when $default != null:
        return $default(
          _that.importId,
          _that.state,
          _that.progressPercent,
          _that.safeMessage,
          _that.failureCode,
          _that.updatedAt,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String importId,
      ImportState state,
      double progressPercent,
      String? safeMessage,
      String? failureCode,
      DateTime? updatedAt,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyllabusImportStatus():
        return $default(
          _that.importId,
          _that.state,
          _that.progressPercent,
          _that.safeMessage,
          _that.failureCode,
          _that.updatedAt,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String importId,
      ImportState state,
      double progressPercent,
      String? safeMessage,
      String? failureCode,
      DateTime? updatedAt,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SyllabusImportStatus() when $default != null:
        return $default(
          _that.importId,
          _that.state,
          _that.progressPercent,
          _that.safeMessage,
          _that.failureCode,
          _that.updatedAt,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SyllabusImportStatus implements SyllabusImportStatus {
  const _SyllabusImportStatus({
    required this.importId,
    required this.state,
    required this.progressPercent,
    this.safeMessage,
    this.failureCode,
    this.updatedAt,
  });
  factory _SyllabusImportStatus.fromJson(Map<String, dynamic> json) =>
      _$SyllabusImportStatusFromJson(json);

  @override
  final String importId;
  @override
  final ImportState state;
  @override
  final double progressPercent;
  @override
  final String? safeMessage;
  @override
  final String? failureCode;
  @override
  final DateTime? updatedAt;

  /// Create a copy of SyllabusImportStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SyllabusImportStatusCopyWith<_SyllabusImportStatus> get copyWith =>
      __$SyllabusImportStatusCopyWithImpl<_SyllabusImportStatus>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$SyllabusImportStatusToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SyllabusImportStatus &&
            (identical(other.importId, importId) ||
                other.importId == importId) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.progressPercent, progressPercent) ||
                other.progressPercent == progressPercent) &&
            (identical(other.safeMessage, safeMessage) ||
                other.safeMessage == safeMessage) &&
            (identical(other.failureCode, failureCode) ||
                other.failureCode == failureCode) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      importId,
      state,
      progressPercent,
      safeMessage,
      failureCode,
      updatedAt,
    );
  }

  @override
  String toString() {
    return 'SyllabusImportStatus(importId: $importId, state: $state, progressPercent: $progressPercent, safeMessage: $safeMessage, failureCode: $failureCode, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$SyllabusImportStatusCopyWith<$Res>
    implements $SyllabusImportStatusCopyWith<$Res> {
  factory _$SyllabusImportStatusCopyWith(
    _SyllabusImportStatus value,
    $Res Function(_SyllabusImportStatus) _then,
  ) = __$SyllabusImportStatusCopyWithImpl;
  @override
  @useResult
  $Res call({
    String importId,
    ImportState state,
    double progressPercent,
    String? safeMessage,
    String? failureCode,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$SyllabusImportStatusCopyWithImpl<$Res>
    implements _$SyllabusImportStatusCopyWith<$Res> {
  __$SyllabusImportStatusCopyWithImpl(this._self, this._then);

  final _SyllabusImportStatus _self;
  final $Res Function(_SyllabusImportStatus) _then;

  /// Create a copy of SyllabusImportStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? importId = null,
    Object? state = null,
    Object? progressPercent = null,
    Object? safeMessage = freezed,
    Object? failureCode = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _SyllabusImportStatus(
        importId: null == importId
            ? _self.importId
            : importId // ignore: cast_nullable_to_non_nullable
                  as String,
        state: null == state
            ? _self.state
            : state // ignore: cast_nullable_to_non_nullable
                  as ImportState,
        progressPercent: null == progressPercent
            ? _self.progressPercent
            : progressPercent // ignore: cast_nullable_to_non_nullable
                  as double,
        safeMessage: freezed == safeMessage
            ? _self.safeMessage
            : safeMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
        failureCode: freezed == failureCode
            ? _self.failureCode
            : failureCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
mixin _$ReviewFact {
  String get id;
  String get factType;
  String get label;
  Map<String, Object?> get value;
  double get confidence;
  int get sourcePageStart;
  int get sourcePageEnd;
  String get reviewStatus;
  String? get etag;

  /// Create a copy of ReviewFact
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReviewFactCopyWith<ReviewFact> get copyWith =>
      _$ReviewFactCopyWithImpl<ReviewFact>(this as ReviewFact, _$identity);

  /// Serializes this ReviewFact to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as ReviewFact;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReviewFact &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.factType, _this.factType) ||
                other.factType == _this.factType) &&
            (identical(other.label, _this.label) ||
                other.label == _this.label) &&
            const DeepCollectionEquality().equals(other.value, _this.value) &&
            (identical(other.confidence, _this.confidence) ||
                other.confidence == _this.confidence) &&
            (identical(other.sourcePageStart, _this.sourcePageStart) ||
                other.sourcePageStart == _this.sourcePageStart) &&
            (identical(other.sourcePageEnd, _this.sourcePageEnd) ||
                other.sourcePageEnd == _this.sourcePageEnd) &&
            (identical(other.reviewStatus, _this.reviewStatus) ||
                other.reviewStatus == _this.reviewStatus) &&
            (identical(other.etag, _this.etag) || other.etag == _this.etag));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ReviewFact;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.factType,
      _this.label,
      const DeepCollectionEquality().hash(_this.value),
      _this.confidence,
      _this.sourcePageStart,
      _this.sourcePageEnd,
      _this.reviewStatus,
      _this.etag,
    );
  }

  @override
  String toString() {
    final _this = this as ReviewFact;
    return 'ReviewFact(id: ${_this.id}, factType: ${_this.factType}, label: ${_this.label}, value: ${_this.value}, confidence: ${_this.confidence}, sourcePageStart: ${_this.sourcePageStart}, sourcePageEnd: ${_this.sourcePageEnd}, reviewStatus: ${_this.reviewStatus}, etag: ${_this.etag})';
  }
}

/// @nodoc
abstract mixin class $ReviewFactCopyWith<$Res> {
  factory $ReviewFactCopyWith(
    ReviewFact value,
    $Res Function(ReviewFact) _then,
  ) = _$ReviewFactCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String factType,
    String label,
    Map<String, Object?> value,
    double confidence,
    int sourcePageStart,
    int sourcePageEnd,
    String reviewStatus,
    String? etag,
  });
}

/// @nodoc
class _$ReviewFactCopyWithImpl<$Res> implements $ReviewFactCopyWith<$Res> {
  _$ReviewFactCopyWithImpl(this._self, this._then);

  final ReviewFact _self;
  final $Res Function(ReviewFact) _then;

  /// Create a copy of ReviewFact
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? factType = null,
    Object? label = null,
    Object? value = null,
    Object? confidence = null,
    Object? sourcePageStart = null,
    Object? sourcePageEnd = null,
    Object? reviewStatus = null,
    Object? etag = freezed,
  }) {
    return _then(
      ReviewFact(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        factType: null == factType
            ? _self.factType
            : factType // ignore: cast_nullable_to_non_nullable
                  as String,
        label: null == label
            ? _self.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        value: null == value
            ? _self.value
            : value // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        confidence: null == confidence
            ? _self.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as double,
        sourcePageStart: null == sourcePageStart
            ? _self.sourcePageStart
            : sourcePageStart // ignore: cast_nullable_to_non_nullable
                  as int,
        sourcePageEnd: null == sourcePageEnd
            ? _self.sourcePageEnd
            : sourcePageEnd // ignore: cast_nullable_to_non_nullable
                  as int,
        reviewStatus: null == reviewStatus
            ? _self.reviewStatus
            : reviewStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        etag: freezed == etag
            ? _self.etag
            : etag // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ReviewFact].
extension ReviewFactPatterns on ReviewFact {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ReviewFact value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReviewFact() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ReviewFact value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReviewFact():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ReviewFact value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReviewFact() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String id,
      String factType,
      String label,
      Map<String, Object?> value,
      double confidence,
      int sourcePageStart,
      int sourcePageEnd,
      String reviewStatus,
      String? etag,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReviewFact() when $default != null:
        return $default(
          _that.id,
          _that.factType,
          _that.label,
          _that.value,
          _that.confidence,
          _that.sourcePageStart,
          _that.sourcePageEnd,
          _that.reviewStatus,
          _that.etag,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String id,
      String factType,
      String label,
      Map<String, Object?> value,
      double confidence,
      int sourcePageStart,
      int sourcePageEnd,
      String reviewStatus,
      String? etag,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReviewFact():
        return $default(
          _that.id,
          _that.factType,
          _that.label,
          _that.value,
          _that.confidence,
          _that.sourcePageStart,
          _that.sourcePageEnd,
          _that.reviewStatus,
          _that.etag,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String id,
      String factType,
      String label,
      Map<String, Object?> value,
      double confidence,
      int sourcePageStart,
      int sourcePageEnd,
      String reviewStatus,
      String? etag,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReviewFact() when $default != null:
        return $default(
          _that.id,
          _that.factType,
          _that.label,
          _that.value,
          _that.confidence,
          _that.sourcePageStart,
          _that.sourcePageEnd,
          _that.reviewStatus,
          _that.etag,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ReviewFact implements ReviewFact {
  const _ReviewFact({
    required this.id,
    required this.factType,
    required this.label,
    required Map<String, Object?> value,
    required this.confidence,
    required this.sourcePageStart,
    required this.sourcePageEnd,
    required this.reviewStatus,
    this.etag,
  }) : _value = value;
  factory _ReviewFact.fromJson(Map<String, dynamic> json) =>
      _$ReviewFactFromJson(json);

  @override
  final String id;
  @override
  final String factType;
  @override
  final String label;
  final Map<String, Object?> _value;
  @override
  Map<String, Object?> get value {
    if (_value is EqualUnmodifiableMapView) return _value;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_value);
  }

  @override
  final double confidence;
  @override
  final int sourcePageStart;
  @override
  final int sourcePageEnd;
  @override
  final String reviewStatus;
  @override
  final String? etag;

  /// Create a copy of ReviewFact
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReviewFactCopyWith<_ReviewFact> get copyWith =>
      __$ReviewFactCopyWithImpl<_ReviewFact>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ReviewFactToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReviewFact &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.factType, factType) ||
                other.factType == factType) &&
            (identical(other.label, label) || other.label == label) &&
            const DeepCollectionEquality().equals(other.value, _value) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.sourcePageStart, sourcePageStart) ||
                other.sourcePageStart == sourcePageStart) &&
            (identical(other.sourcePageEnd, sourcePageEnd) ||
                other.sourcePageEnd == sourcePageEnd) &&
            (identical(other.reviewStatus, reviewStatus) ||
                other.reviewStatus == reviewStatus) &&
            (identical(other.etag, etag) || other.etag == etag));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      id,
      factType,
      label,
      const DeepCollectionEquality().hash(_value),
      confidence,
      sourcePageStart,
      sourcePageEnd,
      reviewStatus,
      etag,
    );
  }

  @override
  String toString() {
    return 'ReviewFact(id: $id, factType: $factType, label: $label, value: $value, confidence: $confidence, sourcePageStart: $sourcePageStart, sourcePageEnd: $sourcePageEnd, reviewStatus: $reviewStatus, etag: $etag)';
  }
}

/// @nodoc
abstract mixin class _$ReviewFactCopyWith<$Res>
    implements $ReviewFactCopyWith<$Res> {
  factory _$ReviewFactCopyWith(
    _ReviewFact value,
    $Res Function(_ReviewFact) _then,
  ) = __$ReviewFactCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String factType,
    String label,
    Map<String, Object?> value,
    double confidence,
    int sourcePageStart,
    int sourcePageEnd,
    String reviewStatus,
    String? etag,
  });
}

/// @nodoc
class __$ReviewFactCopyWithImpl<$Res> implements _$ReviewFactCopyWith<$Res> {
  __$ReviewFactCopyWithImpl(this._self, this._then);

  final _ReviewFact _self;
  final $Res Function(_ReviewFact) _then;

  /// Create a copy of ReviewFact
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? factType = null,
    Object? label = null,
    Object? value = null,
    Object? confidence = null,
    Object? sourcePageStart = null,
    Object? sourcePageEnd = null,
    Object? reviewStatus = null,
    Object? etag = freezed,
  }) {
    return _then(
      _ReviewFact(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        factType: null == factType
            ? _self.factType
            : factType // ignore: cast_nullable_to_non_nullable
                  as String,
        label: null == label
            ? _self.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        value: null == value
            ? _self._value
            : value // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        confidence: null == confidence
            ? _self.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as double,
        sourcePageStart: null == sourcePageStart
            ? _self.sourcePageStart
            : sourcePageStart // ignore: cast_nullable_to_non_nullable
                  as int,
        sourcePageEnd: null == sourcePageEnd
            ? _self.sourcePageEnd
            : sourcePageEnd // ignore: cast_nullable_to_non_nullable
                  as int,
        reviewStatus: null == reviewStatus
            ? _self.reviewStatus
            : reviewStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        etag: freezed == etag
            ? _self.etag
            : etag // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$ChatSession {
  String get id;
  String get courseId;
  String? get title;
  DateTime get createdAt;

  /// Create a copy of ChatSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatSessionCopyWith<ChatSession> get copyWith =>
      _$ChatSessionCopyWithImpl<ChatSession>(this as ChatSession, _$identity);

  /// Serializes this ChatSession to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as ChatSession;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatSession &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.courseId, _this.courseId) ||
                other.courseId == _this.courseId) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ChatSession;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.courseId,
      _this.title,
      _this.createdAt,
    );
  }

  @override
  String toString() {
    final _this = this as ChatSession;
    return 'ChatSession(id: ${_this.id}, courseId: ${_this.courseId}, title: ${_this.title}, createdAt: ${_this.createdAt})';
  }
}

/// @nodoc
abstract mixin class $ChatSessionCopyWith<$Res> {
  factory $ChatSessionCopyWith(
    ChatSession value,
    $Res Function(ChatSession) _then,
  ) = _$ChatSessionCopyWithImpl;
  @useResult
  $Res call({String id, String courseId, String? title, DateTime createdAt});
}

/// @nodoc
class _$ChatSessionCopyWithImpl<$Res> implements $ChatSessionCopyWith<$Res> {
  _$ChatSessionCopyWithImpl(this._self, this._then);

  final ChatSession _self;
  final $Res Function(ChatSession) _then;

  /// Create a copy of ChatSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? courseId = null,
    Object? title = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      ChatSession(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: null == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: freezed == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ChatSession].
extension ChatSessionPatterns on ChatSession {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ChatSession value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChatSession() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ChatSession value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatSession():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ChatSession value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatSession() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String id,
      String courseId,
      String? title,
      DateTime createdAt,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChatSession() when $default != null:
        return $default(_that.id, _that.courseId, _that.title, _that.createdAt);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String id,
      String courseId,
      String? title,
      DateTime createdAt,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatSession():
        return $default(_that.id, _that.courseId, _that.title, _that.createdAt);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String id,
      String courseId,
      String? title,
      DateTime createdAt,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatSession() when $default != null:
        return $default(_that.id, _that.courseId, _that.title, _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ChatSession implements ChatSession {
  const _ChatSession({
    required this.id,
    required this.courseId,
    this.title,
    required this.createdAt,
  });
  factory _ChatSession.fromJson(Map<String, dynamic> json) =>
      _$ChatSessionFromJson(json);

  @override
  final String id;
  @override
  final String courseId;
  @override
  final String? title;
  @override
  final DateTime createdAt;

  /// Create a copy of ChatSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChatSessionCopyWith<_ChatSession> get copyWith =>
      __$ChatSessionCopyWithImpl<_ChatSession>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChatSessionToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChatSession &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, id, courseId, title, createdAt);
  }

  @override
  String toString() {
    return 'ChatSession(id: $id, courseId: $courseId, title: $title, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$ChatSessionCopyWith<$Res>
    implements $ChatSessionCopyWith<$Res> {
  factory _$ChatSessionCopyWith(
    _ChatSession value,
    $Res Function(_ChatSession) _then,
  ) = __$ChatSessionCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String courseId, String? title, DateTime createdAt});
}

/// @nodoc
class __$ChatSessionCopyWithImpl<$Res> implements _$ChatSessionCopyWith<$Res> {
  __$ChatSessionCopyWithImpl(this._self, this._then);

  final _ChatSession _self;
  final $Res Function(_ChatSession) _then;

  /// Create a copy of ChatSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? courseId = null,
    Object? title = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _ChatSession(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: null == courseId
            ? _self.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: freezed == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
mixin _$Citation {
  String get citationId;
  String get documentId;
  int get page;
  String get label;

  /// Create a copy of Citation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CitationCopyWith<Citation> get copyWith =>
      _$CitationCopyWithImpl<Citation>(this as Citation, _$identity);

  /// Serializes this Citation to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as Citation;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Citation &&
            (identical(other.citationId, _this.citationId) ||
                other.citationId == _this.citationId) &&
            (identical(other.documentId, _this.documentId) ||
                other.documentId == _this.documentId) &&
            (identical(other.page, _this.page) || other.page == _this.page) &&
            (identical(other.label, _this.label) ||
                other.label == _this.label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Citation;
    return Object.hash(
      runtimeType,
      _this.citationId,
      _this.documentId,
      _this.page,
      _this.label,
    );
  }

  @override
  String toString() {
    final _this = this as Citation;
    return 'Citation(citationId: ${_this.citationId}, documentId: ${_this.documentId}, page: ${_this.page}, label: ${_this.label})';
  }
}

/// @nodoc
abstract mixin class $CitationCopyWith<$Res> {
  factory $CitationCopyWith(Citation value, $Res Function(Citation) _then) =
      _$CitationCopyWithImpl;
  @useResult
  $Res call({String citationId, String documentId, int page, String label});
}

/// @nodoc
class _$CitationCopyWithImpl<$Res> implements $CitationCopyWith<$Res> {
  _$CitationCopyWithImpl(this._self, this._then);

  final Citation _self;
  final $Res Function(Citation) _then;

  /// Create a copy of Citation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? citationId = null,
    Object? documentId = null,
    Object? page = null,
    Object? label = null,
  }) {
    return _then(
      Citation(
        citationId: null == citationId
            ? _self.citationId
            : citationId // ignore: cast_nullable_to_non_nullable
                  as String,
        documentId: null == documentId
            ? _self.documentId
            : documentId // ignore: cast_nullable_to_non_nullable
                  as String,
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        label: null == label
            ? _self.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [Citation].
extension CitationPatterns on Citation {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_Citation value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Citation() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_Citation value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Citation():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_Citation value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Citation() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String citationId,
      String documentId,
      int page,
      String label,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Citation() when $default != null:
        return $default(
          _that.citationId,
          _that.documentId,
          _that.page,
          _that.label,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String citationId,
      String documentId,
      int page,
      String label,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Citation():
        return $default(
          _that.citationId,
          _that.documentId,
          _that.page,
          _that.label,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String citationId,
      String documentId,
      int page,
      String label,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Citation() when $default != null:
        return $default(
          _that.citationId,
          _that.documentId,
          _that.page,
          _that.label,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Citation implements Citation {
  const _Citation({
    required this.citationId,
    required this.documentId,
    required this.page,
    required this.label,
  });
  factory _Citation.fromJson(Map<String, dynamic> json) =>
      _$CitationFromJson(json);

  @override
  final String citationId;
  @override
  final String documentId;
  @override
  final int page;
  @override
  final String label;

  /// Create a copy of Citation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CitationCopyWith<_Citation> get copyWith =>
      __$CitationCopyWithImpl<_Citation>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CitationToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Citation &&
            (identical(other.citationId, citationId) ||
                other.citationId == citationId) &&
            (identical(other.documentId, documentId) ||
                other.documentId == documentId) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, citationId, documentId, page, label);
  }

  @override
  String toString() {
    return 'Citation(citationId: $citationId, documentId: $documentId, page: $page, label: $label)';
  }
}

/// @nodoc
abstract mixin class _$CitationCopyWith<$Res>
    implements $CitationCopyWith<$Res> {
  factory _$CitationCopyWith(_Citation value, $Res Function(_Citation) _then) =
      __$CitationCopyWithImpl;
  @override
  @useResult
  $Res call({String citationId, String documentId, int page, String label});
}

/// @nodoc
class __$CitationCopyWithImpl<$Res> implements _$CitationCopyWith<$Res> {
  __$CitationCopyWithImpl(this._self, this._then);

  final _Citation _self;
  final $Res Function(_Citation) _then;

  /// Create a copy of Citation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? citationId = null,
    Object? documentId = null,
    Object? page = null,
    Object? label = null,
  }) {
    return _then(
      _Citation(
        citationId: null == citationId
            ? _self.citationId
            : citationId // ignore: cast_nullable_to_non_nullable
                  as String,
        documentId: null == documentId
            ? _self.documentId
            : documentId // ignore: cast_nullable_to_non_nullable
                  as String,
        page: null == page
            ? _self.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        label: null == label
            ? _self.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
mixin _$ChatMessage {
  String get id;
  ChatMessageRole get role;
  String get content;
  ChatMessageStatus get status;
  DateTime get createdAt;
  GroundingStatus? get groundingStatus;
  List<Citation> get citations;
  String? get safeFailureMessage;

  /// Create a copy of ChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatMessageCopyWith<ChatMessage> get copyWith =>
      _$ChatMessageCopyWithImpl<ChatMessage>(this as ChatMessage, _$identity);

  /// Serializes this ChatMessage to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as ChatMessage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatMessage &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.role, _this.role) || other.role == _this.role) &&
            (identical(other.content, _this.content) ||
                other.content == _this.content) &&
            (identical(other.status, _this.status) ||
                other.status == _this.status) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.groundingStatus, _this.groundingStatus) ||
                other.groundingStatus == _this.groundingStatus) &&
            const DeepCollectionEquality().equals(
              other.citations,
              _this.citations,
            ) &&
            (identical(other.safeFailureMessage, _this.safeFailureMessage) ||
                other.safeFailureMessage == _this.safeFailureMessage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ChatMessage;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.role,
      _this.content,
      _this.status,
      _this.createdAt,
      _this.groundingStatus,
      const DeepCollectionEquality().hash(_this.citations),
      _this.safeFailureMessage,
    );
  }

  @override
  String toString() {
    final _this = this as ChatMessage;
    return 'ChatMessage(id: ${_this.id}, role: ${_this.role}, content: ${_this.content}, status: ${_this.status}, createdAt: ${_this.createdAt}, groundingStatus: ${_this.groundingStatus}, citations: ${_this.citations}, safeFailureMessage: ${_this.safeFailureMessage})';
  }
}

/// @nodoc
abstract mixin class $ChatMessageCopyWith<$Res> {
  factory $ChatMessageCopyWith(
    ChatMessage value,
    $Res Function(ChatMessage) _then,
  ) = _$ChatMessageCopyWithImpl;
  @useResult
  $Res call({
    String id,
    ChatMessageRole role,
    String content,
    ChatMessageStatus status,
    DateTime createdAt,
    GroundingStatus? groundingStatus,
    List<Citation> citations,
    String? safeFailureMessage,
  });
}

/// @nodoc
class _$ChatMessageCopyWithImpl<$Res> implements $ChatMessageCopyWith<$Res> {
  _$ChatMessageCopyWithImpl(this._self, this._then);

  final ChatMessage _self;
  final $Res Function(ChatMessage) _then;

  /// Create a copy of ChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? role = null,
    Object? content = null,
    Object? status = null,
    Object? createdAt = null,
    Object? groundingStatus = freezed,
    Object? citations = null,
    Object? safeFailureMessage = freezed,
  }) {
    return _then(
      ChatMessage(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as ChatMessageRole,
        content: null == content
            ? _self.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ChatMessageStatus,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        groundingStatus: freezed == groundingStatus
            ? _self.groundingStatus
            : groundingStatus // ignore: cast_nullable_to_non_nullable
                  as GroundingStatus?,
        citations: null == citations
            ? _self.citations
            : citations // ignore: cast_nullable_to_non_nullable
                  as List<Citation>,
        safeFailureMessage: freezed == safeFailureMessage
            ? _self.safeFailureMessage
            : safeFailureMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [ChatMessage].
extension ChatMessagePatterns on ChatMessage {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ChatMessage value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChatMessage() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ChatMessage value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatMessage():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ChatMessage value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatMessage() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String id,
      ChatMessageRole role,
      String content,
      ChatMessageStatus status,
      DateTime createdAt,
      GroundingStatus? groundingStatus,
      List<Citation> citations,
      String? safeFailureMessage,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChatMessage() when $default != null:
        return $default(
          _that.id,
          _that.role,
          _that.content,
          _that.status,
          _that.createdAt,
          _that.groundingStatus,
          _that.citations,
          _that.safeFailureMessage,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String id,
      ChatMessageRole role,
      String content,
      ChatMessageStatus status,
      DateTime createdAt,
      GroundingStatus? groundingStatus,
      List<Citation> citations,
      String? safeFailureMessage,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatMessage():
        return $default(
          _that.id,
          _that.role,
          _that.content,
          _that.status,
          _that.createdAt,
          _that.groundingStatus,
          _that.citations,
          _that.safeFailureMessage,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String id,
      ChatMessageRole role,
      String content,
      ChatMessageStatus status,
      DateTime createdAt,
      GroundingStatus? groundingStatus,
      List<Citation> citations,
      String? safeFailureMessage,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatMessage() when $default != null:
        return $default(
          _that.id,
          _that.role,
          _that.content,
          _that.status,
          _that.createdAt,
          _that.groundingStatus,
          _that.citations,
          _that.safeFailureMessage,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ChatMessage implements ChatMessage {
  const _ChatMessage({
    required this.id,
    required this.role,
    required this.content,
    required this.status,
    required this.createdAt,
    this.groundingStatus,
    List<Citation> citations = const <Citation>[],
    this.safeFailureMessage,
  }) : _citations = citations;
  factory _ChatMessage.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageFromJson(json);

  @override
  final String id;
  @override
  final ChatMessageRole role;
  @override
  final String content;
  @override
  final ChatMessageStatus status;
  @override
  final DateTime createdAt;
  @override
  final GroundingStatus? groundingStatus;
  final List<Citation> _citations;
  @override
  @JsonKey()
  List<Citation> get citations {
    if (_citations is EqualUnmodifiableListView) return _citations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_citations);
  }

  @override
  final String? safeFailureMessage;

  /// Create a copy of ChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChatMessageCopyWith<_ChatMessage> get copyWith =>
      __$ChatMessageCopyWithImpl<_ChatMessage>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChatMessageToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChatMessage &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.groundingStatus, groundingStatus) ||
                other.groundingStatus == groundingStatus) &&
            const DeepCollectionEquality().equals(
              other.citations,
              _citations,
            ) &&
            (identical(other.safeFailureMessage, safeFailureMessage) ||
                other.safeFailureMessage == safeFailureMessage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      id,
      role,
      content,
      status,
      createdAt,
      groundingStatus,
      const DeepCollectionEquality().hash(_citations),
      safeFailureMessage,
    );
  }

  @override
  String toString() {
    return 'ChatMessage(id: $id, role: $role, content: $content, status: $status, createdAt: $createdAt, groundingStatus: $groundingStatus, citations: $citations, safeFailureMessage: $safeFailureMessage)';
  }
}

/// @nodoc
abstract mixin class _$ChatMessageCopyWith<$Res>
    implements $ChatMessageCopyWith<$Res> {
  factory _$ChatMessageCopyWith(
    _ChatMessage value,
    $Res Function(_ChatMessage) _then,
  ) = __$ChatMessageCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    ChatMessageRole role,
    String content,
    ChatMessageStatus status,
    DateTime createdAt,
    GroundingStatus? groundingStatus,
    List<Citation> citations,
    String? safeFailureMessage,
  });
}

/// @nodoc
class __$ChatMessageCopyWithImpl<$Res> implements _$ChatMessageCopyWith<$Res> {
  __$ChatMessageCopyWithImpl(this._self, this._then);

  final _ChatMessage _self;
  final $Res Function(_ChatMessage) _then;

  /// Create a copy of ChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? role = null,
    Object? content = null,
    Object? status = null,
    Object? createdAt = null,
    Object? groundingStatus = freezed,
    Object? citations = null,
    Object? safeFailureMessage = freezed,
  }) {
    return _then(
      _ChatMessage(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _self.role
            : role // ignore: cast_nullable_to_non_nullable
                  as ChatMessageRole,
        content: null == content
            ? _self.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as ChatMessageStatus,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        groundingStatus: freezed == groundingStatus
            ? _self.groundingStatus
            : groundingStatus // ignore: cast_nullable_to_non_nullable
                  as GroundingStatus?,
        citations: null == citations
            ? _self._citations
            : citations // ignore: cast_nullable_to_non_nullable
                  as List<Citation>,
        safeFailureMessage: freezed == safeFailureMessage
            ? _self.safeFailureMessage
            : safeFailureMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$ChatStreamEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChatStreamEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChatStreamEvent()';
  }
}

/// @nodoc
class $ChatStreamEventCopyWith<$Res> {
  $ChatStreamEventCopyWith(
    ChatStreamEvent _,
    $Res Function(ChatStreamEvent) __,
  );
}

/// Adds pattern-matching-related methods to [ChatStreamEvent].
extension ChatStreamEventPatterns on ChatStreamEvent {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ChatStatusEvent value)? status,
    TResult Function(ChatDeltaEvent value)? delta,
    TResult Function(ChatCitationEvent value)? citation,
    TResult Function(ChatDoneEvent value)? done,
    TResult Function(ChatFailureEvent value)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ChatStatusEvent() when status != null:
        return status(_that);
      case ChatDeltaEvent() when delta != null:
        return delta(_that);
      case ChatCitationEvent() when citation != null:
        return citation(_that);
      case ChatDoneEvent() when done != null:
        return done(_that);
      case ChatFailureEvent() when failure != null:
        return failure(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ChatStatusEvent value) status,
    required TResult Function(ChatDeltaEvent value) delta,
    required TResult Function(ChatCitationEvent value) citation,
    required TResult Function(ChatDoneEvent value) done,
    required TResult Function(ChatFailureEvent value) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ChatStatusEvent():
        return status(_that);
      case ChatDeltaEvent():
        return delta(_that);
      case ChatCitationEvent():
        return citation(_that);
      case ChatDoneEvent():
        return done(_that);
      case ChatFailureEvent():
        return failure(_that);
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ChatStatusEvent value)? status,
    TResult? Function(ChatDeltaEvent value)? delta,
    TResult? Function(ChatCitationEvent value)? citation,
    TResult? Function(ChatDoneEvent value)? done,
    TResult? Function(ChatFailureEvent value)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ChatStatusEvent() when status != null:
        return status(_that);
      case ChatDeltaEvent() when delta != null:
        return delta(_that);
      case ChatCitationEvent() when citation != null:
        return citation(_that);
      case ChatDoneEvent() when done != null:
        return done(_that);
      case ChatFailureEvent() when failure != null:
        return failure(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String value)? status,
    TResult Function(String text)? delta,
    TResult Function(Citation citation)? citation,
    TResult Function(String messageId, GroundingStatus groundingStatus)? done,
    TResult Function(String safeMessage)? failure,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ChatStatusEvent() when status != null:
        return status(_that.value);
      case ChatDeltaEvent() when delta != null:
        return delta(_that.text);
      case ChatCitationEvent() when citation != null:
        return citation(_that.citation);
      case ChatDoneEvent() when done != null:
        return done(_that.messageId, _that.groundingStatus);
      case ChatFailureEvent() when failure != null:
        return failure(_that.safeMessage);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String value) status,
    required TResult Function(String text) delta,
    required TResult Function(Citation citation) citation,
    required TResult Function(String messageId, GroundingStatus groundingStatus)
    done,
    required TResult Function(String safeMessage) failure,
  }) {
    final _that = this;
    switch (_that) {
      case ChatStatusEvent():
        return status(_that.value);
      case ChatDeltaEvent():
        return delta(_that.text);
      case ChatCitationEvent():
        return citation(_that.citation);
      case ChatDoneEvent():
        return done(_that.messageId, _that.groundingStatus);
      case ChatFailureEvent():
        return failure(_that.safeMessage);
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String value)? status,
    TResult? Function(String text)? delta,
    TResult? Function(Citation citation)? citation,
    TResult? Function(String messageId, GroundingStatus groundingStatus)? done,
    TResult? Function(String safeMessage)? failure,
  }) {
    final _that = this;
    switch (_that) {
      case ChatStatusEvent() when status != null:
        return status(_that.value);
      case ChatDeltaEvent() when delta != null:
        return delta(_that.text);
      case ChatCitationEvent() when citation != null:
        return citation(_that.citation);
      case ChatDoneEvent() when done != null:
        return done(_that.messageId, _that.groundingStatus);
      case ChatFailureEvent() when failure != null:
        return failure(_that.safeMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ChatStatusEvent implements ChatStreamEvent {
  const ChatStatusEvent({required this.value});

  final String value;

  /// Create a copy of ChatStreamEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatStatusEventCopyWith<ChatStatusEvent> get copyWith =>
      _$ChatStatusEventCopyWithImpl<ChatStatusEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatStatusEvent &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, value);
  }

  @override
  String toString() {
    return 'ChatStreamEvent.status(value: $value)';
  }
}

/// @nodoc
abstract mixin class $ChatStatusEventCopyWith<$Res>
    implements $ChatStreamEventCopyWith<$Res> {
  factory $ChatStatusEventCopyWith(
    ChatStatusEvent value,
    $Res Function(ChatStatusEvent) _then,
  ) = _$ChatStatusEventCopyWithImpl;
  @useResult
  $Res call({String value});
}

/// @nodoc
class _$ChatStatusEventCopyWithImpl<$Res>
    implements $ChatStatusEventCopyWith<$Res> {
  _$ChatStatusEventCopyWithImpl(this._self, this._then);

  final ChatStatusEvent _self;
  final $Res Function(ChatStatusEvent) _then;

  /// Create a copy of ChatStreamEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? value = null}) {
    return _then(
      ChatStatusEvent(
        value: null == value
            ? _self.value
            : value // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class ChatDeltaEvent implements ChatStreamEvent {
  const ChatDeltaEvent({required this.text});

  final String text;

  /// Create a copy of ChatStreamEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatDeltaEventCopyWith<ChatDeltaEvent> get copyWith =>
      _$ChatDeltaEventCopyWithImpl<ChatDeltaEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatDeltaEvent &&
            (identical(other.text, text) || other.text == text));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, text);
  }

  @override
  String toString() {
    return 'ChatStreamEvent.delta(text: $text)';
  }
}

/// @nodoc
abstract mixin class $ChatDeltaEventCopyWith<$Res>
    implements $ChatStreamEventCopyWith<$Res> {
  factory $ChatDeltaEventCopyWith(
    ChatDeltaEvent value,
    $Res Function(ChatDeltaEvent) _then,
  ) = _$ChatDeltaEventCopyWithImpl;
  @useResult
  $Res call({String text});
}

/// @nodoc
class _$ChatDeltaEventCopyWithImpl<$Res>
    implements $ChatDeltaEventCopyWith<$Res> {
  _$ChatDeltaEventCopyWithImpl(this._self, this._then);

  final ChatDeltaEvent _self;
  final $Res Function(ChatDeltaEvent) _then;

  /// Create a copy of ChatStreamEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? text = null}) {
    return _then(
      ChatDeltaEvent(
        text: null == text
            ? _self.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class ChatCitationEvent implements ChatStreamEvent {
  const ChatCitationEvent({required this.citation});

  final Citation citation;

  /// Create a copy of ChatStreamEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatCitationEventCopyWith<ChatCitationEvent> get copyWith =>
      _$ChatCitationEventCopyWithImpl<ChatCitationEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatCitationEvent &&
            (identical(other.citation, citation) ||
                other.citation == citation));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, citation);
  }

  @override
  String toString() {
    return 'ChatStreamEvent.citation(citation: $citation)';
  }
}

/// @nodoc
abstract mixin class $ChatCitationEventCopyWith<$Res>
    implements $ChatStreamEventCopyWith<$Res> {
  factory $ChatCitationEventCopyWith(
    ChatCitationEvent value,
    $Res Function(ChatCitationEvent) _then,
  ) = _$ChatCitationEventCopyWithImpl;
  @useResult
  $Res call({Citation citation});

  $CitationCopyWith<$Res> get citation;
}

/// @nodoc
class _$ChatCitationEventCopyWithImpl<$Res>
    implements $ChatCitationEventCopyWith<$Res> {
  _$ChatCitationEventCopyWithImpl(this._self, this._then);

  final ChatCitationEvent _self;
  final $Res Function(ChatCitationEvent) _then;

  /// Create a copy of ChatStreamEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? citation = null}) {
    return _then(
      ChatCitationEvent(
        citation: null == citation
            ? _self.citation
            : citation // ignore: cast_nullable_to_non_nullable
                  as Citation,
      ),
    );
  }

  /// Create a copy of ChatStreamEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CitationCopyWith<$Res> get citation {
    return $CitationCopyWith<$Res>(_self.citation, (value) {
      return _then(_self.copyWith(citation: value));
    });
  }
}

/// @nodoc

class ChatDoneEvent implements ChatStreamEvent {
  const ChatDoneEvent({required this.messageId, required this.groundingStatus});

  final String messageId;
  final GroundingStatus groundingStatus;

  /// Create a copy of ChatStreamEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatDoneEventCopyWith<ChatDoneEvent> get copyWith =>
      _$ChatDoneEventCopyWithImpl<ChatDoneEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatDoneEvent &&
            (identical(other.messageId, messageId) ||
                other.messageId == messageId) &&
            (identical(other.groundingStatus, groundingStatus) ||
                other.groundingStatus == groundingStatus));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, messageId, groundingStatus);
  }

  @override
  String toString() {
    return 'ChatStreamEvent.done(messageId: $messageId, groundingStatus: $groundingStatus)';
  }
}

/// @nodoc
abstract mixin class $ChatDoneEventCopyWith<$Res>
    implements $ChatStreamEventCopyWith<$Res> {
  factory $ChatDoneEventCopyWith(
    ChatDoneEvent value,
    $Res Function(ChatDoneEvent) _then,
  ) = _$ChatDoneEventCopyWithImpl;
  @useResult
  $Res call({String messageId, GroundingStatus groundingStatus});
}

/// @nodoc
class _$ChatDoneEventCopyWithImpl<$Res>
    implements $ChatDoneEventCopyWith<$Res> {
  _$ChatDoneEventCopyWithImpl(this._self, this._then);

  final ChatDoneEvent _self;
  final $Res Function(ChatDoneEvent) _then;

  /// Create a copy of ChatStreamEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? messageId = null, Object? groundingStatus = null}) {
    return _then(
      ChatDoneEvent(
        messageId: null == messageId
            ? _self.messageId
            : messageId // ignore: cast_nullable_to_non_nullable
                  as String,
        groundingStatus: null == groundingStatus
            ? _self.groundingStatus
            : groundingStatus // ignore: cast_nullable_to_non_nullable
                  as GroundingStatus,
      ),
    );
  }
}

/// @nodoc

class ChatFailureEvent implements ChatStreamEvent {
  const ChatFailureEvent({required this.safeMessage});

  final String safeMessage;

  /// Create a copy of ChatStreamEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatFailureEventCopyWith<ChatFailureEvent> get copyWith =>
      _$ChatFailureEventCopyWithImpl<ChatFailureEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatFailureEvent &&
            (identical(other.safeMessage, safeMessage) ||
                other.safeMessage == safeMessage));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, safeMessage);
  }

  @override
  String toString() {
    return 'ChatStreamEvent.failure(safeMessage: $safeMessage)';
  }
}

/// @nodoc
abstract mixin class $ChatFailureEventCopyWith<$Res>
    implements $ChatStreamEventCopyWith<$Res> {
  factory $ChatFailureEventCopyWith(
    ChatFailureEvent value,
    $Res Function(ChatFailureEvent) _then,
  ) = _$ChatFailureEventCopyWithImpl;
  @useResult
  $Res call({String safeMessage});
}

/// @nodoc
class _$ChatFailureEventCopyWithImpl<$Res>
    implements $ChatFailureEventCopyWith<$Res> {
  _$ChatFailureEventCopyWithImpl(this._self, this._then);

  final ChatFailureEvent _self;
  final $Res Function(ChatFailureEvent) _then;

  /// Create a copy of ChatStreamEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? safeMessage = null}) {
    return _then(
      ChatFailureEvent(
        safeMessage: null == safeMessage
            ? _self.safeMessage
            : safeMessage // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
mixin _$NotificationItem {
  String get id;
  String get category;
  String get title;
  String get body;
  DateTime get createdAt;
  DateTime? get readAt;
  String? get deepLinkPath;

  /// Create a copy of NotificationItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationItemCopyWith<NotificationItem> get copyWith =>
      _$NotificationItemCopyWithImpl<NotificationItem>(
        this as NotificationItem,
        _$identity,
      );

  /// Serializes this NotificationItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationItem;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationItem &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.category, _this.category) ||
                other.category == _this.category) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.body, _this.body) || other.body == _this.body) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.readAt, _this.readAt) ||
                other.readAt == _this.readAt) &&
            (identical(other.deepLinkPath, _this.deepLinkPath) ||
                other.deepLinkPath == _this.deepLinkPath));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as NotificationItem;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.category,
      _this.title,
      _this.body,
      _this.createdAt,
      _this.readAt,
      _this.deepLinkPath,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationItem;
    return 'NotificationItem(id: ${_this.id}, category: ${_this.category}, title: ${_this.title}, body: ${_this.body}, createdAt: ${_this.createdAt}, readAt: ${_this.readAt}, deepLinkPath: ${_this.deepLinkPath})';
  }
}

/// @nodoc
abstract mixin class $NotificationItemCopyWith<$Res> {
  factory $NotificationItemCopyWith(
    NotificationItem value,
    $Res Function(NotificationItem) _then,
  ) = _$NotificationItemCopyWithImpl;
  @useResult
  $Res call({
    String id,
    String category,
    String title,
    String body,
    DateTime createdAt,
    DateTime? readAt,
    String? deepLinkPath,
  });
}

/// @nodoc
class _$NotificationItemCopyWithImpl<$Res>
    implements $NotificationItemCopyWith<$Res> {
  _$NotificationItemCopyWithImpl(this._self, this._then);

  final NotificationItem _self;
  final $Res Function(NotificationItem) _then;

  /// Create a copy of NotificationItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? title = null,
    Object? body = null,
    Object? createdAt = null,
    Object? readAt = freezed,
    Object? deepLinkPath = freezed,
  }) {
    return _then(
      NotificationItem(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        body: null == body
            ? _self.body
            : body // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        readAt: freezed == readAt
            ? _self.readAt
            : readAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        deepLinkPath: freezed == deepLinkPath
            ? _self.deepLinkPath
            : deepLinkPath // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [NotificationItem].
extension NotificationItemPatterns on NotificationItem {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_NotificationItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NotificationItem() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_NotificationItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationItem():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_NotificationItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationItem() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String id,
      String category,
      String title,
      String body,
      DateTime createdAt,
      DateTime? readAt,
      String? deepLinkPath,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NotificationItem() when $default != null:
        return $default(
          _that.id,
          _that.category,
          _that.title,
          _that.body,
          _that.createdAt,
          _that.readAt,
          _that.deepLinkPath,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String id,
      String category,
      String title,
      String body,
      DateTime createdAt,
      DateTime? readAt,
      String? deepLinkPath,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationItem():
        return $default(
          _that.id,
          _that.category,
          _that.title,
          _that.body,
          _that.createdAt,
          _that.readAt,
          _that.deepLinkPath,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String id,
      String category,
      String title,
      String body,
      DateTime createdAt,
      DateTime? readAt,
      String? deepLinkPath,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationItem() when $default != null:
        return $default(
          _that.id,
          _that.category,
          _that.title,
          _that.body,
          _that.createdAt,
          _that.readAt,
          _that.deepLinkPath,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _NotificationItem implements NotificationItem {
  const _NotificationItem({
    required this.id,
    required this.category,
    required this.title,
    required this.body,
    required this.createdAt,
    this.readAt,
    this.deepLinkPath,
  });
  factory _NotificationItem.fromJson(Map<String, dynamic> json) =>
      _$NotificationItemFromJson(json);

  @override
  final String id;
  @override
  final String category;
  @override
  final String title;
  @override
  final String body;
  @override
  final DateTime createdAt;
  @override
  final DateTime? readAt;
  @override
  final String? deepLinkPath;

  /// Create a copy of NotificationItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NotificationItemCopyWith<_NotificationItem> get copyWith =>
      __$NotificationItemCopyWithImpl<_NotificationItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$NotificationItemToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NotificationItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.body, body) || other.body == body) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.readAt, readAt) || other.readAt == readAt) &&
            (identical(other.deepLinkPath, deepLinkPath) ||
                other.deepLinkPath == deepLinkPath));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      id,
      category,
      title,
      body,
      createdAt,
      readAt,
      deepLinkPath,
    );
  }

  @override
  String toString() {
    return 'NotificationItem(id: $id, category: $category, title: $title, body: $body, createdAt: $createdAt, readAt: $readAt, deepLinkPath: $deepLinkPath)';
  }
}

/// @nodoc
abstract mixin class _$NotificationItemCopyWith<$Res>
    implements $NotificationItemCopyWith<$Res> {
  factory _$NotificationItemCopyWith(
    _NotificationItem value,
    $Res Function(_NotificationItem) _then,
  ) = __$NotificationItemCopyWithImpl;
  @override
  @useResult
  $Res call({
    String id,
    String category,
    String title,
    String body,
    DateTime createdAt,
    DateTime? readAt,
    String? deepLinkPath,
  });
}

/// @nodoc
class __$NotificationItemCopyWithImpl<$Res>
    implements _$NotificationItemCopyWith<$Res> {
  __$NotificationItemCopyWithImpl(this._self, this._then);

  final _NotificationItem _self;
  final $Res Function(_NotificationItem) _then;

  /// Create a copy of NotificationItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? title = null,
    Object? body = null,
    Object? createdAt = null,
    Object? readAt = freezed,
    Object? deepLinkPath = freezed,
  }) {
    return _then(
      _NotificationItem(
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _self.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        body: null == body
            ? _self.body
            : body // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        readAt: freezed == readAt
            ? _self.readAt
            : readAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        deepLinkPath: freezed == deepLinkPath
            ? _self.deepLinkPath
            : deepLinkPath // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
mixin _$NotificationPreferences {
  bool get pushEnabled;
  bool get emailEnabled;
  bool get studyRemindersEnabled;
  bool get assignmentRemindersEnabled;
  bool get examRemindersEnabled;

  /// Create a copy of NotificationPreferences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationPreferencesCopyWith<NotificationPreferences> get copyWith =>
      _$NotificationPreferencesCopyWithImpl<NotificationPreferences>(
        this as NotificationPreferences,
        _$identity,
      );

  /// Serializes this NotificationPreferences to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationPreferences;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationPreferences &&
            (identical(other.pushEnabled, _this.pushEnabled) ||
                other.pushEnabled == _this.pushEnabled) &&
            (identical(other.emailEnabled, _this.emailEnabled) ||
                other.emailEnabled == _this.emailEnabled) &&
            (identical(
                  other.studyRemindersEnabled,
                  _this.studyRemindersEnabled,
                ) ||
                other.studyRemindersEnabled == _this.studyRemindersEnabled) &&
            (identical(
                  other.assignmentRemindersEnabled,
                  _this.assignmentRemindersEnabled,
                ) ||
                other.assignmentRemindersEnabled ==
                    _this.assignmentRemindersEnabled) &&
            (identical(
                  other.examRemindersEnabled,
                  _this.examRemindersEnabled,
                ) ||
                other.examRemindersEnabled == _this.examRemindersEnabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as NotificationPreferences;
    return Object.hash(
      runtimeType,
      _this.pushEnabled,
      _this.emailEnabled,
      _this.studyRemindersEnabled,
      _this.assignmentRemindersEnabled,
      _this.examRemindersEnabled,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationPreferences;
    return 'NotificationPreferences(pushEnabled: ${_this.pushEnabled}, emailEnabled: ${_this.emailEnabled}, studyRemindersEnabled: ${_this.studyRemindersEnabled}, assignmentRemindersEnabled: ${_this.assignmentRemindersEnabled}, examRemindersEnabled: ${_this.examRemindersEnabled})';
  }
}

/// @nodoc
abstract mixin class $NotificationPreferencesCopyWith<$Res> {
  factory $NotificationPreferencesCopyWith(
    NotificationPreferences value,
    $Res Function(NotificationPreferences) _then,
  ) = _$NotificationPreferencesCopyWithImpl;
  @useResult
  $Res call({
    bool pushEnabled,
    bool emailEnabled,
    bool studyRemindersEnabled,
    bool assignmentRemindersEnabled,
    bool examRemindersEnabled,
  });
}

/// @nodoc
class _$NotificationPreferencesCopyWithImpl<$Res>
    implements $NotificationPreferencesCopyWith<$Res> {
  _$NotificationPreferencesCopyWithImpl(this._self, this._then);

  final NotificationPreferences _self;
  final $Res Function(NotificationPreferences) _then;

  /// Create a copy of NotificationPreferences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pushEnabled = null,
    Object? emailEnabled = null,
    Object? studyRemindersEnabled = null,
    Object? assignmentRemindersEnabled = null,
    Object? examRemindersEnabled = null,
  }) {
    return _then(
      NotificationPreferences(
        pushEnabled: null == pushEnabled
            ? _self.pushEnabled
            : pushEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        emailEnabled: null == emailEnabled
            ? _self.emailEnabled
            : emailEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        studyRemindersEnabled: null == studyRemindersEnabled
            ? _self.studyRemindersEnabled
            : studyRemindersEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        assignmentRemindersEnabled: null == assignmentRemindersEnabled
            ? _self.assignmentRemindersEnabled
            : assignmentRemindersEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        examRemindersEnabled: null == examRemindersEnabled
            ? _self.examRemindersEnabled
            : examRemindersEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [NotificationPreferences].
extension NotificationPreferencesPatterns on NotificationPreferences {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_NotificationPreferences value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NotificationPreferences() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_NotificationPreferences value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationPreferences():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_NotificationPreferences value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationPreferences() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      bool pushEnabled,
      bool emailEnabled,
      bool studyRemindersEnabled,
      bool assignmentRemindersEnabled,
      bool examRemindersEnabled,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NotificationPreferences() when $default != null:
        return $default(
          _that.pushEnabled,
          _that.emailEnabled,
          _that.studyRemindersEnabled,
          _that.assignmentRemindersEnabled,
          _that.examRemindersEnabled,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      bool pushEnabled,
      bool emailEnabled,
      bool studyRemindersEnabled,
      bool assignmentRemindersEnabled,
      bool examRemindersEnabled,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationPreferences():
        return $default(
          _that.pushEnabled,
          _that.emailEnabled,
          _that.studyRemindersEnabled,
          _that.assignmentRemindersEnabled,
          _that.examRemindersEnabled,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      bool pushEnabled,
      bool emailEnabled,
      bool studyRemindersEnabled,
      bool assignmentRemindersEnabled,
      bool examRemindersEnabled,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationPreferences() when $default != null:
        return $default(
          _that.pushEnabled,
          _that.emailEnabled,
          _that.studyRemindersEnabled,
          _that.assignmentRemindersEnabled,
          _that.examRemindersEnabled,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _NotificationPreferences implements NotificationPreferences {
  const _NotificationPreferences({
    this.pushEnabled = true,
    this.emailEnabled = false,
    this.studyRemindersEnabled = true,
    this.assignmentRemindersEnabled = true,
    this.examRemindersEnabled = true,
  });
  factory _NotificationPreferences.fromJson(Map<String, dynamic> json) =>
      _$NotificationPreferencesFromJson(json);

  @override
  @JsonKey()
  final bool pushEnabled;
  @override
  @JsonKey()
  final bool emailEnabled;
  @override
  @JsonKey()
  final bool studyRemindersEnabled;
  @override
  @JsonKey()
  final bool assignmentRemindersEnabled;
  @override
  @JsonKey()
  final bool examRemindersEnabled;

  /// Create a copy of NotificationPreferences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NotificationPreferencesCopyWith<_NotificationPreferences> get copyWith =>
      __$NotificationPreferencesCopyWithImpl<_NotificationPreferences>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$NotificationPreferencesToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NotificationPreferences &&
            (identical(other.pushEnabled, pushEnabled) ||
                other.pushEnabled == pushEnabled) &&
            (identical(other.emailEnabled, emailEnabled) ||
                other.emailEnabled == emailEnabled) &&
            (identical(other.studyRemindersEnabled, studyRemindersEnabled) ||
                other.studyRemindersEnabled == studyRemindersEnabled) &&
            (identical(
                  other.assignmentRemindersEnabled,
                  assignmentRemindersEnabled,
                ) ||
                other.assignmentRemindersEnabled ==
                    assignmentRemindersEnabled) &&
            (identical(other.examRemindersEnabled, examRemindersEnabled) ||
                other.examRemindersEnabled == examRemindersEnabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      pushEnabled,
      emailEnabled,
      studyRemindersEnabled,
      assignmentRemindersEnabled,
      examRemindersEnabled,
    );
  }

  @override
  String toString() {
    return 'NotificationPreferences(pushEnabled: $pushEnabled, emailEnabled: $emailEnabled, studyRemindersEnabled: $studyRemindersEnabled, assignmentRemindersEnabled: $assignmentRemindersEnabled, examRemindersEnabled: $examRemindersEnabled)';
  }
}

/// @nodoc
abstract mixin class _$NotificationPreferencesCopyWith<$Res>
    implements $NotificationPreferencesCopyWith<$Res> {
  factory _$NotificationPreferencesCopyWith(
    _NotificationPreferences value,
    $Res Function(_NotificationPreferences) _then,
  ) = __$NotificationPreferencesCopyWithImpl;
  @override
  @useResult
  $Res call({
    bool pushEnabled,
    bool emailEnabled,
    bool studyRemindersEnabled,
    bool assignmentRemindersEnabled,
    bool examRemindersEnabled,
  });
}

/// @nodoc
class __$NotificationPreferencesCopyWithImpl<$Res>
    implements _$NotificationPreferencesCopyWith<$Res> {
  __$NotificationPreferencesCopyWithImpl(this._self, this._then);

  final _NotificationPreferences _self;
  final $Res Function(_NotificationPreferences) _then;

  /// Create a copy of NotificationPreferences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pushEnabled = null,
    Object? emailEnabled = null,
    Object? studyRemindersEnabled = null,
    Object? assignmentRemindersEnabled = null,
    Object? examRemindersEnabled = null,
  }) {
    return _then(
      _NotificationPreferences(
        pushEnabled: null == pushEnabled
            ? _self.pushEnabled
            : pushEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        emailEnabled: null == emailEnabled
            ? _self.emailEnabled
            : emailEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        studyRemindersEnabled: null == studyRemindersEnabled
            ? _self.studyRemindersEnabled
            : studyRemindersEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        assignmentRemindersEnabled: null == assignmentRemindersEnabled
            ? _self.assignmentRemindersEnabled
            : assignmentRemindersEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        examRemindersEnabled: null == examRemindersEnabled
            ? _self.examRemindersEnabled
            : examRemindersEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
mixin _$UserPreferences {
  String get preferredLocale;
  String get timeZone;
  bool get analyticsConsent;
  bool get studyBuddyDiscoverability;
  bool get publicProfile;
  NotificationPreferences get notifications;
  String? get etag;

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserPreferencesCopyWith<UserPreferences> get copyWith =>
      _$UserPreferencesCopyWithImpl<UserPreferences>(
        this as UserPreferences,
        _$identity,
      );

  /// Serializes this UserPreferences to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as UserPreferences;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserPreferences &&
            (identical(other.preferredLocale, _this.preferredLocale) ||
                other.preferredLocale == _this.preferredLocale) &&
            (identical(other.timeZone, _this.timeZone) ||
                other.timeZone == _this.timeZone) &&
            (identical(other.analyticsConsent, _this.analyticsConsent) ||
                other.analyticsConsent == _this.analyticsConsent) &&
            (identical(
                  other.studyBuddyDiscoverability,
                  _this.studyBuddyDiscoverability,
                ) ||
                other.studyBuddyDiscoverability ==
                    _this.studyBuddyDiscoverability) &&
            (identical(other.publicProfile, _this.publicProfile) ||
                other.publicProfile == _this.publicProfile) &&
            (identical(other.notifications, _this.notifications) ||
                other.notifications == _this.notifications) &&
            (identical(other.etag, _this.etag) || other.etag == _this.etag));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as UserPreferences;
    return Object.hash(
      runtimeType,
      _this.preferredLocale,
      _this.timeZone,
      _this.analyticsConsent,
      _this.studyBuddyDiscoverability,
      _this.publicProfile,
      _this.notifications,
      _this.etag,
    );
  }

  @override
  String toString() {
    final _this = this as UserPreferences;
    return 'UserPreferences(preferredLocale: ${_this.preferredLocale}, timeZone: ${_this.timeZone}, analyticsConsent: ${_this.analyticsConsent}, studyBuddyDiscoverability: ${_this.studyBuddyDiscoverability}, publicProfile: ${_this.publicProfile}, notifications: ${_this.notifications}, etag: ${_this.etag})';
  }
}

/// @nodoc
abstract mixin class $UserPreferencesCopyWith<$Res> {
  factory $UserPreferencesCopyWith(
    UserPreferences value,
    $Res Function(UserPreferences) _then,
  ) = _$UserPreferencesCopyWithImpl;
  @useResult
  $Res call({
    String preferredLocale,
    String timeZone,
    bool analyticsConsent,
    bool studyBuddyDiscoverability,
    bool publicProfile,
    NotificationPreferences notifications,
    String? etag,
  });

  $NotificationPreferencesCopyWith<$Res> get notifications;
}

/// @nodoc
class _$UserPreferencesCopyWithImpl<$Res>
    implements $UserPreferencesCopyWith<$Res> {
  _$UserPreferencesCopyWithImpl(this._self, this._then);

  final UserPreferences _self;
  final $Res Function(UserPreferences) _then;

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? preferredLocale = null,
    Object? timeZone = null,
    Object? analyticsConsent = null,
    Object? studyBuddyDiscoverability = null,
    Object? publicProfile = null,
    Object? notifications = null,
    Object? etag = freezed,
  }) {
    return _then(
      UserPreferences(
        preferredLocale: null == preferredLocale
            ? _self.preferredLocale
            : preferredLocale // ignore: cast_nullable_to_non_nullable
                  as String,
        timeZone: null == timeZone
            ? _self.timeZone
            : timeZone // ignore: cast_nullable_to_non_nullable
                  as String,
        analyticsConsent: null == analyticsConsent
            ? _self.analyticsConsent
            : analyticsConsent // ignore: cast_nullable_to_non_nullable
                  as bool,
        studyBuddyDiscoverability: null == studyBuddyDiscoverability
            ? _self.studyBuddyDiscoverability
            : studyBuddyDiscoverability // ignore: cast_nullable_to_non_nullable
                  as bool,
        publicProfile: null == publicProfile
            ? _self.publicProfile
            : publicProfile // ignore: cast_nullable_to_non_nullable
                  as bool,
        notifications: null == notifications
            ? _self.notifications
            : notifications // ignore: cast_nullable_to_non_nullable
                  as NotificationPreferences,
        etag: freezed == etag
            ? _self.etag
            : etag // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NotificationPreferencesCopyWith<$Res> get notifications {
    return $NotificationPreferencesCopyWith<$Res>(_self.notifications, (value) {
      return _then(_self.copyWith(notifications: value));
    });
  }
}

/// Adds pattern-matching-related methods to [UserPreferences].
extension UserPreferencesPatterns on UserPreferences {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_UserPreferences value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserPreferences() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_UserPreferences value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserPreferences():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_UserPreferences value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserPreferences() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String preferredLocale,
      String timeZone,
      bool analyticsConsent,
      bool studyBuddyDiscoverability,
      bool publicProfile,
      NotificationPreferences notifications,
      String? etag,
    )?
    $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserPreferences() when $default != null:
        return $default(
          _that.preferredLocale,
          _that.timeZone,
          _that.analyticsConsent,
          _that.studyBuddyDiscoverability,
          _that.publicProfile,
          _that.notifications,
          _that.etag,
        );
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String preferredLocale,
      String timeZone,
      bool analyticsConsent,
      bool studyBuddyDiscoverability,
      bool publicProfile,
      NotificationPreferences notifications,
      String? etag,
    )
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserPreferences():
        return $default(
          _that.preferredLocale,
          _that.timeZone,
          _that.analyticsConsent,
          _that.studyBuddyDiscoverability,
          _that.publicProfile,
          _that.notifications,
          _that.etag,
        );
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String preferredLocale,
      String timeZone,
      bool analyticsConsent,
      bool studyBuddyDiscoverability,
      bool publicProfile,
      NotificationPreferences notifications,
      String? etag,
    )?
    $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserPreferences() when $default != null:
        return $default(
          _that.preferredLocale,
          _that.timeZone,
          _that.analyticsConsent,
          _that.studyBuddyDiscoverability,
          _that.publicProfile,
          _that.notifications,
          _that.etag,
        );
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UserPreferences implements UserPreferences {
  const _UserPreferences({
    required this.preferredLocale,
    required this.timeZone,
    this.analyticsConsent = false,
    this.studyBuddyDiscoverability = false,
    this.publicProfile = false,
    required this.notifications,
    this.etag,
  });
  factory _UserPreferences.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesFromJson(json);

  @override
  final String preferredLocale;
  @override
  final String timeZone;
  @override
  @JsonKey()
  final bool analyticsConsent;
  @override
  @JsonKey()
  final bool studyBuddyDiscoverability;
  @override
  @JsonKey()
  final bool publicProfile;
  @override
  final NotificationPreferences notifications;
  @override
  final String? etag;

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserPreferencesCopyWith<_UserPreferences> get copyWith =>
      __$UserPreferencesCopyWithImpl<_UserPreferences>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserPreferencesToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserPreferences &&
            (identical(other.preferredLocale, preferredLocale) ||
                other.preferredLocale == preferredLocale) &&
            (identical(other.timeZone, timeZone) ||
                other.timeZone == timeZone) &&
            (identical(other.analyticsConsent, analyticsConsent) ||
                other.analyticsConsent == analyticsConsent) &&
            (identical(
                  other.studyBuddyDiscoverability,
                  studyBuddyDiscoverability,
                ) ||
                other.studyBuddyDiscoverability == studyBuddyDiscoverability) &&
            (identical(other.publicProfile, publicProfile) ||
                other.publicProfile == publicProfile) &&
            (identical(other.notifications, notifications) ||
                other.notifications == notifications) &&
            (identical(other.etag, etag) || other.etag == etag));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      preferredLocale,
      timeZone,
      analyticsConsent,
      studyBuddyDiscoverability,
      publicProfile,
      notifications,
      etag,
    );
  }

  @override
  String toString() {
    return 'UserPreferences(preferredLocale: $preferredLocale, timeZone: $timeZone, analyticsConsent: $analyticsConsent, studyBuddyDiscoverability: $studyBuddyDiscoverability, publicProfile: $publicProfile, notifications: $notifications, etag: $etag)';
  }
}

/// @nodoc
abstract mixin class _$UserPreferencesCopyWith<$Res>
    implements $UserPreferencesCopyWith<$Res> {
  factory _$UserPreferencesCopyWith(
    _UserPreferences value,
    $Res Function(_UserPreferences) _then,
  ) = __$UserPreferencesCopyWithImpl;
  @override
  @useResult
  $Res call({
    String preferredLocale,
    String timeZone,
    bool analyticsConsent,
    bool studyBuddyDiscoverability,
    bool publicProfile,
    NotificationPreferences notifications,
    String? etag,
  });

  @override
  $NotificationPreferencesCopyWith<$Res> get notifications;
}

/// @nodoc
class __$UserPreferencesCopyWithImpl<$Res>
    implements _$UserPreferencesCopyWith<$Res> {
  __$UserPreferencesCopyWithImpl(this._self, this._then);

  final _UserPreferences _self;
  final $Res Function(_UserPreferences) _then;

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? preferredLocale = null,
    Object? timeZone = null,
    Object? analyticsConsent = null,
    Object? studyBuddyDiscoverability = null,
    Object? publicProfile = null,
    Object? notifications = null,
    Object? etag = freezed,
  }) {
    return _then(
      _UserPreferences(
        preferredLocale: null == preferredLocale
            ? _self.preferredLocale
            : preferredLocale // ignore: cast_nullable_to_non_nullable
                  as String,
        timeZone: null == timeZone
            ? _self.timeZone
            : timeZone // ignore: cast_nullable_to_non_nullable
                  as String,
        analyticsConsent: null == analyticsConsent
            ? _self.analyticsConsent
            : analyticsConsent // ignore: cast_nullable_to_non_nullable
                  as bool,
        studyBuddyDiscoverability: null == studyBuddyDiscoverability
            ? _self.studyBuddyDiscoverability
            : studyBuddyDiscoverability // ignore: cast_nullable_to_non_nullable
                  as bool,
        publicProfile: null == publicProfile
            ? _self.publicProfile
            : publicProfile // ignore: cast_nullable_to_non_nullable
                  as bool,
        notifications: null == notifications
            ? _self.notifications
            : notifications // ignore: cast_nullable_to_non_nullable
                  as NotificationPreferences,
        etag: freezed == etag
            ? _self.etag
            : etag // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NotificationPreferencesCopyWith<$Res> get notifications {
    return $NotificationPreferencesCopyWith<$Res>(_self.notifications, (value) {
      return _then(_self.copyWith(notifications: value));
    });
  }
}

/// @nodoc
mixin _$CursorPage<T> {
  List<T> get items;
  String? get nextCursor;

  /// Create a copy of CursorPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CursorPageCopyWith<T, CursorPage<T>> get copyWith =>
      _$CursorPageCopyWithImpl<T, CursorPage<T>>(
        this as CursorPage<T>,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as CursorPage<T>;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CursorPage<T> &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.nextCursor, _this.nextCursor) ||
                other.nextCursor == _this.nextCursor));
  }

  @override
  int get hashCode {
    final _this = this as CursorPage<T>;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.items),
      _this.nextCursor,
    );
  }

  @override
  String toString() {
    final _this = this as CursorPage<T>;
    return 'CursorPage<$T>(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
  }
}

/// @nodoc
abstract mixin class $CursorPageCopyWith<T, $Res> {
  factory $CursorPageCopyWith(
    CursorPage<T> value,
    $Res Function(CursorPage<T>) _then,
  ) = _$CursorPageCopyWithImpl;
  @useResult
  $Res call({List<T> items, String? nextCursor});
}

/// @nodoc
class _$CursorPageCopyWithImpl<T, $Res>
    implements $CursorPageCopyWith<T, $Res> {
  _$CursorPageCopyWithImpl(this._self, this._then);

  final CursorPage<T> _self;
  final $Res Function(CursorPage<T>) _then;

  /// Create a copy of CursorPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      CursorPage(
        items: null == items
            ? _self.items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<T>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [CursorPage].
extension CursorPagePatterns<T> on CursorPage<T> {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_CursorPage<T> value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CursorPage() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_CursorPage<T> value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CursorPage():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_CursorPage<T> value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CursorPage() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(List<T> items, String? nextCursor)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CursorPage() when $default != null:
        return $default(_that.items, _that.nextCursor);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(List<T> items, String? nextCursor) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CursorPage():
        return $default(_that.items, _that.nextCursor);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(List<T> items, String? nextCursor)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CursorPage() when $default != null:
        return $default(_that.items, _that.nextCursor);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CursorPage<T> implements CursorPage<T> {
  const _CursorPage({required List<T> items, this.nextCursor}) : _items = items;

  final List<T> _items;
  @override
  List<T> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final String? nextCursor;

  /// Create a copy of CursorPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CursorPageCopyWith<T, _CursorPage<T>> get copyWith =>
      __$CursorPageCopyWithImpl<T, _CursorPage<T>>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CursorPage<T> &&
            const DeepCollectionEquality().equals(other.items, _items) &&
            (identical(other.nextCursor, nextCursor) ||
                other.nextCursor == nextCursor));
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_items),
      nextCursor,
    );
  }

  @override
  String toString() {
    return 'CursorPage<$T>(items: $items, nextCursor: $nextCursor)';
  }
}

/// @nodoc
abstract mixin class _$CursorPageCopyWith<T, $Res>
    implements $CursorPageCopyWith<T, $Res> {
  factory _$CursorPageCopyWith(
    _CursorPage<T> value,
    $Res Function(_CursorPage<T>) _then,
  ) = __$CursorPageCopyWithImpl;
  @override
  @useResult
  $Res call({List<T> items, String? nextCursor});
}

/// @nodoc
class __$CursorPageCopyWithImpl<T, $Res>
    implements _$CursorPageCopyWith<T, $Res> {
  __$CursorPageCopyWithImpl(this._self, this._then);

  final _CursorPage<T> _self;
  final $Res Function(_CursorPage<T>) _then;

  /// Create a copy of CursorPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({Object? items = null, Object? nextCursor = freezed}) {
    return _then(
      _CursorPage<T>(
        items: null == items
            ? _self._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<T>,
        nextCursor: freezed == nextCursor
            ? _self.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
