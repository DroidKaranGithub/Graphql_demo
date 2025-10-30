import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/account_role_page/graphql/queries/update_user_type.graphql.dart';
import 'package:flutter_avatar_connex/features/account_role_page/select_account_page_state.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_viewmodel.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectAccountRoleViewModel extends StateNotifier<SelectAccountRoleState> {
  SelectAccountRoleViewModel(
    this._ref,
    this._graphQLService,
  ) : super(const SelectAccountRoleState());

  final Ref _ref;
  final GraphQLService _graphQLService;
  void init() {
    _ref.read(dashboardViewModelProvider).newLoginUserData?.userType == 'FAN'
        ? setTitle('Fan')
        : setTitle('Influencer');
    AppLogger.info('User type updated: init ${state.title}');
  }

  void setTitle(String title) {
    state = state.copyWith(title: title);
  }

  Future<Mutation$UpdateUserType?> updateUserType(String userType) async {
    state = state.copyWith(
      isLoading: true,
    );
    try {
      final response = await _graphQLService.getUpdateUserType(userType);

      state = state.copyWith(
        isLoading: false,
      );
      AppLogger.info('User type updated: $response');
      return response;
    } catch (e, st) {
      AppLogger.error('Error updating user type: $e\n$st');
      rethrow;
    } finally {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }
}

final selectAccountTypeViewModelProvider =
    StateNotifierProvider<SelectAccountRoleViewModel, SelectAccountRoleState>(
        (ref) {
  final graphQL = ref.read(graphqlServiceProvider);
  return SelectAccountRoleViewModel(ref, graphQL)..init();
});
