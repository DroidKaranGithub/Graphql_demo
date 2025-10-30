class Input$UpdateChatExperienceInput {
  factory Input$UpdateChatExperienceInput({
    required Enum$ChatExperience chatExperience,
  }) => Input$UpdateChatExperienceInput._({'chatExperience': chatExperience});

  Input$UpdateChatExperienceInput._(this._$data);

  factory Input$UpdateChatExperienceInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$chatExperience = data['chatExperience'];
    result$data['chatExperience'] = fromJson$Enum$ChatExperience(
      l$chatExperience as String,
    );
    return Input$UpdateChatExperienceInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Enum$ChatExperience get chatExperience =>
      _$data['chatExperience'] as Enum$ChatExperience;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$chatExperience = chatExperience;
    result$data['chatExperience'] = toJson$Enum$ChatExperience(
      l$chatExperience,
    );
    return result$data;
  }

  CopyWith$Input$UpdateChatExperienceInput<Input$UpdateChatExperienceInput>
  get copyWith => CopyWith$Input$UpdateChatExperienceInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$UpdateChatExperienceInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$chatExperience = chatExperience;
    final lOther$chatExperience = other.chatExperience;
    if (l$chatExperience != lOther$chatExperience) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$chatExperience = chatExperience;
    return Object.hashAll([l$chatExperience]);
  }
}

abstract class CopyWith$Input$UpdateChatExperienceInput<TRes> {
  factory CopyWith$Input$UpdateChatExperienceInput(
    Input$UpdateChatExperienceInput instance,
    TRes Function(Input$UpdateChatExperienceInput) then,
  ) = _CopyWithImpl$Input$UpdateChatExperienceInput;

  factory CopyWith$Input$UpdateChatExperienceInput.stub(TRes res) =
      _CopyWithStubImpl$Input$UpdateChatExperienceInput;

  TRes call({Enum$ChatExperience? chatExperience});
}

class _CopyWithImpl$Input$UpdateChatExperienceInput<TRes>
    implements CopyWith$Input$UpdateChatExperienceInput<TRes> {
  _CopyWithImpl$Input$UpdateChatExperienceInput(this._instance, this._then);

  final Input$UpdateChatExperienceInput _instance;

  final TRes Function(Input$UpdateChatExperienceInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? chatExperience = _undefined}) => _then(
    Input$UpdateChatExperienceInput._({
      ..._instance._$data,
      if (chatExperience != _undefined && chatExperience != null)
        'chatExperience': (chatExperience as Enum$ChatExperience),
    }),
  );
}

class _CopyWithStubImpl$Input$UpdateChatExperienceInput<TRes>
    implements CopyWith$Input$UpdateChatExperienceInput<TRes> {
  _CopyWithStubImpl$Input$UpdateChatExperienceInput(this._res);

  final TRes _res;

  call({Enum$ChatExperience? chatExperience}) => _res;
}

enum Enum$ChatExperience {
  TEXT,
  AUDIO,
  VIDEO,
  MIX,
  $unknown;

  factory Enum$ChatExperience.fromJson(String value) =>
      fromJson$Enum$ChatExperience(value);

  String toJson() => toJson$Enum$ChatExperience(this);
}

String toJson$Enum$ChatExperience(Enum$ChatExperience e) {
  switch (e) {
    case Enum$ChatExperience.TEXT:
      return 'TEXT';
    case Enum$ChatExperience.AUDIO:
      return 'AUDIO';
    case Enum$ChatExperience.VIDEO:
      return 'VIDEO';
    case Enum$ChatExperience.MIX:
      return 'MIX';
    case Enum$ChatExperience.$unknown:
      return r'$unknown';
  }
}

Enum$ChatExperience fromJson$Enum$ChatExperience(String value) {
  switch (value) {
    case 'TEXT':
      return Enum$ChatExperience.TEXT;
    case 'AUDIO':
      return Enum$ChatExperience.AUDIO;
    case 'VIDEO':
      return Enum$ChatExperience.VIDEO;
    case 'MIX':
      return Enum$ChatExperience.MIX;
    default:
      return Enum$ChatExperience.$unknown;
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
