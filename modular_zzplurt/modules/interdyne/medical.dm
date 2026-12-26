/datum/storage/medkit/tactical/premium/interdyne
	max_total_storage = 20 * WEIGHT_CLASS_NORMAL
	max_slots = 20

/obj/item/storage/medkit/tactical/premium/interdyne
	name = "\improper Interdyne Premium Doctor's Kit"
	desc = "a kit specially made by the interdyne corporation to utilize the most essential tools."
	icon_state = "interdyne_premium_surgical"
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/storage/medkit.dmi'
	inhand_icon_state = "medkit-tactical-premium"
	lefthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/equipment/medical_lefthand.dmi'
	righthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/equipment/medical_righthand.dmi'
	storage_type = /datum/storage/medkit/tactical/premium/interdyne
	obj_flags = UNIQUE_RENAME

/obj/item/storage/medkit/tactical/premium/interdyne/PopulateContents()
	if(empty)
		return
	var/list/items_inside = list(
		/obj/item/stack/medical/suture/medicated = 2,
		/obj/item/stack/medical/mesh/advanced = 2,
		/obj/item/healthanalyzer/advanced = 1,
		/obj/item/stack/medical/wrap/gauze = 1,
		/obj/item/scalpel/advanced = 1,
		/obj/item/retractor/advanced = 1,
		/obj/item/cautery/advanced = 1,
		/obj/item/bonesetter = 1,
		/obj/item/stack/medical/wrap/sticky_tape/surgical = 1,
		/obj/item/reagent_containers/medigel/sterilizine = 1,
		/obj/item/stack/medical/bone_gel = 1,
	)
	generate_items_inside(items_inside, src)

/obj/item/storage/medkit/tactical/premium/interdyne/empty
	name = "\improper Interdyne Premium Medkit"

/obj/item/storage/medkit/tactical/premium/interdyne/empty/PopulateContents()
	var/list/items_inside = list()
	generate_items_inside(items_inside, src)

/obj/item/storage/medkit/tactical/premium/interdyne/trauma
	name = "\improper Interdyne Premium Trauma Kit"
	desc = "a kit specially made by the interdyne corporation to utilize the most essential tools."
	icon_state = "interdyne_premium"
	inhand_icon_state = "medkit-tactical"
	lefthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/equipment/medical_lefthand.dmi'
	righthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/equipment/medical_righthand.dmi'
	storage_type = /datum/storage/duffel/deforest_paramedic
	obj_flags = UNIQUE_RENAME

/obj/item/storage/medkit/tactical/premium/interdyne/trauma/PopulateContents()
	var/list/items_inside = list(
		/obj/item/stack/medical/suture/medicated = 2,
		/obj/item/stack/medical/mesh/advanced = 2,
		/obj/item/healthanalyzer/advanced = 1,
		/obj/item/stack/medical/wrap/gauze = 2,
		/obj/item/storage/box/bandages/interdyne = 1,
		/obj/item/storage/box/bandages/interdyne/burn = 1,
		/obj/item/reagent_containers/hypospray/medipen/morphine = 2,
		/obj/item/reagent_containers/hypospray/medipen = 2,
		/obj/item/storage/hypospraykit/interdyne = 1,
		/obj/item/reagent_containers/cup/beaker/dyne_brutemix = 2,
		/obj/item/reagent_containers/cup/beaker/dyne_burnmix= 2,
		/obj/item/reagent_containers/spray/hercuri = 1,
	)
	generate_items_inside(items_inside, src)

/obj/item/storage/pouch/medical/firstaid/interdyne
	name = "\improper Interdyne Emergency Trauma Kit"
	desc = "An Interdyne Pharmaceuticals Trauma kit, for immediate first aid in situations where more complex aid may not be available."
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/storage/medkit.dmi'
	icon_state = "interdyne_lite"
	inhand_icon_state = "medkit-tactical-lite"
	lefthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/equipment/medical_lefthand.dmi'
	righthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/equipment/medical_righthand.dmi'
	obj_flags = UNIQUE_RENAME

