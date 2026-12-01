import 'package:drift/drift.dart';

import '../domain/character_resources.dart';
import '../domain/character_resources_repository.dart';
import 'app_database.dart';
import 'character_resources_table.dart';

/// SQLite-реализация порта игрового состояния.
///
/// Множества хранятся строкой через запятую: id навыков и состояний не содержат
/// запятых, а отдельные таблицы ради двух списков были бы лишними.
class DriftCharacterResourcesRepository
    implements CharacterResourcesRepository {
  DriftCharacterResourcesRepository(this._db);

  final AppDatabase _db;

  @override
  Future<CharacterResources> read(int characterId, {int cellCount = 0}) async {
    final List<CharacterResourceRecord> rows =
        await (_db.select(_db.characterResourceRecords)..where(
              (CharacterResourceRecords table) =>
                  table.characterId.equals(characterId),
            ))
            .get();
    return rows.isEmpty
        ? CharacterResources.fresh(characterId, cellCount: cellCount)
        : _toDomain(rows.first);
  }

  @override
  Stream<CharacterResources> watch(int characterId, {int cellCount = 0}) {
    return (_db.select(_db.characterResourceRecords)..where(
          (CharacterResourceRecords table) =>
              table.characterId.equals(characterId),
        ))
        .watch()
        .map(
          (List<CharacterResourceRecord> rows) => rows.isEmpty
              ? CharacterResources.fresh(characterId, cellCount: cellCount)
              : _toDomain(rows.first),
        );
  }

  @override
  Future<void> save(CharacterResources resources) async {
    final CharacterResourceRecordsCompanion companion =
        CharacterResourceRecordsCompanion.insert(
          characterId: Value<int>(resources.characterId),
          currentHp: Value<int?>(resources.currentHp),
          tempHp: Value<int>(resources.tempHp),
          availableCells: Value<String>(_joinInts(resources.availableCells)),
          cellCount: Value<int>(resources.cellCount),
          rageUsed: Value<int>(resources.rageUsed),
          hitDiceSpent: Value<int>(resources.hitDiceSpent),
          deathSuccesses: Value<int>(resources.deathSuccesses),
          deathFailures: Value<int>(resources.deathFailures),
          conditions: Value<String>(_joinStrings(resources.conditions)),
          proficientSkills: Value<String>(
            _joinStrings(resources.proficientSkills),
          ),
        );
    await _db
        .into(_db.characterResourceRecords)
        .insert(companion, mode: InsertMode.insertOrReplace);
  }

  @override
  Future<void> delete(int characterId) async {
    await (_db.delete(_db.characterResourceRecords)..where(
          (CharacterResourceRecords table) =>
              table.characterId.equals(characterId),
        ))
        .go();
  }

  @override
  Future<void> deleteAll() => _db.delete(_db.characterResourceRecords).go();

  CharacterResources _toDomain(CharacterResourceRecord row) {
    return CharacterResources(
      characterId: row.characterId,
      currentHp: row.currentHp,
      tempHp: row.tempHp,
      availableCells: _parseInts(row.availableCells),
      cellCount: row.cellCount,
      rageUsed: row.rageUsed,
      hitDiceSpent: row.hitDiceSpent,
      deathSuccesses: row.deathSuccesses,
      deathFailures: row.deathFailures,
      conditions: _parseStrings(row.conditions),
      proficientSkills: _parseStrings(row.proficientSkills),
    );
  }

  static String _joinInts(Iterable<int> values) => values.join(',');

  static Set<int> _parseInts(String raw) => raw.isEmpty
      ? const <int>{}
      : raw
            .split(',')
            .where((String part) => part.isNotEmpty)
            .map(int.parse)
            .toSet();

  static String _joinStrings(Iterable<String> values) => values.join(',');

  static Set<String> _parseStrings(String raw) => raw.isEmpty
      ? const <String>{}
      : raw.split(',').where((String part) => part.isNotEmpty).toSet();
}
