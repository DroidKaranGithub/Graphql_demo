// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'influencers_all_list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InfluencersAllListResponse _$InfluencersAllListResponseFromJson(
    Map<String, dynamic> json) {
  return _InfluencersAllListResponse.fromJson(json);
}

/// @nodoc
mixin _$InfluencersAllListResponse {
  InfluencersData? get data => throw _privateConstructorUsedError;

  /// Serializes this InfluencersAllListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InfluencersAllListResponseCopyWith<InfluencersAllListResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InfluencersAllListResponseCopyWith<$Res> {
  factory $InfluencersAllListResponseCopyWith(InfluencersAllListResponse value,
          $Res Function(InfluencersAllListResponse) then) =
      _$InfluencersAllListResponseCopyWithImpl<$Res,
          InfluencersAllListResponse>;
  @useResult
  $Res call({InfluencersData? data});

  $InfluencersDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$InfluencersAllListResponseCopyWithImpl<$Res,
        $Val extends InfluencersAllListResponse>
    implements $InfluencersAllListResponseCopyWith<$Res> {
  _$InfluencersAllListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as InfluencersData?,
    ) as $Val);
  }

  /// Create a copy of InfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InfluencersDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $InfluencersDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InfluencersAllListResponseImplCopyWith<$Res>
    implements $InfluencersAllListResponseCopyWith<$Res> {
  factory _$$InfluencersAllListResponseImplCopyWith(
          _$InfluencersAllListResponseImpl value,
          $Res Function(_$InfluencersAllListResponseImpl) then) =
      __$$InfluencersAllListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({InfluencersData? data});

  @override
  $InfluencersDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$InfluencersAllListResponseImplCopyWithImpl<$Res>
    extends _$InfluencersAllListResponseCopyWithImpl<$Res,
        _$InfluencersAllListResponseImpl>
    implements _$$InfluencersAllListResponseImplCopyWith<$Res> {
  __$$InfluencersAllListResponseImplCopyWithImpl(
      _$InfluencersAllListResponseImpl _value,
      $Res Function(_$InfluencersAllListResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of InfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_$InfluencersAllListResponseImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as InfluencersData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InfluencersAllListResponseImpl implements _InfluencersAllListResponse {
  const _$InfluencersAllListResponseImpl({this.data});

  factory _$InfluencersAllListResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InfluencersAllListResponseImplFromJson(json);

  @override
  final InfluencersData? data;

  @override
  String toString() {
    return 'InfluencersAllListResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InfluencersAllListResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of InfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InfluencersAllListResponseImplCopyWith<_$InfluencersAllListResponseImpl>
      get copyWith => __$$InfluencersAllListResponseImplCopyWithImpl<
          _$InfluencersAllListResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InfluencersAllListResponseImplToJson(
      this,
    );
  }
}

abstract class _InfluencersAllListResponse
    implements InfluencersAllListResponse {
  const factory _InfluencersAllListResponse({final InfluencersData? data}) =
      _$InfluencersAllListResponseImpl;

  factory _InfluencersAllListResponse.fromJson(Map<String, dynamic> json) =
      _$InfluencersAllListResponseImpl.fromJson;

  @override
  InfluencersData? get data;

  /// Create a copy of InfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InfluencersAllListResponseImplCopyWith<_$InfluencersAllListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InfluencersData _$InfluencersDataFromJson(Map<String, dynamic> json) {
  return _InfluencersData.fromJson(json);
}

/// @nodoc
mixin _$InfluencersData {
  List<Influencer>? get getInfluencers => throw _privateConstructorUsedError;

  /// Serializes this InfluencersData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InfluencersData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InfluencersDataCopyWith<InfluencersData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InfluencersDataCopyWith<$Res> {
  factory $InfluencersDataCopyWith(
          InfluencersData value, $Res Function(InfluencersData) then) =
      _$InfluencersDataCopyWithImpl<$Res, InfluencersData>;
  @useResult
  $Res call({List<Influencer>? getInfluencers});
}

/// @nodoc
class _$InfluencersDataCopyWithImpl<$Res, $Val extends InfluencersData>
    implements $InfluencersDataCopyWith<$Res> {
  _$InfluencersDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InfluencersData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getInfluencers = freezed,
  }) {
    return _then(_value.copyWith(
      getInfluencers: freezed == getInfluencers
          ? _value.getInfluencers
          : getInfluencers // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InfluencersDataImplCopyWith<$Res>
    implements $InfluencersDataCopyWith<$Res> {
  factory _$$InfluencersDataImplCopyWith(_$InfluencersDataImpl value,
          $Res Function(_$InfluencersDataImpl) then) =
      __$$InfluencersDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Influencer>? getInfluencers});
}

/// @nodoc
class __$$InfluencersDataImplCopyWithImpl<$Res>
    extends _$InfluencersDataCopyWithImpl<$Res, _$InfluencersDataImpl>
    implements _$$InfluencersDataImplCopyWith<$Res> {
  __$$InfluencersDataImplCopyWithImpl(
      _$InfluencersDataImpl _value, $Res Function(_$InfluencersDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of InfluencersData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getInfluencers = freezed,
  }) {
    return _then(_$InfluencersDataImpl(
      getInfluencers: freezed == getInfluencers
          ? _value._getInfluencers
          : getInfluencers // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InfluencersDataImpl implements _InfluencersData {
  const _$InfluencersDataImpl({final List<Influencer>? getInfluencers})
      : _getInfluencers = getInfluencers;

  factory _$InfluencersDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$InfluencersDataImplFromJson(json);

  final List<Influencer>? _getInfluencers;
  @override
  List<Influencer>? get getInfluencers {
    final value = _getInfluencers;
    if (value == null) return null;
    if (_getInfluencers is EqualUnmodifiableListView) return _getInfluencers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'InfluencersData(getInfluencers: $getInfluencers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InfluencersDataImpl &&
            const DeepCollectionEquality()
                .equals(other._getInfluencers, _getInfluencers));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_getInfluencers));

  /// Create a copy of InfluencersData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InfluencersDataImplCopyWith<_$InfluencersDataImpl> get copyWith =>
      __$$InfluencersDataImplCopyWithImpl<_$InfluencersDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InfluencersDataImplToJson(
      this,
    );
  }
}

abstract class _InfluencersData implements InfluencersData {
  const factory _InfluencersData({final List<Influencer>? getInfluencers}) =
      _$InfluencersDataImpl;

  factory _InfluencersData.fromJson(Map<String, dynamic> json) =
      _$InfluencersDataImpl.fromJson;

  @override
  List<Influencer>? get getInfluencers;

  /// Create a copy of InfluencersData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InfluencersDataImplCopyWith<_$InfluencersDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Influencer _$InfluencerFromJson(Map<String, dynamic> json) {
  return _Influencer.fromJson(json);
}

/// @nodoc
mixin _$Influencer {
  String? get id => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  AppUser? get user => throw _privateConstructorUsedError;
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  bool? get isVerified => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get agencyId => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  bool? get isLiked => throw _privateConstructorUsedError;
  List<SocialMediaLink>? get socialMediaLinks =>
      throw _privateConstructorUsedError;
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
      AppUser? user,
      String? firstName,
      String? lastName,
      String? username,
      String? phoneNumber,
      String? displayName,
      String? bio,
      bool? isVerified,
      String? status,
      String? agencyId,
      DateTime? createdAt,
      DateTime? updatedAt,
      bool? isLiked,
      List<SocialMediaLink>? socialMediaLinks,
      List<ImageAsset>? imageAssets,
      List<VideoAsset>? videoAssets});

  $AppUserCopyWith<$Res>? get user;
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
    Object? agencyId = freezed,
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
              as AppUser?,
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
      agencyId: freezed == agencyId
          ? _value.agencyId
          : agencyId // ignore: cast_nullable_to_non_nullable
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
              as List<SocialMediaLink>?,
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
  $AppUserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $AppUserCopyWith<$Res>(_value.user!, (value) {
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
      AppUser? user,
      String? firstName,
      String? lastName,
      String? username,
      String? phoneNumber,
      String? displayName,
      String? bio,
      bool? isVerified,
      String? status,
      String? agencyId,
      DateTime? createdAt,
      DateTime? updatedAt,
      bool? isLiked,
      List<SocialMediaLink>? socialMediaLinks,
      List<ImageAsset>? imageAssets,
      List<VideoAsset>? videoAssets});

  @override
  $AppUserCopyWith<$Res>? get user;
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
    Object? agencyId = freezed,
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
              as AppUser?,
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
      agencyId: freezed == agencyId
          ? _value.agencyId
          : agencyId // ignore: cast_nullable_to_non_nullable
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
              as List<SocialMediaLink>?,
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
      this.agencyId,
      this.createdAt,
      this.updatedAt,
      this.isLiked,
      final List<SocialMediaLink>? socialMediaLinks,
      final List<ImageAsset>? imageAssets,
      final List<VideoAsset>? videoAssets})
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
  final AppUser? user;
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
  final String? agencyId;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final bool? isLiked;
  final List<SocialMediaLink>? _socialMediaLinks;
  @override
  List<SocialMediaLink>? get socialMediaLinks {
    final value = _socialMediaLinks;
    if (value == null) return null;
    if (_socialMediaLinks is EqualUnmodifiableListView)
      return _socialMediaLinks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<ImageAsset>? _imageAssets;
  @override
  List<ImageAsset>? get imageAssets {
    final value = _imageAssets;
    if (value == null) return null;
    if (_imageAssets is EqualUnmodifiableListView) return _imageAssets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<VideoAsset>? _videoAssets;
  @override
  List<VideoAsset>? get videoAssets {
    final value = _videoAssets;
    if (value == null) return null;
    if (_videoAssets is EqualUnmodifiableListView) return _videoAssets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Influencer(id: $id, userId: $userId, user: $user, firstName: $firstName, lastName: $lastName, username: $username, phoneNumber: $phoneNumber, displayName: $displayName, bio: $bio, isVerified: $isVerified, status: $status, agencyId: $agencyId, createdAt: $createdAt, updatedAt: $updatedAt, isLiked: $isLiked, socialMediaLinks: $socialMediaLinks, imageAssets: $imageAssets, videoAssets: $videoAssets)';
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
            (identical(other.agencyId, agencyId) ||
                other.agencyId == agencyId) &&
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
      agencyId,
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
      final AppUser? user,
      final String? firstName,
      final String? lastName,
      final String? username,
      final String? phoneNumber,
      final String? displayName,
      final String? bio,
      final bool? isVerified,
      final String? status,
      final String? agencyId,
      final DateTime? createdAt,
      final DateTime? updatedAt,
      final bool? isLiked,
      final List<SocialMediaLink>? socialMediaLinks,
      final List<ImageAsset>? imageAssets,
      final List<VideoAsset>? videoAssets}) = _$InfluencerImpl;

  factory _Influencer.fromJson(Map<String, dynamic> json) =
      _$InfluencerImpl.fromJson;

  @override
  String? get id;
  @override
  String? get userId;
  @override
  AppUser? get user;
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
  String? get agencyId;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  bool? get isLiked;
  @override
  List<SocialMediaLink>? get socialMediaLinks;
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

AppUser _$AppUserFromJson(Map<String, dynamic> json) {
  return _AppUser.fromJson(json);
}

/// @nodoc
mixin _$AppUser {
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
  List<Interest>? get interests => throw _privateConstructorUsedError;
  String? get chatExperience => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  dynamic get fan => throw _privateConstructorUsedError;
  dynamic get influencer => throw _privateConstructorUsedError;
  dynamic get imageAssets => throw _privateConstructorUsedError;

  /// Serializes this AppUser to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppUserCopyWith<AppUser> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppUserCopyWith<$Res> {
  factory $AppUserCopyWith(AppUser value, $Res Function(AppUser) then) =
      _$AppUserCopyWithImpl<$Res, AppUser>;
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
      List<Interest>? interests,
      String? chatExperience,
      DateTime? createdAt,
      DateTime? updatedAt,
      dynamic fan,
      dynamic influencer,
      dynamic imageAssets});
}

