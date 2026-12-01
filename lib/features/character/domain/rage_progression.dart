/// Прогрессия ярости варвара по SRD 5.1 (OGL).
///
/// Таблица «Варвар»: количество яростей и бонус урона по уровням.
/// На 20 уровне ярость не ограничена — [unlimited] == true.
abstract final class RageProgression {
  static const int minLevel = 1;
  static const int maxLevel = 20;

  static const List<int> _uses = <int>[
    2,
    2,
    3,
    3,
    3,
    4,
    4,
    4,
    4,
    4,
    4,
    5,
    5,
    5,
    6,
    6,
    6,
    6,
    6,
    0,
  ];

  static const List<int> _damageBonus = <int>[
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    2,
    3,
    3,
    3,
    3,
    3,
    3,
    3,
    4,
    4,
    4,
    4,
    4,
  ];

  static int usesAtLevel(int level) =>
      _uses[level.clamp(minLevel, maxLevel) - 1];

  static bool isUnlimited(int level) => usesAtLevel(level) == 0;

  static int damageBonusAtLevel(int level) =>
      _damageBonus[level.clamp(minLevel, maxLevel) - 1];
}
