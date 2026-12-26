import {
  Box,
  Button,
  LabeledList,
  ProgressBar,
  Section,
} from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { useUiText } from "../stnpPhase51";


const skillgreen = {
  color: 'lightgreen',
  fontWeight: 'bold',
};

const skillyellow = {
  color: '#FFDB58',
  fontWeight: 'bold',
};

export const SkillPanel = (props) => {
  const stnpText = useUiText();
  const { act, data } = useBackend();
  const skills = data.skills || [];
  return (
    <Window title={stnpText("Manage Skills")} width={600} height={500}>
      <Window.Content scrollable>
        <Section title={skills.playername}>
          <LabeledList>
            {skills.map((skill) => (
              <LabeledList.Item key={skill.name} label={skill.name}>
                <span style={skillyellow}>{skill.desc}</span>
                <br />
                <Level skill_lvl_num={skill.lvlnum} skill_lvl={skill.lvl} />
                <br />
                {stnpText("Total Experience: [{#0} XP]", skill.exp)}
                <br />
                {skill.exp_req !== 0
                  ? stnpText("XP To Next Level: [{#0} / {#1}]", skill.exp_prog, skill.exp_req)
                  : (
                      <>
                        {stnpText("XP To Next Level:")}{' '}
                        <span style={skillgreen}>{stnpText("[MAXXED]")}</span>
                      </>
                    )}
                <br />
                {stnpText("Overall Skill Progress: [{#0} / {#1}]", skill.exp, skill.max_exp)}
                <ProgressBar value={skill.exp_percent} color="good" />
                <br />
                <Button
                  content={stnpText("Adjust Exp")}
                  onClick={() =>
                    act('adj_exp', {
                      skill: skill.path,
                    })
                  }
                />
                <Button
                  content={stnpText("Set Exp")}
                  onClick={() =>
                    act('set_exp', {
                      skill: skill.path,
                    })
                  }
                />
                <Button
                  content={stnpText("Set Level")}
                  onClick={() =>
                    act('set_lvl', {
                      skill: skill.path,
                    })
                  }
                />
                <br />
                <br />
              </LabeledList.Item>
            ))}
          </LabeledList>
        </Section>
      </Window.Content>
    </Window>
  );
};

const Level = (props) => {
  const { skill_lvl_num, skill_lvl } = props;
  const stnpText = useUiText();
  const [prefix, suffix] = stnpText('Level: [{#0}]').split('{#0}');
  return (
    <Box inline>
      {prefix}
      <Box inline bold textColor={`hsl(${skill_lvl_num * 50}, 50%, 50%)`}>
        {skill_lvl}
      </Box>
      {suffix}
    </Box>
  );
};
