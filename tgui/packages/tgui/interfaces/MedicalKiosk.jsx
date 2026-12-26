import {
  AnimatedNumber,
  Box,
  Button,
  Flex,
  Icon,
  LabeledList,
  ProgressBar,
  Section,
  Stack,
} from 'tgui-core/components';

import { useBackend, useSharedState } from '../backend';
import { Window } from '../layouts';
import { useUiText } from '../stnpPhase6';

export const MedicalKiosk = (props) => {
  const stationText = useUiText();
  const { act, data } = useBackend();
  const [scanIndex] = useSharedState('scanIndex');
  const { active_status_1, active_status_2, active_status_3, active_status_4 } =
    data;
  return (
    <Window width={575} height={420}>
      <Window.Content scrollable>
        <Flex mb={1}>
          <Flex.Item mr={1}>
            <Section minHeight="100%">
              <MedicalKioskScanButton
                index={1}
                icon="procedures"
                name="General Health Scan"
                description={stationText("\n                  Reads back exact values of your general health scan.\n                ")}
              />
              <MedicalKioskScanButton
                index={2}
                icon="heartbeat"
                name="Symptom Based Checkup"
                description={stationText("\n                  Provides information based on various non-obvious symptoms,\n                  like blood levels or disease status.\n                ")}
              />
              <MedicalKioskScanButton
                index={3}
                icon="radiation-alt"
                name="Neurological/Radiological Scan"
                description={stationText("\n                  Provides information about brain trauma and radiation.\n                ")}
              />
              <MedicalKioskScanButton
                index={4}
                icon="mortar-pestle"
                name="Chemical and Psychoactive Scan"
                description={stationText("\n                  Provides a list of consumed chemicals, as well as potential\n                  side effects.\n                ")}
              />
            </Section>
          </Flex.Item>
          <Flex.Item grow={1} basis={0}>
            <MedicalKioskInstructions />
          </Flex.Item>
        </Flex>
        {!!active_status_1 && scanIndex === 1 && <MedicalKioskScanResults1 />}
        {!!active_status_2 && scanIndex === 2 && <MedicalKioskScanResults2 />}
        {!!active_status_3 && scanIndex === 3 && <MedicalKioskScanResults3 />}
        {!!active_status_4 && scanIndex === 4 && <MedicalKioskScanResults4 />}
      </Window.Content>
    </Window>
  );
};

const MedicalKioskScanButton = (props) => {
  const stationText = useUiText();
  const { index, name, description, icon } = props;
  const { act, data } = useBackend();
  const [scanIndex, setScanIndex] = useSharedState('scanIndex');
  const paid = data[`active_status_${index}`];
  return (
    <Stack align="baseline">
      <Stack.Item width="16px" textAlign="center">
        <Icon
          name={paid ? 'check' : 'dollar-sign'}
          color={paid ? 'green' : 'grey'}
        />
      </Stack.Item>
      <Stack.Item grow basis="content">
        <Button
          fluid
          icon={icon}
          selected={paid && scanIndex === index}
          tooltip={description}
          tooltipPosition="right"
          content={stationText(name)}
          onClick={() => {
            if (!paid) {
              act(`beginScan_${index}`);
            }
            setScanIndex(index);
          }}
        />
      </Stack.Item>
    </Stack>
  );
};

const MedicalKioskInstructions = (props) => {
  const stationText = useUiText();
  const { act, data } = useBackend();
  const { kiosk_cost, patient_name } = data;
  return (
    <Section minHeight="100%">
      <Box italic>
        {stationText("Please choose a health check. A diagnosis costs {#0} credits.", kiosk_cost)}
      </Box>
      <Box mt={1}>
        {stationText("Patient: {#0}", patient_name)}
      </Box>
      <Button
        mt={1}
        tooltip={stationText("\n          Resets the current scanning target, cancelling current scans.\n        ")}
        icon="sync"
        color="average"
        onClick={() => act('clearTarget')}
        content={stationText("Reset Scanner")}
      />
    </Section>
  );
};

const MedicalKioskScanResults1 = (props) => {
  const stationText = useUiText();
  const { data } = useBackend();
  const {
    patient_health,
    brute_health,
    burn_health,
    suffocation_health,
    toxin_health,
  } = data;
  return (
    <Section title={stationText("Patient Health")}>
      <LabeledList>
        <LabeledList.Item label={stationText("Total Health")}>
          <ProgressBar value={patient_health / 100}>
            <AnimatedNumber value={patient_health} />%
          </ProgressBar>
        </LabeledList.Item>
        <LabeledList.Divider />
        <LabeledList.Item label={stationText("Brute Damage")}>
          <ProgressBar value={brute_health / 100} color="bad">
            <AnimatedNumber value={brute_health} />
          </ProgressBar>
        </LabeledList.Item>
        <LabeledList.Item label={stationText("Burn Damage")}>
          <ProgressBar value={burn_health / 100} color="bad">
            <AnimatedNumber value={burn_health} />
          </ProgressBar>
        </LabeledList.Item>
        <LabeledList.Item label={stationText("Oxygen Damage")}>
          <ProgressBar value={suffocation_health / 100} color="bad">
            <AnimatedNumber value={suffocation_health} />
          </ProgressBar>
        </LabeledList.Item>
        <LabeledList.Item label={stationText("Toxin Damage")}>
          <ProgressBar value={toxin_health / 100} color="bad">
            <AnimatedNumber value={toxin_health} />
          </ProgressBar>
        </LabeledList.Item>
      </LabeledList>
    </Section>
  );
};

