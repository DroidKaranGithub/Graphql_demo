// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credit_purchase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CreditPurchaseResponse _$CreditPurchaseResponseFromJson(
    Map<String, dynamic> json) {
  return _CreditPurchaseResponse.fromJson(json);
}

/// @nodoc
mixin _$CreditPurchaseResponse {
  CreditPurchaseData? get data => throw _privateConstructorUsedError;

  /// Serializes this CreditPurchaseResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreditPurchaseResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreditPurchaseResponseCopyWith<CreditPurchaseResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreditPurchaseResponseCopyWith<$Res> {
  factory $CreditPurchaseResponseCopyWith(CreditPurchaseResponse value,
          $Res Function(CreditPurchaseResponse) then) =
      _$CreditPurchaseResponseCopyWithImpl<$Res, CreditPurchaseResponse>;
  @useResult
  $Res call({CreditPurchaseData? data});

  $CreditPurchaseDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$CreditPurchaseResponseCopyWithImpl<$Res,
        $Val extends CreditPurchaseResponse>
    implements $CreditPurchaseResponseCopyWith<$Res> {
  _$CreditPurchaseResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreditPurchaseResponse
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
              as CreditPurchaseData?,
    ) as $Val);
  }

  /// Create a copy of CreditPurchaseResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CreditPurchaseDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $CreditPurchaseDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CreditPurchaseResponseImplCopyWith<$Res>
    implements $CreditPurchaseResponseCopyWith<$Res> {
  factory _$$CreditPurchaseResponseImplCopyWith(
          _$CreditPurchaseResponseImpl value,
          $Res Function(_$CreditPurchaseResponseImpl) then) =
      __$$CreditPurchaseResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({CreditPurchaseData? data});

  @override
  $CreditPurchaseDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$CreditPurchaseResponseImplCopyWithImpl<$Res>
    extends _$CreditPurchaseResponseCopyWithImpl<$Res,
        _$CreditPurchaseResponseImpl>
    implements _$$CreditPurchaseResponseImplCopyWith<$Res> {
  __$$CreditPurchaseResponseImplCopyWithImpl(
      _$CreditPurchaseResponseImpl _value,
      $Res Function(_$CreditPurchaseResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreditPurchaseResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_$CreditPurchaseResponseImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as CreditPurchaseData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreditPurchaseResponseImpl implements _CreditPurchaseResponse {
  const _$CreditPurchaseResponseImpl({this.data});

  factory _$CreditPurchaseResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreditPurchaseResponseImplFromJson(json);

  @override
  final CreditPurchaseData? data;

  @override
  String toString() {
    return 'CreditPurchaseResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreditPurchaseResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of CreditPurchaseResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreditPurchaseResponseImplCopyWith<_$CreditPurchaseResponseImpl>
      get copyWith => __$$CreditPurchaseResponseImplCopyWithImpl<
          _$CreditPurchaseResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreditPurchaseResponseImplToJson(
      this,
    );
  }
}

abstract class _CreditPurchaseResponse implements CreditPurchaseResponse {
  const factory _CreditPurchaseResponse({final CreditPurchaseData? data}) =
      _$CreditPurchaseResponseImpl;

  factory _CreditPurchaseResponse.fromJson(Map<String, dynamic> json) =
      _$CreditPurchaseResponseImpl.fromJson;

  @override
  CreditPurchaseData? get data;

  /// Create a copy of CreditPurchaseResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreditPurchaseResponseImplCopyWith<_$CreditPurchaseResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CreditPurchaseData _$CreditPurchaseDataFromJson(Map<String, dynamic> json) {
  return _CreditPurchaseData.fromJson(json);
}

/// @nodoc
mixin _$CreditPurchaseData {
  @JsonKey(name: 'creditPurchase')
  CreditPurchase? get creditPurchase => throw _privateConstructorUsedError;

  /// Serializes this CreditPurchaseData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreditPurchaseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreditPurchaseDataCopyWith<CreditPurchaseData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreditPurchaseDataCopyWith<$Res> {
  factory $CreditPurchaseDataCopyWith(
          CreditPurchaseData value, $Res Function(CreditPurchaseData) then) =
      _$CreditPurchaseDataCopyWithImpl<$Res, CreditPurchaseData>;
  @useResult
  $Res call({@JsonKey(name: 'creditPurchase') CreditPurchase? creditPurchase});

  $CreditPurchaseCopyWith<$Res>? get creditPurchase;
}

/// @nodoc
class _$CreditPurchaseDataCopyWithImpl<$Res, $Val extends CreditPurchaseData>
    implements $CreditPurchaseDataCopyWith<$Res> {
  _$CreditPurchaseDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreditPurchaseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? creditPurchase = freezed,
  }) {
    return _then(_value.copyWith(
      creditPurchase: freezed == creditPurchase
          ? _value.creditPurchase
          : creditPurchase // ignore: cast_nullable_to_non_nullable
              as CreditPurchase?,
    ) as $Val);
  }

  /// Create a copy of CreditPurchaseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CreditPurchaseCopyWith<$Res>? get creditPurchase {
    if (_value.creditPurchase == null) {
      return null;
    }

    return $CreditPurchaseCopyWith<$Res>(_value.creditPurchase!, (value) {
      return _then(_value.copyWith(creditPurchase: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CreditPurchaseDataImplCopyWith<$Res>
    implements $CreditPurchaseDataCopyWith<$Res> {
  factory _$$CreditPurchaseDataImplCopyWith(_$CreditPurchaseDataImpl value,
          $Res Function(_$CreditPurchaseDataImpl) then) =
      __$$CreditPurchaseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'creditPurchase') CreditPurchase? creditPurchase});

  @override
  $CreditPurchaseCopyWith<$Res>? get creditPurchase;
}

/// @nodoc
class __$$CreditPurchaseDataImplCopyWithImpl<$Res>
    extends _$CreditPurchaseDataCopyWithImpl<$Res, _$CreditPurchaseDataImpl>
    implements _$$CreditPurchaseDataImplCopyWith<$Res> {
  __$$CreditPurchaseDataImplCopyWithImpl(_$CreditPurchaseDataImpl _value,
      $Res Function(_$CreditPurchaseDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreditPurchaseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? creditPurchase = freezed,
  }) {
    return _then(_$CreditPurchaseDataImpl(
      creditPurchase: freezed == creditPurchase
          ? _value.creditPurchase
          : creditPurchase // ignore: cast_nullable_to_non_nullable
              as CreditPurchase?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreditPurchaseDataImpl implements _CreditPurchaseData {
  const _$CreditPurchaseDataImpl(
      {@JsonKey(name: 'creditPurchase') this.creditPurchase});

  factory _$CreditPurchaseDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreditPurchaseDataImplFromJson(json);

  @override
  @JsonKey(name: 'creditPurchase')
  final CreditPurchase? creditPurchase;

  @override
  String toString() {
    return 'CreditPurchaseData(creditPurchase: $creditPurchase)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreditPurchaseDataImpl &&
            (identical(other.creditPurchase, creditPurchase) ||
                other.creditPurchase == creditPurchase));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, creditPurchase);

  /// Create a copy of CreditPurchaseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreditPurchaseDataImplCopyWith<_$CreditPurchaseDataImpl> get copyWith =>
      __$$CreditPurchaseDataImplCopyWithImpl<_$CreditPurchaseDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreditPurchaseDataImplToJson(
      this,
    );
  }
}

abstract class _CreditPurchaseData implements CreditPurchaseData {
  const factory _CreditPurchaseData(
      {@JsonKey(name: 'creditPurchase')
      final CreditPurchase? creditPurchase}) = _$CreditPurchaseDataImpl;

  factory _CreditPurchaseData.fromJson(Map<String, dynamic> json) =
      _$CreditPurchaseDataImpl.fromJson;

  @override
  @JsonKey(name: 'creditPurchase')
  CreditPurchase? get creditPurchase;

  /// Create a copy of CreditPurchaseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreditPurchaseDataImplCopyWith<_$CreditPurchaseDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreditPurchase _$CreditPurchaseFromJson(Map<String, dynamic> json) {
  return _CreditPurchase.fromJson(json);
}

/// @nodoc
mixin _$CreditPurchase {
  String? get status =>
      throw _privateConstructorUsedError; // Accepts numeric or string id; always exposed as String
  @JsonKey(fromJson: _asString, toJson: _idToJson)
  String? get transactionId => throw _privateConstructorUsedError;

  /// Serializes this CreditPurchase to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreditPurchase
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreditPurchaseCopyWith<CreditPurchase> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreditPurchaseCopyWith<$Res> {
  factory $CreditPurchaseCopyWith(
          CreditPurchase value, $Res Function(CreditPurchase) then) =
      _$CreditPurchaseCopyWithImpl<$Res, CreditPurchase>;
  @useResult
  $Res call(
      {String? status,
      @JsonKey(fromJson: _asString, toJson: _idToJson) String? transactionId});
}

/// @nodoc
class _$CreditPurchaseCopyWithImpl<$Res, $Val extends CreditPurchase>
    implements $CreditPurchaseCopyWith<$Res> {
  _$CreditPurchaseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreditPurchase
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? transactionId = freezed,
  }) {
    return _then(_value.copyWith(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreditPurchaseImplCopyWith<$Res>
    implements $CreditPurchaseCopyWith<$Res> {
  factory _$$CreditPurchaseImplCopyWith(_$CreditPurchaseImpl value,
          $Res Function(_$CreditPurchaseImpl) then) =
      __$$CreditPurchaseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? status,
      @JsonKey(fromJson: _asString, toJson: _idToJson) String? transactionId});
}

/// @nodoc
class __$$CreditPurchaseImplCopyWithImpl<$Res>
    extends _$CreditPurchaseCopyWithImpl<$Res, _$CreditPurchaseImpl>
    implements _$$CreditPurchaseImplCopyWith<$Res> {
  __$$CreditPurchaseImplCopyWithImpl(
      _$CreditPurchaseImpl _value, $Res Function(_$CreditPurchaseImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreditPurchase
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? transactionId = freezed,
  }) {
    return _then(_$CreditPurchaseImpl(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreditPurchaseImpl implements _CreditPurchase {
  const _$CreditPurchaseImpl(
      {this.status,
      @JsonKey(fromJson: _asString, toJson: _idToJson) this.transactionId});

  factory _$CreditPurchaseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreditPurchaseImplFromJson(json);

  @override
  final String? status;
// Accepts numeric or string id; always exposed as String
  @override
  @JsonKey(fromJson: _asString, toJson: _idToJson)
  final String? transactionId;

  @override
  String toString() {
    return 'CreditPurchase(status: $status, transactionId: $transactionId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreditPurchaseImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, transactionId);

  /// Create a copy of CreditPurchase
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreditPurchaseImplCopyWith<_$CreditPurchaseImpl> get copyWith =>
      __$$CreditPurchaseImplCopyWithImpl<_$CreditPurchaseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreditPurchaseImplToJson(
      this,
    );
  }
}

abstract class _CreditPurchase implements CreditPurchase {
  const factory _CreditPurchase(
      {final String? status,
      @JsonKey(fromJson: _asString, toJson: _idToJson)
      final String? transactionId}) = _$CreditPurchaseImpl;

  factory _CreditPurchase.fromJson(Map<String, dynamic> json) =
      _$CreditPurchaseImpl.fromJson;

  @override
  String? get status; // Accepts numeric or string id; always exposed as String
  @override
  @JsonKey(fromJson: _asString, toJson: _idToJson)
  String? get transactionId;

  /// Create a copy of CreditPurchase
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreditPurchaseImplCopyWith<_$CreditPurchaseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
