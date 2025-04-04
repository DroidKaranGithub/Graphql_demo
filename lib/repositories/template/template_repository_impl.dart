import 'package:flutter_avatar_connex/repositories/template/template_repository.dart';

/// 计数器仓库实现
class TemplateRepositoryImpl implements TemplateRepository {
  // 模拟存储，实际应用中可能使用 SharedPreferences 或其他存储方式
  int _count = 0;

  @override
  Future<int> getCount() async {
    // 模拟网络延迟
    await Future<void>.delayed(const Duration(milliseconds: 100));
    return _count;
  }

  @override
  Future<void> saveCount(int count) async {
    // 模拟网络延迟
    await Future<void>.delayed(const Duration(milliseconds: 100));
    _count = count;
  }

  @override
  Future<int> incrementCount() async {
    // 模拟网络延迟
    await Future<void>.delayed(const Duration(milliseconds: 100));
    _count++;
    return _count;
  }

  @override
  Future<int> decrementCount() async {
    // 模拟网络延迟
    await Future<void>.delayed(const Duration(milliseconds: 100));
    _count--;
    return _count;
  }
}
