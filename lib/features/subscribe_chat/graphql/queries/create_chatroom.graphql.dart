import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/subscribe_chat/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$CreateChatroom {
  factory Variables$Mutation$CreateChatroom({
    required Input$CreateChatroomRequest createChatroomRequest,
  }) => Variables$Mutation$CreateChatroom._({
    'createChatroomRequest': createChatroomRequest,
  });

  Variables$Mutation$CreateChatroom._(this._$data);

  factory Variables$Mutation$CreateChatroom.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$createChatroomRequest = data['createChatroomRequest'];
    result$data['createChatroomRequest'] = Input$CreateChatroomRequest.fromJson(
      l$createChatroomRequest as Map<String, dynamic>,
    );
    return Variables$Mutation$CreateChatroom._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CreateChatroomRequest get createChatroomRequest =>
      _$data['createChatroomRequest'] as Input$CreateChatroomRequest;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$createChatroomRequest = createChatroomRequest;
    result$data['createChatroomRequest'] = l$createChatroomRequest.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$CreateChatroom<Variables$Mutation$CreateChatroom>
  get copyWith => CopyWith$Variables$Mutation$CreateChatroom(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$CreateChatroom ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createChatroomRequest = createChatroomRequest;
    final lOther$createChatroomRequest = other.createChatroomRequest;
    if (l$createChatroomRequest != lOther$createChatroomRequest) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$createChatroomRequest = createChatroomRequest;
    return Object.hashAll([l$createChatroomRequest]);
  }
}

abstract class CopyWith$Variables$Mutation$CreateChatroom<TRes> {
  factory CopyWith$Variables$Mutation$CreateChatroom(
    Variables$Mutation$CreateChatroom instance,
    TRes Function(Variables$Mutation$CreateChatroom) then,
  ) = _CopyWithImpl$Variables$Mutation$CreateChatroom;

  factory CopyWith$Variables$Mutation$CreateChatroom.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$CreateChatroom;

  TRes call({Input$CreateChatroomRequest? createChatroomRequest});
}

