import 'ability.dart';
import 'content_catalog.dart';
import 'dnd_class.dart';
import 'mana_progression.dart';
import 'race.dart';

/// Порт справочника. Домен не знает, что пользовательские записи лежат в
/// SQLite: UI работает с готовыми [Race], [DndClass] и [Subclass].
abstract interface class ContentCatalogRepository {
  /// Каталог потоком: новая своя раса сразу появляется в форме создания.
  Stream<ContentCatalog> watch();

  Future<Race> addRace({
    required String label,
    required Map<Ability, int> bonuses,
  });

  Future<DndClass> addClass({
    required String label,
    required int hitDie,
    required (Ability, Ability) savingThrows,
    required ManaKind manaKind,
  });

  /// Возвращает и класс, и новый подкласс: после вставки справочник меняет
  /// экземпляр класса, и форму надо переключить именно на него.
  Future<({DndClass dndClass, Subclass subclass})> addSubclass({
    required String classId,
    required String label,
  });
}
