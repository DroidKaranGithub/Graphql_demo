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

GetInfluencersAllListResponse _$GetInfluencersAllListResponseFromJson(
    Map<String, dynamic> json) {
  return _GetInfluencersAllListResponse.fromJson(json);
}

/// @nodoc
mixin _$GetInfluencersAllListResponse {
  GetInfluencersData? get data => throw _privateConstructorUsedError;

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
  $Res call({GetInfluencersData? data});

  $GetInfluencersDataCopyWith<$Res>? get data;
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
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as GetInfluencersData?,
    ) as $Val);
  }

  /// Create a copy of GetInfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GetInfluencersDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $GetInfluencersDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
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
  $Res call({GetInfluencersData? data});

  @override
  $GetInfluencersDataCopyWith<$Res>? get data;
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
    Object? data = freezed,
  }) {
    return _then(_$GetInfluencersAllListResponseImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as GetInfluencersData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetInfluencersAllListResponseImpl
    implements _GetInfluencersAllListResponse {
  const _$GetInfluencersAllListResponseImpl({this.data});

  factory _$GetInfluencersAllListResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetInfluencersAllListResponseImplFromJson(json);

  @override
  final GetInfluencersData? data;

  @override
  String toString() {
    return 'GetInfluencersAllListResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetInfluencersAllListResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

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
      {final GetInfluencersData? data}) = _$GetInfluencersAllListResponseImpl;

  factory _GetInfluencersAllListResponse.fromJson(Map<String, dynamic> json) =
      _$GetInfluencersAllListResponseImpl.fromJson;

  @override
  GetInfluencersData? get data;

  /// Create a copy of GetInfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetInfluencersAllListResponseImplCopyWith<
          _$GetInfluencersAllListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

GetInfluencersData _$GetInfluencersDataFromJson(Map<String, dynamic> json) {
  return _GetInfluencersData.fromJson(json);
}

/// @nodoc
mixin _$GetInfluencersData {
  @JsonKey(name: 'getInfluencers')
  List<Influencer>? get getInfluencers => throw _privateConstructorUsedError;

  /// Serializes this GetInfluencersData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetInfluencersData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetInfluencersDataCopyWith<GetInfluencersData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetInfluencersDataCopyWith<$Res> {
  factory $GetInfluencersDataCopyWith(
          GetInfluencersData value, $Res Function(GetInfluencersData) then) =
      _$GetInfluencersDataCopyWithImpl<$Res, GetInfluencersData>;
  @useResult
  $Res call(
      {@JsonKey(name: 'getInfluencers') List<Influencer>? getInfluencers});
}

/// @nodoc
class _$GetInfluencersDataCopyWithImpl<$Res, $Val extends GetInfluencersData>
    implements $GetInfluencersDataCopyWith<$Res> {
  _$GetInfluencersDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetInfluencersData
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
abstract class _$$GetInfluencersDataImplCopyWith<$Res>
    implements $GetInfluencersDataCopyWith<$Res> {
  factory _$$GetInfluencersDataImplCopyWith(_$GetInfluencersDataImpl value,
          $Res Function(_$GetInfluencersDataImpl) then) =
      __$$GetInfluencersDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'getInfluencers') List<Influencer>? getInfluencers});
}

/// @nodoc
class __$$GetInfluencersDataImplCopyWithImpl<$Res>
    extends _$GetInfluencersDataCopyWithImpl<$Res, _$GetInfluencersDataImpl>
    implements _$$GetInfluencersDataImplCopyWith<$Res> {
  __$$GetInfluencersDataImplCopyWithImpl(_$GetInfluencersDataImpl _value,
      $Res Function(_$GetInfluencersDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetInfluencersData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getInfluencers = freezed,
  }) {
    return _then(_$GetInfluencersDataImpl(
      getInfluencers: freezed == getInfluencers
          ? _value._getInfluencers
          : getInfluencers // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetInfluencersDataImpl implements _GetInfluencersData {
  const _$GetInfluencersDataImpl(
      {@JsonKey(name: 'getInfluencers') final List<Influencer>? getInfluencers})
      : _getInfluencers = getInfluencers;

  factory _$GetInfluencersDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetInfluencersDataImplFromJson(json);

  final List<Influencer>? _getInfluencers;
  @override
  @JsonKey(name: 'getInfluencers')
  List<Influencer>? get getInfluencers {
    final value = _getInfluencers;
    if (value == null) return null;
    if (_getInfluencers is EqualUnmodifiableListView) return _getInfluencers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'GetInfluencersData(getInfluencers: $getInfluencers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetInfluencersDataImpl &&
            const DeepCollectionEquality()
                .equals(other._getInfluencers, _getInfluencers));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_getInfluencers));

  /// Create a copy of GetInfluencersData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetInfluencersDataImplCopyWith<_$GetInfluencersDataImpl> get copyWith =>
      __$$GetInfluencersDataImplCopyWithImpl<_$GetInfluencersDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetInfluencersDataImplToJson(
      this,
    );
  }
}

abstract class _GetInfluencersData implements GetInfluencersData {
  const factory _GetInfluencersData(
      {@JsonKey(name: 'getInfluencers')
      final List<Influencer>? getInfluencers}) = _$GetInfluencersDataImpl;

  factory _GetInfluencersData.fromJson(Map<String, dynamic> json) =
      _$GetInfluencersDataImpl.fromJson;

  @override
  @JsonKey(name: 'getInfluencers')
  List<Influencer>? get getInfluencers;

  /// Create a copy of GetInfluencersData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetInfluencersDataImplCopyWith<_$GetInfluencersDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Influencer _$InfluencerFromJson(Map<String, dynamic> json) {
  return _Influencer.fromJson(json);
}

/// @nodoc
mixin _$Influencer {
  String? get id => throw _privateConstructorUsedError;
  String? get displayImage => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get profilePicture => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  bool? get is_liked => throw _privateConstructorUsedError;
  bool? get isVerified => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get video => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  String? get agencyId => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  List<SocialMediaLink>? get socialMediaLinks =>
      throw _privateConstructorUsedError;
  dynamic get agency => throw _privateConstructorUsedError;
  dynamic get categories => throw _privateConstructorUsedError;
  InfluencerUser? get user => throw _privateConstructorUsedError;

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
      String? displayImage,
      String? displayName,
      String? firstName,
      String? lastName,
      String? profilePicture,
      String? phoneNumber,
      bool? is_liked,
      bool? isVerified,
      String? image,
      String? username,
      String? video,
      String? bio,
      String? agencyId,
      String? status,
      String? createdAt,
      String? updatedAt,
      String? userId,
      List<SocialMediaLink>? socialMediaLinks,
      dynamic agency,
      dynamic categories,
      InfluencerUser? user});

  $InfluencerUserCopyWith<$Res>? get user;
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
    Object? displayImage = freezed,
    Object? displayName = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? profilePicture = freezed,
    Object? phoneNumber = freezed,
    Object? is_liked = freezed,
    Object? isVerified = freezed,
    Object? image = freezed,
    Object? username = freezed,
    Object? video = freezed,
    Object? bio = freezed,
    Object? agencyId = freezed,
    Object? status = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? userId = freezed,
    Object? socialMediaLinks = freezed,
    Object? agency = freezed,
    Object? categories = freezed,
    Object? user = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      displayImage: freezed == displayImage
          ? _value.displayImage
          : displayImage // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      profilePicture: freezed == profilePicture
          ? _value.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      is_liked: freezed == is_liked
          ? _value.is_liked
          : is_liked // ignore: cast_nullable_to_non_nullable
              as bool?,
      isVerified: freezed == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      image: freezed == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      video: freezed == video
          ? _value.video
          : video // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      agencyId: freezed == agencyId
          ? _value.agencyId
          : agencyId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      socialMediaLinks: freezed == socialMediaLinks
          ? _value.socialMediaLinks
          : socialMediaLinks // ignore: cast_nullable_to_non_nullable
              as List<SocialMediaLink>?,
      agency: freezed == agency
          ? _value.agency
          : agency // ignore: cast_nullable_to_non_nullable
              as dynamic,
      categories: freezed == categories
          ? _value.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as dynamic,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as InfluencerUser?,
    ) as $Val);
  }

  /// Create a copy of Influencer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InfluencerUserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $InfluencerUserCopyWith<$Res>(_value.user!, (value) {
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
      String? displayImage,
      String? displayName,
      String? firstName,
      String? lastName,
      String? profilePicture,
      String? phoneNumber,
      bool? is_liked,
      bool? isVerified,
      String? image,
      String? username,
      String? video,
      String? bio,
      String? agencyId,
      String? status,
      String? createdAt,
      String? updatedAt,
      String? userId,
      List<SocialMediaLink>? socialMediaLinks,
      dynamic agency,
      dynamic categories,
      InfluencerUser? user});

  @override
  $InfluencerUserCopyWith<$Res>? get user;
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
    Object? displayImage = freezed,
    Object? displayName = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? profilePicture = freezed,
    Object? phoneNumber = freezed,
    Object? is_liked = freezed,
    Object? isVerified = freezed,
    Object? image = freezed,
    Object? username = freezed,
    Object? video = freezed,
    Object? bio = freezed,
    Object? agencyId = freezed,
    Object? status = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? userId = freezed,
    Object? socialMediaLinks = freezed,
    Object? agency = freezed,
    Object? categories = freezed,
    Object? user = freezed,
  }) {
    return _then(_$InfluencerImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      displayImage: freezed == displayImage
          ? _value.displayImage
          : displayImage // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      profilePicture: freezed == profilePicture
          ? _value.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      is_liked: freezed == is_liked
          ? _value.is_liked
          : is_liked // ignore: cast_nullable_to_non_nullable
              as bool?,
      isVerified: freezed == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      image: freezed == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      video: freezed == video
          ? _value.video
          : video // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      agencyId: freezed == agencyId
          ? _value.agencyId
          : agencyId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      socialMediaLinks: freezed == socialMediaLinks
          ? _value._socialMediaLinks
          : socialMediaLinks // ignore: cast_nullable_to_non_nullable
              as List<SocialMediaLink>?,
      agency: freezed == agency
          ? _value.agency
          : agency // ignore: cast_nullable_to_non_nullable
              as dynamic,
      categories: freezed == categories
          ? _value.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as dynamic,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as InfluencerUser?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InfluencerImpl implements _Influencer {
  const _$InfluencerImpl(
      {this.id,
      this.displayImage,
      this.displayName,
      this.firstName,
      this.lastName,
      this.profilePicture,
      this.phoneNumber,
      this.is_liked,
      this.isVerified,
      this.image,
      this.username,
      this.video,
      this.bio,
      this.agencyId,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.userId,
      final List<SocialMediaLink>? socialMediaLinks,
      this.agency,
      this.categories,
      this.user})
      : _socialMediaLinks = socialMediaLinks;

  factory _$InfluencerImpl.fromJson(Map<String, dynamic> json) =>
      _$$InfluencerImplFromJson(json);

  @override
  final String? id;
  @override
  final String? displayImage;
  @override
  final String? displayName;
  @override
  final String? firstName;
  @override
  final String? lastName;
  @override
  final String? profilePicture;
  @override
  final String? phoneNumber;
  @override
  final bool? is_liked;
  @override
  final bool? isVerified;
  @override
  final String? image;
  @override
  final String? username;
  @override
  final String? video;
  @override
  final String? bio;
  @override
  final String? agencyId;
  @override
  final String? status;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;
  @override
  final String? userId;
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

  @override
  final dynamic agency;
  @override
  final dynamic categories;
  @override
  final InfluencerUser? user;

  @override
  String toString() {
    return 'Influencer(id: $id, displayImage: $displayImage, displayName: $displayName, firstName: $firstName, lastName: $lastName, profilePicture: $profilePicture, phoneNumber: $phoneNumber, is_liked: $is_liked, isVerified: $isVerified, image: $image, username: $username, video: $video, bio: $bio, agencyId: $agencyId, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, userId: $userId, socialMediaLinks: $socialMediaLinks, agency: $agency, categories: $categories, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InfluencerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.displayImage, displayImage) ||
                other.displayImage == displayImage) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.profilePicture, profilePicture) ||
                other.profilePicture == profilePicture) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.is_liked, is_liked) ||
                other.is_liked == is_liked) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.video, video) || other.video == video) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.agencyId, agencyId) ||
                other.agencyId == agencyId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            const DeepCollectionEquality()
                .equals(other._socialMediaLinks, _socialMediaLinks) &&
            const DeepCollectionEquality().equals(other.agency, agency) &&
            const DeepCollectionEquality()
                .equals(other.categories, categories) &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        displayImage,
        displayName,
        firstName,
        lastName,
        profilePicture,
        phoneNumber,
        is_liked,
        isVerified,
        image,
        username,
        video,
        bio,
        agencyId,
        status,
        createdAt,
        updatedAt,
        userId,
        const DeepCollectionEquality().hash(_socialMediaLinks),
        const DeepCollectionEquality().hash(agency),
        const DeepCollectionEquality().hash(categories),
        user
      ]);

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
      final String? displayImage,
      final String? displayName,
      final String? firstName,
      final String? lastName,
      final String? profilePicture,
      final String? phoneNumber,
      final bool? is_liked,
      final bool? isVerified,
      final String? image,
      final String? username,
      final String? video,
      final String? bio,
      final String? agencyId,
      final String? status,
      final String? createdAt,
      final String? updatedAt,
      final String? userId,
      final List<SocialMediaLink>? socialMediaLinks,
      final dynamic agency,
      final dynamic categories,
      final InfluencerUser? user}) = _$InfluencerImpl;

  factory _Influencer.fromJson(Map<String, dynamic> json) =
      _$InfluencerImpl.fromJson;

  @override
  String? get id;
  @override
  String? get displayImage;
  @override
  String? get displayName;
  @override
  String? get firstName;
  @override
  String? get lastName;
  @override
  String? get profilePicture;
  @override
  String? get phoneNumber;
  @override
  bool? get is_liked;
  @override
  bool? get isVerified;
  @override
  String? get image;
  @override
  String? get username;
  @override
  String? get video;
  @override
  String? get bio;
  @override
  String? get agencyId;
  @override
  String? get status;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;
  @override
  String? get userId;
  @override
  List<SocialMediaLink>? get socialMediaLinks;
  @override
  dynamic get agency;
  @override
  dynamic get categories;
  @override
  InfluencerUser? get user;

  /// Create a copy of Influencer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InfluencerImplCopyWith<_$InfluencerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SocialMediaLink _$SocialMediaLinkFromJson(Map<String, dynamic> json) {
  return _SocialMediaLink.fromJson(json);
}

