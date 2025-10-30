class Input$RegisterUserInput {
  factory Input$RegisterUserInput({
    required String firstName,
    required String lastName,
    required Enum$UserType userType,
    Input$FanProfileInput? fanProfile,
    List<String>? categoryIds,
  }) => Input$RegisterUserInput._({
    'firstName': firstName,
    'lastName': lastName,
    'userType': userType,
    if (fanProfile != null) 'fanProfile': fanProfile,
    if (categoryIds != null) 'categoryIds': categoryIds,
  });

  Input$RegisterUserInput._(this._$data);

  factory Input$RegisterUserInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$firstName = data['firstName'];
    result$data['firstName'] = l$firstName as String;
    final l$lastName = data['lastName'];
    result$data['lastName'] = l$lastName as String;
    final l$userType = data['userType'];
    result$data['userType'] = fromJson$Enum$UserType(l$userType as String);
    if (data.containsKey('fanProfile')) {
      final l$fanProfile = data['fanProfile'];
      result$data['fanProfile'] = l$fanProfile == null
          ? null
          : Input$FanProfileInput.fromJson(
              l$fanProfile as Map<String, dynamic>,
            );
    }
    if (data.containsKey('categoryIds')) {
      final l$categoryIds = data['categoryIds'];
      result$data['categoryIds'] = (l$categoryIds as List<dynamic>?)
          ?.map((e) => e as String)
          .toList();
    }
    return Input$RegisterUserInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get firstName => _$data['firstName'] as String;

  String get lastName => _$data['lastName'] as String;

  Enum$UserType get userType => _$data['userType'] as Enum$UserType;

  Input$FanProfileInput? get fanProfile =>
      _$data['fanProfile'] as Input$FanProfileInput?;

  List<String>? get categoryIds => _$data['categoryIds'] as List<String>?;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$firstName = firstName;
    result$data['firstName'] = l$firstName;
    final l$lastName = lastName;
    result$data['lastName'] = l$lastName;
    final l$userType = userType;
    result$data['userType'] = toJson$Enum$UserType(l$userType);
    if (_$data.containsKey('fanProfile')) {
      final l$fanProfile = fanProfile;
      result$data['fanProfile'] = l$fanProfile?.toJson();
    }
    if (_$data.containsKey('categoryIds')) {
      final l$categoryIds = categoryIds;
      result$data['categoryIds'] = l$categoryIds?.map((e) => e).toList();
    }
    return result$data;
  }

  CopyWith$Input$RegisterUserInput<Input$RegisterUserInput> get copyWith =>
      CopyWith$Input$RegisterUserInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$RegisterUserInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$firstName = firstName;
    final lOther$firstName = other.firstName;
    if (l$firstName != lOther$firstName) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (l$lastName != lOther$lastName) {
      return false;
    }
    final l$userType = userType;
    final lOther$userType = other.userType;
    if (l$userType != lOther$userType) {
      return false;
    }
    final l$fanProfile = fanProfile;
    final lOther$fanProfile = other.fanProfile;
    if (_$data.containsKey('fanProfile') !=
        other._$data.containsKey('fanProfile')) {
      return false;
    }
    if (l$fanProfile != lOther$fanProfile) {
      return false;
    }
    final l$categoryIds = categoryIds;
    final lOther$categoryIds = other.categoryIds;
    if (_$data.containsKey('categoryIds') !=
        other._$data.containsKey('categoryIds')) {
      return false;
    }
    if (l$categoryIds != null && lOther$categoryIds != null) {
      if (l$categoryIds.length != lOther$categoryIds.length) {
        return false;
      }
      for (var i = 0; i < l$categoryIds.length; i++) {
        final l$categoryIds$entry = l$categoryIds[i];
        final lOther$categoryIds$entry = lOther$categoryIds[i];
        if (l$categoryIds$entry != lOther$categoryIds$entry) {
          return false;
        }
      }
    } else if (l$categoryIds != lOther$categoryIds) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$userType = userType;
    final l$fanProfile = fanProfile;
    final l$categoryIds = categoryIds;
    return Object.hashAll([
      l$firstName,
      l$lastName,
      l$userType,
      if (_$data.containsKey('fanProfile')) l$fanProfile else const {},
      if (_$data.containsKey('categoryIds')) l$categoryIds == null
                ? null
                : Object.hashAll(l$categoryIds.map((v) => v)) else const {},
    ]);
  }
}

abstract class CopyWith$Input$RegisterUserInput<TRes> {
  factory CopyWith$Input$RegisterUserInput(
    Input$RegisterUserInput instance,
    TRes Function(Input$RegisterUserInput) then,
  ) = _CopyWithImpl$Input$RegisterUserInput;

  factory CopyWith$Input$RegisterUserInput.stub(TRes res) =
      _CopyWithStubImpl$Input$RegisterUserInput;

  TRes call({
    String? firstName,
    String? lastName,
    Enum$UserType? userType,
    Input$FanProfileInput? fanProfile,
    List<String>? categoryIds,
  });
  CopyWith$Input$FanProfileInput<TRes> get fanProfile;
}

class _CopyWithImpl$Input$RegisterUserInput<TRes>
    implements CopyWith$Input$RegisterUserInput<TRes> {
  _CopyWithImpl$Input$RegisterUserInput(this._instance, this._then);

  final Input$RegisterUserInput _instance;

  final TRes Function(Input$RegisterUserInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? userType = _undefined,
    Object? fanProfile = _undefined,
    Object? categoryIds = _undefined,
  }) => _then(
    Input$RegisterUserInput._({
      ..._instance._$data,
      if (firstName != _undefined && firstName != null)
        'firstName': (firstName as String),
      if (lastName != _undefined && lastName != null)
        'lastName': (lastName as String),
      if (userType != _undefined && userType != null)
        'userType': (userType as Enum$UserType),
      if (fanProfile != _undefined)
        'fanProfile': (fanProfile as Input$FanProfileInput?),
      if (categoryIds != _undefined)
        'categoryIds': (categoryIds as List<String>?),
    }),
  );

  CopyWith$Input$FanProfileInput<TRes> get fanProfile {
    final local$fanProfile = _instance.fanProfile;
    return local$fanProfile == null
        ? CopyWith$Input$FanProfileInput.stub(_then(_instance))
        : CopyWith$Input$FanProfileInput(
            local$fanProfile,
            (e) => call(fanProfile: e),
          );
  }
}

