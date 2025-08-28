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
  GetInfluencersAllListData? get data => throw _privateConstructorUsedError;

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
  $Res call({GetInfluencersAllListData? data});

  $GetInfluencersAllListDataCopyWith<$Res>? get data;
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
              as GetInfluencersAllListData?,
    ) as $Val);
  }

  /// Create a copy of GetInfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GetInfluencersAllListDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $GetInfluencersAllListDataCopyWith<$Res>(_value.data!, (value) {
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
  $Res call({GetInfluencersAllListData? data});

  @override
  $GetInfluencersAllListDataCopyWith<$Res>? get data;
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
              as GetInfluencersAllListData?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$GetInfluencersAllListResponseImpl
    implements _GetInfluencersAllListResponse {
  const _$GetInfluencersAllListResponseImpl({this.data});

  factory _$GetInfluencersAllListResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetInfluencersAllListResponseImplFromJson(json);

  @override
  final GetInfluencersAllListData? data;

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
          {final GetInfluencersAllListData? data}) =
      _$GetInfluencersAllListResponseImpl;

  factory _GetInfluencersAllListResponse.fromJson(Map<String, dynamic> json) =
      _$GetInfluencersAllListResponseImpl.fromJson;

  @override
  GetInfluencersAllListData? get data;

  /// Create a copy of GetInfluencersAllListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetInfluencersAllListResponseImplCopyWith<
          _$GetInfluencersAllListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

GetInfluencersAllListData _$GetInfluencersAllListDataFromJson(
    Map<String, dynamic> json) {
  return _GetInfluencersAllListData.fromJson(json);
}

/// @nodoc
mixin _$GetInfluencersAllListData {
  List<Influencer>? get getInfluencers => throw _privateConstructorUsedError;

  /// Serializes this GetInfluencersAllListData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetInfluencersAllListData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetInfluencersAllListDataCopyWith<GetInfluencersAllListData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetInfluencersAllListDataCopyWith<$Res> {
  factory $GetInfluencersAllListDataCopyWith(GetInfluencersAllListData value,
          $Res Function(GetInfluencersAllListData) then) =
      _$GetInfluencersAllListDataCopyWithImpl<$Res, GetInfluencersAllListData>;
  @useResult
  $Res call({List<Influencer>? getInfluencers});
}

/// @nodoc
class _$GetInfluencersAllListDataCopyWithImpl<$Res,
        $Val extends GetInfluencersAllListData>
    implements $GetInfluencersAllListDataCopyWith<$Res> {
  _$GetInfluencersAllListDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetInfluencersAllListData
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
abstract class _$$GetInfluencersAllListDataImplCopyWith<$Res>
    implements $GetInfluencersAllListDataCopyWith<$Res> {
  factory _$$GetInfluencersAllListDataImplCopyWith(
          _$GetInfluencersAllListDataImpl value,
          $Res Function(_$GetInfluencersAllListDataImpl) then) =
      __$$GetInfluencersAllListDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Influencer>? getInfluencers});
}

/// @nodoc
class __$$GetInfluencersAllListDataImplCopyWithImpl<$Res>
    extends _$GetInfluencersAllListDataCopyWithImpl<$Res,
        _$GetInfluencersAllListDataImpl>
    implements _$$GetInfluencersAllListDataImplCopyWith<$Res> {
  __$$GetInfluencersAllListDataImplCopyWithImpl(
      _$GetInfluencersAllListDataImpl _value,
      $Res Function(_$GetInfluencersAllListDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetInfluencersAllListData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getInfluencers = freezed,
  }) {
    return _then(_$GetInfluencersAllListDataImpl(
      getInfluencers: freezed == getInfluencers
          ? _value._getInfluencers
          : getInfluencers // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$GetInfluencersAllListDataImpl implements _GetInfluencersAllListData {
  const _$GetInfluencersAllListDataImpl(
      {final List<Influencer>? getInfluencers})
      : _getInfluencers = getInfluencers;

  factory _$GetInfluencersAllListDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetInfluencersAllListDataImplFromJson(json);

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
    return 'GetInfluencersAllListData(getInfluencers: $getInfluencers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetInfluencersAllListDataImpl &&
            const DeepCollectionEquality()
                .equals(other._getInfluencers, _getInfluencers));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_getInfluencers));

  /// Create a copy of GetInfluencersAllListData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetInfluencersAllListDataImplCopyWith<_$GetInfluencersAllListDataImpl>
      get copyWith => __$$GetInfluencersAllListDataImplCopyWithImpl<
          _$GetInfluencersAllListDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetInfluencersAllListDataImplToJson(
      this,
    );
  }
}

