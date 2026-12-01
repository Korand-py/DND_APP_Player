import 'inventory_item.dart';

/// Порт хранилища инвентаря. Домен не знает про Drift.
abstract interface class InventoryRepository {
  /// Предметы одного персонажа, новые сверху.
  Stream<List<InventoryItem>> watchForCharacter(int characterId);

  /// Возвращает id вставленной строки.
  Future<int> add(InventoryItem item);

  Future<void> delete(int id);
}
