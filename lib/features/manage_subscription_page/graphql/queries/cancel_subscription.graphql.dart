import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$CancelSubscription {
  factory Variables$Mutation$CancelSubscription({
    required String subscriptionId,
  }) => Variables$Mutation$CancelSubscription._({
    'subscriptionId': subscriptionId,
  });

  Variables$Mutation$CancelSubscription._(this._$data);

  factory Variables$Mutation$CancelSubscription.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$subscriptionId = data['subscriptionId'];
    result$data['subscriptionId'] = l$subscriptionId as String;
    return Variables$Mutation$CancelSubscription._(result$data);
  }

  Map<String, dynamic> _$data;

  String get subscriptionId => _$data['subscriptionId'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$subscriptionId = subscriptionId;
    result$data['subscriptionId'] = l$subscriptionId;
    return result$data;
  }

  CopyWith$Variables$Mutation$CancelSubscription<
    Variables$Mutation$CancelSubscription
  >
  get copyWith =>
      CopyWith$Variables$Mutation$CancelSubscription(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$CancelSubscription ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$subscriptionId = subscriptionId;
    final lOther$subscriptionId = other.subscriptionId;
    if (l$subscriptionId != lOther$subscriptionId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$subscriptionId = subscriptionId;
    return Object.hashAll([l$subscriptionId]);
  }
}

abstract class CopyWith$Variables$Mutation$CancelSubscription<TRes> {
  factory CopyWith$Variables$Mutation$CancelSubscription(
    Variables$Mutation$CancelSubscription instance,
    TRes Function(Variables$Mutation$CancelSubscription) then,
  ) = _CopyWithImpl$Variables$Mutation$CancelSubscription;

  factory CopyWith$Variables$Mutation$CancelSubscription.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$CancelSubscription;

  TRes call({String? subscriptionId});
}

