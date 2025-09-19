// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fan_favourite_Influencers.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FanFavouriteInfluencersResponse _$FanFavouriteInfluencersResponseFromJson(
    Map<String, dynamic> json) {
  return _FanFavouriteInfluencersResponse.fromJson(json);
}

/// @nodoc
mixin _$FanFavouriteInfluencersResponse {
  DataWrapper? get data => throw _privateConstructorUsedError;

  /// Serializes this FanFavouriteInfluencersResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FanFavouriteInfluencersResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FanFavouriteInfluencersResponseCopyWith<FanFavouriteInfluencersResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FanFavouriteInfluencersResponseCopyWith<$Res> {
  factory $FanFavouriteInfluencersResponseCopyWith(
          FanFavouriteInfluencersResponse value,
          $Res Function(FanFavouriteInfluencersResponse) then) =
      _$FanFavouriteInfluencersResponseCopyWithImpl<$Res,
          FanFavouriteInfluencersResponse>;
  @useResult
  $Res call({DataWrapper? data});

  $DataWrapperCopyWith<$Res>? get data;
}

/// @nodoc
class _$FanFavouriteInfluencersResponseCopyWithImpl<$Res,
        $Val extends FanFavouriteInfluencersResponse>
    implements $FanFavouriteInfluencersResponseCopyWith<$Res> {
  _$FanFavouriteInfluencersResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FanFavouriteInfluencersResponse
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
              as DataWrapper?,
    ) as $Val);
  }

  /// Create a copy of FanFavouriteInfluencersResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DataWrapperCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $DataWrapperCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FanFavouriteInfluencersResponseImplCopyWith<$Res>
    implements $FanFavouriteInfluencersResponseCopyWith<$Res> {
  factory _$$FanFavouriteInfluencersResponseImplCopyWith(
          _$FanFavouriteInfluencersResponseImpl value,
          $Res Function(_$FanFavouriteInfluencersResponseImpl) then) =
      __$$FanFavouriteInfluencersResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DataWrapper? data});

  @override
  $DataWrapperCopyWith<$Res>? get data;
}

