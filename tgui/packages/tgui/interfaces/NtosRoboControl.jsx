import {
  Box,
  Button,
  LabeledList,
  ProgressBar,
  Section,
  Stack,
  Tabs,
} from 'tgui-core/components';

import { useBackend, useSharedState } from '../backend';
import { NtosWindow } from '../layouts';
import { useUiText } from "../stnpPhase53";


const getMuleByRef = (mules, ref) => {
  return mules?.find((mule) => mule.mule_ref === ref);
};

export const NtosRoboControl = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend();
  const [tab_main, setTab_main] = useSharedState('tab_main', 1);
  const { bots, drones, id_owner, droneaccess, dronepingtypes } = data;

  return (
    <NtosWindow width={550} height={550}>
      <NtosWindow.Content scrollable>
        <Section title={stnpText("Robot Control Console")}>
          <LabeledList>
            <LabeledList.Item label={stnpText("ID Card")}>{id_owner}</LabeledList.Item>
            <LabeledList.Item label={stnpText("Bots In Range")}>
              {data.botcount}
            </LabeledList.Item>
          </LabeledList>
        </Section>
        <Stack.Item>
          <Tabs>
            <Tabs.Tab
              icon="robot"
              lineHeight="23px"
              selected={tab_main === 1}
              onClick={() => setTab_main(1)}
            >{stnpText("Bots")}</Tabs.Tab>
            <Tabs.Tab
              icon="hammer"
              lineHeight="23px"
              selected={tab_main === 2}
              onClick={() => setTab_main(2)}
            >{stnpText("Drones")}</Tabs.Tab>
          </Tabs>
        </Stack.Item>
        {tab_main === 1 && (
          <Stack.Item>
            <Section>
              <LabeledList>
                <LabeledList.Item label={stnpText("Bots in range")}>
                  {data.botcount}
                </LabeledList.Item>
              </LabeledList>
            </Section>
            {bots?.map((robot) => (
              <RobotInfo key={robot.bot_ref} robot={robot} />
            ))}
          </Stack.Item>
        )}
        {tab_main === 2 && (
          <Stack.Item grow>
            <Section>
              <Button
                icon="address-card"
                tooltip={stnpText("Grant/Remove Drone access to interact with machines and wires that would otherwise be deemed dangerous.")}
                color={droneaccess ? 'good' : 'bad'}
                onClick={() => act('changedroneaccess')}
              >
                {droneaccess ? stnpText("Grant Drone Access") : stnpText("Revoke Drone Access")}
              </Button>
              <Box my={1}>{stnpText("Drone Pings")}</Box>
              {dronepingtypes.map((ping_type) => (
                <Button
                  key={ping_type}
                  icon="bullhorn"
                  tooltip={stnpText("Issue a drone ping.")}
                  onClick={() => act('ping_drones', { ping_type })}
                >
                  {ping_type}
                </Button>
              ))}
            </Section>
            {drones?.map((drone) => (
              <DroneInfo key={drone.drone_ref} drone={drone} />
            ))}
          </Stack.Item>
        )}
      </NtosWindow.Content>
    </NtosWindow>
  );
};

