import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;
import 'package:http/http.dart';

class Variables$Mutation$StepOneUploadConsentVideo {
  factory Variables$Mutation$StepOneUploadConsentVideo({MultipartFile? file}) =>
      Variables$Mutation$StepOneUploadConsentVideo._({
        if (file != null) 'file': file,
      });

  Variables$Mutation$StepOneUploadConsentVideo._(this._$data);

  factory Variables$Mutation$StepOneUploadConsentVideo.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('file')) {
      final l$file = data['file'];
      result$data['file'] = l$file as MultipartFile?;
    }
    return Variables$Mutation$StepOneUploadConsentVideo._(result$data);
  }

  Map<String, dynamic> _$data;

  MultipartFile? get file => _$data['file'] as MultipartFile?;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('file')) {
      final l$file = file;
      result$data['file'] = l$file;
    }
    return result$data;
  }

  CopyWith$Variables$Mutation$StepOneUploadConsentVideo<
    Variables$Mutation$StepOneUploadConsentVideo
  >
  get copyWith =>
      CopyWith$Variables$Mutation$StepOneUploadConsentVideo(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$StepOneUploadConsentVideo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$file = file;
    final lOther$file = other.file;
    if (_$data.containsKey('file') != other._$data.containsKey('file')) {
      return false;
    }
    if (l$file != lOther$file) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$file = file;
    return Object.hashAll([if (_$data.containsKey('file')) l$file else const {}]);
  }
}

abstract class CopyWith$Variables$Mutation$StepOneUploadConsentVideo<TRes> {
  factory CopyWith$Variables$Mutation$StepOneUploadConsentVideo(
    Variables$Mutation$StepOneUploadConsentVideo instance,
    TRes Function(Variables$Mutation$StepOneUploadConsentVideo) then,
  ) = _CopyWithImpl$Variables$Mutation$StepOneUploadConsentVideo;

  factory CopyWith$Variables$Mutation$StepOneUploadConsentVideo.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$StepOneUploadConsentVideo;

  TRes call({String? file});
}

