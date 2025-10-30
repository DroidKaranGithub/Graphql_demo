import 'dart:async';

import 'package:flutter_avatar_connex/features/chat_page/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Subscription$OnChatroomMessage {
  factory Variables$Subscription$OnChatroomMessage({
    required String chatroomId,
  }) =>
      Variables$Subscription$OnChatroomMessage._({'chatroomId': chatroomId});

  Variables$Subscription$OnChatroomMessage._(this._$data);

  factory Variables$Subscription$OnChatroomMessage.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$chatroomId = data['chatroomId'];
    result$data['chatroomId'] = l$chatroomId as String;
    return Variables$Subscription$OnChatroomMessage._(result$data);
  }

  Map<String, dynamic> _$data;

  String get chatroomId => _$data['chatroomId'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$chatroomId = chatroomId;
    result$data['chatroomId'] = l$chatroomId;
    return result$data;
  }

  CopyWith$Variables$Subscription$OnChatroomMessage<
          Variables$Subscription$OnChatroomMessage>
      get copyWith =>
          CopyWith$Variables$Subscription$OnChatroomMessage(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Subscription$OnChatroomMessage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$chatroomId = chatroomId;
    final lOther$chatroomId = other.chatroomId;
    if (l$chatroomId != lOther$chatroomId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$chatroomId = chatroomId;
    return Object.hashAll([l$chatroomId]);
  }
}

abstract class CopyWith$Variables$Subscription$OnChatroomMessage<TRes> {
  factory CopyWith$Variables$Subscription$OnChatroomMessage(
    Variables$Subscription$OnChatroomMessage instance,
    TRes Function(Variables$Subscription$OnChatroomMessage) then,
  ) = _CopyWithImpl$Variables$Subscription$OnChatroomMessage;

  factory CopyWith$Variables$Subscription$OnChatroomMessage.stub(TRes res) =
      _CopyWithStubImpl$Variables$Subscription$OnChatroomMessage;

  TRes call({String? chatroomId});
}

class _CopyWithImpl$Variables$Subscription$OnChatroomMessage<TRes>
    implements CopyWith$Variables$Subscription$OnChatroomMessage<TRes> {
  _CopyWithImpl$Variables$Subscription$OnChatroomMessage(
    this._instance,
    this._then,
  );

  final Variables$Subscription$OnChatroomMessage _instance;

  final TRes Function(Variables$Subscription$OnChatroomMessage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? chatroomId = _undefined}) => _then(
        Variables$Subscription$OnChatroomMessage._({
          ..._instance._$data,
          if (chatroomId != _undefined && chatroomId != null)
            'chatroomId': (chatroomId as String),
        }),
      );
}

class _CopyWithStubImpl$Variables$Subscription$OnChatroomMessage<TRes>
    implements CopyWith$Variables$Subscription$OnChatroomMessage<TRes> {
  _CopyWithStubImpl$Variables$Subscription$OnChatroomMessage(this._res);

  final TRes _res;

  call({String? chatroomId}) => _res;
}

class Subscription$OnChatroomMessage {
  Subscription$OnChatroomMessage({
    this.onChatroomMessage,
    this.$__typename = 'Subscription',
  });

