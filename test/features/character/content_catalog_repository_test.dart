import 'package:dice_roller/features/character/data/app_database.dart';
import 'package:dice_roller/features/character/data/drift_content_catalog_repository.dart';
import 'package:dice_roller/features/character/domain/ability.dart';
import 'package:dice_roller/features/character/domain/content_catalog.dart';
import 'package:dice_roller/features/character/domain/dnd_class.dart';
import 'package:dice_roller/features/character/domain/mana_progression.dart';
import 'package:dice_roller/features/character/domain/race.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late DriftContentCatalogRepository repository;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    repository = DriftContentCatalogRepository(database);
  });

  tearDown(() => database.close());

  test('свои раса и класс дописываются к встроенным', () async {
    final race = await repository.addRace(
      label: 'Лесной дух',
      bonuses: <Ability, int>{Ability.wisdom: 2},
    );
    final dndClass = await repository.addClass(
      label: 'Следователь',
      hitDie: 6,
      savingThrows: (Ability.intelligence, Ability.wisdom),
      manaKind: ManaKind.fullCaster,
    );

    final ContentCatalog catalog = await repository.watch().first;

    expect(catalog.races.length, Races.all.length + 1);
    expect(catalog.raceById(race.id).bonuses, <Ability, int>{
      Ability.wisdom: 2,
    });
    expect(catalog.classById(dndClass.id).hitDie, 6);
    expect(catalog.classById(dndClass.id).savingThrows, (
      Ability.intelligence,
      Ability.wisdom,
    ));
    expect(catalog.classById(dndClass.id).manaKind, ManaKind.fullCaster);
    expect(catalog.classById(DndClass.fighter.id), DndClass.fighter);
  });

  test('старый свой класс без manaKind остаётся без ячеек', () async {
    await database
        .into(database.customContents)
        .insert(
          CustomContentsCompanion.insert(
            id: 'legacy_class',
            kind: 'class',
            label: 'Старый класс',
            createdAt: DateTime(2026, 1, 1),
          ),
        );

    final ContentCatalog catalog = await repository.watch().first;

    expect(catalog.classById('legacy_class').manaKind, ManaKind.none);
  });

  test('свой подкласс привязывается к выбранному классу', () async {
    final added = await repository.addSubclass(
      classId: DndClass.fighter.id,
      label: 'Рыцарь-мистик',
    );

    final ContentCatalog catalog = await repository.watch().first;
    final DndClass fighter = catalog.classById(DndClass.fighter.id);

    expect(added.dndClass.subclassById(added.subclass.id), added.subclass);
    expect(fighter.subclassById(added.subclass.id)?.label, 'Рыцарь-мистик');
    expect(fighter == DndClass.fighter, isFalse);
  });

  test('все SRD-классы имеют подклассы, старые id сохраняются', () {
    for (final DndClass dndClass in DndClasses.all) {
      expect(
        dndClass.subclasses,
        isNotEmpty,
        reason: '${dndClass.id} должен иметь подклассы SRD 5.1',
      );
    }

    expect(DndClasses.bard.subclassById('light')?.label, 'Коллегия знаний');
    expect(
      DndClasses.bard.subclassById('College_Valor')?.label,
      'Коллегия доблести',
    );
    expect(DndClasses.cleric.subclassById('life')?.label, 'Домен жизни');
    expect(DndClasses.cleric.subclassById('light')?.label, 'Домен света');
    expect(DndClasses.fighter.subclassById('champion')?.label, 'Чемпион');
    expect(DndClasses.warlock.subclassById('fiend')?.label, 'Исчадие');
    expect(DndClasses.wizard.subclassById('evocation')?.label, 'Воплощение');
  });
}
