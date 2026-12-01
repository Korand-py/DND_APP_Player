import 'spell.dart';

/// Порт каталога SRD. Реализация живёт в `data/`, UI видит только интерфейс.
abstract interface class SpellCatalog {
  /// Все заклинания SRD 5.2.1, отсортированные по названию.
  List<Spell> get all;

  Spell? byId(String id);
}
