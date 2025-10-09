// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_chatroom.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CreateChatroomResponse _$CreateChatroomResponseFromJson(
    Map<String, dynamic> json) {
  return _CreateChatroomResponse.fromJson(json);
}

/// @nodoc
mixin _$CreateChatroomResponse {
  CreateChatroomData? get data => throw _privateConstructorUsedError;

  /// Serializes this CreateChatroomResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateChatroomResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateChatroomResponseCopyWith<CreateChatroomResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateChatroomResponseCopyWith<$Res> {
  factory $CreateChatroomResponseCopyWith(CreateChatroomResponse value,
          $Res Function(CreateChatroomResponse) then) =
      _$CreateChatroomResponseCopyWithImpl<$Res, CreateChatroomResponse>;
  @useResult
  $Res call({CreateChatroomData? data});

  $CreateChatroomDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$CreateChatroomResponseCopyWithImpl<$Res,
        $Val extends CreateChatroomResponse>
    implements $CreateChatroomResponseCopyWith<$Res> {
  _$CreateChatroomResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateChatroomResponse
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
              as CreateChatroomData?,
    ) as $Val);
  }

  /// Create a copy of CreateChatroomResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CreateChatroomDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $CreateChatroomDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CreateChatroomResponseImplCopyWith<$Res>
    implements $CreateChatroomResponseCopyWith<$Res> {
  factory _$$CreateChatroomResponseImplCopyWith(
          _$CreateChatroomResponseImpl value,
          $Res Function(_$CreateChatroomResponseImpl) then) =
      __$$CreateChatroomResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({CreateChatroomData? data});

  @override
  $CreateChatroomDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$CreateChatroomResponseImplCopyWithImpl<$Res>
    extends _$CreateChatroomResponseCopyWithImpl<$Res,
        _$CreateChatroomResponseImpl>
    implements _$$CreateChatroomResponseImplCopyWith<$Res> {
  __$$CreateChatroomResponseImplCopyWithImpl(
      _$CreateChatroomResponseImpl _value,
      $Res Function(_$CreateChatroomResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateChatroomResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_$CreateChatroomResponseImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as CreateChatroomData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateChatroomResponseImpl implements _CreateChatroomResponse {
  const _$CreateChatroomResponseImpl({this.data});

  factory _$CreateChatroomResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateChatroomResponseImplFromJson(json);

  @override
  final CreateChatroomData? data;

  @override
  String toString() {
    return 'CreateChatroomResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateChatroomResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of CreateChatroomResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateChatroomResponseImplCopyWith<_$CreateChatroomResponseImpl>
      get copyWith => __$$CreateChatroomResponseImplCopyWithImpl<
          _$CreateChatroomResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateChatroomResponseImplToJson(
      this,
    );
  }
}

abstract class _CreateChatroomResponse implements CreateChatroomResponse {
  const factory _CreateChatroomResponse({final CreateChatroomData? data}) =
      _$CreateChatroomResponseImpl;

  factory _CreateChatroomResponse.fromJson(Map<String, dynamic> json) =
      _$CreateChatroomResponseImpl.fromJson;

  @override
  CreateChatroomData? get data;

  /// Create a copy of CreateChatroomResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateChatroomResponseImplCopyWith<_$CreateChatroomResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CreateChatroomData _$CreateChatroomDataFromJson(Map<String, dynamic> json) {
  return _CreateChatroomData.fromJson(json);
}

/// @nodoc
mixin _$CreateChatroomData {
  CreateChatroom? get createChatroom => throw _privateConstructorUsedError;

  /// Serializes this CreateChatroomData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateChatroomData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateChatroomDataCopyWith<CreateChatroomData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateChatroomDataCopyWith<$Res> {
  factory $CreateChatroomDataCopyWith(
          CreateChatroomData value, $Res Function(CreateChatroomData) then) =
      _$CreateChatroomDataCopyWithImpl<$Res, CreateChatroomData>;
  @useResult
  $Res call({CreateChatroom? createChatroom});

  $CreateChatroomCopyWith<$Res>? get createChatroom;
}

/// @nodoc
class _$CreateChatroomDataCopyWithImpl<$Res, $Val extends CreateChatroomData>
    implements $CreateChatroomDataCopyWith<$Res> {
  _$CreateChatroomDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateChatroomData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createChatroom = freezed,
  }) {
    return _then(_value.copyWith(
      createChatroom: freezed == createChatroom
          ? _value.createChatroom
          : createChatroom // ignore: cast_nullable_to_non_nullable
              as CreateChatroom?,
    ) as $Val);
  }

  /// Create a copy of CreateChatroomData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CreateChatroomCopyWith<$Res>? get createChatroom {
    if (_value.createChatroom == null) {
      return null;
    }

    return $CreateChatroomCopyWith<$Res>(_value.createChatroom!, (value) {
      return _then(_value.copyWith(createChatroom: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CreateChatroomDataImplCopyWith<$Res>
    implements $CreateChatroomDataCopyWith<$Res> {
  factory _$$CreateChatroomDataImplCopyWith(_$CreateChatroomDataImpl value,
          $Res Function(_$CreateChatroomDataImpl) then) =
      __$$CreateChatroomDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({CreateChatroom? createChatroom});

  @override
  $CreateChatroomCopyWith<$Res>? get createChatroom;
}

/// @nodoc
class __$$CreateChatroomDataImplCopyWithImpl<$Res>
    extends _$CreateChatroomDataCopyWithImpl<$Res, _$CreateChatroomDataImpl>
    implements _$$CreateChatroomDataImplCopyWith<$Res> {
  __$$CreateChatroomDataImplCopyWithImpl(_$CreateChatroomDataImpl _value,
      $Res Function(_$CreateChatroomDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateChatroomData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createChatroom = freezed,
  }) {
    return _then(_$CreateChatroomDataImpl(
      createChatroom: freezed == createChatroom
          ? _value.createChatroom
          : createChatroom // ignore: cast_nullable_to_non_nullable
              as CreateChatroom?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateChatroomDataImpl implements _CreateChatroomData {
  const _$CreateChatroomDataImpl({this.createChatroom});

  factory _$CreateChatroomDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateChatroomDataImplFromJson(json);

  @override
  final CreateChatroom? createChatroom;

  @override
  String toString() {
    return 'CreateChatroomData(createChatroom: $createChatroom)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateChatroomDataImpl &&
            (identical(other.createChatroom, createChatroom) ||
                other.createChatroom == createChatroom));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, createChatroom);

  /// Create a copy of CreateChatroomData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateChatroomDataImplCopyWith<_$CreateChatroomDataImpl> get copyWith =>
      __$$CreateChatroomDataImplCopyWithImpl<_$CreateChatroomDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateChatroomDataImplToJson(
      this,
    );
  }
}

abstract class _CreateChatroomData implements CreateChatroomData {
  const factory _CreateChatroomData({final CreateChatroom? createChatroom}) =
      _$CreateChatroomDataImpl;

  factory _CreateChatroomData.fromJson(Map<String, dynamic> json) =
      _$CreateChatroomDataImpl.fromJson;

  @override
  CreateChatroom? get createChatroom;

  /// Create a copy of CreateChatroomData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateChatroomDataImplCopyWith<_$CreateChatroomDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateChatroom _$CreateChatroomFromJson(Map<String, dynamic> json) {
  return _CreateChatroom.fromJson(json);
}

/// @nodoc
mixin _$CreateChatroom {
  CreateChatroomError? get error => throw _privateConstructorUsedError;
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: CreateChatroomStatus.unknown)
  CreateChatroomStatus? get status => throw _privateConstructorUsedError;

  /// Serializes this CreateChatroom to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateChatroom
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateChatroomCopyWith<CreateChatroom> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateChatroomCopyWith<$Res> {
  factory $CreateChatroomCopyWith(
          CreateChatroom value, $Res Function(CreateChatroom) then) =
      _$CreateChatroomCopyWithImpl<$Res, CreateChatroom>;
  @useResult
  $Res call(
      {CreateChatroomError? error,
      String? id,
      @JsonKey(unknownEnumValue: CreateChatroomStatus.unknown)
      CreateChatroomStatus? status});

  $CreateChatroomErrorCopyWith<$Res>? get error;
}

/// @nodoc
class _$CreateChatroomCopyWithImpl<$Res, $Val extends CreateChatroom>
    implements $CreateChatroomCopyWith<$Res> {
  _$CreateChatroomCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateChatroom
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? id = freezed,
    Object? status = freezed,
  }) {
    return _then(_value.copyWith(
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as CreateChatroomError?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as CreateChatroomStatus?,
    ) as $Val);
  }

  /// Create a copy of CreateChatroom
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CreateChatroomErrorCopyWith<$Res>? get error {
    if (_value.error == null) {
      return null;
    }

    return $CreateChatroomErrorCopyWith<$Res>(_value.error!, (value) {
      return _then(_value.copyWith(error: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CreateChatroomImplCopyWith<$Res>
    implements $CreateChatroomCopyWith<$Res> {
  factory _$$CreateChatroomImplCopyWith(_$CreateChatroomImpl value,
          $Res Function(_$CreateChatroomImpl) then) =
      __$$CreateChatroomImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {CreateChatroomError? error,
      String? id,
      @JsonKey(unknownEnumValue: CreateChatroomStatus.unknown)
      CreateChatroomStatus? status});

  @override
  $CreateChatroomErrorCopyWith<$Res>? get error;
}

/// @nodoc
class __$$CreateChatroomImplCopyWithImpl<$Res>
    extends _$CreateChatroomCopyWithImpl<$Res, _$CreateChatroomImpl>
    implements _$$CreateChatroomImplCopyWith<$Res> {
  __$$CreateChatroomImplCopyWithImpl(
      _$CreateChatroomImpl _value, $Res Function(_$CreateChatroomImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateChatroom
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? id = freezed,
    Object? status = freezed,
  }) {
    return _then(_$CreateChatroomImpl(
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as CreateChatroomError?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as CreateChatroomStatus?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateChatroomImpl implements _CreateChatroom {
  const _$CreateChatroomImpl(
      {this.error,
      this.id,
      @JsonKey(unknownEnumValue: CreateChatroomStatus.unknown) this.status});

  factory _$CreateChatroomImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateChatroomImplFromJson(json);

  @override
  final CreateChatroomError? error;
  @override
  final String? id;
  @override
  @JsonKey(unknownEnumValue: CreateChatroomStatus.unknown)
  final CreateChatroomStatus? status;

  @override
  String toString() {
    return 'CreateChatroom(error: $error, id: $id, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateChatroomImpl &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, error, id, status);

  /// Create a copy of CreateChatroom
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateChatroomImplCopyWith<_$CreateChatroomImpl> get copyWith =>
      __$$CreateChatroomImplCopyWithImpl<_$CreateChatroomImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateChatroomImplToJson(
      this,
    );
  }
}

abstract class _CreateChatroom implements CreateChatroom {
  const factory _CreateChatroom(
      {final CreateChatroomError? error,
      final String? id,
      @JsonKey(unknownEnumValue: CreateChatroomStatus.unknown)
      final CreateChatroomStatus? status}) = _$CreateChatroomImpl;

  factory _CreateChatroom.fromJson(Map<String, dynamic> json) =
      _$CreateChatroomImpl.fromJson;

  @override
  CreateChatroomError? get error;
  @override
  String? get id;
  @override
  @JsonKey(unknownEnumValue: CreateChatroomStatus.unknown)
  CreateChatroomStatus? get status;

  /// Create a copy of CreateChatroom
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateChatroomImplCopyWith<_$CreateChatroomImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateChatroomError _$CreateChatroomErrorFromJson(Map<String, dynamic> json) {
  return _CreateChatroomError.fromJson(json);
}

/// @nodoc
mixin _$CreateChatroomError {
  String? get code => throw _privateConstructorUsedError;
  int? get httpStatus => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this CreateChatroomError to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateChatroomError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateChatroomErrorCopyWith<CreateChatroomError> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateChatroomErrorCopyWith<$Res> {
  factory $CreateChatroomErrorCopyWith(
          CreateChatroomError value, $Res Function(CreateChatroomError) then) =
      _$CreateChatroomErrorCopyWithImpl<$Res, CreateChatroomError>;
  @useResult
  $Res call({String? code, int? httpStatus, String? message});
}

/// @nodoc
class _$CreateChatroomErrorCopyWithImpl<$Res, $Val extends CreateChatroomError>
    implements $CreateChatroomErrorCopyWith<$Res> {
  _$CreateChatroomErrorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateChatroomError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? httpStatus = freezed,
    Object? message = freezed,
  }) {
    return _then(_value.copyWith(
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      httpStatus: freezed == httpStatus
          ? _value.httpStatus
          : httpStatus // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateChatroomErrorImplCopyWith<$Res>
    implements $CreateChatroomErrorCopyWith<$Res> {
  factory _$$CreateChatroomErrorImplCopyWith(_$CreateChatroomErrorImpl value,
          $Res Function(_$CreateChatroomErrorImpl) then) =
      __$$CreateChatroomErrorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? code, int? httpStatus, String? message});
}

/// @nodoc
class __$$CreateChatroomErrorImplCopyWithImpl<$Res>
    extends _$CreateChatroomErrorCopyWithImpl<$Res, _$CreateChatroomErrorImpl>
    implements _$$CreateChatroomErrorImplCopyWith<$Res> {
  __$$CreateChatroomErrorImplCopyWithImpl(_$CreateChatroomErrorImpl _value,
      $Res Function(_$CreateChatroomErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateChatroomError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? httpStatus = freezed,
    Object? message = freezed,
  }) {
    return _then(_$CreateChatroomErrorImpl(
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      httpStatus: freezed == httpStatus
          ? _value.httpStatus
          : httpStatus // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateChatroomErrorImpl implements _CreateChatroomError {
  const _$CreateChatroomErrorImpl({this.code, this.httpStatus, this.message});

  factory _$CreateChatroomErrorImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateChatroomErrorImplFromJson(json);

  @override
  final String? code;
  @override
  final int? httpStatus;
  @override
  final String? message;

  @override
  String toString() {
    return 'CreateChatroomError(code: $code, httpStatus: $httpStatus, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateChatroomErrorImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.httpStatus, httpStatus) ||
                other.httpStatus == httpStatus) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, httpStatus, message);

  /// Create a copy of CreateChatroomError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateChatroomErrorImplCopyWith<_$CreateChatroomErrorImpl> get copyWith =>
      __$$CreateChatroomErrorImplCopyWithImpl<_$CreateChatroomErrorImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateChatroomErrorImplToJson(
      this,
    );
  }
}

abstract class _CreateChatroomError implements CreateChatroomError {
  const factory _CreateChatroomError(
      {final String? code,
      final int? httpStatus,
      final String? message}) = _$CreateChatroomErrorImpl;

  factory _CreateChatroomError.fromJson(Map<String, dynamic> json) =
      _$CreateChatroomErrorImpl.fromJson;

  @override
  String? get code;
  @override
  int? get httpStatus;
  @override
  String? get message;

  /// Create a copy of CreateChatroomError
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateChatroomErrorImplCopyWith<_$CreateChatroomErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
