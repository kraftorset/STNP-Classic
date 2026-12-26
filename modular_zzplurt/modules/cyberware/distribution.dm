/datum/design/cyberimp_sandy
	name = "Qani-Laaca Sensory Computer Implant"
	desc = "CNS accelerator. Delivers TWitch in normal or overcharge mode."
	build_type = MECHFAB
	inherit_materials = DESIGN_DONT_INHERIT_MATS
	materials = list(
		/datum/material/iron = SHEET_MATERIAL_AMOUNT * 5,
		/datum/material/glass = SHEET_MATERIAL_AMOUNT * 2,
		/datum/material/silver = SHEET_MATERIAL_AMOUNT * 3,
		/datum/material/gold = SHEET_MATERIAL_AMOUNT * 2,
	)
	construction_time = 30 SECONDS
	build_path = /obj/item/organ/cyberimp/sensory_enhancer
	category = list(
		RND_CATEGORY_CYBERNETICS + RND_SUBCATEGORY_CYBERNETICS_IMPLANTS_COMBAT
	)
	departmental_flags = DEPARTMENT_BITFLAG_SECURITY

/datum/design/cyberimp_hackerman
	name = "Binyat Wireless Hacking System Implant"
	desc = "Short-range wireless interface for nearby machinery."
	build_type = MECHFAB
	inherit_materials = DESIGN_DONT_INHERIT_MATS
	materials = list(
		/datum/material/iron = SHEET_MATERIAL_AMOUNT * 5,
		/datum/material/glass = SHEET_MATERIAL_AMOUNT * 2,
		/datum/material/silver = SHEET_MATERIAL_AMOUNT * 3,
		/datum/material/gold = SHEET_MATERIAL_AMOUNT * 2,
	)
	construction_time = 30 SECONDS
	build_path = /obj/item/organ/cyberimp/hackerman_deck
	category = list(
		RND_CATEGORY_CYBERNETICS + RND_SUBCATEGORY_CYBERNETICS_IMPLANTS_COMBAT
	)
	departmental_flags = DEPARTMENT_BITFLAG_SECURITY

/datum/techweb_node/cyber/cyber_implants/New()
	. = ..()
	unlocked_designs[/datum/design/cyberimp_sandy] = TRUE

/datum/techweb_node/cyber/illegal_cyberware
	display_name = "Illegal Cybernetics Implants"
	description = "Experimental close-range wireless machine interfaces."
	prerequisite_nodes = list(/datum/techweb_node/cyber/combat_implants)
	unlocked_designs = list(/datum/design/cyberimp_hackerman)
	research_costs = list(TECHWEB_POINT_TYPE_GENERIC = TECHWEB_TIER_2_POINTS)
	announce_channels = list(RADIO_CHANNEL_SCIENCE, RADIO_CHANNEL_MEDICAL)

/datum/techweb_node/interdyne/New()
	. = ..()
	unlocked_designs[/datum/design/stnp_burrower] = TRUE
	unlocked_designs[/datum/design/stnp_burrower/tunneler] = TRUE
	unlocked_designs[/datum/design/cyberimp_sandy] = TRUE
	unlocked_designs[/datum/design/cyberimp_hackerman] = TRUE

/datum/supply_pack/medical/qani_laaca
	name = "Qani-Laaca Sensory Computer"
	desc = "One CNS accelerator. Requires surgical installation. Overcharge can cause an overdose."
	cost = CARGO_CRATE_VALUE * 16
	contains = list(/obj/item/organ/cyberimp/sensory_enhancer)
	crate_name = "sensory computer crate"

/datum/supply_pack/security/binyat
	name = "Binyat Wireless Interface"
	desc = "One restricted wireless CNS implant. Requires surgical installation."
	cost = CARGO_CRATE_VALUE * 24
	order_flags = ORDER_CONTRABAND
	access_view = ACCESS_ARMORY
	contains = list(/obj/item/organ/cyberimp/hackerman_deck)
	crate_name = "wireless interface crate"

/datum/supply_pack/interdyne_frontier/medical/interdyne/qani_laaca
	name = "Interdyne Qani-Laaca Sensory Computer"
	desc = "One experimental CNS accelerator for surgical installation."
	cost = CARGO_CRATE_VALUE * 10
	contains = list(/obj/item/organ/cyberimp/sensory_enhancer)

/datum/supply_pack/interdyne_frontier/medical/interdyne/binyat
	name = "Interdyne Binyat Wireless Interface"
	desc = "One wireless CNS implant for surgical installation."
	cost = CARGO_CRATE_VALUE * 12
	contains = list(/obj/item/organ/cyberimp/hackerman_deck)
