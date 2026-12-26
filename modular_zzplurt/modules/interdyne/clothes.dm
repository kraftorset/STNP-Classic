/obj/item/clothing/under/syndicate/nova/interdyne
	name = "interdyne turtleneck"
	desc = "A sleek white turtleneck with a hint of interdyne-green, appropriately paired with some charcoal-black cargo pants."
	has_sensor = HAS_SENSORS
	armor_type = /datum/armor/clothing_under/syndicate
	icon_state = "ip_turtleneck"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON
	can_adjust = TRUE
	alt_covers_chest = TRUE
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/clothing/under/syndicate.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/mob/clothing/under/syndicate.dmi'

/obj/item/clothing/under/syndicate/nova/interdyne/miner
	name = "interdyne jumpsuit"
	desc = "A black and green Interdyne Pharmaceutics jumpsuit with reinforced fibers."
	armor_type = /datum/armor/clothing_under/cargo_miner
	icon_state = "ip_miner"
	can_adjust = TRUE
	alt_covers_chest = FALSE

/obj/item/clothing/under/syndicate/nova/interdyne/deckofficer
	name = "deck officer's jumpsuit"
	desc = "A black and green Interdyne Pharmaceutics uniform complete with a golden belt buckle."
	armor_type = /datum/armor/clothing_under/syndicate
	icon_state = "ip_deckofficer"
	can_adjust = TRUE
	alt_covers_chest = FALSE

/obj/item/clothing/head/beret/medical/nova/interdyne
	name = "interdyne beret"
	desc = "A white and green beret denoting one's allegiance to Interdyne Pharmaceutics."

	greyscale_colors = "#FFFFFF#198019"

/obj/item/clothing/head/hats/syndicate/interdyne_deckofficer_black
	name = "black deck officer's cap"
	desc = "A black officer's cap that demands discipline from the one who wears it."
	icon_state = "ip_officercap_black"
	armor_type = /datum/armor/sec_navywarden
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/clothing/hats.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/mob/clothing/head.dmi'

/obj/item/clothing/head/hats/syndicate/interdyne_deckofficer_white
	name = "white deck officer's cap"
	desc = "A white officer's cap that demands discipline from the one who wears it."
	icon_state = "ip_officercap_white"
	armor_type = /datum/armor/sec_navywarden
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/clothing/hats.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/mob/clothing/head.dmi'

/obj/item/clothing/head/bio_hood/interdyne
	name = "interdyne biosuit helmet"
	desc = "An Interdyne Pharmaceutics biosuit helmet designed to keep the wearer safe from biohazardous materials."
	icon_state = "ip_biosuit_head"
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/clothing/hats.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/mob/clothing/head.dmi'

/obj/item/clothing/suit/bio_suit/interdyne
	name = "interdyne biosuit"
	desc = "An Interdyne Pharmaceutics biosuit designed to keep the wearer safe from biohazardous materials. It's lighter than a typical biosuit."
	icon_state = "ip_biosuit"
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/clothing/suits.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/mob/clothing/suit.dmi'
	slowdown = 0.3
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON

/obj/item/clothing/suit/armor/hos/deckofficer
	name = "deck officer's cloak"
	desc = "An armored trench-cloak with green accents worn by high-ranking interdyne staff."
	icon_state = "ip_officercloak"
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/clothing/suits/armor.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/mob/clothing/suits/armor.dmi'

/obj/item/clothing/suit/toggle/labcoat/nova/interdyne_labcoat/black
	name = "interdyne black labcoat"
	desc = "A black labcoat accented with interdyne-green colors."
	icon_state = "ip_labcoatblack"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON

/obj/item/clothing/suit/toggle/labcoat/nova/interdyne_labcoat/white
	name = "interdyne white labcoat"
	desc = "A white labcoat accented with interdyne-green colors."
	icon_state = "ip_labcoatwhite"
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON

