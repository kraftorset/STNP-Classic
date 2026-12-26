import { setupInterfaceLanguage } from 'common/interfaceLanguage';
import { createRoot, type Root } from 'react-dom/client';

import { TguiSay } from './TguiSay';

setupInterfaceLanguage();

let reactRoot: Root | null = null;

document.onreadystatechange = () => {
  if (document.readyState !== 'complete') return;

  if (!reactRoot) {
    const root = document.getElementById('react-root');
    reactRoot = createRoot(root!);
  }

  reactRoot.render(<TguiSay />);
};
