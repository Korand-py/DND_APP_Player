/// Школа магии заклинания SRD 5.2.1.
enum SpellSchool {
  abjuration,
  conjuration,
  divination,
  enchantment,
  evocation,
  illusion,
  necromancy,
  transmutation,
}

extension SpellSchoolLabel on SpellSchool {
  String get label => switch (this) {
    SpellSchool.abjuration => 'Ограждение',
    SpellSchool.conjuration => 'Призыв',
    SpellSchool.divination => 'Прорицание',
    SpellSchool.enchantment => 'Очарование',
    SpellSchool.evocation => 'Воплощение',
    SpellSchool.illusion => 'Иллюзия',
    SpellSchool.necromancy => 'Некромантия',
    SpellSchool.transmutation => 'Преобразование',
  };
}

/// Заклинание или заговор из SRD 5.2.1.
///
/// Все строки — готовый русский текст из dnd.su (раздел 5e24). Домен не знает
/// ни про БД, ни про UI. [id] — стабильный ключ из канонического английского
/// названия, по нему сохраняется выбор игрока.
class Spell {
  const Spell({
    required this.id,
    required this.name,
    required this.englishName,
    required this.level,
    required this.school,
    required this.castingTime,
    required this.range,
    required this.components,
    required this.duration,
    required this.concentration,
    required this.ritual,
    required this.classIds,
    required this.subclassLabels,
    required this.description,
    required this.higherLevels,
  });

  final String id;
  final String name;
  final String englishName;

  /// 0 — заговор, 1…9 — круг заклинания.
  final int level;
  final SpellSchool school;
  final String castingTime;
  final String range;
  final String components;
  final String duration;
  final bool concentration;
  final bool ritual;

  /// `DndClass.id` классов, в списках которых есть заклинание.
  final List<String> classIds;

  /// Подписи dnd.su вида «Домен жизни (Жрец)» для subclass-заклинаний.
  final List<String> subclassLabels;

  final String description;

  /// Текст усиления ячейкой большего круга. Пустой, если усиления нет.
  final String higherLevels;

  bool get isCantrip => level == 0;

  String get circleLabel => isCantrip ? 'Заговор' : '$level круг';

  @override
  String toString() => 'Spell($id, $name)';
}
