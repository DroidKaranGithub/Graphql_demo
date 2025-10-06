import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_dio_provider.dart';
import 'package:flutter_avatar_connex/gql/gql_creators_queries.dart';
import 'package:flutter_avatar_connex/gql/gql_finance_queries.dart';
import 'package:flutter_avatar_connex/models/get_my_subscriptions/get_my_subscriptions.dart';
import 'package:flutter_avatar_connex/models/set_default_payment_method/set_default_payment_method.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GraphQlFinanceService {
  GraphQlFinanceService(
    this._financeDio,
    this._tokenStorage,
  );
  final Dio _financeDio;
  final SecureTokenStorageService _tokenStorage;

  Future<Map<String, dynamic>> getCreditsListPlans() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      final response = await _financeDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlFinanceQueries.creditsListPlansFetch,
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
      if (response.data != null && response.data!['data'] != null) {
        return response.data!['data'] as Map<String, dynamic>;
      } else {
        throw Exception('No Credits List Plans data received');
      }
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
            'influencerId': influencerId,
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
      return response.data!;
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

  Future<Map<String, dynamic>> getInitiateAddPaymentMethod() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'getInitiateAddPaymentMethod:: Token available: ${token != null}',
      );
      if (token == null) {
        AppLogger.warning('No token available for getAllInfluencersList');
      }
      final response = await _financeDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlFinanceQueries.initiateAddPaymentMethodFetch,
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
      if (response.data != null && response.data!['data'] != null) {
        return response.data ?? {};
      } else {
        throw Exception('No all InitiateAddPaymentMethod data received');
      }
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

  Future<Map<String, dynamic>> getListPaymentMethods() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'getListPaymentMethods:: Token available: ${token != null}',
      );

      if (token == null) {
        AppLogger.warning('No token available for getListPaymentMethods');
      }
      final response = await _financeDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlFinanceQueries.listPaymentMethodFetch,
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
      if (response.data != null && response.data!['data'] != null) {
        return response.data ?? {};
      } else {
        throw Exception('No all getListPaymentMethods data received');
      }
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

  Future<Map<String, dynamic>> getInfluencerSubscriptionPlans(
    String influencerId,
  ) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'getInfluencerSubscriptionPlans:: Token available: ${token != null}',
      );
      if (token == null) {
        AppLogger.warning(
          'No token available for getInfluencerSubscriptionPlans',
        );
      }
      final response = await _financeDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlFinanceQueries.influencerSubscriptionPlansFetch,
          'variables': {'influencerId': influencerId},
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
      if (response.data != null && response.data!['data'] != null) {
        return response.data!;
      } else {
        throw Exception('No all getInfluencerSubscriptionPlans data received');
      }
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

  // subscription Plan
  Future<Map<String, dynamic>> createInfluencerSubscriptionPlanRaw({
    required double planAmount,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      final payload = <String, dynamic>{
        'query': GraphQlFinanceQueries.createInfluencerSubscriptionPlanFetch,
        'variables': <String, dynamic>{
          'input': <String, dynamic>{
            'active': true,
            'planAmount': planAmount,
            'planCurrency': 'USD',
            'planFrequency': 'monthly',
            'subscriptionPlanId': 2,
          },
        },
      };
      final response = await _financeDio.post<Map<String, dynamic>>(
        '',
        data: payload,
        options: Options(
          headers: <String, String>{
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info(
        'createInfluencerSubscriptionPlanRaw data: ${response.data}',
      );
      final root = response.data;
      if (root?['errors'] != null) {
        throw Exception('GraphQL errors: ${root?['errors']}');
      }
      final data = root?['data'] as Map<String, dynamic>?;
      if (data == null) {
        throw Exception(
          'Empty GraphQL response for createInfluencerSubscriptionPlan',
        );
      }
      const field = GraphQlFinanceQueries.createInfluencerSubscriptionPlanField;
      final result = data[field] as Map<String, dynamic>?;
      if (result == null) {
        throw Exception('Missing "$field" in GraphQL response');
      }
      return result;
    } on DioException catch (e) {
      AppLogger.error(
        'DioException (createInfluencerSubscriptionPlanRaw): '
        'status=${e.response?.statusCode}, data=${e.response?.data}',
      );
      rethrow;
    } catch (e) {
      AppLogger.error('createInfluencerSubscriptionPlanRaw error: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> fetchDefaultPaymentMethod() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'fetchDefaultPaymentMethod:: Token available: ${token != null}',
      );
      if (token == null) {
        AppLogger.warning(
          'No token available for fetchDefaultPaymentMethod',
        );
      }
      final response = await _financeDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlFinanceQueries.getDefaultPaymentMethodFetch,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info('RESPONSE: $response');
      if (response.data != null && response.data!['data'] != null) {
        return response.data!;
      } else {
        throw Exception('No all fetchDefaultPaymentMethod data received');
      }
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

  Future<Map<String, dynamic>> createSubscriptionApiCall(
    String influencerSubPlanId,
    String paymentMethodId,
  ) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'fetchDefaultPaymentMethod:: Token available: ${token != null}',
      );

      if (token == null) {
        AppLogger.warning(
          'No token available for fetchDefaultPaymentMethod',
        );
      }
      final response = await _financeDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlFinanceQueries.createSubscriptionFetch,
          'variables': <String, dynamic>{
            'input': <String, dynamic>{
              'influencerSubPlanId': influencerSubPlanId,
              'paymentMethodId': paymentMethodId,
              'autoRenew': false,
            },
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
      if (response.data != null && response.data!['data'] != null) {
        return response.data!;
      } else {
        throw Exception('No all fetchDefaultPaymentMethod data received');
      }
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

  Future<Map<String, dynamic>> creditPurchaseApiCall(
    String creditPlanId,
    String paymentMethodId,
  ) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'creditPurchaseApiCall:: Token available: ${token != null}',
      );

      if (token == null) {
        AppLogger.warning(
          'No token available for creditPurchaseApiCall',
        );
      }
      final response = await _financeDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlFinanceQueries.creditPurchaseFetch,
          'variables': <String, dynamic>{
            'input': <String, dynamic>{
              'creditPlanId': creditPlanId,
              'paymentMethodId': paymentMethodId,
            },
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
      if (response.data != null && response.data!['data'] != null) {
        return response.data!;
      } else {
        throw Exception('No all creditPurchaseApiCall data received');
      }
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

  Future<Map<String, dynamic>> getCreditLogHistoryApiCall() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'getCreditLogHistoryApiCall:: Token available: ${token != null}',
      );

      if (token == null) {
        AppLogger.warning(
          'No token available for getCreditLogHistoryApiCall',
        );
      }
      final response = await _financeDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlFinanceQueries.getCreditLogHistoryFetch,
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
      if (response.data != null && response.data!['data'] != null) {
        return response.data!['data'] as Map<String, dynamic>;
      } else {
        throw Exception('No all getCreditLogHistoryApiCall data received');
      }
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

  Future<SetDefaultPaymentMethod> setDefaultPaymentMethodApiCall(
    int paymentMethodId,
  ) async {
    try {
      final token = await _tokenStorage.getAccessToken();

      final payload = <String, dynamic>{
        'query': GraphQlFinanceQueries.setDefaultPaymentMethodFetch,
        'variables': <String, dynamic>{
          'paymentMethodId': paymentMethodId,
        },
      };

      final response = await _financeDio.post<Map<String, dynamic>>(
        '',
        data: payload,
        options: Options(
          headers: <String, String>{
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      AppLogger.info(
        'setDefaultPaymentMethodApiCall status: ${response.statusCode}',
      );
      AppLogger.info('setDefaultPaymentMethodApiCall data: ${response.data}');
      if (response.data != null && response.data!['data'] != null) {
        final setDefaultPaymentMethod = SetDefaultPaymentMethod.fromJson(
          response.data!['data']['setDefaultPaymentMethod']
              as Map<String, dynamic>,
        );
        AppLogger.info(
          'ApiCall setDefaultPaymentMethod: $setDefaultPaymentMethod',
        );
        return setDefaultPaymentMethod;
      } else {
        throw Exception('No all setDefaultPaymentMethodApiCall data received');
      }
    } on DioException catch (e) {
      AppLogger.error(
        'DioException (setDefaultPaymentMethodApiCall): '
        'status=${e.response?.statusCode}, data=${e.response?.data}',
      );
      rethrow;
    } catch (e) {
      AppLogger.error('setDefaultPaymentMethodApiCall error: $e');
      rethrow;
    }
  }

  Future<GetMySubscriptions> getMySubscriptionsApiCall() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'getMySubscriptionsApiCall:: Token available: ${token != null}',
      );
      if (token == null) {
        AppLogger.warning(
          'No token available for getCreditLogHistoryApiCall',
        );
      }
      final response = await _financeDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlFinanceQueries.getMySubscriptionsFetch,
          'variable': {
            'input': {
              'includeCancelled': false,
              'limit': 30,
              'page': 1,
            },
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
      final data = response.data;
      if (data != null && data['data'] != null) {
        AppLogger.info('RESPONSE INSIDE1: $data');
        final subData = data['data'] as Map<String, dynamic>;
        final responseData = GetMySubscriptions.fromJson(
          subData['getMySubscriptions'] as Map<String, dynamic>,
        );
        AppLogger.info('RESPONSE INSIDE2: $responseData');
        return responseData;
      } else {
        throw Exception('No all getCreditLogHistoryApiCall data received');
      }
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

  Future<Map<String, dynamic>> cancelSubscriptionApiCall(
    String subscriptionId,
  ) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'cancelSubscriptionApiCall:: Token available: ${token != null}',
      );
      if (token == null) {
        AppLogger.warning(
          'No token available for cancelSubscriptionApiCall',
        );
      }

      AppLogger.info(
        'cancelSubscriptionApiCall:: subscriptionId: $subscriptionId',
      );
      final response = await _financeDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlFinanceQueries.cancelSubscriptionFetch,
          'variables': {
            'subscriptionId': subscriptionId,
          },
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info('cancelSubscriptionApiCall RESPONSE: $response');
      AppLogger.info(
        'cancelSubscriptionApiCall RESPONSE: ${response.statusCode}',
      );
      final data = response.data;
      if (data != null && data['data'] != null) {
        AppLogger.info('cancelSubscriptionApiCall RESPONSE INSIDE1: $data');
        final subData = data['data'] as Map<String, dynamic>;

        AppLogger.info('cancelSubscriptionApiCall RESPONSE INSIDE2: $subData');
        return subData;
      } else {
        throw Exception('No all cancelSubscriptionApiCall data received');
      }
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
