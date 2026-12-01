import 'package:drift/drift.dart';

import '../domain/ability_scores.dart';
import '../domain/character.dart';
import '../domain/character_repository.dart';
import '../domain/content_catalog.dart';
import '../domain/dnd_class.dart';
import '../domain/race.dart';
import '../../inventory/data/inventory_table.dart' show InventoryRecords;
import 'app_database.dart';
import 'character_resources_table.dart' show CharacterResourceRecords;
import 'custom_content.dart';
import 'selected_spells_table.dart' show SelectedSpellRecords;

/// Drift-реализация порта [CharacterRepository].
///
/// SQLite вместо JSON-файла: одна строка — один персонаж, запись атомарная,
/// список читается потоком из индекса, а не перезаписью всего файла целиком.
class DriftCharacterRepository implements CharacterRepository {
  DriftCharacterRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Character>> watchAll() {
    final SimpleSelectStatement<CharacterRecords, CharacterRecord> query =
        _db.select(_db.characterRecords)
          ..orderBy(<OrderClauseGenerator<CharacterRecords>>[
            (CharacterRecords table) => OrderingTerm.desc(table.createdAt),
            (CharacterRecords table) => OrderingTerm.desc(table.id),
          ]);

    return query.watch().asyncMap((List<CharacterRecord> rows) async {
      final ContentCatalog catalog = CustomContentMapper.catalogOf(
        await _db.select(_db.customContents).get(),
      );
      return rows
          .map((CharacterRecord row) => _toDomain(row, catalog))
          .toList();
    });
  }

  @override
  Future<int> create(Character character) {
    return _db
        .into(_db.characterRecords)
        .insert(
          CharacterRecordsCompanion.insert(
            name: character.name,
            backstory: Value<String>(character.backstory),
            classId: character.dndClass.id,
            subclassId: Value<String?>(character.subclass?.id),
            raceId: character.race.id,
            subraceId: Value<String?>(character.subrace?.id),
            level: Value<int>(character.level),
            strength: character.scores.strength,
            dexterity: character.scores.dexterity,
            constitution: character.scores.constitution,
            intelligence: character.scores.intelligence,
            wisdom: character.scores.wisdom,
            charisma: character.scores.charisma,
            copper: Value<int>(character.copper),
            silver: Value<int>(character.silver),
            electrum: Value<int>(character.electrum),
            gold: Value<int>(character.gold),
            platinum: Value<int>(character.platinum),
            createdAt: character.createdAt,
          ),
        );
  }

  @override
  Future<void> update(Character character) async {
    final int? id = character.id;
    if (id == null) return;

    await (_db.update(
      _db.characterRecords,
    )..where((CharacterRecords table) => table.id.equals(id))).write(
      CharacterRecordsCompanion(
        name: Value<String>(character.name),
        backstory: Value<String>(character.backstory),
        classId: Value<String>(character.dndClass.id),
        subclassId: Value<String?>(character.subclass?.id),
        raceId: Value<String>(character.race.id),
        subraceId: Value<String?>(character.subrace?.id),
        level: Value<int>(character.level),
        strength: Value<int>(character.scores.strength),
        dexterity: Value<int>(character.scores.dexterity),
        constitution: Value<int>(character.scores.constitution),
        intelligence: Value<int>(character.scores.intelligence),
        wisdom: Value<int>(character.scores.wisdom),
        charisma: Value<int>(character.scores.charisma),
        copper: Value<int>(character.copper),
        silver: Value<int>(character.silver),
        electrum: Value<int>(character.electrum),
        gold: Value<int>(character.gold),
        platinum: Value<int>(character.platinum),
      ),
    );
  }

  @override
  Future<void> setLevel(int id, int level) async {
    await (_db.update(_db.characterRecords)
          ..where((CharacterRecords table) => table.id.equals(id)))
        .write(CharacterRecordsCompanion(level: Value<int>(level)));
  }

  @override
  Future<void> setBackstory(int id, String backstory) async {
    await (_db.update(_db.characterRecords)
          ..where((CharacterRecords table) => table.id.equals(id)))
        .write(CharacterRecordsCompanion(backstory: Value<String>(backstory)));
  }

  @override
  Future<void> setCoins(
    int id, {
    required int copper,
    required int silver,
    required int electrum,
    required int gold,
    required int platinum,
  }) async {
    await (_db.update(
      _db.characterRecords,
    )..where((CharacterRecords table) => table.id.equals(id))).write(
      CharacterRecordsCompanion(
        copper: Value<int>(copper),
        silver: Value<int>(silver),
        electrum: Value<int>(electrum),
        gold: Value<int>(gold),
        platinum: Value<int>(platinum),
      ),
    );
  }

  @override
  Future<void> delete(int id) async {
    await _db.transaction(() async {
      await (_db.delete(
        _db.inventoryRecords,
      )..where((InventoryRecords table) => table.characterId.equals(id))).go();
      await (_db.delete(_db.selectedSpellRecords)..where(
            (SelectedSpellRecords table) => table.characterId.equals(id),
          ))
          .go();
      await (_db.delete(_db.characterResourceRecords)..where(
            (CharacterResourceRecords table) => table.characterId.equals(id),
          ))
          .go();
      await (_db.delete(
        _db.characterRecords,
      )..where((CharacterRecords table) => table.id.equals(id))).go();
    });
  }

  @override
  Future<void> deleteAll() async {
    await _db.transaction(() async {
      await _db.delete(_db.inventoryRecords).go();
      await _db.delete(_db.selectedSpellRecords).go();
      await _db.delete(_db.characterResourceRecords).go();
      await _db.delete(_db.characterRecords).go();
    });
  }

  Character _toDomain(CharacterRecord row, ContentCatalog catalog) {
    final DndClass dndClass = catalog.classById(row.classId);
    final Race race = catalog.raceById(row.raceId);

    return Character(
      id: row.id,
      name: row.name,
      backstory: row.backstory,
      dndClass: dndClass,
      subclass: dndClass.subclassById(row.subclassId),
      race: race,
      subrace: _subraceOf(race, row.subraceId),
      level: row.level,
      scores: AbilityScores(
        strength: row.strength,
        dexterity: row.dexterity,
        constitution: row.constitution,
        intelligence: row.intelligence,
        wisdom: row.wisdom,
        charisma: row.charisma,
      ),
      createdAt: row.createdAt,
      copper: row.copper,
      silver: row.silver,
      electrum: row.electrum,
      gold: row.gold,
      platinum: row.platinum,
    );
  }

  /// Без `firstOrNull` из `package:collection`: лишняя зависимость ради одной
  /// строки не нужна.
  Subrace? _subraceOf(Race race, String? subraceId) {
    if (subraceId == null) return null;
    for (final Subrace subrace in race.subraces) {
      if (subrace.id == subraceId) return subrace;
    }
    return null;
  }
}
