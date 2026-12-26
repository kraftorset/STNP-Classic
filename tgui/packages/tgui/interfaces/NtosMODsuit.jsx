import { NoticeBox } from 'tgui-core/components';

import { useBackend } from '../backend';
import { NtosWindow } from '../layouts';
import { MODsuitContent } from './MODsuit';
import { useUiText } from "../stnpPhase53";


export const NtosMODsuit = (props) => {
  const { data } = useBackend();
  const { ui_theme } = data;
  return (
    <NtosWindow theme={ui_theme}>
      <NtosWindow.Content scrollable>
        <NtosMODsuitContent />
      </NtosWindow.Content>
    </NtosWindow>
  );
};

const NtosMODsuitContent = (props) => {
  const stnpText = useUiText();
  const { data } = useBackend();
  const { has_suit } = data;
  if (!has_suit) {
    return (
      <NoticeBox mt={1} mb={0} danger fontSize="12px">{stnpText("No Modular suit connected, please tap a suit on the application host to sync on")}</NoticeBox>
    );
  } else {
    return <MODsuitContent />;
  }
};
