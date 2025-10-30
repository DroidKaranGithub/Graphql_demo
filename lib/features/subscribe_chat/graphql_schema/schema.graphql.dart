class Input$ChatroomMemberInput {
  factory Input$ChatroomMemberInput({
    required String id,
    required String role,
  }) => Input$ChatroomMemberInput._({'id': id, 'role': role});

  Input$ChatroomMemberInput._(this._$data);

  factory Input$ChatroomMemberInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = l$id as String;
    final l$role = data['role'];
    result$data['role'] = l$role as String;
    return Input$ChatroomMemberInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get id => _$data['id'] as String;

  String get role => _$data['role'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    final l$role = role;
    result$data['role'] = l$role;
    return result$data;
  }

  CopyWith$Input$ChatroomMemberInput<Input$ChatroomMemberInput> get copyWith =>
      CopyWith$Input$ChatroomMemberInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$ChatroomMemberInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$role = role;
    final lOther$role = other.role;
    if (l$role != lOther$role) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$role = role;
    return Object.hashAll([l$id, l$role]);
  }
}

abstract class CopyWith$Input$ChatroomMemberInput<TRes> {
  factory CopyWith$Input$ChatroomMemberInput(
    Input$ChatroomMemberInput instance,
    TRes Function(Input$ChatroomMemberInput) then,
  ) = _CopyWithImpl$Input$ChatroomMemberInput;

  factory CopyWith$Input$ChatroomMemberInput.stub(TRes res) =
      _CopyWithStubImpl$Input$ChatroomMemberInput;

  TRes call({String? id, String? role});
}

class _CopyWithImpl$Input$ChatroomMemberInput<TRes>
    implements CopyWith$Input$ChatroomMemberInput<TRes> {
  _CopyWithImpl$Input$ChatroomMemberInput(this._instance, this._then);

  final Input$ChatroomMemberInput _instance;

  final TRes Function(Input$ChatroomMemberInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? role = _undefined}) => _then(
    Input$ChatroomMemberInput._({
      ..._instance._$data,
      if (id != _undefined && id != null) 'id': (id as String),
      if (role != _undefined && role != null) 'role': (role as String),
    }),
  );
}

class _CopyWithStubImpl$Input$ChatroomMemberInput<TRes>
    implements CopyWith$Input$ChatroomMemberInput<TRes> {
  _CopyWithStubImpl$Input$ChatroomMemberInput(this._res);

  final TRes _res;

  call({String? id, String? role}) => _res;
}

class Input$CreateSubscriptionDto {
  factory Input$CreateSubscriptionDto({
    required bool autoRenew,
    required String influencerSubPlanId,
    required String paymentMethodId,
  }) => Input$CreateSubscriptionDto._({
    'autoRenew': autoRenew,
    'influencerSubPlanId': influencerSubPlanId,
    'paymentMethodId': paymentMethodId,
  });

  Input$CreateSubscriptionDto._(this._$data);

  factory Input$CreateSubscriptionDto.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$autoRenew = data['autoRenew'];
    result$data['autoRenew'] = l$autoRenew as bool;
    final l$influencerSubPlanId = data['influencerSubPlanId'];
    result$data['influencerSubPlanId'] = l$influencerSubPlanId as String;
    final l$paymentMethodId = data['paymentMethodId'];
    result$data['paymentMethodId'] = l$paymentMethodId as String;
    return Input$CreateSubscriptionDto._(result$data);
  }

  Map<String, dynamic> _$data;

  bool get autoRenew => _$data['autoRenew'] as bool;

  String get influencerSubPlanId => _$data['influencerSubPlanId'] as String;

  String get paymentMethodId => _$data['paymentMethodId'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$autoRenew = autoRenew;
    result$data['autoRenew'] = l$autoRenew;
    final l$influencerSubPlanId = influencerSubPlanId;
    result$data['influencerSubPlanId'] = l$influencerSubPlanId;
    final l$paymentMethodId = paymentMethodId;
    result$data['paymentMethodId'] = l$paymentMethodId;
    return result$data;
  }

  CopyWith$Input$CreateSubscriptionDto<Input$CreateSubscriptionDto>
  get copyWith => CopyWith$Input$CreateSubscriptionDto(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$CreateSubscriptionDto ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$autoRenew = autoRenew;
    final lOther$autoRenew = other.autoRenew;
    if (l$autoRenew != lOther$autoRenew) {
      return false;
    }
    final l$influencerSubPlanId = influencerSubPlanId;
    final lOther$influencerSubPlanId = other.influencerSubPlanId;
    if (l$influencerSubPlanId != lOther$influencerSubPlanId) {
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
    final l$autoRenew = autoRenew;
    final l$influencerSubPlanId = influencerSubPlanId;
    final l$paymentMethodId = paymentMethodId;
    return Object.hashAll([
      l$autoRenew,
      l$influencerSubPlanId,
      l$paymentMethodId,
    ]);
  }
}

abstract class CopyWith$Input$CreateSubscriptionDto<TRes> {
  factory CopyWith$Input$CreateSubscriptionDto(
    Input$CreateSubscriptionDto instance,
    TRes Function(Input$CreateSubscriptionDto) then,
  ) = _CopyWithImpl$Input$CreateSubscriptionDto;