/// @nodoc
mixin _$SocialMediaLink {
  String? get id => throw _privateConstructorUsedError;
  String? get influencerId => throw _privateConstructorUsedError;
  String? get linkOrHandler => throw _privateConstructorUsedError;
  String? get platform => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;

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
      String? linkOrHandler,
      String? platform,
      String? createdAt,
      String? updatedAt});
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
    Object? linkOrHandler = freezed,
    Object? platform = freezed,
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
      linkOrHandler: freezed == linkOrHandler
          ? _value.linkOrHandler
          : linkOrHandler // ignore: cast_nullable_to_non_nullable
              as String?,
      platform: freezed == platform
          ? _value.platform
          : platform // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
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
      String? linkOrHandler,
      String? platform,
      String? createdAt,
      String? updatedAt});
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
    Object? linkOrHandler = freezed,
    Object? platform = freezed,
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
      linkOrHandler: freezed == linkOrHandler
          ? _value.linkOrHandler
          : linkOrHandler // ignore: cast_nullable_to_non_nullable
              as String?,
      platform: freezed == platform
          ? _value.platform
          : platform // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SocialMediaLinkImpl implements _SocialMediaLink {
  const _$SocialMediaLinkImpl(
      {this.id,
      this.influencerId,
      this.linkOrHandler,
      this.platform,
      this.createdAt,
      this.updatedAt});

  factory _$SocialMediaLinkImpl.fromJson(Map<String, dynamic> json) =>
      _$$SocialMediaLinkImplFromJson(json);

  @override
  final String? id;
  @override
  final String? influencerId;
  @override
  final String? linkOrHandler;
  @override
  final String? platform;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;

  @override
  String toString() {
    return 'SocialMediaLink(id: $id, influencerId: $influencerId, linkOrHandler: $linkOrHandler, platform: $platform, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SocialMediaLinkImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.influencerId, influencerId) ||
                other.influencerId == influencerId) &&
            (identical(other.linkOrHandler, linkOrHandler) ||
                other.linkOrHandler == linkOrHandler) &&
            (identical(other.platform, platform) ||
                other.platform == platform) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, influencerId, linkOrHandler,
      platform, createdAt, updatedAt);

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
      final String? linkOrHandler,
      final String? platform,
      final String? createdAt,
      final String? updatedAt}) = _$SocialMediaLinkImpl;

  factory _SocialMediaLink.fromJson(Map<String, dynamic> json) =
      _$SocialMediaLinkImpl.fromJson;

  @override
  String? get id;
  @override
  String? get influencerId;
  @override
  String? get linkOrHandler;
  @override
  String? get platform;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;

  /// Create a copy of SocialMediaLink
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SocialMediaLinkImplCopyWith<_$SocialMediaLinkImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