/// @nodoc
class __$$FanFavouriteInfluencersResponseImplCopyWithImpl<$Res>
    extends _$FanFavouriteInfluencersResponseCopyWithImpl<$Res,
        _$FanFavouriteInfluencersResponseImpl>
    implements _$$FanFavouriteInfluencersResponseImplCopyWith<$Res> {
  __$$FanFavouriteInfluencersResponseImplCopyWithImpl(
      _$FanFavouriteInfluencersResponseImpl _value,
      $Res Function(_$FanFavouriteInfluencersResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of FanFavouriteInfluencersResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_$FanFavouriteInfluencersResponseImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as DataWrapper?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FanFavouriteInfluencersResponseImpl
    implements _FanFavouriteInfluencersResponse {
  const _$FanFavouriteInfluencersResponseImpl({this.data});

  factory _$FanFavouriteInfluencersResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$FanFavouriteInfluencersResponseImplFromJson(json);

  @override
  final DataWrapper? data;

  @override
  String toString() {
    return 'FanFavouriteInfluencersResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FanFavouriteInfluencersResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of FanFavouriteInfluencersResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FanFavouriteInfluencersResponseImplCopyWith<
          _$FanFavouriteInfluencersResponseImpl>
      get copyWith => __$$FanFavouriteInfluencersResponseImplCopyWithImpl<
          _$FanFavouriteInfluencersResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FanFavouriteInfluencersResponseImplToJson(
      this,
    );
  }
}

abstract class _FanFavouriteInfluencersResponse
    implements FanFavouriteInfluencersResponse {
  const factory _FanFavouriteInfluencersResponse({final DataWrapper? data}) =
      _$FanFavouriteInfluencersResponseImpl;

  factory _FanFavouriteInfluencersResponse.fromJson(Map<String, dynamic> json) =
      _$FanFavouriteInfluencersResponseImpl.fromJson;

  @override
  DataWrapper? get data;

  /// Create a copy of FanFavouriteInfluencersResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FanFavouriteInfluencersResponseImplCopyWith<
          _$FanFavouriteInfluencersResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

DataWrapper _$DataWrapperFromJson(Map<String, dynamic> json) {
  return _DataWrapper.fromJson(json);
}

/// @nodoc
mixin _$DataWrapper {
  FanFavouriteInfluencers? get fanFavouriteInfluencers =>
      throw _privateConstructorUsedError;

  /// Serializes this DataWrapper to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DataWrapper
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DataWrapperCopyWith<DataWrapper> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DataWrapperCopyWith<$Res> {
  factory $DataWrapperCopyWith(
          DataWrapper value, $Res Function(DataWrapper) then) =
      _$DataWrapperCopyWithImpl<$Res, DataWrapper>;
  @useResult
  $Res call({FanFavouriteInfluencers? fanFavouriteInfluencers});

  $FanFavouriteInfluencersCopyWith<$Res>? get fanFavouriteInfluencers;
}

/// @nodoc
class _$DataWrapperCopyWithImpl<$Res, $Val extends DataWrapper>
    implements $DataWrapperCopyWith<$Res> {
  _$DataWrapperCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DataWrapper
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fanFavouriteInfluencers = freezed,
  }) {
    return _then(_value.copyWith(
      fanFavouriteInfluencers: freezed == fanFavouriteInfluencers
          ? _value.fanFavouriteInfluencers
          : fanFavouriteInfluencers // ignore: cast_nullable_to_non_nullable
              as FanFavouriteInfluencers?,
    ) as $Val);
  }

  /// Create a copy of DataWrapper
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FanFavouriteInfluencersCopyWith<$Res>? get fanFavouriteInfluencers {
    if (_value.fanFavouriteInfluencers == null) {
      return null;
    }

    return $FanFavouriteInfluencersCopyWith<$Res>(
        _value.fanFavouriteInfluencers!, (value) {
      return _then(_value.copyWith(fanFavouriteInfluencers: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DataWrapperImplCopyWith<$Res>
    implements $DataWrapperCopyWith<$Res> {
  factory _$$DataWrapperImplCopyWith(
          _$DataWrapperImpl value, $Res Function(_$DataWrapperImpl) then) =
      __$$DataWrapperImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({FanFavouriteInfluencers? fanFavouriteInfluencers});

  @override
  $FanFavouriteInfluencersCopyWith<$Res>? get fanFavouriteInfluencers;
}

/// @nodoc
class __$$DataWrapperImplCopyWithImpl<$Res>
    extends _$DataWrapperCopyWithImpl<$Res, _$DataWrapperImpl>
    implements _$$DataWrapperImplCopyWith<$Res> {
  __$$DataWrapperImplCopyWithImpl(
      _$DataWrapperImpl _value, $Res Function(_$DataWrapperImpl) _then)
      : super(_value, _then);

  /// Create a copy of DataWrapper
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fanFavouriteInfluencers = freezed,
  }) {
    return _then(_$DataWrapperImpl(
      fanFavouriteInfluencers: freezed == fanFavouriteInfluencers
          ? _value.fanFavouriteInfluencers
          : fanFavouriteInfluencers // ignore: cast_nullable_to_non_nullable
              as FanFavouriteInfluencers?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DataWrapperImpl implements _DataWrapper {
  const _$DataWrapperImpl({this.fanFavouriteInfluencers});

  factory _$DataWrapperImpl.fromJson(Map<String, dynamic> json) =>
      _$$DataWrapperImplFromJson(json);

  @override
  final FanFavouriteInfluencers? fanFavouriteInfluencers;

  @override
  String toString() {
    return 'DataWrapper(fanFavouriteInfluencers: $fanFavouriteInfluencers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DataWrapperImpl &&
            (identical(
                    other.fanFavouriteInfluencers, fanFavouriteInfluencers) ||
                other.fanFavouriteInfluencers == fanFavouriteInfluencers));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, fanFavouriteInfluencers);

  /// Create a copy of DataWrapper
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DataWrapperImplCopyWith<_$DataWrapperImpl> get copyWith =>
      __$$DataWrapperImplCopyWithImpl<_$DataWrapperImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DataWrapperImplToJson(
      this,
    );
  }
}

abstract class _DataWrapper implements DataWrapper {
  const factory _DataWrapper(
          {final FanFavouriteInfluencers? fanFavouriteInfluencers}) =
      _$DataWrapperImpl;

  factory _DataWrapper.fromJson(Map<String, dynamic> json) =
      _$DataWrapperImpl.fromJson;

  @override
  FanFavouriteInfluencers? get fanFavouriteInfluencers;

  /// Create a copy of DataWrapper
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DataWrapperImplCopyWith<_$DataWrapperImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FanFavouriteInfluencers _$FanFavouriteInfluencersFromJson(
    Map<String, dynamic> json) {
  return _FanFavouriteInfluencers.fromJson(json);
}

/// @nodoc
mixin _$FanFavouriteInfluencers {
  bool? get success => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  List<MyFavoritesInfluencer>? get influencers =>
      throw _privateConstructorUsedError;
  Pagination? get pagination => throw _privateConstructorUsedError;

  /// Serializes this FanFavouriteInfluencers to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FanFavouriteInfluencers
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FanFavouriteInfluencersCopyWith<FanFavouriteInfluencers> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FanFavouriteInfluencersCopyWith<$Res> {
  factory $FanFavouriteInfluencersCopyWith(FanFavouriteInfluencers value,
          $Res Function(FanFavouriteInfluencers) then) =
      _$FanFavouriteInfluencersCopyWithImpl<$Res, FanFavouriteInfluencers>;
  @useResult
  $Res call(
      {bool? success,
      String? message,
      List<MyFavoritesInfluencer>? influencers,
      Pagination? pagination});

  $PaginationCopyWith<$Res>? get pagination;
}

/// @nodoc
class _$FanFavouriteInfluencersCopyWithImpl<$Res,
        $Val extends FanFavouriteInfluencers>
    implements $FanFavouriteInfluencersCopyWith<$Res> {
  _$FanFavouriteInfluencersCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FanFavouriteInfluencers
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
              as List<MyFavoritesInfluencer>?,
      pagination: freezed == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as Pagination?,
    ) as $Val);
  }

  /// Create a copy of FanFavouriteInfluencers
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
abstract class _$$FanFavouriteInfluencersImplCopyWith<$Res>
    implements $FanFavouriteInfluencersCopyWith<$Res> {
  factory _$$FanFavouriteInfluencersImplCopyWith(
          _$FanFavouriteInfluencersImpl value,
          $Res Function(_$FanFavouriteInfluencersImpl) then) =
      __$$FanFavouriteInfluencersImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool? success,
      String? message,
      List<MyFavoritesInfluencer>? influencers,
      Pagination? pagination});

  @override
  $PaginationCopyWith<$Res>? get pagination;
}

/// @nodoc
class __$$FanFavouriteInfluencersImplCopyWithImpl<$Res>
    extends _$FanFavouriteInfluencersCopyWithImpl<$Res,
        _$FanFavouriteInfluencersImpl>
    implements _$$FanFavouriteInfluencersImplCopyWith<$Res> {
  __$$FanFavouriteInfluencersImplCopyWithImpl(
      _$FanFavouriteInfluencersImpl _value,
      $Res Function(_$FanFavouriteInfluencersImpl) _then)
      : super(_value, _then);

  /// Create a copy of FanFavouriteInfluencers
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = freezed,
    Object? message = freezed,
    Object? influencers = freezed,
    Object? pagination = freezed,
  }) {
    return _then(_$FanFavouriteInfluencersImpl(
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
              as List<MyFavoritesInfluencer>?,
      pagination: freezed == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as Pagination?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FanFavouriteInfluencersImpl implements _FanFavouriteInfluencers {
  const _$FanFavouriteInfluencersImpl(
      {this.success,
      this.message,
      final List<MyFavoritesInfluencer>? influencers,
      this.pagination})
      : _influencers = influencers;

  factory _$FanFavouriteInfluencersImpl.fromJson(Map<String, dynamic> json) =>
      _$$FanFavouriteInfluencersImplFromJson(json);

  @override
  final bool? success;
  @override
  final String? message;
  final List<MyFavoritesInfluencer>? _influencers;
  @override
  List<MyFavoritesInfluencer>? get influencers {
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
    return 'FanFavouriteInfluencers(success: $success, message: $message, influencers: $influencers, pagination: $pagination)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FanFavouriteInfluencersImpl &&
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

  /// Create a copy of FanFavouriteInfluencers
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FanFavouriteInfluencersImplCopyWith<_$FanFavouriteInfluencersImpl>
      get copyWith => __$$FanFavouriteInfluencersImplCopyWithImpl<
          _$FanFavouriteInfluencersImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FanFavouriteInfluencersImplToJson(
      this,
    );
  }
}

abstract class _FanFavouriteInfluencers implements FanFavouriteInfluencers {
  const factory _FanFavouriteInfluencers(
      {final bool? success,
      final String? message,
      final List<MyFavoritesInfluencer>? influencers,
      final Pagination? pagination}) = _$FanFavouriteInfluencersImpl;

  factory _FanFavouriteInfluencers.fromJson(Map<String, dynamic> json) =
      _$FanFavouriteInfluencersImpl.fromJson;

  @override
  bool? get success;
  @override
  String? get message;
  @override
  List<MyFavoritesInfluencer>? get influencers;
  @override
  Pagination? get pagination;

  /// Create a copy of FanFavouriteInfluencers
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FanFavouriteInfluencersImplCopyWith<_$FanFavouriteInfluencersImpl>
      get copyWith => throw _privateConstructorUsedError;
}

MyFavoritesInfluencer _$MyFavoritesInfluencerFromJson(
    Map<String, dynamic> json) {
  return _MyFavoritesInfluencer.fromJson(json);
}

/// @nodoc
mixin _$MyFavoritesInfluencer {
  String? get id => throw _privateConstructorUsedError;
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  String? get displayImage => throw _privateConstructorUsedError;

  /// Serializes this MyFavoritesInfluencer to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MyFavoritesInfluencer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MyFavoritesInfluencerCopyWith<MyFavoritesInfluencer> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MyFavoritesInfluencerCopyWith<$Res> {
  factory $MyFavoritesInfluencerCopyWith(MyFavoritesInfluencer value,
          $Res Function(MyFavoritesInfluencer) then) =
      _$MyFavoritesInfluencerCopyWithImpl<$Res, MyFavoritesInfluencer>;
  @useResult
  $Res call(
      {String? id,
      String? firstName,
      String? lastName,
      String? username,
      String? bio,
      String? displayImage});
}

/// @nodoc
class _$MyFavoritesInfluencerCopyWithImpl<$Res,
        $Val extends MyFavoritesInfluencer>
    implements $MyFavoritesInfluencerCopyWith<$Res> {
  _$MyFavoritesInfluencerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MyFavoritesInfluencer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? username = freezed,
    Object? bio = freezed,
    Object? displayImage = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      displayImage: freezed == displayImage
          ? _value.displayImage
          : displayImage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MyFavoritesInfluencerImplCopyWith<$Res>
    implements $MyFavoritesInfluencerCopyWith<$Res> {
  factory _$$MyFavoritesInfluencerImplCopyWith(
          _$MyFavoritesInfluencerImpl value,
          $Res Function(_$MyFavoritesInfluencerImpl) then) =
      __$$MyFavoritesInfluencerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? firstName,
      String? lastName,
      String? username,
      String? bio,
      String? displayImage});
}

/// @nodoc
class __$$MyFavoritesInfluencerImplCopyWithImpl<$Res>
    extends _$MyFavoritesInfluencerCopyWithImpl<$Res,
        _$MyFavoritesInfluencerImpl>
    implements _$$MyFavoritesInfluencerImplCopyWith<$Res> {
  __$$MyFavoritesInfluencerImplCopyWithImpl(_$MyFavoritesInfluencerImpl _value,
      $Res Function(_$MyFavoritesInfluencerImpl) _then)
      : super(_value, _then);

  /// Create a copy of MyFavoritesInfluencer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? username = freezed,
    Object? bio = freezed,
    Object? displayImage = freezed,
  }) {
    return _then(_$MyFavoritesInfluencerImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      displayImage: freezed == displayImage
          ? _value.displayImage
          : displayImage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MyFavoritesInfluencerImpl implements _MyFavoritesInfluencer {
  const _$MyFavoritesInfluencerImpl(
      {this.id,
      this.firstName,
      this.lastName,
      this.username,
      this.bio,
      this.displayImage});

  factory _$MyFavoritesInfluencerImpl.fromJson(Map<String, dynamic> json) =>
      _$$MyFavoritesInfluencerImplFromJson(json);

  @override
  final String? id;
  @override
  final String? firstName;
  @override
  final String? lastName;
  @override
  final String? username;
  @override
  final String? bio;
  @override
  final String? displayImage;

  @override
  String toString() {
    return 'MyFavoritesInfluencer(id: $id, firstName: $firstName, lastName: $lastName, username: $username, bio: $bio, displayImage: $displayImage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MyFavoritesInfluencerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.displayImage, displayImage) ||
                other.displayImage == displayImage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, firstName, lastName, username, bio, displayImage);

  /// Create a copy of MyFavoritesInfluencer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MyFavoritesInfluencerImplCopyWith<_$MyFavoritesInfluencerImpl>
      get copyWith => __$$MyFavoritesInfluencerImplCopyWithImpl<
          _$MyFavoritesInfluencerImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MyFavoritesInfluencerImplToJson(
      this,
    );
  }
}

abstract class _MyFavoritesInfluencer implements MyFavoritesInfluencer {
  const factory _MyFavoritesInfluencer(
      {final String? id,
      final String? firstName,
      final String? lastName,
      final String? username,
      final String? bio,
      final String? displayImage}) = _$MyFavoritesInfluencerImpl;

  factory _MyFavoritesInfluencer.fromJson(Map<String, dynamic> json) =
      _$MyFavoritesInfluencerImpl.fromJson;

  @override
  String? get id;
  @override
  String? get firstName;
  @override
  String? get lastName;
  @override
  String? get username;
  @override
  String? get bio;
  @override
  String? get displayImage;

  /// Create a copy of MyFavoritesInfluencer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MyFavoritesInfluencerImplCopyWith<_$MyFavoritesInfluencerImpl>
      get copyWith => throw _privateConstructorUsedError;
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
