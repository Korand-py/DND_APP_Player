import 'package:drift/drift.dart';

import '../domain/spell_selection_repository.dart';
import 'app_database.dart';
import 'selected_spells_table.dart';

/// Drift-реализация выбора заклинаний. Лежит рядом с остальными репозиториями
/// персонажа: одна база, одна транзакция на замену списка.
class DriftSpellSelectionRepository implements SpellSelectionRepository {
  DriftSpellSelectionRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<Set<String>> watchSelected(int characterId) {
    final SimpleSelectStatement<SelectedSpellRecords, SelectedSpellRecord>
    query = _db.select(_db.selectedSpellRecords)
      ..where(
        (SelectedSpellRecords table) => table.characterId.equals(characterId),
      )
      ..orderBy(<OrderClauseGenerator<SelectedSpellRecords>>[
        (SelectedSpellRecords table) => OrderingTerm.asc(table.spellId),
      ]);

    return query.watch().map(
      (List<SelectedSpellRecord> rows) =>
          rows.map((SelectedSpellRecord row) => row.spellId).toSet(),
    );
  }

  @override
  Future<void> replace(int characterId, Set<String> spellIds) async {
    await _db.transaction(() async {
      await (_db.delete(_db.selectedSpellRecords)..where(
            (SelectedSpellRecords table) =>
                table.characterId.equals(characterId),
          ))
          .go();
      for (final String spellId in spellIds) {
        await _db
            .into(_db.selectedSpellRecords)
            .insert(
              SelectedSpellRecordsCompanion.insert(
                characterId: characterId,
                spellId: spellId,
              ),
            );
      }
    });
  }
}
