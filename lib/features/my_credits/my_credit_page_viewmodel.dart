import 'package:flutter/foundation.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/my_credits/my_credit_page_state.dart';
import 'package:flutter_avatar_connex/models/get_credit_log_history/get_credit_log_history.dart';
import 'package:flutter_avatar_connex/services/graphql_finance_service.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyCreditPageViewmodel extends StateNotifier<MyCreditPageState> {
  MyCreditPageViewmodel(this._graphQLFinanceService)
      : super(const MyCreditPageState());

  final GraphQlFinanceService _graphQLFinanceService;

  Future<void> init() async {
    await getCreditLogHistory();
  }

  Future<void> getCreditLogHistory() async {
    state = state.copyWith(
      isLoading: true,
    );
    try {
      final response =
          await _graphQLFinanceService.getCreditLogHistoryApiCall();
      debugPrint('getCreditLogHistory Response: $response');

      final creditLogHistory = GetCreditLogHistory.fromJson(
        response['getCreditLogHistory'] as Map<String, dynamic>,
      );
      debugPrint(
        'getCreditLogHistory Response creditLogHistory: $creditLogHistory',
      );
      state = state.copyWith(getCreditLogHistory: creditLogHistory);
    } catch (e) {
      AppLogger.error('Error fetching getCreditLogHistory: $e');
    } finally {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }
}

final myCreditPageViewmodelProvider =
    StateNotifierProvider<MyCreditPageViewmodel, MyCreditPageState>((ref) {
  final graphQLFinanceService = ref.watch(graphqlFinanceServiceProvider);
  return MyCreditPageViewmodel(graphQLFinanceService)..init();
});
