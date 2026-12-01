import { readFile, writeFile } from 'node:fs/promises';

// Генератор общего файла заклинаний SRD 5.2.1.
// Вход: JSON, собранный tool/fetch_srd_spells.mjs с dnd.su.
// Выход: константы домена и данные каталога. Ручной правки не требуют.

const RAW = 'C:/Users/macsi/AppData/Local/Temp/opencode/srd_spells_raw.json';
const OUT_DART =
  'D:/KorandDev/DND_APP/lib/features/character/data/srd_spells.dart';
const OUT_SUBCLASS =
  'D:/KorandDev/DND_APP/lib/features/character/domain/subclass_spells.dart';

/// В SRD 5.2 заклинания переименованы, а dnd.su держит исторические имена.
/// Канонические имена Open5e (`srd-2024`) — источник id.
const ALIAS = {
  'Melf’s Acid Arrow': 'Acid Arrow',
  'Bigby’s Hand': 'Arcane Hand',
  'Mordenkainen’s Sword': 'Arcane Sword',
  'Nystul’s Magic Aura': "Arcanist's Magic Aura",
  'Evard’s Black Tentacles': 'Black Tentacles',
  'Mordenkainen’s Faithful Hound': 'Faithful Hound',
  'Tenser’s Floating Disk': 'Floating Disk',
  'Otiluke’s Freezing Sphere': 'Freezing Sphere',
  'Tasha’s Hideous Laughter': 'Hideous Laughter',
  'Drawmij’s Instant Summons': 'Instant Summons',
  'Otto’s Irresistible Dance': 'Irresistible Dance',
  'Mordenkainen’s Magnificent Mansion': 'Magnificent Mansion',
  'Mordenkainen’s Private Sanctum': 'Private Sanctum',
  'Otiluke’s Resilient Sphere': 'Resilient Sphere',
  'Leomund’s Secret Chest': 'Secret Chest',
  'Rary’s Telepathic Bond': 'Telepathic Bond',
  'Leomund’s Tiny Hut': 'Tiny Hut',
};

const CLASS_IDS = {
  'Артефактор': 'artificer',
  'Бард': 'bard',
  'Волшебник': 'wizard',
  'Друид': 'druid',
  'Жрец': 'cleric',
  'Колдун': 'warlock',
  'Паладин': 'paladin',
  'Следопыт': 'ranger',
  'Чародей': 'sorcerer',
};

const SCHOOLS = {
  'Воплощение': 'evocation',
  'Иллюзия': 'illusion',
  'Некромантия': 'necromancy',
  'Ограждение': 'abjuration',
  'Очарование': 'enchantment',
  'Преобразование': 'transmutation',
  'Призыв': 'conjuration',
  'Прорицание': 'divination',
};

/// dnd.su иногда пишет латинскую `c` вместо кириллической `с`.
const norm = (value) =>
  value.replace(/\[[^\]]*\]$/, '').replace(/c/g, 'с').replace(/\s+/g, ' ').trim();

/// dnd.su смешивает латинскую `C` и кириллическую `С` в компонентах.
const ruComponents = (value) => value.replace(/C(?=,|$|\s)/g, 'С');

/// В описаниях dnd.su между абзацами попадают одиночные пробелы и по 3+ \n.
const cleanText = (value) =>
  value
    .replace(/\r/g, '')
    .replace(/[ \t]+\n/g, '\n')
    .replace(/\n[ \t]+/g, '\n')
    .replace(/\n{3,}/g, '\n\n')
    .trim();

const dartString = (value) =>
  JSON.stringify(value.replace(/\$/g, '\\$').replace(/\r/g, ''));

