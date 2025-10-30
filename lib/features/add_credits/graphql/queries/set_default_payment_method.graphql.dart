import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$SetDefaultPaymentMethod {
  factory Variables$Mutation$SetDefaultPaymentMethod({
    required int paymentMethodId,
  }) => Variables$Mutation$SetDefaultPaymentMethod._({
    'paymentMethodId': paymentMethodId,
  });

  Variables$Mutation$SetDefaultPaymentMethod._(this._$data);

  factory Variables$Mutation$SetDefaultPaymentMethod.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$paymentMethodId = data['paymentMethodId'];
    result$data['paymentMethodId'] = l$paymentMethodId as int;
    return Variables$Mutation$SetDefaultPaymentMethod._(result$data);
  }

  Map<String, dynamic> _$data;

  int get paymentMethodId => _$data['paymentMethodId'] as int;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$paymentMethodId = paymentMethodId;
    result$data['paymentMethodId'] = l$paymentMethodId;
    return result$data;
  }

  CopyWith$Variables$Mutation$SetDefaultPaymentMethod<
    Variables$Mutation$SetDefaultPaymentMethod
  >
  get copyWith =>
      CopyWith$Variables$Mutation$SetDefaultPaymentMethod(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$SetDefaultPaymentMethod ||
        runtimeType != other.runtimeType) {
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
    final l$paymentMethodId = paymentMethodId;
    return Object.hashAll([l$paymentMethodId]);
  }
}

abstract class CopyWith$Variables$Mutation$SetDefaultPaymentMethod<TRes> {
  factory CopyWith$Variables$Mutation$SetDefaultPaymentMethod(
    Variables$Mutation$SetDefaultPaymentMethod instance,
    TRes Function(Variables$Mutation$SetDefaultPaymentMethod) then,
  ) = _CopyWithImpl$Variables$Mutation$SetDefaultPaymentMethod;

  factory CopyWith$Variables$Mutation$SetDefaultPaymentMethod.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$SetDefaultPaymentMethod;

  TRes call({int? paymentMethodId});
}

