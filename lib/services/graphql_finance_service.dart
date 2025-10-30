import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_client.dart';
import 'package:flutter_avatar_connex/features/add_credits/graphql/queries/credit_purchase.graphql.dart';
import 'package:flutter_avatar_connex/features/add_credits/graphql/queries/get_payment_method.graphql.dart';
import 'package:flutter_avatar_connex/features/add_credits/graphql/queries/initiate_add_payment_method.graphql.dart';
import 'package:flutter_avatar_connex/features/add_credits/graphql/queries/list_credits_plans_list.graphql.dart';
import 'package:flutter_avatar_connex/features/add_credits/graphql/queries/list_payment_methods_list.graphql.dart';
import 'package:flutter_avatar_connex/features/add_credits/graphql/queries/set_default_payment_method.graphql.dart';
import 'package:flutter_avatar_connex/features/add_credits/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/graphql/queries/get_subscriber_count_across_all_plans.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/create_influencer_subscription_plan.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/graphql/queries/cancel_subscription.graphql.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/graphql/queries/get_my_subscriptions.graphql.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/features/my_credits/graphql/queries/get_credit_log_history.graphql.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/graphql/queries/create_subscription.graphql.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/graphql/queries/get_influencer_subscription_plans.graphql.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/graphql_schema/schema.graphql.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQlFinanceService {
  GraphQlFinanceService(
    this._client,
  );
  final GraphQLClient _client;

  Future<Query$ListCreditPlans?> getCreditsListPlans() async {
    try {
      final options = QueryOptions(
        document: documentNodeQueryListCreditPlans,
        fetchPolicy: FetchPolicy.networkOnly,
      );
      final result = await _client.query(options);
      AppLogger.error('getCreditsListPlans:->result  $result');

      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;

      AppLogger.error('getCreditsListPlans:-> data $data');
      return Query$ListCreditPlans.fromJson(data);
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

  Future<Query$GetSubscriberCountAcrossAllPlans?>
      getSubscriberCountAcrossAllPlans(
    String influencerId,
  ) async {
    try {
      final result = await _client.query$GetSubscriberCountAcrossAllPlans(
        Options$Query$GetSubscriberCountAcrossAllPlans(
          variables: Variables$Query$GetSubscriberCountAcrossAllPlans(
            influencerId: influencerId,
          ),
        ),
      );
      AppLogger.info(
        'getSubscriberCountAcrossAllPlans:: result: $result',
      );
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;

      AppLogger.info(
        'getSubscriberCountAcrossAllPlans:: data: $data',
      );

      return Query$GetSubscriberCountAcrossAllPlans.fromJson(data);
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

  Future<Mutation$InitiateAddPaymentMethod?>
      getInitiateAddPaymentMethod() async {
    try {
      final result = await _client.mutate(
        Options$Mutation$InitiateAddPaymentMethod(
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );
      AppLogger.info('getInitiateAddPaymentMethod:->result  $result');

      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      final data = result.data;
      if (data == null) return null;

      AppLogger.info('getInitiateAddPaymentMethod:-> data $data');
      return Mutation$InitiateAddPaymentMethod.fromJson(data);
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

  Future<Query$ListPaymentMethods?> getListPaymentMethods() async {
    try {
      final options = QueryOptions(
        document: documentNodeQueryListPaymentMethods,
        fetchPolicy: FetchPolicy.networkOnly,
      );

      final result = await _client.query(options);
      AppLogger.error('getListPaymentMethods:->result  $result');

      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      final data = result.data;
      if (data == null) return null;

      AppLogger.error('getListPaymentMethods:-> data $data');
      return Query$ListPaymentMethods.fromJson(data);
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

  Future<Query$GetInfluencerSubscriptionPlans?> getInfluencerSubscriptionPlans(
    String influencerId,
  ) async {
    try {
      final result = await _client.query$GetInfluencerSubscriptionPlans(
        Options$Query$GetInfluencerSubscriptionPlans(
          variables: Variables$Query$GetInfluencerSubscriptionPlans(
            influencerId: influencerId,
          ),
        ),
      );

      AppLogger.info('getInfluencerSubscriptionPlans:->result  $result');

      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      final data = result.data;
      if (data == null) return null;

      AppLogger.info('getInfluencerSubscriptionPlans:-> data $data');
      return Query$GetInfluencerSubscriptionPlans.fromJson(data);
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
  Future<Mutation$CreateInfluencerSubscriptionPlan?>
      createInfluencerSubscriptionPlanRaw(
    int planAmount,
  ) async {
    try {
      final result = await _client.mutate$CreateInfluencerSubscriptionPlan(
        Options$Mutation$CreateInfluencerSubscriptionPlan(
          variables: Variables$Mutation$CreateInfluencerSubscriptionPlan(
            input: Input$CreateInfluencerSubscriptionPlanInput(
              active: true,
              planAmount: planAmount,
              planCurrency: 'USD',
              planFrequency: 'monthly',
              subscriptionPlanId: 2,
            ),
          ),
        ),
      );
      AppLogger.info(
        'createInfluencerSubscriptionPlanRaw result: $result',
      );
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info(
        'createInfluencerSubscriptionPlanRaw data: $data',
      );
      return Mutation$CreateInfluencerSubscriptionPlan.fromJson(data);
    } catch (e) {
      throw Exception('Exception caught: $e');
    }
  }

  Future<Query$GetDefaultPaymentMethod?> fetchDefaultPaymentMethod() async {
    try {
      final result = await _client.query(
        Options$Query$GetDefaultPaymentMethod(
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );
      AppLogger.info('fetchDefaultPaymentMethod:->result  $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('fetchDefaultPaymentMethod:->data  $data');
      return Query$GetDefaultPaymentMethod.fromJson(data);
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

  Future<Mutation$CreateSubscription?> createSubscriptionApiCall(
    String influencerSubPlanId,
    String paymentMethodId,
  ) async {
    try {
      final result = await _client.mutate$CreateSubscription(
        Options$Mutation$CreateSubscription(
          fetchPolicy: FetchPolicy.networkOnly,
          variables: Variables$Mutation$CreateSubscription(
            input: Input$CreateSubscriptionDto(
              influencerSubPlanId: influencerSubPlanId,
              paymentMethodId: paymentMethodId,
              autoRenew: false,
            ),
          ),
        ),
      );
      AppLogger.info(
        'createSubscriptionApiCall:: result $result',
      );

      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      final data = result.data;
      if (data == null) return null;
      AppLogger.info(
        'createSubscriptionApiCall:: data $data',
      );
      return Mutation$CreateSubscription.fromJson(data);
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

  Future<Mutation$CreditPurchase?> creditPurchaseApiCall(
    String creditPlanId,
    String paymentMethodId,
  ) async {
    try {
      final result = await _client.mutate(
        Options$Mutation$CreditPurchase(
          variables: Variables$Mutation$CreditPurchase(
            input: Input$CreditPurchaseInput(
              creditPlanId: creditPlanId,
              paymentMethodId: paymentMethodId,
            ),
          ),
        ),
      );
      AppLogger.error('creditPurchaseApiCall:->result  $result');

      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;

      AppLogger.error('creditPurchaseApiCall:-> data $data');
      return Mutation$CreditPurchase.fromJson(data);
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

  Future<Query$GetCreditLogHistory?> getCreditLogHistoryApiCall() async {
    try {
      final options = QueryOptions(
        document: documentNodeQueryGetCreditLogHistory,
        fetchPolicy: FetchPolicy.networkOnly,
      );
      final result = await _client.query(options);
      AppLogger.info('getCreditLogHistoryApiCall:->result  $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('getCreditLogHistoryApiCall:->data  $data');
      return Query$GetCreditLogHistory.fromJson(data);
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

  Future<Mutation$SetDefaultPaymentMethod?> setDefaultPaymentMethodApiCall(
    int paymentMethodId,
  ) async {
    try {
      final result = await _client.mutate(
        Options$Mutation$SetDefaultPaymentMethod(
          variables: Variables$Mutation$SetDefaultPaymentMethod(
            paymentMethodId: paymentMethodId,
          ),
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );
      AppLogger.info('getCreditLogHistoryApiCall:->result  $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('setDefaultPaymentMethodApiCall:->data  $data');
      return Mutation$SetDefaultPaymentMethod.fromJson(data);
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

  Future<Query$GetMySubscriptions?> getMySubscriptions() async {
    try {
      final varibales = Variables$Query$GetMySubscriptions(
        input: Input$GetMySubscriptionsInput(
          includeCancelled: false,
          limit: 30,
          page: 1,
        ),
      );

      final result = await _client.query(
        QueryOptions(
          document: documentNodeQueryGetMySubscriptions,
          variables: varibales.toJson(),
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );
      AppLogger.info('getMySubscriptions:->result  $result');
      // Handle GraphQL errors
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;

      AppLogger.info('getMySubscriptions:-> data $data');
      return Query$GetMySubscriptions.fromJson(data);
    } catch (e) {
      throw Exception('Failed to fetch subscriptions: $e');
    }
  }

  Future<Mutation$CancelSubscription?> cancelSubscriptionApiCall(
    String subscriptionId,
  ) async {
    try {
      final result = await _client.mutate$CancelSubscription(
        Options$Mutation$CancelSubscription(
          variables: Variables$Mutation$CancelSubscription(
            subscriptionId: subscriptionId,
          ),
        ),
      );
      AppLogger.info(
        'cancelSubscriptionApiCall: result: $result',
      );
      // Handle GraphQL errors
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;

      AppLogger.info('cancelSubscriptionApiCall:-> data $data');
      return Mutation$CancelSubscription.fromJson(data);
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
  final client = ref.read(graphqlFinanceClientProvider);
  return GraphQlFinanceService(
    client,
  );
});
