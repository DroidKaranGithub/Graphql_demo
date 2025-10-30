class Input$StepThreeInput {
  factory Input$StepThreeInput({required List<String> answers}) =>
      Input$StepThreeInput._({'answers': answers});

  Input$StepThreeInput._(this._$data);

  factory Input$StepThreeInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$answers = data['answers'];
    result$data['answers'] = (l$answers as List<dynamic>)
        .map((e) => e as String)
        .toList();
    return Input$StepThreeInput._(result$data);
  }

  Map<String, dynamic> _$data;

  List<String> get answers => _$data['answers'] as List<String>;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$answers = answers;
    result$data['answers'] = l$answers.map((e) => e).toList();
    return result$data;
  }

  CopyWith$Input$StepThreeInput<Input$StepThreeInput> get copyWith =>
      CopyWith$Input$StepThreeInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$StepThreeInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$answers = answers;
    final lOther$answers = other.answers;
    if (l$answers.length != lOther$answers.length) {
      return false;
    }
    for (var i = 0; i < l$answers.length; i++) {
      final l$answers$entry = l$answers[i];
      final lOther$answers$entry = lOther$answers[i];
      if (l$answers$entry != lOther$answers$entry) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    final l$answers = answers;
    return Object.hashAll([Object.hashAll(l$answers.map((v) => v))]);
  }
}

abstract class CopyWith$Input$StepThreeInput<TRes> {
  factory CopyWith$Input$StepThreeInput(
    Input$StepThreeInput instance,
    TRes Function(Input$StepThreeInput) then,
  ) = _CopyWithImpl$Input$StepThreeInput;

  factory CopyWith$Input$StepThreeInput.stub(TRes res) =
      _CopyWithStubImpl$Input$StepThreeInput;

  TRes call({List<String>? answers});
}

class _CopyWithImpl$Input$StepThreeInput<TRes>
    implements CopyWith$Input$StepThreeInput<TRes> {
  _CopyWithImpl$Input$StepThreeInput(this._instance, this._then);

  final Input$StepThreeInput _instance;

  final TRes Function(Input$StepThreeInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? answers = _undefined}) => _then(
    Input$StepThreeInput._({
      ..._instance._$data,
      if (answers != _undefined && answers != null)
        'answers': (answers as List<String>),
    }),
  );
}

class _CopyWithStubImpl$Input$StepThreeInput<TRes>
    implements CopyWith$Input$StepThreeInput<TRes> {
  _CopyWithStubImpl$Input$StepThreeInput(this._res);

  final TRes _res;

  call({List<String>? answers}) => _res;
}

class Input$UpdateInfluencerInput {
  factory Input$UpdateInfluencerInput({String? displayName, String? bio}) =>
      Input$UpdateInfluencerInput._({
        if (displayName != null) 'displayName': displayName,
        if (bio != null) 'bio': bio,
      });

  Input$UpdateInfluencerInput._(this._$data);

  factory Input$UpdateInfluencerInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('displayName')) {
      final l$displayName = data['displayName'];
      result$data['displayName'] = l$displayName as String?;
    }
    if (data.containsKey('bio')) {
      final l$bio = data['bio'];
      result$data['bio'] = l$bio as String?;
    }
    return Input$UpdateInfluencerInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get displayName => _$data['displayName'] as String?;

  String? get bio => _$data['bio'] as String?;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('displayName')) {
      final l$displayName = displayName;
      result$data['displayName'] = l$displayName;
    }
    if (_$data.containsKey('bio')) {
      final l$bio = bio;
      result$data['bio'] = l$bio;
    }
    return result$data;
  }

  CopyWith$Input$UpdateInfluencerInput<Input$UpdateInfluencerInput>
  get copyWith => CopyWith$Input$UpdateInfluencerInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$UpdateInfluencerInput ||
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
    final l$bio = bio;
    return Object.hashAll([
      if (_$data.containsKey('displayName')) l$displayName else const {},
      if (_$data.containsKey('bio')) l$bio else const {},
    ]);
  }
}