/obj/item/storage/pouch/medical/firstaid/interdyne/PopulateContents()
	var/list/items_inside = list(
		/obj/item/stack/medical/suture/medicated = 1,
		/obj/item/stack/medical/mesh/advanced = 1,
		/obj/item/storage/pill_bottle/potassiodide = 1,
		/obj/item/reagent_containers/hypospray/medipen = 1,
		/obj/item/reagent_containers/hypospray/medipen/salbutamol = 1,
	)
	generate_items_inside(items_inside, src)

/obj/item/storage/pouch/medical/firstaid/interdyne/empty
	name = "\improper Interdyne Trauma Kit"

/obj/item/storage/pouch/medical/firstaid/interdyne/empty/PopulateContents()
	var/list/items_inside = list()
	generate_items_inside(items_inside, src)

/obj/item/storage/pouch/medical/firstaid/interdyne/brute
	name = "\improper Interdyne Emergency Brute Kit"
	desc = "An Interdyne Pharmaceuticals Trauma kit, for immediate first aid in situations where more complex aid may not be available."
	icon_state = "interdyne_lite_brute"

/obj/item/storage/pouch/medical/firstaid/interdyne/brute/PopulateContents()
	var/list/items_inside = list(
		/obj/item/stack/medical/suture/medicated = 2,
		/obj/item/reagent_containers/cup/bottle/epinephrine = 2,
		/obj/item/storage/box/bandages/interdyne = 1,
	)
	generate_items_inside(items_inside, src)

/obj/item/storage/pouch/medical/firstaid/interdyne/burn
	name = "\improper Interdyne Emergency Burn Kit"
	desc = "An Interdyne Pharmaceuticals Trauma kit, for immediate first aid in situations where more complex aid may not be available."
	icon_state = "interdyne_lite_burn"

/obj/item/storage/pouch/medical/firstaid/interdyne/burn/PopulateContents()
	var/list/items_inside = list(
		/obj/item/storage/box/bandages/interdyne/burn = 1,
		/obj/item/reagent_containers/hypospray/medipen/oxandrolone = 1,
		/obj/item/reagent_containers/hypospray/medipen = 2,
		/obj/item/reagent_containers/spray/hercuri = 1,
	)
	generate_items_inside(items_inside, src)

/obj/item/storage/pouch/medical/firstaid/interdyne/toxin
	name = "\improper Interdyne Emergency Toxins Kit"
	desc = "An Interdyne Pharmaceuticals Trauma kit, for immediate first aid in situations where more complex aid may not be available."
	icon_state = "interdyne_lite_toxin"

/obj/item/storage/pouch/medical/firstaid/interdyne/toxin/PopulateContents()
	var/list/items_inside = list(
		/obj/item/storage/pill_bottle/multiver = 1,
		/obj/item/storage/pill_bottle/potassiodide = 1,
		/obj/item/reagent_containers/hypospray/medipen/penacid = 1,
		/obj/item/reagent_containers/syringe/syriniver = 1,
		/obj/item/storage/box/bandages/interdyne/toxin = 1,
	)
	generate_items_inside(items_inside, src)

/obj/item/storage/pouch/medical/firstaid/interdyne/oxygen
	name = "\improper Interdyne Emergency Oxyloss Kit"
	desc = "An Interdyne Pharmaceuticals Trauma kit, for immediate first aid in situations where more complex aid may not be available."
	icon_state = "interdyne_lite_oxy"

/obj/item/storage/pouch/medical/firstaid/interdyne/oxygen/PopulateContents()
	var/list/items_inside = list(
		/obj/item/storage/box/bandages/interdyne/oxygen = 1,
		/obj/item/reagent_containers/hypospray/medipen/salbutamol = 2,
		/obj/item/reagent_containers/hypospray/medipen = 2,
	)
	generate_items_inside(items_inside, src)

