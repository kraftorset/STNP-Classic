import {
  BlockQuote,
  Box,
  Button,
  Collapsible,
  Dropdown,
  Input,
  LabeledList,
  NoticeBox,
  Section,
  Stack,
  Table,
  Tabs,
} from 'tgui-core/components';

import { useBackend } from '../backend';
import { NtosWindow } from '../layouts';
import { useUiText } from "../stnpPhase53";


export const NtosScipaper = (props) => {
  return (
    <NtosWindow width={600} height={600}>
      <NtosWindow.Content scrollable>
        <NtosScipaperContent />
      </NtosWindow.Content>
    </NtosWindow>
  );
};

const PaperPublishing = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend();
  const {
    title,
    author,
    etAlia,
    abstract,
    fileList = [],
    expList = [],
    allowedTiers = [],
    allowedPartners = [],
    gains,
    selectedFile,
    selectedExperiment,
    tier,
    selectedPartner,
    coopIndex,
    fundingIndex,
  } = data;
  return (
    <>
      <Section title={stnpText("Submission Form")}>
        {fileList.length === 0 && (
          <NoticeBox>{stnpText("Use data disk to download files from compressor or doppler array.")}</NoticeBox>
        )}
        <LabeledList>
          <LabeledList.Item
            label={stnpText("File (required)")}
            buttons={
              <Button
                tooltip={stnpText("The selected file containing experimental data for our paper. Must be present in the local file system or a data disk to be accesible.")}
                icon="info-circle"
              />
            }
          >
            <Box position="relative" top="8px">
              <Dropdown
                width="100%"
                options={Object.keys(fileList)}
                selected={selectedFile}
                onSelected={(ordfile_name) =>
                  act('select_file', {
                    selected_uid: fileList[ordfile_name],
                  })
                }
              />
            </Box>
          </LabeledList.Item>
          <LabeledList.Item
            label={stnpText("Experiment (required)")}
            buttons={
              <Button
                tooltip={stnpText("The topic we want to publish our paper on. Different topics unlock different technologies and possible partners.")}
                icon="info-circle"
              />
            }
          >
            <Box position="relative" top="8px">
              <Dropdown
                width="100%"
                options={Object.keys(expList)}
                selected={selectedExperiment}
                onSelected={(experiment_name) =>
                  act('select_experiment', {
                    selected_expath: expList[experiment_name],
                  })
                }
              />
            </Box>
          </LabeledList.Item>
          <LabeledList.Item
            label={stnpText("Tier (required)")}
            buttons={
              <Button
                tooltip={stnpText("The tier we want to publish on. Higher tiers can confer better rewards but means our data will be judged more harshly.")}
                icon="info-circle"
              />
            }
          >
            <Box position="relative" top="8px">
              <Dropdown
                width="100%"
                options={allowedTiers.map((number) => String(number))}
                selected={String(tier)}
                onSelected={(new_tier) =>
                  act('select_tier', {
                    selected_tier: Number(new_tier),
                  })
                }
              />
            </Box>
          </LabeledList.Item>
          <LabeledList.Item
            label={stnpText("Partner (required)")}
            buttons={
              <Button
                tooltip={stnpText("Which organization to partner with. We can obtain research boosts in techs related to the partner's interests.")}
                icon="info-circle"
              />
            }
          >
            <Box position="relative" top="8px">
              <Dropdown
                width="100%"
                options={Object.keys(allowedPartners)}
                selected={selectedPartner}
                onSelected={(new_partner) =>
                  act('select_partner', {
                    selected_partner: allowedPartners[new_partner],
                  })
                }
              />
            </Box>
          </LabeledList.Item>
          <LabeledList.Item
            label={stnpText("Principal Author")}
            buttons={
              <Button
                tooltip={stnpText("Multiple")}
                selected={etAlia}
                icon="users"
                onClick={() => act('et_alia')}
              />
            }
          >
            <Input
              mt={2}
              fluid
              value={author}
              onBlur={(value) =>
                act('rewrite', {
                  author: value,
                })
              }
            />
          </LabeledList.Item>
          <LabeledList.Item label={stnpText("Title")}>
            <Input
              fluid
              value={title}
              onBlur={(value) =>
                act('rewrite', {
                  title: value,
                })
              }
            />
          </LabeledList.Item>
          <LabeledList.Item label={stnpText("Abstract")}>
            <Input
              fluid
              value={abstract}
              onBlur={(value) =>
                act('rewrite', {
                  abstract: value,
                })
              }
            />
          </LabeledList.Item>
        </LabeledList>
      </Section>
      <Section title={stnpText("Expected Results")} key="rewards">
        <Stack fill>
          <Stack.Item grow>
            <Button
              tooltip={stnpText("How much will our relation improve with the particular partner. Cooperation will be used to unlock boosts.")}
              icon="info-circle"
            />
            {stnpText(" Cooperation: ")}
            <BlockQuote>{gains[coopIndex]}</BlockQuote>
          </Stack.Item>
          <Stack.Item grow>
            <Button
              tooltip={stnpText("How much grant will we be endowed with upon the publication of this paper.")}
              icon="info-circle"
            />
            {stnpText(" Funding: ")}
            <BlockQuote>{gains[fundingIndex]}</BlockQuote>
          </Stack.Item>
        </Stack>
        <br />
        <Button
          lineHeight={3}
          icon="upload"
          textAlign="center"
          fluid
          onClick={() => act('publish')}
        >{stnpText("Publish Paper")}</Button>
      </Section>
    </>
  );
};

