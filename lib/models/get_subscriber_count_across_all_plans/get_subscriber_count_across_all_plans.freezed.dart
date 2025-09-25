// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_subscriber_count_across_all_plans.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetSubscriberCountAcrossAllPlans _$GetSubscriberCountAcrossAllPlansFromJson(
    Map<String, dynamic> json) {
  return _GetSubscriberCountAcrossAllPlans.fromJson(json);
}

/// @nodoc
mixin _$GetSubscriberCountAcrossAllPlans {
  @JsonKey(name: 'totalSubscribers')
  int? get totalSubscribers => throw _privateConstructorUsedError;

  /// Serializes this GetSubscriberCountAcrossAllPlans to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetSubscriberCountAcrossAllPlans
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetSubscriberCountAcrossAllPlansCopyWith<GetSubscriberCountAcrossAllPlans>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetSubscriberCountAcrossAllPlansCopyWith<$Res> {
  factory $GetSubscriberCountAcrossAllPlansCopyWith(
          GetSubscriberCountAcrossAllPlans value,
          $Res Function(GetSubscriberCountAcrossAllPlans) then) =
      _$GetSubscriberCountAcrossAllPlansCopyWithImpl<$Res,
          GetSubscriberCountAcrossAllPlans>;
  @useResult
  $Res call({@JsonKey(name: 'totalSubscribers') int? totalSubscribers});
}

/// @nodoc
class _$GetSubscriberCountAcrossAllPlansCopyWithImpl<$Res,
        $Val extends GetSubscriberCountAcrossAllPlans>
    implements $GetSubscriberCountAcrossAllPlansCopyWith<$Res> {
  _$GetSubscriberCountAcrossAllPlansCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetSubscriberCountAcrossAllPlans
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSubscribers = freezed,
  }) {
    return _then(_value.copyWith(
      totalSubscribers: freezed == totalSubscribers
          ? _value.totalSubscribers
          : totalSubscribers // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetSubscriberCountAcrossAllPlansImplCopyWith<$Res>
    implements $GetSubscriberCountAcrossAllPlansCopyWith<$Res> {
  factory _$$GetSubscriberCountAcrossAllPlansImplCopyWith(
          _$GetSubscriberCountAcrossAllPlansImpl value,
          $Res Function(_$GetSubscriberCountAcrossAllPlansImpl) then) =
      __$$GetSubscriberCountAcrossAllPlansImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'totalSubscribers') int? totalSubscribers});
}

/// @nodoc
class __$$GetSubscriberCountAcrossAllPlansImplCopyWithImpl<$Res>
    extends _$GetSubscriberCountAcrossAllPlansCopyWithImpl<$Res,
        _$GetSubscriberCountAcrossAllPlansImpl>
    implements _$$GetSubscriberCountAcrossAllPlansImplCopyWith<$Res> {
  __$$GetSubscriberCountAcrossAllPlansImplCopyWithImpl(
      _$GetSubscriberCountAcrossAllPlansImpl _value,
      $Res Function(_$GetSubscriberCountAcrossAllPlansImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetSubscriberCountAcrossAllPlans
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSubscribers = freezed,
  }) {
    return _then(_$GetSubscriberCountAcrossAllPlansImpl(
      totalSubscribers: freezed == totalSubscribers
          ? _value.totalSubscribers
          : totalSubscribers // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetSubscriberCountAcrossAllPlansImpl
    implements _GetSubscriberCountAcrossAllPlans {
  const _$GetSubscriberCountAcrossAllPlansImpl(
      {@JsonKey(name: 'totalSubscribers') this.totalSubscribers});

  factory _$GetSubscriberCountAcrossAllPlansImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetSubscriberCountAcrossAllPlansImplFromJson(json);

  @override
  @JsonKey(name: 'totalSubscribers')
  final int? totalSubscribers;

  @override
  String toString() {
    return 'GetSubscriberCountAcrossAllPlans(totalSubscribers: $totalSubscribers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetSubscriberCountAcrossAllPlansImpl &&
            (identical(other.totalSubscribers, totalSubscribers) ||
                other.totalSubscribers == totalSubscribers));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalSubscribers);

  /// Create a copy of GetSubscriberCountAcrossAllPlans
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetSubscriberCountAcrossAllPlansImplCopyWith<
          _$GetSubscriberCountAcrossAllPlansImpl>
      get copyWith => __$$GetSubscriberCountAcrossAllPlansImplCopyWithImpl<
          _$GetSubscriberCountAcrossAllPlansImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetSubscriberCountAcrossAllPlansImplToJson(
      this,
    );
  }
}

abstract class _GetSubscriberCountAcrossAllPlans
    implements GetSubscriberCountAcrossAllPlans {
  const factory _GetSubscriberCountAcrossAllPlans(
          {@JsonKey(name: 'totalSubscribers') final int? totalSubscribers}) =
      _$GetSubscriberCountAcrossAllPlansImpl;

  factory _GetSubscriberCountAcrossAllPlans.fromJson(
          Map<String, dynamic> json) =
      _$GetSubscriberCountAcrossAllPlansImpl.fromJson;

  @override
  @JsonKey(name: 'totalSubscribers')
  int? get totalSubscribers;

  /// Create a copy of GetSubscriberCountAcrossAllPlans
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetSubscriberCountAcrossAllPlansImplCopyWith<
          _$GetSubscriberCountAcrossAllPlansImpl>
      get copyWith => throw _privateConstructorUsedError;
}
