import 'package:flutter_avatar_connex/repositories/template/template_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TemplateRepositoryImpl implements TemplateRepository {
  int _count = 0;

  @override
  Future<int> getCount() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    return _count;
  }

  @override
  Future<void> saveCount(int count) async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    _count = count;
  }

  @override
  Future<int> incrementCount() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    _count++;
    return _count;
  }

  @override
  Future<int> decrementCount() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    _count--;
    return _count;
  }
}

final templateRepositoryProvider = Provider<TemplateRepository>((ref) {
  return TemplateRepositoryImpl();
});
