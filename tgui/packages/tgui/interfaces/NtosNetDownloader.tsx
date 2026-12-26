import { sortBy } from 'es-toolkit';
import { filter } from 'es-toolkit/compat';
import { useState } from 'react';
import {
  Box,
  Button,
  Icon,
  Input,
  LabeledList,
  NoticeBox,
  ProgressBar,
  Section,
  Stack,
  Tabs,
} from 'tgui-core/components';
import { scale, toFixed } from 'tgui-core/math';
import type { BooleanLike } from 'tgui-core/react';
import { createSearch } from 'tgui-core/string';

import { useBackend } from '../backend';
import { NtosWindow } from '../layouts';
import { ntosSearchLabel, useNtosLabel } from '../ntosLabels';
import { useUiText } from "../stnpPhase53";


type Data = {
  disk_size: number;
  disk_used: number;
  downloadcompletion: number;
  downloading: BooleanLike;
  downloadname: string;
  downloadsize: number;
  error: string | false;
  error_id?: "save_failed";
  emagged: BooleanLike;
  categories: string[];
  programs: ProgramData[];
};

type ProgramData = {
  icon: string;
  filename: string;
  filedesc: string;
  fileinfo: string;
  category: string;
  installed: BooleanLike;
  compatible: BooleanLike;
  size: number;
  access: BooleanLike;
  verifiedsource: BooleanLike;
};

export const NtosNetDownloader = (props) => {
  const stnpText = useUiText();
  const programLabel = useNtosLabel();
  const { act, data } = useBackend<Data>();
  const {
    disk_size,
    disk_used,
    downloadcompletion,
    downloading,
    downloadname,
    downloadsize,
    error,
    error_id,
    emagged,
    categories = [],
    programs = [],
  } = data;
  const all_categories = categories;
  const downloadpercentage = toFixed(
    scale(downloadcompletion, 0, downloadsize) * 100,
  );
  const [selectedCategory, setSelectedCategory] = useState(categories[0]);
  const [searchItem, setSearchItem] = useState('');
  const search = createSearch<ProgramData>(
    searchItem,
    (program) => ntosSearchLabel(program.filedesc),
  );
  let items =
    searchItem.length > 0
      ? // If we have a query, search everything for it.
        filter(programs, search)
      : // Otherwise, show respective programs for the category.
        filter(programs, (program) => program.category === selectedCategory);
  // This sorts all programs in the lists by name and compatibility
  items = sortBy(items, [
    (program: ProgramData) => !program.compatible,
    (program: ProgramData) => program.filedesc,
  ]);
  if (!emagged) {
    // This filters the list to only contain verified programs
    items = filter(items, (program) => program.verifiedsource === 1);
  }
  const disk_free_space = downloading
    ? disk_size - Number(toFixed(disk_used + downloadcompletion))
    : disk_size - disk_used;

  return (
    <NtosWindow width={600} height={600}>
      <NtosWindow.Content scrollable>
        {!!error && (
          <NoticeBox>
            <Box mb={1}>{error_id === "save_failed" ? stnpText(error) : error}</Box>
            <Button content={stnpText("Reset")} onClick={() => act('PRG_reseterror')} />
          </NoticeBox>
        )}
        <Section>
          <LabeledList>
            <LabeledList.Item
              label={stnpText("Hard drive")}
              buttons={
                (!!downloading && (
                  <Button
                    icon="spinner"
                    iconSpin={1}
                    tooltipPosition="left"
                    tooltip={
                      !!downloading &&
                      stnpText("Download: {#0}.prg ({#1}%)", downloadname, downloadpercentage)
                    }
                  />
                )) ||
                (!!downloadname && (
                  <Button
                    color="good"
                    icon="download"
                    tooltipPosition="left"
                    tooltip={stnpText("{#0}.prg downloaded", downloadname)}
                  />
                ))
              }
            >
              <ProgressBar
                value={downloading ? disk_used + downloadcompletion : disk_used}
                minValue={0}
                maxValue={disk_size}
              >
                <Box textAlign="left">
                  {stnpText("{#0} GQ free of {#1} GQ", disk_free_space, disk_size)}
                </Box>
              </ProgressBar>
            </LabeledList.Item>
          </LabeledList>
        </Section>
        <Section>
          <Input
            autoFocus
            height="23px"
            placeholder={stnpText("Search program name...")}
            fluid
            value={searchItem}
            onChange={setSearchItem}
          />
        </Section>
        <Stack>
          <Stack.Item minWidth="105px" shrink={0} basis={0}>
            <Tabs vertical>
              {categories.map((category) => (
                <Tabs.Tab
                  key={category}
                  selected={category === selectedCategory}
                  onClick={() => setSelectedCategory(category)}
                >
                  {programLabel(category)}
                </Tabs.Tab>
              ))}
            </Tabs>
          </Stack.Item>
          <Stack.Item grow={1} basis={0}>
            {items?.map((program) => (
              <Program key={program.filename} program={program} />
            ))}
          </Stack.Item>
        </Stack>
      </NtosWindow.Content>
    </NtosWindow>
  );
};

const Program = (props) => {
  const stnpText = useUiText();
  const programLabel = useNtosLabel();
  const { program } = props;
  const { act, data } = useBackend<Data>();
  const {
    disk_size,
    disk_used,
    downloading,
    downloadname,
    downloadcompletion,
    emagged,
  } = data;
  const disk_free = disk_size - disk_used;
  return (
    <Section>
      <Stack align="baseline">
        <Stack.Item grow bold>
          <Icon name={program.icon} mr={1} />
          {programLabel(program.filedesc)}
        </Stack.Item>
        <Stack.Item
          shrink={0}
          width="48px"
          textAlign="right"
          color="label"
          nowrap
        >
          {program.size} GQ
        </Stack.Item>
        <Stack.Item shrink={0} width="134px" textAlign="right">
          {(downloading && program.filename === downloadname && (
            <ProgressBar
              width="101px"
              height="23px"
              color="good"
              minValue={0}
              maxValue={program.size}
              value={downloadcompletion}
            />
          )) ||
            (!program.installed &&
              program.compatible &&
              program.access &&
              program.size < disk_free && (
                <Button
                  bold
                  icon="download"
                  content={stnpText("Download")}
                  disabled={downloading}
                  tooltipPosition="left"
                  tooltip={!!downloading && stnpText("Awaiting download completion...")}
                  onClick={() =>
                    act('PRG_downloadfile', {
                      filename: program.filename,
                    })
                  }
                />
              )) || (
              <Button
                bold
                icon={program.installed ? 'check' : 'times'}
                color={
                  program.installed
                    ? 'good'
                    : !program.compatible
                      ? 'bad'
                      : 'grey'
                }
                content={
                  program.installed
                    ? stnpText("Installed")
                    : !program.compatible
                      ? stnpText("Incompatible")
                      : !program.access
                        ? stnpText("No Access")
                        : stnpText("No Space")
                }
              />
            )}
        </Stack.Item>
      </Stack>
      <Box mt={1} italic color="label">
        {programLabel(program.fileinfo)}
      </Box>
      {!program.verifiedsource && (
        <NoticeBox mt={1} mb={0} danger fontSize="12px">{stnpText("Unverified source. Please note that Nanotrasen does not recommend download and usage of software from non-official servers.")}</NoticeBox>
      )}
    </Section>
  );
};
