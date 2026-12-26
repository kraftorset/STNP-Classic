import { Button, NoticeBox, Section, Stack, Table } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';
import { useBackend } from '../backend';
import { NtosWindow } from '../layouts';
import { useUiText } from "../stnpPhase53";


type FaxInfoList = {
  id: string;
  name: string;
  location: string;
  muted: BooleanLike;
};

type Data = {
  faxes_info: FaxInfoList[];
};

export const NtosFaxBond = (props) => {
  return (
    <NtosWindow width={400} height={500}>
      <NtosWindow.Content scrollable>
        <NtosFaxBondContent />
      </NtosWindow.Content>
    </NtosWindow>
  );
};

export const NtosFaxBondContent = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend<Data>();
  const { faxes_info = [] } = data;
  return (
    <>
      <NoticeBox>{stnpText("Scan any fax to be notified when it receives a message.")}</NoticeBox>
      {!!faxes_info.length && (
        <Section>
          <Table>
            <Table.Row header>
              <Table.Cell>{stnpText("ID")}</Table.Cell>
              <Table.Cell>{stnpText("Name")}</Table.Cell>
              <Table.Cell>{stnpText("Location")}</Table.Cell>
              <Table.Cell />
            </Table.Row>
            {faxes_info.map((fax) => (
              <Table.Row className="candystripe" key={fax.id}>
                <Table.Cell py={1} verticalAlign="middle">
                  {fax.id}
                </Table.Cell>
                <Table.Cell py={1} verticalAlign="middle">
                  {fax.name}
                </Table.Cell>
                <Table.Cell py={1} verticalAlign="middle">
                  {fax.location}
                </Table.Cell>
                <Table.Cell py={1} verticalAlign="middle" collapsing>
                  <Stack>
                    <Button
                      fluid
                      icon={fax.muted ? 'bell-slash' : 'bell'}
                      color={fax.muted ? 'red' : 'default'}
                      tooltip={
                        fax.muted
                          ? stnpText("Unmute Notifications")
                          : stnpText("Mute Notifications")
                      }
                      onClick={() => act('mute', { id: fax.id })}
                    />
                    <Button.Confirm
                      fluid
                      icon="link-slash"
                      tooltip={stnpText("Unsubscribe")}
                      confirmContent=""
                      confirmIcon="link-slash"
                      onClick={() => act('unsubscribe', { id: fax.id })}
                    />
                  </Stack>
                </Table.Cell>
              </Table.Row>
            ))}
          </Table>
        </Section>
      )}
    </>
  );
};
