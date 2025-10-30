import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetOnboardingProgress {
  factory Variables$Query$GetOnboardingProgress({required String userId}) =>
      Variables$Query$GetOnboardingProgress._({'userId': userId});

  Variables$Query$GetOnboardingProgress._(this._$data);

  factory Variables$Query$GetOnboardingProgress.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$userId = data['userId'];
    result$data['userId'] = l$userId as String;
    return Variables$Query$GetOnboardingProgress._(result$data);
  }

  Map<String, dynamic> _$data;

  String get userId => _$data['userId'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$userId = userId;
    result$data['userId'] = l$userId;
    return result$data;
  }

  CopyWith$Variables$Query$GetOnboardingProgress<
    Variables$Query$GetOnboardingProgress
  >
  get copyWith =>
      CopyWith$Variables$Query$GetOnboardingProgress(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetOnboardingProgress ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$userId = userId;
    return Object.hashAll([l$userId]);
  }
}

abstract class CopyWith$Variables$Query$GetOnboardingProgress<TRes> {
  factory CopyWith$Variables$Query$GetOnboardingProgress(
    Variables$Query$GetOnboardingProgress instance,
    TRes Function(Variables$Query$GetOnboardingProgress) then,
  ) = _CopyWithImpl$Variables$Query$GetOnboardingProgress;

  factory CopyWith$Variables$Query$GetOnboardingProgress.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetOnboardingProgress;

  TRes call({String? userId});
}

