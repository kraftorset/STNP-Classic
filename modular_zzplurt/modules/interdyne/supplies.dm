/obj/item/defibrillator/compact/combat/loaded/interdyne
	name = "\improper Interdyne rapid combative defibrillator"
	desc = "A belt-equipped combative defibrillator. Can revive through thick clothing, has an experimental self-recharging battery, however due to legal concerns these defibrillators have been installed with a safeline. \
		safeline, heartbeat detector preventing malpractice with the defibrillators"
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/medical/defib.dmi'
	icon_state = "defibip"
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/icons/mob/clothing/belt.dmi'
	worn_icon_state = "defibip"
	paddle_state = "defibip-paddles"
	powered_state = "defibip-powered"
	charge_state = "defibip-charge"
	nocell_state = "defibip-nocell"
	emagged_state = "defibip-emagged"
	paddle_type = /obj/item/shockpaddles/interdyne
	safety = TRUE

/obj/item/shockpaddles/interdyne
	name = "interdyne defibrillator paddles"
	desc = "A pair of paddles used to revive deceased operatives. They possess the ability to penetrate armor."
	combat = TRUE
	icon = 'modular_zzplurt/modules/interdyne/icons/icons/obj/medical/defib.dmi'
	icon_state = "ippaddles0"
	lefthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/equipment/medical_lefthand.dmi'
	righthand_file = 'modular_zzplurt/modules/interdyne/icons/icons/mob/inhands/equipment/medical_righthand.dmi'
	inhand_icon_state = "dynepaddles0"
	base_icon_state = "dynepaddles0"

/obj/item/storage/medkit/tactical/premium/interdyne/medium
	name = "\improper Interdyne Trauma Kit"
	desc = "A large emergency medical kit loaded with supplies to fit many emergencies and provide aid."
	icon_state = "interdyne_tactical"

/obj/item/storage/medkit/tactical/premium/interdyne/medium/PopulateContents()
	if(empty)
		return

	var/list/items_inside = list(
		/obj/item/stack/medical/suture/medicated = 4,
		/obj/item/stack/medical/mesh/advanced = 4,
		/obj/item/reagent_containers/hypospray/medipen/salacid = 2,
		/obj/item/reagent_containers/hypospray/medipen/oxandrolone = 2,
		/obj/item/healthanalyzer/advanced = 1,
		/obj/item/stack/medical/wrap/gauze = 1,
	)
	generate_items_inside(items_inside, src)

/obj/item/storage/medkit/tactical/premium/interdyne/medium/empty
	name = "\improper Interdyne Medkit"

/obj/item/storage/medkit/tactical/premium/interdyne/medium/empty/PopulateContents()
	var/list/items_inside = list()
	generate_items_inside(items_inside, src)

/obj/item/storage/medkit/tactical/premium/interdyne/medium/tox_oxy
	name = "\improper Interdyne Critical Tox-Oxy Kit"
	desc = "a kit specially made by the interdyne corporation to utilize the most essential tools. Meant for treating critical toxins"
	icon_state = "interdyne_toxin"

/obj/item/storage/medkit/tactical/premium/interdyne/medium/tox_oxy/PopulateContents()
	var/list/items_inside = list(
		/obj/item/storage/pill_bottle/multiver = 1,
		/obj/item/reagent_containers/syringe/convermol = 2,
		/obj/item/reagent_containers/hypospray/medipen/penacid = 2,
		/obj/item/reagent_containers/hypospray/medipen/salbutamol = 2,
		/obj/item/healthanalyzer/advanced = 1,
		/obj/item/stack/medical/wrap/gauze = 1,
	)
	generate_items_inside(items_inside, src)

/obj/item/storage/medkit/tactical/premium/interdyne/medium/surgical
	name = "\improper Interdyne Field Surgical Kit"
	desc = "a kit specially made by the interdyne corporation to utilize the most essential tools. Meant for fielld surgeries."
	icon_state = "interdyne_surgical"

/obj/item/storage/medkit/tactical/premium/interdyne/medium/surgical/PopulateContents()
	var/list/items_inside = list(
		/obj/item/scalpel/advanced = 1,
		/obj/item/retractor/advanced = 1,
		/obj/item/cautery/advanced = 1,
		/obj/item/bonesetter = 1,
		/obj/item/surgical_drapes = 1,
		/obj/item/reagent_containers/hypospray/medipen/morphine = 2,
		/obj/item/stack/medical/wrap/sticky_tape/surgical = 3,
		/obj/item/stack/medical/bone_gel = 3,
		/obj/item/storage/pill_bottle/painkiller = 2,
		/obj/item/reagent_containers/medigel/sterilizine = 2,
		/obj/item/stack/medical/wrap/gauze/sterilized = 3,
	)
	generate_items_inside(items_inside, src)

/obj/item/storage/backpack/duffelbag/syndie/interdyne/maidkit_sing
	name = "\improper tactical maid kit"
	desc = "Only carries one tactical maid set."

/obj/item/storage/backpack/duffelbag/syndie/interdyne/maidkit_sing/PopulateContents()
	new /obj/item/clothing/head/costume/maid_headband/syndicate(src)
	new /obj/item/clothing/under/syndicate/skyrat/maid(src)
	new /obj/item/clothing/gloves/combat/maid(src)
	new /obj/item/clothing/accessory/maidcorset/syndicate(src)

