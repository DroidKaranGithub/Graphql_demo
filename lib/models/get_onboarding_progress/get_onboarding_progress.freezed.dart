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
  bool? get success => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  Progress? get progress => throw _privateConstructorUsedError;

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
  $Res call({bool? success, String? message, Progress? progress});

  $ProgressCopyWith<$Res>? get progress;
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
              as Progress?,
    ) as $Val);
  }

  /// Create a copy of GetOnboardingProgressResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProgressCopyWith<$Res>? get progress {
    if (_value.progress == null) {
      return null;
    }

    return $ProgressCopyWith<$Res>(_value.progress!, (value) {
      return _then(_value.copyWith(progress: value) as $Val);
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
  $Res call({bool? success, String? message, Progress? progress});

  @override
  $ProgressCopyWith<$Res>? get progress;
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
    Object? success = freezed,
    Object? message = freezed,
    Object? progress = freezed,
  }) {
    return _then(_$GetOnboardingProgressResponseImpl(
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
              as Progress?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetOnboardingProgressResponseImpl
    implements _GetOnboardingProgressResponse {
  const _$GetOnboardingProgressResponseImpl(
      {this.success, this.message, this.progress});

  factory _$GetOnboardingProgressResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetOnboardingProgressResponseImplFromJson(json);

  @override
  final bool? success;
  @override
  final String? message;
  @override
  final Progress? progress;

  @override
  String toString() {
    return 'GetOnboardingProgressResponse(success: $success, message: $message, progress: $progress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetOnboardingProgressResponseImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.progress, progress) ||
                other.progress == progress));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, message, progress);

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
      {final bool? success,
      final String? message,
      final Progress? progress}) = _$GetOnboardingProgressResponseImpl;

  factory _GetOnboardingProgressResponse.fromJson(Map<String, dynamic> json) =
      _$GetOnboardingProgressResponseImpl.fromJson;

  @override
  bool? get success;
  @override
  String? get message;
  @override
  Progress? get progress;

  /// Create a copy of GetOnboardingProgressResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetOnboardingProgressResponseImplCopyWith<
          _$GetOnboardingProgressResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Progress _$ProgressFromJson(Map<String, dynamic> json) {
  return _Progress.fromJson(json);
}

/// @nodoc
mixin _$Progress {
  String? get influencerId => throw _privateConstructorUsedError;
  int? get currentStep => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  List<int>? get completedSteps => throw _privateConstructorUsedError;
  int? get totalSteps => throw _privateConstructorUsedError;
  int? get completionPercentage => throw _privateConstructorUsedError;
  DateTime? get lastCompletedAt => throw _privateConstructorUsedError;
  List<QuestionnaireAnswer>? get questionnaireAnswers =>
      throw _privateConstructorUsedError;
  List<dynamic>? get interviewSessions => throw _privateConstructorUsedError;

  /// Serializes this Progress to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Progress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProgressCopyWith<Progress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProgressCopyWith<$Res> {
  factory $ProgressCopyWith(Progress value, $Res Function(Progress) then) =
      _$ProgressCopyWithImpl<$Res, Progress>;
  @useResult
  $Res call(
      {String? influencerId,
      int? currentStep,
      String? status,
      List<int>? completedSteps,
      int? totalSteps,
      int? completionPercentage,
      DateTime? lastCompletedAt,
      List<QuestionnaireAnswer>? questionnaireAnswers,
      List<dynamic>? interviewSessions});
}

/// @nodoc
class _$ProgressCopyWithImpl<$Res, $Val extends Progress>
    implements $ProgressCopyWith<$Res> {
  _$ProgressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Progress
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
    Object? questionnaireAnswers = freezed,
    Object? interviewSessions = freezed,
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
      questionnaireAnswers: freezed == questionnaireAnswers
          ? _value.questionnaireAnswers
          : questionnaireAnswers // ignore: cast_nullable_to_non_nullable
              as List<QuestionnaireAnswer>?,
      interviewSessions: freezed == interviewSessions
          ? _value.interviewSessions
          : interviewSessions // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProgressImplCopyWith<$Res>
    implements $ProgressCopyWith<$Res> {
  factory _$$ProgressImplCopyWith(
          _$ProgressImpl value, $Res Function(_$ProgressImpl) then) =
      __$$ProgressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? influencerId,
      int? currentStep,
      String? status,
      List<int>? completedSteps,
      int? totalSteps,
      int? completionPercentage,
      DateTime? lastCompletedAt,
      List<QuestionnaireAnswer>? questionnaireAnswers,
      List<dynamic>? interviewSessions});
}

