// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'initiate_add_payment_method_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InitiateAddPaymentMethodResponse _$InitiateAddPaymentMethodResponseFromJson(
    Map<String, dynamic> json) {
  return _InitiateAddPaymentMethodResponse.fromJson(json);
}

/// @nodoc
mixin _$InitiateAddPaymentMethodResponse {
  InitiateAddPaymentMethod? get initiateAddPaymentMethod =>
      throw _privateConstructorUsedError;

  /// Serializes this InitiateAddPaymentMethodResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InitiateAddPaymentMethodResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InitiateAddPaymentMethodResponseCopyWith<InitiateAddPaymentMethodResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InitiateAddPaymentMethodResponseCopyWith<$Res> {
  factory $InitiateAddPaymentMethodResponseCopyWith(
          InitiateAddPaymentMethodResponse value,
          $Res Function(InitiateAddPaymentMethodResponse) then) =
      _$InitiateAddPaymentMethodResponseCopyWithImpl<$Res,
          InitiateAddPaymentMethodResponse>;
  @useResult
  $Res call({InitiateAddPaymentMethod? initiateAddPaymentMethod});

  $InitiateAddPaymentMethodCopyWith<$Res>? get initiateAddPaymentMethod;
}

/// @nodoc
class _$InitiateAddPaymentMethodResponseCopyWithImpl<$Res,
        $Val extends InitiateAddPaymentMethodResponse>
    implements $InitiateAddPaymentMethodResponseCopyWith<$Res> {
  _$InitiateAddPaymentMethodResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InitiateAddPaymentMethodResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? initiateAddPaymentMethod = freezed,
  }) {
    return _then(_value.copyWith(
      initiateAddPaymentMethod: freezed == initiateAddPaymentMethod
          ? _value.initiateAddPaymentMethod
          : initiateAddPaymentMethod // ignore: cast_nullable_to_non_nullable
              as InitiateAddPaymentMethod?,
    ) as $Val);
  }

  /// Create a copy of InitiateAddPaymentMethodResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InitiateAddPaymentMethodCopyWith<$Res>? get initiateAddPaymentMethod {
    if (_value.initiateAddPaymentMethod == null) {
      return null;
    }

    return $InitiateAddPaymentMethodCopyWith<$Res>(
        _value.initiateAddPaymentMethod!, (value) {
      return _then(_value.copyWith(initiateAddPaymentMethod: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InitiateAddPaymentMethodResponseImplCopyWith<$Res>
    implements $InitiateAddPaymentMethodResponseCopyWith<$Res> {
  factory _$$InitiateAddPaymentMethodResponseImplCopyWith(
          _$InitiateAddPaymentMethodResponseImpl value,
          $Res Function(_$InitiateAddPaymentMethodResponseImpl) then) =
      __$$InitiateAddPaymentMethodResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({InitiateAddPaymentMethod? initiateAddPaymentMethod});

  @override
  $InitiateAddPaymentMethodCopyWith<$Res>? get initiateAddPaymentMethod;
}

/// @nodoc
class __$$InitiateAddPaymentMethodResponseImplCopyWithImpl<$Res>
    extends _$InitiateAddPaymentMethodResponseCopyWithImpl<$Res,
        _$InitiateAddPaymentMethodResponseImpl>
    implements _$$InitiateAddPaymentMethodResponseImplCopyWith<$Res> {
  __$$InitiateAddPaymentMethodResponseImplCopyWithImpl(
      _$InitiateAddPaymentMethodResponseImpl _value,
      $Res Function(_$InitiateAddPaymentMethodResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of InitiateAddPaymentMethodResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? initiateAddPaymentMethod = freezed,
  }) {
    return _then(_$InitiateAddPaymentMethodResponseImpl(
      initiateAddPaymentMethod: freezed == initiateAddPaymentMethod
          ? _value.initiateAddPaymentMethod
          : initiateAddPaymentMethod // ignore: cast_nullable_to_non_nullable
              as InitiateAddPaymentMethod?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InitiateAddPaymentMethodResponseImpl
    implements _InitiateAddPaymentMethodResponse {
  const _$InitiateAddPaymentMethodResponseImpl({this.initiateAddPaymentMethod});

  factory _$InitiateAddPaymentMethodResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InitiateAddPaymentMethodResponseImplFromJson(json);

  @override
  final InitiateAddPaymentMethod? initiateAddPaymentMethod;

  @override
  String toString() {
    return 'InitiateAddPaymentMethodResponse(initiateAddPaymentMethod: $initiateAddPaymentMethod)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitiateAddPaymentMethodResponseImpl &&
            (identical(
                    other.initiateAddPaymentMethod, initiateAddPaymentMethod) ||
                other.initiateAddPaymentMethod == initiateAddPaymentMethod));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, initiateAddPaymentMethod);

  /// Create a copy of InitiateAddPaymentMethodResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InitiateAddPaymentMethodResponseImplCopyWith<
          _$InitiateAddPaymentMethodResponseImpl>
      get copyWith => __$$InitiateAddPaymentMethodResponseImplCopyWithImpl<
          _$InitiateAddPaymentMethodResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InitiateAddPaymentMethodResponseImplToJson(
      this,
    );
  }
}

abstract class _InitiateAddPaymentMethodResponse
    implements InitiateAddPaymentMethodResponse {
  const factory _InitiateAddPaymentMethodResponse(
          {final InitiateAddPaymentMethod? initiateAddPaymentMethod}) =
      _$InitiateAddPaymentMethodResponseImpl;

  factory _InitiateAddPaymentMethodResponse.fromJson(
          Map<String, dynamic> json) =
      _$InitiateAddPaymentMethodResponseImpl.fromJson;

  @override
  InitiateAddPaymentMethod? get initiateAddPaymentMethod;

  /// Create a copy of InitiateAddPaymentMethodResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitiateAddPaymentMethodResponseImplCopyWith<
          _$InitiateAddPaymentMethodResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InitiateAddPaymentMethod _$InitiateAddPaymentMethodFromJson(
    Map<String, dynamic> json) {
  return _InitiateAddPaymentMethod.fromJson(json);
}

/// @nodoc
mixin _$InitiateAddPaymentMethod {
  String? get clientSecret => throw _privateConstructorUsedError;
  Customer? get customer => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  bool? get success => throw _privateConstructorUsedError;

  /// Serializes this InitiateAddPaymentMethod to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InitiateAddPaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InitiateAddPaymentMethodCopyWith<InitiateAddPaymentMethod> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InitiateAddPaymentMethodCopyWith<$Res> {
  factory $InitiateAddPaymentMethodCopyWith(InitiateAddPaymentMethod value,
          $Res Function(InitiateAddPaymentMethod) then) =
      _$InitiateAddPaymentMethodCopyWithImpl<$Res, InitiateAddPaymentMethod>;
  @useResult
  $Res call(
      {String? clientSecret,
      Customer? customer,
      String? message,
      bool? success});

  $CustomerCopyWith<$Res>? get customer;
}

/// @nodoc
class _$InitiateAddPaymentMethodCopyWithImpl<$Res,
        $Val extends InitiateAddPaymentMethod>
    implements $InitiateAddPaymentMethodCopyWith<$Res> {
  _$InitiateAddPaymentMethodCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InitiateAddPaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? clientSecret = freezed,
    Object? customer = freezed,
    Object? message = freezed,
    Object? success = freezed,
  }) {
    return _then(_value.copyWith(
      clientSecret: freezed == clientSecret
          ? _value.clientSecret
          : clientSecret // ignore: cast_nullable_to_non_nullable
              as String?,
      customer: freezed == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as Customer?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }

  /// Create a copy of InitiateAddPaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CustomerCopyWith<$Res>? get customer {
    if (_value.customer == null) {
      return null;
    }

    return $CustomerCopyWith<$Res>(_value.customer!, (value) {
      return _then(_value.copyWith(customer: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InitiateAddPaymentMethodImplCopyWith<$Res>
    implements $InitiateAddPaymentMethodCopyWith<$Res> {
  factory _$$InitiateAddPaymentMethodImplCopyWith(
          _$InitiateAddPaymentMethodImpl value,
          $Res Function(_$InitiateAddPaymentMethodImpl) then) =
      __$$InitiateAddPaymentMethodImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? clientSecret,
      Customer? customer,
      String? message,
      bool? success});

  @override
  $CustomerCopyWith<$Res>? get customer;
}

/// @nodoc
class __$$InitiateAddPaymentMethodImplCopyWithImpl<$Res>
    extends _$InitiateAddPaymentMethodCopyWithImpl<$Res,
        _$InitiateAddPaymentMethodImpl>
    implements _$$InitiateAddPaymentMethodImplCopyWith<$Res> {
  __$$InitiateAddPaymentMethodImplCopyWithImpl(
      _$InitiateAddPaymentMethodImpl _value,
      $Res Function(_$InitiateAddPaymentMethodImpl) _then)
      : super(_value, _then);

  /// Create a copy of InitiateAddPaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? clientSecret = freezed,
    Object? customer = freezed,
    Object? message = freezed,
    Object? success = freezed,
  }) {
    return _then(_$InitiateAddPaymentMethodImpl(
      clientSecret: freezed == clientSecret
          ? _value.clientSecret
          : clientSecret // ignore: cast_nullable_to_non_nullable
              as String?,
      customer: freezed == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as Customer?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InitiateAddPaymentMethodImpl implements _InitiateAddPaymentMethod {
  const _$InitiateAddPaymentMethodImpl(
      {this.clientSecret, this.customer, this.message, this.success});

  factory _$InitiateAddPaymentMethodImpl.fromJson(Map<String, dynamic> json) =>
      _$$InitiateAddPaymentMethodImplFromJson(json);

  @override
  final String? clientSecret;
  @override
  final Customer? customer;
  @override
  final String? message;
  @override
  final bool? success;

  @override
  String toString() {
    return 'InitiateAddPaymentMethod(clientSecret: $clientSecret, customer: $customer, message: $message, success: $success)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitiateAddPaymentMethodImpl &&
            (identical(other.clientSecret, clientSecret) ||
                other.clientSecret == clientSecret) &&
            (identical(other.customer, customer) ||
                other.customer == customer) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.success, success) || other.success == success));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, clientSecret, customer, message, success);

  /// Create a copy of InitiateAddPaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InitiateAddPaymentMethodImplCopyWith<_$InitiateAddPaymentMethodImpl>
      get copyWith => __$$InitiateAddPaymentMethodImplCopyWithImpl<
          _$InitiateAddPaymentMethodImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InitiateAddPaymentMethodImplToJson(
      this,
    );
  }
}

abstract class _InitiateAddPaymentMethod implements InitiateAddPaymentMethod {
  const factory _InitiateAddPaymentMethod(
      {final String? clientSecret,
      final Customer? customer,
      final String? message,
      final bool? success}) = _$InitiateAddPaymentMethodImpl;

  factory _InitiateAddPaymentMethod.fromJson(Map<String, dynamic> json) =
      _$InitiateAddPaymentMethodImpl.fromJson;

  @override
  String? get clientSecret;
  @override
  Customer? get customer;
  @override
  String? get message;
  @override
  bool? get success;

  /// Create a copy of InitiateAddPaymentMethod
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitiateAddPaymentMethodImplCopyWith<_$InitiateAddPaymentMethodImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Customer _$CustomerFromJson(Map<String, dynamic> json) {
  return _Customer.fromJson(json);
}

/// @nodoc
mixin _$Customer {
  String? get id => throw _privateConstructorUsedError;
  String? get stripeCustomerId => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Customer to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Customer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CustomerCopyWith<Customer> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomerCopyWith<$Res> {
  factory $CustomerCopyWith(Customer value, $Res Function(Customer) then) =
      _$CustomerCopyWithImpl<$Res, Customer>;
  @useResult
  $Res call(
      {String? id,
      String? stripeCustomerId,
      String? userId,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$CustomerCopyWithImpl<$Res, $Val extends Customer>
    implements $CustomerCopyWith<$Res> {
  _$CustomerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Customer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? stripeCustomerId = freezed,
    Object? userId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      stripeCustomerId: freezed == stripeCustomerId
          ? _value.stripeCustomerId
          : stripeCustomerId // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CustomerImplCopyWith<$Res>
    implements $CustomerCopyWith<$Res> {
  factory _$$CustomerImplCopyWith(
          _$CustomerImpl value, $Res Function(_$CustomerImpl) then) =
      __$$CustomerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? stripeCustomerId,
      String? userId,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$CustomerImplCopyWithImpl<$Res>
    extends _$CustomerCopyWithImpl<$Res, _$CustomerImpl>
    implements _$$CustomerImplCopyWith<$Res> {
  __$$CustomerImplCopyWithImpl(
      _$CustomerImpl _value, $Res Function(_$CustomerImpl) _then)
      : super(_value, _then);

  /// Create a copy of Customer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? stripeCustomerId = freezed,
    Object? userId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$CustomerImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      stripeCustomerId: freezed == stripeCustomerId
          ? _value.stripeCustomerId
          : stripeCustomerId // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomerImpl implements _Customer {
  const _$CustomerImpl(
      {this.id,
      this.stripeCustomerId,
      this.userId,
      this.createdAt,
      this.updatedAt});

  factory _$CustomerImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomerImplFromJson(json);

  @override
  final String? id;
  @override
  final String? stripeCustomerId;
  @override
  final String? userId;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Customer(id: $id, stripeCustomerId: $stripeCustomerId, userId: $userId, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.stripeCustomerId, stripeCustomerId) ||
                other.stripeCustomerId == stripeCustomerId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, stripeCustomerId, userId, createdAt, updatedAt);

  /// Create a copy of Customer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomerImplCopyWith<_$CustomerImpl> get copyWith =>
      __$$CustomerImplCopyWithImpl<_$CustomerImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomerImplToJson(
      this,
    );
  }
}

abstract class _Customer implements Customer {
  const factory _Customer(
      {final String? id,
      final String? stripeCustomerId,
      final String? userId,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$CustomerImpl;

  factory _Customer.fromJson(Map<String, dynamic> json) =
      _$CustomerImpl.fromJson;

  @override
  String? get id;
  @override
  String? get stripeCustomerId;
  @override
  String? get userId;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of Customer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomerImplCopyWith<_$CustomerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
