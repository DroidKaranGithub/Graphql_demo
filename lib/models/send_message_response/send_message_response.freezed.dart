// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_message_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SendMessageResponse _$SendMessageResponseFromJson(Map<String, dynamic> json) {
  return _SendMessageResponse.fromJson(json);
}

/// @nodoc
mixin _$SendMessageResponse {
  SendMessageData? get data => throw _privateConstructorUsedError;

  /// Serializes this SendMessageResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SendMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SendMessageResponseCopyWith<SendMessageResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendMessageResponseCopyWith<$Res> {
  factory $SendMessageResponseCopyWith(
          SendMessageResponse value, $Res Function(SendMessageResponse) then) =
      _$SendMessageResponseCopyWithImpl<$Res, SendMessageResponse>;
  @useResult
  $Res call({SendMessageData? data});

  $SendMessageDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$SendMessageResponseCopyWithImpl<$Res, $Val extends SendMessageResponse>
    implements $SendMessageResponseCopyWith<$Res> {
  _$SendMessageResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SendMessageResponse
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
              as SendMessageData?,
    ) as $Val);
  }

  /// Create a copy of SendMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SendMessageDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $SendMessageDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SendMessageResponseImplCopyWith<$Res>
    implements $SendMessageResponseCopyWith<$Res> {
  factory _$$SendMessageResponseImplCopyWith(_$SendMessageResponseImpl value,
          $Res Function(_$SendMessageResponseImpl) then) =
      __$$SendMessageResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SendMessageData? data});

  @override
  $SendMessageDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$SendMessageResponseImplCopyWithImpl<$Res>
    extends _$SendMessageResponseCopyWithImpl<$Res, _$SendMessageResponseImpl>
    implements _$$SendMessageResponseImplCopyWith<$Res> {
  __$$SendMessageResponseImplCopyWithImpl(_$SendMessageResponseImpl _value,
      $Res Function(_$SendMessageResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of SendMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_$SendMessageResponseImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as SendMessageData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SendMessageResponseImpl implements _SendMessageResponse {
  const _$SendMessageResponseImpl({this.data});

  factory _$SendMessageResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SendMessageResponseImplFromJson(json);

  @override
  final SendMessageData? data;

  @override
  String toString() {
    return 'SendMessageResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendMessageResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of SendMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendMessageResponseImplCopyWith<_$SendMessageResponseImpl> get copyWith =>
      __$$SendMessageResponseImplCopyWithImpl<_$SendMessageResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendMessageResponseImplToJson(
      this,
    );
  }
}

abstract class _SendMessageResponse implements SendMessageResponse {
  const factory _SendMessageResponse({final SendMessageData? data}) =
      _$SendMessageResponseImpl;

  factory _SendMessageResponse.fromJson(Map<String, dynamic> json) =
      _$SendMessageResponseImpl.fromJson;

  @override
  SendMessageData? get data;

  /// Create a copy of SendMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendMessageResponseImplCopyWith<_$SendMessageResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SendMessageData _$SendMessageDataFromJson(Map<String, dynamic> json) {
  return _SendMessageData.fromJson(json);
}

/// @nodoc
mixin _$SendMessageData {
  SendMessageResult? get sendMessage => throw _privateConstructorUsedError;

  /// Serializes this SendMessageData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SendMessageData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SendMessageDataCopyWith<SendMessageData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendMessageDataCopyWith<$Res> {
  factory $SendMessageDataCopyWith(
          SendMessageData value, $Res Function(SendMessageData) then) =
      _$SendMessageDataCopyWithImpl<$Res, SendMessageData>;
  @useResult
  $Res call({SendMessageResult? sendMessage});

  $SendMessageResultCopyWith<$Res>? get sendMessage;
}

/// @nodoc
class _$SendMessageDataCopyWithImpl<$Res, $Val extends SendMessageData>
    implements $SendMessageDataCopyWith<$Res> {
  _$SendMessageDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SendMessageData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sendMessage = freezed,
  }) {
    return _then(_value.copyWith(
      sendMessage: freezed == sendMessage
          ? _value.sendMessage
          : sendMessage // ignore: cast_nullable_to_non_nullable
              as SendMessageResult?,
    ) as $Val);
  }

  /// Create a copy of SendMessageData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SendMessageResultCopyWith<$Res>? get sendMessage {
    if (_value.sendMessage == null) {
      return null;
    }

    return $SendMessageResultCopyWith<$Res>(_value.sendMessage!, (value) {
      return _then(_value.copyWith(sendMessage: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SendMessageDataImplCopyWith<$Res>
    implements $SendMessageDataCopyWith<$Res> {
  factory _$$SendMessageDataImplCopyWith(_$SendMessageDataImpl value,
          $Res Function(_$SendMessageDataImpl) then) =
      __$$SendMessageDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SendMessageResult? sendMessage});

  @override
  $SendMessageResultCopyWith<$Res>? get sendMessage;
}

/// @nodoc
class __$$SendMessageDataImplCopyWithImpl<$Res>
    extends _$SendMessageDataCopyWithImpl<$Res, _$SendMessageDataImpl>
    implements _$$SendMessageDataImplCopyWith<$Res> {
  __$$SendMessageDataImplCopyWithImpl(
      _$SendMessageDataImpl _value, $Res Function(_$SendMessageDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of SendMessageData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sendMessage = freezed,
  }) {
    return _then(_$SendMessageDataImpl(
      sendMessage: freezed == sendMessage
          ? _value.sendMessage
          : sendMessage // ignore: cast_nullable_to_non_nullable
              as SendMessageResult?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SendMessageDataImpl implements _SendMessageData {
  const _$SendMessageDataImpl({this.sendMessage});

  factory _$SendMessageDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SendMessageDataImplFromJson(json);

  @override
  final SendMessageResult? sendMessage;

  @override
  String toString() {
    return 'SendMessageData(sendMessage: $sendMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendMessageDataImpl &&
            (identical(other.sendMessage, sendMessage) ||
                other.sendMessage == sendMessage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, sendMessage);

  /// Create a copy of SendMessageData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendMessageDataImplCopyWith<_$SendMessageDataImpl> get copyWith =>
      __$$SendMessageDataImplCopyWithImpl<_$SendMessageDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendMessageDataImplToJson(
      this,
    );
  }
}

abstract class _SendMessageData implements SendMessageData {
  const factory _SendMessageData({final SendMessageResult? sendMessage}) =
      _$SendMessageDataImpl;

  factory _SendMessageData.fromJson(Map<String, dynamic> json) =
      _$SendMessageDataImpl.fromJson;

  @override
  SendMessageResult? get sendMessage;

  /// Create a copy of SendMessageData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendMessageDataImplCopyWith<_$SendMessageDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SendMessageResult _$SendMessageResultFromJson(Map<String, dynamic> json) {
  return _SendMessageResult.fromJson(json);
}

/// @nodoc
mixin _$SendMessageResult {
  SendMessageError? get error => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;

  /// Serializes this SendMessageResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SendMessageResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SendMessageResultCopyWith<SendMessageResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendMessageResultCopyWith<$Res> {
  factory $SendMessageResultCopyWith(
          SendMessageResult value, $Res Function(SendMessageResult) then) =
      _$SendMessageResultCopyWithImpl<$Res, SendMessageResult>;
  @useResult
  $Res call({SendMessageError? error, String? status});

  $SendMessageErrorCopyWith<$Res>? get error;
}

/// @nodoc
class _$SendMessageResultCopyWithImpl<$Res, $Val extends SendMessageResult>
    implements $SendMessageResultCopyWith<$Res> {
  _$SendMessageResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SendMessageResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? status = freezed,
  }) {
    return _then(_value.copyWith(
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as SendMessageError?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of SendMessageResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SendMessageErrorCopyWith<$Res>? get error {
    if (_value.error == null) {
      return null;
    }

    return $SendMessageErrorCopyWith<$Res>(_value.error!, (value) {
      return _then(_value.copyWith(error: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SendMessageResultImplCopyWith<$Res>
    implements $SendMessageResultCopyWith<$Res> {
  factory _$$SendMessageResultImplCopyWith(_$SendMessageResultImpl value,
          $Res Function(_$SendMessageResultImpl) then) =
      __$$SendMessageResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SendMessageError? error, String? status});

  @override
  $SendMessageErrorCopyWith<$Res>? get error;
}

/// @nodoc
class __$$SendMessageResultImplCopyWithImpl<$Res>
    extends _$SendMessageResultCopyWithImpl<$Res, _$SendMessageResultImpl>
    implements _$$SendMessageResultImplCopyWith<$Res> {
  __$$SendMessageResultImplCopyWithImpl(_$SendMessageResultImpl _value,
      $Res Function(_$SendMessageResultImpl) _then)
      : super(_value, _then);

  /// Create a copy of SendMessageResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? status = freezed,
  }) {
    return _then(_$SendMessageResultImpl(
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as SendMessageError?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SendMessageResultImpl implements _SendMessageResult {
  const _$SendMessageResultImpl({this.error, this.status});

  factory _$SendMessageResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$SendMessageResultImplFromJson(json);

  @override
  final SendMessageError? error;
  @override
  final String? status;

  @override
  String toString() {
    return 'SendMessageResult(error: $error, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendMessageResultImpl &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, error, status);

  /// Create a copy of SendMessageResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendMessageResultImplCopyWith<_$SendMessageResultImpl> get copyWith =>
      __$$SendMessageResultImplCopyWithImpl<_$SendMessageResultImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendMessageResultImplToJson(
      this,
    );
  }
}

abstract class _SendMessageResult implements SendMessageResult {
  const factory _SendMessageResult(
      {final SendMessageError? error,
      final String? status}) = _$SendMessageResultImpl;

  factory _SendMessageResult.fromJson(Map<String, dynamic> json) =
      _$SendMessageResultImpl.fromJson;

  @override
  SendMessageError? get error;
  @override
  String? get status;

  /// Create a copy of SendMessageResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendMessageResultImplCopyWith<_$SendMessageResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SendMessageError _$SendMessageErrorFromJson(Map<String, dynamic> json) {
  return _SendMessageError.fromJson(json);
}

/// @nodoc
mixin _$SendMessageError {
  String? get code => throw _privateConstructorUsedError;
  int? get httpStatus => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;

  /// Serializes this SendMessageError to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SendMessageError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SendMessageErrorCopyWith<SendMessageError> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendMessageErrorCopyWith<$Res> {
  factory $SendMessageErrorCopyWith(
          SendMessageError value, $Res Function(SendMessageError) then) =
      _$SendMessageErrorCopyWithImpl<$Res, SendMessageError>;
  @useResult
  $Res call({String? code, int? httpStatus, String? message});
}

/// @nodoc
class _$SendMessageErrorCopyWithImpl<$Res, $Val extends SendMessageError>
    implements $SendMessageErrorCopyWith<$Res> {
  _$SendMessageErrorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SendMessageError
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
abstract class _$$SendMessageErrorImplCopyWith<$Res>
    implements $SendMessageErrorCopyWith<$Res> {
  factory _$$SendMessageErrorImplCopyWith(_$SendMessageErrorImpl value,
          $Res Function(_$SendMessageErrorImpl) then) =
      __$$SendMessageErrorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? code, int? httpStatus, String? message});
}

/// @nodoc
class __$$SendMessageErrorImplCopyWithImpl<$Res>
    extends _$SendMessageErrorCopyWithImpl<$Res, _$SendMessageErrorImpl>
    implements _$$SendMessageErrorImplCopyWith<$Res> {
  __$$SendMessageErrorImplCopyWithImpl(_$SendMessageErrorImpl _value,
      $Res Function(_$SendMessageErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of SendMessageError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? httpStatus = freezed,
    Object? message = freezed,
  }) {
    return _then(_$SendMessageErrorImpl(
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
class _$SendMessageErrorImpl implements _SendMessageError {
  const _$SendMessageErrorImpl({this.code, this.httpStatus, this.message});

  factory _$SendMessageErrorImpl.fromJson(Map<String, dynamic> json) =>
      _$$SendMessageErrorImplFromJson(json);

  @override
  final String? code;
  @override
  final int? httpStatus;
  @override
  final String? message;

  @override
  String toString() {
    return 'SendMessageError(code: $code, httpStatus: $httpStatus, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendMessageErrorImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.httpStatus, httpStatus) ||
                other.httpStatus == httpStatus) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, httpStatus, message);

  /// Create a copy of SendMessageError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendMessageErrorImplCopyWith<_$SendMessageErrorImpl> get copyWith =>
      __$$SendMessageErrorImplCopyWithImpl<_$SendMessageErrorImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendMessageErrorImplToJson(
      this,
    );
  }
}

abstract class _SendMessageError implements SendMessageError {
  const factory _SendMessageError(
      {final String? code,
      final int? httpStatus,
      final String? message}) = _$SendMessageErrorImpl;

  factory _SendMessageError.fromJson(Map<String, dynamic> json) =
      _$SendMessageErrorImpl.fromJson;

  @override
  String? get code;
  @override
  int? get httpStatus;
  @override
  String? get message;

  /// Create a copy of SendMessageError
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendMessageErrorImplCopyWith<_$SendMessageErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
