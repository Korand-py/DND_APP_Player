import '../domain/ability.dart';
import '../domain/content_catalog.dart';
import '../domain/dnd_class.dart';
import '../domain/mana_progression.dart';
import '../domain/race.dart';
import 'app_database.dart';

/// Значения колонки `kind`. Строки, а не Dart-enum: в SQLite они читаются
/// без дополнительного маппинга и не ломаются при добавлении нового вида.
abstract final class CustomContentKind {
  static const String race = 'race';
  static const String characterClass = 'class';
  static const String subclass = 'subclass';
}

/// Перевод между строками SQLite и объектами домена.
///
/// Одно место на два репозитория: каталог и сохранённые персонажи обязаны
/// собирать `Race`/`DndClass` одинаково, иначе id из базы не найдётся.
///
/// Имя [CustomContentMapper], а не `CustomContent`: последнее уже занято
/// сгенерированным Drift-классом строки.
abstract final class CustomContentMapper {
  static String newId(String kind) =>
      'custom_${kind}_${DateTime.now().microsecondsSinceEpoch}';

  static Map<Ability, int> bonusesFromStorage(String? value) {
    final Map<Ability, int> result = <Ability, int>{};
    if (value == null || value.isEmpty) return result;

    for (final String part in value.split(',')) {
      if (part.isEmpty) continue;
      final List<String> cells = part.split(':');
      result[Ability.values.byName(cells.first)] = int.parse(cells.last);
    }
    return result;
  }

  static String bonusesToStorage(Map<Ability, int> bonuses) => bonuses.entries
      .map((MapEntry<Ability, int> e) => '${e.key.name}:${e.value}')
      .join(',');

  static (Ability, Ability) savingThrowsFromStorage(String? value) {
    if (value == null || value.isEmpty) {
      return (Ability.strength, Ability.constitution);
    }
    final List<String> parts = value.split(',');
    return (
      Ability.values.byName(parts.first),
      Ability.values.byName(parts.last),
    );
  }

  static String savingThrowsToStorage((Ability, Ability) saves) =>
      '${saves.$1.name},${saves.$2.name}';

  /// Старые строки и значения прежней домашней схемы (`mundane`) читаются как
  /// `none`: без ячеек. Магический класс — только осознанный выбор игрока.
  static ManaKind manaKindFromStorage(String? value) {
    for (final ManaKind kind in ManaKind.values) {
      if (kind.name == value) return kind;
    }
    return ManaKind.none;
  }

  static String manaKindToStorage(ManaKind kind) => kind.name;

  static Race raceFrom(CustomContent row) => Race(
    id: row.id,
    label: row.label,
    bonuses: bonusesFromStorage(row.bonuses),
  );

  static DndClass classFrom(CustomContent row, List<Subclass> subclasses) =>
      DndClass(
        id: row.id,
        label: row.label,
        hitDie: row.hitDie ?? 8,
        savingThrows: savingThrowsFromStorage(row.savingThrows),
        subclasses: subclasses,
        manaKind: manaKindFromStorage(row.manaKind),
      );

  static Subclass subclassFrom(CustomContent row) =>
      Subclass(id: row.id, label: row.label);

  /// Собирает встроенный справочник и пользовательские записи в один каталог.
  ///
  /// Встроенный класс заменяется копией только если у него есть свои подклассы:
  /// иначе `DndClass.fighter` остаётся тем же `const`-объектом, что и раньше.
  static ContentCatalog catalogOf(List<CustomContent> rows) {
    final Map<String, List<Subclass>> subclassesByClass =
        <String, List<Subclass>>{};

    for (final CustomContent row in rows) {
      if (row.kind != CustomContentKind.subclass || row.parentId == null) {
        continue;
      }
      subclassesByClass
          .putIfAbsent(row.parentId!, () => <Subclass>[])
          .add(subclassFrom(row));
    }

    final List<DndClass> classes = <DndClass>[
      for (final DndClass value in DndClasses.all)
        subclassesByClass.containsKey(value.id)
            ? value.withSubclasses(<Subclass>[
                ...value.subclasses,
                ...subclassesByClass[value.id]!,
              ])
            : value,
      for (final CustomContent row in rows)
        if (row.kind == CustomContentKind.characterClass)
          classFrom(row, subclassesByClass[row.id] ?? const <Subclass>[]),
    ];

    final List<Race> races = <Race>[
      ...Races.all,
      for (final CustomContent row in rows)
        if (row.kind == CustomContentKind.race) raceFrom(row),
    ];

    return ContentCatalog(classes: classes, races: races);
  }
}
