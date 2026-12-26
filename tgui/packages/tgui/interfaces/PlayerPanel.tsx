import { useState } from 'react';
import {
  Box,
  Button,
  Collapsible,
  Dropdown,
  Flex,
  Input,
  LabeledList,
  NoticeBox,
  NumberInput,
  Section,
  Slider,
  Stack,
  Tabs,
  Tooltip,
} from 'tgui-core/components';

import { adminLabel } from '../adminUk';
import { useBackend } from '../backend';
import { Window } from '../layouts';

type Data = {
  mob_name: string;
  mob_type: string;
  admin_mob_type: string;
  client_ckey: string;
  client_rank: string;
  ranks: string;
  last_ckey: string;
  discord_id: string;
  playtimes_enabled: boolean;
  playtime: string;
  godmode: boolean;
  is_frozen: boolean;
  is_slept: boolean;
  client_muted: number;
  current_time: string;
  data_related_ip: string;
  data_related_cid: string;
  data_player_join_date: string;
  data_account_join_date: string;
  data_byond_version: string;
  data_old_names: string;
  mob_speed: number;
  mob_scale: number;
  mob_status_flags: number;
  current_faction: string[];

  glob_mute_bits: {
    name: string;
    bitflag: number;
  }[];

  glob_limbs: {
    [key: string]: string;
  };

  glob_status_flags: {
    [key: string]: number;
  };

  glob_factions: string[];

  transformables: {
    name: string;
    color: string;
    types: {
      name: string;
      key: string;
    }[];
  }[];
};

const PAGES = [
  {
    title: 'Основне',
    component: () => GeneralActions,
    color: 'green',
    icon: 'tools',
  },
  {
    title: 'Персонаж',
    component: () => PhysicalActions,
    color: 'yellow',
    icon: 'bolt',
    canAccess: (data) => {
      return !!data.mob_type.includes('/mob/living');
    },
  },
  {
    title: 'Перетворення',
    component: () => TransformActions,
    color: 'orange',
    icon: 'exchange-alt',
  },
  {
    title: 'Модерація',
    component: () => PunishmentActions,
    color: 'red',
    icon: 'gavel',
  },
  {
    title: 'Розваги',
    component: () => FunActions,
    color: 'blue',
    icon: 'laugh',
  },
  {
    title: 'Інше',
    component: () => OtherActions,
    color: 'blue',
    icon: 'crosshairs',
  },
];