class _CopyWithImpl$Variables$Mutation$CancelSubscription<TRes>
    implements CopyWith$Variables$Mutation$CancelSubscription<TRes> {
  _CopyWithImpl$Variables$Mutation$CancelSubscription(
    this._instance,
    this._then,
  );

  final Variables$Mutation$CancelSubscription _instance;

  final TRes Function(Variables$Mutation$CancelSubscription) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? subscriptionId = _undefined}) => _then(
    Variables$Mutation$CancelSubscription._({
      ..._instance._$data,
      if (subscriptionId != _undefined && subscriptionId != null)
        'subscriptionId': (subscriptionId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$CancelSubscription<TRes>
    implements CopyWith$Variables$Mutation$CancelSubscription<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CancelSubscription(this._res);

  final TRes _res;

  call({String? subscriptionId}) => _res;
}

class Mutation$CancelSubscription {
  Mutation$CancelSubscription({
    required this.cancelSubscription,
    this.$__typename = 'Mutation',
  });

  factory Mutation$CancelSubscription.fromJson(Map<String, dynamic> json) {
    final l$cancelSubscription = json['cancelSubscription'];
    final l$$__typename = json['__typename'];
    return Mutation$CancelSubscription(
      cancelSubscription:
          Mutation$CancelSubscription$cancelSubscription.fromJson(
            l$cancelSubscription as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$CancelSubscription$cancelSubscription cancelSubscription;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$cancelSubscription = cancelSubscription;
    resultData['cancelSubscription'] = l$cancelSubscription.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$cancelSubscription = cancelSubscription;
    final l$$__typename = $__typename;
    return Object.hashAll([l$cancelSubscription, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CancelSubscription ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cancelSubscription = cancelSubscription;
    final lOther$cancelSubscription = other.cancelSubscription;
    if (l$cancelSubscription != lOther$cancelSubscription) {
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

extension UtilityExtension$Mutation$CancelSubscription
    on Mutation$CancelSubscription {
  CopyWith$Mutation$CancelSubscription<Mutation$CancelSubscription>
  get copyWith => CopyWith$Mutation$CancelSubscription(this, (i) => i);
}

abstract class CopyWith$Mutation$CancelSubscription<TRes> {
  factory CopyWith$Mutation$CancelSubscription(
    Mutation$CancelSubscription instance,
    TRes Function(Mutation$CancelSubscription) then,
  ) = _CopyWithImpl$Mutation$CancelSubscription;

  factory CopyWith$Mutation$CancelSubscription.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CancelSubscription;

  TRes call({
    Mutation$CancelSubscription$cancelSubscription? cancelSubscription,
    String? $__typename,
  });
  CopyWith$Mutation$CancelSubscription$cancelSubscription<TRes>
  get cancelSubscription;
}

class _CopyWithImpl$Mutation$CancelSubscription<TRes>
    implements CopyWith$Mutation$CancelSubscription<TRes> {
  _CopyWithImpl$Mutation$CancelSubscription(this._instance, this._then);

  final Mutation$CancelSubscription _instance;

  final TRes Function(Mutation$CancelSubscription) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? cancelSubscription = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CancelSubscription(
      cancelSubscription:
          cancelSubscription == _undefined || cancelSubscription == null
          ? _instance.cancelSubscription
          : (cancelSubscription
                as Mutation$CancelSubscription$cancelSubscription),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CancelSubscription$cancelSubscription<TRes>
  get cancelSubscription {
    final local$cancelSubscription = _instance.cancelSubscription;
    return CopyWith$Mutation$CancelSubscription$cancelSubscription(
      local$cancelSubscription,
      (e) => call(cancelSubscription: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$CancelSubscription<TRes>
    implements CopyWith$Mutation$CancelSubscription<TRes> {
  _CopyWithStubImpl$Mutation$CancelSubscription(this._res);

  final TRes _res;

  call({
    Mutation$CancelSubscription$cancelSubscription? cancelSubscription,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$CancelSubscription$cancelSubscription<TRes>
  get cancelSubscription =>
      CopyWith$Mutation$CancelSubscription$cancelSubscription.stub(_res);
}

const documentNodeMutationCancelSubscription = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'CancelSubscription'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'subscriptionId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'cancelSubscription'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'subscriptionId'),
                value: VariableNode(name: NameNode(value: 'subscriptionId')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'message'),
                ),
                FieldNode(
                  name: NameNode(value: 'subscription'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'autoRenew'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'createdAt'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'endDate'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'id'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'influencerSubPlanId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'isActive'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'remainingDays'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'startDate'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'stripeSubscriptionId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'subscriberUserId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'subscriptionStatus'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'updatedAt'),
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
Mutation$CancelSubscription _parserFn$Mutation$CancelSubscription(
  Map<String, dynamic> data,
) => Mutation$CancelSubscription.fromJson(data);
typedef OnMutationCompleted$Mutation$CancelSubscription =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$CancelSubscription?,
    );

class Options$Mutation$CancelSubscription
    extends graphql.MutationOptions<Mutation$CancelSubscription> {
  Options$Mutation$CancelSubscription({
    String? operationName,
    required Variables$Mutation$CancelSubscription variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CancelSubscription? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CancelSubscription? onCompleted,
    graphql.OnMutationUpdate<Mutation$CancelSubscription>? update,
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
                     : _parserFn$Mutation$CancelSubscription(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCancelSubscription,
         parserFn: _parserFn$Mutation$CancelSubscription,
       );

  final OnMutationCompleted$Mutation$CancelSubscription? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$CancelSubscription
    extends graphql.WatchQueryOptions<Mutation$CancelSubscription> {
  WatchOptions$Mutation$CancelSubscription({
    String? operationName,
    required Variables$Mutation$CancelSubscription variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CancelSubscription? typedOptimisticResult,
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
         document: documentNodeMutationCancelSubscription,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$CancelSubscription,
       );
}

extension ClientExtension$Mutation$CancelSubscription on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$CancelSubscription>>
  mutate$CancelSubscription(
    Options$Mutation$CancelSubscription options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$CancelSubscription>
  watchMutation$CancelSubscription(
    WatchOptions$Mutation$CancelSubscription options,
  ) => watchMutation(options);
}

class Mutation$CancelSubscription$HookResult {
  Mutation$CancelSubscription$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$CancelSubscription runMutation;

  final graphql.QueryResult<Mutation$CancelSubscription> result;
}

Mutation$CancelSubscription$HookResult useMutation$CancelSubscription([
  WidgetOptions$Mutation$CancelSubscription? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$CancelSubscription(),
  );
  return Mutation$CancelSubscription$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$CancelSubscription>
useWatchMutation$CancelSubscription(
  WatchOptions$Mutation$CancelSubscription options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$CancelSubscription
    extends graphql.MutationOptions<Mutation$CancelSubscription> {
  WidgetOptions$Mutation$CancelSubscription({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CancelSubscription? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CancelSubscription? onCompleted,
    graphql.OnMutationUpdate<Mutation$CancelSubscription>? update,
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
                     : _parserFn$Mutation$CancelSubscription(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCancelSubscription,
         parserFn: _parserFn$Mutation$CancelSubscription,
       );

  final OnMutationCompleted$Mutation$CancelSubscription? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$CancelSubscription =
    graphql.MultiSourceResult<Mutation$CancelSubscription> Function(
      Variables$Mutation$CancelSubscription, {
      Object? optimisticResult,
      Mutation$CancelSubscription? typedOptimisticResult,
    });
typedef Builder$Mutation$CancelSubscription =
    widgets.Widget Function(
      RunMutation$Mutation$CancelSubscription,
      graphql.QueryResult<Mutation$CancelSubscription>?,
    );

class Mutation$CancelSubscription$Widget
    extends graphql_flutter.Mutation<Mutation$CancelSubscription> {
  Mutation$CancelSubscription$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$CancelSubscription? options,
    required Builder$Mutation$CancelSubscription builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$CancelSubscription(),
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

class Mutation$CancelSubscription$cancelSubscription {
  Mutation$CancelSubscription$cancelSubscription({
    this.message,
    this.subscription,
    required this.success,
    this.$__typename = 'CancelSubscriptionPayload',
  });

  factory Mutation$CancelSubscription$cancelSubscription.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$subscription = json['subscription'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    return Mutation$CancelSubscription$cancelSubscription(
      message: l$message as String?,
      subscription: l$subscription == null
          ? null
          : Mutation$CancelSubscription$cancelSubscription$subscription.fromJson(
              l$subscription as Map<String, dynamic>,
            ),
      success: l$success as bool,
      $__typename: l$$__typename as String,
    );
  }

  final String? message;

  final Mutation$CancelSubscription$cancelSubscription$subscription?
  subscription;

  final bool success;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$message = message;
    resultData['message'] = l$message;
    final l$subscription = subscription;
    resultData['subscription'] = l$subscription?.toJson();
    final l$success = success;
    resultData['success'] = l$success;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$message = message;
    final l$subscription = subscription;
    final l$success = success;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$message,
      l$subscription,
      l$success,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CancelSubscription$cancelSubscription ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$subscription = subscription;
    final lOther$subscription = other.subscription;
    if (l$subscription != lOther$subscription) {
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

extension UtilityExtension$Mutation$CancelSubscription$cancelSubscription
    on Mutation$CancelSubscription$cancelSubscription {
  CopyWith$Mutation$CancelSubscription$cancelSubscription<
    Mutation$CancelSubscription$cancelSubscription
  >
  get copyWith =>
      CopyWith$Mutation$CancelSubscription$cancelSubscription(this, (i) => i);
}

abstract class CopyWith$Mutation$CancelSubscription$cancelSubscription<TRes> {
  factory CopyWith$Mutation$CancelSubscription$cancelSubscription(
    Mutation$CancelSubscription$cancelSubscription instance,
    TRes Function(Mutation$CancelSubscription$cancelSubscription) then,
  ) = _CopyWithImpl$Mutation$CancelSubscription$cancelSubscription;

  factory CopyWith$Mutation$CancelSubscription$cancelSubscription.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$CancelSubscription$cancelSubscription;

  TRes call({
    String? message,
    Mutation$CancelSubscription$cancelSubscription$subscription? subscription,
    bool? success,
    String? $__typename,
  });
  CopyWith$Mutation$CancelSubscription$cancelSubscription$subscription<TRes>
  get subscription;
}

class _CopyWithImpl$Mutation$CancelSubscription$cancelSubscription<TRes>
    implements CopyWith$Mutation$CancelSubscription$cancelSubscription<TRes> {
  _CopyWithImpl$Mutation$CancelSubscription$cancelSubscription(
    this._instance,
    this._then,
  );

  final Mutation$CancelSubscription$cancelSubscription _instance;

  final TRes Function(Mutation$CancelSubscription$cancelSubscription) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? subscription = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CancelSubscription$cancelSubscription(
      message: message == _undefined ? _instance.message : (message as String?),
      subscription: subscription == _undefined
          ? _instance.subscription
          : (subscription
                as Mutation$CancelSubscription$cancelSubscription$subscription?),
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CancelSubscription$cancelSubscription$subscription<TRes>
  get subscription {
    final local$subscription = _instance.subscription;
    return local$subscription == null
        ? CopyWith$Mutation$CancelSubscription$cancelSubscription$subscription.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$CancelSubscription$cancelSubscription$subscription(
            local$subscription,
            (e) => call(subscription: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$CancelSubscription$cancelSubscription<TRes>
    implements CopyWith$Mutation$CancelSubscription$cancelSubscription<TRes> {
  _CopyWithStubImpl$Mutation$CancelSubscription$cancelSubscription(this._res);

  final TRes _res;

  call({
    String? message,
    Mutation$CancelSubscription$cancelSubscription$subscription? subscription,
    bool? success,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$CancelSubscription$cancelSubscription$subscription<TRes>
  get subscription =>
      CopyWith$Mutation$CancelSubscription$cancelSubscription$subscription.stub(
        _res,
      );
}

class Mutation$CancelSubscription$cancelSubscription$subscription {
  Mutation$CancelSubscription$cancelSubscription$subscription({
    this.autoRenew,
    this.createdAt,
    this.endDate,
    required this.id,
    this.influencerSubPlanId,
    this.isActive,
    this.remainingDays,
    this.startDate,
    this.stripeSubscriptionId,
    this.subscriberUserId,
    this.subscriptionStatus,
    this.updatedAt,
    this.$__typename = 'Subscription',
  });

  factory Mutation$CancelSubscription$cancelSubscription$subscription.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$autoRenew = json['autoRenew'];
    final l$createdAt = json['createdAt'];
    final l$endDate = json['endDate'];
    final l$id = json['id'];
    final l$influencerSubPlanId = json['influencerSubPlanId'];
    final l$isActive = json['isActive'];
    final l$remainingDays = json['remainingDays'];
    final l$startDate = json['startDate'];
    final l$stripeSubscriptionId = json['stripeSubscriptionId'];
    final l$subscriberUserId = json['subscriberUserId'];
    final l$subscriptionStatus = json['subscriptionStatus'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Mutation$CancelSubscription$cancelSubscription$subscription(
      autoRenew: l$autoRenew as bool?,
      createdAt: l$createdAt as String?,
      endDate: l$endDate as String?,
      id: l$id as String,
      influencerSubPlanId: l$influencerSubPlanId as String?,
      isActive: l$isActive as bool?,
      remainingDays: l$remainingDays as int?,
      startDate: l$startDate as String?,
      stripeSubscriptionId: l$stripeSubscriptionId as String?,
      subscriberUserId: l$subscriberUserId as String?,
      subscriptionStatus: l$subscriptionStatus as String?,
      updatedAt: l$updatedAt as String?,
      $__typename: l$$__typename as String,
    );
  }

  final bool? autoRenew;

  final String? createdAt;

  final String? endDate;

  final String id;

  final String? influencerSubPlanId;

  final bool? isActive;

  final int? remainingDays;

  final String? startDate;

  final String? stripeSubscriptionId;

  final String? subscriberUserId;

  final String? subscriptionStatus;

  final String? updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$autoRenew = autoRenew;
    resultData['autoRenew'] = l$autoRenew;
    final l$createdAt = createdAt;
    resultData['createdAt'] = l$createdAt;
    final l$endDate = endDate;
    resultData['endDate'] = l$endDate;
    final l$id = id;
    resultData['id'] = l$id;
    final l$influencerSubPlanId = influencerSubPlanId;
    resultData['influencerSubPlanId'] = l$influencerSubPlanId;
    final l$isActive = isActive;
    resultData['isActive'] = l$isActive;
    final l$remainingDays = remainingDays;
    resultData['remainingDays'] = l$remainingDays;
    final l$startDate = startDate;
    resultData['startDate'] = l$startDate;
    final l$stripeSubscriptionId = stripeSubscriptionId;
    resultData['stripeSubscriptionId'] = l$stripeSubscriptionId;
    final l$subscriberUserId = subscriberUserId;
    resultData['subscriberUserId'] = l$subscriberUserId;
    final l$subscriptionStatus = subscriptionStatus;
    resultData['subscriptionStatus'] = l$subscriptionStatus;
    final l$updatedAt = updatedAt;
    resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$autoRenew = autoRenew;
    final l$createdAt = createdAt;
    final l$endDate = endDate;
    final l$id = id;
    final l$influencerSubPlanId = influencerSubPlanId;
    final l$isActive = isActive;
    final l$remainingDays = remainingDays;
    final l$startDate = startDate;
    final l$stripeSubscriptionId = stripeSubscriptionId;
    final l$subscriberUserId = subscriberUserId;
    final l$subscriptionStatus = subscriptionStatus;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$autoRenew,
      l$createdAt,
      l$endDate,
      l$id,
      l$influencerSubPlanId,
      l$isActive,
      l$remainingDays,
      l$startDate,
      l$stripeSubscriptionId,
      l$subscriberUserId,
      l$subscriptionStatus,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CancelSubscription$cancelSubscription$subscription ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$autoRenew = autoRenew;
    final lOther$autoRenew = other.autoRenew;
    if (l$autoRenew != lOther$autoRenew) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$endDate = endDate;
    final lOther$endDate = other.endDate;
    if (l$endDate != lOther$endDate) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$influencerSubPlanId = influencerSubPlanId;
    final lOther$influencerSubPlanId = other.influencerSubPlanId;
    if (l$influencerSubPlanId != lOther$influencerSubPlanId) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (l$isActive != lOther$isActive) {
      return false;
    }
    final l$remainingDays = remainingDays;
    final lOther$remainingDays = other.remainingDays;
    if (l$remainingDays != lOther$remainingDays) {
      return false;
    }
    final l$startDate = startDate;
    final lOther$startDate = other.startDate;
    if (l$startDate != lOther$startDate) {
      return false;
    }
    final l$stripeSubscriptionId = stripeSubscriptionId;
    final lOther$stripeSubscriptionId = other.stripeSubscriptionId;
    if (l$stripeSubscriptionId != lOther$stripeSubscriptionId) {
      return false;
    }
    final l$subscriberUserId = subscriberUserId;
    final lOther$subscriberUserId = other.subscriberUserId;
    if (l$subscriberUserId != lOther$subscriberUserId) {
      return false;
    }
    final l$subscriptionStatus = subscriptionStatus;
    final lOther$subscriptionStatus = other.subscriptionStatus;
    if (l$subscriptionStatus != lOther$subscriptionStatus) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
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

extension UtilityExtension$Mutation$CancelSubscription$cancelSubscription$subscription
    on Mutation$CancelSubscription$cancelSubscription$subscription {
  CopyWith$Mutation$CancelSubscription$cancelSubscription$subscription<
    Mutation$CancelSubscription$cancelSubscription$subscription
  >
  get copyWith =>
      CopyWith$Mutation$CancelSubscription$cancelSubscription$subscription(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$CancelSubscription$cancelSubscription$subscription<
  TRes
> {
  factory CopyWith$Mutation$CancelSubscription$cancelSubscription$subscription(
    Mutation$CancelSubscription$cancelSubscription$subscription instance,
    TRes Function(Mutation$CancelSubscription$cancelSubscription$subscription)
    then,
  ) = _CopyWithImpl$Mutation$CancelSubscription$cancelSubscription$subscription;

  factory CopyWith$Mutation$CancelSubscription$cancelSubscription$subscription.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$CancelSubscription$cancelSubscription$subscription;

  TRes call({
    bool? autoRenew,
    String? createdAt,
    String? endDate,
    String? id,
    String? influencerSubPlanId,
    bool? isActive,
    int? remainingDays,
    String? startDate,
    String? stripeSubscriptionId,
    String? subscriberUserId,
    String? subscriptionStatus,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$CancelSubscription$cancelSubscription$subscription<
  TRes
>
    implements
        CopyWith$Mutation$CancelSubscription$cancelSubscription$subscription<
          TRes
        > {
  _CopyWithImpl$Mutation$CancelSubscription$cancelSubscription$subscription(
    this._instance,
    this._then,
  );

  final Mutation$CancelSubscription$cancelSubscription$subscription _instance;

  final TRes Function(
    Mutation$CancelSubscription$cancelSubscription$subscription,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? autoRenew = _undefined,
    Object? createdAt = _undefined,
    Object? endDate = _undefined,
    Object? id = _undefined,
    Object? influencerSubPlanId = _undefined,
    Object? isActive = _undefined,
    Object? remainingDays = _undefined,
    Object? startDate = _undefined,
    Object? stripeSubscriptionId = _undefined,
    Object? subscriberUserId = _undefined,
    Object? subscriptionStatus = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CancelSubscription$cancelSubscription$subscription(
      autoRenew: autoRenew == _undefined
          ? _instance.autoRenew
          : (autoRenew as bool?),
      createdAt: createdAt == _undefined
          ? _instance.createdAt
          : (createdAt as String?),
      endDate: endDate == _undefined ? _instance.endDate : (endDate as String?),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      influencerSubPlanId: influencerSubPlanId == _undefined
          ? _instance.influencerSubPlanId
          : (influencerSubPlanId as String?),
      isActive: isActive == _undefined
          ? _instance.isActive
          : (isActive as bool?),
      remainingDays: remainingDays == _undefined
          ? _instance.remainingDays
          : (remainingDays as int?),
      startDate: startDate == _undefined
          ? _instance.startDate
          : (startDate as String?),
      stripeSubscriptionId: stripeSubscriptionId == _undefined
          ? _instance.stripeSubscriptionId
          : (stripeSubscriptionId as String?),
      subscriberUserId: subscriberUserId == _undefined
          ? _instance.subscriberUserId
          : (subscriberUserId as String?),
      subscriptionStatus: subscriptionStatus == _undefined
          ? _instance.subscriptionStatus
          : (subscriptionStatus as String?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$CancelSubscription$cancelSubscription$subscription<
  TRes
>
    implements
        CopyWith$Mutation$CancelSubscription$cancelSubscription$subscription<
          TRes
        > {
  _CopyWithStubImpl$Mutation$CancelSubscription$cancelSubscription$subscription(
    this._res,
  );

  final TRes _res;

  call({
    bool? autoRenew,
    String? createdAt,
    String? endDate,
    String? id,
    String? influencerSubPlanId,
    bool? isActive,
    int? remainingDays,
    String? startDate,
    String? stripeSubscriptionId,
    String? subscriberUserId,
    String? subscriptionStatus,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}
