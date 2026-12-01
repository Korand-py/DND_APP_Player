import 'ability.dart';
import 'character.dart';
import 'skill.dart';

/// Боевые числа листа. Вычисляются, а не хранятся: правка характеристики
/// должна сразу менять КД и инициативу без миграции базы.
class CombatStats {
  const CombatStats({
    required this.armorClass,
    required this.initiative,
    required this.speed,
    required this.passivePerception,
  });

  final int armorClass;
  final int initiative;
  final int speed;
  final int passivePerception;

  factory CombatStats.of(
    Character character, {
    Set<String> proficientSkills = const <String>{},
    int? armorClassOverride,
    int? speedOverride,
  }) {
    final int dex = character.modifier(Ability.dexterity);
    final int armorClass;
    if (armorClassOverride != null) {
      armorClass = armorClassOverride;
    } else if (character.dndClass.id == 'barbarian') {
      armorClass = 10 + dex + character.modifier(Ability.constitution);
    } else if (character.dndClass.id == 'monk') {
      armorClass = 10 + dex + character.modifier(Ability.wisdom);
    } else {
      armorClass = 10 + dex;
    }

    final bool perception =
        proficientSkills.contains(Skill.perceptionId) ||
        Skills.baseProficiencies(character.dndClass)
            .contains(Skill.perceptionId);
    final int perceptionModifier =
        character.modifier(Ability.wisdom) +
        (perception ? character.proficiencyBonus : 0);

    return CombatStats(
      armorClass: armorClass,
      initiative: dex,
      speed: speedOverride ?? _speed(character),
      passivePerception: 10 + perceptionModifier,
    );
  }

  /// Без системы экипировки доспехов считаем базовую скорость расы.
  /// Лесной эльф — единственная подраса SRD с 35 футами.
  static int _speed(Character character) {
    final String id = character.race.id;
    if (id == 'dwarf' || id == 'halfling' || id == 'gnome') return 25;
    if (id == 'elf' && character.subrace?.id == 'wood') return 35;
    return 30;
  }
}
