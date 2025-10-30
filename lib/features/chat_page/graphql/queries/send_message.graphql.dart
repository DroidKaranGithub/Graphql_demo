import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/chat_page/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$SendMessage {
  factory Variables$Mutation$SendMessage({
    required Input$SendChatMessageRequestDto request,
  }) => Variables$Mutation$SendMessage._({'request': request});

  Variables$Mutation$SendMessage._(this._$data);

  factory Variables$Mutation$SendMessage.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$request = data['request'];
    result$data['request'] = Input$SendChatMessageRequestDto.fromJson(
      l$request as Map<String, dynamic>,
    );
    return Variables$Mutation$SendMessage._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$SendChatMessageRequestDto get request =>
      _$data['request'] as Input$SendChatMessageRequestDto;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$request = request;
    result$data['request'] = l$request.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$SendMessage<Variables$Mutation$SendMessage>
  get copyWith => CopyWith$Variables$Mutation$SendMessage(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$SendMessage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$request = request;
    final lOther$request = other.request;
    if (l$request != lOther$request) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$request = request;
    return Object.hashAll([l$request]);
  }
}

abstract class CopyWith$Variables$Mutation$SendMessage<TRes> {
  factory CopyWith$Variables$Mutation$SendMessage(
    Variables$Mutation$SendMessage instance,
    TRes Function(Variables$Mutation$SendMessage) then,
  ) = _CopyWithImpl$Variables$Mutation$SendMessage;

  factory CopyWith$Variables$Mutation$SendMessage.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$SendMessage;

  TRes call({Input$SendChatMessageRequestDto? request});
}

