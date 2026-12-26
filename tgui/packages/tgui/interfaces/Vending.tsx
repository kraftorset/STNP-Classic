import { useState } from 'react';
import {
  Button,
  Icon,
  ImageButton,
  Input,
  NoticeBox,
  Section,
  Stack,
} from 'tgui-core/components';
import { useInterfaceLanguage } from 'common/interfaceLanguage';
import { capitalizeAll, createSearch, decodeHtmlEntities } from 'tgui-core/string';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { getLayoutState, LAYOUT, LayoutToggle } from './common/LayoutToggle';
import { translateStationText, useUiText } from '../stnpPhase6';
import { useInterfaceJobText } from './PreferencesMenu/language';

type StockItem = {
  amount: number;
  free: boolean;
  refits_available: string[] /* BUBBER EDIT */;
};

type ProductRecord = {
  path: string;
  name: string;
  name_uk?: string;
  desc?: string;
  desc_uk?: string;
  price: number;
  ref: string;
  category: string;
  colorable: boolean;
  premium: boolean;
  image?: string;
  icon?: string;
  icon_state?: string;
};

type UserData = {
  name: string;
  cash: number;
  job: string;
  department: string;
  species: string /* BUBBER EDIT */;
  is_captain_card: boolean;
};

type Category = {
  icon: string;
};

type VendingData = {
  all_products_free: boolean;
  ad: string;
  department: string;
  jobDiscount: number;
  displayed_currency_icon: string;
  displayed_currency_name: string;
  product_records: ProductRecord[];
  coin_records: ProductRecord[];
  hidden_records: ProductRecord[];
  user: UserData;
  stock: Record<string, StockItem>[];
  extended_inventory: boolean;
  access: boolean;
  categories: Record<string, Category>;
  refits_available: string[] /* BUBBER EDIT */;
};

export const Vending = () => {
  const { config, data } = useBackend<VendingData>();
  const text = useUiText();

  const {
    all_products_free,
    ad,
    product_records = [],
    coin_records = [],
    hidden_records = [],
    categories,
  } = data;

  const [selectedCategory, setSelectedCategory] = useState(
    Object.keys(categories)[0],
  );

  const [stockSearch, setStockSearch] = useState('');
  const stockSearchFn = createSearch(
    stockSearch,
    (item: ProductRecord) =>
      `${productName(item, 'en')} ${productName(item, 'uk')} ${item.desc || ''} ${item.desc_uk || ''}`,
  );

  let inventory: ProductRecord[] = [...product_records, ...coin_records];
  if (data.extended_inventory) {
    inventory = [...inventory, ...hidden_records];
  }

  // Just in case we still have undefined values in the list
  inventory = inventory.filter((item) => !!item);

  if (stockSearch.length >= 2) {
    inventory = inventory.filter(stockSearchFn);
  }

  const filteredCategories = Object.fromEntries(
    Object.entries(categories).filter(([categoryName]) => {
      return inventory.find((product) => {
        if ('category' in product) {
          return product.category === categoryName;
        } else {
          return false;
        }
      });
    }),
  );

  return (
    <Window title={text(decodeHtmlEntities(config.title))} width={431} height={635}>
      <Window.Content>
        <Stack fill vertical>
          {!all_products_free && (
            <Stack.Item>
              <UserDetails />
            </Stack.Item>
          )}
          {ad && (
            <Stack.Item>
              <AdSection AdDisplay={ad} />
            </Stack.Item>
          )}
          <Stack.Item grow>
            <ProductDisplay
              inventory={inventory}
              stockSearch={stockSearch}
              setStockSearch={setStockSearch}
              selectedCategory={selectedCategory}
            />
          </Stack.Item>

          {stockSearch.length < 2 &&
            Object.keys(filteredCategories).length > 1 && (
              <Stack.Item>
                <CategorySelector
                  categories={filteredCategories}
                  selectedCategory={selectedCategory!}
                  onSelect={setSelectedCategory}
                />
              </Stack.Item>
            )}
        </Stack>
      </Window.Content>
    </Window>
  );
};

/** Displays user details if an ID is present and the user is on the station */
export const UserDetails = () => {
  const jobText = useInterfaceJobText();
  const stationText = useUiText();
  const { data } = useBackend<VendingData>();
  const { user } = data;

  return (
    <NoticeBox m={0} color={user && 'blue'}>
      <Stack align="center">
        <Stack.Item>
          <Icon name="id-card" size={1.5} />
        </Stack.Item>
        <Stack.Item>
          {user
            ? `${user.name || stationText("Unknown cardholder")} | ${stationText(jobText(user.job))}`
            : stationText("No ID detected! Contact the Head of Personnel.")}
        </Stack.Item>
      </Stack>
    </NoticeBox>
  );
};

