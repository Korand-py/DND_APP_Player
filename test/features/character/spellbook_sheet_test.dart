import 'package:dice_roller/features/character/data/app_database.dart';
import 'package:dice_roller/features/character/data/drift_character_repository.dart';
import 'package:dice_roller/features/character/domain/ability_scores.dart';
import 'package:dice_roller/features/character/domain/character.dart';
import 'package:dice_roller/features/character/domain/dnd_class.dart';
import 'package:dice_roller/features/character/domain/race.dart';
import 'package:dice_roller/features/character/presentation/character_providers.dart';
import 'package:dice_roller/screens/specifications_screen.dart';
import 'package:dice_roller/theme/app_theme.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Character _wizard() {
  return Character(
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
  );
}

Future<void> _search(WidgetTester tester, String query) async {
  await tester.enterText(find.byType(TextField), query);
  await tester.pumpAndSettle();
}

Future<void> _tapButton(WidgetTester tester, String label) async {
  final Finder button = find.widgetWithText(FilledButton, label).first;
  await tester.scrollUntilVisible(
    button,
    300,
    scrollable: find.byType(Scrollable).first,
    maxScrolls: 30,
  );
  await tester.pumpAndSettle();
  await tester.tap(button);
  await tester.pumpAndSettle();
}

Future<void> _select(WidgetTester tester, String name) async {
  await _search(tester, name);
  await _tapButton(tester, 'Выбрать');
}

Future<void> _expectDisabledButton(WidgetTester tester, String label) async {
  final Finder button = find.widgetWithText(FilledButton, label).first;
  await tester.scrollUntilVisible(
    button,
    300,
    scrollable: find.byType(Scrollable).first,
    maxScrolls: 30,
  );
  expect(tester.widget<FilledButton>(button).onPressed, isNull);
}

Future<void> _withSpellbook(
  WidgetTester tester, {
  required Future<void> Function() body,
  Character? character,
  Size size = const Size(420, 900),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  final AppDatabase database = AppDatabase.forTesting(NativeDatabase.memory());
  try {
    final Character hero = character ?? _wizard();
    await DriftCharacterRepository(database).create(hero);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: MaterialApp(
          theme: buildAppTheme(),
          home: const Scaffold(body: SpecificationsScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Заклинания'));
    await tester.pumpAndSettle();
    await body();
  } finally {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  }
}

void main() {
  testWidgets('иконка открывает книгу со счётчиком выбора', (tester) async {
    await _withSpellbook(
      tester,
      body: () async {
        expect(find.text('Книга заклинаний'), findsOneWidget);
        expect(find.text('ЗАГОВОРЫ 0/3 · ЗАКЛИНАНИЯ 0/4'), findsOneWidget);
        expect(find.text('1 круг: 2/2'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });

  testWidgets('выбор обновляет счётчик, «Использовать» тратит ячейку', (
    tester,
  ) async {
    await _withSpellbook(
      tester,
      body: () async {
        await tester.tap(find.text('Заклинания'));
        await tester.pumpAndSettle();
        await _search(tester, 'Волшебная стрела');

        await _tapButton(tester, 'Выбрать');
        expect(find.text('ЗАГОВОРЫ 0/3 · ЗАКЛИНАНИЯ 1/4'), findsOneWidget);

        await _search(tester, '');
        await tester.tap(find.text('Моя книга'));
        await tester.pumpAndSettle();
        await _tapButton(tester, 'Использовать');

        expect(find.text('1 круг: 1/2'), findsOneWidget);
        expect(find.textContaining('Потрачена ячейка 1 круга'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });

  testWidgets('заговор не расходует ячейку', (tester) async {
    await _withSpellbook(
      tester,
      body: () async {
        await _search(tester, 'Брызги кислоты');
        await _tapButton(tester, 'Выбрать');
        expect(find.text('ЗАГОВОРЫ 1/3 · ЗАКЛИНАНИЯ 0/4'), findsOneWidget);

        await _search(tester, '');
        await tester.tap(find.text('Моя книга'));
        await tester.pumpAndSettle();
        await _tapButton(tester, 'Использовать');

        expect(
          find.text('Заговор не тратит ячейку заклинания'),
          findsOneWidget,
        );
        expect(find.text('1 круг: 2/2'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });

  testWidgets('после лимита кнопка выбора недоступна', (tester) async {
    await _withSpellbook(
      tester,
      body: () async {
        await tester.tap(find.text('Заклинания'));
        await tester.pumpAndSettle();

        for (final String name in <String>[
          'Волшебная стрела',
          'Доспехи мага',
          'Очарование личности',
          'Щит',
        ]) {
          await _select(tester, name);
        }
        expect(find.text('ЗАГОВОРЫ 0/3 · ЗАКЛИНАНИЯ 4/4'), findsOneWidget);

        await _search(tester, 'Ледяной кинжал');
        await _expectDisabledButton(tester, 'Выбрать');
        expect(find.textContaining('ЗАКЛИНАНИЯ 4/4'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });

  testWidgets('экран 320×568 не даёт overflow', (tester) async {
    await _withSpellbook(
      tester,
      size: const Size(320, 568),
      body: () async {
        expect(tester.takeException(), isNull);
        await tester.tap(find.text('Заклинания'));
        await tester.pumpAndSettle();
        await _search(tester, 'Волшебная стрела');
        await _tapButton(tester, 'Выбрать');
        expect(tester.takeException(), isNull);

        await tester.tap(find.text('Заговоры'));
        await tester.pumpAndSettle();
        await _search(tester, 'нет такого заклинания');
        expect(
          find.text('Здесь пока пусто. Выбери заклинания на вкладках выше.'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      },
    );
  });
}
