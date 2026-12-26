import {
  AnimatedNumber,
  BlockQuote,
  Button,
  ProgressBar,
  Section,
  Table,
} from 'tgui-core/components';

import { useBackend } from '../backend';
import { NtosWindow } from '../layouts';
import { useUiText } from "../stnpPhase53";


export const NtosSkillTracker = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend();
  const { skills = {} } = data;
  return (
    <NtosWindow width={500} height={600}>
      <NtosWindow.Content scrollable>
        <Section title={stnpText("Skill Tracker")}>
          {skills.map((skill, idx) => (
            <Section key={idx} level={2} title={skill.name}>
              <BlockQuote>{skill.desc}</BlockQuote>
              <Section>
                <Table>
                  <Table.Row header>
                    <Table.Cell textAlign="center" collapsing>{stnpText("Level")}</Table.Cell>
                    <Table.Cell textAlign="center">{stnpText("Level Progress")}</Table.Cell>
                    <Table.Cell textAlign="center">{stnpText("Overall Progress")}</Table.Cell>
                  </Table.Row>
                  <Table.Row className="candystripe">
                    <Table.Cell textAlign="center" collapsing>
                      {skill.lvl_name}
                    </Table.Cell>
                    <Table.Cell textAlign="center">
                      {skill.progress_percent ? (
                        <ProgressBar
                          value={skill.progress_percent}
                          ranges={{
                            good: [0.75, 1.0],
                          }}
                        >
                          <AnimatedNumber
                            value={Math.round(skill.progress_percent * 100)}
                          />
                          %
                        </ProgressBar>
                      ) : (
                        '—'
                      )}
                    </Table.Cell>
                    <Table.Cell textAlign="center">
                      {skill.overall_percent ? (
                        <ProgressBar
                          value={skill.overall_percent}
                          ranges={{
                            good: [0.75, 1.0],
                          }}
                        >
                          <AnimatedNumber
                            value={Math.round(skill.overall_percent * 100)}
                          />
                          %
                        </ProgressBar>
                      ) : (
                        '—'
                      )}
                    </Table.Cell>
                  </Table.Row>
                  {!!skill.reward && (
                    <Table.Row className="candystripe">
                      <Table.Cell textAlign="center" colSpan={3}>
                        <Button
                          icon="trophy"
                          style={{ margin: '8px' }}
                          onClick={() =>
                            act('PRG_reward', { skill: skill.name })
                          }
                        >{stnpText("Contact the Professional ")}{skill.title}{stnpText(" Association")}</Button>
                      </Table.Cell>
                    </Table.Row>
                  )}
                </Table>
              </Section>
            </Section>
          ))}
        </Section>
      </NtosWindow.Content>
    </NtosWindow>
  );
};