/// @nodoc
class __$$ProgressImplCopyWithImpl<$Res>
    extends _$ProgressCopyWithImpl<$Res, _$ProgressImpl>
    implements _$$ProgressImplCopyWith<$Res> {
  __$$ProgressImplCopyWithImpl(
      _$ProgressImpl _value, $Res Function(_$ProgressImpl) _then)
      : super(_value, _then);

  /// Create a copy of Progress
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
    Object? questionnaireAnswers = freezed,
    Object? interviewSessions = freezed,
  }) {
    return _then(_$ProgressImpl(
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
      questionnaireAnswers: freezed == questionnaireAnswers
          ? _value._questionnaireAnswers
          : questionnaireAnswers // ignore: cast_nullable_to_non_nullable
              as List<QuestionnaireAnswer>?,
      interviewSessions: freezed == interviewSessions
          ? _value._interviewSessions
          : interviewSessions // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProgressImpl implements _Progress {
  const _$ProgressImpl(
      {this.influencerId,
      this.currentStep,
      this.status,
      final List<int>? completedSteps,
      this.totalSteps,
      this.completionPercentage,
      this.lastCompletedAt,
      final List<QuestionnaireAnswer>? questionnaireAnswers,
      final List<dynamic>? interviewSessions})
      : _completedSteps = completedSteps,
        _questionnaireAnswers = questionnaireAnswers,
        _interviewSessions = interviewSessions;

  factory _$ProgressImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProgressImplFromJson(json);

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
  final List<QuestionnaireAnswer>? _questionnaireAnswers;
  @override
  List<QuestionnaireAnswer>? get questionnaireAnswers {
    final value = _questionnaireAnswers;
    if (value == null) return null;
    if (_questionnaireAnswers is EqualUnmodifiableListView)
      return _questionnaireAnswers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<dynamic>? _interviewSessions;
  @override
  List<dynamic>? get interviewSessions {
    final value = _interviewSessions;
    if (value == null) return null;
    if (_interviewSessions is EqualUnmodifiableListView)
      return _interviewSessions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Progress(influencerId: $influencerId, currentStep: $currentStep, status: $status, completedSteps: $completedSteps, totalSteps: $totalSteps, completionPercentage: $completionPercentage, lastCompletedAt: $lastCompletedAt, questionnaireAnswers: $questionnaireAnswers, interviewSessions: $interviewSessions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProgressImpl &&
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
                other.lastCompletedAt == lastCompletedAt) &&
            const DeepCollectionEquality()
                .equals(other._questionnaireAnswers, _questionnaireAnswers) &&
            const DeepCollectionEquality()
                .equals(other._interviewSessions, _interviewSessions));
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
      lastCompletedAt,
      const DeepCollectionEquality().hash(_questionnaireAnswers),
      const DeepCollectionEquality().hash(_interviewSessions));

  /// Create a copy of Progress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProgressImplCopyWith<_$ProgressImpl> get copyWith =>
      __$$ProgressImplCopyWithImpl<_$ProgressImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProgressImplToJson(
      this,
    );
  }
}

abstract class _Progress implements Progress {
  const factory _Progress(
      {final String? influencerId,
      final int? currentStep,
      final String? status,
      final List<int>? completedSteps,
      final int? totalSteps,
      final int? completionPercentage,
      final DateTime? lastCompletedAt,
      final List<QuestionnaireAnswer>? questionnaireAnswers,
      final List<dynamic>? interviewSessions}) = _$ProgressImpl;

  factory _Progress.fromJson(Map<String, dynamic> json) =
      _$ProgressImpl.fromJson;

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
  @override
  List<QuestionnaireAnswer>? get questionnaireAnswers;
  @override
  List<dynamic>? get interviewSessions;

  /// Create a copy of Progress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProgressImplCopyWith<_$ProgressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuestionnaireAnswer _$QuestionnaireAnswerFromJson(Map<String, dynamic> json) {
  return _QuestionnaireAnswer.fromJson(json);
}

/// @nodoc
mixin _$QuestionnaireAnswer {
  String? get id => throw _privateConstructorUsedError;
  String? get influencerId => throw _privateConstructorUsedError;
  String? get questionId => throw _privateConstructorUsedError;
  String? get answer => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this QuestionnaireAnswer to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuestionnaireAnswer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuestionnaireAnswerCopyWith<QuestionnaireAnswer> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionnaireAnswerCopyWith<$Res> {
  factory $QuestionnaireAnswerCopyWith(
          QuestionnaireAnswer value, $Res Function(QuestionnaireAnswer) then) =
      _$QuestionnaireAnswerCopyWithImpl<$Res, QuestionnaireAnswer>;
  @useResult
  $Res call(
      {String? id,
      String? influencerId,
      String? questionId,
      String? answer,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$QuestionnaireAnswerCopyWithImpl<$Res, $Val extends QuestionnaireAnswer>
    implements $QuestionnaireAnswerCopyWith<$Res> {
  _$QuestionnaireAnswerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuestionnaireAnswer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? influencerId = freezed,
    Object? questionId = freezed,
    Object? answer = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      influencerId: freezed == influencerId
          ? _value.influencerId
          : influencerId // ignore: cast_nullable_to_non_nullable
              as String?,
      questionId: freezed == questionId
          ? _value.questionId
          : questionId // ignore: cast_nullable_to_non_nullable
              as String?,
      answer: freezed == answer
          ? _value.answer
          : answer // ignore: cast_nullable_to_non_nullable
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
abstract class _$$QuestionnaireAnswerImplCopyWith<$Res>
    implements $QuestionnaireAnswerCopyWith<$Res> {
  factory _$$QuestionnaireAnswerImplCopyWith(_$QuestionnaireAnswerImpl value,
          $Res Function(_$QuestionnaireAnswerImpl) then) =
      __$$QuestionnaireAnswerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? influencerId,
      String? questionId,
      String? answer,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$QuestionnaireAnswerImplCopyWithImpl<$Res>
    extends _$QuestionnaireAnswerCopyWithImpl<$Res, _$QuestionnaireAnswerImpl>
    implements _$$QuestionnaireAnswerImplCopyWith<$Res> {
  __$$QuestionnaireAnswerImplCopyWithImpl(_$QuestionnaireAnswerImpl _value,
      $Res Function(_$QuestionnaireAnswerImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuestionnaireAnswer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? influencerId = freezed,
    Object? questionId = freezed,
    Object? answer = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$QuestionnaireAnswerImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      influencerId: freezed == influencerId
          ? _value.influencerId
          : influencerId // ignore: cast_nullable_to_non_nullable
              as String?,
      questionId: freezed == questionId
          ? _value.questionId
          : questionId // ignore: cast_nullable_to_non_nullable
              as String?,
      answer: freezed == answer
          ? _value.answer
          : answer // ignore: cast_nullable_to_non_nullable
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
class _$QuestionnaireAnswerImpl implements _QuestionnaireAnswer {
  const _$QuestionnaireAnswerImpl(
      {this.id,
      this.influencerId,
      this.questionId,
      this.answer,
      this.createdAt,
      this.updatedAt});

  factory _$QuestionnaireAnswerImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuestionnaireAnswerImplFromJson(json);

  @override
  final String? id;
  @override
  final String? influencerId;
  @override
  final String? questionId;
  @override
  final String? answer;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'QuestionnaireAnswer(id: $id, influencerId: $influencerId, questionId: $questionId, answer: $answer, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuestionnaireAnswerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.influencerId, influencerId) ||
                other.influencerId == influencerId) &&
            (identical(other.questionId, questionId) ||
                other.questionId == questionId) &&
            (identical(other.answer, answer) || other.answer == answer) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, influencerId, questionId, answer, createdAt, updatedAt);

  /// Create a copy of QuestionnaireAnswer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuestionnaireAnswerImplCopyWith<_$QuestionnaireAnswerImpl> get copyWith =>
      __$$QuestionnaireAnswerImplCopyWithImpl<_$QuestionnaireAnswerImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuestionnaireAnswerImplToJson(
      this,
    );
  }
}

abstract class _QuestionnaireAnswer implements QuestionnaireAnswer {
  const factory _QuestionnaireAnswer(
      {final String? id,
      final String? influencerId,
      final String? questionId,
      final String? answer,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$QuestionnaireAnswerImpl;

  factory _QuestionnaireAnswer.fromJson(Map<String, dynamic> json) =
      _$QuestionnaireAnswerImpl.fromJson;

  @override
  String? get id;
  @override
  String? get influencerId;
  @override
  String? get questionId;
  @override
  String? get answer;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of QuestionnaireAnswer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuestionnaireAnswerImplCopyWith<_$QuestionnaireAnswerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
