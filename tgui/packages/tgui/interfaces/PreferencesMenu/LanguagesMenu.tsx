import { useLanguageDescription, usePreferenceText } from './language';
import { Box, Button, Section, Stack, Tooltip } from 'tgui-core/components';

import { useBackend } from '../../backend';
import type { PreferencesMenuData } from './types';

export const KnownLanguage = (props) => {
  const tr = usePreferenceText();
  const { act } = useBackend<PreferencesMenuData>();
  return (
    <Stack.Item>
      <Section
        title={
          <Tooltip
            content={
              <>
                <div>
                  {tr('Spoken?')}{' '}
                  {props.language.can_speak ? tr('Yes') : tr('No')}
                </div>
                <div>
                  {tr('Understood?')}{' '}
                  {props.language.can_understand ? tr('Yes') : tr('No')}
                </div>
              </>
            }
          >
            <Box as="span">
              {props.language.name}{' '}
              <Button
                color="bad"
                onClick={() =>
                  act('remove_language', { language_name: props.language.name })
                }
              >
                {tr('Forget')}{' '}
                <Box className={`languages16x16 ${props.language.icon}`} />
              </Button>
            </Box>
          </Tooltip>
        }
      >
        {useLanguageDescription(props.language.name, props.language.description)}
      </Section>
    </Stack.Item>
  );
};

export const UnknownLanguage = ({ language, isAtLimit, remaining }) => {
  const tr = usePreferenceText();
  const { act } = useBackend<PreferencesMenuData>();
  const tooltipContent = isAtLimit
    ? tr("You've reached the maximum number of languages.")
    : tr(
        remaining === 1
          ? 'You have {#0} language remaining.'
          : 'You have {#0} languages remaining.',
        remaining,
      );

  return (
    <Stack.Item>
      <Section
        title={
          <>
            {language.name}{' '}
            <Tooltip content={tooltipContent}>
              <Button
                color="good"
                disabled={isAtLimit}
                onClick={() =>
                  !isAtLimit &&
                  act('give_language', { language_name: language.name })
                }
              >
                {tr('Learn')}{' '}
                <Box className={`languages16x16 ${language.icon}`} />
              </Button>
            </Tooltip>
          </>
        }
      >
        {useLanguageDescription(language.name, language.description)}
      </Section>
    </Stack.Item>
  );
};

export const LanguagesPage = (props) => {
  const tr = usePreferenceText();
  const { data } = useBackend<PreferencesMenuData>();

  const currentCount = data.selected_languages.length;
  const maxAllowed = data.total_language_points;
  const isAtLimit = currentCount >= maxAllowed;
  const remaining = Math.max(maxAllowed - currentCount, 0);

  const sortAvailableLanguages = [...data.unselected_languages].sort((a, b) => {
    // GalCom first
    if (a.name === 'Galactic Common') return -1;
    if (b.name === 'Galactic Common') return 1;
    // Then sort by description length descending
    return b.description.length - a.description.length;
  });

  return (
    <Box
      style={{
        maxHeight: '100%',
        display: 'flex',
        flexDirection: 'column',
        overflow: 'hidden',
        boxSizing: 'border-box',
      }}
    >
      {/* Headers */}
      <Box
        style={{
          padding: '0 1rem',
          flex: '0 0 auto',
        }}
      >
        <Stack>
          <Stack.Item minWidth="50%" style={{ marginRight: '2px' }}>
            <Box fontWeight="bold">
              {tr('Available Languages (')}
              {remaining} {tr('remaining)')}
            </Box>
          </Stack.Item>
          <Stack.Item minWidth="50%">
            <Box fontWeight="bold">
              {tr('Known Languages (')}
              {currentCount} {tr('of')} {maxAllowed})
            </Box>
            {isAtLimit && (
              <Box color="bad" mt={1}>
                {tr('You have reached the maximum number of languages.')}
              </Box>
            )}
          </Stack.Item>
        </Stack>
      </Box>
      <Box
        style={{
          flex: 1,
          display: 'flex',
          overflow: 'hidden',
        }}
      >
        {/* Available Languages */}
        <Box
          style={{
            width: '50%',
            overflowY: 'auto',
            maxHeight: '100%',
            marginRight: '2px',
            padding: '0 1rem',
            boxSizing: 'border-box',
          }}
        >
          <Stack vertical>
            {sortAvailableLanguages.map((val) => (
              <UnknownLanguage
                key={val.icon}
                language={val}
                isAtLimit={isAtLimit}
                remaining={remaining}
              />
            ))}
          </Stack>
        </Box>

        {/* Known Languages */}
        <Box
          style={{
            width: '50%',
            overflowY: 'auto',
            maxHeight: '100%',
            padding: '0 1rem',
            boxSizing: 'border-box',
          }}
        >
          <Stack vertical>
            {data.selected_languages.map((val) => (
              <KnownLanguage key={val.icon} language={val} />
            ))}
          </Stack>
        </Box>
      </Box>
    </Box>
  );
};
