import 'package:flutter/foundation.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/my_credits/my_credit_page_state.dart';
import 'package:flutter_avatar_connex/services/graphql_finance_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyCreditPageViewmodel extends StateNotifier<MyCreditPageState> {
  MyCreditPageViewmodel(this._graphQLFinanceService)
      : super(const MyCreditPageState());

  final GraphQlFinanceService _graphQLFinanceService;

  Future<void> init() async {
    state = state.copyWith(
      isLoading: true,
    );
    await getCreditLogHistory();
  }

  Future<void> getCreditLogHistory() async {
    try {
      final response =
          await _graphQLFinanceService.getCreditLogHistoryApiCall();
      debugPrint('getCreditLogHistory Response: $response');

      debugPrint(
        'getCreditLogHistory ViewModel creditLogHistory: $response',
      );
      state = state.copyWith(getCreditLogHistoryResponse: response);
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
    StateNotifierProvider.autoDispose<MyCreditPageViewmodel, MyCreditPageState>(
        (ref) {
  final graphQLFinanceService = ref.read(graphqlFinanceServiceProvider);
  return MyCreditPageViewmodel(graphQLFinanceService)..init();
});
