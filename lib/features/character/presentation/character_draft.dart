import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/ability.dart';
import '../domain/ability_roller.dart';
import '../domain/ability_scores.dart';
import '../domain/character.dart';
import '../domain/character_repository.dart';
import '../domain/character_rules.dart';
import '../domain/dnd_class.dart';
import '../domain/race.dart';
import 'active_character.dart';
import 'character_providers.dart';

/// Черновик нового персонажа.
///
/// Хранит только выбор игрока и броски. Итоговые значения, модификаторы и хиты
/// вычисляются — их нельзя рассинхронизировать с выбором.
class CharacterDraft {
  const CharacterDraft({
    required this.name,
    this.backstory = '',
    required this.dndClass,
    this.subclass,
    required this.race,
    required this.subrace,
    required this.rolls,
    required this.flexibleAbilities,
    this.level = CharacterDraft.startLevel,
  });

  /// Стартовый уровень: создание всегда с первого.
  static const int startLevel = 1;

  /// Правка сохраняет текущий уровень, creation — начинает с первого.
  factory CharacterDraft.fromCharacter(Character character) {
    final Map<Ability, int> bonuses = character.race.totalBonuses(
      character.subrace,
    );
    int base(Ability ability) =>
        character.scores[ability] - (bonuses[ability] ?? 0);

    return CharacterDraft(
      name: character.name,
      backstory: character.backstory,
      dndClass: character.dndClass,
      subclass: character.subclass,
      race: character.race,
      subrace: character.subrace,
      rolls: AbilityRolls.fromScores(
        AbilityScores(
          strength: base(Ability.strength),
          dexterity: base(Ability.dexterity),
          constitution: base(Ability.constitution),
          intelligence: base(Ability.intelligence),
          wisdom: base(Ability.wisdom),
          charisma: base(Ability.charisma),
        ),
      ),
      // Исходный выбор +1 не хранится в базе; итог уже включает его.
      flexibleAbilities: const <Ability>{},
      level: character.level,
    );
  }

  final String name;
  final String backstory;
  final DndClass? dndClass;
  final Subclass? subclass;
  final Race? race;
  final Subrace? subrace;
  final AbilityRolls rolls;

  /// Характеристики, выбранные под плавающий бонус (полуэльф).
  final Set<Ability> flexibleAbilities;

  final int level;

  /// Первое, чего не хватает. `null` — можно сохранять.
  ///
  /// Одна строка вместо шести флагов: UI показывает ровно её и не изобретает
  /// собственные проверки, которые разойдутся с этой.
  String? get incompleteReason {
    if (name.trim().isEmpty) return 'Впиши имя персонажа';

    if (dndClass == null) return 'Выбери класс';

    final Race? selected = race;
    if (selected == null) return 'Выбери расу';
    if (selected.hasSubraces && subrace == null) return 'Выбери подрасу';
    if (flexibleAbilities.length < selected.flexibleBonus) {
      return 'Выбери +1 к двум характеристикам';
    }

    return null;
  }

  bool get isComplete => incompleteReason == null;

  /// Итоговые значения: бросок + раса + подраса + плавающий бонус.
  AbilityScores get scores {
    final Map<Ability, int> bonuses = <Ability, int>{};

    final Race? selected = race;
    if (selected != null) bonuses.addAll(selected.totalBonuses(subrace));

    for (final Ability ability in flexibleAbilities) {
      bonuses[ability] = (bonuses[ability] ?? 0) + 1;
    }

    return rolls.scores.plus(bonuses);
  }

  /// Хиты до сохранения: игрок видит, с чем пришёл, до нажатия кнопки.
  int get maxHitPoints {
    final DndClass? selected = dndClass;
    if (selected == null) return 0;

    return CharacterRules.maxHitPoints(
      level: level,
      hitDie: selected.hitDie,
      constitutionModifier: scores.modifier(Ability.constitution),
    );
  }

  Character? toCharacter({DateTime? now}) {
    if (!isComplete) return null;

    return Character(
      name: name.trim(),
      backstory: backstory.trim(),
      dndClass: dndClass!,
      subclass: subclass,
      race: race!,
      subrace: subrace,
      level: level,
      scores: scores,
      createdAt: now ?? DateTime.now(),
    );
  }

