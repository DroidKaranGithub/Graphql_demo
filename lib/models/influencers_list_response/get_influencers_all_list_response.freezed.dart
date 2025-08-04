// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_influencers_all_list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetInfluencersAllListResponse _$GetInfluencersAllListResponseFromJson(
    Map<String, dynamic> json) {
  return _GetInfluencersAllListResponse.fromJson(json);
}

/// @nodoc
mixin _$GetInfluencersAllListResponse {
  List<Influencer> get getInfluencers => throw _privateConstructorUsedError;

  /// Serializes this GetInfluencersAllListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetInfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetInfluencersAllListResponseCopyWith<GetInfluencersAllListResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetInfluencersAllListResponseCopyWith<$Res> {
  factory $GetInfluencersAllListResponseCopyWith(
          GetInfluencersAllListResponse value,
          $Res Function(GetInfluencersAllListResponse) then) =
      _$GetInfluencersAllListResponseCopyWithImpl<$Res,
          GetInfluencersAllListResponse>;
  @useResult
  $Res call({List<Influencer> getInfluencers});
}

/// @nodoc
class _$GetInfluencersAllListResponseCopyWithImpl<$Res,
        $Val extends GetInfluencersAllListResponse>
    implements $GetInfluencersAllListResponseCopyWith<$Res> {
  _$GetInfluencersAllListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetInfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getInfluencers = null,
  }) {
    return _then(_value.copyWith(
      getInfluencers: null == getInfluencers
          ? _value.getInfluencers
          : getInfluencers // ignore: cast_nullable_to_non_nullable
              as List<Influencer>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetInfluencersAllListResponseImplCopyWith<$Res>
    implements $GetInfluencersAllListResponseCopyWith<$Res> {
  factory _$$GetInfluencersAllListResponseImplCopyWith(
          _$GetInfluencersAllListResponseImpl value,
          $Res Function(_$GetInfluencersAllListResponseImpl) then) =
      __$$GetInfluencersAllListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Influencer> getInfluencers});
}

/// @nodoc
class __$$GetInfluencersAllListResponseImplCopyWithImpl<$Res>
    extends _$GetInfluencersAllListResponseCopyWithImpl<$Res,
        _$GetInfluencersAllListResponseImpl>
    implements _$$GetInfluencersAllListResponseImplCopyWith<$Res> {
  __$$GetInfluencersAllListResponseImplCopyWithImpl(
      _$GetInfluencersAllListResponseImpl _value,
      $Res Function(_$GetInfluencersAllListResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetInfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getInfluencers = null,
  }) {
    return _then(_$GetInfluencersAllListResponseImpl(
      getInfluencers: null == getInfluencers
          ? _value._getInfluencers
          : getInfluencers // ignore: cast_nullable_to_non_nullable
              as List<Influencer>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetInfluencersAllListResponseImpl
    implements _GetInfluencersAllListResponse {
  const _$GetInfluencersAllListResponseImpl(
      {required final List<Influencer> getInfluencers})
      : _getInfluencers = getInfluencers;

  factory _$GetInfluencersAllListResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetInfluencersAllListResponseImplFromJson(json);

  final List<Influencer> _getInfluencers;
  @override
  List<Influencer> get getInfluencers {
    if (_getInfluencers is EqualUnmodifiableListView) return _getInfluencers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_getInfluencers);
  }

  @override
  String toString() {
    return 'GetInfluencersAllListResponse(getInfluencers: $getInfluencers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetInfluencersAllListResponseImpl &&
            const DeepCollectionEquality()
                .equals(other._getInfluencers, _getInfluencers));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_getInfluencers));

  /// Create a copy of GetInfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetInfluencersAllListResponseImplCopyWith<
          _$GetInfluencersAllListResponseImpl>
      get copyWith => __$$GetInfluencersAllListResponseImplCopyWithImpl<
          _$GetInfluencersAllListResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetInfluencersAllListResponseImplToJson(
      this,
    );
  }
}

abstract class _GetInfluencersAllListResponse
    implements GetInfluencersAllListResponse {
  const factory _GetInfluencersAllListResponse(
          {required final List<Influencer> getInfluencers}) =
      _$GetInfluencersAllListResponseImpl;

  factory _GetInfluencersAllListResponse.fromJson(Map<String, dynamic> json) =
      _$GetInfluencersAllListResponseImpl.fromJson;

  @override
  List<Influencer> get getInfluencers;

  /// Create a copy of GetInfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetInfluencersAllListResponseImplCopyWith<
          _$GetInfluencersAllListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Influencer _$InfluencerFromJson(Map<String, dynamic> json) {
  return _Influencer.fromJson(json);
}

/// @nodoc
mixin _$Influencer {
  String get username => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get profilePicture => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String get lastName => throw _privateConstructorUsedError;
  bool get isVerified => throw _privateConstructorUsedError;
  String get id => throw _privateConstructorUsedError;
  String get firstName => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String get bio => throw _privateConstructorUsedError;
  String? get agencyId => throw _privateConstructorUsedError;

  /// Serializes this Influencer to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Influencer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InfluencerCopyWith<Influencer> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InfluencerCopyWith<$Res> {
  factory $InfluencerCopyWith(
          Influencer value, $Res Function(Influencer) then) =
      _$InfluencerCopyWithImpl<$Res, Influencer>;
  @useResult
  $Res call(
      {String username,
      String userId,
      DateTime updatedAt,
      String status,
      String profilePicture,
      String? phoneNumber,
      String lastName,
      bool isVerified,
      String id,
      String firstName,
      String displayName,
      DateTime createdAt,
      String bio,
      String? agencyId});
}

/// @nodoc
class _$InfluencerCopyWithImpl<$Res, $Val extends Influencer>
    implements $InfluencerCopyWith<$Res> {
  _$InfluencerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Influencer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = null,
    Object? userId = null,
    Object? updatedAt = null,
    Object? status = null,
    Object? profilePicture = null,
    Object? phoneNumber = freezed,
    Object? lastName = null,
    Object? isVerified = null,
    Object? id = null,
    Object? firstName = null,
    Object? displayName = null,
    Object? createdAt = null,
    Object? bio = null,
    Object? agencyId = freezed,
  }) {
    return _then(_value.copyWith(
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      profilePicture: null == profilePicture
          ? _value.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      bio: null == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String,
      agencyId: freezed == agencyId
          ? _value.agencyId
          : agencyId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InfluencerImplCopyWith<$Res>
    implements $InfluencerCopyWith<$Res> {
  factory _$$InfluencerImplCopyWith(
          _$InfluencerImpl value, $Res Function(_$InfluencerImpl) then) =
      __$$InfluencerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String username,
      String userId,
      DateTime updatedAt,
      String status,
      String profilePicture,
      String? phoneNumber,
      String lastName,
      bool isVerified,
      String id,
      String firstName,
      String displayName,
      DateTime createdAt,
      String bio,
      String? agencyId});
}

/// @nodoc
class __$$InfluencerImplCopyWithImpl<$Res>
    extends _$InfluencerCopyWithImpl<$Res, _$InfluencerImpl>
    implements _$$InfluencerImplCopyWith<$Res> {
  __$$InfluencerImplCopyWithImpl(
      _$InfluencerImpl _value, $Res Function(_$InfluencerImpl) _then)
      : super(_value, _then);

  /// Create a copy of Influencer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = null,
    Object? userId = null,
    Object? updatedAt = null,
    Object? status = null,
    Object? profilePicture = null,
    Object? phoneNumber = freezed,
    Object? lastName = null,
    Object? isVerified = null,
    Object? id = null,
    Object? firstName = null,
    Object? displayName = null,
    Object? createdAt = null,
    Object? bio = null,
    Object? agencyId = freezed,
  }) {
    return _then(_$InfluencerImpl(
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      profilePicture: null == profilePicture
          ? _value.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      bio: null == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String,
      agencyId: freezed == agencyId
          ? _value.agencyId
          : agencyId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InfluencerImpl implements _Influencer {
  const _$InfluencerImpl(
      {required this.username,
      required this.userId,
      required this.updatedAt,
      required this.status,
      required this.profilePicture,
      this.phoneNumber,
      required this.lastName,
      required this.isVerified,
      required this.id,
      required this.firstName,
      required this.displayName,
      required this.createdAt,
      required this.bio,
      this.agencyId});

  factory _$InfluencerImpl.fromJson(Map<String, dynamic> json) =>
      _$$InfluencerImplFromJson(json);

  @override
  final String username;
  @override
  final String userId;
  @override
  final DateTime updatedAt;
  @override
  final String status;
  @override
  final String profilePicture;
  @override
  final String? phoneNumber;
  @override
  final String lastName;
  @override
  final bool isVerified;
  @override
  final String id;
  @override
  final String firstName;
  @override
  final String displayName;
  @override
  final DateTime createdAt;
  @override
  final String bio;
  @override
  final String? agencyId;

  @override
  String toString() {
    return 'Influencer(username: $username, userId: $userId, updatedAt: $updatedAt, status: $status, profilePicture: $profilePicture, phoneNumber: $phoneNumber, lastName: $lastName, isVerified: $isVerified, id: $id, firstName: $firstName, displayName: $displayName, createdAt: $createdAt, bio: $bio, agencyId: $agencyId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InfluencerImpl &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.profilePicture, profilePicture) ||
                other.profilePicture == profilePicture) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.agencyId, agencyId) ||
                other.agencyId == agencyId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      username,
      userId,
      updatedAt,
      status,
      profilePicture,
      phoneNumber,
      lastName,
      isVerified,
      id,
      firstName,
      displayName,
      createdAt,
      bio,
      agencyId);

  /// Create a copy of Influencer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InfluencerImplCopyWith<_$InfluencerImpl> get copyWith =>
      __$$InfluencerImplCopyWithImpl<_$InfluencerImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InfluencerImplToJson(
      this,
    );
  }
}

abstract class _Influencer implements Influencer {
  const factory _Influencer(
      {required final String username,
      required final String userId,
      required final DateTime updatedAt,
      required final String status,
      required final String profilePicture,
      final String? phoneNumber,
      required final String lastName,
      required final bool isVerified,
      required final String id,
      required final String firstName,
      required final String displayName,
      required final DateTime createdAt,
      required final String bio,
      final String? agencyId}) = _$InfluencerImpl;

  factory _Influencer.fromJson(Map<String, dynamic> json) =
      _$InfluencerImpl.fromJson;

  @override
  String get username;
  @override
  String get userId;
  @override
  DateTime get updatedAt;
  @override
  String get status;
  @override
  String get profilePicture;
  @override
  String? get phoneNumber;
  @override
  String get lastName;
  @override
  bool get isVerified;
  @override
  String get id;
  @override
  String get firstName;
  @override
  String get displayName;
  @override
  DateTime get createdAt;
  @override
  String get bio;
  @override
  String? get agencyId;

  /// Create a copy of Influencer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InfluencerImplCopyWith<_$InfluencerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
