// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_payment_methods_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ListPaymentMethodsResponse _$ListPaymentMethodsResponseFromJson(
    Map<String, dynamic> json) {
  return _ListPaymentMethodsResponse.fromJson(json);
}

/// @nodoc
mixin _$ListPaymentMethodsResponse {
  ListPaymentMethodsData get data => throw _privateConstructorUsedError;

  /// Serializes this ListPaymentMethodsResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListPaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListPaymentMethodsResponseCopyWith<ListPaymentMethodsResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListPaymentMethodsResponseCopyWith<$Res> {
  factory $ListPaymentMethodsResponseCopyWith(ListPaymentMethodsResponse value,
          $Res Function(ListPaymentMethodsResponse) then) =
      _$ListPaymentMethodsResponseCopyWithImpl<$Res,
          ListPaymentMethodsResponse>;
  @useResult
  $Res call({ListPaymentMethodsData data});

  $ListPaymentMethodsDataCopyWith<$Res> get data;
}

/// @nodoc
class _$ListPaymentMethodsResponseCopyWithImpl<$Res,
        $Val extends ListPaymentMethodsResponse>
    implements $ListPaymentMethodsResponseCopyWith<$Res> {
  _$ListPaymentMethodsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListPaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as ListPaymentMethodsData,
    ) as $Val);
  }

  /// Create a copy of ListPaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ListPaymentMethodsDataCopyWith<$Res> get data {
    return $ListPaymentMethodsDataCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ListPaymentMethodsResponseImplCopyWith<$Res>
    implements $ListPaymentMethodsResponseCopyWith<$Res> {
  factory _$$ListPaymentMethodsResponseImplCopyWith(
          _$ListPaymentMethodsResponseImpl value,
          $Res Function(_$ListPaymentMethodsResponseImpl) then) =
      __$$ListPaymentMethodsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ListPaymentMethodsData data});

  @override
  $ListPaymentMethodsDataCopyWith<$Res> get data;
}

