// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_influencer_subscription_plans.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetInfluencerSubscriptionPlans _$GetInfluencerSubscriptionPlansFromJson(
    Map<String, dynamic> json) {
  return _GetInfluencerSubscriptionPlans.fromJson(json);
}

/// @nodoc
mixin _$GetInfluencerSubscriptionPlans {
  GetInfluencerSubscriptionPlansData? get data =>
      throw _privateConstructorUsedError;

  /// Serializes this GetInfluencerSubscriptionPlans to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetInfluencerSubscriptionPlans
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetInfluencerSubscriptionPlansCopyWith<GetInfluencerSubscriptionPlans>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetInfluencerSubscriptionPlansCopyWith<$Res> {
  factory $GetInfluencerSubscriptionPlansCopyWith(
          GetInfluencerSubscriptionPlans value,
          $Res Function(GetInfluencerSubscriptionPlans) then) =
      _$GetInfluencerSubscriptionPlansCopyWithImpl<$Res,
          GetInfluencerSubscriptionPlans>;
  @useResult
  $Res call({GetInfluencerSubscriptionPlansData? data});

  $GetInfluencerSubscriptionPlansDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$GetInfluencerSubscriptionPlansCopyWithImpl<$Res,
        $Val extends GetInfluencerSubscriptionPlans>
    implements $GetInfluencerSubscriptionPlansCopyWith<$Res> {
  _$GetInfluencerSubscriptionPlansCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetInfluencerSubscriptionPlans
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
              as GetInfluencerSubscriptionPlansData?,
    ) as $Val);
  }

  /// Create a copy of GetInfluencerSubscriptionPlans
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GetInfluencerSubscriptionPlansDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $GetInfluencerSubscriptionPlansDataCopyWith<$Res>(_value.data!,
        (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetInfluencerSubscriptionPlansImplCopyWith<$Res>
    implements $GetInfluencerSubscriptionPlansCopyWith<$Res> {
  factory _$$GetInfluencerSubscriptionPlansImplCopyWith(
          _$GetInfluencerSubscriptionPlansImpl value,
          $Res Function(_$GetInfluencerSubscriptionPlansImpl) then) =
      __$$GetInfluencerSubscriptionPlansImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({GetInfluencerSubscriptionPlansData? data});

  @override
  $GetInfluencerSubscriptionPlansDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$GetInfluencerSubscriptionPlansImplCopyWithImpl<$Res>
    extends _$GetInfluencerSubscriptionPlansCopyWithImpl<$Res,
        _$GetInfluencerSubscriptionPlansImpl>
    implements _$$GetInfluencerSubscriptionPlansImplCopyWith<$Res> {
  __$$GetInfluencerSubscriptionPlansImplCopyWithImpl(
      _$GetInfluencerSubscriptionPlansImpl _value,
      $Res Function(_$GetInfluencerSubscriptionPlansImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetInfluencerSubscriptionPlans
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_$GetInfluencerSubscriptionPlansImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as GetInfluencerSubscriptionPlansData?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$GetInfluencerSubscriptionPlansImpl
    implements _GetInfluencerSubscriptionPlans {
  const _$GetInfluencerSubscriptionPlansImpl({this.data});

  factory _$GetInfluencerSubscriptionPlansImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetInfluencerSubscriptionPlansImplFromJson(json);

  @override
  final GetInfluencerSubscriptionPlansData? data;

  @override
  String toString() {
    return 'GetInfluencerSubscriptionPlans(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetInfluencerSubscriptionPlansImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of GetInfluencerSubscriptionPlans
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetInfluencerSubscriptionPlansImplCopyWith<
          _$GetInfluencerSubscriptionPlansImpl>
      get copyWith => __$$GetInfluencerSubscriptionPlansImplCopyWithImpl<
          _$GetInfluencerSubscriptionPlansImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetInfluencerSubscriptionPlansImplToJson(
      this,
    );
  }
}

abstract class _GetInfluencerSubscriptionPlans
    implements GetInfluencerSubscriptionPlans {
  const factory _GetInfluencerSubscriptionPlans(
          {final GetInfluencerSubscriptionPlansData? data}) =
      _$GetInfluencerSubscriptionPlansImpl;

  factory _GetInfluencerSubscriptionPlans.fromJson(Map<String, dynamic> json) =
      _$GetInfluencerSubscriptionPlansImpl.fromJson;

  @override
  GetInfluencerSubscriptionPlansData? get data;

  /// Create a copy of GetInfluencerSubscriptionPlans
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetInfluencerSubscriptionPlansImplCopyWith<
          _$GetInfluencerSubscriptionPlansImpl>
      get copyWith => throw _privateConstructorUsedError;
}

GetInfluencerSubscriptionPlansData _$GetInfluencerSubscriptionPlansDataFromJson(
    Map<String, dynamic> json) {
  return _GetInfluencerSubscriptionPlansData.fromJson(json);
}

/// @nodoc
mixin _$GetInfluencerSubscriptionPlansData {
  List<InfluencerSubscriptionPlan>? get getInfluencerSubscriptionPlans =>
      throw _privateConstructorUsedError;

  /// Serializes this GetInfluencerSubscriptionPlansData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetInfluencerSubscriptionPlansData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetInfluencerSubscriptionPlansDataCopyWith<
          GetInfluencerSubscriptionPlansData>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetInfluencerSubscriptionPlansDataCopyWith<$Res> {
  factory $GetInfluencerSubscriptionPlansDataCopyWith(
          GetInfluencerSubscriptionPlansData value,
          $Res Function(GetInfluencerSubscriptionPlansData) then) =
      _$GetInfluencerSubscriptionPlansDataCopyWithImpl<$Res,
          GetInfluencerSubscriptionPlansData>;
  @useResult
  $Res call({List<InfluencerSubscriptionPlan>? getInfluencerSubscriptionPlans});
}

/// @nodoc
class _$GetInfluencerSubscriptionPlansDataCopyWithImpl<$Res,
        $Val extends GetInfluencerSubscriptionPlansData>
    implements $GetInfluencerSubscriptionPlansDataCopyWith<$Res> {
  _$GetInfluencerSubscriptionPlansDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetInfluencerSubscriptionPlansData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getInfluencerSubscriptionPlans = freezed,
  }) {
    return _then(_value.copyWith(
      getInfluencerSubscriptionPlans: freezed == getInfluencerSubscriptionPlans
          ? _value.getInfluencerSubscriptionPlans
          : getInfluencerSubscriptionPlans // ignore: cast_nullable_to_non_nullable
              as List<InfluencerSubscriptionPlan>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetInfluencerSubscriptionPlansDataImplCopyWith<$Res>
    implements $GetInfluencerSubscriptionPlansDataCopyWith<$Res> {
  factory _$$GetInfluencerSubscriptionPlansDataImplCopyWith(
          _$GetInfluencerSubscriptionPlansDataImpl value,
          $Res Function(_$GetInfluencerSubscriptionPlansDataImpl) then) =
      __$$GetInfluencerSubscriptionPlansDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<InfluencerSubscriptionPlan>? getInfluencerSubscriptionPlans});
}

/// @nodoc
class __$$GetInfluencerSubscriptionPlansDataImplCopyWithImpl<$Res>
    extends _$GetInfluencerSubscriptionPlansDataCopyWithImpl<$Res,
        _$GetInfluencerSubscriptionPlansDataImpl>
    implements _$$GetInfluencerSubscriptionPlansDataImplCopyWith<$Res> {
  __$$GetInfluencerSubscriptionPlansDataImplCopyWithImpl(
      _$GetInfluencerSubscriptionPlansDataImpl _value,
      $Res Function(_$GetInfluencerSubscriptionPlansDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetInfluencerSubscriptionPlansData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getInfluencerSubscriptionPlans = freezed,
  }) {
    return _then(_$GetInfluencerSubscriptionPlansDataImpl(
      getInfluencerSubscriptionPlans: freezed == getInfluencerSubscriptionPlans
          ? _value._getInfluencerSubscriptionPlans
          : getInfluencerSubscriptionPlans // ignore: cast_nullable_to_non_nullable
              as List<InfluencerSubscriptionPlan>?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$GetInfluencerSubscriptionPlansDataImpl
    implements _GetInfluencerSubscriptionPlansData {
  const _$GetInfluencerSubscriptionPlansDataImpl(
      {final List<InfluencerSubscriptionPlan>? getInfluencerSubscriptionPlans})
      : _getInfluencerSubscriptionPlans = getInfluencerSubscriptionPlans;

  factory _$GetInfluencerSubscriptionPlansDataImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetInfluencerSubscriptionPlansDataImplFromJson(json);

  final List<InfluencerSubscriptionPlan>? _getInfluencerSubscriptionPlans;
  @override
  List<InfluencerSubscriptionPlan>? get getInfluencerSubscriptionPlans {
    final value = _getInfluencerSubscriptionPlans;
    if (value == null) return null;
    if (_getInfluencerSubscriptionPlans is EqualUnmodifiableListView)
      return _getInfluencerSubscriptionPlans;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'GetInfluencerSubscriptionPlansData(getInfluencerSubscriptionPlans: $getInfluencerSubscriptionPlans)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetInfluencerSubscriptionPlansDataImpl &&
            const DeepCollectionEquality().equals(
                other._getInfluencerSubscriptionPlans,
                _getInfluencerSubscriptionPlans));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_getInfluencerSubscriptionPlans));

  /// Create a copy of GetInfluencerSubscriptionPlansData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetInfluencerSubscriptionPlansDataImplCopyWith<
          _$GetInfluencerSubscriptionPlansDataImpl>
      get copyWith => __$$GetInfluencerSubscriptionPlansDataImplCopyWithImpl<
          _$GetInfluencerSubscriptionPlansDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetInfluencerSubscriptionPlansDataImplToJson(
      this,
    );
  }
}

abstract class _GetInfluencerSubscriptionPlansData
    implements GetInfluencerSubscriptionPlansData {
  const factory _GetInfluencerSubscriptionPlansData(
          {final List<InfluencerSubscriptionPlan>?
              getInfluencerSubscriptionPlans}) =
      _$GetInfluencerSubscriptionPlansDataImpl;

  factory _GetInfluencerSubscriptionPlansData.fromJson(
          Map<String, dynamic> json) =
      _$GetInfluencerSubscriptionPlansDataImpl.fromJson;

  @override
  List<InfluencerSubscriptionPlan>? get getInfluencerSubscriptionPlans;

  /// Create a copy of GetInfluencerSubscriptionPlansData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetInfluencerSubscriptionPlansDataImplCopyWith<
          _$GetInfluencerSubscriptionPlansDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InfluencerSubscriptionPlan _$InfluencerSubscriptionPlanFromJson(
    Map<String, dynamic> json) {
  return _InfluencerSubscriptionPlan.fromJson(json);
}

/// @nodoc
mixin _$InfluencerSubscriptionPlan {
  bool? get active => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  String? get id => throw _privateConstructorUsedError;
  String? get influencerId =>
      throw _privateConstructorUsedError; // May come as 10 or 10.0 or string — keep nullable.
  @JsonKey(fromJson: _toDoubleN, toJson: _doubleToNumN)
  double? get planAmount => throw _privateConstructorUsedError;
  String? get planCurrency => throw _privateConstructorUsedError;
  String? get planFrequency => throw _privateConstructorUsedError;
  String? get planName => throw _privateConstructorUsedError;
  String? get stripePriceId => throw _privateConstructorUsedError;
  int? get subscriptionPlanId => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this InfluencerSubscriptionPlan to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InfluencerSubscriptionPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InfluencerSubscriptionPlanCopyWith<InfluencerSubscriptionPlan>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InfluencerSubscriptionPlanCopyWith<$Res> {
  factory $InfluencerSubscriptionPlanCopyWith(InfluencerSubscriptionPlan value,
          $Res Function(InfluencerSubscriptionPlan) then) =
      _$InfluencerSubscriptionPlanCopyWithImpl<$Res,
          InfluencerSubscriptionPlan>;
  @useResult
  $Res call(
      {bool? active,
      DateTime? createdAt,
      String? id,
      String? influencerId,
      @JsonKey(fromJson: _toDoubleN, toJson: _doubleToNumN) double? planAmount,
      String? planCurrency,
      String? planFrequency,
      String? planName,
      String? stripePriceId,
      int? subscriptionPlanId,
      DateTime? updatedAt});
}

/// @nodoc
class _$InfluencerSubscriptionPlanCopyWithImpl<$Res,
        $Val extends InfluencerSubscriptionPlan>
    implements $InfluencerSubscriptionPlanCopyWith<$Res> {
  _$InfluencerSubscriptionPlanCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InfluencerSubscriptionPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? active = freezed,
    Object? createdAt = freezed,
    Object? id = freezed,
    Object? influencerId = freezed,
    Object? planAmount = freezed,
    Object? planCurrency = freezed,
    Object? planFrequency = freezed,
    Object? planName = freezed,
    Object? stripePriceId = freezed,
    Object? subscriptionPlanId = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      active: freezed == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      influencerId: freezed == influencerId
          ? _value.influencerId
          : influencerId // ignore: cast_nullable_to_non_nullable
              as String?,
      planAmount: freezed == planAmount
          ? _value.planAmount
          : planAmount // ignore: cast_nullable_to_non_nullable
              as double?,
      planCurrency: freezed == planCurrency
          ? _value.planCurrency
          : planCurrency // ignore: cast_nullable_to_non_nullable
              as String?,
      planFrequency: freezed == planFrequency
          ? _value.planFrequency
          : planFrequency // ignore: cast_nullable_to_non_nullable
              as String?,
      planName: freezed == planName
          ? _value.planName
          : planName // ignore: cast_nullable_to_non_nullable
              as String?,
      stripePriceId: freezed == stripePriceId
          ? _value.stripePriceId
          : stripePriceId // ignore: cast_nullable_to_non_nullable
              as String?,
      subscriptionPlanId: freezed == subscriptionPlanId
          ? _value.subscriptionPlanId
          : subscriptionPlanId // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InfluencerSubscriptionPlanImplCopyWith<$Res>
    implements $InfluencerSubscriptionPlanCopyWith<$Res> {
  factory _$$InfluencerSubscriptionPlanImplCopyWith(
          _$InfluencerSubscriptionPlanImpl value,
          $Res Function(_$InfluencerSubscriptionPlanImpl) then) =
      __$$InfluencerSubscriptionPlanImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool? active,
      DateTime? createdAt,
      String? id,
      String? influencerId,
      @JsonKey(fromJson: _toDoubleN, toJson: _doubleToNumN) double? planAmount,
      String? planCurrency,
      String? planFrequency,
      String? planName,
      String? stripePriceId,
      int? subscriptionPlanId,
      DateTime? updatedAt});
}

/// @nodoc
class __$$InfluencerSubscriptionPlanImplCopyWithImpl<$Res>
    extends _$InfluencerSubscriptionPlanCopyWithImpl<$Res,
        _$InfluencerSubscriptionPlanImpl>
    implements _$$InfluencerSubscriptionPlanImplCopyWith<$Res> {
  __$$InfluencerSubscriptionPlanImplCopyWithImpl(
      _$InfluencerSubscriptionPlanImpl _value,
      $Res Function(_$InfluencerSubscriptionPlanImpl) _then)
      : super(_value, _then);

  /// Create a copy of InfluencerSubscriptionPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? active = freezed,
    Object? createdAt = freezed,
    Object? id = freezed,
    Object? influencerId = freezed,
    Object? planAmount = freezed,
    Object? planCurrency = freezed,
    Object? planFrequency = freezed,
    Object? planName = freezed,
    Object? stripePriceId = freezed,
    Object? subscriptionPlanId = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$InfluencerSubscriptionPlanImpl(
      active: freezed == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      influencerId: freezed == influencerId
          ? _value.influencerId
          : influencerId // ignore: cast_nullable_to_non_nullable
              as String?,
      planAmount: freezed == planAmount
          ? _value.planAmount
          : planAmount // ignore: cast_nullable_to_non_nullable
              as double?,
      planCurrency: freezed == planCurrency
          ? _value.planCurrency
          : planCurrency // ignore: cast_nullable_to_non_nullable
              as String?,
      planFrequency: freezed == planFrequency
          ? _value.planFrequency
          : planFrequency // ignore: cast_nullable_to_non_nullable
              as String?,
      planName: freezed == planName
          ? _value.planName
          : planName // ignore: cast_nullable_to_non_nullable
              as String?,
      stripePriceId: freezed == stripePriceId
          ? _value.stripePriceId
          : stripePriceId // ignore: cast_nullable_to_non_nullable
              as String?,
      subscriptionPlanId: freezed == subscriptionPlanId
          ? _value.subscriptionPlanId
          : subscriptionPlanId // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InfluencerSubscriptionPlanImpl implements _InfluencerSubscriptionPlan {
  const _$InfluencerSubscriptionPlanImpl(
      {this.active,
      this.createdAt,
      this.id,
      this.influencerId,
      @JsonKey(fromJson: _toDoubleN, toJson: _doubleToNumN) this.planAmount,
      this.planCurrency,
      this.planFrequency,
      this.planName,
      this.stripePriceId,
      this.subscriptionPlanId,
      this.updatedAt});

  factory _$InfluencerSubscriptionPlanImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InfluencerSubscriptionPlanImplFromJson(json);

  @override
  final bool? active;
  @override
  final DateTime? createdAt;
  @override
  final String? id;
  @override
  final String? influencerId;
// May come as 10 or 10.0 or string — keep nullable.
  @override
  @JsonKey(fromJson: _toDoubleN, toJson: _doubleToNumN)
  final double? planAmount;
  @override
  final String? planCurrency;
  @override
  final String? planFrequency;
  @override
  final String? planName;
  @override
  final String? stripePriceId;
  @override
  final int? subscriptionPlanId;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'InfluencerSubscriptionPlan(active: $active, createdAt: $createdAt, id: $id, influencerId: $influencerId, planAmount: $planAmount, planCurrency: $planCurrency, planFrequency: $planFrequency, planName: $planName, stripePriceId: $stripePriceId, subscriptionPlanId: $subscriptionPlanId, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InfluencerSubscriptionPlanImpl &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.influencerId, influencerId) ||
                other.influencerId == influencerId) &&
            (identical(other.planAmount, planAmount) ||
                other.planAmount == planAmount) &&
            (identical(other.planCurrency, planCurrency) ||
                other.planCurrency == planCurrency) &&
            (identical(other.planFrequency, planFrequency) ||
                other.planFrequency == planFrequency) &&
            (identical(other.planName, planName) ||
                other.planName == planName) &&
            (identical(other.stripePriceId, stripePriceId) ||
                other.stripePriceId == stripePriceId) &&
            (identical(other.subscriptionPlanId, subscriptionPlanId) ||
                other.subscriptionPlanId == subscriptionPlanId) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      active,
      createdAt,
      id,
      influencerId,
      planAmount,
      planCurrency,
      planFrequency,
      planName,
      stripePriceId,
      subscriptionPlanId,
      updatedAt);

  /// Create a copy of InfluencerSubscriptionPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InfluencerSubscriptionPlanImplCopyWith<_$InfluencerSubscriptionPlanImpl>
      get copyWith => __$$InfluencerSubscriptionPlanImplCopyWithImpl<
          _$InfluencerSubscriptionPlanImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InfluencerSubscriptionPlanImplToJson(
      this,
    );
  }
}

abstract class _InfluencerSubscriptionPlan
    implements InfluencerSubscriptionPlan {
  const factory _InfluencerSubscriptionPlan(
      {final bool? active,
      final DateTime? createdAt,
      final String? id,
      final String? influencerId,
      @JsonKey(fromJson: _toDoubleN, toJson: _doubleToNumN)
      final double? planAmount,
      final String? planCurrency,
      final String? planFrequency,
      final String? planName,
      final String? stripePriceId,
      final int? subscriptionPlanId,
      final DateTime? updatedAt}) = _$InfluencerSubscriptionPlanImpl;

  factory _InfluencerSubscriptionPlan.fromJson(Map<String, dynamic> json) =
      _$InfluencerSubscriptionPlanImpl.fromJson;

  @override
  bool? get active;
  @override
  DateTime? get createdAt;
  @override
  String? get id;
  @override
  String? get influencerId; // May come as 10 or 10.0 or string — keep nullable.
  @override
  @JsonKey(fromJson: _toDoubleN, toJson: _doubleToNumN)
  double? get planAmount;
  @override
  String? get planCurrency;
  @override
  String? get planFrequency;
  @override
  String? get planName;
  @override
  String? get stripePriceId;
  @override
  int? get subscriptionPlanId;
  @override
  DateTime? get updatedAt;

  /// Create a copy of InfluencerSubscriptionPlan
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InfluencerSubscriptionPlanImplCopyWith<_$InfluencerSubscriptionPlanImpl>
      get copyWith => throw _privateConstructorUsedError;
}
