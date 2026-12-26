/obj/item/clothing/suit/armor/vest/interdyne/black
	name = "black interdyne armor vest"
	icon = 'modular_zzplurt/modules/interdyne/icons/clothing/icons/obj/armor.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/clothing/icons/mob/armor.dmi'
	icon_state = "vest_black_interdyne"

/obj/item/clothing/suit/armor/vest/interdyne/white
	name = "white interdyne armor vest"
	icon = 'modular_zzplurt/modules/interdyne/icons/clothing/icons/obj/armor.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/clothing/icons/mob/armor.dmi'
	icon_state = "vest_white_interdyne"

/obj/item/clothing/neck/cowboyinterdyneb
	name = "black interdyne cloak"
	desc = "A sand covered cloak, there seems to be a small deer head with antlers embroidered inside and Interdyne logo on back."
	body_parts_covered = NECK
	slot_flags = ITEM_SLOT_NECK
	icon = 'modular_zzplurt/modules/interdyne/icons/clothing/icons/obj/neck.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/clothing/icons/mob/neck.dmi'
	icon_state = "cowboy_poncho_interdyne_black"
	heat_protection = CHEST

/obj/item/clothing/neck/cowboyinterdynew
	name = "white interdyne cloak"
	desc = "A sand covered cloak, there seems to be a small deer head with antlers embroidered inside and Interdyne logo on back."
	body_parts_covered = NECK
	slot_flags = ITEM_SLOT_NECK
	icon = 'modular_zzplurt/modules/interdyne/icons/clothing/icons/obj/neck.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/clothing/icons/mob/neck.dmi'
	icon_state = "cowboy_poncho_interdyne_white"
	heat_protection = CHEST

/obj/item/storage/backpack/waistbag
	name = "Waistbag"
	desc = "It's a waistbag with hipbelt."
	icon = 'modular_zzplurt/modules/interdyne/icons/clothing/icons/obj/backpack.dmi'
	icon_state = "weistbag_black"
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/clothing/icons/mob/backpack.dmi'

/obj/item/storage/backpack/waistbag/intdn
	name = "Interdyne waistbag"
	icon_state = "weistbag_intdn"

/obj/item/storage/backpack/satchel/intdn
	name = "Interdyne dark satchel"
	desc = "A robust satchel for interdyne related needs."
	icon = 'modular_zzplurt/modules/interdyne/icons/clothing/icons/obj/backpack.dmi'
	icon_state = "satchel_intdn"
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/clothing/icons/mob/backpack.dmi'

/obj/item/clothing/glasses/meson/ballistic
	name = "ballistic meson glasses"
	desc = "Made from the same cheap plastic as regular glasses. Don't expect them to help you. They have some strange orange shield logo on side."
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/donator/obj/clothing/glasses.dmi'
	icon_state = "delingar_glasses_meson"
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/donator/mob/clothing/glasses.dmi'

/obj/item/clothing/glasses/hud/health/ballistic
	name = "ballistic health-check glasses"
	desc = "Made from the same cheap plastic as regular glasses. Don't expect them to help you. They have some strange orange shield logo on side."
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/donator/obj/clothing/glasses.dmi'
	icon_state = "delingar_glasses_medical"
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/donator/mob/clothing/glasses.dmi'

/obj/item/clothing/glasses/science/ballistic
	name = "ballistic science glasses"
	desc = "Made from the same cheap plastic as regular glasses. Don't expect them to help you. They have some strange orange shield logo on side."
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/donator/obj/clothing/glasses.dmi'
	icon_state = "delingar_glasses_science"
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/donator/mob/clothing/glasses.dmi'

/datum/armor/rsx
	melee = 5
	bullet = 5
	laser = 5
	bomb = 50
	fire = 80
	acid = 70

/obj/vehicle/ridden/atv/rsx
	max_integrity = 50
	armor_type = /datum/armor/rsx

//Dyne

/obj/vehicle/ridden/atv/rsx/dyne
	name = "RSX-8 Interdyne Medical Emergency ATV"
	desc = "An all-terrain vehicle built for traversing rough terrain with ease. One of the few old-Earth technologies that are still relevant on most planet-bound outposts. Woop-Woop"
	icon_state = "ematv"
	icon = 'modular_zzplurt/modules/interdyne/icons/rsx_atv/icons/vehicle.dmi'
	var/mutable_appearance/ematvcover
	var/mutable_appearance/lightblue
	var/mutable_appearance/emis

/obj/vehicle/ridden/atv/rsx/dyne/Initialize(mapload)
	. = ..()
	if(!ematvcover)
		ematvcover = mutable_appearance(icon, "ematvcover", MOB_LAYER + 0.1)
	if(!lightblue)
		lightblue = mutable_appearance(icon, "lightblue", MOB_LAYER + 0.1)
	if(!emis)
		emis = emissive_appearance(icon, "emis", src, alpha = src.alpha)

/obj/vehicle/ridden/atv/rsx/dyne/post_buckle_mob(mob/living/M)
	add_overlay(ematvcover)
	add_overlay(lightblue)
	add_overlay(emis)
	return ..()

/obj/vehicle/ridden/atv/rsx/dyne/post_unbuckle_mob(mob/living/M)
	if(!has_buckled_mobs())
		cut_overlay(ematvcover)
		cut_overlay(lightblue)
		cut_overlay(emis)
	return ..()

/datum/supply_pack/interdyne_frontier/machines/interdyne/rsx
	name = "RSX-8 Interdyne Medical Emergency ATV"
	desc = "Contains an RSX-8 I-EMT All Terrain Vehicle."
	contains = list(
		/obj/vehicle/ridden/atv/rsx/dyne,
		/obj/item/key/atv,
	)
	crate_name = "RSX-8 I-EMT kit"
	crate_type = /obj/structure/closet/crate
	cost = CARGO_CRATE_VALUE * 10

/datum/greyscale_config/interdyne_jacket
	name = "Interdyne Bomber"
	icon_file = 'modular_zzplurt/modules/interdyne/icons/icons/obj/clothing/suits.dmi'
	json_config = 'modular_zzplurt/modules/interdyne/code/datums/greyscale/json_configs/jacket.json'

/datum/greyscale_config/interdyne_jacket/worn
	name = "Interdyne Bomber (Worn)"
	icon_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/clothing/suit.dmi'
	json_config = 'modular_zzplurt/modules/interdyne/code/datums/greyscale/json_configs/jacket_worn.json'

/obj/item/clothing/suit/toggle/jacket/nova/colorable_bomber/interdyne
	name = "Interdyne Bomber Jacket"
	desc = "A black and green bomber jacket in the colours of Interdyne Pharmaceuticals."
	icon_state = "jacket"
	post_init_icon_state = "jacket"
	greyscale_config = /datum/greyscale_config/interdyne_jacket
	greyscale_config_worn = /datum/greyscale_config/interdyne_jacket/worn
	greyscale_colors = "#333333#eae3ce#33cc33#33cc33"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