/obj/item/clothing/suit/syndicate/interdyne_jacket
	name = "interdyne jacket"
	desc = "A green high-visibility jacket bearing interdyne colors."
	icon_state = "ip_armorlabcoat"
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/clothing/suits/labcoat.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/mob/clothing/suits/labcoat.dmi'
	armor_type = /datum/armor/wintercoat_syndicate
	supports_variations_flags = CLOTHING_DIGITIGRADE_VARIATION_NO_NEW_ICON

/obj/item/clothing/suit/hooded/wintercoat/medical/viro/interdyne
	name = "interdyne winter coat"
	desc = "A fuzzy winter coat bearing interdyne colors, complete with armored fibers."
	armor_type = /datum/armor/wintercoat_syndicate

/obj/item/clothing/suit/toggle/labcoat/nova/interdyne_labcoat
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/clothing/suits/labcoat.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/mob/clothing/suits/labcoat.dmi'

/obj/item/storage/backpack/messenger/interdyne
	name = "\improper Interdyne messenger bag"
	desc = "A sleek black and green bag with high vis handles."
	icon_state = "messenger-dyne"
	worn_icon_state = "messenger-dyne"
	inhand_icon_state = "messenger-dyne"
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/clothing/backpacks.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/mob/clothing/back.dmi'
	lefthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/clothing/backpack_lefthand.dmi'
	righthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/clothing/backpack_righthand.dmi'
	resistance_flags = FIRE_PROOF

/obj/item/storage/backpack/interdyne
	name = "\improper Interdyne backpack"
	desc = "A sleek black and green bag with high vis handles."
	icon_state = "backpack-dyne"
	worn_icon_state = "backpack-dyne"
	inhand_icon_state = "backpack-dyne"
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/clothing/backpacks.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/mob/clothing/back.dmi'
	lefthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/clothing/backpack_lefthand.dmi'
	righthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/clothing/backpack_righthand.dmi'
	resistance_flags = FIRE_PROOF

/obj/item/storage/backpack/satchel/interdyne
	name = "\improper Interdyne satchel"
	desc = "A sleek black and green bag with high vis handles."
	icon_state = "satchel-dyne"
	worn_icon_state = "satchel-dyne"
	inhand_icon_state = "satchel-dyne"
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/clothing/backpacks.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/mob/clothing/back.dmi'
	lefthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/clothing/backpack_lefthand.dmi'
	righthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/clothing/backpack_righthand.dmi'
	resistance_flags = FIRE_PROOF

/obj/item/storage/backpack/duffelbag/syndie/interdyne
	name = "\improper Interdyne duffelbag"
	desc = "A sleek black and green bag with high vis handles."
	icon_state = "duffel-dyne"
	worn_icon_state = "duffel-dyne"
	inhand_icon_state = "duffel-dyne"
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/clothing/backpacks.dmi'
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/mob/clothing/back.dmi'
	lefthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/clothing/backpack_lefthand.dmi'
	righthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/clothing/backpack_righthand.dmi'
	resistance_flags = FIRE_PROOF

