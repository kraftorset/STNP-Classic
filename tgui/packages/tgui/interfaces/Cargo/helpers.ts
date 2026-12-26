import { matchesUiText, translateStationText } from '../../stnpPhase6';
import type { Supply, SupplyCategory } from './types';

/** Normalize the stock credit symbol while preserving custom currency labels. */
export function cargoCurrencyKey(currency: string) {
  const symbol = currency.trim();
  return symbol === 'cr' || symbol === 'кр.' ? ' cr' : currency;
}

const singlePack = ' Single-Pack';
const permitNotice = 'The gun will come with a permit pin installed.';

function singlePackItem(pack: Supply, name: string) {
  const item = pack.contains?.find((item) => item.name.toLowerCase() === name.toLowerCase());
  return item?.name_uk || translateStationText('uk', name);
}

export function cargoPackName(name: string, pack?: Supply) {
  if (pack?.name_uk) {
    return pack.name_uk;
  }
  const exact = translateStationText('uk', name);
  if (exact !== name || !name.endsWith(singlePack)) {
    return exact;
  }
  const itemName = name.slice(0, -singlePack.length);
  const label = pack
    ? singlePackItem(pack, itemName)
    : translateStationText('uk', itemName);
  return translateStationText('uk', '{#0} Single-Pack', label);
}

export function cargoPackDescription(pack: Supply) {
  if (pack.desc_uk) {
    return pack.desc_uk;
  }
  if (pack.desc === pack.name) {
    return cargoPackName(pack.name, pack);
  }
  const exact = translateStationText('uk', pack.desc);
  if (exact !== pack.desc || !pack.name.endsWith(singlePack)) {
    return exact;
  }
  const itemName = pack.name.slice(0, -singlePack.length);
  const defaultDescription = `Contains one ${itemName}.`;
  if (pack.desc !== defaultDescription && pack.desc !== `${defaultDescription} ${permitNotice}`) {
    return exact;
  }
  const translated = translateStationText('uk', 'Contains one {#0}.', singlePackItem(pack, itemName));
  return pack.desc === defaultDescription
    ? translated
    : `${translated} ${translateStationText('uk', permitNotice)}`;
}

/** Return the first page of bilingual matches, using the original pack data. */
export function searchForSupplies(
  supplies: SupplyCategory[],
  search: string,
): Supply[] {
  const query = search.trim().toLowerCase();

  return supplies.flatMap((category) =>
    category.packs.filter((pack) =>
      matchesUiText(category.name, query) ||
      matchesUiText(pack.subcategory, query) ||
      matchesUiText(pack.name, query) ||
      matchesUiText(pack.desc, query) ||
      cargoPackName(pack.name, pack).toLowerCase().includes(query) ||
      cargoPackDescription(pack).toLowerCase().includes(query),
    ),
  ).slice(0, 25);
}
