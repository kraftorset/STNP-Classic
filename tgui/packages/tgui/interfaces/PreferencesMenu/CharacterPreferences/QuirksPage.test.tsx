import { expect, it, mock, spyOn } from 'bun:test';
import { fireEvent, render, screen } from '@testing-library/react';
import { type ReactNode, useContext, useState } from 'react';
import * as actions from '../../../events/act';
import { backendStateAtom, gameDataAtom, store } from '../../../events/store';
import {
  LanguagePicker,
  PreferenceLanguage,
  QuirkOptionLanguage,
  translateQuirkUk,
} from '../language';
import { FeatureDropdownInput } from '../preferences/features/dropdowns';
import dictionary from '../quirks.uk.json';
import { type CharacterPreferencesData, RandomSetting } from '../types';
import { ServerPrefs } from '../useServerPrefs';
// The feature registry uses Rspack's require.context; this fixture has no customization.
mock.module('../preferences/features', () => ({ features: {} }));
const { QuirkPersonalityPage } = await import('./QuirksPage');

function TestPreferenceLanguage({ children }: { children: ReactNode }) {
  const [language, setLanguage] = useState<'uk' | 'en'>('uk');
  return (
    <PreferenceLanguage serverLanguage={language} onChange={setLanguage}>
      {children}
    </PreferenceLanguage>
  );
}

function Example() {
  const defaults = useContext(ServerPrefs)!;
  return (
    <ServerPrefs.Provider
      value={{
        ...defaults,
        quirks: {
          ...defaults.quirks,
          quirk_info: {
            blood_deficiency: {
              name: 'Blood Deficiency',
              description: 'Your body can not produce enough blood to sustain itself.',
              icon: 'tint',
              customizable: false,
              value: -2,
            },
            unknown: {
              name: 'Untranslated Quirk',
              description: 'An unknown description.',
              icon: 'question',
              customizable: false,
              value: 0,
            },
          },
        },
      }}
    >
      <TestPreferenceLanguage>
        <LanguagePicker />
        <QuirkPersonalityPage />
      </TestPreferenceLanguage>
    </ServerPrefs.Provider>
  );
}

it('finds quirks in either language and keeps the original keys when selected', () => {
  const send = spyOn(actions, 'sendAct');
  const previousData = store.get(gameDataAtom);
  const data = {
    character_preferences: {
      non_contextual: { random_body: RandomSetting.Disabled },
    },
    // An old save can contain a name missing from the current catalog.
    selected_quirks: ['old_removed_quirk'],
    species_disallowed_quirks: [],
    quirks_balance: 0,
    positive_quirk_count: 0,
  };
  store.set(gameDataAtom, data);

  try {
    render(<Example />);
    expect(screen.getByText('Untranslated Quirk')).toBeTruthy();
    expect(screen.getByText('An unknown description.')).toBeTruthy();

    const search = screen.getByRole('textbox');
    fireEvent.input(search, { target: { value: 'Blood' } });
    expect(screen.queryByText('Untranslated Quirk')).toBeNull();
    expect(screen.getByText('Дефіцит крові')).toBeTruthy();

    fireEvent.click(screen.getByText('EN'));
    fireEvent.input(search, { target: { value: 'дефіцит' } });
    expect(screen.getByText('Blood Deficiency')).toBeTruthy();
    expect(screen.queryByText('Untranslated Quirk')).toBeNull();

    fireEvent.click(screen.getByText('УКР'));
    fireEvent.click(screen.getByText('Дефіцит крові'));
    expect(send).toHaveBeenCalledWith('give_quirk', {
      quirk: 'Blood Deficiency',
    });
    expect(store.get(backendStateAtom).data.selected_quirks).toEqual([
      'old_removed_quirk',
      'blood_deficiency',
    ]);

    fireEvent.click(screen.getByText('EN'));
    expect(screen.getByText('Blood Deficiency')).toBeTruthy();
    expect(store.get(backendStateAtom).data.selected_quirks).toContain('blood_deficiency');
    expect(send).toHaveBeenCalledTimes(1);
  } finally {
    send.mockRestore();
    store.set(gameDataAtom, previousData);
  }
});

it('formats a compatibility hint and retains numerical values in the quirk catalog', () => {
  expect(translateQuirkUk('This is incompatible with {#0}!', 'Дефіцит крові'))
    .toContain('Дефіцит крові');
  expect(translateQuirkUk('Shadow Energy Deficiency')).toBe(
    'Дефіцит тіньової енергії',
  );
  for (const [source, target] of Object.entries(dictionary)) {
    const tokens = (text: string) =>
      (text.match(/\{#\d+\}|[+-]?\d+%|\*[a-z]+/gi) ?? []).sort();
    expect(tokens(target)).toEqual(tokens(source));
  }
});

it('renders quirk customization choices in the active language and submits raw values', async () => {
  const select = mock((_value: string) => {});
  try {
    render(
      <TestPreferenceLanguage>
        <LanguagePicker />
        <QuirkOptionLanguage>
          <FeatureDropdownInput
            featureId="food_allergy"
            character_preferences={{} as CharacterPreferencesData}
            handleSetValue={select}
            value="Random"
            serverData={{ choices: ['Random', 'Dairy'] }}
          />
        </QuirkOptionLanguage>
      </TestPreferenceLanguage>,
    );

    fireEvent.click(screen.getByText('Випадково'));
    fireEvent.click(await screen.findByText('Молочні продукти'));
    expect(select).toHaveBeenCalledWith('Dairy');
    fireEvent.click(screen.getByText('EN'));
    expect(screen.getByText('Random', { selector: 'span' })).toBeTruthy();
  } finally {
  }
});
