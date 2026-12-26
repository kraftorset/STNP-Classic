import { useState } from 'react';
import {
  Box,
  Button,
  Divider,
  Input,
  NoticeBox,
  RestrictedInput,
  Section,
  Stack,
  Table,
  Tooltip,
} from 'tgui-core/components';

import { useBackend } from '../backend';
import { NtosWindow } from '../layouts';
import { useUiText } from "../stnpPhase53";
import { useUiText as useStationText } from "../stnpPhase6";


type Data = {
  name: string;
  owner_token: string;
  money: number;
  transaction_list: Transactions[];
  wanted_token: string;
};

type Transactions = {
  adjusted_money: number;
  reason: string;
};

export const NtosPay = (props) => {
  return (
    <NtosWindow width={495} height={655}>
      <NtosWindow.Content>
        <NtosPayContent />
      </NtosWindow.Content>
    </NtosWindow>
  );
};

export const NtosPayContent = (props) => {
  const stnpText = useUiText();
  const { data } = useBackend<Data>();
  const { name } = data;

  if (!name) {
    return (
      <NoticeBox>{stnpText("You need to insert your ID card into the card slot in order to use this application.")}</NoticeBox>
    );
  }

  return (
    <Stack fill vertical>
      <Stack.Item>
        <Introduction />
      </Stack.Item>
      <Stack.Item>
        <TransferSection />
      </Stack.Item>
      <Stack.Item grow>
        <TransactionHistory />
      </Stack.Item>
    </Stack>
  );
};

/** Displays the user's name and balance. */
const Introduction = (props) => {
  const stnpText = useUiText();
  const stationText = useStationText();
  const { data } = useBackend<Data>();
  const { name, owner_token, money } = data;
  return (
    <Section textAlign="center">
      <Table>
        <Table.Row>{stationText("Hi, {#0}.", name)}</Table.Row>
        <Table.Row>{stationText("Your pay token is {#0}.", owner_token)}</Table.Row>
        <Table.Row>{stnpText(money === 1 ? "Account balance: {#0} credit" : "Account balance: {#0} credits", money)}
        </Table.Row>
      </Table>
    </Section>
  );
};

/** Displays the transfer section. */
const TransferSection = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend<Data>();
  const { money, wanted_token } = data;

  const [token, setToken] = useState('');
  const [moneyToSend, setMoneyToSend] = useState(1);
  const [nameToToken, setNameToToken] = useState('');
  const [moneyToSendIsValid, setMoneyToSendIsValid] = useState(true);

  return (
    <Stack>
      <Stack.Item>
        <Section title={stnpText("Transfer Money")}>
          <Box>
            <Tooltip
              content={stnpText("Enter the pay token of the account you want to transfer credits to.")}
              position="top"
            >
              <Input
                placeholder={stnpText("Pay Token")}
                width="190px"
                onChange={setToken}
              />
            </Tooltip>
          </Box>
          <Tooltip
            content={stnpText("Enter amount of credits to transfer.")}
            position="top"
          >
            <RestrictedInput
              width="83px"
              minValue={1}
              maxValue={money}
              onChange={setMoneyToSend}
              onValidationChange={setMoneyToSendIsValid}
              value={moneyToSend}
            />
          </Tooltip>
          <Button
            disabled={!moneyToSendIsValid}
            onClick={() =>
              act('Transaction', {
                token: token,
                amount: moneyToSend,
              })
            }
          >{stnpText("Send credits")}</Button>
        </Section>
      </Stack.Item>
      <Stack.Item>
        <Section title={stnpText("Get Token")} width="270px" height="98px">
          <Box>
            <Input
              placeholder={stnpText("Full name of account.")}
              width="190px"
              onChange={setNameToToken}
            />
            <Button
              onClick={() =>
                act('GetPayToken', {
                  wanted_name: nameToToken,
                })
              }
            >{stnpText("Get it")}</Button>
          </Box>
          <Divider hidden />
          <Box nowrap>{wanted_token}</Box>
        </Section>
      </Stack.Item>
    </Stack>
  );
};

/** Displays the transaction history. */
const TransactionHistory = (props) => {
  const stnpText = useUiText();
  const { data } = useBackend<Data>();
  const { transaction_list = [] } = data;

  return (
    <Section fill title={stnpText("Transaction History")}>
      <Section fill scrollable title={<TableHeaders />}>
        <Table>
          {transaction_list.map((log, index) => (
            <Table.Row
              key={index}
              className="candystripe"
              color={log.adjusted_money < 1 ? 'red' : 'green'}
            >
              <Table.Cell width="100px">
                {log.adjusted_money > 1 ? '+' : ''}
                {log.adjusted_money}
              </Table.Cell>
              <Table.Cell textAlign="center">{log.reason}</Table.Cell>
            </Table.Row>
          ))}
        </Table>
      </Section>
    </Section>
  );
};

/** Renders a set of sticky headers */
const TableHeaders = (props) => {
  const stnpText = useUiText();
  return (
    <Table>
      <Table.Row>
        <Table.Cell color="label" width="100px">{stnpText("Amount")}</Table.Cell>
        <Table.Cell color="label" textAlign="center">{stnpText("Reason")}</Table.Cell>
      </Table.Row>
    </Table>
  );
};
