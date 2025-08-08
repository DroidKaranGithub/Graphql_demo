// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_credit_plans.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ListCreditPlansResponse _$ListCreditPlansResponseFromJson(
    Map<String, dynamic> json) {
  return _ListCreditPlansResponse.fromJson(json);
}

/// @nodoc
mixin _$ListCreditPlansResponse {
  List<CreditPlan>? get listCreditPlans => throw _privateConstructorUsedError;

  /// Serializes this ListCreditPlansResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListCreditPlansResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListCreditPlansResponseCopyWith<ListCreditPlansResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListCreditPlansResponseCopyWith<$Res> {
  factory $ListCreditPlansResponseCopyWith(ListCreditPlansResponse value,
          $Res Function(ListCreditPlansResponse) then) =
      _$ListCreditPlansResponseCopyWithImpl<$Res, ListCreditPlansResponse>;
  @useResult
  $Res call({List<CreditPlan>? listCreditPlans});
}

/// @nodoc
class _$ListCreditPlansResponseCopyWithImpl<$Res,
        $Val extends ListCreditPlansResponse>
    implements $ListCreditPlansResponseCopyWith<$Res> {
  _$ListCreditPlansResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListCreditPlansResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? listCreditPlans = freezed,
  }) {
    return _then(_value.copyWith(
      listCreditPlans: freezed == listCreditPlans
          ? _value.listCreditPlans
          : listCreditPlans // ignore: cast_nullable_to_non_nullable
              as List<CreditPlan>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListCreditPlansResponseImplCopyWith<$Res>
    implements $ListCreditPlansResponseCopyWith<$Res> {
  factory _$$ListCreditPlansResponseImplCopyWith(
          _$ListCreditPlansResponseImpl value,
          $Res Function(_$ListCreditPlansResponseImpl) then) =
      __$$ListCreditPlansResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<CreditPlan>? listCreditPlans});
}

/// @nodoc
class __$$ListCreditPlansResponseImplCopyWithImpl<$Res>
    extends _$ListCreditPlansResponseCopyWithImpl<$Res,
        _$ListCreditPlansResponseImpl>
    implements _$$ListCreditPlansResponseImplCopyWith<$Res> {
  __$$ListCreditPlansResponseImplCopyWithImpl(
      _$ListCreditPlansResponseImpl _value,
      $Res Function(_$ListCreditPlansResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListCreditPlansResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? listCreditPlans = freezed,
  }) {
    return _then(_$ListCreditPlansResponseImpl(
      listCreditPlans: freezed == listCreditPlans
          ? _value._listCreditPlans
          : listCreditPlans // ignore: cast_nullable_to_non_nullable
              as List<CreditPlan>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListCreditPlansResponseImpl implements _ListCreditPlansResponse {
  const _$ListCreditPlansResponseImpl({final List<CreditPlan>? listCreditPlans})
      : _listCreditPlans = listCreditPlans;

  factory _$ListCreditPlansResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListCreditPlansResponseImplFromJson(json);

  final List<CreditPlan>? _listCreditPlans;
  @override
  List<CreditPlan>? get listCreditPlans {
    final value = _listCreditPlans;
    if (value == null) return null;
    if (_listCreditPlans is EqualUnmodifiableListView) return _listCreditPlans;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ListCreditPlansResponse(listCreditPlans: $listCreditPlans)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListCreditPlansResponseImpl &&
            const DeepCollectionEquality()
                .equals(other._listCreditPlans, _listCreditPlans));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_listCreditPlans));

  /// Create a copy of ListCreditPlansResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListCreditPlansResponseImplCopyWith<_$ListCreditPlansResponseImpl>
      get copyWith => __$$ListCreditPlansResponseImplCopyWithImpl<
          _$ListCreditPlansResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListCreditPlansResponseImplToJson(
      this,
    );
  }
}

abstract class _ListCreditPlansResponse implements ListCreditPlansResponse {
  const factory _ListCreditPlansResponse(
          {final List<CreditPlan>? listCreditPlans}) =
      _$ListCreditPlansResponseImpl;

  factory _ListCreditPlansResponse.fromJson(Map<String, dynamic> json) =
      _$ListCreditPlansResponseImpl.fromJson;

  @override
  List<CreditPlan>? get listCreditPlans;

  /// Create a copy of ListCreditPlansResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListCreditPlansResponseImplCopyWith<_$ListCreditPlansResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CreditPlan _$CreditPlanFromJson(Map<String, dynamic> json) {
  return _CreditPlan.fromJson(json);
}

/// @nodoc
mixin _$CreditPlan {
  bool? get active => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  int? get credits => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  double? get price => throw _privateConstructorUsedError;
  DateTime? get publishedAt => throw _privateConstructorUsedError;
  int? get starCount => throw _privateConstructorUsedError;
  String? get stripeProductId => throw _privateConstructorUsedError;
  bool? get trial => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this CreditPlan to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreditPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreditPlanCopyWith<CreditPlan> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreditPlanCopyWith<$Res> {
  factory $CreditPlanCopyWith(
          CreditPlan value, $Res Function(CreditPlan) then) =
      _$CreditPlanCopyWithImpl<$Res, CreditPlan>;
  @useResult
  $Res call(
      {bool? active,
      DateTime? createdAt,
      int? credits,
      String? description,
      String? id,
      String? name,
      double? price,
      DateTime? publishedAt,
      int? starCount,
      String? stripeProductId,
      bool? trial,
      DateTime? updatedAt});
}

/// @nodoc
class _$CreditPlanCopyWithImpl<$Res, $Val extends CreditPlan>
    implements $CreditPlanCopyWith<$Res> {
  _$CreditPlanCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreditPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? active = freezed,
    Object? createdAt = freezed,
    Object? credits = freezed,
    Object? description = freezed,
    Object? id = freezed,
    Object? name = freezed,
    Object? price = freezed,
    Object? publishedAt = freezed,
    Object? starCount = freezed,
    Object? stripeProductId = freezed,
    Object? trial = freezed,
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
      credits: freezed == credits
          ? _value.credits
          : credits // ignore: cast_nullable_to_non_nullable
              as int?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      publishedAt: freezed == publishedAt
          ? _value.publishedAt
          : publishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      starCount: freezed == starCount
          ? _value.starCount
          : starCount // ignore: cast_nullable_to_non_nullable
              as int?,
      stripeProductId: freezed == stripeProductId
          ? _value.stripeProductId
          : stripeProductId // ignore: cast_nullable_to_non_nullable
              as String?,
      trial: freezed == trial
          ? _value.trial
          : trial // ignore: cast_nullable_to_non_nullable
              as bool?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreditPlanImplCopyWith<$Res>
    implements $CreditPlanCopyWith<$Res> {
  factory _$$CreditPlanImplCopyWith(
          _$CreditPlanImpl value, $Res Function(_$CreditPlanImpl) then) =
      __$$CreditPlanImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool? active,
      DateTime? createdAt,
      int? credits,
      String? description,
      String? id,
      String? name,
      double? price,
      DateTime? publishedAt,
      int? starCount,
      String? stripeProductId,
      bool? trial,
      DateTime? updatedAt});
}

/// @nodoc
class __$$CreditPlanImplCopyWithImpl<$Res>
    extends _$CreditPlanCopyWithImpl<$Res, _$CreditPlanImpl>
    implements _$$CreditPlanImplCopyWith<$Res> {
  __$$CreditPlanImplCopyWithImpl(
      _$CreditPlanImpl _value, $Res Function(_$CreditPlanImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreditPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? active = freezed,
    Object? createdAt = freezed,
    Object? credits = freezed,
    Object? description = freezed,
    Object? id = freezed,
    Object? name = freezed,
    Object? price = freezed,
    Object? publishedAt = freezed,
    Object? starCount = freezed,
    Object? stripeProductId = freezed,
    Object? trial = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$CreditPlanImpl(
      active: freezed == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      credits: freezed == credits
          ? _value.credits
          : credits // ignore: cast_nullable_to_non_nullable
              as int?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      publishedAt: freezed == publishedAt
          ? _value.publishedAt
          : publishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      starCount: freezed == starCount
          ? _value.starCount
          : starCount // ignore: cast_nullable_to_non_nullable
              as int?,
      stripeProductId: freezed == stripeProductId
          ? _value.stripeProductId
          : stripeProductId // ignore: cast_nullable_to_non_nullable
              as String?,
      trial: freezed == trial
          ? _value.trial
          : trial // ignore: cast_nullable_to_non_nullable
              as bool?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreditPlanImpl implements _CreditPlan {
  const _$CreditPlanImpl(
      {this.active,
      this.createdAt,
      this.credits,
      this.description,
      this.id,
      this.name,
      this.price,
      this.publishedAt,
      this.starCount,
      this.stripeProductId,
      this.trial,
      this.updatedAt});

  factory _$CreditPlanImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreditPlanImplFromJson(json);

  @override
  final bool? active;
  @override
  final DateTime? createdAt;
  @override
  final int? credits;
  @override
  final String? description;
  @override
  final String? id;
  @override
  final String? name;
  @override
  final double? price;
  @override
  final DateTime? publishedAt;
  @override
  final int? starCount;
  @override
  final String? stripeProductId;
  @override
  final bool? trial;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'CreditPlan(active: $active, createdAt: $createdAt, credits: $credits, description: $description, id: $id, name: $name, price: $price, publishedAt: $publishedAt, starCount: $starCount, stripeProductId: $stripeProductId, trial: $trial, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreditPlanImpl &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.credits, credits) || other.credits == credits) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.publishedAt, publishedAt) ||
                other.publishedAt == publishedAt) &&
            (identical(other.starCount, starCount) ||
                other.starCount == starCount) &&
            (identical(other.stripeProductId, stripeProductId) ||
                other.stripeProductId == stripeProductId) &&
            (identical(other.trial, trial) || other.trial == trial) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      active,
      createdAt,
      credits,
      description,
      id,
      name,
      price,
      publishedAt,
      starCount,
      stripeProductId,
      trial,
      updatedAt);

  /// Create a copy of CreditPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreditPlanImplCopyWith<_$CreditPlanImpl> get copyWith =>
      __$$CreditPlanImplCopyWithImpl<_$CreditPlanImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreditPlanImplToJson(
      this,
    );
  }
}

abstract class _CreditPlan implements CreditPlan {
  const factory _CreditPlan(
      {final bool? active,
      final DateTime? createdAt,
      final int? credits,
      final String? description,
      final String? id,
      final String? name,
      final double? price,
      final DateTime? publishedAt,
      final int? starCount,
      final String? stripeProductId,
      final bool? trial,
      final DateTime? updatedAt}) = _$CreditPlanImpl;

  factory _CreditPlan.fromJson(Map<String, dynamic> json) =
      _$CreditPlanImpl.fromJson;

  @override
  bool? get active;
  @override
  DateTime? get createdAt;
  @override
  int? get credits;
  @override
  String? get description;
  @override
  String? get id;
  @override
  String? get name;
  @override
  double? get price;
  @override
  DateTime? get publishedAt;
  @override
  int? get starCount;
  @override
  String? get stripeProductId;
  @override
  bool? get trial;
  @override
  DateTime? get updatedAt;

  /// Create a copy of CreditPlan
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreditPlanImplCopyWith<_$CreditPlanImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
