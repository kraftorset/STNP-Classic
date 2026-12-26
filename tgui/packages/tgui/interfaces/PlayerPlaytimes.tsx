import {
  Box,
  Button,
  Icon,
  Section,
  Table,
  Tooltip,
} from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';

type Data = {
  clients: {
    ckey: string;
    name: string;
    observer: boolean;
    ingame: boolean;
    new_account: string;
    playtime_hours: number;
    flags: {
      icon: string;
      tooltip: string;
    }[];
  }[];
};

export const PlayerPlaytimes = () => {
  const { act, data } = useBackend<Data>();
  const { clients } = data;
  return (
    <Window title="Ігровий час" width={600} height={700}>
      <Window.Content overflow="auto">
        <Section>
          <Table>
            <Table.Row>
              <Table.Cell>
                <center>
                  <Icon name="clock" />
                </center>
              </Table.Cell>
              <Table.Cell pb={1}>
                <center>CKey</center>
              </Table.Cell>
              <Table.Cell>
                <center>Ім’я персонажа</center>
              </Table.Cell>
              <Table.Cell>
                <center>Позначки</center>
              </Table.Cell>
              <Table.Cell>
                <center>Дії</center>
              </Table.Cell>
            </Table.Row>
            {clients.map((client) => (
              <Table.Row key={client.name} className="Table__row candystripe">
                <Table.Cell>
                  <center>
                    <Button
                      content={client.playtime_hours}
                      color="transparent"
                      tooltip="Переглянути ігровий час гравця"
                      tooltipPosition="bottom"
                      onClick={() =>
                        act('view_playtime', {
                          ckey: client.ckey,
                        })
                      }
                    />
                  </center>
                </Table.Cell>
                <Table.Cell>
                  <center>
                    {!!client.new_account && (
                      <Tooltip content={client.new_account}>
                        <Icon name="sparkles" />
                      </Tooltip>
                    )}{' '}
                    {client.ckey}
                  </center>
                </Table.Cell>
                <Table.Cell>
                  <center>
                    {!client.ingame ? (
                      <Box color="cyan">(У лобі)</Box>
                    ) : (
                      !!client.observer && (
                        <Tooltip content="Гравець спостерігає">
                          <Icon name="ghost" />
                        </Tooltip>
                      )
                    )}{' '}
                    {client.name}
                  </center>
                </Table.Cell>
                <Table.Cell>
                  <center>
                    {client.flags.map((flag) => (
                      <Button
                        key={flag.icon}
                        icon={flag.icon}
                        color="average"
                        tooltip={flag.tooltip}
                      />
                    ))}
                  </center>
                </Table.Cell>
                <Table.Cell>
                  <center>
                    <Button
                      content={<b>ПП</b>}
                      color="transparent"
                      tooltip="Написати гравцю приватно"
                      tooltipPosition="bottom"
                      onClick={() =>
                        act('admin_pm', {
                          ckey: client.ckey,
                        })
                      }
                    />
                    <Button
                      icon="user"
                      color="transparent"
                      tooltip="Відкрити панель гравця"
                      tooltipPosition="bottom"
                      onClick={() =>
                        act('player_panel', {
                          ckey: client.ckey,
                        })
                      }
                    />
                    <Button
                      icon="terminal"
                      color="transparent"
                      tooltip="Переглянути змінні"
                      tooltipPosition="bottom"
                      onClick={() =>
                        act('view_variables', {
                          ckey: client.ckey,
                        })
                      }
                    />
                    <Button
                      icon="ghost"
                      color="transparent"
                      tooltip="Стежити за гравцем"
                      tooltipPosition="bottom"
                      onClick={() =>
                        act('observe', {
                          ckey: client.ckey,
                        })
                      }
                    />
                  </center>
                </Table.Cell>
                <br />
              </Table.Row>
            ))}
          </Table>
        </Section>
      </Window.Content>
    </Window>
  );
};
