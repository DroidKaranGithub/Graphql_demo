// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_user_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoginUserData _$LoginUserDataFromJson(Map<String, dynamic> json) {
  return _LoginUserData.fromJson(json);
}

/// @nodoc
mixin _$LoginUserData {
  String? get id => throw _privateConstructorUsedError;
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get fullName => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get userType =>
      throw _privateConstructorUsedError; // e.g. "INFLUENCER"
  String? get status => throw _privateConstructorUsedError; // e.g. "ACTIVE"
  bool? get isEmailVerified => throw _privateConstructorUsedError;
  bool? get isPhoneNumberVerified => throw _privateConstructorUsedError;
  bool? get isTwoFactorEnabled => throw _privateConstructorUsedError;
  String? get profileImagePath => throw _privateConstructorUsedError;
  num? get profileImageTimestamp => throw _privateConstructorUsedError;
  String? get ciamUserId => throw _privateConstructorUsedError;
  List<String>? get interests =>
      throw _privateConstructorUsedError; // null or list
  String? get chatExperience =>
      throw _privateConstructorUsedError; // e.g. "TEXT"
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  Map<String, dynamic>? get fan => throw _privateConstructorUsedError;
  Map<String, dynamic>? get influencer => throw _privateConstructorUsedError;
  Map<String, dynamic>? get agency => throw _privateConstructorUsedError;

  /// Serializes this LoginUserData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LoginUserData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoginUserDataCopyWith<LoginUserData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginUserDataCopyWith<$Res> {
  factory $LoginUserDataCopyWith(
          LoginUserData value, $Res Function(LoginUserData) then) =
      _$LoginUserDataCopyWithImpl<$Res, LoginUserData>;
  @useResult
  $Res call(
      {String? id,
      String? firstName,
      String? lastName,
      String? fullName,
      String? email,
      String? phoneNumber,
      String? userType,
      String? status,
      bool? isEmailVerified,
      bool? isPhoneNumberVerified,
      bool? isTwoFactorEnabled,
      String? profileImagePath,
      num? profileImageTimestamp,
      String? ciamUserId,
      List<String>? interests,
      String? chatExperience,
      DateTime? createdAt,
      DateTime? updatedAt,
      Map<String, dynamic>? fan,
      Map<String, dynamic>? influencer,
      Map<String, dynamic>? agency});
}

/// @nodoc
class _$LoginUserDataCopyWithImpl<$Res, $Val extends LoginUserData>
    implements $LoginUserDataCopyWith<$Res> {
  _$LoginUserDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoginUserData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? fullName = freezed,
    Object? email = freezed,
    Object? phoneNumber = freezed,
    Object? userType = freezed,
    Object? status = freezed,
    Object? isEmailVerified = freezed,
    Object? isPhoneNumberVerified = freezed,
    Object? isTwoFactorEnabled = freezed,
    Object? profileImagePath = freezed,
    Object? profileImageTimestamp = freezed,
    Object? ciamUserId = freezed,
    Object? interests = freezed,
    Object? chatExperience = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? fan = freezed,
    Object? influencer = freezed,
    Object? agency = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      userType: freezed == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      isEmailVerified: freezed == isEmailVerified
          ? _value.isEmailVerified
          : isEmailVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      isPhoneNumberVerified: freezed == isPhoneNumberVerified
          ? _value.isPhoneNumberVerified
          : isPhoneNumberVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      isTwoFactorEnabled: freezed == isTwoFactorEnabled
          ? _value.isTwoFactorEnabled
          : isTwoFactorEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      profileImagePath: freezed == profileImagePath
          ? _value.profileImagePath
          : profileImagePath // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImageTimestamp: freezed == profileImageTimestamp
          ? _value.profileImageTimestamp
          : profileImageTimestamp // ignore: cast_nullable_to_non_nullable
              as num?,
      ciamUserId: freezed == ciamUserId
          ? _value.ciamUserId
          : ciamUserId // ignore: cast_nullable_to_non_nullable
              as String?,
      interests: freezed == interests
          ? _value.interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      chatExperience: freezed == chatExperience
          ? _value.chatExperience
          : chatExperience // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      fan: freezed == fan
          ? _value.fan
          : fan // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      influencer: freezed == influencer
          ? _value.influencer
          : influencer // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      agency: freezed == agency
          ? _value.agency
          : agency // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginUserDataImplCopyWith<$Res>
    implements $LoginUserDataCopyWith<$Res> {
  factory _$$LoginUserDataImplCopyWith(
          _$LoginUserDataImpl value, $Res Function(_$LoginUserDataImpl) then) =
      __$$LoginUserDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? firstName,
      String? lastName,
      String? fullName,
      String? email,
      String? phoneNumber,
      String? userType,
      String? status,
      bool? isEmailVerified,
      bool? isPhoneNumberVerified,
      bool? isTwoFactorEnabled,
      String? profileImagePath,
      num? profileImageTimestamp,
      String? ciamUserId,
      List<String>? interests,
      String? chatExperience,
      DateTime? createdAt,
      DateTime? updatedAt,
      Map<String, dynamic>? fan,
      Map<String, dynamic>? influencer,
      Map<String, dynamic>? agency});
}