export const RobotInfo = (props) => {
  const stnpText = useUiText();
  const { robot } = props;
  const { act, data } = useBackend();
  const mules = data.mules || [];
  // Get a mule object
  const mule = !!robot.mule_check && getMuleByRef(mules, robot.bot_ref);
  // Color based on type of a robot
  const color =
    robot.mule_check === 1 ? 'rgba(110, 75, 14, 1)' : 'rgba(74, 59, 140, 1)';
  return (
    <Section
      title={robot.name}
      style={{
        border: `4px solid ${color}`,
      }}
      buttons={
        mule && (
          <>
            <Button
              icon="play"
              tooltip={stnpText("Go to Destination.")}
              onClick={() =>
                act('go', {
                  robot: mule.mule_ref,
                })
              }
            />
            <Button
              icon="pause"
              tooltip={stnpText("Stop Moving.")}
              onClick={() =>
                act('stop', {
                  robot: mule.mule_ref,
                })
              }
            />
            <Button
              icon="home"
              tooltip={stnpText("Travel Home.")}
              tooltipPosition="bottom-start"
              onClick={() =>
                act('home', {
                  robot: mule.mule_ref,
                })
              }
            />
          </>
        )
      }
    >
      <Stack>
        <Stack.Item grow={1} basis={0}>
          <LabeledList>
            <LabeledList.Item label={stnpText("Model")}>{robot.model}</LabeledList.Item>
            <LabeledList.Item label={stnpText("Location")}>{robot.locat}</LabeledList.Item>
            <LabeledList.Item label={stnpText("Status")}>{robot.mode}</LabeledList.Item>
            {mule && (
              <>
                <LabeledList.Item label={stnpText("Bot ID")}>{mule.id}</LabeledList.Item>
                <LabeledList.Item label={stnpText("Loaded Cargo")}>
                  {mule.load || 'N/A'}
                </LabeledList.Item>
                <LabeledList.Item label={stnpText("Home")}>{mule.home}</LabeledList.Item>
                <LabeledList.Item label={stnpText("Destination")}>
                  {mule.dest || 'N/A'}
                </LabeledList.Item>
                <LabeledList.Item label={stnpText("Power")}>
                  <ProgressBar
                    value={mule.power}
                    minValue={0}
                    maxValue={100}
                    ranges={{
                      good: [60, Infinity],
                      average: [20, 60],
                      bad: [-Infinity, 20],
                    }}
                  />
                </LabeledList.Item>
              </>
            )}
          </LabeledList>
        </Stack.Item>
        <Stack.Item width="150px">
          {mule && (
            <>
              <Button
                fluid
                content={stnpText("Set Destination")}
                onClick={() =>
                  act('destination', {
                    robot: mule.mule_ref,
                  })
                }
              />
              <Button
                fluid
                content={stnpText("Set ID")}
                onClick={() =>
                  act('setid', {
                    robot: mule.mule_ref,
                  })
                }
              />
              <Button
                fluid
                content={stnpText("Set Home")}
                onClick={() =>
                  act('sethome', {
                    robot: mule.mule_ref,
                  })
                }
              />
              <Button
                fluid
                content={stnpText("Unload Cargo")}
                onClick={() =>
                  act('unload', {
                    robot: mule.mule_ref,
                  })
                }
              />
              <Button.Checkbox
                fluid
                content={stnpText("Auto Return")}
                checked={mule.autoReturn}
                onClick={() =>
                  act('autoret', {
                    robot: mule.mule_ref,
                  })
                }
              />
              <Button.Checkbox
                fluid
                content={stnpText("Auto Pickup")}
                checked={mule.autoPickup}
                onClick={() =>
                  act('autopick', {
                    robot: mule.mule_ref,
                  })
                }
              />
              <Button.Checkbox
                fluid
                content={stnpText("Delivery Report")}
                checked={mule.reportDelivery}
                onClick={() =>
                  act('report', {
                    robot: mule.mule_ref,
                  })
                }
              />
            </>
          )}
          {!mule && (
            <>
              <Button
                fluid
                content={stnpText("Stop Patrol")}
                onClick={() =>
                  act('patroloff', {
                    robot: robot.bot_ref,
                  })
                }
              />
              <Button
                fluid
                content={stnpText("Start Patrol")}
                onClick={() =>
                  act('patrolon', {
                    robot: robot.bot_ref,
                  })
                }
              />
              <Button
                fluid
                content={stnpText("Summon")}
                onClick={() =>
                  act('summon', {
                    robot: robot.bot_ref,
                  })
                }
              />
              <Button
                fluid
                content={stnpText("Eject PAi")}
                onClick={() =>
                  act('ejectpai', {
                    robot: robot.bot_ref,
                  })
                }
              />
            </>
          )}
        </Stack.Item>
      </Stack>
    </Section>
  );
};

export const DroneInfo = (props) => {
  const stnpText = useUiText();
  const { drone } = props;
  const { act, data } = useBackend();
  const color = 'rgba(74, 59, 140, 1)';

  return (
    <Section
      title={drone.name}
      style={{
        border: `4px solid ${color}`,
      }}
    >
      <Stack>
        <Stack.Item grow={1} basis={0}>
          <LabeledList>
            <LabeledList.Item label={stnpText("Status")}>
              <Box color={drone.status ? 'bad' : 'good'}>
                {drone.status ? stnpText("Not Responding") : stnpText("Nominal")}
              </Box>
            </LabeledList.Item>
          </LabeledList>
        </Stack.Item>
      </Stack>
    </Section>
  );
};
