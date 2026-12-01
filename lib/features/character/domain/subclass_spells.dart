// СГЕНЕРИРОВАНО tool/build_srd_spells.mjs — руками не править.
// Источник: dnd.su 5e24, таблицы заклинаний подклассов.

/// Заклинания, всегда подготовленные подклассом.
/// Не учитываются в лимите подготовленных заклинаний класса.
class SubclassSpell {
  const SubclassSpell(this.spellId, this.level);

  final String spellId;

  /// Уровень персонажа, с которого заклинание доступно.
  final int level;
}

abstract final class SubclassSpells {
  /// Ключ — `classId:subclassId`.
  static const Map<String, List<SubclassSpell>> byClassAndSubclass =
      <String, List<SubclassSpell>>{
        "cleric:life": <SubclassSpell>[
          SubclassSpell("bless", 3),
          SubclassSpell("cure-wounds", 3),
          SubclassSpell("lesser-restoration", 3),
          SubclassSpell("aid", 3),
          SubclassSpell("revivify", 5),
          SubclassSpell("mass-healing-word", 5),
          SubclassSpell("aura-of-life", 7),
          SubclassSpell("death-ward", 7),
          SubclassSpell("greater-restoration", 9),
          SubclassSpell("mass-cure-wounds", 9),
        ],
        "cleric:light": <SubclassSpell>[
          SubclassSpell("see-invisibility", 3),
          SubclassSpell("burning-hands", 3),
          SubclassSpell("faerie-fire", 3),
          SubclassSpell("scorching-ray", 3),
          SubclassSpell("daylight", 5),
          SubclassSpell("fireball", 5),
          SubclassSpell("arcane-eye", 7),
          SubclassSpell("wall-of-fire", 7),
          SubclassSpell("scrying", 9),
          SubclassSpell("flame-strike", 9),
        ],
        "warlock:fiend": <SubclassSpell>[
          SubclassSpell("burning-hands", 3),
          SubclassSpell("command", 3),
          SubclassSpell("scorching-ray", 3),
          SubclassSpell("suggestion", 3),
          SubclassSpell("fireball", 5),
          SubclassSpell("stinking-cloud", 5),
          SubclassSpell("fire-shield", 7),
          SubclassSpell("wall-of-fire", 7),
          SubclassSpell("geas", 9),
          SubclassSpell("insect-plague", 9),
        ],
      };
}
