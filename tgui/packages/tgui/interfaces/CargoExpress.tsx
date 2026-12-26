import {
  AnimatedNumber,
  Box,
  Button,
  Icon,
  LabeledList,
  NoticeBox,
  Section,
  Stack,
} from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { CargoCatalog } from './Cargo/CargoCatalog';
import { useUiText } from '../stnpPhase6';

type Data = {
  locked: BooleanLike;
  points: number;
  using_beacon: BooleanLike;
  beaconzone: string;
  beaconName: string;
  beaconError: BooleanLike;
  canBuyBeacon: BooleanLike;
  hasBeacon: BooleanLike;
  canBeacon: BooleanLike;
  printMsg: string;
  beaconCost?: number;
  beaconCurrency?: string;
  beaconPrintCooldown?: number | string;
  message: string;
};

export function CargoExpress(props) {
  const stationText = useUiText();
  const { data } = useBackend<Data>();
  const { beaconError, canBeacon, message, locked } = data;

  return (
    <Window width={600} height={700}>
      <Window.Content>
        {locked ? (
          <Section fill>
            <Stack fill vertical textAlign={'center'} justify={'center'}>
              <Stack.Item bold color={'red'}>
                <Icon mb={3} name={'lock'} size={7.5} />
                <br />
                {stationText("Swipe a Cargo Technician-level ID card to unlock this interface.")}
              </Stack.Item>
            </Stack>
          </Section>
        ) : (
          <Stack fill vertical g={0}>
            <NoticeBox color={beaconError || !canBeacon ? 'red' : 'blue'}>
              {stationText(message)}
            </NoticeBox>
            <Stack.Item grow>
              <CargoExpressContent />
            </Stack.Item>
          </Stack>
        )}
      </Window.Content>
    </Window>
  );
}

function CargoExpressContent(props) {
  const stationText = useUiText();
  const { act, data } = useBackend<Data>();
  const {
    hasBeacon,
    points,
    using_beacon,
    beaconzone,
    beaconName,
    canBuyBeacon,
    printMsg,
  } = data;

  return (
    <Stack fill vertical g={0}>
      <Stack.Item>
        <Section
          title={stationText("Cargo Express")}
          buttons={
            <Box inline bold verticalAlign={'middle'}>
              <AnimatedNumber value={Math.round(points)} />
              {stationText(" credits")}
            </Box>
          }
        >
          <LabeledList>
            <LabeledList.Item label={stationText("Landing Location")}>
              <Button selected={!using_beacon} onClick={() => act('LZCargo')}>
                {stationText("Cargo Bay")}
              </Button>
              <Button
                selected={using_beacon}
                disabled={!hasBeacon}
                tooltip={beaconzone}
                onClick={() => act('LZBeacon')}
              >
                {hasBeacon ? beaconName : stationText(beaconName)}
              </Button>
              <Button
                disabled={!canBuyBeacon}
                onClick={() => act('printBeacon')}
              >
                {data.beaconCost === undefined || data.beaconCurrency === undefined
                ? printMsg
                : data.beaconPrintCooldown
                  ? stationText(
                      "Print Beacon for {#0} {#1} ({#2})",
                      data.beaconCost,
                      stationText(data.beaconCurrency),
                      data.beaconPrintCooldown,
                    )
                  : stationText(
                      "Print Beacon for {#0} {#1}",
                      data.beaconCost,
                      stationText(data.beaconCurrency),
                    )}
              </Button>
            </LabeledList.Item>
          </LabeledList>
        </Section>
      </Stack.Item>
      <Stack.Item grow>
        <CargoCatalog express />
      </Stack.Item>
    </Stack>
  );
}
