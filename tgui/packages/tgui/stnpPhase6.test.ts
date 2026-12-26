import { expect, it } from 'bun:test';
import { translateUiText } from 'common/uiText';

import { cargoPackDescription, cargoPackName, searchForSupplies } from './interfaces/Cargo/helpers';
import type { Supply } from './interfaces/Cargo/types';
import { matchesUiText } from './stnpPhase6';
import ukrainian from './stnpPhase6.uk.json';

it('matches the same stock data in English and Ukrainian', () => {
  const category = 'Canisters & Materials';

  expect(matchesUiText(category, 'materials')).toBe(true);
  expect(matchesUiText(category, 'матеріали')).toBe(true);
  expect(matchesUiText(category, 'medical')).toBe(false);
  expect(matchesUiText(null, 'materials')).toBe(false);
});

it('keeps unknown text and substitutes cargo prices and cooldowns unchanged', () => {
  const source = 'Print Beacon for {#0} {#1} ({#2})';

  expect(translateUiText(ukrainian, 'en', source, 100, 'credits', 17))
    .toBe('Print Beacon for 100 credits (17)');
  expect(translateUiText(ukrainian, 'uk', source, 100, 'кредитів', 17))
    .toBe('Надрукувати маяк за 100 кредитів (17)');
  expect(translateUiText(ukrainian, 'uk', 'Engine A • #34')).toBe('Engine A • #34');
});

it('preserves every interpolation slot in the station interfaces', () => {
  const markers = (text: string) => (text.match(/\{#\d+\}/g) || []).sort();

  for (const [source, target] of Object.entries(ukrainian)) {
    expect(markers(target)).toEqual(markers(source));
  }
});

it('searches a templated import in both languages and retains the supply ID', () => {
  const itemName = "'Archangel' enclosed helmet";
  const pack: Supply = {
    id: '/datum/supply_pack/test',
    cost: 360,
    name: `${itemName} Single-Pack`,
    desc: `Contains one ${itemName}.`,
    access: false,
    contraband: false,
    contains: [],
    first_item_icon: null,
    first_item_icon_state: null,
    goody: true,
    small_item: true,
    subcategory: 'Sol Defense',
  };
  const inventory = [{ name: 'Company Imports', packs: [pack] }];

  expect(cargoPackName(pack.name, pack)).toBe('закритий шолом «Archangel» (1 шт.)');
  expect(cargoPackDescription(pack)).toBe('У пакунку 1 шт. · закритий шолом «Archangel».');
  for (const query of ['ENCLOSED HELMET', 'закритий шолом', 'корпоративний імпорт']) {
    expect(searchForSupplies(inventory, query)[0]).toBe(pack);
  }
});
