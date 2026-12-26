import { usePreferenceText } from '../../language';
import { Fragment, useState } from 'react';
import { useBackend } from 'tgui/backend';
import { CharacterPreview } from 'tgui/interfaces/common/CharacterPreview';
import {
  Box,
  Button,
  Dimmer,
  Divider,
  Dropdown,
  Icon,
  Input,
  NoticeBox,
  Section,
  Stack,
  Tabs,
  Tooltip,
} from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { removeAllSkiplines } from '../../../TextInputModal';
import type { PreferencesMenuData } from '../../types';
import { useServerPrefs } from '../../useServerPrefs';
import type {
  LoadoutCategory,
  LoadoutItem,
  LoadoutManagerData,
  typePath,
} from './base';
import { ItemIcon, LoadoutTabDisplay, SearchDisplay } from './ItemDisplay';
import { useLoadoutLocalization } from './localization';
import { LoadoutModifyDimmer } from './ModifyPanel';

export function LoadoutPage(props) {
  const tr = usePreferenceText();
  const { label } = useLoadoutLocalization();
  const serverData = useServerPrefs();
  const loadout_tabs = serverData?.loadout.loadout_tabs || [];

  const [searchLoadout, setSearchLoadout] = useState('');
  const [selectedTabName, setSelectedTab] = useState(
    loadout_tabs[0]?.name || '',
  );
  const [modifyItemDimmer, setModifyItemDimmer] = useState<LoadoutItem | null>(
    null,
  );
  const [searchingTooltips, setSearchingTooltips] = useState<BooleanLike>(0); // BUBBER EDIT ADDITION: Search in tooltips
  // BUBBER EDIT ADDITION START: Multiple loadout presets
  const [managingPreset, _setManagingPreset] = useState<string | null>(null);
  const { act, data } = useBackend<PreferencesMenuData>();
  const [input, setInput] = useState('');
  const setManagingPreset = (value) => {
    _setManagingPreset(value);
    setInput('');
  };
  const onType = (value: string) => {
    if (value === input) {
      return;
    }
    setInput(removeAllSkiplines(value));
  };
  // BUBBER EDIT END

  if (!serverData) {
    return <NoticeBox>{tr('Loading...')}</NoticeBox>;
  }

  return (
    <Stack vertical fill>
      <Stack.Item>
        {/* BUBBER EDIT ADDITION START: Multiple loadout presets */}
        {!!managingPreset && (
          <Dimmer style={{ zIndex: '100' }}>
            <Stack
              vertical
              width="400px"
              backgroundColor="#101010"
              style={{
                borderRadius: '2px',
                position: 'relative',
                display: 'inline-block',
                padding: '5px',
              }}
            >
              <Stack.Item height="20px" width="100%">
                <Stack>
                  <Stack.Item fontSize="1.3rem">
                    {tr(managingPreset === 'Add' ? 'Add Loadout Preset' : 'Rename Loadout Preset')}
                  </Stack.Item>
                  {managingPreset === 'Add' && (
                    <Stack.Item ml="6px" mt="4px">
                      (
                      {
                        data.character_preferences.misc.loadout_lists.loadouts
                          .length
                      }{' '}
                      {tr('of 12 total)')}
                    </Stack.Item>
                  )}
                  <Stack.Item ml="auto">
                    <Button
                      icon="times"
                      color="red"
                      onClick={() => {
                        setManagingPreset(null);
                      }}
                    />
                  </Stack.Item>
                </Stack>
              </Stack.Item>
              <Stack.Item width="100%" height="20px">
                <Input
                  placeholder={tr('Maximum of 24 characters long')}
                  width="100%"
                  maxLength={24}
                  onChange={onType}
                  onEnter={() => {
                    act(`${managingPreset.toLowerCase()}_loadout_preset`, {
                      name: input,
                    });
                    setManagingPreset(null);
                  }}
                  onEscape={() => setManagingPreset(null)}
                />
              </Stack.Item>
              <Stack.Item>
                <Stack justify="center">
                  <Button
                    onClick={() => {
                      act(`${managingPreset.toLowerCase()}_loadout_preset`, {
                        name: input,
                      });
                      setManagingPreset(null);
                    }}
                  >
                    {tr('Done')}
                  </Button>
                </Stack>
              </Stack.Item>
            </Stack>
          </Dimmer>
        )}
        {/* BUBBER EDIT END */}
        {!!modifyItemDimmer && (
          <LoadoutModifyDimmer
            modifyItemDimmer={modifyItemDimmer}
            setModifyItemDimmer={setModifyItemDimmer}
          />
        )}
        <Section
          fitted
          title="&nbsp;"
          buttons={
            <>
              {/* BUBBER EDIT ADDITION BEGIN: Search in tooltips */}
              <Button.Checkbox
                checked={searchingTooltips}
                onClick={() => setSearchingTooltips(!searchingTooltips)}
                tooltip={tr(
                  'Include matches from item tooltip information e.g. Job Whitelist',
                )}
              >
                {tr('Search Tooltips')}
              </Button.Checkbox>
              {/* BUBBER EDIT ADDITION END: Search in tooltips */}
              <Input
                width="200px"
                onChange={setSearchLoadout}
                placeholder={tr('Search for an item...')}
                value={searchLoadout}
              />
            </>
          }
        >
          <Tabs className="PreferencesMenu__loadout-tabs" align="center">
            {loadout_tabs.map((curTab) => (
              <Tabs.Tab
                key={curTab.name}
                selected={
                  searchLoadout.length <= 1 && curTab.name === selectedTabName
                }
                onClick={() => {
                  setSelectedTab(curTab.name);
                  setSearchLoadout('');
                }}
              >
                <Box className="PreferencesMenu__loadout-category">
                  {curTab.category_icon && (
                    <Icon name={curTab.category_icon} />
                  )}
                  {label(curTab.name)}
                </Box>
              </Tabs.Tab>
            ))}
          </Tabs>
        </Section>
      </Stack.Item>
      <Stack.Item grow>
        <LoadoutTabs
          loadout_tabs={loadout_tabs}
          currentTab={selectedTabName}
          currentSearch={searchLoadout}
          modifyItemDimmer={modifyItemDimmer}
          searchingTooltips={searchingTooltips} // BUBBER EDIT ADDITION: Search in tooltips
          setModifyItemDimmer={setModifyItemDimmer}
          setManagingPreset={setManagingPreset}
        />
      </Stack.Item>
    </Stack>
  );
}

type LoadoutTabsProps = {
  loadout_tabs: LoadoutCategory[];
  currentTab: string;
  currentSearch: string;
  modifyItemDimmer: LoadoutItem | null;
  searchingTooltips: BooleanLike; // BUBBER EDIT ADDITION: Search in tooltips
  setModifyItemDimmer: (dimmer: LoadoutItem | null) => void;
  setManagingPreset: (string) => void;
};

function LoadoutTabs(props: LoadoutTabsProps) {
  const tr = usePreferenceText();
  const {
    loadout_tabs,
    currentTab,
    currentSearch,
    modifyItemDimmer,
    searchingTooltips, // BUBBER EDIT ADDITION: Search in tooltips
    setModifyItemDimmer,
    setManagingPreset,
  } = props;
  const activeCategory = loadout_tabs.find((curTab) => {
    return curTab.name === currentTab;
  });
  const searching = currentSearch.length > 1;
  const { label, tooltip } = useLoadoutLocalization();

  // BUBBER EDIT ADDITION START: Multiple loadout presets
  const { act, data } = useBackend<PreferencesMenuData>();
  // BUBBER EDIT END

  return (
    <Stack fill>
      <Stack.Item align="center" width="250px" height="100%">
        <Stack vertical fill>
          <Stack.Item
            height="50%" // BUBBER EDIT: Better loadout pref: ORIGINAL: 60%
          >
            <LoadoutPreviewSection />
          </Stack.Item>
          {/* BUBBER EDIT ADDITION START: Multiple loadout presets */}
          <Stack.Item>
            <Section>
              <Stack vertical>
                <Stack.Item>
                  <Dropdown
                    mb="2px"
                    width="100%"
                    options={data.character_preferences.misc.loadout_lists.loadouts.map(
                      (preset) => ({
                        displayText: preset === 'Default' ? label(preset) : preset,
                        value: preset,
                      }),
                    )}
                    displayText={
                      data.character_preferences.misc.loadout_index === 'Default'
                        ? label('Default')
                        : data.character_preferences.misc.loadout_index
                    }
                    selected={data.character_preferences.misc.loadout_index}
                    onSelected={(value) =>
                      act('set_loadout_preset', { name: value })
                    }
                  />
                </Stack.Item>
                <Stack.Item>
                  <Button.Confirm
                    icon="times"
                    color="red"
                    align="center"
                    disabled={
                      data.character_preferences.misc.loadout_index ===
                      'Default'
                    }
                    tooltip={
                      data.character_preferences.misc.loadout_index ===
                      'Default'
                        ? tr("Can't delete the default loadout entry.")
                        : tr('Delete the current loadout entry.')
                    }
                    onClick={() => act('remove_loadout_preset')}
                  >
                    {tr('Delete')}
                  </Button.Confirm>
                  <Button onClick={() => setManagingPreset('Add')} icon="plus">
                    {tr('Add Loadout')}
                  </Button>
                  <Button
                    icon="pen"
                    onClick={() => setManagingPreset('Rename')}
                    disabled={
                      data.character_preferences.misc.loadout_index ===
                      'Default'
                    }
                  />
                </Stack.Item>
              </Stack>
            </Section>
          </Stack.Item>
          {/* BUBBER EDIT END */}
          <Stack.Item grow>
            <LoadoutSelectedSection
              all_tabs={loadout_tabs}
              modifyItemDimmer={modifyItemDimmer}
              setModifyItemDimmer={setModifyItemDimmer}
            />
          </Stack.Item>
        </Stack>
      </Stack.Item>
      <Stack.Item grow>
        {searching || activeCategory?.contents ? (
          <Section
            title={searching ? tr('Search results') : tr('Catalog')}
            fill
            scrollable
            buttons={
              activeCategory?.category_info ? (
                <Box italic mt={0.5}>
                  {tooltip(activeCategory.category_info)}
                </Box>
              ) : null
            }
          >
            <Stack vertical>
              <Stack.Item>
                {searching ? (
                  <SearchDisplay
                    loadout_tabs={loadout_tabs}
                    currentSearch={currentSearch}
                    searchingTooltips={searchingTooltips} // BUBBER EDIT ADDITION: Search in tooltips
                  />
                ) : (
                  <LoadoutTabDisplay category={activeCategory} />
                )}
              </Stack.Item>
            </Stack>
          </Section>
        ) : (
          <Section fill>
            <Box>{tr('No contents for selected tab.')}</Box>
          </Section>
        )}
      </Stack.Item>
    </Stack>
  );
}

function typepathToLoadoutItem(
  typepath: typePath,
  all_tabs: LoadoutCategory[],
) {
  // Maybe a bit inefficient, could be replaced with a hashmap?
  for (const tab of all_tabs) {
    for (const item of tab.contents) {
      if (item.path === typepath) {
        return item;
      }
    }
  }
  return null;
}

type LoadoutSelectedItemProps = {
  path: typePath;
  all_tabs: LoadoutCategory[];
  modifyItemDimmer: LoadoutItem | null;
  setModifyItemDimmer: (dimmer: LoadoutItem | null) => void;
};

function LoadoutSelectedItem(props: LoadoutSelectedItemProps) {
  const { all_tabs, path, modifyItemDimmer, setModifyItemDimmer } = props;
  const { act, data } = useBackend<LoadoutManagerData>();
  const { name, description } = useLoadoutLocalization();
  const selection = data.character_preferences.misc.loadout_lists.loadout?.[path];

  const item = typepathToLoadoutItem(path, all_tabs);
  if (!item) {
    return null;
  }

  return (
    <Stack align={'center'}>
      <Stack.Item>
        <ItemIcon item={item} scale={1} />
      </Stack.Item>
      <Stack.Item width="55%">
        <Tooltip content={description(item, selection) || name(item, selection)}>
          <Box>{name(item, selection)}</Box>
        </Tooltip>
      </Stack.Item>
      {item.buttons.length ? (
        <Stack.Item>
          <Button
            color="none"
            width="32px"
            onClick={() => {
              setModifyItemDimmer(item);
            }}
          >
            <Icon size={1.8} name="cogs" color="grey" />
          </Button>
        </Stack.Item>
      ) : (
        <Stack.Item width="32px" /> // empty space
      )}
      <Stack.Item>
        <Button
          color="none"
          width="32px"
          onClick={() => act('select_item', { path: path, deselect: true })}
        >
          <Icon size={2.4} name="times" color="red" />
        </Button>
      </Stack.Item>
    </Stack>
  );
}

type LoadoutSelectedSectionProps = {
  all_tabs: LoadoutCategory[];
  modifyItemDimmer: LoadoutItem | null;
  setModifyItemDimmer: (dimmer: LoadoutItem | null) => void;
};

function LoadoutSelectedSection(props: LoadoutSelectedSectionProps) {
  const tr = usePreferenceText();
  const { act, data } = useBackend<LoadoutManagerData>();
  const loadout_list = data.character_preferences.misc.loadout_lists.loadout; // BUBBER EDIT: Multiple loadout presets: ORIGINAL: const { loadout_list } = data.character_preferences.misc;
  const { all_tabs, modifyItemDimmer, setModifyItemDimmer } = props;

  return (
    <Section
      title={tr('Selected Items')}
      scrollable
      fill
      buttons={
        <Button.Confirm
          icon="times"
          color="red"
          align="center"
          disabled={!loadout_list || Object.keys(loadout_list).length === 0}
          tooltip={tr('Clears ALL selected items from all categories.')}
          onClick={() => act('clear_all_items')}
        >
          {tr('Clear All')}
        </Button.Confirm>
      }
    >
      {loadout_list &&
        Object.entries(loadout_list).map(([path, item]) => (
          <Fragment key={path}>
            <LoadoutSelectedItem
              path={path}
              all_tabs={all_tabs}
              modifyItemDimmer={modifyItemDimmer}
              setModifyItemDimmer={setModifyItemDimmer}
            />
            <Divider />
          </Fragment>
        ))}
    </Section>
  );
}

function LoadoutPreviewSection() {
  const tr = usePreferenceText();
  const { act, data } = useBackend<LoadoutManagerData>();

  return (
    <Section
      fill
      // BUBBER EDIT REMOVAL BEGIN - Better loadout pref
      /*
      title="Preview"
      buttons={
        <Button.Checkbox
          align="center"
          checked={data.job_clothes}
          onClick={() => act('toggle_job_clothes')}
        >
          Job Clothes
        </Button.Checkbox>
      }
      */
      // BUBBER EDIT REMOVAL END - Better loadout pref
    >
      <Stack vertical fill>
        <Stack.Item grow align="center">
          <CharacterPreview height="100%" id={data.character_preview_view} />
        </Stack.Item>
        <Stack.Divider />
        <Stack.Item align="center">
          <Stack>
            {/* BUBBER EDIT ADDITION START: Better loadout pref */}
            <Stack.Item>
              <Dropdown
                selected={data.preview_selection}
                displayText={tr(data.preview_selection)}
                options={data.preview_options.map((value) => ({
                  value,
                  displayText: tr(value),
                }))}
                onSelected={(value) =>
                  act('update_preview', {
                    updated_preview: value,
                  })
                }
              />
            </Stack.Item>
            {/* BUBBER EDIT END */}
            <Stack.Item>
              <Button
                icon="chevron-left"
                onClick={() =>
                  act('rotate_dummy', {
                    dir: 'left',
                  })
                }
              />
            </Stack.Item>
            <Stack.Item>
              <Button
                icon="chevron-right"
                onClick={() =>
                  act('rotate_dummy', {
                    dir: 'right',
                  })
                }
              />
            </Stack.Item>
          </Stack>
        </Stack.Item>
      </Stack>
    </Section>
  );
}
