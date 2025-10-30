class Input$CreditPurchaseInput {
  factory Input$CreditPurchaseInput({
    required String creditPlanId,
    required String paymentMethodId,
  }) => Input$CreditPurchaseInput._({
    'creditPlanId': creditPlanId,
    'paymentMethodId': paymentMethodId,
  });

  Input$CreditPurchaseInput._(this._$data);

  factory Input$CreditPurchaseInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$creditPlanId = data['creditPlanId'];
    result$data['creditPlanId'] = l$creditPlanId as String;
    final l$paymentMethodId = data['paymentMethodId'];
    result$data['paymentMethodId'] = l$paymentMethodId as String;
    return Input$CreditPurchaseInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get creditPlanId => _$data['creditPlanId'] as String;

  String get paymentMethodId => _$data['paymentMethodId'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$creditPlanId = creditPlanId;
    result$data['creditPlanId'] = l$creditPlanId;
    final l$paymentMethodId = paymentMethodId;
    result$data['paymentMethodId'] = l$paymentMethodId;
    return result$data;
  }

  CopyWith$Input$CreditPurchaseInput<Input$CreditPurchaseInput> get copyWith =>
      CopyWith$Input$CreditPurchaseInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$CreditPurchaseInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$creditPlanId = creditPlanId;
    final lOther$creditPlanId = other.creditPlanId;
    if (l$creditPlanId != lOther$creditPlanId) {
      return false;
    }
    final l$paymentMethodId = paymentMethodId;
    final lOther$paymentMethodId = other.paymentMethodId;
    if (l$paymentMethodId != lOther$paymentMethodId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$creditPlanId = creditPlanId;
    final l$paymentMethodId = paymentMethodId;
    return Object.hashAll([l$creditPlanId, l$paymentMethodId]);
  }
}

abstract class CopyWith$Input$CreditPurchaseInput<TRes> {
  factory CopyWith$Input$CreditPurchaseInput(
    Input$CreditPurchaseInput instance,
    TRes Function(Input$CreditPurchaseInput) then,
  ) = _CopyWithImpl$Input$CreditPurchaseInput;

  factory CopyWith$Input$CreditPurchaseInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CreditPurchaseInput;

  TRes call({String? creditPlanId, String? paymentMethodId});
}

class _CopyWithImpl$Input$CreditPurchaseInput<TRes>
    implements CopyWith$Input$CreditPurchaseInput<TRes> {
  _CopyWithImpl$Input$CreditPurchaseInput(this._instance, this._then);

  final Input$CreditPurchaseInput _instance;

  final TRes Function(Input$CreditPurchaseInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? creditPlanId = _undefined,
    Object? paymentMethodId = _undefined,
  }) => _then(
    Input$CreditPurchaseInput._({
      ..._instance._$data,
      if (creditPlanId != _undefined && creditPlanId != null)
        'creditPlanId': (creditPlanId as String),
      if (paymentMethodId != _undefined && paymentMethodId != null)
        'paymentMethodId': (paymentMethodId as String),
    }),
  );
}

class _CopyWithStubImpl$Input$CreditPurchaseInput<TRes>
    implements CopyWith$Input$CreditPurchaseInput<TRes> {
  _CopyWithStubImpl$Input$CreditPurchaseInput(this._res);

  final TRes _res;

  call({String? creditPlanId, String? paymentMethodId}) => _res;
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
