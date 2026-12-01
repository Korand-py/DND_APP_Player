import 'ability.dart';
import 'character.dart';
import 'dnd_class.dart';

/// Навык SRD: id, подпись и характеристика.
class Skill {
  const Skill(this.id, this.label, this.ability);

  final String id;
  final String label;
  final Ability ability;

  static const String perceptionId = 'perception';
}

/// 18 навыков открытых правил и владения классов из SRD.
///
/// У классов с «выбери N» базовый список пустой: выбор игрока лежит в
/// `CharacterResources.proficientSkills`. У остальных список фиксированный.
abstract final class Skills {
  static const Skill acrobatics = Skill(
    'acrobatics',
    'Акробатика',
    Ability.dexterity,
  );
  static const Skill arcana = Skill('arcana', 'Магия', Ability.intelligence);
  static const Skill athletics = Skill(
    'athletics',
    'Атлетика',
    Ability.strength,
  );
  static const Skill animalHandling = Skill(
    'animalHandling',
    'Обращение с животными',
    Ability.wisdom,
  );
  static const Skill deception = Skill('deception', 'Обман', Ability.charisma);
  static const Skill history = Skill(
    'history',
    'История',
    Ability.intelligence,
  );
  static const Skill insight = Skill(
    'insight',
    'Проницательность',
    Ability.wisdom,
  );
  static const Skill intimidation = Skill(
    'intimidation',
    'Запугивание',
    Ability.charisma,
  );
  static const Skill investigation = Skill(
    'investigation',
    'Расследование',
    Ability.intelligence,
  );
  static const Skill medicine = Skill('medicine', 'Медицина', Ability.wisdom);
  static const Skill nature = Skill('nature', 'Природа', Ability.intelligence);
  static const Skill perception = Skill(
    Skill.perceptionId,
    'Внимательность',
    Ability.wisdom,
  );
  static const Skill performance = Skill(
    'performance',
    'Выступление',
    Ability.charisma,
  );
  static const Skill persuasion = Skill(
    'persuasion',
    'Убеждение',
    Ability.charisma,
  );
  static const Skill religion = Skill(
    'religion',
    'Религия',
    Ability.intelligence,
  );
  static const Skill sleightOfHand = Skill(
    'sleightOfHand',
    'Ловкость рук',
    Ability.dexterity,
  );
  static const Skill stealth = Skill(
    'stealth',
    'Скрытность',
    Ability.dexterity,
  );
  static const Skill survival = Skill('survival', 'Выживание', Ability.wisdom);

  static const List<Skill> all = <Skill>[
    acrobatics,
    arcana,
    athletics,
    animalHandling,
    deception,
    history,
    insight,
    intimidation,
    investigation,
    medicine,
    nature,
    perception,
    performance,
    persuasion,
    religion,
    sleightOfHand,
    stealth,
    survival,
  ];

  static Skill? byId(String id) {
    for (final Skill skill in all) {
      if (skill.id == id) return skill;
    }
    return null;
  }

  /// Сколько навыков игрок выбирает сам. Остальные классы получают список
  /// [baseProficiencies] целиком.
  static int choices(String classId) => switch (classId) {
    'bard' => 3,
    'rogue' => 4,
    'sorcerer' || 'warlock' || 'wizard' => 2,
    _ => 0,
  };

  /// Фиксированные владения classes. Для «выбери N» возвращает пустое множество.
  static Set<String> baseProficiencies(DndClass dndClass) {
    final List<String>? ids = switch (dndClass.id) {
      'barbarian' => <String>[
        athletics.id,
        intimidation.id,
        nature.id,
        perception.id,
        survival.id,
      ],
      'cleric' => <String>[
        history.id,
        insight.id,
        medicine.id,
        persuasion.id,
        religion.id,
      ],
      'druid' => <String>[
        arcana.id,
        history.id,
        medicine.id,
        nature.id,
        perception.id,
        religion.id,
        survival.id,
      ],
      'fighter' => <String>[
        acrobatics.id,
        athletics.id,
        intimidation.id,
        perception.id,
        stealth.id,
      ],
      'monk' => <String>[
        acrobatics.id,
        athletics.id,
        history.id,
        insight.id,
        religion.id,
        stealth.id,
      ],
      'paladin' => <String>[
        athletics.id,
        insight.id,
        intimidation.id,
        medicine.id,
        perception.id,
        persuasion.id,
        religion.id,
      ],
      'ranger' => <String>[
        athletics.id,
        animalHandling.id,
        insight.id,
        nature.id,
        perception.id,
        stealth.id,
        survival.id,
      ],
      _ => null,
    };
    return ids == null ? const <String>{} : ids.toSet();
  }

  /// Модификатор проверки навыка: характеристика + владение.
  static int modifier(
    Character character,
    Skill skill, {
    required Set<String> proficientSkills,
  }) {
    final int base = character.modifier(skill.ability);
    final bool proficient =
        proficientSkills.contains(skill.id) ||
        baseProficiencies(character.dndClass).contains(skill.id);
    return proficient ? base + character.proficiencyBonus : base;
  }
}
