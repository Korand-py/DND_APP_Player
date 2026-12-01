import 'package:drift/drift.dart';

import '../../character/data/app_database.dart';
import '../domain/inventory_item.dart';
import '../domain/inventory_repository.dart';
import '../domain/item_icon.dart';
import 'inventory_table.dart';

/// Drift-реализация порта [InventoryRepository]. Только здесь известны таблицы.
class DriftInventoryRepository implements InventoryRepository {
  DriftInventoryRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<InventoryItem>> watchForCharacter(int characterId) {
    final SimpleSelectStatement<InventoryRecords, InventoryRecord> query =
        _db.select(_db.inventoryRecords)
          ..where(
            (InventoryRecords table) => table.characterId.equals(characterId),
          )
          ..orderBy(<OrderClauseGenerator<InventoryRecords>>[
            (InventoryRecords table) => OrderingTerm.desc(table.id),
          ]);

    return query.watch().map(
      (List<InventoryRecord> rows) =>
          rows.map((InventoryRecord row) => _toDomain(row)).toList(),
    );
  }

  @override
  Future<int> add(InventoryItem item) {
    return _db
        .into(_db.inventoryRecords)
        .insert(
          InventoryRecordsCompanion.insert(
            characterId: item.characterId,
            iconId: item.icon.id,
            name: item.name,
            weightLb: item.weightLb,
            description: Value<String>(item.description),
            price: Value<String?>(item.price),
          ),
        );
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(
      _db.inventoryRecords,
    )..where((InventoryRecords table) => table.id.equals(id))).go();
  }

  InventoryItem _toDomain(InventoryRecord row) {
    return InventoryItem(
      id: row.id,
      characterId: row.characterId,
      icon: ItemIcon.fromId(row.iconId),
      name: row.name,
      weightLb: row.weightLb,
      description: row.description,
      price: row.price,
    );
  }
}
