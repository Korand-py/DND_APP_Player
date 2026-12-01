import 'character_resources.dart';

/// Порт хранилища игрового состояния персонажа.
///
/// Отделен от [CharacterRepository]: персонаж меняется редко, ресурсы — каждый
/// ход боя, и эти записи не должны перезаписывать друг друга.
abstract interface class CharacterResourcesRepository {
  /// Ресурсы по id. Если записи нет — возвращает «свежие» ресурсы с полным
  /// набором ячеек для текущего уровня.
  Future<CharacterResources> read(int characterId, {int cellCount = 0});

  Stream<CharacterResources> watch(int characterId, {int cellCount = 0});

  Future<void> save(CharacterResources resources);

  Future<void> delete(int characterId);

  Future<void> deleteAll();
}
