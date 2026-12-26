import { useInterfaceLanguage } from 'common/interfaceLanguage';
import { createUiText, translateUiText } from 'common/uiText';

import ukrainian from './stnpPhase6.uk.json';

export const { useUiText } = createUiText(ukrainian);

export function useStockItemName() {
  const language = useInterfaceLanguage();
  return (source: string, ukrainianName?: string) =>
    language === 'uk' && ukrainianName ? ukrainianName : source;
}

export function matchesUiText(source: string | null | undefined, lowerSearch: string) {
  return (
    source != null &&
    (source.toLowerCase().includes(lowerSearch) ||
      translateUiText(ukrainian, 'uk', source).toLowerCase().includes(lowerSearch))
  );
}

export function translateStationText(language: 'en' | 'uk', source: string, ...values: unknown[]) {
  return translateUiText(ukrainian, language, source, ...values);
}
