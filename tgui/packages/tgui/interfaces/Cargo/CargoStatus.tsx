import {
  AnimatedNumber,
  Box,
  Button,
  LabeledList,
  Section,
} from 'tgui-core/components';
import { formatMoney } from 'tgui-core/format';

import { useBackend } from '../../backend';
import type { CargoData } from './types';
import { useUiText } from '../../stnpPhase6';

export function CargoStatus(props) {
  const stationText = useUiText();
  const { act, data } = useBackend<CargoData>();
  const {
    department,
    grocery,
    away,
    docked,
    loan,
    loan_dispatched,
    location,
    message,
    points,
    requestonly,
    can_send,
  } = data;

  return (
    <Section
      title={stationText(department)}
      buttons={
        <Box inline bold verticalAlign="middle">
          <AnimatedNumber
            value={points}
            format={(value) => formatMoney(value)}
          />
          {stationText(data.displayed_currency_full_name)}
        </Box>
      }
    >
      <LabeledList>
        <LabeledList.Item label={stationText("Shuttle")}>
          {docked && !requestonly && can_send ? (
            <Button
              color={grocery ? 'orange' : 'green'}
              tooltip={
                grocery
                  ? stationText("The kitchen is waiting for their grocery supply delivery!")
                  : ''
              }
              tooltipPosition="right"
              onClick={() => act('send')}
            >
              {location}
            </Button>
          ) : (
            String(location)
          )}
        </LabeledList.Item>
        <LabeledList.Item label={stationText("CentCom Message")}>{data.message_is_default ? stationText(message) : message}</LabeledList.Item>
        {!!loan && !requestonly && (
          <LabeledList.Item label={stationText("Loan")}>
            {!loan_dispatched ? (
              <Button disabled={!(away && docked)} onClick={() => act('loan')}>
                {stationText("Loan Shuttle")}
              </Button>
            ) : (
              <Box color="bad">{stationText("Loaned to Centcom")}</Box>
            )}
          </LabeledList.Item>
        )}
      </LabeledList>
    </Section>
  );
}