/// @nodoc
class _$AppUserCopyWithImpl<$Res, $Val extends AppUser>
    implements $AppUserCopyWith<$Res> {
  _$AppUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppUser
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
    Object? imageAssets = freezed,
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
      interests: freezed == interests
          ? _value.interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<Interest>?,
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
              as dynamic,
      influencer: freezed == influencer
          ? _value.influencer
          : influencer // ignore: cast_nullable_to_non_nullable
              as dynamic,
      imageAssets: freezed == imageAssets
          ? _value.imageAssets
          : imageAssets // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AppUserImplCopyWith<$Res> implements $AppUserCopyWith<$Res> {
  factory _$$AppUserImplCopyWith(
          _$AppUserImpl value, $Res Function(_$AppUserImpl) then) =
      __$$AppUserImplCopyWithImpl<$Res>;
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
      List<Interest>? interests,
      String? chatExperience,
      DateTime? createdAt,
      DateTime? updatedAt,
      dynamic fan,
      dynamic influencer,
      dynamic imageAssets});
}

/// @nodoc
class __$$AppUserImplCopyWithImpl<$Res>
    extends _$AppUserCopyWithImpl<$Res, _$AppUserImpl>
    implements _$$AppUserImplCopyWith<$Res> {
  __$$AppUserImplCopyWithImpl(
      _$AppUserImpl _value, $Res Function(_$AppUserImpl) _then)
      : super(_value, _then);

  /// Create a copy of AppUser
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
    Object? imageAssets = freezed,
  }) {
    return _then(_$AppUserImpl(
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
      interests: freezed == interests
          ? _value._interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<Interest>?,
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
              as dynamic,
      influencer: freezed == influencer
          ? _value.influencer
          : influencer // ignore: cast_nullable_to_non_nullable
              as dynamic,
      imageAssets: freezed == imageAssets
          ? _value.imageAssets
          : imageAssets // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AppUserImpl implements _AppUser {
  const _$AppUserImpl(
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
      final List<Interest>? interests,
      this.chatExperience,
      this.createdAt,
      this.updatedAt,
      this.fan,
      this.influencer,
      this.imageAssets})
      : _interests = interests;

  factory _$AppUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppUserImplFromJson(json);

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
  final List<Interest>? _interests;
  @override
  List<Interest>? get interests {
    final value = _interests;
    if (value == null) return null;
    if (_interests is EqualUnmodifiableListView) return _interests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? chatExperience;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final dynamic fan;
  @override
  final dynamic influencer;
  @override
  final dynamic imageAssets;

  @override
  String toString() {
    return 'AppUser(id: $id, firstName: $firstName, lastName: $lastName, fullName: $fullName, email: $email, phoneNumber: $phoneNumber, userType: $userType, status: $status, isEmailVerified: $isEmailVerified, isPhoneNumberVerified: $isPhoneNumberVerified, isTwoFactorEnabled: $isTwoFactorEnabled, profileImagePath: $profileImagePath, profileImageTimestamp: $profileImageTimestamp, ciamUserId: $ciamUserId, interests: $interests, chatExperience: $chatExperience, createdAt: $createdAt, updatedAt: $updatedAt, fan: $fan, influencer: $influencer, imageAssets: $imageAssets)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppUserImpl &&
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
            const DeepCollectionEquality().equals(other.fan, fan) &&
            const DeepCollectionEquality()
                .equals(other.influencer, influencer) &&
            const DeepCollectionEquality()
                .equals(other.imageAssets, imageAssets));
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
        const DeepCollectionEquality().hash(fan),
        const DeepCollectionEquality().hash(influencer),
        const DeepCollectionEquality().hash(imageAssets)
      ]);

  /// Create a copy of AppUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppUserImplCopyWith<_$AppUserImpl> get copyWith =>
      __$$AppUserImplCopyWithImpl<_$AppUserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppUserImplToJson(
      this,
    );
  }
}

