import { expect, it } from 'bun:test';
import { translateUiText } from 'common/uiText';
import ukrainian from './stnpPhase53.uk.json';

it('localizes the Notepad confirmation around the unmodified filename', () => {
  const text = 'Do you want to save changes to {#0}?';
  const name = 'Save {#0}.TXT';
  expect(translateUiText(ukrainian, 'uk', text, name))
    .toBe('Зберегти зміни у файлі «Save {#0}.TXT»?');
  expect(translateUiText(ukrainian, 'en', text, name))
    .toBe('Do you want to save changes to Save {#0}.TXT?');
});

it('preserves every interpolation slot in translated PDA text', () => {
  const markers = (text: string) => (text.match(/\{#\d+\}/g) || []).sort();
  for (const [source, target] of Object.entries(ukrainian)) {
    expect(markers(target)).toEqual(markers(source));
  }
});
