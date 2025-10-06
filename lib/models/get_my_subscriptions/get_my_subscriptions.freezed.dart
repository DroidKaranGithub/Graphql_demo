// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_my_subscriptions.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetMySubscriptions _$GetMySubscriptionsFromJson(Map<String, dynamic> json) {
  return _GetMySubscriptions.fromJson(json);
}

/// @nodoc
mixin _$GetMySubscriptions {
  List<Subscription>? get subscriptions => throw _privateConstructorUsedError;

  /// Serializes this GetMySubscriptions to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetMySubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetMySubscriptionsCopyWith<GetMySubscriptions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetMySubscriptionsCopyWith<$Res> {
  factory $GetMySubscriptionsCopyWith(
          GetMySubscriptions value, $Res Function(GetMySubscriptions) then) =
      _$GetMySubscriptionsCopyWithImpl<$Res, GetMySubscriptions>;
  @useResult
  $Res call({List<Subscription>? subscriptions});
}

/// @nodoc
class _$GetMySubscriptionsCopyWithImpl<$Res, $Val extends GetMySubscriptions>
    implements $GetMySubscriptionsCopyWith<$Res> {
  _$GetMySubscriptionsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetMySubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subscriptions = freezed,
  }) {
    return _then(_value.copyWith(
      subscriptions: freezed == subscriptions
          ? _value.subscriptions
          : subscriptions // ignore: cast_nullable_to_non_nullable
              as List<Subscription>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetMySubscriptionsImplCopyWith<$Res>
    implements $GetMySubscriptionsCopyWith<$Res> {
  factory _$$GetMySubscriptionsImplCopyWith(_$GetMySubscriptionsImpl value,
          $Res Function(_$GetMySubscriptionsImpl) then) =
      __$$GetMySubscriptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Subscription>? subscriptions});
}

/// @nodoc
class __$$GetMySubscriptionsImplCopyWithImpl<$Res>
    extends _$GetMySubscriptionsCopyWithImpl<$Res, _$GetMySubscriptionsImpl>
    implements _$$GetMySubscriptionsImplCopyWith<$Res> {
  __$$GetMySubscriptionsImplCopyWithImpl(_$GetMySubscriptionsImpl _value,
      $Res Function(_$GetMySubscriptionsImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetMySubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subscriptions = freezed,
  }) {
    return _then(_$GetMySubscriptionsImpl(
      subscriptions: freezed == subscriptions
          ? _value._subscriptions
          : subscriptions // ignore: cast_nullable_to_non_nullable
              as List<Subscription>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetMySubscriptionsImpl implements _GetMySubscriptions {
  const _$GetMySubscriptionsImpl({final List<Subscription>? subscriptions})
      : _subscriptions = subscriptions;

  factory _$GetMySubscriptionsImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetMySubscriptionsImplFromJson(json);

  final List<Subscription>? _subscriptions;
  @override
  List<Subscription>? get subscriptions {
    final value = _subscriptions;
    if (value == null) return null;
    if (_subscriptions is EqualUnmodifiableListView) return _subscriptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'GetMySubscriptions(subscriptions: $subscriptions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetMySubscriptionsImpl &&
            const DeepCollectionEquality()
                .equals(other._subscriptions, _subscriptions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_subscriptions));

  /// Create a copy of GetMySubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetMySubscriptionsImplCopyWith<_$GetMySubscriptionsImpl> get copyWith =>
      __$$GetMySubscriptionsImplCopyWithImpl<_$GetMySubscriptionsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetMySubscriptionsImplToJson(
      this,
    );
  }
}

abstract class _GetMySubscriptions implements GetMySubscriptions {
  const factory _GetMySubscriptions({final List<Subscription>? subscriptions}) =
      _$GetMySubscriptionsImpl;

  factory _GetMySubscriptions.fromJson(Map<String, dynamic> json) =
      _$GetMySubscriptionsImpl.fromJson;

  @override
  List<Subscription>? get subscriptions;

  /// Create a copy of GetMySubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetMySubscriptionsImplCopyWith<_$GetMySubscriptionsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Subscription _$SubscriptionFromJson(Map<String, dynamic> json) {
  return _Subscription.fromJson(json);
}

/// @nodoc
mixin _$Subscription {
  String? get displayName => throw _privateConstructorUsedError;
  double? get planAmount => throw _privateConstructorUsedError;
  String? get profileImage => throw _privateConstructorUsedError;
  String? get stripeSubscriptionId => throw _privateConstructorUsedError;
  List<Transaction>? get transactions => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;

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
      {String? displayName,
      double? planAmount,
      String? profileImage,
      String? stripeSubscriptionId,
      List<Transaction>? transactions,
      String? username});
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
    Object? displayName = freezed,
    Object? planAmount = freezed,
    Object? profileImage = freezed,
    Object? stripeSubscriptionId = freezed,
    Object? transactions = freezed,
    Object? username = freezed,
  }) {
    return _then(_value.copyWith(
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      planAmount: freezed == planAmount
          ? _value.planAmount
          : planAmount // ignore: cast_nullable_to_non_nullable
              as double?,
      profileImage: freezed == profileImage
          ? _value.profileImage
          : profileImage // ignore: cast_nullable_to_non_nullable
              as String?,
      stripeSubscriptionId: freezed == stripeSubscriptionId
          ? _value.stripeSubscriptionId
          : stripeSubscriptionId // ignore: cast_nullable_to_non_nullable
              as String?,
      transactions: freezed == transactions
          ? _value.transactions
          : transactions // ignore: cast_nullable_to_non_nullable
              as List<Transaction>?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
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
      {String? displayName,
      double? planAmount,
      String? profileImage,
      String? stripeSubscriptionId,
      List<Transaction>? transactions,
      String? username});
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
    Object? displayName = freezed,
    Object? planAmount = freezed,
    Object? profileImage = freezed,
    Object? stripeSubscriptionId = freezed,
    Object? transactions = freezed,
    Object? username = freezed,
  }) {
    return _then(_$SubscriptionImpl(
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      planAmount: freezed == planAmount
          ? _value.planAmount
          : planAmount // ignore: cast_nullable_to_non_nullable
              as double?,
      profileImage: freezed == profileImage
          ? _value.profileImage
          : profileImage // ignore: cast_nullable_to_non_nullable
              as String?,
      stripeSubscriptionId: freezed == stripeSubscriptionId
          ? _value.stripeSubscriptionId
          : stripeSubscriptionId // ignore: cast_nullable_to_non_nullable
              as String?,
      transactions: freezed == transactions
          ? _value._transactions
          : transactions // ignore: cast_nullable_to_non_nullable
              as List<Transaction>?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionImpl implements _Subscription {
  const _$SubscriptionImpl(
      {this.displayName,
      this.planAmount,
      this.profileImage,
      this.stripeSubscriptionId,
      final List<Transaction>? transactions,
      this.username})
      : _transactions = transactions;

  factory _$SubscriptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionImplFromJson(json);

  @override
  final String? displayName;
  @override
  final double? planAmount;
  @override
  final String? profileImage;
  @override
  final String? stripeSubscriptionId;
  final List<Transaction>? _transactions;
  @override
  List<Transaction>? get transactions {
    final value = _transactions;
    if (value == null) return null;
    if (_transactions is EqualUnmodifiableListView) return _transactions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? username;

  @override
  String toString() {
    return 'Subscription(displayName: $displayName, planAmount: $planAmount, profileImage: $profileImage, stripeSubscriptionId: $stripeSubscriptionId, transactions: $transactions, username: $username)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionImpl &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.planAmount, planAmount) ||
                other.planAmount == planAmount) &&
            (identical(other.profileImage, profileImage) ||
                other.profileImage == profileImage) &&
            (identical(other.stripeSubscriptionId, stripeSubscriptionId) ||
                other.stripeSubscriptionId == stripeSubscriptionId) &&
            const DeepCollectionEquality()
                .equals(other._transactions, _transactions) &&
            (identical(other.username, username) ||
                other.username == username));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      displayName,
      planAmount,
      profileImage,
      stripeSubscriptionId,
      const DeepCollectionEquality().hash(_transactions),
      username);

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
      {final String? displayName,
      final double? planAmount,
      final String? profileImage,
      final String? stripeSubscriptionId,
      final List<Transaction>? transactions,
      final String? username}) = _$SubscriptionImpl;

  factory _Subscription.fromJson(Map<String, dynamic> json) =
      _$SubscriptionImpl.fromJson;

  @override
  String? get displayName;
  @override
  double? get planAmount;
  @override
  String? get profileImage;
  @override
  String? get stripeSubscriptionId;
  @override
  List<Transaction>? get transactions;
  @override
  String? get username;

  /// Create a copy of Subscription
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionImplCopyWith<_$SubscriptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Transaction _$TransactionFromJson(Map<String, dynamic> json) {
  return _Transaction.fromJson(json);
}

/// @nodoc
mixin _$Transaction {
  double? get amount => throw _privateConstructorUsedError;
  String? get brandName => throw _privateConstructorUsedError;
  String? get maskedCardNumber => throw _privateConstructorUsedError;
  DateTime? get transactionDate => throw _privateConstructorUsedError;

  /// Serializes this Transaction to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Transaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionCopyWith<Transaction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionCopyWith<$Res> {
  factory $TransactionCopyWith(
          Transaction value, $Res Function(Transaction) then) =
      _$TransactionCopyWithImpl<$Res, Transaction>;
  @useResult
  $Res call(
      {double? amount,
      String? brandName,
      String? maskedCardNumber,
      DateTime? transactionDate});
}

/// @nodoc
class _$TransactionCopyWithImpl<$Res, $Val extends Transaction>
    implements $TransactionCopyWith<$Res> {
  _$TransactionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Transaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? brandName = freezed,
    Object? maskedCardNumber = freezed,
    Object? transactionDate = freezed,
  }) {
    return _then(_value.copyWith(
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double?,
      brandName: freezed == brandName
          ? _value.brandName
          : brandName // ignore: cast_nullable_to_non_nullable
              as String?,
      maskedCardNumber: freezed == maskedCardNumber
          ? _value.maskedCardNumber
          : maskedCardNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionDate: freezed == transactionDate
          ? _value.transactionDate
          : transactionDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransactionImplCopyWith<$Res>
    implements $TransactionCopyWith<$Res> {
  factory _$$TransactionImplCopyWith(
          _$TransactionImpl value, $Res Function(_$TransactionImpl) then) =
      __$$TransactionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double? amount,
      String? brandName,
      String? maskedCardNumber,
      DateTime? transactionDate});
}

/// @nodoc
class __$$TransactionImplCopyWithImpl<$Res>
    extends _$TransactionCopyWithImpl<$Res, _$TransactionImpl>
    implements _$$TransactionImplCopyWith<$Res> {
  __$$TransactionImplCopyWithImpl(
      _$TransactionImpl _value, $Res Function(_$TransactionImpl) _then)
      : super(_value, _then);

  /// Create a copy of Transaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = freezed,
    Object? brandName = freezed,
    Object? maskedCardNumber = freezed,
    Object? transactionDate = freezed,
  }) {
    return _then(_$TransactionImpl(
      amount: freezed == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double?,
      brandName: freezed == brandName
          ? _value.brandName
          : brandName // ignore: cast_nullable_to_non_nullable
              as String?,
      maskedCardNumber: freezed == maskedCardNumber
          ? _value.maskedCardNumber
          : maskedCardNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      transactionDate: freezed == transactionDate
          ? _value.transactionDate
          : transactionDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionImpl implements _Transaction {
  const _$TransactionImpl(
      {this.amount,
      this.brandName,
      this.maskedCardNumber,
      this.transactionDate});

  factory _$TransactionImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionImplFromJson(json);

  @override
  final double? amount;
  @override
  final String? brandName;
  @override
  final String? maskedCardNumber;
  @override
  final DateTime? transactionDate;

  @override
  String toString() {
    return 'Transaction(amount: $amount, brandName: $brandName, maskedCardNumber: $maskedCardNumber, transactionDate: $transactionDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.brandName, brandName) ||
                other.brandName == brandName) &&
            (identical(other.maskedCardNumber, maskedCardNumber) ||
                other.maskedCardNumber == maskedCardNumber) &&
            (identical(other.transactionDate, transactionDate) ||
                other.transactionDate == transactionDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, amount, brandName, maskedCardNumber, transactionDate);

  /// Create a copy of Transaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionImplCopyWith<_$TransactionImpl> get copyWith =>
      __$$TransactionImplCopyWithImpl<_$TransactionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionImplToJson(
      this,
    );
  }
}

abstract class _Transaction implements Transaction {
  const factory _Transaction(
      {final double? amount,
      final String? brandName,
      final String? maskedCardNumber,
      final DateTime? transactionDate}) = _$TransactionImpl;

  factory _Transaction.fromJson(Map<String, dynamic> json) =
      _$TransactionImpl.fromJson;

  @override
  double? get amount;
  @override
  String? get brandName;
  @override
  String? get maskedCardNumber;
  @override
  DateTime? get transactionDate;

  /// Create a copy of Transaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionImplCopyWith<_$TransactionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
