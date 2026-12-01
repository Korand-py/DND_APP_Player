import 'package:dice_roller/features/character/domain/ability.dart';
import 'package:dice_roller/features/character/domain/ability_scores.dart';
import 'package:dice_roller/features/character/domain/character.dart';
import 'package:dice_roller/features/character/domain/dnd_class.dart';
import 'package:dice_roller/features/character/domain/mana_progression.dart';
import 'package:dice_roller/features/character/domain/race.dart';
import 'package:flutter_test/flutter_test.dart';

Character _hero(DndClass dndClass, int level) {
  return Character(
    name: 'Тест',
    dndClass: dndClass,
    race: Races.human,
    level: level,
    scores: const AbilityScores(
      strength: 10,
      dexterity: 10,
      constitution: 10,
      intelligence: 10,
      wisdom: 10,
      charisma: 10,
    ),
    createdAt: DateTime(2026, 1, 1),
  );
}

void main() {
  group('SRD 5.2.1: полные кастеры', () {
    test('волшебник начинает с двух ячеек = 20 маны', () {
      final Character hero = _hero(DndClass.wizard, 1);

      expect(hero.spellSlots, <SpellSlotGroup>[
        SpellSlotGroup(level: 1, count: 2),
      ]);
      expect(hero.manaMax, 20);
    });

    test('на 3 уровне открывается второй круг', () {
      final Character hero = _hero(DndClass.wizard, 3);

      expect(hero.spellSlots, <SpellSlotGroup>[
        SpellSlotGroup(level: 1, count: 4),
        SpellSlotGroup(level: 2, count: 2),
      ]);
      expect(hero.manaMax, 60);
    });

    test('на 20 уровне 22 ячейки', () {
      expect(_hero(DndClass.wizard, 20).manaMax, 220);
    });
  });

  test('полукастер на 1 уровне тоже имеет 20 маны', () {
    expect(_hero(DndClass.paladin, 1).manaMax, 20);
    expect(_hero(DndClass.paladin, 5).manaMax, 60);
  });

  test('колдун начинает с одной ячейки pact magic', () {
    final Character hero = _hero(DndClass.warlock, 1);
    final Character third = _hero(DndClass.warlock, 3);
    final Character eleventh = _hero(DndClass.warlock, 11);

    expect(hero.spellSlots, <SpellSlotGroup>[
      SpellSlotGroup(level: 1, count: 1),
    ]);
    expect(hero.manaMax, 10);
    expect(third.spellSlots.single.level, 2);
    expect(eleventh.spellSlots.single, SpellSlotGroup(level: 5, count: 3));
  });

  test('некастер по SRD не имеет ячеек заклинаний', () {
    for (final int level in <int>[1, 20]) {
      for (final DndClass hero in <DndClass>[
        DndClass.fighter,
        DndClass.barbarian,
        DndClass.monk,
        DndClass.rogue,
      ]) {
        expect(_hero(hero, level).spellSlots, isEmpty);
        expect(_hero(hero, level).manaMax, 0);
      }
    }
  });

  test('свой магический класс идёт по таблице полных кастеров', () {
    final DndClass custom = DndClass(
      id: 'custom_class_1',
      label: 'Чародейский класс',
      hitDie: 6,
      savingThrows: (Ability.intelligence, Ability.wisdom),
      manaKind: ManaKind.fullCaster,
    );

    expect(_hero(custom, 1).manaMax, 20);
    expect(_hero(custom, 3).spellSlots, <SpellSlotGroup>[
      const SpellSlotGroup(level: 1, count: 4),
      const SpellSlotGroup(level: 2, count: 2),
    ]);
  });

  test('свой не магический класс не имеет ячеек', () {
    final DndClass custom = DndClass(
      id: 'custom_class_2',
      label: 'Воинский класс',
      hitDie: 10,
      savingThrows: (Ability.strength, Ability.constitution),
    );

    expect(_hero(custom, 1).spellSlots, isEmpty);
    expect(_hero(custom, 20).manaMax, 0);
  });

  test('уровень вне диапазона ограничивается', () {
    expect(_hero(DndClass.wizard, 0).manaMax, 20);
    expect(_hero(DndClass.wizard, 99).manaMax, 220);
  });
}