abstract class _AppUser implements AppUser {
  const factory _AppUser(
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
      final List<Interest>? interests,
      final String? chatExperience,
      final DateTime? createdAt,
      final DateTime? updatedAt,
      final dynamic fan,
      final dynamic influencer,
      final dynamic imageAssets}) = _$AppUserImpl;

  factory _AppUser.fromJson(Map<String, dynamic> json) = _$AppUserImpl.fromJson;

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
  List<Interest>? get interests;
  @override
  String? get chatExperience;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  dynamic get fan;
  @override
  dynamic get influencer;
  @override
  dynamic get imageAssets;

  /// Create a copy of AppUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppUserImplCopyWith<_$AppUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Interest _$InterestFromJson(Map<String, dynamic> json) {
  return _Interest.fromJson(json);
}

/// @nodoc
mixin _$Interest {
  String? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get cmsCategoryId => throw _privateConstructorUsedError;
  String? get base64Icon => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  bool? get active => throw _privateConstructorUsedError;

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
      {String? id,
      String? name,
      String? displayName,
      String? description,
      String? cmsCategoryId,
      String? base64Icon,
      String? icon,
      bool? active});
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
    Object? id = freezed,
    Object? name = freezed,
    Object? displayName = freezed,
    Object? description = freezed,
    Object? cmsCategoryId = freezed,
    Object? base64Icon = freezed,
    Object? icon = freezed,
    Object? active = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      cmsCategoryId: freezed == cmsCategoryId
          ? _value.cmsCategoryId
          : cmsCategoryId // ignore: cast_nullable_to_non_nullable
              as String?,
      base64Icon: freezed == base64Icon
          ? _value.base64Icon
          : base64Icon // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      active: freezed == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool?,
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
      {String? id,
      String? name,
      String? displayName,
      String? description,
      String? cmsCategoryId,
      String? base64Icon,
      String? icon,
      bool? active});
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
    Object? id = freezed,
    Object? name = freezed,
    Object? displayName = freezed,
    Object? description = freezed,
    Object? cmsCategoryId = freezed,
    Object? base64Icon = freezed,
    Object? icon = freezed,
    Object? active = freezed,
  }) {
    return _then(_$InterestImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      cmsCategoryId: freezed == cmsCategoryId
          ? _value.cmsCategoryId
          : cmsCategoryId // ignore: cast_nullable_to_non_nullable
              as String?,
      base64Icon: freezed == base64Icon
          ? _value.base64Icon
          : base64Icon // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      active: freezed == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InterestImpl implements _Interest {
  const _$InterestImpl(
      {this.id,
      this.name,
      this.displayName,
      this.description,
      this.cmsCategoryId,
      this.base64Icon,
      this.icon,
      this.active});

  factory _$InterestImpl.fromJson(Map<String, dynamic> json) =>
      _$$InterestImplFromJson(json);

  @override
  final String? id;
  @override
  final String? name;
  @override
  final String? displayName;
  @override
  final String? description;
  @override
  final String? cmsCategoryId;
  @override
  final String? base64Icon;
  @override
  final String? icon;
  @override
  final bool? active;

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
      {final String? id,
      final String? name,
      final String? displayName,
      final String? description,
      final String? cmsCategoryId,
      final String? base64Icon,
      final String? icon,
      final bool? active}) = _$InterestImpl;

  factory _Interest.fromJson(Map<String, dynamic> json) =
      _$InterestImpl.fromJson;

  @override
  String? get id;
  @override
  String? get name;
  @override
  String? get displayName;
  @override
  String? get description;
  @override
  String? get cmsCategoryId;
  @override
  String? get base64Icon;
  @override
  String? get icon;
  @override
  bool? get active;

  /// Create a copy of Interest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InterestImplCopyWith<_$InterestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SocialMediaLink _$SocialMediaLinkFromJson(Map<String, dynamic> json) {
  return _SocialMediaLink.fromJson(json);
}

