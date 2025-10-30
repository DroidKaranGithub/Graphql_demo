class Input$BillingDetailsInput {
  factory Input$BillingDetailsInput({
    String? billingAddressLine1,
    String? billingAddressLine2,
    String? billingAddressCity,
    String? billingAddressPostalCode,
    String? billingAddressCountry,
    String? billingAddressState,
    String? billingEmail,
    String? billingName,
  }) => Input$BillingDetailsInput._({
    if (billingAddressLine1 != null)
      'billingAddressLine1': billingAddressLine1,
    if (billingAddressLine2 != null)
      'billingAddressLine2': billingAddressLine2,
    if (billingAddressCity != null) 'billingAddressCity': billingAddressCity,
    if (billingAddressPostalCode != null)
      'billingAddressPostalCode': billingAddressPostalCode,
    if (billingAddressCountry != null)
      'billingAddressCountry': billingAddressCountry,
    if (billingAddressState != null)
      'billingAddressState': billingAddressState,
    if (billingEmail != null) 'billingEmail': billingEmail,
    if (billingName != null) 'billingName': billingName,
  });

  Input$BillingDetailsInput._(this._$data);

  factory Input$BillingDetailsInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('billingAddressLine1')) {
      final l$billingAddressLine1 = data['billingAddressLine1'];
      result$data['billingAddressLine1'] = l$billingAddressLine1 as String?;
    }
    if (data.containsKey('billingAddressLine2')) {
      final l$billingAddressLine2 = data['billingAddressLine2'];
      result$data['billingAddressLine2'] = l$billingAddressLine2 as String?;
    }
    if (data.containsKey('billingAddressCity')) {
      final l$billingAddressCity = data['billingAddressCity'];
      result$data['billingAddressCity'] = l$billingAddressCity as String?;
    }
    if (data.containsKey('billingAddressPostalCode')) {
      final l$billingAddressPostalCode = data['billingAddressPostalCode'];
      result$data['billingAddressPostalCode'] =
          l$billingAddressPostalCode as String?;
    }
    if (data.containsKey('billingAddressCountry')) {
      final l$billingAddressCountry = data['billingAddressCountry'];
      result$data['billingAddressCountry'] =
          l$billingAddressCountry as String?;
    }
    if (data.containsKey('billingAddressState')) {
      final l$billingAddressState = data['billingAddressState'];
      result$data['billingAddressState'] = l$billingAddressState as String?;
    }
    if (data.containsKey('billingEmail')) {
      final l$billingEmail = data['billingEmail'];
      result$data['billingEmail'] = l$billingEmail as String?;
    }
    if (data.containsKey('billingName')) {
      final l$billingName = data['billingName'];
      result$data['billingName'] = l$billingName as String?;
    }
    return Input$BillingDetailsInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get billingAddressLine1 => _$data['billingAddressLine1'] as String?;

  String? get billingAddressLine2 => _$data['billingAddressLine2'] as String?;

  String? get billingAddressCity => _$data['billingAddressCity'] as String?;

  String? get billingAddressPostalCode =>
      _$data['billingAddressPostalCode'] as String?;

  String? get billingAddressCountry =>
      _$data['billingAddressCountry'] as String?;

  String? get billingAddressState => _$data['billingAddressState'] as String?;

  String? get billingEmail => _$data['billingEmail'] as String?;

  String? get billingName => _$data['billingName'] as String?;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('billingAddressLine1')) {
      final l$billingAddressLine1 = billingAddressLine1;
      result$data['billingAddressLine1'] = l$billingAddressLine1;
    }
    if (_$data.containsKey('billingAddressLine2')) {
      final l$billingAddressLine2 = billingAddressLine2;
      result$data['billingAddressLine2'] = l$billingAddressLine2;
    }
    if (_$data.containsKey('billingAddressCity')) {
      final l$billingAddressCity = billingAddressCity;
      result$data['billingAddressCity'] = l$billingAddressCity;
    }
    if (_$data.containsKey('billingAddressPostalCode')) {
      final l$billingAddressPostalCode = billingAddressPostalCode;
      result$data['billingAddressPostalCode'] = l$billingAddressPostalCode;
    }
    if (_$data.containsKey('billingAddressCountry')) {
      final l$billingAddressCountry = billingAddressCountry;
      result$data['billingAddressCountry'] = l$billingAddressCountry;
    }
    if (_$data.containsKey('billingAddressState')) {
      final l$billingAddressState = billingAddressState;
      result$data['billingAddressState'] = l$billingAddressState;
    }
    if (_$data.containsKey('billingEmail')) {
      final l$billingEmail = billingEmail;
      result$data['billingEmail'] = l$billingEmail;
    }
    if (_$data.containsKey('billingName')) {
      final l$billingName = billingName;
      result$data['billingName'] = l$billingName;
    }
    return result$data;
  }

  CopyWith$Input$BillingDetailsInput<Input$BillingDetailsInput> get copyWith =>
      CopyWith$Input$BillingDetailsInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$BillingDetailsInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$billingAddressLine1 = billingAddressLine1;
    final lOther$billingAddressLine1 = other.billingAddressLine1;
    if (_$data.containsKey('billingAddressLine1') !=
        other._$data.containsKey('billingAddressLine1')) {
      return false;
    }
    if (l$billingAddressLine1 != lOther$billingAddressLine1) {
      return false;
    }
    final l$billingAddressLine2 = billingAddressLine2;
    final lOther$billingAddressLine2 = other.billingAddressLine2;
    if (_$data.containsKey('billingAddressLine2') !=
        other._$data.containsKey('billingAddressLine2')) {
      return false;
    }
    if (l$billingAddressLine2 != lOther$billingAddressLine2) {
      return false;
    }
    final l$billingAddressCity = billingAddressCity;
    final lOther$billingAddressCity = other.billingAddressCity;
    if (_$data.containsKey('billingAddressCity') !=
        other._$data.containsKey('billingAddressCity')) {
      return false;
    }
    if (l$billingAddressCity != lOther$billingAddressCity) {
      return false;
    }
    final l$billingAddressPostalCode = billingAddressPostalCode;
    final lOther$billingAddressPostalCode = other.billingAddressPostalCode;
    if (_$data.containsKey('billingAddressPostalCode') !=
        other._$data.containsKey('billingAddressPostalCode')) {
      return false;
    }
    if (l$billingAddressPostalCode != lOther$billingAddressPostalCode) {
      return false;
    }
    final l$billingAddressCountry = billingAddressCountry;
    final lOther$billingAddressCountry = other.billingAddressCountry;
    if (_$data.containsKey('billingAddressCountry') !=
        other._$data.containsKey('billingAddressCountry')) {
      return false;
    }
    if (l$billingAddressCountry != lOther$billingAddressCountry) {
      return false;
    }
    final l$billingAddressState = billingAddressState;
    final lOther$billingAddressState = other.billingAddressState;
    if (_$data.containsKey('billingAddressState') !=
        other._$data.containsKey('billingAddressState')) {
      return false;
    }
    if (l$billingAddressState != lOther$billingAddressState) {
      return false;
    }
    final l$billingEmail = billingEmail;
    final lOther$billingEmail = other.billingEmail;
    if (_$data.containsKey('billingEmail') !=
        other._$data.containsKey('billingEmail')) {
      return false;
    }
    if (l$billingEmail != lOther$billingEmail) {
      return false;
    }
    final l$billingName = billingName;
    final lOther$billingName = other.billingName;
    if (_$data.containsKey('billingName') !=
        other._$data.containsKey('billingName')) {
      return false;
    }
    if (l$billingName != lOther$billingName) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$billingAddressLine1 = billingAddressLine1;
    final l$billingAddressLine2 = billingAddressLine2;
    final l$billingAddressCity = billingAddressCity;
    final l$billingAddressPostalCode = billingAddressPostalCode;
    final l$billingAddressCountry = billingAddressCountry;
    final l$billingAddressState = billingAddressState;
    final l$billingEmail = billingEmail;
    final l$billingName = billingName;
    return Object.hashAll([
      if (_$data.containsKey('billingAddressLine1')) l$billingAddressLine1 else const {},
      if (_$data.containsKey('billingAddressLine2')) l$billingAddressLine2 else const {},
      if (_$data.containsKey('billingAddressCity')) l$billingAddressCity else const {},
      if (_$data.containsKey('billingAddressPostalCode')) l$billingAddressPostalCode else const {},
      if (_$data.containsKey('billingAddressCountry')) l$billingAddressCountry else const {},
      if (_$data.containsKey('billingAddressState')) l$billingAddressState else const {},
      if (_$data.containsKey('billingEmail')) l$billingEmail else const {},
      if (_$data.containsKey('billingName')) l$billingName else const {},
    ]);
  }
}

