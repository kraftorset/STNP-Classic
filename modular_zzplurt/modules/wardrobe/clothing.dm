// Adapted from Nova Sector and FluffySTG. See SOURCES.md.

/obj/item/clothing/suit/stnp_pilot_jacket
	name = "\improper Alpha Atelier pilot jacket"
	desc = "An exacting reproduction of the pilot jackets worn in the infancy of faster than light travel, right down the precise tension of thread spun on the precisely correct looms. The pilots it pays homage to worked in small ships and in close proximity to their supercooled drives and needed extreme insulation, hence the bulk."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/suit/stnp_pilot_jacket"
	post_init_icon_state = "big_jacket"
	greyscale_colors = "#666633#333300#666633"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_pilot_jacket
	greyscale_config_worn = /datum/greyscale_config/stnp_pilot_jacket/worn
	body_parts_covered = CHEST|ARMS
	cold_protection = CHEST|ARMS
	min_cold_protection_temperature = FIRE_SUIT_MIN_TEMP_PROTECT
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	slot_flags = ITEM_SLOT_OCLOTHING|ITEM_SLOT_NECK

/obj/item/clothing/suit/toggle/jacket/stnp_croptop_bomber
	name = "croptop bomber jacket"
	desc = "This stylish jacket, often worn by folk who have a good sense of style is in fact warm despite it being a crop top."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/suit/toggle/jacket/stnp_croptop_bomber"
	post_init_icon_state = "croptop_bomber_base"
	greyscale_colors = "#227EFE#E5F0EA#B8BB59#FF0000"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_croptop_bomber
	greyscale_config_worn = /datum/greyscale_config/stnp_croptop_bomber/worn
	body_parts_covered = CHEST
	cold_protection = CHEST
	min_cold_protection_temperature = FIRE_SUIT_MIN_TEMP_PROTECT
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON

/obj/item/clothing/suit/stnp_haori
	name = "gradient haori"
	desc = "A traditional Japanese jacket with a beautiful gradient design."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/suit/stnp_haori"
	post_init_icon_state = "haori"
	greyscale_colors = "#ffffff#3b3b3b"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_haori
	greyscale_config_worn = /datum/greyscale_config/stnp_haori/worn
	body_parts_covered = CHEST|ARMS
	cold_protection = CHEST|ARMS
	min_cold_protection_temperature = FIRE_SUIT_MIN_TEMP_PROTECT
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON

/obj/item/clothing/suit/stnp_long_robe
	name = "long robe"
	desc = "A long robe."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/suit/stnp_long_robe"
	post_init_icon_state = "long_robe"
	greyscale_colors = "#ffffff#b0c5ff"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_long_robe
	greyscale_config_worn = /datum/greyscale_config/stnp_long_robe/worn
	body_parts_covered = CHEST|ARMS
	cold_protection = CHEST|ARMS
	min_cold_protection_temperature = FIRE_SUIT_MIN_TEMP_PROTECT
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON

/obj/item/clothing/suit/hooded/stnp_projector
	name = "halo holo-projector"
	desc = "A neck-mounted emitter. Toggle the projection with an empty head slot."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/suit/hooded/stnp_projector"
	post_init_icon_state = "wakamo"
	greyscale_colors = "#AC3232"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_projector
	greyscale_config_worn = /datum/greyscale_config/stnp_projector/worn
	slot_flags = ITEM_SLOT_NECK
	body_parts_covered = NECK
	allowed = null
	hoodtype = /obj/item/clothing/head/hooded/stnp_projection
	auto_deploy_hood_on_outfit_equip = FALSE

/obj/item/clothing/neck/stnp_shortcloak
	name = "Antique Short Cloak"
	desc = "An antique, fluffy shortcloak... not sure why it's so puffy and short."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/neck/stnp_shortcloak"
	post_init_icon_state = "shortcloak"
	greyscale_colors = "#777777#ffffcc#66ffff"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_shortcloak
	greyscale_config_worn = /datum/greyscale_config/stnp_shortcloak/worn

/obj/item/clothing/neck/stnp_matroncloak
	name = "Antique Matron Cloak"
	desc = "A large antique cloak with large puffy fluff."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/neck/stnp_matroncloak"
	post_init_icon_state = "matroncloak"
	greyscale_colors = "#777777#ffffcc#66ffff"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_matroncloak
	greyscale_config_worn = /datum/greyscale_config/stnp_matroncloak/worn