InfluencerUser _$InfluencerUserFromJson(Map<String, dynamic> json) {
  return _InfluencerUser.fromJson(json);
}

/// @nodoc
mixin _$InfluencerUser {
  String? get id => throw _privateConstructorUsedError;
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get fullName => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get userType => throw _privateConstructorUsedError;
  String? get profileImagePath => throw _privateConstructorUsedError;
  String? get profileImageTimestamp => throw _privateConstructorUsedError;
  bool? get isTwoFactorEnabled => throw _privateConstructorUsedError;
  bool? get isPhoneNumberVerified => throw _privateConstructorUsedError;
  bool? get isEmailVerified => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;
  String? get ciamUserId => throw _privateConstructorUsedError;

  /// Serializes this InfluencerUser to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InfluencerUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InfluencerUserCopyWith<InfluencerUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InfluencerUserCopyWith<$Res> {
  factory $InfluencerUserCopyWith(
          InfluencerUser value, $Res Function(InfluencerUser) then) =
      _$InfluencerUserCopyWithImpl<$Res, InfluencerUser>;
  @useResult
  $Res call(
      {String? id,
      String? firstName,
      String? lastName,
      String? fullName,
      String? email,
      String? phoneNumber,
      String? userType,
      String? profileImagePath,
      String? profileImageTimestamp,
      bool? isTwoFactorEnabled,
      bool? isPhoneNumberVerified,
      bool? isEmailVerified,
      String? status,
      String? createdAt,
      String? updatedAt,
      String? ciamUserId});
}