/obj/machinery/vending/wardrobe/syndie_wardrobe/interdyne
	name = "\improper InterDrobe"
	desc = "A vending machine for Interdyne Pharmaceutics employees."
	icon = 'modular_zzplurt/modules/interdyne/icons/mapping/icons/obj/vending.dmi'
	icon_state = "ipdrobe"
	product_ads = "Producing bioweapons with style!;What's the point in violating the hippocractic oath if you don't look good doing it?"
	vend_reply = "Thank you for using the InterDrobe!"
	light_mask = ""
	products = list(
		/obj/item/clothing/glasses/science/ballistic = 3,
		/obj/item/clothing/glasses/hud/health/ballistic = 3,
		/obj/item/clothing/glasses/meson/ballistic = 3,
		/obj/item/clothing/head/bio_hood/interdyne = 3,
		/obj/item/clothing/suit/bio_suit/interdyne = 3,
		/obj/item/clothing/suit/toggle/labcoat/nova/interdyne_labcoat/black = 5,
		/obj/item/clothing/suit/toggle/labcoat/nova/interdyne_labcoat/white = 5,
		/obj/item/clothing/neck/cowboyinterdynew = 2,
		/obj/item/clothing/neck/cowboyinterdyneb = 2,
		/obj/item/clothing/suit/armor/vest/interdyne/black = 3,
		/obj/item/clothing/suit/armor/vest/interdyne/white = 3,
		/obj/item/clothing/suit/syndicate/interdyne_jacket = 5,
		/obj/item/clothing/suit/toggle/jacket/nova/colorable_bomber/interdyne = 3,
		/obj/item/clothing/head/beret/medical/nova/interdyne = 5,
		/obj/item/clothing/under/syndicate/nova/interdyne/miner = 5,
		/obj/item/clothing/under/syndicate/nova/interdyne = 5,
		/obj/item/clothing/shoes/combat = 5,
		/obj/item/clothing/mask/gas = 5,
		/obj/item/clothing/suit/hooded/wintercoat/medical/viro/interdyne = 5,
		/obj/item/storage/backpack/messenger/interdyne = 5,
		/obj/item/storage/backpack/satchel/interdyne = 5,
		/obj/item/storage/backpack/duffelbag/syndie/interdyne = 5,
		/obj/item/storage/backpack/interdyne = 5,
		/obj/item/storage/backpack/satchel/intdn = 5,
		/obj/item/storage/backpack/waistbag/intdn = 5,
		/obj/item/clothing/accessory/bubber/acc_medal/neckpin/interdyne = 10,
		/obj/item/storage/toolbox/guncase/dyne/interdynespec = 3,
		/obj/item/storage/toolbox/guncase/dyne/interdyne = 3,
		/obj/item/storage/backpack/industrial/frontier_colonist/satchel = 3,
		/obj/item/storage/backpack/industrial/frontier_colonist/messenger = 3,
	)
	contraband = list(
		/obj/item/knife/combat = 1,
		/obj/item/gun/syringe = 1,

	)
	premium = list(
		/obj/item/knife/combat/survival = 3,
		/obj/item/storage/fancy/cigarettes/cigpack_syndicate = 5,
		/obj/item/clothing/gloves/combat = 3,
		/obj/item/clothing/gloves/latex/nitrile = 3,
		/obj/item/clothing/under/syndicate/skyrat/maid = 5,
		/obj/item/clothing/gloves/combat/maid = 5,
		/obj/item/clothing/head/costume/maid_headband/syndicate = 5,
		/obj/item/storage/box/nif_ghost_box/ghost_role = 8,
	)

	refill_canister = /obj/item/vending_refill/wardrobe/syndie_wardrobe
	light_color = COLOR_GREEN
// Interdyne survival box

/obj/item/storage/box/survival/interdyne
	name = "operation-ready survival box"
	desc = "A box with the essentials of your operation. This one is labelled to contain an extended-capacity tank."
	icon_state = "syndiebox"
	illustration = "extendedtank"
	mask_type = /obj/item/clothing/mask/primitive_catgirl_greyscale_gaiter/interdyne
	internal_type = /obj/item/tank/internals/emergency_oxygen/engi

/obj/item/storage/box/survival/interdyne/PopulateContents()
	..()
	new /obj/item/crowbar/red(src)
	new /obj/item/screwdriver/red(src)
	new /obj/item/weldingtool/mini(src)

/obj/item/clothing/mask/primitive_catgirl_greyscale_gaiter/interdyne
	desc = "An adjustable Interdyne neck gaiter with an integrated respirator."
	greyscale_colors = "#5e6069"
	clothing_flags = BLOCK_GAS_SMOKE_EFFECT | MASKINTERNALS
	visor_flags = BLOCK_GAS_SMOKE_EFFECT | MASKINTERNALS
	flags_inv = HIDEFACIALHAIR | HIDEFACE | HIDESNOUT
	visor_flags_inv = HIDEFACIALHAIR | HIDEFACE | HIDESNOUT
