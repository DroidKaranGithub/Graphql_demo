class Input$SendChatMessageRequestDto {
  factory Input$SendChatMessageRequestDto({
    required String chatroomId,
    required String message,
    required Enum$ResponseType responseType,
  }) => Input$SendChatMessageRequestDto._({
    'chatroomId': chatroomId,
    'message': message,
    'responseType': responseType,
  });

  Input$SendChatMessageRequestDto._(this._$data);

  factory Input$SendChatMessageRequestDto.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$chatroomId = data['chatroomId'];
    result$data['chatroomId'] = l$chatroomId as String;
    final l$message = data['message'];
    result$data['message'] = l$message as String;
    final l$responseType = data['responseType'];
    result$data['responseType'] = fromJson$Enum$ResponseType(
      l$responseType as String,
    );
    return Input$SendChatMessageRequestDto._(result$data);
  }

  Map<String, dynamic> _$data;

  String get chatroomId => _$data['chatroomId'] as String;

  String get message => _$data['message'] as String;

  Enum$ResponseType get responseType =>
      _$data['responseType'] as Enum$ResponseType;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$chatroomId = chatroomId;
    result$data['chatroomId'] = l$chatroomId;
    final l$message = message;
    result$data['message'] = l$message;
    final l$responseType = responseType;
    result$data['responseType'] = toJson$Enum$ResponseType(l$responseType);
    return result$data;
  }

  CopyWith$Input$SendChatMessageRequestDto<Input$SendChatMessageRequestDto>
  get copyWith => CopyWith$Input$SendChatMessageRequestDto(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$SendChatMessageRequestDto ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$chatroomId = chatroomId;
    final lOther$chatroomId = other.chatroomId;
    if (l$chatroomId != lOther$chatroomId) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$responseType = responseType;
    final lOther$responseType = other.responseType;
    if (l$responseType != lOther$responseType) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$chatroomId = chatroomId;
    final l$message = message;
    final l$responseType = responseType;
    return Object.hashAll([l$chatroomId, l$message, l$responseType]);
  }
}

abstract class CopyWith$Input$SendChatMessageRequestDto<TRes> {
  factory CopyWith$Input$SendChatMessageRequestDto(
    Input$SendChatMessageRequestDto instance,
    TRes Function(Input$SendChatMessageRequestDto) then,
  ) = _CopyWithImpl$Input$SendChatMessageRequestDto;

  factory CopyWith$Input$SendChatMessageRequestDto.stub(TRes res) =
      _CopyWithStubImpl$Input$SendChatMessageRequestDto;

  TRes call({
    String? chatroomId,
    String? message,
    Enum$ResponseType? responseType,
  });
}

class _CopyWithImpl$Input$SendChatMessageRequestDto<TRes>
    implements CopyWith$Input$SendChatMessageRequestDto<TRes> {
  _CopyWithImpl$Input$SendChatMessageRequestDto(this._instance, this._then);

  final Input$SendChatMessageRequestDto _instance;

  final TRes Function(Input$SendChatMessageRequestDto) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? chatroomId = _undefined,
    Object? message = _undefined,
    Object? responseType = _undefined,
  }) => _then(
    Input$SendChatMessageRequestDto._({
      ..._instance._$data,
      if (chatroomId != _undefined && chatroomId != null)
        'chatroomId': (chatroomId as String),
      if (message != _undefined && message != null)
        'message': (message as String),
      if (responseType != _undefined && responseType != null)
        'responseType': (responseType as Enum$ResponseType),
    }),
  );
}

class _CopyWithStubImpl$Input$SendChatMessageRequestDto<TRes>
    implements CopyWith$Input$SendChatMessageRequestDto<TRes> {
  _CopyWithStubImpl$Input$SendChatMessageRequestDto(this._res);

  final TRes _res;

  call({
    String? chatroomId,
    String? message,
    Enum$ResponseType? responseType,
  }) => _res;
}

enum Enum$ResponseType {
  AUDIO,
  TEXT,
  VIDEO,
  $unknown;

  factory Enum$ResponseType.fromJson(String value) =>
      fromJson$Enum$ResponseType(value);

  String toJson() => toJson$Enum$ResponseType(this);
}

String toJson$Enum$ResponseType(Enum$ResponseType e) {
  switch (e) {
    case Enum$ResponseType.AUDIO:
      return 'AUDIO';
    case Enum$ResponseType.TEXT:
      return 'TEXT';
    case Enum$ResponseType.VIDEO:
      return 'VIDEO';
    case Enum$ResponseType.$unknown:
      return r'$unknown';
  }
}

Enum$ResponseType fromJson$Enum$ResponseType(String value) {
  switch (value) {
    case 'AUDIO':
      return Enum$ResponseType.AUDIO;
    case 'TEXT':
      return Enum$ResponseType.TEXT;
    case 'VIDEO':
      return Enum$ResponseType.VIDEO;
    default:
      return Enum$ResponseType.$unknown;
  }
}

