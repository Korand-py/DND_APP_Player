import 'ability.dart';
import 'ability_scores.dart';
import 'character_rules.dart';
import 'dnd_class.dart';
import 'mana_progression.dart';
import 'race.dart';
import 'rage_progression.dart';

/// Сохранённый персонаж.
///
/// Модификаторы, бонус мастерства и хиты **не хранятся**: они вычисляются из
/// значений. Прототип держал `stats` и `modifiers` рядом в JSON — после любой
/// правки значения модификатор оставался старым, и персонаж врал.
class Character {
  const Character({
    this.id,
    required this.name,
    this.backstory = '',
    required this.dndClass,
    this.subclass,
    required this.race,
    this.subrace,
    required this.level,
    required this.scores,
    required this.createdAt,
    this.copper = 0,
    this.silver = 0,
    this.electrum = 0,
    this.gold = 0,
    this.platinum = 0,
  });

  /// `null` до сохранения: id выдаёт база.
  final int? id;

  final String name;

  /// Предыстория: свободный текст игрока. Не влияет на правила, но хранится
  /// рядом с персонажем, чтобы не потеряться при перезапуске.
  final String backstory;

  final DndClass dndClass;

  /// Подкласс необязателен: в 5.1 он выбирается с 3 уровня.
  final Subclass? subclass;
  final Race race;
  final Subrace? subrace;
  final int level;

  /// Итоговые значения с расовыми бонусами.
  final AbilityScores scores;

  final DateTime createdAt;

  /// Баланс монет персонажа. Храним отдельными номиналами, как в SRD/инвентаре.
  final int copper;
  final int silver;
  final int electrum;
  final int gold;
  final int platinum;

  int modifier(Ability ability) => scores.modifier(ability);

  int get proficiencyBonus => CharacterRules.proficiencyBonus(level);

  /// Спасбросок = модификатор + бонус мастерства, если класс даёт владение.
  int savingThrow(Ability ability) {
    final int base = modifier(ability);
    return dndClass.hasSavingThrowProficiency(ability)
        ? base + proficiencyBonus
        : base;
  }

  int get maxHitPoints => CharacterRules.maxHitPoints(
    level: level,
    hitDie: dndClass.hitDie,
    constitutionModifier: modifier(Ability.constitution),
  );

  String get hitDiceLabel => dndClass.hitDiceLabel;

  /// Ячейки заклинаний строго по таблице SRD 5.2.1. У некастеров их нет.
  List<SpellSlotGroup> get spellSlots =>
      ManaProgression.slotsFor(dndClass.manaKind, level);

  /// Одна ячейка — 10 маны в нашем UI. У некастеров максимум 0.
  int get manaMax =>
      ManaProgression.totalCells(spellSlots) * ManaProgression.manaPerCell;

  /// Ресурс ярости есть только у варвара (SRD 5.1).
  bool get hasRage => dndClass.id == 'barbarian';

  /// Количество использований ярости. 0 означает «без ограничений» (20 уровень).
  int get rageMax => hasRage ? RageProgression.usesAtLevel(level) : 0;

  bool get rageUnlimited => hasRage && RageProgression.isUnlimited(level);

  /// Бонус к урону в ярости.
  int get rageDamageBonus =>
      hasRage ? RageProgression.damageBonusAtLevel(level) : 0;

  /// «Дварф (Горный)» или «Человек», если подрасы нет.
  String get originLabel {
    final Subrace? sub = subrace;
    return sub == null ? race.label : '${race.label} (${sub.label})';
  }

  /// «Воин (Чемпион)» или «Воин», если подкласс ещё не выбран.
  String get classLabel {
    final Subclass? sub = subclass;
    return sub == null ? dndClass.label : '${dndClass.label} (${sub.label})';
  }

  Character copyWith({
    int? id,
    int? level,
    String? backstory,
    int? copper,
    int? silver,
    int? electrum,
    int? gold,
    int? platinum,
  }) => Character(
    id: id ?? this.id,
    level: level ?? this.level,
    name: name,
    backstory: backstory ?? this.backstory,
    dndClass: dndClass,
    subclass: subclass,
    race: race,
    subrace: subrace,
    scores: scores,
    createdAt: createdAt,
    copper: copper ?? this.copper,
    silver: silver ?? this.silver,
    electrum: electrum ?? this.electrum,
    gold: gold ?? this.gold,
    platinum: platinum ?? this.platinum,
  );
}
