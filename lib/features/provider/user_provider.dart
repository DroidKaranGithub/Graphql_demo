import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userProvider =
    StateNotifierProvider<UserController, Query$Me$me?>((ref) {
  return UserController(ref.watch(secureTokenStorageServiceProvider)).._init();
});

class UserController extends StateNotifier<Query$Me$me?> {
  UserController(this._storage) : super(null);

  final SecureTokenStorageService _storage;

  Future<void> _init() async {
    AppLogger.info('UserController init started');

    try {
      state = await _storage.getUserData();
      AppLogger.info(
        'Login user loaded LoginUserData: UserController $state',
      );
    } catch (e) {
      AppLogger.error('Failed to load user', 'UserController', e.toString());
      state = null;
    }
  }

  void clearUser() {
    state = null;
  }

  // With this:
  Query$Me$me get storeUser => state!;
  set storeUser(Query$Me$me user) {
    state = user;
  }

  Future<void> updateProfileImage(String newUrl) async {
    if (state == null) return;
    final updated = state!.copyWith(profileImagePath: newUrl);
    state = updated; // rebuild UI
    await _storage.storeUserData(updated);
  }

  Future<void> updateUserChatExp(String chatExp) async {
    if (state == null) return;
    final updated = state!.copyWith(chatExperience: chatExp);
    state = updated; // rebuild UI
    await _storage.storeUserData(updated);
  }
}
