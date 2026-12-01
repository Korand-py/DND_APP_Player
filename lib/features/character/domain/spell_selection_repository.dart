/// Порт хранилища выбранных заклинаний.
abstract interface class SpellSelectionRepository {
  /// Поток ids выбранных заклинаний; изменение обновляет книгу само.
  Stream<Set<String>> watchSelected(int characterId);

  /// Полная замена выбора: одна транзакция вместо diff на стороне UI.
  Future<void> replace(int characterId, Set<String> spellIds);
}
