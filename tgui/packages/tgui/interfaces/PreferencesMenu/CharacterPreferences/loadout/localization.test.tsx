import { expect, it, spyOn } from 'bun:test';
import { fireEvent, render, screen } from '@testing-library/react';
import { useState } from 'react';

import * as actions from '../../../../events/act';
import { gameDataAtom, store } from '../../../../events/store';
import { LanguagePicker, PreferenceLanguage } from '../../language';
import type { LoadoutCategory, LoadoutItem } from './base';
import { ItemDisplay } from './ItemDisplay';
import { LoadoutModifyDimmer } from './ModifyPanel';
import {
  loadoutDescription,
  loadoutName,
  searchLoadout,
  useLoadoutLocalization,
} from './localization';

const beret: LoadoutItem = {
  path: '/obj/item/clothing/head/beret/black',
  name: 'Black beret',
  description: 'A beret, the mime’s favorite headwear.',
  group: 'Head',
  icon: null,
  icon_state: null,
  information: [],
  buttons: [],
  reskins: null,
  ckey_whitelist: null,
};

const unknown: LoadoutItem = { ...beret, path: '/obj/item/example', name: 'Example' };
const head: LoadoutCategory = {
  name: 'Head',
  category_icon: null,
  category_info: null,
  contents: [beret, unknown],
};

it('reads both languages in search and uses English for a missing or stale entry', () => {
  expect(loadoutName(beret, 'uk')).toBe('Чорний берет');
  expect(loadoutName(beret, 'en')).toBe('Black beret');
  expect(searchLoadout([head], 'ЧОРНИЙ БЕРЕТ')).toEqual([beret]);
  expect(searchLoadout([head], '  black beret ')).toEqual([beret]);
  expect(loadoutName(unknown, 'uk')).toBe('Example');
  expect(loadoutName({ ...beret, name: 'Changed on the server' }, 'uk')).toBe(
    'Changed on the server',
  );
  expect(loadoutDescription(beret, 'uk')).toContain('Берет');
  expect(loadoutDescription(beret, 'en')).toBe(beret.description);
});

it('preserves custom strings and accepts old selection entries without metadata', () => {
  const userText = 'Назва на замовлення';
  const selection = { name: userText, description: 'Текст автора' };
  expect(loadoutName(beret, 'uk', selection)).toBe(userText);
  expect(loadoutName(beret, 'en', selection)).toBe(userText);
  expect(loadoutDescription(beret, 'uk', selection)).toBe('Текст автора');
  expect(loadoutName(beret, 'uk', [])).toBe('Чорний берет');
});

function Example() {
  const [language, setLanguage] = useState<'uk' | 'en'>('uk');
  const [query, setQuery] = useState('чорний берет');
  return (
    <PreferenceLanguage serverLanguage={language} onChange={setLanguage}>
      <LanguagePicker />
      <input value={query} onChange={(event) => setQuery(event.target.value)} />
      <Results query={query} />
    </PreferenceLanguage>
  );
}

function Results({ query }: { query: string }) {
  const { name, label, tooltip } = useLoadoutLocalization();
  return (
    <section>
      <h2>{label(head.name)}</h2>
      <p>{tooltip('Job Whitelist: Cook')}</p>
      {searchLoadout([head], query).map((item) => (
        <div key={item.path}>
          <span>{name(item)}</span>
          <ItemDisplay item={item} active />
        </div>
      ))}
    </section>
  );
}

it('keeps search and equipped state across languages and sends the original path', () => {
  const send = spyOn(actions, 'sendAct');
  const previous = store.get(gameDataAtom);
  const selection = { [beret.path]: [] };
  const data = {
    character_preferences: {
      misc: {
        loadout_lists: { loadouts: ['Default', 'Weekday'], loadout: selection },
        loadout_index: 'Weekday',
      },
    },
  };
  store.set(gameDataAtom, data);
  try {
    render(<Example />);
    const search = screen.getByRole('textbox');
    expect(screen.getByText('Чорний берет')).toBeTruthy();
    expect(screen.getByText('Головні убори')).toBeTruthy();
    expect(screen.getByText('Дозволені професії: Кухар')).toBeTruthy();
    fireEvent.click(screen.getByText('EN'));
    expect(screen.getByText('Black beret')).toBeTruthy();
    expect(screen.getByRole('textbox')).toBe(search);
    expect((search as HTMLInputElement).value).toBe('чорний берет');
    expect(store.get(gameDataAtom)).toBe(data);
    expect(send).not.toHaveBeenCalled();

    fireEvent.change(search, { target: { value: 'Black beret' } });
    fireEvent.click(screen.getByText('УКР'));
    expect(screen.getByText('Чорний берет')).toBeTruthy();
    const itemCard = screen.getByText('Чорний берет').parentElement!;
    const button = itemCard.querySelector('.ImageButton__container')!;
    fireEvent.click(button);
    expect(send).toHaveBeenCalledWith('select_item', {
      path: beret.path,
      deselect: true,
    });
  } finally {
    send.mockRestore();
    store.set(gameDataAtom, previous);
  }
});

it('shows a localized style while sending its original reskin key', () => {
  const send = spyOn(actions, 'sendAct');
  const previous = store.get(gameDataAtom);
  const item: LoadoutItem = {
    ...beret,
    reskins: [
      { name: 'Black', tooltip: 'Black', skin_icon: null, skin_icon_state: 'black' },
      { name: 'Blue', tooltip: 'Blue', skin_icon: null, skin_icon_state: 'blue' },
    ],
  };
  store.set(gameDataAtom, {
    character_preferences: {
      misc: {
        loadout_lists: { loadouts: ['Default'], loadout: { [beret.path]: { reskin: 'Black' } } },
        loadout_index: 'Default',
      },
    },
  });
  try {
    render(
      <PreferenceLanguage serverLanguage="uk">
        <LoadoutModifyDimmer modifyItemDimmer={item} setModifyItemDimmer={() => {}} />
      </PreferenceLanguage>,
    );
    expect(screen.getByText('Чорний')).toBeTruthy();
    fireEvent.click(screen.getByText('Синій'));
    expect(send).toHaveBeenCalledWith('pass_to_loadout_item', {
      subaction: 'set_skin',
      path: beret.path,
      skin: 'Blue',
    });
  } finally {
    send.mockRestore();
    store.set(gameDataAtom, previous);
  }
});
