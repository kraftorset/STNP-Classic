import { expect, it, spyOn } from 'bun:test';
import { fireEvent, render, screen } from '@testing-library/react';
import { type ReactNode, useContext, useState } from 'react';
import * as actions from '../../../events/act';
import { gameDataAtom, store } from '../../../events/store';
import { LanguagePicker, PreferenceLanguage } from '../language';
import { JoblessRole } from '../types';
import { ServerPrefs } from '../useServerPrefs';
import { JobsPage } from './JobsPage';

function TestPreferenceLanguage({ children }: { children: ReactNode }) {
  const [language, setLanguage] = useState<'uk' | 'en'>('uk');
  return (
    <PreferenceLanguage serverLanguage={language} onChange={setLanguage}>
      {children}
    </PreferenceLanguage>
  );
}

function Example() {
  const defaults = useContext(ServerPrefs)!;
  return (
    <ServerPrefs.Provider
      value={{
        ...defaults,
        jobs: {
          departments: { Captain: { head: 'Captain', color: 'blue' } },
          jobs: {
            Captain: {
              department: 'Captain',
              description: 'A description only known to the server.',
              alt_titles: ['Captain', 'Station Commander'],
            },
            'Chief Engineer': {
              department: 'Captain',
              description: 'An engineering job.',
              alt_titles: ['Chief Engineer', 'Construction Coordinator', 'Head of Supermatter'],
            },
            'Event Officer': {
              department: 'Captain',
              description: 'Another description only known to the server.',
            },
            Cook: {
              department: 'Captain',
              description: 'Serve food,   cook meat,\n keep the crew fed.',
            },
          },
          jobs_sorted: ['Captain', 'Chief Engineer', 'Event Officer', 'Cook'],
        },
      }}
    >
      <TestPreferenceLanguage>
        <LanguagePicker />
        <JobsPage />
      </TestPreferenceLanguage>
    </ServerPrefs.Provider>
  );
}

it('translates job labels, titles and experience display while preserving action values', async () => {
  const send = spyOn(actions, 'sendAct');
  const previousData = store.get(gameDataAtom);
  store.set(gameDataAtom, {
    character_preferences: { misc: { joblessrole: JoblessRole.BeOverflow } },
    character_profiles: ['Alice'],
    job_preferences: [],
    job_alt_titles: { 'Chief Engineer': 'Construction Coordinator' },
    overflow_role: 'Assistant',
    job_required_experience: {
      Cook: { experience_type: 'Service', required_playtime: 90 },
    },
  });

  try {
    render(<Example />);
    expect(screen.getByText('Event Officer')).toBeTruthy();
    const cook = screen.getByText('Кухар');
    fireEvent.mouseEnter(cook);
    fireEvent.mouseMove(cook);
    expect(await screen.findByText(/Подавайте їжу.*екіпаж був ситий/)).toBeTruthy();
    expect(screen.getByText(/2 год.*Обслуговування/)).toBeTruthy();
    expect(screen.getByText(/посада недоступна.*Асистент/)).toBeTruthy();

    const selectedTitle = screen.getByText('Капітан');
    fireEvent.click(selectedTitle);
    fireEvent.click(await screen.findByText('Командир станції'));
    expect(send).toHaveBeenCalledWith('set_job_title', {
      job: 'Captain',
      new_title: 'Station Commander',
    });

    fireEvent.click(screen.getByText('Координатор будівництва'));
    fireEvent.click(await screen.findByText('Керівник надматерії'));
    expect(send).toHaveBeenCalledWith('set_job_title', {
      job: 'Chief Engineer',
      new_title: 'Head of Supermatter',
    });

    fireEvent.click(screen.getByText('EN'));
    expect(screen.getByText('Construction Coordinator', { selector: 'span' })).toBeTruthy();
    expect(screen.getByText('Captain', { selector: 'span' })).toBeTruthy();
    expect(screen.getByText('Cook')).toBeTruthy();
    expect(screen.getByText('2h as Service')).toBeTruthy();
    expect(screen.getByText('Join as Assistant if unavailable')).toBeTruthy();
  } finally {
    send.mockRestore();
    store.set(gameDataAtom, previousData);
  }
});
