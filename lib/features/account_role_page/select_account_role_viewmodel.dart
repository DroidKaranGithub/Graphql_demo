import 'package:flutter_avatar_connex/features/account_role_page/select_account_page_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectAccountRoleViewModel extends StateNotifier<SelectAccountRoleState> {
  SelectAccountRoleViewModel() : super(const SelectAccountRoleState());

  void setTitle(String title) {
    state = state.copyWith(title: title);
  }
}

final selectAccountTypeViewModelProvider =
    StateNotifierProvider<SelectAccountRoleViewModel, SelectAccountRoleState>(
        (ref) {
  return SelectAccountRoleViewModel();
});