const spellId = (english) =>
  (ALIAS[english] ?? english)
    .toLowerCase()
    .replace(/[’']/g, '')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-|-$/g, '');

const stripPrefix = (value, prefix) =>
  value.startsWith(prefix) ? value.slice(prefix.length).trim() : value.trim();

const raw = JSON.parse(await readFile(RAW, 'utf8'));

// Плётка SRD у dnd.su есть и у «Плети» (Thorn Whip), но в Open5e srd-2024
// её нет: оставляем ровно 339 заклинаний SRD 5.2.1.
const spells = raw
  .filter((spell) => spell.english !== 'Thorn Whip')
  .map((spell) => {
    const english = ALIAS[spell.english] ?? spell.english;
    const classLabels = stripPrefix(spell.classes, 'Классы:')
      .split(',')
      .map((value) => value.trim())
      .filter((value) => value.length > 0);
    const subclassLabels = stripPrefix(spell.subclasses, 'Подклассы:')
      .split(',')
      .map((value) => value.trim())
      .filter((value) => value.length > 0);

    return {
      id: spellId(spell.english),
      name: norm(spell.title),
      englishName: english,
      level: spell.level,
      school: SCHOOLS[spell.school],
      castingTime: stripPrefix(spell.castingTime, 'Время сотворения:'),
      range: stripPrefix(spell.range, 'Дистанция:').replace(/\?$/, ''),
      components: ruComponents(stripPrefix(spell.components, 'Компоненты:')),
      duration: stripPrefix(spell.duration, 'Длительность:'),
      concentration: /концентрац/i.test(spell.duration),
      ritual: spell.ritual,
      classIds: classLabels.map((label) => CLASS_IDS[label] ?? label),
      subclassLabels,
      description: cleanText(spell.desc),
      higherLevels: cleanText(spell.higher),
    };
  });

const duplicates = spells
  .map((spell) => spell.id)
  .filter((id, index, all) => all.indexOf(id) !== index);
if (duplicates.length > 0) throw new Error(`Дубли id: ${duplicates}`);
if (spells.length !== 339) throw new Error(`Ожидалось 339, получить ${spells.length}`);
if (spells.some((spell) => spell.school == null)) {
  throw new Error('Неизвестная школа');
}

/** @type {string[]} */
const lines = [];
lines.push('// СГЕНЕРИРОВАНО tool/build_srd_spells.mjs — руками не править.');
lines.push('// Источник: System Reference Document 5.2.1 (CC BY 4.0),');
lines.push('// русские тексты — dnd.su (раздел 5e24), сверка — Open5e `srd-2024`.');
lines.push('');
lines.push("import '../domain/spell.dart';");
lines.push('');
lines.push('/// Все 339 заклинаний и заговоров SRD 5.2.1 в одном месте.');
lines.push('const List<Spell> srdSpells = <Spell>[');
for (const spell of spells) {
  const classIds = spell.classIds.map(dartString).join(', ');
  const subclassLabels = spell.subclassLabels.map(dartString).join(', ');
  lines.push('  Spell(');
  lines.push(`    id: ${dartString(spell.id)},`);
  lines.push(`    name: ${dartString(spell.name)},`);
  lines.push(`    englishName: ${dartString(spell.englishName)},`);
  lines.push(`    level: ${spell.level},`);
  lines.push(`    school: SpellSchool.${spell.school},`);
  lines.push(`    castingTime: ${dartString(spell.castingTime)},`);
  lines.push(`    range: ${dartString(spell.range)},`);
  lines.push(`    components: ${dartString(spell.components)},`);
  lines.push(`    duration: ${dartString(spell.duration)},`);
  lines.push(`    concentration: ${spell.concentration},`);
  lines.push(`    ritual: ${spell.ritual},`);
  lines.push(`    classIds: <String>[${classIds}],`);
  lines.push(`    subclassLabels: <String>[${subclassLabels}],`);
  lines.push(`    description: ${dartString(spell.description)},`);
  lines.push(`    higherLevels: ${dartString(spell.higherLevels)},`);
  lines.push('  ),');
}
lines.push('];');
lines.push('');
await writeFile(OUT_DART, lines.join('\n'), 'utf8');

const SUBCLASS_SPELLS = [
  {
    key: 'cleric:life',
    spells: [
      ['Благословение', 3],
      ['Лечение ран', 3],
      ['Малое восстановление', 3],
      ['Подмога', 3],
      ['Оживление', 5],
      ['Множественное лечащее слово', 5],
      ['Аура жизни', 7],
      ['Защита от смерти', 7],
      ['Высшее восстановление', 9],
      ['Множественное лечение ран', 9],
    ],
  },
  {
    key: 'cleric:light',
    spells: [
      ['Видение невидимого', 3],
      ['Огненные ладони', 3],
      ['Огонь фей', 3],
      ['Палящий луч', 3],
      ['Дневной свет', 5],
      ['Огненный шар', 5],
      ['Магический глаз', 7],
      ['Огненная стена', 7],
      ['Наблюдение', 9],
      ['Небесный огонь', 9],
    ],
  },
  {
    key: 'warlock:fiend',
    spells: [
      ['Огненные ладони', 3],
      ['Приказ', 3],
      ['Палящий луч', 3],
      ['Внушение', 3],
      ['Огненный шар', 5],
      ['Зловонное облако', 5],
      ['Огненный щит', 7],
      ['Огненная стена', 7],
      ['Гейс', 9],
      ['Нашествие насекомых', 9],
    ],
  },
];

const titleToId = new Map(spells.map((spell) => [norm(spell.name), spell.id]));
/** @type {string[]} */
const subclassLines = [];
subclassLines.push('// СГЕНЕРИРОВАНО tool/build_srd_spells.mjs — руками не править.');
subclassLines.push('// Источник: dnd.su 5e24, таблицы заклинаний подклассов.');
subclassLines.push('');
subclassLines.push('/// Заклинания, всегда подготовленные подклассом.');
subclassLines.push('/// Не учитываются в лимите подготовленных заклинаний класса.');
subclassLines.push('class SubclassSpell {');
subclassLines.push('  const SubclassSpell(this.spellId, this.level);');
subclassLines.push('');
subclassLines.push('  final String spellId;');
subclassLines.push(
  '  /// Уровень персонажа, с которого заклинание доступно.',
);
subclassLines.push('  final int level;');
subclassLines.push('}');
subclassLines.push('');
subclassLines.push('abstract final class SubclassSpells {');
subclassLines.push('  /// Ключ — `classId:subclassId`.');
subclassLines.push(
  '  static const Map<String, List<SubclassSpell>> byClassAndSubclass =' +
    ' <String, List<SubclassSpell>>{',
);
for (const group of SUBCLASS_SPELLS) {
  subclassLines.push(`    ${dartString(group.key)}: <SubclassSpell>[`);
  for (const [title, level] of group.spells) {
    const id = titleToId.get(norm(title));
    if (id == null) throw new Error('Нет id для "$title"');
    subclassLines.push(`      SubclassSpell(${dartString(id)}, ${level}),`);
  }
  subclassLines.push('    ],');
}
subclassLines.push('  };');
subclassLines.push('}');
await writeFile(OUT_SUBCLASS, subclassLines.join('\n'), 'utf8');

console.log(`Готово: ${spells.length} заклинаний -> ${OUT_DART}`);
console.log(`Подклассы -> ${OUT_SUBCLASS}`);
