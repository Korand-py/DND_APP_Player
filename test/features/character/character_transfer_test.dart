import 'package:dice_roller/features/character/domain/ability_scores.dart';
import 'package:dice_roller/features/character/domain/character.dart';
import 'package:dice_roller/features/character/domain/character_transfer.dart';
import 'package:dice_roller/features/character/domain/dnd_class.dart';
import 'package:dice_roller/features/character/domain/race.dart';
import 'package:flutter_test/flutter_test.dart';

Character _hero() => Character(
  id: 3,
  name: 'Эйра',
  backstory: 'Из Гримхольма',
  dndClass: DndClass.wizard,
  subclass: DndClass.wizard.subclassById('evocation'),
  race: Races.halfElf,
  level: 4,
  scores: const AbilityScores(
    strength: 10,
    dexterity: 14,
    constitution: 13,
    intelligence: 17,
    wisdom: 12,
    charisma: 14,
  ),
  createdAt: DateTime(2026, 11, 29),
  gold: 25,
  platinum: 2,
);

void main() {
  test('экспорт и импорт сохраняют персонажа целиком', () {
    final Character hero = _hero();
    final String json = CharacterTransfer.encode(<Character>[hero]);
    final List<Character> loaded = CharacterTransfer.decode(json);

    expect(loaded, hasLength(1));
    final Character copy = loaded.single;
    expect(copy.name, hero.name);
    expect(copy.backstory, hero.backstory);
    expect(copy.dndClass.id, 'wizard');
    expect(copy.subclass?.id, 'evocation');
    expect(copy.race.id, 'half-elf');
    expect(copy.level, 4);
    expect(copy.scores, hero.scores);
    expect(copy.createdAt, DateTime(2026, 11, 29));
    expect(copy.gold, 25);
    expect(copy.platinum, 2);
    expect(copy.id, isNull);
  });

  test('чужой JSON и битой уровень отклоняются', () {
    expect(
      () => CharacterTransfer.decode('{"format":"other"}'),
      throwsFormatException,
    );

    final String broken = CharacterTransfer.encode(<Character>[_hero()])
        .replaceFirst('"level":4', '"level":99');
    expect(() => CharacterTransfer.decode(broken), throwsFormatException);
  });
}
