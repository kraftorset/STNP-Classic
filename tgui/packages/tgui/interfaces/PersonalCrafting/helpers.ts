import { useInterfaceLanguage } from 'common/interfaceLanguage';
import type { BooleanLike } from 'tgui-core/react';
import { CATEGORY_ICONS_COOKING, CATEGORY_ICONS_CRAFTING } from './constants';
import { useUiText } from '../../stnpPhase52';
import type { AtomData, CraftingData, Recipe } from './types';

export function useCraftingText() {
  const language = useInterfaceLanguage();
  const text = useUiText();

  function itemName(item: Pick<AtomData, 'name' | 'name_uk'>) {
    return language === 'uk' ? item.name_uk || text(item.name) : item.name;
  }

  function amountLabel(amount: number, isReagent: boolean) {
    return text(isReagent ? '{#0}u' : '{#0}x', amount);
  }

  function recipeName(recipe: Recipe) {
    if (language === 'en' || !recipe.base_name || !recipe.result_amount) {
      return itemName(recipe);
    }
    const name = itemName({ name: recipe.base_name, name_uk: recipe.name_uk });
    return name + ' ' + amountLabel(recipe.result_amount, recipe.result_unit === 'u');
  }

  function materialLabel(atom: AtomData | undefined, amount = 1) {
    if (!atom) return '';
    const name = itemName(atom);
    return atom.is_reagent || amount > 1
      ? name + '\xa0' + amountLabel(amount, !!atom.is_reagent)
      : name;
  }

  return { itemName, recipeName, materialLabel };
}

export function findIcon(atom_id: number, data: CraftingData): string {
  let icon: string = data.icon_data[atom_id];
  if (!icon) {
    icon = `${data.mode ? 'cooking32x32' : 'crafting32x32'} a${atom_id}`;
  }

  return icon;
}

export function getFAIcon(category: string, mode: BooleanLike): string {
  const icons = mode ? CATEGORY_ICONS_COOKING : CATEGORY_ICONS_CRAFTING;
  return icons[category] || 'circle';
}

export function toggleArrayItem<T>(array: T[] | undefined, item: T): T[] {
  if (!array) return [item];
  return array.includes(item)
    ? array.filter((i) => i !== item)
    : [...array, item];
}
