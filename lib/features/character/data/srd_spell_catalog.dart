import '../domain/spell.dart';
import '../domain/spell_catalog.dart';
import 'srd_spells.dart';

/// Каталог SRD в памяти. Не обращается к БД: 339 записей — seed-данные,
/// доступные офлайн с первого запуска без миграций и загрузки ассетов.
class SrdSpellCatalog implements SpellCatalog {
  SrdSpellCatalog()
    : _byId = <String, Spell>{
        for (final Spell spell in srdSpells) spell.id: spell,
      };

  final Map<String, Spell> _byId;

  @override
  List<Spell> get all => srdSpells;

  @override
  Spell? byId(String id) => _byId[id];
}