abstract class CopyWith$Input$UpdateInfluencerInput<TRes> {
  factory CopyWith$Input$UpdateInfluencerInput(
    Input$UpdateInfluencerInput instance,
    TRes Function(Input$UpdateInfluencerInput) then,
  ) = _CopyWithImpl$Input$UpdateInfluencerInput;

  factory CopyWith$Input$UpdateInfluencerInput.stub(TRes res) =
      _CopyWithStubImpl$Input$UpdateInfluencerInput;

  TRes call({String? displayName, String? bio});
}

class _CopyWithImpl$Input$UpdateInfluencerInput<TRes>
    implements CopyWith$Input$UpdateInfluencerInput<TRes> {
  _CopyWithImpl$Input$UpdateInfluencerInput(this._instance, this._then);

  final Input$UpdateInfluencerInput _instance;

  final TRes Function(Input$UpdateInfluencerInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? displayName = _undefined, Object? bio = _undefined}) =>
      _then(
        Input$UpdateInfluencerInput._({
          ..._instance._$data,
          if (displayName != _undefined)
            'displayName': (displayName as String?),
          if (bio != _undefined) 'bio': (bio as String?),
        }),
      );
}

class _CopyWithStubImpl$Input$UpdateInfluencerInput<TRes>
    implements CopyWith$Input$UpdateInfluencerInput<TRes> {
  _CopyWithStubImpl$Input$UpdateInfluencerInput(this._res);

  final TRes _res;

  call({String? displayName, String? bio}) => _res;
}

class Input$StepFourInput {
  factory Input$StepFourInput({required String chatId}) =>
      Input$StepFourInput._({'chatId': chatId});

  Input$StepFourInput._(this._$data);

  factory Input$StepFourInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$chatId = data['chatId'];
    result$data['chatId'] = l$chatId as String;
    return Input$StepFourInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get chatId => _$data['chatId'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$chatId = chatId;
    result$data['chatId'] = l$chatId;
    return result$data;
  }

  CopyWith$Input$StepFourInput<Input$StepFourInput> get copyWith =>
      CopyWith$Input$StepFourInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$StepFourInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$chatId = chatId;
    final lOther$chatId = other.chatId;
    if (l$chatId != lOther$chatId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$chatId = chatId;
    return Object.hashAll([l$chatId]);
  }
}

abstract class CopyWith$Input$StepFourInput<TRes> {
  factory CopyWith$Input$StepFourInput(
    Input$StepFourInput instance,
    TRes Function(Input$StepFourInput) then,
  ) = _CopyWithImpl$Input$StepFourInput;

  factory CopyWith$Input$StepFourInput.stub(TRes res) =
      _CopyWithStubImpl$Input$StepFourInput;

  TRes call({String? chatId});
}

class _CopyWithImpl$Input$StepFourInput<TRes>
    implements CopyWith$Input$StepFourInput<TRes> {
  _CopyWithImpl$Input$StepFourInput(this._instance, this._then);

  final Input$StepFourInput _instance;

  final TRes Function(Input$StepFourInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? chatId = _undefined}) => _then(
    Input$StepFourInput._({
      ..._instance._$data,
      if (chatId != _undefined && chatId != null) 'chatId': (chatId as String),
    }),
  );
}

class _CopyWithStubImpl$Input$StepFourInput<TRes>
    implements CopyWith$Input$StepFourInput<TRes> {
  _CopyWithStubImpl$Input$StepFourInput(this._res);

  final TRes _res;

  call({String? chatId}) => _res;
}

