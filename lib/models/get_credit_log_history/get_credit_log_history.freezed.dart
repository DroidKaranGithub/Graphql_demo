// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_credit_log_history.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetCreditLogHistoryEnvelope _$GetCreditLogHistoryEnvelopeFromJson(
    Map<String, dynamic> json) {
  return _GetCreditLogHistoryEnvelope.fromJson(json);
}

/// @nodoc
mixin _$GetCreditLogHistoryEnvelope {
  GetCreditLogHistoryData? get data => throw _privateConstructorUsedError;

  /// Serializes this GetCreditLogHistoryEnvelope to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetCreditLogHistoryEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetCreditLogHistoryEnvelopeCopyWith<GetCreditLogHistoryEnvelope>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetCreditLogHistoryEnvelopeCopyWith<$Res> {
  factory $GetCreditLogHistoryEnvelopeCopyWith(
          GetCreditLogHistoryEnvelope value,
          $Res Function(GetCreditLogHistoryEnvelope) then) =
      _$GetCreditLogHistoryEnvelopeCopyWithImpl<$Res,
          GetCreditLogHistoryEnvelope>;
  @useResult
  $Res call({GetCreditLogHistoryData? data});

  $GetCreditLogHistoryDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$GetCreditLogHistoryEnvelopeCopyWithImpl<$Res,
        $Val extends GetCreditLogHistoryEnvelope>
    implements $GetCreditLogHistoryEnvelopeCopyWith<$Res> {
  _$GetCreditLogHistoryEnvelopeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetCreditLogHistoryEnvelope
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
              as GetCreditLogHistoryData?,
    ) as $Val);
  }

  /// Create a copy of GetCreditLogHistoryEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GetCreditLogHistoryDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $GetCreditLogHistoryDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetCreditLogHistoryEnvelopeImplCopyWith<$Res>
    implements $GetCreditLogHistoryEnvelopeCopyWith<$Res> {
  factory _$$GetCreditLogHistoryEnvelopeImplCopyWith(
          _$GetCreditLogHistoryEnvelopeImpl value,
          $Res Function(_$GetCreditLogHistoryEnvelopeImpl) then) =
      __$$GetCreditLogHistoryEnvelopeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({GetCreditLogHistoryData? data});

  @override
  $GetCreditLogHistoryDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$GetCreditLogHistoryEnvelopeImplCopyWithImpl<$Res>
    extends _$GetCreditLogHistoryEnvelopeCopyWithImpl<$Res,
        _$GetCreditLogHistoryEnvelopeImpl>
    implements _$$GetCreditLogHistoryEnvelopeImplCopyWith<$Res> {
  __$$GetCreditLogHistoryEnvelopeImplCopyWithImpl(
      _$GetCreditLogHistoryEnvelopeImpl _value,
      $Res Function(_$GetCreditLogHistoryEnvelopeImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetCreditLogHistoryEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_$GetCreditLogHistoryEnvelopeImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as GetCreditLogHistoryData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetCreditLogHistoryEnvelopeImpl
    implements _GetCreditLogHistoryEnvelope {
  const _$GetCreditLogHistoryEnvelopeImpl({this.data});

  factory _$GetCreditLogHistoryEnvelopeImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetCreditLogHistoryEnvelopeImplFromJson(json);

  @override
  final GetCreditLogHistoryData? data;

  @override
  String toString() {
    return 'GetCreditLogHistoryEnvelope(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetCreditLogHistoryEnvelopeImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of GetCreditLogHistoryEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetCreditLogHistoryEnvelopeImplCopyWith<_$GetCreditLogHistoryEnvelopeImpl>
      get copyWith => __$$GetCreditLogHistoryEnvelopeImplCopyWithImpl<
          _$GetCreditLogHistoryEnvelopeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetCreditLogHistoryEnvelopeImplToJson(
      this,
    );
  }
}

abstract class _GetCreditLogHistoryEnvelope
    implements GetCreditLogHistoryEnvelope {
  const factory _GetCreditLogHistoryEnvelope(
          {final GetCreditLogHistoryData? data}) =
      _$GetCreditLogHistoryEnvelopeImpl;

  factory _GetCreditLogHistoryEnvelope.fromJson(Map<String, dynamic> json) =
      _$GetCreditLogHistoryEnvelopeImpl.fromJson;

  @override
  GetCreditLogHistoryData? get data;

  /// Create a copy of GetCreditLogHistoryEnvelope
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetCreditLogHistoryEnvelopeImplCopyWith<_$GetCreditLogHistoryEnvelopeImpl>
      get copyWith => throw _privateConstructorUsedError;
}

GetCreditLogHistoryData _$GetCreditLogHistoryDataFromJson(
    Map<String, dynamic> json) {
  return _GetCreditLogHistoryData.fromJson(json);
}

/// @nodoc
mixin _$GetCreditLogHistoryData {
  GetCreditLogHistory? get getCreditLogHistory =>
      throw _privateConstructorUsedError;

  /// Serializes this GetCreditLogHistoryData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetCreditLogHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetCreditLogHistoryDataCopyWith<GetCreditLogHistoryData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetCreditLogHistoryDataCopyWith<$Res> {
  factory $GetCreditLogHistoryDataCopyWith(GetCreditLogHistoryData value,
          $Res Function(GetCreditLogHistoryData) then) =
      _$GetCreditLogHistoryDataCopyWithImpl<$Res, GetCreditLogHistoryData>;
  @useResult
  $Res call({GetCreditLogHistory? getCreditLogHistory});

  $GetCreditLogHistoryCopyWith<$Res>? get getCreditLogHistory;
}

/// @nodoc
class _$GetCreditLogHistoryDataCopyWithImpl<$Res,
        $Val extends GetCreditLogHistoryData>
    implements $GetCreditLogHistoryDataCopyWith<$Res> {
  _$GetCreditLogHistoryDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetCreditLogHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getCreditLogHistory = freezed,
  }) {
    return _then(_value.copyWith(
      getCreditLogHistory: freezed == getCreditLogHistory
          ? _value.getCreditLogHistory
          : getCreditLogHistory // ignore: cast_nullable_to_non_nullable
              as GetCreditLogHistory?,
    ) as $Val);
  }

  /// Create a copy of GetCreditLogHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GetCreditLogHistoryCopyWith<$Res>? get getCreditLogHistory {
    if (_value.getCreditLogHistory == null) {
      return null;
    }

    return $GetCreditLogHistoryCopyWith<$Res>(_value.getCreditLogHistory!,
        (value) {
      return _then(_value.copyWith(getCreditLogHistory: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetCreditLogHistoryDataImplCopyWith<$Res>
    implements $GetCreditLogHistoryDataCopyWith<$Res> {
  factory _$$GetCreditLogHistoryDataImplCopyWith(
          _$GetCreditLogHistoryDataImpl value,
          $Res Function(_$GetCreditLogHistoryDataImpl) then) =
      __$$GetCreditLogHistoryDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({GetCreditLogHistory? getCreditLogHistory});

  @override
  $GetCreditLogHistoryCopyWith<$Res>? get getCreditLogHistory;
}

/// @nodoc
class __$$GetCreditLogHistoryDataImplCopyWithImpl<$Res>
    extends _$GetCreditLogHistoryDataCopyWithImpl<$Res,
        _$GetCreditLogHistoryDataImpl>
    implements _$$GetCreditLogHistoryDataImplCopyWith<$Res> {
  __$$GetCreditLogHistoryDataImplCopyWithImpl(
      _$GetCreditLogHistoryDataImpl _value,
      $Res Function(_$GetCreditLogHistoryDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetCreditLogHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getCreditLogHistory = freezed,
  }) {
    return _then(_$GetCreditLogHistoryDataImpl(
      getCreditLogHistory: freezed == getCreditLogHistory
          ? _value.getCreditLogHistory
          : getCreditLogHistory // ignore: cast_nullable_to_non_nullable
              as GetCreditLogHistory?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetCreditLogHistoryDataImpl implements _GetCreditLogHistoryData {
  const _$GetCreditLogHistoryDataImpl({this.getCreditLogHistory});

  factory _$GetCreditLogHistoryDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetCreditLogHistoryDataImplFromJson(json);

  @override
  final GetCreditLogHistory? getCreditLogHistory;

  @override
  String toString() {
    return 'GetCreditLogHistoryData(getCreditLogHistory: $getCreditLogHistory)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetCreditLogHistoryDataImpl &&
            (identical(other.getCreditLogHistory, getCreditLogHistory) ||
                other.getCreditLogHistory == getCreditLogHistory));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, getCreditLogHistory);

  /// Create a copy of GetCreditLogHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetCreditLogHistoryDataImplCopyWith<_$GetCreditLogHistoryDataImpl>
      get copyWith => __$$GetCreditLogHistoryDataImplCopyWithImpl<
          _$GetCreditLogHistoryDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetCreditLogHistoryDataImplToJson(
      this,
    );
  }
}

abstract class _GetCreditLogHistoryData implements GetCreditLogHistoryData {
  const factory _GetCreditLogHistoryData(
          {final GetCreditLogHistory? getCreditLogHistory}) =
      _$GetCreditLogHistoryDataImpl;

  factory _GetCreditLogHistoryData.fromJson(Map<String, dynamic> json) =
      _$GetCreditLogHistoryDataImpl.fromJson;

  @override
  GetCreditLogHistory? get getCreditLogHistory;

  /// Create a copy of GetCreditLogHistoryData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetCreditLogHistoryDataImplCopyWith<_$GetCreditLogHistoryDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

GetCreditLogHistory _$GetCreditLogHistoryFromJson(Map<String, dynamic> json) {
  return _GetCreditLogHistory.fromJson(json);
}

/// @nodoc
mixin _$GetCreditLogHistory {
  List<CreditLog>? get logs => throw _privateConstructorUsedError;
  int? get remainingCredits => throw _privateConstructorUsedError;

  /// Serializes this GetCreditLogHistory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetCreditLogHistory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetCreditLogHistoryCopyWith<GetCreditLogHistory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetCreditLogHistoryCopyWith<$Res> {
  factory $GetCreditLogHistoryCopyWith(
          GetCreditLogHistory value, $Res Function(GetCreditLogHistory) then) =
      _$GetCreditLogHistoryCopyWithImpl<$Res, GetCreditLogHistory>;
  @useResult
  $Res call({List<CreditLog>? logs, int? remainingCredits});
}

/// @nodoc
class _$GetCreditLogHistoryCopyWithImpl<$Res, $Val extends GetCreditLogHistory>
    implements $GetCreditLogHistoryCopyWith<$Res> {
  _$GetCreditLogHistoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetCreditLogHistory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? logs = freezed,
    Object? remainingCredits = freezed,
  }) {
    return _then(_value.copyWith(
      logs: freezed == logs
          ? _value.logs
          : logs // ignore: cast_nullable_to_non_nullable
              as List<CreditLog>?,
      remainingCredits: freezed == remainingCredits
          ? _value.remainingCredits
          : remainingCredits // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetCreditLogHistoryImplCopyWith<$Res>
    implements $GetCreditLogHistoryCopyWith<$Res> {
  factory _$$GetCreditLogHistoryImplCopyWith(_$GetCreditLogHistoryImpl value,
          $Res Function(_$GetCreditLogHistoryImpl) then) =
      __$$GetCreditLogHistoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<CreditLog>? logs, int? remainingCredits});
}

/// @nodoc
class __$$GetCreditLogHistoryImplCopyWithImpl<$Res>
    extends _$GetCreditLogHistoryCopyWithImpl<$Res, _$GetCreditLogHistoryImpl>
    implements _$$GetCreditLogHistoryImplCopyWith<$Res> {
  __$$GetCreditLogHistoryImplCopyWithImpl(_$GetCreditLogHistoryImpl _value,
      $Res Function(_$GetCreditLogHistoryImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetCreditLogHistory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? logs = freezed,
    Object? remainingCredits = freezed,
  }) {
    return _then(_$GetCreditLogHistoryImpl(
      logs: freezed == logs
          ? _value._logs
          : logs // ignore: cast_nullable_to_non_nullable
              as List<CreditLog>?,
      remainingCredits: freezed == remainingCredits
          ? _value.remainingCredits
          : remainingCredits // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetCreditLogHistoryImpl implements _GetCreditLogHistory {
  const _$GetCreditLogHistoryImpl(
      {final List<CreditLog>? logs, this.remainingCredits})
      : _logs = logs;

  factory _$GetCreditLogHistoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetCreditLogHistoryImplFromJson(json);

  final List<CreditLog>? _logs;
  @override
  List<CreditLog>? get logs {
    final value = _logs;
    if (value == null) return null;
    if (_logs is EqualUnmodifiableListView) return _logs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final int? remainingCredits;

  @override
  String toString() {
    return 'GetCreditLogHistory(logs: $logs, remainingCredits: $remainingCredits)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetCreditLogHistoryImpl &&
            const DeepCollectionEquality().equals(other._logs, _logs) &&
            (identical(other.remainingCredits, remainingCredits) ||
                other.remainingCredits == remainingCredits));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_logs), remainingCredits);

  /// Create a copy of GetCreditLogHistory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetCreditLogHistoryImplCopyWith<_$GetCreditLogHistoryImpl> get copyWith =>
      __$$GetCreditLogHistoryImplCopyWithImpl<_$GetCreditLogHistoryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetCreditLogHistoryImplToJson(
      this,
    );
  }
}

abstract class _GetCreditLogHistory implements GetCreditLogHistory {
  const factory _GetCreditLogHistory(
      {final List<CreditLog>? logs,
      final int? remainingCredits}) = _$GetCreditLogHistoryImpl;

  factory _GetCreditLogHistory.fromJson(Map<String, dynamic> json) =
      _$GetCreditLogHistoryImpl.fromJson;

  @override
  List<CreditLog>? get logs;
  @override
  int? get remainingCredits;

  /// Create a copy of GetCreditLogHistory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetCreditLogHistoryImplCopyWith<_$GetCreditLogHistoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreditLog _$CreditLogFromJson(Map<String, dynamic> json) {
  return _CreditLog.fromJson(json);
}

/// @nodoc
mixin _$CreditLog {
  double? get amount => throw _privateConstructorUsedError;
  String? get chatSessionId => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  int? get creditsChanged => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get id => throw _privateConstructorUsedError;
  String? get logType => throw _privateConstructorUsedError; // e.g. "PURCHASE"
  int? get remainingCredits => throw _privateConstructorUsedError;
  String? get transactionId => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;

  /// Serializes this CreditLog to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreditLog
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreditLogCopyWith<CreditLog> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreditLogCopyWith<$Res> {
  factory $CreditLogCopyWith(CreditLog value, $Res Function(CreditLog) then) =
      _$CreditLogCopyWithImpl<$Res, CreditLog>;
  @useResult
  $Res call(
      {double? amount,
      String? chatSessionId,
      DateTime? createdAt,
      int? creditsChanged,
      String? currency,
      String? description,
      String? id,
      String? logType,
      int? remainingCredits,
      String? transactionId,
      String? userId});
}

/// @nodoc
class _$CreditLogCopyWithImpl<$Res, $Val extends CreditLog>
    implements $CreditLogCopyWith<$Res> {
  _$CreditLogCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreditLog
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? chatSessionId = freezed,
    Object? createdAt = freezed,
    Object? creditsChanged = freezed,
    Object? currency = freezed,
    Object? description = freezed,
    Object? id = freezed,
    Object? logType = freezed,
    Object? remainingCredits = freezed,
    Object? transactionId = freezed,
    Object? userId = freezed,
  }) {
    return _then(_value.copyWith(
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double?,
      chatSessionId: freezed == chatSessionId
          ? _value.chatSessionId
          : chatSessionId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      creditsChanged: freezed == creditsChanged
          ? _value.creditsChanged
          : creditsChanged // ignore: cast_nullable_to_non_nullable
              as int?,
      currency: freezed == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      logType: freezed == logType
          ? _value.logType
          : logType // ignore: cast_nullable_to_non_nullable
              as String?,
      remainingCredits: freezed == remainingCredits
          ? _value.remainingCredits
          : remainingCredits // ignore: cast_nullable_to_non_nullable
              as int?,
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreditLogImplCopyWith<$Res>
    implements $CreditLogCopyWith<$Res> {
  factory _$$CreditLogImplCopyWith(
          _$CreditLogImpl value, $Res Function(_$CreditLogImpl) then) =
      __$$CreditLogImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double? amount,
      String? chatSessionId,
      DateTime? createdAt,
      int? creditsChanged,
      String? currency,
      String? description,
      String? id,
      String? logType,
      int? remainingCredits,
      String? transactionId,
      String? userId});
}

/// @nodoc
class __$$CreditLogImplCopyWithImpl<$Res>
    extends _$CreditLogCopyWithImpl<$Res, _$CreditLogImpl>
    implements _$$CreditLogImplCopyWith<$Res> {
  __$$CreditLogImplCopyWithImpl(
      _$CreditLogImpl _value, $Res Function(_$CreditLogImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreditLog
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? chatSessionId = freezed,
    Object? createdAt = freezed,
    Object? creditsChanged = freezed,
    Object? currency = freezed,
    Object? description = freezed,
    Object? id = freezed,
    Object? logType = freezed,
    Object? remainingCredits = freezed,
    Object? transactionId = freezed,
    Object? userId = freezed,
  }) {
    return _then(_$CreditLogImpl(
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double?,
      chatSessionId: freezed == chatSessionId
          ? _value.chatSessionId
          : chatSessionId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      creditsChanged: freezed == creditsChanged
          ? _value.creditsChanged
          : creditsChanged // ignore: cast_nullable_to_non_nullable
              as int?,
      currency: freezed == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      logType: freezed == logType
          ? _value.logType
          : logType // ignore: cast_nullable_to_non_nullable
              as String?,
      remainingCredits: freezed == remainingCredits
          ? _value.remainingCredits
          : remainingCredits // ignore: cast_nullable_to_non_nullable
              as int?,
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreditLogImpl implements _CreditLog {
  const _$CreditLogImpl(
      {this.amount,
      this.chatSessionId,
      this.createdAt,
      this.creditsChanged,
      this.currency,
      this.description,
      this.id,
      this.logType,
      this.remainingCredits,
      this.transactionId,
      this.userId});

  factory _$CreditLogImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreditLogImplFromJson(json);

  @override
  final double? amount;
  @override
  final String? chatSessionId;
  @override
  final DateTime? createdAt;
  @override
  final int? creditsChanged;
  @override
  final String? currency;
  @override
  final String? description;
  @override
  final String? id;
  @override
  final String? logType;
// e.g. "PURCHASE"
  @override
  final int? remainingCredits;
  @override
  final String? transactionId;
  @override
  final String? userId;

  @override
  String toString() {
    return 'CreditLog(amount: $amount, chatSessionId: $chatSessionId, createdAt: $createdAt, creditsChanged: $creditsChanged, currency: $currency, description: $description, id: $id, logType: $logType, remainingCredits: $remainingCredits, transactionId: $transactionId, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreditLogImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.chatSessionId, chatSessionId) ||
                other.chatSessionId == chatSessionId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.creditsChanged, creditsChanged) ||
                other.creditsChanged == creditsChanged) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.logType, logType) || other.logType == logType) &&
            (identical(other.remainingCredits, remainingCredits) ||
                other.remainingCredits == remainingCredits) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      amount,
      chatSessionId,
      createdAt,
      creditsChanged,
      currency,
      description,
      id,
      logType,
      remainingCredits,
      transactionId,
      userId);

  /// Create a copy of CreditLog
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreditLogImplCopyWith<_$CreditLogImpl> get copyWith =>
      __$$CreditLogImplCopyWithImpl<_$CreditLogImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreditLogImplToJson(
      this,
    );
  }
}

abstract class _CreditLog implements CreditLog {
  const factory _CreditLog(
      {final double? amount,
      final String? chatSessionId,
      final DateTime? createdAt,
      final int? creditsChanged,
      final String? currency,
      final String? description,
      final String? id,
      final String? logType,
      final int? remainingCredits,
      final String? transactionId,
      final String? userId}) = _$CreditLogImpl;

  factory _CreditLog.fromJson(Map<String, dynamic> json) =
      _$CreditLogImpl.fromJson;

  @override
  double? get amount;
  @override
  String? get chatSessionId;
  @override
  DateTime? get createdAt;
  @override
  int? get creditsChanged;
  @override
  String? get currency;
  @override
  String? get description;
  @override
  String? get id;
  @override
  String? get logType; // e.g. "PURCHASE"
  @override
  int? get remainingCredits;
  @override
  String? get transactionId;
  @override
  String? get userId;

  /// Create a copy of CreditLog
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreditLogImplCopyWith<_$CreditLogImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
