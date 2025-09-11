// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'set_default_payment_method.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SetDefaultPaymentMethod _$SetDefaultPaymentMethodFromJson(
    Map<String, dynamic> json) {
  return _SetDefaultPaymentMethod.fromJson(json);
}

/// @nodoc
mixin _$SetDefaultPaymentMethod {
  String? get message => throw _privateConstructorUsedError;
  bool? get success => throw _privateConstructorUsedError;
  PaymentMethod? get paymentMethod => throw _privateConstructorUsedError;

  /// Serializes this SetDefaultPaymentMethod to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SetDefaultPaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SetDefaultPaymentMethodCopyWith<SetDefaultPaymentMethod> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SetDefaultPaymentMethodCopyWith<$Res> {
  factory $SetDefaultPaymentMethodCopyWith(SetDefaultPaymentMethod value,
          $Res Function(SetDefaultPaymentMethod) then) =
      _$SetDefaultPaymentMethodCopyWithImpl<$Res, SetDefaultPaymentMethod>;
  @useResult
  $Res call({String? message, bool? success, PaymentMethod? paymentMethod});

  $PaymentMethodCopyWith<$Res>? get paymentMethod;
}

/// @nodoc
class _$SetDefaultPaymentMethodCopyWithImpl<$Res,
        $Val extends SetDefaultPaymentMethod>
    implements $SetDefaultPaymentMethodCopyWith<$Res> {
  _$SetDefaultPaymentMethodCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SetDefaultPaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? success = freezed,
    Object? paymentMethod = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      paymentMethod: freezed == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as PaymentMethod?,
    ) as $Val);
  }

  /// Create a copy of SetDefaultPaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentMethodCopyWith<$Res>? get paymentMethod {
    if (_value.paymentMethod == null) {
      return null;
    }

    return $PaymentMethodCopyWith<$Res>(_value.paymentMethod!, (value) {
      return _then(_value.copyWith(paymentMethod: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SetDefaultPaymentMethodImplCopyWith<$Res>
    implements $SetDefaultPaymentMethodCopyWith<$Res> {
  factory _$$SetDefaultPaymentMethodImplCopyWith(
          _$SetDefaultPaymentMethodImpl value,
          $Res Function(_$SetDefaultPaymentMethodImpl) then) =
      __$$SetDefaultPaymentMethodImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message, bool? success, PaymentMethod? paymentMethod});

  @override
  $PaymentMethodCopyWith<$Res>? get paymentMethod;
}

/// @nodoc
class __$$SetDefaultPaymentMethodImplCopyWithImpl<$Res>
    extends _$SetDefaultPaymentMethodCopyWithImpl<$Res,
        _$SetDefaultPaymentMethodImpl>
    implements _$$SetDefaultPaymentMethodImplCopyWith<$Res> {
  __$$SetDefaultPaymentMethodImplCopyWithImpl(
      _$SetDefaultPaymentMethodImpl _value,
      $Res Function(_$SetDefaultPaymentMethodImpl) _then)
      : super(_value, _then);

  /// Create a copy of SetDefaultPaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? success = freezed,
    Object? paymentMethod = freezed,
  }) {
    return _then(_$SetDefaultPaymentMethodImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      paymentMethod: freezed == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as PaymentMethod?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SetDefaultPaymentMethodImpl implements _SetDefaultPaymentMethod {
  const _$SetDefaultPaymentMethodImpl(
      {this.message, this.success, this.paymentMethod});

  factory _$SetDefaultPaymentMethodImpl.fromJson(Map<String, dynamic> json) =>
      _$$SetDefaultPaymentMethodImplFromJson(json);

  @override
  final String? message;
  @override
  final bool? success;
  @override
  final PaymentMethod? paymentMethod;

  @override
  String toString() {
    return 'SetDefaultPaymentMethod(message: $message, success: $success, paymentMethod: $paymentMethod)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetDefaultPaymentMethodImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, message, success, paymentMethod);

  /// Create a copy of SetDefaultPaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetDefaultPaymentMethodImplCopyWith<_$SetDefaultPaymentMethodImpl>
      get copyWith => __$$SetDefaultPaymentMethodImplCopyWithImpl<
          _$SetDefaultPaymentMethodImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SetDefaultPaymentMethodImplToJson(
      this,
    );
  }
}

abstract class _SetDefaultPaymentMethod implements SetDefaultPaymentMethod {
  const factory _SetDefaultPaymentMethod(
      {final String? message,
      final bool? success,
      final PaymentMethod? paymentMethod}) = _$SetDefaultPaymentMethodImpl;

  factory _SetDefaultPaymentMethod.fromJson(Map<String, dynamic> json) =
      _$SetDefaultPaymentMethodImpl.fromJson;

  @override
  String? get message;
  @override
  bool? get success;
  @override
  PaymentMethod? get paymentMethod;

  /// Create a copy of SetDefaultPaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetDefaultPaymentMethodImplCopyWith<_$SetDefaultPaymentMethodImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PaymentMethod _$PaymentMethodFromJson(Map<String, dynamic> json) {
  return _PaymentMethod.fromJson(json);
}

/// @nodoc
mixin _$PaymentMethod {
  String? get billingAddressCity => throw _privateConstructorUsedError;
  String? get billingAddressCountry => throw _privateConstructorUsedError;
  String? get billingAddressLine1 => throw _privateConstructorUsedError;
  String? get billingAddressLine2 => throw _privateConstructorUsedError;
  String? get billingAddressPostalCode => throw _privateConstructorUsedError;
  String? get billingAddressState => throw _privateConstructorUsedError;
  String? get billingEmail => throw _privateConstructorUsedError;
  String? get billingName => throw _privateConstructorUsedError;
  String? get billingPhone => throw _privateConstructorUsedError;
  String? get cardBrand => throw _privateConstructorUsedError;
  String? get cardCountry => throw _privateConstructorUsedError;
  int? get cardExpMonth => throw _privateConstructorUsedError;
  int? get cardExpYear => throw _privateConstructorUsedError;
  String? get cardLast4 => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  int? get customerId => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  String? get id => throw _privateConstructorUsedError;
  bool? get isActive => throw _privateConstructorUsedError;
  bool? get isDefault => throw _privateConstructorUsedError;
  String? get stripePaymentMethodId => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;

  /// Serializes this PaymentMethod to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentMethodCopyWith<PaymentMethod> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentMethodCopyWith<$Res> {
  factory $PaymentMethodCopyWith(
          PaymentMethod value, $Res Function(PaymentMethod) then) =
      _$PaymentMethodCopyWithImpl<$Res, PaymentMethod>;
  @useResult
  $Res call(
      {String? billingAddressCity,
      String? billingAddressCountry,
      String? billingAddressLine1,
      String? billingAddressLine2,
      String? billingAddressPostalCode,
      String? billingAddressState,
      String? billingEmail,
      String? billingName,
      String? billingPhone,
      String? cardBrand,
      String? cardCountry,
      int? cardExpMonth,
      int? cardExpYear,
      String? cardLast4,
      DateTime? createdAt,
      int? customerId,
      String? displayName,
      String? id,
      bool? isActive,
      bool? isDefault,
      String? stripePaymentMethodId,
      DateTime? updatedAt,
      String? userId});
}

/// @nodoc
class _$PaymentMethodCopyWithImpl<$Res, $Val extends PaymentMethod>
    implements $PaymentMethodCopyWith<$Res> {
  _$PaymentMethodCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? billingAddressCity = freezed,
    Object? billingAddressCountry = freezed,
    Object? billingAddressLine1 = freezed,
    Object? billingAddressLine2 = freezed,
    Object? billingAddressPostalCode = freezed,
    Object? billingAddressState = freezed,
    Object? billingEmail = freezed,
    Object? billingName = freezed,
    Object? billingPhone = freezed,
    Object? cardBrand = freezed,
    Object? cardCountry = freezed,
    Object? cardExpMonth = freezed,
    Object? cardExpYear = freezed,
    Object? cardLast4 = freezed,
    Object? createdAt = freezed,
    Object? customerId = freezed,
    Object? displayName = freezed,
    Object? id = freezed,
    Object? isActive = freezed,
    Object? isDefault = freezed,
    Object? stripePaymentMethodId = freezed,
    Object? updatedAt = freezed,
    Object? userId = freezed,
  }) {
    return _then(_value.copyWith(
      billingAddressCity: freezed == billingAddressCity
          ? _value.billingAddressCity
          : billingAddressCity // ignore: cast_nullable_to_non_nullable
              as String?,
      billingAddressCountry: freezed == billingAddressCountry
          ? _value.billingAddressCountry
          : billingAddressCountry // ignore: cast_nullable_to_non_nullable
              as String?,
      billingAddressLine1: freezed == billingAddressLine1
          ? _value.billingAddressLine1
          : billingAddressLine1 // ignore: cast_nullable_to_non_nullable
              as String?,
      billingAddressLine2: freezed == billingAddressLine2
          ? _value.billingAddressLine2
          : billingAddressLine2 // ignore: cast_nullable_to_non_nullable
              as String?,
      billingAddressPostalCode: freezed == billingAddressPostalCode
          ? _value.billingAddressPostalCode
          : billingAddressPostalCode // ignore: cast_nullable_to_non_nullable
              as String?,
      billingAddressState: freezed == billingAddressState
          ? _value.billingAddressState
          : billingAddressState // ignore: cast_nullable_to_non_nullable
              as String?,
      billingEmail: freezed == billingEmail
          ? _value.billingEmail
          : billingEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      billingName: freezed == billingName
          ? _value.billingName
          : billingName // ignore: cast_nullable_to_non_nullable
              as String?,
      billingPhone: freezed == billingPhone
          ? _value.billingPhone
          : billingPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      cardBrand: freezed == cardBrand
          ? _value.cardBrand
          : cardBrand // ignore: cast_nullable_to_non_nullable
              as String?,
      cardCountry: freezed == cardCountry
          ? _value.cardCountry
          : cardCountry // ignore: cast_nullable_to_non_nullable
              as String?,
      cardExpMonth: freezed == cardExpMonth
          ? _value.cardExpMonth
          : cardExpMonth // ignore: cast_nullable_to_non_nullable
              as int?,
      cardExpYear: freezed == cardExpYear
          ? _value.cardExpYear
          : cardExpYear // ignore: cast_nullable_to_non_nullable
              as int?,
      cardLast4: freezed == cardLast4
          ? _value.cardLast4
          : cardLast4 // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      customerId: freezed == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int?,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool?,
      isDefault: freezed == isDefault
          ? _value.isDefault
          : isDefault // ignore: cast_nullable_to_non_nullable
              as bool?,
      stripePaymentMethodId: freezed == stripePaymentMethodId
          ? _value.stripePaymentMethodId
          : stripePaymentMethodId // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentMethodImplCopyWith<$Res>
    implements $PaymentMethodCopyWith<$Res> {
  factory _$$PaymentMethodImplCopyWith(
          _$PaymentMethodImpl value, $Res Function(_$PaymentMethodImpl) then) =
      __$$PaymentMethodImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? billingAddressCity,
      String? billingAddressCountry,
      String? billingAddressLine1,
      String? billingAddressLine2,
      String? billingAddressPostalCode,
      String? billingAddressState,
      String? billingEmail,
      String? billingName,
      String? billingPhone,
      String? cardBrand,
      String? cardCountry,
      int? cardExpMonth,
      int? cardExpYear,
      String? cardLast4,
      DateTime? createdAt,
      int? customerId,
      String? displayName,
      String? id,
      bool? isActive,
      bool? isDefault,
      String? stripePaymentMethodId,
      DateTime? updatedAt,
      String? userId});
}

/// @nodoc
class __$$PaymentMethodImplCopyWithImpl<$Res>
    extends _$PaymentMethodCopyWithImpl<$Res, _$PaymentMethodImpl>
    implements _$$PaymentMethodImplCopyWith<$Res> {
  __$$PaymentMethodImplCopyWithImpl(
      _$PaymentMethodImpl _value, $Res Function(_$PaymentMethodImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? billingAddressCity = freezed,
    Object? billingAddressCountry = freezed,
    Object? billingAddressLine1 = freezed,
    Object? billingAddressLine2 = freezed,
    Object? billingAddressPostalCode = freezed,
    Object? billingAddressState = freezed,
    Object? billingEmail = freezed,
    Object? billingName = freezed,
    Object? billingPhone = freezed,
    Object? cardBrand = freezed,
    Object? cardCountry = freezed,
    Object? cardExpMonth = freezed,
    Object? cardExpYear = freezed,
    Object? cardLast4 = freezed,
    Object? createdAt = freezed,
    Object? customerId = freezed,
    Object? displayName = freezed,
    Object? id = freezed,
    Object? isActive = freezed,
    Object? isDefault = freezed,
    Object? stripePaymentMethodId = freezed,
    Object? updatedAt = freezed,
    Object? userId = freezed,
  }) {
    return _then(_$PaymentMethodImpl(
      billingAddressCity: freezed == billingAddressCity
          ? _value.billingAddressCity
          : billingAddressCity // ignore: cast_nullable_to_non_nullable
              as String?,
      billingAddressCountry: freezed == billingAddressCountry
          ? _value.billingAddressCountry
          : billingAddressCountry // ignore: cast_nullable_to_non_nullable
              as String?,
      billingAddressLine1: freezed == billingAddressLine1
          ? _value.billingAddressLine1
          : billingAddressLine1 // ignore: cast_nullable_to_non_nullable
              as String?,
      billingAddressLine2: freezed == billingAddressLine2
          ? _value.billingAddressLine2
          : billingAddressLine2 // ignore: cast_nullable_to_non_nullable
              as String?,
      billingAddressPostalCode: freezed == billingAddressPostalCode
          ? _value.billingAddressPostalCode
          : billingAddressPostalCode // ignore: cast_nullable_to_non_nullable
              as String?,
      billingAddressState: freezed == billingAddressState
          ? _value.billingAddressState
          : billingAddressState // ignore: cast_nullable_to_non_nullable
              as String?,
      billingEmail: freezed == billingEmail
          ? _value.billingEmail
          : billingEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      billingName: freezed == billingName
          ? _value.billingName
          : billingName // ignore: cast_nullable_to_non_nullable
              as String?,
      billingPhone: freezed == billingPhone
          ? _value.billingPhone
          : billingPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      cardBrand: freezed == cardBrand
          ? _value.cardBrand
          : cardBrand // ignore: cast_nullable_to_non_nullable
              as String?,
      cardCountry: freezed == cardCountry
          ? _value.cardCountry
          : cardCountry // ignore: cast_nullable_to_non_nullable
              as String?,
      cardExpMonth: freezed == cardExpMonth
          ? _value.cardExpMonth
          : cardExpMonth // ignore: cast_nullable_to_non_nullable
              as int?,
      cardExpYear: freezed == cardExpYear
          ? _value.cardExpYear
          : cardExpYear // ignore: cast_nullable_to_non_nullable
              as int?,
      cardLast4: freezed == cardLast4
          ? _value.cardLast4
          : cardLast4 // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      customerId: freezed == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int?,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool?,
      isDefault: freezed == isDefault
          ? _value.isDefault
          : isDefault // ignore: cast_nullable_to_non_nullable
              as bool?,
      stripePaymentMethodId: freezed == stripePaymentMethodId
          ? _value.stripePaymentMethodId
          : stripePaymentMethodId // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentMethodImpl implements _PaymentMethod {
  const _$PaymentMethodImpl(
      {this.billingAddressCity,
      this.billingAddressCountry,
      this.billingAddressLine1,
      this.billingAddressLine2,
      this.billingAddressPostalCode,
      this.billingAddressState,
      this.billingEmail,
      this.billingName,
      this.billingPhone,
      this.cardBrand,
      this.cardCountry,
      this.cardExpMonth,
      this.cardExpYear,
      this.cardLast4,
      this.createdAt,
      this.customerId,
      this.displayName,
      this.id,
      this.isActive,
      this.isDefault,
      this.stripePaymentMethodId,
      this.updatedAt,
      this.userId});

  factory _$PaymentMethodImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentMethodImplFromJson(json);

  @override
  final String? billingAddressCity;
  @override
  final String? billingAddressCountry;
  @override
  final String? billingAddressLine1;
  @override
  final String? billingAddressLine2;
  @override
  final String? billingAddressPostalCode;
  @override
  final String? billingAddressState;
  @override
  final String? billingEmail;
  @override
  final String? billingName;
  @override
  final String? billingPhone;
  @override
  final String? cardBrand;
  @override
  final String? cardCountry;
  @override
  final int? cardExpMonth;
  @override
  final int? cardExpYear;
  @override
  final String? cardLast4;
  @override
  final DateTime? createdAt;
  @override
  final int? customerId;
  @override
  final String? displayName;
  @override
  final String? id;
  @override
  final bool? isActive;
  @override
  final bool? isDefault;
  @override
  final String? stripePaymentMethodId;
  @override
  final DateTime? updatedAt;
  @override
  final String? userId;

  @override
  String toString() {
    return 'PaymentMethod(billingAddressCity: $billingAddressCity, billingAddressCountry: $billingAddressCountry, billingAddressLine1: $billingAddressLine1, billingAddressLine2: $billingAddressLine2, billingAddressPostalCode: $billingAddressPostalCode, billingAddressState: $billingAddressState, billingEmail: $billingEmail, billingName: $billingName, billingPhone: $billingPhone, cardBrand: $cardBrand, cardCountry: $cardCountry, cardExpMonth: $cardExpMonth, cardExpYear: $cardExpYear, cardLast4: $cardLast4, createdAt: $createdAt, customerId: $customerId, displayName: $displayName, id: $id, isActive: $isActive, isDefault: $isDefault, stripePaymentMethodId: $stripePaymentMethodId, updatedAt: $updatedAt, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentMethodImpl &&
            (identical(other.billingAddressCity, billingAddressCity) ||
                other.billingAddressCity == billingAddressCity) &&
            (identical(other.billingAddressCountry, billingAddressCountry) ||
                other.billingAddressCountry == billingAddressCountry) &&
            (identical(other.billingAddressLine1, billingAddressLine1) ||
                other.billingAddressLine1 == billingAddressLine1) &&
            (identical(other.billingAddressLine2, billingAddressLine2) ||
                other.billingAddressLine2 == billingAddressLine2) &&
            (identical(
                    other.billingAddressPostalCode, billingAddressPostalCode) ||
                other.billingAddressPostalCode == billingAddressPostalCode) &&
            (identical(other.billingAddressState, billingAddressState) ||
                other.billingAddressState == billingAddressState) &&
            (identical(other.billingEmail, billingEmail) ||
                other.billingEmail == billingEmail) &&
            (identical(other.billingName, billingName) ||
                other.billingName == billingName) &&
            (identical(other.billingPhone, billingPhone) ||
                other.billingPhone == billingPhone) &&
            (identical(other.cardBrand, cardBrand) ||
                other.cardBrand == cardBrand) &&
            (identical(other.cardCountry, cardCountry) ||
                other.cardCountry == cardCountry) &&
            (identical(other.cardExpMonth, cardExpMonth) ||
                other.cardExpMonth == cardExpMonth) &&
            (identical(other.cardExpYear, cardExpYear) ||
                other.cardExpYear == cardExpYear) &&
            (identical(other.cardLast4, cardLast4) ||
                other.cardLast4 == cardLast4) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.stripePaymentMethodId, stripePaymentMethodId) ||
                other.stripePaymentMethodId == stripePaymentMethodId) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        billingAddressCity,
        billingAddressCountry,
        billingAddressLine1,
        billingAddressLine2,
        billingAddressPostalCode,
        billingAddressState,
        billingEmail,
        billingName,
        billingPhone,
        cardBrand,
        cardCountry,
        cardExpMonth,
        cardExpYear,
        cardLast4,
        createdAt,
        customerId,
        displayName,
        id,
        isActive,
        isDefault,
        stripePaymentMethodId,
        updatedAt,
        userId
      ]);

  /// Create a copy of PaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentMethodImplCopyWith<_$PaymentMethodImpl> get copyWith =>
      __$$PaymentMethodImplCopyWithImpl<_$PaymentMethodImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentMethodImplToJson(
      this,
    );
  }
}

abstract class _PaymentMethod implements PaymentMethod {
  const factory _PaymentMethod(
      {final String? billingAddressCity,
      final String? billingAddressCountry,
      final String? billingAddressLine1,
      final String? billingAddressLine2,
      final String? billingAddressPostalCode,
      final String? billingAddressState,
      final String? billingEmail,
      final String? billingName,
      final String? billingPhone,
      final String? cardBrand,
      final String? cardCountry,
      final int? cardExpMonth,
      final int? cardExpYear,
      final String? cardLast4,
      final DateTime? createdAt,
      final int? customerId,
      final String? displayName,
      final String? id,
      final bool? isActive,
      final bool? isDefault,
      final String? stripePaymentMethodId,
      final DateTime? updatedAt,
      final String? userId}) = _$PaymentMethodImpl;

  factory _PaymentMethod.fromJson(Map<String, dynamic> json) =
      _$PaymentMethodImpl.fromJson;

  @override
  String? get billingAddressCity;
  @override
  String? get billingAddressCountry;
  @override
  String? get billingAddressLine1;
  @override
  String? get billingAddressLine2;
  @override
  String? get billingAddressPostalCode;
  @override
  String? get billingAddressState;
  @override
  String? get billingEmail;
  @override
  String? get billingName;
  @override
  String? get billingPhone;
  @override
  String? get cardBrand;
  @override
  String? get cardCountry;
  @override
  int? get cardExpMonth;
  @override
  int? get cardExpYear;
  @override
  String? get cardLast4;
  @override
  DateTime? get createdAt;
  @override
  int? get customerId;
  @override
  String? get displayName;
  @override
  String? get id;
  @override
  bool? get isActive;
  @override
  bool? get isDefault;
  @override
  String? get stripePaymentMethodId;
  @override
  DateTime? get updatedAt;
  @override
  String? get userId;

  /// Create a copy of PaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentMethodImplCopyWith<_$PaymentMethodImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