class Input$CreateInfluencerSubscriptionPlanInput {
  factory Input$CreateInfluencerSubscriptionPlanInput({
    required bool active,
    required int planAmount,
    required String planCurrency,
    required String planFrequency,
    required int subscriptionPlanId,
  }) => Input$CreateInfluencerSubscriptionPlanInput._({
    'active': active,
    'planAmount': planAmount,
    'planCurrency': planCurrency,
    'planFrequency': planFrequency,
    'subscriptionPlanId': subscriptionPlanId,
  });

  Input$CreateInfluencerSubscriptionPlanInput._(this._$data);

  factory Input$CreateInfluencerSubscriptionPlanInput.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$active = data['active'];
    result$data['active'] = l$active as bool;
    final l$planAmount = data['planAmount'];
    result$data['planAmount'] = l$planAmount as int;
    final l$planCurrency = data['planCurrency'];
    result$data['planCurrency'] = l$planCurrency as String;
    final l$planFrequency = data['planFrequency'];
    result$data['planFrequency'] = l$planFrequency as String;
    final l$subscriptionPlanId = data['subscriptionPlanId'];
    result$data['subscriptionPlanId'] = l$subscriptionPlanId as int;
    return Input$CreateInfluencerSubscriptionPlanInput._(result$data);
  }

  Map<String, dynamic> _$data;

  bool get active => _$data['active'] as bool;

  int get planAmount => _$data['planAmount'] as int;

  String get planCurrency => _$data['planCurrency'] as String;

  String get planFrequency => _$data['planFrequency'] as String;

  int get subscriptionPlanId => _$data['subscriptionPlanId'] as int;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$active = active;
    result$data['active'] = l$active;
    final l$planAmount = planAmount;
    result$data['planAmount'] = l$planAmount;
    final l$planCurrency = planCurrency;
    result$data['planCurrency'] = l$planCurrency;
    final l$planFrequency = planFrequency;
    result$data['planFrequency'] = l$planFrequency;
    final l$subscriptionPlanId = subscriptionPlanId;
    result$data['subscriptionPlanId'] = l$subscriptionPlanId;
    return result$data;
  }

  CopyWith$Input$CreateInfluencerSubscriptionPlanInput<
    Input$CreateInfluencerSubscriptionPlanInput
  >
  get copyWith =>
      CopyWith$Input$CreateInfluencerSubscriptionPlanInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$CreateInfluencerSubscriptionPlanInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$active = active;
    final lOther$active = other.active;
    if (l$active != lOther$active) {
      return false;
    }
    final l$planAmount = planAmount;
    final lOther$planAmount = other.planAmount;
    if (l$planAmount != lOther$planAmount) {
      return false;
    }
    final l$planCurrency = planCurrency;
    final lOther$planCurrency = other.planCurrency;
    if (l$planCurrency != lOther$planCurrency) {
      return false;
    }
    final l$planFrequency = planFrequency;
    final lOther$planFrequency = other.planFrequency;
    if (l$planFrequency != lOther$planFrequency) {
      return false;
    }
    final l$subscriptionPlanId = subscriptionPlanId;
    final lOther$subscriptionPlanId = other.subscriptionPlanId;
    if (l$subscriptionPlanId != lOther$subscriptionPlanId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$active = active;
    final l$planAmount = planAmount;
    final l$planCurrency = planCurrency;
    final l$planFrequency = planFrequency;
    final l$subscriptionPlanId = subscriptionPlanId;
    return Object.hashAll([
      l$active,
      l$planAmount,
      l$planCurrency,
      l$planFrequency,
      l$subscriptionPlanId,
    ]);
  }
}

abstract class CopyWith$Input$CreateInfluencerSubscriptionPlanInput<TRes> {
  factory CopyWith$Input$CreateInfluencerSubscriptionPlanInput(
    Input$CreateInfluencerSubscriptionPlanInput instance,
    TRes Function(Input$CreateInfluencerSubscriptionPlanInput) then,
  ) = _CopyWithImpl$Input$CreateInfluencerSubscriptionPlanInput;

  factory CopyWith$Input$CreateInfluencerSubscriptionPlanInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CreateInfluencerSubscriptionPlanInput;

