import 'package:flutter_avatar_connex/models/login_user_data/login_user_data.dart';

class CreatorsDashboardState {
  const CreatorsDashboardState({
    this.isToggleUp = false,
    this.isLoading = false,
    this.issSubCount = false,
    this.isInteraction = false,
    this.isTransaction = false,
    this.loginUserData,
    this.totalSubscribers = 0,
  });
  final bool isToggleUp;
  final bool isLoading;
  final bool issSubCount;
  final bool isInteraction;
  final bool isTransaction;
  final LoginUserData? loginUserData;
  final int? totalSubscribers;

  CreatorsDashboardState copyWith({
    bool? isToggleUp,
    bool? isLoading,
    bool? issSubCount,
    bool? isInteraction,
    bool? isTransaction,
    LoginUserData? loginUserData,
    int? totalSubscribers,
  }) {
    return CreatorsDashboardState(
      isToggleUp: isToggleUp ?? this.isToggleUp,
      isLoading: isLoading ?? this.isLoading,
      issSubCount: issSubCount ?? this.issSubCount,
      isInteraction: isInteraction ?? this.isInteraction,
      isTransaction: isTransaction ?? this.isTransaction,
      loginUserData: loginUserData ?? this.loginUserData,
      totalSubscribers: totalSubscribers ?? this.totalSubscribers,
    );
  }
}
