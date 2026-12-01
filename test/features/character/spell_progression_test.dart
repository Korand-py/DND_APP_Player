import 'package:dice_roller/features/character/data/srd_spell_catalog.dart';
import 'package:dice_roller/features/character/data/srd_spells.dart';
import 'package:dice_roller/features/character/domain/dnd_class.dart';
import 'package:dice_roller/features/character/domain/mana_progression.dart';
import 'package:dice_roller/features/character/domain/spell.dart';
import 'package:dice_roller/features/character/domain/spell_catalog.dart';
import 'package:dice_roller/features/character/domain/spell_progression.dart';
import 'package:dice_roller/features/character/domain/subclass_spells.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final SpellCatalog catalog = SrdSpellCatalog();

  Spell spell(String id) => catalog.byId(id)!;

  List<SpellSlotGroup> slots(DndClass dndClass, int level) =>
      ManaProgression.slotsFor(dndClass.manaKind, level);

  group('Каталог SRD 5.2.1', () {
    test('ровно 339 заклинаний, id уникальны', () {
      expect(srdSpells, hasLength(339));
      expect(srdSpells.map((Spell s) => s.id).toSet(), hasLength(339));
      expect(srdSpells.where((Spell s) => s.isCantrip), hasLength(27));
    });

    test('переименованные SRD-заклинания на месте, «Плети» нет', () {
      for (final String id in <String>[
        'acid-arrow',
        'arcane-hand',
        'arcane-sword',
        'tiny-hut',
      ]) {
        expect(catalog.byId(id), isNotNull, reason: id);
      }
      expect(catalog.byId('thorn-whip'), isNull);
      expect(
        srdSpells.any((Spell s) => s.englishName == 'Thorn Whip'),
        isFalse,
      );
    });

    test('в сгенерированных данных нет шаблонов генератора', () {
      expect(
        srdSpells.any((Spell s) => s.description.contains(r'$level')),
        isFalse,
      );
      expect(srdSpells.any((Spell s) => s.id.contains(r'${')), isFalse);
      expect(
        srdSpells.any((Spell s) => s.components.contains('C')),
        isFalse,
        reason: 'латинская C должна быть заменена на кириллическую С',
      );
    });
  });

  group('Лимиты выбора по таблицам dnd.su 5e24', () {
    test('заговоры: бард 10 уровень — 3, 11 — 4', () {
      expect(SpellProgression.limits(DndClasses.bard, 10).$1, 3);
      expect(SpellProgression.limits(DndClasses.bard, 11).$1, 4);
    });

    test('чародей на 1 уровне готовит 2 заклинания, не 4', () {
      expect(SpellProgression.limits(DndClasses.sorcerer, 1).$2, 2);
      expect(SpellProgression.limits(DndClasses.sorcerer, 3).$2, 6);
    });

    test('волшебник на 20 уровне готовит 25 заклинаний', () {
      expect(SpellProgression.limits(DndClasses.wizard, 20).$2, 25);
    });

    test('колдун идёт по своей таблице', () {
      expect(SpellProgression.limits(DndClasses.warlock, 1).$2, 2);
      expect(SpellProgression.limits(DndClasses.warlock, 20).$2, 15);
    });

    test('некастер не выбирает ни заговоров, ни заклинаний', () {
      expect(SpellProgression.limits(DndClasses.fighter, 20), (0, 0));
    });
  });

  group('Доступность по class.subclass.level', () {
    test('заклинание класса доступно сразу', () {
      expect(
        SpellProgression.availableFor(
          spell('bless'),
          DndClasses.cleric,
          null,
          1,
          slots(DndClasses.cleric, 1),
        ),
        isTrue,
      );
    });

    test('подклассовое заклинание недоступно без подкласса и до 3 уровня', () {
      final Subclass fiend = DndClasses.warlock.subclassById('fiend')!;
      expect(
        SpellProgression.availableFor(
          spell('fire-shield'),
          DndClasses.warlock,
          fiend,
          7,
          slots(DndClasses.warlock, 7),
        ),
        isTrue,
      );
      expect(
        SpellProgression.availableFor(
          spell('fire-shield'),
          DndClasses.warlock,
          null,
          7,
          slots(DndClasses.warlock, 7),
        ),
        isFalse,
      );
      expect(
        SpellProgression.availableFor(
          spell('fire-shield'),
          DndClasses.warlock,
          fiend,
          3,
          slots(DndClasses.warlock, 3),
        ),
        isFalse,
        reason: 'уровень 3 даёт только 2 круг, а «Огненный щит» — 4',
      );
    });

    test('заклинание выше круга ячейки недоступно', () {
      expect(
        SpellProgression.availableFor(
          spell('fireball'),
          DndClasses.wizard,
          null,
          3,
          slots(DndClasses.wizard, 3),
        ),
        isFalse,
      );
      expect(
        SpellProgression.availableFor(
          spell('fireball'),
          DndClasses.wizard,
          null,
          5,
          slots(DndClasses.wizard, 5),
        ),
        isTrue,
      );
    });

    test('постоянно подготовленные подклассом не считаются в лимите', () {
      final Subclass life = DndClasses.cleric.subclassById('life')!;
      expect(
        SpellProgression.alwaysPrepared(DndClasses.cleric, life, 3),
        hasLength(4),
      );
      final List<SubclassSpell> prepared = SpellProgression.alwaysPrepared(
        DndClasses.cleric,
        life,
        9,
      );
      expect(prepared, hasLength(10));
      for (final SubclassSpell entry in prepared) {
        expect(catalog.byId(entry.spellId), isNotNull);
      }
      expect(
        SpellProgression.alwaysPrepared(DndClasses.cleric, null, 9),
        isEmpty,
      );
    });

    test('available возвращает каталог без дублей', () {
      final List<Spell> list = SpellProgression.available(
        catalog,
        DndClasses.warlock,
        DndClasses.warlock.subclassById('fiend'),
        5,
        slots(DndClasses.warlock, 5),
      );
      expect(list.map((Spell s) => s.id).toSet(), hasLength(list.length));
    });
  });
}
