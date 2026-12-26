import { useState } from 'react';
import { Button, Icon, Input, Section, Stack } from 'tgui-core/components';
import { useUiText } from "../../stnpPhase52";
import { InteractionsTab } from './tabs/InteractionsTab';

export const MainContent = () => {
  const stnpText = useUiText();
  const [searchText, setSearchText] = useState('');
  const [inFavorites, setInFavorites] = useState(false);
  const [showCategories, setShowCategories] = useState(false);
  return (
    <Section fill>
      <Stack vertical fill>
        <Stack.Item>
          <Stack align="baseline" fill>
            <Stack.Item><Icon name="search" /></Stack.Item>
            <Stack.Item grow>
              <Input fluid placeholder={stnpText("Search for an interaction")}
                onChange={setSearchText} />
            </Stack.Item>
            <Stack.Item>
              <Button icon={inFavorites ? 'star' : 'star-o'}
                tooltip={stnpText(inFavorites ? 'Show all' : 'Show favorites')}
                onClick={() => setInFavorites(!inFavorites)} />
            </Stack.Item>
            <Stack.Item>
              <Button icon={showCategories ? 'folder' : 'list'} color="green"
                tooltip={showCategories ? stnpText("Hide Categories") : stnpText("Show Categories")}
                onClick={() => setShowCategories(!showCategories)} />
            </Stack.Item>
          </Stack>
        </Stack.Item>
        <Stack.Item grow basis={0}>
          <Section scrollable fill>
            <InteractionsTab searchText={searchText} inFavorites={inFavorites}
              showCategories={showCategories} />
          </Section>
        </Stack.Item>
      </Stack>
    </Section>
  );
};
