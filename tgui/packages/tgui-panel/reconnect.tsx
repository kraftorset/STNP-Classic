import { Button } from 'tgui-core/components';
import { useUiText } from "./stnpPhase51";


let url: string | null = null;

setInterval(() => {
  Byond.winget('', 'url').then((currentUrl) => {
    // Sometimes, for whatever reason, BYOND will give an IP with a :0 port.
    if (currentUrl && !currentUrl.match(/:0$/)) {
      url = currentUrl;
    }
  });
}, 5000);

export function ReconnectButton() {
  const stnpText = useUiText();
  if (!url) {
    return null;
  }

  return (
    <>
      <Button
        color="white"
        onClick={() => {
          Byond.command('.reconnect');
        }}
      >{stnpText("Reconnect")}</Button>
      <Button
        color="white"
        icon="power-off"
        tooltip={stnpText("Relaunch game")}
        tooltipPosition="bottom-end"
        onClick={() => {
          location.href = `byond://${url}`;
          Byond.command('.quit');
        }}
      />
    </>
  );
}
