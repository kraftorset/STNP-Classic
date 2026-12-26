import { createSearch, decodeHtmlEntities } from 'tgui-core/string';

import {
  translateJobUk,
  translateUk,
  usePreferenceLanguage,
} from '../../language';
import type { LoadoutCategory, LoadoutItem, LoadoutListInfo } from './base';
import asset from './loadout.uk.json';

type ItemText = {
  en: string;
  name?: string;
  desc?: string;
};

const catalog = asset as {
  items: Record<string, ItemText>;
  labels: Record<string, string>;
};

function normalize(text: string) {
  return text.trim().replace(/\s+/g, ' ').replace(/[’ʼ]/g, "'").toLowerCase();
}

function itemTranslation(item: LoadoutItem) {
  const entry = catalog.items[item.path];
  return entry && normalize(entry.en) === normalize(item.name)
    ? entry
    : undefined;
}

export function loadoutName(
  item: LoadoutItem,
  language: 'uk' | 'en',
  selection?: LoadoutListInfo,
) {
  const customName = selection && !Array.isArray(selection) && selection.name;
  if (customName) return customName;
  return (language === 'uk' && itemTranslation(item)?.name) || item.name;
}

export function loadoutDescription(
  item: LoadoutItem,
  language: 'uk' | 'en',
  selection?: LoadoutListInfo,
) {
  const customDesc =
    selection && !Array.isArray(selection) && selection.description;
  if (customDesc) return customDesc;
  const description = (language === 'uk' && itemTranslation(item)?.desc) || item.description;
  return description ? decodeHtmlEntities(description) : undefined;
}

export function loadoutLabel(source: string) {
  return Object.hasOwn(catalog.labels, source) ? catalog.labels[source] : source;
}

function ukrainianLabel(source: string) {
  const translated = loadoutLabel(source);
  return translated === source ? translateUk(source) : translated;
}

function ukrainianTooltip(source: string) {
  return source
    .split('\n')
    .map((line) => {
      const limit = line.match(/^\((\d+) allowed\)$/);
      if (limit) return `(Ліміт — ${limit[1]})`;
      const tier = line.match(/^Tier (\d+) Donator only$/);
      if (tier) return `Лише для донаторів рівня ${tier[1]}`;
      const [prefix, ...values] = line.split(': ');
      if (!values.length) return ukrainianLabel(line);
      const detail = values.join(': ');
      const localizedPrefix = ukrainianLabel(prefix);
      if (localizedPrefix === prefix) return ukrainianLabel(line);
      const translatedDetail = /^(Job Whitelist|Job Blacklist)$/.test(prefix)
        ? detail.split(', ').map((role) => translateJobUk(role)).join(', ')
        : prefix === 'Player Whitelist'
          ? detail
          : detail.split(', ').map(ukrainianLabel).join(', ');
      return `${localizedPrefix}: ${translatedDetail}`;
    })
    .join('\n');
}

export function useLoadoutLocalization() {
  const language = usePreferenceLanguage();
  return {
    label: language === 'uk' ? ukrainianLabel : (source: string) => source,
    tooltip: language === 'uk' ? ukrainianTooltip : (source: string) => source,
    name: (item: LoadoutItem, selection?: LoadoutListInfo) =>
      loadoutName(item, language, selection),
    description: (item: LoadoutItem, selection?: LoadoutListInfo) =>
      loadoutDescription(item, language, selection),
  };
}

export function searchLoadout(
  categories: LoadoutCategory[],
  query: string,
  includeTooltips = false,
) {
  const search = createSearch(normalize(query), (item: LoadoutItem) => {
    const uk = itemTranslation(item);
    const details = includeTooltips
      ? [
          item.description,
          uk?.desc,
          ...item.information.flatMap(({ tooltip }) => [
            tooltip,
            ukrainianTooltip(tooltip),
          ]),
        ]
      : [];
    return normalize([item.name, uk?.name, ...details].filter(Boolean).join('\n'));
  });
  return categories
    .flatMap(({ contents }) => contents)
    .filter(search)
    .sort((a, b) => a.name.localeCompare(b.name));
}
