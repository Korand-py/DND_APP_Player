import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database_provider.dart';
import '../data/drift_character_repository.dart';
import '../data/drift_content_catalog_repository.dart';
import '../data/drift_spell_selection_repository.dart';
import '../data/srd_spell_catalog.dart';
import '../domain/character.dart';
import '../domain/character_repository.dart';
import '../domain/content_catalog.dart';
import '../domain/content_catalog_repository.dart';
import '../domain/spell_catalog.dart';
import '../domain/spell_selection_repository.dart';

/// Старые импорты продолжают работать: база теперь живёт в `core`, но экраны
/// персонажа по-прежнему получают её через этот файл.
export '../../../core/database_provider.dart';

/// Порт хранилища для UI. Единственное место, где домен встречается с Drift.
final Provider<CharacterRepository> characterRepositoryProvider =
    Provider<CharacterRepository>((ref) {
      return DriftCharacterRepository(ref.watch(appDatabaseProvider));
    });

/// Справочник классов и рас: встроенные SRD + пользовательские записи.
final Provider<ContentCatalogRepository> contentCatalogRepositoryProvider =
    Provider<ContentCatalogRepository>((ref) {
      return DriftContentCatalogRepository(ref.watch(appDatabaseProvider));
    });

final StreamProvider<ContentCatalog> contentCatalogProvider =
    StreamProvider<ContentCatalog>((ref) {
      return ref.watch(contentCatalogRepositoryProvider).watch();
    });

/// Список персонажей потоком: сохранение и удаление обновляют экран сами.
final StreamProvider<List<Character>> charactersProvider =
    StreamProvider<List<Character>>((ref) {
      return ref.watch(characterRepositoryProvider).watchAll();
    });

/// SRD 5.2.1 целиком в памяти: поиск по id без обращения к базе.
final Provider<SpellCatalog> spellCatalogProvider = Provider<SpellCatalog>((
  ref,
) {
  return SrdSpellCatalog();
});

/// Порт выбора заклинаний — та же база, отдельная таблица.
final Provider<SpellSelectionRepository> spellSelectionRepositoryProvider =
    Provider<SpellSelectionRepository>((ref) {
      return DriftSpellSelectionRepository(ref.watch(appDatabaseProvider));
    });

/// Выбранные ids конкретного персонажа. `Set`, а не `List`: порядок в книге
/// диктует каталог, а не порядок нажатий игрока.
final spellSelectionProvider = StreamProvider.family<Set<String>, int>((
  ref,
  characterId,
) {
  return ref.watch(spellSelectionRepositoryProvider).watchSelected(characterId);
});
