import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/subscribe_chat/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$CreateSubscription {
  factory Variables$Mutation$CreateSubscription({
    required Input$CreateSubscriptionDto input,
  }) => Variables$Mutation$CreateSubscription._({'input': input});

  Variables$Mutation$CreateSubscription._(this._$data);

  factory Variables$Mutation$CreateSubscription.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$CreateSubscriptionDto.fromJson(
      l$input as Map<String, dynamic>,
    );
    return Variables$Mutation$CreateSubscription._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CreateSubscriptionDto get input =>
      _$data['input'] as Input$CreateSubscriptionDto;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$CreateSubscription<
    Variables$Mutation$CreateSubscription
  >
  get copyWith =>
      CopyWith$Variables$Mutation$CreateSubscription(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$CreateSubscription ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$input = input;
    final lOther$input = other.input;
    if (l$input != lOther$input) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$input = input;
    return Object.hashAll([l$input]);
  }
}

abstract class CopyWith$Variables$Mutation$CreateSubscription<TRes> {
  factory CopyWith$Variables$Mutation$CreateSubscription(
    Variables$Mutation$CreateSubscription instance,
    TRes Function(Variables$Mutation$CreateSubscription) then,
  ) = _CopyWithImpl$Variables$Mutation$CreateSubscription;

  factory CopyWith$Variables$Mutation$CreateSubscription.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$CreateSubscription;

  TRes call({Input$CreateSubscriptionDto? input});
}

class _CopyWithImpl$Variables$Mutation$CreateSubscription<TRes>
    implements CopyWith$Variables$Mutation$CreateSubscription<TRes> {
  _CopyWithImpl$Variables$Mutation$CreateSubscription(
    this._instance,
    this._then,
  );

  final Variables$Mutation$CreateSubscription _instance;

  final TRes Function(Variables$Mutation$CreateSubscription) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$CreateSubscription._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$CreateSubscriptionDto),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$CreateSubscription<TRes>
    implements CopyWith$Variables$Mutation$CreateSubscription<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CreateSubscription(this._res);

  final TRes _res;

  call({Input$CreateSubscriptionDto? input}) => _res;
}

class Mutation$CreateSubscription {
  Mutation$CreateSubscription({
    required this.createSubscription,
    this.$__typename = 'Mutation',
  });