abstract class CopyWith$Input$BillingDetailsInput<TRes> {
  factory CopyWith$Input$BillingDetailsInput(
    Input$BillingDetailsInput instance,
    TRes Function(Input$BillingDetailsInput) then,
  ) = _CopyWithImpl$Input$BillingDetailsInput;

  factory CopyWith$Input$BillingDetailsInput.stub(TRes res) =
      _CopyWithStubImpl$Input$BillingDetailsInput;

  TRes call({
    String? billingAddressLine1,
    String? billingAddressLine2,
    String? billingAddressCity,
    String? billingAddressPostalCode,
    String? billingAddressCountry,
    String? billingAddressState,
    String? billingEmail,
    String? billingName,
  });
}

class _CopyWithImpl$Input$BillingDetailsInput<TRes>
    implements CopyWith$Input$BillingDetailsInput<TRes> {
  _CopyWithImpl$Input$BillingDetailsInput(this._instance, this._then);

  final Input$BillingDetailsInput _instance;

  final TRes Function(Input$BillingDetailsInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? billingAddressLine1 = _undefined,
    Object? billingAddressLine2 = _undefined,
    Object? billingAddressCity = _undefined,
    Object? billingAddressPostalCode = _undefined,
    Object? billingAddressCountry = _undefined,
    Object? billingAddressState = _undefined,
    Object? billingEmail = _undefined,
    Object? billingName = _undefined,
  }) => _then(
    Input$BillingDetailsInput._({
      ..._instance._$data,
      if (billingAddressLine1 != _undefined)
        'billingAddressLine1': (billingAddressLine1 as String?),
      if (billingAddressLine2 != _undefined)
        'billingAddressLine2': (billingAddressLine2 as String?),
      if (billingAddressCity != _undefined)
        'billingAddressCity': (billingAddressCity as String?),
      if (billingAddressPostalCode != _undefined)
        'billingAddressPostalCode': (billingAddressPostalCode as String?),
      if (billingAddressCountry != _undefined)
        'billingAddressCountry': (billingAddressCountry as String?),
      if (billingAddressState != _undefined)
        'billingAddressState': (billingAddressState as String?),
      if (billingEmail != _undefined) 'billingEmail': (billingEmail as String?),
      if (billingName != _undefined) 'billingName': (billingName as String?),
    }),
  );
}

