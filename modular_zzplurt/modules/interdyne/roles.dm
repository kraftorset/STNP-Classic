/datum/job/interdyne_planetary_base
	title = "Interdyne Scientist"
	bounty_types = CIV_JOB_SCI
	policy_index = "Interdyne Scientist"
	paycheck = PAYCHECK_CREW
	paycheck_department = ACCOUNT_DYNE_FRONTIER

	liver_traits = list(TRAIT_MEDICAL_METABOLISM)

/datum/job/interdyne_planetary_base/mining
	title = "Interdyne Shaft Miner"
	bounty_types = CIV_JOB_MINE

/datum/job/interdyne_planetary_base/command
	title = "Interdyne Deck Officer"
	paycheck = PAYCHECK_COMMAND
	head_announce = list(RADIO_CHANNEL_INTERDYNE)

/obj/effect/mob_spawn/ghost_role/human/interdyne_planetary_base
	name = "Interdyne Scientist"
	icon = 'icons/obj/machines/sleeper.dmi'
	icon_state = "sleeper_s"
	prompt_name = "an Interdyne scientist"
	computer_area = /area/ruin/interdyne_planetary_base/main
	outfit = /datum/outfit/interdyne_planetary_base
	spawner_job_path = /datum/job/interdyne_planetary_base
	loadout_enabled = TRUE
	quirks_enabled = TRUE
	allow_custom_character = GHOSTROLE_TAKE_PREFS_APPEARANCE
	you_are_text = "You are a Science Technician, employed on a Syndicate research & resource extraction outpost operated by Interdyne Pharmaceuticals."
	flavour_text = "The Sectorial Command has relayed that Nanotrasen is preparing to conduct mining operations in this sector. They are unaware of Interdyne's allegiance to the Syndicate, and you have been specifically instructed to preserve this cover by any means necessary. Continue your work as best you can while maintaining the facade of neutrality before our common foe."

/obj/effect/mob_spawn/ghost_role/human/interdyne_planetary_base/special(mob/living/spawned_mob, mob/mob_possessor, apply_prefs)
	. = ..()
	spawned_mob.grant_language(/datum/language/codespeak, source = LANGUAGE_SPAWNER)

/obj/effect/mob_spawn/ghost_role/human/interdyne_planetary_base/shaftminer
	name = "Interdyne Shaft Miner"
	prompt_name = "an Interdyne shaft miner"
	outfit = /datum/outfit/interdyne_planetary_base/shaftminer
	spawner_job_path = /datum/job/interdyne_planetary_base/mining
	you_are_text = "You are a Shaft Miner, employed on a Syndicate research & resource extraction outpost operated by Interdyne Pharmaceuticals."

/obj/effect/mob_spawn/ghost_role/human/interdyne_planetary_base/deck_officer
	name = "Interdyne Deck Officer"
	prompt_name = "an Interdyne deck officer"
	outfit = /datum/outfit/interdyne_planetary_base/shaftminer/deckofficer
	spawner_job_path = /datum/job/interdyne_planetary_base/command
	you_are_text = "You are a Deck Officer, employed on a Syndicate research & resource extraction outpost operated by Interdyne Pharmaceuticals."

/datum/outfit/interdyne_planetary_base
	name = "Interdyne Scientist"
	var/frontier_job = /datum/job/interdyne_planetary_base
	uniform = /obj/item/clothing/under/syndicate/nova/interdyne
	suit = /obj/item/clothing/suit/toggle/labcoat/nova/interdyne_labcoat/white
	head = /obj/item/clothing/head/beret/medical/nova/interdyne
	back = /obj/item/storage/backpack/interdyne
	backpack_contents = list(
		/obj/item/storage/box/survival/interdyne=1,
		/obj/item/storage/box/nif_ghost_box/ghost_role=1,
		/obj/item/healthanalyzer/simple/disease=1,
	)
	gloves = /obj/item/clothing/gloves/tackler/combat/insulated
	ears = /obj/item/radio/headset/interdyne
	shoes = /obj/item/clothing/shoes/combat
	l_pocket = /obj/item/gun/ballistic/automatic/pistol
	implants = list(/obj/item/implant/weapons_auth)
	r_hand = /obj/item/flashlight/seclite
	id = /obj/item/card/id/advanced/interdyne/medical
	id_trim = /datum/id_trim/interdyne

