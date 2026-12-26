import { expect, it } from 'bun:test';
import { createSearch } from 'tgui-core/string';
import { textInBothLanguages } from './stnpPhase52';

it('matches translated stock labels and keeps the original lookup key', () => {
  const recipes = { Robotics: { ref: 'recipe-1' }, 'Player choice': { ref: 'recipe-2' } };
  const keys = Object.keys(recipes);
  const english = createSearch('robotics', textInBothLanguages);
  const ukrainian = createSearch('робот', textInBothLanguages);
  expect(keys.filter(english)).toEqual(['Robotics']);
  expect(keys.filter(ukrainian)).toEqual(['Robotics']);
  expect(recipes[keys.filter(ukrainian)[0]].ref).toBe('recipe-1');
  expect(textInBothLanguages('Player choice')).toBe('Player choice');
});
