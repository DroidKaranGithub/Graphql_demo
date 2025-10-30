import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$FanUnFavouriteInfluencer {
  factory Variables$Mutation$FanUnFavouriteInfluencer({
    required String influencerId,
  }) => Variables$Mutation$FanUnFavouriteInfluencer._({
    'influencerId': influencerId,
  });

  Variables$Mutation$FanUnFavouriteInfluencer._(this._$data);

  factory Variables$Mutation$FanUnFavouriteInfluencer.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$influencerId = data['influencerId'];
    result$data['influencerId'] = l$influencerId as String;
    return Variables$Mutation$FanUnFavouriteInfluencer._(result$data);
  }

  Map<String, dynamic> _$data;

  String get influencerId => _$data['influencerId'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$influencerId = influencerId;
    result$data['influencerId'] = l$influencerId;
    return result$data;
  }

  CopyWith$Variables$Mutation$FanUnFavouriteInfluencer<
    Variables$Mutation$FanUnFavouriteInfluencer
  >
  get copyWith =>
      CopyWith$Variables$Mutation$FanUnFavouriteInfluencer(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$FanUnFavouriteInfluencer ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$influencerId = influencerId;
    final lOther$influencerId = other.influencerId;
    if (l$influencerId != lOther$influencerId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$influencerId = influencerId;
    return Object.hashAll([l$influencerId]);
  }
}

abstract class CopyWith$Variables$Mutation$FanUnFavouriteInfluencer<TRes> {
  factory CopyWith$Variables$Mutation$FanUnFavouriteInfluencer(
    Variables$Mutation$FanUnFavouriteInfluencer instance,
    TRes Function(Variables$Mutation$FanUnFavouriteInfluencer) then,
  ) = _CopyWithImpl$Variables$Mutation$FanUnFavouriteInfluencer;

  factory CopyWith$Variables$Mutation$FanUnFavouriteInfluencer.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$FanUnFavouriteInfluencer;

  TRes call({String? influencerId});
}

class _CopyWithImpl$Variables$Mutation$FanUnFavouriteInfluencer<TRes>
    implements CopyWith$Variables$Mutation$FanUnFavouriteInfluencer<TRes> {
  _CopyWithImpl$Variables$Mutation$FanUnFavouriteInfluencer(
    this._instance,
    this._then,
  );

  final Variables$Mutation$FanUnFavouriteInfluencer _instance;

  final TRes Function(Variables$Mutation$FanUnFavouriteInfluencer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? influencerId = _undefined}) => _then(
    Variables$Mutation$FanUnFavouriteInfluencer._({
      ..._instance._$data,
      if (influencerId != _undefined && influencerId != null)
        'influencerId': (influencerId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$FanUnFavouriteInfluencer<TRes>
    implements CopyWith$Variables$Mutation$FanUnFavouriteInfluencer<TRes> {
  _CopyWithStubImpl$Variables$Mutation$FanUnFavouriteInfluencer(this._res);

  final TRes _res;

  call({String? influencerId}) => _res;
}

class Mutation$FanUnFavouriteInfluencer {
  Mutation$FanUnFavouriteInfluencer({
    required this.fanUnFavouriteInfluencer,
    this.$__typename = 'Mutation',
  });

  factory Mutation$FanUnFavouriteInfluencer.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$fanUnFavouriteInfluencer = json['fanUnFavouriteInfluencer'];
    final l$$__typename = json['__typename'];
    return Mutation$FanUnFavouriteInfluencer(
      fanUnFavouriteInfluencer: l$fanUnFavouriteInfluencer as bool,
      $__typename: l$$__typename as String,
    );
  }

  final bool fanUnFavouriteInfluencer;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$fanUnFavouriteInfluencer = fanUnFavouriteInfluencer;
    resultData['fanUnFavouriteInfluencer'] = l$fanUnFavouriteInfluencer;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$fanUnFavouriteInfluencer = fanUnFavouriteInfluencer;
    final l$$__typename = $__typename;
    return Object.hashAll([l$fanUnFavouriteInfluencer, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$FanUnFavouriteInfluencer ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$fanUnFavouriteInfluencer = fanUnFavouriteInfluencer;
    final lOther$fanUnFavouriteInfluencer = other.fanUnFavouriteInfluencer;
    if (l$fanUnFavouriteInfluencer != lOther$fanUnFavouriteInfluencer) {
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

extension UtilityExtension$Mutation$FanUnFavouriteInfluencer
    on Mutation$FanUnFavouriteInfluencer {
  CopyWith$Mutation$FanUnFavouriteInfluencer<Mutation$FanUnFavouriteInfluencer>
  get copyWith => CopyWith$Mutation$FanUnFavouriteInfluencer(this, (i) => i);
}

abstract class CopyWith$Mutation$FanUnFavouriteInfluencer<TRes> {
  factory CopyWith$Mutation$FanUnFavouriteInfluencer(
    Mutation$FanUnFavouriteInfluencer instance,
    TRes Function(Mutation$FanUnFavouriteInfluencer) then,
  ) = _CopyWithImpl$Mutation$FanUnFavouriteInfluencer;

  factory CopyWith$Mutation$FanUnFavouriteInfluencer.stub(TRes res) =
      _CopyWithStubImpl$Mutation$FanUnFavouriteInfluencer;

  TRes call({bool? fanUnFavouriteInfluencer, String? $__typename});
}

class _CopyWithImpl$Mutation$FanUnFavouriteInfluencer<TRes>
    implements CopyWith$Mutation$FanUnFavouriteInfluencer<TRes> {
  _CopyWithImpl$Mutation$FanUnFavouriteInfluencer(this._instance, this._then);

  final Mutation$FanUnFavouriteInfluencer _instance;

  final TRes Function(Mutation$FanUnFavouriteInfluencer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? fanUnFavouriteInfluencer = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$FanUnFavouriteInfluencer(
      fanUnFavouriteInfluencer:
          fanUnFavouriteInfluencer == _undefined ||
              fanUnFavouriteInfluencer == null
          ? _instance.fanUnFavouriteInfluencer
          : (fanUnFavouriteInfluencer as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$FanUnFavouriteInfluencer<TRes>
    implements CopyWith$Mutation$FanUnFavouriteInfluencer<TRes> {
  _CopyWithStubImpl$Mutation$FanUnFavouriteInfluencer(this._res);

  final TRes _res;

  call({bool? fanUnFavouriteInfluencer, String? $__typename}) => _res;
}

const documentNodeMutationFanUnFavouriteInfluencer = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'FanUnFavouriteInfluencer'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'influencerId')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'fanUnFavouriteInfluencer'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'influencerId'),
                value: VariableNode(name: NameNode(value: 'influencerId')),
              ),
            ],
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
          ),
        ],
      ),
    ),
  ],
);
Mutation$FanUnFavouriteInfluencer _parserFn$Mutation$FanUnFavouriteInfluencer(
  Map<String, dynamic> data,
) => Mutation$FanUnFavouriteInfluencer.fromJson(data);
typedef OnMutationCompleted$Mutation$FanUnFavouriteInfluencer =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$FanUnFavouriteInfluencer?,
    );