class _CopyWithImpl$Variables$Mutation$StepOneUploadConsentVideo<TRes>
    implements CopyWith$Variables$Mutation$StepOneUploadConsentVideo<TRes> {
  _CopyWithImpl$Variables$Mutation$StepOneUploadConsentVideo(
    this._instance,
    this._then,
  );

  final Variables$Mutation$StepOneUploadConsentVideo _instance;

  final TRes Function(Variables$Mutation$StepOneUploadConsentVideo) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? file = _undefined}) => _then(
    Variables$Mutation$StepOneUploadConsentVideo._({
      ..._instance._$data,
      if (file != _undefined) 'file': (file as String?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$StepOneUploadConsentVideo<TRes>
    implements CopyWith$Variables$Mutation$StepOneUploadConsentVideo<TRes> {
  _CopyWithStubImpl$Variables$Mutation$StepOneUploadConsentVideo(this._res);

  final TRes _res;

  call({String? file}) => _res;
}

class Mutation$StepOneUploadConsentVideo {
  Mutation$StepOneUploadConsentVideo({
    required this.stepOneUploadConsentVideo,
    this.$__typename = 'Mutation',
  });

  factory Mutation$StepOneUploadConsentVideo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$stepOneUploadConsentVideo = json['stepOneUploadConsentVideo'];
    final l$$__typename = json['__typename'];
    return Mutation$StepOneUploadConsentVideo(
      stepOneUploadConsentVideo:
          Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo.fromJson(
            l$stepOneUploadConsentVideo as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo
  stepOneUploadConsentVideo;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$stepOneUploadConsentVideo = stepOneUploadConsentVideo;
    resultData['stepOneUploadConsentVideo'] = l$stepOneUploadConsentVideo
        .toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$stepOneUploadConsentVideo = stepOneUploadConsentVideo;
    final l$$__typename = $__typename;
    return Object.hashAll([l$stepOneUploadConsentVideo, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$StepOneUploadConsentVideo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$stepOneUploadConsentVideo = stepOneUploadConsentVideo;
    final lOther$stepOneUploadConsentVideo = other.stepOneUploadConsentVideo;
    if (l$stepOneUploadConsentVideo != lOther$stepOneUploadConsentVideo) {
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

extension UtilityExtension$Mutation$StepOneUploadConsentVideo
    on Mutation$StepOneUploadConsentVideo {
  CopyWith$Mutation$StepOneUploadConsentVideo<
    Mutation$StepOneUploadConsentVideo
  >
  get copyWith => CopyWith$Mutation$StepOneUploadConsentVideo(this, (i) => i);
}

abstract class CopyWith$Mutation$StepOneUploadConsentVideo<TRes> {
  factory CopyWith$Mutation$StepOneUploadConsentVideo(
    Mutation$StepOneUploadConsentVideo instance,
    TRes Function(Mutation$StepOneUploadConsentVideo) then,
  ) = _CopyWithImpl$Mutation$StepOneUploadConsentVideo;

  factory CopyWith$Mutation$StepOneUploadConsentVideo.stub(TRes res) =
      _CopyWithStubImpl$Mutation$StepOneUploadConsentVideo;

  TRes call({
    Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo?
    stepOneUploadConsentVideo,
    String? $__typename,
  });
  CopyWith$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo<TRes>
  get stepOneUploadConsentVideo;
}

class _CopyWithImpl$Mutation$StepOneUploadConsentVideo<TRes>
    implements CopyWith$Mutation$StepOneUploadConsentVideo<TRes> {
  _CopyWithImpl$Mutation$StepOneUploadConsentVideo(this._instance, this._then);

  final Mutation$StepOneUploadConsentVideo _instance;

  final TRes Function(Mutation$StepOneUploadConsentVideo) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? stepOneUploadConsentVideo = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$StepOneUploadConsentVideo(
      stepOneUploadConsentVideo:
          stepOneUploadConsentVideo == _undefined ||
              stepOneUploadConsentVideo == null
          ? _instance.stepOneUploadConsentVideo
          : (stepOneUploadConsentVideo
                as Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo<TRes>
  get stepOneUploadConsentVideo {
    final local$stepOneUploadConsentVideo = _instance.stepOneUploadConsentVideo;
    return CopyWith$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo(
      local$stepOneUploadConsentVideo,
      (e) => call(stepOneUploadConsentVideo: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$StepOneUploadConsentVideo<TRes>
    implements CopyWith$Mutation$StepOneUploadConsentVideo<TRes> {
  _CopyWithStubImpl$Mutation$StepOneUploadConsentVideo(this._res);

  final TRes _res;

  call({
    Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo?
    stepOneUploadConsentVideo,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo<TRes>
  get stepOneUploadConsentVideo =>
      CopyWith$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo.stub(
        _res,
      );
}

const documentNodeMutationStepOneUploadConsentVideo = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'StepOneUploadConsentVideo'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'file')),
          type: NamedTypeNode(
            name: NameNode(value: 'Upload'),
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'stepOneUploadConsentVideo'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'file'),
                value: VariableNode(name: NameNode(value: 'file')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'fileUrl'),
                ),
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
Mutation$StepOneUploadConsentVideo _parserFn$Mutation$StepOneUploadConsentVideo(
  Map<String, dynamic> data,
) => Mutation$StepOneUploadConsentVideo.fromJson(data);
typedef OnMutationCompleted$Mutation$StepOneUploadConsentVideo =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$StepOneUploadConsentVideo?,
    );

class Options$Mutation$StepOneUploadConsentVideo
    extends graphql.MutationOptions<Mutation$StepOneUploadConsentVideo> {
  Options$Mutation$StepOneUploadConsentVideo({
    String? operationName,
    Variables$Mutation$StepOneUploadConsentVideo? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepOneUploadConsentVideo? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$StepOneUploadConsentVideo? onCompleted,
    graphql.OnMutationUpdate<Mutation$StepOneUploadConsentVideo>? update,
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
                     : _parserFn$Mutation$StepOneUploadConsentVideo(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationStepOneUploadConsentVideo,
         parserFn: _parserFn$Mutation$StepOneUploadConsentVideo,
       );

  final OnMutationCompleted$Mutation$StepOneUploadConsentVideo?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$StepOneUploadConsentVideo
    extends graphql.WatchQueryOptions<Mutation$StepOneUploadConsentVideo> {
  WatchOptions$Mutation$StepOneUploadConsentVideo({
    String? operationName,
    Variables$Mutation$StepOneUploadConsentVideo? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepOneUploadConsentVideo? typedOptimisticResult,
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
         document: documentNodeMutationStepOneUploadConsentVideo,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$StepOneUploadConsentVideo,
       );
}

extension ClientExtension$Mutation$StepOneUploadConsentVideo
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$StepOneUploadConsentVideo>>
  mutate$StepOneUploadConsentVideo([
    Options$Mutation$StepOneUploadConsentVideo? options,
  ]) async => mutate(
    options ?? Options$Mutation$StepOneUploadConsentVideo(),
  );

  graphql.ObservableQuery<Mutation$StepOneUploadConsentVideo>
  watchMutation$StepOneUploadConsentVideo([
    WatchOptions$Mutation$StepOneUploadConsentVideo? options,
  ]) => watchMutation(
    options ?? WatchOptions$Mutation$StepOneUploadConsentVideo(),
  );
}

class Mutation$StepOneUploadConsentVideo$HookResult {
  Mutation$StepOneUploadConsentVideo$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$StepOneUploadConsentVideo runMutation;

  final graphql.QueryResult<Mutation$StepOneUploadConsentVideo> result;
}

Mutation$StepOneUploadConsentVideo$HookResult
useMutation$StepOneUploadConsentVideo([
  WidgetOptions$Mutation$StepOneUploadConsentVideo? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$StepOneUploadConsentVideo(),
  );
  return Mutation$StepOneUploadConsentVideo$HookResult(
    ({variables, optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables?.toJson() ?? const {},
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$StepOneUploadConsentVideo>
useWatchMutation$StepOneUploadConsentVideo([
  WatchOptions$Mutation$StepOneUploadConsentVideo? options,
]) => graphql_flutter.useWatchMutation(
  options ?? WatchOptions$Mutation$StepOneUploadConsentVideo(),
);

class WidgetOptions$Mutation$StepOneUploadConsentVideo
    extends graphql.MutationOptions<Mutation$StepOneUploadConsentVideo> {
  WidgetOptions$Mutation$StepOneUploadConsentVideo({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepOneUploadConsentVideo? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$StepOneUploadConsentVideo? onCompleted,
    graphql.OnMutationUpdate<Mutation$StepOneUploadConsentVideo>? update,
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
                     : _parserFn$Mutation$StepOneUploadConsentVideo(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationStepOneUploadConsentVideo,
         parserFn: _parserFn$Mutation$StepOneUploadConsentVideo,
       );

  final OnMutationCompleted$Mutation$StepOneUploadConsentVideo?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$StepOneUploadConsentVideo =
    graphql.MultiSourceResult<Mutation$StepOneUploadConsentVideo> Function({
      Variables$Mutation$StepOneUploadConsentVideo? variables,
      Object? optimisticResult,
      Mutation$StepOneUploadConsentVideo? typedOptimisticResult,
    });
typedef Builder$Mutation$StepOneUploadConsentVideo =
    widgets.Widget Function(
      RunMutation$Mutation$StepOneUploadConsentVideo,
      graphql.QueryResult<Mutation$StepOneUploadConsentVideo>?,
    );

class Mutation$StepOneUploadConsentVideo$Widget
    extends graphql_flutter.Mutation<Mutation$StepOneUploadConsentVideo> {
  Mutation$StepOneUploadConsentVideo$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$StepOneUploadConsentVideo? options,
    required Builder$Mutation$StepOneUploadConsentVideo builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$StepOneUploadConsentVideo(),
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

class Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo {
  Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo({
    this.fileUrl,
    required this.message,
    required this.success,
    this.$__typename = 'StepOneUploadConsentVideoResponse',
  });

  factory Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$fileUrl = json['fileUrl'];
    final l$message = json['message'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    return Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo(
      fileUrl: l$fileUrl as String?,
      message: l$message as String,
      success: l$success as bool,
      $__typename: l$$__typename as String,
    );
  }

  final String? fileUrl;

  final String message;

  final bool success;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$fileUrl = fileUrl;
    resultData['fileUrl'] = l$fileUrl;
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
    final l$fileUrl = fileUrl;
    final l$message = message;
    final l$success = success;
    final l$$__typename = $__typename;
    return Object.hashAll([l$fileUrl, l$message, l$success, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$fileUrl = fileUrl;
    final lOther$fileUrl = other.fileUrl;
    if (l$fileUrl != lOther$fileUrl) {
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

extension UtilityExtension$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo
    on Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo {
  CopyWith$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo<
    Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo
  >
  get copyWith =>
      CopyWith$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo<
  TRes
> {
  factory CopyWith$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo(
    Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo instance,
    TRes Function(Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo)
    then,
  ) = _CopyWithImpl$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo;

  factory CopyWith$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo;

  TRes call({
    String? fileUrl,
    String? message,
    bool? success,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo<
  TRes
>
    implements
        CopyWith$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo<
          TRes
        > {
  _CopyWithImpl$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo(
    this._instance,
    this._then,
  );

  final Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo _instance;

  final TRes Function(
    Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? fileUrl = _undefined,
    Object? message = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo(
      fileUrl: fileUrl == _undefined ? _instance.fileUrl : (fileUrl as String?),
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

class _CopyWithStubImpl$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo<
  TRes
>
    implements
        CopyWith$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo<
          TRes
        > {
  _CopyWithStubImpl$Mutation$StepOneUploadConsentVideo$stepOneUploadConsentVideo(
    this._res,
  );

  final TRes _res;

  call({
    String? fileUrl,
    String? message,
    bool? success,
    String? $__typename,
  }) => _res;
}