/// @nodoc
class __$$LoginUserDataImplCopyWithImpl<$Res>
    extends _$LoginUserDataCopyWithImpl<$Res, _$LoginUserDataImpl>
    implements _$$LoginUserDataImplCopyWith<$Res> {
  __$$LoginUserDataImplCopyWithImpl(
      _$LoginUserDataImpl _value, $Res Function(_$LoginUserDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoginUserData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? fullName = freezed,
    Object? email = freezed,
    Object? phoneNumber = freezed,
    Object? userType = freezed,
    Object? status = freezed,
    Object? isEmailVerified = freezed,
    Object? isPhoneNumberVerified = freezed,
    Object? isTwoFactorEnabled = freezed,
    Object? profileImagePath = freezed,
    Object? profileImageTimestamp = freezed,
    Object? ciamUserId = freezed,
    Object? interests = freezed,
    Object? chatExperience = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? fan = freezed,
    Object? influencer = freezed,
    Object? agency = freezed,
  }) {
    return _then(_$LoginUserDataImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      userType: freezed == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      isEmailVerified: freezed == isEmailVerified
          ? _value.isEmailVerified
          : isEmailVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      isPhoneNumberVerified: freezed == isPhoneNumberVerified
          ? _value.isPhoneNumberVerified
          : isPhoneNumberVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      isTwoFactorEnabled: freezed == isTwoFactorEnabled
          ? _value.isTwoFactorEnabled
          : isTwoFactorEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      profileImagePath: freezed == profileImagePath
          ? _value.profileImagePath
          : profileImagePath // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImageTimestamp: freezed == profileImageTimestamp
          ? _value.profileImageTimestamp
          : profileImageTimestamp // ignore: cast_nullable_to_non_nullable
              as num?,
      ciamUserId: freezed == ciamUserId
          ? _value.ciamUserId
          : ciamUserId // ignore: cast_nullable_to_non_nullable
              as String?,
      interests: freezed == interests
          ? _value._interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      chatExperience: freezed == chatExperience
          ? _value.chatExperience
          : chatExperience // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      fan: freezed == fan
          ? _value._fan
          : fan // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      influencer: freezed == influencer
          ? _value._influencer
          : influencer // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      agency: freezed == agency
          ? _value._agency
          : agency // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginUserDataImpl implements _LoginUserData {
  const _$LoginUserDataImpl(
      {this.id,
      this.firstName,
      this.lastName,
      this.fullName,
      this.email,
      this.phoneNumber,
      this.userType,
      this.status,
      this.isEmailVerified,
      this.isPhoneNumberVerified,
      this.isTwoFactorEnabled,
      this.profileImagePath,
      this.profileImageTimestamp,
      this.ciamUserId,
      final List<String>? interests,
      this.chatExperience,
      this.createdAt,
      this.updatedAt,
      final Map<String, dynamic>? fan,
      final Map<String, dynamic>? influencer,
      final Map<String, dynamic>? agency})
      : _interests = interests,
        _fan = fan,
        _influencer = influencer,
        _agency = agency;

  factory _$LoginUserDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginUserDataImplFromJson(json);

  @override
  final String? id;
  @override
  final String? firstName;
  @override
  final String? lastName;
  @override
  final String? fullName;
  @override
  final String? email;
  @override
  final String? phoneNumber;
  @override
  final String? userType;
// e.g. "INFLUENCER"
  @override
  final String? status;
// e.g. "ACTIVE"
  @override
  final bool? isEmailVerified;
  @override
  final bool? isPhoneNumberVerified;
  @override
  final bool? isTwoFactorEnabled;
  @override
  final String? profileImagePath;
  @override
  final num? profileImageTimestamp;
  @override
  final String? ciamUserId;
  final List<String>? _interests;
  @override
  List<String>? get interests {
    final value = _interests;
    if (value == null) return null;
    if (_interests is EqualUnmodifiableListView) return _interests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

// null or list
  @override
  final String? chatExperience;
// e.g. "TEXT"
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  final Map<String, dynamic>? _fan;
  @override
  Map<String, dynamic>? get fan {
    final value = _fan;
    if (value == null) return null;
    if (_fan is EqualUnmodifiableMapView) return _fan;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, dynamic>? _influencer;
  @override
  Map<String, dynamic>? get influencer {
    final value = _influencer;
    if (value == null) return null;
    if (_influencer is EqualUnmodifiableMapView) return _influencer;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, dynamic>? _agency;
  @override
  Map<String, dynamic>? get agency {
    final value = _agency;
    if (value == null) return null;
    if (_agency is EqualUnmodifiableMapView) return _agency;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'LoginUserData(id: $id, firstName: $firstName, lastName: $lastName, fullName: $fullName, email: $email, phoneNumber: $phoneNumber, userType: $userType, status: $status, isEmailVerified: $isEmailVerified, isPhoneNumberVerified: $isPhoneNumberVerified, isTwoFactorEnabled: $isTwoFactorEnabled, profileImagePath: $profileImagePath, profileImageTimestamp: $profileImageTimestamp, ciamUserId: $ciamUserId, interests: $interests, chatExperience: $chatExperience, createdAt: $createdAt, updatedAt: $updatedAt, fan: $fan, influencer: $influencer, agency: $agency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginUserDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.userType, userType) ||
                other.userType == userType) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isEmailVerified, isEmailVerified) ||
                other.isEmailVerified == isEmailVerified) &&
            (identical(other.isPhoneNumberVerified, isPhoneNumberVerified) ||
                other.isPhoneNumberVerified == isPhoneNumberVerified) &&
            (identical(other.isTwoFactorEnabled, isTwoFactorEnabled) ||
                other.isTwoFactorEnabled == isTwoFactorEnabled) &&
            (identical(other.profileImagePath, profileImagePath) ||
                other.profileImagePath == profileImagePath) &&
            (identical(other.profileImageTimestamp, profileImageTimestamp) ||
                other.profileImageTimestamp == profileImageTimestamp) &&
            (identical(other.ciamUserId, ciamUserId) ||
                other.ciamUserId == ciamUserId) &&
            const DeepCollectionEquality()
                .equals(other._interests, _interests) &&
            (identical(other.chatExperience, chatExperience) ||
                other.chatExperience == chatExperience) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other._fan, _fan) &&
            const DeepCollectionEquality()
                .equals(other._influencer, _influencer) &&
            const DeepCollectionEquality().equals(other._agency, _agency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        firstName,
        lastName,
        fullName,
        email,
        phoneNumber,
        userType,
        status,
        isEmailVerified,
        isPhoneNumberVerified,
        isTwoFactorEnabled,
        profileImagePath,
        profileImageTimestamp,
        ciamUserId,
        const DeepCollectionEquality().hash(_interests),
        chatExperience,
        createdAt,
        updatedAt,
        const DeepCollectionEquality().hash(_fan),
        const DeepCollectionEquality().hash(_influencer),
        const DeepCollectionEquality().hash(_agency)
      ]);

  /// Create a copy of LoginUserData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginUserDataImplCopyWith<_$LoginUserDataImpl> get copyWith =>
      __$$LoginUserDataImplCopyWithImpl<_$LoginUserDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginUserDataImplToJson(
      this,
    );
  }
}

