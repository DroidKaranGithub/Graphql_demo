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
  Data get data => throw _privateConstructorUsedError;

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
  $Res call({Data data});

  $DataCopyWith<$Res> get data;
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
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Data,
    ) as $Val);
  }

  /// Create a copy of GetInfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DataCopyWith<$Res> get data {
    return $DataCopyWith<$Res>(_value.data, (value) {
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
  $Res call({Data data});

  @override
  $DataCopyWith<$Res> get data;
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
    Object? data = null,
  }) {
    return _then(_$GetInfluencersAllListResponseImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Data,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetInfluencersAllListResponseImpl
    implements _GetInfluencersAllListResponse {
  const _$GetInfluencersAllListResponseImpl({required this.data});

  factory _$GetInfluencersAllListResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetInfluencersAllListResponseImplFromJson(json);

  @override
  final Data data;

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
  const factory _GetInfluencersAllListResponse({required final Data data}) =
      _$GetInfluencersAllListResponseImpl;

  factory _GetInfluencersAllListResponse.fromJson(Map<String, dynamic> json) =
      _$GetInfluencersAllListResponseImpl.fromJson;

  @override
  Data get data;

  /// Create a copy of GetInfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetInfluencersAllListResponseImplCopyWith<
          _$GetInfluencersAllListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Data _$DataFromJson(Map<String, dynamic> json) {
  return _Data.fromJson(json);
}

/// @nodoc
mixin _$Data {
  @JsonKey(name: 'getInfluencers')
  List<Influencer> get getInfluencers => throw _privateConstructorUsedError;

  /// Serializes this Data to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DataCopyWith<Data> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DataCopyWith<$Res> {
  factory $DataCopyWith(Data value, $Res Function(Data) then) =
      _$DataCopyWithImpl<$Res, Data>;
  @useResult
  $Res call({@JsonKey(name: 'getInfluencers') List<Influencer> getInfluencers});
}

/// @nodoc
class _$DataCopyWithImpl<$Res, $Val extends Data>
    implements $DataCopyWith<$Res> {
  _$DataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Data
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
abstract class _$$DataImplCopyWith<$Res> implements $DataCopyWith<$Res> {
  factory _$$DataImplCopyWith(
          _$DataImpl value, $Res Function(_$DataImpl) then) =
      __$$DataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'getInfluencers') List<Influencer> getInfluencers});
}

/// @nodoc
class __$$DataImplCopyWithImpl<$Res>
    extends _$DataCopyWithImpl<$Res, _$DataImpl>
    implements _$$DataImplCopyWith<$Res> {
  __$$DataImplCopyWithImpl(_$DataImpl _value, $Res Function(_$DataImpl) _then)
      : super(_value, _then);

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getInfluencers = null,
  }) {
    return _then(_$DataImpl(
      getInfluencers: null == getInfluencers
          ? _value._getInfluencers
          : getInfluencers // ignore: cast_nullable_to_non_nullable
              as List<Influencer>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DataImpl implements _Data {
  const _$DataImpl(
      {@JsonKey(name: 'getInfluencers')
      required final List<Influencer> getInfluencers})
      : _getInfluencers = getInfluencers;

  factory _$DataImpl.fromJson(Map<String, dynamic> json) =>
      _$$DataImplFromJson(json);

  final List<Influencer> _getInfluencers;
  @override
  @JsonKey(name: 'getInfluencers')
  List<Influencer> get getInfluencers {
    if (_getInfluencers is EqualUnmodifiableListView) return _getInfluencers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_getInfluencers);
  }

  @override
  String toString() {
    return 'Data(getInfluencers: $getInfluencers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DataImpl &&
            const DeepCollectionEquality()
                .equals(other._getInfluencers, _getInfluencers));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_getInfluencers));

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DataImplCopyWith<_$DataImpl> get copyWith =>
      __$$DataImplCopyWithImpl<_$DataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DataImplToJson(
      this,
    );
  }
}

abstract class _Data implements Data {
  const factory _Data(
      {@JsonKey(name: 'getInfluencers')
      required final List<Influencer> getInfluencers}) = _$DataImpl;

  factory _Data.fromJson(Map<String, dynamic> json) = _$DataImpl.fromJson;