class _CopyWithImpl$Variables$Mutation$SendMessage<TRes>
    implements CopyWith$Variables$Mutation$SendMessage<TRes> {
  _CopyWithImpl$Variables$Mutation$SendMessage(this._instance, this._then);

  final Variables$Mutation$SendMessage _instance;

  final TRes Function(Variables$Mutation$SendMessage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? request = _undefined}) => _then(
    Variables$Mutation$SendMessage._({
      ..._instance._$data,
      if (request != _undefined && request != null)
        'request': (request as Input$SendChatMessageRequestDto),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$SendMessage<TRes>
    implements CopyWith$Variables$Mutation$SendMessage<TRes> {
  _CopyWithStubImpl$Variables$Mutation$SendMessage(this._res);

  final TRes _res;

  call({Input$SendChatMessageRequestDto? request}) => _res;
}

class Mutation$SendMessage {
  Mutation$SendMessage({
    required this.sendMessage,
    this.$__typename = 'Mutation',
  });

  factory Mutation$SendMessage.fromJson(Map<String, dynamic> json) {
    final l$sendMessage = json['sendMessage'];
    final l$$__typename = json['__typename'];
    return Mutation$SendMessage(
      sendMessage: Mutation$SendMessage$sendMessage.fromJson(
        l$sendMessage as Map<String, dynamic>,
      ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$SendMessage$sendMessage sendMessage;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$sendMessage = sendMessage;
    resultData['sendMessage'] = l$sendMessage.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$sendMessage = sendMessage;
    final l$$__typename = $__typename;
    return Object.hashAll([l$sendMessage, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$SendMessage || runtimeType != other.runtimeType) {
      return false;
    }
    final l$sendMessage = sendMessage;
    final lOther$sendMessage = other.sendMessage;
    if (l$sendMessage != lOther$sendMessage) {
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

extension UtilityExtension$Mutation$SendMessage on Mutation$SendMessage {
  CopyWith$Mutation$SendMessage<Mutation$SendMessage> get copyWith =>
      CopyWith$Mutation$SendMessage(this, (i) => i);
}

abstract class CopyWith$Mutation$SendMessage<TRes> {
  factory CopyWith$Mutation$SendMessage(
    Mutation$SendMessage instance,
    TRes Function(Mutation$SendMessage) then,
  ) = _CopyWithImpl$Mutation$SendMessage;

  factory CopyWith$Mutation$SendMessage.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SendMessage;

  TRes call({
    Mutation$SendMessage$sendMessage? sendMessage,
    String? $__typename,
  });
  CopyWith$Mutation$SendMessage$sendMessage<TRes> get sendMessage;
}

class _CopyWithImpl$Mutation$SendMessage<TRes>
    implements CopyWith$Mutation$SendMessage<TRes> {
  _CopyWithImpl$Mutation$SendMessage(this._instance, this._then);

  final Mutation$SendMessage _instance;

  final TRes Function(Mutation$SendMessage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? sendMessage = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$SendMessage(
      sendMessage: sendMessage == _undefined || sendMessage == null
          ? _instance.sendMessage
          : (sendMessage as Mutation$SendMessage$sendMessage),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$SendMessage$sendMessage<TRes> get sendMessage {
    final local$sendMessage = _instance.sendMessage;
    return CopyWith$Mutation$SendMessage$sendMessage(
      local$sendMessage,
      (e) => call(sendMessage: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$SendMessage<TRes>
    implements CopyWith$Mutation$SendMessage<TRes> {
  _CopyWithStubImpl$Mutation$SendMessage(this._res);

  final TRes _res;

  call({Mutation$SendMessage$sendMessage? sendMessage, String? $__typename}) =>
      _res;

  CopyWith$Mutation$SendMessage$sendMessage<TRes> get sendMessage =>
      CopyWith$Mutation$SendMessage$sendMessage.stub(_res);
}

const documentNodeMutationSendMessage = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'SendMessage'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'request')),
          type: NamedTypeNode(
            name: NameNode(value: 'SendChatMessageRequestDto'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'sendMessage'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'request'),
                value: VariableNode(name: NameNode(value: 'request')),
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
Mutation$SendMessage _parserFn$Mutation$SendMessage(
  Map<String, dynamic> data,
) => Mutation$SendMessage.fromJson(data);
typedef OnMutationCompleted$Mutation$SendMessage =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$SendMessage?);

class Options$Mutation$SendMessage
    extends graphql.MutationOptions<Mutation$SendMessage> {
  Options$Mutation$SendMessage({
    String? operationName,
    required Variables$Mutation$SendMessage variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$SendMessage? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$SendMessage? onCompleted,
    graphql.OnMutationUpdate<Mutation$SendMessage>? update,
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
                 data == null ? null : _parserFn$Mutation$SendMessage(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationSendMessage,
         parserFn: _parserFn$Mutation$SendMessage,
       );

  final OnMutationCompleted$Mutation$SendMessage? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$SendMessage
    extends graphql.WatchQueryOptions<Mutation$SendMessage> {
  WatchOptions$Mutation$SendMessage({
    String? operationName,
    required Variables$Mutation$SendMessage variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$SendMessage? typedOptimisticResult,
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
         document: documentNodeMutationSendMessage,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$SendMessage,
       );
}

extension ClientExtension$Mutation$SendMessage on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$SendMessage>> mutate$SendMessage(
    Options$Mutation$SendMessage options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$SendMessage> watchMutation$SendMessage(
    WatchOptions$Mutation$SendMessage options,
  ) => watchMutation(options);
}

class Mutation$SendMessage$HookResult {
  Mutation$SendMessage$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$SendMessage runMutation;

  final graphql.QueryResult<Mutation$SendMessage> result;
}

Mutation$SendMessage$HookResult useMutation$SendMessage([
  WidgetOptions$Mutation$SendMessage? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$SendMessage(),
  );
  return Mutation$SendMessage$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$SendMessage> useWatchMutation$SendMessage(
  WatchOptions$Mutation$SendMessage options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$SendMessage
    extends graphql.MutationOptions<Mutation$SendMessage> {
  WidgetOptions$Mutation$SendMessage({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$SendMessage? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$SendMessage? onCompleted,
    graphql.OnMutationUpdate<Mutation$SendMessage>? update,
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
                 data == null ? null : _parserFn$Mutation$SendMessage(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationSendMessage,
         parserFn: _parserFn$Mutation$SendMessage,
       );

  final OnMutationCompleted$Mutation$SendMessage? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$SendMessage =
    graphql.MultiSourceResult<Mutation$SendMessage> Function(
      Variables$Mutation$SendMessage, {
      Object? optimisticResult,
      Mutation$SendMessage? typedOptimisticResult,
    });
typedef Builder$Mutation$SendMessage =
    widgets.Widget Function(
      RunMutation$Mutation$SendMessage,
      graphql.QueryResult<Mutation$SendMessage>?,
    );

class Mutation$SendMessage$Widget
    extends graphql_flutter.Mutation<Mutation$SendMessage> {
  Mutation$SendMessage$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$SendMessage? options,
    required Builder$Mutation$SendMessage builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$SendMessage(),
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

class Mutation$SendMessage$sendMessage {
  Mutation$SendMessage$sendMessage({
    this.error,
    required this.status,
    this.$__typename = 'SendMessageResponse',
  });

  factory Mutation$SendMessage$sendMessage.fromJson(Map<String, dynamic> json) {
    final l$error = json['error'];
    final l$status = json['status'];
    final l$$__typename = json['__typename'];
    return Mutation$SendMessage$sendMessage(
      error: l$error == null
          ? null
          : Mutation$SendMessage$sendMessage$error.fromJson(
              l$error as Map<String, dynamic>,
            ),
      status: l$status as String,
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$SendMessage$sendMessage$error? error;

  final String status;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$error = error;
    resultData['error'] = l$error?.toJson();
    final l$status = status;
    resultData['status'] = l$status;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$error = error;
    final l$status = status;
    final l$$__typename = $__typename;
    return Object.hashAll([l$error, l$status, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$SendMessage$sendMessage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$error = error;
    final lOther$error = other.error;
    if (l$error != lOther$error) {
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

extension UtilityExtension$Mutation$SendMessage$sendMessage
    on Mutation$SendMessage$sendMessage {
  CopyWith$Mutation$SendMessage$sendMessage<Mutation$SendMessage$sendMessage>
  get copyWith => CopyWith$Mutation$SendMessage$sendMessage(this, (i) => i);
}

abstract class CopyWith$Mutation$SendMessage$sendMessage<TRes> {
  factory CopyWith$Mutation$SendMessage$sendMessage(
    Mutation$SendMessage$sendMessage instance,
    TRes Function(Mutation$SendMessage$sendMessage) then,
  ) = _CopyWithImpl$Mutation$SendMessage$sendMessage;

  factory CopyWith$Mutation$SendMessage$sendMessage.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SendMessage$sendMessage;

  TRes call({
    Mutation$SendMessage$sendMessage$error? error,
    String? status,
    String? $__typename,
  });
  CopyWith$Mutation$SendMessage$sendMessage$error<TRes> get error;
}

class _CopyWithImpl$Mutation$SendMessage$sendMessage<TRes>
    implements CopyWith$Mutation$SendMessage$sendMessage<TRes> {
  _CopyWithImpl$Mutation$SendMessage$sendMessage(this._instance, this._then);

  final Mutation$SendMessage$sendMessage _instance;

  final TRes Function(Mutation$SendMessage$sendMessage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? error = _undefined,
    Object? status = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$SendMessage$sendMessage(
      error: error == _undefined
          ? _instance.error
          : (error as Mutation$SendMessage$sendMessage$error?),
      status: status == _undefined || status == null
          ? _instance.status
          : (status as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$SendMessage$sendMessage$error<TRes> get error {
    final local$error = _instance.error;
    return local$error == null
        ? CopyWith$Mutation$SendMessage$sendMessage$error.stub(_then(_instance))
        : CopyWith$Mutation$SendMessage$sendMessage$error(
            local$error,
            (e) => call(error: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$SendMessage$sendMessage<TRes>
    implements CopyWith$Mutation$SendMessage$sendMessage<TRes> {
  _CopyWithStubImpl$Mutation$SendMessage$sendMessage(this._res);

  final TRes _res;

  call({
    Mutation$SendMessage$sendMessage$error? error,
    String? status,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$SendMessage$sendMessage$error<TRes> get error =>
      CopyWith$Mutation$SendMessage$sendMessage$error.stub(_res);
}

class Mutation$SendMessage$sendMessage$error {
  Mutation$SendMessage$sendMessage$error({
    required this.code,
    required this.httpStatus,
    required this.message,
    this.$__typename = 'Error',
  });

  factory Mutation$SendMessage$sendMessage$error.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$code = json['code'];
    final l$httpStatus = json['httpStatus'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$SendMessage$sendMessage$error(
      code: l$code as int,
      httpStatus: l$httpStatus as int,
      message: l$message as String,
      $__typename: l$$__typename as String,
    );
  }

  final int code;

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
    if (other is! Mutation$SendMessage$sendMessage$error ||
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

extension UtilityExtension$Mutation$SendMessage$sendMessage$error
    on Mutation$SendMessage$sendMessage$error {
  CopyWith$Mutation$SendMessage$sendMessage$error<
    Mutation$SendMessage$sendMessage$error
  >
  get copyWith =>
      CopyWith$Mutation$SendMessage$sendMessage$error(this, (i) => i);
}

abstract class CopyWith$Mutation$SendMessage$sendMessage$error<TRes> {
  factory CopyWith$Mutation$SendMessage$sendMessage$error(
    Mutation$SendMessage$sendMessage$error instance,
    TRes Function(Mutation$SendMessage$sendMessage$error) then,
  ) = _CopyWithImpl$Mutation$SendMessage$sendMessage$error;

  factory CopyWith$Mutation$SendMessage$sendMessage$error.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SendMessage$sendMessage$error;

  TRes call({int? code, int? httpStatus, String? message, String? $__typename});
}

class _CopyWithImpl$Mutation$SendMessage$sendMessage$error<TRes>
    implements CopyWith$Mutation$SendMessage$sendMessage$error<TRes> {
  _CopyWithImpl$Mutation$SendMessage$sendMessage$error(
    this._instance,
    this._then,
  );

  final Mutation$SendMessage$sendMessage$error _instance;

  final TRes Function(Mutation$SendMessage$sendMessage$error) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? httpStatus = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$SendMessage$sendMessage$error(
      code: code == _undefined || code == null ? _instance.code : (code as int),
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

class _CopyWithStubImpl$Mutation$SendMessage$sendMessage$error<TRes>
    implements CopyWith$Mutation$SendMessage$sendMessage$error<TRes> {
  _CopyWithStubImpl$Mutation$SendMessage$sendMessage$error(this._res);

  final TRes _res;

  call({int? code, int? httpStatus, String? message, String? $__typename}) =>
      _res;
}
