import { useBackend } from 'tgui/backend';
import {
  Box,
  Button,
  Divider,
  Icon,
  Section,
  Stack,
  Tooltip,
} from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { GroupTitle } from '../GroupTitle';
import { findIcon, useCraftingText } from '../helpers';
import { type CraftingData, type Diet, MODE, type Recipe } from '../types';
import { AtomContent } from './AtomContent';
import { FoodtypeContent } from './FoodtypeContent';
import { ToolContent } from './ToolContent';
import { useUiText } from "../../../stnpPhase52";


type Props = {
  busy: BooleanLike;
  craftable: boolean;
  item: Recipe;
  mode: BooleanLike;
};

export function RecipeContentCompact(props: Props) {
  const stnpText = useUiText();
  const { recipeName, materialLabel } = useCraftingText();
  const { item, craftable, busy, mode } = props;
  const { act, data } = useBackend<CraftingData>();

  return (
    <Section>
      <Stack my={-0.75}>
        <Stack.Item>
          <Box className={findIcon(item.id, data)} />
        </Stack.Item>
        <Stack.Item grow>
          <Stack>
            <Stack.Item grow>
              <Box mb={0.5} bold style={{ textTransform: 'capitalize' }}>
                {recipeName(item)}
              </Box>
              <Box style={{ textTransform: 'capitalize' }} color="gray">
                {Array.from(
                  Object.keys(item.reqs).map((id) => {
                    const atom_id = Number(id);

                    return materialLabel(data.atom_data[atom_id - 1], item.reqs[atom_id]);
                  }),
                ).join(', ')}

                {item.chem_catalysts &&
                  ', ' +
                    Object.keys(item.chem_catalysts)
                      .map((id) => {
                        const atom_id = Number(id);

                        return materialLabel(data.atom_data[atom_id - 1], item.chem_catalysts[atom_id]);
                      })
                      .join(', ')}

                {item.tool_paths &&
                  ', ' +
                    item.tool_paths
                      .map((item) => materialLabel(data.atom_data[Number(item) - 1]))
                      .join(', ')}
                {item.machinery &&
                  ', ' +
                    item.machinery
                      .map((item) => materialLabel(data.atom_data[Number(item) - 1]))
                      .join(', ')}
                {item.structures &&
                  ', ' +
                    item.structures
                      .map((item) => materialLabel(data.atom_data[Number(item) - 1]))
                      .join(', ')}
              </Box>
            </Stack.Item>
            <Stack.Item>
              {!item.non_craftable ? (
                <Box>
                  {!!item.tool_behaviors && (
                    <Tooltip
                      content={stnpText("Tools: {#0}", item.tool_behaviors.map((tool) => stnpText(tool)).join(', '))}
                    >
                      <Icon p={1} name="screwdriver-wrench" />
                    </Tooltip>
                  )}
                  <Button
                    my={0.3}
                    lineHeight={2.5}
                    align="center"
                    disabled={!craftable || busy}
                    icon={
                      busy
                        ? 'circle-notch'
                        : mode === MODE.cooking
                          ? 'utensils'
                          : 'hammer'
                    }
                    iconSpin={!!busy}
                    onClick={() =>
                      act('make', {
                        recipe: item.ref,
                      })
                    }
                  >{stnpText("Make")}</Button>
                  {!!item.mass_craftable && (
                    <Button
                      my={0.3}
                      lineHeight={2.5}
                      width="32px"
                      align="center"
                      tooltip={stnpText("Repeat this craft until you run out of ingredients.")}
                      tooltipPosition="top"
                      disabled={!craftable || busy}
                      icon="repeat"
                      iconSpin={!!busy}
                      onClick={() =>
                        act('make_mass', {
                          recipe: item.ref,
                        })
                      }
                    />
                  )}
                </Box>
              ) : (
                item.steps && (
                  <Tooltip
                    content={item.steps.map((step) => (
                      <Box key={step}>{stnpText(step)}</Box>
                    ))}
                  >
                    <Box fontSize={1.5} p={1}>
                      <Icon name="circle-question-o" />
                    </Box>
                  </Tooltip>
                )
              )}
            </Stack.Item>
          </Stack>
        </Stack.Item>
      </Stack>
    </Section>
  );
}

type FullProps = Props & {
  diet: Diet;
};

