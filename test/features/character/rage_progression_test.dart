import 'package:dice_roller/features/character/domain/character.dart';
import 'package:dice_roller/features/character/domain/dnd_class.dart';
import 'package:dice_roller/features/character/domain/rage_progression.dart';
import 'package:dice_roller/features/character/domain/race.dart';
import 'package:dice_roller/features/character/domain/ability_scores.dart';
import 'package:flutter_test/flutter_test.dart';

Character _barb(int level) => Character(
  name: 'B',
  dndClass: DndClass.barbarian,
  race: Races.human,
  level: level,
  scores: const AbilityScores(
    strength: 16,
    dexterity: 14,
    constitution: 14,
    intelligence: 8,
    wisdom: 10,
    charisma: 10,
  ),
  createdAt: DateTime(2026, 1, 1),
);

void main() {
  test('rage progression SRD 5.1', () {
    expect(RageProgression.usesAtLevel(1), 2);
    expect(RageProgression.usesAtLevel(3), 3);
    expect(RageProgression.usesAtLevel(6), 4);
    expect(RageProgression.usesAtLevel(12), 5);
    expect(RageProgression.usesAtLevel(17), 6);
    expect(RageProgression.usesAtLevel(20), 0);
    expect(RageProgression.isUnlimited(20), isTrue);
    expect(RageProgression.damageBonusAtLevel(1), 2);
    expect(RageProgression.damageBonusAtLevel(9), 3);
    expect(RageProgression.damageBonusAtLevel(16), 4);
  });

  test('barbarian exposes rage resource', () {
    final c1 = _barb(1);
    expect(c1.hasRage, isTrue);
    expect(c1.rageMax, 2);
    expect(c1.rageUnlimited, isFalse);
    expect(c1.rageDamageBonus, 2);
    final c20 = _barb(20);
    expect(c20.rageUnlimited, isTrue);
    expect(c20.rageMax, 0);
  });

  test('non-barbarian has no rage', () {
    final c = Character(
      name: 'F',
      dndClass: DndClass.fighter,
      race: Races.human,
      level: 1,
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
    expect(c.hasRage, isFalse);
    expect(c.rageMax, 0);
  });
}