class _CopyWithImpl$Variables$Query$GetOnboardingProgress<TRes>
    implements CopyWith$Variables$Query$GetOnboardingProgress<TRes> {
  _CopyWithImpl$Variables$Query$GetOnboardingProgress(
    this._instance,
    this._then,
  );

  final Variables$Query$GetOnboardingProgress _instance;

  final TRes Function(Variables$Query$GetOnboardingProgress) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? userId = _undefined}) => _then(
    Variables$Query$GetOnboardingProgress._({
      ..._instance._$data,
      if (userId != _undefined && userId != null) 'userId': (userId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetOnboardingProgress<TRes>
    implements CopyWith$Variables$Query$GetOnboardingProgress<TRes> {
  _CopyWithStubImpl$Variables$Query$GetOnboardingProgress(this._res);

  final TRes _res;

  call({String? userId}) => _res;
}

class Query$GetOnboardingProgress {
  Query$GetOnboardingProgress({
    required this.getOnboardingProgress,
    this.$__typename = 'Query',
  });

  factory Query$GetOnboardingProgress.fromJson(Map<String, dynamic> json) {
    final l$getOnboardingProgress = json['getOnboardingProgress'];
    final l$$__typename = json['__typename'];
    return Query$GetOnboardingProgress(
      getOnboardingProgress:
          Query$GetOnboardingProgress$getOnboardingProgress.fromJson(
            l$getOnboardingProgress as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final Query$GetOnboardingProgress$getOnboardingProgress getOnboardingProgress;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$getOnboardingProgress = getOnboardingProgress;
    resultData['getOnboardingProgress'] = l$getOnboardingProgress.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$getOnboardingProgress = getOnboardingProgress;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getOnboardingProgress, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOnboardingProgress ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getOnboardingProgress = getOnboardingProgress;
    final lOther$getOnboardingProgress = other.getOnboardingProgress;
    if (l$getOnboardingProgress != lOther$getOnboardingProgress) {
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

extension UtilityExtension$Query$GetOnboardingProgress
    on Query$GetOnboardingProgress {
  CopyWith$Query$GetOnboardingProgress<Query$GetOnboardingProgress>
  get copyWith => CopyWith$Query$GetOnboardingProgress(this, (i) => i);
}

abstract class CopyWith$Query$GetOnboardingProgress<TRes> {
  factory CopyWith$Query$GetOnboardingProgress(
    Query$GetOnboardingProgress instance,
    TRes Function(Query$GetOnboardingProgress) then,
  ) = _CopyWithImpl$Query$GetOnboardingProgress;

  factory CopyWith$Query$GetOnboardingProgress.stub(TRes res) =
      _CopyWithStubImpl$Query$GetOnboardingProgress;

  TRes call({
    Query$GetOnboardingProgress$getOnboardingProgress? getOnboardingProgress,
    String? $__typename,
  });
  CopyWith$Query$GetOnboardingProgress$getOnboardingProgress<TRes>
  get getOnboardingProgress;
}

class _CopyWithImpl$Query$GetOnboardingProgress<TRes>
    implements CopyWith$Query$GetOnboardingProgress<TRes> {
  _CopyWithImpl$Query$GetOnboardingProgress(this._instance, this._then);

  final Query$GetOnboardingProgress _instance;

  final TRes Function(Query$GetOnboardingProgress) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getOnboardingProgress = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetOnboardingProgress(
      getOnboardingProgress:
          getOnboardingProgress == _undefined || getOnboardingProgress == null
          ? _instance.getOnboardingProgress
          : (getOnboardingProgress
                as Query$GetOnboardingProgress$getOnboardingProgress),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetOnboardingProgress$getOnboardingProgress<TRes>
  get getOnboardingProgress {
    final local$getOnboardingProgress = _instance.getOnboardingProgress;
    return CopyWith$Query$GetOnboardingProgress$getOnboardingProgress(
      local$getOnboardingProgress,
      (e) => call(getOnboardingProgress: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetOnboardingProgress<TRes>
    implements CopyWith$Query$GetOnboardingProgress<TRes> {
  _CopyWithStubImpl$Query$GetOnboardingProgress(this._res);

  final TRes _res;

  call({
    Query$GetOnboardingProgress$getOnboardingProgress? getOnboardingProgress,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetOnboardingProgress$getOnboardingProgress<TRes>
  get getOnboardingProgress =>
      CopyWith$Query$GetOnboardingProgress$getOnboardingProgress.stub(_res);
}

const documentNodeQueryGetOnboardingProgress = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetOnboardingProgress'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'userId')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getOnboardingProgress'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'userId'),
                value: VariableNode(name: NameNode(value: 'userId')),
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
                  name: NameNode(value: 'progress'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'influencerId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'currentStep'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'status'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'completedSteps'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'totalSteps'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'completionPercentage'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'lastCompletedAt'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'questionnaireAnswers'),
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'id'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'influencerId'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'questionId'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'answer'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'createdAt'),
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
                        name: NameNode(value: 'interviewSessions'),
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'id'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'influencerId'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'interviewChatId'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'createdAt'),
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
          FieldNode(
            name: NameNode(value: '__typename'),
          ),
        ],
      ),
    ),
  ],
);
Query$GetOnboardingProgress _parserFn$Query$GetOnboardingProgress(
  Map<String, dynamic> data,
) => Query$GetOnboardingProgress.fromJson(data);
typedef OnQueryComplete$Query$GetOnboardingProgress =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Query$GetOnboardingProgress?,
    );

class Options$Query$GetOnboardingProgress
    extends graphql.QueryOptions<Query$GetOnboardingProgress> {
  Options$Query$GetOnboardingProgress({
    String? operationName,
    required Variables$Query$GetOnboardingProgress variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetOnboardingProgress? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetOnboardingProgress? onComplete,
    graphql.OnQueryError? onError,
  }) : onCompleteWithParsed = onComplete,
       super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         pollInterval: pollInterval,
         context: context,
         onComplete: onComplete == null
             ? null
             : (data) => onComplete(
                 data,
                 data == null
                     ? null
                     : _parserFn$Query$GetOnboardingProgress(data),
               ),
         onError: onError,
         document: documentNodeQueryGetOnboardingProgress,
         parserFn: _parserFn$Query$GetOnboardingProgress,
       );

  final OnQueryComplete$Query$GetOnboardingProgress? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetOnboardingProgress
    extends graphql.WatchQueryOptions<Query$GetOnboardingProgress> {
  WatchOptions$Query$GetOnboardingProgress({
    String? operationName,
    required Variables$Query$GetOnboardingProgress variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetOnboardingProgress? typedOptimisticResult,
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
         document: documentNodeQueryGetOnboardingProgress,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetOnboardingProgress,
       );
}

class FetchMoreOptions$Query$GetOnboardingProgress
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetOnboardingProgress({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$GetOnboardingProgress variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeQueryGetOnboardingProgress,
       );
}

extension ClientExtension$Query$GetOnboardingProgress on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetOnboardingProgress>>
  query$GetOnboardingProgress(
    Options$Query$GetOnboardingProgress options,
  ) async => query(options);

  graphql.ObservableQuery<Query$GetOnboardingProgress>
  watchQuery$GetOnboardingProgress(
    WatchOptions$Query$GetOnboardingProgress options,
  ) => watchQuery(options);

  void writeQuery$GetOnboardingProgress({
    required Query$GetOnboardingProgress data,
    required Variables$Query$GetOnboardingProgress variables,
    bool broadcast = true,
  }) => writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetOnboardingProgress,
      ),
      variables: variables.toJson(),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetOnboardingProgress? readQuery$GetOnboardingProgress({
    required Variables$Query$GetOnboardingProgress variables,
    bool optimistic = true,
  }) {
    final result = readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetOnboardingProgress,
        ),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetOnboardingProgress.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetOnboardingProgress>
useQuery$GetOnboardingProgress(Options$Query$GetOnboardingProgress options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$GetOnboardingProgress>
useWatchQuery$GetOnboardingProgress(
  WatchOptions$Query$GetOnboardingProgress options,
) => graphql_flutter.useWatchQuery(options);

class Query$GetOnboardingProgress$Widget
    extends graphql_flutter.Query<Query$GetOnboardingProgress> {
  Query$GetOnboardingProgress$Widget({
    widgets.Key? key,
    required Options$Query$GetOnboardingProgress options,
    required graphql_flutter.QueryBuilder<Query$GetOnboardingProgress> builder,
  }) : super(key: key, options: options, builder: builder);
}

class Query$GetOnboardingProgress$getOnboardingProgress {
  Query$GetOnboardingProgress$getOnboardingProgress({
    required this.success,
    required this.message,
    this.progress,
    this.$__typename = 'GetOnboardingProgressResponse',
  });

  factory Query$GetOnboardingProgress$getOnboardingProgress.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$progress = json['progress'];
    final l$$__typename = json['__typename'];
    return Query$GetOnboardingProgress$getOnboardingProgress(
      success: l$success as bool,
      message: l$message as String,
      progress: l$progress == null
          ? null
          : Query$GetOnboardingProgress$getOnboardingProgress$progress.fromJson(
              l$progress as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final bool success;

  final String message;

  final Query$GetOnboardingProgress$getOnboardingProgress$progress? progress;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$success = success;
    resultData['success'] = l$success;
    final l$message = message;
    resultData['message'] = l$message;
    final l$progress = progress;
    resultData['progress'] = l$progress?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$success = success;
    final l$message = message;
    final l$progress = progress;
    final l$$__typename = $__typename;
    return Object.hashAll([l$success, l$message, l$progress, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOnboardingProgress$getOnboardingProgress ||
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
    final l$progress = progress;
    final lOther$progress = other.progress;
    if (l$progress != lOther$progress) {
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

extension UtilityExtension$Query$GetOnboardingProgress$getOnboardingProgress
    on Query$GetOnboardingProgress$getOnboardingProgress {
  CopyWith$Query$GetOnboardingProgress$getOnboardingProgress<
    Query$GetOnboardingProgress$getOnboardingProgress
  >
  get copyWith => CopyWith$Query$GetOnboardingProgress$getOnboardingProgress(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$GetOnboardingProgress$getOnboardingProgress<
  TRes
> {
  factory CopyWith$Query$GetOnboardingProgress$getOnboardingProgress(
    Query$GetOnboardingProgress$getOnboardingProgress instance,
    TRes Function(Query$GetOnboardingProgress$getOnboardingProgress) then,
  ) = _CopyWithImpl$Query$GetOnboardingProgress$getOnboardingProgress;

  factory CopyWith$Query$GetOnboardingProgress$getOnboardingProgress.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetOnboardingProgress$getOnboardingProgress;

  TRes call({
    bool? success,
    String? message,
    Query$GetOnboardingProgress$getOnboardingProgress$progress? progress,
    String? $__typename,
  });
  CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress<TRes>
  get progress;
}

class _CopyWithImpl$Query$GetOnboardingProgress$getOnboardingProgress<TRes>
    implements
        CopyWith$Query$GetOnboardingProgress$getOnboardingProgress<TRes> {
  _CopyWithImpl$Query$GetOnboardingProgress$getOnboardingProgress(
    this._instance,
    this._then,
  );

  final Query$GetOnboardingProgress$getOnboardingProgress _instance;

  final TRes Function(Query$GetOnboardingProgress$getOnboardingProgress) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? progress = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetOnboardingProgress$getOnboardingProgress(
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      message: message == _undefined || message == null
          ? _instance.message
          : (message as String),
      progress: progress == _undefined
          ? _instance.progress
          : (progress
                as Query$GetOnboardingProgress$getOnboardingProgress$progress?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress<TRes>
  get progress {
    final local$progress = _instance.progress;
    return local$progress == null
        ? CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress(
            local$progress,
            (e) => call(progress: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetOnboardingProgress$getOnboardingProgress<TRes>
    implements
        CopyWith$Query$GetOnboardingProgress$getOnboardingProgress<TRes> {
  _CopyWithStubImpl$Query$GetOnboardingProgress$getOnboardingProgress(
    this._res,
  );

  final TRes _res;

  call({
    bool? success,
    String? message,
    Query$GetOnboardingProgress$getOnboardingProgress$progress? progress,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress<TRes>
  get progress =>
      CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress.stub(
        _res,
      );
}

class Query$GetOnboardingProgress$getOnboardingProgress$progress {
  Query$GetOnboardingProgress$getOnboardingProgress$progress({
    required this.influencerId,
    required this.currentStep,
    required this.status,
    required this.completedSteps,
    required this.totalSteps,
    required this.completionPercentage,
    this.lastCompletedAt,
    required this.questionnaireAnswers,
    required this.interviewSessions,
    this.$__typename = 'OnboardingProgress',
  });

  factory Query$GetOnboardingProgress$getOnboardingProgress$progress.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$influencerId = json['influencerId'];
    final l$currentStep = json['currentStep'];
    final l$status = json['status'];
    final l$completedSteps = json['completedSteps'];
    final l$totalSteps = json['totalSteps'];
    final l$completionPercentage = json['completionPercentage'];
    final l$lastCompletedAt = json['lastCompletedAt'];
    final l$questionnaireAnswers = json['questionnaireAnswers'];
    final l$interviewSessions = json['interviewSessions'];
    final l$$__typename = json['__typename'];
    return Query$GetOnboardingProgress$getOnboardingProgress$progress(
      influencerId: l$influencerId as String,
      currentStep: l$currentStep as int,
      status: l$status as String,
      completedSteps: (l$completedSteps as List<dynamic>)
          .map((e) => e as int)
          .toList(),
      totalSteps: l$totalSteps as int,
      completionPercentage: l$completionPercentage as int,
      lastCompletedAt: l$lastCompletedAt as String?,
      questionnaireAnswers: (l$questionnaireAnswers as List<dynamic>)
          .map(
            (e) =>
                Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      interviewSessions: (l$interviewSessions as List<dynamic>)
          .map(
            (e) =>
                Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      $__typename: l$$__typename as String,
    );
  }

  final String influencerId;

  final int currentStep;

  final String status;

  final List<int> completedSteps;

  final int totalSteps;

  final int completionPercentage;

  final String? lastCompletedAt;

  final List<
    Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers
  >
  questionnaireAnswers;

  final List<
    Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions
  >
  interviewSessions;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$influencerId = influencerId;
    resultData['influencerId'] = l$influencerId;
    final l$currentStep = currentStep;
    resultData['currentStep'] = l$currentStep;
    final l$status = status;
    resultData['status'] = l$status;
    final l$completedSteps = completedSteps;
    resultData['completedSteps'] = l$completedSteps.map((e) => e).toList();
    final l$totalSteps = totalSteps;
    resultData['totalSteps'] = l$totalSteps;
    final l$completionPercentage = completionPercentage;
    resultData['completionPercentage'] = l$completionPercentage;
    final l$lastCompletedAt = lastCompletedAt;
    resultData['lastCompletedAt'] = l$lastCompletedAt;
    final l$questionnaireAnswers = questionnaireAnswers;
    resultData['questionnaireAnswers'] = l$questionnaireAnswers
        .map((e) => e.toJson())
        .toList();
    final l$interviewSessions = interviewSessions;
    resultData['interviewSessions'] = l$interviewSessions
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$influencerId = influencerId;
    final l$currentStep = currentStep;
    final l$status = status;
    final l$completedSteps = completedSteps;
    final l$totalSteps = totalSteps;
    final l$completionPercentage = completionPercentage;
    final l$lastCompletedAt = lastCompletedAt;
    final l$questionnaireAnswers = questionnaireAnswers;
    final l$interviewSessions = interviewSessions;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$influencerId,
      l$currentStep,
      l$status,
      Object.hashAll(l$completedSteps.map((v) => v)),
      l$totalSteps,
      l$completionPercentage,
      l$lastCompletedAt,
      Object.hashAll(l$questionnaireAnswers.map((v) => v)),
      Object.hashAll(l$interviewSessions.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOnboardingProgress$getOnboardingProgress$progress ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$influencerId = influencerId;
    final lOther$influencerId = other.influencerId;
    if (l$influencerId != lOther$influencerId) {
      return false;
    }
    final l$currentStep = currentStep;
    final lOther$currentStep = other.currentStep;
    if (l$currentStep != lOther$currentStep) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$completedSteps = completedSteps;
    final lOther$completedSteps = other.completedSteps;
    if (l$completedSteps.length != lOther$completedSteps.length) {
      return false;
    }
    for (var i = 0; i < l$completedSteps.length; i++) {
      final l$completedSteps$entry = l$completedSteps[i];
      final lOther$completedSteps$entry = lOther$completedSteps[i];
      if (l$completedSteps$entry != lOther$completedSteps$entry) {
        return false;
      }
    }
    final l$totalSteps = totalSteps;
    final lOther$totalSteps = other.totalSteps;
    if (l$totalSteps != lOther$totalSteps) {
      return false;
    }
    final l$completionPercentage = completionPercentage;
    final lOther$completionPercentage = other.completionPercentage;
    if (l$completionPercentage != lOther$completionPercentage) {
      return false;
    }
    final l$lastCompletedAt = lastCompletedAt;
    final lOther$lastCompletedAt = other.lastCompletedAt;
    if (l$lastCompletedAt != lOther$lastCompletedAt) {
      return false;
    }
    final l$questionnaireAnswers = questionnaireAnswers;
    final lOther$questionnaireAnswers = other.questionnaireAnswers;
    if (l$questionnaireAnswers.length != lOther$questionnaireAnswers.length) {
      return false;
    }
    for (var i = 0; i < l$questionnaireAnswers.length; i++) {
      final l$questionnaireAnswers$entry = l$questionnaireAnswers[i];
      final lOther$questionnaireAnswers$entry = lOther$questionnaireAnswers[i];
      if (l$questionnaireAnswers$entry != lOther$questionnaireAnswers$entry) {
        return false;
      }
    }
    final l$interviewSessions = interviewSessions;
    final lOther$interviewSessions = other.interviewSessions;
    if (l$interviewSessions.length != lOther$interviewSessions.length) {
      return false;
    }
    for (var i = 0; i < l$interviewSessions.length; i++) {
      final l$interviewSessions$entry = l$interviewSessions[i];
      final lOther$interviewSessions$entry = lOther$interviewSessions[i];
      if (l$interviewSessions$entry != lOther$interviewSessions$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetOnboardingProgress$getOnboardingProgress$progress
    on Query$GetOnboardingProgress$getOnboardingProgress$progress {
  CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress<
    Query$GetOnboardingProgress$getOnboardingProgress$progress
  >
  get copyWith =>
      CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress<
  TRes
> {
  factory CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress(
    Query$GetOnboardingProgress$getOnboardingProgress$progress instance,
    TRes Function(Query$GetOnboardingProgress$getOnboardingProgress$progress)
    then,
  ) = _CopyWithImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress;

  factory CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress;

  TRes call({
    String? influencerId,
    int? currentStep,
    String? status,
    List<int>? completedSteps,
    int? totalSteps,
    int? completionPercentage,
    String? lastCompletedAt,
    List<
      Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers
    >?
    questionnaireAnswers,
    List<
      Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions
    >?
    interviewSessions,
    String? $__typename,
  });
  TRes questionnaireAnswers(
    Iterable<
      Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers
    >
    Function(
      Iterable<
        CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers<
          Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers
        >
      >,
    )
    fn,
  );
  TRes interviewSessions(
    Iterable<
      Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions
    >
    Function(
      Iterable<
        CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions<
          Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions
        >
      >,
    )
    fn,
  );
}

class _CopyWithImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress<
          TRes
        > {
  _CopyWithImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress(
    this._instance,
    this._then,
  );

  final Query$GetOnboardingProgress$getOnboardingProgress$progress _instance;

  final TRes Function(
    Query$GetOnboardingProgress$getOnboardingProgress$progress,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? influencerId = _undefined,
    Object? currentStep = _undefined,
    Object? status = _undefined,
    Object? completedSteps = _undefined,
    Object? totalSteps = _undefined,
    Object? completionPercentage = _undefined,
    Object? lastCompletedAt = _undefined,
    Object? questionnaireAnswers = _undefined,
    Object? interviewSessions = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetOnboardingProgress$getOnboardingProgress$progress(
      influencerId: influencerId == _undefined || influencerId == null
          ? _instance.influencerId
          : (influencerId as String),
      currentStep: currentStep == _undefined || currentStep == null
          ? _instance.currentStep
          : (currentStep as int),
      status: status == _undefined || status == null
          ? _instance.status
          : (status as String),
      completedSteps: completedSteps == _undefined || completedSteps == null
          ? _instance.completedSteps
          : (completedSteps as List<int>),
      totalSteps: totalSteps == _undefined || totalSteps == null
          ? _instance.totalSteps
          : (totalSteps as int),
      completionPercentage:
          completionPercentage == _undefined || completionPercentage == null
          ? _instance.completionPercentage
          : (completionPercentage as int),
      lastCompletedAt: lastCompletedAt == _undefined
          ? _instance.lastCompletedAt
          : (lastCompletedAt as String?),
      questionnaireAnswers:
          questionnaireAnswers == _undefined || questionnaireAnswers == null
          ? _instance.questionnaireAnswers
          : (questionnaireAnswers
                as List<
                  Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers
                >),
      interviewSessions:
          interviewSessions == _undefined || interviewSessions == null
          ? _instance.interviewSessions
          : (interviewSessions
                as List<
                  Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions
                >),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes questionnaireAnswers(
    Iterable<
      Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers
    >
    Function(
      Iterable<
        CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers<
          Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers
        >
      >,
    )
    fn,
  ) => call(
    questionnaireAnswers: fn(
      _instance.questionnaireAnswers.map(
        (e) =>
            CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );

  TRes interviewSessions(
    Iterable<
      Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions
    >
    Function(
      Iterable<
        CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions<
          Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions
        >
      >,
    )
    fn,
  ) => call(
    interviewSessions: fn(
      _instance.interviewSessions.map(
        (e) =>
            CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress<
          TRes
        > {
  _CopyWithStubImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress(
    this._res,
  );

  final TRes _res;

  call({
    String? influencerId,
    int? currentStep,
    String? status,
    List<int>? completedSteps,
    int? totalSteps,
    int? completionPercentage,
    String? lastCompletedAt,
    List<
      Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers
    >?
    questionnaireAnswers,
    List<
      Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions
    >?
    interviewSessions,
    String? $__typename,
  }) => _res;

  questionnaireAnswers(fn) => _res;

  interviewSessions(fn) => _res;
}

class Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers {
  Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers({
    required this.id,
    required this.influencerId,
    required this.questionId,
    this.answer,
    this.createdAt,
    this.updatedAt,
    this.$__typename = 'QuestionnaireAnswer',
  });

  factory Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$influencerId = json['influencerId'];
    final l$questionId = json['questionId'];
    final l$answer = json['answer'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers(
      id: l$id as String,
      influencerId: l$influencerId as String,
      questionId: l$questionId as String,
      answer: l$answer as String?,
      createdAt: l$createdAt as String?,
      updatedAt: l$updatedAt as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String influencerId;

  final String questionId;

  final String? answer;

  final String? createdAt;

  final String? updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$influencerId = influencerId;
    resultData['influencerId'] = l$influencerId;
    final l$questionId = questionId;
    resultData['questionId'] = l$questionId;
    final l$answer = answer;
    resultData['answer'] = l$answer;
    final l$createdAt = createdAt;
    resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$influencerId = influencerId;
    final l$questionId = questionId;
    final l$answer = answer;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$influencerId,
      l$questionId,
      l$answer,
      l$createdAt,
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
            is! Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers ||
        runtimeType != other.runtimeType) {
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
    final l$questionId = questionId;
    final lOther$questionId = other.questionId;
    if (l$questionId != lOther$questionId) {
      return false;
    }
    final l$answer = answer;
    final lOther$answer = other.answer;
    if (l$answer != lOther$answer) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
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

extension UtilityExtension$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers
    on
        Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers {
  CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers<
    Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers
  >
  get copyWith =>
      CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers<
  TRes
> {
  factory CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers(
    Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers
    instance,
    TRes Function(
      Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers,
    )
    then,
  ) = _CopyWithImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers;

  factory CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers;

  TRes call({
    String? id,
    String? influencerId,
    String? questionId,
    String? answer,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers<
          TRes
        > {
  _CopyWithImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers(
    this._instance,
    this._then,
  );

  final Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers
  _instance;

  final TRes Function(
    Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? influencerId = _undefined,
    Object? questionId = _undefined,
    Object? answer = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      influencerId: influencerId == _undefined || influencerId == null
          ? _instance.influencerId
          : (influencerId as String),
      questionId: questionId == _undefined || questionId == null
          ? _instance.questionId
          : (questionId as String),
      answer: answer == _undefined ? _instance.answer : (answer as String?),
      createdAt: createdAt == _undefined
          ? _instance.createdAt
          : (createdAt as String?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers<
          TRes
        > {
  _CopyWithStubImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress$questionnaireAnswers(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? influencerId,
    String? questionId,
    String? answer,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}

class Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions {
  Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions({
    required this.id,
    required this.influencerId,
    required this.interviewChatId,
    this.createdAt,
    this.updatedAt,
    this.$__typename = 'InterviewSession',
  });

  factory Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$influencerId = json['influencerId'];
    final l$interviewChatId = json['interviewChatId'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions(
      id: l$id as String,
      influencerId: l$influencerId as String,
      interviewChatId: l$interviewChatId as String,
      createdAt: l$createdAt as String?,
      updatedAt: l$updatedAt as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String influencerId;

  final String interviewChatId;

  final String? createdAt;

  final String? updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$influencerId = influencerId;
    resultData['influencerId'] = l$influencerId;
    final l$interviewChatId = interviewChatId;
    resultData['interviewChatId'] = l$interviewChatId;
    final l$createdAt = createdAt;
    resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$influencerId = influencerId;
    final l$interviewChatId = interviewChatId;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$influencerId,
      l$interviewChatId,
      l$createdAt,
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
            is! Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions ||
        runtimeType != other.runtimeType) {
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
    final l$interviewChatId = interviewChatId;
    final lOther$interviewChatId = other.interviewChatId;
    if (l$interviewChatId != lOther$interviewChatId) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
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

extension UtilityExtension$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions
    on Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions {
  CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions<
    Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions
  >
  get copyWith =>
      CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions<
  TRes
> {
  factory CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions(
    Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions
    instance,
    TRes Function(
      Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions,
    )
    then,
  ) = _CopyWithImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions;

  factory CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions;

  TRes call({
    String? id,
    String? influencerId,
    String? interviewChatId,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions<
          TRes
        > {
  _CopyWithImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions(
    this._instance,
    this._then,
  );

  final Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions
  _instance;

  final TRes Function(
    Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? influencerId = _undefined,
    Object? interviewChatId = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      influencerId: influencerId == _undefined || influencerId == null
          ? _instance.influencerId
          : (influencerId as String),
      interviewChatId: interviewChatId == _undefined || interviewChatId == null
          ? _instance.interviewChatId
          : (interviewChatId as String),
      createdAt: createdAt == _undefined
          ? _instance.createdAt
          : (createdAt as String?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions<
          TRes
        > {
  _CopyWithStubImpl$Query$GetOnboardingProgress$getOnboardingProgress$progress$interviewSessions(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? influencerId,
    String? interviewChatId,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}
