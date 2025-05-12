import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/models/user_profile.dart';
import 'package:flutter_avatar_connex/repositories/user/user_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserRepositoryImpl implements UserRepository {
  UserProfile? _userProfile;

  @override
  UserProfile? get userProfile => _userProfile;

  @override
  void setUserProfile(Map<String, dynamic> loginResponse) {
    _userProfile = UserProfile.fromJson(loginResponse);
    debugPrint('User profile set: ${_userProfile?.loginId}');
  }

  @override
  void clearUserProfile() {
    _userProfile = null;
  }
}

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepositoryImpl();
});