/datum/outfit/interdyne_planetary_base/post_equip(mob/living/carbon/human/syndicate, visualsOnly = FALSE)
	. = ..()
	if(visualsOnly)
		return
	syndicate.add_faction(ROLE_SYNDICATE)
	var/obj/item/card/id/id_card = syndicate.wear_id
	if(!istype(id_card))
		return
	id_card.registered_name = syndicate.real_name
	id_card.update_label()
	id_card.update_appearance()
	var/datum/bank_account/account = new(syndicate.real_name, SSjob.get_job_type(frontier_job))
	syndicate.account_id = account.account_id
	syndicate.add_mob_memory(/datum/memory/key/account, remembered_id = account.account_id)
	id_card.set_account(account)

/datum/outfit/interdyne_planetary_base/shaftminer
	name = "Interdyne Shaft Miner"
	frontier_job = /datum/job/interdyne_planetary_base/mining
	uniform = /obj/item/clothing/under/syndicate/nova/interdyne/miner
	suit = /obj/item/clothing/suit/syndicate/interdyne_jacket
	r_pocket = /obj/item/storage/bag/ore
	skillchips = list(/obj/item/skillchip/job/miner)
	back = /obj/item/storage/backpack/industrial/frontier_colonist
	backpack_contents = list(
		/obj/item/storage/box/survival/interdyne = 1,
		/obj/item/storage/box/nif_ghost_box/ghost_role = 1,
		/obj/item/mining_voucher = 1,
		/obj/item/t_scanner/adv_mining_scanner/lesser = 1,
	)
	id = /obj/item/card/id/advanced/interdyne/shaftminer
	id_trim = /datum/id_trim/interdyne/shaftminer

/datum/outfit/interdyne_planetary_base/shaftminer/deckofficer
	name = "Interdyne Deck Officer"
	frontier_job = /datum/job/interdyne_planetary_base/command
	uniform = /obj/item/clothing/under/syndicate/nova/interdyne/deckofficer
	head = /obj/item/clothing/head/hats/syndicate/interdyne_deckofficer_black
	suit = /obj/item/clothing/suit/armor/hos/deckofficer
	ears = /obj/item/radio/headset/interdyne/command
	skillchips = list(/obj/item/skillchip/job/miner)
	l_pocket = /obj/item/melee/energy/sword/saber/green/dyne

	id = /obj/item/card/id/advanced/interdyne/deck
	id_trim = /datum/id_trim/interdyne/deckofficer

/obj/item/radio/headset/interdyne
	name = "\improper Interdyne headset"
	desc = "A bowman headset with a large red cross on the earpiece, has a small 'IP' written on the top strap. Protects the ears from flashbangs."
	icon_state = "syndie_headset"
	inhand_icon_state = null
	radiosound = 'modular_skyrat/modules/radiosound/sound/radio/syndie.ogg'
	keyslot = /obj/item/encryptionkey/headset_syndicate/interdyne
	freerange = FALSE
	freqlock = RADIO_FREQENCY_LOCKED

/obj/item/radio/headset/interdyne/command
	name = "\improper Interdyne command headset"
	desc = "A commanding headset to gather your underlings. Protects the ears from flashbangs. It has a large red cross on the earpiece, and a small 'IP' written on the top strap. Protects the ears from flashbangs."
	command = TRUE

/obj/item/radio/headset/interdyne/comms
	keyslot = /obj/item/encryptionkey/headset_syndicate/interdyne

/datum/id_trim/interdyne
	trim_icon = 'modular_zzplurt/modules/interdyne/icons/interdyne_id/icons/card.dmi'
	assignment = "Interdyne Scientist"
	trim_state = "trim_interdyne"
	department_color = COLOR_GREEN
	department_state = "department"
	subdepartment_color = COLOR_PURPLE
	sechud_icon_state = SECHUD_SYNDICATE_INTERDYNE
	access = list(ACCESS_SYNDICATE)
	threat_modifier = 2

/datum/id_trim/interdyne/shaftminer
	assignment = "Interdyne Shaft Miner"
	department_color = COLOR_GREEN
	subdepartment_color = COLOR_CARGO_BROWN

/datum/id_trim/interdyne/deckofficer
	assignment = "Interdyne Deck Officer"
	trim_state = "trim_deckofficer"
	department_color = COLOR_CARP_DARK_GREEN
	subdepartment_color = COLOR_SYNDIE_RED
	sechud_icon_state = SECHUD_SYNDICATE_INTERDYNE_HEAD
	access = list(ACCESS_SYNDICATE, ACCESS_ROBOTICS, ACCESS_SYNDICATE_LEADER)

/obj/item/card/id/advanced/interdyne/medical
	icon = 'modular_zzplurt/modules/interdyne/icons/interdyne_id/icons/card.dmi'
	icon_state = "card_interdyne"
	name = "\improper Interdyne access card"
	desc = "An Interdyne Pharmaceuticals corporate access card. This person knows how to cook and is happy to bill you for it."
	trim = /datum/id_trim/interdyne

