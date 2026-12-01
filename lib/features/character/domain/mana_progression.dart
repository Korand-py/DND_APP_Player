/// Какая таблица ячеек заклинаний применяется к классу.
///
/// [fullCaster], [halfCaster] и [pact] — таблицы SRD 5.2.1. [none] означает,
/// что класс ячеек не имеет: в SRD у некастеров их нет.
enum ManaKind { fullCaster, halfCaster, pact, none }

/// Прогрессия ячеек заклинаний по классам.
///
/// Источник: System Reference Document v5.2.1 (D&D 5.5e), CC BY 4.0.
/// Таблицы сверены с dnd.su (раздел 5e24). Одна ячейка = [manaPerCell]
/// маны в нашем UI. У [ManaKind.none] ячеек нет — домашних правил нет.
abstract final class ManaProgression {
  static const int manaPerCell = 10;
  static const int minLevel = 1;
  static const int maxLevel = 20;

  /// Полные кастеры: бард, жрец, друид, чародей, волшебник.
  /// Индекс — уровень персонажа (0 = 1-й), значение — число ячеек этого круга.
  static const List<List<int>> _fullCaster = <List<int>>[
    <int>[2, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4],
    <int>[0, 0, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3],
    <int>[0, 0, 0, 0, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3],
    <int>[0, 0, 0, 0, 0, 0, 1, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3],
    <int>[0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3],
    <int>[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2],
    <int>[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 2],
    <int>[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1],
    <int>[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1],
  ];

  /// Полукастеры: паладин и следопыт. В 5.5e уже на 1 уровне имеют 2 ячейки.
  static const List<List<int>> _halfCaster = <List<int>>[
    <int>[2, 2, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4],
    <int>[0, 0, 0, 0, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3],
    <int>[0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3],
    <int>[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 3, 3],
    <int>[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 2, 2],
    <int>[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    <int>[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    <int>[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    <int>[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  ];

  /// Колдун: число ячеек pact magic по уровням.
  static const List<int> _warlockSlots = <int>[
    1,
    2,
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
    4,
    4,
    4,
    4,
  ];

  /// Круг этих ячеек растёт отдельно: 1-й на 1–2 уровне, 5-й с 11-го.
  static const List<int> _warlockSlotLevels = <int>[
    1,
    1,
    2,
    2,
    3,
    3,
    4,
    4,
    5,
    5,
    5,
    5,
    5,
    5,
    5,
    5,
    5,
    5,
    5,
    5,
  ];

  static List<SpellSlotGroup> slotsFor(ManaKind kind, int level) {
    final int index = level.clamp(minLevel, maxLevel) - 1;

    final List<List<int>>? table = switch (kind) {
      ManaKind.fullCaster => _fullCaster,
      ManaKind.halfCaster => _halfCaster,
      ManaKind.pact || ManaKind.none => null,
    };

    if (table != null) {
      return <SpellSlotGroup>[
        for (int circle = 0; circle < table.length; circle++)
          if (table[circle][index] > 0)
            SpellSlotGroup(level: circle + 1, count: table[circle][index]),
      ];
    }

    if (kind == ManaKind.pact) {
      return <SpellSlotGroup>[
        SpellSlotGroup(
          level: _warlockSlotLevels[index],
          count: _warlockSlots[index],
        ),
      ];
    }

    return const <SpellSlotGroup>[];
  }

  static int totalCells(List<SpellSlotGroup> groups) =>
      groups.fold<int>(0, (int sum, SpellSlotGroup group) => sum + group.count);

  /// Плоский индекс ячейки -> круг. Нужен, чтобы показать, какой круг
  /// реально потратила кнопка «Использовать» (круг может быть выше).
  static int circleOfFlatIndex(List<SpellSlotGroup> groups, int flatIndex) {
    int first = 0;
    for (final SpellSlotGroup group in groups) {
      if (flatIndex < first + group.count) return group.level;
      first += group.count;
    }
    return 0;
  }
}

/// Группа ячеек одного круга: `level` — круг, `count` — сколько их.
/// Значение, а не идентичность: сравнение в тестах и в UI без копий.
class SpellSlotGroup {
  const SpellSlotGroup({required this.level, required this.count});

  final int level;
  final int count;

  @override
  bool operator ==(Object other) =>
      other is SpellSlotGroup && other.level == level && other.count == count;

  @override
  int get hashCode => Object.hash(level, count);

  @override
  String toString() => 'SpellSlotGroup(level: $level, count: $count)';
}