  factory Subscription$OnChatroomMessage.fromJson(Map<String, dynamic> json) {
    final l$onChatroomMessage = json['onChatroomMessage'];
    final l$$__typename = json['__typename'];
    return Subscription$OnChatroomMessage(
      onChatroomMessage: l$onChatroomMessage == null
          ? null
          : Subscription$OnChatroomMessage$onChatroomMessage.fromJson(
              l$onChatroomMessage as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Subscription$OnChatroomMessage$onChatroomMessage? onChatroomMessage;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$onChatroomMessage = onChatroomMessage;
    resultData['onChatroomMessage'] = l$onChatroomMessage?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$onChatroomMessage = onChatroomMessage;
    final l$$__typename = $__typename;
    return Object.hashAll([l$onChatroomMessage, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$OnChatroomMessage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$onChatroomMessage = onChatroomMessage;
    final lOther$onChatroomMessage = other.onChatroomMessage;
    if (l$onChatroomMessage != lOther$onChatroomMessage) {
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

extension UtilityExtension$Subscription$OnChatroomMessage
    on Subscription$OnChatroomMessage {
  CopyWith$Subscription$OnChatroomMessage<Subscription$OnChatroomMessage>
      get copyWith => CopyWith$Subscription$OnChatroomMessage(this, (i) => i);
}

abstract class CopyWith$Subscription$OnChatroomMessage<TRes> {
  factory CopyWith$Subscription$OnChatroomMessage(
    Subscription$OnChatroomMessage instance,
    TRes Function(Subscription$OnChatroomMessage) then,
  ) = _CopyWithImpl$Subscription$OnChatroomMessage;

  factory CopyWith$Subscription$OnChatroomMessage.stub(TRes res) =
      _CopyWithStubImpl$Subscription$OnChatroomMessage;

  TRes call({
    Subscription$OnChatroomMessage$onChatroomMessage? onChatroomMessage,
    String? $__typename,
  });
  CopyWith$Subscription$OnChatroomMessage$onChatroomMessage<TRes>
      get onChatroomMessage;
}

class _CopyWithImpl$Subscription$OnChatroomMessage<TRes>
    implements CopyWith$Subscription$OnChatroomMessage<TRes> {
  _CopyWithImpl$Subscription$OnChatroomMessage(this._instance, this._then);

  final Subscription$OnChatroomMessage _instance;

  final TRes Function(Subscription$OnChatroomMessage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? onChatroomMessage = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
        Subscription$OnChatroomMessage(
          onChatroomMessage: onChatroomMessage == _undefined
              ? _instance.onChatroomMessage
              : (onChatroomMessage
                  as Subscription$OnChatroomMessage$onChatroomMessage?),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Subscription$OnChatroomMessage$onChatroomMessage<TRes>
      get onChatroomMessage {
    final local$onChatroomMessage = _instance.onChatroomMessage;
    return local$onChatroomMessage == null
        ? CopyWith$Subscription$OnChatroomMessage$onChatroomMessage.stub(
            _then(_instance),
          )
        : CopyWith$Subscription$OnChatroomMessage$onChatroomMessage(
            local$onChatroomMessage,
            (e) => call(onChatroomMessage: e),
          );
  }
}

class _CopyWithStubImpl$Subscription$OnChatroomMessage<TRes>
    implements CopyWith$Subscription$OnChatroomMessage<TRes> {
  _CopyWithStubImpl$Subscription$OnChatroomMessage(this._res);

  final TRes _res;

  call({
    Subscription$OnChatroomMessage$onChatroomMessage? onChatroomMessage,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Subscription$OnChatroomMessage$onChatroomMessage<TRes>
      get onChatroomMessage =>
          CopyWith$Subscription$OnChatroomMessage$onChatroomMessage.stub(_res);
}

const documentNodeSubscriptionOnChatroomMessage = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.subscription,
      name: NameNode(value: 'OnChatroomMessage'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'chatroomId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'onChatroomMessage'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'chatroomId'),
                value: VariableNode(name: NameNode(value: 'chatroomId')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'chatroomId'),
                ),
                FieldNode(
                  name: NameNode(value: 'contentType'),
                ),
                FieldNode(
                  name: NameNode(value: 'createdAt'),
                ),
                FieldNode(
                  name: NameNode(value: 'kind'),
                ),
                FieldNode(
                  name: NameNode(value: 'messageId'),
                ),
                FieldNode(
                  name: NameNode(value: 'text'),
                ),
                FieldNode(
                  name: NameNode(value: '__typename'),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);
Subscription$OnChatroomMessage _parserFn$Subscription$OnChatroomMessage(
  Map<String, dynamic> data,
) =>
    Subscription$OnChatroomMessage.fromJson(data);

class Options$Subscription$OnChatroomMessage
    extends graphql.SubscriptionOptions<Subscription$OnChatroomMessage> {
  Options$Subscription$OnChatroomMessage({
    String? operationName,
    required Variables$Subscription$OnChatroomMessage variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$OnChatroomMessage? typedOptimisticResult,
    graphql.Context? context,
  }) : super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          document: documentNodeSubscriptionOnChatroomMessage,
          parserFn: _parserFn$Subscription$OnChatroomMessage,
        );
}

class WatchOptions$Subscription$OnChatroomMessage
    extends graphql.WatchQueryOptions<Subscription$OnChatroomMessage> {
  WatchOptions$Subscription$OnChatroomMessage({
    String? operationName,
    required Variables$Subscription$OnChatroomMessage variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$OnChatroomMessage? typedOptimisticResult,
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
          document: documentNodeSubscriptionOnChatroomMessage,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Subscription$OnChatroomMessage,
        );
}

class FetchMoreOptions$Subscription$OnChatroomMessage
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Subscription$OnChatroomMessage({
    required graphql.UpdateQuery updateQuery,
    required Variables$Subscription$OnChatroomMessage variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeSubscriptionOnChatroomMessage,
        );
}

extension ClientExtension$Subscription$OnChatroomMessage
    on graphql.GraphQLClient {
  Stream<graphql.QueryResult<Subscription$OnChatroomMessage>>
      subscribe$OnChatroomMessage(
              Options$Subscription$OnChatroomMessage options,) =>
          subscribe(options);

  graphql.ObservableQuery<Subscription$OnChatroomMessage>
      watchSubscription$OnChatroomMessage(
    WatchOptions$Subscription$OnChatroomMessage options,
  ) =>
          watchQuery(options);
}

graphql.QueryResult<Subscription$OnChatroomMessage>
    useSubscription$OnChatroomMessage(
  Options$Subscription$OnChatroomMessage options,
) =>
        graphql_flutter.useSubscription(options);

class Subscription$OnChatroomMessage$Widget
    extends graphql_flutter.Subscription<Subscription$OnChatroomMessage> {
  Subscription$OnChatroomMessage$Widget({
    super.key,
    required Options$Subscription$OnChatroomMessage super.options,
    required super.builder,
    super.onSubscriptionResult,
  });
}

class Subscription$OnChatroomMessage$onChatroomMessage {
  Subscription$OnChatroomMessage$onChatroomMessage({
    required this.chatroomId,
    this.contentType,
    this.createdAt,
    this.kind,
    required this.messageId,
    this.text,
    this.$__typename = 'ChatroomMessage',
  });

  factory Subscription$OnChatroomMessage$onChatroomMessage.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$chatroomId = json['chatroomId'];
    final l$contentType = json['contentType'];
    final l$createdAt = json['createdAt'];
    final l$kind = json['kind'];
    final l$messageId = json['messageId'];
    final l$text = json['text'];
    final l$$__typename = json['__typename'];
    return Subscription$OnChatroomMessage$onChatroomMessage(
      chatroomId: l$chatroomId as String,
      contentType: l$contentType == null
          ? null
          : fromJson$Enum$ContentType(l$contentType as String),
      createdAt: l$createdAt as String?,
      kind: l$kind == null
          ? null
          : fromJson$Enum$ChatroomMessageKind(l$kind as String),
      messageId: l$messageId as String,
      text: l$text as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String chatroomId;

  final Enum$ContentType? contentType;

  final String? createdAt;

  final Enum$ChatroomMessageKind? kind;

  final String messageId;

  final String? text;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$chatroomId = chatroomId;
    resultData['chatroomId'] = l$chatroomId;
    final l$contentType = contentType;
    resultData['contentType'] =
        l$contentType == null ? null : toJson$Enum$ContentType(l$contentType);
    final l$createdAt = createdAt;
    resultData['createdAt'] = l$createdAt;
    final l$kind = kind;
    resultData['kind'] =
        l$kind == null ? null : toJson$Enum$ChatroomMessageKind(l$kind);
    final l$messageId = messageId;
    resultData['messageId'] = l$messageId;
    final l$text = text;
    resultData['text'] = l$text;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$chatroomId = chatroomId;
    final l$contentType = contentType;
    final l$createdAt = createdAt;
    final l$kind = kind;
    final l$messageId = messageId;
    final l$text = text;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$chatroomId,
      l$contentType,
      l$createdAt,
      l$kind,
      l$messageId,
      l$text,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$OnChatroomMessage$onChatroomMessage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$chatroomId = chatroomId;
    final lOther$chatroomId = other.chatroomId;
    if (l$chatroomId != lOther$chatroomId) {
      return false;
    }
    final l$contentType = contentType;
    final lOther$contentType = other.contentType;
    if (l$contentType != lOther$contentType) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$kind = kind;
    final lOther$kind = other.kind;
    if (l$kind != lOther$kind) {
      return false;
    }
    final l$messageId = messageId;
    final lOther$messageId = other.messageId;
    if (l$messageId != lOther$messageId) {
      return false;
    }
    final l$text = text;
    final lOther$text = other.text;
    if (l$text != lOther$text) {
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

extension UtilityExtension$Subscription$OnChatroomMessage$onChatroomMessage
    on Subscription$OnChatroomMessage$onChatroomMessage {
  CopyWith$Subscription$OnChatroomMessage$onChatroomMessage<
          Subscription$OnChatroomMessage$onChatroomMessage>
      get copyWith => CopyWith$Subscription$OnChatroomMessage$onChatroomMessage(
          this, (i) => i,);
}

abstract class CopyWith$Subscription$OnChatroomMessage$onChatroomMessage<TRes> {
  factory CopyWith$Subscription$OnChatroomMessage$onChatroomMessage(
    Subscription$OnChatroomMessage$onChatroomMessage instance,
    TRes Function(Subscription$OnChatroomMessage$onChatroomMessage) then,
  ) = _CopyWithImpl$Subscription$OnChatroomMessage$onChatroomMessage;

  factory CopyWith$Subscription$OnChatroomMessage$onChatroomMessage.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$OnChatroomMessage$onChatroomMessage;

  TRes call({
    String? chatroomId,
    Enum$ContentType? contentType,
    String? createdAt,
    Enum$ChatroomMessageKind? kind,
    String? messageId,
    String? text,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$OnChatroomMessage$onChatroomMessage<TRes>
    implements CopyWith$Subscription$OnChatroomMessage$onChatroomMessage<TRes> {
  _CopyWithImpl$Subscription$OnChatroomMessage$onChatroomMessage(
    this._instance,
    this._then,
  );

  final Subscription$OnChatroomMessage$onChatroomMessage _instance;

  final TRes Function(Subscription$OnChatroomMessage$onChatroomMessage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? chatroomId = _undefined,
    Object? contentType = _undefined,
    Object? createdAt = _undefined,
    Object? kind = _undefined,
    Object? messageId = _undefined,
    Object? text = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
        Subscription$OnChatroomMessage$onChatroomMessage(
          chatroomId: chatroomId == _undefined || chatroomId == null
              ? _instance.chatroomId
              : (chatroomId as String),
          contentType: contentType == _undefined
              ? _instance.contentType
              : (contentType as Enum$ContentType?),
          createdAt: createdAt == _undefined
              ? _instance.createdAt
              : (createdAt as String?),
          kind: kind == _undefined
              ? _instance.kind
              : (kind as Enum$ChatroomMessageKind?),
          messageId: messageId == _undefined || messageId == null
              ? _instance.messageId
              : (messageId as String),
          text: text == _undefined ? _instance.text : (text as String?),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Subscription$OnChatroomMessage$onChatroomMessage<TRes>
    implements CopyWith$Subscription$OnChatroomMessage$onChatroomMessage<TRes> {
  _CopyWithStubImpl$Subscription$OnChatroomMessage$onChatroomMessage(this._res);

  final TRes _res;

  call({
    String? chatroomId,
    Enum$ContentType? contentType,
    String? createdAt,
    Enum$ChatroomMessageKind? kind,
    String? messageId,
    String? text,
    String? $__typename,
  }) =>
      _res;
}
