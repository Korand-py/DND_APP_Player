import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../inventory/data/inventory_table.dart' show InventoryRecords;
import '../domain/mana_progression.dart' show ManaKind;
import 'character_resources_table.dart' show CharacterResourceRecords;
import 'selected_spells_table.dart' show SelectedSpellRecords;

part 'app_database.g.dart';

/// Таблица персонажей.
///
/// Характеристики — отдельные колонки, а не JSON-блоб в тексте: их можно
/// индексировать, сортировать и фильтровать SQL-ом, не разбирая весь список.
/// Модификаторы и хиты здесь отсутствуют намеренно — они вычисляются из
/// значений, поэтому не могут разойтись с ними.
class CharacterRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text().withLength(min: 1, max: 60)();

  /// Свободный текст игрока. Пустая строка — нормальное значение.
  TextColumn get backstory => text().withDefault(const Constant(''))();

  /// `DndClass.id`: `barbarian`, `wizard`…
  TextColumn get classId => text()();

  /// `Subclass.id` или `null`, если подкласс не выбран.
  TextColumn get subclassId => text().nullable()();

  /// `Race.id`: `half-elf`, `dwarf`…
  TextColumn get raceId => text()();

  /// `Subrace.id` или `null`, если у расы нет подрас.
  TextColumn get subraceId => text().nullable()();

  IntColumn get level => integer().withDefault(const Constant(1))();

  IntColumn get strength => integer()();
  IntColumn get dexterity => integer()();
  IntColumn get constitution => integer()();
  IntColumn get intelligence => integer()();
  IntColumn get wisdom => integer()();
  IntColumn get charisma => integer()();

  IntColumn get copper => integer().withDefault(const Constant(0))();
  IntColumn get silver => integer().withDefault(const Constant(0))();
  IntColumn get electrum => integer().withDefault(const Constant(0))();
  IntColumn get gold => integer().withDefault(const Constant(0))();
  IntColumn get platinum => integer().withDefault(const Constant(0))();

  DateTimeColumn get createdAt => dateTime()();
}

/// Пользовательские расы, классы и подклассы. Одна таблица на три вида:
/// у всех них одинаковый набор полей, а лишние просто остаются `null`.
class CustomContents extends Table {
  TextColumn get id => text()();

  /// `race` | `class` | `subclass` — см. [CustomContentKind] в маппере.
  TextColumn get kind => text()();

  TextColumn get label => text()();

  /// Для подкласса — id класса, к которому он привязан.
  TextColumn get parentId => text().nullable()();

  /// Только для класса: 6, 8, 10 или 12.
  IntColumn get hitDie => integer().nullable()();

  /// Только для класса: `strength,constitution`.
  TextColumn get savingThrows => text().nullable()();

  /// Только для класса: имя [ManaKind] — какая таблица ячеек применяется.
  /// Старым записям миграция ставит `none`: класс без ячеек.
  TextColumn get manaKind => text().withDefault(const Constant('none'))();

  /// Только для расы: `strength:2,dexterity:1`.
  TextColumn get bonuses => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

@DriftDatabase(
  tables: <Type>[
    CharacterRecords,
    CustomContents,
    InventoryRecords,
    SelectedSpellRecords,
    CharacterResourceRecords,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// Боевая база: файл в приватной папке приложения, без ручной настройки пути.
  AppDatabase() : super(driftDatabase(name: 'dnd_characters'));

  /// Та же схема в памяти — для тестов. Код репозитория не меняется.
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 9;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async => m.createAll(),
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.addColumn(characterRecords, characterRecords.subclassId);
      }
      if (from < 3) {
        await m.createTable(customContents);
        await m.addColumn(characterRecords, characterRecords.backstory);
      }
      if (from < 4) {
        await m.createTable(inventoryRecords);
      }
      // Таблица, созданная в миграции 3, уже содержит новую колонку:
      // createTable всегда берёт актуальное определение схемы.
      if (from >= 4 && from < 5) {
        await m.addColumn(customContents, customContents.manaKind);
      }
      if (from < 6) {
        await m.createTable(selectedSpellRecords);
      }
      if (from < 7) {
        await m.addColumn(characterRecords, characterRecords.copper);
        await m.addColumn(characterRecords, characterRecords.silver);
        await m.addColumn(characterRecords, characterRecords.electrum);
        await m.addColumn(characterRecords, characterRecords.gold);
        await m.addColumn(characterRecords, characterRecords.platinum);
      }
      if (from < 8) {
        await m.createTable(characterResourceRecords);
      }
      if (from >= 8 && from < 9) {
        await m.addColumn(
          characterResourceRecords,
          characterResourceRecords.cellCount,
        );
      }
    },
  );
}
