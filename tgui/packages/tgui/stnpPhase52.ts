import { createUiText, translateUiText } from 'common/uiText';
import ukrainian from "./stnpPhase52.uk.json";

export const { useUiText } = createUiText(ukrainian);

export function textInBothLanguages(source: string) {
  const translated = translateUiText(ukrainian, 'uk', source);
  return translated === source ? source : `${source}\n${translated}`;
}