/obj/item/clothing/neck/stnp_seecloak
	name = "Antique Seecloak"
	desc = "An antique cloak, with a symbol whose meaning has been lost to time..."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/neck/stnp_seecloak"
	post_init_icon_state = "seecloak"
	greyscale_colors = "#ffff99#4d4d4d"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_seecloak
	greyscale_config_worn = /datum/greyscale_config/stnp_seecloak/worn
	body_parts_covered = NECK|HAND_LEFT|ARM_LEFT|CHEST

/obj/item/clothing/neck/stnp_xylixcloak
	name = "Antique Xylix Cloak"
	desc = "An antique poncho like cloak."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/neck/stnp_xylixcloak"
	post_init_icon_state = "xylixcloak"
	greyscale_colors = "#787878#abe2dc#f5d54a"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_xylixcloak
	greyscale_config_worn = /datum/greyscale_config/stnp_xylixcloak/worn
	body_parts_covered = NECK|CHEST

/obj/item/clothing/neck/stnp_tesharian_mantle
	name = "Tesharian mantle"
	desc = "Locally sourced from 'Opalite Industries', sewed by the most gentle of packs; The Tesharian mantle is a comfortable knit to cover a decent amount of the average wearer's chest and neck in its luxurious fabric and wool, held together by adorned with stitching. Local Reviewers say: The human-sized ones seems to be made of some brandless knockoff 'eco-friendly' fabric..."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/neck/stnp_tesharian_mantle"
	post_init_icon_state = "tesharian_mantle"
	greyscale_colors = "#ffcc00#ffffff"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_tesharian_mantle
	greyscale_config_worn = /datum/greyscale_config/stnp_tesharian_mantle/worn

/obj/item/clothing/under/dress/stnp_chima_jeogori
	name = "chima jeogori"
	desc = "Traditional Korean clothes, often worn as formal attire."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/under/dress/stnp_chima_jeogori"
	post_init_icon_state = "chima_jeogori"
	greyscale_colors = "#a52f29#2ba396#545461#88242d#eeeeee"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_chima_jeogori
	greyscale_config_worn = /datum/greyscale_config/stnp_chima_jeogori/worn
	body_parts_covered = CHEST|GROIN|ARMS|LEGS

/obj/item/clothing/under/dress/stnp_shihakusho
	name = "shihakusho"
	desc = "A traditional ancient Earth Japanese Shihakusho."
	icon = 'modular_zzplurt/modules/wardrobe/items.dmi'
	worn_icon = 'modular_zzplurt/modules/wardrobe/worn.dmi'
	icon_state = "shihakusho"
	body_parts_covered = CHEST|GROIN|ARMS

/obj/item/clothing/under/dress/stnp_hakama
	name = "hakama"
	desc = "Traditional Japanese wide-legged trousers, often worn with formal attire."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/under/dress/stnp_hakama"
	post_init_icon_state = "hakama"
	greyscale_colors = "#292929#ffffff#ff0000"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_hakama
	greyscale_config_worn = /datum/greyscale_config/stnp_hakama/worn
	body_parts_covered = CHEST|GROIN|LEGS

/obj/item/clothing/under/dress/stnp_double_skirt_dress
	name = "double skirt dress"
	desc = "A fashionable dress with two layers of skirts."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/under/dress/stnp_double_skirt_dress"
	post_init_icon_state = "double_skirt_dress"
	greyscale_colors = "#5f5f5f#ffffff#33ccff"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_double_skirt_dress
	greyscale_config_worn = /datum/greyscale_config/stnp_double_skirt_dress/worn

/obj/item/clothing/under/dress/stnp_virgin_killer_sweater
	name = "virgin killer sweater"
	desc = "A revealing, backless sweater that leaves little to the imagination."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/under/dress/stnp_virgin_killer_sweater"
	post_init_icon_state = "virgin_killer_sweater"
	greyscale_colors = "#90babe"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_virgin_killer_sweater
	greyscale_config_worn = /datum/greyscale_config/stnp_virgin_killer_sweater/worn

