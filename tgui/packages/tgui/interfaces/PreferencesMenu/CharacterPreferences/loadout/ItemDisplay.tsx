import { usePreferenceText } from '../../language';
import { useBackend } from 'tgui/backend';
import {
  DmIcon,
  Floating,
  Icon,
  ImageButton,
  NoticeBox,
  Stack,
} from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';
import { searchLoadout, useLoadoutLocalization } from './localization';

import type { LoadoutCategory, LoadoutItem, LoadoutManagerData } from './base';

type Props = {
  item: LoadoutItem;
  scale?: number;
};

export function ItemIcon(props: Props) {
  const { data } = useBackend<LoadoutManagerData>();
  const { item, scale = 3 } = props;
  let icon_to_use = item.icon;
  let icon_state_to_use = item.icon_state;
  // BUBBER EDIT ADDITION START - Show the picked style on the item's icon
  const loadout_list = data.character_preferences.misc.loadout_lists.loadout;
  const selected = loadout_list?.[item.path];
  if (item.reskins && selected && !Array.isArray(selected)) {
    const picked = item.reskins.find((skin) => skin.name === selected.reskin);
    if (picked) {
      icon_to_use = picked.skin_icon || item.icon;
      icon_state_to_use = picked.skin_icon_state;
    }
  }
  // BUBBER EDIT ADDITION END
  //BUBBER EDIT START - dyamic uniforms
  if (item.image) {
    return (
      <img
        src={`data:image/png;base64,${item.image}`}
        style={{
          width: `${32 * scale}px`,
          height: `${32 * scale}px`,
          imageRendering: 'pixelated',
        }}
      />
    );
  }
  //BUBBER EDIT END - dynamic uniforms

  if (!icon_to_use || !icon_state_to_use) {
    return (
      <Icon
        name="question"
        size={Math.round(scale * 2.5)}
        color="red"
        style={{
          transform: `translateX(${scale * 2}px) translateY(${scale * 2}px)`,
        }}
      />
    );
  }

  return (
    <DmIcon
      fallback={<Icon name="spinner" spin color="gray" />}
      icon={icon_to_use}
      icon_state={icon_state_to_use}
      style={{
        transform: `scale(${scale}) translateX(${scale * 3}px) translateY(${
          scale * 3
        }px)`,
      }}
    />
  );
}

type DisplayProps = {
  active: boolean;
  item: LoadoutItem;
  scale?: number;
};

export function ItemDisplay(props: DisplayProps) {
  const { act, data } = useBackend<LoadoutManagerData>();
  const { active, item, scale = 3 } = props;
  const { name, description, tooltip } = useLoadoutLocalization();
  const selection =
    data.character_preferences.misc.loadout_lists.loadout?.[item.path];
  const title = name(item, selection);
  const detail = description(item, selection);

  return (
    <div style={{ position: 'relative' }}>
      <Floating
        contentClasses="Tooltip PreferencesMenu__loadout-tooltip"
        contentOffset={10}
        hoverOpen
        placement="right-start"
        content={
          <>
            <strong>{title}</strong>
            {detail && <div>{detail}</div>}
          </>
        }
      >
        <div>
          <ImageButton
            imageSize={scale * 32}
            color={active ? 'green' : 'default'}
            base64={item.image} //BUBBER EDIT ADDITION: Dynamic uniform icons
            dmIcon={item.icon}
            dmIconState={item.icon_state}
            onClick={() =>
              act('select_item', {
                path: item.path,
                deselect: active,
              })
            }
          />
        </div>
      </Floating>
      <div
        style={{ position: 'absolute', top: '8px', right: '8px', zIndex: '2' }}
      >
        {item.information.length > 0 && (
          <Stack vertical>
            {item.information.map((info) => (
              <Stack.Item
                key={info.icon}
                fontSize="14px"
                textColor={'darkgray'}
                bold
              >
                <Floating
                  contentClasses="Tooltip PreferencesMenu__loadout-tooltip"
                  contentOffset={10}
                  hoverOpen
                  placement="right"
                  content={tooltip(info.tooltip)}
                >
                  <span>
                    <Icon name={info.icon} />
                  </span>
                </Floating>
              </Stack.Item>
            ))}
          </Stack>
        )}
      </div>
    </div>
  );
}

