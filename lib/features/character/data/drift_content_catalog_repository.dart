import 'package:drift/drift.dart';

import '../domain/ability.dart';
import '../domain/content_catalog.dart';
import '../domain/content_catalog_repository.dart';
import '../domain/dnd_class.dart';
import '../domain/mana_progression.dart';
import '../domain/race.dart';
import 'app_database.dart';
import 'custom_content.dart';

/// SQLite-реализация справочника. Пользовательские записи не заменяют SRD,
/// а дописываются к нему — встроенные классы и расы остаются доступны всегда.
class DriftContentCatalogRepository implements ContentCatalogRepository {
  DriftContentCatalogRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<ContentCatalog> watch() =>
      _db.select(_db.customContents).watch().map(CustomContentMapper.catalogOf);

  @override
  Future<Race> addRace({
    required String label,
    required Map<Ability, int> bonuses,
  }) async {
    final String id = CustomContentMapper.newId(CustomContentKind.race);
    final String cleanLabel = label.trim();

    await _db
        .into(_db.customContents)
        .insert(
          CustomContentsCompanion.insert(
            id: id,
            kind: CustomContentKind.race,
            label: cleanLabel,
            bonuses: Value(CustomContentMapper.bonusesToStorage(bonuses)),
            createdAt: DateTime.now(),
          ),
        );

    return Race(id: id, label: cleanLabel, bonuses: bonuses);
  }

  @override
  Future<DndClass> addClass({
    required String label,
    required int hitDie,
    required (Ability, Ability) savingThrows,
    required ManaKind manaKind,
  }) async {
    final String id = CustomContentMapper.newId(
      CustomContentKind.characterClass,
    );
    final String cleanLabel = label.trim();

    await _db
        .into(_db.customContents)
        .insert(
          CustomContentsCompanion.insert(
            id: id,
            kind: CustomContentKind.characterClass,
            label: cleanLabel,
            hitDie: Value(hitDie),
            savingThrows: Value(
              CustomContentMapper.savingThrowsToStorage(savingThrows),
            ),
            manaKind: Value(CustomContentMapper.manaKindToStorage(manaKind)),
            createdAt: DateTime.now(),
          ),
        );

    return DndClass(
      id: id,
      label: cleanLabel,
      hitDie: hitDie,
      savingThrows: savingThrows,
      manaKind: manaKind,
    );
  }

  @override
  Future<({DndClass dndClass, Subclass subclass})> addSubclass({
    required String classId,
    required String label,
  }) async {
    final String id = CustomContentMapper.newId(CustomContentKind.subclass);

    await _db
        .into(_db.customContents)
        .insert(
          CustomContentsCompanion.insert(
            id: id,
            kind: CustomContentKind.subclass,
            label: label.trim(),
            parentId: Value(classId),
            createdAt: DateTime.now(),
          ),
        );

    // Пересобираем каталог из базы: класс мог быть как встроенным, так и своим.
    final ContentCatalog catalog = CustomContentMapper.catalogOf(
      await _db.select(_db.customContents).get(),
    );
    final DndClass dndClass = catalog.classById(classId);
    return (dndClass: dndClass, subclass: dndClass.subclassById(id)!);
  }
}
