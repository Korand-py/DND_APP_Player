import 'dnd_class.dart';
import 'race.dart';

/// Справочник, доступный игроку в форме создания: встроенный SRD + своё.
///
/// Отдельный объект, а не три `List` в виджете: единый источник правды и для
/// чипов, и для восстановления персонажа из базы.
class ContentCatalog {
  const ContentCatalog({required this.classes, required this.races});

  final List<DndClass> classes;
  final List<Race> races;

  DndClass classById(String id) =>
      classes.firstWhere((DndClass value) => value.id == id);

  DndClass? classByIdOrNull(String id) {
    for (final DndClass value in classes) {
      if (value.id == id) return value;
    }
    return null;
  }

  Race raceById(String id) => races.firstWhere((Race value) => value.id == id);
}

/// Каталог без пользовательских записей — используется до первой эмиссии
/// потока из базы, чтобы форма не мигала пустой.
const ContentCatalog kBuiltInCatalog = ContentCatalog(
  classes: DndClasses.all,
  races: Races.all,
);
