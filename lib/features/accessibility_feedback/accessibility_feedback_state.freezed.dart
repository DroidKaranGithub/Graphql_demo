// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'accessibility_feedback_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccessibilityFeedbackState {
  bool get isLoading;
  String get issueType;
  String get description;
  String get assistiveTechnology;
  String get severity;
  String get deviceInfo;
  String get email;
  Map<String, String> get validationErrors;
  String? get successMessage;
  String? get errorMessage;

  /// Create a copy of AccessibilityFeedbackState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccessibilityFeedbackStateCopyWith<AccessibilityFeedbackState>
      get copyWith =>
          _$AccessibilityFeedbackStateCopyWithImpl<AccessibilityFeedbackState>(
              this as AccessibilityFeedbackState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccessibilityFeedbackState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.issueType, issueType) ||
                other.issueType == issueType) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.assistiveTechnology, assistiveTechnology) ||
                other.assistiveTechnology == assistiveTechnology) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.deviceInfo, deviceInfo) ||
                other.deviceInfo == deviceInfo) &&
            (identical(other.email, email) || other.email == email) &&
            const DeepCollectionEquality()
                .equals(other.validationErrors, validationErrors) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      issueType,
      description,
      assistiveTechnology,
      severity,
      deviceInfo,
      email,
      const DeepCollectionEquality().hash(validationErrors),
      successMessage,
      errorMessage);

  @override
  String toString() {
    return 'AccessibilityFeedbackState(isLoading: $isLoading, issueType: $issueType, description: $description, assistiveTechnology: $assistiveTechnology, severity: $severity, deviceInfo: $deviceInfo, email: $email, validationErrors: $validationErrors, successMessage: $successMessage, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class $AccessibilityFeedbackStateCopyWith<$Res> {
  factory $AccessibilityFeedbackStateCopyWith(AccessibilityFeedbackState value,
          $Res Function(AccessibilityFeedbackState) _then) =
      _$AccessibilityFeedbackStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      String issueType,
      String description,
      String assistiveTechnology,
      String severity,
      String deviceInfo,
      String email,
      Map<String, String> validationErrors,
      String? successMessage,
      String? errorMessage});
}

