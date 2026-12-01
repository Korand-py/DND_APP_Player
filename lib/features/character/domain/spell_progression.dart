import 'dnd_class.dart';
import 'mana_progression.dart';
import 'spell.dart';
import 'spell_catalog.dart';
import 'subclass_spells.dart';

/// Сколько заговоров и заклинаний может выбрать персонаж.
///
/// Источник: dnd.su, раздел 5e24, таблицы «Умения <класса>». В 5.5e число
/// подготовленных заклинаний фиксировано таблицей и НЕ зависит от характеристики:
/// модификатор Интеллекта/Мудрости больше не добавляется. Это частая ошибка
/// при переносе правил 5.1 — здесь её нет.
abstract final class SpellProgression {
  /// Заговоры по уровням. Индекс — уровень минус один.
  static const Map<String, List<int>> _cantrips = <String, List<int>>{
    'bard': <int>[2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4],
    'cleric': <int>[3, 3, 3, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5],
    'druid': <int>[2, 2, 2, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4],
    'sorcerer': <int>[
      4,
      4,
      4,
      5,
      5,
      5,
      5,
      5,
      5,
      6,
      6,
      6,
      6,
      6,
      6,
      6,
      6,
      6,
      6,
      6,
    ],
    'warlock': <int>[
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
      4,
      4,
      4,
      4,
      4,
      4,
      4,
    ],
    'wizard': <int>[3, 3, 3, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5],
  };

  /// Известные (бард, чародей, колдун) или подготовленные (остальные) spells.
  static const List<int> _fullCasterSpells = <int>[
    4,
    5,
    6,
    7,
    9,
    10,
    11,
    12,
    14,
    15,
    16,
    16,
    17,
    17,
    18,
    18,
    19,
    20,
    21,
    22,
  ];

  /// Чародей в 5e24 готовит 2/4/6 заклинания на первых трёх уровнях,
  /// а не 4/5/6, как остальные полные кастеры.
  static const List<int> _sorcererSpells = <int>[
    2,
    4,
    6,
    7,
    9,
    10,
    11,
    12,
    14,
    15,
    16,
    16,
    17,
    17,
    18,
    18,
    19,
    20,
    21,
    22,
  ];

  /// У волшебника после 13 уровня число подготовленных растёт быстрее.
  static const List<int> _wizardSpells = <int>[
    4,
    5,
    6,
    7,
    9,
    10,
    11,
    12,
    14,
    15,
    16,
    16,
    17,
    18,
    19,
    21,
    22,
    23,
    24,
    25,
  ];

  static const List<int> _halfCasterSpells = <int>[
    2,
    3,
    4,
    5,
    6,
    6,
    7,
    7,
    9,
    9,
    10,
    10,
    11,
    11,
    12,
    12,
    14,
    14,
    15,
    15,
  ];

  static const List<int> _warlockSpells = <int>[
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    10,
    11,
    11,
    12,
    12,
    13,
    13,
    14,
    14,
    15,
    15,
  ];

  /// Подписи подклассов dnd.su. Для остальных подклассов приложения
  /// дополнительных заклинаний в SRD 5.2.1 нет.
  static const Map<String, String> _subclassLabels = <String, String>{
    'cleric:life': 'Домен жизни (Жрец)',
    'cleric:light': 'Домен света (Жрец)',
    'warlock:fiend': 'Исчадие (Колдун)',
  };

  /// Лимиты выбора: (заговоры, заклинания 1 круга и выше).
  static (int cantrips, int spells) limits(DndClass dndClass, int level) {
    final int index =
        level.clamp(ManaProgression.minLevel, ManaProgression.maxLevel) - 1;

    if (dndClass.manaKind == ManaKind.none) return (0, 0);

    final List<int>? cantrips = _cantrips[dndClass.id];
    final List<int> spells = switch (dndClass.id) {
      'wizard' => _wizardSpells,
      'sorcerer' => _sorcererSpells,
      _ => switch (dndClass.manaKind) {
        ManaKind.fullCaster => _fullCasterSpells,
        ManaKind.halfCaster => _halfCasterSpells,
        ManaKind.pact => _warlockSpells,
        ManaKind.none => const <int>[],
      },
    };

    // Свои магические классы домашнего пользователя: консервативная таблица
    // полного кастера. Правил SRD на них нет, но ячеек они имеют.
    return (
      cantrips?[index] ?? _cantrips['bard']![index],
      spells.isEmpty ? _fullCasterSpells[index] : spells[index],
    );
  }

  /// Наивысший круг, для которого у персонажа есть ячейка.
  static int maxCircle(List<SpellSlotGroup> slots) {
    int max = 0;
    for (final SpellSlotGroup group in slots) {
      if (group.level > max) max = group.level;
    }
    return max;
  }

  /// Заклинания, которые подкласс даёт всегда и не считает в лимите класса.
  static List<SubclassSpell> alwaysPrepared(
    DndClass dndClass,
    Subclass? subclass,
    int level,
  ) {
    if (subclass == null) return const <SubclassSpell>[];
    final List<SubclassSpell>? spells =
        SubclassSpells.byClassAndSubclass['${dndClass.id}:${subclass.id}'];
    if (spells == null) return const <SubclassSpell>[];
    return spells
        .where((SubclassSpell spell) => spell.level <= level)
        .toList(growable: false);
  }

  /// Доступно ли заклинание этому классу/подклассу/уровню.
  ///
  /// Заговоры доступны с 1 уровня, заклинания — только если есть ячейка их
  /// круга или выше. Подклассовые заклинания добавляются с 3 уровня.
  static bool availableFor(
    Spell spell,
    DndClass dndClass,
    Subclass? subclass,
    int level,
    List<SpellSlotGroup> slots,
  ) {
    if (spell.level > maxCircle(slots)) return false;
    if (spell.classIds.contains(dndClass.id)) return true;

    if (subclass == null || level < 3) return false;
    final String? label = _subclassLabels['${dndClass.id}:${subclass.id}'];
    if (label == null) return false;
    return spell.subclassLabels.contains(label);
  }

  /// Всё доступное для выбора из каталога, уже отсортированное по названию.
  static List<Spell> available(
    SpellCatalog catalog,
    DndClass dndClass,
    Subclass? subclass,
    int level,
    List<SpellSlotGroup> slots,
  ) {
    return catalog.all
        .where(
          (Spell spell) =>
              availableFor(spell, dndClass, subclass, level, slots),
        )
        .toList(growable: false);
  }
}