/// @nodoc
mixin _$SocialMediaLink {
  String? get id => throw _privateConstructorUsedError;
  String? get influencerId => throw _privateConstructorUsedError;
  String? get platform => throw _privateConstructorUsedError;
  String? get linkOrHandler => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this SocialMediaLink to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SocialMediaLink
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SocialMediaLinkCopyWith<SocialMediaLink> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SocialMediaLinkCopyWith<$Res> {
  factory $SocialMediaLinkCopyWith(
          SocialMediaLink value, $Res Function(SocialMediaLink) then) =
      _$SocialMediaLinkCopyWithImpl<$Res, SocialMediaLink>;
  @useResult
  $Res call(
      {String? id,
      String? influencerId,
      String? platform,
      String? linkOrHandler,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$SocialMediaLinkCopyWithImpl<$Res, $Val extends SocialMediaLink>
    implements $SocialMediaLinkCopyWith<$Res> {
  _$SocialMediaLinkCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SocialMediaLink
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? influencerId = freezed,
    Object? platform = freezed,
    Object? linkOrHandler = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      influencerId: freezed == influencerId
          ? _value.influencerId
          : influencerId // ignore: cast_nullable_to_non_nullable
              as String?,
      platform: freezed == platform
          ? _value.platform
          : platform // ignore: cast_nullable_to_non_nullable
              as String?,
      linkOrHandler: freezed == linkOrHandler
          ? _value.linkOrHandler
          : linkOrHandler // ignore: cast_nullable_to_non_nullable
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
abstract class _$$SocialMediaLinkImplCopyWith<$Res>
    implements $SocialMediaLinkCopyWith<$Res> {
  factory _$$SocialMediaLinkImplCopyWith(_$SocialMediaLinkImpl value,
          $Res Function(_$SocialMediaLinkImpl) then) =
      __$$SocialMediaLinkImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? influencerId,
      String? platform,
      String? linkOrHandler,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$SocialMediaLinkImplCopyWithImpl<$Res>
    extends _$SocialMediaLinkCopyWithImpl<$Res, _$SocialMediaLinkImpl>
    implements _$$SocialMediaLinkImplCopyWith<$Res> {
  __$$SocialMediaLinkImplCopyWithImpl(
      _$SocialMediaLinkImpl _value, $Res Function(_$SocialMediaLinkImpl) _then)
      : super(_value, _then);

  /// Create a copy of SocialMediaLink
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? influencerId = freezed,
    Object? platform = freezed,
    Object? linkOrHandler = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$SocialMediaLinkImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      influencerId: freezed == influencerId
          ? _value.influencerId
          : influencerId // ignore: cast_nullable_to_non_nullable
              as String?,
      platform: freezed == platform
          ? _value.platform
          : platform // ignore: cast_nullable_to_non_nullable
              as String?,
      linkOrHandler: freezed == linkOrHandler
          ? _value.linkOrHandler
          : linkOrHandler // ignore: cast_nullable_to_non_nullable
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
class _$SocialMediaLinkImpl implements _SocialMediaLink {
  const _$SocialMediaLinkImpl(
      {this.id,
      this.influencerId,
      this.platform,
      this.linkOrHandler,
      this.createdAt,
      this.updatedAt});

  factory _$SocialMediaLinkImpl.fromJson(Map<String, dynamic> json) =>
      _$$SocialMediaLinkImplFromJson(json);

  @override
  final String? id;
  @override
  final String? influencerId;
  @override
  final String? platform;
  @override
  final String? linkOrHandler;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'SocialMediaLink(id: $id, influencerId: $influencerId, platform: $platform, linkOrHandler: $linkOrHandler, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SocialMediaLinkImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.influencerId, influencerId) ||
                other.influencerId == influencerId) &&
            (identical(other.platform, platform) ||
                other.platform == platform) &&
            (identical(other.linkOrHandler, linkOrHandler) ||
                other.linkOrHandler == linkOrHandler) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, influencerId, platform,
      linkOrHandler, createdAt, updatedAt);

  /// Create a copy of SocialMediaLink
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SocialMediaLinkImplCopyWith<_$SocialMediaLinkImpl> get copyWith =>
      __$$SocialMediaLinkImplCopyWithImpl<_$SocialMediaLinkImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SocialMediaLinkImplToJson(
      this,
    );
  }
}

abstract class _SocialMediaLink implements SocialMediaLink {
  const factory _SocialMediaLink(
      {final String? id,
      final String? influencerId,
      final String? platform,
      final String? linkOrHandler,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$SocialMediaLinkImpl;

  factory _SocialMediaLink.fromJson(Map<String, dynamic> json) =
      _$SocialMediaLinkImpl.fromJson;

  @override
  String? get id;
  @override
  String? get influencerId;
  @override
  String? get platform;
  @override
  String? get linkOrHandler;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of SocialMediaLink
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SocialMediaLinkImplCopyWith<_$SocialMediaLinkImpl> get copyWith =>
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
  List<ImageVariant>? get variants => throw _privateConstructorUsedError;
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
      List<ImageVariant>? variants,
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
    Object? variants = freezed,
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
      variants: freezed == variants
          ? _value.variants
          : variants // ignore: cast_nullable_to_non_nullable
              as List<ImageVariant>?,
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
      List<ImageVariant>? variants,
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
    Object? variants = freezed,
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
      variants: freezed == variants
          ? _value._variants
          : variants // ignore: cast_nullable_to_non_nullable
              as List<ImageVariant>?,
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
      final List<ImageVariant>? variants,
      this.uploadedAt,
      this.updatedAt})
      : _variants = variants;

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
  final List<ImageVariant>? _variants;
  @override
  List<ImageVariant>? get variants {
    final value = _variants;
    if (value == null) return null;
    if (_variants is EqualUnmodifiableListView) return _variants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final DateTime? uploadedAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ImageAsset(id: $id, userId: $userId, imageUrl: $imageUrl, imageType: $imageType, alt: $alt, originalFilename: $originalFilename, contentType: $contentType, variants: $variants, uploadedAt: $uploadedAt, updatedAt: $updatedAt)';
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
            const DeepCollectionEquality().equals(other._variants, _variants) &&
            (identical(other.uploadedAt, uploadedAt) ||
                other.uploadedAt == uploadedAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      imageUrl,
      imageType,
      alt,
      originalFilename,
      contentType,
      const DeepCollectionEquality().hash(_variants),
      uploadedAt,
      updatedAt);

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
      final List<ImageVariant>? variants,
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
  List<ImageVariant>? get variants;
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

ImageVariant _$ImageVariantFromJson(Map<String, dynamic> json) {
  return _ImageVariant.fromJson(json);
}

/// @nodoc
mixin _$ImageVariant {
  String? get assetId => throw _privateConstructorUsedError;
  String? get label => throw _privateConstructorUsedError;
  String? get format => throw _privateConstructorUsedError;
  int? get width => throw _privateConstructorUsedError;
  int? get height => throw _privateConstructorUsedError;
  int? get quality => throw _privateConstructorUsedError;
  int? get size => throw _privateConstructorUsedError;
  String? get blobPath => throw _privateConstructorUsedError;

  /// Serializes this ImageVariant to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImageVariant
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImageVariantCopyWith<ImageVariant> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImageVariantCopyWith<$Res> {
  factory $ImageVariantCopyWith(
          ImageVariant value, $Res Function(ImageVariant) then) =
      _$ImageVariantCopyWithImpl<$Res, ImageVariant>;
  @useResult
  $Res call(
      {String? assetId,
      String? label,
      String? format,
      int? width,
      int? height,
      int? quality,
      int? size,
      String? blobPath});
}

/// @nodoc
class _$ImageVariantCopyWithImpl<$Res, $Val extends ImageVariant>
    implements $ImageVariantCopyWith<$Res> {
  _$ImageVariantCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImageVariant
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assetId = freezed,
    Object? label = freezed,
    Object? format = freezed,
    Object? width = freezed,
    Object? height = freezed,
    Object? quality = freezed,
    Object? size = freezed,
    Object? blobPath = freezed,
  }) {
    return _then(_value.copyWith(
      assetId: freezed == assetId
          ? _value.assetId
          : assetId // ignore: cast_nullable_to_non_nullable
              as String?,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
      format: freezed == format
          ? _value.format
          : format // ignore: cast_nullable_to_non_nullable
              as String?,
      width: freezed == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int?,
      height: freezed == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int?,
      quality: freezed == quality
          ? _value.quality
          : quality // ignore: cast_nullable_to_non_nullable
              as int?,
      size: freezed == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as int?,
      blobPath: freezed == blobPath
          ? _value.blobPath
          : blobPath // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ImageVariantImplCopyWith<$Res>
    implements $ImageVariantCopyWith<$Res> {
  factory _$$ImageVariantImplCopyWith(
          _$ImageVariantImpl value, $Res Function(_$ImageVariantImpl) then) =
      __$$ImageVariantImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? assetId,
      String? label,
      String? format,
      int? width,
      int? height,
      int? quality,
      int? size,
      String? blobPath});
}

/// @nodoc
class __$$ImageVariantImplCopyWithImpl<$Res>
    extends _$ImageVariantCopyWithImpl<$Res, _$ImageVariantImpl>
    implements _$$ImageVariantImplCopyWith<$Res> {
  __$$ImageVariantImplCopyWithImpl(
      _$ImageVariantImpl _value, $Res Function(_$ImageVariantImpl) _then)
      : super(_value, _then);

  /// Create a copy of ImageVariant
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assetId = freezed,
    Object? label = freezed,
    Object? format = freezed,
    Object? width = freezed,
    Object? height = freezed,
    Object? quality = freezed,
    Object? size = freezed,
    Object? blobPath = freezed,
  }) {
    return _then(_$ImageVariantImpl(
      assetId: freezed == assetId
          ? _value.assetId
          : assetId // ignore: cast_nullable_to_non_nullable
              as String?,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
      format: freezed == format
          ? _value.format
          : format // ignore: cast_nullable_to_non_nullable
              as String?,
      width: freezed == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int?,
      height: freezed == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int?,
      quality: freezed == quality
          ? _value.quality
          : quality // ignore: cast_nullable_to_non_nullable
              as int?,
      size: freezed == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as int?,
      blobPath: freezed == blobPath
          ? _value.blobPath
          : blobPath // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ImageVariantImpl implements _ImageVariant {
  const _$ImageVariantImpl(
      {this.assetId,
      this.label,
      this.format,
      this.width,
      this.height,
      this.quality,
      this.size,
      this.blobPath});

  factory _$ImageVariantImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImageVariantImplFromJson(json);

  @override
  final String? assetId;
  @override
  final String? label;
  @override
  final String? format;
  @override
  final int? width;
  @override
  final int? height;
  @override
  final int? quality;
  @override
  final int? size;
  @override
  final String? blobPath;

  @override
  String toString() {
    return 'ImageVariant(assetId: $assetId, label: $label, format: $format, width: $width, height: $height, quality: $quality, size: $size, blobPath: $blobPath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImageVariantImpl &&
            (identical(other.assetId, assetId) || other.assetId == assetId) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.quality, quality) || other.quality == quality) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.blobPath, blobPath) ||
                other.blobPath == blobPath));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, assetId, label, format, width,
      height, quality, size, blobPath);

  /// Create a copy of ImageVariant
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImageVariantImplCopyWith<_$ImageVariantImpl> get copyWith =>
      __$$ImageVariantImplCopyWithImpl<_$ImageVariantImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ImageVariantImplToJson(
      this,
    );
  }
}

abstract class _ImageVariant implements ImageVariant {
  const factory _ImageVariant(
      {final String? assetId,
      final String? label,
      final String? format,
      final int? width,
      final int? height,
      final int? quality,
      final int? size,
      final String? blobPath}) = _$ImageVariantImpl;

  factory _ImageVariant.fromJson(Map<String, dynamic> json) =
      _$ImageVariantImpl.fromJson;

  @override
  String? get assetId;
  @override
  String? get label;
  @override
  String? get format;
  @override
  int? get width;
  @override
  int? get height;
  @override
  int? get quality;
  @override
  int? get size;
  @override
  String? get blobPath;

  /// Create a copy of ImageVariant
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImageVariantImplCopyWith<_$ImageVariantImpl> get copyWith =>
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
