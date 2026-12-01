import 'character.dart';

/// Порт хранилища персонажей.
///
/// Домен не знает ни про Drift, ни про файлы. Реализация живёт в `data/`, а
/// UI зависит только от этого интерфейса — значит подменяется в тестах без
/// поднятия настоящей базы.
abstract interface class CharacterRepository {
  /// Поток всех персонажей, новые сверху. Поток, а не `Future`: после
  /// сохранения список обязан обновиться сам, без ручного `refresh`.
  Stream<List<Character>> watchAll();

  /// Возвращает id вставленной строки.
  Future<int> create(Character character);

  /// Полная правка персонажа по его id. Уровень и монеты приходят из формы —
  /// их нельзя терять при смене имени, класса или характеристик.
  Future<void> update(Character character);

  /// Меняет уровень персонажа. Хиты и ячейки маны пересчитываются из него,
  /// поэтому в базе хранится только уровень.
  Future<void> setLevel(int id, int level);

  /// Меняет только текст истории: уровень и производные значения не трогает.
  Future<void> setBackstory(int id, String backstory);

  /// Обновить баланс монет персонажа.
  Future<void> setCoins(
    int id, {
    required int copper,
    required int silver,
    required int electrum,
    required int gold,
    required int platinum,
  });

  Future<void> delete(int id);

  /// Очистка базы целиком. Отдельный метод, а не цикл `delete` в UI: одна
  /// транзакция вместо N запросов и одного промежуточного состояния списка.
  Future<void> deleteAll();
}
