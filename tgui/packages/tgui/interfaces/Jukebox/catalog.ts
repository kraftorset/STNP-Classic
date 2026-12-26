import aliases from './titles.json';
const titles: Record<string, string> = aliases;

const collator = new Intl.Collator('uk', {
  numeric: true,
  sensitivity: 'base',
  ignorePunctuation: true,
});

function normalize(value: string) {
  return value
    .toLowerCase()
    .replace(/['’ʼ]/g, '')
    .replace(/[\s_.,:()\[\]!?–—-]+/g, ' ')
    .trim();
}

// BYOND indexes songs by the original name. Never send the label as an ID.
export function makeCatalog(songs: { name: string }[]) {
  const keys = new Set(songs.map((song) => song.name));
  return songs
    .map(({ name }) => {
      const alias = Object.prototype.hasOwnProperty.call(titles, name) ? titles[name] : undefined;
      const title = alias && !keys.has(alias) ? alias : name;
      return { name, title, search: normalize(title + ' ' + name) };
    })
    .sort((a, b) => collator.compare(a.title, b.title) || a.name.localeCompare(b.name));
}

export function filterTracks(catalog: ReturnType<typeof makeCatalog>, query: string) {
  const words = normalize(query).split(' ');
  return catalog.filter(({ search }) => words.every((word) => search.includes(word)));
}
