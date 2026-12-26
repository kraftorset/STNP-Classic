import { sendAct as act } from 'tgui/events/act';
import { Button, Dimmer, Section, Stack } from 'tgui-core/components';
import { useUiText } from "../../../stnpPhase53";


type NanopaintErrorDialogProps = {
  message: string;
};

export const NanopaintErrorDialog = (props: NanopaintErrorDialogProps) => {
  const stnpText = useUiText();
  const { message } = props;
  return (
    <Dimmer>
      <Section>
        <Stack vertical textAlign="center" align="center">
          <Stack.Item align="start" fontSize="16px">{stnpText("Error")}</Stack.Item>
          <Stack.Item>{message}</Stack.Item>
          <Stack.Item>
            <Stack fill justify="space-evenly">
              <Stack.Item>
                <Button onClick={() => act('closeDialog')}>{stnpText("OK")}</Button>
              </Stack.Item>
            </Stack>
          </Stack.Item>
        </Stack>
      </Section>
    </Dimmer>
  );
};
