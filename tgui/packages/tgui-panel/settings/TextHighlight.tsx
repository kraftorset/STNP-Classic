import { useAtomValue } from 'jotai';
import { useMemo, useRef } from 'react';
import {
  Box,
  Button,
  ColorBox,
  Divider,
  Dropdown,
  Floating,
  Icon,
  Input,
  Knob,
  Section,
  Stack,
  TextArea,
} from 'tgui-core/components';
import { toFixed } from 'tgui-core/math';

import { chatRenderer } from '../chat/renderer';
import { characterProfilesAtom, currentCharacterAtom } from '../game/atoms';
import { WARN_AFTER_HIGHLIGHT_AMT } from './constants';
import { useHighlights } from './use-highlights';
import { useUiText } from "../stnpPhase51";


export function TextHighlightSettings(props) {
  const stnpText = useUiText();
  const {
    highlights: { highlightSettings },
    addHighlight,
  } = useHighlights();

  return (
    <Section fill scrollable height="250px">
      <Stack vertical>
        {highlightSettings.map((id, i) => (
          <TextHighlightSetting
            key={i}
            id={id}
            mb={i + 1 === highlightSettings.length ? 0 : '10px'}
          />
        ))}
        <Stack.Item>
          <Box>
            <Button
              color="transparent"
              icon="plus"
              onClick={() => addHighlight()}
            >{stnpText("Add Highlight Setting")}</Button>
            {highlightSettings.length >= WARN_AFTER_HIGHLIGHT_AMT && (
              <Box inline fontSize="0.9em" ml={1} color="red">
                <Icon mr={1} name="triangle-exclamation" />{stnpText("Large amounts of highlights can potentially cause performance issues!")}</Box>
            )}
          </Box>
        </Stack.Item>
      </Stack>
      <Divider />
      <Box>
        <Button icon="check" onClick={() => chatRenderer.rebuildChat()}>{stnpText("Apply now")}</Button>
        <Box inline fontSize="0.9em" ml={1} color="label">{stnpText("Can freeze the chat for a while.")}</Box>
      </Box>
    </Section>
  );
}

const HIGHLIGHT_SOUND_OPTIONS = [
  { label: 'Beep', value: 'sound/misc/highlight_sounds/Beep.ogg' },
  { label: 'Pillow Hit', value: 'sound/items/pillow/pillow_hit.ogg' },
  { label: 'Coin Flip', value: 'sound/items/coinflip.ogg' },
  { label: 'Pen Click', value: 'sound/items/pen_click.ogg' },
  { label: 'Rattling Keys', value: 'sound/items/rattling_keys.ogg' },
  { label: 'Honk!', value: 'sound/items/bikehorn.ogg' },
];

const oneCharacterRegex = /^(\[.*\]|\\.|.)$/;

function extractRegex(highlight: string): string | null {
  if (
    highlight.charAt(0) !== '/' ||
    highlight.charAt(highlight.length - 1) !== '/'
  ) {
    return null;
  }
  const expr = highlight.substring(1, highlight.length - 1);
  if (oneCharacterRegex.test(expr)) {
    return null;
  }
  return expr;
}

