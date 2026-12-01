import 'dart:async';

import 'package:dice_roller/core/resource_providers.dart';
import 'package:dice_roller/features/character/domain/ability_scores.dart';
import 'package:dice_roller/features/character/domain/character.dart';
import 'package:dice_roller/features/character/domain/character_repository.dart';
import 'package:dice_roller/features/character/domain/character_resources.dart';
import 'package:dice_roller/features/character/domain/character_resources_repository.dart';
import 'package:dice_roller/features/character/domain/dnd_class.dart';
import 'package:dice_roller/features/character/domain/race.dart';
import 'package:dice_roller/features/character/presentation/character_providers.dart';
import 'package:dice_roller/screens/specifications_screen.dart';
import 'package:dice_roller/theme/app_colors.dart';
import 'package:dice_roller/theme/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Репозитории без Drift: стримы не держат таймеры, тест быстро стабилизируется.
class _FakeCharacters implements CharacterRepository {
  _FakeCharacters(this.character);

  final Character character;

  @override
  Stream<List<Character>> watchAll() =>
      Stream<List<Character>>.value(<Character>[character]);

  @override
  Future<int> create(Character character) async => 1;

  @override
  Future<void> update(Character character) async {}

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

class _FakeResources implements CharacterResourcesRepository {
  final Map<int, CharacterResources> _saved = <int, CharacterResources>{};

  @override
  Future<CharacterResources> read(int characterId, {int cellCount = 0}) async {
    return _saved[characterId] ??
        CharacterResources.fresh(characterId, cellCount: cellCount);
  }

  @override
  Stream<CharacterResources> watch(int characterId, {int cellCount = 0}) {
    return Stream<CharacterResources>.empty();
  }

  @override
  Future<void> save(CharacterResources resources) async {
    _saved[resources.characterId] = resources;
  }

  @override
  Future<void> delete(int characterId) async => _saved.remove(characterId);

  @override
  Future<void> deleteAll() async => _saved.clear();
}

Character _hero(DndClass dndClass) => Character(
  id: 1,
  name: 'Тест',
  dndClass: dndClass,
  race: Races.human,
  level: 3,
  scores: const AbilityScores(
    strength: 10,
    dexterity: 12,
    constitution: 14,
    intelligence: 12,
    wisdom: 14,
    charisma: 10,
  ),
  createdAt: DateTime(2026, 1, 1),
);

Future<void> _pumpSheet(
  WidgetTester tester,
  Character character,
  _FakeResources resources,
) async {
  tester.view.physicalSize = const Size(420, 900);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        characterRepositoryProvider.overrideWithValue(
          _FakeCharacters(character),
        ),
        characterResourcesRepositoryProvider.overrideWithValue(resources),
      ],
      child: MaterialApp(
        theme: buildAppTheme(),
        home: const Scaffold(body: SpecificationsScreen()),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('экран 320×568 не даёт overflow в шапке листа', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          characterRepositoryProvider.overrideWithValue(
            _FakeCharacters(_hero(DndClass.fighter)),
          ),
          characterResourcesRepositoryProvider.overrideWithValue(
            _FakeResources(),
          ),
        ],
        child: MaterialApp(
          theme: buildAppTheme(),
          home: const Scaffold(body: SpecificationsScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byTooltip('Редактировать персонажа'), findsOneWidget);
  });

  testWidgets('короткий отдых колдуна возвращает ячейки', (tester) async {
    final _FakeResources resources = _FakeResources();
    await _pumpSheet(tester, _hero(DndClass.warlock), resources);

    for (final Finder finder in <Finder>[
      find.text('Короткий'),
      find.text('Длинный'),
      find.textContaining('Кость'),
    ]) {
      expect(tester.widget<Text>(finder).style?.color, AppColors.white);
    }

    await tester.tap(find.text('Короткий'));
    await tester.pumpAndSettle();

    final CharacterResources saved = await resources.read(1, cellCount: 2);
    expect(saved.availableCells.isNotEmpty, isTrue);
  });

  testWidgets('длинный отдых лечит после подтверждения', (tester) async {
    final _FakeResources resources = _FakeResources();
    await resources.save(
      CharacterResources.fresh(
        1,
        cellCount: 2,
      ).copyWith(currentHp: 1, availableCells: const <int>{}),
    );
    await _pumpSheet(tester, _hero(DndClass.wizard), resources);

    await tester.tap(find.text('Длинный'));
    await tester.pumpAndSettle();
    expect(find.text('Длинный отдых?'), findsOneWidget);

    await tester.tap(find.text('Отдых'));
    await tester.pumpAndSettle();

    final CharacterResources saved = await resources.read(1, cellCount: 6);
    expect(saved.currentHp, _hero(DndClass.wizard).maxHitPoints);
    expect(saved.availableCells, <int>{0, 1, 2, 3, 4, 5});
  });

  testWidgets('состояние и спасбросок сохраняются в репозитории', (
    tester,
  ) async {
    final _FakeResources resources = _FakeResources();
    await _pumpSheet(tester, _hero(DndClass.fighter), resources);

    await tester.tap(find.text('Отравлен'));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ListView).last, const Offset(0, -700));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Увеличить').first);
    await tester.pumpAndSettle();

    final CharacterResources saved = await resources.read(1);
    expect(saved.conditions, contains(Condition.poisoned));
    expect(saved.deathSuccesses, 1);
  });
}