const PaperBrowser = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend();
  const { publishedPapers, coopIndex, fundingIndex } = data;
  if (publishedPapers.length === 0) {
    return <NoticeBox>{stnpText(" No Published Papers! ")}</NoticeBox>;
  } else {
    return publishedPapers.map((paper) => (
      <Collapsible
        key={String(paper.experimentName + paper.tier)}
        title={paper.title}
      >
        <Section>
          <LabeledList>
            <LabeledList.Item label={stnpText("Topic")}>
              {`${paper.experimentName} - ${paper.tier}`}
            </LabeledList.Item>
            <LabeledList.Item label={stnpText("Author")}>
              {paper.author + (paper.etAlia ? ' et al.' : '')}
            </LabeledList.Item>
            <LabeledList.Item label={stnpText("Partner")}>{paper.partner}</LabeledList.Item>
            <LabeledList.Item label={stnpText("Yield")}>
              <LabeledList>
                <LabeledList.Item label={stnpText("Cooperation")}>
                  {paper.gains[coopIndex]}
                </LabeledList.Item>
                <LabeledList.Item label={stnpText("Funding")}>
                  {paper.gains[fundingIndex]}
                </LabeledList.Item>
              </LabeledList>
            </LabeledList.Item>
            <LabeledList.Item label={stnpText("Abstract")}>
              {paper.abstract}
            </LabeledList.Item>
          </LabeledList>
        </Section>
      </Collapsible>
    ));
  }
};
const ExperimentBrowser = (props) => {
  const { act, data } = useBackend();
  const { experimentInformation = [] } = data;
  return experimentInformation.map((experiment) => (
    <Section title={experiment.name} key={experiment.name}>
      {experiment.description}
      <br />
      <LabeledList>
        {Object.keys(experiment.target).map((tier) => (
          <LabeledList.Item
            key={tier}
            label={
              'Optimal ' +
              experiment.prefix +
              ' Amount - Tier ' +
              String(Number(tier) + 1)
            }
          >
            {`${experiment.target[tier]} ${experiment.suffix}`}
          </LabeledList.Item>
        ))}
      </LabeledList>
    </Section>
  ));
};

const PartnersBrowser = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend();
  const {
    partnersInformation,
    coopIndex,
    fundingIndex,
    purchaseableBoosts = [],
    relations = [],
    visibleNodes = [],
  } = data;
  return partnersInformation.map((partner) => (
    <Section title={partner.name} key={partner.path}>
      <Collapsible title={stnpText("Relations: {#0}", relations[partner.path])}>
        <LabeledList>
          <LabeledList.Item label={stnpText("Description")}>
            {partner.flufftext}
          </LabeledList.Item>
          <LabeledList.Item label={stnpText("Relations")}>
            {relations[partner.path]}
          </LabeledList.Item>
          <LabeledList.Item label={stnpText("Cooperation Bonus")}>
            {stnpText('{#0}x', partner.multipliers[coopIndex])}
          </LabeledList.Item>
          <LabeledList.Item label={stnpText("Funding Bonus")}>
            {stnpText('{#0}x', partner.multipliers[fundingIndex])}
          </LabeledList.Item>
          <LabeledList.Item label={stnpText("Accepted Experiments")}>
            {partner.acceptedExperiments.map((experiment_name) => (
              <Box key={experiment_name}>{experiment_name}</Box>
            ))}
          </LabeledList.Item>
          <LabeledList.Item label={stnpText("Technology Sharing")}>
            <Table>
              {partner.boostedNodes.map((node) => (
                <Table.Row key={node.id}>
                  <Table.Cell>
                    {visibleNodes.includes(node.id)
                      ? node.name
                      : stnpText("Unknown Technology")}
                  </Table.Cell>
                  <Table.Cell>
                    <Button
                      fluid
                      tooltipPosition="left"
                      textAlign="center"
                      disabled={
                        !purchaseableBoosts[partner.path].includes(node.id)
                      }
                      content={stnpText("Purchase")}
                      tooltip={stnpText("Discount: {#0}", node.discount)}
                      onClick={() =>
                        act('purchase_boost', {
                          purchased_boost: node.id,
                          boost_seller: partner.path,
                        })
                      }
                    />
                  </Table.Cell>
                </Table.Row>
              ))}
            </Table>
          </LabeledList.Item>
        </LabeledList>
      </Collapsible>
    </Section>
  ));
};

export const NtosScipaperContent = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend();
  const { currentTab, has_techweb } = data;
  return (
    <>
      {!has_techweb && (
        <Section title={stnpText("No techweb detected!")} key="rewards">{stnpText("Please sync this application to a valid techweb to upload progress!")}</Section>
      )}
      <Tabs key="navigation" fluid align="center">
        <Tabs.Tab
          selected={currentTab === 1}
          onClick={() =>
            act('change_tab', {
              new_tab: 1,
            })
          }
        >
          {stnpText("Publish Papers")}
        </Tabs.Tab>
        <Tabs.Tab
          selected={currentTab === 2}
          onClick={() =>
            act('change_tab', {
              new_tab: 2,
            })
          }
        >
          {stnpText("Publications")}
        </Tabs.Tab>
        <Tabs.Tab
          selected={currentTab === 3}
          onClick={() =>
            act('change_tab', {
              new_tab: 3,
            })
          }
        >
          {stnpText("Experiments")}
        </Tabs.Tab>
        <Tabs.Tab
          selected={currentTab === 4}
          onClick={() =>
            act('change_tab', {
              new_tab: 4,
            })
          }
        >
          {stnpText("Scientific Partners")}
        </Tabs.Tab>
      </Tabs>
      {currentTab === 1 && <PaperPublishing />}
      {currentTab === 2 && <PaperBrowser />}
      {currentTab === 3 && <ExperimentBrowser />}
      {currentTab === 4 && <PartnersBrowser />}
    </>
  );
};
