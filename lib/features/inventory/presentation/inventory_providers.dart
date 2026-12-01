import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database_provider.dart';
import '../data/drift_inventory_repository.dart';
import '../domain/inventory_item.dart';
import '../domain/inventory_repository.dart';

/// UI зависит только от порта; Drift остаётся в `data`.
final Provider<InventoryRepository> inventoryRepositoryProvider =
    Provider<InventoryRepository>((ref) {
      return DriftInventoryRepository(ref.watch(appDatabaseProvider));
    });

/// Предметы одного персонажа. Поток сам обновляет шторку после добавления
/// и удаления — ручного `refresh` не нужно.
final inventoryItemsProvider = StreamProvider.family<List<InventoryItem>, int>((
  ref,
  characterId,
) {
  return ref.watch(inventoryRepositoryProvider).watchForCharacter(characterId);
});
