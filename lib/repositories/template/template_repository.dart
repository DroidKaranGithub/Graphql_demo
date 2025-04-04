/// 计数器仓库抽象接口
abstract class TemplateRepository {
  /// 获取当前计数值
  Future<int> getCount();

  /// 保存计数值
  Future<void> saveCount(int count);

  /// 增加计数值
  Future<int> incrementCount();

  /// 减少计数值
  Future<int> decrementCount();
}
