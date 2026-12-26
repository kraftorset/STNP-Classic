import { useState } from 'react';
import { KnownLanguage } from './LanguagesMenu';
import * as actions from '../../events/act';
import { expect, it, spyOn } from 'bun:test';
import { fireEvent, render, screen, waitFor } from '@testing-library/react';
import { storage } from 'common/storage';
import {
  DaysLeft,
  type Language,
  LanguagePicker,
  PreferenceLanguage,
  Translated,
  translateUk,
  translatePersonalityUk,
} from './language';
import uk from './uk.json';

function Example({
  serverLanguage = null,
  update,
}: {
  serverLanguage?: Language | null;
  update: (value: Language, legacy: boolean) => void;
}) {
  return (
    <PreferenceLanguage serverLanguage={serverLanguage} onChange={update}>
      <LanguagePicker />
      <span>
        <Translated text="Character Preview" />
      </span>
      <input defaultValue="Character" />
      <DaysLeft days={22} />
    </PreferenceLanguage>
  );
}

it('imports a legacy choice once and renders the saved server language on reopening', async () => {
  const read = spyOn(storage, 'get').mockResolvedValue('en');
  const requests: Array<[Language, boolean]> = [];
  let saved: Language | null = null;
  function Preferences() {
    const [language, setLanguage] = useState(saved);
    return (
      <Example
        serverLanguage={language}
        update={(next, legacy) => {
          requests.push([next, legacy]);
          saved = next;
          setLanguage(next);
        }}
      />
    );
  }

  try {
    const view = render(<Preferences />);
    await waitFor(() => expect(screen.getByText('Character Preview')).toBeTruthy());
    expect(requests).toEqual([['en', true]]);
    const input = screen.getByDisplayValue('Character');
    fireEvent.click(screen.getByText('УКР'));
    expect(screen.getByText('Попередній перегляд персонажа')).toBeTruthy();
    expect(screen.getByDisplayValue('Character')).toBe(input);
    expect(requests).toEqual([['en', true], ['uk', false]]);
    view.unmount();
    render(<Preferences />);
    expect(screen.getByText('Попередній перегляд персонажа')).toBeTruthy();
    expect(read).toHaveBeenCalledTimes(1);
  } finally {
    read.mockRestore();
  }
});

it('keeps parameters literal, preserves example links and falls back to English', () => {
  expect(translateUk('Delete ({#0})', '$&{#0}')).toBe('Видалити ($&{#0})');
  expect(translateUk('Unknown {#0}', 'Alice')).toBe('Unknown Alice');
  expect(translateUk('  Volume of\n   jukebox tracks.')).toBe(
    'Гучність музики в джукбоксі.',
  );
  const source = Object.keys(uk).find((k) =>
    k.startsWith('Requires a link ending'),
  )!;
  expect(translateUk(source.replace('{#0}', 'https://,'))).toContain(
    'https://',
  );
  expect(translateUk('constructor')).toBe('constructor');
});

it('has translations with matching placeholders and no script fragments', () => {
  for (const [source, text] of Object.entries(uk)) {
    expect(text.trim()).not.toBe('');
    expect(text).not.toContain('.split(');
    const markers = (value: string) => value.match(/\{#\d+\}/g)?.sort() ?? [];
    expect(markers(text)).toEqual(markers(source));
  }
});

it('does not import a late legacy response after the server confirms a choice', async () => {
  let resolve!: (language: string) => void;
  const read = spyOn(storage, 'get').mockReturnValue(
    new Promise<string>((done) => {
      resolve = done;
    }),
  );
  const requests: Array<[Language, boolean]> = [];
  const update = (next: Language, legacy: boolean) => requests.push([next, legacy]);
  try {
    const view = render(<Example update={update} />);
    fireEvent.click(screen.getByText('EN'));
    expect(requests).toEqual([['en', false]]);
    view.rerender(<Example serverLanguage="en" update={update} />);
    resolve('uk');
    await new Promise((done) => setTimeout(done, 0));
    expect(screen.getByText('Character Preview')).toBeTruthy();
    expect(requests).toEqual([['en', false]]);
  } finally {
    read.mockRestore();
  }
});

it('localizes a real menu action without translating the server value', () => {
  const send = spyOn(actions, 'sendAct');

  try {
    function Menu() {
      const [language, setLanguage] = useState<Language>('uk');
      return (
        <PreferenceLanguage serverLanguage={language} onChange={setLanguage}>
          <LanguagePicker />
        <KnownLanguage
          language={{
            name: 'Draconic',
            icon: 'common',
            description: 'Test',
            can_speak: true,
            can_understand: true,
          }}
        />
        </PreferenceLanguage>
      );
    }
    render(<Menu />);
    expect(screen.getByText(/Спільна мова ящеролюдей/)).toBeTruthy();
    fireEvent.click(screen.getByText('Забути'));
    expect(send).toHaveBeenCalledWith('remove_language', {
      language_name: 'Draconic',
    });
    fireEvent.click(screen.getByText('EN'));
    expect(screen.getByText('Test')).toBeTruthy();
    expect(screen.getByText('Forget')).toBeTruthy();
    expect(send).toHaveBeenCalledTimes(1);
  } finally {
    send.mockRestore();
  }
});

it('translates personality names, effects and the selected summary', () => {
  expect(translatePersonalityUk('Analytical')).toBe('Аналітичність');
  expect(translatePersonalityUk('Likes exercising')).toBe('Фізичні вправи тішать');
  expect(translatePersonalityUk('You are {#0}.', 'Сміливість')).toBe(
    'Ваші риси характеру — Сміливість.',
  );
});
