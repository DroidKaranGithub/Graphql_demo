import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;
import 'package:http/http.dart';

class Variables$Mutation$StepTwoUploadAvatarVideos {
  factory Variables$Mutation$StepTwoUploadAvatarVideos({
    List<MultipartFile?>? files,
  }) => Variables$Mutation$StepTwoUploadAvatarVideos._({
    if (files != null) 'files': files,
  });

  Variables$Mutation$StepTwoUploadAvatarVideos._(this._$data);

  factory Variables$Mutation$StepTwoUploadAvatarVideos.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('files')) {
      final l$files = data['files'];
      result$data['files'] = (l$files as List<dynamic>?)
          ?.map((e) => e as MultipartFile?)
          .toList();
    }
    return Variables$Mutation$StepTwoUploadAvatarVideos._(result$data);
  }

  Map<String, dynamic> _$data;

  List<MultipartFile?>? get files => _$data['files'] as List<MultipartFile?>?;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('files')) {
      final l$files = files;
      result$data['files'] = l$files?.map((e) => e).toList();
    }
    return result$data;
  }

  CopyWith$Variables$Mutation$StepTwoUploadAvatarVideos<
    Variables$Mutation$StepTwoUploadAvatarVideos
  >
  get copyWith =>
      CopyWith$Variables$Mutation$StepTwoUploadAvatarVideos(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$StepTwoUploadAvatarVideos ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$files = files;
    final lOther$files = other.files;
    if (_$data.containsKey('files') != other._$data.containsKey('files')) {
      return false;
    }
    if (l$files != null && lOther$files != null) {
      if (l$files.length != lOther$files.length) {
        return false;
      }
      for (var i = 0; i < l$files.length; i++) {
        final l$files$entry = l$files[i];
        final lOther$files$entry = lOther$files[i];
        if (l$files$entry != lOther$files$entry) {
          return false;
        }
      }
    } else if (l$files != lOther$files) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$files = files;
    return Object.hashAll([
      if (_$data.containsKey('files')) l$files == null
                ? null
                : Object.hashAll(l$files.map((v) => v)) else const {},
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$StepTwoUploadAvatarVideos<TRes> {
  factory CopyWith$Variables$Mutation$StepTwoUploadAvatarVideos(
    Variables$Mutation$StepTwoUploadAvatarVideos instance,
    TRes Function(Variables$Mutation$StepTwoUploadAvatarVideos) then,
  ) = _CopyWithImpl$Variables$Mutation$StepTwoUploadAvatarVideos;

  factory CopyWith$Variables$Mutation$StepTwoUploadAvatarVideos.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$StepTwoUploadAvatarVideos;

  TRes call({List<String?>? files});
}

class _CopyWithImpl$Variables$Mutation$StepTwoUploadAvatarVideos<TRes>
    implements CopyWith$Variables$Mutation$StepTwoUploadAvatarVideos<TRes> {
  _CopyWithImpl$Variables$Mutation$StepTwoUploadAvatarVideos(
    this._instance,
    this._then,
  );

  final Variables$Mutation$StepTwoUploadAvatarVideos _instance;

  final TRes Function(Variables$Mutation$StepTwoUploadAvatarVideos) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? files = _undefined}) => _then(
    Variables$Mutation$StepTwoUploadAvatarVideos._({
      ..._instance._$data,
      if (files != _undefined) 'files': (files as List<String?>?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$StepTwoUploadAvatarVideos<TRes>
    implements CopyWith$Variables$Mutation$StepTwoUploadAvatarVideos<TRes> {
  _CopyWithStubImpl$Variables$Mutation$StepTwoUploadAvatarVideos(this._res);

  final TRes _res;

  call({List<String?>? files}) => _res;
}

class Mutation$StepTwoUploadAvatarVideos {
  Mutation$StepTwoUploadAvatarVideos({
    required this.stepTwoUploadAvatarVideos,
    this.$__typename = 'Mutation',
  });

  factory Mutation$StepTwoUploadAvatarVideos.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$stepTwoUploadAvatarVideos = json['stepTwoUploadAvatarVideos'];
    final l$$__typename = json['__typename'];
    return Mutation$StepTwoUploadAvatarVideos(
      stepTwoUploadAvatarVideos:
          Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos.fromJson(
            l$stepTwoUploadAvatarVideos as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos
  stepTwoUploadAvatarVideos;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$stepTwoUploadAvatarVideos = stepTwoUploadAvatarVideos;
    resultData['stepTwoUploadAvatarVideos'] = l$stepTwoUploadAvatarVideos
        .toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$stepTwoUploadAvatarVideos = stepTwoUploadAvatarVideos;
    final l$$__typename = $__typename;
    return Object.hashAll([l$stepTwoUploadAvatarVideos, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$StepTwoUploadAvatarVideos ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$stepTwoUploadAvatarVideos = stepTwoUploadAvatarVideos;
    final lOther$stepTwoUploadAvatarVideos = other.stepTwoUploadAvatarVideos;
    if (l$stepTwoUploadAvatarVideos != lOther$stepTwoUploadAvatarVideos) {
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

extension UtilityExtension$Mutation$StepTwoUploadAvatarVideos
    on Mutation$StepTwoUploadAvatarVideos {
  CopyWith$Mutation$StepTwoUploadAvatarVideos<
    Mutation$StepTwoUploadAvatarVideos
  >
  get copyWith => CopyWith$Mutation$StepTwoUploadAvatarVideos(this, (i) => i);
}

abstract class CopyWith$Mutation$StepTwoUploadAvatarVideos<TRes> {
  factory CopyWith$Mutation$StepTwoUploadAvatarVideos(
    Mutation$StepTwoUploadAvatarVideos instance,
    TRes Function(Mutation$StepTwoUploadAvatarVideos) then,
  ) = _CopyWithImpl$Mutation$StepTwoUploadAvatarVideos;

  factory CopyWith$Mutation$StepTwoUploadAvatarVideos.stub(TRes res) =
      _CopyWithStubImpl$Mutation$StepTwoUploadAvatarVideos;

  TRes call({
    Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos?
    stepTwoUploadAvatarVideos,
    String? $__typename,
  });
  CopyWith$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos<TRes>
  get stepTwoUploadAvatarVideos;
}

class _CopyWithImpl$Mutation$StepTwoUploadAvatarVideos<TRes>
    implements CopyWith$Mutation$StepTwoUploadAvatarVideos<TRes> {
  _CopyWithImpl$Mutation$StepTwoUploadAvatarVideos(this._instance, this._then);

  final Mutation$StepTwoUploadAvatarVideos _instance;

  final TRes Function(Mutation$StepTwoUploadAvatarVideos) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? stepTwoUploadAvatarVideos = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$StepTwoUploadAvatarVideos(
      stepTwoUploadAvatarVideos:
          stepTwoUploadAvatarVideos == _undefined ||
              stepTwoUploadAvatarVideos == null
          ? _instance.stepTwoUploadAvatarVideos
          : (stepTwoUploadAvatarVideos
                as Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos<TRes>
  get stepTwoUploadAvatarVideos {
    final local$stepTwoUploadAvatarVideos = _instance.stepTwoUploadAvatarVideos;
    return CopyWith$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos(
      local$stepTwoUploadAvatarVideos,
      (e) => call(stepTwoUploadAvatarVideos: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$StepTwoUploadAvatarVideos<TRes>
    implements CopyWith$Mutation$StepTwoUploadAvatarVideos<TRes> {
  _CopyWithStubImpl$Mutation$StepTwoUploadAvatarVideos(this._res);

  final TRes _res;

  call({
    Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos?
    stepTwoUploadAvatarVideos,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos<TRes>
  get stepTwoUploadAvatarVideos =>
      CopyWith$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos.stub(
        _res,
      );
}

const documentNodeMutationStepTwoUploadAvatarVideos = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'StepTwoUploadAvatarVideos'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'files')),
          type: ListTypeNode(
            type: NamedTypeNode(
              name: NameNode(value: 'Upload'),
            ),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'stepTwoUploadAvatarVideos'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'files'),
                value: VariableNode(name: NameNode(value: 'files')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'success'),
                ),
                FieldNode(
                  name: NameNode(value: 'message'),
                ),
                FieldNode(
                  name: NameNode(value: 'fileUrl'),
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
Mutation$StepTwoUploadAvatarVideos _parserFn$Mutation$StepTwoUploadAvatarVideos(
  Map<String, dynamic> data,
) => Mutation$StepTwoUploadAvatarVideos.fromJson(data);
typedef OnMutationCompleted$Mutation$StepTwoUploadAvatarVideos =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$StepTwoUploadAvatarVideos?,
    );

class Options$Mutation$StepTwoUploadAvatarVideos
    extends graphql.MutationOptions<Mutation$StepTwoUploadAvatarVideos> {
  Options$Mutation$StepTwoUploadAvatarVideos({
    String? operationName,
    Variables$Mutation$StepTwoUploadAvatarVideos? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepTwoUploadAvatarVideos? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$StepTwoUploadAvatarVideos? onCompleted,
    graphql.OnMutationUpdate<Mutation$StepTwoUploadAvatarVideos>? update,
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
                     : _parserFn$Mutation$StepTwoUploadAvatarVideos(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationStepTwoUploadAvatarVideos,
         parserFn: _parserFn$Mutation$StepTwoUploadAvatarVideos,
       );

  final OnMutationCompleted$Mutation$StepTwoUploadAvatarVideos?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$StepTwoUploadAvatarVideos
    extends graphql.WatchQueryOptions<Mutation$StepTwoUploadAvatarVideos> {
  WatchOptions$Mutation$StepTwoUploadAvatarVideos({
    String? operationName,
    Variables$Mutation$StepTwoUploadAvatarVideos? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepTwoUploadAvatarVideos? typedOptimisticResult,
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
         document: documentNodeMutationStepTwoUploadAvatarVideos,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$StepTwoUploadAvatarVideos,
       );
}

extension ClientExtension$Mutation$StepTwoUploadAvatarVideos
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$StepTwoUploadAvatarVideos>>
  mutate$StepTwoUploadAvatarVideos([
    Options$Mutation$StepTwoUploadAvatarVideos? options,
  ]) async => mutate(
    options ?? Options$Mutation$StepTwoUploadAvatarVideos(),
  );

  graphql.ObservableQuery<Mutation$StepTwoUploadAvatarVideos>
  watchMutation$StepTwoUploadAvatarVideos([
    WatchOptions$Mutation$StepTwoUploadAvatarVideos? options,
  ]) => watchMutation(
    options ?? WatchOptions$Mutation$StepTwoUploadAvatarVideos(),
  );
}

class Mutation$StepTwoUploadAvatarVideos$HookResult {
  Mutation$StepTwoUploadAvatarVideos$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$StepTwoUploadAvatarVideos runMutation;

  final graphql.QueryResult<Mutation$StepTwoUploadAvatarVideos> result;
}

Mutation$StepTwoUploadAvatarVideos$HookResult
useMutation$StepTwoUploadAvatarVideos([
  WidgetOptions$Mutation$StepTwoUploadAvatarVideos? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$StepTwoUploadAvatarVideos(),
  );
  return Mutation$StepTwoUploadAvatarVideos$HookResult(
    ({variables, optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables?.toJson() ?? const {},
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$StepTwoUploadAvatarVideos>
useWatchMutation$StepTwoUploadAvatarVideos([
  WatchOptions$Mutation$StepTwoUploadAvatarVideos? options,
]) => graphql_flutter.useWatchMutation(
  options ?? WatchOptions$Mutation$StepTwoUploadAvatarVideos(),
);

class WidgetOptions$Mutation$StepTwoUploadAvatarVideos
    extends graphql.MutationOptions<Mutation$StepTwoUploadAvatarVideos> {
  WidgetOptions$Mutation$StepTwoUploadAvatarVideos({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepTwoUploadAvatarVideos? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$StepTwoUploadAvatarVideos? onCompleted,
    graphql.OnMutationUpdate<Mutation$StepTwoUploadAvatarVideos>? update,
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
                     : _parserFn$Mutation$StepTwoUploadAvatarVideos(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationStepTwoUploadAvatarVideos,
         parserFn: _parserFn$Mutation$StepTwoUploadAvatarVideos,
       );

  final OnMutationCompleted$Mutation$StepTwoUploadAvatarVideos?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$StepTwoUploadAvatarVideos =
    graphql.MultiSourceResult<Mutation$StepTwoUploadAvatarVideos> Function({
      Variables$Mutation$StepTwoUploadAvatarVideos? variables,
      Object? optimisticResult,
      Mutation$StepTwoUploadAvatarVideos? typedOptimisticResult,
    });
typedef Builder$Mutation$StepTwoUploadAvatarVideos =
    widgets.Widget Function(
      RunMutation$Mutation$StepTwoUploadAvatarVideos,
      graphql.QueryResult<Mutation$StepTwoUploadAvatarVideos>?,
    );

class Mutation$StepTwoUploadAvatarVideos$Widget
    extends graphql_flutter.Mutation<Mutation$StepTwoUploadAvatarVideos> {
  Mutation$StepTwoUploadAvatarVideos$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$StepTwoUploadAvatarVideos? options,
    required Builder$Mutation$StepTwoUploadAvatarVideos builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$StepTwoUploadAvatarVideos(),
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

class Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos {
  Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos({
    required this.success,
    required this.message,
    this.fileUrl,
    this.$__typename = 'StepTwoUploadAvatarVideosResponse',
  });

  factory Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$fileUrl = json['fileUrl'];
    final l$$__typename = json['__typename'];
    return Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos(
      success: l$success as bool,
      message: l$message as String,
      fileUrl: (l$fileUrl as List<dynamic>?)
          ?.map((e) => e as String?)
          .toList(),
      $__typename: l$$__typename as String,
    );
  }

  final bool success;

  final String message;

  final List<String?>? fileUrl;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$success = success;
    resultData['success'] = l$success;
    final l$message = message;
    resultData['message'] = l$message;
    final l$fileUrl = fileUrl;
    resultData['fileUrl'] = l$fileUrl?.map((e) => e).toList();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$success = success;
    final l$message = message;
    final l$fileUrl = fileUrl;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$success,
      l$message,
      if (l$fileUrl == null) null else Object.hashAll(l$fileUrl.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$success = success;
    final lOther$success = other.success;
    if (l$success != lOther$success) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$fileUrl = fileUrl;
    final lOther$fileUrl = other.fileUrl;
    if (l$fileUrl != null && lOther$fileUrl != null) {
      if (l$fileUrl.length != lOther$fileUrl.length) {
        return false;
      }
      for (var i = 0; i < l$fileUrl.length; i++) {
        final l$fileUrl$entry = l$fileUrl[i];
        final lOther$fileUrl$entry = lOther$fileUrl[i];
        if (l$fileUrl$entry != lOther$fileUrl$entry) {
          return false;
        }
      }
    } else if (l$fileUrl != lOther$fileUrl) {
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

extension UtilityExtension$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos
    on Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos {
  CopyWith$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos<
    Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos
  >
  get copyWith =>
      CopyWith$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos<
  TRes
> {
  factory CopyWith$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos(
    Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos instance,
    TRes Function(Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos)
    then,
  ) = _CopyWithImpl$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos;

  factory CopyWith$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos;

  TRes call({
    bool? success,
    String? message,
    List<String?>? fileUrl,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos<
  TRes
>
    implements
        CopyWith$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos<
          TRes
        > {
  _CopyWithImpl$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos(
    this._instance,
    this._then,
  );

  final Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos _instance;

  final TRes Function(
    Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? fileUrl = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos(
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      message: message == _undefined || message == null
          ? _instance.message
          : (message as String),
      fileUrl: fileUrl == _undefined
          ? _instance.fileUrl
          : (fileUrl as List<String?>?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos<
  TRes
>
    implements
        CopyWith$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos<
          TRes
        > {
  _CopyWithStubImpl$Mutation$StepTwoUploadAvatarVideos$stepTwoUploadAvatarVideos(
    this._res,
  );

  final TRes _res;

  call({
    bool? success,
    String? message,
    List<String?>? fileUrl,
    String? $__typename,
  }) => _res;
}
