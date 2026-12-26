import {
  AnimatedNumber,
  Box,
  Button,
  LabeledList,
  Section,
} from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { useUiText } from '../stnpPhase6';

type Data = {
  points: number;
  pad: string;
  sending: BooleanLike;
  status_report: string;
};

export const CargoHoldTerminal = (props) => {
  const stationText = useUiText();
  const { act, data } = useBackend<Data>();
  const { points, pad, sending, status_report } = data;

  return (
    <Window width={600} height={230}>
      <Window.Content scrollable>
        <Section>
          <LabeledList>
            <LabeledList.Item label={stationText("Current Cargo Value")}>
              <Box inline bold>
                <AnimatedNumber value={Math.round(points)} />{stationText(" credits")}
              </Box>
            </LabeledList.Item>
          </LabeledList>
        </Section>
        <Section
          title={stationText("Cargo Pad")}
          buttons={
            <>
              <Button
                icon={'sync'}
                content={stationText("Recalculate Value")}
                disabled={!pad}
                onClick={() => act('recalc')}
              />
              <Button
                icon={sending ? 'times' : 'arrow-up'}
                content={sending ? stationText("Stop Sending") : stationText("Send Goods")}
                selected={sending}
                disabled={!pad}
                onClick={() => act(sending ? 'stop' : 'send')}
              />
            </>
          }
        >
          <LabeledList>
            <LabeledList.Item label={stationText("Status")} color={pad ? 'good' : 'bad'}>
              {pad ? stationText("Online") : stationText("Not Found")}
            </LabeledList.Item>
            <LabeledList.Item label={stationText("Cargo Report")}>
              {status_report && stationText(status_report)}
            </LabeledList.Item>
          </LabeledList>
        </Section>
      </Window.Content>
    </Window>
  );
};
