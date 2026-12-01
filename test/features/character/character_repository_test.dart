import 'dart:async';

import 'package:dice_roller/features/character/data/app_database.dart';
import 'package:dice_roller/features/character/data/drift_character_repository.dart';
import 'package:dice_roller/features/character/data/drift_content_catalog_repository.dart';
import 'package:dice_roller/features/character/domain/ability.dart';
import 'package:dice_roller/features/character/domain/ability_scores.dart';
import 'package:dice_roller/features/character/domain/character.dart';
import 'package:dice_roller/features/character/domain/dnd_class.dart';
import 'package:dice_roller/features/character/domain/mana_progression.dart';
import 'package:dice_roller/features/character/domain/race.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

Character _sample({String name = 'Торин', String? subraceId = 'mountain'}) {
  final Subrace? subrace = subraceId == null
      ? null
      : Races.dwarf.subraces.firstWhere(
          (Subrace value) => value.id == subraceId,
        );

  return Character(
    name: name,
    dndClass: DndClass.fighter,
    subclass: DndClass.fighter.subclassById('champion'),
    race: Races.dwarf,
    subrace: subrace,
    level: 1,
    scores: const AbilityScores(
      strength: 16,
      dexterity: 12,
      constitution: 15,
      intelligence: 8,
      wisdom: 10,
      charisma: 9,
    ),
    createdAt: DateTime(2026, 1, 1),
  );
}

void main() {
  late AppDatabase database;
  late DriftCharacterRepository repository;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    repository = DriftCharacterRepository(database);
  });

  tearDown(() => database.close());

  test('сохраняет персонажа и читает его обратно', () async {
    final int id = await repository.create(_sample());

    final List<Character> saved = await repository.watchAll().first;

    expect(saved, hasLength(1));
    expect(saved.single.id, id);
    expect(saved.single.name, 'Торин');
    expect(saved.single.dndClass, DndClass.fighter);
    expect(saved.single.subclass?.id, 'champion');
    expect(saved.single.race, Races.dwarf);
    expect(saved.single.subrace?.id, 'mountain');
    expect(saved.single.scores, _sample().scores);
  });

  test('модификаторы не хранятся в базе, а вычисляются', () async {
    await repository.create(_sample());

    final Character saved = (await repository.watchAll().first).single;

    expect(saved.modifier(Ability.strength), 3);
    expect(saved.savingThrow(Ability.strength), 5);
    expect(saved.maxHitPoints, 12);
  });

  test('поток отдаёт новый список после вставки', () async {
    final List<List<Character>> emissions = <List<Character>>[];
    final StreamSubscription<List<Character>> subscription = repository
        .watchAll()
        .listen(emissions.add);
    addTearDown(subscription.cancel);

    await pumpEventQueue();
    await repository.create(_sample());
    await pumpEventQueue();

    expect(emissions.last, hasLength(1));
    expect(emissions.last.single.name, 'Торин');
  });

  test('удаление убирает персонажа из потока', () async {
    final int id = await repository.create(_sample());
    expect(await repository.watchAll().first, hasLength(1));

    await repository.delete(id);

    expect(await repository.watchAll().first, isEmpty);
  });

  test('история редактируется отдельно от уровня', () async {
    final int id = await repository.create(_sample());
    await repository.setLevel(id, 3);

    await repository.setBackstory(id, 'Новая история');

    final Character saved = (await repository.watchAll().first).single;
    expect(saved.backstory, 'Новая история');
    expect(saved.level, 3);
  });

  test('раса без подрасы сохраняется с пустой подрасой', () async {
    await repository.create(_sample(name: 'Айвен', subraceId: null));

    final Character saved = (await repository.watchAll().first).single;

    expect(saved.subrace, isNull);
    expect(saved.originLabel, 'Дварф');
  });

  test(
    'свои раса, класс, подкласс и предыстория переживают перезапуск',
    () async {
      final DriftContentCatalogRepository catalogRepository =
          DriftContentCatalogRepository(database);

      final race = await catalogRepository.addRace(
        label: 'Лесной дух',
        bonuses: <Ability, int>{Ability.wisdom: 2},
      );
      final dndClass = await catalogRepository.addClass(
        label: 'Следователь',
        hitDie: 6,
        savingThrows: (Ability.intelligence, Ability.wisdom),
        manaKind: ManaKind.none,
      );
      final added = await catalogRepository.addSubclass(
        classId: dndClass.id,
        label: 'Инквизитор',
      );

      await repository.create(
        Character(
          name: 'Эйра',
          backstory: 'Пришла из старого леса.',
          dndClass: added.dndClass,
          subclass: added.subclass,
          race: race,
          level: 1,
          scores: const AbilityScores(
            strength: 10,
            dexterity: 10,
            constitution: 14,
            intelligence: 12,
            wisdom: 14,
            charisma: 8,
          ),
          createdAt: DateTime(2026, 1, 1),
        ),
      );

      final Character saved = (await repository.watchAll().first).single;

      expect(saved.backstory, 'Пришла из старого леса.');
      expect(saved.race.id, race.id);
      expect(saved.dndClass.id, dndClass.id);
      expect(saved.subclass?.id, added.subclass.id);
      expect(saved.dndClass.hitDie, 6);
      expect(saved.maxHitPoints, 8); // d6 + 2 от ТЕЛ 14.
      expect(saved.manaMax, 0); // не магический класс: ячеек нет по SRD.
      expect(saved.classLabel, 'Следователь (Инквизитор)');
    },
  );

  test('уровень сохраняется, а хиты и мана считаются из него', () async {
    final int id = await repository.create(
      Character(
        name: 'Эйра',
        dndClass: DndClass.wizard,
        race: Races.human,
        level: 1,
        scores: const AbilityScores(
          strength: 10,
          dexterity: 10,
          constitution: 14,
          intelligence: 16,
          wisdom: 10,
          charisma: 10,
        ),
        createdAt: DateTime(2026, 1, 1),
      ),
    );

    await repository.setLevel(id, 3);

    final Character saved = (await repository.watchAll().first).single;
    expect(saved.level, 3);
    expect(saved.manaMax, 60);
    expect(saved.maxHitPoints, 20); // 6 + 2 и 2×(1d6+2 по минимуму 4).
  });

  test('баланс монет сохраняется отдельно', () async {
    final int id = await repository.create(_sample());
    await repository.setCoins(
      id,
      copper: 1,
      silver: 2,
      electrum: 3,
      gold: 4,
      platinum: 5,
    );

    final Character saved = (await repository.watchAll().first).single;
    expect(saved.copper, 1);
    expect(saved.silver, 2);
    expect(saved.electrum, 3);
    expect(saved.gold, 4);
    expect(saved.platinum, 5);
  });
}
