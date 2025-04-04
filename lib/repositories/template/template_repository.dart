abstract class TemplateRepository {
  Future<int> getCount();

  Future<void> saveCount(int count);

  Future<int> incrementCount();

  Future<int> decrementCount();
}
