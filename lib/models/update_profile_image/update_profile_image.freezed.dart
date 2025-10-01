// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_profile_image.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UpdateProfileImageGqlResponse _$UpdateProfileImageGqlResponseFromJson(
    Map<String, dynamic> json) {
  return _UpdateProfileImageGqlResponse.fromJson(json);
}

/// @nodoc
mixin _$UpdateProfileImageGqlResponse {
  UpdateProfileImageData get data => throw _privateConstructorUsedError;

  /// Serializes this UpdateProfileImageGqlResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateProfileImageGqlResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateProfileImageGqlResponseCopyWith<UpdateProfileImageGqlResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateProfileImageGqlResponseCopyWith<$Res> {
  factory $UpdateProfileImageGqlResponseCopyWith(
          UpdateProfileImageGqlResponse value,
          $Res Function(UpdateProfileImageGqlResponse) then) =
      _$UpdateProfileImageGqlResponseCopyWithImpl<$Res,
          UpdateProfileImageGqlResponse>;
  @useResult
  $Res call({UpdateProfileImageData data});

  $UpdateProfileImageDataCopyWith<$Res> get data;
}

/// @nodoc
class _$UpdateProfileImageGqlResponseCopyWithImpl<$Res,
        $Val extends UpdateProfileImageGqlResponse>
    implements $UpdateProfileImageGqlResponseCopyWith<$Res> {
  _$UpdateProfileImageGqlResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateProfileImageGqlResponse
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
              as UpdateProfileImageData,
    ) as $Val);
  }

  /// Create a copy of UpdateProfileImageGqlResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UpdateProfileImageDataCopyWith<$Res> get data {
    return $UpdateProfileImageDataCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UpdateProfileImageGqlResponseImplCopyWith<$Res>
    implements $UpdateProfileImageGqlResponseCopyWith<$Res> {
  factory _$$UpdateProfileImageGqlResponseImplCopyWith(
          _$UpdateProfileImageGqlResponseImpl value,
          $Res Function(_$UpdateProfileImageGqlResponseImpl) then) =
      __$$UpdateProfileImageGqlResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({UpdateProfileImageData data});

  @override
  $UpdateProfileImageDataCopyWith<$Res> get data;
}

