class Input$UpdateUserInterestsInput {
  factory Input$UpdateUserInterestsInput({
    required List<Input$InterestInput> interests,
  }) => Input$UpdateUserInterestsInput._({'interests': interests});

  Input$UpdateUserInterestsInput._(this._$data);

  factory Input$UpdateUserInterestsInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$interests = data['interests'];
    result$data['interests'] = (l$interests as List<dynamic>)
        .map((e) => Input$InterestInput.fromJson(e as Map<String, dynamic>))
        .toList();
    return Input$UpdateUserInterestsInput._(result$data);
  }

  Map<String, dynamic> _$data;

  List<Input$InterestInput> get interests =>
      _$data['interests'] as List<Input$InterestInput>;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$interests = interests;
    result$data['interests'] = l$interests.map((e) => e.toJson()).toList();
    return result$data;
  }

  CopyWith$Input$UpdateUserInterestsInput<Input$UpdateUserInterestsInput>
  get copyWith => CopyWith$Input$UpdateUserInterestsInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$UpdateUserInterestsInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$interests = interests;
    final lOther$interests = other.interests;
    if (l$interests.length != lOther$interests.length) {
      return false;
    }
    for (var i = 0; i < l$interests.length; i++) {
      final l$interests$entry = l$interests[i];
      final lOther$interests$entry = lOther$interests[i];
      if (l$interests$entry != lOther$interests$entry) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    final l$interests = interests;
    return Object.hashAll([Object.hashAll(l$interests.map((v) => v))]);
  }
}

abstract class CopyWith$Input$UpdateUserInterestsInput<TRes> {
  factory CopyWith$Input$UpdateUserInterestsInput(
    Input$UpdateUserInterestsInput instance,
    TRes Function(Input$UpdateUserInterestsInput) then,
  ) = _CopyWithImpl$Input$UpdateUserInterestsInput;

  factory CopyWith$Input$UpdateUserInterestsInput.stub(TRes res) =
      _CopyWithStubImpl$Input$UpdateUserInterestsInput;

  TRes call({List<Input$InterestInput>? interests});
  TRes interests(
    Iterable<Input$InterestInput> Function(
      Iterable<CopyWith$Input$InterestInput<Input$InterestInput>>,
    )
    fn,
  );
}

class _CopyWithImpl$Input$UpdateUserInterestsInput<TRes>
    implements CopyWith$Input$UpdateUserInterestsInput<TRes> {
  _CopyWithImpl$Input$UpdateUserInterestsInput(this._instance, this._then);

  final Input$UpdateUserInterestsInput _instance;

  final TRes Function(Input$UpdateUserInterestsInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? interests = _undefined}) => _then(
    Input$UpdateUserInterestsInput._({
      ..._instance._$data,
      if (interests != _undefined && interests != null)
        'interests': (interests as List<Input$InterestInput>),
    }),
  );

  TRes interests(
    Iterable<Input$InterestInput> Function(
      Iterable<CopyWith$Input$InterestInput<Input$InterestInput>>,
    )
    fn,
  ) => call(
    interests: fn(
      _instance.interests.map((e) => CopyWith$Input$InterestInput(e, (i) => i)),
    ).toList(),
  );
}

class _CopyWithStubImpl$Input$UpdateUserInterestsInput<TRes>
    implements CopyWith$Input$UpdateUserInterestsInput<TRes> {
  _CopyWithStubImpl$Input$UpdateUserInterestsInput(this._res);

  final TRes _res;

  call({List<Input$InterestInput>? interests}) => _res;

  interests(fn) => _res;
}

class Input$InterestInput {
  factory Input$InterestInput({required String cms_category_id}) =>
      Input$InterestInput._({'cms_category_id': cms_category_id});

  Input$InterestInput._(this._$data);

  factory Input$InterestInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$cms_category_id = data['cms_category_id'];
    result$data['cms_category_id'] = l$cms_category_id as String;
    return Input$InterestInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get cms_category_id => _$data['cms_category_id'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$cms_category_id = cms_category_id;
    result$data['cms_category_id'] = l$cms_category_id;
    return result$data;
  }

  CopyWith$Input$InterestInput<Input$InterestInput> get copyWith =>
      CopyWith$Input$InterestInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$InterestInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$cms_category_id = cms_category_id;
    final lOther$cms_category_id = other.cms_category_id;
    if (l$cms_category_id != lOther$cms_category_id) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$cms_category_id = cms_category_id;
    return Object.hashAll([l$cms_category_id]);
  }
}

abstract class CopyWith$Input$InterestInput<TRes> {
  factory CopyWith$Input$InterestInput(
    Input$InterestInput instance,
    TRes Function(Input$InterestInput) then,
  ) = _CopyWithImpl$Input$InterestInput;

  factory CopyWith$Input$InterestInput.stub(TRes res) =
      _CopyWithStubImpl$Input$InterestInput;

  TRes call({String? cms_category_id});
}

class _CopyWithImpl$Input$InterestInput<TRes>
    implements CopyWith$Input$InterestInput<TRes> {
  _CopyWithImpl$Input$InterestInput(this._instance, this._then);

  final Input$InterestInput _instance;

  final TRes Function(Input$InterestInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? cms_category_id = _undefined}) => _then(
    Input$InterestInput._({
      ..._instance._$data,
      if (cms_category_id != _undefined && cms_category_id != null)
        'cms_category_id': (cms_category_id as String),
    }),
  );
}

class _CopyWithStubImpl$Input$InterestInput<TRes>
    implements CopyWith$Input$InterestInput<TRes> {
  _CopyWithStubImpl$Input$InterestInput(this._res);

  final TRes _res;

  call({String? cms_category_id}) => _res;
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
