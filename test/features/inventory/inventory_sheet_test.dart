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
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Character _hero() {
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

Future<void> _withInventory(
  WidgetTester tester, {
  required Future<void> Function() body,
}) async {
  tester.view.physicalSize = const Size(420, 900);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  final AppDatabase database = AppDatabase.forTesting(NativeDatabase.memory());
  try {
    await DriftCharacterRepository(database).create(_hero());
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
    await body();
  } finally {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  }
}

Finder _field(String label) => find.byWidgetPredicate(
  (Widget widget) =>
      widget is TextField && widget.decoration?.labelText == label,
);

Future<void> _openSheet(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Инвентарь'));
  await tester.pumpAndSettle();
}

Future<void> _fillForm(
  WidgetTester tester, {
  required String name,
  required String weight,
  String? icon,
}) async {
  await tester.tap(find.text('Добавить ячейку'));
  await tester.pumpAndSettle();
  await tester.enterText(_field('Название'), name);
  await tester.enterText(_field('Вес, фунты'), weight);
  if (icon != null) {
    await tester.tap(find.byTooltip(icon));
  }
}

void main() {
  testWidgets('плашка показывает шкалу веса и пустое состояние', (
    tester,
  ) async {
    await _withInventory(
      tester,
      body: () async {
        await _openSheet(tester);

        expect(find.text('Инвентарь'), findsOneWidget);
        expect(find.text('ГРУЗОПОДЪЁМНОСТЬ'), findsOneWidget);
        expect(find.text('0.0 / 68.0 кг'), findsOneWidget);
        expect(find.text('Лимит 150 фт · осталось 68.0 кг'), findsOneWidget);
        expect(find.text('Пока пусто. Добавь первый предмет.'), findsOneWidget);
        expect(find.text('Добавить ячейку'), findsOneWidget);
      },
    );
  });

  testWidgets('ячейка добавляется и уменьшает остаток веса', (tester) async {
    await _withInventory(
      tester,
      body: () async {
        await _openSheet(tester);
        await _fillForm(tester, name: 'Щит', weight: '5', icon: 'Щит');
        await tester.tap(find.widgetWithText(ElevatedButton, 'Добавить'));
        await tester.pumpAndSettle();

        expect(find.bySemanticsLabel('Щит, 2.3 кг'), findsOneWidget);
        expect(find.text('2.3 / 68.0 кг'), findsOneWidget);
        expect(find.text('Лимит 150 фт · осталось 65.8 кг'), findsOneWidget);
        expect(find.text('Пока пусто. Добавь первый предмет.'), findsNothing);
      },
    );
  });

  testWidgets('перевес отклоняется с объяснением остатка', (tester) async {
    await _withInventory(
      tester,
      body: () async {
        await _openSheet(tester);
        await _fillForm(tester, name: 'Камень', weight: '200');
        await tester.tap(find.widgetWithText(ElevatedButton, 'Добавить'));
        await tester.pumpAndSettle();

        expect(
          find.textContaining('Не хватает грузоподъёмности'),
          findsOneWidget,
        );
        expect(find.text('Новая ячейка'), findsOneWidget);
        expect(find.bySemanticsLabel('Камень, 90.7 кг'), findsNothing);
      },
    );
  });

  testWidgets('ровно лимит закрывает добавление', (tester) async {
    await _withInventory(
      tester,
      body: () async {
        await _openSheet(tester);
        await _fillForm(tester, name: 'Тяжёлый сундук', weight: '150');
        await tester.tap(find.widgetWithText(ElevatedButton, 'Добавить'));
        await tester.pumpAndSettle();

        expect(find.text('68.0 / 68.0 кг'), findsOneWidget);
        expect(find.text('Добавить ячейку'), findsNothing);
        expect(find.text('Грузоподъёмность исчерпана'), findsOneWidget);
      },
    );
  });

  testWidgets('карточка показывает детали и удаляет ячейку', (tester) async {
    await _withInventory(
      tester,
      body: () async {
        await _openSheet(tester);
        await _fillForm(tester, name: 'Зелье', weight: '1', icon: 'Зелье');
        await tester.enterText(_field('Описание'), 'Восстанавливает хиты');
        await tester.enterText(_field('Цена (необязательно)'), '50 зм');
        await tester.tap(find.widgetWithText(ElevatedButton, 'Добавить'));
        await tester.pumpAndSettle();

        await tester.tap(find.bySemanticsLabel('Зелье, 0.5 кг'));
        await tester.pumpAndSettle();

        expect(find.text('Восстанавливает хиты'), findsOneWidget);
        expect(find.text('Цена'), findsOneWidget);
        expect(find.text('50 зм'), findsOneWidget);
        expect(find.text('Удалить'), findsOneWidget);

        await tester.tap(find.text('Удалить'));
        await tester.pumpAndSettle();

        expect(find.bySemanticsLabel('Зелье, 0.5 кг'), findsNothing);
        expect(find.text('Пока пусто. Добавь первый предмет.'), findsOneWidget);
        expect(find.text('0.0 / 68.0 кг'), findsOneWidget);
      },
    );
  });
}
