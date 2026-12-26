import {
  Box,
  Button,
  LabeledList,
  NoticeBox,
  ProgressBar,
  Section,
  Stack,
  Tabs,
} from 'tgui-core/components';

import { useBackend, useSharedState } from '../backend';
import { NtosWindow } from '../layouts';
import { useUiText } from "../stnpPhase53";


export const NtosCyborgRemoteMonitor = (props) => {
  return (
    <NtosWindow width={600} height={800}>
      <NtosWindow.Content>
        <NtosCyborgRemoteMonitorContent />
      </NtosWindow.Content>
    </NtosWindow>
  );
};

export const ProgressSwitch = (param) => {
  switch (param) {
    case -1:
      return '_';
    case 0:
      return 'Connecting';
    case 25:
      return 'Starting Transfer';
    case 50:
      return 'Downloading';
    case 75:
      return 'Downloading';
    case 100:
      return 'Formatting';
  }
};

export const NtosCyborgRemoteMonitorContent = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend();
  const [tab_main, setTab_main] = useSharedState('tab_main', 1);
  const { card, cyborgs = [], DL_progress } = data;
  const storedlog = data.borglog || [];

  if (!cyborgs.length) {
    return <NoticeBox>{stnpText("No cyborg units detected.")}</NoticeBox>;
  }

  return (
    <Stack fill vertical>
      <Stack.Item>
        <Tabs>
          <Tabs.Tab
            icon="robot"
            lineHeight="23px"
            selected={tab_main === 1}
            onClick={() => setTab_main(1)}
          >{stnpText("Cyborgs")}</Tabs.Tab>
          <Tabs.Tab
            icon="clipboard"
            lineHeight="23px"
            selected={tab_main === 2}
            onClick={() => setTab_main(2)}
          >{stnpText("Stored Log File")}</Tabs.Tab>
        </Tabs>
      </Stack.Item>
      {tab_main === 1 && (
        <>
          {!card && (
            <Stack.Item>
              <NoticeBox>{stnpText("Certain features require an ID card login.")}</NoticeBox>
            </Stack.Item>
          )}
          <Stack.Item grow={1}>
            <Section fill scrollable>
              {cyborgs.map((cyborg) => (
                <Section
                  key={cyborg.ref}
                  title={cyborg.name}
                  buttons={
                    <Button
                      icon="terminal"
                      content={stnpText("Send Message")}
                      color="blue"
                      disabled={!card}
                      onClick={() =>
                        act('messagebot', {
                          ref: cyborg.ref,
                        })
                      }
                    />
                  }
                >
                  <LabeledList>
                    <LabeledList.Item label={stnpText("Status")}>
                      <Box
                        color={
                          cyborg.status
                            ? 'bad'
                            : cyborg.locked_down
                              ? 'average'
                              : 'good'
                        }
                      >
                        {cyborg.status
                          ? stnpText("Not Responding")
                          : cyborg.locked_down
                            ? stnpText("Locked Down")
                            : cyborg.shell_discon
                              ? stnpText("Nominal/Disconnected")
                              : stnpText("Nominal")}
                      </Box>
                    </LabeledList.Item>
                    <LabeledList.Item label={stnpText("Condition")}>
                      <Box
                        color={
                          cyborg.integ <= 25
                            ? 'bad'
                            : cyborg.integ <= 75
                              ? 'average'
                              : 'good'
                        }
                      >
                        {cyborg.integ === 0
                          ? stnpText("Hard Fault")
                          : cyborg.integ <= 25
                            ? stnpText("Functionality Disrupted")
                            : cyborg.integ <= 75
                              ? stnpText("Functionality Impaired")
                              : stnpText("Operational")}
                      </Box>
                    </LabeledList.Item>
                    <LabeledList.Item label={stnpText("Charge")}>
                      <Box
                        color={
                          cyborg.charge <= 30
                            ? 'bad'
                            : cyborg.charge <= 70
                              ? 'average'
                              : 'good'
                        }
                      >
                        {typeof cyborg.charge === 'number'
                          ? `${cyborg.charge}%`
                          : stnpText("Not Found")}
                      </Box>
                    </LabeledList.Item>
                    <LabeledList.Item label={stnpText("Model")}>
                      {cyborg.module}
                    </LabeledList.Item>
                    <LabeledList.Item label={stnpText("Upgrades")}>
                      {cyborg.upgrades}
                    </LabeledList.Item>
                  </LabeledList>
                </Section>
              ))}
            </Section>
          </Stack.Item>
        </>
      )}
      {tab_main === 2 && (
        <>
          <Stack.Item>
            <Section>{stnpText("Scan a cyborg to download stored logs.")}<ProgressBar value={DL_progress / 100}>
                {ProgressSwitch(DL_progress)}
              </ProgressBar>
            </Section>
          </Stack.Item>
          <Stack.Item grow={1}>
            <Section fill scrollable backgroundColor="black">
              {storedlog.map((log) => (
                <Box mb={1} key={log} color="green">
                  {log}
                </Box>
              ))}
            </Section>
          </Stack.Item>
        </>
      )}
    </Stack>
  );
};