  TRes call({
    bool? active,
    int? planAmount,
    String? planCurrency,
    String? planFrequency,
    int? subscriptionPlanId,
  });
}

class _CopyWithImpl$Input$CreateInfluencerSubscriptionPlanInput<TRes>
    implements CopyWith$Input$CreateInfluencerSubscriptionPlanInput<TRes> {
  _CopyWithImpl$Input$CreateInfluencerSubscriptionPlanInput(
    this._instance,
    this._then,
  );

  final Input$CreateInfluencerSubscriptionPlanInput _instance;

  final TRes Function(Input$CreateInfluencerSubscriptionPlanInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? active = _undefined,
    Object? planAmount = _undefined,
    Object? planCurrency = _undefined,
    Object? planFrequency = _undefined,
    Object? subscriptionPlanId = _undefined,
  }) => _then(
    Input$CreateInfluencerSubscriptionPlanInput._({
      ..._instance._$data,
      if (active != _undefined && active != null) 'active': (active as bool),
      if (planAmount != _undefined && planAmount != null)
        'planAmount': (planAmount as int),
      if (planCurrency != _undefined && planCurrency != null)
        'planCurrency': (planCurrency as String),
      if (planFrequency != _undefined && planFrequency != null)
        'planFrequency': (planFrequency as String),
      if (subscriptionPlanId != _undefined && subscriptionPlanId != null)
        'subscriptionPlanId': (subscriptionPlanId as int),
    }),
  );
}

class _CopyWithStubImpl$Input$CreateInfluencerSubscriptionPlanInput<TRes>
    implements CopyWith$Input$CreateInfluencerSubscriptionPlanInput<TRes> {
  _CopyWithStubImpl$Input$CreateInfluencerSubscriptionPlanInput(this._res);

  final TRes _res;

  call({
    bool? active,
    int? planAmount,
    String? planCurrency,
    String? planFrequency,
    int? subscriptionPlanId,
  }) => _res;
}

class Input$CreateConsentInput {
  factory Input$CreateConsentInput({required String language}) =>
      Input$CreateConsentInput._({'language': language});

  Input$CreateConsentInput._(this._$data);

  factory Input$CreateConsentInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$language = data['language'];
    result$data['language'] = l$language as String;
    return Input$CreateConsentInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get language => _$data['language'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$language = language;
    result$data['language'] = l$language;
    return result$data;
  }

  CopyWith$Input$CreateConsentInput<Input$CreateConsentInput> get copyWith =>
      CopyWith$Input$CreateConsentInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$CreateConsentInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$language = language;
    final lOther$language = other.language;
    if (l$language != lOther$language) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$language = language;
    return Object.hashAll([l$language]);
  }
}

abstract class CopyWith$Input$CreateConsentInput<TRes> {
  factory CopyWith$Input$CreateConsentInput(
    Input$CreateConsentInput instance,
    TRes Function(Input$CreateConsentInput) then,
  ) = _CopyWithImpl$Input$CreateConsentInput;

  factory CopyWith$Input$CreateConsentInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CreateConsentInput;

  TRes call({String? language});
}

class _CopyWithImpl$Input$CreateConsentInput<TRes>
    implements CopyWith$Input$CreateConsentInput<TRes> {
  _CopyWithImpl$Input$CreateConsentInput(this._instance, this._then);

  final Input$CreateConsentInput _instance;

  final TRes Function(Input$CreateConsentInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? language = _undefined}) => _then(
    Input$CreateConsentInput._({
      ..._instance._$data,
      if (language != _undefined && language != null)
        'language': (language as String),
    }),
  );
}

class _CopyWithStubImpl$Input$CreateConsentInput<TRes>
    implements CopyWith$Input$CreateConsentInput<TRes> {
  _CopyWithStubImpl$Input$CreateConsentInput(this._res);

  final TRes _res;

  call({String? language}) => _res;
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
