import { expect, it, mock } from 'bun:test';
import { createInterfaceLanguage } from './interfaceLanguage';
import { translateUiText } from './uiText';

it('updates subscribers without resetting or re-notifying on duplicate values', () => {
  const firstWindow = createInterfaceLanguage(null);
  const secondWindow = createInterfaceLanguage('en');
  const otherClient = createInterfaceLanguage('uk');
  const changed = mock();
  const unsubscribe = firstWindow.subscribe(changed);

  for (const window of [firstWindow, secondWindow]) window.update('en');
  firstWindow.update('en');
  firstWindow.update('unknown');
  expect(firstWindow.get()).toBe('en');
  expect(secondWindow.get()).toBe('en');
  expect(otherClient.get()).toBe('uk');
  expect(changed).toHaveBeenCalledTimes(1);

  unsubscribe();
  firstWindow.update('uk');
  expect(changed).toHaveBeenCalledTimes(1);
});

it('keeps English fallbacks and interpolates values after lookup', () => {
  const source = 'Send {#0} to {#1}';
  const catalog = { [source]: 'Кому: {#1}. Текст: {#0}' };
  expect(translateUiText(catalog, 'uk', source, '{#1}', 'Oleg'))
    .toBe('Кому: Oleg. Текст: {#1}');
  expect(translateUiText(catalog, 'en', source, '{#1}', 'Oleg'))
    .toBe('Send {#1} to Oleg');
  expect(translateUiText(catalog, 'uk', ' Unknown ')).toBe(' Unknown ');
  expect(translateUiText(catalog, 'uk', 'constructor')).toBe('constructor');
});
