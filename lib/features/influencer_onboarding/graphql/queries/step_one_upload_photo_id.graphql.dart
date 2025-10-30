import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;
import 'package:http/http.dart';

class Variables$Mutation$StepOneUploadPhotoIds {
  factory Variables$Mutation$StepOneUploadPhotoIds({
    MultipartFile? govtId,
    MultipartFile? selfieWithGovtId,
  }) => Variables$Mutation$StepOneUploadPhotoIds._({
    if (govtId != null) 'govtId': govtId,
    if (selfieWithGovtId != null) 'selfieWithGovtId': selfieWithGovtId,
  });

  Variables$Mutation$StepOneUploadPhotoIds._(this._$data);

  factory Variables$Mutation$StepOneUploadPhotoIds.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('govtId')) {
      final l$govtId = data['govtId'];
      result$data['govtId'] = l$govtId as MultipartFile?;
    }
    if (data.containsKey('selfieWithGovtId')) {
      final l$selfieWithGovtId = data['selfieWithGovtId'];
      result$data['selfieWithGovtId'] = l$selfieWithGovtId as MultipartFile?;
    }
    return Variables$Mutation$StepOneUploadPhotoIds._(result$data);
  }

  Map<String, dynamic> _$data;

  MultipartFile? get govtId => _$data['govtId'] as MultipartFile?;

  MultipartFile? get selfieWithGovtId => _$data['selfieWithGovtId'] as MultipartFile?;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('govtId')) {
      final l$govtId = govtId;
      result$data['govtId'] = l$govtId;
    }
    if (_$data.containsKey('selfieWithGovtId')) {
      final l$selfieWithGovtId = selfieWithGovtId;
      result$data['selfieWithGovtId'] = l$selfieWithGovtId;
    }
    return result$data;
  }

  CopyWith$Variables$Mutation$StepOneUploadPhotoIds<
    Variables$Mutation$StepOneUploadPhotoIds
  >
  get copyWith =>
      CopyWith$Variables$Mutation$StepOneUploadPhotoIds(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$StepOneUploadPhotoIds ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$govtId = govtId;
    final lOther$govtId = other.govtId;
    if (_$data.containsKey('govtId') != other._$data.containsKey('govtId')) {
      return false;
    }
    if (l$govtId != lOther$govtId) {
      return false;
    }
    final l$selfieWithGovtId = selfieWithGovtId;
    final lOther$selfieWithGovtId = other.selfieWithGovtId;
    if (_$data.containsKey('selfieWithGovtId') !=
        other._$data.containsKey('selfieWithGovtId')) {
      return false;
    }
    if (l$selfieWithGovtId != lOther$selfieWithGovtId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$govtId = govtId;
    final l$selfieWithGovtId = selfieWithGovtId;
    return Object.hashAll([
      if (_$data.containsKey('govtId')) l$govtId else const {},
      if (_$data.containsKey('selfieWithGovtId')) l$selfieWithGovtId else const {},
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$StepOneUploadPhotoIds<TRes> {
  factory CopyWith$Variables$Mutation$StepOneUploadPhotoIds(
    Variables$Mutation$StepOneUploadPhotoIds instance,
    TRes Function(Variables$Mutation$StepOneUploadPhotoIds) then,
  ) = _CopyWithImpl$Variables$Mutation$StepOneUploadPhotoIds;

  factory CopyWith$Variables$Mutation$StepOneUploadPhotoIds.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$StepOneUploadPhotoIds;

  TRes call({String? govtId, String? selfieWithGovtId});
}

class _CopyWithImpl$Variables$Mutation$StepOneUploadPhotoIds<TRes>
    implements CopyWith$Variables$Mutation$StepOneUploadPhotoIds<TRes> {
  _CopyWithImpl$Variables$Mutation$StepOneUploadPhotoIds(
    this._instance,
    this._then,
  );

  final Variables$Mutation$StepOneUploadPhotoIds _instance;

  final TRes Function(Variables$Mutation$StepOneUploadPhotoIds) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? govtId = _undefined,
    Object? selfieWithGovtId = _undefined,
  }) => _then(
    Variables$Mutation$StepOneUploadPhotoIds._({
      ..._instance._$data,
      if (govtId != _undefined) 'govtId': (govtId as String?),
      if (selfieWithGovtId != _undefined)
        'selfieWithGovtId': (selfieWithGovtId as String?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$StepOneUploadPhotoIds<TRes>
    implements CopyWith$Variables$Mutation$StepOneUploadPhotoIds<TRes> {
  _CopyWithStubImpl$Variables$Mutation$StepOneUploadPhotoIds(this._res);

  final TRes _res;

  call({String? govtId, String? selfieWithGovtId}) => _res;
}

class Mutation$StepOneUploadPhotoIds {
  Mutation$StepOneUploadPhotoIds({
    required this.stepOneUploadPhotoIds,
    this.$__typename = 'Mutation',
  });

  factory Mutation$StepOneUploadPhotoIds.fromJson(Map<String, dynamic> json) {
    final l$stepOneUploadPhotoIds = json['stepOneUploadPhotoIds'];
    final l$$__typename = json['__typename'];
    return Mutation$StepOneUploadPhotoIds(
      stepOneUploadPhotoIds:
          Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds.fromJson(
            l$stepOneUploadPhotoIds as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds
  stepOneUploadPhotoIds;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$stepOneUploadPhotoIds = stepOneUploadPhotoIds;
    resultData['stepOneUploadPhotoIds'] = l$stepOneUploadPhotoIds.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$stepOneUploadPhotoIds = stepOneUploadPhotoIds;
    final l$$__typename = $__typename;
    return Object.hashAll([l$stepOneUploadPhotoIds, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$StepOneUploadPhotoIds ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$stepOneUploadPhotoIds = stepOneUploadPhotoIds;
    final lOther$stepOneUploadPhotoIds = other.stepOneUploadPhotoIds;
    if (l$stepOneUploadPhotoIds != lOther$stepOneUploadPhotoIds) {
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

extension UtilityExtension$Mutation$StepOneUploadPhotoIds
    on Mutation$StepOneUploadPhotoIds {
  CopyWith$Mutation$StepOneUploadPhotoIds<Mutation$StepOneUploadPhotoIds>
  get copyWith => CopyWith$Mutation$StepOneUploadPhotoIds(this, (i) => i);
}

abstract class CopyWith$Mutation$StepOneUploadPhotoIds<TRes> {
  factory CopyWith$Mutation$StepOneUploadPhotoIds(
    Mutation$StepOneUploadPhotoIds instance,
    TRes Function(Mutation$StepOneUploadPhotoIds) then,
  ) = _CopyWithImpl$Mutation$StepOneUploadPhotoIds;

  factory CopyWith$Mutation$StepOneUploadPhotoIds.stub(TRes res) =
      _CopyWithStubImpl$Mutation$StepOneUploadPhotoIds;

  TRes call({
    Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds? stepOneUploadPhotoIds,
    String? $__typename,
  });
  CopyWith$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds<TRes>
  get stepOneUploadPhotoIds;
}

class _CopyWithImpl$Mutation$StepOneUploadPhotoIds<TRes>
    implements CopyWith$Mutation$StepOneUploadPhotoIds<TRes> {
  _CopyWithImpl$Mutation$StepOneUploadPhotoIds(this._instance, this._then);

  final Mutation$StepOneUploadPhotoIds _instance;

  final TRes Function(Mutation$StepOneUploadPhotoIds) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? stepOneUploadPhotoIds = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$StepOneUploadPhotoIds(
      stepOneUploadPhotoIds:
          stepOneUploadPhotoIds == _undefined || stepOneUploadPhotoIds == null
          ? _instance.stepOneUploadPhotoIds
          : (stepOneUploadPhotoIds
                as Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds<TRes>
  get stepOneUploadPhotoIds {
    final local$stepOneUploadPhotoIds = _instance.stepOneUploadPhotoIds;
    return CopyWith$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds(
      local$stepOneUploadPhotoIds,
      (e) => call(stepOneUploadPhotoIds: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$StepOneUploadPhotoIds<TRes>
    implements CopyWith$Mutation$StepOneUploadPhotoIds<TRes> {
  _CopyWithStubImpl$Mutation$StepOneUploadPhotoIds(this._res);

  final TRes _res;

  call({
    Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds? stepOneUploadPhotoIds,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds<TRes>
  get stepOneUploadPhotoIds =>
      CopyWith$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds.stub(_res);
}

const documentNodeMutationStepOneUploadPhotoIds = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'StepOneUploadPhotoIds'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'govtId')),
          type: NamedTypeNode(
            name: NameNode(value: 'Upload'),
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'selfieWithGovtId')),
          type: NamedTypeNode(
            name: NameNode(value: 'Upload'),
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'stepOneUploadPhotoIds'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'govtId'),
                value: VariableNode(name: NameNode(value: 'govtId')),
              ),
              ArgumentNode(
                name: NameNode(value: 'selfieWithGovtId'),
                value: VariableNode(name: NameNode(value: 'selfieWithGovtId')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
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
Mutation$StepOneUploadPhotoIds _parserFn$Mutation$StepOneUploadPhotoIds(
  Map<String, dynamic> data,
) => Mutation$StepOneUploadPhotoIds.fromJson(data);
typedef OnMutationCompleted$Mutation$StepOneUploadPhotoIds =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$StepOneUploadPhotoIds?,
    );

class Options$Mutation$StepOneUploadPhotoIds
    extends graphql.MutationOptions<Mutation$StepOneUploadPhotoIds> {
  Options$Mutation$StepOneUploadPhotoIds({
    String? operationName,
    Variables$Mutation$StepOneUploadPhotoIds? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepOneUploadPhotoIds? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$StepOneUploadPhotoIds? onCompleted,
    graphql.OnMutationUpdate<Mutation$StepOneUploadPhotoIds>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         variables: variables?.toJson() ?? {},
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
                     : _parserFn$Mutation$StepOneUploadPhotoIds(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationStepOneUploadPhotoIds,
         parserFn: _parserFn$Mutation$StepOneUploadPhotoIds,
       );

  final OnMutationCompleted$Mutation$StepOneUploadPhotoIds?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$StepOneUploadPhotoIds
    extends graphql.WatchQueryOptions<Mutation$StepOneUploadPhotoIds> {
  WatchOptions$Mutation$StepOneUploadPhotoIds({
    String? operationName,
    Variables$Mutation$StepOneUploadPhotoIds? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepOneUploadPhotoIds? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         variables: variables?.toJson() ?? {},
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeMutationStepOneUploadPhotoIds,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$StepOneUploadPhotoIds,
       );
}

extension ClientExtension$Mutation$StepOneUploadPhotoIds
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$StepOneUploadPhotoIds>>
  mutate$StepOneUploadPhotoIds([
    Options$Mutation$StepOneUploadPhotoIds? options,
  ]) async =>
      mutate(options ?? Options$Mutation$StepOneUploadPhotoIds());

  graphql.ObservableQuery<Mutation$StepOneUploadPhotoIds>
  watchMutation$StepOneUploadPhotoIds([
    WatchOptions$Mutation$StepOneUploadPhotoIds? options,
  ]) => watchMutation(
    options ?? WatchOptions$Mutation$StepOneUploadPhotoIds(),
  );
}

class Mutation$StepOneUploadPhotoIds$HookResult {
  Mutation$StepOneUploadPhotoIds$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$StepOneUploadPhotoIds runMutation;

  final graphql.QueryResult<Mutation$StepOneUploadPhotoIds> result;
}

Mutation$StepOneUploadPhotoIds$HookResult useMutation$StepOneUploadPhotoIds([
  WidgetOptions$Mutation$StepOneUploadPhotoIds? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$StepOneUploadPhotoIds(),
  );
  return Mutation$StepOneUploadPhotoIds$HookResult(
    ({variables, optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables?.toJson() ?? const {},
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$StepOneUploadPhotoIds>
useWatchMutation$StepOneUploadPhotoIds([
  WatchOptions$Mutation$StepOneUploadPhotoIds? options,
]) => graphql_flutter.useWatchMutation(
  options ?? WatchOptions$Mutation$StepOneUploadPhotoIds(),
);

class WidgetOptions$Mutation$StepOneUploadPhotoIds
    extends graphql.MutationOptions<Mutation$StepOneUploadPhotoIds> {
  WidgetOptions$Mutation$StepOneUploadPhotoIds({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepOneUploadPhotoIds? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$StepOneUploadPhotoIds? onCompleted,
    graphql.OnMutationUpdate<Mutation$StepOneUploadPhotoIds>? update,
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
                     : _parserFn$Mutation$StepOneUploadPhotoIds(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationStepOneUploadPhotoIds,
         parserFn: _parserFn$Mutation$StepOneUploadPhotoIds,
       );

  final OnMutationCompleted$Mutation$StepOneUploadPhotoIds?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$StepOneUploadPhotoIds =
    graphql.MultiSourceResult<Mutation$StepOneUploadPhotoIds> Function({
      Variables$Mutation$StepOneUploadPhotoIds? variables,
      Object? optimisticResult,
      Mutation$StepOneUploadPhotoIds? typedOptimisticResult,
    });
typedef Builder$Mutation$StepOneUploadPhotoIds =
    widgets.Widget Function(
      RunMutation$Mutation$StepOneUploadPhotoIds,
      graphql.QueryResult<Mutation$StepOneUploadPhotoIds>?,
    );

class Mutation$StepOneUploadPhotoIds$Widget
    extends graphql_flutter.Mutation<Mutation$StepOneUploadPhotoIds> {
  Mutation$StepOneUploadPhotoIds$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$StepOneUploadPhotoIds? options,
    required Builder$Mutation$StepOneUploadPhotoIds builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$StepOneUploadPhotoIds(),
         builder: (run, result) => builder(
           ({variables, optimisticResult, typedOptimisticResult}) => run(
             variables?.toJson() ?? const {},
             optimisticResult:
                 optimisticResult ?? typedOptimisticResult?.toJson(),
           ),
           result,
         ),
       );
}

class Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds {
  Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds({
    required this.message,
    required this.success,
    this.$__typename = 'StepOneUploadPhotoIdsResponse',
  });

  factory Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$message = json['message'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    return Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds(
      message: l$message as String,
      success: l$success as bool,
      $__typename: l$$__typename as String,
    );
  }

  final String message;

  final bool success;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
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
    final l$message = message;
    final l$success = success;
    final l$$__typename = $__typename;
    return Object.hashAll([l$message, l$success, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds
    on Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds {
  CopyWith$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds<
    Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds
  >
  get copyWith => CopyWith$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds<
  TRes
> {
  factory CopyWith$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds(
    Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds instance,
    TRes Function(Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds) then,
  ) = _CopyWithImpl$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds;

  factory CopyWith$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds;

  TRes call({String? message, bool? success, String? $__typename});
}

class _CopyWithImpl$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds<TRes>
    implements
        CopyWith$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds<TRes> {
  _CopyWithImpl$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds(
    this._instance,
    this._then,
  );

  final Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds _instance;

  final TRes Function(Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds(
      message: message == _undefined || message == null
          ? _instance.message
          : (message as String),
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds<
  TRes
>
    implements
        CopyWith$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds<TRes> {
  _CopyWithStubImpl$Mutation$StepOneUploadPhotoIds$stepOneUploadPhotoIds(
    this._res,
  );

  final TRes _res;

  call({String? message, bool? success, String? $__typename}) => _res;
}
