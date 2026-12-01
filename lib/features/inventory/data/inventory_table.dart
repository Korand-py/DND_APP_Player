import 'package:drift/drift.dart';

/// Предметы привязаны к персонажу: при удалении героя они удаляются вместе
/// с ним в той же транзакции (см. `DriftCharacterRepository.delete`).
///
/// Таблица называется `Records`, а не `Items`, чтобы сгенерированный Drift
/// row-класс не конфликтовал с доменной сущностью `InventoryItem`.
class InventoryRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get characterId => integer()();

  /// `ItemIcon.id`. Строка, а не ordinal: порядок enum можно менять.
  TextColumn get iconId => text()();

  TextColumn get name => text().withLength(min: 1, max: 60)();

  /// Родная единица SRD: 1 фунт = 0.45359237 кг.
  RealColumn get weightLb => real()();

  TextColumn get description => text().withDefault(const Constant(''))();

  /// Необязательная цена свободным текстом («5 зм», «торг неуместен»).
  TextColumn get price => text().nullable()();
}
