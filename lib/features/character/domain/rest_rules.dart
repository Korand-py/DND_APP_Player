import 'dart:math';

import 'ability.dart';
import 'character.dart';
import 'character_resources.dart';
import 'mana_progression.dart';

/// Правила отдыха. Чистые функции: состояние не меняют, возвращают новое.
///
/// Источник — открытые правила SRD. Важно не «улучшать» их: короткий отдых
/// НЕ лечит и НЕ возвращает обычные ячейки, ярость варвара возвращается только
/// после длинного отдыха, а колдун получает свои ячейки на коротком.
abstract final class RestRules {
  static int _cellCount(Character character) =>
      character.spellSlots.fold<int>(0, (int sum, slot) => sum + slot.count);

  /// Восстановление хитов за одну потраченную кость: среднее кости + Тел.
  static int hitDieAverage(Character character) =>
      character.dndClass.hitDie ~/ 2 +
      1 +
      character.modifier(Ability.constitution);

  /// Потратить одну кость хитов. Возвращает те же ресурсы, если костей нет
  /// или хиты уже полные — бессмысленно тратить кость впустую.
  static CharacterResources spendHitDie(
    Character character,
    CharacterResources resources,
  ) {
    final int maxHp = character.maxHitPoints;
    final int hp = resources.hpOr(maxHp);
    if (hp >= maxHp || resources.hitDiceSpent >= character.level) {
      return resources;
    }
    final int healed = min(hitDieAverage(character), maxHp - hp);
    return resources.copyWith(
      currentHp: hp + healed,
      hitDiceSpent: resources.hitDiceSpent + 1,
    );
  }

  /// Короткий отдых: ячейки pact magic возвращаются, обычные — нет.
  static CharacterResources shortRest(
    Character character,
    CharacterResources resources,
  ) {
    if (character.dndClass.manaKind != ManaKind.pact) return resources;
    return resources.copyWith(
      cellCount: _cellCount(character),
      availableCells: <int>{for (int i = 0; i < _cellCount(character); i++) i},
    );
  }

  /// Длинный отдых: полные хиты, все ячейки, сброс сохранений и состояний.
  /// Костей хитов возвращается половина максимума, округлённая вверх.
  static CharacterResources longRest(
    Character character,
    CharacterResources resources,
  ) {
    final int restored = (character.level + 1) ~/ 2;
    return resources.copyWith(
      currentHp: character.maxHitPoints,
      tempHp: 0,
      cellCount: _cellCount(character),
      availableCells: <int>{for (int i = 0; i < _cellCount(character); i++) i},
      rageUsed: 0,
      hitDiceSpent: max(0, resources.hitDiceSpent - restored),
      deathSuccesses: 0,
      deathFailures: 0,
      conditions: const <String>{},
    );
  }
}
