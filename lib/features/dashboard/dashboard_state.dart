import 'package:flutter_avatar_connex/models/login_user_data/login_user_data.dart';

class DashBoardState {
  const DashBoardState({
    this.currentIndex = 0,
    this.loginUserData,
  });

  final int currentIndex;
  final LoginUserData? loginUserData;

  DashBoardState copyWith({
    int? currentIndex,
    LoginUserData? loginUserData,
  }) {
    return DashBoardState(
      currentIndex: currentIndex ?? this.currentIndex,
      loginUserData: loginUserData ?? this.loginUserData,
    );
  }
}
