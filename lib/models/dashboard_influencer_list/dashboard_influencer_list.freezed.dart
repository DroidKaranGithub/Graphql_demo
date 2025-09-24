// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_influencer_list.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DashboardInfluencerList _$DashboardInfluencerListFromJson(
    Map<String, dynamic> json) {
  return _DashboardInfluencerList.fromJson(json);
}

/// @nodoc
mixin _$DashboardInfluencerList {
  DashboardData? get data => throw _privateConstructorUsedError;

  /// Serializes this DashboardInfluencerList to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardInfluencerList
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardInfluencerListCopyWith<DashboardInfluencerList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardInfluencerListCopyWith<$Res> {
  factory $DashboardInfluencerListCopyWith(DashboardInfluencerList value,
          $Res Function(DashboardInfluencerList) then) =
      _$DashboardInfluencerListCopyWithImpl<$Res, DashboardInfluencerList>;
  @useResult
  $Res call({DashboardData? data});

  $DashboardDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$DashboardInfluencerListCopyWithImpl<$Res,
        $Val extends DashboardInfluencerList>
    implements $DashboardInfluencerListCopyWith<$Res> {
  _$DashboardInfluencerListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardInfluencerList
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
              as DashboardData?,
    ) as $Val);
  }

  /// Create a copy of DashboardInfluencerList
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DashboardDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $DashboardDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DashboardInfluencerListImplCopyWith<$Res>
    implements $DashboardInfluencerListCopyWith<$Res> {
  factory _$$DashboardInfluencerListImplCopyWith(
          _$DashboardInfluencerListImpl value,
          $Res Function(_$DashboardInfluencerListImpl) then) =
      __$$DashboardInfluencerListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DashboardData? data});

  @override
  $DashboardDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$DashboardInfluencerListImplCopyWithImpl<$Res>
    extends _$DashboardInfluencerListCopyWithImpl<$Res,
        _$DashboardInfluencerListImpl>
    implements _$$DashboardInfluencerListImplCopyWith<$Res> {
  __$$DashboardInfluencerListImplCopyWithImpl(
      _$DashboardInfluencerListImpl _value,
      $Res Function(_$DashboardInfluencerListImpl) _then)
      : super(_value, _then);

  /// Create a copy of DashboardInfluencerList
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_$DashboardInfluencerListImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as DashboardData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardInfluencerListImpl implements _DashboardInfluencerList {
  const _$DashboardInfluencerListImpl({this.data});

  factory _$DashboardInfluencerListImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardInfluencerListImplFromJson(json);

  @override
  final DashboardData? data;

  @override
  String toString() {
    return 'DashboardInfluencerList(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardInfluencerListImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of DashboardInfluencerList
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardInfluencerListImplCopyWith<_$DashboardInfluencerListImpl>
      get copyWith => __$$DashboardInfluencerListImplCopyWithImpl<
          _$DashboardInfluencerListImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardInfluencerListImplToJson(
      this,
    );
  }
}

abstract class _DashboardInfluencerList implements DashboardInfluencerList {
  const factory _DashboardInfluencerList({final DashboardData? data}) =
      _$DashboardInfluencerListImpl;

  factory _DashboardInfluencerList.fromJson(Map<String, dynamic> json) =
      _$DashboardInfluencerListImpl.fromJson;

  @override
  DashboardData? get data;

  /// Create a copy of DashboardInfluencerList
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardInfluencerListImplCopyWith<_$DashboardInfluencerListImpl>
      get copyWith => throw _privateConstructorUsedError;
}

DashboardData _$DashboardDataFromJson(Map<String, dynamic> json) {
  return _DashboardData.fromJson(json);
}

/// @nodoc
mixin _$DashboardData {
  GetDashboard? get getDashboard => throw _privateConstructorUsedError;

  /// Serializes this DashboardData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardDataCopyWith<DashboardData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardDataCopyWith<$Res> {
  factory $DashboardDataCopyWith(
          DashboardData value, $Res Function(DashboardData) then) =
      _$DashboardDataCopyWithImpl<$Res, DashboardData>;
  @useResult
  $Res call({GetDashboard? getDashboard});

  $GetDashboardCopyWith<$Res>? get getDashboard;
}

/// @nodoc
class _$DashboardDataCopyWithImpl<$Res, $Val extends DashboardData>
    implements $DashboardDataCopyWith<$Res> {
  _$DashboardDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getDashboard = freezed,
  }) {
    return _then(_value.copyWith(
      getDashboard: freezed == getDashboard
          ? _value.getDashboard
          : getDashboard // ignore: cast_nullable_to_non_nullable
              as GetDashboard?,
    ) as $Val);
  }

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GetDashboardCopyWith<$Res>? get getDashboard {
    if (_value.getDashboard == null) {
      return null;
    }

    return $GetDashboardCopyWith<$Res>(_value.getDashboard!, (value) {
      return _then(_value.copyWith(getDashboard: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DashboardDataImplCopyWith<$Res>
    implements $DashboardDataCopyWith<$Res> {
  factory _$$DashboardDataImplCopyWith(
          _$DashboardDataImpl value, $Res Function(_$DashboardDataImpl) then) =
      __$$DashboardDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({GetDashboard? getDashboard});

  @override
  $GetDashboardCopyWith<$Res>? get getDashboard;
}

/// @nodoc
class __$$DashboardDataImplCopyWithImpl<$Res>
    extends _$DashboardDataCopyWithImpl<$Res, _$DashboardDataImpl>
    implements _$$DashboardDataImplCopyWith<$Res> {
  __$$DashboardDataImplCopyWithImpl(
      _$DashboardDataImpl _value, $Res Function(_$DashboardDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getDashboard = freezed,
  }) {
    return _then(_$DashboardDataImpl(
      getDashboard: freezed == getDashboard
          ? _value.getDashboard
          : getDashboard // ignore: cast_nullable_to_non_nullable
              as GetDashboard?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardDataImpl implements _DashboardData {
  const _$DashboardDataImpl({this.getDashboard});

  factory _$DashboardDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardDataImplFromJson(json);

  @override
  final GetDashboard? getDashboard;

  @override
  String toString() {
    return 'DashboardData(getDashboard: $getDashboard)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardDataImpl &&
            (identical(other.getDashboard, getDashboard) ||
                other.getDashboard == getDashboard));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, getDashboard);

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardDataImplCopyWith<_$DashboardDataImpl> get copyWith =>
      __$$DashboardDataImplCopyWithImpl<_$DashboardDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardDataImplToJson(
      this,
    );
  }
}

abstract class _DashboardData implements DashboardData {
  const factory _DashboardData({final GetDashboard? getDashboard}) =
      _$DashboardDataImpl;

  factory _DashboardData.fromJson(Map<String, dynamic> json) =
      _$DashboardDataImpl.fromJson;

  @override
  GetDashboard? get getDashboard;

  /// Create a copy of DashboardData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardDataImplCopyWith<_$DashboardDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GetDashboard _$GetDashboardFromJson(Map<String, dynamic> json) {
  return _GetDashboard.fromJson(json);
}

/// @nodoc
mixin _$GetDashboard {
  String? get message => throw _privateConstructorUsedError;
  bool? get success => throw _privateConstructorUsedError;
  InfluencerCategoryWise? get influencerCategoryWise =>
      throw _privateConstructorUsedError;

  /// Serializes this GetDashboard to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetDashboard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetDashboardCopyWith<GetDashboard> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetDashboardCopyWith<$Res> {
  factory $GetDashboardCopyWith(
          GetDashboard value, $Res Function(GetDashboard) then) =
      _$GetDashboardCopyWithImpl<$Res, GetDashboard>;
  @useResult
  $Res call(
      {String? message,
      bool? success,
      InfluencerCategoryWise? influencerCategoryWise});

  $InfluencerCategoryWiseCopyWith<$Res>? get influencerCategoryWise;
}

/// @nodoc
class _$GetDashboardCopyWithImpl<$Res, $Val extends GetDashboard>
    implements $GetDashboardCopyWith<$Res> {
  _$GetDashboardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetDashboard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? success = freezed,
    Object? influencerCategoryWise = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      influencerCategoryWise: freezed == influencerCategoryWise
          ? _value.influencerCategoryWise
          : influencerCategoryWise // ignore: cast_nullable_to_non_nullable
              as InfluencerCategoryWise?,
    ) as $Val);
  }

  /// Create a copy of GetDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InfluencerCategoryWiseCopyWith<$Res>? get influencerCategoryWise {
    if (_value.influencerCategoryWise == null) {
      return null;
    }

    return $InfluencerCategoryWiseCopyWith<$Res>(_value.influencerCategoryWise!,
        (value) {
      return _then(_value.copyWith(influencerCategoryWise: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetDashboardImplCopyWith<$Res>
    implements $GetDashboardCopyWith<$Res> {
  factory _$$GetDashboardImplCopyWith(
          _$GetDashboardImpl value, $Res Function(_$GetDashboardImpl) then) =
      __$$GetDashboardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? message,
      bool? success,
      InfluencerCategoryWise? influencerCategoryWise});

  @override
  $InfluencerCategoryWiseCopyWith<$Res>? get influencerCategoryWise;
}

/// @nodoc
class __$$GetDashboardImplCopyWithImpl<$Res>
    extends _$GetDashboardCopyWithImpl<$Res, _$GetDashboardImpl>
    implements _$$GetDashboardImplCopyWith<$Res> {
  __$$GetDashboardImplCopyWithImpl(
      _$GetDashboardImpl _value, $Res Function(_$GetDashboardImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetDashboard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? success = freezed,
    Object? influencerCategoryWise = freezed,
  }) {
    return _then(_$GetDashboardImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      success: freezed == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      influencerCategoryWise: freezed == influencerCategoryWise
          ? _value.influencerCategoryWise
          : influencerCategoryWise // ignore: cast_nullable_to_non_nullable
              as InfluencerCategoryWise?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetDashboardImpl implements _GetDashboard {
  const _$GetDashboardImpl(
      {this.message, this.success, this.influencerCategoryWise});

  factory _$GetDashboardImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetDashboardImplFromJson(json);

  @override
  final String? message;
  @override
  final bool? success;
  @override
  final InfluencerCategoryWise? influencerCategoryWise;

  @override
  String toString() {
    return 'GetDashboard(message: $message, success: $success, influencerCategoryWise: $influencerCategoryWise)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetDashboardImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.influencerCategoryWise, influencerCategoryWise) ||
                other.influencerCategoryWise == influencerCategoryWise));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, message, success, influencerCategoryWise);

  /// Create a copy of GetDashboard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetDashboardImplCopyWith<_$GetDashboardImpl> get copyWith =>
      __$$GetDashboardImplCopyWithImpl<_$GetDashboardImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetDashboardImplToJson(
      this,
    );
  }
}

abstract class _GetDashboard implements GetDashboard {
  const factory _GetDashboard(
          {final String? message,
          final bool? success,
          final InfluencerCategoryWise? influencerCategoryWise}) =
      _$GetDashboardImpl;

  factory _GetDashboard.fromJson(Map<String, dynamic> json) =
      _$GetDashboardImpl.fromJson;

  @override
  String? get message;
  @override
  bool? get success;
  @override
  InfluencerCategoryWise? get influencerCategoryWise;

  /// Create a copy of GetDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetDashboardImplCopyWith<_$GetDashboardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

InfluencerCategoryWise _$InfluencerCategoryWiseFromJson(
    Map<String, dynamic> json) {
  return _InfluencerCategoryWise.fromJson(json);
}

/// @nodoc
mixin _$InfluencerCategoryWise {
  List<Influencer>? get popular => throw _privateConstructorUsedError;
  List<Influencer>? get technology =>
      throw _privateConstructorUsedError;
  List<Influencer>? get travel => throw _privateConstructorUsedError;
  List<Influencer>? get lifestyle =>
      throw _privateConstructorUsedError;
  List<Influencer>? get food => throw _privateConstructorUsedError;
  List<Influencer>? get fitness => throw _privateConstructorUsedError;

  /// Serializes this InfluencerCategoryWise to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InfluencerCategoryWise
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InfluencerCategoryWiseCopyWith<InfluencerCategoryWise> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InfluencerCategoryWiseCopyWith<$Res> {
  factory $InfluencerCategoryWiseCopyWith(InfluencerCategoryWise value,
          $Res Function(InfluencerCategoryWise) then) =
      _$InfluencerCategoryWiseCopyWithImpl<$Res, InfluencerCategoryWise>;
  @useResult
  $Res call(
      {List<Influencer>? popular,
      List<Influencer>? technology,
      List<Influencer>? travel,
      List<Influencer>? lifestyle,
      List<Influencer>? food,
      List<Influencer>? fitness});
}

/// @nodoc
class _$InfluencerCategoryWiseCopyWithImpl<$Res,
        $Val extends InfluencerCategoryWise>
    implements $InfluencerCategoryWiseCopyWith<$Res> {
  _$InfluencerCategoryWiseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InfluencerCategoryWise
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? popular = freezed,
    Object? technology = freezed,
    Object? travel = freezed,
    Object? lifestyle = freezed,
    Object? food = freezed,
    Object? fitness = freezed,
  }) {
    return _then(_value.copyWith(
      popular: freezed == popular
          ? _value.popular
          : popular // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
      technology: freezed == technology
          ? _value.technology
          : technology // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
      travel: freezed == travel
          ? _value.travel
          : travel // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
      lifestyle: freezed == lifestyle
          ? _value.lifestyle
          : lifestyle // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
      food: freezed == food
          ? _value.food
          : food // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
      fitness: freezed == fitness
          ? _value.fitness
          : fitness // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InfluencerCategoryWiseImplCopyWith<$Res>
    implements $InfluencerCategoryWiseCopyWith<$Res> {
  factory _$$InfluencerCategoryWiseImplCopyWith(
          _$InfluencerCategoryWiseImpl value,
          $Res Function(_$InfluencerCategoryWiseImpl) then) =
      __$$InfluencerCategoryWiseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<Influencer>? popular,
      List<Influencer>? technology,
      List<Influencer>? travel,
      List<Influencer>? lifestyle,
      List<Influencer>? food,
      List<Influencer>? fitness});
}

/// @nodoc
class __$$InfluencerCategoryWiseImplCopyWithImpl<$Res>
    extends _$InfluencerCategoryWiseCopyWithImpl<$Res,
        _$InfluencerCategoryWiseImpl>
    implements _$$InfluencerCategoryWiseImplCopyWith<$Res> {
  __$$InfluencerCategoryWiseImplCopyWithImpl(
      _$InfluencerCategoryWiseImpl _value,
      $Res Function(_$InfluencerCategoryWiseImpl) _then)
      : super(_value, _then);

  /// Create a copy of InfluencerCategoryWise
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? popular = freezed,
    Object? technology = freezed,
    Object? travel = freezed,
    Object? lifestyle = freezed,
    Object? food = freezed,
    Object? fitness = freezed,
  }) {
    return _then(_$InfluencerCategoryWiseImpl(
      popular: freezed == popular
          ? _value._popular
          : popular // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
      technology: freezed == technology
          ? _value._technology
          : technology // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
      travel: freezed == travel
          ? _value._travel
          : travel // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
      lifestyle: freezed == lifestyle
          ? _value._lifestyle
          : lifestyle // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
      food: freezed == food
          ? _value._food
          : food // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
      fitness: freezed == fitness
          ? _value._fitness
          : fitness // ignore: cast_nullable_to_non_nullable
              as List<Influencer>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InfluencerCategoryWiseImpl implements _InfluencerCategoryWise {
  const _$InfluencerCategoryWiseImpl(
      {final List<Influencer>? popular,
      final List<Influencer>? technology,
      final List<Influencer>? travel,
      final List<Influencer>? lifestyle,
      final List<Influencer>? food,
      final List<Influencer>? fitness})
      : _popular = popular,
        _technology = technology,
        _travel = travel,
        _lifestyle = lifestyle,
        _food = food,
        _fitness = fitness;

  factory _$InfluencerCategoryWiseImpl.fromJson(Map<String, dynamic> json) =>
      _$$InfluencerCategoryWiseImplFromJson(json);

  final List<Influencer>? _popular;
  @override
  List<Influencer>? get popular {
    final value = _popular;
    if (value == null) return null;
    if (_popular is EqualUnmodifiableListView) return _popular;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<Influencer>? _technology;
  @override
  List<Influencer>? get technology {
    final value = _technology;
    if (value == null) return null;
    if (_technology is EqualUnmodifiableListView) return _technology;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<Influencer>? _travel;
  @override
  List<Influencer>? get travel {
    final value = _travel;
    if (value == null) return null;
    if (_travel is EqualUnmodifiableListView) return _travel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<Influencer>? _lifestyle;
  @override
  List<Influencer>? get lifestyle {
    final value = _lifestyle;
    if (value == null) return null;
    if (_lifestyle is EqualUnmodifiableListView) return _lifestyle;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<Influencer>? _food;
  @override
  List<Influencer>? get food {
    final value = _food;
    if (value == null) return null;
    if (_food is EqualUnmodifiableListView) return _food;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<Influencer>? _fitness;
  @override
  List<Influencer>? get fitness {
    final value = _fitness;
    if (value == null) return null;
    if (_fitness is EqualUnmodifiableListView) return _fitness;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'InfluencerCategoryWise(popular: $popular, technology: $technology, travel: $travel, lifestyle: $lifestyle, food: $food, fitness: $fitness)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InfluencerCategoryWiseImpl &&
            const DeepCollectionEquality().equals(other._popular, _popular) &&
            const DeepCollectionEquality()
                .equals(other._technology, _technology) &&
            const DeepCollectionEquality().equals(other._travel, _travel) &&
            const DeepCollectionEquality()
                .equals(other._lifestyle, _lifestyle) &&
            const DeepCollectionEquality().equals(other._food, _food) &&
            const DeepCollectionEquality().equals(other._fitness, _fitness));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_popular),
      const DeepCollectionEquality().hash(_technology),
      const DeepCollectionEquality().hash(_travel),
      const DeepCollectionEquality().hash(_lifestyle),
      const DeepCollectionEquality().hash(_food),
      const DeepCollectionEquality().hash(_fitness));

  /// Create a copy of InfluencerCategoryWise
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InfluencerCategoryWiseImplCopyWith<_$InfluencerCategoryWiseImpl>
      get copyWith => __$$InfluencerCategoryWiseImplCopyWithImpl<
          _$InfluencerCategoryWiseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InfluencerCategoryWiseImplToJson(
      this,
    );
  }
}

abstract class _InfluencerCategoryWise implements InfluencerCategoryWise {
  const factory _InfluencerCategoryWise(
      {final List<Influencer>? popular,
      final List<Influencer>? technology,
      final List<Influencer>? travel,
      final List<Influencer>? lifestyle,
      final List<Influencer>? food,
      final List<Influencer>? fitness}) = _$InfluencerCategoryWiseImpl;

  factory _InfluencerCategoryWise.fromJson(Map<String, dynamic> json) =
      _$InfluencerCategoryWiseImpl.fromJson;

  @override
  List<Influencer>? get popular;
  @override
  List<Influencer>? get technology;
  @override
  List<Influencer>? get travel;
  @override
  List<Influencer>? get lifestyle;
  @override
  List<Influencer>? get food;
  @override
  List<Influencer>? get fitness;

  /// Create a copy of InfluencerCategoryWise
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InfluencerCategoryWiseImplCopyWith<_$InfluencerCategoryWiseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

// Influencer _$DashboardInfluencerFromJson(Map<String, dynamic> json) {
//   return _DashboardInfluencer.fromJson(json);
// }

/// @nodoc
mixin _$Influencer {
  String? get id => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  AppUser? get user => throw _privateConstructorUsedError;
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  bool? get isVerified => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get agencyId => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_liked')
  bool? get isLiked => throw _privateConstructorUsedError;
  List<String>? get socialMediaLinks => throw _privateConstructorUsedError;
  List<ImageAsset>? get imageAssets => throw _privateConstructorUsedError;
  List<VideoAsset>? get videoAssets => throw _privateConstructorUsedError;

  /// Serializes this Influencer to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Influencer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardInfluencerCopyWith<Influencer> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardInfluencerCopyWith<$Res> {
  factory $DashboardInfluencerCopyWith(
          Influencer value, $Res Function(Influencer) then) =
      _$DashboardInfluencerCopyWithImpl<$Res, Influencer>;
  @useResult
  $Res call(
      {String? id,
      String? userId,
      AppUser? user,
      String? firstName,
      String? lastName,
      String? username,
      String? phoneNumber,
      String? displayName,
      String? bio,
      bool? isVerified,
      String? status,
      String? agencyId,
      DateTime? createdAt,
      DateTime? updatedAt,
      @JsonKey(name: 'is_liked') bool? isLiked,
      List<String>? socialMediaLinks,
      List<ImageAsset>? imageAssets,
      List<VideoAsset>? videoAssets});

  $AppUserCopyWith<$Res>? get user;
}

/// @nodoc
class _$DashboardInfluencerCopyWithImpl<$Res, $Val extends Influencer>
    implements $DashboardInfluencerCopyWith<$Res> {
  _$DashboardInfluencerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Influencer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? user = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? username = freezed,
    Object? phoneNumber = freezed,
    Object? displayName = freezed,
    Object? bio = freezed,
    Object? isVerified = freezed,
    Object? status = freezed,
    Object? agencyId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? isLiked = freezed,
    Object? socialMediaLinks = freezed,
    Object? imageAssets = freezed,
    Object? videoAssets = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as AppUser?,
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
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      isVerified: freezed == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      agencyId: freezed == agencyId
          ? _value.agencyId
          : agencyId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isLiked: freezed == isLiked
          ? _value.isLiked
          : isLiked // ignore: cast_nullable_to_non_nullable
              as bool?,
       socialMediaLinks: freezed == socialMediaLinks
          ? _value.socialMediaLinks
          : socialMediaLinks // ignore: cast_nullable_to_non_nullable
              as List<SocialMediaLink>?,
      imageAssets: freezed == imageAssets
          ? _value.imageAssets
          : imageAssets // ignore: cast_nullable_to_non_nullable
              as List<ImageAsset>?,
      videoAssets: freezed == videoAssets
          ? _value.videoAssets
          : videoAssets // ignore: cast_nullable_to_non_nullable
              as List<VideoAsset>?,
    ) as $Val);
  }

  /// Create a copy of Influencer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AppUserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $AppUserCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

// /// @nodoc
// abstract class _$$DashboardInfluencerImplCopyWith<$Res>
//     implements $DashboardInfluencerCopyWith<$Res> {
//   factory _$$DashboardInfluencerImplCopyWith(_$DashboardInfluencerImpl value,
//           $Res Function(_$DashboardInfluencerImpl) then) =
//       __$$DashboardInfluencerImplCopyWithImpl<$Res>;
//   @override
//   @useResult
//   $Res call(
//       {String? id,
//       String? userId,
//       AppUser? user,
//       String? firstName,
//       String? lastName,
//       String? username,
//       String? phoneNumber,
//       String? displayName,
//       String? bio,
//       bool? isVerified,
//       String? status,
//       String? agencyId,
//       DateTime? createdAt,
//       DateTime? updatedAt,
//       @JsonKey(name: 'is_liked') bool? isLiked,
//       List<String>? socialMediaLinks,
//       List<ImageAsset>? imageAssets,
//       List<VideoAsset>? videoAssets});

//   @override
//   $AppUserCopyWith<$Res>? get user;
// }

// /// @nodoc
// class __$$DashboardInfluencerImplCopyWithImpl<$Res>
//     extends _$DashboardInfluencerCopyWithImpl<$Res, _$DashboardInfluencerImpl>
//     implements _$$DashboardInfluencerImplCopyWith<$Res> {
//   __$$DashboardInfluencerImplCopyWithImpl(_$DashboardInfluencerImpl _value,
//       $Res Function(_$DashboardInfluencerImpl) _then)
//       : super(_value, _then);

//   /// Create a copy of Influencer
//   /// with the given fields replaced by the non-null parameter values.
//   @pragma('vm:prefer-inline')
//   @override
//   $Res call({
//     Object? id = freezed,
//     Object? userId = freezed,
//     Object? user = freezed,
//     Object? firstName = freezed,
//     Object? lastName = freezed,
//     Object? username = freezed,
//     Object? phoneNumber = freezed,
//     Object? displayName = freezed,
//     Object? bio = freezed,
//     Object? isVerified = freezed,
//     Object? status = freezed,
//     Object? agencyId = freezed,
//     Object? createdAt = freezed,
//     Object? updatedAt = freezed,
//     Object? isLiked = freezed,
//     Object? socialMediaLinks = freezed,
//     Object? imageAssets = freezed,
//     Object? videoAssets = freezed,
//   }) {
//     return _then(_$DashboardInfluencerImpl(
//       id: freezed == id
//           ? _value.id
//           : id // ignore: cast_nullable_to_non_nullable
//               as String?,
//       userId: freezed == userId
//           ? _value.userId
//           : userId // ignore: cast_nullable_to_non_nullable
//               as String?,
//       user: freezed == user
//           ? _value.user
//           : user // ignore: cast_nullable_to_non_nullable
//               as AppUser?,
//       firstName: freezed == firstName
//           ? _value.firstName
//           : firstName // ignore: cast_nullable_to_non_nullable
//               as String?,
//       lastName: freezed == lastName
//           ? _value.lastName
//           : lastName // ignore: cast_nullable_to_non_nullable
//               as String?,
//       username: freezed == username
//           ? _value.username
//           : username // ignore: cast_nullable_to_non_nullable
//               as String?,
//       phoneNumber: freezed == phoneNumber
//           ? _value.phoneNumber
//           : phoneNumber // ignore: cast_nullable_to_non_nullable
//               as String?,
//       displayName: freezed == displayName
//           ? _value.displayName
//           : displayName // ignore: cast_nullable_to_non_nullable
//               as String?,
//       bio: freezed == bio
//           ? _value.bio
//           : bio // ignore: cast_nullable_to_non_nullable
//               as String?,
//       isVerified: freezed == isVerified
//           ? _value.isVerified
//           : isVerified // ignore: cast_nullable_to_non_nullable
//               as bool?,
//       status: freezed == status
//           ? _value.status
//           : status // ignore: cast_nullable_to_non_nullable
//               as String?,
//       agencyId: freezed == agencyId
//           ? _value.agencyId
//           : agencyId // ignore: cast_nullable_to_non_nullable
//               as String?,
//       createdAt: freezed == createdAt
//           ? _value.createdAt
//           : createdAt // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//       updatedAt: freezed == updatedAt
//           ? _value.updatedAt
//           : updatedAt // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//       isLiked: freezed == isLiked
//           ? _value.isLiked
//           : isLiked // ignore: cast_nullable_to_non_nullable
//               as bool?,
//       socialMediaLinks: freezed == socialMediaLinks
//           ? _value._socialMediaLinks
//           : socialMediaLinks // ignore: cast_nullable_to_non_nullable
//               as List<String>?,
//       imageAssets: freezed == imageAssets
//           ? _value._imageAssets
//           : imageAssets // ignore: cast_nullable_to_non_nullable
//               as List<ImageAsset>?,
//       videoAssets: freezed == videoAssets
//           ? _value._videoAssets
//           : videoAssets // ignore: cast_nullable_to_non_nullable
//               as List<VideoAsset>?,
//     ));
//   }
// }

// /// @nodoc
// @JsonSerializable()
// class _$DashboardInfluencerImpl implements _DashboardInfluencer {
//   const _$DashboardInfluencerImpl(
//       {this.id,
//       this.userId,
//       this.user,
//       this.firstName,
//       this.lastName,
//       this.username,
//       this.phoneNumber,
//       this.displayName,
//       this.bio,
//       this.isVerified,
//       this.status,
//       this.agencyId,
//       this.createdAt,
//       this.updatedAt,
//       @JsonKey(name: 'is_liked') this.isLiked,
//       final List<String>? socialMediaLinks,
//       final List<ImageAsset>? imageAssets,
//       final List<VideoAsset>? videoAssets})
//       : _socialMediaLinks = socialMediaLinks,
//         _imageAssets = imageAssets,
//         _videoAssets = videoAssets;

//   factory _$DashboardInfluencerImpl.fromJson(Map<String, dynamic> json) =>
//       _$$DashboardInfluencerImplFromJson(json);

//   @override
//   final String? id;
//   @override
//   final String? userId;
//   @override
//   final AppUser? user;
//   @override
//   final String? firstName;
//   @override
//   final String? lastName;
//   @override
//   final String? username;
//   @override
//   final String? phoneNumber;
//   @override
//   final String? displayName;
//   @override
//   final String? bio;
//   @override
//   final bool? isVerified;
//   @override
//   final String? status;
//   @override
//   final String? agencyId;
//   @override
//   final DateTime? createdAt;
//   @override
//   final DateTime? updatedAt;
//   @override
//   @JsonKey(name: 'is_liked')
//   final bool? isLiked;
//   final List<String>? _socialMediaLinks;
//   @override
//   List<String>? get socialMediaLinks {
//     final value = _socialMediaLinks;
//     if (value == null) return null;
//     if (_socialMediaLinks is EqualUnmodifiableListView)
//       return _socialMediaLinks;
//     // ignore: implicit_dynamic_type
//     return EqualUnmodifiableListView(value);
//   }

//   final List<ImageAsset>? _imageAssets;
//   @override
//   List<ImageAsset>? get imageAssets {
//     final value = _imageAssets;
//     if (value == null) return null;
//     if (_imageAssets is EqualUnmodifiableListView) return _imageAssets;
//     // ignore: implicit_dynamic_type
//     return EqualUnmodifiableListView(value);
//   }

//   final List<VideoAsset>? _videoAssets;
//   @override
//   List<VideoAsset>? get videoAssets {
//     final value = _videoAssets;
//     if (value == null) return null;
//     if (_videoAssets is EqualUnmodifiableListView) return _videoAssets;
//     // ignore: implicit_dynamic_type
//     return EqualUnmodifiableListView(value);
//   }

//   @override
//   String toString() {
//     return 'Influencer(id: $id, userId: $userId, user: $user, firstName: $firstName, lastName: $lastName, username: $username, phoneNumber: $phoneNumber, displayName: $displayName, bio: $bio, isVerified: $isVerified, status: $status, agencyId: $agencyId, createdAt: $createdAt, updatedAt: $updatedAt, isLiked: $isLiked, socialMediaLinks: $socialMediaLinks, imageAssets: $imageAssets, videoAssets: $videoAssets)';
//   }

//   @override
//   bool operator ==(Object other) {
//     return identical(this, other) ||
//         (other.runtimeType == runtimeType &&
//             other is _$DashboardInfluencerImpl &&
//             (identical(other.id, id) || other.id == id) &&
//             (identical(other.userId, userId) || other.userId == userId) &&
//             (identical(other.user, user) || other.user == user) &&
//             (identical(other.firstName, firstName) ||
//                 other.firstName == firstName) &&
//             (identical(other.lastName, lastName) ||
//                 other.lastName == lastName) &&
//             (identical(other.username, username) ||
//                 other.username == username) &&
//             (identical(other.phoneNumber, phoneNumber) ||
//                 other.phoneNumber == phoneNumber) &&
//             (identical(other.displayName, displayName) ||
//                 other.displayName == displayName) &&
//             (identical(other.bio, bio) || other.bio == bio) &&
//             (identical(other.isVerified, isVerified) ||
//                 other.isVerified == isVerified) &&
//             (identical(other.status, status) || other.status == status) &&
//             (identical(other.agencyId, agencyId) ||
//                 other.agencyId == agencyId) &&
//             (identical(other.createdAt, createdAt) ||
//                 other.createdAt == createdAt) &&
//             (identical(other.updatedAt, updatedAt) ||
//                 other.updatedAt == updatedAt) &&
//             (identical(other.isLiked, isLiked) || other.isLiked == isLiked) &&
//             const DeepCollectionEquality()
//                 .equals(other._socialMediaLinks, _socialMediaLinks) &&
//             const DeepCollectionEquality()
//                 .equals(other._imageAssets, _imageAssets) &&
//             const DeepCollectionEquality()
//                 .equals(other._videoAssets, _videoAssets));
//   }

//   @JsonKey(includeFromJson: false, includeToJson: false)
//   @override
//   int get hashCode => Object.hash(
//       runtimeType,
//       id,
//       userId,
//       user,
//       firstName,
//       lastName,
//       username,
//       phoneNumber,
//       displayName,
//       bio,
//       isVerified,
//       status,
//       agencyId,
//       createdAt,
//       updatedAt,
//       isLiked,
//       const DeepCollectionEquality().hash(_socialMediaLinks),
//       const DeepCollectionEquality().hash(_imageAssets),
//       const DeepCollectionEquality().hash(_videoAssets));

//   /// Create a copy of Influencer
//   /// with the given fields replaced by the non-null parameter values.
//   @JsonKey(includeFromJson: false, includeToJson: false)
//   @override
//   @pragma('vm:prefer-inline')
//   _$$DashboardInfluencerImplCopyWith<_$DashboardInfluencerImpl> get copyWith =>
//       __$$DashboardInfluencerImplCopyWithImpl<_$DashboardInfluencerImpl>(
//           this, _$identity);

//   @override
//   Map<String, dynamic> toJson() {
//     return _$$DashboardInfluencerImplToJson(
//       this,
//     );
//   }
// }

// abstract class _DashboardInfluencer implements Influencer {
//   const factory _DashboardInfluencer(
//       {final String? id,
//       final String? userId,
//       final AppUser? user,
//       final String? firstName,
//       final String? lastName,
//       final String? username,
//       final String? phoneNumber,
//       final String? displayName,
//       final String? bio,
//       final bool? isVerified,
//       final String? status,
//       final String? agencyId,
//       final DateTime? createdAt,
//       final DateTime? updatedAt,
//       @JsonKey(name: 'is_liked') final bool? isLiked,
//       final List<String>? socialMediaLinks,
//       final List<ImageAsset>? imageAssets,
//       final List<VideoAsset>? videoAssets}) = _$DashboardInfluencerImpl;

//   factory _DashboardInfluencer.fromJson(Map<String, dynamic> json) =
//       _$DashboardInfluencerImpl.fromJson;

//   @override
//   String? get id;
//   @override
//   String? get userId;
//   @override
//   AppUser? get user;
//   @override
//   String? get firstName;
//   @override
//   String? get lastName;
//   @override
//   String? get username;
//   @override
//   String? get phoneNumber;
//   @override
//   String? get displayName;
//   @override
//   String? get bio;
//   @override
//   bool? get isVerified;
//   @override
//   String? get status;
//   @override
//   String? get agencyId;
//   @override
//   DateTime? get createdAt;
//   @override
//   DateTime? get updatedAt;
//   @override
//   @JsonKey(name: 'is_liked')
//   bool? get isLiked;
//   @override
//   List<String>? get socialMediaLinks;
//   @override
//   List<ImageAsset>? get imageAssets;
//   @override
//   List<VideoAsset>? get videoAssets;

//   /// Create a copy of Influencer
//   /// with the given fields replaced by the non-null parameter values.
//   @override
//   @JsonKey(includeFromJson: false, includeToJson: false)
//   _$$DashboardInfluencerImplCopyWith<_$DashboardInfluencerImpl> get copyWith =>
//       throw _privateConstructorUsedError;
// }

// AppUser _$AppUserFromJson(Map<String, dynamic> json) {
//   return _AppUser.fromJson(json);
// }

// /// @nodoc
// mixin _$AppUser {
//   String? get id => throw _privateConstructorUsedError;
//   String? get firstName => throw _privateConstructorUsedError;
//   String? get lastName => throw _privateConstructorUsedError;
//   String? get fullName => throw _privateConstructorUsedError;
//   String? get email => throw _privateConstructorUsedError;
//   String? get phoneNumber => throw _privateConstructorUsedError;
//   String? get userType => throw _privateConstructorUsedError;
//   String? get status => throw _privateConstructorUsedError;
//   bool? get isEmailVerified => throw _privateConstructorUsedError;
//   bool? get isPhoneNumberVerified => throw _privateConstructorUsedError;
//   bool? get isTwoFactorEnabled => throw _privateConstructorUsedError;
//   String? get profileImagePath => throw _privateConstructorUsedError;
//   DateTime? get profileImageTimestamp => throw _privateConstructorUsedError;
//   String? get ciamUserId => throw _privateConstructorUsedError;
//   List<Interest>? get interests => throw _privateConstructorUsedError;
//   String? get chatExperience => throw _privateConstructorUsedError;
//   DateTime? get createdAt => throw _privateConstructorUsedError;
//   DateTime? get updatedAt =>
//       throw _privateConstructorUsedError; // Present in payloads as null, kept for completeness
//   dynamic get fan => throw _privateConstructorUsedError;
//   dynamic get influencer => throw _privateConstructorUsedError;
//   dynamic get imageAssets => throw _privateConstructorUsedError;

//   /// Serializes this AppUser to a JSON map.
//   Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

//   /// Create a copy of AppUser
//   /// with the given fields replaced by the non-null parameter values.
//   @JsonKey(includeFromJson: false, includeToJson: false)
//   $AppUserCopyWith<AppUser> get copyWith => throw _privateConstructorUsedError;
// }

// /// @nodoc
// abstract class $AppUserCopyWith<$Res> {
//   factory $AppUserCopyWith(AppUser value, $Res Function(AppUser) then) =
//       _$AppUserCopyWithImpl<$Res, AppUser>;
//   @useResult
//   $Res call(
//       {String? id,
//       String? firstName,
//       String? lastName,
//       String? fullName,
//       String? email,
//       String? phoneNumber,
//       String? userType,
//       String? status,
//       bool? isEmailVerified,
//       bool? isPhoneNumberVerified,
//       bool? isTwoFactorEnabled,
//       String? profileImagePath,
//       DateTime? profileImageTimestamp,
//       String? ciamUserId,
//       List<Interest>? interests,
//       String? chatExperience,
//       DateTime? createdAt,
//       DateTime? updatedAt,
//       dynamic fan,
//       dynamic influencer,
//       dynamic imageAssets});
// }

// /// @nodoc
// class _$AppUserCopyWithImpl<$Res, $Val extends AppUser>
//     implements $AppUserCopyWith<$Res> {
//   _$AppUserCopyWithImpl(this._value, this._then);

//   // ignore: unused_field
//   final $Val _value;
//   // ignore: unused_field
//   final $Res Function($Val) _then;

//   /// Create a copy of AppUser
//   /// with the given fields replaced by the non-null parameter values.
//   @pragma('vm:prefer-inline')
//   @override
//   $Res call({
//     Object? id = freezed,
//     Object? firstName = freezed,
//     Object? lastName = freezed,
//     Object? fullName = freezed,
//     Object? email = freezed,
//     Object? phoneNumber = freezed,
//     Object? userType = freezed,
//     Object? status = freezed,
//     Object? isEmailVerified = freezed,
//     Object? isPhoneNumberVerified = freezed,
//     Object? isTwoFactorEnabled = freezed,
//     Object? profileImagePath = freezed,
//     Object? profileImageTimestamp = freezed,
//     Object? ciamUserId = freezed,
//     Object? interests = freezed,
//     Object? chatExperience = freezed,
//     Object? createdAt = freezed,
//     Object? updatedAt = freezed,
//     Object? fan = freezed,
//     Object? influencer = freezed,
//     Object? imageAssets = freezed,
//   }) {
//     return _then(_value.copyWith(
//       id: freezed == id
//           ? _value.id
//           : id // ignore: cast_nullable_to_non_nullable
//               as String?,
//       firstName: freezed == firstName
//           ? _value.firstName
//           : firstName // ignore: cast_nullable_to_non_nullable
//               as String?,
//       lastName: freezed == lastName
//           ? _value.lastName
//           : lastName // ignore: cast_nullable_to_non_nullable
//               as String?,
//       fullName: freezed == fullName
//           ? _value.fullName
//           : fullName // ignore: cast_nullable_to_non_nullable
//               as String?,
//       email: freezed == email
//           ? _value.email
//           : email // ignore: cast_nullable_to_non_nullable
//               as String?,
//       phoneNumber: freezed == phoneNumber
//           ? _value.phoneNumber
//           : phoneNumber // ignore: cast_nullable_to_non_nullable
//               as String?,
//       userType: freezed == userType
//           ? _value.userType
//           : userType // ignore: cast_nullable_to_non_nullable
//               as String?,
//       status: freezed == status
//           ? _value.status
//           : status // ignore: cast_nullable_to_non_nullable
//               as String?,
//       isEmailVerified: freezed == isEmailVerified
//           ? _value.isEmailVerified
//           : isEmailVerified // ignore: cast_nullable_to_non_nullable
//               as bool?,
//       isPhoneNumberVerified: freezed == isPhoneNumberVerified
//           ? _value.isPhoneNumberVerified
//           : isPhoneNumberVerified // ignore: cast_nullable_to_non_nullable
//               as bool?,
//       isTwoFactorEnabled: freezed == isTwoFactorEnabled
//           ? _value.isTwoFactorEnabled
//           : isTwoFactorEnabled // ignore: cast_nullable_to_non_nullable
//               as bool?,
//       profileImagePath: freezed == profileImagePath
//           ? _value.profileImagePath
//           : profileImagePath // ignore: cast_nullable_to_non_nullable
//               as String?,
//       profileImageTimestamp: freezed == profileImageTimestamp
//           ? _value.profileImageTimestamp
//           : profileImageTimestamp // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//       ciamUserId: freezed == ciamUserId
//           ? _value.ciamUserId
//           : ciamUserId // ignore: cast_nullable_to_non_nullable
//               as String?,
//       interests: freezed == interests
//           ? _value.interests
//           : interests // ignore: cast_nullable_to_non_nullable
//               as List<Interest>?,
//       chatExperience: freezed == chatExperience
//           ? _value.chatExperience
//           : chatExperience // ignore: cast_nullable_to_non_nullable
//               as String?,
//       createdAt: freezed == createdAt
//           ? _value.createdAt
//           : createdAt // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//       updatedAt: freezed == updatedAt
//           ? _value.updatedAt
//           : updatedAt // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//       fan: freezed == fan
//           ? _value.fan
//           : fan // ignore: cast_nullable_to_non_nullable
//               as dynamic,
//       influencer: freezed == influencer
//           ? _value.influencer
//           : influencer // ignore: cast_nullable_to_non_nullable
//               as dynamic,
//       imageAssets: freezed == imageAssets
//           ? _value.imageAssets
//           : imageAssets // ignore: cast_nullable_to_non_nullable
//               as dynamic,
//     ) as $Val);
//   }
// }

// /// @nodoc
// abstract class _$$AppUserImplCopyWith<$Res> implements $AppUserCopyWith<$Res> {
//   factory _$$AppUserImplCopyWith(
//           _$AppUserImpl value, $Res Function(_$AppUserImpl) then) =
//       __$$AppUserImplCopyWithImpl<$Res>;
//   @override
//   @useResult
//   $Res call(
//       {String? id,
//       String? firstName,
//       String? lastName,
//       String? fullName,
//       String? email,
//       String? phoneNumber,
//       String? userType,
//       String? status,
//       bool? isEmailVerified,
//       bool? isPhoneNumberVerified,
//       bool? isTwoFactorEnabled,
//       String? profileImagePath,
//       DateTime? profileImageTimestamp,
//       String? ciamUserId,
//       List<Interest>? interests,
//       String? chatExperience,
//       DateTime? createdAt,
//       DateTime? updatedAt,
//       dynamic fan,
//       dynamic influencer,
//       dynamic imageAssets});
// }

// /// @nodoc
// class __$$AppUserImplCopyWithImpl<$Res>
//     extends _$AppUserCopyWithImpl<$Res, _$AppUserImpl>
//     implements _$$AppUserImplCopyWith<$Res> {
//   __$$AppUserImplCopyWithImpl(
//       _$AppUserImpl _value, $Res Function(_$AppUserImpl) _then)
//       : super(_value, _then);

//   /// Create a copy of AppUser
//   /// with the given fields replaced by the non-null parameter values.
//   @pragma('vm:prefer-inline')
//   @override
//   $Res call({
//     Object? id = freezed,
//     Object? firstName = freezed,
//     Object? lastName = freezed,
//     Object? fullName = freezed,
//     Object? email = freezed,
//     Object? phoneNumber = freezed,
//     Object? userType = freezed,
//     Object? status = freezed,
//     Object? isEmailVerified = freezed,
//     Object? isPhoneNumberVerified = freezed,
//     Object? isTwoFactorEnabled = freezed,
//     Object? profileImagePath = freezed,
//     Object? profileImageTimestamp = freezed,
//     Object? ciamUserId = freezed,
//     Object? interests = freezed,
//     Object? chatExperience = freezed,
//     Object? createdAt = freezed,
//     Object? updatedAt = freezed,
//     Object? fan = freezed,
//     Object? influencer = freezed,
//     Object? imageAssets = freezed,
//   }) {
//     return _then(_$AppUserImpl(
//       id: freezed == id
//           ? _value.id
//           : id // ignore: cast_nullable_to_non_nullable
//               as String?,
//       firstName: freezed == firstName
//           ? _value.firstName
//           : firstName // ignore: cast_nullable_to_non_nullable
//               as String?,
//       lastName: freezed == lastName
//           ? _value.lastName
//           : lastName // ignore: cast_nullable_to_non_nullable
//               as String?,
//       fullName: freezed == fullName
//           ? _value.fullName
//           : fullName // ignore: cast_nullable_to_non_nullable
//               as String?,
//       email: freezed == email
//           ? _value.email
//           : email // ignore: cast_nullable_to_non_nullable
//               as String?,
//       phoneNumber: freezed == phoneNumber
//           ? _value.phoneNumber
//           : phoneNumber // ignore: cast_nullable_to_non_nullable
//               as String?,
//       userType: freezed == userType
//           ? _value.userType
//           : userType // ignore: cast_nullable_to_non_nullable
//               as String?,
//       status: freezed == status
//           ? _value.status
//           : status // ignore: cast_nullable_to_non_nullable
//               as String?,
//       isEmailVerified: freezed == isEmailVerified
//           ? _value.isEmailVerified
//           : isEmailVerified // ignore: cast_nullable_to_non_nullable
//               as bool?,
//       isPhoneNumberVerified: freezed == isPhoneNumberVerified
//           ? _value.isPhoneNumberVerified
//           : isPhoneNumberVerified // ignore: cast_nullable_to_non_nullable
//               as bool?,
//       isTwoFactorEnabled: freezed == isTwoFactorEnabled
//           ? _value.isTwoFactorEnabled
//           : isTwoFactorEnabled // ignore: cast_nullable_to_non_nullable
//               as bool?,
//       profileImagePath: freezed == profileImagePath
//           ? _value.profileImagePath
//           : profileImagePath // ignore: cast_nullable_to_non_nullable
//               as String?,
//       profileImageTimestamp: freezed == profileImageTimestamp
//           ? _value.profileImageTimestamp
//           : profileImageTimestamp // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//       ciamUserId: freezed == ciamUserId
//           ? _value.ciamUserId
//           : ciamUserId // ignore: cast_nullable_to_non_nullable
//               as String?,
//       interests: freezed == interests
//           ? _value._interests
//           : interests // ignore: cast_nullable_to_non_nullable
//               as List<Interest>?,
//       chatExperience: freezed == chatExperience
//           ? _value.chatExperience
//           : chatExperience // ignore: cast_nullable_to_non_nullable
//               as String?,
//       createdAt: freezed == createdAt
//           ? _value.createdAt
//           : createdAt // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//       updatedAt: freezed == updatedAt
//           ? _value.updatedAt
//           : updatedAt // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//       fan: freezed == fan
//           ? _value.fan
//           : fan // ignore: cast_nullable_to_non_nullable
//               as dynamic,
//       influencer: freezed == influencer
//           ? _value.influencer
//           : influencer // ignore: cast_nullable_to_non_nullable
//               as dynamic,
//       imageAssets: freezed == imageAssets
//           ? _value.imageAssets
//           : imageAssets // ignore: cast_nullable_to_non_nullable
//               as dynamic,
//     ));
//   }
// }

// /// @nodoc
// @JsonSerializable()
// class _$AppUserImpl implements _AppUser {
//   const _$AppUserImpl(
//       {this.id,
//       this.firstName,
//       this.lastName,
//       this.fullName,
//       this.email,
//       this.phoneNumber,
//       this.userType,
//       this.status,
//       this.isEmailVerified,
//       this.isPhoneNumberVerified,
//       this.isTwoFactorEnabled,
//       this.profileImagePath,
//       this.profileImageTimestamp,
//       this.ciamUserId,
//       final List<Interest>? interests,
//       this.chatExperience,
//       this.createdAt,
//       this.updatedAt,
//       this.fan,
//       this.influencer,
//       this.imageAssets})
//       : _interests = interests;

//   factory _$AppUserImpl.fromJson(Map<String, dynamic> json) =>
//       _$$AppUserImplFromJson(json);

//   @override
//   final String? id;
//   @override
//   final String? firstName;
//   @override
//   final String? lastName;
//   @override
//   final String? fullName;
//   @override
//   final String? email;
//   @override
//   final String? phoneNumber;
//   @override
//   final String? userType;
//   @override
//   final String? status;
//   @override
//   final bool? isEmailVerified;
//   @override
//   final bool? isPhoneNumberVerified;
//   @override
//   final bool? isTwoFactorEnabled;
//   @override
//   final String? profileImagePath;
//   @override
//   final DateTime? profileImageTimestamp;
//   @override
//   final String? ciamUserId;
//   final List<Interest>? _interests;
//   @override
//   List<Interest>? get interests {
//     final value = _interests;
//     if (value == null) return null;
//     if (_interests is EqualUnmodifiableListView) return _interests;
//     // ignore: implicit_dynamic_type
//     return EqualUnmodifiableListView(value);
//   }

//   @override
//   final String? chatExperience;
//   @override
//   final DateTime? createdAt;
//   @override
//   final DateTime? updatedAt;
// // Present in payloads as null, kept for completeness
//   @override
//   final dynamic fan;
//   @override
//   final dynamic influencer;
//   @override
//   final dynamic imageAssets;

//   @override
//   String toString() {
//     return 'AppUser(id: $id, firstName: $firstName, lastName: $lastName, fullName: $fullName, email: $email, phoneNumber: $phoneNumber, userType: $userType, status: $status, isEmailVerified: $isEmailVerified, isPhoneNumberVerified: $isPhoneNumberVerified, isTwoFactorEnabled: $isTwoFactorEnabled, profileImagePath: $profileImagePath, profileImageTimestamp: $profileImageTimestamp, ciamUserId: $ciamUserId, interests: $interests, chatExperience: $chatExperience, createdAt: $createdAt, updatedAt: $updatedAt, fan: $fan, influencer: $influencer, imageAssets: $imageAssets)';
//   }

//   @override
//   bool operator ==(Object other) {
//     return identical(this, other) ||
//         (other.runtimeType == runtimeType &&
//             other is _$AppUserImpl &&
//             (identical(other.id, id) || other.id == id) &&
//             (identical(other.firstName, firstName) ||
//                 other.firstName == firstName) &&
//             (identical(other.lastName, lastName) ||
//                 other.lastName == lastName) &&
//             (identical(other.fullName, fullName) ||
//                 other.fullName == fullName) &&
//             (identical(other.email, email) || other.email == email) &&
//             (identical(other.phoneNumber, phoneNumber) ||
//                 other.phoneNumber == phoneNumber) &&
//             (identical(other.userType, userType) ||
//                 other.userType == userType) &&
//             (identical(other.status, status) || other.status == status) &&
//             (identical(other.isEmailVerified, isEmailVerified) ||
//                 other.isEmailVerified == isEmailVerified) &&
//             (identical(other.isPhoneNumberVerified, isPhoneNumberVerified) ||
//                 other.isPhoneNumberVerified == isPhoneNumberVerified) &&
//             (identical(other.isTwoFactorEnabled, isTwoFactorEnabled) ||
//                 other.isTwoFactorEnabled == isTwoFactorEnabled) &&
//             (identical(other.profileImagePath, profileImagePath) ||
//                 other.profileImagePath == profileImagePath) &&
//             (identical(other.profileImageTimestamp, profileImageTimestamp) ||
//                 other.profileImageTimestamp == profileImageTimestamp) &&
//             (identical(other.ciamUserId, ciamUserId) ||
//                 other.ciamUserId == ciamUserId) &&
//             const DeepCollectionEquality()
//                 .equals(other._interests, _interests) &&
//             (identical(other.chatExperience, chatExperience) ||
//                 other.chatExperience == chatExperience) &&
//             (identical(other.createdAt, createdAt) ||
//                 other.createdAt == createdAt) &&
//             (identical(other.updatedAt, updatedAt) ||
//                 other.updatedAt == updatedAt) &&
//             const DeepCollectionEquality().equals(other.fan, fan) &&
//             const DeepCollectionEquality()
//                 .equals(other.influencer, influencer) &&
//             const DeepCollectionEquality()
//                 .equals(other.imageAssets, imageAssets));
//   }

//   @JsonKey(includeFromJson: false, includeToJson: false)
//   @override
//   int get hashCode => Object.hashAll([
//         runtimeType,
//         id,
//         firstName,
//         lastName,
//         fullName,
//         email,
//         phoneNumber,
//         userType,
//         status,
//         isEmailVerified,
//         isPhoneNumberVerified,
//         isTwoFactorEnabled,
//         profileImagePath,
//         profileImageTimestamp,
//         ciamUserId,
//         const DeepCollectionEquality().hash(_interests),
//         chatExperience,
//         createdAt,
//         updatedAt,
//         const DeepCollectionEquality().hash(fan),
//         const DeepCollectionEquality().hash(influencer),
//         const DeepCollectionEquality().hash(imageAssets)
//       ]);

//   /// Create a copy of AppUser
//   /// with the given fields replaced by the non-null parameter values.
//   @JsonKey(includeFromJson: false, includeToJson: false)
//   @override
//   @pragma('vm:prefer-inline')
//   _$$AppUserImplCopyWith<_$AppUserImpl> get copyWith =>
//       __$$AppUserImplCopyWithImpl<_$AppUserImpl>(this, _$identity);

//   @override
//   Map<String, dynamic> toJson() {
//     return _$$AppUserImplToJson(
//       this,
//     );
//   }
// }

// abstract class _AppUser implements AppUser {
//   const factory _AppUser(
//       {final String? id,
//       final String? firstName,
//       final String? lastName,
//       final String? fullName,
//       final String? email,
//       final String? phoneNumber,
//       final String? userType,
//       final String? status,
//       final bool? isEmailVerified,
//       final bool? isPhoneNumberVerified,
//       final bool? isTwoFactorEnabled,
//       final String? profileImagePath,
//       final DateTime? profileImageTimestamp,
//       final String? ciamUserId,
//       final List<Interest>? interests,
//       final String? chatExperience,
//       final DateTime? createdAt,
//       final DateTime? updatedAt,
//       final dynamic fan,
//       final dynamic influencer,
//       final dynamic imageAssets}) = _$AppUserImpl;

//   factory _AppUser.fromJson(Map<String, dynamic> json) = _$AppUserImpl.fromJson;

//   @override
//   String? get id;
//   @override
//   String? get firstName;
//   @override
//   String? get lastName;
//   @override
//   String? get fullName;
//   @override
//   String? get email;
//   @override
//   String? get phoneNumber;
//   @override
//   String? get userType;
//   @override
//   String? get status;
//   @override
//   bool? get isEmailVerified;
//   @override
//   bool? get isPhoneNumberVerified;
//   @override
//   bool? get isTwoFactorEnabled;
//   @override
//   String? get profileImagePath;
//   @override
//   DateTime? get profileImageTimestamp;
//   @override
//   String? get ciamUserId;
//   @override
//   List<Interest>? get interests;
//   @override
//   String? get chatExperience;
//   @override
//   DateTime? get createdAt;
//   @override
//   DateTime? get updatedAt; // Present in payloads as null, kept for completeness
//   @override
//   dynamic get fan;
//   @override
//   dynamic get influencer;
//   @override
//   dynamic get imageAssets;

//   /// Create a copy of AppUser
//   /// with the given fields replaced by the non-null parameter values.
//   @override
//   @JsonKey(includeFromJson: false, includeToJson: false)
//   _$$AppUserImplCopyWith<_$AppUserImpl> get copyWith =>
//       throw _privateConstructorUsedError;
// }

// Interest _$InterestFromJson(Map<String, dynamic> json) {
//   return _Interest.fromJson(json);
// }

// /// @nodoc
// mixin _$Interest {
//   String? get id => throw _privateConstructorUsedError;
//   String? get name => throw _privateConstructorUsedError;
//   String? get displayName => throw _privateConstructorUsedError;
//   String? get description => throw _privateConstructorUsedError;
//   @JsonKey(name: 'cms_category_id')
//   String? get cmsCategoryId => throw _privateConstructorUsedError;
//   String? get base64Icon => throw _privateConstructorUsedError;
//   String? get icon => throw _privateConstructorUsedError;
//   bool? get active => throw _privateConstructorUsedError;

//   /// Serializes this Interest to a JSON map.
//   Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

//   /// Create a copy of Interest
//   /// with the given fields replaced by the non-null parameter values.
//   @JsonKey(includeFromJson: false, includeToJson: false)
//   $InterestCopyWith<Interest> get copyWith =>
//       throw _privateConstructorUsedError;
// }

// /// @nodoc
// abstract class $InterestCopyWith<$Res> {
//   factory $InterestCopyWith(Interest value, $Res Function(Interest) then) =
//       _$InterestCopyWithImpl<$Res, Interest>;
//   @useResult
//   $Res call(
//       {String? id,
//       String? name,
//       String? displayName,
//       String? description,
//       @JsonKey(name: 'cms_category_id') String? cmsCategoryId,
//       String? base64Icon,
//       String? icon,
//       bool? active});
// }

// /// @nodoc
// class _$InterestCopyWithImpl<$Res, $Val extends Interest>
//     implements $InterestCopyWith<$Res> {
//   _$InterestCopyWithImpl(this._value, this._then);

//   // ignore: unused_field
//   final $Val _value;
//   // ignore: unused_field
//   final $Res Function($Val) _then;

//   /// Create a copy of Interest
//   /// with the given fields replaced by the non-null parameter values.
//   @pragma('vm:prefer-inline')
//   @override
//   $Res call({
//     Object? id = freezed,
//     Object? name = freezed,
//     Object? displayName = freezed,
//     Object? description = freezed,
//     Object? cmsCategoryId = freezed,
//     Object? base64Icon = freezed,
//     Object? icon = freezed,
//     Object? active = freezed,
//   }) {
//     return _then(_value.copyWith(
//       id: freezed == id
//           ? _value.id
//           : id // ignore: cast_nullable_to_non_nullable
//               as String?,
//       name: freezed == name
//           ? _value.name
//           : name // ignore: cast_nullable_to_non_nullable
//               as String?,
//       displayName: freezed == displayName
//           ? _value.displayName
//           : displayName // ignore: cast_nullable_to_non_nullable
//               as String?,
//       description: freezed == description
//           ? _value.description
//           : description // ignore: cast_nullable_to_non_nullable
//               as String?,
//       cmsCategoryId: freezed == cmsCategoryId
//           ? _value.cmsCategoryId
//           : cmsCategoryId // ignore: cast_nullable_to_non_nullable
//               as String?,
//       base64Icon: freezed == base64Icon
//           ? _value.base64Icon
//           : base64Icon // ignore: cast_nullable_to_non_nullable
//               as String?,
//       icon: freezed == icon
//           ? _value.icon
//           : icon // ignore: cast_nullable_to_non_nullable
//               as String?,
//       active: freezed == active
//           ? _value.active
//           : active // ignore: cast_nullable_to_non_nullable
//               as bool?,
//     ) as $Val);
//   }
// }

// /// @nodoc
// abstract class _$$InterestImplCopyWith<$Res>
//     implements $InterestCopyWith<$Res> {
//   factory _$$InterestImplCopyWith(
//           _$InterestImpl value, $Res Function(_$InterestImpl) then) =
//       __$$InterestImplCopyWithImpl<$Res>;
//   @override
//   @useResult
//   $Res call(
//       {String? id,
//       String? name,
//       String? displayName,
//       String? description,
//       @JsonKey(name: 'cms_category_id') String? cmsCategoryId,
//       String? base64Icon,
//       String? icon,
//       bool? active});
// }

// /// @nodoc
// class __$$InterestImplCopyWithImpl<$Res>
//     extends _$InterestCopyWithImpl<$Res, _$InterestImpl>
//     implements _$$InterestImplCopyWith<$Res> {
//   __$$InterestImplCopyWithImpl(
//       _$InterestImpl _value, $Res Function(_$InterestImpl) _then)
//       : super(_value, _then);

//   /// Create a copy of Interest
//   /// with the given fields replaced by the non-null parameter values.
//   @pragma('vm:prefer-inline')
//   @override
//   $Res call({
//     Object? id = freezed,
//     Object? name = freezed,
//     Object? displayName = freezed,
//     Object? description = freezed,
//     Object? cmsCategoryId = freezed,
//     Object? base64Icon = freezed,
//     Object? icon = freezed,
//     Object? active = freezed,
//   }) {
//     return _then(_$InterestImpl(
//       id: freezed == id
//           ? _value.id
//           : id // ignore: cast_nullable_to_non_nullable
//               as String?,
//       name: freezed == name
//           ? _value.name
//           : name // ignore: cast_nullable_to_non_nullable
//               as String?,
//       displayName: freezed == displayName
//           ? _value.displayName
//           : displayName // ignore: cast_nullable_to_non_nullable
//               as String?,
//       description: freezed == description
//           ? _value.description
//           : description // ignore: cast_nullable_to_non_nullable
//               as String?,
//       cmsCategoryId: freezed == cmsCategoryId
//           ? _value.cmsCategoryId
//           : cmsCategoryId // ignore: cast_nullable_to_non_nullable
//               as String?,
//       base64Icon: freezed == base64Icon
//           ? _value.base64Icon
//           : base64Icon // ignore: cast_nullable_to_non_nullable
//               as String?,
//       icon: freezed == icon
//           ? _value.icon
//           : icon // ignore: cast_nullable_to_non_nullable
//               as String?,
//       active: freezed == active
//           ? _value.active
//           : active // ignore: cast_nullable_to_non_nullable
//               as bool?,
//     ));
//   }
// }

// /// @nodoc
// @JsonSerializable()
// class _$InterestImpl implements _Interest {
//   const _$InterestImpl(
//       {this.id,
//       this.name,
//       this.displayName,
//       this.description,
//       @JsonKey(name: 'cms_category_id') this.cmsCategoryId,
//       this.base64Icon,
//       this.icon,
//       this.active});

//   factory _$InterestImpl.fromJson(Map<String, dynamic> json) =>
//       _$$InterestImplFromJson(json);

//   @override
//   final String? id;
//   @override
//   final String? name;
//   @override
//   final String? displayName;
//   @override
//   final String? description;
//   @override
//   @JsonKey(name: 'cms_category_id')
//   final String? cmsCategoryId;
//   @override
//   final String? base64Icon;
//   @override
//   final String? icon;
//   @override
//   final bool? active;

//   @override
//   String toString() {
//     return 'Interest(id: $id, name: $name, displayName: $displayName, description: $description, cmsCategoryId: $cmsCategoryId, base64Icon: $base64Icon, icon: $icon, active: $active)';
//   }

//   @override
//   bool operator ==(Object other) {
//     return identical(this, other) ||
//         (other.runtimeType == runtimeType &&
//             other is _$InterestImpl &&
//             (identical(other.id, id) || other.id == id) &&
//             (identical(other.name, name) || other.name == name) &&
//             (identical(other.displayName, displayName) ||
//                 other.displayName == displayName) &&
//             (identical(other.description, description) ||
//                 other.description == description) &&
//             (identical(other.cmsCategoryId, cmsCategoryId) ||
//                 other.cmsCategoryId == cmsCategoryId) &&
//             (identical(other.base64Icon, base64Icon) ||
//                 other.base64Icon == base64Icon) &&
//             (identical(other.icon, icon) || other.icon == icon) &&
//             (identical(other.active, active) || other.active == active));
//   }

//   @JsonKey(includeFromJson: false, includeToJson: false)
//   @override
//   int get hashCode => Object.hash(runtimeType, id, name, displayName,
//       description, cmsCategoryId, base64Icon, icon, active);

//   /// Create a copy of Interest
//   /// with the given fields replaced by the non-null parameter values.
//   @JsonKey(includeFromJson: false, includeToJson: false)
//   @override
//   @pragma('vm:prefer-inline')
//   _$$InterestImplCopyWith<_$InterestImpl> get copyWith =>
//       __$$InterestImplCopyWithImpl<_$InterestImpl>(this, _$identity);

//   @override
//   Map<String, dynamic> toJson() {
//     return _$$InterestImplToJson(
//       this,
//     );
//   }
// }

// abstract class _Interest implements Interest {
//   const factory _Interest(
//       {final String? id,
//       final String? name,
//       final String? displayName,
//       final String? description,
//       @JsonKey(name: 'cms_category_id') final String? cmsCategoryId,
//       final String? base64Icon,
//       final String? icon,
//       final bool? active}) = _$InterestImpl;

//   factory _Interest.fromJson(Map<String, dynamic> json) =
//       _$InterestImpl.fromJson;

//   @override
//   String? get id;
//   @override
//   String? get name;
//   @override
//   String? get displayName;
//   @override
//   String? get description;
//   @override
//   @JsonKey(name: 'cms_category_id')
//   String? get cmsCategoryId;
//   @override
//   String? get base64Icon;
//   @override
//   String? get icon;
//   @override
//   bool? get active;

//   /// Create a copy of Interest
//   /// with the given fields replaced by the non-null parameter values.
//   @override
//   @JsonKey(includeFromJson: false, includeToJson: false)
//   _$$InterestImplCopyWith<_$InterestImpl> get copyWith =>
//       throw _privateConstructorUsedError;
// }

// ImageAsset _$ImageAssetFromJson(Map<String, dynamic> json) {
//   return _ImageAsset.fromJson(json);
// }

// /// @nodoc
// mixin _$ImageAsset {
//   String? get id => throw _privateConstructorUsedError;
//   String? get userId => throw _privateConstructorUsedError;
//   String? get imageUrl => throw _privateConstructorUsedError;
//   String? get imageType => throw _privateConstructorUsedError;
//   String? get alt => throw _privateConstructorUsedError;
//   String? get originalFilename => throw _privateConstructorUsedError;
//   String? get contentType => throw _privateConstructorUsedError;
//   DateTime? get uploadedAt => throw _privateConstructorUsedError;
//   DateTime? get updatedAt => throw _privateConstructorUsedError;

//   /// Serializes this ImageAsset to a JSON map.
//   Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

//   /// Create a copy of ImageAsset
//   /// with the given fields replaced by the non-null parameter values.
//   @JsonKey(includeFromJson: false, includeToJson: false)
//   $ImageAssetCopyWith<ImageAsset> get copyWith =>
//       throw _privateConstructorUsedError;
// }

// /// @nodoc
// abstract class $ImageAssetCopyWith<$Res> {
//   factory $ImageAssetCopyWith(
//           ImageAsset value, $Res Function(ImageAsset) then) =
//       _$ImageAssetCopyWithImpl<$Res, ImageAsset>;
//   @useResult
//   $Res call(
//       {String? id,
//       String? userId,
//       String? imageUrl,
//       String? imageType,
//       String? alt,
//       String? originalFilename,
//       String? contentType,
//       DateTime? uploadedAt,
//       DateTime? updatedAt});
// }

// /// @nodoc
// class _$ImageAssetCopyWithImpl<$Res, $Val extends ImageAsset>
//     implements $ImageAssetCopyWith<$Res> {
//   _$ImageAssetCopyWithImpl(this._value, this._then);

//   // ignore: unused_field
//   final $Val _value;
//   // ignore: unused_field
//   final $Res Function($Val) _then;

//   /// Create a copy of ImageAsset
//   /// with the given fields replaced by the non-null parameter values.
//   @pragma('vm:prefer-inline')
//   @override
//   $Res call({
//     Object? id = freezed,
//     Object? userId = freezed,
//     Object? imageUrl = freezed,
//     Object? imageType = freezed,
//     Object? alt = freezed,
//     Object? originalFilename = freezed,
//     Object? contentType = freezed,
//     Object? uploadedAt = freezed,
//     Object? updatedAt = freezed,
//   }) {
//     return _then(_value.copyWith(
//       id: freezed == id
//           ? _value.id
//           : id // ignore: cast_nullable_to_non_nullable
//               as String?,
//       userId: freezed == userId
//           ? _value.userId
//           : userId // ignore: cast_nullable_to_non_nullable
//               as String?,
//       imageUrl: freezed == imageUrl
//           ? _value.imageUrl
//           : imageUrl // ignore: cast_nullable_to_non_nullable
//               as String?,
//       imageType: freezed == imageType
//           ? _value.imageType
//           : imageType // ignore: cast_nullable_to_non_nullable
//               as String?,
//       alt: freezed == alt
//           ? _value.alt
//           : alt // ignore: cast_nullable_to_non_nullable
//               as String?,
//       originalFilename: freezed == originalFilename
//           ? _value.originalFilename
//           : originalFilename // ignore: cast_nullable_to_non_nullable
//               as String?,
//       contentType: freezed == contentType
//           ? _value.contentType
//           : contentType // ignore: cast_nullable_to_non_nullable
//               as String?,
//       uploadedAt: freezed == uploadedAt
//           ? _value.uploadedAt
//           : uploadedAt // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//       updatedAt: freezed == updatedAt
//           ? _value.updatedAt
//           : updatedAt // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//     ) as $Val);
//   }
// }

// /// @nodoc
// abstract class _$$ImageAssetImplCopyWith<$Res>
//     implements $ImageAssetCopyWith<$Res> {
//   factory _$$ImageAssetImplCopyWith(
//           _$ImageAssetImpl value, $Res Function(_$ImageAssetImpl) then) =
//       __$$ImageAssetImplCopyWithImpl<$Res>;
//   @override
//   @useResult
//   $Res call(
//       {String? id,
//       String? userId,
//       String? imageUrl,
//       String? imageType,
//       String? alt,
//       String? originalFilename,
//       String? contentType,
//       DateTime? uploadedAt,
//       DateTime? updatedAt});
// }

// /// @nodoc
// class __$$ImageAssetImplCopyWithImpl<$Res>
//     extends _$ImageAssetCopyWithImpl<$Res, _$ImageAssetImpl>
//     implements _$$ImageAssetImplCopyWith<$Res> {
//   __$$ImageAssetImplCopyWithImpl(
//       _$ImageAssetImpl _value, $Res Function(_$ImageAssetImpl) _then)
//       : super(_value, _then);

//   /// Create a copy of ImageAsset
//   /// with the given fields replaced by the non-null parameter values.
//   @pragma('vm:prefer-inline')
//   @override
//   $Res call({
//     Object? id = freezed,
//     Object? userId = freezed,
//     Object? imageUrl = freezed,
//     Object? imageType = freezed,
//     Object? alt = freezed,
//     Object? originalFilename = freezed,
//     Object? contentType = freezed,
//     Object? uploadedAt = freezed,
//     Object? updatedAt = freezed,
//   }) {
//     return _then(_$ImageAssetImpl(
//       id: freezed == id
//           ? _value.id
//           : id // ignore: cast_nullable_to_non_nullable
//               as String?,
//       userId: freezed == userId
//           ? _value.userId
//           : userId // ignore: cast_nullable_to_non_nullable
//               as String?,
//       imageUrl: freezed == imageUrl
//           ? _value.imageUrl
//           : imageUrl // ignore: cast_nullable_to_non_nullable
//               as String?,
//       imageType: freezed == imageType
//           ? _value.imageType
//           : imageType // ignore: cast_nullable_to_non_nullable
//               as String?,
//       alt: freezed == alt
//           ? _value.alt
//           : alt // ignore: cast_nullable_to_non_nullable
//               as String?,
//       originalFilename: freezed == originalFilename
//           ? _value.originalFilename
//           : originalFilename // ignore: cast_nullable_to_non_nullable
//               as String?,
//       contentType: freezed == contentType
//           ? _value.contentType
//           : contentType // ignore: cast_nullable_to_non_nullable
//               as String?,
//       uploadedAt: freezed == uploadedAt
//           ? _value.uploadedAt
//           : uploadedAt // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//       updatedAt: freezed == updatedAt
//           ? _value.updatedAt
//           : updatedAt // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//     ));
//   }
// }

// /// @nodoc
// @JsonSerializable()
// class _$ImageAssetImpl implements _ImageAsset {
//   const _$ImageAssetImpl(
//       {this.id,
//       this.userId,
//       this.imageUrl,
//       this.imageType,
//       this.alt,
//       this.originalFilename,
//       this.contentType,
//       this.uploadedAt,
//       this.updatedAt});

//   factory _$ImageAssetImpl.fromJson(Map<String, dynamic> json) =>
//       _$$ImageAssetImplFromJson(json);

//   @override
//   final String? id;
//   @override
//   final String? userId;
//   @override
//   final String? imageUrl;
//   @override
//   final String? imageType;
//   @override
//   final String? alt;
//   @override
//   final String? originalFilename;
//   @override
//   final String? contentType;
//   @override
//   final DateTime? uploadedAt;
//   @override
//   final DateTime? updatedAt;

//   @override
//   String toString() {
//     return 'ImageAsset(id: $id, userId: $userId, imageUrl: $imageUrl, imageType: $imageType, alt: $alt, originalFilename: $originalFilename, contentType: $contentType, uploadedAt: $uploadedAt, updatedAt: $updatedAt)';
//   }

//   @override
//   bool operator ==(Object other) {
//     return identical(this, other) ||
//         (other.runtimeType == runtimeType &&
//             other is _$ImageAssetImpl &&
//             (identical(other.id, id) || other.id == id) &&
//             (identical(other.userId, userId) || other.userId == userId) &&
//             (identical(other.imageUrl, imageUrl) ||
//                 other.imageUrl == imageUrl) &&
//             (identical(other.imageType, imageType) ||
//                 other.imageType == imageType) &&
//             (identical(other.alt, alt) || other.alt == alt) &&
//             (identical(other.originalFilename, originalFilename) ||
//                 other.originalFilename == originalFilename) &&
//             (identical(other.contentType, contentType) ||
//                 other.contentType == contentType) &&
//             (identical(other.uploadedAt, uploadedAt) ||
//                 other.uploadedAt == uploadedAt) &&
//             (identical(other.updatedAt, updatedAt) ||
//                 other.updatedAt == updatedAt));
//   }

//   @JsonKey(includeFromJson: false, includeToJson: false)
//   @override
//   int get hashCode => Object.hash(runtimeType, id, userId, imageUrl, imageType,
//       alt, originalFilename, contentType, uploadedAt, updatedAt);

//   /// Create a copy of ImageAsset
//   /// with the given fields replaced by the non-null parameter values.
//   @JsonKey(includeFromJson: false, includeToJson: false)
//   @override
//   @pragma('vm:prefer-inline')
//   _$$ImageAssetImplCopyWith<_$ImageAssetImpl> get copyWith =>
//       __$$ImageAssetImplCopyWithImpl<_$ImageAssetImpl>(this, _$identity);

//   @override
//   Map<String, dynamic> toJson() {
//     return _$$ImageAssetImplToJson(
//       this,
//     );
//   }
// }

// abstract class _ImageAsset implements ImageAsset {
//   const factory _ImageAsset(
//       {final String? id,
//       final String? userId,
//       final String? imageUrl,
//       final String? imageType,
//       final String? alt,
//       final String? originalFilename,
//       final String? contentType,
//       final DateTime? uploadedAt,
//       final DateTime? updatedAt}) = _$ImageAssetImpl;

//   factory _ImageAsset.fromJson(Map<String, dynamic> json) =
//       _$ImageAssetImpl.fromJson;

//   @override
//   String? get id;
//   @override
//   String? get userId;
//   @override
//   String? get imageUrl;
//   @override
//   String? get imageType;
//   @override
//   String? get alt;
//   @override
//   String? get originalFilename;
//   @override
//   String? get contentType;
//   @override
//   DateTime? get uploadedAt;
//   @override
//   DateTime? get updatedAt;

//   /// Create a copy of ImageAsset
//   /// with the given fields replaced by the non-null parameter values.
//   @override
//   @JsonKey(includeFromJson: false, includeToJson: false)
//   _$$ImageAssetImplCopyWith<_$ImageAssetImpl> get copyWith =>
//       throw _privateConstructorUsedError;
// }

// VideoAsset _$VideoAssetFromJson(Map<String, dynamic> json) {
//   return _VideoAsset.fromJson(json);
// }

// /// @nodoc
// mixin _$VideoAsset {
//   String? get id => throw _privateConstructorUsedError;
//   String? get userId => throw _privateConstructorUsedError;
//   String? get videoUrl => throw _privateConstructorUsedError;
//   String? get videoType => throw _privateConstructorUsedError;
//   DateTime? get createdAt => throw _privateConstructorUsedError;
//   DateTime? get updatedAt => throw _privateConstructorUsedError;

//   /// Serializes this VideoAsset to a JSON map.
//   Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

//   /// Create a copy of VideoAsset
//   /// with the given fields replaced by the non-null parameter values.
//   @JsonKey(includeFromJson: false, includeToJson: false)
//   $VideoAssetCopyWith<VideoAsset> get copyWith =>
//       throw _privateConstructorUsedError;
// }

// /// @nodoc
// abstract class $VideoAssetCopyWith<$Res> {
//   factory $VideoAssetCopyWith(
//           VideoAsset value, $Res Function(VideoAsset) then) =
//       _$VideoAssetCopyWithImpl<$Res, VideoAsset>;
//   @useResult
//   $Res call(
//       {String? id,
//       String? userId,
//       String? videoUrl,
//       String? videoType,
//       DateTime? createdAt,
//       DateTime? updatedAt});
// }

// /// @nodoc
// class _$VideoAssetCopyWithImpl<$Res, $Val extends VideoAsset>
//     implements $VideoAssetCopyWith<$Res> {
//   _$VideoAssetCopyWithImpl(this._value, this._then);

//   // ignore: unused_field
//   final $Val _value;
//   // ignore: unused_field
//   final $Res Function($Val) _then;

//   /// Create a copy of VideoAsset
//   /// with the given fields replaced by the non-null parameter values.
//   @pragma('vm:prefer-inline')
//   @override
//   $Res call({
//     Object? id = freezed,
//     Object? userId = freezed,
//     Object? videoUrl = freezed,
//     Object? videoType = freezed,
//     Object? createdAt = freezed,
//     Object? updatedAt = freezed,
//   }) {
//     return _then(_value.copyWith(
//       id: freezed == id
//           ? _value.id
//           : id // ignore: cast_nullable_to_non_nullable
//               as String?,
//       userId: freezed == userId
//           ? _value.userId
//           : userId // ignore: cast_nullable_to_non_nullable
//               as String?,
//       videoUrl: freezed == videoUrl
//           ? _value.videoUrl
//           : videoUrl // ignore: cast_nullable_to_non_nullable
//               as String?,
//       videoType: freezed == videoType
//           ? _value.videoType
//           : videoType // ignore: cast_nullable_to_non_nullable
//               as String?,
//       createdAt: freezed == createdAt
//           ? _value.createdAt
//           : createdAt // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//       updatedAt: freezed == updatedAt
//           ? _value.updatedAt
//           : updatedAt // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//     ) as $Val);
//   }
// }

// /// @nodoc
// abstract class _$$VideoAssetImplCopyWith<$Res>
//     implements $VideoAssetCopyWith<$Res> {
//   factory _$$VideoAssetImplCopyWith(
//           _$VideoAssetImpl value, $Res Function(_$VideoAssetImpl) then) =
//       __$$VideoAssetImplCopyWithImpl<$Res>;
//   @override
//   @useResult
//   $Res call(
//       {String? id,
//       String? userId,
//       String? videoUrl,
//       String? videoType,
//       DateTime? createdAt,
//       DateTime? updatedAt});
// }

// /// @nodoc
// class __$$VideoAssetImplCopyWithImpl<$Res>
//     extends _$VideoAssetCopyWithImpl<$Res, _$VideoAssetImpl>
//     implements _$$VideoAssetImplCopyWith<$Res> {
//   __$$VideoAssetImplCopyWithImpl(
//       _$VideoAssetImpl _value, $Res Function(_$VideoAssetImpl) _then)
//       : super(_value, _then);

//   /// Create a copy of VideoAsset
//   /// with the given fields replaced by the non-null parameter values.
//   @pragma('vm:prefer-inline')
//   @override
//   $Res call({
//     Object? id = freezed,
//     Object? userId = freezed,
//     Object? videoUrl = freezed,
//     Object? videoType = freezed,
//     Object? createdAt = freezed,
//     Object? updatedAt = freezed,
//   }) {
//     return _then(_$VideoAssetImpl(
//       id: freezed == id
//           ? _value.id
//           : id // ignore: cast_nullable_to_non_nullable
//               as String?,
//       userId: freezed == userId
//           ? _value.userId
//           : userId // ignore: cast_nullable_to_non_nullable
//               as String?,
//       videoUrl: freezed == videoUrl
//           ? _value.videoUrl
//           : videoUrl // ignore: cast_nullable_to_non_nullable
//               as String?,
//       videoType: freezed == videoType
//           ? _value.videoType
//           : videoType // ignore: cast_nullable_to_non_nullable
//               as String?,
//       createdAt: freezed == createdAt
//           ? _value.createdAt
//           : createdAt // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//       updatedAt: freezed == updatedAt
//           ? _value.updatedAt
//           : updatedAt // ignore: cast_nullable_to_non_nullable
//               as DateTime?,
//     ));
//   }
// }

// /// @nodoc
// @JsonSerializable()
// class _$VideoAssetImpl implements _VideoAsset {
//   const _$VideoAssetImpl(
//       {this.id,
//       this.userId,
//       this.videoUrl,
//       this.videoType,
//       this.createdAt,
//       this.updatedAt});

//   factory _$VideoAssetImpl.fromJson(Map<String, dynamic> json) =>
//       _$$VideoAssetImplFromJson(json);

//   @override
//   final String? id;
//   @override
//   final String? userId;
//   @override
//   final String? videoUrl;
//   @override
//   final String? videoType;
//   @override
//   final DateTime? createdAt;
//   @override
//   final DateTime? updatedAt;

//   @override
//   String toString() {
//     return 'VideoAsset(id: $id, userId: $userId, videoUrl: $videoUrl, videoType: $videoType, createdAt: $createdAt, updatedAt: $updatedAt)';
//   }

//   @override
//   bool operator ==(Object other) {
//     return identical(this, other) ||
//         (other.runtimeType == runtimeType &&
//             other is _$VideoAssetImpl &&
//             (identical(other.id, id) || other.id == id) &&
//             (identical(other.userId, userId) || other.userId == userId) &&
//             (identical(other.videoUrl, videoUrl) ||
//                 other.videoUrl == videoUrl) &&
//             (identical(other.videoType, videoType) ||
//                 other.videoType == videoType) &&
//             (identical(other.createdAt, createdAt) ||
//                 other.createdAt == createdAt) &&
//             (identical(other.updatedAt, updatedAt) ||
//                 other.updatedAt == updatedAt));
//   }

//   @JsonKey(includeFromJson: false, includeToJson: false)
//   @override
//   int get hashCode => Object.hash(
//       runtimeType, id, userId, videoUrl, videoType, createdAt, updatedAt);

//   /// Create a copy of VideoAsset
//   /// with the given fields replaced by the non-null parameter values.
//   @JsonKey(includeFromJson: false, includeToJson: false)
//   @override
//   @pragma('vm:prefer-inline')
//   _$$VideoAssetImplCopyWith<_$VideoAssetImpl> get copyWith =>
//       __$$VideoAssetImplCopyWithImpl<_$VideoAssetImpl>(this, _$identity);

//   @override
//   Map<String, dynamic> toJson() {
//     return _$$VideoAssetImplToJson(
//       this,
//     );
//   }
// }

// abstract class _VideoAsset implements VideoAsset {
//   const factory _VideoAsset(
//       {final String? id,
//       final String? userId,
//       final String? videoUrl,
//       final String? videoType,
//       final DateTime? createdAt,
//       final DateTime? updatedAt}) = _$VideoAssetImpl;

//   factory _VideoAsset.fromJson(Map<String, dynamic> json) =
//       _$VideoAssetImpl.fromJson;

//   @override
//   String? get id;
//   @override
//   String? get userId;
//   @override
//   String? get videoUrl;
//   @override
//   String? get videoType;
//   @override
//   DateTime? get createdAt;
//   @override
//   DateTime? get updatedAt;

//   /// Create a copy of VideoAsset
//   /// with the given fields replaced by the non-null parameter values.
//   @override
//   @JsonKey(includeFromJson: false, includeToJson: false)
//   _$$VideoAssetImplCopyWith<_$VideoAssetImpl> get copyWith =>
//       throw _privateConstructorUsedError;
// }
