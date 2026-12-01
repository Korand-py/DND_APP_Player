/// Состояние, которое меняется во время игры и переживает перезапуск.
///
/// [Character] хранит только правила: уровень, класс, характеристики. Текущие
/// хиты, ячейки и ярость нельзя пихать туда же — правка имени или уровня
/// затрёт прогресс боя. Поэтому ресурсы — отдельная запись с ключом
/// `characterId`.
class CharacterResources {
  const CharacterResources({
    required this.characterId,
    this.currentHp,
    this.tempHp = 0,
    this.availableCells = const <int>{},
    this.cellCount = 0,
    this.rageUsed = 0,
    this.hitDiceSpent = 0,
    this.deathSuccesses = 0,
    this.deathFailures = 0,
    this.conditions = const <String>{},
    this.proficientSkills = const <String>{},
  });

  final int characterId;

  /// `null` означает «ещё не сохраняли» — лист показывает максимум.
  final int? currentHp;

  /// Временные хиты тратятся первыми и не восстанавливаются на отдыхе.
  final int tempHp;

  /// Индексы НЕпотраченных ячеек. В UI закрашенный сегмент = доступная ячейка.
  final Set<int> availableCells;

  /// Сколько ячеек было на момент сохранения. Без него нельзя отличить
  /// «все ячейки потрачены» от «уровень вырос и появились новые».
  final int cellCount;

  final int rageUsed;

  /// Сколько костей хитов потрачено между длинными отдыхами.
  final int hitDiceSpent;

  final int deathSuccesses;
  final int deathFailures;

  /// id состояний SRD: `poisoned`, `stunned`, `concentrating`…
  final Set<String> conditions;

  /// Владения навыками, выбранные игроком. Фиксированные списки классов
  /// вычисляются отдельно, здесь лежат только выбор и ручные пометки.
  final Set<String> proficientSkills;

  factory CharacterResources.fresh(int characterId, {int cellCount = 0}) {
    return CharacterResources(
      characterId: characterId,
      cellCount: cellCount,
      availableCells: <int>{for (int i = 0; i < cellCount; i++) i},
    );
  }

  int hpOr(int maxHp) => currentHp ?? maxHp;

  bool get isStable => deathSuccesses >= 3;

  bool get isDead => deathFailures >= 3;

  /// Повышение уровня добавляет только НОВЫЕ ячейки. Уже потраченные не
  /// воскресают: граница — сохранённый [cellCount], а не максимум в наборе.
  CharacterResources withCellCount(int count) {
    if (count == cellCount) return this;
    final Set<int> next = <int>{...availableCells}
      ..retainWhere((int index) => index < count);
    for (int i = cellCount; i < count; i++) {
      next.add(i);
    }
    return copyWith(cellCount: count, availableCells: next);
  }

  CharacterResources copyWith({
    int? currentHp,
    int? tempHp,
    Set<int>? availableCells,
    int? cellCount,
    int? rageUsed,
    int? hitDiceSpent,
    int? deathSuccesses,
    int? deathFailures,
    Set<String>? conditions,
    Set<String>? proficientSkills,
  }) {
    return CharacterResources(
      characterId: characterId,
      currentHp: currentHp ?? this.currentHp,
      tempHp: tempHp ?? this.tempHp,
      availableCells: availableCells ?? this.availableCells,
      cellCount: cellCount ?? this.cellCount,
      rageUsed: rageUsed ?? this.rageUsed,
      hitDiceSpent: hitDiceSpent ?? this.hitDiceSpent,
      deathSuccesses: deathSuccesses ?? this.deathSuccesses,
      deathFailures: deathFailures ?? this.deathFailures,
      conditions: conditions ?? this.conditions,
      proficientSkills: proficientSkills ?? this.proficientSkills,
    );
  }
}

/// Состояния SRD 5.1, которые имеет смысл отмечать на листе.
abstract final class Condition {
  static const String poisoned = 'poisoned';
  static const String stunned = 'stunned';
  static const String frightened = 'frightened';
  static const String prone = 'prone';
  static const String restrained = 'restrained';
  static const String incapacitated = 'incapacitated';
  static const String unconscious = 'unconscious';
  static const String invisible = 'invisible';
  static const String blinded = 'blinded';
  static const String deafened = 'deafened';
  static const String concentrating = 'concentrating';

  static const List<(String, String)> options = <(String, String)>[
    (poisoned, 'Отравлен'),
    (stunned, 'Ошеломлён'),
    (frightened, 'Напуган'),
    (prone, 'Лежит'),
    (restrained, 'Скован'),
    (incapacitated, 'Недееспособен'),
    (unconscious, 'Бессознателен'),
    (invisible, 'Невидим'),
    (blinded, 'Ослеплён'),
    (deafened, 'Оглох'),
    (concentrating, 'Концентрация'),
  ];
}

/// Что состояние меняет в бросках — короткая подсказка в UI.
abstract final class ConditionRules {
  static String hint(String id) => switch (id) {
    Condition.poisoned => 'Помеха на проверки и атаки',
    Condition.stunned => 'Не может действовать; атаки по нему с преимуществом',
    Condition.frightened => 'Помеха на проверки и атаки',
    Condition.prone => 'Помеха на атаки ближнего боя',
    Condition.restrained => 'Помеха на атаки; скорость 0',
    Condition.incapacitated => 'Не может действовать',
    Condition.unconscious => 'Не может действовать',
    Condition.invisible => 'Преимущество на атаки',
    Condition.blinded => 'Помеха на атаки',
    Condition.deafened => 'Не слышит',
    Condition.concentrating => 'Проверка Тел при получении урона',
    _ => '',
  };
}
