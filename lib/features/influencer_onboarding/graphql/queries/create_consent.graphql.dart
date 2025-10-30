import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$CreateConsent {
  factory Variables$Mutation$CreateConsent({
    required Input$CreateConsentInput input,
  }) => Variables$Mutation$CreateConsent._({'input': input});

  Variables$Mutation$CreateConsent._(this._$data);

  factory Variables$Mutation$CreateConsent.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$CreateConsentInput.fromJson(
      l$input as Map<String, dynamic>,
    );
    return Variables$Mutation$CreateConsent._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CreateConsentInput get input =>
      _$data['input'] as Input$CreateConsentInput;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$CreateConsent<Variables$Mutation$CreateConsent>
  get copyWith => CopyWith$Variables$Mutation$CreateConsent(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$CreateConsent ||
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

abstract class CopyWith$Variables$Mutation$CreateConsent<TRes> {
  factory CopyWith$Variables$Mutation$CreateConsent(
    Variables$Mutation$CreateConsent instance,
    TRes Function(Variables$Mutation$CreateConsent) then,
  ) = _CopyWithImpl$Variables$Mutation$CreateConsent;

  factory CopyWith$Variables$Mutation$CreateConsent.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$CreateConsent;

  TRes call({Input$CreateConsentInput? input});
}

class _CopyWithImpl$Variables$Mutation$CreateConsent<TRes>
    implements CopyWith$Variables$Mutation$CreateConsent<TRes> {
  _CopyWithImpl$Variables$Mutation$CreateConsent(this._instance, this._then);

  final Variables$Mutation$CreateConsent _instance;

  final TRes Function(Variables$Mutation$CreateConsent) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$CreateConsent._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$CreateConsentInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$CreateConsent<TRes>
    implements CopyWith$Variables$Mutation$CreateConsent<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CreateConsent(this._res);

  final TRes _res;

  call({Input$CreateConsentInput? input}) => _res;
}

class Mutation$CreateConsent {
  Mutation$CreateConsent({this.createConsent, this.$__typename = 'Mutation'});

  factory Mutation$CreateConsent.fromJson(Map<String, dynamic> json) {
    final l$createConsent = json['createConsent'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateConsent(
      createConsent: l$createConsent == null
          ? null
          : Mutation$CreateConsent$createConsent.fromJson(
              l$createConsent as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$CreateConsent$createConsent? createConsent;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$createConsent = createConsent;
    resultData['createConsent'] = l$createConsent?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$createConsent = createConsent;
    final l$$__typename = $__typename;
    return Object.hashAll([l$createConsent, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreateConsent || runtimeType != other.runtimeType) {
      return false;
    }
    final l$createConsent = createConsent;
    final lOther$createConsent = other.createConsent;
    if (l$createConsent != lOther$createConsent) {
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

extension UtilityExtension$Mutation$CreateConsent on Mutation$CreateConsent {
  CopyWith$Mutation$CreateConsent<Mutation$CreateConsent> get copyWith =>
      CopyWith$Mutation$CreateConsent(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateConsent<TRes> {
  factory CopyWith$Mutation$CreateConsent(
    Mutation$CreateConsent instance,
    TRes Function(Mutation$CreateConsent) then,
  ) = _CopyWithImpl$Mutation$CreateConsent;

  factory CopyWith$Mutation$CreateConsent.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateConsent;

  TRes call({
    Mutation$CreateConsent$createConsent? createConsent,
    String? $__typename,
  });
  CopyWith$Mutation$CreateConsent$createConsent<TRes> get createConsent;
}

class _CopyWithImpl$Mutation$CreateConsent<TRes>
    implements CopyWith$Mutation$CreateConsent<TRes> {
  _CopyWithImpl$Mutation$CreateConsent(this._instance, this._then);

  final Mutation$CreateConsent _instance;

  final TRes Function(Mutation$CreateConsent) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createConsent = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateConsent(
      createConsent: createConsent == _undefined
          ? _instance.createConsent
          : (createConsent as Mutation$CreateConsent$createConsent?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CreateConsent$createConsent<TRes> get createConsent {
    final local$createConsent = _instance.createConsent;
    return local$createConsent == null
        ? CopyWith$Mutation$CreateConsent$createConsent.stub(_then(_instance))
        : CopyWith$Mutation$CreateConsent$createConsent(
            local$createConsent,
            (e) => call(createConsent: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$CreateConsent<TRes>
    implements CopyWith$Mutation$CreateConsent<TRes> {
  _CopyWithStubImpl$Mutation$CreateConsent(this._res);

  final TRes _res;

  call({
    Mutation$CreateConsent$createConsent? createConsent,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$CreateConsent$createConsent<TRes> get createConsent =>
      CopyWith$Mutation$CreateConsent$createConsent.stub(_res);
}

const documentNodeMutationCreateConsent = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'CreateConsent'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'CreateConsentInput'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'createConsent'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'input'),
                value: VariableNode(name: NameNode(value: 'input')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'consentId'),
                ),
                FieldNode(
                  name: NameNode(value: 'consentText'),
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
            name: NameNode(value: '__typename'),
          ),
        ],
      ),
    ),
  ],
);
Mutation$CreateConsent _parserFn$Mutation$CreateConsent(
  Map<String, dynamic> data,
) => Mutation$CreateConsent.fromJson(data);
typedef OnMutationCompleted$Mutation$CreateConsent =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$CreateConsent?);

class Options$Mutation$CreateConsent
    extends graphql.MutationOptions<Mutation$CreateConsent> {
  Options$Mutation$CreateConsent({
    String? operationName,
    required Variables$Mutation$CreateConsent variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateConsent? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateConsent? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateConsent>? update,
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
                 data == null ? null : _parserFn$Mutation$CreateConsent(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateConsent,
         parserFn: _parserFn$Mutation$CreateConsent,
       );

  final OnMutationCompleted$Mutation$CreateConsent? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$CreateConsent
    extends graphql.WatchQueryOptions<Mutation$CreateConsent> {
  WatchOptions$Mutation$CreateConsent({
    String? operationName,
    required Variables$Mutation$CreateConsent variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateConsent? typedOptimisticResult,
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
         document: documentNodeMutationCreateConsent,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$CreateConsent,
       );
}

extension ClientExtension$Mutation$CreateConsent on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$CreateConsent>> mutate$CreateConsent(
    Options$Mutation$CreateConsent options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$CreateConsent> watchMutation$CreateConsent(
    WatchOptions$Mutation$CreateConsent options,
  ) => watchMutation(options);
}

class Mutation$CreateConsent$HookResult {
  Mutation$CreateConsent$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$CreateConsent runMutation;

  final graphql.QueryResult<Mutation$CreateConsent> result;
}

Mutation$CreateConsent$HookResult useMutation$CreateConsent([
  WidgetOptions$Mutation$CreateConsent? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$CreateConsent(),
  );
  return Mutation$CreateConsent$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$CreateConsent> useWatchMutation$CreateConsent(
  WatchOptions$Mutation$CreateConsent options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$CreateConsent
    extends graphql.MutationOptions<Mutation$CreateConsent> {
  WidgetOptions$Mutation$CreateConsent({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateConsent? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateConsent? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateConsent>? update,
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
                 data == null ? null : _parserFn$Mutation$CreateConsent(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateConsent,
         parserFn: _parserFn$Mutation$CreateConsent,
       );

  final OnMutationCompleted$Mutation$CreateConsent? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$CreateConsent =
    graphql.MultiSourceResult<Mutation$CreateConsent> Function(
      Variables$Mutation$CreateConsent, {
      Object? optimisticResult,
      Mutation$CreateConsent? typedOptimisticResult,
    });
typedef Builder$Mutation$CreateConsent =
    widgets.Widget Function(
      RunMutation$Mutation$CreateConsent,
      graphql.QueryResult<Mutation$CreateConsent>?,
    );

class Mutation$CreateConsent$Widget
    extends graphql_flutter.Mutation<Mutation$CreateConsent> {
  Mutation$CreateConsent$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$CreateConsent? options,
    required Builder$Mutation$CreateConsent builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$CreateConsent(),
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

class Mutation$CreateConsent$createConsent {
  Mutation$CreateConsent$createConsent({
    this.consentId,
    this.consentText,
    this.message,
    this.$__typename = 'ConsentResponse',
  });

  factory Mutation$CreateConsent$createConsent.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$consentId = json['consentId'];
    final l$consentText = json['consentText'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateConsent$createConsent(
      consentId: l$consentId as String?,
      consentText: l$consentText as String?,
      message: l$message as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String? consentId;

  final String? consentText;

  final String? message;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$consentId = consentId;
    resultData['consentId'] = l$consentId;
    final l$consentText = consentText;
    resultData['consentText'] = l$consentText;
    final l$message = message;
    resultData['message'] = l$message;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$consentId = consentId;
    final l$consentText = consentText;
    final l$message = message;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$consentId,
      l$consentText,
      l$message,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreateConsent$createConsent ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$consentId = consentId;
    final lOther$consentId = other.consentId;
    if (l$consentId != lOther$consentId) {
      return false;
    }
    final l$consentText = consentText;
    final lOther$consentText = other.consentText;
    if (l$consentText != lOther$consentText) {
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

extension UtilityExtension$Mutation$CreateConsent$createConsent
    on Mutation$CreateConsent$createConsent {
  CopyWith$Mutation$CreateConsent$createConsent<
    Mutation$CreateConsent$createConsent
  >
  get copyWith => CopyWith$Mutation$CreateConsent$createConsent(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateConsent$createConsent<TRes> {
  factory CopyWith$Mutation$CreateConsent$createConsent(
    Mutation$CreateConsent$createConsent instance,
    TRes Function(Mutation$CreateConsent$createConsent) then,
  ) = _CopyWithImpl$Mutation$CreateConsent$createConsent;

  factory CopyWith$Mutation$CreateConsent$createConsent.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateConsent$createConsent;

  TRes call({
    String? consentId,
    String? consentText,
    String? message,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$CreateConsent$createConsent<TRes>
    implements CopyWith$Mutation$CreateConsent$createConsent<TRes> {
  _CopyWithImpl$Mutation$CreateConsent$createConsent(
    this._instance,
    this._then,
  );

  final Mutation$CreateConsent$createConsent _instance;

  final TRes Function(Mutation$CreateConsent$createConsent) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? consentId = _undefined,
    Object? consentText = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateConsent$createConsent(
      consentId: consentId == _undefined
          ? _instance.consentId
          : (consentId as String?),
      consentText: consentText == _undefined
          ? _instance.consentText
          : (consentText as String?),
      message: message == _undefined ? _instance.message : (message as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$CreateConsent$createConsent<TRes>
    implements CopyWith$Mutation$CreateConsent$createConsent<TRes> {
  _CopyWithStubImpl$Mutation$CreateConsent$createConsent(this._res);

  final TRes _res;

  call({
    String? consentId,
    String? consentText,
    String? message,
    String? $__typename,
  }) => _res;
}
