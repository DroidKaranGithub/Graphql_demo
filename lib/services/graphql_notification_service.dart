import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_client.dart';
import 'package:flutter_avatar_connex/features/notification_page/graphql/queries/get_notification_list.graphql.dart';
import 'package:flutter_avatar_connex/features/notification_page/graphql/queries/mark_all_notifications_as_read.graphql.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQlNotificationService {
  GraphQlNotificationService(
    this._client,
  );
  final GraphQLClient _client;

  Future<Query$GetNotificationList?> getNotificationList({
    double? limit = 20,
  }) async {
    try {
      final variables = Variables$Query$GetNotificationList(
        limit: limit,
      );

      final options = QueryOptions(
        document: documentNodeQueryGetNotificationList,
        variables: variables.toJson(),
        fetchPolicy: FetchPolicy.networkOnly,
      );

      final result = await _client.query(options);
      AppLogger.info('getNotificationList: result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      final data = result.data;
      if (data == null) return null;
      AppLogger.info('getNotificationList: data $data');
      return Query$GetNotificationList.fromJson(data);
    } catch (e) {
      AppLogger.error('GraphQL Service Error: $e');
      if (e is DioException) {
        AppLogger.error(
          'DioException details: Status=${e.response?.statusCode}, '
          'Data=${e.response?.data}',
        );
      }
      rethrow; // Rethrow to let Dio interceptor handle it
    }
  }

  Future<Mutation$Mutation?> markNotificationReadAPI() async {
    try {
      final result = await _client.mutate(
        MutationOptions(
          document: documentNodeMutationMutation,
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );
      AppLogger.info('markNotificationReadAPI: result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      final data = result.data;
      if (data == null) return null;

      AppLogger.info('markNotificationReadAPI: data $data');
      return Mutation$Mutation.fromJson(data);
    } catch (e) {
      AppLogger.error('GraphQL Service Error: $e');
      if (e is DioException) {
        AppLogger.error(
          'DioException details: Status=${e.response?.statusCode}, '
          'Data=${e.response?.data}',
        );
      }
      rethrow; // Rethrow to let Dio interceptor handle it
    }
  }
}

final graphqlNotificationServiceProvider =
    Provider<GraphQlNotificationService>((ref) {
  final client = ref.read(graphqlNotificationClientProvider);
  return GraphQlNotificationService(
    client,
  );
});