class _CopyWithStubImpl$Input$RegisterUserInput<TRes>
    implements CopyWith$Input$RegisterUserInput<TRes> {
  _CopyWithStubImpl$Input$RegisterUserInput(this._res);

  final TRes _res;

  call({
    String? firstName,
    String? lastName,
    Enum$UserType? userType,
    Input$FanProfileInput? fanProfile,
    List<String>? categoryIds,
  }) => _res;

  CopyWith$Input$FanProfileInput<TRes> get fanProfile =>
      CopyWith$Input$FanProfileInput.stub(_res);
}

class Input$FanProfileInput {
  factory Input$FanProfileInput({required String name}) =>
      Input$FanProfileInput._({'name': name});

  Input$FanProfileInput._(this._$data);

  factory Input$FanProfileInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$name = data['name'];
    result$data['name'] = l$name as String;
    return Input$FanProfileInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get name => _$data['name'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$name = name;
    result$data['name'] = l$name;
    return result$data;
  }

  CopyWith$Input$FanProfileInput<Input$FanProfileInput> get copyWith =>
      CopyWith$Input$FanProfileInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$FanProfileInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$name = name;
    return Object.hashAll([l$name]);
  }
}

abstract class CopyWith$Input$FanProfileInput<TRes> {
  factory CopyWith$Input$FanProfileInput(
    Input$FanProfileInput instance,
    TRes Function(Input$FanProfileInput) then,
  ) = _CopyWithImpl$Input$FanProfileInput;

  factory CopyWith$Input$FanProfileInput.stub(TRes res) =
      _CopyWithStubImpl$Input$FanProfileInput;

  TRes call({String? name});
}

class _CopyWithImpl$Input$FanProfileInput<TRes>
    implements CopyWith$Input$FanProfileInput<TRes> {
  _CopyWithImpl$Input$FanProfileInput(this._instance, this._then);

  final Input$FanProfileInput _instance;

  final TRes Function(Input$FanProfileInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? name = _undefined}) => _then(
    Input$FanProfileInput._({
      ..._instance._$data,
      if (name != _undefined && name != null) 'name': (name as String),
    }),
  );
}

class _CopyWithStubImpl$Input$FanProfileInput<TRes>
    implements CopyWith$Input$FanProfileInput<TRes> {
  _CopyWithStubImpl$Input$FanProfileInput(this._res);

  final TRes _res;

  call({String? name}) => _res;
}

enum Enum$DeviceType {
  MOBILE,
  WEB,
  $unknown;

  factory Enum$DeviceType.fromJson(String value) =>
      fromJson$Enum$DeviceType(value);

  String toJson() => toJson$Enum$DeviceType(this);
}

String toJson$Enum$DeviceType(Enum$DeviceType e) {
  switch (e) {
    case Enum$DeviceType.MOBILE:
      return 'MOBILE';
    case Enum$DeviceType.WEB:
      return 'WEB';
    case Enum$DeviceType.$unknown:
      return r'$unknown';
  }
}

Enum$DeviceType fromJson$Enum$DeviceType(String value) {
  switch (value) {
    case 'MOBILE':
      return Enum$DeviceType.MOBILE;
    case 'WEB':
      return Enum$DeviceType.WEB;
    default:
      return Enum$DeviceType.$unknown;
  }
}

enum Enum$UserType {
  FAN,
  INFLUENCER,
  AGENCY,
  ADMIN,
  DEVELOPER,
  fan,
  influencer,
  agency,
  developer,
  $unknown;

  factory Enum$UserType.fromJson(String value) => fromJson$Enum$UserType(value);

  String toJson() => toJson$Enum$UserType(this);
}

String toJson$Enum$UserType(Enum$UserType e) {
  switch (e) {
    case Enum$UserType.FAN:
      return 'FAN';
    case Enum$UserType.INFLUENCER:
      return 'INFLUENCER';
    case Enum$UserType.AGENCY:
      return 'AGENCY';
    case Enum$UserType.ADMIN:
      return 'ADMIN';
    case Enum$UserType.DEVELOPER:
      return 'DEVELOPER';
    case Enum$UserType.fan:
      return 'fan';
    case Enum$UserType.influencer:
      return 'influencer';
    case Enum$UserType.agency:
      return 'agency';
    case Enum$UserType.developer:
      return 'developer';
    case Enum$UserType.$unknown:
      return r'$unknown';
  }
}

Enum$UserType fromJson$Enum$UserType(String value) {
  switch (value) {
    case 'FAN':
      return Enum$UserType.FAN;
    case 'INFLUENCER':
      return Enum$UserType.INFLUENCER;
    case 'AGENCY':
      return Enum$UserType.AGENCY;
    case 'ADMIN':
      return Enum$UserType.ADMIN;
    case 'DEVELOPER':
      return Enum$UserType.DEVELOPER;
    case 'fan':
      return Enum$UserType.fan;
    case 'influencer':
      return Enum$UserType.influencer;
    case 'agency':
      return Enum$UserType.agency;
    case 'developer':
      return Enum$UserType.developer;
    default:
      return Enum$UserType.$unknown;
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
