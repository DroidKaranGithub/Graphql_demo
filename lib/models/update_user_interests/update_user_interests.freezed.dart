// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_user_interests.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UpdateUserInterests _$UpdateUserInterestsFromJson(Map<String, dynamic> json) {
  return _UpdateUserInterests.fromJson(json);
}

/// @nodoc
mixin _$UpdateUserInterests {
  UpdateUserInterestsData get updateUserInterests =>
      throw _privateConstructorUsedError;

  /// Serializes this UpdateUserInterests to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateUserInterests
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateUserInterestsCopyWith<UpdateUserInterests> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateUserInterestsCopyWith<$Res> {
  factory $UpdateUserInterestsCopyWith(
          UpdateUserInterests value, $Res Function(UpdateUserInterests) then) =
      _$UpdateUserInterestsCopyWithImpl<$Res, UpdateUserInterests>;
  @useResult
  $Res call({UpdateUserInterestsData updateUserInterests});

  $UpdateUserInterestsDataCopyWith<$Res> get updateUserInterests;
}

/// @nodoc
class _$UpdateUserInterestsCopyWithImpl<$Res, $Val extends UpdateUserInterests>
    implements $UpdateUserInterestsCopyWith<$Res> {
  _$UpdateUserInterestsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateUserInterests
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? updateUserInterests = null,
  }) {
    return _then(_value.copyWith(
      updateUserInterests: null == updateUserInterests
          ? _value.updateUserInterests
          : updateUserInterests // ignore: cast_nullable_to_non_nullable
              as UpdateUserInterestsData,
    ) as $Val);
  }

  /// Create a copy of UpdateUserInterests
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UpdateUserInterestsDataCopyWith<$Res> get updateUserInterests {
    return $UpdateUserInterestsDataCopyWith<$Res>(_value.updateUserInterests,
        (value) {
      return _then(_value.copyWith(updateUserInterests: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UpdateUserInterestsImplCopyWith<$Res>
    implements $UpdateUserInterestsCopyWith<$Res> {
  factory _$$UpdateUserInterestsImplCopyWith(_$UpdateUserInterestsImpl value,
          $Res Function(_$UpdateUserInterestsImpl) then) =
      __$$UpdateUserInterestsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({UpdateUserInterestsData updateUserInterests});

  @override
  $UpdateUserInterestsDataCopyWith<$Res> get updateUserInterests;
}

/// @nodoc
class __$$UpdateUserInterestsImplCopyWithImpl<$Res>
    extends _$UpdateUserInterestsCopyWithImpl<$Res, _$UpdateUserInterestsImpl>
    implements _$$UpdateUserInterestsImplCopyWith<$Res> {
  __$$UpdateUserInterestsImplCopyWithImpl(_$UpdateUserInterestsImpl _value,
      $Res Function(_$UpdateUserInterestsImpl) _then)
      : super(_value, _then);

  /// Create a copy of UpdateUserInterests
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? updateUserInterests = null,
  }) {
    return _then(_$UpdateUserInterestsImpl(
      updateUserInterests: null == updateUserInterests
          ? _value.updateUserInterests
          : updateUserInterests // ignore: cast_nullable_to_non_nullable
              as UpdateUserInterestsData,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateUserInterestsImpl implements _UpdateUserInterests {
  const _$UpdateUserInterestsImpl({required this.updateUserInterests});

  factory _$UpdateUserInterestsImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateUserInterestsImplFromJson(json);

  @override
  final UpdateUserInterestsData updateUserInterests;

  @override
  String toString() {
    return 'UpdateUserInterests(updateUserInterests: $updateUserInterests)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateUserInterestsImpl &&
            (identical(other.updateUserInterests, updateUserInterests) ||
                other.updateUserInterests == updateUserInterests));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, updateUserInterests);

  /// Create a copy of UpdateUserInterests
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateUserInterestsImplCopyWith<_$UpdateUserInterestsImpl> get copyWith =>
      __$$UpdateUserInterestsImplCopyWithImpl<_$UpdateUserInterestsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateUserInterestsImplToJson(
      this,
    );
  }
}

abstract class _UpdateUserInterests implements UpdateUserInterests {
  const factory _UpdateUserInterests(
          {required final UpdateUserInterestsData updateUserInterests}) =
      _$UpdateUserInterestsImpl;

  factory _UpdateUserInterests.fromJson(Map<String, dynamic> json) =
      _$UpdateUserInterestsImpl.fromJson;

  @override
  UpdateUserInterestsData get updateUserInterests;

  /// Create a copy of UpdateUserInterests
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateUserInterestsImplCopyWith<_$UpdateUserInterestsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UpdateUserInterestsData _$UpdateUserInterestsDataFromJson(
    Map<String, dynamic> json) {
  return _UpdateUserInterestsData.fromJson(json);
}

/// @nodoc
mixin _$UpdateUserInterestsData {
  bool get success => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  User get user => throw _privateConstructorUsedError;

  /// Serializes this UpdateUserInterestsData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateUserInterestsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateUserInterestsDataCopyWith<UpdateUserInterestsData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateUserInterestsDataCopyWith<$Res> {
  factory $UpdateUserInterestsDataCopyWith(UpdateUserInterestsData value,
          $Res Function(UpdateUserInterestsData) then) =
      _$UpdateUserInterestsDataCopyWithImpl<$Res, UpdateUserInterestsData>;
  @useResult
  $Res call({bool success, String message, User user});

  $UserCopyWith<$Res> get user;
}

/// @nodoc
class _$UpdateUserInterestsDataCopyWithImpl<$Res,
        $Val extends UpdateUserInterestsData>
    implements $UpdateUserInterestsDataCopyWith<$Res> {
  _$UpdateUserInterestsDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateUserInterestsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? user = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
    ) as $Val);
  }

  /// Create a copy of UpdateUserInterestsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res> get user {
    return $UserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UpdateUserInterestsDataImplCopyWith<$Res>
    implements $UpdateUserInterestsDataCopyWith<$Res> {
  factory _$$UpdateUserInterestsDataImplCopyWith(
          _$UpdateUserInterestsDataImpl value,
          $Res Function(_$UpdateUserInterestsDataImpl) then) =
      __$$UpdateUserInterestsDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool success, String message, User user});

  @override
  $UserCopyWith<$Res> get user;
}

/// @nodoc
class __$$UpdateUserInterestsDataImplCopyWithImpl<$Res>
    extends _$UpdateUserInterestsDataCopyWithImpl<$Res,
        _$UpdateUserInterestsDataImpl>
    implements _$$UpdateUserInterestsDataImplCopyWith<$Res> {
  __$$UpdateUserInterestsDataImplCopyWithImpl(
      _$UpdateUserInterestsDataImpl _value,
      $Res Function(_$UpdateUserInterestsDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of UpdateUserInterestsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? user = null,
  }) {
    return _then(_$UpdateUserInterestsDataImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateUserInterestsDataImpl implements _UpdateUserInterestsData {
  const _$UpdateUserInterestsDataImpl(
      {required this.success, required this.message, required this.user});

  factory _$UpdateUserInterestsDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateUserInterestsDataImplFromJson(json);

  @override
  final bool success;
  @override
  final String message;
  @override
  final User user;

  @override
  String toString() {
    return 'UpdateUserInterestsData(success: $success, message: $message, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateUserInterestsDataImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, message, user);

  /// Create a copy of UpdateUserInterestsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateUserInterestsDataImplCopyWith<_$UpdateUserInterestsDataImpl>
      get copyWith => __$$UpdateUserInterestsDataImplCopyWithImpl<
          _$UpdateUserInterestsDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateUserInterestsDataImplToJson(
      this,
    );
  }
}

abstract class _UpdateUserInterestsData implements UpdateUserInterestsData {
  const factory _UpdateUserInterestsData(
      {required final bool success,
      required final String message,
      required final User user}) = _$UpdateUserInterestsDataImpl;

  factory _UpdateUserInterestsData.fromJson(Map<String, dynamic> json) =
      _$UpdateUserInterestsDataImpl.fromJson;

  @override
  bool get success;
  @override
  String get message;
  @override
  User get user;

  /// Create a copy of UpdateUserInterestsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateUserInterestsDataImplCopyWith<_$UpdateUserInterestsDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  String get id => throw _privateConstructorUsedError;
  String get fullName => throw _privateConstructorUsedError;
  String get firstName => throw _privateConstructorUsedError;
  List<Interest> get interests => throw _privateConstructorUsedError;

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call(
      {String id, String fullName, String firstName, List<Interest> interests});
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? firstName = null,
    Object? interests = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      interests: null == interests
          ? _value.interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<Interest>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
          _$UserImpl value, $Res Function(_$UserImpl) then) =
      __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id, String fullName, String firstName, List<Interest> interests});
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
      : super(_value, _then);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? firstName = null,
    Object? interests = null,
  }) {
    return _then(_$UserImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      interests: null == interests
          ? _value._interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<Interest>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserImpl implements _User {
  const _$UserImpl(
      {required this.id,
      required this.fullName,
      required this.firstName,
      required final List<Interest> interests})
      : _interests = interests;

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  final String id;
  @override
  final String fullName;
  @override
  final String firstName;
  final List<Interest> _interests;
  @override
  List<Interest> get interests {
    if (_interests is EqualUnmodifiableListView) return _interests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_interests);
  }

  @override
  String toString() {
    return 'User(id: $id, fullName: $fullName, firstName: $firstName, interests: $interests)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            const DeepCollectionEquality()
                .equals(other._interests, _interests));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, fullName, firstName,
      const DeepCollectionEquality().hash(_interests));

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserImplToJson(
      this,
    );
  }
}