/obj/item/reagent_containers/cup/beaker/dyne_brutemix
	name = "Sal-Acid/Lib Beaker (BRUTE)"
	list_reagents = list(/datum/reagent/medicine/sal_acid = 30, /datum/reagent/medicine/c2/libital = 30)

/obj/item/reagent_containers/cup/beaker/dyne_burnmix
	name = "Lent/Oxan Beaker (BURN)"
	list_reagents = list(/datum/reagent/medicine/c2/lenturi = 30, /datum/reagent/medicine/oxandrolone = 30)

/obj/item/reagent_containers/cup/beaker/dyne_oxytox
	name = "Con/Seiv Beaker (OXY/TOX)"
	list_reagents = list(/datum/reagent/medicine/c2/convermol = 30, /datum/reagent/medicine/c2/seiver = 30)

/obj/item/reagent_containers/applicator/patch/pen_acid
	name = "\improper Pentetic Acid Patch"
	icon_state = "bandaid_toxin"
	list_reagents = list(/datum/reagent/medicine/pen_acid = 10)
	list_reagents_purity = 1

/obj/item/reagent_containers/applicator/patch/oxandrolone
	name = "\improper Oxandrolone Patch"
	icon_state = "bandaid_burn_2"
	list_reagents = list(/datum/reagent/medicine/oxandrolone = 10)
	list_reagents_purity = 1

/obj/item/reagent_containers/applicator/patch/salbutamol
	name = "\improper Salbutamol Patch"
	icon_state = "bandaid_suffocation_2"
	list_reagents = list(/datum/reagent/medicine/salbutamol = 10)
	list_reagents_purity = 1

/obj/item/reagent_containers/applicator/patch/sal_acid
	name = "\improper Salicylic Acid Patch"
	icon_state = "bandaid_brute"
	list_reagents = list(/datum/reagent/medicine/sal_acid = 10)
	list_reagents_purity = 1

/obj/item/storage/box/bandages/interdyne
	name = "\improper interdyne brute bandage box"
	desc = "An Interdyne box filled with first aid medical patches, produced for brute purposes"
	icon_state = "dynebox"
	base_icon_state = "dynebox"
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/storage/medkit.dmi'

/obj/item/storage/box/bandages/interdyne/PopulateContents()
	for(var/i in 1 to 5)
		new /obj/item/reagent_containers/applicator/patch/sal_acid(src)

/obj/item/storage/box/bandages/interdyne/burn
	name = "\improper interdyne burn bandage box"
	desc = "An Interdyne box filled with first aid medical patches, produced for burn purposes"

/obj/item/storage/box/bandages/interdyne/burn/PopulateContents()
	for(var/i in 1 to 5)
		new /obj/item/reagent_containers/applicator/patch/oxandrolone(src)

/obj/item/storage/box/bandages/interdyne/synthflesh
	name = "\improper interdyne burn synthflesh box"
	desc = "An Interdyne box filled with first aid medical patches, produced for burn and brute purposes"

/obj/item/storage/box/bandages/interdyne/synthflesh/PopulateContents()
	for(var/i in 1 to 5)
		new /obj/item/reagent_containers/applicator/patch/synthflesh(src)

/obj/item/storage/box/bandages/interdyne/toxin
	name = "\improper interdyne toxins bandage box"
	desc = "An Interdyne box filled with first aid medical patches, produced for toxins purposes"

/obj/item/storage/box/bandages/interdyne/toxin/PopulateContents()
	for(var/i in 1 to 5)
		new /obj/item/reagent_containers/applicator/patch/pen_acid(src)

/obj/item/storage/box/bandages/interdyne/oxygen
	name = "\improper interdyne oxygen bandage box"
	desc = "An Interdyne box filled with first aid medical patches, produced for oxy-loss purposes"

/obj/item/storage/box/bandages/interdyne/oxygen/PopulateContents()
	for(var/i in 1 to 5)
		new /obj/item/reagent_containers/applicator/patch/salbutamol(src)
