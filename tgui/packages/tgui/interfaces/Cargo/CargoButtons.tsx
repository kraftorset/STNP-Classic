import { cargoCurrencyKey } from './helpers';
import { Box, Button } from 'tgui-core/components';
import { formatMoney } from 'tgui-core/format';

import { useBackend } from '../../backend';
import type { CargoData } from './types';
import { useUiText } from '../../stnpPhase6';

export function CargoCartButtons(props) {
  const stationText = useUiText();
  const { act, data } = useBackend<CargoData>();
  const { cart = [], requestonly, can_send, can_approve_requests, displayed_currency_name } = data;

  let total = 0;
  let amount = 0;
  for (let i = 0; i < cart.length; i++) {
    amount += cart[i].amount;
    total += cart[i].cost;
  }

  const canClear =
    !requestonly && !!can_send && !!can_approve_requests && cart.length > 0;

  return (
    <>
      <Box inline mx={1}>
        {amount === 0 && stationText('Cart is empty')}
        {amount === 1 && stationText('1 item')}
        {amount >= 2 && stationText('{#0} items', amount)}{' '}
        {total > 0 && `(${formatMoney(total)}${stationText(cargoCurrencyKey(displayed_currency_name))})`}
      </Box>

      <Button
        disabled={!canClear}
        icon="times"
        color="transparent"
        onClick={() => act('clear')}
      >
        {stationText("Clear")}
      </Button>
    </>
  );
}