abstract class _User implements User {
  const factory _User(
      {required final String id,
      required final String fullName,
      required final String firstName,
      required final List<Interest> interests}) = _$UserImpl;

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  String get id;
  @override
  String get fullName;
  @override
  String get firstName;
  @override
  List<Interest> get interests;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Interest _$InterestFromJson(Map<String, dynamic> json) {
  return _Interest.fromJson(json);
}

/// @nodoc
mixin _$Interest {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'cms_category_id')
  String get cmsCategoryId => throw _privateConstructorUsedError;
  String? get base64Icon => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  bool get active => throw _privateConstructorUsedError;

  /// Serializes this Interest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Interest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InterestCopyWith<Interest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InterestCopyWith<$Res> {
  factory $InterestCopyWith(Interest value, $Res Function(Interest) then) =
      _$InterestCopyWithImpl<$Res, Interest>;
  @useResult
  $Res call(
      {String id,
      String name,
      String displayName,
      String description,
      @JsonKey(name: 'cms_category_id') String cmsCategoryId,
      String? base64Icon,
      String? icon,
      bool active});
}

/// @nodoc
class _$InterestCopyWithImpl<$Res, $Val extends Interest>
    implements $InterestCopyWith<$Res> {
  _$InterestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Interest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? displayName = null,
    Object? description = null,
    Object? cmsCategoryId = null,
    Object? base64Icon = freezed,
    Object? icon = freezed,
    Object? active = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      cmsCategoryId: null == cmsCategoryId
          ? _value.cmsCategoryId
          : cmsCategoryId // ignore: cast_nullable_to_non_nullable
              as String,
      base64Icon: freezed == base64Icon
          ? _value.base64Icon
          : base64Icon // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      active: null == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InterestImplCopyWith<$Res>
    implements $InterestCopyWith<$Res> {
  factory _$$InterestImplCopyWith(
          _$InterestImpl value, $Res Function(_$InterestImpl) then) =
      __$$InterestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String displayName,
      String description,
      @JsonKey(name: 'cms_category_id') String cmsCategoryId,
      String? base64Icon,
      String? icon,
      bool active});
}