/// @nodoc
class __$$UpdateProfileImageGqlResponseImplCopyWithImpl<$Res>
    extends _$UpdateProfileImageGqlResponseCopyWithImpl<$Res,
        _$UpdateProfileImageGqlResponseImpl>
    implements _$$UpdateProfileImageGqlResponseImplCopyWith<$Res> {
  __$$UpdateProfileImageGqlResponseImplCopyWithImpl(
      _$UpdateProfileImageGqlResponseImpl _value,
      $Res Function(_$UpdateProfileImageGqlResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of UpdateProfileImageGqlResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_$UpdateProfileImageGqlResponseImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as UpdateProfileImageData,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateProfileImageGqlResponseImpl
    implements _UpdateProfileImageGqlResponse {
  const _$UpdateProfileImageGqlResponseImpl({required this.data});

  factory _$UpdateProfileImageGqlResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$UpdateProfileImageGqlResponseImplFromJson(json);

  @override
  final UpdateProfileImageData data;

  @override
  String toString() {
    return 'UpdateProfileImageGqlResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateProfileImageGqlResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of UpdateProfileImageGqlResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateProfileImageGqlResponseImplCopyWith<
          _$UpdateProfileImageGqlResponseImpl>
      get copyWith => __$$UpdateProfileImageGqlResponseImplCopyWithImpl<
          _$UpdateProfileImageGqlResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateProfileImageGqlResponseImplToJson(
      this,
    );
  }
}

abstract class _UpdateProfileImageGqlResponse
    implements UpdateProfileImageGqlResponse {
  const factory _UpdateProfileImageGqlResponse(
          {required final UpdateProfileImageData data}) =
      _$UpdateProfileImageGqlResponseImpl;

  factory _UpdateProfileImageGqlResponse.fromJson(Map<String, dynamic> json) =
      _$UpdateProfileImageGqlResponseImpl.fromJson;

  @override
  UpdateProfileImageData get data;

  /// Create a copy of UpdateProfileImageGqlResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateProfileImageGqlResponseImplCopyWith<
          _$UpdateProfileImageGqlResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UpdateProfileImageData _$UpdateProfileImageDataFromJson(
    Map<String, dynamic> json) {
  return _UpdateProfileImageData.fromJson(json);
}

/// @nodoc
mixin _$UpdateProfileImageData {
  UpdateProfileImage get updateProfileImage =>
      throw _privateConstructorUsedError;

  /// Serializes this UpdateProfileImageData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateProfileImageData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateProfileImageDataCopyWith<UpdateProfileImageData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateProfileImageDataCopyWith<$Res> {
  factory $UpdateProfileImageDataCopyWith(UpdateProfileImageData value,
          $Res Function(UpdateProfileImageData) then) =
      _$UpdateProfileImageDataCopyWithImpl<$Res, UpdateProfileImageData>;
  @useResult
  $Res call({UpdateProfileImage updateProfileImage});

  $UpdateProfileImageCopyWith<$Res> get updateProfileImage;
}

/// @nodoc
class _$UpdateProfileImageDataCopyWithImpl<$Res,
        $Val extends UpdateProfileImageData>
    implements $UpdateProfileImageDataCopyWith<$Res> {
  _$UpdateProfileImageDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateProfileImageData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? updateProfileImage = null,
  }) {
    return _then(_value.copyWith(
      updateProfileImage: null == updateProfileImage
          ? _value.updateProfileImage
          : updateProfileImage // ignore: cast_nullable_to_non_nullable
              as UpdateProfileImage,
    ) as $Val);
  }

  /// Create a copy of UpdateProfileImageData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UpdateProfileImageCopyWith<$Res> get updateProfileImage {
    return $UpdateProfileImageCopyWith<$Res>(_value.updateProfileImage,
        (value) {
      return _then(_value.copyWith(updateProfileImage: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UpdateProfileImageDataImplCopyWith<$Res>
    implements $UpdateProfileImageDataCopyWith<$Res> {
  factory _$$UpdateProfileImageDataImplCopyWith(
          _$UpdateProfileImageDataImpl value,
          $Res Function(_$UpdateProfileImageDataImpl) then) =
      __$$UpdateProfileImageDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({UpdateProfileImage updateProfileImage});

  @override
  $UpdateProfileImageCopyWith<$Res> get updateProfileImage;
}

/// @nodoc
class __$$UpdateProfileImageDataImplCopyWithImpl<$Res>
    extends _$UpdateProfileImageDataCopyWithImpl<$Res,
        _$UpdateProfileImageDataImpl>
    implements _$$UpdateProfileImageDataImplCopyWith<$Res> {
  __$$UpdateProfileImageDataImplCopyWithImpl(
      _$UpdateProfileImageDataImpl _value,
      $Res Function(_$UpdateProfileImageDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of UpdateProfileImageData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? updateProfileImage = null,
  }) {
    return _then(_$UpdateProfileImageDataImpl(
      updateProfileImage: null == updateProfileImage
          ? _value.updateProfileImage
          : updateProfileImage // ignore: cast_nullable_to_non_nullable
              as UpdateProfileImage,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateProfileImageDataImpl implements _UpdateProfileImageData {
  const _$UpdateProfileImageDataImpl({required this.updateProfileImage});

  factory _$UpdateProfileImageDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateProfileImageDataImplFromJson(json);

  @override
  final UpdateProfileImage updateProfileImage;

  @override
  String toString() {
    return 'UpdateProfileImageData(updateProfileImage: $updateProfileImage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateProfileImageDataImpl &&
            (identical(other.updateProfileImage, updateProfileImage) ||
                other.updateProfileImage == updateProfileImage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, updateProfileImage);

  /// Create a copy of UpdateProfileImageData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateProfileImageDataImplCopyWith<_$UpdateProfileImageDataImpl>
      get copyWith => __$$UpdateProfileImageDataImplCopyWithImpl<
          _$UpdateProfileImageDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateProfileImageDataImplToJson(
      this,
    );
  }
}

abstract class _UpdateProfileImageData implements UpdateProfileImageData {
  const factory _UpdateProfileImageData(
          {required final UpdateProfileImage updateProfileImage}) =
      _$UpdateProfileImageDataImpl;

  factory _UpdateProfileImageData.fromJson(Map<String, dynamic> json) =
      _$UpdateProfileImageDataImpl.fromJson;

  @override
  UpdateProfileImage get updateProfileImage;

  /// Create a copy of UpdateProfileImageData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateProfileImageDataImplCopyWith<_$UpdateProfileImageDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UpdateProfileImage _$UpdateProfileImageFromJson(Map<String, dynamic> json) {
  return _UpdateProfileImage.fromJson(json);
}

/// @nodoc
mixin _$UpdateProfileImage {
  bool get success => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  UpdateProfileImageUser? get user => throw _privateConstructorUsedError;

  /// Serializes this UpdateProfileImage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateProfileImage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateProfileImageCopyWith<UpdateProfileImage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateProfileImageCopyWith<$Res> {
  factory $UpdateProfileImageCopyWith(
          UpdateProfileImage value, $Res Function(UpdateProfileImage) then) =
      _$UpdateProfileImageCopyWithImpl<$Res, UpdateProfileImage>;
  @useResult
  $Res call(
      {bool success,
      String message,
      String? imageUrl,
      UpdateProfileImageUser? user});

  $UpdateProfileImageUserCopyWith<$Res>? get user;
}

/// @nodoc
class _$UpdateProfileImageCopyWithImpl<$Res, $Val extends UpdateProfileImage>
    implements $UpdateProfileImageCopyWith<$Res> {
  _$UpdateProfileImageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateProfileImage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? imageUrl = freezed,
    Object? user = freezed,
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
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UpdateProfileImageUser?,
    ) as $Val);
  }

  /// Create a copy of UpdateProfileImage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UpdateProfileImageUserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UpdateProfileImageUserCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UpdateProfileImageImplCopyWith<$Res>
    implements $UpdateProfileImageCopyWith<$Res> {
  factory _$$UpdateProfileImageImplCopyWith(_$UpdateProfileImageImpl value,
          $Res Function(_$UpdateProfileImageImpl) then) =
      __$$UpdateProfileImageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool success,
      String message,
      String? imageUrl,
      UpdateProfileImageUser? user});

  @override
  $UpdateProfileImageUserCopyWith<$Res>? get user;
}

/// @nodoc
class __$$UpdateProfileImageImplCopyWithImpl<$Res>
    extends _$UpdateProfileImageCopyWithImpl<$Res, _$UpdateProfileImageImpl>
    implements _$$UpdateProfileImageImplCopyWith<$Res> {
  __$$UpdateProfileImageImplCopyWithImpl(_$UpdateProfileImageImpl _value,
      $Res Function(_$UpdateProfileImageImpl) _then)
      : super(_value, _then);

  /// Create a copy of UpdateProfileImage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? imageUrl = freezed,
    Object? user = freezed,
  }) {
    return _then(_$UpdateProfileImageImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UpdateProfileImageUser?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateProfileImageImpl implements _UpdateProfileImage {
  const _$UpdateProfileImageImpl(
      {required this.success, required this.message, this.imageUrl, this.user});

  factory _$UpdateProfileImageImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateProfileImageImplFromJson(json);

  @override
  final bool success;
  @override
  final String message;
  @override
  final String? imageUrl;
  @override
  final UpdateProfileImageUser? user;

  @override
  String toString() {
    return 'UpdateProfileImage(success: $success, message: $message, imageUrl: $imageUrl, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateProfileImageImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, success, message, imageUrl, user);

  /// Create a copy of UpdateProfileImage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateProfileImageImplCopyWith<_$UpdateProfileImageImpl> get copyWith =>
      __$$UpdateProfileImageImplCopyWithImpl<_$UpdateProfileImageImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateProfileImageImplToJson(
      this,
    );
  }
}

abstract class _UpdateProfileImage implements UpdateProfileImage {
  const factory _UpdateProfileImage(
      {required final bool success,
      required final String message,
      final String? imageUrl,
      final UpdateProfileImageUser? user}) = _$UpdateProfileImageImpl;

  factory _UpdateProfileImage.fromJson(Map<String, dynamic> json) =
      _$UpdateProfileImageImpl.fromJson;

  @override
  bool get success;
  @override
  String get message;
  @override
  String? get imageUrl;
  @override
  UpdateProfileImageUser? get user;

  /// Create a copy of UpdateProfileImage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateProfileImageImplCopyWith<_$UpdateProfileImageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UpdateProfileImageUser _$UpdateProfileImageUserFromJson(
    Map<String, dynamic> json) {
  return _UpdateProfileImageUser.fromJson(json);
}

/// @nodoc
mixin _$UpdateProfileImageUser {
  String? get profileImagePath => throw _privateConstructorUsedError;
  DateTime? get profileImageTimestamp => throw _privateConstructorUsedError;

  /// Serializes this UpdateProfileImageUser to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateProfileImageUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateProfileImageUserCopyWith<UpdateProfileImageUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateProfileImageUserCopyWith<$Res> {
  factory $UpdateProfileImageUserCopyWith(UpdateProfileImageUser value,
          $Res Function(UpdateProfileImageUser) then) =
      _$UpdateProfileImageUserCopyWithImpl<$Res, UpdateProfileImageUser>;
  @useResult
  $Res call({String? profileImagePath, DateTime? profileImageTimestamp});
}

/// @nodoc
class _$UpdateProfileImageUserCopyWithImpl<$Res,
        $Val extends UpdateProfileImageUser>
    implements $UpdateProfileImageUserCopyWith<$Res> {
  _$UpdateProfileImageUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateProfileImageUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profileImagePath = freezed,
    Object? profileImageTimestamp = freezed,
  }) {
    return _then(_value.copyWith(
      profileImagePath: freezed == profileImagePath
          ? _value.profileImagePath
          : profileImagePath // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImageTimestamp: freezed == profileImageTimestamp
          ? _value.profileImageTimestamp
          : profileImageTimestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateProfileImageUserImplCopyWith<$Res>
    implements $UpdateProfileImageUserCopyWith<$Res> {
  factory _$$UpdateProfileImageUserImplCopyWith(
          _$UpdateProfileImageUserImpl value,
          $Res Function(_$UpdateProfileImageUserImpl) then) =
      __$$UpdateProfileImageUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? profileImagePath, DateTime? profileImageTimestamp});
}

/// @nodoc
class __$$UpdateProfileImageUserImplCopyWithImpl<$Res>
    extends _$UpdateProfileImageUserCopyWithImpl<$Res,
        _$UpdateProfileImageUserImpl>
    implements _$$UpdateProfileImageUserImplCopyWith<$Res> {
  __$$UpdateProfileImageUserImplCopyWithImpl(
      _$UpdateProfileImageUserImpl _value,
      $Res Function(_$UpdateProfileImageUserImpl) _then)
      : super(_value, _then);

  /// Create a copy of UpdateProfileImageUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profileImagePath = freezed,
    Object? profileImageTimestamp = freezed,
  }) {
    return _then(_$UpdateProfileImageUserImpl(
      profileImagePath: freezed == profileImagePath
          ? _value.profileImagePath
          : profileImagePath // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImageTimestamp: freezed == profileImageTimestamp
          ? _value.profileImageTimestamp
          : profileImageTimestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateProfileImageUserImpl implements _UpdateProfileImageUser {
  const _$UpdateProfileImageUserImpl(
      {this.profileImagePath, this.profileImageTimestamp});

  factory _$UpdateProfileImageUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateProfileImageUserImplFromJson(json);

  @override
  final String? profileImagePath;
  @override
  final DateTime? profileImageTimestamp;

  @override
  String toString() {
    return 'UpdateProfileImageUser(profileImagePath: $profileImagePath, profileImageTimestamp: $profileImageTimestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateProfileImageUserImpl &&
            (identical(other.profileImagePath, profileImagePath) ||
                other.profileImagePath == profileImagePath) &&
            (identical(other.profileImageTimestamp, profileImageTimestamp) ||
                other.profileImageTimestamp == profileImageTimestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, profileImagePath, profileImageTimestamp);

  /// Create a copy of UpdateProfileImageUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateProfileImageUserImplCopyWith<_$UpdateProfileImageUserImpl>
      get copyWith => __$$UpdateProfileImageUserImplCopyWithImpl<
          _$UpdateProfileImageUserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateProfileImageUserImplToJson(
      this,
    );
  }
}

abstract class _UpdateProfileImageUser implements UpdateProfileImageUser {
  const factory _UpdateProfileImageUser(
      {final String? profileImagePath,
      final DateTime? profileImageTimestamp}) = _$UpdateProfileImageUserImpl;

  factory _UpdateProfileImageUser.fromJson(Map<String, dynamic> json) =
      _$UpdateProfileImageUserImpl.fromJson;

  @override
  String? get profileImagePath;
  @override
  DateTime? get profileImageTimestamp;

  /// Create a copy of UpdateProfileImageUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateProfileImageUserImplCopyWith<_$UpdateProfileImageUserImpl>
      get copyWith => throw _privateConstructorUsedError;
}
