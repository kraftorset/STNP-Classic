import { useMemo, useState } from 'react';
import {
  Box,
  Button,
  Input,
  Stack,
  Knob,
  LabeledControls,
  LabeledList,
  Section,
} from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { filterTracks, makeCatalog } from './Jukebox/catalog';

type Song = {
  name: string;
  length: string;
  beat: number | 'Unknown';
};

type Data = {
  active: BooleanLike;
  looping: BooleanLike;
  cooldown?: number;
  volume: number;
  track_selected: string | null;
  songs: Song[];
};

export const Jukebox = () => {
  const { act, data } = useBackend<Data>();
  const { active, cooldown = 0, looping, track_selected, volume, songs } = data;

  const [query, setQuery] = useState('');
  const catalog = useMemo(() => makeCatalog(songs), [songs]);
  const matches = filterTracks(catalog, query);
  const selectedTitle = catalog.find((song) => song.name === track_selected)?.title;
  const song_selected: Song | undefined = songs.find(
    (song) => song.name === track_selected,
  );

  return (
    <Window width={510} height={596}>
      <Window.Content>
        <Stack vertical fill>
          <Stack.Item>
            <Section
              title="Song Player"
              buttons={
                <>
                  <Button
                    icon={active ? 'pause' : 'play'}
                    disabled={!active && cooldown > 0}
                    content={active ? 'Stop' : cooldown > 0 ? `Wait ${cooldown}s` : 'Play'}
                    selected={active}
                    onClick={() => act('toggle')}
                  />
                  <Button.Checkbox
                    icon={'arrow-rotate-left'}
                    content="Repeat"
                    disabled={active}
                    checked={looping}
                    onClick={() => act('loop', { looping: !looping })}
                  />
                </>
              }
            >
              <LabeledList>
                <LabeledList.Item label="Track Selected">
                  {selectedTitle || 'Select a track below'}
                </LabeledList.Item>
                <LabeledList.Item label="Track Length">
                  {song_selected?.length || 'No Track Selected'}
                </LabeledList.Item>
                <LabeledList.Item label="Track Beat">
                  {song_selected?.beat ?? 'No Track Selected'}
                </LabeledList.Item>
              </LabeledList>
            </Section>
          </Stack.Item>
          <Stack.Item>
            <Section
              title={`Tracks (${matches.length}/${catalog.length})`}
              buttons={active && 'Stop playback to change tracks'}
            >
              <Stack>
                <Stack.Item grow>
                  <Input
                    fluid
                    placeholder="Search artist or track..."
                    value={query}
                    onChange={setQuery}
                  />
                </Stack.Item>
                <Stack.Item>
                  <Button icon="times" disabled={!query} onClick={() => setQuery('')}>
                    Clear
                  </Button>
                </Stack.Item>
              </Stack>
            </Section>
          </Stack.Item>
          <Stack.Item grow>
            <Section key={query} fill scrollable>
              {!matches.length && <Box color="label">No matching tracks.</Box>}
              {matches.map(({ name, title }) => (
                <Button
                  key={name}
                  fluid
                  ellipsis
                  textAlign="left"
                  tooltip={title}
                  selected={name === track_selected}
                  disabled={!!active}
                  onClick={() => act('select_track', { track: name })}
                >
                  {title}
                </Button>
              ))}
            </Section>
          </Stack.Item>
          <Stack.Item>
            <Section title="Machine Settings">
              <LabeledControls justify="center">
                <LabeledControls.Item label="Volume">
                  <Box position="relative">
                    <Knob
                      size={3.2}
                      color={volume >= 25 ? 'red' : 'green'}
                      value={volume}
                      unit="%"
                      minValue={0}
                      maxValue={50}
                      step={1}
                      stepPixelSize={1}
                      onChange={(e, value) =>
                        act('set_volume', {
                          volume: value,
                        })
                      }
                    />
                    <Button
                      fluid
                      position="absolute"
                      top="-2px"
                      right="-22px"
                      color="transparent"
                      icon="fast-backward"
                      onClick={() =>
                        act('set_volume', {
                          volume: 'min',
                        })
                      }
                    />
                    <Button
                      fluid
                      position="absolute"
                      top="16px"
                      right="-22px"
                      color="transparent"
                      icon="fast-forward"
                      onClick={() =>
                        act('set_volume', {
                          volume: 'max',
                        })
                      }
                    />
                    <Button
                      fluid
                      position="absolute"
                      top="34px"
                      right="-22px"
                      color="transparent"
                      icon="undo"
                      onClick={() =>
                        act('set_volume', {
                          volume: 'reset',
                        })
                      }
                    />
                  </Box>
                </LabeledControls.Item>
              </LabeledControls>
            </Section>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};
