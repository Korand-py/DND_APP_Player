import 'dart:async';

import 'package:dice_roller/features/character/data/app_database.dart';
import 'package:dice_roller/features/character/data/drift_character_repository.dart';
import 'package:dice_roller/features/character/domain/ability_scores.dart';
import 'package:dice_roller/features/character/domain/character.dart';
import 'package:dice_roller/features/character/domain/character_repository.dart';
import 'package:dice_roller/features/character/domain/dnd_class.dart';
import 'package:dice_roller/features/character/domain/race.dart';
import 'package:dice_roller/features/character/presentation/character_providers.dart';
import 'package:dice_roller/screens/specifications_screen.dart';
import 'package:dice_roller/theme/app_theme.dart';
import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Character _fighter({String backstory = ''}) {
  return Character(
    name: 'Торин',
    backstory: backstory,
    dndClass: DndClass.fighter,
    race: Races.dwarf,
    subrace: Races.dwarf.subraces.last,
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

/// Без базы: проверяем только экран листа и вызов порта хранилища.
class _FakeCharacterRepository implements CharacterRepository {
  _FakeCharacterRepository(this._current) {
    _controller = StreamController<List<Character>>.broadcast(
      onListen: () => _controller.add(<Character>[_current]),
    );
  }

  late final StreamController<List<Character>> _controller;
  Character _current;
  String? savedBackstory;

  @override
  Stream<List<Character>> watchAll() => _controller.stream;

  @override
  Future<int> create(Character character) async => 1;

  @override
  Future<void> update(Character character) async {}

  @override
  Future<void> setLevel(int id, int level) async {}

  @override
  Future<void> setBackstory(int id, String backstory) async {
    savedBackstory = backstory;
    _current = _current.copyWith(backstory: backstory);
    _controller.add(<Character>[_current]);
  }

  @override
  Future<void> setCoins(
    int id, {
    required int copper,
    required int silver,
    required int electrum,
    required int gold,
    required int platinum,
  }) async {
    _current = _current.copyWith(
      copper: copper,
      silver: silver,
      electrum: electrum,
      gold: gold,
      platinum: platinum,
    );
    _controller.add(<Character>[_current]);
  }

  @override
  Future<void> delete(int id) async {}

  @override
  Future<void> deleteAll() async {}

  void dispose() => _controller.close();
}

/// Поднимает приложение на базе в памяти, выполняет [body] и размонтирует
/// дерево до конца теста.
///
/// Размонтирование именно внутри тела, а не в `addTearDown`: Drift при отмене
/// стрима ставит нулевой таймер, а flutter_test проверяет «нет ли висящих
/// таймеров» раньше, чем запускает teardown-колбэки.
Future<void> _withApp(
  WidgetTester tester, {
  required Widget home,
  Future<void> Function(AppDatabase database)? seed,
  required Future<void> Function() body,
}) async {
  final AppDatabase database = AppDatabase.forTesting(NativeDatabase.memory());

  try {
    if (seed != null) await seed(database);

    await tester.pumpWidget(
      ProviderScope(
        // `Override` не экспортируется в Riverpod 3 — тип выводится из контекста.
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: MaterialApp(theme: buildAppTheme(), home: home),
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

Future<void> _withSheet(
  WidgetTester tester, {
  Future<void> Function(AppDatabase database)? seed,
  required Future<void> Function() body,
}) {
  return _withApp(
    tester,
    home: const Scaffold(body: SpecificationsScreen()),
    seed: seed,
    body: body,
  );
}

/// В форме два `Scrollable`: `ListView` и внутренний скролл `TextField`.
/// Без явного finder-а `scrollUntilVisible` падает на «Too many elements».
final Finder _formScrollable = find.byType(Scrollable).first;

/// В форме два текстовых поля: имя и предыстория. Найдем именно имя по hint.
final Finder _nameField = find.byWidgetPredicate(
  (Widget widget) =>
      widget is TextField && widget.decoration?.hintText == 'Имя героя',
);

final Finder _backstoryField = find.byWidgetPredicate(
  (Widget widget) =>
      widget is TextField &&
      widget.decoration?.hintText ==
          'Откуда герой, что его привело к приключениям',
);

/// Сегменты шкалы не несут текста — ищем их по семантике, а не по tooltip.
Finder _manaCell(int circle, int index) =>
    find.bySemanticsLabel('Круг $circle, ячейка $index');

ElevatedButton _saveButton(WidgetTester tester) {
  return tester.widget<ElevatedButton>(
    find.widgetWithText(ElevatedButton, 'Сохранить персонажа'),
  );
}

void _usePhone(WidgetTester tester, {Size size = const Size(420, 900)}) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('Создание персонажа сразу открывает его лист', (tester) async {
    _usePhone(tester);

    await _withSheet(
      tester,
      body: () async {
        expect(find.text('Нет персонажей'), findsOneWidget);

        await tester.tap(find.text('Создать персонажа'));
        await tester.pumpAndSettle();

        // Пока не заполнено — кнопка выключена, а причина написана над ней.
        expect(_saveButton(tester).onPressed, isNull);
        expect(find.text('Впиши имя персонажа'), findsOneWidget);

        await tester.enterText(_nameField, 'Торин');
        await tester.enterText(_backstoryField, 'Сирота из Гримхольма');
        await tester.pump();

        for (final String label in <String>[
          'Воин',
          'Чемпион',
          'Дварф',
          'Горный',
        ]) {
          await tester.scrollUntilVisible(
            find.text(label),
            120,
            scrollable: _formScrollable,
          );
          await tester.tap(find.text(label));
          await tester.pumpAndSettle();
        }

        expect(_saveButton(tester).onPressed, isNotNull);

        await tester.tap(find.text('Сохранить персонажа'));
        await tester.pumpAndSettle();

        expect(find.text('Торин'), findsWidgets);
        expect(find.textContaining('Чемпион'), findsWidgets);
        expect(find.text('Нет персонажей'), findsNothing);
        expect(find.text('Сирота из Гримхольма'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });

  testWidgets('Лист персонажа показывает спасброски с владением', (
    tester,
  ) async {
    _usePhone(tester);

    await _withSheet(
      tester,
      seed: (AppDatabase database) =>
          DriftCharacterRepository(database).create(_fighter()),
      body: () async {
        expect(find.text('d10'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('СПАСБРОСКИ'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        expect(find.text('СПАСБРОСКИ'), findsOneWidget);
        // Воин владеет СИЛ и ТЕЛ — ровно две отметки.
        expect(find.text('владение'), findsNWidgets(2));
        expect(tester.takeException(), isNull);
      },
    );
  });

  testWidgets('Экран создания влезает в 320x568', (tester) async {
    _usePhone(tester, size: const Size(320, 568));

    await _withSheet(
      tester,
      body: () async {
        await tester.tap(find.text('Создать персонажа'));
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('ХАРАКТЕРИСТИКИ'),
          200,
          scrollable: _formScrollable,
        );

        expect(tester.takeException(), isNull);
      },
    );
  });

  testWidgets('Удаление с главного экрана требует подтверждения', (
    tester,
  ) async {
    _usePhone(tester);

    await _withApp(
      tester,
      home: const Scaffold(body: SpecificationsScreen()),
      seed: (AppDatabase database) =>
          DriftCharacterRepository(database).create(_fighter()),
      body: () async {
        expect(find.text('Торин'), findsOneWidget);

        await tester.tap(find.byTooltip('Удалить персонажа'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Отмена'));
        await tester.pumpAndSettle();

        expect(find.text('Торин'), findsOneWidget);

        await tester.tap(find.byTooltip('Удалить персонажа'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Удалить'));
        await tester.pumpAndSettle();

        expect(find.text('Нет персонажей'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });

  testWidgets('Своя раса добавляется в форму и сохраняется', (tester) async {
    _usePhone(tester);

    await _withSheet(
      tester,
      body: () async {
        await tester.tap(find.text('Создать персонажа'));
        await tester.pumpAndSettle();

        await tester.enterText(_nameField, 'Эйра');
        await tester.pump();

        for (final String label in <String>['Воин', 'Своя раса']) {
          await tester.scrollUntilVisible(
            find.text(label),
            120,
            scrollable: _formScrollable,
          );
          await tester.tap(find.text(label));
          await tester.pumpAndSettle();
        }

        final Finder sheetName = find.byWidgetPredicate(
          (Widget widget) =>
              widget is TextField &&
              widget.decoration?.hintText == 'Название расы',
        );
        expect(sheetName, findsOneWidget);
        await tester.enterText(sheetName, 'Лесной дух');
        await tester.tap(find.text('Добавить'));
        await tester.pumpAndSettle();

        expect(find.text('Лесной дух'), findsOneWidget);
        await tester.tap(find.text('Лесной дух'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Сохранить персонажа'));
        await tester.pumpAndSettle();

        expect(find.text('Эйра'), findsOneWidget);
        expect(find.textContaining('Лесной дух'), findsWidgets);
        expect(tester.takeException(), isNull);
      },
    );
  });

  testWidgets('Свой магический класс получает таблицу кастера', (tester) async {
    _usePhone(tester);
    late AppDatabase database;

    await _withSheet(
      tester,
      seed: (AppDatabase db) async => database = db,
      body: () async {
        await tester.tap(find.text('Создать персонажа'));
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('Свой класс'),
          120,
          scrollable: _formScrollable,
        );
        await tester.tap(find.text('Свой класс'));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byWidgetPredicate(
            (Widget widget) =>
                widget is TextField &&
                widget.decoration?.hintText == 'Название класса',
          ),
          'Мистик',
        );
        await tester.tap(find.text('Не магический'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Магический').last);
        await tester.pumpAndSettle();
        expect(
          find.text('Ячейки растут по таблице полного кастера SRD 5.2.1.'),
          findsOneWidget,
        );

        await tester.tap(find.text('Добавить'));
        await tester.pumpAndSettle();

        final rows = await database.select(database.customContents).get();
        expect(
          rows.firstWhere((row) => row.label == 'Мистик').manaKind,
          'fullCaster',
        );
      },
    );
  });

  testWidgets('Второго листа нет, история видна в текущем', (tester) async {
    _usePhone(tester);

    await _withApp(
      tester,
      home: const Scaffold(body: SpecificationsScreen()),
      seed: (AppDatabase database) =>
          DriftCharacterRepository(database)
              .create(_fighter(backstory: 'Старая история')),
      body: () async {
        expect(find.byTooltip('Персонажи'), findsNothing);
        expect(find.byTooltip('Лист персонажа'), findsNothing);
        expect(find.text('Торин'), findsWidgets);
        expect(find.text('ПРЕДЫСТОРИЯ'), findsOneWidget);
        expect(find.text('Старая история'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });

  testWidgets('Мана меняется по 10 и растёт вместе с уровнем', (tester) async {
    _usePhone(tester);

    late AppDatabase database;
    await _withApp(
      tester,
      home: const Scaffold(body: SpecificationsScreen()),
      seed: (AppDatabase db) async {
        database = db;
        await DriftCharacterRepository(db).create(_wizard());
      },
      body: () async {
        expect(find.text('20 / 20'), findsOneWidget);
        expect(_manaCell(1, 1), findsOneWidget);
        expect(_manaCell(2, 1), findsNothing);
        expect(find.text('I'), findsOneWidget);
        expect(find.text('II'), findsNothing);
        expect(find.text('Нет ячеек заклинаний'), findsNothing);

        // Тап по сегменту переключает только его.
        await tester.tap(_manaCell(1, 1));
        await tester.pumpAndSettle();
        expect(find.text('10 / 20'), findsOneWidget);

        await tester.tap(_manaCell(1, 1));
        await tester.pumpAndSettle();
        expect(find.text('20 / 20'), findsOneWidget);

        await tester.tap(find.byTooltip('Уменьшить ману'));
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Уменьшить ману'));
        await tester.pumpAndSettle();
        expect(find.text('0 / 20'), findsOneWidget);

        await tester.tap(_manaCell(1, 1));
        await tester.pumpAndSettle();
        expect(find.text('10 / 20'), findsOneWidget);

        await tester.tap(_manaCell(1, 2));
        await tester.pumpAndSettle();
        expect(find.text('20 / 20'), findsOneWidget);

        for (int i = 0; i < 2; i++) {
          await tester.tap(find.byTooltip('Повысить уровень'));
          await tester.pumpAndSettle();
        }
        expect(find.text('60 / 60'), findsOneWidget);
        expect(_manaCell(1, 4), findsOneWidget);
        expect(_manaCell(2, 2), findsOneWidget);
        expect(_manaCell(2, 3), findsNothing);
        expect(find.text('II'), findsOneWidget);

        final Character saved = (await DriftCharacterRepository(
          database,
        ).watchAll().first).single;
        expect(saved.level, 3);
        expect(saved.manaMax, 60);
        expect(tester.takeException(), isNull);
      },
    );
  });

  testWidgets('Некастер по SRD не видит ячеек заклинаний', (tester) async {
    _usePhone(tester);

    late AppDatabase database;
    await _withApp(
      tester,
      home: const Scaffold(body: SpecificationsScreen()),
      seed: (AppDatabase db) async {
        database = db;
        await DriftCharacterRepository(db).create(_fighter());
      },
      body: () async {
        expect(find.text('Нет ячеек заклинаний'), findsOneWidget);
        expect(find.text('0 / 0'), findsOneWidget);

        await tester.tap(find.byTooltip('Понизить уровень'));
        await tester.pumpAndSettle();

        final Character saved = (await DriftCharacterRepository(
          database,
        ).watchAll().first).single;
        expect(saved.level, 1);
        expect(tester.takeException(), isNull);
      },
    );
  });

  testWidgets(
    'Лист показывает историю, центрирует метрики и сохраняет правку',
    (tester) async {
      _usePhone(tester);

      final Character saved = _fighter(backstory: 'Старая история')
          .copyWith(id: 1);
      final _FakeCharacterRepository repository = _FakeCharacterRepository(
        saved,
      );
      addTearDown(repository.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            characterRepositoryProvider.overrideWithValue(repository),
          ],
          child: MaterialApp(
            theme: buildAppTheme(),
            home: const Scaffold(body: SpecificationsScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('ПРЕДЫСТОРИЯ'), findsOneWidget);
      expect(find.text('Старая история'), findsOneWidget);

      for (final String label in <String>['УРОВЕНЬ', 'КОСТЬ', 'МАСТЕРСТВО']) {
        final Finder metrics = find.ancestor(
          of: find.text(label),
          matching: find.byWidgetPredicate(
            (Widget widget) =>
                widget is Column &&
                widget.crossAxisAlignment == CrossAxisAlignment.center,
          ),
        );
        expect(metrics, findsWidgets, reason: 'метрика $label не центрирована');
        for (final Text text in tester.widgetList<Text>(
          find.descendant(of: metrics.first, matching: find.byType(Text)),
        )) {
          expect(text.textAlign, TextAlign.center);
        }
      }

      await tester.tap(find.byTooltip('Редактировать историю'));
      await tester.pumpAndSettle();

      final Finder field = find.byWidgetPredicate(
        (Widget widget) =>
            widget is TextField &&
            widget.decoration?.labelText == 'История персонажа',
      );
      expect(field, findsOneWidget);
      await tester.enterText(field, 'Новая история');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Сохранить'));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpAndSettle();

      expect(repository.savedBackstory, 'Новая история');
      expect(find.text('Новая история'), findsOneWidget);
      expect(find.text('Старая история'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}
