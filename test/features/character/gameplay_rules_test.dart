import 'package:dice_roller/features/character/domain/ability_scores.dart';
import 'package:dice_roller/features/character/domain/character.dart';
import 'package:dice_roller/features/character/domain/character_resources.dart';
import 'package:dice_roller/features/character/domain/class_features.dart';
import 'package:dice_roller/features/character/domain/combat_stats.dart';
import 'package:dice_roller/features/character/domain/dnd_class.dart';
import 'package:dice_roller/features/character/domain/race.dart';
import 'package:dice_roller/features/character/domain/rest_rules.dart';
import 'package:dice_roller/features/character/domain/skill.dart';
import 'package:flutter_test/flutter_test.dart';

Character _hero(DndClass dndClass) {
  return Character(
    id: 1,
    name: 'Тест',
    dndClass: dndClass,
    race: Races.human,
    level: 3,
    scores: const AbilityScores(
      strength: 14,
      dexterity: 14,
      constitution: 14,
      intelligence: 14,
      wisdom: 14,
      charisma: 14,
    ),
    createdAt: DateTime(2026, 1, 1),
  );
}

void main() {
  group('ClassFeatures', () {
    test('каждый класс SRD даёт умения', () {
      for (final DndClass dndClass in DndClasses.all) {
        expect(
          ClassFeatures.forClass(dndClass, level: 20),
          isNotEmpty,
          reason: 'у ${dndClass.id} нет умений',
        );
      }
    });

    test('старые стабильные id подклассов сохраняются', () {
      expect(
        ClassFeatures.forClass(
          DndClasses.bard,
          subclassId: 'light',
          level: 20,
        ).map((ClassFeature f) => f.id),
        contains('lore_cutting_words'),
      );
      expect(
        ClassFeatures.forClass(
          DndClasses.bard,
          subclassId: 'College_Valor',
          level: 20,
        ).map((ClassFeature f) => f.id),
        contains('valor_extra_attack'),
      );
      expect(
        ClassFeatures.forClass(
          DndClasses.cleric,
          subclassId: 'life',
          level: 20,
        ).map((ClassFeature f) => f.id),
        contains('life_channel_life'),
      );
      expect(
        ClassFeatures.forClass(
          DndClasses.warlock,
          subclassId: 'fiend',
          level: 20,
        ).map((ClassFeature f) => f.id),
        contains('fiend_dark_ones_blessing'),
      );
      expect(
        ClassFeatures.forClass(
          DndClasses.wizard,
          subclassId: 'evocation',
          level: 20,
        ).map((ClassFeature f) => f.id),
        contains('evocation_sculpt_spells'),
      );
    });

    test('умения чужого подкласса не попадают в лист', () {
      final List<ClassFeature> features = ClassFeatures.forClass(
        DndClasses.bard,
        subclassId: 'College_Valor',
        level: 20,
      );
      expect(
        features.where((ClassFeature f) => f.subclassId == 'light'),
        isEmpty,
      );
    });
  });

  group('CharacterResources', () {
    test(
      'повышение уровня добавляет новые ячейки, но не воскрешает потраченные',
      () {
        final CharacterResources spent = CharacterResources.fresh(
          1,
          cellCount: 2,
        ).copyWith(availableCells: const <int>{});
        final CharacterResources next = spent.withCellCount(6);
        expect(next.availableCells, <int>{2, 3, 4, 5});
        expect(next.cellCount, 6);
      },
    );

    test('спасброски при смерти ограничены тремя отметками', () {
      final CharacterResources resources = CharacterResources.fresh(1)
          .copyWith(deathSuccesses: 3, deathFailures: 3);
      expect(resources.isStable, isTrue);
      expect(resources.isDead, isTrue);
    });
  });

  group('RestRules', () {
    test('длинный отдых восстанавливает хиты, ячейки и половину костей', () {
      final Character hero = _hero(DndClasses.wizard);
      final CharacterResources tired = CharacterResources.fresh(1, cellCount: 6)
          .copyWith(
            currentHp: 1,
            rageUsed: 2,
            hitDiceSpent: 3,
            conditions: const <String>{Condition.poisoned},
          );
      final CharacterResources rested = RestRules.longRest(hero, tired);
      expect(rested.currentHp, hero.maxHitPoints);
      expect(rested.availableCells, <int>{0, 1, 2, 3, 4, 5});
      expect(rested.rageUsed, 0);
      expect(rested.hitDiceSpent, 1);
      expect(rested.conditions, isEmpty);
    });

    test('короткий отдых возвращает ячейки только колдуну', () {
      final Character warlock = _hero(DndClasses.warlock);
      final CharacterResources spent = CharacterResources.fresh(
        1,
        cellCount: 2,
      ).copyWith(availableCells: const <int>{});

      expect(RestRules.shortRest(warlock, spent).availableCells, <int>{0, 1});
      expect(
        RestRules.shortRest(_hero(DndClasses.wizard), spent).availableCells,
        isEmpty,
      );
    });
  });

  group('CombatStats', () {
    test('КД варвара и монаха учитывает обе характеристики', () {
      expect(CombatStats.of(_hero(DndClasses.barbarian)).armorClass, 14);
      expect(CombatStats.of(_hero(DndClasses.monk)).armorClass, 14);
      expect(CombatStats.of(_hero(DndClasses.wizard)).armorClass, 12);
    });

    test('пассивная внимательность учитывает владение навыком', () {
      final Character hero = _hero(DndClasses.wizard);
      expect(CombatStats.of(hero).passivePerception, 12);
      expect(
        CombatStats.of(
          hero,
          proficientSkills: const <String>{Skill.perceptionId},
        ).passivePerception,
        14,
      );
    });
  });

  group('Skills', () {
    test('выбранное владение добавляет бонус мастерства', () {
      final Character hero = _hero(DndClasses.bard);
      expect(
        Skills.modifier(
          hero,
          Skills.arcana,
          proficientSkills: const <String>{},
        ),
        2,
      );
      expect(
        Skills.modifier(
          hero,
          Skills.arcana,
          proficientSkills: const <String>{'arcana'},
        ),
        4,
      );
    });

    test('базовые владения класса не требуют ручной отметки', () {
      final Character fighter = _hero(DndClasses.fighter);
      expect(Skills.baseProficiencies(fighter.dndClass), contains('athletics'));
      expect(Skills.choices('fighter'), 0);
      expect(Skills.choices('bard'), 3);
    });
  });
}
