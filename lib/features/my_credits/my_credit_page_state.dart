import 'package:flutter_avatar_connex/features/my_credits/graphql/queries/get_credit_log_history.graphql.dart';

class MyCreditPageState {
  const MyCreditPageState({
    this.isLoading = false,
    this.getCreditLogHistoryResponse,
  });

  final bool isLoading;
  final Query$GetCreditLogHistory? getCreditLogHistoryResponse;

  MyCreditPageState copyWith({
    bool? isLoading,
    Query$GetCreditLogHistory? getCreditLogHistoryResponse,
  }) {
    return MyCreditPageState(
      isLoading: isLoading ?? this.isLoading,
      getCreditLogHistoryResponse:
          getCreditLogHistoryResponse ?? this.getCreditLogHistoryResponse,
    );
  }
}
