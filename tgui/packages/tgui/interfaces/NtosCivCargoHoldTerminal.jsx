import {
  Box,
  Button,
  Flex,
  LabeledList,
  NoticeBox,
  Section,
} from 'tgui-core/components';

import { useBackend } from '../backend';
import { NtosWindow } from '../layouts';
import { useUiText } from "../stnpPhase53";


export const NtosCivCargoHoldTerminal = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend();
  const { status_report, id_inserted, id_bounty_info, picking } = data;
  const in_text = 'Welcome valued employee.';
  const out_text = 'To begin, insert your ID into the console.';
  return (
    <NtosWindow width={580} height={375}>
      <NtosWindow.Content scrollable>
        <Flex>
          <Flex.Item grow>
            <NoticeBox color={!id_inserted ? 'default' : 'blue'}>
              {id_inserted ? in_text : out_text}
            </NoticeBox>
            <Section
              title={stnpText("Bounty Choice")}
              buttons={
                <Button
                  icon={id_bounty_info ? 'recycle' : 'pen'}
                  color={id_bounty_info ? 'green' : 'default'}
                  tooltip={id_bounty_info ? stnpText("Replace Bounty") : stnpText("New Bounty")}
                  disabled={!id_inserted}
                  onClick={() => act('bounty')}
                />
              }
            >
              <LabeledList>
                <LabeledList.Item label={stnpText("Cargo Report")}>
                  {status_report}
                </LabeledList.Item>
              </LabeledList>
            </Section>
            {picking ? <BountyPickBox /> : <BountyTextBox />}
          </Flex.Item>
        </Flex>
      </NtosWindow.Content>
    </NtosWindow>
  );
};

const BountyTextBox = (props) => {
  const stnpText = useUiText();
  const { data } = useBackend();
  const { id_bounty_info, id_bounty_value, id_bounty_num } = data;
  const na_text = 'N/A, please add a new bounty.';
  return (
    <Section title={stnpText("Bounty Info")}>
      <LabeledList>
        <LabeledList.Item label={stnpText("Description")}>
          {id_bounty_info ? id_bounty_info : na_text}
        </LabeledList.Item>
        <LabeledList.Item label={stnpText("Quantity")}>
          {id_bounty_info ? id_bounty_num : stnpText("N/A")}
        </LabeledList.Item>
        <LabeledList.Item label={stnpText("Value")}>
          {id_bounty_info ? id_bounty_value : stnpText("N/A")}
        </LabeledList.Item>
      </LabeledList>
    </Section>
  );
};

const BountyPickBox = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend();
  const { id_bounty_names, id_bounty_infos, id_bounty_values } = data;
  return (
    <Section title={stnpText("Please Select a Bounty:")} textAlign="center">
      <Flex width="100%" wrap>
        <Flex.Item shrink={0} grow={0.5}>
          <BountyPickButton
            bounty_name={id_bounty_names[0]}
            bounty_info={id_bounty_infos[0]}
            bounty_value={id_bounty_values[0]}
            pick_value={1}
            act={act}
          />
        </Flex.Item>
        <Flex.Item shrink={0} grow={0.5} px={1}>
          <BountyPickButton
            bounty_name={id_bounty_names[1]}
            bounty_info={id_bounty_infos[1]}
            bounty_value={id_bounty_values[1]}
            pick_value={2}
            act={act}
          />
        </Flex.Item>
        <Flex.Item shrink={0} grow={0.5}>
          <BountyPickButton
            bounty_name={id_bounty_names[2]}
            bounty_info={id_bounty_infos[2]}
            bounty_value={id_bounty_values[2]}
            pick_value={3}
            act={act}
          />
        </Flex.Item>
      </Flex>
    </Section>
  );
};

const BountyPickButton = (props) => {
  const stnpText = useUiText();
  return (
    <Button
      fluid
      color="green"
      onClick={() => props.act('pick', { value: props.pick_value })}
      style={{
        display: 'flex',
        textWrap: 'wrap',
        whiteSpace: 'normal',
        paddingLeft: '0',
        paddingRight: '0',
      }}
    >
      <Box>{props.bounty_name}</Box>
      <Box
        textAlign="left"
        color="black"
        backgroundColor="linen"
        lineHeight="1.2em"
        p={1}
      >
        {props.bounty_info}
      </Box>
      <Box>{stnpText("Payout: {#0} cr", props.bounty_value)}</Box>
    </Button>
  );
};