enum Enum$ContentType {
  AUDIO,
  TEXT,
  VIDEO,
  $unknown;

  factory Enum$ContentType.fromJson(String value) =>
      fromJson$Enum$ContentType(value);

  String toJson() => toJson$Enum$ContentType(this);
}

String toJson$Enum$ContentType(Enum$ContentType e) {
  switch (e) {
    case Enum$ContentType.AUDIO:
      return 'AUDIO';
    case Enum$ContentType.TEXT:
      return 'TEXT';
    case Enum$ContentType.VIDEO:
      return 'VIDEO';
    case Enum$ContentType.$unknown:
      return r'$unknown';
  }
}

Enum$ContentType fromJson$Enum$ContentType(String value) {
  switch (value) {
    case 'AUDIO':
      return Enum$ContentType.AUDIO;
    case 'TEXT':
      return Enum$ContentType.TEXT;
    case 'VIDEO':
      return Enum$ContentType.VIDEO;
    default:
      return Enum$ContentType.$unknown;
  }
}

enum Enum$ChatroomMessageKind {
  AGENT,
  PROGRESS,
  SYSTEM,
  USER,
  $unknown;

  factory Enum$ChatroomMessageKind.fromJson(String value) =>
      fromJson$Enum$ChatroomMessageKind(value);

  String toJson() => toJson$Enum$ChatroomMessageKind(this);
}

String toJson$Enum$ChatroomMessageKind(Enum$ChatroomMessageKind e) {
  switch (e) {
    case Enum$ChatroomMessageKind.AGENT:
      return 'AGENT';
    case Enum$ChatroomMessageKind.PROGRESS:
      return 'PROGRESS';
    case Enum$ChatroomMessageKind.SYSTEM:
      return 'SYSTEM';
    case Enum$ChatroomMessageKind.USER:
      return 'USER';
    case Enum$ChatroomMessageKind.$unknown:
      return r'$unknown';
  }
}

Enum$ChatroomMessageKind fromJson$Enum$ChatroomMessageKind(String value) {
  switch (value) {
    case 'AGENT':
      return Enum$ChatroomMessageKind.AGENT;
    case 'PROGRESS':
      return Enum$ChatroomMessageKind.PROGRESS;
    case 'SYSTEM':
      return Enum$ChatroomMessageKind.SYSTEM;
    case 'USER':
      return Enum$ChatroomMessageKind.USER;
    default:
      return Enum$ChatroomMessageKind.$unknown;
  }
}

enum Enum$__TypeKind {
  SCALAR,
  OBJECT,
  INTERFACE,
  UNION,
  ENUM,
  INPUT_OBJECT,
  LIST,
  NON_NULL,
  $unknown;

  factory Enum$__TypeKind.fromJson(String value) =>
      fromJson$Enum$__TypeKind(value);

  String toJson() => toJson$Enum$__TypeKind(this);
}

String toJson$Enum$__TypeKind(Enum$__TypeKind e) {
  switch (e) {
    case Enum$__TypeKind.SCALAR:
      return 'SCALAR';
    case Enum$__TypeKind.OBJECT:
      return 'OBJECT';
    case Enum$__TypeKind.INTERFACE:
      return 'INTERFACE';
    case Enum$__TypeKind.UNION:
      return 'UNION';
    case Enum$__TypeKind.ENUM:
      return 'ENUM';
    case Enum$__TypeKind.INPUT_OBJECT:
      return 'INPUT_OBJECT';
    case Enum$__TypeKind.LIST:
      return 'LIST';
    case Enum$__TypeKind.NON_NULL:
      return 'NON_NULL';
    case Enum$__TypeKind.$unknown:
      return r'$unknown';
  }
}

Enum$__TypeKind fromJson$Enum$__TypeKind(String value) {
  switch (value) {
    case 'SCALAR':
      return Enum$__TypeKind.SCALAR;
    case 'OBJECT':
      return Enum$__TypeKind.OBJECT;
    case 'INTERFACE':
      return Enum$__TypeKind.INTERFACE;
    case 'UNION':
      return Enum$__TypeKind.UNION;
    case 'ENUM':
      return Enum$__TypeKind.ENUM;
    case 'INPUT_OBJECT':
      return Enum$__TypeKind.INPUT_OBJECT;
    case 'LIST':
      return Enum$__TypeKind.LIST;
    case 'NON_NULL':
      return Enum$__TypeKind.NON_NULL;
    default:
      return Enum$__TypeKind.$unknown;
  }
}

enum Enum$__DirectiveLocation {
  QUERY,
  MUTATION,
  SUBSCRIPTION,
  FIELD,
  FRAGMENT_DEFINITION,
  FRAGMENT_SPREAD,
  INLINE_FRAGMENT,
  VARIABLE_DEFINITION,
  SCHEMA,
  SCALAR,
  OBJECT,
  FIELD_DEFINITION,
  ARGUMENT_DEFINITION,
  INTERFACE,
  UNION,
  ENUM,
  ENUM_VALUE,
  INPUT_OBJECT,
  INPUT_FIELD_DEFINITION,
  $unknown;

