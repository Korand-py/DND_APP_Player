import 'package:drift/drift.dart';

/// Выбранные игроком заклинания. Одна строка — один spell id персонажа.
///
/// Заклинания подкласса, всегда подготовленные, здесь не хранятся: они
/// вычисляются из `class.subclass.level` и не расходуют лимит выбора.
class SelectedSpellRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get characterId => integer()();

  /// `Spell.id` из SRD 5.2.1. Стабильнее порядкового номера в каталоге.
  TextColumn get spellId => text()();
}
