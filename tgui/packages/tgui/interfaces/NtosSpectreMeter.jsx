import { Box, Button, Icon, ProgressBar, Section } from 'tgui-core/components';

import { useBackend } from '../backend';
import { NtosWindow } from '../layouts';
import { useUiText } from "../stnpPhase53";


export const NtosSpectreMeter = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend();
  const { auto_mode, spook_value, on_cooldown } = data;
  return (
    <NtosWindow width={400} height={180}>
      <NtosWindow.Content>
        <Section title={stnpText("Spectre-Meter")}>
          <Box>
            <Button
              inline
              icon="cog"
              content={auto_mode ? stnpText("Auto") : stnpText("Manual")}
              onClick={() => act('toggle_mode')}
              selected={auto_mode}
              tooltip={stnpText("Toggle automatic scanning. Can be noisy")}
            />
            <Button
              inline
              icon="magnifying-glass"
              content={stnpText("Scan")}
              disabled={auto_mode || on_cooldown}
              tooltip={stnpText("Has cooldown of about 2 seconds")}
              onClick={() => act('manual_scan')}
            />
          </Box>
          <ProgressBar
            value={spook_value}
            maxValue={100}
            ranges={{
              good: [0, 33],
              average: [33, 66],
              bad: [66, 100],
              purple: [100, Infinity],
            }}
          >
            <Box
              lineHeight={1.6}
              fontSize={1.5}
              textAlign="center"
              fontFamily="Comic Sans MS"
              fluid
            >
              <Icon spin name="ghost" />
              {stnpText(" Spookiness: {#0}% ", spook_value)}
              <Icon spin name="ghost" />
            </Box>
          </ProgressBar>
        </Section>
      </NtosWindow.Content>
    </NtosWindow>
  );
};