  factory Enum$__DirectiveLocation.fromJson(String value) =>
      fromJson$Enum$__DirectiveLocation(value);

  String toJson() => toJson$Enum$__DirectiveLocation(this);
}

String toJson$Enum$__DirectiveLocation(Enum$__DirectiveLocation e) {
  switch (e) {
    case Enum$__DirectiveLocation.QUERY:
      return 'QUERY';
    case Enum$__DirectiveLocation.MUTATION:
      return 'MUTATION';
    case Enum$__DirectiveLocation.SUBSCRIPTION:
      return 'SUBSCRIPTION';
    case Enum$__DirectiveLocation.FIELD:
      return 'FIELD';
    case Enum$__DirectiveLocation.FRAGMENT_DEFINITION:
      return 'FRAGMENT_DEFINITION';
    case Enum$__DirectiveLocation.FRAGMENT_SPREAD:
      return 'FRAGMENT_SPREAD';
    case Enum$__DirectiveLocation.INLINE_FRAGMENT:
      return 'INLINE_FRAGMENT';
    case Enum$__DirectiveLocation.VARIABLE_DEFINITION:
      return 'VARIABLE_DEFINITION';
    case Enum$__DirectiveLocation.SCHEMA:
      return 'SCHEMA';
    case Enum$__DirectiveLocation.SCALAR:
      return 'SCALAR';
    case Enum$__DirectiveLocation.OBJECT:
      return 'OBJECT';
    case Enum$__DirectiveLocation.FIELD_DEFINITION:
      return 'FIELD_DEFINITION';
    case Enum$__DirectiveLocation.ARGUMENT_DEFINITION:
      return 'ARGUMENT_DEFINITION';
    case Enum$__DirectiveLocation.INTERFACE:
      return 'INTERFACE';
    case Enum$__DirectiveLocation.UNION:
      return 'UNION';
    case Enum$__DirectiveLocation.ENUM:
      return 'ENUM';
    case Enum$__DirectiveLocation.ENUM_VALUE:
      return 'ENUM_VALUE';
    case Enum$__DirectiveLocation.INPUT_OBJECT:
      return 'INPUT_OBJECT';
    case Enum$__DirectiveLocation.INPUT_FIELD_DEFINITION:
      return 'INPUT_FIELD_DEFINITION';
    case Enum$__DirectiveLocation.$unknown:
      return r'$unknown';
  }
}

Enum$__DirectiveLocation fromJson$Enum$__DirectiveLocation(String value) {
  switch (value) {
    case 'QUERY':
      return Enum$__DirectiveLocation.QUERY;
    case 'MUTATION':
      return Enum$__DirectiveLocation.MUTATION;
    case 'SUBSCRIPTION':
      return Enum$__DirectiveLocation.SUBSCRIPTION;
    case 'FIELD':
      return Enum$__DirectiveLocation.FIELD;
    case 'FRAGMENT_DEFINITION':
      return Enum$__DirectiveLocation.FRAGMENT_DEFINITION;
    case 'FRAGMENT_SPREAD':
      return Enum$__DirectiveLocation.FRAGMENT_SPREAD;
    case 'INLINE_FRAGMENT':
      return Enum$__DirectiveLocation.INLINE_FRAGMENT;
    case 'VARIABLE_DEFINITION':
      return Enum$__DirectiveLocation.VARIABLE_DEFINITION;
    case 'SCHEMA':
      return Enum$__DirectiveLocation.SCHEMA;
    case 'SCALAR':
      return Enum$__DirectiveLocation.SCALAR;
    case 'OBJECT':
      return Enum$__DirectiveLocation.OBJECT;
    case 'FIELD_DEFINITION':
      return Enum$__DirectiveLocation.FIELD_DEFINITION;
    case 'ARGUMENT_DEFINITION':
      return Enum$__DirectiveLocation.ARGUMENT_DEFINITION;
    case 'INTERFACE':
      return Enum$__DirectiveLocation.INTERFACE;
    case 'UNION':
      return Enum$__DirectiveLocation.UNION;
    case 'ENUM':
      return Enum$__DirectiveLocation.ENUM;
    case 'ENUM_VALUE':
      return Enum$__DirectiveLocation.ENUM_VALUE;
    case 'INPUT_OBJECT':
      return Enum$__DirectiveLocation.INPUT_OBJECT;
    case 'INPUT_FIELD_DEFINITION':
      return Enum$__DirectiveLocation.INPUT_FIELD_DEFINITION;
    default:
      return Enum$__DirectiveLocation.$unknown;
  }
}

const possibleTypesMap = <String, Set<String>>{};