type ListProps = {
  items: LoadoutItem[];
};

type LoadoutGroup = {
  items: LoadoutItem[];
  title: string;
};

function sortByGroup(items: LoadoutItem[]): LoadoutGroup[] {
  const groups: LoadoutGroup[] = [];

  for (let i = 0; i < items.length; i++) {
    const item: LoadoutItem = items[i];
    let usedGroup: LoadoutGroup | undefined = groups.find(
      (group) => group.title === item.group,
    );
    if (usedGroup === undefined) {
      usedGroup = { items: [], title: item.group };
      groups.push(usedGroup);
    }
    usedGroup.items.push(item);
  }

  return groups;
}

export function ItemListDisplay(props: ListProps) {
  const { data } = useBackend<LoadoutManagerData>();
  const loadout_list = data.character_preferences.misc.loadout_lists.loadout;
  const { label } = useLoadoutLocalization();
  const itemGroups = sortByGroup(FilterItemList(props.items)); // BUBBER EDIT CHANGE: Filter ckey-locked items - ORIGINAL: const itemGroups = sortByGroup(props.items);

  return (
    <Stack vertical>
      {itemGroups.length > 1 && <Stack.Item />}
      {itemGroups.map((group) => (
        <Stack.Item key={group.title}>
          <Stack vertical>
            {itemGroups.length > 1 && (
              <>
                <Stack.Item mt={-1.5} mb={-0.8} ml={1.5}>
                  <h3 color="grey">{label(group.title)}</h3>
                </Stack.Item>
                <Stack.Divider />
              </>
            )}
            <Stack.Item>
              <Stack wrap g={0.5}>
                {group.items.map((item) => (
                  <Stack.Item key={item.path}>
                    <ItemDisplay
                      item={item}
                      active={
                        loadout_list && loadout_list[item.path] !== undefined
                      }
                    />
                  </Stack.Item>
                ))}
              </Stack>
            </Stack.Item>
          </Stack>
        </Stack.Item>
      ))}
    </Stack>
  );
}

// BUBBER EDIT ADDITION BEGIN: Filter ckey-locked items
const FilterItemList = (items: LoadoutItem[]) => {
  const { data } = useBackend<LoadoutManagerData>();
  const ckey = data.ckey;

  return items.filter((item: LoadoutItem) => {
    if (item.ckey_whitelist && item.ckey_whitelist.indexOf(ckey) === -1) {
      return false;
    }
    return true;
  });
};
// BUBBER EDIT ADDITION END: Filter ckey-locked items

type TabProps = {
  category: LoadoutCategory | undefined;
};
export function LoadoutTabDisplay(props: TabProps) {
  const tr = usePreferenceText();
  const { category } = props;
  if (!category) {
    return (
      <NoticeBox>
        {tr('Erroneous category detected! This is a bug, please report it.')}
      </NoticeBox>
    );
  }

  return <ItemListDisplay items={category.contents} />;
}

type SearchProps = {
  loadout_tabs: LoadoutCategory[];
  currentSearch: string;
  searchingTooltips: BooleanLike; // BUBBER EDIT ADDITION: Search in tooltips
};

export function SearchDisplay(props: SearchProps) {
  const tr = usePreferenceText();
  const { loadout_tabs, currentSearch, searchingTooltips } = props; // BUBBER EDIT CHANGE: Search in tooltips: ORIGINAL: const { loadout_tabs, currentSearch } = props;

  const validLoadoutItems = searchLoadout(
    loadout_tabs,
    currentSearch,
    !!searchingTooltips,
  );

  if (validLoadoutItems.length === 0) {
    return <NoticeBox>{tr('No items found!')}</NoticeBox>;
  }

  return <ItemListDisplay items={validLoadoutItems} />;
}
