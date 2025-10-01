import 'package:flutter_avatar_connex/models/login_user_data/login_user_data.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userProvider =
    StateNotifierProvider<UserController, LoginUserData?>((ref) {
  return UserController(ref.read(secureTokenStorageServiceProvider));
});

class UserController extends StateNotifier<LoginUserData?> {
  UserController(this._storage) : super(null) {
    _init();
  }

  final SecureTokenStorageService _storage;

  Future<void> _init() async {
    try {
      state = await _storage.getUserData();
    } catch (_) {
      state = null;
    }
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
