import { useInterfaceLanguage } from 'common/interfaceLanguage';
import { cargoCurrencyKey, cargoPackName } from './helpers';
import { useState } from 'react';
import {
  Button,
  Icon,
  NoticeBox,
  RestrictedInput,
  Section,
  Stack,
  Table,
} from 'tgui-core/components';
import { formatMoney } from 'tgui-core/format';

import { useBackend } from '../../backend';
import type { CargoData } from './types';
import { useUiText } from '../../stnpPhase6';

export function CargoCart(props) {
  const stationText = useUiText();
  const { act, data } = useBackend<CargoData>();
  const { can_send, away, cart = [], docked, location } = data;

  const sendable = !!away && !!docked;

  return (
    <Stack fill vertical g={0}>
      <Stack.Item grow>
        <Section fill scrollable>
          <CheckoutItems />
        </Section>
      </Stack.Item>
      {cart.length > 0 && !!can_send && (
        <Stack.Item>
          <Section textAlign="right">
            <Stack fill align="center">
              <Stack.Item grow>
                {!sendable && (
                  <Icon mr={0.5} size={1.5} color="blue" name="toolbox" spin />
                )}
              </Stack.Item>
              <Stack.Item>
                <Button
                  color="green"
                  disabled={!sendable}
                  onClick={() => act('send')}
                  px={2}
                  py={1}
                  tooltip={sendable ? '' : stationText("Shuttle is at {#0}", location)}
                >
                  {stationText("Confirm the order")}
                </Button>
              </Stack.Item>
            </Stack>
          </Section>
        </Stack.Item>
      )}
    </Stack>
  );
}

function CheckoutItems(props) {
  const stationText = useUiText();
  const uk = useInterfaceLanguage() === 'uk';
  const { act, data } = useBackend<CargoData>();
  const { can_send, cart = [], max_order } = data;

  const [isValid, setIsValid] = useState(true);

  if (cart.length === 0) {
    return <NoticeBox>{stationText("Nothing in cart")}</NoticeBox>;
  }

  return (
    <Table>
      <Table.Row header color="gray">
        <Table.Cell collapsing>ID</Table.Cell>
        <Table.Cell>{stationText("Supply Type")}</Table.Cell>
        <Table.Cell>{stationText("Amount")}</Table.Cell>
        <Table.Cell collapsing />
        <Table.Cell collapsing textAlign="right">
          {stationText("Cost")}
        </Table.Cell>
      </Table.Row>

      {cart.map((entry) => (
        <Table.Row className="candystripe" key={entry.id}>
          <Table.Cell collapsing color="label">
            #{entry.id}
          </Table.Cell>
          <Table.Cell>{uk ? (entry.object_uk || cargoPackName(entry.object)) : entry.object}</Table.Cell>

          <Table.Cell width={11}>
            {can_send && entry.can_be_cancelled ? (
              <>
                <Button
                  icon="minus"
                  onClick={() => act('remove', { order_name: entry.object })}
                />
                <RestrictedInput
                  width={5}
                  minValue={0}
                  maxValue={max_order}
                  value={entry.amount}
                  onEnter={(value) =>
                    isValid &&
                    act('modify', {
                      order_name: entry.object,
                      amount: value,
                    })
                  }
                  onValidationChange={setIsValid}
                />
                <Button
                  icon="plus"
                  disabled={entry.amount >= max_order}
                  onClick={() =>
                    act('add_by_name', { order_name: entry.object })
                  }
                />
              </>
            ) : (
              <RestrictedInput width="40px" value={entry.amount} disabled />
            )}
          </Table.Cell>

          <Table.Cell collapsing color="average">
            {!!entry.paid && <b>{stationText("[Private x {#0}]", entry.amount)}</b>}
            {!!entry.dep_order && <b>{stationText("[Department x {#0}]", entry.amount)}</b>}
          </Table.Cell>

          <Table.Cell collapsing color="gold" textAlign="right">
            {formatMoney(entry.cost)}{stationText(cargoCurrencyKey(` ${entry.cost_type}`))}
          </Table.Cell>
        </Table.Row>
      ))}
    </Table>
  );
}
