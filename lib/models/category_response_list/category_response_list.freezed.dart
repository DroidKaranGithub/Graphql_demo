// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_response_list.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CategoryResponseList _$CategoryResponseListFromJson(Map<String, dynamic> json) {
  return _CategoryResponseList.fromJson(json);
}

/// @nodoc
mixin _$CategoryResponseList {
  List<Category>? get getCategories => throw _privateConstructorUsedError;

  /// Serializes this CategoryResponseList to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryResponseList
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryResponseListCopyWith<CategoryResponseList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryResponseListCopyWith<$Res> {
  factory $CategoryResponseListCopyWith(CategoryResponseList value,
          $Res Function(CategoryResponseList) then) =
      _$CategoryResponseListCopyWithImpl<$Res, CategoryResponseList>;
  @useResult
  $Res call({List<Category>? getCategories});
}

/// @nodoc
class _$CategoryResponseListCopyWithImpl<$Res,
        $Val extends CategoryResponseList>
    implements $CategoryResponseListCopyWith<$Res> {
  _$CategoryResponseListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryResponseList
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getCategories = freezed,
  }) {
    return _then(_value.copyWith(
      getCategories: freezed == getCategories
          ? _value.getCategories
          : getCategories // ignore: cast_nullable_to_non_nullable
              as List<Category>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CategoryResponseListImplCopyWith<$Res>
    implements $CategoryResponseListCopyWith<$Res> {
  factory _$$CategoryResponseListImplCopyWith(_$CategoryResponseListImpl value,
          $Res Function(_$CategoryResponseListImpl) then) =
      __$$CategoryResponseListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Category>? getCategories});
}

/// @nodoc
class __$$CategoryResponseListImplCopyWithImpl<$Res>
    extends _$CategoryResponseListCopyWithImpl<$Res, _$CategoryResponseListImpl>
    implements _$$CategoryResponseListImplCopyWith<$Res> {
  __$$CategoryResponseListImplCopyWithImpl(_$CategoryResponseListImpl _value,
      $Res Function(_$CategoryResponseListImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryResponseList
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getCategories = freezed,
  }) {
    return _then(_$CategoryResponseListImpl(
      getCategories: freezed == getCategories
          ? _value._getCategories
          : getCategories // ignore: cast_nullable_to_non_nullable
              as List<Category>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryResponseListImpl implements _CategoryResponseList {
  const _$CategoryResponseListImpl({final List<Category>? getCategories})
      : _getCategories = getCategories;

  factory _$CategoryResponseListImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryResponseListImplFromJson(json);

  final List<Category>? _getCategories;
  @override
  List<Category>? get getCategories {
    final value = _getCategories;
    if (value == null) return null;
    if (_getCategories is EqualUnmodifiableListView) return _getCategories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'CategoryResponseList(getCategories: $getCategories)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryResponseListImpl &&
            const DeepCollectionEquality()
                .equals(other._getCategories, _getCategories));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_getCategories));

  /// Create a copy of CategoryResponseList
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryResponseListImplCopyWith<_$CategoryResponseListImpl>
      get copyWith =>
          __$$CategoryResponseListImplCopyWithImpl<_$CategoryResponseListImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryResponseListImplToJson(
      this,
    );
  }
}

abstract class _CategoryResponseList implements CategoryResponseList {
  const factory _CategoryResponseList({final List<Category>? getCategories}) =
      _$CategoryResponseListImpl;

  factory _CategoryResponseList.fromJson(Map<String, dynamic> json) =
      _$CategoryResponseListImpl.fromJson;

  @override
  List<Category>? get getCategories;

  /// Create a copy of CategoryResponseList
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryResponseListImplCopyWith<_$CategoryResponseListImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Category _$CategoryFromJson(Map<String, dynamic> json) {
  return _Category.fromJson(json);
}

/// @nodoc
mixin _$Category {
  String? get updatedAt => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get id => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get cms_category_id => throw _privateConstructorUsedError;
  String? get base64Icon => throw _privateConstructorUsedError;
  bool? get active => throw _privateConstructorUsedError;

  /// Serializes this Category to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryCopyWith<Category> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryCopyWith<$Res> {
  factory $CategoryCopyWith(Category value, $Res Function(Category) then) =
      _$CategoryCopyWithImpl<$Res, Category>;
  @useResult
  $Res call(
      {String? updatedAt,
      String? name,
      String? id,
      String? icon,
      String? displayName,
      String? description,
      String? createdAt,
      String? cms_category_id,
      String? base64Icon,
      bool? active});
}

/// @nodoc
class _$CategoryCopyWithImpl<$Res, $Val extends Category>
    implements $CategoryCopyWith<$Res> {
  _$CategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? updatedAt = freezed,
    Object? name = freezed,
    Object? id = freezed,
    Object? icon = freezed,
    Object? displayName = freezed,
    Object? description = freezed,
    Object? createdAt = freezed,
    Object? cms_category_id = freezed,
    Object? base64Icon = freezed,
    Object? active = freezed,
  }) {
    return _then(_value.copyWith(
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      cms_category_id: freezed == cms_category_id
          ? _value.cms_category_id
          : cms_category_id // ignore: cast_nullable_to_non_nullable
              as String?,
      base64Icon: freezed == base64Icon
          ? _value.base64Icon
          : base64Icon // ignore: cast_nullable_to_non_nullable
              as String?,
      active: freezed == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CategoryImplCopyWith<$Res>
    implements $CategoryCopyWith<$Res> {
  factory _$$CategoryImplCopyWith(
          _$CategoryImpl value, $Res Function(_$CategoryImpl) then) =
      __$$CategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? updatedAt,
      String? name,
      String? id,
      String? icon,
      String? displayName,
      String? description,
      String? createdAt,
      String? cms_category_id,
      String? base64Icon,
      bool? active});
}

/// @nodoc
class __$$CategoryImplCopyWithImpl<$Res>
    extends _$CategoryCopyWithImpl<$Res, _$CategoryImpl>
    implements _$$CategoryImplCopyWith<$Res> {
  __$$CategoryImplCopyWithImpl(
      _$CategoryImpl _value, $Res Function(_$CategoryImpl) _then)
      : super(_value, _then);

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? updatedAt = freezed,
    Object? name = freezed,
    Object? id = freezed,
    Object? icon = freezed,
    Object? displayName = freezed,
    Object? description = freezed,
    Object? createdAt = freezed,
    Object? cms_category_id = freezed,
    Object? base64Icon = freezed,
    Object? active = freezed,
  }) {
    return _then(_$CategoryImpl(
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      cms_category_id: freezed == cms_category_id
          ? _value.cms_category_id
          : cms_category_id // ignore: cast_nullable_to_non_nullable
              as String?,
      base64Icon: freezed == base64Icon
          ? _value.base64Icon
          : base64Icon // ignore: cast_nullable_to_non_nullable
              as String?,
      active: freezed == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryImpl implements _Category {
  const _$CategoryImpl(
      {this.updatedAt,
      this.name,
      this.id,
      this.icon,
      this.displayName,
      this.description,
      this.createdAt,
      this.cms_category_id,
      this.base64Icon,
      this.active});

  factory _$CategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryImplFromJson(json);

  @override
  final String? updatedAt;
  @override
  final String? name;
  @override
  final String? id;
  @override
  final String? icon;
  @override
  final String? displayName;
  @override
  final String? description;
  @override
  final String? createdAt;
  @override
  final String? cms_category_id;
  @override
  final String? base64Icon;
  @override
  final bool? active;

  @override
  String toString() {
    return 'Category(updatedAt: $updatedAt, name: $name, id: $id, icon: $icon, displayName: $displayName, description: $description, createdAt: $createdAt, cms_category_id: $cms_category_id, base64Icon: $base64Icon, active: $active)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryImpl &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.cms_category_id, cms_category_id) ||
                other.cms_category_id == cms_category_id) &&
            (identical(other.base64Icon, base64Icon) ||
                other.base64Icon == base64Icon) &&
            (identical(other.active, active) || other.active == active));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, updatedAt, name, id, icon,
      displayName, description, createdAt, cms_category_id, base64Icon, active);

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryImplCopyWith<_$CategoryImpl> get copyWith =>
      __$$CategoryImplCopyWithImpl<_$CategoryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryImplToJson(
      this,
    );
  }
}

abstract class _Category implements Category {
  const factory _Category(
      {final String? updatedAt,
      final String? name,
      final String? id,
      final String? icon,
      final String? displayName,
      final String? description,
      final String? createdAt,
      final String? cms_category_id,
      final String? base64Icon,
      final bool? active}) = _$CategoryImpl;

  factory _Category.fromJson(Map<String, dynamic> json) =
      _$CategoryImpl.fromJson;

  @override
  String? get updatedAt;
  @override
  String? get name;
  @override
  String? get id;
  @override
  String? get icon;
  @override
  String? get displayName;
  @override
  String? get description;
  @override
  String? get createdAt;
  @override
  String? get cms_category_id;
  @override
  String? get base64Icon;
  @override
  bool? get active;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryImplCopyWith<_$CategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