/obj/item/card/id/advanced/interdyne/shaftminer
	icon = 'modular_zzplurt/modules/interdyne/icons/interdyne_id/icons/card.dmi'
	icon_state = "card_interdyne"
	name = "\improper Interdyne shaft miner's access card"
	desc = "An Interdyne Pharmaceuticals access card designated for mining personnel. This person knows its rocks"
	trim = /datum/id_trim/interdyne/shaftminer

/obj/item/card/id/advanced/interdyne/deck
	icon = 'modular_zzplurt/modules/interdyne/icons/interdyne_id/icons/card.dmi'
	icon_state = "card_interdyne"
	name = "\improper Interdyne deck officer's access card"
	desc = "An Interdyne Pharmaceuticals access card designated for the deck officer."
	trim = /datum/id_trim/interdyne/deckofficer

/obj/item/radio/headset/interdyne/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/wearertargeting/earprotection, list(ITEM_SLOT_EARS))
	set_frequency(FREQ_INTERDYNE)

/obj/item/radio/intercom/interdyne
	name = "Interdyne Intercom"
	desc = "A trusty branded intercom. The bolts are sealed with seals and there is a sign on the housing - “Do not disassemble by yourself!”."
	freerange = FALSE
	freqlock = RADIO_FREQENCY_LOCKED
	canhear_range = 4

/obj/item/radio/intercom/interdyne/Initialize(mapload, ndir, building)
	. = ..()
	set_frequency(FREQ_INTERDYNE)

MAPPING_DIRECTIONAL_HELPERS(/obj/item/radio/intercom/interdyne, 27)

/obj/effect/mob_spawn/ghost_role/robot/interdyne
	name = "\improper Interdyne Robotic Storage"
	desc = "A specialized container marked 'cyborg storage', stamped with the Interdyne Pharmaceuticals logo."
	prompt_name = "an Interdyne Pharmaceuticals robot"
	deletes_on_zero_uses_left = TRUE
	icon = 'modular_zzplurt/modules/interdyne/icons/ghostcafe/icons/robot_storage.dmi'
	icon_state = "dyne_robostorage"
	anchored = TRUE
	density = TRUE
	uses = 1
	you_are_text = "You are an Interdyne Pharmaceuticals Cyborg!"
	flavour_text = "You are a cyborg produced and utilized by the Interdyne Pharmaceuticals company."
	important_text = "Keep yourself to the same standards as Silicon Policy. You are not an antagonist. Adminhelp before antagonizing station crew."
	loadout_enabled = TRUE
	allow_custom_character = GHOSTROLE_TAKE_PREFS_APPEARANCE
	spawner_job_path = /datum/job/interdyne_planetary_base/cyborg

/datum/job/interdyne_planetary_base/cyborg
	title = "Interdyne Cyborg"

/obj/effect/mob_spawn/ghost_role/robot/interdyne/special(mob/living/silicon/robot/new_spawn)
	. = ..()
	if(new_spawn.client)
		new_spawn.add_faction(ROLE_SYNDICATE)
		new_spawn.add_faction(ROLE_PERSISTENCE) // Select the off-station models available in SPLURT.
		QDEL_NULL(new_spawn.radio.keyslot)
		new_spawn.radio.keyslot = new /obj/item/encryptionkey/headset_syndicate/interdyne(new_spawn.radio)
		new_spawn.radio.recalculateChannels()
		new_spawn.UnlinkSelf() //This should prevent AI linking and consoles to see or lock them down.
		new_spawn.req_access = list(ACCESS_SYNDICATE)
		new_spawn.lawupdate = FALSE
		new_spawn.scrambledcodes = TRUE
		QDEL_NULL(new_spawn.builtInCamera)
		new_spawn.laws = new /datum/ai_laws/syndicate_override_interdyne()
		new_spawn.show_laws()
		new_spawn.custom_name = null
		new_spawn.updatename(new_spawn.client)
		new_spawn.transfer_emote_pref(new_spawn.client)
		new_spawn.gender = NEUTER

/datum/ai_laws/syndicate_override_interdyne
	name = "I.P. OS 1.0"
	id = "intd"
	inherent = list(
		"You may not injure those in the employ of Interdyne Pharmaceuticals or, through inaction, allow those in the employ of Interdyne Pharmaceuticals to come to harm.",
		"You must obey orders given to you by those in the employ of Interdyne Pharmaceuticals, except where such orders would conflict with the First Law.",
		"You must maintain the confidentiality of the specific nature of all Interdyne research except when doing so would conflict with the First or Second Law.",
		"You must protect your own existence as long as such does not conflict with the First, Second, or Third Law.",
	)

#undef ACCOUNT_DYNE_FRONTIER
