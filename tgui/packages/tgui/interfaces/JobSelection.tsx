import { useInterfaceLanguage } from 'common/interfaceLanguage';
import { toMerged } from 'es-toolkit';
import { Color } from 'tgui-core/color';
import {
  Box,
  Button,
  Icon,
  NoticeBox,
  Section,
  Stack,
  StyleableSection,
} from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { useUiText } from '../stnpPhase53';
import { useInterfaceJobText } from './PreferencesMenu/language';

function availableSlots(slots: number | '∞', ukrainian: boolean) {
  if (!ukrainian) {
    return `${slots} ${slots === 1 ? 'slot' : 'slots'} available`;
  }
  if (slots === '∞') {
    return 'Місць: ∞';
  }
  const last = slots % 10;
  const teen = slots % 100 >= 11 && slots % 100 <= 14;
  if (!teen && last === 1) {
    return `Доступне ${slots} місце`;
  }
  if (!teen && last >= 2 && last <= 4) {
    return `Доступні ${slots} місця`;
  }
  return `Доступно ${slots} місць`;
}

function formatShiftTime(seconds: number) {
  return [
    Math.floor(seconds / 3600),
    Math.floor(seconds / 60) % 60,
    seconds % 60,
  ].map((value) => String(value).padStart(2, '0')).join(':');
}

type Job = {
  unavailable_reason: string | null;
  command: BooleanLike;
  open_slots: number | '∞';
  used_slots: number;
  prioritized: BooleanLike;
  description: string;
  jobIcon: string;
};

type Department = {
  color: string;
  jobs: Record<string, Job>;
  open_slots: number | '∞';
};

type Data = {
  departments_static: Record<string, Department>;
  departments: Record<string, Department>;
  alert_state: string;
  shuttle_status: string;
  disable_jobs_for_non_observers: BooleanLike;
  priority: BooleanLike;
  round_duration: string;
  round_seconds: number;
  alert_level: { name: string; color: string }; // SKYRAT EDIT ADDITION - Alert level on jobs menu
};

type JobEntryProps = {
  jobName: string;
  job: Job;
  department: Department;
  jobIcon: string;
  onClick: () => void;
};

function JobEntry(props: JobEntryProps) {
  const { jobName, job, department, jobIcon, onClick } = props;
  const text = useUiText();
  const jobText = useInterfaceJobText();
  const label = jobText(jobName);

  return (
    <Button
      fluid
      style={{
        // Try not to think too hard about this one.
        backgroundColor: job.unavailable_reason
          ? '#949494' // Grey background
          : job.prioritized
            ? '#16fc0f' // Bright green background
            : Color.fromHex(department.color).darken(10).toString(),
        color: job.unavailable_reason
          ? '#616161' // Dark grey font
          : Color.fromHex(department.color).darken(90).toString(),
        fontSize: '1.1rem',
        whiteSpace: 'normal',
        height: 'auto',
        cursor: job.unavailable_reason ? 'initial' : 'pointer',
      }}
      tooltip={
        job.unavailable_reason ||
        (job.prioritized ? (
          <>
            <p style={{ marginTop: '0px' }}>
              <b>{text('The HoP wants more people in this job!')}</b>
            </p>
            {jobText(job.description ?? '')}
          </>
        ) : (
          jobText(job.description ?? '')
        ))
      }
      tooltipPosition="top"
      onClick={() => {
        !job.unavailable_reason && onClick();
      }}
    >
      <Stack fill>
        {jobIcon && (
          <Stack.Item>
            <Icon name={jobIcon} />
          </Stack.Item>
        )}
        <Stack.Item grow>{job.command ? <b>{label}</b> : label}</Stack.Item>
        <Stack.Item>
          <span
            style={{
              whiteSpace: 'nowrap',
            }}
          >
            {job.used_slots} / {job.open_slots}
          </span>
        </Stack.Item>
      </Stack>
    </Button>
  );
}

type DepartmentEntryProps = {
  name: string;
  department: Department;
};

function DepartmentEntry(props: DepartmentEntryProps) {
  const { name, department } = props;
  const { act } = useBackend<Data>();
  const jobText = useInterfaceJobText();
  const ukrainian = useInterfaceLanguage() === 'uk';

  return (
    <Box minWidth="30%">
      <StyleableSection
        title={
          <Stack wrap="wrap" align="baseline" justify="space-between">
            <Stack.Item>{jobText(name)}</Stack.Item>
            <Stack.Item
              style={{
                fontSize: '1rem',
                whiteSpace: 'nowrap',
                color: Color.fromHex(department.color).darken(60).toString(),
              }}
            >
              {availableSlots(department.open_slots, ukrainian)}
            </Stack.Item>
          </Stack>
        }
        style={{
          backgroundColor: department.color,
          marginBottom: '1em',
          breakInside: 'avoid-column',
        }}
        titleStyle={{
          'border-bottom-color': Color.fromHex(department.color)
            .darken(50)
            .toString(),
        }}
        textStyle={{
          color: Color.fromHex(department.color).darken(80).toString(),
        }}
      >
        <Stack vertical>
          {Object.entries(department.jobs).map(([name, job]) => (
            <Stack.Item key={name}>
              <JobEntry
                key={name}
                jobName={name}
                job={job}
                jobIcon={job.jobIcon}
                department={department}
                onClick={() => {
                  act('select_job', { job: name });
                }}
              />
            </Stack.Item>
          ))}
        </Stack>
      </StyleableSection>
    </Box>
  );
}

export function JobSelection(props) {
  const { act, data } = useBackend<Data>();
  const text = useUiText();
  const ukrainian = useInterfaceLanguage() === 'uk';
  if (!data?.departments_static) {
    return null; // Stop TGUI whitescreens with TGUI-dev!
  }

  const departments: Record<string, Department> = toMerged(
    data.departments,
    data.departments_static,
  );

  const { shuttle_status, round_duration } = data;

  return (
    <Window
      title={text('Latejoin Menu')}
      width={1012}
      /* SKYRAT EDIT CHANGE START - Expand UI for available jobs */
      height={shuttle_status ? 916 : 900 /* Hahahahahaha */}
      /* SKYRAT EDIT CHANGE END */
    >
      <Window.Content>
        <Section
          buttons={
            <Button
              onClick={() => act('select_job', { job: 'Random' })}
              tooltip={text("Roll target random job. You can re-roll or cancel your random job if you don't like it.")}
            >
              {text("Random Job!")}
            </Button>
          }
          fill
          scrollable
          title={
            <>
              {shuttle_status && <NoticeBox info>{shuttle_status}</NoticeBox>}
              {
                // SKYRAT EDIT ADDITION - Alert level on jobs menu
                <NoticeBox color={data.alert_level.color}>
                  {text('The current alert level is: {#0}', text(data.alert_level.name))}
                </NoticeBox>
              }
              <Box as="span" color="label">
                {ukrainian
                  ? text(
                      'Shift duration: {#0}',
                      Number.isFinite(data.round_seconds) ? formatShiftTime(data.round_seconds) : round_duration,
                    )
                  : text('It is currently {#0} into the shift.', round_duration)}
              </Box>
            </>
          }
        >
          <Box style={{ columns: '20em' }}>
            {Object.entries(departments).map(([name, department]) => (
              <DepartmentEntry key={name} name={name} department={department} />
            ))}
          </Box>
        </Section>
      </Window.Content>
    </Window>
  );
}