const AdSection = (props: { AdDisplay: string }) => {
  const { AdDisplay } = props;
  const text = useUiText();

  return (
    <NoticeBox m={0} color={'yellow'}>
      <Stack align="center">
        <Stack.Item>{text(AdDisplay)}</Stack.Item>
      </Stack>
    </NoticeBox>
  );
};

/** Displays  products in a section, with user balance at top */
const ProductDisplay = (props: {
  inventory: ProductRecord[];
  stockSearch: string;
  setStockSearch: (search: string) => void;
  selectedCategory: string | null;
}) => {
  const stationText = useUiText();
  const { data } = useBackend<VendingData>();
  const { inventory, stockSearch, setStockSearch, selectedCategory } = props;
  const {
    stock,
    all_products_free,
    user,
    displayed_currency_icon,
    displayed_currency_name,
  } = data;
  const [toggleLayout, setToggleLayout] = useState(getLayoutState(LAYOUT.Grid));

  return (
    <Section
      fill
      scrollable
      title={stationText("Products")}
      buttons={
        <Stack>
          {!all_products_free && user && (
            <Stack.Item fontSize="16px" color="green">
              {user?.cash || 0}
              {stationText(displayed_currency_name)}
              <Icon name={displayed_currency_icon} color="gold" />
            </Stack.Item>
          )}
          <Stack.Item>
            <Input
              onChange={setStockSearch}
              expensive
              placeholder={stationText("Search...")}
              value={stockSearch}
            />
          </Stack.Item>
          <LayoutToggle state={toggleLayout} setState={setToggleLayout} />
        </Stack>
      }
    >
      {inventory
        .filter((product) => {
          if (!stockSearch && 'category' in product) {
            return product.category === selectedCategory;
          } else {
            return true;
          }
        })
        .map((product) => (
          <Product
            key={product.path}
            fluid={toggleLayout === LAYOUT.List}
            product={product}
            productStock={stock[product.path]}
          />
        ))}
    </Section>
  );
};

type ProductProps = {
  product: ProductRecord;
  productStock: StockItem;
  fluid: boolean;
};

/**
 * An individual listing for an item.
 */
const Product = (props: ProductProps) => {
  const { act, data } = useBackend<VendingData>();
  const { product, productStock, fluid } = props;
  const { department, jobDiscount, all_products_free, user } = data;

  const colorable = !!product.colorable;
  const free = all_products_free || productStock.free || product.price === 0;
  const discount =
    !product.premium &&
    (user?.is_captain_card || department === user?.department);
  const remaining = productStock.amount;
  const redPrice = Math.round(product.price * jobDiscount);
  const disabled =
    remaining === 0 ||
    (!all_products_free && !user) ||
    (!free && (discount ? redPrice : product.price) > user?.cash);

  const baseProps = {
    base64: product.image,
    dmIcon: product.icon,
    dmIconState: product.icon_state,
    asset: ['vending32x32', product.path],
    disabled: disabled,
    tooltipPosition: 'bottom',
    buttons: (
      /* BUBBER EDIT CHANGE BEGIN - REFITS AVAILABLE */
      // ORIGINAL: colorable && (<ProductColorSelect disabled={disabled} product={product} fluid={fluid} />),
      <>
        {colorable && (
          <ProductColorSelect
            disabled={disabled}
            product={product}
            fluid={fluid}
          />
        )}

        {user?.species &&
          productStock?.refits_available?.includes(
            user.species.toLowerCase(),
          ) && <ProductRefitsAvailable fluid={fluid} />}
      </>
    ),
    /* BUBBER EDIT CHANGE END - REFITS AVAILABLE */
    product: product,
    colorable: colorable,
    remaining: remaining,
    onClick: () => {
      act('vend', {
        ref: product.ref,
        premium: !!product.premium,
      });
    },
  };

  const priceProps = {
    discount: discount,
    free: free,
    product: product,
    redPrice: redPrice,
  };

  return fluid ? (
    <ProductList {...baseProps} {...priceProps} />
  ) : (
    <ProductGrid {...baseProps} {...priceProps} />
  );
};

function productName(product: ProductRecord, language: 'uk' | 'en') {
  const name = language === 'uk'
    ? product.name_uk || translateStationText('uk', product.name)
    : product.name;
  return language === 'en' ? capitalizeAll(name) : name.charAt(0).toUpperCase() + name.slice(1);
}

function productTooltip(product: ProductRecord, language: 'uk' | 'en') {
  const name = productName(product, language);
  const description = language === 'uk' ? product.desc_uk || product.desc : product.desc;

  return (
    <Stack vertical g={0.5} maxWidth="240px" style={{ whiteSpace: 'normal' }}>
      <Stack.Item bold>{name}</Stack.Item>
      {!!description && <Stack.Item>{description}</Stack.Item>}
    </Stack>
  );
}