/// @nodoc
class __$$ListPaymentMethodsResponseImplCopyWithImpl<$Res>
    extends _$ListPaymentMethodsResponseCopyWithImpl<$Res,
        _$ListPaymentMethodsResponseImpl>
    implements _$$ListPaymentMethodsResponseImplCopyWith<$Res> {
  __$$ListPaymentMethodsResponseImplCopyWithImpl(
      _$ListPaymentMethodsResponseImpl _value,
      $Res Function(_$ListPaymentMethodsResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListPaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_$ListPaymentMethodsResponseImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as ListPaymentMethodsData,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListPaymentMethodsResponseImpl implements _ListPaymentMethodsResponse {
  const _$ListPaymentMethodsResponseImpl({required this.data});

  factory _$ListPaymentMethodsResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ListPaymentMethodsResponseImplFromJson(json);

  @override
  final ListPaymentMethodsData data;

  @override
  String toString() {
    return 'ListPaymentMethodsResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListPaymentMethodsResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of ListPaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListPaymentMethodsResponseImplCopyWith<_$ListPaymentMethodsResponseImpl>
      get copyWith => __$$ListPaymentMethodsResponseImplCopyWithImpl<
          _$ListPaymentMethodsResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListPaymentMethodsResponseImplToJson(
      this,
    );
  }
}

abstract class _ListPaymentMethodsResponse
    implements ListPaymentMethodsResponse {
  const factory _ListPaymentMethodsResponse(
          {required final ListPaymentMethodsData data}) =
      _$ListPaymentMethodsResponseImpl;

  factory _ListPaymentMethodsResponse.fromJson(Map<String, dynamic> json) =
      _$ListPaymentMethodsResponseImpl.fromJson;

  @override
  ListPaymentMethodsData get data;

  /// Create a copy of ListPaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListPaymentMethodsResponseImplCopyWith<_$ListPaymentMethodsResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ListPaymentMethodsData _$ListPaymentMethodsDataFromJson(
    Map<String, dynamic> json) {
  return _ListPaymentMethodsData.fromJson(json);
}

/// @nodoc
mixin _$ListPaymentMethodsData {
  List<PaymentMethod> get listPaymentMethods =>
      throw _privateConstructorUsedError;

  /// Serializes this ListPaymentMethodsData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListPaymentMethodsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListPaymentMethodsDataCopyWith<ListPaymentMethodsData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListPaymentMethodsDataCopyWith<$Res> {
  factory $ListPaymentMethodsDataCopyWith(ListPaymentMethodsData value,
          $Res Function(ListPaymentMethodsData) then) =
      _$ListPaymentMethodsDataCopyWithImpl<$Res, ListPaymentMethodsData>;
  @useResult
  $Res call({List<PaymentMethod> listPaymentMethods});
}

/// @nodoc
class _$ListPaymentMethodsDataCopyWithImpl<$Res,
        $Val extends ListPaymentMethodsData>
    implements $ListPaymentMethodsDataCopyWith<$Res> {
  _$ListPaymentMethodsDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListPaymentMethodsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? listPaymentMethods = null,
  }) {
    return _then(_value.copyWith(
      listPaymentMethods: null == listPaymentMethods
          ? _value.listPaymentMethods
          : listPaymentMethods // ignore: cast_nullable_to_non_nullable
              as List<PaymentMethod>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListPaymentMethodsDataImplCopyWith<$Res>
    implements $ListPaymentMethodsDataCopyWith<$Res> {
  factory _$$ListPaymentMethodsDataImplCopyWith(
          _$ListPaymentMethodsDataImpl value,
          $Res Function(_$ListPaymentMethodsDataImpl) then) =
      __$$ListPaymentMethodsDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<PaymentMethod> listPaymentMethods});
}

/// @nodoc
class __$$ListPaymentMethodsDataImplCopyWithImpl<$Res>
    extends _$ListPaymentMethodsDataCopyWithImpl<$Res,
        _$ListPaymentMethodsDataImpl>
    implements _$$ListPaymentMethodsDataImplCopyWith<$Res> {
  __$$ListPaymentMethodsDataImplCopyWithImpl(
      _$ListPaymentMethodsDataImpl _value,
      $Res Function(_$ListPaymentMethodsDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListPaymentMethodsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? listPaymentMethods = null,
  }) {
    return _then(_$ListPaymentMethodsDataImpl(
      listPaymentMethods: null == listPaymentMethods
          ? _value._listPaymentMethods
          : listPaymentMethods // ignore: cast_nullable_to_non_nullable
              as List<PaymentMethod>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListPaymentMethodsDataImpl implements _ListPaymentMethodsData {
  const _$ListPaymentMethodsDataImpl(
      {required final List<PaymentMethod> listPaymentMethods})
      : _listPaymentMethods = listPaymentMethods;

  factory _$ListPaymentMethodsDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListPaymentMethodsDataImplFromJson(json);

  final List<PaymentMethod> _listPaymentMethods;
  @override
  List<PaymentMethod> get listPaymentMethods {
    if (_listPaymentMethods is EqualUnmodifiableListView)
      return _listPaymentMethods;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_listPaymentMethods);
  }

  @override
  String toString() {
    return 'ListPaymentMethodsData(listPaymentMethods: $listPaymentMethods)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListPaymentMethodsDataImpl &&
            const DeepCollectionEquality()
                .equals(other._listPaymentMethods, _listPaymentMethods));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_listPaymentMethods));

  /// Create a copy of ListPaymentMethodsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListPaymentMethodsDataImplCopyWith<_$ListPaymentMethodsDataImpl>
      get copyWith => __$$ListPaymentMethodsDataImplCopyWithImpl<
          _$ListPaymentMethodsDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListPaymentMethodsDataImplToJson(
      this,
    );
  }
}

abstract class _ListPaymentMethodsData implements ListPaymentMethodsData {
  const factory _ListPaymentMethodsData(
          {required final List<PaymentMethod> listPaymentMethods}) =
      _$ListPaymentMethodsDataImpl;

  factory _ListPaymentMethodsData.fromJson(Map<String, dynamic> json) =
      _$ListPaymentMethodsDataImpl.fromJson;

  @override
  List<PaymentMethod> get listPaymentMethods;

  /// Create a copy of ListPaymentMethodsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListPaymentMethodsDataImplCopyWith<_$ListPaymentMethodsDataImpl>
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
