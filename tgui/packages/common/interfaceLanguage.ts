import { useSyncExternalStore } from 'react';

export type Language = 'uk' | 'en';

export function isLanguage(value: unknown): value is Language {
  return value === 'uk' || value === 'en';
}

export function createInterfaceLanguage(initial: unknown) {
  const listeners = new Set<() => void>();
  let language: Language = initial === 'en' ? 'en' : 'uk';

  return {
    get: () => language,
    subscribe(listener: () => void) {
      listeners.add(listener);
      return () => { listeners.delete(listener); };
    },
    update(value: unknown) {
      if (!isLanguage(value) || value === language) return;
      language = value;
      for (const listener of listeners) listener();
    },
  };
}

const initial = typeof document === 'undefined'
  ? undefined
  : document.getElementById('tgui:interfaceLanguage')?.getAttribute('content');

export const needsLegacyLanguage = initial === '';
const state = createInterfaceLanguage(initial);

export function setupInterfaceLanguage() {
  Byond.subscribeTo('stnp/interfaceLanguage', (payload: { language: unknown }) => {
    state.update(payload?.language);
  });
}

export function useInterfaceLanguage() {
  return useSyncExternalStore(state.subscribe, state.get);
}

export const getInterfaceLanguage = state.get;
export const legacyLanguageKey = 'stnp.preferences.language.v1';
