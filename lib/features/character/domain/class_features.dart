import 'dnd_class.dart';

/// Умение класса/подкласса из SRD 5.1.
///
/// Текст не копируется из dnd.su/PHB; это краткая структурированная запись
/// для отображения в листе персонажа. Источник правил — SRD 5.1.
class ClassFeature {
  const ClassFeature({
    required this.id,
    required this.name,
    required this.level,
    required this.description,
    this.subclassId,
  });

  final String id;
  final String name;
  final int level;
  final String description;

  /// `null` — умение базового класса; иначе id подкласса из [DndClasses].
  final String? subclassId;
}

abstract final class ClassFeatures {
  static List<ClassFeature> forClass(
    DndClass dndClass, {
    String? subclassId,
    required int level,
  }) {
    final List<ClassFeature> all =
        _byClass[dndClass.id] ?? const <ClassFeature>[];
    return all
        .where(
          (ClassFeature f) =>
              f.level <= level &&
              (f.subclassId == null || f.subclassId == subclassId),
        )
        .toList(growable: false);
  }

  static const Map<String, List<ClassFeature>>
  _byClass = <String, List<ClassFeature>>{
    'barbarian': <ClassFeature>[
      ClassFeature(
        id: 'barbarian_rage',
        name: 'Ярость',
        level: 1,
        description: 'Бонусным действием входишь в ярость. Пока в ярости: преимущество на проверки/спасброски СИЛ, бонус к урону СИЛ, сопротивление дробящему/колющему/рубящему урону. Ограничено числом использований.',
      ),
      ClassFeature(
        id: 'barbarian_unarmored_defense',
        name: 'Защита без доспехов',
        level: 1,
        description: 'КД без доспехов = 10 + мод. ЛОВ + мод. ТЕЛ. Щит можно использовать.',
      ),
      ClassFeature(
        id: 'barbarian_reckless_attack',
        name: 'Безрассудная атака',
        level: 2,
        description: 'В первый ход атаки можно атаковать безрассудно: преимущество на атаки СИЛ в ближнем бою, но атаки по тебе тоже с преимуществом до твоего следующего хода.',
      ),
      ClassFeature(
        id: 'barbarian_danger_sense',
        name: 'Чувство опасности',
        level: 2,
        description: 'Преимущество на спасброски ЛОВ от видимых эффектов, если не ослеплён/оглушён/недееспособен.',
      ),
      ClassFeature(
        id: 'barbarian_primal_path',
        name: 'Первобытный путь',
        level: 3,
        description: 'Выбираешь путь, дающий умения на 3, 6, 10 и 14 уровнях.',
      ),
      ClassFeature(
        id: 'barbarian_extra_attack',
        name: 'Дополнительная атака',
        level: 5,
        description: 'Атакуешь дважды действием Attack.',
      ),
      ClassFeature(
        id: 'barbarian_fast_movement',
        name: 'Быстрое передвижение',
        level: 5,
        description: 'Скорость +10 футов, если не надет тяжёлый доспех.',
      ),
      ClassFeature(
        id: 'barbarian_feral_instinct',
        name: 'Дикий инстинкт',
        level: 7,
        description: 'Преимущество на броски инициативы; можно действовать в первый ход, если войти в ярость.',
      ),
      ClassFeature(
        id: 'barbarian_brutal_critical',
        name: 'Жестокий критический удар',
        level: 9,
        description: 'Бросаешь дополнительную кость урона оружия при крите (на 9/13/17 — +1/+2/+3 кости).',
      ),
      ClassFeature(
        id: 'barbarian_relentless_rage',
        name: 'Неукротимая ярость',
        level: 11,
        description: 'Если ярость не закончилась и хиты упали до 0, спасбросок ТЕЛ Сл 10 сохраняет 1 хп (Сл растёт).',
      ),
      ClassFeature(
        id: 'barbarian_persistent_rage',
        name: 'Непрерывная ярость',
        level: 15,
        description: 'Ярость заканчивается только если ты теряешь сознание или завершаешь её бонусным действием.',
      ),
      ClassFeature(
        id: 'barbarian_indomitable_might',
        name: 'Несокрушимая мощь',
        level: 18,
        description: 'Если результат проверки СИЛ меньше значения СИЛ, можно использовать значение СИЛ.',
      ),
      ClassFeature(
        id: 'barbarian_primal_champion',
        name: 'Первобытный чемпион',
        level: 20,
        description: 'СИЛ и ТЕЛ увеличиваются на 4, максимум — 24.',
      ),
      // Berserker (SRD 5.1)
      ClassFeature(
        id: 'berserker_frenzy',
        name: 'Бешенство',
        level: 3,
        subclassId: 'berserker',
        description: 'В ярости можно совершать одну атаку оружием ближнего боя бонусным действием каждый ход; после ярости — 1 уровень истощения.',
      ),
      ClassFeature(
        id: 'berserker_mindless_rage',
        name: 'Безумная ярость',
        level: 6,
        subclassId: 'berserker',
        description: 'В ярости нельзя быть очарованным или испуганным; действующие эффекты приостанавливаются.',
      ),
      ClassFeature(
        id: 'berserker_intimidating_presence',
        name: 'Пугающее присутствие',
        level: 10,
        subclassId: 'berserker',
        description: 'Действием пугаешь существо в пределах 30 футов (спасбросок МДР), пока не выйдет из поля зрения.',
      ),
      ClassFeature(
        id: 'berserker_retaliation',
        name: 'Ответный удар',
        level: 14,
        subclassId: 'berserker',
        description: 'Реакцией совершаешь атаку оружием ближнего боя по существу, нанесшему тебе урон.',
      ),
    ],
    'fighter': <ClassFeature>[
      ClassFeature(
        id: 'fighter_fighting_style',
        name: 'Боевой стиль',
        level: 1,
        description: 'Выбираешь один боевой стиль из списка.',
      ),
      ClassFeature(
        id: 'fighter_second_wind',
        name: 'Второе дыхание',
        level: 1,
        description: 'Бонусным действием восстанавливаешь 1d10 + уровень воина хитов. Раз до короткого/длинного отдыха.',
      ),
      ClassFeature(
        id: 'fighter_action_surge',
        name: 'Всплеск действий',
        level: 2,
        description: 'Один раз в ход получаешь одно дополнительное действие. Раз до отдыха (два на 17 уровне).',
      ),
      ClassFeature(
        id: 'fighter_martial_archetype',
        name: 'Воинский архетип',
        level: 3,
        description:
            'Выбираешь архетип, дающий умения на 3, 7, 10, 15 и 18 уровнях.',
      ),
      ClassFeature(
        id: 'fighter_extra_attack',
        name: 'Дополнительная атака',
        level: 5,
        description: 'Атакуешь дважды (3 атаки на 11, 4 на 20).',
      ),
      ClassFeature(
        id: 'fighter_indomitable',
        name: 'Упорство',
        level: 9,
        description: 'Перебрасываешь проваленный спасбросок. Раз до отдыха (чаще на высоких уровнях).',
      ),
      ClassFeature(
        id: 'champion_improved_critical',
        name: 'Улучшенный критический удар',
        level: 3,
        subclassId: 'champion',
        description: 'Атаки оружием критуют на 19–20.',
      ),
      ClassFeature(
        id: 'champion_remarkable_athlete',
        name: 'Выдающийся атлет',
        level: 7,
        subclassId: 'champion',
        description: 'Добавляешь половину бонуса мастерства к проверкам СИЛ/ЛОВ/ТЕЛ без владения; дальность прыжка увеличена.',
      ),
      ClassFeature(
        id: 'champion_additional_style',
        name: 'Дополнительный боевой стиль',
        level: 10,
        subclassId: 'champion',
        description: 'Выбираешь второй боевой стиль.',
      ),
      ClassFeature(
        id: 'champion_superior_critical',
        name: 'Превосходный критический удар',
        level: 15,
        subclassId: 'champion',
        description: 'Атаки оружием критуют на 18–20.',
      ),
      ClassFeature(
        id: 'champion_survivor',
        name: 'Выживший',
        level: 18,
        subclassId: 'champion',
        description: 'В начале хода восстанавливаешь 5 + мод. ТЕЛ хитов, если хиты ниже половины и не равны 0.',
      ),
    ],
    'monk': <ClassFeature>[
      ClassFeature(
        id: 'monk_unarmored_defense',
        name: 'Защита без доспехов',
        level: 1,
        description: 'КД без доспехов и щита = 10 + мод. ЛОВ + мод. МДР.',
      ),
      ClassFeature(
        id: 'monk_martial_arts',
        name: 'Боевые искусства',
        level: 1,
        description: 'Используешь ЛОВ для атак монахским оружием/безоружных; кость урона растёт; бонусная безоружная атака.',
      ),
      ClassFeature(
        id: 'monk_ki',
        name: 'Ци',
        level: 2,
        description: 'Получаешь очки ци = уровень монаха; тратишь на Шквал ударов, Терпеливую оборону, Шаг ветра.',
      ),
      ClassFeature(
        id: 'monk_unarmored_movement',
        name: 'Передвижение без доспехов',
        level: 2,
        description: 'Скорость увеличивается, если нет доспехов и щита.',
      ),
      ClassFeature(
        id: 'monk_monastic_tradition',
        name: 'Монастырская традиция',
        level: 3,
        description:
            'Выбираешь традицию, дающую умения на 3, 6, 11 и 17 уровнях.',
      ),
      ClassFeature(
        id: 'monk_deflect_missiles',
        name: 'Отражение снарядов',
        level: 3,
        description: 'Реакцией уменьшаешь урон от дальнобойной атаки; при снижении до 0 можешь потратить 1 ци и бросить снаряд обратно.',
      ),
      ClassFeature(
        id: 'monk_extra_attack',
        name: 'Дополнительная атака',
        level: 5,
        description: 'Атакуешь дважды действием Attack.',
      ),
      ClassFeature(
        id: 'monk_stunning_strike',
        name: 'Ошеломляющий удар',
        level: 5,
        description: 'При попадании атакой ближнего боя можешь потратить 1 ци: цель делает спасбросок ТЕЛ или ошеломлена.',
      ),
      ClassFeature(
        id: 'monk_evasion',
        name: 'Уклонение',
        level: 7,
        description: 'При спасброске ЛОВ от эффекта с половинным уроном: успех — нет урона, провал — половина.',
      ),
      ClassFeature(
        id: 'open_hand_technique',
        name: 'Техника открытой ладони',
        level: 3,
        subclassId: 'open_hand',
        description: 'При попадании Шквалом ударов накладываешь один эффект: сбивание с ног, толчок или запрет реакций (спасбросок ЛОВ).',
      ),
      ClassFeature(
        id: 'open_hand_wholeness',
        name: 'Целостность тела',
        level: 6,
        subclassId: 'open_hand',
        description: 'Действием лечишь себя на 3 × уровень монаха. Раз до длинного отдыха.',
      ),
      ClassFeature(
        id: 'open_hand_tranquility',
        name: 'Умиротворение',
        level: 11,
        subclassId: 'open_hand',
        description: 'После длинного отдыха получаешь эффект sanctuary до следующего длинного отдыха (или до атаки).',
      ),
      ClassFeature(
        id: 'open_hand_quivering_palm',
        name: 'Дрожащая ладонь',
        level: 17,
        subclassId: 'open_hand',
        description: 'При попадании тратишь 3 ци, закладываешь вибрации; позже действием можешь свести хиты цели до 0 (спасбросок ТЕЛ).',
      ),
    ],
    'rogue': <ClassFeature>[
      ClassFeature(
        id: 'rogue_expertise',
        name: 'Компетентность',
        level: 1,
        description: 'Удваиваешь бонус мастерства для двух выбранных навыков/инструментов с владением.',
      ),
      ClassFeature(
        id: 'rogue_sneak_attack',
        name: 'Скрытая атака',
        level: 1,
        description: 'Раз в ход добавляешь дополнительный урон, если есть преимущество или союзник рядом с целью. Кость растёт с уровнем.',
      ),
      ClassFeature(
        id: 'rogue_thieves_cant',
        name: 'Воровской жаргон',
        level: 1,
        description: 'Знаешь воровской жаргон и знаки.',
      ),
      ClassFeature(
        id: 'rogue_cunning_action',
        name: 'Хитрое действие',
        level: 2,
        description: 'Бонусным действием можно Рывок, Отход или Засада.',
      ),
      ClassFeature(
        id: 'rogue_archetype',
        name: 'Плутовской архетип',
        level: 3,
        description:
            'Выбираешь архетип, дающий умения на 3, 9, 13 и 17 уровнях.',
      ),
      ClassFeature(
        id: 'rogue_uncanny_dodge',
        name: 'Невероятное уклонение',
        level: 5,
        description: 'Реакцией уменьшаешь урон от видимой атаки вдвое.',
      ),
      ClassFeature(
        id: 'rogue_evasion',
        name: 'Уклонение',
        level: 7,
        description: 'При спасброске ЛОВ от эффекта с половинным уроном: успех — нет урона, провал — половина.',
      ),
      ClassFeature(
        id: 'rogue_reliable_talent',
        name: 'Надёжный талант',
        level: 11,
        description:
            'Проверки характеристик с владением считаются не ниже 10 на d20.',
      ),
      ClassFeature(
        id: 'rogue_blindsense',
        name: 'Слепое чутьё',
        level: 14,
        description:
            'Чувствуешь скрытых/невидимых существ в 10 футах, если слышишь.',
      ),
      ClassFeature(
        id: 'rogue_slippery_mind',
        name: 'Скользкий ум',
        level: 15,
        description: 'Получаешь владение спасбросками МДР.',
      ),
      ClassFeature(
        id: 'rogue_elusive',
        name: 'Неуловимый',
        level: 18,
        description: 'По тебе нельзя получить преимущество на атаки, пока ты не недееспособен.',
      ),
      ClassFeature(
        id: 'rogue_stroke_of_luck',
        name: 'Удачный удар',
        level: 20,
        description: 'Если промахнулся атакой, можно превратить в попадание; или считать проверку как 20. Раз до отдыха.',
      ),
      ClassFeature(
        id: 'thief_fast_hands',
        name: 'Быстрые руки',
        level: 3,
        subclassId: 'thief',
        description: 'Бонусным действием Хитрого действия можно также Use an Object, Sleight of Hand или воровские инструменты.',
      ),
      ClassFeature(
        id: 'thief_second_story_work',
        name: 'Работа на высоте',
        level: 3,
        subclassId: 'thief',
        description: 'Лазание не стоит доп. движения; прыжок в длину с разбега увеличен на мод. ЛОВ футов.',
      ),
      ClassFeature(
        id: 'thief_supreme_sneak',
        name: 'Превосходная скрытность',
        level: 9,
        subclassId: 'thief',
        description: 'Преимущество на проверки Скрытности, если в ход двигаешься не более чем на половину скорости.',
      ),
      ClassFeature(
        id: 'thief_use_magic_device',
        name: 'Использование магических предметов',
        level: 13,
        subclassId: 'thief',
        description: 'Игнорируешь требования класса/расы/уровня при использовании магических предметов.',
      ),
      ClassFeature(
        id: 'thief_thiefs_reflexes',
        name: 'Рефлексы вора',
        level: 17,
        subclassId: 'thief',
        description: 'В первый раунд боя делаешь два хода: первый по инициативе, второй по инициативе минус 10.',
      ),
    ],
    'bard': <ClassFeature>[
      ClassFeature(
        id: 'bard_spellcasting',
        name: 'Заклинания барда',
        level: 1,
        description: 'Накладываешь заклинания барда, используя ХАР как характеристику каста.',
      ),
      ClassFeature(
        id: 'bard_bardic_inspiration',
        name: 'Вдохновение барда',
        level: 1,
        description: 'Даёшь союзнику кубик вдохновения: он добавляет его к проверке, атаке или спасброску.',
      ),
      ClassFeature(
        id: 'bard_expertise',
        name: 'Компетентность',
        level: 2,
        description: 'Удваиваешь бонус мастерства для двух выбранных навыков с владением.',
      ),
      ClassFeature(
        id: 'bard_song_of_rest',
        name: 'Песня отдыха',
        level: 3,
        description: 'Во время короткого или длинного отдыха даёшь союзникам временные хиты.',
      ),
      ClassFeature(
        id: 'bard_magical_secrets',
        name: 'Магические секреты',
        level: 10,
        description: 'Добавляешь заклинания из списков других классов.',
      ),
      ClassFeature(
        id: 'bard_capstone',
        name: 'Вершина мастерства',
        level: 20,
        description: 'Действием даёшь всем союзникам в пределах 30 футов кубик вдохновения; они восстанавливаются после короткого отдыха.',
      ),
      // 'light' — старый id Коллегии знаний, менять нельзя.
      ClassFeature(
        id: 'lore_bonus_proficiencies',
        name: 'Дополнительные владения',
        level: 3,
        subclassId: 'light',
        description: 'Получаешь владение тремя навыками по выбору.',
      ),
      ClassFeature(
        id: 'lore_cutting_words',
        name: 'Разящие слова',
        level: 3,
        subclassId: 'light',
        description: 'Реакцией наносишь психический урон существу, которое услышало тебя.',
      ),
      ClassFeature(
        id: 'lore_additional_magical_secrets',
        name: 'Дополнительные секреты',
        level: 6,
        subclassId: 'light',
        description: 'Учишься двум заклинаниям из любых списков.',
      ),
      ClassFeature(
        id: 'valor_martial_proficiency',
        name: 'Боевое владение',
        level: 3,
        subclassId: 'College_Valor',
        description:
            'Получаешь владение средними/тяжёлыми доспехами, щитами и оружием.',
      ),
      ClassFeature(
        id: 'valor_shield_of_faith',
        name: 'Щит веры',
        level: 3,
        subclassId: 'College_Valor',
        description: 'Бонусным действием даёшь союзнику бонус КД; можно перекинуть щит на другого.',
      ),
      ClassFeature(
        id: 'valor_extra_attack',
        name: 'Дополнительная атака',
        level: 6,
        subclassId: 'College_Valor',
        description: 'Атакуешь дважды действием Attack.',
      ),
    ],
    'cleric': <ClassFeature>[
      ClassFeature(
        id: 'cleric_spellcasting',
        name: 'Заклинания жреца',
        level: 1,
        description:
            'Готовит заклинания из списка жреца; МДР — характеристика каста.',
      ),
      ClassFeature(
        id: 'cleric_divine_domain',
        name: 'Божественный домен',
        level: 1,
        description: 'Выбираешь домен, дающий умения и заклинания на 1, 2, 6, 8 и 17 уровнях.',
      ),
      ClassFeature(
        id: 'cleric_turn_undead',
        name: 'Изгнание нежити',
        level: 2,
        description:
            'Действием заставляешь нежить рядом отступить; спасбросок МДР.',
      ),
      ClassFeature(
        id: 'cleric_channel_divinity',
        name: 'Канал божественности',
        level: 2,
        description:
            'Используешь доменное умение; восстанавливается после отдыха.',
      ),
      ClassFeature(
        id: 'cleric_destroy_undead',
        name: 'Уничтожение нежити',
        level: 5,
        description: 'Изгнанная нежить с низкими хитами уничтожается.',
      ),
      ClassFeature(
        id: 'life_preserve_life',
        name: 'Сохранение жизни',
        level: 1,
        subclassId: 'life',
        description: 'Лечение заклинаниями восстанавливает больше хитов.',
      ),
      ClassFeature(
        id: 'life_channel_life',
        name: 'Канал жизни',
        level: 2,
        subclassId: 'life',
        description: 'Действием лечишь ближайших союзников; восстанавливается после отдыха.',
      ),
      ClassFeature(
        id: 'light_light_domain_spells',
        name: 'Заклинания света',
        level: 1,
        subclassId: 'light',
        description: 'Добавляешь в список заклинаний домена свет и огонь.',
      ),
      ClassFeature(
        id: 'light_turn_undead',
        name: 'Свет против нежити',
        level: 2,
        subclassId: 'light',
        description: 'Изгнание нежити создаёт яркий свет вокруг тебя.',
      ),
    ],
    'druid': <ClassFeature>[
      ClassFeature(
        id: 'druid_spellcasting',
        name: 'Заклинания друида',
        level: 1,
        description: 'МДР — характеристика каста; заклинания готовятся после длинного отдыха.',
      ),
      ClassFeature(
        id: 'druid_druidic_circle',
        name: 'Круг друида',
        level: 2,
        description: 'Выбираешь круг, дающий умения на 2, 6, 10 и 14 уровнях.',
      ),
      ClassFeature(
        id: 'druid_wild_shape',
        name: 'Дикий облик',
        level: 2,
        description: 'Превращаешься в зверя; хиты и ячейки расходуются по правилам превращения.',
      ),
      ClassFeature(
        id: 'druid_combat_wildshape',
        name: 'Боевой облик',
        level: 5,
        description:
            'Можешь накладывать заклинания в диком облике на высоких уровнях.',
      ),
      ClassFeature(
        id: 'druid_timeless_body',
        name: 'Вневременное тело',
        level: 18,
        description: 'Медленнее стареешь и не нуждаешься в еде и пище.',
      ),
      ClassFeature(
        id: 'land_natural_recovery',
        name: 'Природное восстановление',
        level: 6,
        subclassId: 'land',
        description: 'Восстанавливаешь часть потраченных ячеек после короткого отдыха в родной местности.',
      ),
    ],
    'paladin': <ClassFeature>[
      ClassFeature(
        id: 'paladin_divine_sense',
        name: 'Божественное чутьё',
        level: 1,
        description: 'Ощущаешь зло и нежить в пределах 60 футов.',
      ),
      ClassFeature(
        id: 'paladin_layer_on_hands',
        name: 'Возложение рук',
        level: 1,
        description: 'Лечишь касанием; запас очков зависит от уровня.',
      ),
      ClassFeature(
        id: 'paladin_spellcasting',
        name: 'Заклинания паладина',
        level: 2,
        description: 'Накладываешь заклинания, ХАР — характеристика каста.',
      ),
      ClassFeature(
        id: 'paladin_divine_smite',
        name: 'Божественный удар',
        level: 2,
        description: 'Тратишь ячейку заклинания, чтобы добавить урон по врагу.',
      ),
      ClassFeature(
        id: 'paladin_extra_attack',
        name: 'Дополнительная атака',
        level: 5,
        description: 'Атакуешь дважды.',
      ),
      ClassFeature(
        id: 'paladin_aura_of_protection',
        name: 'Аура защиты',
        level: 6,
        description: 'Союзники рядом получают бонус к спасброскам.',
      ),
      ClassFeature(
        id: 'paladin_cleansing_touch',
        name: 'Очищающее касание',
        level: 10,
        description: 'Снимаешь состояния с союзника.',
      ),
      ClassFeature(
        id: 'devotion_sacred_weapon',
        name: 'Священное оружие',
        level: 3,
        subclassId: 'devotion',
        description: 'Добавляешь урон и защиту от зла своему оружию.',
      ),
      ClassFeature(
        id: 'ancients_natures_wrath',
        name: 'Гнев природы',
        level: 3,
        subclassId: 'ancients',
        description:
            'Перехватываешь атаку по союзнику и наносишь урон источнику.',
      ),
      ClassFeature(
        id: 'vengeance_vow_of_enmity',
        name: 'Клятва вражды',
        level: 3,
        subclassId: 'vengeance',
        description:
            'Помечаешь врага; союзники получают преимущество на атаки по нему.',
      ),
    ],
    'ranger': <ClassFeature>[
      ClassFeature(
        id: 'ranger_favored_enemy',
        name: 'Любимый враг',
        level: 1,
        description: 'Добавляешь урон по выбранному типу существ.',
      ),
      ClassFeature(
        id: 'ranger_natural_explorer',
        name: 'Природный следопыт',
        level: 1,
        description: 'Преимущество на проверки выживания и отслеживания в дикой местности.',
      ),
      ClassFeature(
        id: 'ranger_fighting_style',
        name: 'Боевой стиль',
        level: 2,
        description: 'Выбираешь один стиль боя.',
      ),
      ClassFeature(
        id: 'ranger_spellcasting',
        name: 'Заклинания следопыта',
        level: 2,
        description: 'МДР — характеристика каста.',
      ),
      ClassFeature(
        id: 'ranger_extra_attack',
        name: 'Дополнительная атака',
        level: 5,
        description: 'Атакуешь дважды.',
      ),
      ClassFeature(
        id: 'ranger_whisper_step',
        name: 'Тихий шаг',
        level: 7,
        description: 'Скрытно движешься даже в тяжёлом доспехе.',
      ),
      ClassFeature(
        id: 'hunter_hunters_prey',
        name: 'Добыча охотника',
        level: 3,
        subclassId: 'hunter',
        description: 'Выбираешь умение против одиночных или нескольких врагов.',
      ),
      ClassFeature(
        id: 'beast_master_companion',
        name: 'Питомец',
        level: 3,
        subclassId: 'beast_master',
        description: 'Получаешь звериного спутника, действующего в твоём ходу.',
      ),
    ],
    'sorcerer': <ClassFeature>[
      ClassFeature(
        id: 'sorcerer_spellcasting',
        name: 'Заклинания чародея',
        level: 1,
        description: 'ХАР — характеристика каста; число известных заклинаний ограничено.',
      ),
      ClassFeature(
        id: 'sorcerer_sorcery_points',
        name: 'Очки чародейства',
        level: 1,
        description: 'Тратишь очки на усиление или расширение заклинаний; восстанавливаются после длинного отдыха.',
      ),
      ClassFeature(
        id: 'sorcerer_metamagic',
        name: 'Метамагия',
        level: 3,
        description: 'Выбираешь варианты изменения заклинаний.',
      ),
      ClassFeature(
        id: 'sorcerer_font_of_magic',
        name: 'Источник магии',
        level: 20,
        description:
            'Восстанавливаешь очки чародейства после короткого отдыха.',
      ),
      ClassFeature(
        id: 'draconic_dragon_ancestor',
        name: 'Драконий предок',
        level: 1,
        subclassId: 'draconic',
        description: 'Дополнительные хиты, КД без доспехов и урон от стихии.',
      ),
      ClassFeature(
        id: 'wild_magic_surge',
        name: 'Всплеск дикой магии',
        level: 1,
        subclassId: 'wild_magic',
        description: 'При касте возможен непредсказуемый эффект.',
      ),
    ],
    'warlock': <ClassFeature>[
      ClassFeature(
        id: 'warlock_otherworldly_patron',
        name: 'Иной покровитель',
        level: 1,
        description: 'Выбираешь покровителя, дающего умения и расширенный список заклинаний.',
      ),
      ClassFeature(
        id: 'warlock_pact_magic',
        name: 'Договорная магия',
        level: 1,
        description: 'Несколько ячеек того же круга возвращаются после короткого отдыха.',
      ),
      ClassFeature(
        id: 'warlock_eldritch_invocations',
        name: 'Мистические призывы',
        level: 2,
        description: 'Выбираешь постоянные эффекты; число растёт с уровнем.',
      ),
      ClassFeature(
        id: 'warlock_pact_boon',
        name: 'Дар договора',
        level: 3,
        description: 'Выбираешь дар: цепь, тень, меч или тотем.',
      ),
      ClassFeature(
        id: 'warlock_mystic_arcanum',
        name: 'Мистическая тайна',
        level: 12,
        description: 'Раз в короткий отдых накладываешь любое заклинание 1–5 круга без ячейки.',
      ),
      ClassFeature(
        id: 'fiend_dark_ones_blessing',
        name: 'Благословение Тёмного',
        level: 1,
        subclassId: 'fiend',
        description: 'Получаешь временные хиты при победе над врагом.',
      ),
      ClassFeature(
        id: 'fiend_fiendish_resilience',
        name: 'Исчадическая стойкость',
        level: 10,
        subclassId: 'fiend',
        description: 'Сопротивление урону и бонус к урону заклинаний.',
      ),
    ],
    'wizard': <ClassFeature>[
      ClassFeature(
        id: 'wizard_spellcasting',
        name: 'Заклинания волшебника',
        level: 1,
        description:
            'ИНТ — характеристика каста; заклинания записываются в книгу.',
      ),
      ClassFeature(
        id: 'wizard_ritual_casting',
        name: 'Ритуальное колдовство',
        level: 1,
        description: 'Накладываешь ритуалы из книги без траты ячейки.',
      ),
      ClassFeature(
        id: 'wizard_arcane_tradition',
        name: 'Тайная традиция',
        level: 2,
        description: 'Выбираешь школу, дающую умения на 2, 6, 10 и 14 уровнях.',
      ),
      ClassFeature(
        id: 'wizard_cantrip_mastery',
        name: 'Мастерство заговоров',
        level: 18,
        description: 'Один заговор можно наложить бонусным действием.',
      ),
      ClassFeature(
        id: 'wizard_spell_mastery',
        name: 'Мастерство заклинаний',
        level: 20,
        description: 'Раз в короткий отдых меняешь две подготовленные ячейки.',
      ),
      ClassFeature(
        id: 'evocation_sculpt_spells',
        name: 'Лепка заклинаний',
        level: 2,
        subclassId: 'evocation',
        description: 'Исключаешь союзников из области своего заклинания.',
      ),
      ClassFeature(
        id: 'evocation_empowered_evocation',
        name: 'Усиленное воплощение',
        level: 10,
        subclassId: 'evocation',
        description: 'Перебрасываешь один кубик урона заклинания.',
      ),
    ],
  };
}