abstract class _GetInfluencersAllListData implements GetInfluencersAllListData {
  const factory _GetInfluencersAllListData(
          {final List<Influencer>? getInfluencers}) =
      _$GetInfluencersAllListDataImpl;

  factory _GetInfluencersAllListData.fromJson(Map<String, dynamic> json) =
      _$GetInfluencersAllListDataImpl.fromJson;

  @override
  List<Influencer>? get getInfluencers;

  /// Create a copy of GetInfluencersAllListData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetInfluencersAllListDataImplCopyWith<_$GetInfluencersAllListDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Influencer _$InfluencerFromJson(Map<String, dynamic> json) {
  return _Influencer.fromJson(json);
}

/// @nodoc
mixin _$Influencer {
  String? get id => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  String? get profilePicture => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  bool? get isVerified => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get agencyId => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  String? get displayImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_liked')
  bool? get isLiked => throw _privateConstructorUsedError;
  List<ImageAsset>? get imageAssets => throw _privateConstructorUsedError;
  List<dynamic>? get categories => throw _privateConstructorUsedError;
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
      String? userId,
      String? firstName,
      String? lastName,
      String? username,
      String? phoneNumber,
      String? displayName,
      String? profilePicture,
      String? bio,
      bool? isVerified,
      String? status,
      String? agencyId,
      DateTime? createdAt,
      DateTime? updatedAt,
      String? displayImage,
      @JsonKey(name: 'is_liked') bool? isLiked,
      List<ImageAsset>? imageAssets,
      List<dynamic>? categories,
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
    Object? userId = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? username = freezed,
    Object? phoneNumber = freezed,
    Object? displayName = freezed,
    Object? profilePicture = freezed,
    Object? bio = freezed,
    Object? isVerified = freezed,
    Object? status = freezed,
    Object? agencyId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? displayImage = freezed,
    Object? isLiked = freezed,
    Object? imageAssets = freezed,
    Object? categories = freezed,
    Object? user = freezed,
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
      profilePicture: freezed == profilePicture
          ? _value.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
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
      displayImage: freezed == displayImage
          ? _value.displayImage
          : displayImage // ignore: cast_nullable_to_non_nullable
              as String?,
      isLiked: freezed == isLiked
          ? _value.isLiked
          : isLiked // ignore: cast_nullable_to_non_nullable
              as bool?,
      imageAssets: freezed == imageAssets
          ? _value.imageAssets
          : imageAssets // ignore: cast_nullable_to_non_nullable
              as List<ImageAsset>?,
      categories: freezed == categories
          ? _value.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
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
      String? userId,
      String? firstName,
      String? lastName,
      String? username,
      String? phoneNumber,
      String? displayName,
      String? profilePicture,
      String? bio,
      bool? isVerified,
      String? status,
      String? agencyId,
      DateTime? createdAt,
      DateTime? updatedAt,
      String? displayImage,
      @JsonKey(name: 'is_liked') bool? isLiked,
      List<ImageAsset>? imageAssets,
      List<dynamic>? categories,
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
    Object? userId = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? username = freezed,
    Object? phoneNumber = freezed,
    Object? displayName = freezed,
    Object? profilePicture = freezed,
    Object? bio = freezed,
    Object? isVerified = freezed,
    Object? status = freezed,
    Object? agencyId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? displayImage = freezed,
    Object? isLiked = freezed,
    Object? imageAssets = freezed,
    Object? categories = freezed,
    Object? user = freezed,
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
      profilePicture: freezed == profilePicture
          ? _value.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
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
      displayImage: freezed == displayImage
          ? _value.displayImage
          : displayImage // ignore: cast_nullable_to_non_nullable
              as String?,
      isLiked: freezed == isLiked
          ? _value.isLiked
          : isLiked // ignore: cast_nullable_to_non_nullable
              as bool?,
      imageAssets: freezed == imageAssets
          ? _value._imageAssets
          : imageAssets // ignore: cast_nullable_to_non_nullable
              as List<ImageAsset>?,
      categories: freezed == categories
          ? _value._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as InfluencerUser?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$InfluencerImpl implements _Influencer {
  const _$InfluencerImpl(
      {this.id,
      this.userId,
      this.firstName,
      this.lastName,
      this.username,
      this.phoneNumber,
      this.displayName,
      this.profilePicture,
      this.bio,
      this.isVerified,
      this.status,
      this.agencyId,
      this.createdAt,
      this.updatedAt,
      this.displayImage,
      @JsonKey(name: 'is_liked') this.isLiked,
      final List<ImageAsset>? imageAssets,
      final List<dynamic>? categories,
      this.user})
      : _imageAssets = imageAssets,
        _categories = categories;

  factory _$InfluencerImpl.fromJson(Map<String, dynamic> json) =>
      _$$InfluencerImplFromJson(json);

  @override
  final String? id;
  @override
  final String? userId;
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
  final String? profilePicture;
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
  final String? displayImage;
  @override
  @JsonKey(name: 'is_liked')
  final bool? isLiked;
  final List<ImageAsset>? _imageAssets;
  @override
  List<ImageAsset>? get imageAssets {
    final value = _imageAssets;
    if (value == null) return null;
    if (_imageAssets is EqualUnmodifiableListView) return _imageAssets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<dynamic>? _categories;
  @override
  List<dynamic>? get categories {
    final value = _categories;
    if (value == null) return null;
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final InfluencerUser? user;

  @override
  String toString() {
    return 'Influencer(id: $id, userId: $userId, firstName: $firstName, lastName: $lastName, username: $username, phoneNumber: $phoneNumber, displayName: $displayName, profilePicture: $profilePicture, bio: $bio, isVerified: $isVerified, status: $status, agencyId: $agencyId, createdAt: $createdAt, updatedAt: $updatedAt, displayImage: $displayImage, isLiked: $isLiked, imageAssets: $imageAssets, categories: $categories, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InfluencerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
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
            (identical(other.profilePicture, profilePicture) ||
                other.profilePicture == profilePicture) &&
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
            (identical(other.displayImage, displayImage) ||
                other.displayImage == displayImage) &&
            (identical(other.isLiked, isLiked) || other.isLiked == isLiked) &&
            const DeepCollectionEquality()
                .equals(other._imageAssets, _imageAssets) &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories) &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        userId,
        firstName,
        lastName,
        username,
        phoneNumber,
        displayName,
        profilePicture,
        bio,
        isVerified,
        status,
        agencyId,
        createdAt,
        updatedAt,
        displayImage,
        isLiked,
        const DeepCollectionEquality().hash(_imageAssets),
        const DeepCollectionEquality().hash(_categories),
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
      final String? userId,
      final String? firstName,
      final String? lastName,
      final String? username,
      final String? phoneNumber,
      final String? displayName,
      final String? profilePicture,
      final String? bio,
      final bool? isVerified,
      final String? status,
      final String? agencyId,
      final DateTime? createdAt,
      final DateTime? updatedAt,
      final String? displayImage,
      @JsonKey(name: 'is_liked') final bool? isLiked,
      final List<ImageAsset>? imageAssets,
      final List<dynamic>? categories,
      final InfluencerUser? user}) = _$InfluencerImpl;

  factory _Influencer.fromJson(Map<String, dynamic> json) =
      _$InfluencerImpl.fromJson;

  @override
  String? get id;
  @override
  String? get userId;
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
  String? get profilePicture;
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
  String? get displayImage;
  @override
  @JsonKey(name: 'is_liked')
  bool? get isLiked;
  @override
  List<ImageAsset>? get imageAssets;
  @override
  List<dynamic>? get categories;
  @override
  InfluencerUser? get user;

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
  String? get id => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  String? get imageType => throw _privateConstructorUsedError;
  String? get alt => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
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
      DateTime? createdAt,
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
      DateTime? createdAt,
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
    Object? createdAt = freezed,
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
class _$ImageAssetImpl implements _ImageAsset {
  const _$ImageAssetImpl(
      {this.id,
      this.userId,
      this.imageUrl,
      this.imageType,
      this.alt,
      this.createdAt,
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
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ImageAsset(id: $id, userId: $userId, imageUrl: $imageUrl, imageType: $imageType, alt: $alt, createdAt: $createdAt, updatedAt: $updatedAt)';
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
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, userId, imageUrl, imageType, alt, createdAt, updatedAt);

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
      final DateTime? createdAt,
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
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of ImageAsset
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImageAssetImplCopyWith<_$ImageAssetImpl> get copyWith =>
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
  String? get status => throw _privateConstructorUsedError;
  bool? get isEmailVerified => throw _privateConstructorUsedError;
  bool? get isPhoneNumberVerified => throw _privateConstructorUsedError;
  bool? get isTwoFactorEnabled => throw _privateConstructorUsedError;
  String? get profileImagePath => throw _privateConstructorUsedError;
  String? get profileImageTimestamp => throw _privateConstructorUsedError;
  String? get ciamUserId => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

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
      String? status,
      bool? isEmailVerified,
      bool? isPhoneNumberVerified,
      bool? isTwoFactorEnabled,
      String? profileImagePath,
      String? profileImageTimestamp,
      String? ciamUserId,
      DateTime? createdAt,
      DateTime? updatedAt});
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
    Object? status = freezed,
    Object? isEmailVerified = freezed,
    Object? isPhoneNumberVerified = freezed,
    Object? isTwoFactorEnabled = freezed,
    Object? profileImagePath = freezed,
    Object? profileImageTimestamp = freezed,
    Object? ciamUserId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
              as String?,
      ciamUserId: freezed == ciamUserId
          ? _value.ciamUserId
          : ciamUserId // ignore: cast_nullable_to_non_nullable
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
      String? status,
      bool? isEmailVerified,
      bool? isPhoneNumberVerified,
      bool? isTwoFactorEnabled,
      String? profileImagePath,
      String? profileImageTimestamp,
      String? ciamUserId,
      DateTime? createdAt,
      DateTime? updatedAt});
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
    Object? status = freezed,
    Object? isEmailVerified = freezed,
    Object? isPhoneNumberVerified = freezed,
    Object? isTwoFactorEnabled = freezed,
    Object? profileImagePath = freezed,
    Object? profileImageTimestamp = freezed,
    Object? ciamUserId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
              as String?,
      ciamUserId: freezed == ciamUserId
          ? _value.ciamUserId
          : ciamUserId // ignore: cast_nullable_to_non_nullable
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
class _$InfluencerUserImpl implements _InfluencerUser {
  const _$InfluencerUserImpl(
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
      this.createdAt,
      this.updatedAt});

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
  final String? profileImageTimestamp;
  @override
  final String? ciamUserId;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'InfluencerUser(id: $id, firstName: $firstName, lastName: $lastName, fullName: $fullName, email: $email, phoneNumber: $phoneNumber, userType: $userType, status: $status, isEmailVerified: $isEmailVerified, isPhoneNumberVerified: $isPhoneNumberVerified, isTwoFactorEnabled: $isTwoFactorEnabled, profileImagePath: $profileImagePath, profileImageTimestamp: $profileImageTimestamp, ciamUserId: $ciamUserId, createdAt: $createdAt, updatedAt: $updatedAt)';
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
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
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
      status,
      isEmailVerified,
      isPhoneNumberVerified,
      isTwoFactorEnabled,
      profileImagePath,
      profileImageTimestamp,
      ciamUserId,
      createdAt,
      updatedAt);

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
      final String? status,
      final bool? isEmailVerified,
      final bool? isPhoneNumberVerified,
      final bool? isTwoFactorEnabled,
      final String? profileImagePath,
      final String? profileImageTimestamp,
      final String? ciamUserId,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$InfluencerUserImpl;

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
  String? get profileImageTimestamp;
  @override
  String? get ciamUserId;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of InfluencerUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InfluencerUserImplCopyWith<_$InfluencerUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
