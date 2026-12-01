import 'package:dice_roller/features/character/domain/ability_scores.dart';
import 'package:dice_roller/features/character/domain/character.dart';
import 'package:dice_roller/features/character/domain/character_repository.dart';
import 'package:dice_roller/features/character/domain/dnd_class.dart';
import 'package:dice_roller/features/character/domain/race.dart';
import 'package:dice_roller/features/character/presentation/character_draft.dart';
import 'package:dice_roller/features/character/presentation/character_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _SpyRepository implements CharacterRepository {
  Character? updated;

  @override
  Stream<List<Character>> watchAll() => Stream<List<Character>>.value(
    updated == null ? const <Character>[] : <Character>[updated!],
  );

  @override
  Future<int> create(Character character) async => 1;

  @override
  Future<void> update(Character character) async => updated = character;

  @override
  Future<void> setLevel(int id, int level) async {}

  @override
  Future<void> setBackstory(int id, String backstory) async {}

  @override
  Future<void> setCoins(
    int id, {
    required int copper,
    required int silver,
    required int electrum,
    required int gold,
    required int platinum,
  }) async {}

  @override
  Future<void> delete(int id) async {}

  @override
  Future<void> deleteAll() async {}
}

void main() {
  test('правка имени сохраняет уровень, дату и кошелёк', () async {
    final Character hero = Character(
      id: 7,
      name: 'Старое имя',
      dndClass: DndClass.fighter,
      race: Races.dwarf,
      subrace: Races.dwarf.subraces.first,
      level: 5,
      scores: const AbilityScores(
        strength: 16,
        dexterity: 12,
        constitution: 17,
        intelligence: 8,
        wisdom: 10,
        charisma: 9,
      ),
      createdAt: DateTime(2026, 1, 1),
      gold: 42,
    );
    final _SpyRepository repository = _SpyRepository();
    final ProviderContainer container = ProviderContainer(
      overrides: [characterRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);

    final CharacterDraftNotifier notifier = container.read(
      characterDraftProvider(hero).notifier,
    );
    final CharacterDraft draft = container.read(characterDraftProvider(hero));
    expect(draft.level, 5);
    expect(draft.name, 'Старое имя');

    notifier.setName('Новое имя');
    expect(await notifier.save(), 7);

    final Character saved = repository.updated!;
    expect(saved.id, 7);
    expect(saved.name, 'Новое имя');
    expect(saved.level, 5);
    expect(saved.createdAt, DateTime(2026, 1, 1));
    expect(saved.gold, 42);
    expect(saved.scores, hero.scores);
  });
}
