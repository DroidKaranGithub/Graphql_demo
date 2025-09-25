import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_dio_provider.dart';
import 'package:flutter_avatar_connex/gql/gql_creators_queries.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GraphQlFinanceService {
  GraphQlFinanceService(
    this._financeDio,
    this._tokenStorage,
  );
  final Dio _financeDio;
  final SecureTokenStorageService _tokenStorage;

  Future<Map<String, dynamic>> getSubscriberCountAcrossAllPlans(
    String influencerId,
  ) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'getSubscriberCountAcrossAllPlans:: Token available: ${token != null}',
      );
      if (token == null) {
        AppLogger.warning(
          'No token available for getSubscriberCountAcrossAllPlans',
        );
      }
      final response = await _financeDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': CreatorsGraphQlQueries.getSubscriberCountAcrossAllPlansFetch,
          'variables': {
            'influencerId': 'd9613b55-f879-4cd9-bad7-e9a70b89038b',
          },
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info('RESPONSE: $response');
      AppLogger.info('RESPONSE: ${response.statusCode}');
      return response.data ?? {};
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

final graphqlFinanceServiceProvider = Provider<GraphQlFinanceService>((ref) {
  final financeDio = ref.watch(graphqlFinanceDioProvider);
  final tokenStorage = ref.watch(secureTokenStorageServiceProvider);
  return GraphQlFinanceService(
    financeDio,
    tokenStorage,
  );
});
