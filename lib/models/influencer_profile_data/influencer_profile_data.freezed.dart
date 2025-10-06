// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'influencer_profile_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InfluencerProfileData _$InfluencerProfileDataFromJson(
    Map<String, dynamic> json) {
  return _InfluencerProfileData.fromJson(json);
}

/// @nodoc
mixin _$InfluencerProfileData {
  Influencer? get getInfluencerByUserId => throw _privateConstructorUsedError;

  /// Serializes this InfluencerProfileData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InfluencerProfileData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InfluencerProfileDataCopyWith<InfluencerProfileData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InfluencerProfileDataCopyWith<$Res> {
  factory $InfluencerProfileDataCopyWith(InfluencerProfileData value,
          $Res Function(InfluencerProfileData) then) =
      _$InfluencerProfileDataCopyWithImpl<$Res, InfluencerProfileData>;
  @useResult
  $Res call({Influencer? getInfluencerByUserId});

  $InfluencerCopyWith<$Res>? get getInfluencerByUserId;
}

/// @nodoc
class _$InfluencerProfileDataCopyWithImpl<$Res,
        $Val extends InfluencerProfileData>
    implements $InfluencerProfileDataCopyWith<$Res> {
  _$InfluencerProfileDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InfluencerProfileData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getInfluencerByUserId = freezed,
  }) {
    return _then(_value.copyWith(
      getInfluencerByUserId: freezed == getInfluencerByUserId
          ? _value.getInfluencerByUserId
          : getInfluencerByUserId // ignore: cast_nullable_to_non_nullable
              as Influencer?,
    ) as $Val);
  }

  /// Create a copy of InfluencerProfileData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InfluencerCopyWith<$Res>? get getInfluencerByUserId {
    if (_value.getInfluencerByUserId == null) {
      return null;
    }

    return $InfluencerCopyWith<$Res>(_value.getInfluencerByUserId!, (value) {
      return _then(_value.copyWith(getInfluencerByUserId: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InfluencerProfileDataImplCopyWith<$Res>
    implements $InfluencerProfileDataCopyWith<$Res> {
  factory _$$InfluencerProfileDataImplCopyWith(
          _$InfluencerProfileDataImpl value,
          $Res Function(_$InfluencerProfileDataImpl) then) =
      __$$InfluencerProfileDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Influencer? getInfluencerByUserId});

  @override
  $InfluencerCopyWith<$Res>? get getInfluencerByUserId;
}

/// @nodoc
class __$$InfluencerProfileDataImplCopyWithImpl<$Res>
    extends _$InfluencerProfileDataCopyWithImpl<$Res,
        _$InfluencerProfileDataImpl>
    implements _$$InfluencerProfileDataImplCopyWith<$Res> {
  __$$InfluencerProfileDataImplCopyWithImpl(_$InfluencerProfileDataImpl _value,
      $Res Function(_$InfluencerProfileDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of InfluencerProfileData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getInfluencerByUserId = freezed,
  }) {
    return _then(_$InfluencerProfileDataImpl(
      getInfluencerByUserId: freezed == getInfluencerByUserId
          ? _value.getInfluencerByUserId
          : getInfluencerByUserId // ignore: cast_nullable_to_non_nullable
              as Influencer?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InfluencerProfileDataImpl implements _InfluencerProfileData {
  const _$InfluencerProfileDataImpl({this.getInfluencerByUserId});

  factory _$InfluencerProfileDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$InfluencerProfileDataImplFromJson(json);

  @override
  final Influencer? getInfluencerByUserId;

  @override
  String toString() {
    return 'InfluencerProfileData(getInfluencerByUserId: $getInfluencerByUserId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InfluencerProfileDataImpl &&
            (identical(other.getInfluencerByUserId, getInfluencerByUserId) ||
                other.getInfluencerByUserId == getInfluencerByUserId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, getInfluencerByUserId);

  /// Create a copy of InfluencerProfileData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InfluencerProfileDataImplCopyWith<_$InfluencerProfileDataImpl>
      get copyWith => __$$InfluencerProfileDataImplCopyWithImpl<
          _$InfluencerProfileDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InfluencerProfileDataImplToJson(
      this,
    );
  }
}

abstract class _InfluencerProfileData implements InfluencerProfileData {
  const factory _InfluencerProfileData(
      {final Influencer? getInfluencerByUserId}) = _$InfluencerProfileDataImpl;

  factory _InfluencerProfileData.fromJson(Map<String, dynamic> json) =
      _$InfluencerProfileDataImpl.fromJson;

  @override
  Influencer? get getInfluencerByUserId;

  /// Create a copy of InfluencerProfileData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InfluencerProfileDataImplCopyWith<_$InfluencerProfileDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Influencer _$InfluencerFromJson(Map<String, dynamic> json) {
  return _Influencer.fromJson(json);
}

/// @nodoc
mixin _$Influencer {
  String? get id => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  User? get user => throw _privateConstructorUsedError;
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  bool? get isVerified => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_liked')
  bool? get isLiked => throw _privateConstructorUsedError;
  List<String>? get socialMediaLinks => throw _privateConstructorUsedError;
  List<ImageAsset>? get imageAssets => throw _privateConstructorUsedError;
  List<VideoAsset>? get videoAssets => throw _privateConstructorUsedError;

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
      {String? id,
      String? userId,
      User? user,
      String? firstName,
      String? lastName,
      String? username,
      String? phoneNumber,
      String? displayName,
      String? bio,
      bool? isVerified,
      String? status,
      DateTime? createdAt,
      DateTime? updatedAt,
      @JsonKey(name: 'is_liked') bool? isLiked,
      List<String>? socialMediaLinks,
      List<ImageAsset>? imageAssets,
      List<VideoAsset>? videoAssets});

  $UserCopyWith<$Res>? get user;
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
    Object? id = freezed,
    Object? userId = freezed,
    Object? user = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? username = freezed,
    Object? phoneNumber = freezed,
    Object? displayName = freezed,
    Object? bio = freezed,
    Object? isVerified = freezed,
    Object? status = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? isLiked = freezed,
    Object? socialMediaLinks = freezed,
    Object? imageAssets = freezed,
    Object? videoAssets = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      isVerified: freezed == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isLiked: freezed == isLiked
          ? _value.isLiked
          : isLiked // ignore: cast_nullable_to_non_nullable
              as bool?,
      socialMediaLinks: freezed == socialMediaLinks
          ? _value.socialMediaLinks
          : socialMediaLinks // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      imageAssets: freezed == imageAssets
          ? _value.imageAssets
          : imageAssets // ignore: cast_nullable_to_non_nullable
              as List<ImageAsset>?,
      videoAssets: freezed == videoAssets
          ? _value.videoAssets
          : videoAssets // ignore: cast_nullable_to_non_nullable
              as List<VideoAsset>?,
    ) as $Val);
  }

  /// Create a copy of Influencer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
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
      {String? id,
      String? userId,
      User? user,
      String? firstName,
      String? lastName,
      String? username,
      String? phoneNumber,
      String? displayName,
      String? bio,
      bool? isVerified,
      String? status,
      DateTime? createdAt,
      DateTime? updatedAt,
      @JsonKey(name: 'is_liked') bool? isLiked,
      List<String>? socialMediaLinks,
      List<ImageAsset>? imageAssets,
      List<VideoAsset>? videoAssets});

  @override
  $UserCopyWith<$Res>? get user;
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
    Object? id = freezed,
    Object? userId = freezed,
    Object? user = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? username = freezed,
    Object? phoneNumber = freezed,
    Object? displayName = freezed,
    Object? bio = freezed,
    Object? isVerified = freezed,
    Object? status = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? isLiked = freezed,
    Object? socialMediaLinks = freezed,
    Object? imageAssets = freezed,
    Object? videoAssets = freezed,
  }) {
    return _then(_$InfluencerImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      isVerified: freezed == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isLiked: freezed == isLiked
          ? _value.isLiked
          : isLiked // ignore: cast_nullable_to_non_nullable
              as bool?,
      socialMediaLinks: freezed == socialMediaLinks
          ? _value._socialMediaLinks
          : socialMediaLinks // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      imageAssets: freezed == imageAssets
          ? _value._imageAssets
          : imageAssets // ignore: cast_nullable_to_non_nullable
              as List<ImageAsset>?,
      videoAssets: freezed == videoAssets
          ? _value._videoAssets
          : videoAssets // ignore: cast_nullable_to_non_nullable
              as List<VideoAsset>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InfluencerImpl implements _Influencer {
  const _$InfluencerImpl(
      {this.id,
      this.userId,
      this.user,
      this.firstName,
      this.lastName,
      this.username,
      this.phoneNumber,
      this.displayName,
      this.bio,
      this.isVerified,
      this.status,
      this.createdAt,
      this.updatedAt,
      @JsonKey(name: 'is_liked') this.isLiked,
      final List<String>? socialMediaLinks = const <String>[],
      final List<ImageAsset>? imageAssets = const <ImageAsset>[],
      final List<VideoAsset>? videoAssets = const <VideoAsset>[]})
      : _socialMediaLinks = socialMediaLinks,
        _imageAssets = imageAssets,
        _videoAssets = videoAssets;

  factory _$InfluencerImpl.fromJson(Map<String, dynamic> json) =>
      _$$InfluencerImplFromJson(json);

  @override
  final String? id;
  @override
  final String? userId;
  @override
  final User? user;
  @override
  final String? firstName;
  @override
  final String? lastName;
  @override
  final String? username;
  @override
  final String? phoneNumber;
  @override
  final String? displayName;
  @override
  final String? bio;
  @override
  final bool? isVerified;
  @override
  final String? status;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  @JsonKey(name: 'is_liked')
  final bool? isLiked;
  final List<String>? _socialMediaLinks;
  @override
  @JsonKey()
  List<String>? get socialMediaLinks {
    final value = _socialMediaLinks;
    if (value == null) return null;
    if (_socialMediaLinks is EqualUnmodifiableListView)
      return _socialMediaLinks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<ImageAsset>? _imageAssets;
  @override
  @JsonKey()
  List<ImageAsset>? get imageAssets {
    final value = _imageAssets;
    if (value == null) return null;
    if (_imageAssets is EqualUnmodifiableListView) return _imageAssets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<VideoAsset>? _videoAssets;
  @override
  @JsonKey()
  List<VideoAsset>? get videoAssets {
    final value = _videoAssets;
    if (value == null) return null;
    if (_videoAssets is EqualUnmodifiableListView) return _videoAssets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Influencer(id: $id, userId: $userId, user: $user, firstName: $firstName, lastName: $lastName, username: $username, phoneNumber: $phoneNumber, displayName: $displayName, bio: $bio, isVerified: $isVerified, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, isLiked: $isLiked, socialMediaLinks: $socialMediaLinks, imageAssets: $imageAssets, videoAssets: $videoAssets)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InfluencerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.isLiked, isLiked) || other.isLiked == isLiked) &&
            const DeepCollectionEquality()
                .equals(other._socialMediaLinks, _socialMediaLinks) &&
            const DeepCollectionEquality()
                .equals(other._imageAssets, _imageAssets) &&
            const DeepCollectionEquality()
                .equals(other._videoAssets, _videoAssets));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      user,
      firstName,
      lastName,
      username,
      phoneNumber,
      displayName,
      bio,
      isVerified,
      status,
      createdAt,
      updatedAt,
      isLiked,
      const DeepCollectionEquality().hash(_socialMediaLinks),
      const DeepCollectionEquality().hash(_imageAssets),
      const DeepCollectionEquality().hash(_videoAssets));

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
      {final String? id,
      final String? userId,
      final User? user,
      final String? firstName,
      final String? lastName,
      final String? username,
      final String? phoneNumber,
      final String? displayName,
      final String? bio,
      final bool? isVerified,
      final String? status,
      final DateTime? createdAt,
      final DateTime? updatedAt,
      @JsonKey(name: 'is_liked') final bool? isLiked,
      final List<String>? socialMediaLinks,
      final List<ImageAsset>? imageAssets,
      final List<VideoAsset>? videoAssets}) = _$InfluencerImpl;

  factory _Influencer.fromJson(Map<String, dynamic> json) =
      _$InfluencerImpl.fromJson;

  @override
  String? get id;
  @override
  String? get userId;
  @override
  User? get user;
  @override
  String? get firstName;
  @override
  String? get lastName;
  @override
  String? get username;
  @override
  String? get phoneNumber;
  @override
  String? get displayName;
  @override
  String? get bio;
  @override
  bool? get isVerified;
  @override
  String? get status;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(name: 'is_liked')
  bool? get isLiked;
  @override
  List<String>? get socialMediaLinks;
  @override
  List<ImageAsset>? get imageAssets;
  @override
  List<VideoAsset>? get videoAssets;

  /// Create a copy of Influencer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InfluencerImplCopyWith<_$InfluencerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  String? get id => throw _privateConstructorUsedError;
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get fullName => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get userType => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  bool? get isEmailVerified => throw _privateConstructorUsedError;
  bool? get isPhoneNumberVerified => throw _privateConstructorUsedError;
  bool? get isTwoFactorEnabled => throw _privateConstructorUsedError;
  String? get profileImagePath => throw _privateConstructorUsedError;
  DateTime? get profileImageTimestamp => throw _privateConstructorUsedError;
  String? get ciamUserId => throw _privateConstructorUsedError;
  String? get chatExperience => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  Influencer? get influencer => throw _privateConstructorUsedError;
  List<ImageAsset>? get imageAssets => throw _privateConstructorUsedError;
  String? get fanId => throw _privateConstructorUsedError;
  String? get influencerId => throw _privateConstructorUsedError;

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
      DateTime? profileImageTimestamp,
      String? ciamUserId,
      String? chatExperience,
      DateTime? createdAt,
      DateTime? updatedAt,
      Influencer? influencer,
      List<ImageAsset>? imageAssets,
      String? fanId,
      String? influencerId});

  $InfluencerCopyWith<$Res>? get influencer;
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
    Object? chatExperience = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? influencer = freezed,
    Object? imageAssets = freezed,
    Object? fanId = freezed,
    Object? influencerId = freezed,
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
              as DateTime?,
      ciamUserId: freezed == ciamUserId
          ? _value.ciamUserId
          : ciamUserId // ignore: cast_nullable_to_non_nullable
              as String?,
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
      influencer: freezed == influencer
          ? _value.influencer
          : influencer // ignore: cast_nullable_to_non_nullable
              as Influencer?,
      imageAssets: freezed == imageAssets
          ? _value.imageAssets
          : imageAssets // ignore: cast_nullable_to_non_nullable
              as List<ImageAsset>?,
      fanId: freezed == fanId
          ? _value.fanId
          : fanId // ignore: cast_nullable_to_non_nullable
              as String?,
      influencerId: freezed == influencerId
          ? _value.influencerId
          : influencerId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InfluencerCopyWith<$Res>? get influencer {
    if (_value.influencer == null) {
      return null;
    }

    return $InfluencerCopyWith<$Res>(_value.influencer!, (value) {
      return _then(_value.copyWith(influencer: value) as $Val);
    });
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
      DateTime? profileImageTimestamp,
      String? ciamUserId,
      String? chatExperience,
      DateTime? createdAt,
      DateTime? updatedAt,
      Influencer? influencer,
      List<ImageAsset>? imageAssets,
      String? fanId,
      String? influencerId});

  @override
  $InfluencerCopyWith<$Res>? get influencer;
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
    Object? chatExperience = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? influencer = freezed,
    Object? imageAssets = freezed,
    Object? fanId = freezed,
    Object? influencerId = freezed,
  }) {
    return _then(_$UserImpl(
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
              as DateTime?,
      ciamUserId: freezed == ciamUserId
          ? _value.ciamUserId
          : ciamUserId // ignore: cast_nullable_to_non_nullable
              as String?,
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
      influencer: freezed == influencer
          ? _value.influencer
          : influencer // ignore: cast_nullable_to_non_nullable
              as Influencer?,
      imageAssets: freezed == imageAssets
          ? _value._imageAssets
          : imageAssets // ignore: cast_nullable_to_non_nullable
              as List<ImageAsset>?,
      fanId: freezed == fanId
          ? _value.fanId
          : fanId // ignore: cast_nullable_to_non_nullable
              as String?,
      influencerId: freezed == influencerId
          ? _value.influencerId
          : influencerId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserImpl implements _User {
  const _$UserImpl(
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
      this.chatExperience,
      this.createdAt,
      this.updatedAt,
      this.influencer,
      final List<ImageAsset>? imageAssets,
      this.fanId,
      this.influencerId})
      : _imageAssets = imageAssets;

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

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
  @override
  final String? status;
  @override
  final bool? isEmailVerified;
  @override
  final bool? isPhoneNumberVerified;
  @override
  final bool? isTwoFactorEnabled;
  @override
  final String? profileImagePath;
  @override
  final DateTime? profileImageTimestamp;
  @override
  final String? ciamUserId;
  @override
  final String? chatExperience;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final Influencer? influencer;
  final List<ImageAsset>? _imageAssets;
  @override
  List<ImageAsset>? get imageAssets {
    final value = _imageAssets;
    if (value == null) return null;
    if (_imageAssets is EqualUnmodifiableListView) return _imageAssets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? fanId;
  @override
  final String? influencerId;

  @override
  String toString() {
    return 'User(id: $id, firstName: $firstName, lastName: $lastName, fullName: $fullName, email: $email, phoneNumber: $phoneNumber, userType: $userType, status: $status, isEmailVerified: $isEmailVerified, isPhoneNumberVerified: $isPhoneNumberVerified, isTwoFactorEnabled: $isTwoFactorEnabled, profileImagePath: $profileImagePath, profileImageTimestamp: $profileImageTimestamp, ciamUserId: $ciamUserId, chatExperience: $chatExperience, createdAt: $createdAt, updatedAt: $updatedAt, influencer: $influencer, imageAssets: $imageAssets, fanId: $fanId, influencerId: $influencerId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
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
            (identical(other.chatExperience, chatExperience) ||
                other.chatExperience == chatExperience) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.influencer, influencer) ||
                other.influencer == influencer) &&
            const DeepCollectionEquality()
                .equals(other._imageAssets, _imageAssets) &&
            (identical(other.fanId, fanId) || other.fanId == fanId) &&
            (identical(other.influencerId, influencerId) ||
                other.influencerId == influencerId));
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
        chatExperience,
        createdAt,
        updatedAt,
        influencer,
        const DeepCollectionEquality().hash(_imageAssets),
        fanId,
        influencerId
      ]);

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
      final DateTime? profileImageTimestamp,
      final String? ciamUserId,
      final String? chatExperience,
      final DateTime? createdAt,
      final DateTime? updatedAt,
      final Influencer? influencer,
      final List<ImageAsset>? imageAssets,
      final String? fanId,
      final String? influencerId}) = _$UserImpl;

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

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
  String? get userType;
  @override
  String? get status;
  @override
  bool? get isEmailVerified;
  @override
  bool? get isPhoneNumberVerified;
  @override
  bool? get isTwoFactorEnabled;
  @override
  String? get profileImagePath;
  @override
  DateTime? get profileImageTimestamp;
  @override
  String? get ciamUserId;
  @override
  String? get chatExperience;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  Influencer? get influencer;
  @override
  List<ImageAsset>? get imageAssets;
  @override
  String? get fanId;
  @override
  String? get influencerId;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ImageAsset _$ImageAssetFromJson(Map<String, dynamic> json) {
  return _ImageAsset.fromJson(json);
}