class Options$Mutation$FanUnFavouriteInfluencer
    extends graphql.MutationOptions<Mutation$FanUnFavouriteInfluencer> {
  Options$Mutation$FanUnFavouriteInfluencer({
    String? operationName,
    required Variables$Mutation$FanUnFavouriteInfluencer variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$FanUnFavouriteInfluencer? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$FanUnFavouriteInfluencer? onCompleted,
    graphql.OnMutationUpdate<Mutation$FanUnFavouriteInfluencer>? update,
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
                     : _parserFn$Mutation$FanUnFavouriteInfluencer(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationFanUnFavouriteInfluencer,
         parserFn: _parserFn$Mutation$FanUnFavouriteInfluencer,
       );

  final OnMutationCompleted$Mutation$FanUnFavouriteInfluencer?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$FanUnFavouriteInfluencer
    extends graphql.WatchQueryOptions<Mutation$FanUnFavouriteInfluencer> {
  WatchOptions$Mutation$FanUnFavouriteInfluencer({
    String? operationName,
    required Variables$Mutation$FanUnFavouriteInfluencer variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$FanUnFavouriteInfluencer? typedOptimisticResult,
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
         document: documentNodeMutationFanUnFavouriteInfluencer,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$FanUnFavouriteInfluencer,
       );
}

extension ClientExtension$Mutation$FanUnFavouriteInfluencer
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$FanUnFavouriteInfluencer>>
  mutate$FanUnFavouriteInfluencer(
    Options$Mutation$FanUnFavouriteInfluencer options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$FanUnFavouriteInfluencer>
  watchMutation$FanUnFavouriteInfluencer(
    WatchOptions$Mutation$FanUnFavouriteInfluencer options,
  ) => watchMutation(options);
}

class Mutation$FanUnFavouriteInfluencer$HookResult {
  Mutation$FanUnFavouriteInfluencer$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$FanUnFavouriteInfluencer runMutation;

  final graphql.QueryResult<Mutation$FanUnFavouriteInfluencer> result;
}

Mutation$FanUnFavouriteInfluencer$HookResult
useMutation$FanUnFavouriteInfluencer([
  WidgetOptions$Mutation$FanUnFavouriteInfluencer? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$FanUnFavouriteInfluencer(),
  );
  return Mutation$FanUnFavouriteInfluencer$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$FanUnFavouriteInfluencer>
useWatchMutation$FanUnFavouriteInfluencer(
  WatchOptions$Mutation$FanUnFavouriteInfluencer options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$FanUnFavouriteInfluencer
    extends graphql.MutationOptions<Mutation$FanUnFavouriteInfluencer> {
  WidgetOptions$Mutation$FanUnFavouriteInfluencer({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$FanUnFavouriteInfluencer? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$FanUnFavouriteInfluencer? onCompleted,
    graphql.OnMutationUpdate<Mutation$FanUnFavouriteInfluencer>? update,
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
                     : _parserFn$Mutation$FanUnFavouriteInfluencer(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationFanUnFavouriteInfluencer,
         parserFn: _parserFn$Mutation$FanUnFavouriteInfluencer,
       );

  final OnMutationCompleted$Mutation$FanUnFavouriteInfluencer?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$FanUnFavouriteInfluencer =
    graphql.MultiSourceResult<Mutation$FanUnFavouriteInfluencer> Function(
      Variables$Mutation$FanUnFavouriteInfluencer, {
      Object? optimisticResult,
      Mutation$FanUnFavouriteInfluencer? typedOptimisticResult,
    });
typedef Builder$Mutation$FanUnFavouriteInfluencer =
    widgets.Widget Function(
      RunMutation$Mutation$FanUnFavouriteInfluencer,
      graphql.QueryResult<Mutation$FanUnFavouriteInfluencer>?,
    );

class Mutation$FanUnFavouriteInfluencer$Widget
    extends graphql_flutter.Mutation<Mutation$FanUnFavouriteInfluencer> {
  Mutation$FanUnFavouriteInfluencer$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$FanUnFavouriteInfluencer? options,
    required Builder$Mutation$FanUnFavouriteInfluencer builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$FanUnFavouriteInfluencer(),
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
