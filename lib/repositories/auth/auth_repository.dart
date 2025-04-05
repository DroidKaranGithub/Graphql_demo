abstract class AuthRepository {
  bool isLoggedIn();

  Future<void> logout();

  Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  });
}
