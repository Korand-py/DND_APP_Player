import 'package:dice_roller/features/character/domain/character.dart';
import 'package:dice_roller/features/character/domain/character_repository.dart';
import 'package:dice_roller/features/character/presentation/character_providers.dart';
import 'package:dice_roller/screens/home_shell.dart';
import 'package:dice_roller/theme/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Пустой список без базы: Drift-стрим держит таймеры и не даёт settle.
class _EmptyCharacterRepository implements CharacterRepository {
  @override
  Stream<List<Character>> watchAll() =>
      Stream<List<Character>>.value(const <Character>[]);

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

Future<void> _pumpShell(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        characterRepositoryProvider.overrideWithValue(
          _EmptyCharacterRepository(),
        ),
      ],
      child: MaterialApp(theme: buildAppTheme(), home: const HomeShell()),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('телефон получает нижнюю навигацию', (tester) async {
    await _pumpShell(tester, const Size(420, 900));

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('планшет и Windows получают боковую панель', (tester) async {
    await _pumpShell(tester, const Size(1280, 800));

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    await tester.tap(find.text('Кубы'));
    await tester.pumpAndSettle();

    expect(find.text('D6'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
