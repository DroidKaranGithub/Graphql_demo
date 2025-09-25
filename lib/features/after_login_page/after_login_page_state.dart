import 'package:flutter_avatar_connex/models/login_user_data/login_user_data.dart';

class AfterLoginPageState {
  const AfterLoginPageState({
    this.isLoading = false,
    this.loginUserData,
  });

  final bool isLoading;
  final LoginUserData? loginUserData;

  AfterLoginPageState copyWith({
    bool? isLoading,
    LoginUserData? loginUserData,
  }) {
    return AfterLoginPageState(
      isLoading: isLoading ?? this.isLoading,
      loginUserData: loginUserData ?? this.loginUserData,
    );
  }
}
