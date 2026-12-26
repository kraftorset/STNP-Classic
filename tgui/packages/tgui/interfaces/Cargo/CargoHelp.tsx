import { Box, NoticeBox, Section, Stack } from 'tgui-core/components';
import { useUiText } from '../../stnpPhase6';

const ORDER_TEXT = `Each department on the station will order crates from their own personal
        consoles. These orders are ENTIRELY FREE! They do not come out of
        cargo's budget, and rather put the consoles on cooldown. So
        here's where you come in: The ordered crates will show up on your
        supply console, and you need to deliver the crates to the orderers.
        You'll actually be paid the full value of the department crate on
        delivery if the crate was not tampered with, making the system a good
        source of income.`;

const DISPOSAL_TEXT = `In addition to MULEs and hand-deliveries, you can also make use of the
        disposals mailing system. Note that a break in the disposal piping could
        cause your package to be lost (this hardly ever happens), so this is not
        always the most secure ways to deliver something. You can wrap up a
        piece of paper and mail it the same way if you (or someone at the desk)
        wants to mail a letter.`;

export function CargoHelp(props) {
  const stationText = useUiText();
  return (
    <Stack fill vertical>
      <Stack.Item grow>
        <Section fill scrollable>
          <Section color="label" title={stationText("Department Orders")}>
            {stationText(ORDER_TEXT)}
            <br />
            <br />
            {stationText("Examine a department order crate to get specific details about where the crate needs to go.")}
          </Section>
          <Section title={stationText("MULEbots")}>
            <Box color="label">
              {stationText("MULEbots are slow but loyal delivery bots that will get crates delivered with minimal technician effort required. It is slow, though, and can be tampered with while en route.")}
            </Box>
            <br />
            <Box bold color="green">
              {stationText("Setting up a MULEbot is easy:")}
            </Box>
            <b>1.</b>{stationText(" Drag the crate you want to deliver next to the MULEbot.")}
            <br />
            <b>2.</b>{stationText(" Drag the crate on top of MULEbot. It should load on.")}
            <br />
            <b>3.</b>{stationText(" Open your PDA.")}
            <br />
            <b>4.</b>{stationText(" Click ")}<i>{stationText("Delivery Bot Control")}</i>.<br />
            <b>5.</b>{stationText(" Click ")}<i>{stationText("Scan for Active Bots")}</i>.<br />
            <b>6.</b>{stationText(" Choose your MULE.")}
            <br />
            <b>7.</b>{stationText(" Click on ")}<i>{stationText("Destination: (set)")}</i>.<br />
            <b>8.</b>{stationText(" Choose a destination and click OK.")}
            <br />
            <b>9.</b>{stationText(" Click ")}<i>{stationText("Proceed")}</i>.
          </Section>
          <Section title={stationText("Disposals Delivery System")}>
            <Box color="label">{stationText(DISPOSAL_TEXT)}</Box>
            <br />
            <Box bold color="green">
              {stationText("Using the Disposals Delivery System is even easier:")}
            </Box>
            <b>1.</b>{stationText(" Wrap your item/crate in packaging paper.")}
            <br />
            <b>2.</b>{stationText(" Use the destinations tagger to choose where to send it.")}
            <br />
            <b>3.</b>{stationText(" Tag the package.")}
            <br />
            <b>4.</b>{stationText(" Stick it on the conveyor and let the system handle it.")}
            <br />
          </Section>
        </Section>
      </Stack.Item>
      <Stack.Item>
        <NoticeBox textAlign="center" info mb={0}>
          {stationText("Pondering something not included here? When in doubt, ask the QM!")}
        </NoticeBox>
      </Stack.Item>
    </Stack>
  );
}
