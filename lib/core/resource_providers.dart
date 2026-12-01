import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/character/data/drift_character_resources_repository.dart';
import '../features/character/domain/character_resources.dart';
import '../features/character/domain/character_resources_repository.dart';
import 'database_provider.dart';

/// Ключ провайдера: id плюс число ячеек. Число нужно, чтобы новая запись
/// сразу стартовала с полным кругом, а повышение уровня не воскрешало
/// уже потраченные ячейки — `withCellCount` добавляет только новые индексы.
typedef CharacterResourceKey = ({int characterId, int cellCount});

/// Композиция репозитория ресурсов лежит в `core`, а не в `presentation`:
/// UI знает только порт из `domain`.
final Provider<CharacterResourcesRepository>
characterResourcesRepositoryProvider = Provider<CharacterResourcesRepository>((
  ref,
) {
  return DriftCharacterResourcesRepository(ref.watch(appDatabaseProvider));
});

/// Один несущий состояние источник для HP, ячеек, ярости и состояний.
///
/// `AsyncNotifier` нужен не для асинхронности, а чтобы быстрые тапы не теряли
/// друг друга: каждое новое значение считается от уже лежащего в state,
/// а не от кадра, который ещё не дошёл из базы.
class CharacterResourcesNotifier extends AsyncNotifier<CharacterResources> {
  CharacterResourcesNotifier(this.key);

  final CharacterResourceKey key;

  @override
  Future<CharacterResources> build() async {
    final CharacterResources stored = await ref
        .read(characterResourcesRepositoryProvider)
        .read(key.characterId, cellCount: key.cellCount);
    return stored.withCellCount(key.cellCount);
  }

  Future<void> apply(
    CharacterResources Function(CharacterResources) change,
  ) async {
    final CharacterResources? current = state.value;
    if (current == null) return;
    final CharacterResources next = change(current);
    state = AsyncData<CharacterResources>(next);
    await ref.read(characterResourcesRepositoryProvider).save(next);
  }
}

final characterResourcesProvider =
    AsyncNotifierProvider.family<
      CharacterResourcesNotifier,
      CharacterResources,
      CharacterResourceKey
    >((CharacterResourceKey key) => CharacterResourcesNotifier(key));
