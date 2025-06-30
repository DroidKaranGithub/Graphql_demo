import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/services/descope_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountMenuViewModel extends StateNotifier<void> {
  AccountMenuViewModel(this._descopeService) : super(null);
  
  final DescopeService _descopeService;

  Future<void> logout(BuildContext context) async {
    await _descopeService.logout(context);
  }
}

final accountMenuViewModelProvider =
    StateNotifierProvider<AccountMenuViewModel, void>((ref) {
  final descopeService = ref.read(descopeServiceProvider);
  return AccountMenuViewModel(descopeService);
});