const MedicalKioskScanResults2 = (props) => {
  const stationText = useUiText();
  const { data } = useBackend();
  const {
    patient_status,
    patient_illness,
    illness_info,
    bleed_status,
    blood_levels,
    blood_name,
    blood_status,
  } = data;
  return (
    <Section title={stationText("Symptom Based Checkup")}>
      <LabeledList>
        <LabeledList.Item label={stationText("Patient Status")} color="good">
          {patient_status && stationText(patient_status)}
        </LabeledList.Item>
        <LabeledList.Divider />
        <LabeledList.Item label={stationText("Disease Status")}>
          {patient_illness}
        </LabeledList.Item>
        <LabeledList.Item label={stationText("Disease information")}>
          {illness_info}
        </LabeledList.Item>
        <LabeledList.Divider />
        <LabeledList.Item label={stationText("{#0} Levels", blood_name)}>
          <ProgressBar value={blood_levels / 100} color="bad">
            <AnimatedNumber value={blood_levels} />
          </ProgressBar>
          <Box mt={1} color="label">
            {bleed_status && stationText(bleed_status)}
          </Box>
        </LabeledList.Item>
        <LabeledList.Item label={stationText("{#0} Information", blood_name)}>
          {blood_status && stationText(blood_status)}
        </LabeledList.Item>
      </LabeledList>
    </Section>
  );
};

const MedicalKioskScanResults3 = (props) => {
  const stationText = useUiText();
  const { data } = useBackend();
  const { brain_damage, brain_health, trauma_status } = data;
  return (
    <Section title={stationText("Patient Neurological Health")}>
      <LabeledList>
        <LabeledList.Item label={stationText("Brain Damage")}>
          <ProgressBar value={brain_damage / 100} color="good">
            <AnimatedNumber value={brain_damage} />
          </ProgressBar>
        </LabeledList.Item>
        <LabeledList.Item label={stationText("Brain Status")} color="health-0">
          {brain_health}
        </LabeledList.Item>
        <LabeledList.Item label={stationText("Brain Trauma Status")}>
          {trauma_status && stationText(trauma_status)}
        </LabeledList.Item>
      </LabeledList>
    </Section>
  );
};

const MedicalKioskScanResults4 = (props) => {
  const stationText = useUiText();
  const { data } = useBackend();
  const {
    chemical_list = [],
    overdose_list = [],
    addict_list = [],
    hallucinating_status,
    blood_alcohol,
  } = data;
  return (
    <Section title={stationText("Chemical and Psychoactive Analysis")}>
      <LabeledList>
        <LabeledList.Item label={stationText("Chemical Contents")}>
          {chemical_list.length === 0 && (
            <Box color="average">{stationText("No reagents detected.")}</Box>
          )}
          {chemical_list.map((chem) => (
            <Box key={chem.id} color="good">
              {stationText("{#0} units of {#1}", chem.volume, chem.name)}
            </Box>
          ))}
        </LabeledList.Item>
        <LabeledList.Item label={stationText("Overdose Status")} color="bad">
          {overdose_list.length === 0 && (
            <Box color="good">{stationText("Patient is not overdosing.")}</Box>
          )}
          {overdose_list.map((chem) => (
            <Box key={chem.id}>{stationText("Overdosing on {#0}", chem.name)}</Box>
          ))}
        </LabeledList.Item>
        <LabeledList.Item label={stationText("Addiction Status")} color="bad">
          {addict_list.length === 0 && (
            <Box color="good">{stationText("Patient has no addictions.")}</Box>
          )}
          {addict_list.map((chem) => (
            <Box key={chem.id}>{stationText("Addicted to {#0}", chem.name)}</Box>
          ))}
        </LabeledList.Item>
        <LabeledList.Item label={stationText("Psychoactive Status")}>
          {hallucinating_status && stationText(hallucinating_status)}
        </LabeledList.Item>
        <LabeledList.Item label={stationText("Blood Alcohol Content")}>
          <ProgressBar
            value={blood_alcohol}
            minValue={0}
            maxValue={0.3}
            ranges={{
              blue: [-Infinity, 0.23],
              bad: [0.23, Infinity],
            }}
          >
            <AnimatedNumber value={blood_alcohol} />
          </ProgressBar>
        </LabeledList.Item>
      </LabeledList>
    </Section>
  );
};