  @override
  @JsonKey(name: 'getInfluencers')
  List<Influencer> get getInfluencers;

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DataImplCopyWith<_$DataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Influencer _$InfluencerFromJson(Map<String, dynamic> json) {
  return _Influencer.fromJson(json);
}

/// @nodoc
mixin _$Influencer {
  String? get agencyId => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  List<String>? get categories => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get displayImage => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  String? get firstName => throw _privateConstructorUsedError;
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'imageAssets')
  List<ImageAsset>? get imageAssets => throw _privateConstructorUsedError;
  bool? get isVerified => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_liked')
  bool? get isLiked => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get profilePicture => throw _privateConstructorUsedError;
  @JsonKey(name: 'socialMediaLinks')
  List<dynamic>? get socialMediaLinks => throw _privateConstructorUsedError;
  @JsonKey(name: 'videoAssets')
  List<dynamic>? get videoAssets => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;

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
      {String? agencyId,
      String? bio,
      List<String>? categories,
      String? createdAt,
      String? displayImage,
      String? displayName,
      String? firstName,
      String? id,
      @JsonKey(name: 'imageAssets') List<ImageAsset>? imageAssets,
      bool? isVerified,
      @JsonKey(name: 'is_liked') bool? isLiked,
      String? lastName,
      String? phoneNumber,
      String? profilePicture,
      @JsonKey(name: 'socialMediaLinks') List<dynamic>? socialMediaLinks,
      @JsonKey(name: 'videoAssets') List<dynamic>? videoAssets,
      String? username,
      String? userId,
      String? updatedAt,
      String? status});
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
    Object? agencyId = freezed,
    Object? bio = freezed,
    Object? categories = freezed,
    Object? createdAt = freezed,
    Object? displayImage = freezed,
    Object? displayName = freezed,
    Object? firstName = freezed,
    Object? id = freezed,
    Object? imageAssets = freezed,
    Object? isVerified = freezed,
    Object? isLiked = freezed,
    Object? lastName = freezed,
    Object? phoneNumber = freezed,
    Object? profilePicture = freezed,
    Object? socialMediaLinks = freezed,
    Object? videoAssets = freezed,
    Object? username = freezed,
    Object? userId = freezed,
    Object? updatedAt = freezed,
    Object? status = freezed,
  }) {
    return _then(_value.copyWith(
      agencyId: freezed == agencyId
          ? _value.agencyId
          : agencyId // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      categories: freezed == categories
          ? _value.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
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
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      imageAssets: freezed == imageAssets
          ? _value.imageAssets
          : imageAssets // ignore: cast_nullable_to_non_nullable
              as List<ImageAsset>?,
      isVerified: freezed == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      isLiked: freezed == isLiked
          ? _value.isLiked
          : isLiked // ignore: cast_nullable_to_non_nullable
              as bool?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      profilePicture: freezed == profilePicture
          ? _value.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
              as String?,
      socialMediaLinks: freezed == socialMediaLinks
          ? _value.socialMediaLinks
          : socialMediaLinks // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
      videoAssets: freezed == videoAssets
          ? _value.videoAssets
          : videoAssets // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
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
      {String? agencyId,
      String? bio,
      List<String>? categories,
      String? createdAt,
      String? displayImage,
      String? displayName,
      String? firstName,
      String? id,
      @JsonKey(name: 'imageAssets') List<ImageAsset>? imageAssets,
      bool? isVerified,
      @JsonKey(name: 'is_liked') bool? isLiked,
      String? lastName,
      String? phoneNumber,
      String? profilePicture,
      @JsonKey(name: 'socialMediaLinks') List<dynamic>? socialMediaLinks,
      @JsonKey(name: 'videoAssets') List<dynamic>? videoAssets,
      String? username,
      String? userId,
      String? updatedAt,
      String? status});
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
    Object? agencyId = freezed,
    Object? bio = freezed,
    Object? categories = freezed,
    Object? createdAt = freezed,
    Object? displayImage = freezed,
    Object? displayName = freezed,
    Object? firstName = freezed,
    Object? id = freezed,
    Object? imageAssets = freezed,
    Object? isVerified = freezed,
    Object? isLiked = freezed,
    Object? lastName = freezed,
    Object? phoneNumber = freezed,
    Object? profilePicture = freezed,
    Object? socialMediaLinks = freezed,
    Object? videoAssets = freezed,
    Object? username = freezed,
    Object? userId = freezed,
    Object? updatedAt = freezed,
    Object? status = freezed,
  }) {
    return _then(_$InfluencerImpl(
      agencyId: freezed == agencyId
          ? _value.agencyId
          : agencyId // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      categories: freezed == categories
          ? _value._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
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
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      imageAssets: freezed == imageAssets
          ? _value._imageAssets
          : imageAssets // ignore: cast_nullable_to_non_nullable
              as List<ImageAsset>?,
      isVerified: freezed == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      isLiked: freezed == isLiked
          ? _value.isLiked
          : isLiked // ignore: cast_nullable_to_non_nullable
              as bool?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      profilePicture: freezed == profilePicture
          ? _value.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
              as String?,
      socialMediaLinks: freezed == socialMediaLinks
          ? _value._socialMediaLinks
          : socialMediaLinks // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
      videoAssets: freezed == videoAssets
          ? _value._videoAssets
          : videoAssets // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InfluencerImpl implements _Influencer {
  const _$InfluencerImpl(
      {this.agencyId,
      this.bio,
      final List<String>? categories,
      this.createdAt,
      this.displayImage,
      this.displayName,
      this.firstName,
      this.id,
      @JsonKey(name: 'imageAssets') final List<ImageAsset>? imageAssets,
      this.isVerified,
      @JsonKey(name: 'is_liked') this.isLiked,
      this.lastName,
      this.phoneNumber,
      this.profilePicture,
      @JsonKey(name: 'socialMediaLinks') final List<dynamic>? socialMediaLinks,
      @JsonKey(name: 'videoAssets') final List<dynamic>? videoAssets,
      this.username,
      this.userId,
      this.updatedAt,
      this.status})
      : _categories = categories,
        _imageAssets = imageAssets,
        _socialMediaLinks = socialMediaLinks,
        _videoAssets = videoAssets;

  factory _$InfluencerImpl.fromJson(Map<String, dynamic> json) =>
      _$$InfluencerImplFromJson(json);

  @override
  final String? agencyId;
  @override
  final String? bio;
  final List<String>? _categories;
  @override
  List<String>? get categories {
    final value = _categories;
    if (value == null) return null;
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? createdAt;
  @override
  final String? displayImage;
  @override
  final String? displayName;
  @override
  final String? firstName;
  @override
  final String? id;
  final List<ImageAsset>? _imageAssets;
  @override
  @JsonKey(name: 'imageAssets')
  List<ImageAsset>? get imageAssets {
    final value = _imageAssets;
    if (value == null) return null;
    if (_imageAssets is EqualUnmodifiableListView) return _imageAssets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final bool? isVerified;
  @override
  @JsonKey(name: 'is_liked')
  final bool? isLiked;
  @override
  final String? lastName;
  @override
  final String? phoneNumber;
  @override
  final String? profilePicture;
  final List<dynamic>? _socialMediaLinks;
  @override
  @JsonKey(name: 'socialMediaLinks')
  List<dynamic>? get socialMediaLinks {
    final value = _socialMediaLinks;
    if (value == null) return null;
    if (_socialMediaLinks is EqualUnmodifiableListView)
      return _socialMediaLinks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<dynamic>? _videoAssets;
  @override
  @JsonKey(name: 'videoAssets')
  List<dynamic>? get videoAssets {
    final value = _videoAssets;
    if (value == null) return null;
    if (_videoAssets is EqualUnmodifiableListView) return _videoAssets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? username;
  @override
  final String? userId;
  @override
  final String? updatedAt;
  @override
  final String? status;

  @override
  String toString() {
    return 'Influencer(agencyId: $agencyId, bio: $bio, categories: $categories, createdAt: $createdAt, displayImage: $displayImage, displayName: $displayName, firstName: $firstName, id: $id, imageAssets: $imageAssets, isVerified: $isVerified, isLiked: $isLiked, lastName: $lastName, phoneNumber: $phoneNumber, profilePicture: $profilePicture, socialMediaLinks: $socialMediaLinks, videoAssets: $videoAssets, username: $username, userId: $userId, updatedAt: $updatedAt, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InfluencerImpl &&
            (identical(other.agencyId, agencyId) ||
                other.agencyId == agencyId) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.displayImage, displayImage) ||
                other.displayImage == displayImage) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality()
                .equals(other._imageAssets, _imageAssets) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.isLiked, isLiked) || other.isLiked == isLiked) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.profilePicture, profilePicture) ||
                other.profilePicture == profilePicture) &&
            const DeepCollectionEquality()
                .equals(other._socialMediaLinks, _socialMediaLinks) &&
            const DeepCollectionEquality()
                .equals(other._videoAssets, _videoAssets) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        agencyId,
        bio,
        const DeepCollectionEquality().hash(_categories),
        createdAt,
        displayImage,
        displayName,
        firstName,
        id,
        const DeepCollectionEquality().hash(_imageAssets),
        isVerified,
        isLiked,
        lastName,
        phoneNumber,
        profilePicture,
        const DeepCollectionEquality().hash(_socialMediaLinks),
        const DeepCollectionEquality().hash(_videoAssets),
        username,
        userId,
        updatedAt,
        status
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
      {final String? agencyId,
      final String? bio,
      final List<String>? categories,
      final String? createdAt,
      final String? displayImage,
      final String? displayName,
      final String? firstName,
      final String? id,
      @JsonKey(name: 'imageAssets') final List<ImageAsset>? imageAssets,
      final bool? isVerified,
      @JsonKey(name: 'is_liked') final bool? isLiked,
      final String? lastName,
      final String? phoneNumber,
      final String? profilePicture,
      @JsonKey(name: 'socialMediaLinks') final List<dynamic>? socialMediaLinks,
      @JsonKey(name: 'videoAssets') final List<dynamic>? videoAssets,
      final String? username,
      final String? userId,
      final String? updatedAt,
      final String? status}) = _$InfluencerImpl;

  factory _Influencer.fromJson(Map<String, dynamic> json) =
      _$InfluencerImpl.fromJson;

  @override
  String? get agencyId;
  @override
  String? get bio;
  @override
  List<String>? get categories;
  @override
  String? get createdAt;
  @override
  String? get displayImage;
  @override
  String? get displayName;
  @override
  String? get firstName;
  @override
  String? get id;
  @override
  @JsonKey(name: 'imageAssets')
  List<ImageAsset>? get imageAssets;
  @override
  bool? get isVerified;
  @override
  @JsonKey(name: 'is_liked')
  bool? get isLiked;
  @override
  String? get lastName;
  @override
  String? get phoneNumber;
  @override
  String? get profilePicture;
  @override
  @JsonKey(name: 'socialMediaLinks')
  List<dynamic>? get socialMediaLinks;
  @override
  @JsonKey(name: 'videoAssets')
  List<dynamic>? get videoAssets;
  @override
  String? get username;
  @override
  String? get userId;
  @override
  String? get updatedAt;
  @override
  String? get status;

  /// Create a copy of Influencer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InfluencerImplCopyWith<_$InfluencerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ImageAsset _$ImageAssetFromJson(Map<String, dynamic> json) {
  return _ImageAsset.fromJson(json);
}