function TextHighlightSetting(props) {
  const stnpText = useUiText();
  const { id, ...rest } = props;
  const {
    highlights: { highlightSettingById },
    updateHighlight,
    removeHighlight,
  } = useHighlights();
  const {
    enabled,
    highlightColor,
    highlightText,
    highlightWholeMessage,
    matchWord,
    matchCase,
    playSound,
    soundFile,
    soundVolume,
    jobFilter,
    characterFilter,
  } = highlightSettingById[id];
  const currentCharacter = useAtomValue(currentCharacterAtom);
  const characterProfiles = useAtomValue(characterProfilesAtom);
  const jobsPopover = useRef<{ close: () => void }>(null);
  const jobCount = jobFilter.split(',').filter((str) => str.trim()).length;

  // Known characters plus any selected names no longer in the save slots,
  // so stale selections stay visible and can be unchecked
  const selectableCharacters = useMemo(() => {
    const known = new Set([...characterProfiles, ...characterFilter]);
    if (currentCharacter) {
      known.add(currentCharacter);
    }
    return [...known];
  }, [characterProfiles, characterFilter, currentCharacter]);

  function toggleCharacter(name: string): void {
    const draft = characterFilter.includes(name)
      ? characterFilter.filter((entry) => entry !== name)
      : [...characterFilter, name];
    updateHighlight({
      id,
      characterFilter: draft,
    });
  }

  const highlightRegex = useMemo(
    () => extractRegex(highlightText),
    [highlightText],
  );

  const isRegexValid = useMemo(() => {
    if (!highlightRegex) return true;
    try {
      new RegExp(highlightRegex, 'g');
      return true;
    } catch {
      return false;
    }
  }, [highlightRegex]);

  return (
    <Stack.Item {...rest}>
      <Stack mb={1} color="label" align="baseline">
        <Stack.Item grow>
          <Button.Checkbox
            checked={!!enabled}
            mr="5px"
            onClick={() =>
              updateHighlight({
                id,
                enabled: !enabled,
              })
            }
          >{stnpText("Enabled")}</Button.Checkbox>
        </Stack.Item>
        <Stack.Item>
          <Button.Checkbox
            checked={highlightWholeMessage}
            tooltip={stnpText("If this option is selected, the entire message will be highlighted in yellow.")}
            onClick={() =>
              updateHighlight({
                id,
                highlightWholeMessage: !highlightWholeMessage,
              })
            }
          >{stnpText("Whole Message")}</Button.Checkbox>
        </Stack.Item>
        <Stack.Item>
          <Button.Checkbox
            checked={matchWord}
            tooltipPosition="bottom-start"
            tooltip={stnpText("If this option is selected, only exact matches (no extra letters before or after) will trigger. Not compatible with punctuation. Overriden if regex is used.")}
            disabled={!!highlightRegex}
            onClick={() =>
              updateHighlight({
                id,
                matchWord: !matchWord,
              })
            }
          >{stnpText("Exact")}</Button.Checkbox>
        </Stack.Item>
        <Stack.Item>
          <Button.Checkbox
            tooltip={stnpText("If this option is selected, the highlight will be case-sensitive.")}
            checked={matchCase}
            onClick={() =>
              updateHighlight({
                id,
                matchCase: !matchCase,
              })
            }
          >{stnpText("Case")}</Button.Checkbox>
        </Stack.Item>

        <Stack.Item>
          <Button.Checkbox
            checked={!!playSound}
            tooltip={stnpText("If this option is selected, a sound will play when the highlight is triggered.")}
            onClick={() =>
              updateHighlight({
                id,
                playSound: !playSound,
              })
            }
          >{stnpText("Sound")}</Button.Checkbox>
        </Stack.Item>

        <Stack.Item>
          <Box>
            <Dropdown
              width="160px"
              options={HIGHLIGHT_SOUND_OPTIONS.map(({ label, value }) => ({
                displayText: stnpText(label),
                value,
              }))}
              selected={{
                displayText: stnpText(
                  HIGHLIGHT_SOUND_OPTIONS.find(
                    (option) => option.value === soundFile,
                  )?.label ?? 'Beep',
                ),
                value: soundFile,
              }}
              disabled={!playSound}
              onSelected={(value) => {
                if (!HIGHLIGHT_SOUND_OPTIONS.some((option) => option.value === value)) {
                  return;
                }
                updateHighlight({ id, soundFile: value });
              }}
            />
          </Box>
        </Stack.Item>

        <Stack.Item>
          <Knob
            minValue={0}
            maxValue={1}
            value={soundVolume}
            step={0.01}
            stepPixelSize={1}
            style={{
              opacity: playSound ? 1 : 0.45,
              pointerEvents: playSound ? 'auto' : 'none',
            }}
            format={(value) => `${toFixed(value * 100)}%`}
            onChange={(_event, value) => {
              if (!playSound) {
                return;
              }
              updateHighlight({
                id,
                soundVolume: value,
              });
            }}
          />
        </Stack.Item>

        <Stack.Item>
          <ColorBox mr={1} color={highlightColor} />
          <Input
            width="5em"
            monospace
            placeholder="#ffffff"
            value={highlightColor}
            onBlur={(value) =>
              updateHighlight({
                id,
                highlightColor: value,
              })
            }
          />
        </Stack.Item>
      </Stack>
      <Stack mb={1} color="label" align="baseline">
        <Stack.Item grow>
          <Floating
            placement="bottom-start"
            contentClasses="Dropdown__menu--wrapper"
            content={
              <div className="Dropdown__menu">
                {selectableCharacters.map((name) => (
                  <div key={name}>
                    <Button.Checkbox
                      checked={characterFilter.includes(name)}
                      onClick={() => toggleCharacter(name)}
                    >
                      {name}
                    </Button.Checkbox>
                  </div>
                ))}
                {selectableCharacters.length === 0 && (
                  <Box p={0.5} fontSize="0.9em" color="label">{stnpText("No known characters yet.")}<br />{stnpText("Join the game once to fill this list.")}</Box>
                )}
              </div>
            }
          >
            <Box inline>
              <Button color="transparent" icon="user">
                {characterFilter.length
                  ? stnpText("Characters: {#0}", characterFilter.length)
                  : stnpText("Characters: all")}
              </Button>
            </Box>
          </Floating>
          <Floating
            ref={jobsPopover}
            placement="bottom-start"
            contentClasses="Dropdown__menu--wrapper"
            contentStyles={{ width: '20em' }}
            content={
              <div className="Dropdown__menu">
                <Input
                  fluid
                  placeholder={stnpText("Job titles, e.g. (Captain, Assistant)")}
                  value={jobFilter}
                  onBlur={(value) =>
                    updateHighlight({
                      id,
                      jobFilter: value,
                    })
                  }
                  onEnter={(value) => {
                    updateHighlight({
                      id,
                      jobFilter: value,
                    });
                    jobsPopover.current?.close();
                  }}
                />
              </div>
            }
          >
            <Box inline>
              <Button color="transparent" icon="user-tag">
                {jobCount ? stnpText("Jobs: {#0}", jobCount) : stnpText("Jobs: all")}
              </Button>
            </Box>
          </Floating>
        </Stack.Item>
        <Stack.Item>
          <Button
            color="transparent"
            icon="times"
            onClick={() => removeHighlight(id)}
          >{stnpText("Delete")}</Button>
        </Stack.Item>
      </Stack>
      <TextArea
        fluid
        height="3em"
        value={highlightText}
        placeholder={stnpText("Put words to highlight here. Separate terms with commas, i.e. (term1, term2, term3)")}
        style={{ border: isRegexValid ? '' : '1px solid red' }}
        onBlur={(value) =>
          updateHighlight({
            id: id,
            highlightText: value,
          })
        }
      />
    </Stack.Item>
  );
}
