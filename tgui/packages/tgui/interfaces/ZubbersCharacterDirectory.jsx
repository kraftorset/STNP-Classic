import { useState } from 'react';
import {
  Button,
  Icon,
  Input,
  LabeledList,
  Section,
  Table,
  Tooltip,
} from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { useUiText } from "../stnpPhase51";


const erpTagColor = {
  Unset: '#000000',
  'Top - Dom': '#410308',
  'Top - Switch': '#410308',
  'Top - Sub': '#410308',
  'Verse-Top - Dom': '#3d003b',
  'Verse-Top - Switch': '#3d003b',
  'Verse-Top - Sub': '#3d003b',
  'Verse - Dom': '#310042',
  'Verse - Switch': '#310042',
  'Verse - Sub': '#310042',
  'Verse-Bottom - Dom': '#29084b',
  'Verse-Bottom - Switch': '#29084b',
  'Verse-Bottom - Sub': '#29084b',
  'Bottom - Dom': '#002f51',
  'Bottom - Switch': '#002f51',
  'Bottom - Sub': '#002f51',
  'Check OOC Notes': '#333333',
  'Ask (L)OOC': '#333333',
  No: '#131313',
  Yes: '#002901',
};

export const ZubbersCharacterDirectory = (props) => {
  const stnpText = useUiText();
  const { data } = useBackend();

  const {
    showAdultProfileFields,
    personalVisibility,
    personalAttraction,
    personalGender,
    personalErpTag,
    personalVoreTag,
    personalHypnoTag,
    personalNonconTag,
    // SPLURT EDIT START: EXTRA TAGS
    personalExtremeTag,
    personalExtremeHarmTag,
    personalUnholyTag,
    // SPLURT EDIT END: EXTRA TAGS
  } = data;

  return (
    <Window width={900} height={640} resizeable>
      <Window.Content scrollable>
        <Section title={stnpText("Controls")}>
          <LabeledList>
            <LabeledList.Item label={stnpText("Visibility")}>
              <Button fluid>
                {personalVisibility ? stnpText("Shown") : stnpText("Not Shown")}
              </Button>
            </LabeledList.Item>
            <LabeledList.Item label={stnpText("Attraction")}>
              <Button fluid>{personalAttraction}</Button>
            </LabeledList.Item>
            <LabeledList.Item label={stnpText("Gender")}>
              <Button fluid>{personalGender}</Button>
            </LabeledList.Item>
            {showAdultProfileFields && (
              <>
                <LabeledList.Item label="ERP">
                  <Button fluid>{personalErpTag}</Button>
                </LabeledList.Item>
                <LabeledList.Item label={stnpText("Vore")}>
                  <Button fluid>{personalVoreTag}</Button>
                </LabeledList.Item>
                <LabeledList.Item label={stnpText("Hypno")}>
                  <Button fluid>{personalHypnoTag}</Button>
                </LabeledList.Item>
                <LabeledList.Item label={stnpText("Noncon")}>
                  <Button fluid>{personalNonconTag}</Button>
                </LabeledList.Item>
                {/* SPLURT EDIT START: EXTRA TAGS */}
                <LabeledList.Item label={stnpText("Extreme")}>
                  <Button fluid>{personalExtremeTag}</Button>
                </LabeledList.Item>
                <LabeledList.Item label={stnpText("Extreme Harm")}>
                  <Button fluid>{personalExtremeHarmTag}</Button>
                </LabeledList.Item>
                <LabeledList.Item label={stnpText("Unholy")}>
                  <Button fluid>{personalUnholyTag}</Button>
                </LabeledList.Item>
                {/* SPLURT EDIT END: EXTRA TAGS */}
              </>
            )}
          </LabeledList>
        </Section>
        <CharacterDirectoryList />
      </Window.Content>
    </Window>
  );
};

