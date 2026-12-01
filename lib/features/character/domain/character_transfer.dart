import 'dart:convert';

import 'ability.dart';
import 'ability_scores.dart';
import 'character.dart';
import 'dnd_class.dart';
import 'race.dart';

/// Обмен персонажами текстом JSON без облака и файловых диалогов.
///
/// В формат попадают только встроенные SRD-классы и расы: пользовательский
/// контент живёт в другой таблице и в этом формате не переносится.
abstract final class CharacterTransfer {
  static const int version = 1;

  static String encode(List<Character> characters) =>
      jsonEncode(<String, Object>{
        'format': 'dice_roller.characters',
        'version': version,
        'characters': <Object>[
          for (final Character character in characters)
            _encodeCharacter(character),
        ],
      });

  static List<Character> decode(String text) {
    final Object? root = jsonDecode(text);
    if (root is! Map<String, dynamic>) {
      throw const FormatException('Ожидался JSON-объект');
    }
    if (root['format'] != 'dice_roller.characters') {
      throw const FormatException('Это не экспорт Dice Roller');
    }
    if (root['version'] != version) {
      throw const FormatException('Неизвестная версия формата');
    }
    final Object? items = root['characters'];
    if (items is! List<Object?>) {
      throw const FormatException('Список персонажей повреждён');
    }

    return <Character>[
      for (final Object? item in items) _decodeCharacter(item),
    ];
  }

  static Map<String, Object> _encodeCharacter(Character character) {
    return <String, Object>{
      'name': character.name,
      'backstory': character.backstory,
      'classId': character.dndClass.id,
      'subclassId': character.subclass?.id ?? '',
      'raceId': character.race.id,
      'subraceId': character.subrace?.id ?? '',
      'level': character.level,
      'scores': <String, int>{
        for (final Ability ability in Ability.values)
          ability.name: character.scores[ability],
      },
      'createdAt': character.createdAt.toIso8601String(),
      'coins': <String, Object>{
        'copper': character.copper,
        'silver': character.silver,
        'electrum': character.electrum,
        'gold': character.gold,
        'platinum': character.platinum,
      },
    };
  }

  static Character _decodeCharacter(Object? item) {
    if (item is! Map<String, dynamic>) {
      throw const FormatException('Повреждённая запись персонажа');
    }

    final String name = _text(item, 'name');
    final int level = _int(item, 'level');
    if (level < 1 || level > 20) {
      throw const FormatException('Уровень вне диапазона 1–20');
    }

    final String classId = _text(item, 'classId');
    DndClass? dndClass;
    for (final DndClass value in DndClasses.all) {
      if (value.id == classId) dndClass = value;
    }
    if (dndClass == null) {
      throw FormatException('Неизвестный класс $classId');
    }

    final String raceId = _text(item, 'raceId');
    Race? race;
    for (final Race value in Races.all) {
      if (value.id == raceId) race = value;
    }
    if (race == null) throw FormatException('Неизвестная раса $raceId');

    final String subclassId = _text(item, 'subclassId');
    final Subclass? subclass = subclassId.isEmpty
        ? null
        : dndClass.subclassById(subclassId);
    if (subclassId.isNotEmpty && subclass == null) {
      throw FormatException('Неизвестный подкласс $subclassId');
    }

    final String subraceId = _text(item, 'subraceId');
    Subrace? subrace;
    for (final Subrace value in race.subraces) {
      if (value.id == subraceId) subrace = value;
    }
    if (subraceId.isNotEmpty && subrace == null) {
      throw FormatException('Неизвестная подраса $subraceId');
    }

    final Object? scores = item['scores'];
    if (scores is! Map<String, dynamic>) {
      throw const FormatException('Не указаны характеристики');
    }
    final Map<Ability, int> values = <Ability, int>{};
    for (final Ability ability in Ability.values) {
      final Object? value = scores[ability.name];
      if (value is! int || value < 1 || value > 30) {
        throw FormatException('Плохая характеристика ${ability.label}');
      }
      values[ability] = value;
    }

    final Object? coins = item['coins'];
    if (coins is! Map<String, dynamic>) {
      throw const FormatException('Не указан кошелёк');
    }

    int coin(String key) {
      final Object? value = coins[key];
      if (value is! int || value < 0) {
        throw FormatException('Плохое значение монет: $key');
      }
      return value;
    }

    final Object? createdAt = item['createdAt'];
    final DateTime date = createdAt is String
        ? DateTime.tryParse(createdAt) ?? DateTime.now()
        : DateTime.now();

    return Character(
      name: name,
      backstory: _text(item, 'backstory'),
      dndClass: dndClass,
      subclass: subclass,
      race: race,
      subrace: subrace,
      level: level,
      scores: AbilityScores(
        strength: values[Ability.strength]!,
        dexterity: values[Ability.dexterity]!,
        constitution: values[Ability.constitution]!,
        intelligence: values[Ability.intelligence]!,
        wisdom: values[Ability.wisdom]!,
        charisma: values[Ability.charisma]!,
      ),
      createdAt: date,
      copper: coin('copper'),
      silver: coin('silver'),
      electrum: coin('electrum'),
      gold: coin('gold'),
      platinum: coin('platinum'),
    );
  }

  static String _text(Map<String, dynamic> json, String key) {
    final Object? value = json[key];
    if (value is! String) {
      throw FormatException('Поле $key должно быть текстом');
    }
    return value;
  }

  static int _int(Map<String, dynamic> json, String key) {
    final Object? value = json[key];
    if (value is! int) {
      throw FormatException('Поле $key должно быть числом');
    }
    return value;
  }
}