class _CopyWithImpl$Variables$Mutation$CreateChatroom<TRes>
    implements CopyWith$Variables$Mutation$CreateChatroom<TRes> {
  _CopyWithImpl$Variables$Mutation$CreateChatroom(this._instance, this._then);

  final Variables$Mutation$CreateChatroom _instance;

  final TRes Function(Variables$Mutation$CreateChatroom) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? createChatroomRequest = _undefined}) => _then(
    Variables$Mutation$CreateChatroom._({
      ..._instance._$data,
      if (createChatroomRequest != _undefined && createChatroomRequest != null)
        'createChatroomRequest':
            (createChatroomRequest as Input$CreateChatroomRequest),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$CreateChatroom<TRes>
    implements CopyWith$Variables$Mutation$CreateChatroom<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CreateChatroom(this._res);

  final TRes _res;

  call({Input$CreateChatroomRequest? createChatroomRequest}) => _res;
}

class Mutation$CreateChatroom {
  Mutation$CreateChatroom({
    required this.createChatroom,
    this.$__typename = 'Mutation',
  });

  factory Mutation$CreateChatroom.fromJson(Map<String, dynamic> json) {
    final l$createChatroom = json['createChatroom'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateChatroom(
      createChatroom: Mutation$CreateChatroom$createChatroom.fromJson(
        l$createChatroom as Map<String, dynamic>,
      ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$CreateChatroom$createChatroom createChatroom;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$createChatroom = createChatroom;
    resultData['createChatroom'] = l$createChatroom.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$createChatroom = createChatroom;
    final l$$__typename = $__typename;
    return Object.hashAll([l$createChatroom, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreateChatroom || runtimeType != other.runtimeType) {
      return false;
    }
    final l$createChatroom = createChatroom;
    final lOther$createChatroom = other.createChatroom;
    if (l$createChatroom != lOther$createChatroom) {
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

extension UtilityExtension$Mutation$CreateChatroom on Mutation$CreateChatroom {
  CopyWith$Mutation$CreateChatroom<Mutation$CreateChatroom> get copyWith =>
      CopyWith$Mutation$CreateChatroom(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateChatroom<TRes> {
  factory CopyWith$Mutation$CreateChatroom(
    Mutation$CreateChatroom instance,
    TRes Function(Mutation$CreateChatroom) then,
  ) = _CopyWithImpl$Mutation$CreateChatroom;

  factory CopyWith$Mutation$CreateChatroom.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateChatroom;

  TRes call({
    Mutation$CreateChatroom$createChatroom? createChatroom,
    String? $__typename,
  });
  CopyWith$Mutation$CreateChatroom$createChatroom<TRes> get createChatroom;
}

class _CopyWithImpl$Mutation$CreateChatroom<TRes>
    implements CopyWith$Mutation$CreateChatroom<TRes> {
  _CopyWithImpl$Mutation$CreateChatroom(this._instance, this._then);

  final Mutation$CreateChatroom _instance;

  final TRes Function(Mutation$CreateChatroom) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createChatroom = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateChatroom(
      createChatroom: createChatroom == _undefined || createChatroom == null
          ? _instance.createChatroom
          : (createChatroom as Mutation$CreateChatroom$createChatroom),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CreateChatroom$createChatroom<TRes> get createChatroom {
    final local$createChatroom = _instance.createChatroom;
    return CopyWith$Mutation$CreateChatroom$createChatroom(
      local$createChatroom,
      (e) => call(createChatroom: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$CreateChatroom<TRes>
    implements CopyWith$Mutation$CreateChatroom<TRes> {
  _CopyWithStubImpl$Mutation$CreateChatroom(this._res);

  final TRes _res;

  call({
    Mutation$CreateChatroom$createChatroom? createChatroom,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$CreateChatroom$createChatroom<TRes> get createChatroom =>
      CopyWith$Mutation$CreateChatroom$createChatroom.stub(_res);
}

const documentNodeMutationCreateChatroom = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'CreateChatroom'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(
            name: NameNode(value: 'createChatroomRequest'),
          ),
          type: NamedTypeNode(
            name: NameNode(value: 'CreateChatroomRequest'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'createChatroom'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'createChatroomRequest'),
                value: VariableNode(
                  name: NameNode(value: 'createChatroomRequest'),
                ),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'error'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'code'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'httpStatus'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'message'),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'id'),
                ),
                FieldNode(
                  name: NameNode(value: 'status'),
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
Mutation$CreateChatroom _parserFn$Mutation$CreateChatroom(
  Map<String, dynamic> data,
) => Mutation$CreateChatroom.fromJson(data);
typedef OnMutationCompleted$Mutation$CreateChatroom =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$CreateChatroom?);

class Options$Mutation$CreateChatroom
    extends graphql.MutationOptions<Mutation$CreateChatroom> {
  Options$Mutation$CreateChatroom({
    String? operationName,
    required Variables$Mutation$CreateChatroom variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateChatroom? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateChatroom? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateChatroom>? update,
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
                 data == null ? null : _parserFn$Mutation$CreateChatroom(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateChatroom,
         parserFn: _parserFn$Mutation$CreateChatroom,
       );

  final OnMutationCompleted$Mutation$CreateChatroom? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$CreateChatroom
    extends graphql.WatchQueryOptions<Mutation$CreateChatroom> {
  WatchOptions$Mutation$CreateChatroom({
    String? operationName,
    required Variables$Mutation$CreateChatroom variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateChatroom? typedOptimisticResult,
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
         document: documentNodeMutationCreateChatroom,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$CreateChatroom,
       );
}

extension ClientExtension$Mutation$CreateChatroom on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$CreateChatroom>> mutate$CreateChatroom(
    Options$Mutation$CreateChatroom options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$CreateChatroom> watchMutation$CreateChatroom(
    WatchOptions$Mutation$CreateChatroom options,
  ) => watchMutation(options);
}

class Mutation$CreateChatroom$HookResult {
  Mutation$CreateChatroom$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$CreateChatroom runMutation;

  final graphql.QueryResult<Mutation$CreateChatroom> result;
}

Mutation$CreateChatroom$HookResult useMutation$CreateChatroom([
  WidgetOptions$Mutation$CreateChatroom? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$CreateChatroom(),
  );
  return Mutation$CreateChatroom$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$CreateChatroom>
useWatchMutation$CreateChatroom(WatchOptions$Mutation$CreateChatroom options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$CreateChatroom
    extends graphql.MutationOptions<Mutation$CreateChatroom> {
  WidgetOptions$Mutation$CreateChatroom({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateChatroom? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateChatroom? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateChatroom>? update,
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
                 data == null ? null : _parserFn$Mutation$CreateChatroom(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateChatroom,
         parserFn: _parserFn$Mutation$CreateChatroom,
       );

  final OnMutationCompleted$Mutation$CreateChatroom? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$CreateChatroom =
    graphql.MultiSourceResult<Mutation$CreateChatroom> Function(
      Variables$Mutation$CreateChatroom, {
      Object? optimisticResult,
      Mutation$CreateChatroom? typedOptimisticResult,
    });
typedef Builder$Mutation$CreateChatroom =
    widgets.Widget Function(
      RunMutation$Mutation$CreateChatroom,
      graphql.QueryResult<Mutation$CreateChatroom>?,
    );

class Mutation$CreateChatroom$Widget
    extends graphql_flutter.Mutation<Mutation$CreateChatroom> {
  Mutation$CreateChatroom$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$CreateChatroom? options,
    required Builder$Mutation$CreateChatroom builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$CreateChatroom(),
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

class Mutation$CreateChatroom$createChatroom {
  Mutation$CreateChatroom$createChatroom({
    this.error,
    this.id,
    required this.status,
    this.$__typename = 'CreateChatroomPayload',
  });

  factory Mutation$CreateChatroom$createChatroom.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$error = json['error'];
    final l$id = json['id'];
    final l$status = json['status'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateChatroom$createChatroom(
      error: l$error == null
          ? null
          : Mutation$CreateChatroom$createChatroom$error.fromJson(
              l$error as Map<String, dynamic>,
            ),
      id: l$id as String?,
      status: l$status as String,
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$CreateChatroom$createChatroom$error? error;

  final String? id;

  final String status;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$error = error;
    resultData['error'] = l$error?.toJson();
    final l$id = id;
    resultData['id'] = l$id;
    final l$status = status;
    resultData['status'] = l$status;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$error = error;
    final l$id = id;
    final l$status = status;
    final l$$__typename = $__typename;
    return Object.hashAll([l$error, l$id, l$status, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreateChatroom$createChatroom ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$error = error;
    final lOther$error = other.error;
    if (l$error != lOther$error) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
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

extension UtilityExtension$Mutation$CreateChatroom$createChatroom
    on Mutation$CreateChatroom$createChatroom {
  CopyWith$Mutation$CreateChatroom$createChatroom<
    Mutation$CreateChatroom$createChatroom
  >
  get copyWith =>
      CopyWith$Mutation$CreateChatroom$createChatroom(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateChatroom$createChatroom<TRes> {
  factory CopyWith$Mutation$CreateChatroom$createChatroom(
    Mutation$CreateChatroom$createChatroom instance,
    TRes Function(Mutation$CreateChatroom$createChatroom) then,
  ) = _CopyWithImpl$Mutation$CreateChatroom$createChatroom;

  factory CopyWith$Mutation$CreateChatroom$createChatroom.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateChatroom$createChatroom;

  TRes call({
    Mutation$CreateChatroom$createChatroom$error? error,
    String? id,
    String? status,
    String? $__typename,
  });
  CopyWith$Mutation$CreateChatroom$createChatroom$error<TRes> get error;
}

class _CopyWithImpl$Mutation$CreateChatroom$createChatroom<TRes>
    implements CopyWith$Mutation$CreateChatroom$createChatroom<TRes> {
  _CopyWithImpl$Mutation$CreateChatroom$createChatroom(
    this._instance,
    this._then,
  );

  final Mutation$CreateChatroom$createChatroom _instance;

  final TRes Function(Mutation$CreateChatroom$createChatroom) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? error = _undefined,
    Object? id = _undefined,
    Object? status = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateChatroom$createChatroom(
      error: error == _undefined
          ? _instance.error
          : (error as Mutation$CreateChatroom$createChatroom$error?),
      id: id == _undefined ? _instance.id : (id as String?),
      status: status == _undefined || status == null
          ? _instance.status
          : (status as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CreateChatroom$createChatroom$error<TRes> get error {
    final local$error = _instance.error;
    return local$error == null
        ? CopyWith$Mutation$CreateChatroom$createChatroom$error.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$CreateChatroom$createChatroom$error(
            local$error,
            (e) => call(error: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$CreateChatroom$createChatroom<TRes>
    implements CopyWith$Mutation$CreateChatroom$createChatroom<TRes> {
  _CopyWithStubImpl$Mutation$CreateChatroom$createChatroom(this._res);

  final TRes _res;

  call({
    Mutation$CreateChatroom$createChatroom$error? error,
    String? id,
    String? status,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$CreateChatroom$createChatroom$error<TRes> get error =>
      CopyWith$Mutation$CreateChatroom$createChatroom$error.stub(_res);
}

class Mutation$CreateChatroom$createChatroom$error {
  Mutation$CreateChatroom$createChatroom$error({
    required this.code,
    required this.httpStatus,
    required this.message,
    this.$__typename = 'Error',
  });

  factory Mutation$CreateChatroom$createChatroom$error.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$code = json['code'];
    final l$httpStatus = json['httpStatus'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateChatroom$createChatroom$error(
      code: l$code as String,
      httpStatus: l$httpStatus as int,
      message: l$message as String,
      $__typename: l$$__typename as String,
    );
  }

  final String code;

  final int httpStatus;

  final String message;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$code = code;
    resultData['code'] = l$code;
    final l$httpStatus = httpStatus;
    resultData['httpStatus'] = l$httpStatus;
    final l$message = message;
    resultData['message'] = l$message;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$code = code;
    final l$httpStatus = httpStatus;
    final l$message = message;
    final l$$__typename = $__typename;
    return Object.hashAll([l$code, l$httpStatus, l$message, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreateChatroom$createChatroom$error ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$code = code;
    final lOther$code = other.code;
    if (l$code != lOther$code) {
      return false;
    }
    final l$httpStatus = httpStatus;
    final lOther$httpStatus = other.httpStatus;
    if (l$httpStatus != lOther$httpStatus) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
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

extension UtilityExtension$Mutation$CreateChatroom$createChatroom$error
    on Mutation$CreateChatroom$createChatroom$error {
  CopyWith$Mutation$CreateChatroom$createChatroom$error<
    Mutation$CreateChatroom$createChatroom$error
  >
  get copyWith =>
      CopyWith$Mutation$CreateChatroom$createChatroom$error(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateChatroom$createChatroom$error<TRes> {
  factory CopyWith$Mutation$CreateChatroom$createChatroom$error(
    Mutation$CreateChatroom$createChatroom$error instance,
    TRes Function(Mutation$CreateChatroom$createChatroom$error) then,
  ) = _CopyWithImpl$Mutation$CreateChatroom$createChatroom$error;

  factory CopyWith$Mutation$CreateChatroom$createChatroom$error.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateChatroom$createChatroom$error;

  TRes call({
    String? code,
    int? httpStatus,
    String? message,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$CreateChatroom$createChatroom$error<TRes>
    implements CopyWith$Mutation$CreateChatroom$createChatroom$error<TRes> {
  _CopyWithImpl$Mutation$CreateChatroom$createChatroom$error(
    this._instance,
    this._then,
  );

  final Mutation$CreateChatroom$createChatroom$error _instance;

  final TRes Function(Mutation$CreateChatroom$createChatroom$error) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? httpStatus = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateChatroom$createChatroom$error(
      code: code == _undefined || code == null
          ? _instance.code
          : (code as String),
      httpStatus: httpStatus == _undefined || httpStatus == null
          ? _instance.httpStatus
          : (httpStatus as int),
      message: message == _undefined || message == null
          ? _instance.message
          : (message as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$CreateChatroom$createChatroom$error<TRes>
    implements CopyWith$Mutation$CreateChatroom$createChatroom$error<TRes> {
  _CopyWithStubImpl$Mutation$CreateChatroom$createChatroom$error(this._res);

  final TRes _res;

  call({String? code, int? httpStatus, String? message, String? $__typename}) =>
      _res;
}