  factory Mutation$CreateSubscription.fromJson(Map<String, dynamic> json) {
    final l$createSubscription = json['createSubscription'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateSubscription(
      createSubscription:
          Mutation$CreateSubscription$createSubscription.fromJson(
            l$createSubscription as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$CreateSubscription$createSubscription createSubscription;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$createSubscription = createSubscription;
    resultData['createSubscription'] = l$createSubscription.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$createSubscription = createSubscription;
    final l$$__typename = $__typename;
    return Object.hashAll([l$createSubscription, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreateSubscription ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createSubscription = createSubscription;
    final lOther$createSubscription = other.createSubscription;
    if (l$createSubscription != lOther$createSubscription) {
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

extension UtilityExtension$Mutation$CreateSubscription
    on Mutation$CreateSubscription {
  CopyWith$Mutation$CreateSubscription<Mutation$CreateSubscription>
  get copyWith => CopyWith$Mutation$CreateSubscription(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateSubscription<TRes> {
  factory CopyWith$Mutation$CreateSubscription(
    Mutation$CreateSubscription instance,
    TRes Function(Mutation$CreateSubscription) then,
  ) = _CopyWithImpl$Mutation$CreateSubscription;

  factory CopyWith$Mutation$CreateSubscription.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateSubscription;

  TRes call({
    Mutation$CreateSubscription$createSubscription? createSubscription,
    String? $__typename,
  });
  CopyWith$Mutation$CreateSubscription$createSubscription<TRes>
  get createSubscription;
}

class _CopyWithImpl$Mutation$CreateSubscription<TRes>
    implements CopyWith$Mutation$CreateSubscription<TRes> {
  _CopyWithImpl$Mutation$CreateSubscription(this._instance, this._then);

  final Mutation$CreateSubscription _instance;

  final TRes Function(Mutation$CreateSubscription) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createSubscription = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateSubscription(
      createSubscription:
          createSubscription == _undefined || createSubscription == null
          ? _instance.createSubscription
          : (createSubscription
                as Mutation$CreateSubscription$createSubscription),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CreateSubscription$createSubscription<TRes>
  get createSubscription {
    final local$createSubscription = _instance.createSubscription;
    return CopyWith$Mutation$CreateSubscription$createSubscription(
      local$createSubscription,
      (e) => call(createSubscription: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$CreateSubscription<TRes>
    implements CopyWith$Mutation$CreateSubscription<TRes> {
  _CopyWithStubImpl$Mutation$CreateSubscription(this._res);

  final TRes _res;

  call({
    Mutation$CreateSubscription$createSubscription? createSubscription,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$CreateSubscription$createSubscription<TRes>
  get createSubscription =>
      CopyWith$Mutation$CreateSubscription$createSubscription.stub(_res);
}

const documentNodeMutationCreateSubscription = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'CreateSubscription'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'CreateSubscriptionDto'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'createSubscription'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'input'),
                value: VariableNode(name: NameNode(value: 'input')),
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
Mutation$CreateSubscription _parserFn$Mutation$CreateSubscription(
  Map<String, dynamic> data,
) => Mutation$CreateSubscription.fromJson(data);
typedef OnMutationCompleted$Mutation$CreateSubscription =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$CreateSubscription?,
    );

class Options$Mutation$CreateSubscription
    extends graphql.MutationOptions<Mutation$CreateSubscription> {
  Options$Mutation$CreateSubscription({
    String? operationName,
    required Variables$Mutation$CreateSubscription variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateSubscription? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateSubscription? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateSubscription>? update,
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
                     : _parserFn$Mutation$CreateSubscription(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateSubscription,
         parserFn: _parserFn$Mutation$CreateSubscription,
       );

  final OnMutationCompleted$Mutation$CreateSubscription? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$CreateSubscription
    extends graphql.WatchQueryOptions<Mutation$CreateSubscription> {
  WatchOptions$Mutation$CreateSubscription({
    String? operationName,
    required Variables$Mutation$CreateSubscription variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateSubscription? typedOptimisticResult,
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
         document: documentNodeMutationCreateSubscription,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$CreateSubscription,
       );
}

extension ClientExtension$Mutation$CreateSubscription on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$CreateSubscription>>
  mutate$CreateSubscription(
    Options$Mutation$CreateSubscription options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$CreateSubscription>
  watchMutation$CreateSubscription(
    WatchOptions$Mutation$CreateSubscription options,
  ) => watchMutation(options);
}

class Mutation$CreateSubscription$HookResult {
  Mutation$CreateSubscription$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$CreateSubscription runMutation;

  final graphql.QueryResult<Mutation$CreateSubscription> result;
}

Mutation$CreateSubscription$HookResult useMutation$CreateSubscription([
  WidgetOptions$Mutation$CreateSubscription? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$CreateSubscription(),
  );
  return Mutation$CreateSubscription$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$CreateSubscription>
useWatchMutation$CreateSubscription(
  WatchOptions$Mutation$CreateSubscription options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$CreateSubscription
    extends graphql.MutationOptions<Mutation$CreateSubscription> {
  WidgetOptions$Mutation$CreateSubscription({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateSubscription? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateSubscription? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateSubscription>? update,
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
                     : _parserFn$Mutation$CreateSubscription(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateSubscription,
         parserFn: _parserFn$Mutation$CreateSubscription,
       );

  final OnMutationCompleted$Mutation$CreateSubscription? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$CreateSubscription =
    graphql.MultiSourceResult<Mutation$CreateSubscription> Function(
      Variables$Mutation$CreateSubscription, {
      Object? optimisticResult,
      Mutation$CreateSubscription? typedOptimisticResult,
    });
typedef Builder$Mutation$CreateSubscription =
    widgets.Widget Function(
      RunMutation$Mutation$CreateSubscription,
      graphql.QueryResult<Mutation$CreateSubscription>?,
    );

class Mutation$CreateSubscription$Widget
    extends graphql_flutter.Mutation<Mutation$CreateSubscription> {
  Mutation$CreateSubscription$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$CreateSubscription? options,
    required Builder$Mutation$CreateSubscription builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$CreateSubscription(),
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

class Mutation$CreateSubscription$createSubscription {
  Mutation$CreateSubscription$createSubscription({
    this.message,
    this.subscription,
    required this.success,
    this.$__typename = 'CreateSubscriptionPayload',
  });

  factory Mutation$CreateSubscription$createSubscription.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$subscription = json['subscription'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateSubscription$createSubscription(
      message: l$message as String?,
      subscription: l$subscription == null
          ? null
          : Mutation$CreateSubscription$createSubscription$subscription.fromJson(
              l$subscription as Map<String, dynamic>,
            ),
      success: l$success as bool,
      $__typename: l$$__typename as String,
    );
  }

  final String? message;

  final Mutation$CreateSubscription$createSubscription$subscription?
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
    if (other is! Mutation$CreateSubscription$createSubscription ||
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

extension UtilityExtension$Mutation$CreateSubscription$createSubscription
    on Mutation$CreateSubscription$createSubscription {
  CopyWith$Mutation$CreateSubscription$createSubscription<
    Mutation$CreateSubscription$createSubscription
  >
  get copyWith =>
      CopyWith$Mutation$CreateSubscription$createSubscription(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateSubscription$createSubscription<TRes> {
  factory CopyWith$Mutation$CreateSubscription$createSubscription(
    Mutation$CreateSubscription$createSubscription instance,
    TRes Function(Mutation$CreateSubscription$createSubscription) then,
  ) = _CopyWithImpl$Mutation$CreateSubscription$createSubscription;

  factory CopyWith$Mutation$CreateSubscription$createSubscription.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$CreateSubscription$createSubscription;

  TRes call({
    String? message,
    Mutation$CreateSubscription$createSubscription$subscription? subscription,
    bool? success,
    String? $__typename,
  });
  CopyWith$Mutation$CreateSubscription$createSubscription$subscription<TRes>
  get subscription;
}

class _CopyWithImpl$Mutation$CreateSubscription$createSubscription<TRes>
    implements CopyWith$Mutation$CreateSubscription$createSubscription<TRes> {
  _CopyWithImpl$Mutation$CreateSubscription$createSubscription(
    this._instance,
    this._then,
  );

  final Mutation$CreateSubscription$createSubscription _instance;

  final TRes Function(Mutation$CreateSubscription$createSubscription) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? subscription = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateSubscription$createSubscription(
      message: message == _undefined ? _instance.message : (message as String?),
      subscription: subscription == _undefined
          ? _instance.subscription
          : (subscription
                as Mutation$CreateSubscription$createSubscription$subscription?),
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CreateSubscription$createSubscription$subscription<TRes>
  get subscription {
    final local$subscription = _instance.subscription;
    return local$subscription == null
        ? CopyWith$Mutation$CreateSubscription$createSubscription$subscription.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$CreateSubscription$createSubscription$subscription(
            local$subscription,
            (e) => call(subscription: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$CreateSubscription$createSubscription<TRes>
    implements CopyWith$Mutation$CreateSubscription$createSubscription<TRes> {
  _CopyWithStubImpl$Mutation$CreateSubscription$createSubscription(this._res);

  final TRes _res;

  call({
    String? message,
    Mutation$CreateSubscription$createSubscription$subscription? subscription,
    bool? success,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$CreateSubscription$createSubscription$subscription<TRes>
  get subscription =>
      CopyWith$Mutation$CreateSubscription$createSubscription$subscription.stub(
        _res,
      );
}

class Mutation$CreateSubscription$createSubscription$subscription {
  Mutation$CreateSubscription$createSubscription$subscription({
    required this.autoRenew,
    required this.createdAt,
    required this.endDate,
    required this.id,
    required this.influencerSubPlanId,
    required this.isActive,
    required this.remainingDays,
    required this.startDate,
    required this.stripeSubscriptionId,
    required this.subscriberUserId,
    required this.subscriptionStatus,
    required this.updatedAt,
    this.$__typename = 'Subscription',
  });

  factory Mutation$CreateSubscription$createSubscription$subscription.fromJson(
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
    return Mutation$CreateSubscription$createSubscription$subscription(
      autoRenew: l$autoRenew as bool,
      createdAt: l$createdAt as String,
      endDate: l$endDate as String,
      id: l$id as String,
      influencerSubPlanId: l$influencerSubPlanId as String,
      isActive: l$isActive as bool,
      remainingDays: l$remainingDays as int,
      startDate: l$startDate as String,
      stripeSubscriptionId: l$stripeSubscriptionId as String,
      subscriberUserId: l$subscriberUserId as String,
      subscriptionStatus: l$subscriptionStatus as String,
      updatedAt: l$updatedAt as String,
      $__typename: l$$__typename as String,
    );
  }

  final bool autoRenew;

  final String createdAt;

  final String endDate;

  final String id;

  final String influencerSubPlanId;

  final bool isActive;

  final int remainingDays;

  final String startDate;

  final String stripeSubscriptionId;

  final String subscriberUserId;

  final String subscriptionStatus;

  final String updatedAt;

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
    if (other is! Mutation$CreateSubscription$createSubscription$subscription ||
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

extension UtilityExtension$Mutation$CreateSubscription$createSubscription$subscription
    on Mutation$CreateSubscription$createSubscription$subscription {
  CopyWith$Mutation$CreateSubscription$createSubscription$subscription<
    Mutation$CreateSubscription$createSubscription$subscription
  >
  get copyWith =>
      CopyWith$Mutation$CreateSubscription$createSubscription$subscription(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$CreateSubscription$createSubscription$subscription<
  TRes
> {
  factory CopyWith$Mutation$CreateSubscription$createSubscription$subscription(
    Mutation$CreateSubscription$createSubscription$subscription instance,
    TRes Function(Mutation$CreateSubscription$createSubscription$subscription)
    then,
  ) = _CopyWithImpl$Mutation$CreateSubscription$createSubscription$subscription;

  factory CopyWith$Mutation$CreateSubscription$createSubscription$subscription.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$CreateSubscription$createSubscription$subscription;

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

class _CopyWithImpl$Mutation$CreateSubscription$createSubscription$subscription<
  TRes
>
    implements
        CopyWith$Mutation$CreateSubscription$createSubscription$subscription<
          TRes
        > {
  _CopyWithImpl$Mutation$CreateSubscription$createSubscription$subscription(
    this._instance,
    this._then,
  );

  final Mutation$CreateSubscription$createSubscription$subscription _instance;

  final TRes Function(
    Mutation$CreateSubscription$createSubscription$subscription,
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
    Mutation$CreateSubscription$createSubscription$subscription(
      autoRenew: autoRenew == _undefined || autoRenew == null
          ? _instance.autoRenew
          : (autoRenew as bool),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      endDate: endDate == _undefined || endDate == null
          ? _instance.endDate
          : (endDate as String),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      influencerSubPlanId:
          influencerSubPlanId == _undefined || influencerSubPlanId == null
          ? _instance.influencerSubPlanId
          : (influencerSubPlanId as String),
      isActive: isActive == _undefined || isActive == null
          ? _instance.isActive
          : (isActive as bool),
      remainingDays: remainingDays == _undefined || remainingDays == null
          ? _instance.remainingDays
          : (remainingDays as int),
      startDate: startDate == _undefined || startDate == null
          ? _instance.startDate
          : (startDate as String),
      stripeSubscriptionId:
          stripeSubscriptionId == _undefined || stripeSubscriptionId == null
          ? _instance.stripeSubscriptionId
          : (stripeSubscriptionId as String),
      subscriberUserId:
          subscriberUserId == _undefined || subscriberUserId == null
          ? _instance.subscriberUserId
          : (subscriberUserId as String),
      subscriptionStatus:
          subscriptionStatus == _undefined || subscriptionStatus == null
          ? _instance.subscriptionStatus
          : (subscriptionStatus as String),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$CreateSubscription$createSubscription$subscription<
  TRes
>
    implements
        CopyWith$Mutation$CreateSubscription$createSubscription$subscription<
          TRes
        > {
  _CopyWithStubImpl$Mutation$CreateSubscription$createSubscription$subscription(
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
