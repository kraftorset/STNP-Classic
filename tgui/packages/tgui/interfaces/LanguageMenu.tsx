import {
  Box,
  Button,
  DmIcon,
  Icon,
  Section,
  Stack,
  Table,
  Tooltip,
} from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { useUiText } from "../stnpPhase51";


type Language = {
  name: string;
  desc: string;
  key: string | null; // the key used to speak the language
  is_default: BooleanLike; // the user's selected default language
  can_speak: BooleanLike; // mentally, we know how to speak it
  could_speak: BooleanLike; // physically, we are capable of speaking it
  can_understand: BooleanLike; // we can understand it regardless
  partial_understanding: number; // how much of the language we understand
  icon: string;
  icon_state: string;
};

type Data = {
  is_living: BooleanLike;
  admin_mode: BooleanLike;
  omnitongue: BooleanLike;
  languages: Language[];
};

type LanguageProps = {
  language: Language;
};

type LanguagePropsPassRest = LanguageProps & {
  [key: string]: any;
};

const LangSpeakIcon = (props: LanguagePropsPassRest) => {
  const { language, ...rest } = props;
  return (
    <Icon
      name="comment"
      color={
        language.could_speak
          ? language.can_speak
            ? 'good' // could speak and can speak
            : 'bad' // could speak but cannot speak
          : language.can_speak
            ? 'average' // could not speak but can speak
            : 'grey' // could not speak and cannot speak
      }
      {...rest}
    />
  );
};

const LangUnderstandIcon = (props: LanguageProps) => {
  const stnpText = useUiText();
  const { language } = props;
  if (!language.can_understand && language.partial_understanding > 0) {
    return (
      <Tooltip content={stnpText("You can only partially understand {#0}.", language.name)}>
        <Box
          inline
          style={{
            borderBottom: '2px dotted rgba(255, 255, 255, 0.8)',
          }}
        >
          {language.partial_understanding}%
        </Box>
      </Tooltip>
    );
  }
  return <Icon name="brain" color={language.can_understand ? 'good' : 'bad'} />;
};

const LanguageNameAndDesc = (props: LanguageProps) => {
  const { language } = props;
  return language.desc ? (
    <Tooltip content={language.desc} position="bottom-start">
      <Box
        inline
        style={{
          borderBottom: '2px dotted rgba(255, 255, 255, 0.8)',
        }}
      >
        {language.name}
      </Box>
    </Tooltip>
  ) : (
    <Box>{language.name}</Box>
  );
};

const LanguageRow = (props: LanguageProps) => {
  const stnpText = useUiText();
  const { act, data } = useBackend<Data>();
  const { is_living, admin_mode } = data;
  const { language } = props;

  return (
    <Table.Row className="candystripe">
      <Table.Cell verticalAlign="middle">
        {language.icon && language.icon_state ? (
          <Stack>
            <Stack.Item>
              <DmIcon icon={language.icon} icon_state={language.icon_state} />
            </Stack.Item>
            <Stack.Item>
              <LanguageNameAndDesc language={language} />
            </Stack.Item>
          </Stack>
        ) : (
          <LanguageNameAndDesc language={language} />
        )}
      </Table.Cell>
      <Table.Cell>
        {!language.could_speak ? (
          <Tooltip
            content={
              language.can_speak
                ? stnpText("Despite knowing how to speak {#0},\n              you are unable due to physical limitations\n              (usually, your tongue).", language.name)
                : stnpText("Even if you were to learn how to speak {#0},\n              you would be unable due to physical limitations\n              (usually, your tongue).", language.name)
            }
          >
            <LangSpeakIcon
              language={language}
              inline
              style={{
                borderBottom: '2px dotted rgba(255, 255, 255, 0.8)',
              }}
            />
          </Tooltip>
        ) : (
          <LangSpeakIcon language={language} />
        )}
      </Table.Cell>
      <Table.Cell>
        <LangUnderstandIcon language={language} />
      </Table.Cell>
      <Table.Cell>{language.key ? `,${language.key}` : stnpText("N/A")}</Table.Cell>
      {!!is_living && (
        <Table.Cell>
          <Button.Checkbox
            checked={language.is_default}
            color={
              language.is_default
                ? 'good'
                : language.could_speak && language.can_speak
                  ? 'grey'
                  : 'transparent'
            }
            onClick={() =>
              act('select_default', {
                language_name: language.name,
              })
            }
          />
        </Table.Cell>
      )}
      {!!admin_mode && (
        <Table.Cell>
          <Button
            disabled={language.can_speak && language.can_understand}
            onClick={() =>
              act('grant_language', {
                language_name: language.name,
              })
            }
          >{stnpText("Grant")}</Button>
          <Button
            disabled={!language.can_speak && !language.can_understand}
            onClick={() =>
              act('remove_language', {
                language_name: language.name,
              })
            }
          >{stnpText("Remove")}</Button>
        </Table.Cell>
      )}
    </Table.Row>
  );
};

