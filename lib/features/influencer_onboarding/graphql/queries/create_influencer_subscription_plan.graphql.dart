import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$CreateInfluencerSubscriptionPlan {
  factory Variables$Mutation$CreateInfluencerSubscriptionPlan({
    required Input$CreateInfluencerSubscriptionPlanInput input,
  }) =>
      Variables$Mutation$CreateInfluencerSubscriptionPlan._({'input': input});

  Variables$Mutation$CreateInfluencerSubscriptionPlan._(this._$data);

  factory Variables$Mutation$CreateInfluencerSubscriptionPlan.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$CreateInfluencerSubscriptionPlanInput.fromJson(
      l$input as Map<String, dynamic>,
    );
    return Variables$Mutation$CreateInfluencerSubscriptionPlan._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CreateInfluencerSubscriptionPlanInput get input =>
      _$data['input'] as Input$CreateInfluencerSubscriptionPlanInput;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$CreateInfluencerSubscriptionPlan<
    Variables$Mutation$CreateInfluencerSubscriptionPlan
  >
  get copyWith => CopyWith$Variables$Mutation$CreateInfluencerSubscriptionPlan(
    this,
    (i) => i,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$CreateInfluencerSubscriptionPlan ||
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

abstract class CopyWith$Variables$Mutation$CreateInfluencerSubscriptionPlan<
  TRes
> {
  factory CopyWith$Variables$Mutation$CreateInfluencerSubscriptionPlan(
    Variables$Mutation$CreateInfluencerSubscriptionPlan instance,
    TRes Function(Variables$Mutation$CreateInfluencerSubscriptionPlan) then,
  ) = _CopyWithImpl$Variables$Mutation$CreateInfluencerSubscriptionPlan;

  factory CopyWith$Variables$Mutation$CreateInfluencerSubscriptionPlan.stub(
    TRes res,
  ) = _CopyWithStubImpl$Variables$Mutation$CreateInfluencerSubscriptionPlan;

  TRes call({Input$CreateInfluencerSubscriptionPlanInput? input});
}

class _CopyWithImpl$Variables$Mutation$CreateInfluencerSubscriptionPlan<TRes>
    implements
        CopyWith$Variables$Mutation$CreateInfluencerSubscriptionPlan<TRes> {
  _CopyWithImpl$Variables$Mutation$CreateInfluencerSubscriptionPlan(
    this._instance,
    this._then,
  );

  final Variables$Mutation$CreateInfluencerSubscriptionPlan _instance;

  final TRes Function(Variables$Mutation$CreateInfluencerSubscriptionPlan)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$CreateInfluencerSubscriptionPlan._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$CreateInfluencerSubscriptionPlanInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$CreateInfluencerSubscriptionPlan<
  TRes
>
    implements
        CopyWith$Variables$Mutation$CreateInfluencerSubscriptionPlan<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CreateInfluencerSubscriptionPlan(
    this._res,
  );

  final TRes _res;

  call({Input$CreateInfluencerSubscriptionPlanInput? input}) => _res;
}

class Mutation$CreateInfluencerSubscriptionPlan {
  Mutation$CreateInfluencerSubscriptionPlan({
    required this.createInfluencerSubscriptionPlan,
    this.$__typename = 'Mutation',
  });

  factory Mutation$CreateInfluencerSubscriptionPlan.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$createInfluencerSubscriptionPlan =
        json['createInfluencerSubscriptionPlan'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateInfluencerSubscriptionPlan(
      createInfluencerSubscriptionPlan:
          Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan.fromJson(
            l$createInfluencerSubscriptionPlan as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan
  createInfluencerSubscriptionPlan;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$createInfluencerSubscriptionPlan = createInfluencerSubscriptionPlan;
    resultData['createInfluencerSubscriptionPlan'] =
        l$createInfluencerSubscriptionPlan.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$createInfluencerSubscriptionPlan = createInfluencerSubscriptionPlan;
    final l$$__typename = $__typename;
    return Object.hashAll([l$createInfluencerSubscriptionPlan, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreateInfluencerSubscriptionPlan ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createInfluencerSubscriptionPlan = createInfluencerSubscriptionPlan;
    final lOther$createInfluencerSubscriptionPlan =
        other.createInfluencerSubscriptionPlan;
    if (l$createInfluencerSubscriptionPlan !=
        lOther$createInfluencerSubscriptionPlan) {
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

extension UtilityExtension$Mutation$CreateInfluencerSubscriptionPlan
    on Mutation$CreateInfluencerSubscriptionPlan {
  CopyWith$Mutation$CreateInfluencerSubscriptionPlan<
    Mutation$CreateInfluencerSubscriptionPlan
  >
  get copyWith =>
      CopyWith$Mutation$CreateInfluencerSubscriptionPlan(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateInfluencerSubscriptionPlan<TRes> {
  factory CopyWith$Mutation$CreateInfluencerSubscriptionPlan(
    Mutation$CreateInfluencerSubscriptionPlan instance,
    TRes Function(Mutation$CreateInfluencerSubscriptionPlan) then,
  ) = _CopyWithImpl$Mutation$CreateInfluencerSubscriptionPlan;

  factory CopyWith$Mutation$CreateInfluencerSubscriptionPlan.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateInfluencerSubscriptionPlan;

  TRes call({
    Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan?
    createInfluencerSubscriptionPlan,
    String? $__typename,
  });
  CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan<
    TRes
  >
  get createInfluencerSubscriptionPlan;
}

class _CopyWithImpl$Mutation$CreateInfluencerSubscriptionPlan<TRes>
    implements CopyWith$Mutation$CreateInfluencerSubscriptionPlan<TRes> {
  _CopyWithImpl$Mutation$CreateInfluencerSubscriptionPlan(
    this._instance,
    this._then,
  );

  final Mutation$CreateInfluencerSubscriptionPlan _instance;

  final TRes Function(Mutation$CreateInfluencerSubscriptionPlan) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createInfluencerSubscriptionPlan = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateInfluencerSubscriptionPlan(
      createInfluencerSubscriptionPlan:
          createInfluencerSubscriptionPlan == _undefined ||
              createInfluencerSubscriptionPlan == null
          ? _instance.createInfluencerSubscriptionPlan
          : (createInfluencerSubscriptionPlan
                as Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan<
    TRes
  >
  get createInfluencerSubscriptionPlan {
    final local$createInfluencerSubscriptionPlan =
        _instance.createInfluencerSubscriptionPlan;
    return CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan(
      local$createInfluencerSubscriptionPlan,
      (e) => call(createInfluencerSubscriptionPlan: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$CreateInfluencerSubscriptionPlan<TRes>
    implements CopyWith$Mutation$CreateInfluencerSubscriptionPlan<TRes> {
  _CopyWithStubImpl$Mutation$CreateInfluencerSubscriptionPlan(this._res);

  final TRes _res;

  call({
    Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan?
    createInfluencerSubscriptionPlan,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan<
    TRes
  >
  get createInfluencerSubscriptionPlan =>
      CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan.stub(
        _res,
      );
}

const documentNodeMutationCreateInfluencerSubscriptionPlan = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'CreateInfluencerSubscriptionPlan'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'CreateInfluencerSubscriptionPlanInput'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'createInfluencerSubscriptionPlan'),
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
                  name: NameNode(value: 'plan'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'active'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'createdAt'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'id'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'influencerId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'planAmount'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'planCurrency'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'planFrequency'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'planName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'stripePriceId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'subscriptionPlanId'),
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
Mutation$CreateInfluencerSubscriptionPlan
_parserFn$Mutation$CreateInfluencerSubscriptionPlan(
  Map<String, dynamic> data,
) => Mutation$CreateInfluencerSubscriptionPlan.fromJson(data);
typedef OnMutationCompleted$Mutation$CreateInfluencerSubscriptionPlan =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$CreateInfluencerSubscriptionPlan?,
    );

class Options$Mutation$CreateInfluencerSubscriptionPlan
    extends graphql.MutationOptions<Mutation$CreateInfluencerSubscriptionPlan> {
  Options$Mutation$CreateInfluencerSubscriptionPlan({
    String? operationName,
    required Variables$Mutation$CreateInfluencerSubscriptionPlan variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateInfluencerSubscriptionPlan? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateInfluencerSubscriptionPlan? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateInfluencerSubscriptionPlan>? update,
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
                     : _parserFn$Mutation$CreateInfluencerSubscriptionPlan(
                         data,
                       ),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateInfluencerSubscriptionPlan,
         parserFn: _parserFn$Mutation$CreateInfluencerSubscriptionPlan,
       );

  final OnMutationCompleted$Mutation$CreateInfluencerSubscriptionPlan?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$CreateInfluencerSubscriptionPlan
    extends
        graphql.WatchQueryOptions<Mutation$CreateInfluencerSubscriptionPlan> {
  WatchOptions$Mutation$CreateInfluencerSubscriptionPlan({
    String? operationName,
    required Variables$Mutation$CreateInfluencerSubscriptionPlan variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateInfluencerSubscriptionPlan? typedOptimisticResult,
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
         document: documentNodeMutationCreateInfluencerSubscriptionPlan,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$CreateInfluencerSubscriptionPlan,
       );
}

extension ClientExtension$Mutation$CreateInfluencerSubscriptionPlan
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$CreateInfluencerSubscriptionPlan>>
  mutate$CreateInfluencerSubscriptionPlan(
    Options$Mutation$CreateInfluencerSubscriptionPlan options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$CreateInfluencerSubscriptionPlan>
  watchMutation$CreateInfluencerSubscriptionPlan(
    WatchOptions$Mutation$CreateInfluencerSubscriptionPlan options,
  ) => watchMutation(options);
}

class Mutation$CreateInfluencerSubscriptionPlan$HookResult {
  Mutation$CreateInfluencerSubscriptionPlan$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$CreateInfluencerSubscriptionPlan runMutation;

  final graphql.QueryResult<Mutation$CreateInfluencerSubscriptionPlan> result;
}

Mutation$CreateInfluencerSubscriptionPlan$HookResult
useMutation$CreateInfluencerSubscriptionPlan([
  WidgetOptions$Mutation$CreateInfluencerSubscriptionPlan? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$CreateInfluencerSubscriptionPlan(),
  );
  return Mutation$CreateInfluencerSubscriptionPlan$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$CreateInfluencerSubscriptionPlan>
useWatchMutation$CreateInfluencerSubscriptionPlan(
  WatchOptions$Mutation$CreateInfluencerSubscriptionPlan options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$CreateInfluencerSubscriptionPlan
    extends graphql.MutationOptions<Mutation$CreateInfluencerSubscriptionPlan> {
  WidgetOptions$Mutation$CreateInfluencerSubscriptionPlan({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateInfluencerSubscriptionPlan? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateInfluencerSubscriptionPlan? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateInfluencerSubscriptionPlan>? update,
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
                     : _parserFn$Mutation$CreateInfluencerSubscriptionPlan(
                         data,
                       ),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateInfluencerSubscriptionPlan,
         parserFn: _parserFn$Mutation$CreateInfluencerSubscriptionPlan,
       );

  final OnMutationCompleted$Mutation$CreateInfluencerSubscriptionPlan?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$CreateInfluencerSubscriptionPlan =
    graphql.MultiSourceResult<Mutation$CreateInfluencerSubscriptionPlan>
    Function(
      Variables$Mutation$CreateInfluencerSubscriptionPlan, {
      Object? optimisticResult,
      Mutation$CreateInfluencerSubscriptionPlan? typedOptimisticResult,
    });
typedef Builder$Mutation$CreateInfluencerSubscriptionPlan =
    widgets.Widget Function(
      RunMutation$Mutation$CreateInfluencerSubscriptionPlan,
      graphql.QueryResult<Mutation$CreateInfluencerSubscriptionPlan>?,
    );

class Mutation$CreateInfluencerSubscriptionPlan$Widget
    extends
        graphql_flutter.Mutation<Mutation$CreateInfluencerSubscriptionPlan> {
  Mutation$CreateInfluencerSubscriptionPlan$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$CreateInfluencerSubscriptionPlan? options,
    required Builder$Mutation$CreateInfluencerSubscriptionPlan builder,
  }) : super(
         key: key,
         options:
             options ??
             WidgetOptions$Mutation$CreateInfluencerSubscriptionPlan(),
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

class Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan {
  Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan({
    required this.message,
    this.plan,
    required this.success,
    this.$__typename = 'CreateInfluencerSubscriptionPlanResponse',
  });

  factory Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$plan = json['plan'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan(
      message: l$message as String,
      plan: l$plan == null
          ? null
          : Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan.fromJson(
              l$plan as Map<String, dynamic>,
            ),
      success: l$success as bool,
      $__typename: l$$__typename as String,
    );
  }

  final String message;

  final Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan?
  plan;

  final bool success;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$message = message;
    resultData['message'] = l$message;
    final l$plan = plan;
    resultData['plan'] = l$plan?.toJson();
    final l$success = success;
    resultData['success'] = l$success;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$message = message;
    final l$plan = plan;
    final l$success = success;
    final l$$__typename = $__typename;
    return Object.hashAll([l$message, l$plan, l$success, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$plan = plan;
    final lOther$plan = other.plan;
    if (l$plan != lOther$plan) {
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

extension UtilityExtension$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan
    on Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan {
  CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan<
    Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan
  >
  get copyWith =>
      CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan<
  TRes
> {
  factory CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan(
    Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan
    instance,
    TRes Function(
      Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan,
    )
    then,
  ) = _CopyWithImpl$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan;

  factory CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan;

  TRes call({
    String? message,
    Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan?
    plan,
    bool? success,
    String? $__typename,
  });
  CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan<
    TRes
  >
  get plan;
}

class _CopyWithImpl$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan<
  TRes
>
    implements
        CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan<
          TRes
        > {
  _CopyWithImpl$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan(
    this._instance,
    this._then,
  );

  final Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan
  _instance;

  final TRes Function(
    Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? plan = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan(
      message: message == _undefined || message == null
          ? _instance.message
          : (message as String),
      plan: plan == _undefined
          ? _instance.plan
          : (plan
                as Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan?),
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan<
    TRes
  >
  get plan {
    final local$plan = _instance.plan;
    return local$plan == null
        ? CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan(
            local$plan,
            (e) => call(plan: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan<
  TRes
>
    implements
        CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan<
          TRes
        > {
  _CopyWithStubImpl$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan(
    this._res,
  );

  final TRes _res;

  call({
    String? message,
    Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan?
    plan,
    bool? success,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan<
    TRes
  >
  get plan =>
      CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan.stub(
        _res,
      );
}

class Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan {
  Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan({
    required this.active,
    this.createdAt,
    required this.id,
    required this.influencerId,
    required this.planAmount,
    required this.planCurrency,
    required this.planFrequency,
    this.planName,
    this.stripePriceId,
    required this.subscriptionPlanId,
    this.updatedAt,
    this.$__typename = 'InfluencerSubscriptionPlan',
  });

  factory Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$active = json['active'];
    final l$createdAt = json['createdAt'];
    final l$id = json['id'];
    final l$influencerId = json['influencerId'];
    final l$planAmount = json['planAmount'];
    final l$planCurrency = json['planCurrency'];
    final l$planFrequency = json['planFrequency'];
    final l$planName = json['planName'];
    final l$stripePriceId = json['stripePriceId'];
    final l$subscriptionPlanId = json['subscriptionPlanId'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan(
      active: l$active as bool,
      createdAt: l$createdAt as String?,
      id: l$id as String,
      influencerId: l$influencerId as String,
      planAmount: l$planAmount as int,
      planCurrency: l$planCurrency as String,
      planFrequency: l$planFrequency as String,
      planName: l$planName as String?,
      stripePriceId: l$stripePriceId as String?,
      subscriptionPlanId: l$subscriptionPlanId as int,
      updatedAt: l$updatedAt as String?,
      $__typename: l$$__typename as String,
    );
  }

  final bool active;

  final String? createdAt;

  final String id;

  final String influencerId;

  final int planAmount;

  final String planCurrency;

  final String planFrequency;

  final String? planName;

  final String? stripePriceId;

  final int subscriptionPlanId;

  final String? updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$active = active;
    resultData['active'] = l$active;
    final l$createdAt = createdAt;
    resultData['createdAt'] = l$createdAt;
    final l$id = id;
    resultData['id'] = l$id;
    final l$influencerId = influencerId;
    resultData['influencerId'] = l$influencerId;
    final l$planAmount = planAmount;
    resultData['planAmount'] = l$planAmount;
    final l$planCurrency = planCurrency;
    resultData['planCurrency'] = l$planCurrency;
    final l$planFrequency = planFrequency;
    resultData['planFrequency'] = l$planFrequency;
    final l$planName = planName;
    resultData['planName'] = l$planName;
    final l$stripePriceId = stripePriceId;
    resultData['stripePriceId'] = l$stripePriceId;
    final l$subscriptionPlanId = subscriptionPlanId;
    resultData['subscriptionPlanId'] = l$subscriptionPlanId;
    final l$updatedAt = updatedAt;
    resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$active = active;
    final l$createdAt = createdAt;
    final l$id = id;
    final l$influencerId = influencerId;
    final l$planAmount = planAmount;
    final l$planCurrency = planCurrency;
    final l$planFrequency = planFrequency;
    final l$planName = planName;
    final l$stripePriceId = stripePriceId;
    final l$subscriptionPlanId = subscriptionPlanId;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$active,
      l$createdAt,
      l$id,
      l$influencerId,
      l$planAmount,
      l$planCurrency,
      l$planFrequency,
      l$planName,
      l$stripePriceId,
      l$subscriptionPlanId,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$active = active;
    final lOther$active = other.active;
    if (l$active != lOther$active) {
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
    final l$influencerId = influencerId;
    final lOther$influencerId = other.influencerId;
    if (l$influencerId != lOther$influencerId) {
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
    final l$planName = planName;
    final lOther$planName = other.planName;
    if (l$planName != lOther$planName) {
      return false;
    }
    final l$stripePriceId = stripePriceId;
    final lOther$stripePriceId = other.stripePriceId;
    if (l$stripePriceId != lOther$stripePriceId) {
      return false;
    }
    final l$subscriptionPlanId = subscriptionPlanId;
    final lOther$subscriptionPlanId = other.subscriptionPlanId;
    if (l$subscriptionPlanId != lOther$subscriptionPlanId) {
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

extension UtilityExtension$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan
    on
        Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan {
  CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan<
    Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan
  >
  get copyWith =>
      CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan<
  TRes
> {
  factory CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan(
    Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan
    instance,
    TRes Function(
      Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan,
    )
    then,
  ) = _CopyWithImpl$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan;

  factory CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan;

  TRes call({
    bool? active,
    String? createdAt,
    String? id,
    String? influencerId,
    int? planAmount,
    String? planCurrency,
    String? planFrequency,
    String? planName,
    String? stripePriceId,
    int? subscriptionPlanId,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan<
  TRes
>
    implements
        CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan<
          TRes
        > {
  _CopyWithImpl$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan(
    this._instance,
    this._then,
  );

  final Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan
  _instance;

  final TRes Function(
    Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? active = _undefined,
    Object? createdAt = _undefined,
    Object? id = _undefined,
    Object? influencerId = _undefined,
    Object? planAmount = _undefined,
    Object? planCurrency = _undefined,
    Object? planFrequency = _undefined,
    Object? planName = _undefined,
    Object? stripePriceId = _undefined,
    Object? subscriptionPlanId = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan(
      active: active == _undefined || active == null
          ? _instance.active
          : (active as bool),
      createdAt: createdAt == _undefined
          ? _instance.createdAt
          : (createdAt as String?),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      influencerId: influencerId == _undefined || influencerId == null
          ? _instance.influencerId
          : (influencerId as String),
      planAmount: planAmount == _undefined || planAmount == null
          ? _instance.planAmount
          : (planAmount as int),
      planCurrency: planCurrency == _undefined || planCurrency == null
          ? _instance.planCurrency
          : (planCurrency as String),
      planFrequency: planFrequency == _undefined || planFrequency == null
          ? _instance.planFrequency
          : (planFrequency as String),
      planName: planName == _undefined
          ? _instance.planName
          : (planName as String?),
      stripePriceId: stripePriceId == _undefined
          ? _instance.stripePriceId
          : (stripePriceId as String?),
      subscriptionPlanId:
          subscriptionPlanId == _undefined || subscriptionPlanId == null
          ? _instance.subscriptionPlanId
          : (subscriptionPlanId as int),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan<
  TRes
>
    implements
        CopyWith$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan<
          TRes
        > {
  _CopyWithStubImpl$Mutation$CreateInfluencerSubscriptionPlan$createInfluencerSubscriptionPlan$plan(
    this._res,
  );

  final TRes _res;

  call({
    bool? active,
    String? createdAt,
    String? id,
    String? influencerId,
    int? planAmount,
    String? planCurrency,
    String? planFrequency,
    String? planName,
    String? stripePriceId,
    int? subscriptionPlanId,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}