/// @nodoc
class _$InfluencerUserCopyWithImpl<$Res, $Val extends InfluencerUser>
    implements $InfluencerUserCopyWith<$Res> {
  _$InfluencerUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InfluencerUser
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
    Object? profileImagePath = freezed,
    Object? profileImageTimestamp = freezed,
    Object? isTwoFactorEnabled = freezed,
    Object? isPhoneNumberVerified = freezed,
    Object? isEmailVerified = freezed,
    Object? status = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? ciamUserId = freezed,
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
      profileImagePath: freezed == profileImagePath
          ? _value.profileImagePath
          : profileImagePath // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImageTimestamp: freezed == profileImageTimestamp
          ? _value.profileImageTimestamp
          : profileImageTimestamp // ignore: cast_nullable_to_non_nullable
              as String?,
      isTwoFactorEnabled: freezed == isTwoFactorEnabled
          ? _value.isTwoFactorEnabled
          : isTwoFactorEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      isPhoneNumberVerified: freezed == isPhoneNumberVerified
          ? _value.isPhoneNumberVerified
          : isPhoneNumberVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      isEmailVerified: freezed == isEmailVerified
          ? _value.isEmailVerified
          : isEmailVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      ciamUserId: freezed == ciamUserId
          ? _value.ciamUserId
          : ciamUserId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InfluencerUserImplCopyWith<$Res>
    implements $InfluencerUserCopyWith<$Res> {
  factory _$$InfluencerUserImplCopyWith(_$InfluencerUserImpl value,
          $Res Function(_$InfluencerUserImpl) then) =
      __$$InfluencerUserImplCopyWithImpl<$Res>;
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
      String? profileImagePath,
      String? profileImageTimestamp,
      bool? isTwoFactorEnabled,
      bool? isPhoneNumberVerified,
      bool? isEmailVerified,
      String? status,
      String? createdAt,
      String? updatedAt,
      String? ciamUserId});
}