/// @nodoc
mixin _$ImageAsset {
  String? get userId => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  String? get imageType => throw _privateConstructorUsedError;
  String? get id => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get alt => throw _privateConstructorUsedError;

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
      {String? userId,
      String? updatedAt,
      String? imageUrl,
      String? imageType,
      String? id,
      String? createdAt,
      String? alt});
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
    Object? userId = freezed,
    Object? updatedAt = freezed,
    Object? imageUrl = freezed,
    Object? imageType = freezed,
    Object? id = freezed,
    Object? createdAt = freezed,
    Object? alt = freezed,
  }) {
    return _then(_value.copyWith(
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      imageType: freezed == imageType
          ? _value.imageType
          : imageType // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      alt: freezed == alt
          ? _value.alt
          : alt // ignore: cast_nullable_to_non_nullable
              as String?,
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
      {String? userId,
      String? updatedAt,
      String? imageUrl,
      String? imageType,
      String? id,
      String? createdAt,
      String? alt});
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
    Object? userId = freezed,
    Object? updatedAt = freezed,
    Object? imageUrl = freezed,
    Object? imageType = freezed,
    Object? id = freezed,
    Object? createdAt = freezed,
    Object? alt = freezed,
  }) {
    return _then(_$ImageAssetImpl(
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      imageType: freezed == imageType
          ? _value.imageType
          : imageType // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      alt: freezed == alt
          ? _value.alt
          : alt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ImageAssetImpl implements _ImageAsset {
  const _$ImageAssetImpl(
      {this.userId,
      this.updatedAt,
      this.imageUrl,
      this.imageType,
      this.id,
      this.createdAt,
      this.alt});

  factory _$ImageAssetImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImageAssetImplFromJson(json);

  @override
  final String? userId;
  @override
  final String? updatedAt;
  @override
  final String? imageUrl;
  @override
  final String? imageType;
  @override
  final String? id;
  @override
  final String? createdAt;
  @override
  final String? alt;

  @override
  String toString() {
    return 'ImageAsset(userId: $userId, updatedAt: $updatedAt, imageUrl: $imageUrl, imageType: $imageType, id: $id, createdAt: $createdAt, alt: $alt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImageAssetImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.imageType, imageType) ||
                other.imageType == imageType) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.alt, alt) || other.alt == alt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, userId, updatedAt, imageUrl, imageType, id, createdAt, alt);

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
      {final String? userId,
      final String? updatedAt,
      final String? imageUrl,
      final String? imageType,
      final String? id,
      final String? createdAt,
      final String? alt}) = _$ImageAssetImpl;

  factory _ImageAsset.fromJson(Map<String, dynamic> json) =
      _$ImageAssetImpl.fromJson;

  @override
  String? get userId;
  @override
  String? get updatedAt;
  @override
  String? get imageUrl;
  @override
  String? get imageType;
  @override
  String? get id;
  @override
  String? get createdAt;
  @override
  String? get alt;

  /// Create a copy of ImageAsset
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImageAssetImplCopyWith<_$ImageAssetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
