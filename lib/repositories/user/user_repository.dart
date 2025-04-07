import 'package:flutter_avatar_connex/models/user_profile.dart';

abstract class UserRepository {
  /// Get the current user profile
  UserProfile? get userProfile;
  
  /// Set the user profile from login response
  void setUserProfile(Map<String, dynamic> loginResponse);
  
  /// Clear the user profile (for logout)
  void clearUserProfile();
}
