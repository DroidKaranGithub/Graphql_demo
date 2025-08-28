// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_subscription.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CreateSubscription _$CreateSubscriptionFromJson(Map<String, dynamic> json) {
  return _CreateSubscription.fromJson(json);
}

/// @nodoc
mixin _$CreateSubscription {
  String? get message => throw _privateConstructorUsedError;
  Subscription? get subscription => throw _privateConstructorUsedError;
  bool? get success => throw _privateConstructorUsedError;

  /// Serializes this CreateSubscription to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateSubscription
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateSubscriptionCopyWith<CreateSubscription> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateSubscriptionCopyWith<$Res> {
  factory $CreateSubscriptionCopyWith(
          CreateSubscription value, $Res Function(CreateSubscription) then) =
      _$CreateSubscriptionCopyWithImpl<$Res, CreateSubscription>;
  @useResult
  $Res call({String? message, Subscription? subscription, bool? success});

  $SubscriptionCopyWith<$Res>? get subscription;
}

/// @nodoc
class _$CreateSubscriptionCopyWithImpl<$Res, $Val extends CreateSubscription>
    implements $CreateSubscriptionCopyWith<$Res> {
  _$CreateSubscriptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateSubscription
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? subscription = freezed,
    Object? success = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      subscription: freezed == subscription
          ? _value.subscription
          : subscription // ignore: cast_nullable_to_non_nullable
              as Subscription?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }

  /// Create a copy of CreateSubscription
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionCopyWith<$Res>? get subscription {
    if (_value.subscription == null) {
      return null;
    }

    return $SubscriptionCopyWith<$Res>(_value.subscription!, (value) {
      return _then(_value.copyWith(subscription: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CreateSubscriptionImplCopyWith<$Res>
    implements $CreateSubscriptionCopyWith<$Res> {
  factory _$$CreateSubscriptionImplCopyWith(_$CreateSubscriptionImpl value,
          $Res Function(_$CreateSubscriptionImpl) then) =
      __$$CreateSubscriptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message, Subscription? subscription, bool? success});

  @override
  $SubscriptionCopyWith<$Res>? get subscription;
}

/// @nodoc
class __$$CreateSubscriptionImplCopyWithImpl<$Res>
    extends _$CreateSubscriptionCopyWithImpl<$Res, _$CreateSubscriptionImpl>
    implements _$$CreateSubscriptionImplCopyWith<$Res> {
  __$$CreateSubscriptionImplCopyWithImpl(_$CreateSubscriptionImpl _value,
      $Res Function(_$CreateSubscriptionImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateSubscription
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? subscription = freezed,
    Object? success = freezed,
  }) {
    return _then(_$CreateSubscriptionImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      subscription: freezed == subscription
          ? _value.subscription
          : subscription // ignore: cast_nullable_to_non_nullable
              as Subscription?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateSubscriptionImpl implements _CreateSubscription {
  const _$CreateSubscriptionImpl(
      {this.message, this.subscription, this.success});

  factory _$CreateSubscriptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateSubscriptionImplFromJson(json);

  @override
  final String? message;
  @override
  final Subscription? subscription;
  @override
  final bool? success;

  @override
  String toString() {
    return 'CreateSubscription(message: $message, subscription: $subscription, success: $success)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateSubscriptionImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.subscription, subscription) ||
                other.subscription == subscription) &&
            (identical(other.success, success) || other.success == success));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, message, subscription, success);

  /// Create a copy of CreateSubscription
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateSubscriptionImplCopyWith<_$CreateSubscriptionImpl> get copyWith =>
      __$$CreateSubscriptionImplCopyWithImpl<_$CreateSubscriptionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateSubscriptionImplToJson(
      this,
    );
  }
}

abstract class _CreateSubscription implements CreateSubscription {
  const factory _CreateSubscription(
      {final String? message,
      final Subscription? subscription,
      final bool? success}) = _$CreateSubscriptionImpl;

  factory _CreateSubscription.fromJson(Map<String, dynamic> json) =
      _$CreateSubscriptionImpl.fromJson;

  @override
  String? get message;
  @override
  Subscription? get subscription;
  @override
  bool? get success;

  /// Create a copy of CreateSubscription
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateSubscriptionImplCopyWith<_$CreateSubscriptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Subscription _$SubscriptionFromJson(Map<String, dynamic> json) {
  return _Subscription.fromJson(json);
}

/// @nodoc
mixin _$Subscription {
  bool? get autoRenew => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get endDate => throw _privateConstructorUsedError;
  String? get id => throw _privateConstructorUsedError;
  String? get influencerSubPlanId => throw _privateConstructorUsedError;
  bool? get isActive => throw _privateConstructorUsedError;
  int? get remainingDays => throw _privateConstructorUsedError;
  DateTime? get startDate => throw _privateConstructorUsedError;
  String? get stripeSubscriptionId => throw _privateConstructorUsedError;
  String? get subscriberUserId => throw _privateConstructorUsedError;
  String? get subscriptionStatus => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Subscription to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Subscription
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionCopyWith<Subscription> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionCopyWith<$Res> {
  factory $SubscriptionCopyWith(
          Subscription value, $Res Function(Subscription) then) =
      _$SubscriptionCopyWithImpl<$Res, Subscription>;
  @useResult
  $Res call(
      {bool? autoRenew,
      DateTime? createdAt,
      DateTime? endDate,
      String? id,
      String? influencerSubPlanId,
      bool? isActive,
      int? remainingDays,
      DateTime? startDate,
      String? stripeSubscriptionId,
      String? subscriberUserId,
      String? subscriptionStatus,
      DateTime? updatedAt});
}

/// @nodoc
class _$SubscriptionCopyWithImpl<$Res, $Val extends Subscription>
    implements $SubscriptionCopyWith<$Res> {
  _$SubscriptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Subscription
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? autoRenew = freezed,
    Object? createdAt = freezed,
    Object? endDate = freezed,
    Object? id = freezed,
    Object? influencerSubPlanId = freezed,
    Object? isActive = freezed,
    Object? remainingDays = freezed,
    Object? startDate = freezed,
    Object? stripeSubscriptionId = freezed,
    Object? subscriberUserId = freezed,
    Object? subscriptionStatus = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      autoRenew: freezed == autoRenew
          ? _value.autoRenew
          : autoRenew // ignore: cast_nullable_to_non_nullable
              as bool?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      influencerSubPlanId: freezed == influencerSubPlanId
          ? _value.influencerSubPlanId
          : influencerSubPlanId // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool?,
      remainingDays: freezed == remainingDays
          ? _value.remainingDays
          : remainingDays // ignore: cast_nullable_to_non_nullable
              as int?,
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      stripeSubscriptionId: freezed == stripeSubscriptionId
          ? _value.stripeSubscriptionId
          : stripeSubscriptionId // ignore: cast_nullable_to_non_nullable
              as String?,
      subscriberUserId: freezed == subscriberUserId
          ? _value.subscriberUserId
          : subscriberUserId // ignore: cast_nullable_to_non_nullable
              as String?,
      subscriptionStatus: freezed == subscriptionStatus
          ? _value.subscriptionStatus
          : subscriptionStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionImplCopyWith<$Res>
    implements $SubscriptionCopyWith<$Res> {
  factory _$$SubscriptionImplCopyWith(
          _$SubscriptionImpl value, $Res Function(_$SubscriptionImpl) then) =
      __$$SubscriptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool? autoRenew,
      DateTime? createdAt,
      DateTime? endDate,
      String? id,
      String? influencerSubPlanId,
      bool? isActive,
      int? remainingDays,
      DateTime? startDate,
      String? stripeSubscriptionId,
      String? subscriberUserId,
      String? subscriptionStatus,
      DateTime? updatedAt});
}

/// @nodoc
class __$$SubscriptionImplCopyWithImpl<$Res>
    extends _$SubscriptionCopyWithImpl<$Res, _$SubscriptionImpl>
    implements _$$SubscriptionImplCopyWith<$Res> {
  __$$SubscriptionImplCopyWithImpl(
      _$SubscriptionImpl _value, $Res Function(_$SubscriptionImpl) _then)
      : super(_value, _then);

  /// Create a copy of Subscription
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? autoRenew = freezed,
    Object? createdAt = freezed,
    Object? endDate = freezed,
    Object? id = freezed,
    Object? influencerSubPlanId = freezed,
    Object? isActive = freezed,
    Object? remainingDays = freezed,
    Object? startDate = freezed,
    Object? stripeSubscriptionId = freezed,
    Object? subscriberUserId = freezed,
    Object? subscriptionStatus = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$SubscriptionImpl(
      autoRenew: freezed == autoRenew
          ? _value.autoRenew
          : autoRenew // ignore: cast_nullable_to_non_nullable
              as bool?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      influencerSubPlanId: freezed == influencerSubPlanId
          ? _value.influencerSubPlanId
          : influencerSubPlanId // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool?,
      remainingDays: freezed == remainingDays
          ? _value.remainingDays
          : remainingDays // ignore: cast_nullable_to_non_nullable
              as int?,
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      stripeSubscriptionId: freezed == stripeSubscriptionId
          ? _value.stripeSubscriptionId
          : stripeSubscriptionId // ignore: cast_nullable_to_non_nullable
              as String?,
      subscriberUserId: freezed == subscriberUserId
          ? _value.subscriberUserId
          : subscriberUserId // ignore: cast_nullable_to_non_nullable
              as String?,
      subscriptionStatus: freezed == subscriptionStatus
          ? _value.subscriptionStatus
          : subscriptionStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionImpl implements _Subscription {
  const _$SubscriptionImpl(
      {this.autoRenew,
      this.createdAt,
      this.endDate,
      this.id,
      this.influencerSubPlanId,
      this.isActive,
      this.remainingDays,
      this.startDate,
      this.stripeSubscriptionId,
      this.subscriberUserId,
      this.subscriptionStatus,
      this.updatedAt});

  factory _$SubscriptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionImplFromJson(json);

  @override
  final bool? autoRenew;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? endDate;
  @override
  final String? id;
  @override
  final String? influencerSubPlanId;
  @override
  final bool? isActive;
  @override
  final int? remainingDays;
  @override
  final DateTime? startDate;
  @override
  final String? stripeSubscriptionId;
  @override
  final String? subscriberUserId;
  @override
  final String? subscriptionStatus;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Subscription(autoRenew: $autoRenew, createdAt: $createdAt, endDate: $endDate, id: $id, influencerSubPlanId: $influencerSubPlanId, isActive: $isActive, remainingDays: $remainingDays, startDate: $startDate, stripeSubscriptionId: $stripeSubscriptionId, subscriberUserId: $subscriberUserId, subscriptionStatus: $subscriptionStatus, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionImpl &&
            (identical(other.autoRenew, autoRenew) ||
                other.autoRenew == autoRenew) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.influencerSubPlanId, influencerSubPlanId) ||
                other.influencerSubPlanId == influencerSubPlanId) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.remainingDays, remainingDays) ||
                other.remainingDays == remainingDays) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.stripeSubscriptionId, stripeSubscriptionId) ||
                other.stripeSubscriptionId == stripeSubscriptionId) &&
            (identical(other.subscriberUserId, subscriberUserId) ||
                other.subscriberUserId == subscriberUserId) &&
            (identical(other.subscriptionStatus, subscriptionStatus) ||
                other.subscriptionStatus == subscriptionStatus) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      autoRenew,
      createdAt,
      endDate,
      id,
      influencerSubPlanId,
      isActive,
      remainingDays,
      startDate,
      stripeSubscriptionId,
      subscriberUserId,
      subscriptionStatus,
      updatedAt);

  /// Create a copy of Subscription
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionImplCopyWith<_$SubscriptionImpl> get copyWith =>
      __$$SubscriptionImplCopyWithImpl<_$SubscriptionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionImplToJson(
      this,
    );
  }
}

abstract class _Subscription implements Subscription {
  const factory _Subscription(
      {final bool? autoRenew,
      final DateTime? createdAt,
      final DateTime? endDate,
      final String? id,
      final String? influencerSubPlanId,
      final bool? isActive,
      final int? remainingDays,
      final DateTime? startDate,
      final String? stripeSubscriptionId,
      final String? subscriberUserId,
      final String? subscriptionStatus,
      final DateTime? updatedAt}) = _$SubscriptionImpl;

  factory _Subscription.fromJson(Map<String, dynamic> json) =
      _$SubscriptionImpl.fromJson;

  @override
  bool? get autoRenew;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get endDate;
  @override
  String? get id;
  @override
  String? get influencerSubPlanId;
  @override
  bool? get isActive;
  @override
  int? get remainingDays;
  @override
  DateTime? get startDate;
  @override
  String? get stripeSubscriptionId;
  @override
  String? get subscriberUserId;
  @override
  String? get subscriptionStatus;
  @override
  DateTime? get updatedAt;

  /// Create a copy of Subscription
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionImplCopyWith<_$SubscriptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
