// STNP mining augments. The arm toolkit owns its tool and handles EMP retraction,
// insertion, removal and selecting the left or right arm during surgery.
/obj/item/organ/cyberimp/arm/toolkit/mining_drill
	name = "Burrower integrated drill"
	desc = "A forearm mount with a retractable steel mining bit. Alt-click the extended bit to spin it."
	icon = 'modular_zzplurt/modules/cyberware/drillimplant.dmi'
	icon_state = "steel"
	aug_icon = 'modular_zzplurt/modules/cyberware/chrome_arms.dmi'
	aug_overlay = "steel"
	hand_state = FALSE
	emissive_overlay = FALSE
	items_to_create = list(/obj/item/pickaxe/stnp_integrated)

/obj/item/organ/cyberimp/arm/toolkit/mining_drill/diamond
	name = "Tunneler integrated diamond drill"
	desc = "A forearm mount with a retractable diamond mining bit. Alt-click the extended bit to spin it."
	icon_state = "diamond"
	items_to_create = list(/obj/item/pickaxe/stnp_integrated/diamond)

// A mounted bit has no closed handle for cuffs. Keep it separate from the
// standalone diamond drill accepted by Interdyne's Core Sampling contract.
/obj/item/pickaxe/stnp_integrated
	name = "Burrower drill bit"
	desc = "A steel mining bit mounted on an arm actuator."
	icon = 'modular_zzplurt/modules/cyberware/drillimplant.dmi'
	lefthand_file = 'modular_zzplurt/modules/cyberware/drillimplant_lefthand.dmi'
	righthand_file = 'modular_zzplurt/modules/cyberware/drillimplant_righthand.dmi'
	icon_state = "steel"
	inhand_icon_state = "steel"
	icon_angle = 0
	slot_flags = NONE
	custom_materials = null
	toolspeed = 0.6
	usesound = 'sound/items/weapons/drill.ogg'
	hitsound = 'sound/items/weapons/drill.ogg'
	COOLDOWN_DECLARE(spin_delay)

/obj/item/pickaxe/stnp_integrated/diamond
	name = "Tunneler diamond drill bit"
	desc = "A diamond-tipped mining bit mounted on an arm actuator."
	icon_state = "diamond"
	inhand_icon_state = "diamond"
	toolspeed = 0.2

/obj/item/pickaxe/stnp_integrated/click_alt(mob/user)
	if(!user.is_holding(src) || user.incapacitated || !COOLDOWN_FINISHED(src, spin_delay))
		return CLICK_ACTION_BLOCKING
	COOLDOWN_START(src, spin_delay, 5 SECONDS)
	playsound(user, hitsound, 35, TRUE)
	user.visible_message(span_notice("[user] briefly spins up [src]."))
	return CLICK_ACTION_SUCCESS

/datum/design/stnp_burrower
	name = "Burrower Integrated Drill"
	desc = "A retractable mining drill for either arm. Requires surgical installation."
	build_type = MECHFAB
	inherit_materials = DESIGN_DONT_INHERIT_MATS
	materials = list(
		/datum/material/iron = SHEET_MATERIAL_AMOUNT * 5,
		/datum/material/glass = SHEET_MATERIAL_AMOUNT,
		/datum/material/silver = SHEET_MATERIAL_AMOUNT,
	)
	construction_time = 30 SECONDS
	build_path = /obj/item/organ/cyberimp/arm/toolkit/mining_drill
	category = list(RND_CATEGORY_CYBERNETICS + RND_SUBCATEGORY_CYBERNETICS_IMPLANTS_UTILITY)
	departmental_flags = DEPARTMENT_BITFLAG_MEDICAL | DEPARTMENT_BITFLAG_CARGO

/datum/design/stnp_burrower/tunneler
	name = "Tunneler Integrated Diamond Drill"
	desc = "A high-speed diamond drill for either arm. Requires surgical installation."
	materials = list(
		/datum/material/iron = SHEET_MATERIAL_AMOUNT * 5,
		/datum/material/glass = SHEET_MATERIAL_AMOUNT,
		/datum/material/silver = SHEET_MATERIAL_AMOUNT,
		/datum/material/diamond = SHEET_MATERIAL_AMOUNT * 2,
	)
	construction_time = 45 SECONDS
	build_path = /obj/item/organ/cyberimp/arm/toolkit/mining_drill/diamond

/datum/techweb_node/mining/New()
	. = ..()
	unlocked_designs[/datum/design/stnp_burrower] = TRUE

/datum/techweb_node/mining_adv/New()
	. = ..()
	unlocked_designs[/datum/design/stnp_burrower/tunneler] = TRUE

/datum/supply_pack/medical/stnp_burrower
	name = "Burrower Integrated Drill"
	desc = "One steel drill implant for surgical installation in either arm."
	cost = CARGO_CRATE_VALUE * 10
	crate_name = "integrated mining drill crate"
	contains = list(/obj/item/organ/cyberimp/arm/toolkit/mining_drill)

/datum/supply_pack/medical/stnp_tunneler
	name = "Tunneler Integrated Diamond Drill"
	desc = "One diamond drill implant for surgical installation in either arm."
	cost = CARGO_CRATE_VALUE * 20
	crate_name = "integrated diamond drill crate"
	contains = list(/obj/item/organ/cyberimp/arm/toolkit/mining_drill/diamond)

/datum/supply_pack/interdyne_frontier/medical/interdyne/stnp_burrower
	name = "Interdyne Burrower Integrated Drill"
	desc = "One retractable steel drill implant for the field team."
	cost = CARGO_CRATE_VALUE * 8
	contains = list(/obj/item/organ/cyberimp/arm/toolkit/mining_drill)

/datum/supply_pack/interdyne_frontier/medical/interdyne/stnp_tunneler
	name = "Interdyne Tunneler Integrated Diamond Drill"
	desc = "One retractable diamond drill implant for deep excavation."
	cost = CARGO_CRATE_VALUE * 16
	contains = list(/obj/item/organ/cyberimp/arm/toolkit/mining_drill/diamond)