/obj/item/storage/box/evilmeds/interdyne
	name = "\improper box of Interdyne Medicines"
	desc = "Contains a large number of beakers filled with premium medical supplies. Straight from Interdyne Pharmaceutics!"
	icon_state = "syndiebox"
	illustration = "beaker"

/obj/item/storage/box/evilmeds/interdyne/PopulateContents()
	var/list/items_inside = list(
		/obj/item/reagent_containers/cup/beaker/dyne_brutemix = 1,
		/obj/item/reagent_containers/cup/beaker/dyne_burnmix = 1,
		/obj/item/reagent_containers/cup/beaker/dyne_oxytox = 1,
		/obj/item/reagent_containers/cup/beaker/rezadone/less = 1,
		/obj/item/paper/fluff/interdyne/medicines = 1,
	)
	generate_items_inside(items_inside, src)

/obj/item/reagent_containers/cup/beaker/rezadone
	name = "Rezadone Beaker"
	list_reagents = list(/datum/reagent/medicine/rezadone = 60)

/obj/item/reagent_containers/cup/beaker/rezadone/less
	list_reagents = list(/datum/reagent/medicine/rezadone = 30)

/obj/item/paper/fluff/interdyne/medicines
	name = "Note From Corporate"
	default_raw_text = "Please rememember to heat up your siever oxy/tox mix for maximum effectiveness elsewise we may have a lawsuit.\n\n \
		Interdyne leadership is not to be held responsible for the malpractice of the individual doctor."

/obj/item/storage/toolbox/guncase/dyne
	desc = "A thick gun case with foam inserts laid out to fit a weapon, magazines, and gear securely."
	icon = 'modular_zzplurt/modules/interdyne/icons/modular_weapons/icons/obj/gunsets.dmi'
	icon_state = "guncase"
	worn_icon = 'modular_zzplurt/modules/interdyne/icons/modular_weapons/icons/mob/worn/cases.dmi'
	worn_icon_state = "darkcase"
	lefthand_file = 'modular_zzplurt/modules/interdyne/icons/modular_weapons/icons/mob/inhands/cases_lefthand.dmi'
	righthand_file = 'modular_zzplurt/modules/interdyne/icons/modular_weapons/icons/mob/inhands/cases_righthand.dmi'
	inhand_icon_state = "darkcase"
	slot_flags = ITEM_SLOT_BACK

/obj/item/storage/toolbox/guncase/dyne/interdyne
	icon_state = "dynecase"
	worn_icon_state = "dynecase"
	inhand_icon_state = "dynecase"

/obj/item/storage/toolbox/guncase/dyne/interdyne/examine(mob/user)
	. = ..()
	. += "<i>It is stamped with the <b>[span_green("Interdyne Pharmaceuticals")]</b> logo.</i>"

/obj/item/storage/toolbox/guncase/dyne/interdyne/pistol
	name = "small gun case"
	icon_state = "dynecase_s"
	w_class = WEIGHT_CLASS_NORMAL
	storage_type = /datum/storage/toolbox/guncase

/// Interdyne Special Case

/obj/item/storage/toolbox/guncase/dyne/interdynespec
	icon_state = "dynespeccase"
	worn_icon_state = "dynespeccase"
	inhand_icon_state = "dynespeccase"

/obj/item/storage/toolbox/guncase/dyne/interdynespec/examine(mob/user)
	. = ..()
	. += "<i>It is stamped with the <b>[span_green("Interdyne Pharmaceuticals")]</b> logo.</i>"

/obj/item/storage/toolbox/guncase/dyne/interdynespec/pistol
	name = "small gun case"
	icon_state = "dynespeccase_s"
	w_class = WEIGHT_CLASS_NORMAL
	storage_type = /datum/storage/toolbox/guncase

/obj/item/brain_processor/positronic/syndie/interdyne
	name = "positronic brain"
	desc = "A cube of shining metal, four inches to a side and covered in shallow grooves. It has a small stamp of the Interdyne Pharmaceuticals logo."

	posibrain_job_path = /datum/job/interdyne_planetary_base

/obj/item/brain_processor/positronic/syndie/interdyne/Initialize(mapload, autoping = TRUE)
	. = ..()

	laws = new /datum/ai_laws/syndicate_override_interdyne()
	radio.keyslot = new /obj/item/encryptionkey/headset_syndicate/interdyne(radio)
	radio.recalculateChannels()
	radio.set_on(FALSE)

/obj/item/reagent_containers/cup/vial/large/interdyne
	name = "Interdyne medium mountable hypovial"
	volume = 90

/obj/item/hypospray/mkii/deluxe/interdyne
	name = "hypospray Mk.II-Y"
	allowed_containers = list(/obj/item/reagent_containers/cup/vial/large/interdyne)

/obj/item/storage/hypospraykit/interdyne
	name = "Interdyne hypospray kit"

/obj/item/storage/hypospraykit/interdyne/PopulateContents()
	if(empty)
		return
	new /obj/item/hypospray/mkii/deluxe/interdyne(src)
	for(var/i in 1 to 7)
		new /obj/item/reagent_containers/cup/vial/large/interdyne(src)
