import {
  type Language,
  useInterfaceLanguage,
} from './interfaceLanguage';

type Catalog = Readonly<Record<string, string>>;

export function formatUiText(source: string, values: readonly unknown[]) {
  return source.replace(/\{#(\d+)\}/g, (marker, index) =>
    index < values.length ? String(values[index]) : marker,
  );
}

export function translateUiText(
  catalog: Catalog,
  language: Language,
  source: string,
  ...values: unknown[]
) {
  const id = source.trim().replace(/\s+/g, ' ');
  const translated = language === 'uk' && Object.prototype.hasOwnProperty.call(catalog, id)
    ? source.replace(/\S(?:[\s\S]*\S)?/, () => catalog[id])
    : source;
  return formatUiText(translated, values);
}

export function createUiText(catalog: Catalog) {
  function useUiText() {
    const language = useInterfaceLanguage();
    return (source: string, ...values: unknown[]) =>
      translateUiText(catalog, language, source, ...values);
  }

  return { useUiText };
}