export const PlayerPanel = () => {
  const { act, data } = useBackend<Data>();
  const [pageIndex, setPageIndex] = useState(0);
  const PageComponent = PAGES[pageIndex].component();

  const {
    mob_name,
    mob_type,
    client_ckey,
    client_rank,
    ranks,
    last_ckey,
    playtimes_enabled,
    playtime,
  } = data;

  return (
    <Window title={`Панель гравця — ${mob_name}`} width={810} height={560}>
      <Window.Content>
        <Stack fill vertical>
          <Stack.Item>
            <Section>
              <Stack>
                <Stack.Item width="110px" color="label">
                  Ім’я:
                </Stack.Item>
                <Stack.Item grow={1}>
                  <Input
                    width="100%"
                    value={mob_name}
                    onBlur={(value) => act('set_name', { name: value })}
                  />
                </Stack.Item>
                {!!client_ckey && (
                  <Stack.Item>
                    <Box inline ml=".75rem" mr=".5rem" color="label">
                      Ранг:
                    </Box>
                    <Stack.Item inline>
                      <Button
                        minWidth="11rem"
                        textAlign="center"
                        onClick={() => act('edit_rank')}
                      >
                        {client_rank}
                      </Button>
                    </Stack.Item>
                  </Stack.Item>
                )}
              </Stack>

              <Stack mt={1}>
                <Stack.Item width="110px" color="label">
                  Тип моба:
                </Stack.Item>
                <Stack.Item grow={1}>{mob_type}</Stack.Item>
                <Stack.Item>
                  <Button
                    minWidth="11rem"
                    textAlign="center"
                    ml=".5rem"
                    icon="window-restore"
                    onClick={() => act('access_variables')}
                  >
                    Змінні
                  </Button>
                  {!!client_ckey && (
                    <Button
                      minWidth="11rem"
                      textAlign="center"
                      ml=".5rem"
                      icon="window-restore"
                      disabled={!playtimes_enabled}
                      onClick={() => act('access_playtimes')}
                    >
                      {playtimes_enabled ? playtime : 'Ігровий час'}
                    </Button>
                  )}
                </Stack.Item>
              </Stack>

              {(!!client_ckey || !!last_ckey) && (
                <Stack mt={1}>
                  <Stack.Item width="110px" color="label">
                    {client_ckey ? 'Гравець:' : 'Останній гравець:'}
                  </Stack.Item>
                  <Stack.Item grow={1}>
                    <Tooltip
                      position="bottom"
                      content={ranks || 'Додаткових рангів немає'}
                    >
                      <Box
                        inline
                        style={{
                          borderBottom: ranks
                            ? '2px dotted rgba(255, 255, 255, 0.8)'
                            : 'none',
                        }}
                      >
                        {client_ckey || last_ckey}
                      </Box>
                    </Tooltip>

                    {!client_ckey && !!last_ckey && (
                      <Button
                        ml={1}
                        icon="magnifying-glass"
                        tooltip="Відкрити актуальну панель гравця"
                        onClick={() => act('open_latest_panel')}
                      />
                    )}
                  </Stack.Item>

                  {!!client_ckey && (
                    <Stack.Item>
                      <Button
                        minWidth="11rem"
                        textAlign="center"
                        ml=".5rem"
                        icon="comment-dots"
                        onClick={() => act('private_message')}
                      >
                        Приватне повідомлення
                      </Button>
                      <Button
                        minWidth="11rem"
                        textAlign="center"
                        ml=".5rem"
                        icon="phone-alt"
                        onClick={() => act('subtle_message')}
                      >
                        Приховане повідомлення
                      </Button>
                    </Stack.Item>
                  )}
                </Stack>
              )}
            </Section>
          </Stack.Item>

          <Stack.Item grow>
            <Stack fill>
              <Stack.Item>
                <Section fitted>
                  <Tabs vertical>
                    {PAGES.map((page, i) => {
                      if (page.canAccess && !page.canAccess(data)) {
                        return <Tabs.Tab />;
                      }

                      return (
                        <Tabs.Tab
                          key={i}
                          color={page.color}
                          selected={i === pageIndex}
                          icon={page.icon}
                          onClick={() => setPageIndex(i)}
                        >
                          {page.title}
                        </Tabs.Tab>
                      );
                    })}
                  </Tabs>
                </Section>
              </Stack.Item>
              <Stack.Item grow basis={0} ml={1}>
                <Section fill scrollable>
                  <PageComponent />
                </Section>
              </Stack.Item>
            </Stack>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};

const GeneralActions = () => {
  const { act, data } = useBackend<Data>();
  const { client_ckey, mob_type, admin_mob_type } = data;
  return (
    <Section>
      <Section title="Здоров’я">
        <Flex>
          <Button
            width="100%"
            icon="heart"
            color="green"
            disabled={!mob_type.includes('/mob/living')}
            onClick={() => act('heal')}
          >
            Зцілити
          </Button>
          <Button
            width="100%"
            height="100%"
            icon="bolt"
            color="orange"
            disabled={!mob_type.includes('/mob/living/carbon/human')}
            onClick={() => act('smite')}
          >
            Покарати
          </Button>
        </Flex>
      </Section>

      <Section title="Телепортація">
        <Flex>
          <Button.Confirm
            confirmContent="Підтвердити?"
            width="100%"
            icon="reply"
            onClick={() => act('bring')}
          >
            До себе
          </Button.Confirm>
          <Button width="100%" onClick={() => act('orbit')}>
            Стежити
          </Button>
          <Button.Confirm
            confirmContent="Підтвердити?"
            width="100%"
            height="100%"
            icon="share"
            onClick={() => act('jump_to')}
          >
            До гравця
          </Button.Confirm>
        </Flex>
      </Section>

      <Section title="Різне">
        <Flex>
          <Button
            width="100%"
            height="100%"
            icon="user-tie"
            disabled={!mob_type.includes('/mob/living/carbon/human')}
            onClick={() => act('select_equipment')}
          >
            Спорядження
          </Button>
          <Button.Confirm
            confirmContent="Підтвердити?"
            icon="trash-alt"
            width="100%"
            height="100%"
            disabled={!mob_type.includes('/mob/living/carbon/human')}
            onClick={() => act('strip')}
          >
            Викинути все
          </Button.Confirm>
          <Button
            width="100%"
            textAlign="center"
            disabled={!client_ckey}
            onClick={() => act('traitor_panel')}
          >
            Антагоністи
          </Button>
          <Button
            width="100%"
            height="100%"
            textAlign="center"
            disabled={
              !client_ckey || !mob_type.includes('/mob/living/carbon/human')
            }
            onClick={() => act('apply_client_quirks')}
          >
            Застосувати риси гравця
          </Button>
        </Flex>
        <Flex>
          <Button.Confirm
            confirmContent="Підтвердити?"
            icon="snowflake"
            width="100%"
            height="100%"
            color="orange"
            disabled={!mob_type.includes('/mob/living/carbon/human')}
            onClick={() => act('cryo')}
          >
            До кріокамери
          </Button.Confirm>
          <Button
            width="100%"
            height="100%"
            icon="clipboard-list"
            color="orange"
            textAlign="center"
            onClick={() => act('logs')}
          >
            Журнали
          </Button>
          <Button.Confirm
            confirmContent="Підтвердити?"
            width="100%"
            height="100%"
            color="orange"
            icon="undo"
            disabled={!mob_type.includes('/mob/dead/observer')}
            tooltip={
              mob_type !== '/mob/dead/observer'
                ? 'Доступно лише для привидів'
                : ''
            }
            onClick={() => act('lobby')}
          >
            У лобі
          </Button.Confirm>
        </Flex>
        <Flex>
          <Button
            width="100%"
            icon="user-cog"
            disabled={!mob_type.includes('/mob/living/carbon/human')}
            onClick={() => act('load_preferences')}
          >
            Завантажити налаштування
          </Button>
        </Flex>
      </Section>

      <Section title="Керування">
        <Flex>
          <Button.Confirm
            confirmContent="Підтвердити?"
            width="100%"
            icon="ghost"
            confirmColor="bad"
            disabled={!client_ckey || !mob_type.includes('/mob/living')}
            onClick={() => act('ghost')}
          >
            Вигнати духа
          </Button.Confirm>
          <Button.Confirm
            confirmContent="Підтвердити?"
            width="100%"
            confirmColor="bad"
            disabled={
              mob_type.includes('/mob/dead/observer') ||
              !admin_mob_type.includes('/mob/dead/observer')
            }
            onClick={() => act('take_control')}
          >
            Перебрати керування
          </Button.Confirm>
          <Button.Confirm
            confirmContent="Підтвердити?"
            width="100%"
            height="100%" // weird ass bug here, so height set to 100%
            icon="ghost"
            tooltip="Запропонувати привидам керувати персонажем"
            disabled={!mob_type.includes('/mob/living')}
            onClick={() => act('offer_control')}
          >
            Запропонувати привидам
          </Button.Confirm>
        </Flex>
      </Section>
    </Section>
  );
};

const PhysicalActions = () => {
  const { act, data } = useBackend<Data>();
  const {
    glob_limbs,
    glob_status_flags,
    mob_scale,
    mob_speed,
    mob_status_flags,
    mob_type,
    current_faction,
    glob_factions,
  } = data;
  const limbs = Object.keys(glob_limbs);
  const limb_flags = limbs.map((_, i) => 1 << i);
  const [delimbOption, setDelimbOption] = useState(0);

  return (
    <Section fill>
      <Section title="Властивості">
        <Flex>
          <Button
            width="100%"
            height="100%"
            icon="paw"
            disabled={!mob_type.includes('/mob/living/carbon/human')}
            onClick={() => act('species')}
          >
            Вид
          </Button>
          <Button
            width="100%"
            height="100%"
            icon="bolt"
            disabled={!mob_type.includes('/mob/living/carbon/human')}
            onClick={() => act('quirk')}
          >
            Риси
          </Button>
          <Button
            width="100%"
            height="100%"
            icon="magic"
            onClick={() => act('spell')}
          >
            Закляття
          </Button>
        </Flex>
        <Flex mt={1}>
          <Button
            width="100%"
            height="100%"
            icon="fist-raised"
            disabled={!mob_type.includes('/mob/living/carbon/human')}
            onClick={() => act('martial_art')}
          >
            Бойові мистецтва
          </Button>
          <Button
            width="100%"
            height="100%"
            icon="lightbulb"
            onClick={() => act('skill_panel')}
          >
            Навички
          </Button>
          <Button
            width="100%"
            height="100%"
            icon="comment-dots"
            onClick={() => act('languages')}
          >
            Мови
          </Button>
        </Flex>
      </Section>

      <Section title="Стани">
        <Stack wrap>
          {Object.keys(glob_status_flags).map((flag) => {
            let isActive;
            if (flag === 'Godmode') {
              isActive = data.godmode;
            } else {
              isActive = mob_status_flags & glob_status_flags[flag];
            }
            return (
              <Button.Checkbox
                key={flag}
                checked={isActive}
                color={isActive ? 'green' : 'red'}
                onClick={() =>
                  act('toggle_status_flag', {
                    flag: glob_status_flags[flag],
                    enabled: !isActive,
                  })
                }
              >
                {adminLabel(flag)}
              </Button.Checkbox>
            );
          })}
        </Stack>
      </Section>

      <Section
        title="Частини тіла"
        buttons={
          <Stack>
            {limbs.map((val, index) => (
              <Button.Checkbox
                key={index}
                checked={delimbOption & limb_flags[index]}
                disabled={!mob_type.includes('/mob/living/carbon/human')}
                onClick={() =>
                  setDelimbOption(
                    delimbOption & limb_flags[index]
                      ? delimbOption & ~limb_flags[index]
                      : delimbOption | limb_flags[index],
                  )
                }
              >
                {adminLabel(val)}
              </Button.Checkbox>
            ))}
          </Stack>
        }
      >
        <Stack>
          <Button.Confirm
            confirmContent="Підтвердити?"
            width="100%"
            icon="unlink"
            color="red"
            disabled={!mob_type.includes('/mob/living/carbon/human')}
            onClick={() =>
              act('limb', {
                limbs: limb_flags.map(
                  (val, index) =>
                    !!(delimbOption & val) && glob_limbs[limbs[index]],
                ),
                delimb_mode: true,
              })
            }
          >
            Відсікти
          </Button.Confirm>
          <Button.Confirm
            confirmContent="Підтвердити?"
            width="100%"
            icon="link"
            color="green"
            disabled={!mob_type.includes('/mob/living/carbon/human')}
            onClick={() =>
              act('limb', {
                limbs: limb_flags.map(
                  (val, index) =>
                    !!(delimbOption & val) && glob_limbs[limbs[index]],
                ),
              })
            }
          >
            Відновити
          </Button.Confirm>
        </Stack>
      </Section>

      <Section
        title="Масштаб"
        buttons={
          <Button
            icon="sync"
            onClick={() => {
              act('scale', { new_scale: 1 });
            }}
          >
            Скинути
          </Button>
        }
      >
        <Slider
          minValue={0.25}
          maxValue={8}
          value={mob_scale}
          stepPixelSize={12}
          step={0.25}
          onChange={(_event, value: number) => {
            act('scale', { new_scale: value });
          }}
          unit="x"
        />
      </Section>

      <Section
        title="Швидкість"
        buttons={
          <Button
            icon="sync"
            onClick={() => {
              act('reset_speed');
            }}
          >
            Скинути
          </Button>
        }
      >
        <Tooltip
          content="Від’ємні значення прискорюють рух, додатні — сповільнюють"
          position="bottom"
        >
          <Box
            mb={1}
            color="label"
            style={{
              borderBottom: '2px dotted rgba(255, 255, 255, 0.8)',
              display: 'inline-block',
              cursor: 'help',
            }}
          >
            Поточна швидкість: {mob_speed}
          </Box>
        </Tooltip>
        <Slider
          minValue={-10}
          maxValue={10}
          value={mob_speed}
          stepPixelSize={6}
          step={0.25}
          onChange={(_event, value: number) => {
            act('set_speed', { speed: value });
          }}
          unit="Швидкість"
        />
      </Section>

      <Section title="Мовлення">
        <Stack mt={1}>
          <Stack.Item width="100px" color="label">
            Змусити сказати:
          </Stack.Item>
          <Stack.Item grow={1}>
            <Input
              width="100%"
              onEnter={(value) => act('force_say', { to_say: value })}
            />
          </Stack.Item>
        </Stack>
        <Stack mt={2}>
          <Stack.Item width="100px" color="label">
            Змусити виконати дію:
          </Stack.Item>
          <Stack.Item grow={1}>
            <Input
              width="100%"
              onEnter={(value) => act('force_emote', { to_emote: value })}
            />
          </Stack.Item>
        </Stack>
      </Section>

      <Section title="Фракції">
        <Stack vertical>
          <Stack.Item>
            <Stack>
              <Stack.Item width="100px" color="label">
                Поточні:
              </Stack.Item>
              <Stack.Item grow={1}>
                {current_faction && current_faction.length > 0 ? (
                  <Stack wrap>
                    {current_faction.map((faction, index) => (
                      <Button
                        key={index}
                        color="orange"
                        icon="times"
                        tooltip="Натисніть, щоб вилучити фракцію"
                        onClick={() => act('remove_faction', { faction })}
                      >
                        {faction}
                      </Button>
                    ))}
                  </Stack>
                ) : (
                  <Box color="label">Немає фракцій</Box>
                )}
              </Stack.Item>
            </Stack>
          </Stack.Item>
          <Stack.Item>
            <Stack>
              <Stack.Item width="100px" color="label">
                Додати:
              </Stack.Item>
              <Stack.Item grow={1}>
                <Dropdown
                  width="100%"
                  placeholder="Виберіть фракцію"
                  options={glob_factions}
                  selected={null}
                  onSelected={(value) => act('add_faction', { faction: value })}
                />
              </Stack.Item>
            </Stack>
          </Stack.Item>
        </Stack>
      </Section>
    </Section>
  );
};

const TransformActions = () => {
  const { act, data } = useBackend<Data>();
  const { transformables, mob_type } = data;
  return (
    <Section>
      <Button
        width="100%"
        py=".5rem"
        textAlign="center"
        onClick={() => act('transform', { newType: '/mob/living' })}
      >
        Інший тип
      </Button>

      {transformables.map((transformables_category) => {
        return (
          <Section title={adminLabel(transformables_category.name)} key={0}>
            <Flex wrap="wrap" justify="space-between">
              {transformables_category.types.map((transformables_type) => {
                return (
                  <Flex.Item key={0} width="calc(33.3% - .125rem)" mb=".25rem">
                    <Button.Confirm
                      confirmContent="Підтвердити?"
                      width="100%"
                      height="100%"
                      color={transformables_category.color}
                      disabled={mob_type === transformables_type.key}
                      onClick={() =>
                        act('transform', {
                          newType: transformables_type.key,
                          newTypeName: transformables_type.name,
                        })
                      }
                    >
                      {adminLabel(transformables_type.name)}
                    </Button.Confirm>
                  </Flex.Item>
                );
              })}
            </Flex>
          </Section>
        );
      })}
    </Section>
  );
};

const PunishmentActions = () => {
  const { act, data } = useBackend<Data>();
  const {
    client_ckey,
    last_ckey,
    mob_type,
    is_frozen,
    is_slept,
    glob_mute_bits,
    client_muted,
    data_related_cid,
    data_related_ip,
    data_byond_version,
    data_player_join_date,
    data_account_join_date,
    data_old_names,
    discord_id,
    current_time,
  } = data;

  // Check if we have any key (current client or last known)
  const hasAnyKey = !!(client_ckey || last_ckey);

  return (
    <Section>
      <Flex>
        <Button
          width="100%"
          py=".5rem"
          icon="clipboard-list"
          color="orange"
          textAlign="center"
          disabled={!hasAnyKey}
          onClick={() => act('notes')}
        >
          Нотатки
        </Button>
      </Flex>
      <Section title="Обмеження">
        <Flex>
          <Button
            width="100%"
            color={is_frozen ? 'orange' : ''}
            icon={is_frozen ? 'check-square-o' : 'square-o'}
            disabled={!mob_type.includes('/mob/living')}
            onClick={() => act('freeze')}
          >
            {is_frozen ? 'Розморозити' : 'Заморозити'}
          </Button>
          <Button
            width="100%"
            color={is_slept ? 'orange' : ''}
            icon={is_slept ? 'check-square-o' : 'square-o'}
            disabled={!mob_type.includes('/mob/living')}
            onClick={() => act('sleep')}
          >
            {is_slept ? 'Розбудити' : 'Приспати'}
          </Button>
          <Button.Confirm
            confirmContent="Підтвердити?"
            width="100%"
            height="100%"
            icon="share"
            color="bad"
            disabled={!mob_type.includes('/mob/living')}
            onClick={() => act('prison')}
          >
            Адмінв’язниця
          </Button.Confirm>
        </Flex>
      </Section>

      <Section title="Блокування">
        <Flex>
          <Button.Confirm
            confirmContent="Підтвердити?"
            width="100%"
            icon="ban"
            color="red"
            disabled={!client_ckey}
            onClick={() => act('kick')}
          >
            Вигнати
          </Button.Confirm>
          <Button
            width="100%"
            icon="gavel"
            color="red"
            disabled={!hasAnyKey}
            onClick={() => act('ban')}
          >
            Заблокувати
          </Button>
          <Button.Confirm
            confirmContent="Підтвердити?"
            width="100%"
            height="100%"
            icon="gavel"
            color="red"
            disabled={!hasAnyKey}
            onClick={() => act('sticky_ban')}
          >
            Стійке блокування
          </Button.Confirm>
        </Flex>
      </Section>

      <Section
        title="Обмеження чату"
        buttons={
          <>
            <Button
              icon="lock-open"
              color="green"
              disabled={!client_ckey}
              onClick={() => act('unmute_all')}
            >
              Дозволити всі канали
            </Button>
            <Button
              icon="lock"
              color="red"
              disabled={!client_ckey}
              onClick={() => act('mute_all')}
            >
              Вимкнути всі канали
            </Button>
          </>
        }
      >
        <Flex>
          {glob_mute_bits.map((bit, i) => {
            const isMuted = client_muted && client_muted & bit.bitflag;
            return (
              <Button
                key={i}
                width="100%"
                height="100%"
                icon={isMuted ? 'check-square-o' : 'square-o'}
                color={isMuted ? 'bad' : ''}
                disabled={!client_ckey}
                onClick={() =>
                  act('mute', {
                    mute_flag: !isMuted
                      ? client_muted | bit.bitflag
                      : client_muted & ~bit.bitflag,
                  })
                }
              >
                {adminLabel(bit.name)}
              </Button>
            );
          })}
        </Flex>
      </Section>
      <Section
        title="Розслідування"
        buttons={
          <Flex>
            <Flex.Item align="center" mr=".5rem" color="label">
              Пов’язані акаунти за
            </Flex.Item>
            <Button
              minWidth="5rem"
              color="orange"
              textAlign="center"
              mr=".5rem"
              disabled={!data_related_cid}
              onClick={() => act('related_accounts', { related_thing: 'CID' })}
            >
              CID
            </Button>
            <Button
              minWidth="5rem"
              color="orange"
              textAlign="center"
              height="100%"
              disabled={!data_related_ip}
              onClick={() => act('related_accounts', { related_thing: 'IP' })}
            >
              IP
            </Button>
          </Flex>
        }
      >
        <Collapsible width="100%" color="orange" title="Подробиці">
          <LabeledList>
            <LabeledList.Item label="Зараз" color="label">
              {current_time}
            </LabeledList.Item>
            <LabeledList.Item label="Дата реєстрації">
              {data_account_join_date}
            </LabeledList.Item>
            <LabeledList.Item label="Перший вхід на сервер">
              {data_player_join_date}
            </LabeledList.Item>
            <LabeledList.Item label="Версія BYOND">
              {data_byond_version}
            </LabeledList.Item>
            <LabeledList.Item label="Попередні імена">
              {data_old_names}
            </LabeledList.Item>
            <LabeledList.Item label="Discord">
              {discord_id &&
              discord_id !== 'Not found' &&
              discord_id !== 'Database error' &&
              discord_id !== 'No ckey found' ? (
                <Box color="good">{`<@${discord_id}>`}</Box>
              ) : discord_id === 'Not found' ? (
                <Box color="bad">ID Discord не знайдено</Box>
              ) : discord_id === 'Database error' ? (
                <Box color="bad">Помилка бази даних</Box>
              ) : discord_id === 'No ckey found' ? (
                <Box color="bad">CKey не знайдено</Box>
              ) : (
                <Button
                  icon="discord"
                  color="purple"
                  compact
                  disabled={!hasAnyKey}
                  onClick={() => act('show_discord_id')}
                >
                  Запитати ID
                </Button>
              )}
            </LabeledList.Item>
          </LabeledList>
        </Collapsible>
      </Section>
    </Section>
  );
};

const FunActions = () => {
  const { act } = useBackend<Data>();

  const colours = {
    White: '#a4bad6',
    Dark: '#42474D',
    Red: '#c51e1e',
    'Red Bright': '#FF0000',
    Velvet: '#660015',
    Green: '#059223',
    Blue: '#6685f5',
    Purple: '#800080',
    'Purple Dark': '#5000A0',
    Narsie: '#973e3b',
    Ratvar: '#BE8700',
  };

  const [lockExplode, setLockExplode] = useState(true);
  const [empMode, setEmpMode] = useState(false);
  const [expPower, setExpPower] = useState(8);
  const [narrateSize, setNarrateSize] = useState(1);
  const [narrateMessage, setNarrateMessage] = useState('');
  const [narrateColour, setNarrateColour] = useState(Object.keys(colours)[0]);
  const [narrateFont, setNarrateFont] = useState('Verdana');
  const [narrateBold, setNarrateBold] = useState(false);
  const [narrateItalic, setNarrateItalic] = useState(false);
  const [narrateGlobal, setNarrateGlobal] = useState(false);
  const [narrateRange, setNarrateRange] = useState(7);

  const narrateStyles = {
    color: colours[narrateColour],
    'font-size': `${narrateSize}rem`,
    'font-weight': narrateBold ? 'bold' : '',
    'font-family': narrateFont,
    'font-style': narrateItalic ? 'italic' : '',
  };

  return (
    <Section fill>
      <NoticeBox info textAlign="center">
        Центр дії цих команд — середина ВАШОГО екрана
      </NoticeBox>

      <Section
        title="Вибух"
        buttons={
          <>
            <Button.Checkbox
              checked={empMode}
              color="transparent"
              onClick={() => setEmpMode(!empMode)}
            >
              Режим ЕМІ
            </Button.Checkbox>
            <Button
              icon={lockExplode ? 'lock' : 'lock-open'}
              onClick={() => setLockExplode(!lockExplode)}
              color={lockExplode ? 'green' : 'bad'}
            >
              {lockExplode ? 'Заблоковано' : 'Розблоковано'}
            </Button>
          </>
        }
      >
        <Flex align="right" grow={1} mt={1}>
          <Flex.Item>
            <Button
              width="100%"
              height="100%"
              color="red"
              disabled={lockExplode}
              onClick={() =>
                act('explode', { power: expPower, emp_mode: empMode })
              }
            >
              <Box height="100%" pt={2} pb={2} textAlign="center">
                Підірвати
              </Box>
            </Button>
          </Flex.Item>
          <Flex.Item ml={1} grow={1}>
            <Slider
              unit="Радіус"
              value={expPower}
              stepPixelSize={15}
              onChange={(e, value) => setExpPower(value)}
              ranges={{
                green: [0, 8],
                orange: [8, 15],
                red: [15, 30],
              }}
              minValue={1}
              maxValue={30}
              height="100%"
            />
          </Flex.Item>
        </Flex>
      </Section>
      <Section
        title="Оповідь"
        buttons={
          <Button
            icon={narrateGlobal ? 'check-square-o' : 'square-o'}
            color={narrateGlobal ? 'red' : 'transparent'}
            onClick={() => setNarrateGlobal(!narrateGlobal)}
          >
            Для всіх
          </Button>
        }
      >
        <Flex width="100%">
          <Flex width="100%" wrap>
            <Flex.Item width="52%">
              <LabeledList>
                <LabeledList.Item label="Колір">
                  <Dropdown
                    width="calc(100% - 1rem)"
                    options={Object.keys(colours)}
                    selected={narrateColour}
                    onSelected={(value) => setNarrateColour(value)}
                  />
                </LabeledList.Item>
                <LabeledList.Item label="Шрифт">
                  <Dropdown
                    width="calc(100% - 1rem)"
                    selected={narrateFont}
                    options={[
                      'Verdana',
                      'Consolas',
                      'Trebuchet MS',
                      'Comic Sans MS',
                      'Times New Roman',
                    ]}
                    onSelected={(value) => setNarrateFont(value)}
                  />
                </LabeledList.Item>
              </LabeledList>
            </Flex.Item>
            <Flex.Item width="20%">
              <LabeledList>
                <LabeledList.Item label="Жирний">
                  <Button.Checkbox
                    checked={narrateBold}
                    height="100%"
                    color="transparent"
                    onClick={() => setNarrateBold(!narrateBold)}
                  />
                </LabeledList.Item>
                <LabeledList.Item label="Курсив">
                  <Button.Checkbox
                    checked={narrateItalic}
                    height="100%"
                    color="transparent"
                    onClick={() => setNarrateItalic(!narrateItalic)}
                  />
                </LabeledList.Item>
              </LabeledList>
            </Flex.Item>
            <Flex.Item width="28%">
              <LabeledList>
                <LabeledList.Item label="Розмір">
                  <NumberInput
                    width="100%"
                    value={narrateSize}
                    minValue={1}
                    maxValue={6}
                    unit="rem"
                    // align="center"
                    step={1}
                    stepPixelSize={25}
                    onChange={(value) => setNarrateSize(value)}
                  />
                </LabeledList.Item>
                {!narrateGlobal && (
                  <LabeledList.Item label="Радіус">
                    <NumberInput
                      width="100%"
                      value={narrateRange}
                      minValue={1}
                      maxValue={14}
                      unit="тайлів"
                      step={1}
                      // align="center"
                      stepPixelSize={25}
                      onChange={(value) => setNarrateRange(value)}
                    />
                  </LabeledList.Item>
                )}
              </LabeledList>
            </Flex.Item>
          </Flex>
        </Flex>

        <Flex mt="1rem">
          <Flex.Item width="100%" mr="1rem">
            <Input
              width="100%"
              my=".5rem"
              onChange={(value) => setNarrateMessage(value)}
            />
          </Flex.Item>

          <Button
            color="green"
            p=".5rem"
            textAlign="center"
            disabled={!narrateMessage}
            onClick={() =>
              act('narrate', {
                message: narrateMessage,
                classes: narrateStyles,
                range: narrateRange,
                mode_global: narrateGlobal,
              })
            }
          >
            Надіслати
          </Button>
        </Flex>

        <Box
          style={narrateStyles}
          mt="1rem"
          pl=".5rem"
          width="37rem"
          maxWidth="37rem"
        >
          {narrateMessage}
        </Box>
      </Section>
    </Section>
  );
};

const OtherActions = () => {
  const { act, data } = useBackend<Data>();
  const { mob_type, client_ckey } = data;

  return (
    <Section fill>
      <Section title="Інші дії">
        <Button
          width="100%"
          p=".5rem"
          mb=".5rem"
          textAlign="center"
          disabled={!client_ckey}
          onClick={() => act('job_exemption_panel')}
        >
          Винятки для посад
        </Button>
        <Button
          width="100%"
          p=".5rem"
          mb=".5rem"
          textAlign="center"
          disabled={!client_ckey}
          onClick={() => act('commend')}
        >
          Відзначити поведінку
        </Button>
        <Button
          width="100%"
          p=".5rem"
          mb=".5rem"
          textAlign="center"
          disabled={!client_ckey}
          onClick={() => act('play_sound_to')}
        >
          Програти звук
        </Button>
        <Button
          width="100%"
          p=".5rem"
          mb=".5rem"
          textAlign="center"
          disabled={!mob_type.includes('/mob/living/silicon/robot')}
          onClick={() => act('borg_panel')}
        >
          Панель кіборгів
        </Button>
      </Section>
    </Section>
  );
};