export function RecipeContent(props: FullProps) {
  const stnpText = useUiText();
  const { recipeName } = useCraftingText();
  const { item, craftable, busy, mode, diet } = props;
  const { act, data } = useBackend<CraftingData>();

  return (
    <Section>
      <Stack>
        <Stack.Item>
          <Box textAlign="center" minWidth="64px" minHeight="64px" mr={1}>
            <Box
              style={{
                transform: 'scale(1.5)',
              }}
              m="16px"
              className={findIcon(item.id, data)}
            />
          </Box>
        </Stack.Item>
        <Stack.Item grow>
          <Stack>
            <Stack.Item grow={5}>
              <Box mb={1} bold style={{ textTransform: 'capitalize' }}>
                {recipeName(item)}
              </Box>
              {item.desc && <Box color="gray">{stnpText(item.desc)}</Box>}
              {!!item.has_food_effect && (
                <Box my={2} color="pink">
                  <Icon name="wand-magic-sparkles" mr={1} />{stnpText("Special effect on consumption.")}</Box>
              )}
              <Box style={{ textTransform: 'capitalize' }}>
                {item.reqs && (
                  <Box>
                    <GroupTitle
                      title={
                        mode === MODE.cooking ? stnpText("Ingredients") : stnpText("Materials")
                      }
                    />
                    {Object.keys(item.reqs).map((atom_id) => (
                      <AtomContent
                        key={atom_id}
                        atom_id={atom_id}
                        amount={item.reqs[atom_id]}
                      />
                    ))}
                  </Box>
                )}
                {item.chem_catalysts && (
                  <Box>
                    <GroupTitle title={stnpText("Catalysts")} />
                    {Object.keys(item.chem_catalysts).map((atom_id) => (
                      <AtomContent
                        key={atom_id}
                        atom_id={atom_id}
                        amount={item.chem_catalysts[atom_id]}
                      />
                    ))}
                  </Box>
                )}
                {(item.tool_paths || item.tool_behaviors) && (
                  <Box>
                    <GroupTitle title={stnpText("Tools")} />
                    {item.tool_paths?.map((tool) => (
                      <AtomContent key={tool} atom_id={tool} amount={1} />
                    ))}
                    {item.tool_behaviors?.map((tool) => (
                      <ToolContent key={tool} tool={tool} />
                    ))}
                  </Box>
                )}
                {item.machinery && (
                  <Box>
                    <GroupTitle title={stnpText("Machinery")} />
                    {item.machinery.map((atom_id) => (
                      <AtomContent key={atom_id} atom_id={atom_id} amount={1} />
                    ))}
                  </Box>
                )}
                {item.structures && (
                  <Box>
                    <GroupTitle title={stnpText("Structures")} />
                    {item.structures.map((atom_id) => (
                      <AtomContent key={atom_id} atom_id={atom_id} amount={1} />
                    ))}
                  </Box>
                )}
              </Box>
              {!!item.steps?.length && (
                <Box>
                  <GroupTitle title={stnpText("Steps")} />
                  <ul style={{ paddingLeft: '20px' }}>
                    {item.steps.map((step) => (
                      <li key={step}>{stnpText(step)}</li>
                    ))}
                  </ul>
                </Box>
              )}
            </Stack.Item>
            <Stack.Item pl={1} grow={2}>
              <Stack vertical>
                <Stack.Item>
                  {!item.non_craftable && (
                    <Stack>
                      <Stack.Item grow>
                        <Button
                          lineHeight={2.5}
                          align="center"
                          fluid
                          disabled={!craftable || busy}
                          icon={
                            busy
                              ? 'circle-notch'
                              : mode === MODE.cooking
                                ? 'utensils'
                                : 'hammer'
                          }
                          iconSpin={!!busy}
                          onClick={() =>
                            act('make', {
                              recipe: item.ref,
                            })
                          }
                        >{stnpText("Make")}</Button>
                      </Stack.Item>
                      <Stack.Item>
                        {!!item.mass_craftable && (
                          <Button
                            minWidth="30px"
                            lineHeight={2.5}
                            align="center"
                            tooltip={stnpText("Repeat this craft until you run out of ingredients.")}
                            tooltipPosition="top"
                            disabled={!craftable || busy}
                            icon="repeat"
                            iconSpin={!!busy}
                            onClick={() =>
                              act('make_mass', {
                                recipe: item.ref,
                              })
                            }
                          />
                        )}
                      </Stack.Item>
                    </Stack>
                  )}
                </Stack.Item>
                <Stack.Item>
                  {!!item.complexity && (
                    <Box color="gray" width="104px" lineHeight={1.5} mt={1}>{stnpText("Complexity: ")}{item.complexity}
                    </Box>
                  )}
                  {!!item.foodtypes && item.foodtypes.length > 0 && (
                    <Box color="gray" width="104px" lineHeight={1.5} mt={1}>
                      <Divider />
                      {item.foodtypes.map((foodtype) => (
                        <FoodtypeContent
                          key={item.ref + foodtype}
                          type={foodtype}
                          diet={diet}
                        />
                      ))}
                    </Box>
                  )}
                </Stack.Item>
              </Stack>
            </Stack.Item>
          </Stack>
        </Stack.Item>
      </Stack>
    </Section>
  );
}
