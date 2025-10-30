import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$FanFavouriteInfluencer {
  factory Variables$Mutation$FanFavouriteInfluencer({
    required String influencerId,
  }) => Variables$Mutation$FanFavouriteInfluencer._({
    'influencerId': influencerId,
  });

  Variables$Mutation$FanFavouriteInfluencer._(this._$data);

  factory Variables$Mutation$FanFavouriteInfluencer.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$influencerId = data['influencerId'];
    result$data['influencerId'] = l$influencerId as String;
    return Variables$Mutation$FanFavouriteInfluencer._(result$data);
  }

  Map<String, dynamic> _$data;

  String get influencerId => _$data['influencerId'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$influencerId = influencerId;
    result$data['influencerId'] = l$influencerId;
    return result$data;
  }

  CopyWith$Variables$Mutation$FanFavouriteInfluencer<
    Variables$Mutation$FanFavouriteInfluencer
  >
  get copyWith =>
      CopyWith$Variables$Mutation$FanFavouriteInfluencer(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$FanFavouriteInfluencer ||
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

abstract class CopyWith$Variables$Mutation$FanFavouriteInfluencer<TRes> {
  factory CopyWith$Variables$Mutation$FanFavouriteInfluencer(
    Variables$Mutation$FanFavouriteInfluencer instance,
    TRes Function(Variables$Mutation$FanFavouriteInfluencer) then,
  ) = _CopyWithImpl$Variables$Mutation$FanFavouriteInfluencer;

  factory CopyWith$Variables$Mutation$FanFavouriteInfluencer.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$FanFavouriteInfluencer;

  TRes call({String? influencerId});
}

class _CopyWithImpl$Variables$Mutation$FanFavouriteInfluencer<TRes>
    implements CopyWith$Variables$Mutation$FanFavouriteInfluencer<TRes> {
  _CopyWithImpl$Variables$Mutation$FanFavouriteInfluencer(
    this._instance,
    this._then,
  );

  final Variables$Mutation$FanFavouriteInfluencer _instance;

  final TRes Function(Variables$Mutation$FanFavouriteInfluencer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? influencerId = _undefined}) => _then(
    Variables$Mutation$FanFavouriteInfluencer._({
      ..._instance._$data,
      if (influencerId != _undefined && influencerId != null)
        'influencerId': (influencerId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$FanFavouriteInfluencer<TRes>
    implements CopyWith$Variables$Mutation$FanFavouriteInfluencer<TRes> {
  _CopyWithStubImpl$Variables$Mutation$FanFavouriteInfluencer(this._res);

  final TRes _res;

  call({String? influencerId}) => _res;
}

class Mutation$FanFavouriteInfluencer {
  Mutation$FanFavouriteInfluencer({
    required this.fanFavouriteInfluencer,
    this.$__typename = 'Mutation',
  });

  factory Mutation$FanFavouriteInfluencer.fromJson(Map<String, dynamic> json) {
    final l$fanFavouriteInfluencer = json['fanFavouriteInfluencer'];
    final l$$__typename = json['__typename'];
    return Mutation$FanFavouriteInfluencer(
      fanFavouriteInfluencer: l$fanFavouriteInfluencer as bool,
      $__typename: l$$__typename as String,
    );
  }

  final bool fanFavouriteInfluencer;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$fanFavouriteInfluencer = fanFavouriteInfluencer;
    resultData['fanFavouriteInfluencer'] = l$fanFavouriteInfluencer;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$fanFavouriteInfluencer = fanFavouriteInfluencer;
    final l$$__typename = $__typename;
    return Object.hashAll([l$fanFavouriteInfluencer, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$FanFavouriteInfluencer ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$fanFavouriteInfluencer = fanFavouriteInfluencer;
    final lOther$fanFavouriteInfluencer = other.fanFavouriteInfluencer;
    if (l$fanFavouriteInfluencer != lOther$fanFavouriteInfluencer) {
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

extension UtilityExtension$Mutation$FanFavouriteInfluencer
    on Mutation$FanFavouriteInfluencer {
  CopyWith$Mutation$FanFavouriteInfluencer<Mutation$FanFavouriteInfluencer>
  get copyWith => CopyWith$Mutation$FanFavouriteInfluencer(this, (i) => i);
}

abstract class CopyWith$Mutation$FanFavouriteInfluencer<TRes> {
  factory CopyWith$Mutation$FanFavouriteInfluencer(
    Mutation$FanFavouriteInfluencer instance,
    TRes Function(Mutation$FanFavouriteInfluencer) then,
  ) = _CopyWithImpl$Mutation$FanFavouriteInfluencer;

  factory CopyWith$Mutation$FanFavouriteInfluencer.stub(TRes res) =
      _CopyWithStubImpl$Mutation$FanFavouriteInfluencer;

  TRes call({bool? fanFavouriteInfluencer, String? $__typename});
}

class _CopyWithImpl$Mutation$FanFavouriteInfluencer<TRes>
    implements CopyWith$Mutation$FanFavouriteInfluencer<TRes> {
  _CopyWithImpl$Mutation$FanFavouriteInfluencer(this._instance, this._then);

  final Mutation$FanFavouriteInfluencer _instance;

  final TRes Function(Mutation$FanFavouriteInfluencer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? fanFavouriteInfluencer = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$FanFavouriteInfluencer(
      fanFavouriteInfluencer:
          fanFavouriteInfluencer == _undefined || fanFavouriteInfluencer == null
          ? _instance.fanFavouriteInfluencer
          : (fanFavouriteInfluencer as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$FanFavouriteInfluencer<TRes>
    implements CopyWith$Mutation$FanFavouriteInfluencer<TRes> {
  _CopyWithStubImpl$Mutation$FanFavouriteInfluencer(this._res);

  final TRes _res;

  call({bool? fanFavouriteInfluencer, String? $__typename}) => _res;
}

const documentNodeMutationFanFavouriteInfluencer = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'FanFavouriteInfluencer'),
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
            name: NameNode(value: 'fanFavouriteInfluencer'),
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
Mutation$FanFavouriteInfluencer _parserFn$Mutation$FanFavouriteInfluencer(
  Map<String, dynamic> data,
) => Mutation$FanFavouriteInfluencer.fromJson(data);
typedef OnMutationCompleted$Mutation$FanFavouriteInfluencer =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$FanFavouriteInfluencer?,
    );

class Options$Mutation$FanFavouriteInfluencer
    extends graphql.MutationOptions<Mutation$FanFavouriteInfluencer> {
  Options$Mutation$FanFavouriteInfluencer({
    String? operationName,
    required Variables$Mutation$FanFavouriteInfluencer variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$FanFavouriteInfluencer? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$FanFavouriteInfluencer? onCompleted,
    graphql.OnMutationUpdate<Mutation$FanFavouriteInfluencer>? update,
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
                     : _parserFn$Mutation$FanFavouriteInfluencer(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationFanFavouriteInfluencer,
         parserFn: _parserFn$Mutation$FanFavouriteInfluencer,
       );

  final OnMutationCompleted$Mutation$FanFavouriteInfluencer?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$FanFavouriteInfluencer
    extends graphql.WatchQueryOptions<Mutation$FanFavouriteInfluencer> {
  WatchOptions$Mutation$FanFavouriteInfluencer({
    String? operationName,
    required Variables$Mutation$FanFavouriteInfluencer variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$FanFavouriteInfluencer? typedOptimisticResult,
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
         document: documentNodeMutationFanFavouriteInfluencer,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$FanFavouriteInfluencer,
       );
}

extension ClientExtension$Mutation$FanFavouriteInfluencer
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$FanFavouriteInfluencer>>
  mutate$FanFavouriteInfluencer(
    Options$Mutation$FanFavouriteInfluencer options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$FanFavouriteInfluencer>
  watchMutation$FanFavouriteInfluencer(
    WatchOptions$Mutation$FanFavouriteInfluencer options,
  ) => watchMutation(options);
}

class Mutation$FanFavouriteInfluencer$HookResult {
  Mutation$FanFavouriteInfluencer$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$FanFavouriteInfluencer runMutation;

  final graphql.QueryResult<Mutation$FanFavouriteInfluencer> result;
}

Mutation$FanFavouriteInfluencer$HookResult useMutation$FanFavouriteInfluencer([
  WidgetOptions$Mutation$FanFavouriteInfluencer? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$FanFavouriteInfluencer(),
  );
  return Mutation$FanFavouriteInfluencer$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$FanFavouriteInfluencer>
useWatchMutation$FanFavouriteInfluencer(
  WatchOptions$Mutation$FanFavouriteInfluencer options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$FanFavouriteInfluencer
    extends graphql.MutationOptions<Mutation$FanFavouriteInfluencer> {
  WidgetOptions$Mutation$FanFavouriteInfluencer({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$FanFavouriteInfluencer? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$FanFavouriteInfluencer? onCompleted,
    graphql.OnMutationUpdate<Mutation$FanFavouriteInfluencer>? update,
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
                     : _parserFn$Mutation$FanFavouriteInfluencer(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationFanFavouriteInfluencer,
         parserFn: _parserFn$Mutation$FanFavouriteInfluencer,
       );

  final OnMutationCompleted$Mutation$FanFavouriteInfluencer?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$FanFavouriteInfluencer =
    graphql.MultiSourceResult<Mutation$FanFavouriteInfluencer> Function(
      Variables$Mutation$FanFavouriteInfluencer, {
      Object? optimisticResult,
      Mutation$FanFavouriteInfluencer? typedOptimisticResult,
    });
typedef Builder$Mutation$FanFavouriteInfluencer =
    widgets.Widget Function(
      RunMutation$Mutation$FanFavouriteInfluencer,
      graphql.QueryResult<Mutation$FanFavouriteInfluencer>?,
    );

class Mutation$FanFavouriteInfluencer$Widget
    extends graphql_flutter.Mutation<Mutation$FanFavouriteInfluencer> {
  Mutation$FanFavouriteInfluencer$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$FanFavouriteInfluencer? options,
    required Builder$Mutation$FanFavouriteInfluencer builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$FanFavouriteInfluencer(),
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