/// @nodoc
mixin _$ImageAsset {
  String? get id => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  String? get imageType => throw _privateConstructorUsedError;
  String? get alt => throw _privateConstructorUsedError;
  String? get originalFilename => throw _privateConstructorUsedError;
  String? get contentType => throw _privateConstructorUsedError;
  DateTime? get uploadedAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ImageAsset to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImageAsset
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImageAssetCopyWith<ImageAsset> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImageAssetCopyWith<$Res> {
  factory $ImageAssetCopyWith(
          ImageAsset value, $Res Function(ImageAsset) then) =
      _$ImageAssetCopyWithImpl<$Res, ImageAsset>;
  @useResult
  $Res call(
      {String? id,
      String? userId,
      String? imageUrl,
      String? imageType,
      String? alt,
      String? originalFilename,
      String? contentType,
      DateTime? uploadedAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$ImageAssetCopyWithImpl<$Res, $Val extends ImageAsset>
    implements $ImageAssetCopyWith<$Res> {
  _$ImageAssetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImageAsset
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? imageUrl = freezed,
    Object? imageType = freezed,
    Object? alt = freezed,
    Object? originalFilename = freezed,
    Object? contentType = freezed,
    Object? uploadedAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      imageType: freezed == imageType
          ? _value.imageType
          : imageType // ignore: cast_nullable_to_non_nullable
              as String?,
      alt: freezed == alt
          ? _value.alt
          : alt // ignore: cast_nullable_to_non_nullable
              as String?,
      originalFilename: freezed == originalFilename
          ? _value.originalFilename
          : originalFilename // ignore: cast_nullable_to_non_nullable
              as String?,
      contentType: freezed == contentType
          ? _value.contentType
          : contentType // ignore: cast_nullable_to_non_nullable
              as String?,
      uploadedAt: freezed == uploadedAt
          ? _value.uploadedAt
          : uploadedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ImageAssetImplCopyWith<$Res>
    implements $ImageAssetCopyWith<$Res> {
  factory _$$ImageAssetImplCopyWith(
          _$ImageAssetImpl value, $Res Function(_$ImageAssetImpl) then) =
      __$$ImageAssetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? userId,
      String? imageUrl,
      String? imageType,
      String? alt,
      String? originalFilename,
      String? contentType,
      DateTime? uploadedAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$ImageAssetImplCopyWithImpl<$Res>
    extends _$ImageAssetCopyWithImpl<$Res, _$ImageAssetImpl>
    implements _$$ImageAssetImplCopyWith<$Res> {
  __$$ImageAssetImplCopyWithImpl(
      _$ImageAssetImpl _value, $Res Function(_$ImageAssetImpl) _then)
      : super(_value, _then);

  /// Create a copy of ImageAsset
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? imageUrl = freezed,
    Object? imageType = freezed,
    Object? alt = freezed,
    Object? originalFilename = freezed,
    Object? contentType = freezed,
    Object? uploadedAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$ImageAssetImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      imageType: freezed == imageType
          ? _value.imageType
          : imageType // ignore: cast_nullable_to_non_nullable
              as String?,
      alt: freezed == alt
          ? _value.alt
          : alt // ignore: cast_nullable_to_non_nullable
              as String?,
      originalFilename: freezed == originalFilename
          ? _value.originalFilename
          : originalFilename // ignore: cast_nullable_to_non_nullable
              as String?,
      contentType: freezed == contentType
          ? _value.contentType
          : contentType // ignore: cast_nullable_to_non_nullable
              as String?,
      uploadedAt: freezed == uploadedAt
          ? _value.uploadedAt
          : uploadedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ImageAssetImpl implements _ImageAsset {
  const _$ImageAssetImpl(
      {this.id,
      this.userId,
      this.imageUrl,
      this.imageType,
      this.alt,
      this.originalFilename,
      this.contentType,
      this.uploadedAt,
      this.updatedAt});

  factory _$ImageAssetImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImageAssetImplFromJson(json);

  @override
  final String? id;
  @override
  final String? userId;
  @override
  final String? imageUrl;
  @override
  final String? imageType;
  @override
  final String? alt;
  @override
  final String? originalFilename;
  @override
  final String? contentType;
  @override
  final DateTime? uploadedAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ImageAsset(id: $id, userId: $userId, imageUrl: $imageUrl, imageType: $imageType, alt: $alt, originalFilename: $originalFilename, contentType: $contentType, uploadedAt: $uploadedAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImageAssetImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.imageType, imageType) ||
                other.imageType == imageType) &&
            (identical(other.alt, alt) || other.alt == alt) &&
            (identical(other.originalFilename, originalFilename) ||
                other.originalFilename == originalFilename) &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.uploadedAt, uploadedAt) ||
                other.uploadedAt == uploadedAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, imageUrl, imageType,
      alt, originalFilename, contentType, uploadedAt, updatedAt);

  /// Create a copy of ImageAsset
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImageAssetImplCopyWith<_$ImageAssetImpl> get copyWith =>
      __$$ImageAssetImplCopyWithImpl<_$ImageAssetImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ImageAssetImplToJson(
      this,
    );
  }
}

abstract class _ImageAsset implements ImageAsset {
  const factory _ImageAsset(
      {final String? id,
      final String? userId,
      final String? imageUrl,
      final String? imageType,
      final String? alt,
      final String? originalFilename,
      final String? contentType,
      final DateTime? uploadedAt,
      final DateTime? updatedAt}) = _$ImageAssetImpl;

  factory _ImageAsset.fromJson(Map<String, dynamic> json) =
      _$ImageAssetImpl.fromJson;

  @override
  String? get id;
  @override
  String? get userId;
  @override
  String? get imageUrl;
  @override
  String? get imageType;
  @override
  String? get alt;
  @override
  String? get originalFilename;
  @override
  String? get contentType;
  @override
  DateTime? get uploadedAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of ImageAsset
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImageAssetImplCopyWith<_$ImageAssetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

VideoAsset _$VideoAssetFromJson(Map<String, dynamic> json) {
  return _VideoAsset.fromJson(json);
}

/// @nodoc
mixin _$VideoAsset {
  String? get id => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  String? get videoUrl => throw _privateConstructorUsedError;
  String? get videoType => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this VideoAsset to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VideoAsset
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VideoAssetCopyWith<VideoAsset> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VideoAssetCopyWith<$Res> {
  factory $VideoAssetCopyWith(
          VideoAsset value, $Res Function(VideoAsset) then) =
      _$VideoAssetCopyWithImpl<$Res, VideoAsset>;
  @useResult
  $Res call(
      {String? id,
      String? userId,
      String? videoUrl,
      String? videoType,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$VideoAssetCopyWithImpl<$Res, $Val extends VideoAsset>
    implements $VideoAssetCopyWith<$Res> {
  _$VideoAssetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VideoAsset
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? videoUrl = freezed,
    Object? videoType = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      videoUrl: freezed == videoUrl
          ? _value.videoUrl
          : videoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      videoType: freezed == videoType
          ? _value.videoType
          : videoType // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VideoAssetImplCopyWith<$Res>
    implements $VideoAssetCopyWith<$Res> {
  factory _$$VideoAssetImplCopyWith(
          _$VideoAssetImpl value, $Res Function(_$VideoAssetImpl) then) =
      __$$VideoAssetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? userId,
      String? videoUrl,
      String? videoType,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$VideoAssetImplCopyWithImpl<$Res>
    extends _$VideoAssetCopyWithImpl<$Res, _$VideoAssetImpl>
    implements _$$VideoAssetImplCopyWith<$Res> {
  __$$VideoAssetImplCopyWithImpl(
      _$VideoAssetImpl _value, $Res Function(_$VideoAssetImpl) _then)
      : super(_value, _then);

  /// Create a copy of VideoAsset
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? videoUrl = freezed,
    Object? videoType = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$VideoAssetImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      videoUrl: freezed == videoUrl
          ? _value.videoUrl
          : videoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      videoType: freezed == videoType
          ? _value.videoType
          : videoType // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VideoAssetImpl implements _VideoAsset {
  const _$VideoAssetImpl(
      {this.id,
      this.userId,
      this.videoUrl,
      this.videoType,
      this.createdAt,
      this.updatedAt});

  factory _$VideoAssetImpl.fromJson(Map<String, dynamic> json) =>
      _$$VideoAssetImplFromJson(json);

  @override
  final String? id;
  @override
  final String? userId;
  @override
  final String? videoUrl;
  @override
  final String? videoType;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'VideoAsset(id: $id, userId: $userId, videoUrl: $videoUrl, videoType: $videoType, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VideoAssetImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.videoUrl, videoUrl) ||
                other.videoUrl == videoUrl) &&
            (identical(other.videoType, videoType) ||
                other.videoType == videoType) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, userId, videoUrl, videoType, createdAt, updatedAt);

  /// Create a copy of VideoAsset
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VideoAssetImplCopyWith<_$VideoAssetImpl> get copyWith =>
      __$$VideoAssetImplCopyWithImpl<_$VideoAssetImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VideoAssetImplToJson(
      this,
    );
  }
}

abstract class _VideoAsset implements VideoAsset {
  const factory _VideoAsset(
      {final String? id,
      final String? userId,
      final String? videoUrl,
      final String? videoType,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$VideoAssetImpl;

  factory _VideoAsset.fromJson(Map<String, dynamic> json) =
      _$VideoAssetImpl.fromJson;

  @override
  String? get id;
  @override
  String? get userId;
  @override
  String? get videoUrl;
  @override
  String? get videoType;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of VideoAsset
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VideoAssetImplCopyWith<_$VideoAssetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
