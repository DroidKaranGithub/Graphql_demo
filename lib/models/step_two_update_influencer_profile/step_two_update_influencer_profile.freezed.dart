// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'step_two_update_influencer_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StepTwoUpdateInfluencerProfile _$StepTwoUpdateInfluencerProfileFromJson(
    Map<String, dynamic> json) {
  return _StepTwoUpdateInfluencerProfile.fromJson(json);
}

/// @nodoc
mixin _$StepTwoUpdateInfluencerProfile {
  String get message => throw _privateConstructorUsedError;
  bool get success => throw _privateConstructorUsedError;

  /// Serializes this StepTwoUpdateInfluencerProfile to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StepTwoUpdateInfluencerProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StepTwoUpdateInfluencerProfileCopyWith<StepTwoUpdateInfluencerProfile>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StepTwoUpdateInfluencerProfileCopyWith<$Res> {
  factory $StepTwoUpdateInfluencerProfileCopyWith(
          StepTwoUpdateInfluencerProfile value,
          $Res Function(StepTwoUpdateInfluencerProfile) then) =
      _$StepTwoUpdateInfluencerProfileCopyWithImpl<$Res,
          StepTwoUpdateInfluencerProfile>;
  @useResult
  $Res call({String message, bool success});
}

/// @nodoc
class _$StepTwoUpdateInfluencerProfileCopyWithImpl<$Res,
        $Val extends StepTwoUpdateInfluencerProfile>
    implements $StepTwoUpdateInfluencerProfileCopyWith<$Res> {
  _$StepTwoUpdateInfluencerProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StepTwoUpdateInfluencerProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? success = null,
  }) {
    return _then(_value.copyWith(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StepTwoUpdateInfluencerProfileImplCopyWith<$Res>
    implements $StepTwoUpdateInfluencerProfileCopyWith<$Res> {
  factory _$$StepTwoUpdateInfluencerProfileImplCopyWith(
          _$StepTwoUpdateInfluencerProfileImpl value,
          $Res Function(_$StepTwoUpdateInfluencerProfileImpl) then) =
      __$$StepTwoUpdateInfluencerProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, bool success});
}

/// @nodoc
class __$$StepTwoUpdateInfluencerProfileImplCopyWithImpl<$Res>
    extends _$StepTwoUpdateInfluencerProfileCopyWithImpl<$Res,
        _$StepTwoUpdateInfluencerProfileImpl>
    implements _$$StepTwoUpdateInfluencerProfileImplCopyWith<$Res> {
  __$$StepTwoUpdateInfluencerProfileImplCopyWithImpl(
      _$StepTwoUpdateInfluencerProfileImpl _value,
      $Res Function(_$StepTwoUpdateInfluencerProfileImpl) _then)
      : super(_value, _then);

  /// Create a copy of StepTwoUpdateInfluencerProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? success = null,
  }) {
    return _then(_$StepTwoUpdateInfluencerProfileImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StepTwoUpdateInfluencerProfileImpl
    implements _StepTwoUpdateInfluencerProfile {
  const _$StepTwoUpdateInfluencerProfileImpl(
      {required this.message, required this.success});

  factory _$StepTwoUpdateInfluencerProfileImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$StepTwoUpdateInfluencerProfileImplFromJson(json);

  @override
  final String message;
  @override
  final bool success;

  @override
  String toString() {
    return 'StepTwoUpdateInfluencerProfile(message: $message, success: $success)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StepTwoUpdateInfluencerProfileImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.success, success) || other.success == success));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, message, success);

  /// Create a copy of StepTwoUpdateInfluencerProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StepTwoUpdateInfluencerProfileImplCopyWith<
          _$StepTwoUpdateInfluencerProfileImpl>
      get copyWith => __$$StepTwoUpdateInfluencerProfileImplCopyWithImpl<
          _$StepTwoUpdateInfluencerProfileImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StepTwoUpdateInfluencerProfileImplToJson(
      this,
    );
  }
}

abstract class _StepTwoUpdateInfluencerProfile
    implements StepTwoUpdateInfluencerProfile {
  const factory _StepTwoUpdateInfluencerProfile(
      {required final String message,
      required final bool success}) = _$StepTwoUpdateInfluencerProfileImpl;

  factory _StepTwoUpdateInfluencerProfile.fromJson(Map<String, dynamic> json) =
      _$StepTwoUpdateInfluencerProfileImpl.fromJson;

  @override
  String get message;
  @override
  bool get success;

  /// Create a copy of StepTwoUpdateInfluencerProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StepTwoUpdateInfluencerProfileImplCopyWith<
          _$StepTwoUpdateInfluencerProfileImpl>
      get copyWith => throw _privateConstructorUsedError;
}
