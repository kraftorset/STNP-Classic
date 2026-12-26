import { expect, it, spyOn } from 'bun:test';
import { act, fireEvent, render, screen } from '@testing-library/react';
import { getInterfaceLanguage, setupInterfaceLanguage } from 'common/interfaceLanguage';

import * as actions from '../events/act';
import { gameDataAtom, store } from '../events/store';
import { AlertModal } from './AlertModal';

it('keeps the selected button ID when an open confirmation changes language', () => {
  const originalLanguage = getInterfaceLanguage();
  const originalData = store.get(gameDataAtom);
  const send = spyOn(actions, 'sendAct');
  const geometry = spyOn(HTMLCanvasElement.prototype, 'getContext')
    .mockReturnValue({ measureText: () => ({ width: 25 }) } as unknown as CanvasRenderingContext2D);
  let notify: (payload: { language: string }) => void = () => {};
  const subscribe = spyOn(Byond, 'subscribeTo').mockImplementation((type, callback) => {
    if (type === 'stnp/interfaceLanguage') notify = callback;
  });

  try {
    setupInterfaceLanguage();
    notify({ language: 'en' });
    store.set(gameDataAtom, {
      buttons: ['Ghost', 'Stay in Body'],
      message: 'Continue?',
      title: 'Confirm',
      localized: {
        buttons: ['Стати привидом', 'Залишитися в тілі'],
        message: 'Продовжити?',
        title: 'Підтвердження',
      },
    });
    render(<AlertModal />);
    expect(screen.getByText('Ghost')).toBeDefined();
    act(() => notify({ language: 'uk' }));
    expect(screen.getByText('Продовжити?')).toBeDefined();
    fireEvent.click(screen.getByText('Стати привидом'));
    expect(send).toHaveBeenCalledWith('choose', { choice: 'Ghost' });
  } finally {
    act(() => notify({ language: originalLanguage }));
    store.set(gameDataAtom, originalData);
    subscribe.mockRestore();
    geometry.mockRestore();
    send.mockRestore();
  }
});
