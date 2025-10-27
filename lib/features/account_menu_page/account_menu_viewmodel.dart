import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/services/descope_service.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart'
    show secureTokenStorageServiceProvider;
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountMenuViewModel extends StateNotifier<void> {
  AccountMenuViewModel(
    this._descopeService,
    this._ref,
  ) : super(null);

  final DescopeService _descopeService;
  final Ref _ref;
  Query$Me$me? loginUserData;
  Future<void> init() async {
    loginUserData =
        await _ref.watch(secureTokenStorageServiceProvider).getUserData();
        debugPrint('LOGIN USER DATA WILL UPDATE OR NOT.');
  }

  Future<void> logout(BuildContext context) async {
    await _descopeService.logout(context);
  }
}

final accountMenuViewModelProvider =
    StateNotifierProvider<AccountMenuViewModel, void>((ref) {
  final descopeService = ref.read(descopeServiceProvider);
  return AccountMenuViewModel(descopeService, ref);
});
