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
  String? get fanId => throw _privateConstructorUsedError;
  String? get influencerId =>
      throw _privateConstructorUsedError; // Can be a nested object later; the API returns null in your sample
  Map<String, dynamic>? get fan => throw _privateConstructorUsedError;
  Map<String, dynamic>? get influencer => throw _privateConstructorUsedError;
  List<ImageAsset>? get imageAssets => throw _privateConstructorUsedError;
  List<Interest>? get interests => throw _privateConstructorUsedError;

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
      DateTime? profileImageTimestamp,
      String? ciamUserId,
      String? chatExperience,
      DateTime? createdAt,
      DateTime? updatedAt,
      String? fanId,
      String? influencerId,
      Map<String, dynamic>? fan,
      Map<String, dynamic>? influencer,
      List<ImageAsset>? imageAssets,
      List<Interest>? interests});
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
    Object? chatExperience = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? fanId = freezed,
    Object? influencerId = freezed,
    Object? fan = freezed,
    Object? influencer = freezed,
    Object? imageAssets = freezed,
    Object? interests = freezed,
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
      fanId: freezed == fanId
          ? _value.fanId
          : fanId // ignore: cast_nullable_to_non_nullable
              as String?,
      influencerId: freezed == influencerId
          ? _value.influencerId
          : influencerId // ignore: cast_nullable_to_non_nullable
              as String?,
      fan: freezed == fan
          ? _value.fan
          : fan // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      influencer: freezed == influencer
          ? _value.influencer
          : influencer // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      imageAssets: freezed == imageAssets
          ? _value.imageAssets
          : imageAssets // ignore: cast_nullable_to_non_nullable
              as List<ImageAsset>?,
      interests: freezed == interests
          ? _value.interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<Interest>?,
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
      DateTime? profileImageTimestamp,
      String? ciamUserId,
      String? chatExperience,
      DateTime? createdAt,
      DateTime? updatedAt,
      String? fanId,
      String? influencerId,
      Map<String, dynamic>? fan,
      Map<String, dynamic>? influencer,
      List<ImageAsset>? imageAssets,
      List<Interest>? interests});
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
    Object? chatExperience = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? fanId = freezed,
    Object? influencerId = freezed,
    Object? fan = freezed,
    Object? influencer = freezed,
    Object? imageAssets = freezed,
    Object? interests = freezed,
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
      fanId: freezed == fanId
          ? _value.fanId
          : fanId // ignore: cast_nullable_to_non_nullable
              as String?,
      influencerId: freezed == influencerId
          ? _value.influencerId
          : influencerId // ignore: cast_nullable_to_non_nullable
              as String?,
      fan: freezed == fan
          ? _value._fan
          : fan // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      influencer: freezed == influencer
          ? _value._influencer
          : influencer // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      imageAssets: freezed == imageAssets
          ? _value._imageAssets
          : imageAssets // ignore: cast_nullable_to_non_nullable
              as List<ImageAsset>?,
      interests: freezed == interests
          ? _value._interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<Interest>?,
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
      this.chatExperience,
      this.createdAt,
      this.updatedAt,
      this.fanId,
      this.influencerId,
      final Map<String, dynamic>? fan,
      final Map<String, dynamic>? influencer,
      final List<ImageAsset>? imageAssets,
      final List<Interest>? interests})
      : _fan = fan,
        _influencer = influencer,
        _imageAssets = imageAssets,
        _interests = interests;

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
  final String? fanId;
  @override
  final String? influencerId;
// Can be a nested object later; the API returns null in your sample
  final Map<String, dynamic>? _fan;
// Can be a nested object later; the API returns null in your sample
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

  final List<ImageAsset>? _imageAssets;
  @override
  List<ImageAsset>? get imageAssets {
    final value = _imageAssets;
    if (value == null) return null;
    if (_imageAssets is EqualUnmodifiableListView) return _imageAssets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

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
  String toString() {
    return 'LoginUserData(id: $id, firstName: $firstName, lastName: $lastName, fullName: $fullName, email: $email, phoneNumber: $phoneNumber, userType: $userType, status: $status, isEmailVerified: $isEmailVerified, isPhoneNumberVerified: $isPhoneNumberVerified, isTwoFactorEnabled: $isTwoFactorEnabled, profileImagePath: $profileImagePath, profileImageTimestamp: $profileImageTimestamp, ciamUserId: $ciamUserId, chatExperience: $chatExperience, createdAt: $createdAt, updatedAt: $updatedAt, fanId: $fanId, influencerId: $influencerId, fan: $fan, influencer: $influencer, imageAssets: $imageAssets, interests: $interests)';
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
            (identical(other.chatExperience, chatExperience) ||
                other.chatExperience == chatExperience) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.fanId, fanId) || other.fanId == fanId) &&
            (identical(other.influencerId, influencerId) ||
                other.influencerId == influencerId) &&
            const DeepCollectionEquality().equals(other._fan, _fan) &&
            const DeepCollectionEquality()
                .equals(other._influencer, _influencer) &&
            const DeepCollectionEquality()
                .equals(other._imageAssets, _imageAssets) &&
            const DeepCollectionEquality()
                .equals(other._interests, _interests));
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
        fanId,
        influencerId,
        const DeepCollectionEquality().hash(_fan),
        const DeepCollectionEquality().hash(_influencer),
        const DeepCollectionEquality().hash(_imageAssets),
        const DeepCollectionEquality().hash(_interests)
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
      final DateTime? profileImageTimestamp,
      final String? ciamUserId,
      final String? chatExperience,
      final DateTime? createdAt,
      final DateTime? updatedAt,
      final String? fanId,
      final String? influencerId,
      final Map<String, dynamic>? fan,
      final Map<String, dynamic>? influencer,
      final List<ImageAsset>? imageAssets,
      final List<Interest>? interests}) = _$LoginUserDataImpl;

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
  String? get fanId;
  @override
  String?
      get influencerId; // Can be a nested object later; the API returns null in your sample
  @override
  Map<String, dynamic>? get fan;
  @override
  Map<String, dynamic>? get influencer;
  @override
  List<ImageAsset>? get imageAssets;
  @override
  List<Interest>? get interests;

  /// Create a copy of LoginUserData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoginUserDataImplCopyWith<_$LoginUserDataImpl> get copyWith =>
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

Interest _$InterestFromJson(Map<String, dynamic> json) {
  return _Interest.fromJson(json);
}

/// @nodoc
mixin _$Interest {
  String? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'cms_category_id')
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
      @JsonKey(name: 'cms_category_id') String? cmsCategoryId,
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
      @JsonKey(name: 'cms_category_id') String? cmsCategoryId,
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
      @JsonKey(name: 'cms_category_id') this.cmsCategoryId,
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
  @JsonKey(name: 'cms_category_id')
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
      @JsonKey(name: 'cms_category_id') final String? cmsCategoryId,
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
  @JsonKey(name: 'cms_category_id')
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
