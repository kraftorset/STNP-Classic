import { createUiText, translateUiText } from 'common/uiText';
import ukrainian from './ntosLabels.uk.json';

export const { useUiText: useNtosLabel } = createUiText(ukrainian);

export function ntosSearchLabel(source: string) {
  const uk = translateUiText(ukrainian, 'uk', source);
  return uk === source ? source : `${source}\n${uk}`;
}
