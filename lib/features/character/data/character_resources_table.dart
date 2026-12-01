import 'package:drift/drift.dart';

/// Отдельная строка на персонажа: боевое состояние, которое меняется в бою.
///
/// Лежит отдельно от [CharacterRecords], чтобы правка имени или уровня не
/// перезаписывала текущие хиты и потраченные ячейки.
class CharacterResourceRecords extends Table {
  IntColumn get characterId => integer()();

  /// `null` — ещё не сохраняли, лист показывает максимум.
  IntColumn get currentHp => integer().nullable()();

  IntColumn get tempHp => integer().withDefault(const Constant(0))();

  /// Индексы доступных ячеек через запятую. Пустая строка — все потрачены.
  TextColumn get availableCells => text().withDefault(const Constant(''))();

  /// Число ячеек на момент сохранения: позволяет отличить «все потрачены»
  /// от «уровень вырос» при чтении из базы.
  IntColumn get cellCount => integer().withDefault(const Constant(0))();

  IntColumn get rageUsed => integer().withDefault(const Constant(0))();
  IntColumn get hitDiceSpent => integer().withDefault(const Constant(0))();
  IntColumn get deathSuccesses => integer().withDefault(const Constant(0))();
  IntColumn get deathFailures => integer().withDefault(const Constant(0))();

  /// id состояний и навыков через запятую: id не содержат запятых.
  TextColumn get conditions => text().withDefault(const Constant(''))();
  TextColumn get proficientSkills => text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{characterId};
}