const CharacterDirectoryList = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend();

  const { directory, canOrbit, showAdultProfileFields } = data;
  const [searchTerm, setSearchTerm] = useState('');

  const [sortId, setSortId] = useState('name');
  const [sortOrder, setSortOrder] = useState('asc');

  const handleSort = (id) => {
    if (sortId === id) {
      setSortOrder(sortOrder === 'asc' ? 'desc' : 'asc');
    } else {
      setSortId(id);
      setSortOrder('desc'); // Set to descending on new sort
    }
  };

  const handleRandomView = () => {
    if (directory.length > 0) {
      const randomIndex = Math.floor(Math.random() * directory.length);
      const randomCharacter = directory[randomIndex];
      act('view', { ref: randomCharacter.ref });
    }
  };

  const filteredDirectory = directory.filter((character) =>
    character.name.toLowerCase().includes(searchTerm.toLowerCase()),
  );

  const erpOrder = [
    'Top - Dom',
    'Top - Switch',
    'Top - Sub',
    'Bottom - Dom',
    'Bottom - Switch',
    'Bottom - Sub',
    'Verse - Dom',
    'Verse - Switch',
    'Verse - Sub',
    'Verse-Top - Dom',
    'Verse-Top - Switch',
    'Verse-Top - Sub',
    'Verse-Bottom - Dom',
    'Verse-Bottom - Switch',
    'Verse-Bottom - Sub',
    'Yes',
    'Check OOC Notes',
    'Ask (L)OOC',
    'No',
    'Unset',
  ];

  const sortedDirectory = filteredDirectory.slice().sort((a, b) => {
    if (sortId === 'erp') {
      const indexA = erpOrder.indexOf(a.erp);
      const indexB = erpOrder.indexOf(b.erp);
      return sortOrder === 'desc' ? indexA - indexB : indexB - indexA; // Toggle between descending and ascending
    }

    const sortOrderValue = sortOrder === 'asc' ? 1 : -1;
    return sortOrderValue * (a[sortId] ?? "").localeCompare(b[sortId] ?? "");
  });

  return (
    <Section
      title={stnpText("Directory")}
      buttons={
        <>
          <Button icon="sync" onClick={() => act('refresh')}>
            {stnpText("Refresh")}
          </Button>
          <Tooltip content={stnpText("Display a random player's advert. Click if you dare.")}>
            <Button icon="random" onClick={handleRandomView}>
              {stnpText("I Feel Lucky")}
            </Button>
          </Tooltip>
        </>
      }
    >
      <Input
        placeholder={stnpText("Search name...")}
        onChange={setSearchTerm}
        value={searchTerm}
        mb={2}
      />
      <Table>
        <Table.Row bold>
          <SortButton
            id="name"
            sortId={sortId}
            sortOrder={sortOrder}
            onClick={handleSort}
          >{stnpText("Name")}</SortButton>
          <SortButton
            id="species"
            sortId={sortId}
            sortOrder={sortOrder}
            onClick={handleSort}
          >{stnpText("Species")}</SortButton>
          <SortButton
            id="attraction"
            sortId={sortId}
            sortOrder={sortOrder}
            onClick={handleSort}
          >{stnpText("Attraction")}</SortButton>
          <SortButton
            id="gender"
            sortId={sortId}
            sortOrder={sortOrder}
            onClick={handleSort}
          >{stnpText("Gender")}</SortButton>
          {showAdultProfileFields && (
            <>
              <SortButton
                id="erp"
                sortId={sortId}
                sortOrder={sortOrder}
                onClick={handleSort}
              >
                ERP
              </SortButton>
              <SortButton
                id="vore"
                sortId={sortId}
                sortOrder={sortOrder}
                onClick={handleSort}
              >{stnpText("Vore")}</SortButton>
              <SortButton
                id="hypno"
                sortId={sortId}
                sortOrder={sortOrder}
                onClick={handleSort}
              >{stnpText("Hypno")}</SortButton>
              <SortButton
                id="noncon"
                sortId={sortId}
                sortOrder={sortOrder}
                onClick={handleSort}
              >{stnpText("Noncon")}</SortButton>
              {/* SPLURT EDIT START: EXTRA TAGS */}
              <SortButton
                id="extreme"
                sortId={sortId}
                sortOrder={sortOrder}
                onClick={handleSort}
              >{stnpText("Extreme")}</SortButton>
              <SortButton
                id="extremeharm"
                sortId={sortId}
                sortOrder={sortOrder}
                onClick={handleSort}
              >{stnpText("Extreme Harm")}</SortButton>
              <SortButton
                id="unholy"
                sortId={sortId}
                sortOrder={sortOrder}
                onClick={handleSort}
              >{stnpText("Unholy")}</SortButton>
              {/* SPLURT EDIT END: EXTRA TAGS */}
            </>
          )}
          <Table.Cell collapsing textAlign="right">{stnpText("Advert")}</Table.Cell>
        </Table.Row>
        {sortedDirectory.map((character, i) => (
          <Table.Row key={i} backgroundColor={erpTagColor[character.erp]}>
            <Table.Cell p={1}>
              {canOrbit ? (
                <Button
                  color={erpTagColor[character.erp]}
                  icon="ghost"
                  tooltip={stnpText("Orbit")}
                  onClick={() => act('orbit', { ref: character.ref })}
                >
                  {character.name}
                </Button>
              ) : (
                character.name
              )}
            </Table.Cell>
            <Table.Cell>{character.species}</Table.Cell>
            <Table.Cell>{character.attraction}</Table.Cell>
            <Table.Cell>{character.gender}</Table.Cell>
            {showAdultProfileFields && (
              <>
                <Table.Cell>{character.erp}</Table.Cell>
                <Table.Cell>{character.vore}</Table.Cell>
                <Table.Cell>{character.hypno}</Table.Cell>
                <Table.Cell>{character.noncon}</Table.Cell>
                {/* SPLURT EDIT START: EXTRA TAGS */}
                <Table.Cell>{character.extreme}</Table.Cell>
                <Table.Cell>{character.extremeharm}</Table.Cell>
                <Table.Cell>{character.unholy}</Table.Cell>
                {/* SPLURT EDIT END: EXTRA TAGS */}
              </>
            )}
            <Table.Cell collapsing textAlign="right">
              <Button
                onClick={() => act('view', { ref: character.ref })}
                color="transparent"
                icon="sticky-note"
                mr={1}
              >
                {stnpText("View")}
              </Button>
            </Table.Cell>
          </Table.Row>
        ))}
      </Table>
    </Section>
  );
};

const SortButton = ({ id, sortId, sortOrder, onClick, children }) => (
  <Table.Cell collapsing>
    <Button
      width="100%"
      color={sortId !== id ? 'transparent' : undefined}
      onClick={() => onClick(id)}
    >
      {children}
      {sortId === id && (
        <Icon
          name={sortOrder === 'asc' ? 'sort-up' : 'sort-down'}
          ml="0.25rem;"
        />
      )}
    </Button>
  </Table.Cell>
);
