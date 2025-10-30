import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$GetOnboardingStepData {
  Query$GetOnboardingStepData({
    this.getOnboardingStepData,
    this.$__typename = 'Query',
  });

  factory Query$GetOnboardingStepData.fromJson(Map<String, dynamic> json) {
    final l$getOnboardingStepData = json['getOnboardingStepData'];
    final l$$__typename = json['__typename'];
    return Query$GetOnboardingStepData(
      getOnboardingStepData: l$getOnboardingStepData == null
          ? null
          : Query$GetOnboardingStepData$getOnboardingStepData.fromJson(
              l$getOnboardingStepData as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Query$GetOnboardingStepData$getOnboardingStepData?
  getOnboardingStepData;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$getOnboardingStepData = getOnboardingStepData;
    resultData['getOnboardingStepData'] = l$getOnboardingStepData?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$getOnboardingStepData = getOnboardingStepData;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getOnboardingStepData, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOnboardingStepData ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getOnboardingStepData = getOnboardingStepData;
    final lOther$getOnboardingStepData = other.getOnboardingStepData;
    if (l$getOnboardingStepData != lOther$getOnboardingStepData) {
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

extension UtilityExtension$Query$GetOnboardingStepData
    on Query$GetOnboardingStepData {
  CopyWith$Query$GetOnboardingStepData<Query$GetOnboardingStepData>
  get copyWith => CopyWith$Query$GetOnboardingStepData(this, (i) => i);
}

abstract class CopyWith$Query$GetOnboardingStepData<TRes> {
  factory CopyWith$Query$GetOnboardingStepData(
    Query$GetOnboardingStepData instance,
    TRes Function(Query$GetOnboardingStepData) then,
  ) = _CopyWithImpl$Query$GetOnboardingStepData;

  factory CopyWith$Query$GetOnboardingStepData.stub(TRes res) =
      _CopyWithStubImpl$Query$GetOnboardingStepData;

  TRes call({
    Query$GetOnboardingStepData$getOnboardingStepData? getOnboardingStepData,
    String? $__typename,
  });
  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData<TRes>
  get getOnboardingStepData;
}

class _CopyWithImpl$Query$GetOnboardingStepData<TRes>
    implements CopyWith$Query$GetOnboardingStepData<TRes> {
  _CopyWithImpl$Query$GetOnboardingStepData(this._instance, this._then);

  final Query$GetOnboardingStepData _instance;

  final TRes Function(Query$GetOnboardingStepData) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getOnboardingStepData = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetOnboardingStepData(
      getOnboardingStepData: getOnboardingStepData == _undefined
          ? _instance.getOnboardingStepData
          : (getOnboardingStepData
                as Query$GetOnboardingStepData$getOnboardingStepData?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData<TRes>
  get getOnboardingStepData {
    final local$getOnboardingStepData = _instance.getOnboardingStepData;
    return local$getOnboardingStepData == null
        ? CopyWith$Query$GetOnboardingStepData$getOnboardingStepData.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetOnboardingStepData$getOnboardingStepData(
            local$getOnboardingStepData,
            (e) => call(getOnboardingStepData: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetOnboardingStepData<TRes>
    implements CopyWith$Query$GetOnboardingStepData<TRes> {
  _CopyWithStubImpl$Query$GetOnboardingStepData(this._res);

  final TRes _res;

  call({
    Query$GetOnboardingStepData$getOnboardingStepData? getOnboardingStepData,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData<TRes>
  get getOnboardingStepData =>
      CopyWith$Query$GetOnboardingStepData$getOnboardingStepData.stub(_res);
}

const documentNodeQueryGetOnboardingStepData = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetOnboardingStepData'),
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getOnboardingStepData'),
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'STEP1'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'consentVideoUrl'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'govtId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'selfieWithGovtIdUrl'),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'STEP2'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'bio'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'displayName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'avatarVideoUrls'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'profileImageUrl'),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'STEP3'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'answers'),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'STEP4'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'chatId'),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'STEP5'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'socialMediaLinks'),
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
Query$GetOnboardingStepData _parserFn$Query$GetOnboardingStepData(
  Map<String, dynamic> data,
) => Query$GetOnboardingStepData.fromJson(data);
typedef OnQueryComplete$Query$GetOnboardingStepData =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Query$GetOnboardingStepData?,
    );

class Options$Query$GetOnboardingStepData
    extends graphql.QueryOptions<Query$GetOnboardingStepData> {
  Options$Query$GetOnboardingStepData({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetOnboardingStepData? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetOnboardingStepData? onComplete,
    graphql.OnQueryError? onError,
  }) : onCompleteWithParsed = onComplete,
       super(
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
                     : _parserFn$Query$GetOnboardingStepData(data),
               ),
         onError: onError,
         document: documentNodeQueryGetOnboardingStepData,
         parserFn: _parserFn$Query$GetOnboardingStepData,
       );

  final OnQueryComplete$Query$GetOnboardingStepData? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetOnboardingStepData
    extends graphql.WatchQueryOptions<Query$GetOnboardingStepData> {
  WatchOptions$Query$GetOnboardingStepData({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetOnboardingStepData? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeQueryGetOnboardingStepData,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetOnboardingStepData,
       );
}

class FetchMoreOptions$Query$GetOnboardingStepData
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetOnboardingStepData({
    required graphql.UpdateQuery updateQuery,
  }) : super(
         updateQuery: updateQuery,
         document: documentNodeQueryGetOnboardingStepData,
       );
}

extension ClientExtension$Query$GetOnboardingStepData on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetOnboardingStepData>>
  query$GetOnboardingStepData([
    Options$Query$GetOnboardingStepData? options,
  ]) async =>
      query(options ?? Options$Query$GetOnboardingStepData());

  graphql.ObservableQuery<Query$GetOnboardingStepData>
  watchQuery$GetOnboardingStepData([
    WatchOptions$Query$GetOnboardingStepData? options,
  ]) => watchQuery(options ?? WatchOptions$Query$GetOnboardingStepData());

  void writeQuery$GetOnboardingStepData({
    required Query$GetOnboardingStepData data,
    bool broadcast = true,
  }) => writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetOnboardingStepData,
      ),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetOnboardingStepData? readQuery$GetOnboardingStepData({
    bool optimistic = true,
  }) {
    final result = readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetOnboardingStepData,
        ),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetOnboardingStepData.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetOnboardingStepData>
useQuery$GetOnboardingStepData([
  Options$Query$GetOnboardingStepData? options,
]) =>
    graphql_flutter.useQuery(options ?? Options$Query$GetOnboardingStepData());
graphql.ObservableQuery<Query$GetOnboardingStepData>
useWatchQuery$GetOnboardingStepData([
  WatchOptions$Query$GetOnboardingStepData? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$GetOnboardingStepData(),
);

class Query$GetOnboardingStepData$Widget
    extends graphql_flutter.Query<Query$GetOnboardingStepData> {
  Query$GetOnboardingStepData$Widget({
    widgets.Key? key,
    Options$Query$GetOnboardingStepData? options,
    required graphql_flutter.QueryBuilder<Query$GetOnboardingStepData> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetOnboardingStepData(),
         builder: builder,
       );
}

class Query$GetOnboardingStepData$getOnboardingStepData {
  Query$GetOnboardingStepData$getOnboardingStepData({
    this.STEP1,
    this.STEP2,
    this.STEP3,
    this.STEP4,
    this.STEP5,
    this.$__typename = 'OnboardingStepData',
  });

  factory Query$GetOnboardingStepData$getOnboardingStepData.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$STEP1 = json['STEP1'];
    final l$STEP2 = json['STEP2'];
    final l$STEP3 = json['STEP3'];
    final l$STEP4 = json['STEP4'];
    final l$STEP5 = json['STEP5'];
    final l$$__typename = json['__typename'];
    return Query$GetOnboardingStepData$getOnboardingStepData(
      STEP1: l$STEP1 == null
          ? null
          : Query$GetOnboardingStepData$getOnboardingStepData$STEP1.fromJson(
              l$STEP1 as Map<String, dynamic>,
            ),
      STEP2: l$STEP2 == null
          ? null
          : Query$GetOnboardingStepData$getOnboardingStepData$STEP2.fromJson(
              l$STEP2 as Map<String, dynamic>,
            ),
      STEP3: l$STEP3 == null
          ? null
          : Query$GetOnboardingStepData$getOnboardingStepData$STEP3.fromJson(
              l$STEP3 as Map<String, dynamic>,
            ),
      STEP4: l$STEP4 == null
          ? null
          : Query$GetOnboardingStepData$getOnboardingStepData$STEP4.fromJson(
              l$STEP4 as Map<String, dynamic>,
            ),
      STEP5: l$STEP5 == null
          ? null
          : Query$GetOnboardingStepData$getOnboardingStepData$STEP5.fromJson(
              l$STEP5 as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Query$GetOnboardingStepData$getOnboardingStepData$STEP1? STEP1;

  final Query$GetOnboardingStepData$getOnboardingStepData$STEP2? STEP2;

  final Query$GetOnboardingStepData$getOnboardingStepData$STEP3? STEP3;

  final Query$GetOnboardingStepData$getOnboardingStepData$STEP4? STEP4;

  final Query$GetOnboardingStepData$getOnboardingStepData$STEP5? STEP5;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$STEP1 = STEP1;
    resultData['STEP1'] = l$STEP1?.toJson();
    final l$STEP2 = STEP2;
    resultData['STEP2'] = l$STEP2?.toJson();
    final l$STEP3 = STEP3;
    resultData['STEP3'] = l$STEP3?.toJson();
    final l$STEP4 = STEP4;
    resultData['STEP4'] = l$STEP4?.toJson();
    final l$STEP5 = STEP5;
    resultData['STEP5'] = l$STEP5?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$STEP1 = STEP1;
    final l$STEP2 = STEP2;
    final l$STEP3 = STEP3;
    final l$STEP4 = STEP4;
    final l$STEP5 = STEP5;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$STEP1,
      l$STEP2,
      l$STEP3,
      l$STEP4,
      l$STEP5,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOnboardingStepData$getOnboardingStepData ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$STEP1 = STEP1;
    final lOther$STEP1 = other.STEP1;
    if (l$STEP1 != lOther$STEP1) {
      return false;
    }
    final l$STEP2 = STEP2;
    final lOther$STEP2 = other.STEP2;
    if (l$STEP2 != lOther$STEP2) {
      return false;
    }
    final l$STEP3 = STEP3;
    final lOther$STEP3 = other.STEP3;
    if (l$STEP3 != lOther$STEP3) {
      return false;
    }
    final l$STEP4 = STEP4;
    final lOther$STEP4 = other.STEP4;
    if (l$STEP4 != lOther$STEP4) {
      return false;
    }
    final l$STEP5 = STEP5;
    final lOther$STEP5 = other.STEP5;
    if (l$STEP5 != lOther$STEP5) {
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

extension UtilityExtension$Query$GetOnboardingStepData$getOnboardingStepData
    on Query$GetOnboardingStepData$getOnboardingStepData {
  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData<
    Query$GetOnboardingStepData$getOnboardingStepData
  >
  get copyWith => CopyWith$Query$GetOnboardingStepData$getOnboardingStepData(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$GetOnboardingStepData$getOnboardingStepData<
  TRes
> {
  factory CopyWith$Query$GetOnboardingStepData$getOnboardingStepData(
    Query$GetOnboardingStepData$getOnboardingStepData instance,
    TRes Function(Query$GetOnboardingStepData$getOnboardingStepData) then,
  ) = _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData;

  factory CopyWith$Query$GetOnboardingStepData$getOnboardingStepData.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData;

  TRes call({
    Query$GetOnboardingStepData$getOnboardingStepData$STEP1? STEP1,
    Query$GetOnboardingStepData$getOnboardingStepData$STEP2? STEP2,
    Query$GetOnboardingStepData$getOnboardingStepData$STEP3? STEP3,
    Query$GetOnboardingStepData$getOnboardingStepData$STEP4? STEP4,
    Query$GetOnboardingStepData$getOnboardingStepData$STEP5? STEP5,
    String? $__typename,
  });
  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP1<TRes>
  get STEP1;
  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP2<TRes>
  get STEP2;
  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP3<TRes>
  get STEP3;
  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP4<TRes>
  get STEP4;
  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP5<TRes>
  get STEP5;
}

class _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData<TRes>
    implements
        CopyWith$Query$GetOnboardingStepData$getOnboardingStepData<TRes> {
  _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData(
    this._instance,
    this._then,
  );

  final Query$GetOnboardingStepData$getOnboardingStepData _instance;

  final TRes Function(Query$GetOnboardingStepData$getOnboardingStepData) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? STEP1 = _undefined,
    Object? STEP2 = _undefined,
    Object? STEP3 = _undefined,
    Object? STEP4 = _undefined,
    Object? STEP5 = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetOnboardingStepData$getOnboardingStepData(
      STEP1: STEP1 == _undefined
          ? _instance.STEP1
          : (STEP1 as Query$GetOnboardingStepData$getOnboardingStepData$STEP1?),
      STEP2: STEP2 == _undefined
          ? _instance.STEP2
          : (STEP2 as Query$GetOnboardingStepData$getOnboardingStepData$STEP2?),
      STEP3: STEP3 == _undefined
          ? _instance.STEP3
          : (STEP3 as Query$GetOnboardingStepData$getOnboardingStepData$STEP3?),
      STEP4: STEP4 == _undefined
          ? _instance.STEP4
          : (STEP4 as Query$GetOnboardingStepData$getOnboardingStepData$STEP4?),
      STEP5: STEP5 == _undefined
          ? _instance.STEP5
          : (STEP5 as Query$GetOnboardingStepData$getOnboardingStepData$STEP5?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP1<TRes>
  get STEP1 {
    final local$STEP1 = _instance.STEP1;
    return local$STEP1 == null
        ? CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP1.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP1(
            local$STEP1,
            (e) => call(STEP1: e),
          );
  }

  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP2<TRes>
  get STEP2 {
    final local$STEP2 = _instance.STEP2;
    return local$STEP2 == null
        ? CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP2.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP2(
            local$STEP2,
            (e) => call(STEP2: e),
          );
  }

  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP3<TRes>
  get STEP3 {
    final local$STEP3 = _instance.STEP3;
    return local$STEP3 == null
        ? CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP3.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP3(
            local$STEP3,
            (e) => call(STEP3: e),
          );
  }

  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP4<TRes>
  get STEP4 {
    final local$STEP4 = _instance.STEP4;
    return local$STEP4 == null
        ? CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP4.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP4(
            local$STEP4,
            (e) => call(STEP4: e),
          );
  }

  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP5<TRes>
  get STEP5 {
    final local$STEP5 = _instance.STEP5;
    return local$STEP5 == null
        ? CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP5.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP5(
            local$STEP5,
            (e) => call(STEP5: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData<TRes>
    implements
        CopyWith$Query$GetOnboardingStepData$getOnboardingStepData<TRes> {
  _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData(
    this._res,
  );

  final TRes _res;

  call({
    Query$GetOnboardingStepData$getOnboardingStepData$STEP1? STEP1,
    Query$GetOnboardingStepData$getOnboardingStepData$STEP2? STEP2,
    Query$GetOnboardingStepData$getOnboardingStepData$STEP3? STEP3,
    Query$GetOnboardingStepData$getOnboardingStepData$STEP4? STEP4,
    Query$GetOnboardingStepData$getOnboardingStepData$STEP5? STEP5,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP1<TRes>
  get STEP1 =>
      CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP1.stub(
        _res,
      );

  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP2<TRes>
  get STEP2 =>
      CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP2.stub(
        _res,
      );

  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP3<TRes>
  get STEP3 =>
      CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP3.stub(
        _res,
      );

  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP4<TRes>
  get STEP4 =>
      CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP4.stub(
        _res,
      );

  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP5<TRes>
  get STEP5 =>
      CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP5.stub(
        _res,
      );
}

class Query$GetOnboardingStepData$getOnboardingStepData$STEP1 {
  Query$GetOnboardingStepData$getOnboardingStepData$STEP1({
    this.consentVideoUrl,
    this.govtId,
    this.selfieWithGovtIdUrl,
    this.$__typename = 'Step1',
  });

  factory Query$GetOnboardingStepData$getOnboardingStepData$STEP1.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$consentVideoUrl = json['consentVideoUrl'];
    final l$govtId = json['govtId'];
    final l$selfieWithGovtIdUrl = json['selfieWithGovtIdUrl'];
    final l$$__typename = json['__typename'];
    return Query$GetOnboardingStepData$getOnboardingStepData$STEP1(
      consentVideoUrl: l$consentVideoUrl as String?,
      govtId: l$govtId as String?,
      selfieWithGovtIdUrl: l$selfieWithGovtIdUrl as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String? consentVideoUrl;

  final String? govtId;

  final String? selfieWithGovtIdUrl;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$consentVideoUrl = consentVideoUrl;
    resultData['consentVideoUrl'] = l$consentVideoUrl;
    final l$govtId = govtId;
    resultData['govtId'] = l$govtId;
    final l$selfieWithGovtIdUrl = selfieWithGovtIdUrl;
    resultData['selfieWithGovtIdUrl'] = l$selfieWithGovtIdUrl;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$consentVideoUrl = consentVideoUrl;
    final l$govtId = govtId;
    final l$selfieWithGovtIdUrl = selfieWithGovtIdUrl;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$consentVideoUrl,
      l$govtId,
      l$selfieWithGovtIdUrl,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOnboardingStepData$getOnboardingStepData$STEP1 ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$consentVideoUrl = consentVideoUrl;
    final lOther$consentVideoUrl = other.consentVideoUrl;
    if (l$consentVideoUrl != lOther$consentVideoUrl) {
      return false;
    }
    final l$govtId = govtId;
    final lOther$govtId = other.govtId;
    if (l$govtId != lOther$govtId) {
      return false;
    }
    final l$selfieWithGovtIdUrl = selfieWithGovtIdUrl;
    final lOther$selfieWithGovtIdUrl = other.selfieWithGovtIdUrl;
    if (l$selfieWithGovtIdUrl != lOther$selfieWithGovtIdUrl) {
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

extension UtilityExtension$Query$GetOnboardingStepData$getOnboardingStepData$STEP1
    on Query$GetOnboardingStepData$getOnboardingStepData$STEP1 {
  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP1<
    Query$GetOnboardingStepData$getOnboardingStepData$STEP1
  >
  get copyWith =>
      CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP1(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP1<
  TRes
> {
  factory CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP1(
    Query$GetOnboardingStepData$getOnboardingStepData$STEP1 instance,
    TRes Function(Query$GetOnboardingStepData$getOnboardingStepData$STEP1) then,
  ) = _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP1;

  factory CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP1.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP1;

  TRes call({
    String? consentVideoUrl,
    String? govtId,
    String? selfieWithGovtIdUrl,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP1<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP1<TRes> {
  _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP1(
    this._instance,
    this._then,
  );

  final Query$GetOnboardingStepData$getOnboardingStepData$STEP1 _instance;

  final TRes Function(Query$GetOnboardingStepData$getOnboardingStepData$STEP1)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? consentVideoUrl = _undefined,
    Object? govtId = _undefined,
    Object? selfieWithGovtIdUrl = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetOnboardingStepData$getOnboardingStepData$STEP1(
      consentVideoUrl: consentVideoUrl == _undefined
          ? _instance.consentVideoUrl
          : (consentVideoUrl as String?),
      govtId: govtId == _undefined ? _instance.govtId : (govtId as String?),
      selfieWithGovtIdUrl: selfieWithGovtIdUrl == _undefined
          ? _instance.selfieWithGovtIdUrl
          : (selfieWithGovtIdUrl as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP1<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP1<TRes> {
  _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP1(
    this._res,
  );

  final TRes _res;

  call({
    String? consentVideoUrl,
    String? govtId,
    String? selfieWithGovtIdUrl,
    String? $__typename,
  }) => _res;
}

class Query$GetOnboardingStepData$getOnboardingStepData$STEP2 {
  Query$GetOnboardingStepData$getOnboardingStepData$STEP2({
    this.bio,
    this.displayName,
    this.avatarVideoUrls,
    this.profileImageUrl,
    this.$__typename = 'Step2',
  });

  factory Query$GetOnboardingStepData$getOnboardingStepData$STEP2.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$bio = json['bio'];
    final l$displayName = json['displayName'];
    final l$avatarVideoUrls = json['avatarVideoUrls'];
    final l$profileImageUrl = json['profileImageUrl'];
    final l$$__typename = json['__typename'];
    return Query$GetOnboardingStepData$getOnboardingStepData$STEP2(
      bio: l$bio as String?,
      displayName: l$displayName as String?,
      avatarVideoUrls: (l$avatarVideoUrls as List<dynamic>?)
          ?.map((e) => e as String?)
          .toList(),
      profileImageUrl: l$profileImageUrl as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String? bio;

  final String? displayName;

  final List<String?>? avatarVideoUrls;

  final String? profileImageUrl;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$bio = bio;
    resultData['bio'] = l$bio;
    final l$displayName = displayName;
    resultData['displayName'] = l$displayName;
    final l$avatarVideoUrls = avatarVideoUrls;
    resultData['avatarVideoUrls'] = l$avatarVideoUrls?.map((e) => e).toList();
    final l$profileImageUrl = profileImageUrl;
    resultData['profileImageUrl'] = l$profileImageUrl;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$bio = bio;
    final l$displayName = displayName;
    final l$avatarVideoUrls = avatarVideoUrls;
    final l$profileImageUrl = profileImageUrl;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$bio,
      l$displayName,
      if (l$avatarVideoUrls == null) null else Object.hashAll(l$avatarVideoUrls.map((v) => v)),
      l$profileImageUrl,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOnboardingStepData$getOnboardingStepData$STEP2 ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$bio = bio;
    final lOther$bio = other.bio;
    if (l$bio != lOther$bio) {
      return false;
    }
    final l$displayName = displayName;
    final lOther$displayName = other.displayName;
    if (l$displayName != lOther$displayName) {
      return false;
    }
    final l$avatarVideoUrls = avatarVideoUrls;
    final lOther$avatarVideoUrls = other.avatarVideoUrls;
    if (l$avatarVideoUrls != null && lOther$avatarVideoUrls != null) {
      if (l$avatarVideoUrls.length != lOther$avatarVideoUrls.length) {
        return false;
      }
      for (var i = 0; i < l$avatarVideoUrls.length; i++) {
        final l$avatarVideoUrls$entry = l$avatarVideoUrls[i];
        final lOther$avatarVideoUrls$entry = lOther$avatarVideoUrls[i];
        if (l$avatarVideoUrls$entry != lOther$avatarVideoUrls$entry) {
          return false;
        }
      }
    } else if (l$avatarVideoUrls != lOther$avatarVideoUrls) {
      return false;
    }
    final l$profileImageUrl = profileImageUrl;
    final lOther$profileImageUrl = other.profileImageUrl;
    if (l$profileImageUrl != lOther$profileImageUrl) {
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

extension UtilityExtension$Query$GetOnboardingStepData$getOnboardingStepData$STEP2
    on Query$GetOnboardingStepData$getOnboardingStepData$STEP2 {
  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP2<
    Query$GetOnboardingStepData$getOnboardingStepData$STEP2
  >
  get copyWith =>
      CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP2(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP2<
  TRes
> {
  factory CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP2(
    Query$GetOnboardingStepData$getOnboardingStepData$STEP2 instance,
    TRes Function(Query$GetOnboardingStepData$getOnboardingStepData$STEP2) then,
  ) = _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP2;

  factory CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP2.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP2;

  TRes call({
    String? bio,
    String? displayName,
    List<String?>? avatarVideoUrls,
    String? profileImageUrl,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP2<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP2<TRes> {
  _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP2(
    this._instance,
    this._then,
  );

  final Query$GetOnboardingStepData$getOnboardingStepData$STEP2 _instance;

  final TRes Function(Query$GetOnboardingStepData$getOnboardingStepData$STEP2)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? bio = _undefined,
    Object? displayName = _undefined,
    Object? avatarVideoUrls = _undefined,
    Object? profileImageUrl = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetOnboardingStepData$getOnboardingStepData$STEP2(
      bio: bio == _undefined ? _instance.bio : (bio as String?),
      displayName: displayName == _undefined
          ? _instance.displayName
          : (displayName as String?),
      avatarVideoUrls: avatarVideoUrls == _undefined
          ? _instance.avatarVideoUrls
          : (avatarVideoUrls as List<String?>?),
      profileImageUrl: profileImageUrl == _undefined
          ? _instance.profileImageUrl
          : (profileImageUrl as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP2<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP2<TRes> {
  _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP2(
    this._res,
  );

  final TRes _res;

  call({
    String? bio,
    String? displayName,
    List<String?>? avatarVideoUrls,
    String? profileImageUrl,
    String? $__typename,
  }) => _res;
}

class Query$GetOnboardingStepData$getOnboardingStepData$STEP3 {
  Query$GetOnboardingStepData$getOnboardingStepData$STEP3({
    this.answers,
    this.$__typename = 'Step3',
  });

  factory Query$GetOnboardingStepData$getOnboardingStepData$STEP3.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$answers = json['answers'];
    final l$$__typename = json['__typename'];
    return Query$GetOnboardingStepData$getOnboardingStepData$STEP3(
      answers: (l$answers as List<dynamic>?)
          ?.map((e) => e as String?)
          .toList(),
      $__typename: l$$__typename as String,
    );
  }

  final List<String?>? answers;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$answers = answers;
    resultData['answers'] = l$answers?.map((e) => e).toList();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$answers = answers;
    final l$$__typename = $__typename;
    return Object.hashAll([
      if (l$answers == null) null else Object.hashAll(l$answers.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOnboardingStepData$getOnboardingStepData$STEP3 ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$answers = answers;
    final lOther$answers = other.answers;
    if (l$answers != null && lOther$answers != null) {
      if (l$answers.length != lOther$answers.length) {
        return false;
      }
      for (var i = 0; i < l$answers.length; i++) {
        final l$answers$entry = l$answers[i];
        final lOther$answers$entry = lOther$answers[i];
        if (l$answers$entry != lOther$answers$entry) {
          return false;
        }
      }
    } else if (l$answers != lOther$answers) {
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

extension UtilityExtension$Query$GetOnboardingStepData$getOnboardingStepData$STEP3
    on Query$GetOnboardingStepData$getOnboardingStepData$STEP3 {
  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP3<
    Query$GetOnboardingStepData$getOnboardingStepData$STEP3
  >
  get copyWith =>
      CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP3(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP3<
  TRes
> {
  factory CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP3(
    Query$GetOnboardingStepData$getOnboardingStepData$STEP3 instance,
    TRes Function(Query$GetOnboardingStepData$getOnboardingStepData$STEP3) then,
  ) = _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP3;

  factory CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP3.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP3;

  TRes call({List<String?>? answers, String? $__typename});
}

class _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP3<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP3<TRes> {
  _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP3(
    this._instance,
    this._then,
  );

  final Query$GetOnboardingStepData$getOnboardingStepData$STEP3 _instance;

  final TRes Function(Query$GetOnboardingStepData$getOnboardingStepData$STEP3)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? answers = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$GetOnboardingStepData$getOnboardingStepData$STEP3(
          answers: answers == _undefined
              ? _instance.answers
              : (answers as List<String?>?),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP3<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP3<TRes> {
  _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP3(
    this._res,
  );

  final TRes _res;

  call({List<String?>? answers, String? $__typename}) => _res;
}

class Query$GetOnboardingStepData$getOnboardingStepData$STEP4 {
  Query$GetOnboardingStepData$getOnboardingStepData$STEP4({
    this.chatId,
    this.$__typename = 'Step4',
  });

  factory Query$GetOnboardingStepData$getOnboardingStepData$STEP4.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$chatId = json['chatId'];
    final l$$__typename = json['__typename'];
    return Query$GetOnboardingStepData$getOnboardingStepData$STEP4(
      chatId: l$chatId as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String? chatId;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$chatId = chatId;
    resultData['chatId'] = l$chatId;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$chatId = chatId;
    final l$$__typename = $__typename;
    return Object.hashAll([l$chatId, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOnboardingStepData$getOnboardingStepData$STEP4 ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$chatId = chatId;
    final lOther$chatId = other.chatId;
    if (l$chatId != lOther$chatId) {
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

extension UtilityExtension$Query$GetOnboardingStepData$getOnboardingStepData$STEP4
    on Query$GetOnboardingStepData$getOnboardingStepData$STEP4 {
  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP4<
    Query$GetOnboardingStepData$getOnboardingStepData$STEP4
  >
  get copyWith =>
      CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP4(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP4<
  TRes
> {
  factory CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP4(
    Query$GetOnboardingStepData$getOnboardingStepData$STEP4 instance,
    TRes Function(Query$GetOnboardingStepData$getOnboardingStepData$STEP4) then,
  ) = _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP4;

  factory CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP4.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP4;

  TRes call({String? chatId, String? $__typename});
}

class _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP4<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP4<TRes> {
  _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP4(
    this._instance,
    this._then,
  );

  final Query$GetOnboardingStepData$getOnboardingStepData$STEP4 _instance;

  final TRes Function(Query$GetOnboardingStepData$getOnboardingStepData$STEP4)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? chatId = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$GetOnboardingStepData$getOnboardingStepData$STEP4(
          chatId: chatId == _undefined ? _instance.chatId : (chatId as String?),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP4<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP4<TRes> {
  _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP4(
    this._res,
  );

  final TRes _res;

  call({String? chatId, String? $__typename}) => _res;
}

class Query$GetOnboardingStepData$getOnboardingStepData$STEP5 {
  Query$GetOnboardingStepData$getOnboardingStepData$STEP5({
    this.socialMediaLinks,
    this.$__typename = 'Step5',
  });

  factory Query$GetOnboardingStepData$getOnboardingStepData$STEP5.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$socialMediaLinks = json['socialMediaLinks'];
    final l$$__typename = json['__typename'];
    return Query$GetOnboardingStepData$getOnboardingStepData$STEP5(
      socialMediaLinks: (l$socialMediaLinks as List<dynamic>?)
          ?.map((e) => e as String?)
          .toList(),
      $__typename: l$$__typename as String,
    );
  }

  final List<String?>? socialMediaLinks;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$socialMediaLinks = socialMediaLinks;
    resultData['socialMediaLinks'] = l$socialMediaLinks
        ?.map((e) => e)
        .toList();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$socialMediaLinks = socialMediaLinks;
    final l$$__typename = $__typename;
    return Object.hashAll([
      if (l$socialMediaLinks == null) null else Object.hashAll(l$socialMediaLinks.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetOnboardingStepData$getOnboardingStepData$STEP5 ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$socialMediaLinks = socialMediaLinks;
    final lOther$socialMediaLinks = other.socialMediaLinks;
    if (l$socialMediaLinks != null && lOther$socialMediaLinks != null) {
      if (l$socialMediaLinks.length != lOther$socialMediaLinks.length) {
        return false;
      }
      for (var i = 0; i < l$socialMediaLinks.length; i++) {
        final l$socialMediaLinks$entry = l$socialMediaLinks[i];
        final lOther$socialMediaLinks$entry = lOther$socialMediaLinks[i];
        if (l$socialMediaLinks$entry != lOther$socialMediaLinks$entry) {
          return false;
        }
      }
    } else if (l$socialMediaLinks != lOther$socialMediaLinks) {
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

extension UtilityExtension$Query$GetOnboardingStepData$getOnboardingStepData$STEP5
    on Query$GetOnboardingStepData$getOnboardingStepData$STEP5 {
  CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP5<
    Query$GetOnboardingStepData$getOnboardingStepData$STEP5
  >
  get copyWith =>
      CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP5(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP5<
  TRes
> {
  factory CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP5(
    Query$GetOnboardingStepData$getOnboardingStepData$STEP5 instance,
    TRes Function(Query$GetOnboardingStepData$getOnboardingStepData$STEP5) then,
  ) = _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP5;

  factory CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP5.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP5;

  TRes call({List<String?>? socialMediaLinks, String? $__typename});
}

class _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP5<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP5<TRes> {
  _CopyWithImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP5(
    this._instance,
    this._then,
  );

  final Query$GetOnboardingStepData$getOnboardingStepData$STEP5 _instance;

  final TRes Function(Query$GetOnboardingStepData$getOnboardingStepData$STEP5)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? socialMediaLinks = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetOnboardingStepData$getOnboardingStepData$STEP5(
      socialMediaLinks: socialMediaLinks == _undefined
          ? _instance.socialMediaLinks
          : (socialMediaLinks as List<String?>?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP5<
  TRes
>
    implements
        CopyWith$Query$GetOnboardingStepData$getOnboardingStepData$STEP5<TRes> {
  _CopyWithStubImpl$Query$GetOnboardingStepData$getOnboardingStepData$STEP5(
    this._res,
  );

  final TRes _res;

  call({List<String?>? socialMediaLinks, String? $__typename}) => _res;
}
