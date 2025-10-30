class Input$GetMySubscriptionsInput {
  factory Input$GetMySubscriptionsInput({
    bool? includeCancelled,
    int? limit,
    int? page,
  }) => Input$GetMySubscriptionsInput._({
    if (includeCancelled != null) 'includeCancelled': includeCancelled,
    if (limit != null) 'limit': limit,
    if (page != null) 'page': page,
  });

  Input$GetMySubscriptionsInput._(this._$data);

  factory Input$GetMySubscriptionsInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('includeCancelled')) {
      final l$includeCancelled = data['includeCancelled'];
      result$data['includeCancelled'] = l$includeCancelled as bool?;
    }
    if (data.containsKey('limit')) {
      final l$limit = data['limit'];
      result$data['limit'] = l$limit as int?;
    }
    if (data.containsKey('page')) {
      final l$page = data['page'];
      result$data['page'] = l$page as int?;
    }
    return Input$GetMySubscriptionsInput._(result$data);
  }

  Map<String, dynamic> _$data;

  bool? get includeCancelled => _$data['includeCancelled'] as bool?;

  int? get limit => _$data['limit'] as int?;

  int? get page => _$data['page'] as int?;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('includeCancelled')) {
      final l$includeCancelled = includeCancelled;
      result$data['includeCancelled'] = l$includeCancelled;
    }
    if (_$data.containsKey('limit')) {
      final l$limit = limit;
      result$data['limit'] = l$limit;
    }
    if (_$data.containsKey('page')) {
      final l$page = page;
      result$data['page'] = l$page;
    }
    return result$data;
  }

  CopyWith$Input$GetMySubscriptionsInput<Input$GetMySubscriptionsInput>
  get copyWith => CopyWith$Input$GetMySubscriptionsInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$GetMySubscriptionsInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$includeCancelled = includeCancelled;
    final lOther$includeCancelled = other.includeCancelled;
    if (_$data.containsKey('includeCancelled') !=
        other._$data.containsKey('includeCancelled')) {
      return false;
    }
    if (l$includeCancelled != lOther$includeCancelled) {
      return false;
    }
    final l$limit = limit;
    final lOther$limit = other.limit;
    if (_$data.containsKey('limit') != other._$data.containsKey('limit')) {
      return false;
    }
    if (l$limit != lOther$limit) {
      return false;
    }
    final l$page = page;
    final lOther$page = other.page;
    if (_$data.containsKey('page') != other._$data.containsKey('page')) {
      return false;
    }
    if (l$page != lOther$page) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$includeCancelled = includeCancelled;
    final l$limit = limit;
    final l$page = page;
    return Object.hashAll([
      if (_$data.containsKey('includeCancelled')) l$includeCancelled else const {},
      if (_$data.containsKey('limit')) l$limit else const {},
      if (_$data.containsKey('page')) l$page else const {},
    ]);
  }
}

abstract class CopyWith$Input$GetMySubscriptionsInput<TRes> {
  factory CopyWith$Input$GetMySubscriptionsInput(
    Input$GetMySubscriptionsInput instance,
    TRes Function(Input$GetMySubscriptionsInput) then,
  ) = _CopyWithImpl$Input$GetMySubscriptionsInput;

  factory CopyWith$Input$GetMySubscriptionsInput.stub(TRes res) =
      _CopyWithStubImpl$Input$GetMySubscriptionsInput;

  TRes call({bool? includeCancelled, int? limit, int? page});
}

class _CopyWithImpl$Input$GetMySubscriptionsInput<TRes>
    implements CopyWith$Input$GetMySubscriptionsInput<TRes> {
  _CopyWithImpl$Input$GetMySubscriptionsInput(this._instance, this._then);

  final Input$GetMySubscriptionsInput _instance;

  final TRes Function(Input$GetMySubscriptionsInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? includeCancelled = _undefined,
    Object? limit = _undefined,
    Object? page = _undefined,
  }) => _then(
    Input$GetMySubscriptionsInput._({
      ..._instance._$data,
      if (includeCancelled != _undefined)
        'includeCancelled': (includeCancelled as bool?),
      if (limit != _undefined) 'limit': (limit as int?),
      if (page != _undefined) 'page': (page as int?),
    }),
  );
}

class _CopyWithStubImpl$Input$GetMySubscriptionsInput<TRes>
    implements CopyWith$Input$GetMySubscriptionsInput<TRes> {
  _CopyWithStubImpl$Input$GetMySubscriptionsInput(this._res);

  final TRes _res;

  call({bool? includeCancelled, int? limit, int? page}) => _res;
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
