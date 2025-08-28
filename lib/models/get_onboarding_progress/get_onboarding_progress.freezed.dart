// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_onboarding_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetOnboardingProgressResponse _$GetOnboardingProgressResponseFromJson(
    Map<String, dynamic> json) {
  return _GetOnboardingProgressResponse.fromJson(json);
}

/// @nodoc
mixin _$GetOnboardingProgressResponse {
  GetOnboardingProgress? get getOnboardingProgress =>
      throw _privateConstructorUsedError;

  /// Serializes this GetOnboardingProgressResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetOnboardingProgressResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetOnboardingProgressResponseCopyWith<GetOnboardingProgressResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetOnboardingProgressResponseCopyWith<$Res> {
  factory $GetOnboardingProgressResponseCopyWith(
          GetOnboardingProgressResponse value,
          $Res Function(GetOnboardingProgressResponse) then) =
      _$GetOnboardingProgressResponseCopyWithImpl<$Res,
          GetOnboardingProgressResponse>;
  @useResult
  $Res call({GetOnboardingProgress? getOnboardingProgress});

  $GetOnboardingProgressCopyWith<$Res>? get getOnboardingProgress;
}

/// @nodoc
class _$GetOnboardingProgressResponseCopyWithImpl<$Res,
        $Val extends GetOnboardingProgressResponse>
    implements $GetOnboardingProgressResponseCopyWith<$Res> {
  _$GetOnboardingProgressResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetOnboardingProgressResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getOnboardingProgress = freezed,
  }) {
    return _then(_value.copyWith(
      getOnboardingProgress: freezed == getOnboardingProgress
          ? _value.getOnboardingProgress
          : getOnboardingProgress // ignore: cast_nullable_to_non_nullable
              as GetOnboardingProgress?,
    ) as $Val);
  }

  /// Create a copy of GetOnboardingProgressResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GetOnboardingProgressCopyWith<$Res>? get getOnboardingProgress {
    if (_value.getOnboardingProgress == null) {
      return null;
    }

    return $GetOnboardingProgressCopyWith<$Res>(_value.getOnboardingProgress!,
        (value) {
      return _then(_value.copyWith(getOnboardingProgress: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetOnboardingProgressResponseImplCopyWith<$Res>
    implements $GetOnboardingProgressResponseCopyWith<$Res> {
  factory _$$GetOnboardingProgressResponseImplCopyWith(
          _$GetOnboardingProgressResponseImpl value,
          $Res Function(_$GetOnboardingProgressResponseImpl) then) =
      __$$GetOnboardingProgressResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({GetOnboardingProgress? getOnboardingProgress});

  @override
  $GetOnboardingProgressCopyWith<$Res>? get getOnboardingProgress;
}

/// @nodoc
class __$$GetOnboardingProgressResponseImplCopyWithImpl<$Res>
    extends _$GetOnboardingProgressResponseCopyWithImpl<$Res,
        _$GetOnboardingProgressResponseImpl>
    implements _$$GetOnboardingProgressResponseImplCopyWith<$Res> {
  __$$GetOnboardingProgressResponseImplCopyWithImpl(
      _$GetOnboardingProgressResponseImpl _value,
      $Res Function(_$GetOnboardingProgressResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetOnboardingProgressResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getOnboardingProgress = freezed,
  }) {
    return _then(_$GetOnboardingProgressResponseImpl(
      getOnboardingProgress: freezed == getOnboardingProgress
          ? _value.getOnboardingProgress
          : getOnboardingProgress // ignore: cast_nullable_to_non_nullable
              as GetOnboardingProgress?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetOnboardingProgressResponseImpl
    implements _GetOnboardingProgressResponse {
  const _$GetOnboardingProgressResponseImpl({this.getOnboardingProgress});

  factory _$GetOnboardingProgressResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetOnboardingProgressResponseImplFromJson(json);

  @override
  final GetOnboardingProgress? getOnboardingProgress;

  @override
  String toString() {
    return 'GetOnboardingProgressResponse(getOnboardingProgress: $getOnboardingProgress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetOnboardingProgressResponseImpl &&
            (identical(other.getOnboardingProgress, getOnboardingProgress) ||
                other.getOnboardingProgress == getOnboardingProgress));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, getOnboardingProgress);

  /// Create a copy of GetOnboardingProgressResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetOnboardingProgressResponseImplCopyWith<
          _$GetOnboardingProgressResponseImpl>
      get copyWith => __$$GetOnboardingProgressResponseImplCopyWithImpl<
          _$GetOnboardingProgressResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetOnboardingProgressResponseImplToJson(
      this,
    );
  }
}

abstract class _GetOnboardingProgressResponse
    implements GetOnboardingProgressResponse {
  const factory _GetOnboardingProgressResponse(
          {final GetOnboardingProgress? getOnboardingProgress}) =
      _$GetOnboardingProgressResponseImpl;

  factory _GetOnboardingProgressResponse.fromJson(Map<String, dynamic> json) =
      _$GetOnboardingProgressResponseImpl.fromJson;

  @override
  GetOnboardingProgress? get getOnboardingProgress;

  /// Create a copy of GetOnboardingProgressResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetOnboardingProgressResponseImplCopyWith<
          _$GetOnboardingProgressResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

GetOnboardingProgress _$GetOnboardingProgressFromJson(
    Map<String, dynamic> json) {
  return _GetOnboardingProgress.fromJson(json);
}

/// @nodoc
mixin _$GetOnboardingProgress {
  bool? get success => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  OnboardingProgress? get progress => throw _privateConstructorUsedError;

  /// Serializes this GetOnboardingProgress to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetOnboardingProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetOnboardingProgressCopyWith<GetOnboardingProgress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetOnboardingProgressCopyWith<$Res> {
  factory $GetOnboardingProgressCopyWith(GetOnboardingProgress value,
          $Res Function(GetOnboardingProgress) then) =
      _$GetOnboardingProgressCopyWithImpl<$Res, GetOnboardingProgress>;
  @useResult
  $Res call({bool? success, String? message, OnboardingProgress? progress});

  $OnboardingProgressCopyWith<$Res>? get progress;
}

/// @nodoc
class _$GetOnboardingProgressCopyWithImpl<$Res,
        $Val extends GetOnboardingProgress>
    implements $GetOnboardingProgressCopyWith<$Res> {
  _$GetOnboardingProgressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetOnboardingProgress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = freezed,
    Object? message = freezed,
    Object? progress = freezed,
  }) {
    return _then(_value.copyWith(
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      progress: freezed == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as OnboardingProgress?,
    ) as $Val);
  }

  /// Create a copy of GetOnboardingProgress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OnboardingProgressCopyWith<$Res>? get progress {
    if (_value.progress == null) {
      return null;
    }

    return $OnboardingProgressCopyWith<$Res>(_value.progress!, (value) {
      return _then(_value.copyWith(progress: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetOnboardingProgressImplCopyWith<$Res>
    implements $GetOnboardingProgressCopyWith<$Res> {
  factory _$$GetOnboardingProgressImplCopyWith(
          _$GetOnboardingProgressImpl value,
          $Res Function(_$GetOnboardingProgressImpl) then) =
      __$$GetOnboardingProgressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool? success, String? message, OnboardingProgress? progress});

  @override
  $OnboardingProgressCopyWith<$Res>? get progress;
}

/// @nodoc
class __$$GetOnboardingProgressImplCopyWithImpl<$Res>
    extends _$GetOnboardingProgressCopyWithImpl<$Res,
        _$GetOnboardingProgressImpl>
    implements _$$GetOnboardingProgressImplCopyWith<$Res> {
  __$$GetOnboardingProgressImplCopyWithImpl(_$GetOnboardingProgressImpl _value,
      $Res Function(_$GetOnboardingProgressImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetOnboardingProgress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = freezed,
    Object? message = freezed,
    Object? progress = freezed,
  }) {
    return _then(_$GetOnboardingProgressImpl(
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      progress: freezed == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as OnboardingProgress?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetOnboardingProgressImpl implements _GetOnboardingProgress {
  const _$GetOnboardingProgressImpl(
      {this.success, this.message, this.progress});

  factory _$GetOnboardingProgressImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetOnboardingProgressImplFromJson(json);

  @override
  final bool? success;
  @override
  final String? message;
  @override
  final OnboardingProgress? progress;

  @override
  String toString() {
    return 'GetOnboardingProgress(success: $success, message: $message, progress: $progress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetOnboardingProgressImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.progress, progress) ||
                other.progress == progress));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, message, progress);

  /// Create a copy of GetOnboardingProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetOnboardingProgressImplCopyWith<_$GetOnboardingProgressImpl>
      get copyWith => __$$GetOnboardingProgressImplCopyWithImpl<
          _$GetOnboardingProgressImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetOnboardingProgressImplToJson(
      this,
    );
  }
}

abstract class _GetOnboardingProgress implements GetOnboardingProgress {
  const factory _GetOnboardingProgress(
      {final bool? success,
      final String? message,
      final OnboardingProgress? progress}) = _$GetOnboardingProgressImpl;

  factory _GetOnboardingProgress.fromJson(Map<String, dynamic> json) =
      _$GetOnboardingProgressImpl.fromJson;

  @override
  bool? get success;
  @override
  String? get message;
  @override
  OnboardingProgress? get progress;

  /// Create a copy of GetOnboardingProgress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetOnboardingProgressImplCopyWith<_$GetOnboardingProgressImpl>
      get copyWith => throw _privateConstructorUsedError;
}

OnboardingProgress _$OnboardingProgressFromJson(Map<String, dynamic> json) {
  return _OnboardingProgress.fromJson(json);
}

/// @nodoc
mixin _$OnboardingProgress {
  String? get influencerId => throw _privateConstructorUsedError;
  int? get currentStep => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  List<int>? get completedSteps => throw _privateConstructorUsedError;
  int? get totalSteps => throw _privateConstructorUsedError;
  int? get completionPercentage => throw _privateConstructorUsedError;
  DateTime? get lastCompletedAt => throw _privateConstructorUsedError;

  /// Serializes this OnboardingProgress to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OnboardingProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OnboardingProgressCopyWith<OnboardingProgress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnboardingProgressCopyWith<$Res> {
  factory $OnboardingProgressCopyWith(
          OnboardingProgress value, $Res Function(OnboardingProgress) then) =
      _$OnboardingProgressCopyWithImpl<$Res, OnboardingProgress>;
  @useResult
  $Res call(
      {String? influencerId,
      int? currentStep,
      String? status,
      List<int>? completedSteps,
      int? totalSteps,
      int? completionPercentage,
      DateTime? lastCompletedAt});
}

/// @nodoc
class _$OnboardingProgressCopyWithImpl<$Res, $Val extends OnboardingProgress>
    implements $OnboardingProgressCopyWith<$Res> {
  _$OnboardingProgressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OnboardingProgress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? influencerId = freezed,
    Object? currentStep = freezed,
    Object? status = freezed,
    Object? completedSteps = freezed,
    Object? totalSteps = freezed,
    Object? completionPercentage = freezed,
    Object? lastCompletedAt = freezed,
  }) {
    return _then(_value.copyWith(
      influencerId: freezed == influencerId
          ? _value.influencerId
          : influencerId // ignore: cast_nullable_to_non_nullable
              as String?,
      currentStep: freezed == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      completedSteps: freezed == completedSteps
          ? _value.completedSteps
          : completedSteps // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      totalSteps: freezed == totalSteps
          ? _value.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int?,
      completionPercentage: freezed == completionPercentage
          ? _value.completionPercentage
          : completionPercentage // ignore: cast_nullable_to_non_nullable
              as int?,
      lastCompletedAt: freezed == lastCompletedAt
          ? _value.lastCompletedAt
          : lastCompletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OnboardingProgressImplCopyWith<$Res>
    implements $OnboardingProgressCopyWith<$Res> {
  factory _$$OnboardingProgressImplCopyWith(_$OnboardingProgressImpl value,
          $Res Function(_$OnboardingProgressImpl) then) =
      __$$OnboardingProgressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? influencerId,
      int? currentStep,
      String? status,
      List<int>? completedSteps,
      int? totalSteps,
      int? completionPercentage,
      DateTime? lastCompletedAt});
}

/// @nodoc
class __$$OnboardingProgressImplCopyWithImpl<$Res>
    extends _$OnboardingProgressCopyWithImpl<$Res, _$OnboardingProgressImpl>
    implements _$$OnboardingProgressImplCopyWith<$Res> {
  __$$OnboardingProgressImplCopyWithImpl(_$OnboardingProgressImpl _value,
      $Res Function(_$OnboardingProgressImpl) _then)
      : super(_value, _then);

  /// Create a copy of OnboardingProgress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? influencerId = freezed,
    Object? currentStep = freezed,
    Object? status = freezed,
    Object? completedSteps = freezed,
    Object? totalSteps = freezed,
    Object? completionPercentage = freezed,
    Object? lastCompletedAt = freezed,
  }) {
    return _then(_$OnboardingProgressImpl(
      influencerId: freezed == influencerId
          ? _value.influencerId
          : influencerId // ignore: cast_nullable_to_non_nullable
              as String?,
      currentStep: freezed == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      completedSteps: freezed == completedSteps
          ? _value._completedSteps
          : completedSteps // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      totalSteps: freezed == totalSteps
          ? _value.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int?,
      completionPercentage: freezed == completionPercentage
          ? _value.completionPercentage
          : completionPercentage // ignore: cast_nullable_to_non_nullable
              as int?,
      lastCompletedAt: freezed == lastCompletedAt
          ? _value.lastCompletedAt
          : lastCompletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnboardingProgressImpl implements _OnboardingProgress {
  const _$OnboardingProgressImpl(
      {this.influencerId,
      this.currentStep,
      this.status,
      final List<int>? completedSteps,
      this.totalSteps,
      this.completionPercentage,
      this.lastCompletedAt})
      : _completedSteps = completedSteps;

  factory _$OnboardingProgressImpl.fromJson(Map<String, dynamic> json) =>
      _$$OnboardingProgressImplFromJson(json);

  @override
  final String? influencerId;
  @override
  final int? currentStep;
  @override
  final String? status;
  final List<int>? _completedSteps;
  @override
  List<int>? get completedSteps {
    final value = _completedSteps;
    if (value == null) return null;
    if (_completedSteps is EqualUnmodifiableListView) return _completedSteps;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final int? totalSteps;
  @override
  final int? completionPercentage;
  @override
  final DateTime? lastCompletedAt;

  @override
  String toString() {
    return 'OnboardingProgress(influencerId: $influencerId, currentStep: $currentStep, status: $status, completedSteps: $completedSteps, totalSteps: $totalSteps, completionPercentage: $completionPercentage, lastCompletedAt: $lastCompletedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnboardingProgressImpl &&
            (identical(other.influencerId, influencerId) ||
                other.influencerId == influencerId) &&
            (identical(other.currentStep, currentStep) ||
                other.currentStep == currentStep) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._completedSteps, _completedSteps) &&
            (identical(other.totalSteps, totalSteps) ||
                other.totalSteps == totalSteps) &&
            (identical(other.completionPercentage, completionPercentage) ||
                other.completionPercentage == completionPercentage) &&
            (identical(other.lastCompletedAt, lastCompletedAt) ||
                other.lastCompletedAt == lastCompletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      influencerId,
      currentStep,
      status,
      const DeepCollectionEquality().hash(_completedSteps),
      totalSteps,
      completionPercentage,
      lastCompletedAt);

  /// Create a copy of OnboardingProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnboardingProgressImplCopyWith<_$OnboardingProgressImpl> get copyWith =>
      __$$OnboardingProgressImplCopyWithImpl<_$OnboardingProgressImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnboardingProgressImplToJson(
      this,
    );
  }
}

abstract class _OnboardingProgress implements OnboardingProgress {
  const factory _OnboardingProgress(
      {final String? influencerId,
      final int? currentStep,
      final String? status,
      final List<int>? completedSteps,
      final int? totalSteps,
      final int? completionPercentage,
      final DateTime? lastCompletedAt}) = _$OnboardingProgressImpl;

  factory _OnboardingProgress.fromJson(Map<String, dynamic> json) =
      _$OnboardingProgressImpl.fromJson;

  @override
  String? get influencerId;
  @override
  int? get currentStep;
  @override
  String? get status;
  @override
  List<int>? get completedSteps;
  @override
  int? get totalSteps;
  @override
  int? get completionPercentage;
  @override
  DateTime? get lastCompletedAt;

  /// Create a copy of OnboardingProgress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnboardingProgressImplCopyWith<_$OnboardingProgressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
