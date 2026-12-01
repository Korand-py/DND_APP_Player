import 'package:dice_roller/features/character/domain/ability_scores.dart';
import 'package:dice_roller/features/character/domain/character.dart';
import 'package:dice_roller/features/character/domain/character_repository.dart';
import 'package:dice_roller/features/character/domain/character_transfer.dart';
import 'package:dice_roller/features/character/domain/dnd_class.dart';
import 'package:dice_roller/features/character/domain/race.dart';
import 'package:dice_roller/features/character/presentation/character_providers.dart';
import 'package:dice_roller/screens/settings_screen.dart';
import 'package:dice_roller/theme/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _RecordingRepository implements CharacterRepository {
  final List<Character> created = <Character>[];

  @override
  Stream<List<Character>> watchAll() =>
      Stream<List<Character>>.value(const <Character>[]);

  @override
  Future<int> create(Character character) async {
    created.add(character);
    return created.length;
  }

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

void main() {
  Future<void> pumpSettings(WidgetTester tester, _RecordingRepository repo) {
    return tester.pumpWidget(
      ProviderScope(
        overrides: [characterRepositoryProvider.overrideWithValue(repo)],
        child: MaterialApp(
          theme: buildAppTheme(),
          home: const Scaffold(body: SettingsScreen()),
        ),
      ),
    );
  }

  testWidgets('экспорт открывает лист с JSON', (tester) async {
    final _RecordingRepository repo = _RecordingRepository();
    await pumpSettings(tester, repo);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Экспорт'));
    await tester.pumpAndSettle();

    expect(find.text('Экспорт персонажей'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('импорт добавляет персонажа через репозиторий', (tester) async {
    final _RecordingRepository repo = _RecordingRepository();
    await pumpSettings(tester, repo);
    await tester.pumpAndSettle();

    final String json = CharacterTransfer.encode(<Character>[
      Character(
        name: 'Герой',
        dndClass: DndClass.fighter,
        race: Races.human,
        level: 1,
        scores: const AbilityScores(
          strength: 12,
          dexterity: 10,
          constitution: 12,
          intelligence: 10,
          wisdom: 10,
          charisma: 10,
        ),
        createdAt: DateTime(2026, 1, 1),
      ),
    ]);

    await tester.tap(find.text('Импорт'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), json);
    await tester.tap(find.text('Импортировать'));
    await tester.pumpAndSettle();

    expect(repo.created, hasLength(1));
    expect(repo.created.single.name, 'Герой');
    expect(find.text('Импортировано: 1'), findsOneWidget);
  });
}
