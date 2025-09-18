// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_notification_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetNotificationResponse _$GetNotificationResponseFromJson(
    Map<String, dynamic> json) {
  return _GetNotificationResponse.fromJson(json);
}

/// @nodoc
mixin _$GetNotificationResponse {
  NotificationData? get data => throw _privateConstructorUsedError;

  /// Serializes this GetNotificationResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetNotificationResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetNotificationResponseCopyWith<GetNotificationResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetNotificationResponseCopyWith<$Res> {
  factory $GetNotificationResponseCopyWith(GetNotificationResponse value,
          $Res Function(GetNotificationResponse) then) =
      _$GetNotificationResponseCopyWithImpl<$Res, GetNotificationResponse>;
  @useResult
  $Res call({NotificationData? data});

  $NotificationDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$GetNotificationResponseCopyWithImpl<$Res,
        $Val extends GetNotificationResponse>
    implements $GetNotificationResponseCopyWith<$Res> {
  _$GetNotificationResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetNotificationResponse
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
              as NotificationData?,
    ) as $Val);
  }

  /// Create a copy of GetNotificationResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NotificationDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $NotificationDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetNotificationResponseImplCopyWith<$Res>
    implements $GetNotificationResponseCopyWith<$Res> {
  factory _$$GetNotificationResponseImplCopyWith(
          _$GetNotificationResponseImpl value,
          $Res Function(_$GetNotificationResponseImpl) then) =
      __$$GetNotificationResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({NotificationData? data});

  @override
  $NotificationDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$GetNotificationResponseImplCopyWithImpl<$Res>
    extends _$GetNotificationResponseCopyWithImpl<$Res,
        _$GetNotificationResponseImpl>
    implements _$$GetNotificationResponseImplCopyWith<$Res> {
  __$$GetNotificationResponseImplCopyWithImpl(
      _$GetNotificationResponseImpl _value,
      $Res Function(_$GetNotificationResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetNotificationResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_$GetNotificationResponseImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as NotificationData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetNotificationResponseImpl implements _GetNotificationResponse {
  const _$GetNotificationResponseImpl({this.data});

  factory _$GetNotificationResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetNotificationResponseImplFromJson(json);

  @override
  final NotificationData? data;

  @override
  String toString() {
    return 'GetNotificationResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetNotificationResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of GetNotificationResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetNotificationResponseImplCopyWith<_$GetNotificationResponseImpl>
      get copyWith => __$$GetNotificationResponseImplCopyWithImpl<
          _$GetNotificationResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetNotificationResponseImplToJson(
      this,
    );
  }
}

abstract class _GetNotificationResponse implements GetNotificationResponse {
  const factory _GetNotificationResponse({final NotificationData? data}) =
      _$GetNotificationResponseImpl;

  factory _GetNotificationResponse.fromJson(Map<String, dynamic> json) =
      _$GetNotificationResponseImpl.fromJson;

  @override
  NotificationData? get data;

  /// Create a copy of GetNotificationResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetNotificationResponseImplCopyWith<_$GetNotificationResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

NotificationData _$NotificationDataFromJson(Map<String, dynamic> json) {
  return _NotificationData.fromJson(json);
}

/// @nodoc
mixin _$NotificationData {
  GetNotificationList? get getNotificationList =>
      throw _privateConstructorUsedError;

  /// Serializes this NotificationData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationDataCopyWith<NotificationData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationDataCopyWith<$Res> {
  factory $NotificationDataCopyWith(
          NotificationData value, $Res Function(NotificationData) then) =
      _$NotificationDataCopyWithImpl<$Res, NotificationData>;
  @useResult
  $Res call({GetNotificationList? getNotificationList});

  $GetNotificationListCopyWith<$Res>? get getNotificationList;
}

/// @nodoc
class _$NotificationDataCopyWithImpl<$Res, $Val extends NotificationData>
    implements $NotificationDataCopyWith<$Res> {
  _$NotificationDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getNotificationList = freezed,
  }) {
    return _then(_value.copyWith(
      getNotificationList: freezed == getNotificationList
          ? _value.getNotificationList
          : getNotificationList // ignore: cast_nullable_to_non_nullable
              as GetNotificationList?,
    ) as $Val);
  }

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GetNotificationListCopyWith<$Res>? get getNotificationList {
    if (_value.getNotificationList == null) {
      return null;
    }

    return $GetNotificationListCopyWith<$Res>(_value.getNotificationList!,
        (value) {
      return _then(_value.copyWith(getNotificationList: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$NotificationDataImplCopyWith<$Res>
    implements $NotificationDataCopyWith<$Res> {
  factory _$$NotificationDataImplCopyWith(_$NotificationDataImpl value,
          $Res Function(_$NotificationDataImpl) then) =
      __$$NotificationDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({GetNotificationList? getNotificationList});

  @override
  $GetNotificationListCopyWith<$Res>? get getNotificationList;
}

/// @nodoc
class __$$NotificationDataImplCopyWithImpl<$Res>
    extends _$NotificationDataCopyWithImpl<$Res, _$NotificationDataImpl>
    implements _$$NotificationDataImplCopyWith<$Res> {
  __$$NotificationDataImplCopyWithImpl(_$NotificationDataImpl _value,
      $Res Function(_$NotificationDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getNotificationList = freezed,
  }) {
    return _then(_$NotificationDataImpl(
      getNotificationList: freezed == getNotificationList
          ? _value.getNotificationList
          : getNotificationList // ignore: cast_nullable_to_non_nullable
              as GetNotificationList?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NotificationDataImpl implements _NotificationData {
  const _$NotificationDataImpl({this.getNotificationList});

  factory _$NotificationDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotificationDataImplFromJson(json);

  @override
  final GetNotificationList? getNotificationList;

  @override
  String toString() {
    return 'NotificationData(getNotificationList: $getNotificationList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationDataImpl &&
            (identical(other.getNotificationList, getNotificationList) ||
                other.getNotificationList == getNotificationList));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, getNotificationList);

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationDataImplCopyWith<_$NotificationDataImpl> get copyWith =>
      __$$NotificationDataImplCopyWithImpl<_$NotificationDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationDataImplToJson(
      this,
    );
  }
}

abstract class _NotificationData implements NotificationData {
  const factory _NotificationData(
          {final GetNotificationList? getNotificationList}) =
      _$NotificationDataImpl;

  factory _NotificationData.fromJson(Map<String, dynamic> json) =
      _$NotificationDataImpl.fromJson;

  @override
  GetNotificationList? get getNotificationList;

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationDataImplCopyWith<_$NotificationDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GetNotificationList _$GetNotificationListFromJson(Map<String, dynamic> json) {
  return _GetNotificationList.fromJson(json);
}

/// @nodoc
mixin _$GetNotificationList {
  List<AppNotification>? get notifications =>
      throw _privateConstructorUsedError;

  /// Serializes this GetNotificationList to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetNotificationList
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetNotificationListCopyWith<GetNotificationList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetNotificationListCopyWith<$Res> {
  factory $GetNotificationListCopyWith(
          GetNotificationList value, $Res Function(GetNotificationList) then) =
      _$GetNotificationListCopyWithImpl<$Res, GetNotificationList>;
  @useResult
  $Res call({List<AppNotification>? notifications});
}

/// @nodoc
class _$GetNotificationListCopyWithImpl<$Res, $Val extends GetNotificationList>
    implements $GetNotificationListCopyWith<$Res> {
  _$GetNotificationListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetNotificationList
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notifications = freezed,
  }) {
    return _then(_value.copyWith(
      notifications: freezed == notifications
          ? _value.notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as List<AppNotification>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetNotificationListImplCopyWith<$Res>
    implements $GetNotificationListCopyWith<$Res> {
  factory _$$GetNotificationListImplCopyWith(_$GetNotificationListImpl value,
          $Res Function(_$GetNotificationListImpl) then) =
      __$$GetNotificationListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<AppNotification>? notifications});
}

/// @nodoc
class __$$GetNotificationListImplCopyWithImpl<$Res>
    extends _$GetNotificationListCopyWithImpl<$Res, _$GetNotificationListImpl>
    implements _$$GetNotificationListImplCopyWith<$Res> {
  __$$GetNotificationListImplCopyWithImpl(_$GetNotificationListImpl _value,
      $Res Function(_$GetNotificationListImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetNotificationList
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notifications = freezed,
  }) {
    return _then(_$GetNotificationListImpl(
      notifications: freezed == notifications
          ? _value._notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as List<AppNotification>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetNotificationListImpl implements _GetNotificationList {
  const _$GetNotificationListImpl({final List<AppNotification>? notifications})
      : _notifications = notifications;

  factory _$GetNotificationListImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetNotificationListImplFromJson(json);

  final List<AppNotification>? _notifications;
  @override
  List<AppNotification>? get notifications {
    final value = _notifications;
    if (value == null) return null;
    if (_notifications is EqualUnmodifiableListView) return _notifications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'GetNotificationList(notifications: $notifications)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetNotificationListImpl &&
            const DeepCollectionEquality()
                .equals(other._notifications, _notifications));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_notifications));

  /// Create a copy of GetNotificationList
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetNotificationListImplCopyWith<_$GetNotificationListImpl> get copyWith =>
      __$$GetNotificationListImplCopyWithImpl<_$GetNotificationListImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetNotificationListImplToJson(
      this,
    );
  }
}

abstract class _GetNotificationList implements GetNotificationList {
  const factory _GetNotificationList(
      {final List<AppNotification>? notifications}) = _$GetNotificationListImpl;

  factory _GetNotificationList.fromJson(Map<String, dynamic> json) =
      _$GetNotificationListImpl.fromJson;

  @override
  List<AppNotification>? get notifications;

  /// Create a copy of GetNotificationList
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetNotificationListImplCopyWith<_$GetNotificationListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AppNotification _$AppNotificationFromJson(Map<String, dynamic> json) {
  return _AppNotification.fromJson(json);
}

/// @nodoc
mixin _$AppNotification {
  String? get id => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  String? get eventType => throw _privateConstructorUsedError;
  String? get eventId => throw _privateConstructorUsedError;
  String? get eventName => throw _privateConstructorUsedError;
  String? get timePeriod => throw _privateConstructorUsedError;
  String? get readStatus => throw _privateConstructorUsedError;

  /// Serializes this AppNotification to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppNotificationCopyWith<AppNotification> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppNotificationCopyWith<$Res> {
  factory $AppNotificationCopyWith(
          AppNotification value, $Res Function(AppNotification) then) =
      _$AppNotificationCopyWithImpl<$Res, AppNotification>;
  @useResult
  $Res call(
      {String? id,
      String? title,
      String? message,
      DateTime? createdAt,
      String? eventType,
      String? eventId,
      String? eventName,
      String? timePeriod,
      String? readStatus});
}

/// @nodoc
class _$AppNotificationCopyWithImpl<$Res, $Val extends AppNotification>
    implements $AppNotificationCopyWith<$Res> {
  _$AppNotificationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? message = freezed,
    Object? createdAt = freezed,
    Object? eventType = freezed,
    Object? eventId = freezed,
    Object? eventName = freezed,
    Object? timePeriod = freezed,
    Object? readStatus = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      eventType: freezed == eventType
          ? _value.eventType
          : eventType // ignore: cast_nullable_to_non_nullable
              as String?,
      eventId: freezed == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String?,
      eventName: freezed == eventName
          ? _value.eventName
          : eventName // ignore: cast_nullable_to_non_nullable
              as String?,
      timePeriod: freezed == timePeriod
          ? _value.timePeriod
          : timePeriod // ignore: cast_nullable_to_non_nullable
              as String?,
      readStatus: freezed == readStatus
          ? _value.readStatus
          : readStatus // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AppNotificationImplCopyWith<$Res>
    implements $AppNotificationCopyWith<$Res> {
  factory _$$AppNotificationImplCopyWith(_$AppNotificationImpl value,
          $Res Function(_$AppNotificationImpl) then) =
      __$$AppNotificationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? title,
      String? message,
      DateTime? createdAt,
      String? eventType,
      String? eventId,
      String? eventName,
      String? timePeriod,
      String? readStatus});
}

/// @nodoc
class __$$AppNotificationImplCopyWithImpl<$Res>
    extends _$AppNotificationCopyWithImpl<$Res, _$AppNotificationImpl>
    implements _$$AppNotificationImplCopyWith<$Res> {
  __$$AppNotificationImplCopyWithImpl(
      _$AppNotificationImpl _value, $Res Function(_$AppNotificationImpl) _then)
      : super(_value, _then);

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? message = freezed,
    Object? createdAt = freezed,
    Object? eventType = freezed,
    Object? eventId = freezed,
    Object? eventName = freezed,
    Object? timePeriod = freezed,
    Object? readStatus = freezed,
  }) {
    return _then(_$AppNotificationImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      eventType: freezed == eventType
          ? _value.eventType
          : eventType // ignore: cast_nullable_to_non_nullable
              as String?,
      eventId: freezed == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String?,
      eventName: freezed == eventName
          ? _value.eventName
          : eventName // ignore: cast_nullable_to_non_nullable
              as String?,
      timePeriod: freezed == timePeriod
          ? _value.timePeriod
          : timePeriod // ignore: cast_nullable_to_non_nullable
              as String?,
      readStatus: freezed == readStatus
          ? _value.readStatus
          : readStatus // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AppNotificationImpl implements _AppNotification {
  const _$AppNotificationImpl(
      {this.id,
      this.title,
      this.message,
      this.createdAt,
      this.eventType,
      this.eventId,
      this.eventName,
      this.timePeriod,
      this.readStatus});

  factory _$AppNotificationImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppNotificationImplFromJson(json);

  @override
  final String? id;
  @override
  final String? title;
  @override
  final String? message;
  @override
  final DateTime? createdAt;
  @override
  final String? eventType;
  @override
  final String? eventId;
  @override
  final String? eventName;
  @override
  final String? timePeriod;
  @override
  final String? readStatus;

  @override
  String toString() {
    return 'AppNotification(id: $id, title: $title, message: $message, createdAt: $createdAt, eventType: $eventType, eventId: $eventId, eventName: $eventName, timePeriod: $timePeriod, readStatus: $readStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppNotificationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.eventName, eventName) ||
                other.eventName == eventName) &&
            (identical(other.timePeriod, timePeriod) ||
                other.timePeriod == timePeriod) &&
            (identical(other.readStatus, readStatus) ||
                other.readStatus == readStatus));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, message, createdAt,
      eventType, eventId, eventName, timePeriod, readStatus);

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppNotificationImplCopyWith<_$AppNotificationImpl> get copyWith =>
      __$$AppNotificationImplCopyWithImpl<_$AppNotificationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppNotificationImplToJson(
      this,
    );
  }
}

abstract class _AppNotification implements AppNotification {
  const factory _AppNotification(
      {final String? id,
      final String? title,
      final String? message,
      final DateTime? createdAt,
      final String? eventType,
      final String? eventId,
      final String? eventName,
      final String? timePeriod,
      final String? readStatus}) = _$AppNotificationImpl;

  factory _AppNotification.fromJson(Map<String, dynamic> json) =
      _$AppNotificationImpl.fromJson;

  @override
  String? get id;
  @override
  String? get title;
  @override
  String? get message;
  @override
  DateTime? get createdAt;
  @override
  String? get eventType;
  @override
  String? get eventId;
  @override
  String? get eventName;
  @override
  String? get timePeriod;
  @override
  String? get readStatus;

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppNotificationImplCopyWith<_$AppNotificationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
