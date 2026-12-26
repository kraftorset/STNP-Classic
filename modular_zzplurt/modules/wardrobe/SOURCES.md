# STNP wardrobe

Adapted from [Nova Sector](https://github.com/NovaSector/NovaSector/tree/987e22df42e43c9793622708ed1ccb9967cff1fa) via [Fluffy Frontier](https://github.com/Fluffy-Frontier/FluffySTG/tree/49c054dd06fb1358faf97faa7b83bb017d94d583). The Wakamo projector comes from Fluffy Frontier (Lafrien). Dress designs include DarkRilo Apparels.

Code follows the upstream AGPL-3.0 terms. Icons by the upstream contributors retain [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) per the [source README](https://github.com/Fluffy-Frontier/FluffySTG/blob/49c054dd06fb1358faf97faa7b83bb017d94d583/README.md#license). Selected DMI states were repacked and namespaced. GAGS layers were limited to the selected outfits and their toggles. Loadout paths and species handling were adapted for STNP.

## Upstream files at FluffySTG 49c054dd

- `icons/map_icons/clothing/neck.dmi`
- `icons/map_icons/clothing/suit/_suit.dmi`
- `icons/map_icons/clothing/under/_under.dmi`
- `icons/map_icons/clothing/under/costume.dmi`
- `icons/map_icons/clothing/under/dress.dmi`
- `modular_nova/master_files/code/modules/clothing/neck/_neck.dm`
- `modular_nova/master_files/code/modules/clothing/suits/jackets.dm`
- `modular_nova/master_files/code/modules/clothing/under/costume.dm`
- `modular_nova/master_files/code/modules/clothing/under/skirts_dresses.dm`
- `modular_nova/master_files/icons/mob/clothing/neck.dmi`
- `modular_nova/master_files/icons/mob/clothing/suits/jacket.dmi`
- `modular_nova/master_files/icons/mob/clothing/under/costume.dmi`
- `modular_nova/master_files/icons/mob/clothing/under/skirts_dresses.dmi`
- `modular_nova/master_files/icons/obj/clothing/neck.dmi`
- `modular_nova/master_files/icons/obj/clothing/suits/jacket.dmi`
- `modular_nova/master_files/icons/obj/clothing/under/costume.dmi`
- `modular_nova/master_files/icons/obj/clothing/under/skirts_dresses.dmi`
- `modular_nova/modules/GAGS/icons/chima_jeogori.dmi`
- `modular_nova/modules/GAGS/icons/chima_jeogori_worn.dmi`
- `modular_nova/modules/GAGS/icons/double_skirt_dress.dmi`
- `modular_nova/modules/GAGS/icons/hakama.dmi`
- `modular_nova/modules/GAGS/icons/neck/tesharian_mantle.dmi`
- `modular_nova/modules/GAGS/icons/suit/suit.dmi`
- `modular_nova/modules/GAGS/json_configs/big_jacket/big_jacket.json`
- `modular_nova/modules/GAGS/json_configs/big_jacket/big_jacket_worn.json`
- `modular_nova/modules/GAGS/json_configs/chima_jeogori/chima_jeogori.json`
- `modular_nova/modules/GAGS/json_configs/chima_jeogori/chima_jeogori_worn.json`
- `modular_nova/modules/GAGS/json_configs/double_skirt_dress/double_skirt_dress.json`
- `modular_nova/modules/GAGS/json_configs/double_skirt_dress/double_skirt_dress_worn.json`
- `modular_nova/modules/GAGS/json_configs/hakama/hakama.json`
- `modular_nova/modules/GAGS/json_configs/hakama/hakama_worn.json`
- `modular_nova/modules/GAGS/json_configs/neck/matroncloak.json`
- `modular_nova/modules/GAGS/json_configs/neck/seecloak.json`
- `modular_nova/modules/GAGS/json_configs/neck/shortcloak.json`
- `modular_nova/modules/GAGS/json_configs/neck/tesharian_mantle.json`
- `modular_nova/modules/GAGS/json_configs/neck/tesharian_mantle_worn.json`
- `modular_nova/modules/GAGS/json_configs/neck/xylixcloak.json`
- `modular_nova/modules/GAGS/json_configs/pants_shorts_skirts_dresses/formal_pen_skirt.json`
- `modular_nova/modules/GAGS/json_configs/pants_shorts_skirts_dresses/pen_skirt.json`
- `modular_nova/modules/GAGS/json_configs/pants_shorts_skirts_dresses/shorter_dress.json`
- `modular_nova/modules/GAGS/json_configs/pants_shorts_skirts_dresses/slit_dress.json`
- `modular_nova/modules/GAGS/json_configs/pants_shorts_skirts_dresses/virgin_killer_sweater.json`
- `modular_nova/modules/GAGS/json_configs/pants_shorts_skirts_dresses/windowed_dress.json`
- `modular_nova/modules/GAGS/json_configs/suits/haori/haori.json`
- `modular_nova/modules/GAGS/json_configs/suits/haori/haori_worn.json`
- `modular_nova/modules/GAGS/json_configs/suits/jacket/croptop_bomber_jacket.json`
- `modular_nova/modules/GAGS/json_configs/suits/long_robe/long_robe.json`
- `modular_nova/modules/GAGS/json_configs/suits/long_robe/long_robe_worn.json`
- `modular_nova/modules/customization/modules/clothing/neck/_neck.dm`
- `modular_nova/modules/customization/modules/clothing/suits/coats.dm`
- `modular_nova/modules/customization/modules/clothing/suits/misc.dm`
- `modular_nova/modules/customization/modules/clothing/under/misc.dm`
- `modular_nova/modules/loadouts/loadout_items/loadout_datum_neck.dm`
- `modular_nova/modules/loadouts/loadout_items/loadout_datum_suit.dm`
- `modular_nova/modules/loadouts/loadout_items/under/loadout_datum_under_costumes.dm`
- `modular_nova/modules/loadouts/loadout_items/under/loadout_datum_under_pants_skirts.dm`
- `tff_modular/modules/clothing/code/neck/neck.dm`
- `tff_modular/modules/clothing/icons/mob/head.dmi`
- `tff_modular/modules/clothing/icons/mob/neck.dmi`
- `tff_modular/modules/clothing/icons/obj/head.dmi`
- `tff_modular/modules/clothing/icons/obj/neck.dmi`
- `tff_modular/modules/greyscale/json_configs/clothing/wakamo.json`
- `tff_modular/modules/greyscale/json_configs/clothing/wakamo_halo.json`
- `tff_modular/modules/greyscale/json_configs/clothing/wakamo_halo_worn.json`
- `tff_modular/modules/greyscale/json_configs/clothing/wakamo_worn.json`
- `tff_modular/modules/loadout/loadout_datums.dm`
