import 'package:flutter_avatar_connex/models/get_credit_log_history/get_credit_log_history.dart';

class MyCreditPageState {
  const MyCreditPageState({
    this.isLoading = false,
    this.getCreditLogHistory,
  });

  final bool isLoading;
  final GetCreditLogHistory? getCreditLogHistory;

  MyCreditPageState copyWith({
    bool? isLoading,
    GetCreditLogHistory? getCreditLogHistory,
  }) {
    return MyCreditPageState(
      isLoading: isLoading ?? this.isLoading,
      getCreditLogHistory: getCreditLogHistory ?? this.getCreditLogHistory,
    );
  }
}
