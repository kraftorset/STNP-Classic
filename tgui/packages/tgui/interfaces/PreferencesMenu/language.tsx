import { type Language, legacyLanguageKey } from 'common/interfaceLanguage';
import { storage } from 'common/storage';
import { createUiText, formatUiText as format } from 'common/uiText';
import {
  createContext,
  type ReactNode,
  useContext,
  useEffect,
} from 'react';
import { Button } from 'tgui-core/components';
import descriptions from './languageDescriptions.uk.json';
import personalityText from './personality.uk.json';
import jobTranslations from './jobs.uk.json';
import quirkTranslations from './quirks.uk.json';
import ukrainian from './uk.json';

export type { Language } from 'common/interfaceLanguage';
const dictionary: Record<string, string> = ukrainian;
const LanguageContext = createContext<Language>('en');
const QuirkOptionText = createContext<PreferenceText | null>(null);
const ChangeLanguage = createContext<(value: Language) => void>(() => {});

// Translate UI literals only. Never run character data or action keys through this.
export type PreferenceText = (source: string, ...values: unknown[]) => string;

const english: PreferenceText = (source, ...values) => format(source, values);
export const translateUk: PreferenceText = (source, ...values) => {
  // Feature descriptions can contain line wraps and example URLs. The
  // catalog stores URLs as slots, just like template string expressions.
  const urls: string[] = [];
  const id = source
    .trim()
    .replace(/\s+/g, ' ')
    .replace(
      /https?:\/\/\S+/g,
      (url) => '{#' + (urls.push(url.replace(/,$/, '')) - 1) + '}',
    );
  if (!Object.prototype.hasOwnProperty.call(dictionary, id))
    return english(source, ...values);
  return format(dictionary[id], urls.length ? urls : values);
};

export function usePreferenceLanguage() {
  return useContext(LanguageContext);
}

export function usePreferenceText() {
  return useContext(LanguageContext) === 'uk' ? translateUk : english;
}

function catalogText(catalog: Record<string, string>): PreferenceText {
  return (source, ...values) => {
    const id = source.trim().replace(/\s+/g, ' ');
    const text = Object.prototype.hasOwnProperty.call(catalog, id)
      ? catalog[id]
      : source;
    return format(text, values);
  };
}

export const { useUiText: useInterfaceJobText } = createUiText(jobTranslations);

export const translateJobUk = catalogText(jobTranslations);
export const translateQuirkUk = catalogText(quirkTranslations);

export function useJobText() {
  return usePreferenceLanguage() === 'uk' ? translateJobUk : english;
}

export function useQuirkText() {
  return usePreferenceLanguage() === 'uk' ? translateQuirkUk : english;
}

export function QuirkOptionLanguage({ children }: { children: ReactNode }) {
  const quirkText = useQuirkText();
  const preferenceText = usePreferenceText();
  return (
    <QuirkOptionText.Provider
      value={(source) => {
        const translated = quirkText(source);
        return translated === source ? preferenceText(source) : translated;
      }}
    >
      {children}
    </QuirkOptionText.Provider>
  );
}

export function useQuirkOptionText() {
  const fallback = usePreferenceText();
  return useContext(QuirkOptionText) ?? fallback;
}

export function Translated({ text }: { text: string }) {
  const tr = usePreferenceText();
  return <>{tr(text)}</>;
}

export function PreferenceLanguage({
  children,
  serverLanguage,
  onChange,
}: {
  children: ReactNode;
  serverLanguage?: Language | null;
  onChange?: (language: Language, legacy: boolean) => void;
}) {
  useEffect(() => {
    if (serverLanguage !== null || !onChange) return;
    let mounted = true;
    storage
      .get(legacyLanguageKey)
      .then((saved) => {
        if (mounted) onChange(saved === 'en' ? 'en' : 'uk', true);
      })
      .catch(() => {});
    return () => {
      mounted = false;
    };
  }, [serverLanguage, onChange]);

  return (
    <ChangeLanguage.Provider value={(value) => onChange?.(value, false)}>
      <LanguageContext.Provider value={serverLanguage ?? 'uk'}>
        {children}
      </LanguageContext.Provider>
    </ChangeLanguage.Provider>
  );
}

export function LanguagePicker() {
  const language = useContext(LanguageContext);
  const select = useContext(ChangeLanguage);
  return (
    <>
      <Button
        selected={language === 'uk'}
        tooltip="Українська"
        onClick={() => select('uk')}
      >
        УКР
      </Button>
      <Button
        selected={language === 'en'}
        tooltip="English"
        onClick={() => select('en')}
      >
        EN
      </Button>
    </>
  );
}

export function DaysLeft({
  days,
  pluralOnly = false,
}: {
  days: number;
  pluralOnly?: boolean;
}) {
  const language = useContext(LanguageContext);
  if (language === 'en') {
    return (
      <>
        <b>{days}</b> {days === 1 && !pluralOnly ? 'day' : 'days'} left
      </>
    );
  }
  const last = days % 10;
  const teens = days % 100 >= 11 && days % 100 <= 14;
  const word = teens
    ? 'днів'
    : last === 1
      ? 'день'
      : last >= 2 && last <= 4
        ? 'дні'
        : 'днів';
  return (
    <>
      Залишилося <b>{days}</b> {word}
    </>
  );
}

export const translatePersonalityUk = catalogText(personalityText);

export function useLanguageDescription(name: string, original: string) {
  const labels: Record<string, string> = descriptions;
  return usePreferenceLanguage() === 'uk' && Object.hasOwn(labels, name)
    ? labels[name]
    : original;
}