/obj/item/clothing/under/dress/stnp_formal_pen_skirt
	name = "Formal Pen suit"
	desc = "A standard pencil dress suit. The blouse is thin and cool to the touch for long hours in the office. Clothing by |DarkRilo Apparels|."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/under/dress/stnp_formal_pen_skirt"
	post_init_icon_state = "formal_pen_skirt"
	greyscale_colors = "#424242#424242"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_formal_pen_skirt
	greyscale_config_worn = /datum/greyscale_config/stnp_formal_pen_skirt/worn
	can_adjust = TRUE
	body_parts_covered = CHEST|GROIN|LEGS|ARMS

/obj/item/clothing/under/dress/stnp_pen_skirt
	name = "Pen Skirt"
	desc = "A simple pencil skirt, stretchy and form fitting for both shapely and comfortable bureaucratic needs. Clothing by |DarkRilo Apparels|."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/under/dress/stnp_pen_skirt"
	post_init_icon_state = "pen_skirt"
	greyscale_colors = "#424242"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_pen_skirt
	greyscale_config_worn = /datum/greyscale_config/stnp_pen_skirt/worn
	body_parts_covered = GROIN|LEGS

/obj/item/clothing/under/dress/stnp_shorter_dress
	name = "Shorter Dress"
	desc = "A pervasive short dress that brings life to any occasion. Short, sleek and alluring. This dress style is courtesy of |DarkRilo Apparels|."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/under/dress/stnp_shorter_dress"
	post_init_icon_state = "shorter_dress"
	greyscale_colors = "#424242#424242"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_shorter_dress
	greyscale_config_worn = /datum/greyscale_config/stnp_shorter_dress/worn
	body_parts_covered = CHEST|GROIN|LEGS

/obj/item/clothing/under/dress/stnp_slit_dress
	name = "Slit Dress"
	desc = "An elegant long dress with an alluring thigh high slit. In elegance, you only need show the bare minimum to exude beauty. This dress style is courtesy of |DarkRilo Apparels|."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/under/dress/stnp_slit_dress"
	post_init_icon_state = "slit_dress"
	greyscale_colors = "#424242#424242"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_slit_dress
	greyscale_config_worn = /datum/greyscale_config/stnp_slit_dress/worn
	body_parts_covered = CHEST|GROIN|LEGS

/obj/item/clothing/under/dress/stnp_windowed_dress
	name = "windowed dress"
	desc = "A chic dress with a tastefully sewn in 'windowed' effect on the back, that is both alluring and fashionable. This dress style is courtesy of |DarkRilo Apparels|."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/under/dress/stnp_windowed_dress"
	post_init_icon_state = "windowed_dress"
	greyscale_colors = "#424242#424242"
	flags_1 = IS_PLAYER_COLORABLE_1
	greyscale_config = /datum/greyscale_config/stnp_windowed_dress
	greyscale_config_worn = /datum/greyscale_config/stnp_windowed_dress/worn
	body_parts_covered = CHEST|GROIN|LEGS

/obj/item/clothing/head/hooded/stnp_projection
	name = "projected halo"
	desc = "A holographic projection linked to a neck-mounted emitter."
	icon = 'modular_zzplurt/modules/wardrobe/preview.dmi'
	icon_state = "/obj/item/clothing/head/hooded/stnp_projection"
	post_init_icon_state = "wakamo"
	greyscale_colors = "#AC3232"
	greyscale_config = /datum/greyscale_config/stnp_projection
	greyscale_config_worn = /datum/greyscale_config/stnp_projection/worn
	flags_inv = NONE
	body_parts_covered = NONE
	supports_variations_flags = CLOTHING_SNOUTED_VARIATION_NO_NEW_ICON

/obj/item/clothing/suit/hooded/stnp_projector/on_hood_created(obj/item/clothing/head/hooded/new_hood)
	. = ..()
	new_hood.set_greyscale(SSgreyscale.ParseColorString(greyscale_colors))

/obj/item/clothing/suit/hooded/stnp_projector/set_greyscale(list/colors, new_config, new_worn_config, new_inhand_left, new_inhand_right)
	. = ..()
	if(hood)
		hood.set_greyscale(SSgreyscale.ParseColorString(greyscale_colors))
		hood.update_slot_icon()
