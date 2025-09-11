// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_consent.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CreateConsent _$CreateConsentFromJson(Map<String, dynamic> json) {
  return _CreateConsent.fromJson(json);
}

/// @nodoc
mixin _$CreateConsent {
  CreateConsentData get createConsent => throw _privateConstructorUsedError;

  /// Serializes this CreateConsent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateConsent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateConsentCopyWith<CreateConsent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateConsentCopyWith<$Res> {
  factory $CreateConsentCopyWith(
          CreateConsent value, $Res Function(CreateConsent) then) =
      _$CreateConsentCopyWithImpl<$Res, CreateConsent>;
  @useResult
  $Res call({CreateConsentData createConsent});

  $CreateConsentDataCopyWith<$Res> get createConsent;
}

/// @nodoc
class _$CreateConsentCopyWithImpl<$Res, $Val extends CreateConsent>
    implements $CreateConsentCopyWith<$Res> {
  _$CreateConsentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateConsent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createConsent = null,
  }) {
    return _then(_value.copyWith(
      createConsent: null == createConsent
          ? _value.createConsent
          : createConsent // ignore: cast_nullable_to_non_nullable
              as CreateConsentData,
    ) as $Val);
  }

  /// Create a copy of CreateConsent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CreateConsentDataCopyWith<$Res> get createConsent {
    return $CreateConsentDataCopyWith<$Res>(_value.createConsent, (value) {
      return _then(_value.copyWith(createConsent: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CreateConsentImplCopyWith<$Res>
    implements $CreateConsentCopyWith<$Res> {
  factory _$$CreateConsentImplCopyWith(
          _$CreateConsentImpl value, $Res Function(_$CreateConsentImpl) then) =
      __$$CreateConsentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({CreateConsentData createConsent});

  @override
  $CreateConsentDataCopyWith<$Res> get createConsent;
}

/// @nodoc
class __$$CreateConsentImplCopyWithImpl<$Res>
    extends _$CreateConsentCopyWithImpl<$Res, _$CreateConsentImpl>
    implements _$$CreateConsentImplCopyWith<$Res> {
  __$$CreateConsentImplCopyWithImpl(
      _$CreateConsentImpl _value, $Res Function(_$CreateConsentImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateConsent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createConsent = null,
  }) {
    return _then(_$CreateConsentImpl(
      createConsent: null == createConsent
          ? _value.createConsent
          : createConsent // ignore: cast_nullable_to_non_nullable
              as CreateConsentData,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateConsentImpl implements _CreateConsent {
  const _$CreateConsentImpl({required this.createConsent});

  factory _$CreateConsentImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateConsentImplFromJson(json);

  @override
  final CreateConsentData createConsent;

  @override
  String toString() {
    return 'CreateConsent(createConsent: $createConsent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateConsentImpl &&
            (identical(other.createConsent, createConsent) ||
                other.createConsent == createConsent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, createConsent);

  /// Create a copy of CreateConsent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateConsentImplCopyWith<_$CreateConsentImpl> get copyWith =>
      __$$CreateConsentImplCopyWithImpl<_$CreateConsentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateConsentImplToJson(
      this,
    );
  }
}

abstract class _CreateConsent implements CreateConsent {
  const factory _CreateConsent(
      {required final CreateConsentData createConsent}) = _$CreateConsentImpl;

  factory _CreateConsent.fromJson(Map<String, dynamic> json) =
      _$CreateConsentImpl.fromJson;

  @override
  CreateConsentData get createConsent;

  /// Create a copy of CreateConsent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateConsentImplCopyWith<_$CreateConsentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateConsentData _$CreateConsentDataFromJson(Map<String, dynamic> json) {
  return _CreateConsentData.fromJson(json);
}

/// @nodoc
mixin _$CreateConsentData {
  String get consentId => throw _privateConstructorUsedError;
  String get consentText => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this CreateConsentData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateConsentData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateConsentDataCopyWith<CreateConsentData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateConsentDataCopyWith<$Res> {
  factory $CreateConsentDataCopyWith(
          CreateConsentData value, $Res Function(CreateConsentData) then) =
      _$CreateConsentDataCopyWithImpl<$Res, CreateConsentData>;
  @useResult
  $Res call({String consentId, String consentText, String message});
}

/// @nodoc
class _$CreateConsentDataCopyWithImpl<$Res, $Val extends CreateConsentData>
    implements $CreateConsentDataCopyWith<$Res> {
  _$CreateConsentDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateConsentData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? consentId = null,
    Object? consentText = null,
    Object? message = null,
  }) {
    return _then(_value.copyWith(
      consentId: null == consentId
          ? _value.consentId
          : consentId // ignore: cast_nullable_to_non_nullable
              as String,
      consentText: null == consentText
          ? _value.consentText
          : consentText // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateConsentDataImplCopyWith<$Res>
    implements $CreateConsentDataCopyWith<$Res> {
  factory _$$CreateConsentDataImplCopyWith(_$CreateConsentDataImpl value,
          $Res Function(_$CreateConsentDataImpl) then) =
      __$$CreateConsentDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String consentId, String consentText, String message});
}

/// @nodoc
class __$$CreateConsentDataImplCopyWithImpl<$Res>
    extends _$CreateConsentDataCopyWithImpl<$Res, _$CreateConsentDataImpl>
    implements _$$CreateConsentDataImplCopyWith<$Res> {
  __$$CreateConsentDataImplCopyWithImpl(_$CreateConsentDataImpl _value,
      $Res Function(_$CreateConsentDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateConsentData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? consentId = null,
    Object? consentText = null,
    Object? message = null,
  }) {
    return _then(_$CreateConsentDataImpl(
      consentId: null == consentId
          ? _value.consentId
          : consentId // ignore: cast_nullable_to_non_nullable
              as String,
      consentText: null == consentText
          ? _value.consentText
          : consentText // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateConsentDataImpl implements _CreateConsentData {
  const _$CreateConsentDataImpl(
      {required this.consentId,
      required this.consentText,
      required this.message});

  factory _$CreateConsentDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateConsentDataImplFromJson(json);

  @override
  final String consentId;
  @override
  final String consentText;
  @override
  final String message;

  @override
  String toString() {
    return 'CreateConsentData(consentId: $consentId, consentText: $consentText, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateConsentDataImpl &&
            (identical(other.consentId, consentId) ||
                other.consentId == consentId) &&
            (identical(other.consentText, consentText) ||
                other.consentText == consentText) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, consentId, consentText, message);

  /// Create a copy of CreateConsentData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateConsentDataImplCopyWith<_$CreateConsentDataImpl> get copyWith =>
      __$$CreateConsentDataImplCopyWithImpl<_$CreateConsentDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateConsentDataImplToJson(
      this,
    );
  }
}

abstract class _CreateConsentData implements CreateConsentData {
  const factory _CreateConsentData(
      {required final String consentId,
      required final String consentText,
      required final String message}) = _$CreateConsentDataImpl;

  factory _CreateConsentData.fromJson(Map<String, dynamic> json) =
      _$CreateConsentDataImpl.fromJson;

  @override
  String get consentId;
  @override
  String get consentText;
  @override
  String get message;

  /// Create a copy of CreateConsentData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateConsentDataImplCopyWith<_$CreateConsentDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