  factory CopyWith$Input$CreateSubscriptionDto.stub(TRes res) =
      _CopyWithStubImpl$Input$CreateSubscriptionDto;

  TRes call({
    bool? autoRenew,
    String? influencerSubPlanId,
    String? paymentMethodId,
  });
}

class _CopyWithImpl$Input$CreateSubscriptionDto<TRes>
    implements CopyWith$Input$CreateSubscriptionDto<TRes> {
  _CopyWithImpl$Input$CreateSubscriptionDto(this._instance, this._then);

  final Input$CreateSubscriptionDto _instance;

  final TRes Function(Input$CreateSubscriptionDto) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? autoRenew = _undefined,
    Object? influencerSubPlanId = _undefined,
    Object? paymentMethodId = _undefined,
  }) => _then(
    Input$CreateSubscriptionDto._({
      ..._instance._$data,
      if (autoRenew != _undefined && autoRenew != null)
        'autoRenew': (autoRenew as bool),
      if (influencerSubPlanId != _undefined && influencerSubPlanId != null)
        'influencerSubPlanId': (influencerSubPlanId as String),
      if (paymentMethodId != _undefined && paymentMethodId != null)
        'paymentMethodId': (paymentMethodId as String),
    }),
  );
}

class _CopyWithStubImpl$Input$CreateSubscriptionDto<TRes>
    implements CopyWith$Input$CreateSubscriptionDto<TRes> {
  _CopyWithStubImpl$Input$CreateSubscriptionDto(this._res);

  final TRes _res;

  call({
    bool? autoRenew,
    String? influencerSubPlanId,
    String? paymentMethodId,
  }) => _res;
}

class Input$CreateChatroomRequest {
  factory Input$CreateChatroomRequest({
    required List<Input$ChatroomMemberInput> members,
  }) => Input$CreateChatroomRequest._({'members': members});

  Input$CreateChatroomRequest._(this._$data);

  factory Input$CreateChatroomRequest.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$members = data['members'];
    result$data['members'] = (l$members as List<dynamic>)
        .map(
          (e) =>
              Input$ChatroomMemberInput.fromJson(e as Map<String, dynamic>),
        )
        .toList();
    return Input$CreateChatroomRequest._(result$data);
  }

  Map<String, dynamic> _$data;

  List<Input$ChatroomMemberInput> get members =>
      _$data['members'] as List<Input$ChatroomMemberInput>;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$members = members;
    result$data['members'] = l$members.map((e) => e.toJson()).toList();
    return result$data;
  }

  CopyWith$Input$CreateChatroomRequest<Input$CreateChatroomRequest>
  get copyWith => CopyWith$Input$CreateChatroomRequest(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$CreateChatroomRequest ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$members = members;
    final lOther$members = other.members;
    if (l$members.length != lOther$members.length) {
      return false;
    }
    for (var i = 0; i < l$members.length; i++) {
      final l$members$entry = l$members[i];
      final lOther$members$entry = lOther$members[i];
      if (l$members$entry != lOther$members$entry) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    final l$members = members;
    return Object.hashAll([Object.hashAll(l$members.map((v) => v))]);
  }
}

abstract class CopyWith$Input$CreateChatroomRequest<TRes> {
  factory CopyWith$Input$CreateChatroomRequest(
    Input$CreateChatroomRequest instance,
    TRes Function(Input$CreateChatroomRequest) then,
  ) = _CopyWithImpl$Input$CreateChatroomRequest;

  factory CopyWith$Input$CreateChatroomRequest.stub(TRes res) =
      _CopyWithStubImpl$Input$CreateChatroomRequest;

  TRes call({List<Input$ChatroomMemberInput>? members});
  TRes members(
    Iterable<Input$ChatroomMemberInput> Function(
      Iterable<CopyWith$Input$ChatroomMemberInput<Input$ChatroomMemberInput>>,
    )
    fn,
  );
}

class _CopyWithImpl$Input$CreateChatroomRequest<TRes>
    implements CopyWith$Input$CreateChatroomRequest<TRes> {
  _CopyWithImpl$Input$CreateChatroomRequest(this._instance, this._then);

  final Input$CreateChatroomRequest _instance;

  final TRes Function(Input$CreateChatroomRequest) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? members = _undefined}) => _then(
    Input$CreateChatroomRequest._({
      ..._instance._$data,
      if (members != _undefined && members != null)
        'members': (members as List<Input$ChatroomMemberInput>),
    }),
  );

  TRes members(
    Iterable<Input$ChatroomMemberInput> Function(
      Iterable<CopyWith$Input$ChatroomMemberInput<Input$ChatroomMemberInput>>,
    )
    fn,
  ) => call(
    members: fn(
      _instance.members.map(
        (e) => CopyWith$Input$ChatroomMemberInput(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Input$CreateChatroomRequest<TRes>
    implements CopyWith$Input$CreateChatroomRequest<TRes> {
  _CopyWithStubImpl$Input$CreateChatroomRequest(this._res);

  final TRes _res;

  call({List<Input$ChatroomMemberInput>? members}) => _res;

  members(fn) => _res;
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