/// @nodoc
class __$$InfluencerUserImplCopyWithImpl<$Res>
    extends _$InfluencerUserCopyWithImpl<$Res, _$InfluencerUserImpl>
    implements _$$InfluencerUserImplCopyWith<$Res> {
  __$$InfluencerUserImplCopyWithImpl(
      _$InfluencerUserImpl _value, $Res Function(_$InfluencerUserImpl) _then)
      : super(_value, _then);

  /// Create a copy of InfluencerUser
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
    Object? profileImagePath = freezed,
    Object? profileImageTimestamp = freezed,
    Object? isTwoFactorEnabled = freezed,
    Object? isPhoneNumberVerified = freezed,
    Object? isEmailVerified = freezed,
    Object? status = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? ciamUserId = freezed,
  }) {
    return _then(_$InfluencerUserImpl(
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
      profileImagePath: freezed == profileImagePath
          ? _value.profileImagePath
          : profileImagePath // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImageTimestamp: freezed == profileImageTimestamp
          ? _value.profileImageTimestamp
          : profileImageTimestamp // ignore: cast_nullable_to_non_nullable
              as String?,
      isTwoFactorEnabled: freezed == isTwoFactorEnabled
          ? _value.isTwoFactorEnabled
          : isTwoFactorEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      isPhoneNumberVerified: freezed == isPhoneNumberVerified
          ? _value.isPhoneNumberVerified
          : isPhoneNumberVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      isEmailVerified: freezed == isEmailVerified
          ? _value.isEmailVerified
          : isEmailVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      ciamUserId: freezed == ciamUserId
          ? _value.ciamUserId
          : ciamUserId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InfluencerUserImpl implements _InfluencerUser {
  const _$InfluencerUserImpl(
      {this.id,
      this.firstName,
      this.lastName,
      this.fullName,
      this.email,
      this.phoneNumber,
      this.userType,
      this.profileImagePath,
      this.profileImageTimestamp,
      this.isTwoFactorEnabled,
      this.isPhoneNumberVerified,
      this.isEmailVerified,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.ciamUserId});

  factory _$InfluencerUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$InfluencerUserImplFromJson(json);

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
  final String? profileImagePath;
  @override
  final String? profileImageTimestamp;
  @override
  final bool? isTwoFactorEnabled;
  @override
  final bool? isPhoneNumberVerified;
  @override
  final bool? isEmailVerified;
  @override
  final String? status;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;
  @override
  final String? ciamUserId;

  @override
  String toString() {
    return 'InfluencerUser(id: $id, firstName: $firstName, lastName: $lastName, fullName: $fullName, email: $email, phoneNumber: $phoneNumber, userType: $userType, profileImagePath: $profileImagePath, profileImageTimestamp: $profileImageTimestamp, isTwoFactorEnabled: $isTwoFactorEnabled, isPhoneNumberVerified: $isPhoneNumberVerified, isEmailVerified: $isEmailVerified, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, ciamUserId: $ciamUserId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InfluencerUserImpl &&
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
            (identical(other.profileImagePath, profileImagePath) ||
                other.profileImagePath == profileImagePath) &&
            (identical(other.profileImageTimestamp, profileImageTimestamp) ||
                other.profileImageTimestamp == profileImageTimestamp) &&
            (identical(other.isTwoFactorEnabled, isTwoFactorEnabled) ||
                other.isTwoFactorEnabled == isTwoFactorEnabled) &&
            (identical(other.isPhoneNumberVerified, isPhoneNumberVerified) ||
                other.isPhoneNumberVerified == isPhoneNumberVerified) &&
            (identical(other.isEmailVerified, isEmailVerified) ||
                other.isEmailVerified == isEmailVerified) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.ciamUserId, ciamUserId) ||
                other.ciamUserId == ciamUserId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      firstName,
      lastName,
      fullName,
      email,
      phoneNumber,
      userType,
      profileImagePath,
      profileImageTimestamp,
      isTwoFactorEnabled,
      isPhoneNumberVerified,
      isEmailVerified,
      status,
      createdAt,
      updatedAt,
      ciamUserId);

  /// Create a copy of InfluencerUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InfluencerUserImplCopyWith<_$InfluencerUserImpl> get copyWith =>
      __$$InfluencerUserImplCopyWithImpl<_$InfluencerUserImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InfluencerUserImplToJson(
      this,
    );
  }
}

abstract class _InfluencerUser implements InfluencerUser {
  const factory _InfluencerUser(
      {final String? id,
      final String? firstName,
      final String? lastName,
      final String? fullName,
      final String? email,
      final String? phoneNumber,
      final String? userType,
      final String? profileImagePath,
      final String? profileImageTimestamp,
      final bool? isTwoFactorEnabled,
      final bool? isPhoneNumberVerified,
      final bool? isEmailVerified,
      final String? status,
      final String? createdAt,
      final String? updatedAt,
      final String? ciamUserId}) = _$InfluencerUserImpl;

  factory _InfluencerUser.fromJson(Map<String, dynamic> json) =
      _$InfluencerUserImpl.fromJson;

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
  String? get profileImagePath;
  @override
  String? get profileImageTimestamp;
  @override
  bool? get isTwoFactorEnabled;
  @override
  bool? get isPhoneNumberVerified;
  @override
  bool? get isEmailVerified;
  @override
  String? get status;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;
  @override
  String? get ciamUserId;

  /// Create a copy of InfluencerUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InfluencerUserImplCopyWith<_$InfluencerUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
