import { Box } from 'tgui-core/components';
import { classes } from 'tgui-core/react';

import { useUiText } from '../../../stnpPhase52';

type Props = {
  tool: string;
};

export function ToolContent(props: Props) {
  const { tool } = props;
  const stnpText = useUiText();

  return (
    <Box my={1}>
      <Box
        verticalAlign="middle"
        inline
        my={-1}
        mr={0.5}
        className={classes(['crafting32x32', tool.replace(/ /g, '')])}
      />
      <Box inline verticalAlign="middle">
        {stnpText(tool)}
      </Box>
    </Box>
  );
}
