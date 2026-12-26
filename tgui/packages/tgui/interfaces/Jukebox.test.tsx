import { expect, it, spyOn } from 'bun:test';
import { fireEvent, render, screen } from '@testing-library/react';
import * as actions from '../events/act';
import { gameDataAtom, store } from '../events/store';
import { Jukebox } from './Jukebox';
import { filterTracks, makeCatalog } from './Jukebox/catalog';

it('sorts naturally and searches by original or display name', () => {
  const list = makeCatalog([
    { name: 'Album 10' },
    { name: 'album 2' },
    { name: 'Kinuli' },
  ]);
  expect(filterTracks(list, 'ALBUM').map((item) => item.name)).toEqual([
    'album 2',
    'Album 10',
  ]);
  expect(filterTracks(list, 'кинули СКРЯ')[0].name).toBe('Kinuli');
  expect(filterTracks(list, 'kinuli')[0].title).toBe('Скрябін - Кинули');
});

it('keeps a newly uploaded song distinct from an existing alias', () => {
  const songs = makeCatalog([{ name: 'Kinuli' }, { name: 'Скрябін - Кинули' }]);
  expect(new Set(songs.map((song) => song.title)).size).toBe(2);
});

it('filters and clears the list and sends the original key', () => {
  const act = spyOn(actions, 'sendAct');
  try {
    store.set(gameDataAtom, {
      active: false,
      looping: false,
      volume: 10,
      track_selected: null,
      songs: [{ name: 'Kinuli' }, { name: 'Radiohead-Creep' }],
    });
    render(<Jukebox />);
    const input = screen.getByPlaceholderText('Search artist or track...');
    fireEvent.change(input, { target: { value: 'КИНУЛИ' } });
    expect(screen.queryByText('Radiohead - Creep')).toBeNull();
    fireEvent.click(screen.getByText('Скрябін - Кинули'));
    expect(act).toHaveBeenCalledWith('select_track', { track: 'Kinuli' });
    fireEvent.change(input, { target: { value: 'no-such-track' } });
    expect(screen.getByText('No matching tracks.')).toBeDefined();
    fireEvent.click(screen.getByText('Clear'));
    expect(screen.getByText('Radiohead - Creep')).toBeDefined();
  } finally {
    act.mockRestore();
  }
});

it('shows the remaining cooldown without blocking track selection', () => {
  store.set(gameDataAtom, {
    active: false,
    cooldown: 7,
    looping: false,
    volume: 30,
    track_selected: null,
    songs: [{ name: 'Radiohead-Creep' }],
  });
  render(<Jukebox />);
  expect(screen.getByText('Wait 7s')).toBeDefined();
  expect(screen.getByText('Radiohead - Creep')).toBeDefined();
});