class _CopyWithStubImpl$Input$BillingDetailsInput<TRes>
    implements CopyWith$Input$BillingDetailsInput<TRes> {
  _CopyWithStubImpl$Input$BillingDetailsInput(this._res);

  final TRes _res;

  call({
    String? billingAddressLine1,
    String? billingAddressLine2,
    String? billingAddressCity,
    String? billingAddressPostalCode,
    String? billingAddressCountry,
    String? billingAddressState,
    String? billingEmail,
    String? billingName,
  }) => _res;
}

class Input$UpdateInfluencerProfileInput {
  factory Input$UpdateInfluencerProfileInput({
    String? displayName,
    String? firstName,
    String? lastName,
    String? bio,
  }) => Input$UpdateInfluencerProfileInput._({
    if (displayName != null) 'displayName': displayName,
    if (firstName != null) 'firstName': firstName,
    if (lastName != null) 'lastName': lastName,
    if (bio != null) 'bio': bio,
  });

  Input$UpdateInfluencerProfileInput._(this._$data);

  factory Input$UpdateInfluencerProfileInput.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('displayName')) {
      final l$displayName = data['displayName'];
      result$data['displayName'] = l$displayName as String?;
    }
    if (data.containsKey('firstName')) {
      final l$firstName = data['firstName'];
      result$data['firstName'] = l$firstName as String?;
    }
    if (data.containsKey('lastName')) {
      final l$lastName = data['lastName'];
      result$data['lastName'] = l$lastName as String?;
    }
    if (data.containsKey('bio')) {
      final l$bio = data['bio'];
      result$data['bio'] = l$bio as String?;
    }
    return Input$UpdateInfluencerProfileInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get displayName => _$data['displayName'] as String?;

  String? get firstName => _$data['firstName'] as String?;

  String? get lastName => _$data['lastName'] as String?;

  String? get bio => _$data['bio'] as String?;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('displayName')) {
      final l$displayName = displayName;
      result$data['displayName'] = l$displayName;
    }
    if (_$data.containsKey('firstName')) {
      final l$firstName = firstName;
      result$data['firstName'] = l$firstName;
    }
    if (_$data.containsKey('lastName')) {
      final l$lastName = lastName;
      result$data['lastName'] = l$lastName;
    }
    if (_$data.containsKey('bio')) {
      final l$bio = bio;
      result$data['bio'] = l$bio;
    }
    return result$data;
  }

  CopyWith$Input$UpdateInfluencerProfileInput<
    Input$UpdateInfluencerProfileInput
  >
  get copyWith => CopyWith$Input$UpdateInfluencerProfileInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$UpdateInfluencerProfileInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$displayName = displayName;
    final lOther$displayName = other.displayName;
    if (_$data.containsKey('displayName') !=
        other._$data.containsKey('displayName')) {
      return false;
    }
    if (l$displayName != lOther$displayName) {
      return false;
    }
    final l$firstName = firstName;
    final lOther$firstName = other.firstName;
    if (_$data.containsKey('firstName') !=
        other._$data.containsKey('firstName')) {
      return false;
    }
    if (l$firstName != lOther$firstName) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (_$data.containsKey('lastName') !=
        other._$data.containsKey('lastName')) {
      return false;
    }
    if (l$lastName != lOther$lastName) {
      return false;
    }
    final l$bio = bio;
    final lOther$bio = other.bio;
    if (_$data.containsKey('bio') != other._$data.containsKey('bio')) {
      return false;
    }
    if (l$bio != lOther$bio) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$displayName = displayName;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$bio = bio;
    return Object.hashAll([
      if (_$data.containsKey('displayName')) l$displayName else const {},
      if (_$data.containsKey('firstName')) l$firstName else const {},
      if (_$data.containsKey('lastName')) l$lastName else const {},
      if (_$data.containsKey('bio')) l$bio else const {},
    ]);
  }
}