  CharacterDraft copyWith({
    String? name,
    String? backstory,
    DndClass? dndClass,
    Subclass? subclass,
    bool clearSubclass = false,
    Race? race,
    Subrace? subrace,
    bool clearSubrace = false,
    AbilityRolls? rolls,
    Set<Ability>? flexibleAbilities,
    int? level,
  }) {
    return CharacterDraft(
      level: level ?? this.level,
      name: name ?? this.name,
      backstory: backstory ?? this.backstory,
      dndClass: dndClass ?? this.dndClass,
      subclass: clearSubclass ? null : (subclass ?? this.subclass),
      race: race ?? this.race,
      subrace: clearSubrace ? null : (subrace ?? this.subrace),
      rolls: rolls ?? this.rolls,
      flexibleAbilities: flexibleAbilities ?? this.flexibleAbilities,
    );
  }
}

/// Состояние экрана создания. Живёт в Riverpod, а не в `State`: черновик
/// переживает перерисовку и его видно в тестах без поднятия виджета.
class CharacterDraftNotifier extends Notifier<CharacterDraft> {
  CharacterDraftNotifier(this.original);

  /// `null` — создание, иначе редактируем этого персонажа.
  final Character? original;

  final AbilityRoller _roller = AbilityRoller();

  @override
  CharacterDraft build() {
    final Character? character = original;
    return character == null
        ? _fresh()
        : CharacterDraft.fromCharacter(character);
  }

  CharacterDraft _fresh() => CharacterDraft(
    name: '',
    backstory: '',
    dndClass: null,
    race: null,
    subrace: null,
    rolls: _roller.rollAll(),
    flexibleAbilities: const <Ability>{},
  );

  void setName(String value) => state = state.copyWith(name: value);

  void setBackstory(String value) => state = state.copyWith(backstory: value);

  /// Смена класса сбрасывает подкласс: он принадлежит старому классу.
  void selectClass(DndClass value) =>
      state = state.copyWith(dndClass: value, clearSubclass: true);

  void selectSubclass(Subclass value) =>
      state = state.copyWith(subclass: value);

  /// После добавления своего подкласса каталог возвращает новый экземпляр
  /// класса. Берём его целиком: иначе чип подкласса не найдётся в старом списке.
  void selectClassWithSubclass(DndClass value, Subclass subclass) =>
      state = state.copyWith(dndClass: value, subclass: subclass);

  /// Смена расы сбрасывает подрасу и плавающие бонусы: они принадлежат старой
  /// расе, оставлять их — значит молча дать персонажу чужие +2.
  void selectRace(Race value) => state = state.copyWith(
    race: value,
    clearSubrace: true,
    flexibleAbilities: const <Ability>{},
  );

  void selectSubrace(Subrace value) => state = state.copyWith(subrace: value);

  /// Переброс всех шести. Отдельного переброса одной характеристики нет:
  /// это уже распределение очков, другое правило.
  void reroll() => state = state.copyWith(rolls: _roller.rollAll());

  void toggleFlexible(Ability ability) {
    final Race? race = state.race;
    if (race == null || race.flexibleExcluded.contains(ability)) return;

    final Set<Ability> next = <Ability>{...state.flexibleAbilities};

    if (!next.remove(ability)) {
      if (next.length >= race.flexibleBonus) return;
      next.add(ability);
    }

    state = state.copyWith(flexibleAbilities: next);
  }

  /// Сохраняет персонажа и делает его активным.
  ///
  /// `null` — черновик неполный, база не тронута. Возвращается id, а не `bool`:
  /// вызывающему экрану нужно знать, кого показывать после сохранения.
  Future<int?> save() async {
    final Character? character = state.toCharacter();
    if (character == null) return null;

    final CharacterRepository repository = ref.read(
      characterRepositoryProvider,
    );
    final Character? source = original;
    if (source == null) {
      final int id = await repository.create(character);
      ref.read(activeCharacterIdProvider.notifier).select(id);
      return id;
    }

    final int? id = source.id;
    if (id == null) return null;

    // Уровень, дата и кошелёк меняются другими экранами — сохраняем как есть.
    await repository.update(
      Character(
        id: id,
        name: character.name,
        backstory: character.backstory,
        dndClass: character.dndClass,
        subclass: character.subclass,
        race: character.race,
        subrace: character.subrace,
        level: source.level,
        scores: character.scores,
        createdAt: source.createdAt,
        copper: source.copper,
        silver: source.silver,
        electrum: source.electrum,
        gold: source.gold,
        platinum: source.platinum,
      ),
    );
    ref.read(activeCharacterIdProvider.notifier).select(id);
    return id;
  }
}

/// Ключ семьи — редактируемый персонаж (или `null` для создания). Так состояние
/// не приходится сбрасывать вручную: новый ключ даёт новый черновик.
/// `autoDispose` убивает состояние при выходе с экрана.
final characterDraftProvider =
    NotifierProvider.family<CharacterDraftNotifier, CharacterDraft, Character?>(
      (Character? original) => CharacterDraftNotifier(original),
      isAutoDispose: true,
    );
