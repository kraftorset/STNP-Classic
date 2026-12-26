import { BlockQuote, Section, Stack } from 'tgui-core/components';
import { useBackend } from '../../backend';
import { useUiText } from "../../stnpPhase52";

type HeaderInfo = {
  isTargetSelf: boolean;
  interactingWith: string;
  selfAttributes?: string[];
  theirAttributes?: string[];
};

export const InfoSection = () => {
  const stnpText = useUiText();
  const { data } = useBackend<HeaderInfo>();
  return (
    <Section title={data.interactingWith} fill>
      <Section fill scrollable>
        <Stack>
          <Stack.Item grow>
            <BlockQuote>{stnpText("You...")}<br />
              {(data.selfAttributes ?? []).map((attribute) => (
                <div key={attribute}>{attribute}<br /></div>
              ))}
            </BlockQuote>
          </Stack.Item>
          {!data.isTargetSelf && (
            <Stack.Item grow>
              <BlockQuote>{stnpText("They...")}<br />
                {(data.theirAttributes ?? []).map((attribute) => (
                  <div key={attribute}>{attribute}<br /></div>
                ))}
              </BlockQuote>
            </Stack.Item>
          )}
        </Stack>
      </Section>
    </Section>
  );
};
