import { readFile } from 'node:fs/promises';

const raw = JSON.parse(
  await readFile('C:/Users/macsi/AppData/Local/Temp/opencode/srd_spells_raw.json', 'utf8'),
);
const alias = {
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
const norm = (value) =>
  (alias[value] ?? value).toLowerCase().replace(/[’']/g, '');

let url = 'https://api.open5e.com/v2/spells/?limit=100&document__key=srd-2024';
const open = [];
while (url) {
  const json = await (await fetch(url)).json();
  open.push(...json.results.map((spell) => spell.name));
  url = json.next;
}

const have = new Set(raw.map((spell) => norm(spell.english)));
const expected = new Set(open.map((name) => name.toLowerCase().replace(/[’']/g, '')));
console.log('Open5e:', open.length, 'dnd.su:', raw.length);
console.log('Нет в dnd.su:', open.filter((name) => !have.has(name.toLowerCase().replace(/[’']/g, ''))));
console.log('Лишние в dnd.su:', raw.filter((spell) => !expected.has(norm(spell.english))).map((spell) => spell.english));
