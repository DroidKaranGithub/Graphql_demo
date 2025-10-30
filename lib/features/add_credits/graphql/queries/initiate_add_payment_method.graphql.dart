import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Mutation$InitiateAddPaymentMethod {
  Mutation$InitiateAddPaymentMethod({
    this.initiateAddPaymentMethod,
    this.$__typename = 'Mutation',
  });

  factory Mutation$InitiateAddPaymentMethod.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$initiateAddPaymentMethod = json['initiateAddPaymentMethod'];
    final l$$__typename = json['__typename'];
    return Mutation$InitiateAddPaymentMethod(
      initiateAddPaymentMethod: l$initiateAddPaymentMethod == null
          ? null
          : Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod.fromJson(
              l$initiateAddPaymentMethod as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod?
  initiateAddPaymentMethod;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$initiateAddPaymentMethod = initiateAddPaymentMethod;
    resultData['initiateAddPaymentMethod'] = l$initiateAddPaymentMethod
        ?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$initiateAddPaymentMethod = initiateAddPaymentMethod;
    final l$$__typename = $__typename;
    return Object.hashAll([l$initiateAddPaymentMethod, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$InitiateAddPaymentMethod ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$initiateAddPaymentMethod = initiateAddPaymentMethod;
    final lOther$initiateAddPaymentMethod = other.initiateAddPaymentMethod;
    if (l$initiateAddPaymentMethod != lOther$initiateAddPaymentMethod) {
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

extension UtilityExtension$Mutation$InitiateAddPaymentMethod
    on Mutation$InitiateAddPaymentMethod {
  CopyWith$Mutation$InitiateAddPaymentMethod<Mutation$InitiateAddPaymentMethod>
  get copyWith => CopyWith$Mutation$InitiateAddPaymentMethod(this, (i) => i);
}

abstract class CopyWith$Mutation$InitiateAddPaymentMethod<TRes> {
  factory CopyWith$Mutation$InitiateAddPaymentMethod(
    Mutation$InitiateAddPaymentMethod instance,
    TRes Function(Mutation$InitiateAddPaymentMethod) then,
  ) = _CopyWithImpl$Mutation$InitiateAddPaymentMethod;

  factory CopyWith$Mutation$InitiateAddPaymentMethod.stub(TRes res) =
      _CopyWithStubImpl$Mutation$InitiateAddPaymentMethod;

  TRes call({
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod?
    initiateAddPaymentMethod,
    String? $__typename,
  });
  CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod<TRes>
  get initiateAddPaymentMethod;
}

class _CopyWithImpl$Mutation$InitiateAddPaymentMethod<TRes>
    implements CopyWith$Mutation$InitiateAddPaymentMethod<TRes> {
  _CopyWithImpl$Mutation$InitiateAddPaymentMethod(this._instance, this._then);

  final Mutation$InitiateAddPaymentMethod _instance;

  final TRes Function(Mutation$InitiateAddPaymentMethod) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? initiateAddPaymentMethod = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$InitiateAddPaymentMethod(
      initiateAddPaymentMethod: initiateAddPaymentMethod == _undefined
          ? _instance.initiateAddPaymentMethod
          : (initiateAddPaymentMethod
                as Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod<TRes>
  get initiateAddPaymentMethod {
    final local$initiateAddPaymentMethod = _instance.initiateAddPaymentMethod;
    return local$initiateAddPaymentMethod == null
        ? CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod(
            local$initiateAddPaymentMethod,
            (e) => call(initiateAddPaymentMethod: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$InitiateAddPaymentMethod<TRes>
    implements CopyWith$Mutation$InitiateAddPaymentMethod<TRes> {
  _CopyWithStubImpl$Mutation$InitiateAddPaymentMethod(this._res);

  final TRes _res;

  call({
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod?
    initiateAddPaymentMethod,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod<TRes>
  get initiateAddPaymentMethod =>
      CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod.stub(
        _res,
      );
}

const documentNodeMutationInitiateAddPaymentMethod = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'InitiateAddPaymentMethod'),
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'initiateAddPaymentMethod'),
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'clientSecret'),
                ),
                FieldNode(
                  name: NameNode(value: 'customer'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'createdAt'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'id'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'paymentMethods'),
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
                        name: NameNode(value: 'stripeCustomerId'),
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
                  name: NameNode(value: 'message'),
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
Mutation$InitiateAddPaymentMethod _parserFn$Mutation$InitiateAddPaymentMethod(
  Map<String, dynamic> data,
) => Mutation$InitiateAddPaymentMethod.fromJson(data);
typedef OnMutationCompleted$Mutation$InitiateAddPaymentMethod =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$InitiateAddPaymentMethod?,
    );

class Options$Mutation$InitiateAddPaymentMethod
    extends graphql.MutationOptions<Mutation$InitiateAddPaymentMethod> {
  Options$Mutation$InitiateAddPaymentMethod({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$InitiateAddPaymentMethod? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$InitiateAddPaymentMethod? onCompleted,
    graphql.OnMutationUpdate<Mutation$InitiateAddPaymentMethod>? update,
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
                     : _parserFn$Mutation$InitiateAddPaymentMethod(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationInitiateAddPaymentMethod,
         parserFn: _parserFn$Mutation$InitiateAddPaymentMethod,
       );

  final OnMutationCompleted$Mutation$InitiateAddPaymentMethod?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$InitiateAddPaymentMethod
    extends graphql.WatchQueryOptions<Mutation$InitiateAddPaymentMethod> {
  WatchOptions$Mutation$InitiateAddPaymentMethod({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$InitiateAddPaymentMethod? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeMutationInitiateAddPaymentMethod,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$InitiateAddPaymentMethod,
       );
}

extension ClientExtension$Mutation$InitiateAddPaymentMethod
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$InitiateAddPaymentMethod>>
  mutate$InitiateAddPaymentMethod([
    Options$Mutation$InitiateAddPaymentMethod? options,
  ]) async =>
      mutate(options ?? Options$Mutation$InitiateAddPaymentMethod());

  graphql.ObservableQuery<Mutation$InitiateAddPaymentMethod>
  watchMutation$InitiateAddPaymentMethod([
    WatchOptions$Mutation$InitiateAddPaymentMethod? options,
  ]) => watchMutation(
    options ?? WatchOptions$Mutation$InitiateAddPaymentMethod(),
  );
}

class Mutation$InitiateAddPaymentMethod$HookResult {
  Mutation$InitiateAddPaymentMethod$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$InitiateAddPaymentMethod runMutation;

  final graphql.QueryResult<Mutation$InitiateAddPaymentMethod> result;
}

Mutation$InitiateAddPaymentMethod$HookResult
useMutation$InitiateAddPaymentMethod([
  WidgetOptions$Mutation$InitiateAddPaymentMethod? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$InitiateAddPaymentMethod(),
  );
  return Mutation$InitiateAddPaymentMethod$HookResult(
    ({optimisticResult, typedOptimisticResult}) => result.runMutation(
      const {},
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$InitiateAddPaymentMethod>
useWatchMutation$InitiateAddPaymentMethod([
  WatchOptions$Mutation$InitiateAddPaymentMethod? options,
]) => graphql_flutter.useWatchMutation(
  options ?? WatchOptions$Mutation$InitiateAddPaymentMethod(),
);

class WidgetOptions$Mutation$InitiateAddPaymentMethod
    extends graphql.MutationOptions<Mutation$InitiateAddPaymentMethod> {
  WidgetOptions$Mutation$InitiateAddPaymentMethod({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$InitiateAddPaymentMethod? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$InitiateAddPaymentMethod? onCompleted,
    graphql.OnMutationUpdate<Mutation$InitiateAddPaymentMethod>? update,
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
                     : _parserFn$Mutation$InitiateAddPaymentMethod(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationInitiateAddPaymentMethod,
         parserFn: _parserFn$Mutation$InitiateAddPaymentMethod,
       );

  final OnMutationCompleted$Mutation$InitiateAddPaymentMethod?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$InitiateAddPaymentMethod =
    graphql.MultiSourceResult<Mutation$InitiateAddPaymentMethod> Function({
      Object? optimisticResult,
      Mutation$InitiateAddPaymentMethod? typedOptimisticResult,
    });
typedef Builder$Mutation$InitiateAddPaymentMethod =
    widgets.Widget Function(
      RunMutation$Mutation$InitiateAddPaymentMethod,
      graphql.QueryResult<Mutation$InitiateAddPaymentMethod>?,
    );

class Mutation$InitiateAddPaymentMethod$Widget
    extends graphql_flutter.Mutation<Mutation$InitiateAddPaymentMethod> {
  Mutation$InitiateAddPaymentMethod$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$InitiateAddPaymentMethod? options,
    required Builder$Mutation$InitiateAddPaymentMethod builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$InitiateAddPaymentMethod(),
         builder: (run, result) => builder(
           ({optimisticResult, typedOptimisticResult}) => run(
             const {},
             optimisticResult:
                 optimisticResult ?? typedOptimisticResult?.toJson(),
           ),
           result,
         ),
       );
}

class Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod {
  Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod({
    this.clientSecret,
    this.customer,
    this.message,
    this.success,
    this.$__typename = 'InitiateAddPaymentMethodPayload',
  });

  factory Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$clientSecret = json['clientSecret'];
    final l$customer = json['customer'];
    final l$message = json['message'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    return Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod(
      clientSecret: l$clientSecret as String?,
      customer: l$customer == null
          ? null
          : Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer.fromJson(
              l$customer as Map<String, dynamic>,
            ),
      message: l$message as String?,
      success: l$success as bool?,
      $__typename: l$$__typename as String,
    );
  }

  final String? clientSecret;

  final Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer?
  customer;

  final String? message;

  final bool? success;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$clientSecret = clientSecret;
    resultData['clientSecret'] = l$clientSecret;
    final l$customer = customer;
    resultData['customer'] = l$customer?.toJson();
    final l$message = message;
    resultData['message'] = l$message;
    final l$success = success;
    resultData['success'] = l$success;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$clientSecret = clientSecret;
    final l$customer = customer;
    final l$message = message;
    final l$success = success;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$clientSecret,
      l$customer,
      l$message,
      l$success,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$clientSecret = clientSecret;
    final lOther$clientSecret = other.clientSecret;
    if (l$clientSecret != lOther$clientSecret) {
      return false;
    }
    final l$customer = customer;
    final lOther$customer = other.customer;
    if (l$customer != lOther$customer) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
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

extension UtilityExtension$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod
    on Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod {
  CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod<
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod
  >
  get copyWith =>
      CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod<
  TRes
> {
  factory CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod(
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod instance,
    TRes Function(Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod)
    then,
  ) = _CopyWithImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod;

  factory CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod;

  TRes call({
    String? clientSecret,
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer?
    customer,
    String? message,
    bool? success,
    String? $__typename,
  });
  CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer<
    TRes
  >
  get customer;
}

class _CopyWithImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod<
  TRes
>
    implements
        CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod<
          TRes
        > {
  _CopyWithImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod(
    this._instance,
    this._then,
  );

  final Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod _instance;

  final TRes Function(
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? clientSecret = _undefined,
    Object? customer = _undefined,
    Object? message = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod(
      clientSecret: clientSecret == _undefined
          ? _instance.clientSecret
          : (clientSecret as String?),
      customer: customer == _undefined
          ? _instance.customer
          : (customer
                as Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer?),
      message: message == _undefined ? _instance.message : (message as String?),
      success: success == _undefined ? _instance.success : (success as bool?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer<
    TRes
  >
  get customer {
    final local$customer = _instance.customer;
    return local$customer == null
        ? CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer(
            local$customer,
            (e) => call(customer: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod<
  TRes
>
    implements
        CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod<
          TRes
        > {
  _CopyWithStubImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod(
    this._res,
  );

  final TRes _res;

  call({
    String? clientSecret,
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer?
    customer,
    String? message,
    bool? success,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer<
    TRes
  >
  get customer =>
      CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer.stub(
        _res,
      );
}

class Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer {
  Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer({
    this.createdAt,
    this.id,
    this.paymentMethods,
    this.stripeCustomerId,
    this.updatedAt,
    this.userId,
    this.$__typename = 'Customer',
  });

  factory Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$createdAt = json['createdAt'];
    final l$id = json['id'];
    final l$paymentMethods = json['paymentMethods'];
    final l$stripeCustomerId = json['stripeCustomerId'];
    final l$updatedAt = json['updatedAt'];
    final l$userId = json['userId'];
    final l$$__typename = json['__typename'];
    return Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer(
      createdAt: l$createdAt as String?,
      id: l$id as String?,
      paymentMethods: (l$paymentMethods as List<dynamic>?)
          ?.map(
            (e) =>
                Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      stripeCustomerId: l$stripeCustomerId as String?,
      updatedAt: l$updatedAt as String?,
      userId: l$userId as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String? createdAt;

  final String? id;

  final List<
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods
  >?
  paymentMethods;

  final String? stripeCustomerId;

  final String? updatedAt;

  final String? userId;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$createdAt = createdAt;
    resultData['createdAt'] = l$createdAt;
    final l$id = id;
    resultData['id'] = l$id;
    final l$paymentMethods = paymentMethods;
    resultData['paymentMethods'] = l$paymentMethods
        ?.map((e) => e.toJson())
        .toList();
    final l$stripeCustomerId = stripeCustomerId;
    resultData['stripeCustomerId'] = l$stripeCustomerId;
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
    final l$createdAt = createdAt;
    final l$id = id;
    final l$paymentMethods = paymentMethods;
    final l$stripeCustomerId = stripeCustomerId;
    final l$updatedAt = updatedAt;
    final l$userId = userId;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$createdAt,
      l$id,
      if (l$paymentMethods == null) null else Object.hashAll(l$paymentMethods.map((v) => v)),
      l$stripeCustomerId,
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
            is! Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$paymentMethods = paymentMethods;
    final lOther$paymentMethods = other.paymentMethods;
    if (l$paymentMethods != null && lOther$paymentMethods != null) {
      if (l$paymentMethods.length != lOther$paymentMethods.length) {
        return false;
      }
      for (var i = 0; i < l$paymentMethods.length; i++) {
        final l$paymentMethods$entry = l$paymentMethods[i];
        final lOther$paymentMethods$entry = lOther$paymentMethods[i];
        if (l$paymentMethods$entry != lOther$paymentMethods$entry) {
          return false;
        }
      }
    } else if (l$paymentMethods != lOther$paymentMethods) {
      return false;
    }
    final l$stripeCustomerId = stripeCustomerId;
    final lOther$stripeCustomerId = other.stripeCustomerId;
    if (l$stripeCustomerId != lOther$stripeCustomerId) {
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

extension UtilityExtension$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer
    on Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer {
  CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer<
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer
  >
  get copyWith =>
      CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer<
  TRes
> {
  factory CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer(
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer
    instance,
    TRes Function(
      Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer,
    )
    then,
  ) = _CopyWithImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer;

  factory CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer;

  TRes call({
    String? createdAt,
    String? id,
    List<
      Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods
    >?
    paymentMethods,
    String? stripeCustomerId,
    String? updatedAt,
    String? userId,
    String? $__typename,
  });
  TRes paymentMethods(
    Iterable<
      Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods
    >?
    Function(
      Iterable<
        CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods<
          Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods
        >
      >?,
    )
    fn,
  );
}

class _CopyWithImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer<
  TRes
>
    implements
        CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer<
          TRes
        > {
  _CopyWithImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer(
    this._instance,
    this._then,
  );

  final Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer
  _instance;

  final TRes Function(
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createdAt = _undefined,
    Object? id = _undefined,
    Object? paymentMethods = _undefined,
    Object? stripeCustomerId = _undefined,
    Object? updatedAt = _undefined,
    Object? userId = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer(
      createdAt: createdAt == _undefined
          ? _instance.createdAt
          : (createdAt as String?),
      id: id == _undefined ? _instance.id : (id as String?),
      paymentMethods: paymentMethods == _undefined
          ? _instance.paymentMethods
          : (paymentMethods
                as List<
                  Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods
                >?),
      stripeCustomerId: stripeCustomerId == _undefined
          ? _instance.stripeCustomerId
          : (stripeCustomerId as String?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      userId: userId == _undefined ? _instance.userId : (userId as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes paymentMethods(
    Iterable<
      Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods
    >?
    Function(
      Iterable<
        CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods<
          Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods
        >
      >?,
    )
    fn,
  ) => call(
    paymentMethods: fn(
      _instance.paymentMethods?.map(
        (e) =>
            CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods(
              e,
              (i) => i,
            ),
      ),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer<
  TRes
>
    implements
        CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer<
          TRes
        > {
  _CopyWithStubImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer(
    this._res,
  );

  final TRes _res;

  call({
    String? createdAt,
    String? id,
    List<
      Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods
    >?
    paymentMethods,
    String? stripeCustomerId,
    String? updatedAt,
    String? userId,
    String? $__typename,
  }) => _res;

  paymentMethods(fn) => _res;
}

class Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods {
  Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods({
    this.billingAddressCity,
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
    required this.createdAt,
    required this.customerId,
    required this.displayName,
    required this.id,
    required this.isActive,
    required this.isDefault,
    required this.stripePaymentMethodId,
    required this.updatedAt,
    required this.userId,
    this.$__typename = 'PaymentMethod',
  });

  factory Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods.fromJson(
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
    return Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods(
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
            is! Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods ||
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

extension UtilityExtension$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods
    on
        Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods {
  CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods<
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods
  >
  get copyWith =>
      CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods<
  TRes
> {
  factory CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods(
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods
    instance,
    TRes Function(
      Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods,
    )
    then,
  ) = _CopyWithImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods;

  factory CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods;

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

class _CopyWithImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods<
  TRes
>
    implements
        CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods<
          TRes
        > {
  _CopyWithImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods(
    this._instance,
    this._then,
  );

  final Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods
  _instance;

  final TRes Function(
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods,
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
    Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods(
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

class _CopyWithStubImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods<
  TRes
>
    implements
        CopyWith$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods<
          TRes
        > {
  _CopyWithStubImpl$Mutation$InitiateAddPaymentMethod$initiateAddPaymentMethod$customer$paymentMethods(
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