/// @nodoc
class _$AccessibilityFeedbackStateCopyWithImpl<$Res>
    implements $AccessibilityFeedbackStateCopyWith<$Res> {
  _$AccessibilityFeedbackStateCopyWithImpl(this._self, this._then);

  final AccessibilityFeedbackState _self;
  final $Res Function(AccessibilityFeedbackState) _then;

  /// Create a copy of AccessibilityFeedbackState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? issueType = null,
    Object? description = null,
    Object? assistiveTechnology = null,
    Object? severity = null,
    Object? deviceInfo = null,
    Object? email = null,
    Object? validationErrors = null,
    Object? successMessage = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      issueType: null == issueType
          ? _self.issueType
          : issueType // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      assistiveTechnology: null == assistiveTechnology
          ? _self.assistiveTechnology
          : assistiveTechnology // ignore: cast_nullable_to_non_nullable
              as String,
      severity: null == severity
          ? _self.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String,
      deviceInfo: null == deviceInfo
          ? _self.deviceInfo
          : deviceInfo // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      validationErrors: null == validationErrors
          ? _self.validationErrors
          : validationErrors // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AccessibilityFeedbackState].
extension AccessibilityFeedbackStatePatterns on AccessibilityFeedbackState {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AccessibilityFeedbackState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AccessibilityFeedbackState() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AccessibilityFeedbackState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccessibilityFeedbackState():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AccessibilityFeedbackState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccessibilityFeedbackState() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            bool isLoading,
            String issueType,
            String description,
            String assistiveTechnology,
            String severity,
            String deviceInfo,
            String email,
            Map<String, String> validationErrors,
            String? successMessage,
            String? errorMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AccessibilityFeedbackState() when $default != null:
        return $default(
            _that.isLoading,
            _that.issueType,
            _that.description,
            _that.assistiveTechnology,
            _that.severity,
            _that.deviceInfo,
            _that.email,
            _that.validationErrors,
            _that.successMessage,
            _that.errorMessage);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            bool isLoading,
            String issueType,
            String description,
            String assistiveTechnology,
            String severity,
            String deviceInfo,
            String email,
            Map<String, String> validationErrors,
            String? successMessage,
            String? errorMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccessibilityFeedbackState():
        return $default(
            _that.isLoading,
            _that.issueType,
            _that.description,
            _that.assistiveTechnology,
            _that.severity,
            _that.deviceInfo,
            _that.email,
            _that.validationErrors,
            _that.successMessage,
            _that.errorMessage);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            bool isLoading,
            String issueType,
            String description,
            String assistiveTechnology,
            String severity,
            String deviceInfo,
            String email,
            Map<String, String> validationErrors,
            String? successMessage,
            String? errorMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AccessibilityFeedbackState() when $default != null:
        return $default(
            _that.isLoading,
            _that.issueType,
            _that.description,
            _that.assistiveTechnology,
            _that.severity,
            _that.deviceInfo,
            _that.email,
            _that.validationErrors,
            _that.successMessage,
            _that.errorMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AccessibilityFeedbackState implements AccessibilityFeedbackState {
  const _AccessibilityFeedbackState(
      {this.isLoading = false,
      this.issueType = '',
      this.description = '',
      this.assistiveTechnology = '',
      this.severity = 'Medium',
      this.deviceInfo = '',
      this.email = '',
      final Map<String, String> validationErrors = const {},
      this.successMessage,
      this.errorMessage})
      : _validationErrors = validationErrors;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final String issueType;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String assistiveTechnology;
  @override
  @JsonKey()
  final String severity;
  @override
  @JsonKey()
  final String deviceInfo;
  @override
  @JsonKey()
  final String email;
  final Map<String, String> _validationErrors;
  @override
  @JsonKey()
  Map<String, String> get validationErrors {
    if (_validationErrors is EqualUnmodifiableMapView) return _validationErrors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_validationErrors);
  }

  @override
  final String? successMessage;
  @override
  final String? errorMessage;

  /// Create a copy of AccessibilityFeedbackState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AccessibilityFeedbackStateCopyWith<_AccessibilityFeedbackState>
      get copyWith => __$AccessibilityFeedbackStateCopyWithImpl<
          _AccessibilityFeedbackState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AccessibilityFeedbackState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.issueType, issueType) ||
                other.issueType == issueType) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.assistiveTechnology, assistiveTechnology) ||
                other.assistiveTechnology == assistiveTechnology) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.deviceInfo, deviceInfo) ||
                other.deviceInfo == deviceInfo) &&
            (identical(other.email, email) || other.email == email) &&
            const DeepCollectionEquality()
                .equals(other._validationErrors, _validationErrors) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      issueType,
      description,
      assistiveTechnology,
      severity,
      deviceInfo,
      email,
      const DeepCollectionEquality().hash(_validationErrors),
      successMessage,
      errorMessage);

  @override
  String toString() {
    return 'AccessibilityFeedbackState(isLoading: $isLoading, issueType: $issueType, description: $description, assistiveTechnology: $assistiveTechnology, severity: $severity, deviceInfo: $deviceInfo, email: $email, validationErrors: $validationErrors, successMessage: $successMessage, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class _$AccessibilityFeedbackStateCopyWith<$Res>
    implements $AccessibilityFeedbackStateCopyWith<$Res> {
  factory _$AccessibilityFeedbackStateCopyWith(
          _AccessibilityFeedbackState value,
          $Res Function(_AccessibilityFeedbackState) _then) =
      __$AccessibilityFeedbackStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      String issueType,
      String description,
      String assistiveTechnology,
      String severity,
      String deviceInfo,
      String email,
      Map<String, String> validationErrors,
      String? successMessage,
      String? errorMessage});
}

/// @nodoc
class __$AccessibilityFeedbackStateCopyWithImpl<$Res>
    implements _$AccessibilityFeedbackStateCopyWith<$Res> {
  __$AccessibilityFeedbackStateCopyWithImpl(this._self, this._then);

  final _AccessibilityFeedbackState _self;
  final $Res Function(_AccessibilityFeedbackState) _then;

  /// Create a copy of AccessibilityFeedbackState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? issueType = null,
    Object? description = null,
    Object? assistiveTechnology = null,
    Object? severity = null,
    Object? deviceInfo = null,
    Object? email = null,
    Object? validationErrors = null,
    Object? successMessage = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_AccessibilityFeedbackState(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      issueType: null == issueType
          ? _self.issueType
          : issueType // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      assistiveTechnology: null == assistiveTechnology
          ? _self.assistiveTechnology
          : assistiveTechnology // ignore: cast_nullable_to_non_nullable
              as String,
      severity: null == severity
          ? _self.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String,
      deviceInfo: null == deviceInfo
          ? _self.deviceInfo
          : deviceInfo // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      validationErrors: null == validationErrors
          ? _self._validationErrors
          : validationErrors // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      successMessage: freezed == successMessage
          ? _self.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
