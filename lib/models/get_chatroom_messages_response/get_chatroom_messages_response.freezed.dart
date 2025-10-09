// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_chatroom_messages_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetChatroomMessagesResponse _$GetChatroomMessagesResponseFromJson(
    Map<String, dynamic> json) {
  return _GetChatroomMessagesResponse.fromJson(json);
}

/// @nodoc
mixin _$GetChatroomMessagesResponse {
  ChatroomMessagesData? get data => throw _privateConstructorUsedError;

  /// Serializes this GetChatroomMessagesResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetChatroomMessagesResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetChatroomMessagesResponseCopyWith<GetChatroomMessagesResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetChatroomMessagesResponseCopyWith<$Res> {
  factory $GetChatroomMessagesResponseCopyWith(
          GetChatroomMessagesResponse value,
          $Res Function(GetChatroomMessagesResponse) then) =
      _$GetChatroomMessagesResponseCopyWithImpl<$Res,
          GetChatroomMessagesResponse>;
  @useResult
  $Res call({ChatroomMessagesData? data});

  $ChatroomMessagesDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$GetChatroomMessagesResponseCopyWithImpl<$Res,
        $Val extends GetChatroomMessagesResponse>
    implements $GetChatroomMessagesResponseCopyWith<$Res> {
  _$GetChatroomMessagesResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetChatroomMessagesResponse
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
              as ChatroomMessagesData?,
    ) as $Val);
  }

  /// Create a copy of GetChatroomMessagesResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChatroomMessagesDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $ChatroomMessagesDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetChatroomMessagesResponseImplCopyWith<$Res>
    implements $GetChatroomMessagesResponseCopyWith<$Res> {
  factory _$$GetChatroomMessagesResponseImplCopyWith(
          _$GetChatroomMessagesResponseImpl value,
          $Res Function(_$GetChatroomMessagesResponseImpl) then) =
      __$$GetChatroomMessagesResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ChatroomMessagesData? data});

  @override
  $ChatroomMessagesDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$GetChatroomMessagesResponseImplCopyWithImpl<$Res>
    extends _$GetChatroomMessagesResponseCopyWithImpl<$Res,
        _$GetChatroomMessagesResponseImpl>
    implements _$$GetChatroomMessagesResponseImplCopyWith<$Res> {
  __$$GetChatroomMessagesResponseImplCopyWithImpl(
      _$GetChatroomMessagesResponseImpl _value,
      $Res Function(_$GetChatroomMessagesResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetChatroomMessagesResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = freezed,
  }) {
    return _then(_$GetChatroomMessagesResponseImpl(
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as ChatroomMessagesData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetChatroomMessagesResponseImpl
    implements _GetChatroomMessagesResponse {
  const _$GetChatroomMessagesResponseImpl({this.data});

  factory _$GetChatroomMessagesResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetChatroomMessagesResponseImplFromJson(json);

  @override
  final ChatroomMessagesData? data;

  @override
  String toString() {
    return 'GetChatroomMessagesResponse(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetChatroomMessagesResponseImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  /// Create a copy of GetChatroomMessagesResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetChatroomMessagesResponseImplCopyWith<_$GetChatroomMessagesResponseImpl>
      get copyWith => __$$GetChatroomMessagesResponseImplCopyWithImpl<
          _$GetChatroomMessagesResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetChatroomMessagesResponseImplToJson(
      this,
    );
  }
}

abstract class _GetChatroomMessagesResponse
    implements GetChatroomMessagesResponse {
  const factory _GetChatroomMessagesResponse(
      {final ChatroomMessagesData? data}) = _$GetChatroomMessagesResponseImpl;

  factory _GetChatroomMessagesResponse.fromJson(Map<String, dynamic> json) =
      _$GetChatroomMessagesResponseImpl.fromJson;

  @override
  ChatroomMessagesData? get data;

  /// Create a copy of GetChatroomMessagesResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetChatroomMessagesResponseImplCopyWith<_$GetChatroomMessagesResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ChatroomMessagesData _$ChatroomMessagesDataFromJson(Map<String, dynamic> json) {
  return _ChatroomMessagesData.fromJson(json);
}

/// @nodoc
mixin _$ChatroomMessagesData {
  List<ChatMessage>? get getChatroomMessages =>
      throw _privateConstructorUsedError;

  /// Serializes this ChatroomMessagesData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChatroomMessagesData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChatroomMessagesDataCopyWith<ChatroomMessagesData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatroomMessagesDataCopyWith<$Res> {
  factory $ChatroomMessagesDataCopyWith(ChatroomMessagesData value,
          $Res Function(ChatroomMessagesData) then) =
      _$ChatroomMessagesDataCopyWithImpl<$Res, ChatroomMessagesData>;
  @useResult
  $Res call({List<ChatMessage>? getChatroomMessages});
}

/// @nodoc
class _$ChatroomMessagesDataCopyWithImpl<$Res,
        $Val extends ChatroomMessagesData>
    implements $ChatroomMessagesDataCopyWith<$Res> {
  _$ChatroomMessagesDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChatroomMessagesData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getChatroomMessages = freezed,
  }) {
    return _then(_value.copyWith(
      getChatroomMessages: freezed == getChatroomMessages
          ? _value.getChatroomMessages
          : getChatroomMessages // ignore: cast_nullable_to_non_nullable
              as List<ChatMessage>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChatroomMessagesDataImplCopyWith<$Res>
    implements $ChatroomMessagesDataCopyWith<$Res> {
  factory _$$ChatroomMessagesDataImplCopyWith(_$ChatroomMessagesDataImpl value,
          $Res Function(_$ChatroomMessagesDataImpl) then) =
      __$$ChatroomMessagesDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ChatMessage>? getChatroomMessages});
}

/// @nodoc
class __$$ChatroomMessagesDataImplCopyWithImpl<$Res>
    extends _$ChatroomMessagesDataCopyWithImpl<$Res, _$ChatroomMessagesDataImpl>
    implements _$$ChatroomMessagesDataImplCopyWith<$Res> {
  __$$ChatroomMessagesDataImplCopyWithImpl(_$ChatroomMessagesDataImpl _value,
      $Res Function(_$ChatroomMessagesDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChatroomMessagesData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getChatroomMessages = freezed,
  }) {
    return _then(_$ChatroomMessagesDataImpl(
      getChatroomMessages: freezed == getChatroomMessages
          ? _value._getChatroomMessages
          : getChatroomMessages // ignore: cast_nullable_to_non_nullable
              as List<ChatMessage>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatroomMessagesDataImpl implements _ChatroomMessagesData {
  const _$ChatroomMessagesDataImpl(
      {final List<ChatMessage>? getChatroomMessages})
      : _getChatroomMessages = getChatroomMessages;

  factory _$ChatroomMessagesDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatroomMessagesDataImplFromJson(json);

  final List<ChatMessage>? _getChatroomMessages;
  @override
  List<ChatMessage>? get getChatroomMessages {
    final value = _getChatroomMessages;
    if (value == null) return null;
    if (_getChatroomMessages is EqualUnmodifiableListView)
      return _getChatroomMessages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ChatroomMessagesData(getChatroomMessages: $getChatroomMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatroomMessagesDataImpl &&
            const DeepCollectionEquality()
                .equals(other._getChatroomMessages, _getChatroomMessages));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_getChatroomMessages));

  /// Create a copy of ChatroomMessagesData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatroomMessagesDataImplCopyWith<_$ChatroomMessagesDataImpl>
      get copyWith =>
          __$$ChatroomMessagesDataImplCopyWithImpl<_$ChatroomMessagesDataImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatroomMessagesDataImplToJson(
      this,
    );
  }
}

abstract class _ChatroomMessagesData implements ChatroomMessagesData {
  const factory _ChatroomMessagesData(
          {final List<ChatMessage>? getChatroomMessages}) =
      _$ChatroomMessagesDataImpl;

  factory _ChatroomMessagesData.fromJson(Map<String, dynamic> json) =
      _$ChatroomMessagesDataImpl.fromJson;

  @override
  List<ChatMessage>? get getChatroomMessages;

  /// Create a copy of ChatroomMessagesData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChatroomMessagesDataImplCopyWith<_$ChatroomMessagesDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ChatMessage _$ChatMessageFromJson(Map<String, dynamic> json) {
  return _ChatMessage.fromJson(json);
}

/// @nodoc
mixin _$ChatMessage {
  String? get audio => throw _privateConstructorUsedError;
  String? get chatroomId => throw _privateConstructorUsedError;
  String? get contentType => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  String? get kind => throw _privateConstructorUsedError;
  String? get messageId => throw _privateConstructorUsedError;
  String? get relatedMessageId => throw _privateConstructorUsedError;
  String? get text => throw _privateConstructorUsedError;
  String? get video => throw _privateConstructorUsedError;

  /// Serializes this ChatMessage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChatMessageCopyWith<ChatMessage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatMessageCopyWith<$Res> {
  factory $ChatMessageCopyWith(
          ChatMessage value, $Res Function(ChatMessage) then) =
      _$ChatMessageCopyWithImpl<$Res, ChatMessage>;
  @useResult
  $Res call(
      {String? audio,
      String? chatroomId,
      String? contentType,
      DateTime? createdAt,
      String? kind,
      String? messageId,
      String? relatedMessageId,
      String? text,
      String? video});
}

/// @nodoc
class _$ChatMessageCopyWithImpl<$Res, $Val extends ChatMessage>
    implements $ChatMessageCopyWith<$Res> {
  _$ChatMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? audio = freezed,
    Object? chatroomId = freezed,
    Object? contentType = freezed,
    Object? createdAt = freezed,
    Object? kind = freezed,
    Object? messageId = freezed,
    Object? relatedMessageId = freezed,
    Object? text = freezed,
    Object? video = freezed,
  }) {
    return _then(_value.copyWith(
      audio: freezed == audio
          ? _value.audio
          : audio // ignore: cast_nullable_to_non_nullable
              as String?,
      chatroomId: freezed == chatroomId
          ? _value.chatroomId
          : chatroomId // ignore: cast_nullable_to_non_nullable
              as String?,
      contentType: freezed == contentType
          ? _value.contentType
          : contentType // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      kind: freezed == kind
          ? _value.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as String?,
      messageId: freezed == messageId
          ? _value.messageId
          : messageId // ignore: cast_nullable_to_non_nullable
              as String?,
      relatedMessageId: freezed == relatedMessageId
          ? _value.relatedMessageId
          : relatedMessageId // ignore: cast_nullable_to_non_nullable
              as String?,
      text: freezed == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String?,
      video: freezed == video
          ? _value.video
          : video // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChatMessageImplCopyWith<$Res>
    implements $ChatMessageCopyWith<$Res> {
  factory _$$ChatMessageImplCopyWith(
          _$ChatMessageImpl value, $Res Function(_$ChatMessageImpl) then) =
      __$$ChatMessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? audio,
      String? chatroomId,
      String? contentType,
      DateTime? createdAt,
      String? kind,
      String? messageId,
      String? relatedMessageId,
      String? text,
      String? video});
}

/// @nodoc
class __$$ChatMessageImplCopyWithImpl<$Res>
    extends _$ChatMessageCopyWithImpl<$Res, _$ChatMessageImpl>
    implements _$$ChatMessageImplCopyWith<$Res> {
  __$$ChatMessageImplCopyWithImpl(
      _$ChatMessageImpl _value, $Res Function(_$ChatMessageImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? audio = freezed,
    Object? chatroomId = freezed,
    Object? contentType = freezed,
    Object? createdAt = freezed,
    Object? kind = freezed,
    Object? messageId = freezed,
    Object? relatedMessageId = freezed,
    Object? text = freezed,
    Object? video = freezed,
  }) {
    return _then(_$ChatMessageImpl(
      audio: freezed == audio
          ? _value.audio
          : audio // ignore: cast_nullable_to_non_nullable
              as String?,
      chatroomId: freezed == chatroomId
          ? _value.chatroomId
          : chatroomId // ignore: cast_nullable_to_non_nullable
              as String?,
      contentType: freezed == contentType
          ? _value.contentType
          : contentType // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      kind: freezed == kind
          ? _value.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as String?,
      messageId: freezed == messageId
          ? _value.messageId
          : messageId // ignore: cast_nullable_to_non_nullable
              as String?,
      relatedMessageId: freezed == relatedMessageId
          ? _value.relatedMessageId
          : relatedMessageId // ignore: cast_nullable_to_non_nullable
              as String?,
      text: freezed == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String?,
      video: freezed == video
          ? _value.video
          : video // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatMessageImpl implements _ChatMessage {
  const _$ChatMessageImpl(
      {this.audio,
      this.chatroomId,
      this.contentType,
      this.createdAt,
      this.kind,
      this.messageId,
      this.relatedMessageId,
      this.text,
      this.video});

  factory _$ChatMessageImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatMessageImplFromJson(json);

  @override
  final String? audio;
  @override
  final String? chatroomId;
  @override
  final String? contentType;
  @override
  final DateTime? createdAt;
  @override
  final String? kind;
  @override
  final String? messageId;
  @override
  final String? relatedMessageId;
  @override
  final String? text;
  @override
  final String? video;

  @override
  String toString() {
    return 'ChatMessage(audio: $audio, chatroomId: $chatroomId, contentType: $contentType, createdAt: $createdAt, kind: $kind, messageId: $messageId, relatedMessageId: $relatedMessageId, text: $text, video: $video)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatMessageImpl &&
            (identical(other.audio, audio) || other.audio == audio) &&
            (identical(other.chatroomId, chatroomId) ||
                other.chatroomId == chatroomId) &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.messageId, messageId) ||
                other.messageId == messageId) &&
            (identical(other.relatedMessageId, relatedMessageId) ||
                other.relatedMessageId == relatedMessageId) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.video, video) || other.video == video));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, audio, chatroomId, contentType,
      createdAt, kind, messageId, relatedMessageId, text, video);

  /// Create a copy of ChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatMessageImplCopyWith<_$ChatMessageImpl> get copyWith =>
      __$$ChatMessageImplCopyWithImpl<_$ChatMessageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatMessageImplToJson(
      this,
    );
  }
}

abstract class _ChatMessage implements ChatMessage {
  const factory _ChatMessage(
      {final String? audio,
      final String? chatroomId,
      final String? contentType,
      final DateTime? createdAt,
      final String? kind,
      final String? messageId,
      final String? relatedMessageId,
      final String? text,
      final String? video}) = _$ChatMessageImpl;

  factory _ChatMessage.fromJson(Map<String, dynamic> json) =
      _$ChatMessageImpl.fromJson;

  @override
  String? get audio;
  @override
  String? get chatroomId;
  @override
  String? get contentType;
  @override
  DateTime? get createdAt;
  @override
  String? get kind;
  @override
  String? get messageId;
  @override
  String? get relatedMessageId;
  @override
  String? get text;
  @override
  String? get video;

  /// Create a copy of ChatMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChatMessageImplCopyWith<_$ChatMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
