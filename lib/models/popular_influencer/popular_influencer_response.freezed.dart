// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'popular_influencer_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PopularInfluencerResponse _$PopularInfluencerResponseFromJson(
    Map<String, dynamic> json) {
  return _PopularInfluencerResponse.fromJson(json);
}

/// @nodoc
mixin _$PopularInfluencerResponse {
  PopularInfluencerData? get data => throw _privateConstructorUsedError;

  /// Serializes this PopularInfluencerResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PopularInfluencerResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PopularInfluencerResponseCopyWith<PopularInfluencerResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PopularInfluencerResponseCopyWith<$Res> {
  factory $PopularInfluencerResponseCopyWith(PopularInfluencerResponse value,
          $Res Function(PopularInfluencerResponse) then) =
      _$PopularInfluencerResponseCopyWithImpl<$Res, PopularInfluencerResponse>;
  @useResult
  $Res call({PopularInfluencerData? data});

  $PopularInfluencerDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$PopularInfluencerResponseCopyWithImpl<$Res,
        $Val extends PopularInfluencerResponse>
    implements $PopularInfluencerResponseCopyWith<$Res> {
  _$PopularInfluencerResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PopularInfluencerResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as PopularInfluencerData?,
    ) as $Val);
  }

  /// Create a copy of PopularInfluencerResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PopularInfluencerDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $PopularInfluencerDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PopularInfluencerResponseImplCopyWith<$Res>
    implements $PopularInfluencerResponseCopyWith<$Res> {
  factory _$$PopularInfluencerResponseImplCopyWith(
          _$PopularInfluencerResponseImpl value,
          $Res Function(_$PopularInfluencerResponseImpl) then) =
      __$$PopularInfluencerResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({PopularInfluencerData? data});

  @override
  $PopularInfluencerDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$PopularInfluencerResponseImplCopyWithImpl<$Res>
    extends _$PopularInfluencerResponseCopyWithImpl<$Res,
        _$PopularInfluencerResponseImpl>
    implements _$$PopularInfluencerResponseImplCopyWith<$Res> {
  __$$PopularInfluencerResponseImplCopyWithImpl(
      _$PopularInfluencerResponseImpl _value,
      $Res Function(_$PopularInfluencerResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of PopularInfluencerResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_$PopularInfluencerResponseImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as PopularInfluencerData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PopularInfluencerResponseImpl implements _PopularInfluencerResponse {
  const _$PopularInfluencerResponseImpl({this.data});

  factory _$PopularInfluencerResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$PopularInfluencerResponseImplFromJson(json);

  @override
  final PopularInfluencerData? data;

  @override
  String toString() {
    return 'PopularInfluencerResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PopularInfluencerResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of PopularInfluencerResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PopularInfluencerResponseImplCopyWith<_$PopularInfluencerResponseImpl>
      get copyWith => __$$PopularInfluencerResponseImplCopyWithImpl<
          _$PopularInfluencerResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PopularInfluencerResponseImplToJson(
      this,
    );
  }
}

abstract class _PopularInfluencerResponse implements PopularInfluencerResponse {
  const factory _PopularInfluencerResponse(
      {final PopularInfluencerData? data}) = _$PopularInfluencerResponseImpl;

  factory _PopularInfluencerResponse.fromJson(Map<String, dynamic> json) =
      _$PopularInfluencerResponseImpl.fromJson;

  @override
  PopularInfluencerData? get data;

  /// Create a copy of PopularInfluencerResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PopularInfluencerResponseImplCopyWith<_$PopularInfluencerResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PopularInfluencerData _$PopularInfluencerDataFromJson(
    Map<String, dynamic> json) {
  return _PopularInfluencerData.fromJson(json);
}

/// @nodoc
mixin _$PopularInfluencerData {
  PopularInfluencers? get popularInfluencers =>
      throw _privateConstructorUsedError;

  /// Serializes this PopularInfluencerData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PopularInfluencerData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PopularInfluencerDataCopyWith<PopularInfluencerData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PopularInfluencerDataCopyWith<$Res> {
  factory $PopularInfluencerDataCopyWith(PopularInfluencerData value,
          $Res Function(PopularInfluencerData) then) =
      _$PopularInfluencerDataCopyWithImpl<$Res, PopularInfluencerData>;
  @useResult
  $Res call({PopularInfluencers? popularInfluencers});

  $PopularInfluencersCopyWith<$Res>? get popularInfluencers;
}

/// @nodoc
class _$PopularInfluencerDataCopyWithImpl<$Res,
        $Val extends PopularInfluencerData>
    implements $PopularInfluencerDataCopyWith<$Res> {
  _$PopularInfluencerDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PopularInfluencerData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? popularInfluencers = freezed,
  }) {
    return _then(_value.copyWith(
      popularInfluencers: freezed == popularInfluencers
          ? _value.popularInfluencers
          : popularInfluencers // ignore: cast_nullable_to_non_nullable
              as PopularInfluencers?,
    ) as $Val);
  }

  /// Create a copy of PopularInfluencerData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PopularInfluencersCopyWith<$Res>? get popularInfluencers {
    if (_value.popularInfluencers == null) {
      return null;
    }

    return $PopularInfluencersCopyWith<$Res>(_value.popularInfluencers!,
        (value) {
      return _then(_value.copyWith(popularInfluencers: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PopularInfluencerDataImplCopyWith<$Res>
    implements $PopularInfluencerDataCopyWith<$Res> {
  factory _$$PopularInfluencerDataImplCopyWith(
          _$PopularInfluencerDataImpl value,
          $Res Function(_$PopularInfluencerDataImpl) then) =
      __$$PopularInfluencerDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({PopularInfluencers? popularInfluencers});

  @override
  $PopularInfluencersCopyWith<$Res>? get popularInfluencers;
}

/// @nodoc
class __$$PopularInfluencerDataImplCopyWithImpl<$Res>
    extends _$PopularInfluencerDataCopyWithImpl<$Res,
        _$PopularInfluencerDataImpl>
    implements _$$PopularInfluencerDataImplCopyWith<$Res> {
  __$$PopularInfluencerDataImplCopyWithImpl(_$PopularInfluencerDataImpl _value,
      $Res Function(_$PopularInfluencerDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of PopularInfluencerData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? popularInfluencers = freezed,
  }) {
    return _then(_$PopularInfluencerDataImpl(
      popularInfluencers: freezed == popularInfluencers
          ? _value.popularInfluencers
          : popularInfluencers // ignore: cast_nullable_to_non_nullable
              as PopularInfluencers?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PopularInfluencerDataImpl implements _PopularInfluencerData {
  const _$PopularInfluencerDataImpl({this.popularInfluencers});

  factory _$PopularInfluencerDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PopularInfluencerDataImplFromJson(json);

  @override
  final PopularInfluencers? popularInfluencers;

  @override
  String toString() {
    return 'PopularInfluencerData(popularInfluencers: $popularInfluencers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PopularInfluencerDataImpl &&
            (identical(other.popularInfluencers, popularInfluencers) ||
                other.popularInfluencers == popularInfluencers));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, popularInfluencers);

  /// Create a copy of PopularInfluencerData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PopularInfluencerDataImplCopyWith<_$PopularInfluencerDataImpl>
      get copyWith => __$$PopularInfluencerDataImplCopyWithImpl<
          _$PopularInfluencerDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PopularInfluencerDataImplToJson(
      this,
    );
  }
}

abstract class _PopularInfluencerData implements PopularInfluencerData {
  const factory _PopularInfluencerData(
          {final PopularInfluencers? popularInfluencers}) =
      _$PopularInfluencerDataImpl;

  factory _PopularInfluencerData.fromJson(Map<String, dynamic> json) =
      _$PopularInfluencerDataImpl.fromJson;

  @override
  PopularInfluencers? get popularInfluencers;

  /// Create a copy of PopularInfluencerData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PopularInfluencerDataImplCopyWith<_$PopularInfluencerDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PopularInfluencers _$PopularInfluencersFromJson(Map<String, dynamic> json) {
  return _PopularInfluencers.fromJson(json);
}

/// @nodoc
mixin _$PopularInfluencers {
  bool? get success => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  List<Influencer>? get influencers => throw _privateConstructorUsedError;
  Pagination? get pagination => throw _privateConstructorUsedError;

  /// Serializes this PopularInfluencers to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PopularInfluencers
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PopularInfluencersCopyWith<PopularInfluencers> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PopularInfluencersCopyWith<$Res> {
  factory $PopularInfluencersCopyWith(
          PopularInfluencers value, $Res Function(PopularInfluencers) then) =
      _$PopularInfluencersCopyWithImpl<$Res, PopularInfluencers>;
  @useResult
  $Res call(
      {bool? success,
      String? message,
      List<Influencer>? influencers,
      Pagination? pagination});

  $PaginationCopyWith<$Res>? get pagination;
}

/// @nodoc
class _$PopularInfluencersCopyWithImpl<$Res, $Val extends PopularInfluencers>
    implements $PopularInfluencersCopyWith<$Res> {
  _$PopularInfluencersCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PopularInfluencers
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = freezed,
    Object? message = freezed,
    Object? influencers = freezed,
    Object? pagination = freezed,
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
      influencers: freezed == influencers
          ? _value.influencers
          : influencers // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
      pagination: freezed == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as Pagination?,
    ) as $Val);
  }

  /// Create a copy of PopularInfluencers
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaginationCopyWith<$Res>? get pagination {
    if (_value.pagination == null) {
      return null;
    }

    return $PaginationCopyWith<$Res>(_value.pagination!, (value) {
      return _then(_value.copyWith(pagination: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PopularInfluencersImplCopyWith<$Res>
    implements $PopularInfluencersCopyWith<$Res> {
  factory _$$PopularInfluencersImplCopyWith(_$PopularInfluencersImpl value,
          $Res Function(_$PopularInfluencersImpl) then) =
      __$$PopularInfluencersImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool? success,
      String? message,
      List<Influencer>? influencers,
      Pagination? pagination});

  @override
  $PaginationCopyWith<$Res>? get pagination;
}

/// @nodoc
class __$$PopularInfluencersImplCopyWithImpl<$Res>
    extends _$PopularInfluencersCopyWithImpl<$Res, _$PopularInfluencersImpl>
    implements _$$PopularInfluencersImplCopyWith<$Res> {
  __$$PopularInfluencersImplCopyWithImpl(_$PopularInfluencersImpl _value,
      $Res Function(_$PopularInfluencersImpl) _then)
      : super(_value, _then);

  /// Create a copy of PopularInfluencers
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = freezed,
    Object? message = freezed,
    Object? influencers = freezed,
    Object? pagination = freezed,
  }) {
    return _then(_$PopularInfluencersImpl(
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      influencers: freezed == influencers
          ? _value._influencers
          : influencers // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
      pagination: freezed == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as Pagination?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PopularInfluencersImpl implements _PopularInfluencers {
  const _$PopularInfluencersImpl(
      {this.success,
      this.message,
      final List<Influencer>? influencers,
      this.pagination})
      : _influencers = influencers;

  factory _$PopularInfluencersImpl.fromJson(Map<String, dynamic> json) =>
      _$$PopularInfluencersImplFromJson(json);

  @override
  final bool? success;
  @override
  final String? message;
  final List<Influencer>? _influencers;
  @override
  List<Influencer>? get influencers {
    final value = _influencers;
    if (value == null) return null;
    if (_influencers is EqualUnmodifiableListView) return _influencers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Pagination? pagination;

  @override
  String toString() {
    return 'PopularInfluencers(success: $success, message: $message, influencers: $influencers, pagination: $pagination)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PopularInfluencersImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality()
                .equals(other._influencers, _influencers) &&
            (identical(other.pagination, pagination) ||
                other.pagination == pagination));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, message,
      const DeepCollectionEquality().hash(_influencers), pagination);

  /// Create a copy of PopularInfluencers
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PopularInfluencersImplCopyWith<_$PopularInfluencersImpl> get copyWith =>
      __$$PopularInfluencersImplCopyWithImpl<_$PopularInfluencersImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PopularInfluencersImplToJson(
      this,
    );
  }
}

abstract class _PopularInfluencers implements PopularInfluencers {
  const factory _PopularInfluencers(
      {final bool? success,
      final String? message,
      final List<Influencer>? influencers,
      final Pagination? pagination}) = _$PopularInfluencersImpl;

  factory _PopularInfluencers.fromJson(Map<String, dynamic> json) =
      _$PopularInfluencersImpl.fromJson;

  @override
  bool? get success;
  @override
  String? get message;
  @override
  List<Influencer>? get influencers;
  @override
  Pagination? get pagination;

  /// Create a copy of PopularInfluencers
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PopularInfluencersImplCopyWith<_$PopularInfluencersImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Pagination _$PaginationFromJson(Map<String, dynamic> json) {
  return _Pagination.fromJson(json);
}

/// @nodoc
mixin _$Pagination {
  int? get page => throw _privateConstructorUsedError;
  int? get limit => throw _privateConstructorUsedError;
  int? get totalItems => throw _privateConstructorUsedError;
  int? get totalPages => throw _privateConstructorUsedError;
  bool? get hasNextPage => throw _privateConstructorUsedError;
  bool? get hasPreviousPage => throw _privateConstructorUsedError;

  /// Serializes this Pagination to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Pagination
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaginationCopyWith<Pagination> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaginationCopyWith<$Res> {
  factory $PaginationCopyWith(
          Pagination value, $Res Function(Pagination) then) =
      _$PaginationCopyWithImpl<$Res, Pagination>;
  @useResult
  $Res call(
      {int? page,
      int? limit,
      int? totalItems,
      int? totalPages,
      bool? hasNextPage,
      bool? hasPreviousPage});
}

/// @nodoc
class _$PaginationCopyWithImpl<$Res, $Val extends Pagination>
    implements $PaginationCopyWith<$Res> {
  _$PaginationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Pagination
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? limit = freezed,
    Object? totalItems = freezed,
    Object? totalPages = freezed,
    Object? hasNextPage = freezed,
    Object? hasPreviousPage = freezed,
  }) {
    return _then(_value.copyWith(
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
      totalItems: freezed == totalItems
          ? _value.totalItems
          : totalItems // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPages: freezed == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int?,
      hasNextPage: freezed == hasNextPage
          ? _value.hasNextPage
          : hasNextPage // ignore: cast_nullable_to_non_nullable
              as bool?,
      hasPreviousPage: freezed == hasPreviousPage
          ? _value.hasPreviousPage
          : hasPreviousPage // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaginationImplCopyWith<$Res>
    implements $PaginationCopyWith<$Res> {
  factory _$$PaginationImplCopyWith(
          _$PaginationImpl value, $Res Function(_$PaginationImpl) then) =
      __$$PaginationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? page,
      int? limit,
      int? totalItems,
      int? totalPages,
      bool? hasNextPage,
      bool? hasPreviousPage});
}

/// @nodoc
class __$$PaginationImplCopyWithImpl<$Res>
    extends _$PaginationCopyWithImpl<$Res, _$PaginationImpl>
    implements _$$PaginationImplCopyWith<$Res> {
  __$$PaginationImplCopyWithImpl(
      _$PaginationImpl _value, $Res Function(_$PaginationImpl) _then)
      : super(_value, _then);

  /// Create a copy of Pagination
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? limit = freezed,
    Object? totalItems = freezed,
    Object? totalPages = freezed,
    Object? hasNextPage = freezed,
    Object? hasPreviousPage = freezed,
  }) {
    return _then(_$PaginationImpl(
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
      totalItems: freezed == totalItems
          ? _value.totalItems
          : totalItems // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPages: freezed == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int?,
      hasNextPage: freezed == hasNextPage
          ? _value.hasNextPage
          : hasNextPage // ignore: cast_nullable_to_non_nullable
              as bool?,
      hasPreviousPage: freezed == hasPreviousPage
          ? _value.hasPreviousPage
          : hasPreviousPage // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaginationImpl implements _Pagination {
  const _$PaginationImpl(
      {this.page,
      this.limit,
      this.totalItems,
      this.totalPages,
      this.hasNextPage,
      this.hasPreviousPage});

  factory _$PaginationImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaginationImplFromJson(json);

  @override
  final int? page;
  @override
  final int? limit;
  @override
  final int? totalItems;
  @override
  final int? totalPages;
  @override
  final bool? hasNextPage;
  @override
  final bool? hasPreviousPage;

  @override
  String toString() {
    return 'Pagination(page: $page, limit: $limit, totalItems: $totalItems, totalPages: $totalPages, hasNextPage: $hasNextPage, hasPreviousPage: $hasPreviousPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaginationImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.totalItems, totalItems) ||
                other.totalItems == totalItems) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages) &&
            (identical(other.hasNextPage, hasNextPage) ||
                other.hasNextPage == hasNextPage) &&
            (identical(other.hasPreviousPage, hasPreviousPage) ||
                other.hasPreviousPage == hasPreviousPage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, page, limit, totalItems,
      totalPages, hasNextPage, hasPreviousPage);

  /// Create a copy of Pagination
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaginationImplCopyWith<_$PaginationImpl> get copyWith =>
      __$$PaginationImplCopyWithImpl<_$PaginationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaginationImplToJson(
      this,
    );
  }
}

abstract class _Pagination implements Pagination {
  const factory _Pagination(
      {final int? page,
      final int? limit,
      final int? totalItems,
      final int? totalPages,
      final bool? hasNextPage,
      final bool? hasPreviousPage}) = _$PaginationImpl;

  factory _Pagination.fromJson(Map<String, dynamic> json) =
      _$PaginationImpl.fromJson;

  @override
  int? get page;
  @override
  int? get limit;
  @override
  int? get totalItems;
  @override
  int? get totalPages;
  @override
  bool? get hasNextPage;
  @override
  bool? get hasPreviousPage;

  /// Create a copy of Pagination
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaginationImplCopyWith<_$PaginationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