const OmnitongueToggle = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend<Data>();
  const { omnitongue } = data;
  return (
    <Button
      tooltip={stnpText("If enabled, the mob's tongue will no longer prevent them\n        from speaking languages they are physically incapable of speaking.")}
      selected={omnitongue}
      onClick={() => act('toggle_omnitongue')}
    >
      {stnpText("Omnitongue {#0}", omnitongue ? 'Enabled' : 'Disabled')}
    </Button>
  );
};

export const LanguageMenu = (props) => {
  const stnpText = useUiText();
  const { data } = useBackend<Data>();
  const { admin_mode, is_living, languages } = data;

  // only show languages we can speak OR understand, UNLESS we're an admin
  // also, push all languages we can speak to the top, then all languagse we can only understand, then alphabetize
  const shown_languages = languages
    .filter(
      (language) =>
        admin_mode ||
        language.can_speak ||
        language.can_understand ||
        language.partial_understanding > 0,
    )
    .sort(
      (a, b) =>
        ((a.can_speak ? 1 : 0) - (b.can_speak ? 1 : 0)) * -2 +
        (a.name > b.name ? 1 : 0),
    );

  return (
    <Window
      title={stnpText("Language Menu")}
      width={admin_mode ? 700 : 500}
      height={Math.min(
        shown_languages.length * 25 + (admin_mode ? 100 : 70),
        500,
      )}
    >
      <Window.Content>
        <Section
          scrollable
          title={admin_mode ? <i>{stnpText("- Admin Mode -")}</i> : null}
          buttons={admin_mode ? <OmnitongueToggle /> : null}
          fill
        >
          <Table>
            <Table.Row header>
              <Table.Cell>{stnpText("Name")}</Table.Cell>
              <Table.Cell>{stnpText("Speak")}</Table.Cell>
              <Table.Cell>{stnpText("Understand")}</Table.Cell>
              <Table.Cell>
                <Tooltip
                  content={stnpText("Use this key in your message\n                  to speak in this language.")}
                >
                  <Box
                    inline
                    style={{
                      borderBottom: '2px dotted rgba(255, 255, 255, 0.8)',
                    }}
                  >{stnpText("Key")}</Box>
                </Tooltip>
              </Table.Cell>
              {!!is_living && (
                <Table.Cell>
                  <Tooltip
                    content={stnpText("Determines which language you speak\n                    naturally, without using the 'key'.")}
                  >
                    <Box
                      inline
                      style={{
                        borderBottom: '2px dotted rgba(255, 255, 255, 0.8)',
                      }}
                    >{stnpText("Default")}</Box>
                  </Tooltip>
                </Table.Cell>
              )}
              {!!admin_mode && <Table.Cell />}
            </Table.Row>
            {shown_languages.map((language) => (
              <LanguageRow key={language.name} language={language} />
            ))}
          </Table>
        </Section>
      </Window.Content>
    </Window>
  );
};
