import { writeFile } from 'node:fs/promises';

const BASE = 'https://next.dnd.su';
const OUT = 'C:/Users/macsi/AppData/Local/Temp/opencode/srd_spells_raw.json';

const decode = (value) =>
  value
    .replace(/&nbsp;|&#160;/gi, ' ')
    .replace(/&quot;/gi, '"')
    .replace(/&#39;|&apos;/gi, "'")
    .replace(/&laquo;/gi, '«')
    .replace(/&raquo;/gi, '»')
    .replace(/&amp;/gi, '&')
    .replace(/&#(\d+);/g, (_, code) => String.fromCharCode(Number(code)));

const textOf = (html) =>
  decode(
    html
      .replace(/<br\s*\/?>/gi, '\n')
      .replace(/<\/p>/gi, '\n')
      .replace(/<[^>]+>/g, ''),
  )
    .replace(/\r/g, '')
    .replace(/[ \t]+/g, ' ')
    .replace(/\n{3,}/g, '\n\n')
    .trim();

const parseCard = (html) => {
  const block = html.match(
    /<div class="paper-1 card active card__group-classic card__category-spells[\s\S]*?<\/section>/,
  )?.[0];
  if (!block) return null;

  const title = decode(
    html.match(/data-copy="([^"]+)"/)?.[1] ?? html.match(/<h2 class="card-title"[\s\S]*?<\/h2>/)?.[0]?.replace(/<[^>]+>/g, '') ?? '',
  ).trim();

  const params = block.match(/<ul class='params card__article-body params-spells'>([\s\S]*?)<\/ul>/)?.[1] ?? '';
  const li = (name) =>
    textOf(params.match(new RegExp(`<li class='${name}'[^>]*>([\\s\\S]*?)<\\/li>`))?.[1] ?? '');

  const desc = textOf(
    block.match(/<div itemprop="description">([\s\S]*?)<\/div>/)?.[1] ?? '',
  );
  const higher = textOf(
    block.match(/<div itemprop='spell__higher-levels'>([\s\S]*?)<\/div>/)?.[1] ?? '',
  );

  return {
    title,
    srd: /title="Также находится в System Reference Document 5\.2\.1"/.test(block),
    schoolLevel: li('school_level'),
    castingTime: li('cast_time'),
    range: li('range'),
    components: li('components'),
    duration: li('duration'),
    classes: li('class'),
    subclasses: li('subclass'),
    desc,
    higher,
  };
};

// В SRD 5.2 эти заклинания переименованы, но на dnd.su остались под
// историческими именами и не несут плашку SRD.
const FORCE_LINKS = new Set([
  '/spells/10490-drawmijs-instant-summons',
  '/spells/10499-evards-black-tentacles',
  '/spells/10558-leomunds-secret-chest',
  '/spells/10559-leomunds-tiny-hut',
  '/spells/10575-melfs-acid-arrow',
  '/spells/10587-mordenkainens-faithful-hound',
  '/spells/10588-mordenkainens-magnificent-mansion',
  '/spells/10589-mordenkainens-private-sanctum',
  '/spells/10593-otilukes-freezing-sphere',
  '/spells/10594-otilukes-resilient-sphere',
  '/spells/10595-ottos-irresistible-dance',
  '/spells/10618-rarys-telepathic-bond',
  '/spells/10670-tashas-hideous-laughter',
  '/spells/10675-tensers-floating-disk',
  '/spells/10442-bigbys-hand',
  '/spells/10590-mordenkainens-sword',
  '/spells/10592-nystuls-magic-aura',
]);

const listHtml = await (await fetch(`${BASE}/spells/`, { headers: { 'User-Agent': 'Mozilla/5.0' } })).text();
const list = JSON.parse(listHtml.match(/window\.LIST\s*=\s*(\{[\s\S]*?\});/)[1]);
const cards = list.cards.filter((card) =>
  card.filter_source.some((source) => source === 301 || source === 311),
);
console.log(`Кандидатов: ${cards.length}`);

const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

const results = [];
let cursor = 0;
const workers = Array.from({ length: 2 }, async () => {
  for (;;) {
    const index = cursor++;
    if (index >= cards.length) return;
    const card = cards[index];
    let parsed = null;
    for (let attempt = 0; attempt < 4; attempt++) {
      try {
        const response = await fetch(`${BASE}${card.link}`, {
          headers: { 'User-Agent': 'Mozilla/5.0' },
        });
        if (!response.ok) throw new Error(`HTTP ${response.status}`);
        parsed = parseCard(await response.text());
        break;
      } catch (error) {
        if (attempt === 3) console.error(`${card.title}: ${error}`);
        else await sleep(800 * (attempt + 1));
      }
    }
    if (parsed?.srd || FORCE_LINKS.has(card.link)) {
      results.push({
        ...parsed,
        srd: true,
        english: card.title_en,
        link: card.link,
        level: card.level,
        school: card.school,
        ritual: Object.hasOwn(card.item_tags ?? {}, 'ritual'),
      });
    }
    await sleep(250);
    if (index % 50 === 0) console.log(`Обработано: ${index}`);
  }
});
await Promise.all(workers);

results.sort((a, b) => a.title.localeCompare(b.title, 'ru'));
await writeFile(OUT, JSON.stringify(results, null, 2), 'utf8');
console.log(`SRD 5.2.1: ${results.length} -> ${OUT}`);