abstract class _LoginUserData implements LoginUserData {
  const factory _LoginUserData(
      {final String? id,
      final String? firstName,
      final String? lastName,
      final String? fullName,
      final String? email,
      final String? phoneNumber,
      final String? userType,
      final String? status,
      final bool? isEmailVerified,
      final bool? isPhoneNumberVerified,
      final bool? isTwoFactorEnabled,
      final String? profileImagePath,
      final num? profileImageTimestamp,
      final String? ciamUserId,
      final List<String>? interests,
      final String? chatExperience,
      final DateTime? createdAt,
      final DateTime? updatedAt,
      final Map<String, dynamic>? fan,
      final Map<String, dynamic>? influencer,
      final Map<String, dynamic>? agency}) = _$LoginUserDataImpl;

  factory _LoginUserData.fromJson(Map<String, dynamic> json) =
      _$LoginUserDataImpl.fromJson;

  @override
  String? get id;
  @override
  String? get firstName;
  @override
  String? get lastName;
  @override
  String? get fullName;
  @override
  String? get email;
  @override
  String? get phoneNumber;
  @override
  String? get userType; // e.g. "INFLUENCER"
  @override
  String? get status; // e.g. "ACTIVE"
  @override
  bool? get isEmailVerified;
  @override
  bool? get isPhoneNumberVerified;
  @override
  bool? get isTwoFactorEnabled;
  @override
  String? get profileImagePath;
  @override
  num? get profileImageTimestamp;
  @override
  String? get ciamUserId;
  @override
  List<String>? get interests; // null or list
  @override
  String? get chatExperience; // e.g. "TEXT"
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  Map<String, dynamic>? get fan;
  @override
  Map<String, dynamic>? get influencer;
  @override
  Map<String, dynamic>? get agency;

  /// Create a copy of LoginUserData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoginUserDataImplCopyWith<_$LoginUserDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