abstract class CopyWith$Input$UpdateInfluencerProfileInput<TRes> {
  factory CopyWith$Input$UpdateInfluencerProfileInput(
    Input$UpdateInfluencerProfileInput instance,
    TRes Function(Input$UpdateInfluencerProfileInput) then,
  ) = _CopyWithImpl$Input$UpdateInfluencerProfileInput;

  factory CopyWith$Input$UpdateInfluencerProfileInput.stub(TRes res) =
      _CopyWithStubImpl$Input$UpdateInfluencerProfileInput;

  TRes call({
    String? displayName,
    String? firstName,
    String? lastName,
    String? bio,
  });
}

class _CopyWithImpl$Input$UpdateInfluencerProfileInput<TRes>
    implements CopyWith$Input$UpdateInfluencerProfileInput<TRes> {
  _CopyWithImpl$Input$UpdateInfluencerProfileInput(this._instance, this._then);

  final Input$UpdateInfluencerProfileInput _instance;

  final TRes Function(Input$UpdateInfluencerProfileInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? displayName = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? bio = _undefined,
  }) => _then(
    Input$UpdateInfluencerProfileInput._({
      ..._instance._$data,
      if (displayName != _undefined) 'displayName': (displayName as String?),
      if (firstName != _undefined) 'firstName': (firstName as String?),
      if (lastName != _undefined) 'lastName': (lastName as String?),
      if (bio != _undefined) 'bio': (bio as String?),
    }),
  );
}

class _CopyWithStubImpl$Input$UpdateInfluencerProfileInput<TRes>
    implements CopyWith$Input$UpdateInfluencerProfileInput<TRes> {
  _CopyWithStubImpl$Input$UpdateInfluencerProfileInput(this._res);

  final TRes _res;

  call({
    String? displayName,
    String? firstName,
    String? lastName,
    String? bio,
  }) => _res;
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