const ProductGrid = (props: any) => {
  const language = useInterfaceLanguage();
  const { product, remaining, ...baseProps } = props;
  const { ...priceProps } = props;

  const name = productName(product, language);
  const tooltip = productTooltip(product, language);
  return (
    <ImageButton
      {...baseProps}
      tooltip={tooltip}
      buttonsAlt={
        <Stack vertical g={0} fontSize={0.8} align="stretch">
          <Stack.Item textAlign="right" color="lightgray">×{remaining}</Stack.Item>
          <Stack.Item textAlign="left">
            <ProductPrice {...priceProps} />
          </Stack.Item>
        </Stack>
      }
    >
      {name}
    </ImageButton>
  );
};

const ProductList = (props: any) => {
  const stationText = useUiText();
  const language = useInterfaceLanguage();
  const { colorable, product, remaining, ...baseProps } = props;
  const { ...priceProps } = props;

  const name = productName(product, language);
  const tooltip = productTooltip(product, language);
  return (
    <ImageButton {...baseProps} fluid imageSize={32} tooltip={tooltip}>
      <Stack textAlign={'right'} align="center">
        <Stack.Item grow textAlign={'left'}>
          {name}
        </Stack.Item>
        <Stack.Item
          width={3.5}
          fontSize={0.8}
          color={'rgba(255, 255, 255, 0.5)'}
        >
          {stationText("{#0} left", remaining)}
        </Stack.Item>
        <Stack.Item
          minWidth={6.5}
          shrink={0}
          style={{ marginRight: !colorable ? '32px' : '' }}
        >
          <ProductPrice {...priceProps} />
        </Stack.Item>
      </Stack>
    </ImageButton>
  );
};

/* BUBBER ADDITION START - REFITS AVAILABLE */
interface ProductRefitsAvailableProps {
  fluid?: boolean;
}
const ProductRefitsAvailable = ({ fluid }: ProductRefitsAvailableProps) => {
  const stationText = useUiText();
  return (
    <Button
      width={fluid ? '32px' : '20px'}
      color={'transparent'}
      tooltip={stationText("This outfit supports your species!")}
      icon="fa-shirt"
      style={{ opacity: 0.5 }}
    />
  );
};
/* BUBBER ADDITION END- SPECIES CLOTHING IS VALID */

/**
 * In the case of customizable items, ie: shoes,
 * this displays a color wheel button that opens another window.
 */

type ProductColorSelectProps = {
  disabled: boolean;
  product: ProductRecord;
  fluid: boolean;
};

const ProductColorSelect = (props: ProductColorSelectProps) => {
  const stationText = useUiText();
  const { act } = useBackend<VendingData>();
  const { disabled, product, fluid } = props;

  return (
    <Button
      width={fluid ? '32px' : '20px'}
      icon={'palette'}
      color={'transparent'}
      tooltip={stationText("Change color")}
      style={disabled ? { pointerEvents: 'none', opacity: 0.5 } : {}}
      onClick={() => act('select_colors', { ref: product.ref })}
    />
  );
};

type ProductPriceProps = {
  discount: boolean;
  free: boolean;
  product: ProductRecord;
  redPrice: number;
};

/** The main button to purchase an item. */
const ProductPrice = (props: ProductPriceProps) => {
  const stationText = useUiText();
  const { data } = useBackend<VendingData>();
  const { displayed_currency_name } = data;
  const { discount, free, product, redPrice } = props;
  let standardPrice = `${product.price}`;
  if (free) {
    standardPrice = stationText("FREE");
  } else if (discount) {
    standardPrice = `${redPrice}`;
  }
  return (
    <Stack.Item fontSize={0.85} color={'gold'}>
      {standardPrice}
      {!free && stationText(displayed_currency_name)}
    </Stack.Item>
  );
};

const CATEGORY_COLORS = {
  Contraband: 'red',
  Premium: 'yellow',
};

const CategorySelector = (props: {
  categories: Record<string, Category>;
  selectedCategory: string;
  onSelect: (category: string) => void;
}) => {
  const stationText = useUiText();
  const { categories, selectedCategory, onSelect } = props;

  return (
    <Section>
      {Object.entries(categories).map(([name, category]) => (
        <Button
          key={name}
          selected={name === selectedCategory}
          color={CATEGORY_COLORS[name]}
          icon={category.icon}
          onClick={() => onSelect(name)}
        >
          {stationText(name)}
        </Button>
      ))}
    </Section>
  );
};
