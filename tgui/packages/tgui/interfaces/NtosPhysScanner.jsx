import { Box, Section } from 'tgui-core/components';

import { useBackend } from '../backend';
import { NtosWindow } from '../layouts';
import { sanitizeText } from '../sanitize';
import { useUiText } from "../stnpPhase53";


export const NtosPhysScanner = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend();
  const { last_record } = data;
  const textHtml = {
    __html: sanitizeText(last_record),
  };
  return (
    <NtosWindow width={600} height={350}>
      <NtosWindow.Content scrollable>
        <Section>{stnpText("Tap something (right-click) with your tablet to use the physical scanner.")}</Section>
        <Section>
          <Box bold>{stnpText("LAST SAVED RESULT")}<br />
            <br />
          </Box>
          <Box
            style={{ whiteSpace: 'pre-line' }}
            dangerouslySetInnerHTML={textHtml}
          />
        </Section>
      </NtosWindow.Content>
    </NtosWindow>
  );
};