class _CopyWithImpl$Variables$Mutation$SetDefaultPaymentMethod<TRes>
    implements CopyWith$Variables$Mutation$SetDefaultPaymentMethod<TRes> {
  _CopyWithImpl$Variables$Mutation$SetDefaultPaymentMethod(
    this._instance,
    this._then,
  );

  final Variables$Mutation$SetDefaultPaymentMethod _instance;

  final TRes Function(Variables$Mutation$SetDefaultPaymentMethod) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? paymentMethodId = _undefined}) => _then(
    Variables$Mutation$SetDefaultPaymentMethod._({
      ..._instance._$data,
      if (paymentMethodId != _undefined && paymentMethodId != null)
        'paymentMethodId': (paymentMethodId as int),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$SetDefaultPaymentMethod<TRes>
    implements CopyWith$Variables$Mutation$SetDefaultPaymentMethod<TRes> {
  _CopyWithStubImpl$Variables$Mutation$SetDefaultPaymentMethod(this._res);

  final TRes _res;

  call({int? paymentMethodId}) => _res;
}

class Mutation$SetDefaultPaymentMethod {
  Mutation$SetDefaultPaymentMethod({
    this.setDefaultPaymentMethod,
    this.$__typename = 'Mutation',
  });

  factory Mutation$SetDefaultPaymentMethod.fromJson(Map<String, dynamic> json) {
    final l$setDefaultPaymentMethod = json['setDefaultPaymentMethod'];
    final l$$__typename = json['__typename'];
    return Mutation$SetDefaultPaymentMethod(
      setDefaultPaymentMethod: l$setDefaultPaymentMethod == null
          ? null
          : Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod.fromJson(
              l$setDefaultPaymentMethod as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod?
  setDefaultPaymentMethod;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$setDefaultPaymentMethod = setDefaultPaymentMethod;
    resultData['setDefaultPaymentMethod'] = l$setDefaultPaymentMethod
        ?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$setDefaultPaymentMethod = setDefaultPaymentMethod;
    final l$$__typename = $__typename;
    return Object.hashAll([l$setDefaultPaymentMethod, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$SetDefaultPaymentMethod ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$setDefaultPaymentMethod = setDefaultPaymentMethod;
    final lOther$setDefaultPaymentMethod = other.setDefaultPaymentMethod;
    if (l$setDefaultPaymentMethod != lOther$setDefaultPaymentMethod) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$SetDefaultPaymentMethod
    on Mutation$SetDefaultPaymentMethod {
  CopyWith$Mutation$SetDefaultPaymentMethod<Mutation$SetDefaultPaymentMethod>
  get copyWith => CopyWith$Mutation$SetDefaultPaymentMethod(this, (i) => i);
}

abstract class CopyWith$Mutation$SetDefaultPaymentMethod<TRes> {
  factory CopyWith$Mutation$SetDefaultPaymentMethod(
    Mutation$SetDefaultPaymentMethod instance,
    TRes Function(Mutation$SetDefaultPaymentMethod) then,
  ) = _CopyWithImpl$Mutation$SetDefaultPaymentMethod;

  factory CopyWith$Mutation$SetDefaultPaymentMethod.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SetDefaultPaymentMethod;

  TRes call({
    Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod?
    setDefaultPaymentMethod,
    String? $__typename,
  });
  CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod<TRes>
  get setDefaultPaymentMethod;
}

class _CopyWithImpl$Mutation$SetDefaultPaymentMethod<TRes>
    implements CopyWith$Mutation$SetDefaultPaymentMethod<TRes> {
  _CopyWithImpl$Mutation$SetDefaultPaymentMethod(this._instance, this._then);

  final Mutation$SetDefaultPaymentMethod _instance;

  final TRes Function(Mutation$SetDefaultPaymentMethod) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? setDefaultPaymentMethod = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$SetDefaultPaymentMethod(
      setDefaultPaymentMethod: setDefaultPaymentMethod == _undefined
          ? _instance.setDefaultPaymentMethod
          : (setDefaultPaymentMethod
                as Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod<TRes>
  get setDefaultPaymentMethod {
    final local$setDefaultPaymentMethod = _instance.setDefaultPaymentMethod;
    return local$setDefaultPaymentMethod == null
        ? CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod(
            local$setDefaultPaymentMethod,
            (e) => call(setDefaultPaymentMethod: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$SetDefaultPaymentMethod<TRes>
    implements CopyWith$Mutation$SetDefaultPaymentMethod<TRes> {
  _CopyWithStubImpl$Mutation$SetDefaultPaymentMethod(this._res);

  final TRes _res;

  call({
    Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod?
    setDefaultPaymentMethod,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod<TRes>
  get setDefaultPaymentMethod =>
      CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod.stub(
        _res,
      );
}

const documentNodeMutationSetDefaultPaymentMethod = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'SetDefaultPaymentMethod'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'paymentMethodId')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'setDefaultPaymentMethod'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'paymentMethodId'),
                value: VariableNode(name: NameNode(value: 'paymentMethodId')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'message'),
                ),
                FieldNode(
                  name: NameNode(value: 'paymentMethod'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'billingAddressCity'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'billingAddressCountry'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'billingAddressLine1'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'billingAddressLine2'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'billingAddressPostalCode'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'billingAddressState'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'billingEmail'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'billingName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'billingPhone'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'cardBrand'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'cardCountry'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'cardLast4'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'createdAt'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'customerId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'displayName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'id'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'isActive'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'isDefault'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'stripePaymentMethodId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'updatedAt'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'userId'),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'success'),
                ),
                FieldNode(
                  name: NameNode(value: '__typename'),
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
          ),
        ],
      ),
    ),
  ],
);
Mutation$SetDefaultPaymentMethod _parserFn$Mutation$SetDefaultPaymentMethod(
  Map<String, dynamic> data,
) => Mutation$SetDefaultPaymentMethod.fromJson(data);
typedef OnMutationCompleted$Mutation$SetDefaultPaymentMethod =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$SetDefaultPaymentMethod?,
    );

class Options$Mutation$SetDefaultPaymentMethod
    extends graphql.MutationOptions<Mutation$SetDefaultPaymentMethod> {
  Options$Mutation$SetDefaultPaymentMethod({
    required Variables$Mutation$SetDefaultPaymentMethod variables, String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$SetDefaultPaymentMethod? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$SetDefaultPaymentMethod? onCompleted,
    graphql.OnMutationUpdate<Mutation$SetDefaultPaymentMethod>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null
                     ? null
                     : _parserFn$Mutation$SetDefaultPaymentMethod(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationSetDefaultPaymentMethod,
         parserFn: _parserFn$Mutation$SetDefaultPaymentMethod,
       );

  final OnMutationCompleted$Mutation$SetDefaultPaymentMethod?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$SetDefaultPaymentMethod
    extends graphql.WatchQueryOptions<Mutation$SetDefaultPaymentMethod> {
  WatchOptions$Mutation$SetDefaultPaymentMethod({
    required Variables$Mutation$SetDefaultPaymentMethod variables, String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$SetDefaultPaymentMethod? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeMutationSetDefaultPaymentMethod,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$SetDefaultPaymentMethod,
       );
}

extension ClientExtension$Mutation$SetDefaultPaymentMethod
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$SetDefaultPaymentMethod>>
  mutate$SetDefaultPaymentMethod(
    Options$Mutation$SetDefaultPaymentMethod options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$SetDefaultPaymentMethod>
  watchMutation$SetDefaultPaymentMethod(
    WatchOptions$Mutation$SetDefaultPaymentMethod options,
  ) => watchMutation(options);
}

class Mutation$SetDefaultPaymentMethod$HookResult {
  Mutation$SetDefaultPaymentMethod$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$SetDefaultPaymentMethod runMutation;

  final graphql.QueryResult<Mutation$SetDefaultPaymentMethod> result;
}

Mutation$SetDefaultPaymentMethod$HookResult
useMutation$SetDefaultPaymentMethod([
  WidgetOptions$Mutation$SetDefaultPaymentMethod? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$SetDefaultPaymentMethod(),
  );
  return Mutation$SetDefaultPaymentMethod$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$SetDefaultPaymentMethod>
useWatchMutation$SetDefaultPaymentMethod(
  WatchOptions$Mutation$SetDefaultPaymentMethod options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$SetDefaultPaymentMethod
    extends graphql.MutationOptions<Mutation$SetDefaultPaymentMethod> {
  WidgetOptions$Mutation$SetDefaultPaymentMethod({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$SetDefaultPaymentMethod? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$SetDefaultPaymentMethod? onCompleted,
    graphql.OnMutationUpdate<Mutation$SetDefaultPaymentMethod>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null
                     ? null
                     : _parserFn$Mutation$SetDefaultPaymentMethod(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationSetDefaultPaymentMethod,
         parserFn: _parserFn$Mutation$SetDefaultPaymentMethod,
       );

  final OnMutationCompleted$Mutation$SetDefaultPaymentMethod?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$SetDefaultPaymentMethod =
    graphql.MultiSourceResult<Mutation$SetDefaultPaymentMethod> Function(
      Variables$Mutation$SetDefaultPaymentMethod, {
      Object? optimisticResult,
      Mutation$SetDefaultPaymentMethod? typedOptimisticResult,
    });
typedef Builder$Mutation$SetDefaultPaymentMethod =
    widgets.Widget Function(
      RunMutation$Mutation$SetDefaultPaymentMethod,
      graphql.QueryResult<Mutation$SetDefaultPaymentMethod>?,
    );

class Mutation$SetDefaultPaymentMethod$Widget
    extends graphql_flutter.Mutation<Mutation$SetDefaultPaymentMethod> {
  Mutation$SetDefaultPaymentMethod$Widget({
    required Builder$Mutation$SetDefaultPaymentMethod builder, widgets.Key? key,
    WidgetOptions$Mutation$SetDefaultPaymentMethod? options,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$SetDefaultPaymentMethod(),
         builder: (run, result) => builder(
           (variables, {optimisticResult, typedOptimisticResult}) => run(
             variables.toJson(),
             optimisticResult:
                 optimisticResult ?? typedOptimisticResult?.toJson(),
           ),
           result,
         ),
       );
}

class Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod {
  Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod({
    this.message,
    this.paymentMethod,
    this.success,
    this.$__typename = 'SetDefaultPaymentMethodPayload',
  });

  factory Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$paymentMethod = json['paymentMethod'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    return Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod(
      message: l$message as String?,
      paymentMethod: l$paymentMethod == null
          ? null
          : Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod.fromJson(
              l$paymentMethod as Map<String, dynamic>,
            ),
      success: l$success as bool?,
      $__typename: l$$__typename as String,
    );
  }

  final String? message;

  final Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod?
  paymentMethod;

  final bool? success;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$message = message;
    resultData['message'] = l$message;
    final l$paymentMethod = paymentMethod;
    resultData['paymentMethod'] = l$paymentMethod?.toJson();
    final l$success = success;
    resultData['success'] = l$success;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$message = message;
    final l$paymentMethod = paymentMethod;
    final l$success = success;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$message,
      l$paymentMethod,
      l$success,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$paymentMethod = paymentMethod;
    final lOther$paymentMethod = other.paymentMethod;
    if (l$paymentMethod != lOther$paymentMethod) {
      return false;
    }
    final l$success = success;
    final lOther$success = other.success;
    if (l$success != lOther$success) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod
    on Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod {
  CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod<
    Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod
  >
  get copyWith =>
      CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod<
  TRes
> {
  factory CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod(
    Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod instance,
    TRes Function(Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod)
    then,
  ) = _CopyWithImpl$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod;

  factory CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod;

  TRes call({
    String? message,
    Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod?
    paymentMethod,
    bool? success,
    String? $__typename,
  });
  CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod<
    TRes
  >
  get paymentMethod;
}

class _CopyWithImpl$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod<
  TRes
>
    implements
        CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod<
          TRes
        > {
  _CopyWithImpl$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod(
    this._instance,
    this._then,
  );

  final Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod _instance;

  final TRes Function(Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? paymentMethod = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod(
      message: message == _undefined ? _instance.message : (message as String?),
      paymentMethod: paymentMethod == _undefined
          ? _instance.paymentMethod
          : (paymentMethod
                as Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod?),
      success: success == _undefined ? _instance.success : (success as bool?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod<
    TRes
  >
  get paymentMethod {
    final local$paymentMethod = _instance.paymentMethod;
    return local$paymentMethod == null
        ? CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod(
            local$paymentMethod,
            (e) => call(paymentMethod: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod<
  TRes
>
    implements
        CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod<
          TRes
        > {
  _CopyWithStubImpl$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod(
    this._res,
  );

  final TRes _res;

  call({
    String? message,
    Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod?
    paymentMethod,
    bool? success,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod<
    TRes
  >
  get paymentMethod =>
      CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod.stub(
        _res,
      );
}

class Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod {
  Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod({
    required this.createdAt, required this.customerId, required this.displayName, required this.id, required this.isActive, required this.isDefault, required this.stripePaymentMethodId, required this.updatedAt, required this.userId, this.billingAddressCity,
    this.billingAddressCountry,
    this.billingAddressLine1,
    this.billingAddressLine2,
    this.billingAddressPostalCode,
    this.billingAddressState,
    this.billingEmail,
    this.billingName,
    this.billingPhone,
    this.cardBrand,
    this.cardCountry,
    this.cardLast4,
    this.$__typename = 'PaymentMethod',
  });

  factory Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$billingAddressCity = json['billingAddressCity'];
    final l$billingAddressCountry = json['billingAddressCountry'];
    final l$billingAddressLine1 = json['billingAddressLine1'];
    final l$billingAddressLine2 = json['billingAddressLine2'];
    final l$billingAddressPostalCode = json['billingAddressPostalCode'];
    final l$billingAddressState = json['billingAddressState'];
    final l$billingEmail = json['billingEmail'];
    final l$billingName = json['billingName'];
    final l$billingPhone = json['billingPhone'];
    final l$cardBrand = json['cardBrand'];
    final l$cardCountry = json['cardCountry'];
    final l$cardLast4 = json['cardLast4'];
    final l$createdAt = json['createdAt'];
    final l$customerId = json['customerId'];
    final l$displayName = json['displayName'];
    final l$id = json['id'];
    final l$isActive = json['isActive'];
    final l$isDefault = json['isDefault'];
    final l$stripePaymentMethodId = json['stripePaymentMethodId'];
    final l$updatedAt = json['updatedAt'];
    final l$userId = json['userId'];
    final l$$__typename = json['__typename'];
    return Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod(
      billingAddressCity: l$billingAddressCity as String?,
      billingAddressCountry: l$billingAddressCountry as String?,
      billingAddressLine1: l$billingAddressLine1 as String?,
      billingAddressLine2: l$billingAddressLine2 as String?,
      billingAddressPostalCode: l$billingAddressPostalCode as String?,
      billingAddressState: l$billingAddressState as String?,
      billingEmail: l$billingEmail as String?,
      billingName: l$billingName as String?,
      billingPhone: l$billingPhone as String?,
      cardBrand: l$cardBrand as String?,
      cardCountry: l$cardCountry as String?,
      cardLast4: l$cardLast4 as String?,
      createdAt: l$createdAt as String,
      customerId: l$customerId as int,
      displayName: l$displayName as String,
      id: l$id as String,
      isActive: l$isActive as bool,
      isDefault: l$isDefault as bool,
      stripePaymentMethodId: l$stripePaymentMethodId as String,
      updatedAt: l$updatedAt as String,
      userId: l$userId as String,
      $__typename: l$$__typename as String,
    );
  }

  final String? billingAddressCity;

  final String? billingAddressCountry;

  final String? billingAddressLine1;

  final String? billingAddressLine2;

  final String? billingAddressPostalCode;

  final String? billingAddressState;

  final String? billingEmail;

  final String? billingName;

  final String? billingPhone;

  final String? cardBrand;

  final String? cardCountry;

  final String? cardLast4;

  final String createdAt;

  final int customerId;

  final String displayName;

  final String id;

  final bool isActive;

  final bool isDefault;

  final String stripePaymentMethodId;

  final String updatedAt;

  final String userId;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$billingAddressCity = billingAddressCity;
    resultData['billingAddressCity'] = l$billingAddressCity;
    final l$billingAddressCountry = billingAddressCountry;
    resultData['billingAddressCountry'] = l$billingAddressCountry;
    final l$billingAddressLine1 = billingAddressLine1;
    resultData['billingAddressLine1'] = l$billingAddressLine1;
    final l$billingAddressLine2 = billingAddressLine2;
    resultData['billingAddressLine2'] = l$billingAddressLine2;
    final l$billingAddressPostalCode = billingAddressPostalCode;
    resultData['billingAddressPostalCode'] = l$billingAddressPostalCode;
    final l$billingAddressState = billingAddressState;
    resultData['billingAddressState'] = l$billingAddressState;
    final l$billingEmail = billingEmail;
    resultData['billingEmail'] = l$billingEmail;
    final l$billingName = billingName;
    resultData['billingName'] = l$billingName;
    final l$billingPhone = billingPhone;
    resultData['billingPhone'] = l$billingPhone;
    final l$cardBrand = cardBrand;
    resultData['cardBrand'] = l$cardBrand;
    final l$cardCountry = cardCountry;
    resultData['cardCountry'] = l$cardCountry;
    final l$cardLast4 = cardLast4;
    resultData['cardLast4'] = l$cardLast4;
    final l$createdAt = createdAt;
    resultData['createdAt'] = l$createdAt;
    final l$customerId = customerId;
    resultData['customerId'] = l$customerId;
    final l$displayName = displayName;
    resultData['displayName'] = l$displayName;
    final l$id = id;
    resultData['id'] = l$id;
    final l$isActive = isActive;
    resultData['isActive'] = l$isActive;
    final l$isDefault = isDefault;
    resultData['isDefault'] = l$isDefault;
    final l$stripePaymentMethodId = stripePaymentMethodId;
    resultData['stripePaymentMethodId'] = l$stripePaymentMethodId;
    final l$updatedAt = updatedAt;
    resultData['updatedAt'] = l$updatedAt;
    final l$userId = userId;
    resultData['userId'] = l$userId;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$billingAddressCity = billingAddressCity;
    final l$billingAddressCountry = billingAddressCountry;
    final l$billingAddressLine1 = billingAddressLine1;
    final l$billingAddressLine2 = billingAddressLine2;
    final l$billingAddressPostalCode = billingAddressPostalCode;
    final l$billingAddressState = billingAddressState;
    final l$billingEmail = billingEmail;
    final l$billingName = billingName;
    final l$billingPhone = billingPhone;
    final l$cardBrand = cardBrand;
    final l$cardCountry = cardCountry;
    final l$cardLast4 = cardLast4;
    final l$createdAt = createdAt;
    final l$customerId = customerId;
    final l$displayName = displayName;
    final l$id = id;
    final l$isActive = isActive;
    final l$isDefault = isDefault;
    final l$stripePaymentMethodId = stripePaymentMethodId;
    final l$updatedAt = updatedAt;
    final l$userId = userId;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$billingAddressCity,
      l$billingAddressCountry,
      l$billingAddressLine1,
      l$billingAddressLine2,
      l$billingAddressPostalCode,
      l$billingAddressState,
      l$billingEmail,
      l$billingName,
      l$billingPhone,
      l$cardBrand,
      l$cardCountry,
      l$cardLast4,
      l$createdAt,
      l$customerId,
      l$displayName,
      l$id,
      l$isActive,
      l$isDefault,
      l$stripePaymentMethodId,
      l$updatedAt,
      l$userId,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$billingAddressCity = billingAddressCity;
    final lOther$billingAddressCity = other.billingAddressCity;
    if (l$billingAddressCity != lOther$billingAddressCity) {
      return false;
    }
    final l$billingAddressCountry = billingAddressCountry;
    final lOther$billingAddressCountry = other.billingAddressCountry;
    if (l$billingAddressCountry != lOther$billingAddressCountry) {
      return false;
    }
    final l$billingAddressLine1 = billingAddressLine1;
    final lOther$billingAddressLine1 = other.billingAddressLine1;
    if (l$billingAddressLine1 != lOther$billingAddressLine1) {
      return false;
    }
    final l$billingAddressLine2 = billingAddressLine2;
    final lOther$billingAddressLine2 = other.billingAddressLine2;
    if (l$billingAddressLine2 != lOther$billingAddressLine2) {
      return false;
    }
    final l$billingAddressPostalCode = billingAddressPostalCode;
    final lOther$billingAddressPostalCode = other.billingAddressPostalCode;
    if (l$billingAddressPostalCode != lOther$billingAddressPostalCode) {
      return false;
    }
    final l$billingAddressState = billingAddressState;
    final lOther$billingAddressState = other.billingAddressState;
    if (l$billingAddressState != lOther$billingAddressState) {
      return false;
    }
    final l$billingEmail = billingEmail;
    final lOther$billingEmail = other.billingEmail;
    if (l$billingEmail != lOther$billingEmail) {
      return false;
    }
    final l$billingName = billingName;
    final lOther$billingName = other.billingName;
    if (l$billingName != lOther$billingName) {
      return false;
    }
    final l$billingPhone = billingPhone;
    final lOther$billingPhone = other.billingPhone;
    if (l$billingPhone != lOther$billingPhone) {
      return false;
    }
    final l$cardBrand = cardBrand;
    final lOther$cardBrand = other.cardBrand;
    if (l$cardBrand != lOther$cardBrand) {
      return false;
    }
    final l$cardCountry = cardCountry;
    final lOther$cardCountry = other.cardCountry;
    if (l$cardCountry != lOther$cardCountry) {
      return false;
    }
    final l$cardLast4 = cardLast4;
    final lOther$cardLast4 = other.cardLast4;
    if (l$cardLast4 != lOther$cardLast4) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$customerId = customerId;
    final lOther$customerId = other.customerId;
    if (l$customerId != lOther$customerId) {
      return false;
    }
    final l$displayName = displayName;
    final lOther$displayName = other.displayName;
    if (l$displayName != lOther$displayName) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (l$isActive != lOther$isActive) {
      return false;
    }
    final l$isDefault = isDefault;
    final lOther$isDefault = other.isDefault;
    if (l$isDefault != lOther$isDefault) {
      return false;
    }
    final l$stripePaymentMethodId = stripePaymentMethodId;
    final lOther$stripePaymentMethodId = other.stripePaymentMethodId;
    if (l$stripePaymentMethodId != lOther$stripePaymentMethodId) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod
    on Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod {
  CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod<
    Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod
  >
  get copyWith =>
      CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod<
  TRes
> {
  factory CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod(
    Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod
    instance,
    TRes Function(
      Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod,
    )
    then,
  ) = _CopyWithImpl$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod;

  factory CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod;

  TRes call({
    String? billingAddressCity,
    String? billingAddressCountry,
    String? billingAddressLine1,
    String? billingAddressLine2,
    String? billingAddressPostalCode,
    String? billingAddressState,
    String? billingEmail,
    String? billingName,
    String? billingPhone,
    String? cardBrand,
    String? cardCountry,
    String? cardLast4,
    String? createdAt,
    int? customerId,
    String? displayName,
    String? id,
    bool? isActive,
    bool? isDefault,
    String? stripePaymentMethodId,
    String? updatedAt,
    String? userId,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod<
  TRes
>
    implements
        CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod<
          TRes
        > {
  _CopyWithImpl$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod(
    this._instance,
    this._then,
  );

  final Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod
  _instance;

  final TRes Function(
    Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? billingAddressCity = _undefined,
    Object? billingAddressCountry = _undefined,
    Object? billingAddressLine1 = _undefined,
    Object? billingAddressLine2 = _undefined,
    Object? billingAddressPostalCode = _undefined,
    Object? billingAddressState = _undefined,
    Object? billingEmail = _undefined,
    Object? billingName = _undefined,
    Object? billingPhone = _undefined,
    Object? cardBrand = _undefined,
    Object? cardCountry = _undefined,
    Object? cardLast4 = _undefined,
    Object? createdAt = _undefined,
    Object? customerId = _undefined,
    Object? displayName = _undefined,
    Object? id = _undefined,
    Object? isActive = _undefined,
    Object? isDefault = _undefined,
    Object? stripePaymentMethodId = _undefined,
    Object? updatedAt = _undefined,
    Object? userId = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod(
      billingAddressCity: billingAddressCity == _undefined
          ? _instance.billingAddressCity
          : (billingAddressCity as String?),
      billingAddressCountry: billingAddressCountry == _undefined
          ? _instance.billingAddressCountry
          : (billingAddressCountry as String?),
      billingAddressLine1: billingAddressLine1 == _undefined
          ? _instance.billingAddressLine1
          : (billingAddressLine1 as String?),
      billingAddressLine2: billingAddressLine2 == _undefined
          ? _instance.billingAddressLine2
          : (billingAddressLine2 as String?),
      billingAddressPostalCode: billingAddressPostalCode == _undefined
          ? _instance.billingAddressPostalCode
          : (billingAddressPostalCode as String?),
      billingAddressState: billingAddressState == _undefined
          ? _instance.billingAddressState
          : (billingAddressState as String?),
      billingEmail: billingEmail == _undefined
          ? _instance.billingEmail
          : (billingEmail as String?),
      billingName: billingName == _undefined
          ? _instance.billingName
          : (billingName as String?),
      billingPhone: billingPhone == _undefined
          ? _instance.billingPhone
          : (billingPhone as String?),
      cardBrand: cardBrand == _undefined
          ? _instance.cardBrand
          : (cardBrand as String?),
      cardCountry: cardCountry == _undefined
          ? _instance.cardCountry
          : (cardCountry as String?),
      cardLast4: cardLast4 == _undefined
          ? _instance.cardLast4
          : (cardLast4 as String?),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      customerId: customerId == _undefined || customerId == null
          ? _instance.customerId
          : (customerId as int),
      displayName: displayName == _undefined || displayName == null
          ? _instance.displayName
          : (displayName as String),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      isActive: isActive == _undefined || isActive == null
          ? _instance.isActive
          : (isActive as bool),
      isDefault: isDefault == _undefined || isDefault == null
          ? _instance.isDefault
          : (isDefault as bool),
      stripePaymentMethodId:
          stripePaymentMethodId == _undefined || stripePaymentMethodId == null
          ? _instance.stripePaymentMethodId
          : (stripePaymentMethodId as String),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      userId: userId == _undefined || userId == null
          ? _instance.userId
          : (userId as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod<
  TRes
>
    implements
        CopyWith$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod<
          TRes
        > {
  _CopyWithStubImpl$Mutation$SetDefaultPaymentMethod$setDefaultPaymentMethod$paymentMethod(
    this._res,
  );

  final TRes _res;

  call({
    String? billingAddressCity,
    String? billingAddressCountry,
    String? billingAddressLine1,
    String? billingAddressLine2,
    String? billingAddressPostalCode,
    String? billingAddressState,
    String? billingEmail,
    String? billingName,
    String? billingPhone,
    String? cardBrand,
    String? cardCountry,
    String? cardLast4,
    String? createdAt,
    int? customerId,
    String? displayName,
    String? id,
    bool? isActive,
    bool? isDefault,
    String? stripePaymentMethodId,
    String? updatedAt,
    String? userId,
    String? $__typename,
  }) => _res;
}