/// @nodoc
class __$$InterestImplCopyWithImpl<$Res>
    extends _$InterestCopyWithImpl<$Res, _$InterestImpl>
    implements _$$InterestImplCopyWith<$Res> {
  __$$InterestImplCopyWithImpl(
      _$InterestImpl _value, $Res Function(_$InterestImpl) _then)
      : super(_value, _then);

  /// Create a copy of Interest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? displayName = null,
    Object? description = null,
    Object? cmsCategoryId = null,
    Object? base64Icon = freezed,
    Object? icon = freezed,
    Object? active = null,
  }) {
    return _then(_$InterestImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      cmsCategoryId: null == cmsCategoryId
          ? _value.cmsCategoryId
          : cmsCategoryId // ignore: cast_nullable_to_non_nullable
              as String,
      base64Icon: freezed == base64Icon
          ? _value.base64Icon
          : base64Icon // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      active: null == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InterestImpl implements _Interest {
  const _$InterestImpl(
      {required this.id,
      required this.name,
      required this.displayName,
      required this.description,
      @JsonKey(name: 'cms_category_id') required this.cmsCategoryId,
      this.base64Icon,
      this.icon,
      required this.active});

  factory _$InterestImpl.fromJson(Map<String, dynamic> json) =>
      _$$InterestImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String displayName;
  @override
  final String description;
  @override
  @JsonKey(name: 'cms_category_id')
  final String cmsCategoryId;
  @override
  final String? base64Icon;
  @override
  final String? icon;
  @override
  final bool active;

  @override
  String toString() {
    return 'Interest(id: $id, name: $name, displayName: $displayName, description: $description, cmsCategoryId: $cmsCategoryId, base64Icon: $base64Icon, icon: $icon, active: $active)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InterestImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.cmsCategoryId, cmsCategoryId) ||
                other.cmsCategoryId == cmsCategoryId) &&
            (identical(other.base64Icon, base64Icon) ||
                other.base64Icon == base64Icon) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.active, active) || other.active == active));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, displayName,
      description, cmsCategoryId, base64Icon, icon, active);

  /// Create a copy of Interest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InterestImplCopyWith<_$InterestImpl> get copyWith =>
      __$$InterestImplCopyWithImpl<_$InterestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InterestImplToJson(
      this,
    );
  }
}

abstract class _Interest implements Interest {
  const factory _Interest(
      {required final String id,
      required final String name,
      required final String displayName,
      required final String description,
      @JsonKey(name: 'cms_category_id') required final String cmsCategoryId,
      final String? base64Icon,
      final String? icon,
      required final bool active}) = _$InterestImpl;

  factory _Interest.fromJson(Map<String, dynamic> json) =
      _$InterestImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get displayName;
  @override
  String get description;
  @override
  @JsonKey(name: 'cms_category_id')
  String get cmsCategoryId;
  @override
  String? get base64Icon;
  @override
  String? get icon;
  @override
  bool get active;

  /// Create a copy of Interest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InterestImplCopyWith<_$InterestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
