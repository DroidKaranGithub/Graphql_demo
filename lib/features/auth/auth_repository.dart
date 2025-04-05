import 'package:descope/descope.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 定义 Repository Provider，这样不同页面可以共用同一个实例
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl();
});

// 身份验证存储库接口
abstract class AuthRepository {
  // 检查用户是否已认证
  bool isAuthenticated();
  
  // 获取当前会话
  DescopeSession? getSession();
  
  // 登出
  Future<void> logout();
  
  // 刷新会话
  Future<void> refreshSession();
}

// 身份验证存储库实现
class AuthRepositoryImpl implements AuthRepository {
  @override
  bool isAuthenticated() {
    final session = Descope.sessionManager.session;
    return session != null && !session.refreshToken.isExpired;
  }
  
  @override
  DescopeSession? getSession() {
    return Descope.sessionManager.session;
  }
  
  @override
  Future<void> logout() async {
    // 使用正确的 Descope API 方法进行登出
    Descope.sessionManager.clearSession();
  }
  
  @override
  Future<void> refreshSession() async {
    final session = getSession();
    if (session != null && session.refreshToken.isExpired) {
      try {
        // 尝试使用 Descope 会话管理器刷新会话
        // 注意：Descope SDK 会自动处理会话刷新，我们只需要确保在必要时调用 loadSession
        await Descope.sessionManager.loadSession();
      } catch (e) {
        // 刷新失败，清除会话
        logout();
        rethrow;
      }
    }
  }
}
