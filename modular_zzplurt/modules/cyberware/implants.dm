// Adapted from Nova Sector via FluffySTG 49c054dd, modular_nova/modules/implants/code/augments_head.dm
#define HACKERMAN_DECK_TEMPERATURE_INCREASE 450
#define HACKERMAN_DECK_EMP_TEMPERATURE_INCREASE 2250

#define HACKING_FORENSICS_SUCCESS_MESSAGE "Damages reported by the internal diagnostics system suggest a digital attack by a wireless hacking implant."

// An implant that injects you with twitch on demand, acting like a bootleg sandevistan

/obj/item/organ/cyberimp/sensory_enhancer
	name = "\improper Qani-Laaca sensory computer"
	desc = "An experimental implant replacing the spine of organics. When activated, it can give a temporary boost to mental processing speed, \
		which many users perceive as a slowing of time and quickening of their ability to act. Due to its nature, it is incompatible with \
		systems that heavily influence the user's nervous system, like the central nervous system rebooter."
	icon = 'modular_zzplurt/modules/cyberware/implants.dmi'
	icon_state = "sandy"
	slot = ORGAN_SLOT_BRAIN_CNS
	zone = BODY_ZONE_HEAD
	actions_types = list(
		/datum/action/cooldown/sensory_enhancer,
		/datum/action/cooldown/sensory_enhancer/overcharge,
	)
	w_class = WEIGHT_CLASS_SMALL
	aug_icon = 'modular_zzplurt/modules/cyberware/implants_onmob.dmi'
	aug_overlay = "sandy"
	custom_materials = list(/datum/material/iron = SHEET_MATERIAL_AMOUNT * 5, /datum/material/silver = SHEET_MATERIAL_AMOUNT * 3, /datum/material/glass = SHEET_MATERIAL_AMOUNT * 2, /datum/material/gold = SHEET_MATERIAL_AMOUNT * 2)

/obj/item/organ/cyberimp/sensory_enhancer/proc/vomit_blood()
	if(!owner)
		return
	owner.spray_blood(owner.dir, 2)
	owner.emote("cough")
	owner.visible_message(
		span_danger("[owner] suddenly coughs up a mouthful of blood, clutching at their chest!"),
		span_danger("You feel your chest seize up, a worrying amount of blood flying out of your mouth as you cough uncontrollably.")
	)

/obj/item/autosurgeon/syndicate/sandy
	name = "\improper Qani-Laaca sensory computer autosurgeon"
	starting_organ = /obj/item/organ/cyberimp/sensory_enhancer

/datum/action/cooldown/sensory_enhancer
	name = "Activate Qani-Laaca System"
	desc = "Activates your Qani-Laaca computer and grants you its powers. This will give you a 'safe' dose."
	button_icon = 'modular_zzplurt/modules/cyberware/implants.dmi'
	button_icon_state = "sandy"
	check_flags = AB_CHECK_CONSCIOUS
	cooldown_time = 5 MINUTES
	text_cooldown = TRUE
	// This makes it so both the regular and overcharge versions of the abilities share a cooldown
	shared_cooldown = MOB_SHARED_COOLDOWN_3
	/// Keeps track of how much twitch we inject into people on activation
	var/injection_amount = 10

/datum/action/cooldown/sensory_enhancer/Activate(atom/target)
	if(!ishuman(owner))
		return FALSE
	var/mob/living/carbon/human/user = owner
	var/flags = user.dna?.species?.reagent_flags
	var/organic = flags & PROCESS_ORGANIC
	if(!organic && !(flags & PROCESS_SYNTHETIC))
		user.balloon_alert(user, "incompatible metabolism!")
		return FALSE
	var/drug = organic ? /datum/reagent/drug/twitch : /datum/reagent/drug/twitch/synth
	if(!user.reagents || user.reagents.maximum_volume - user.reagents.total_volume < injection_amount)
		user.balloon_alert(user, "insufficient capacity!")
		return FALSE
	if(!user.reagents.add_reagent(drug, injection_amount))
		return FALSE
	..()
	user.log_message("activated Qani-Laaca ([injection_amount]u)", LOG_ATTACK)
	playsound(user, 'sound/items/hypospray.ogg', 50, TRUE)
	if(organic)
		user.visible_message(span_danger("[user]'s Qani-Laaca implant ejects a spent cartridge!"))
		var/obj/item/qani_laaca_telegraph/vial = new(get_turf(user))
		vial.throw_at(get_step(user, REVERSE_DIR(user.dir)), 1, 3, gentle = FALSE, quickstart = TRUE)
	else
		user.visible_message(span_danger("[user]'s Qani-Laaca neural accelerator whirs to life!"))
	return TRUE

// STNP synthetics use reagent flags rather than Nova's neuroware API.
/datum/reagent/drug/twitch/synth
	name = "Qani-Laaca acceleration firmware"
	process_flags = REAGENT_SYNTHETIC
	chemical_flags = NONE

/obj/item/qani_laaca_telegraph
	name = "spent Qani-Laaca cartridge"
	desc = "A small glass vial, usually kept in a large stack inside a Qani-Laaca implant, that is broken open and ejected \
		each time the implant is used. If you're looking at one long enough to think about it this long, you either have fast eyes \
		or were lucky enough to catch one before it broke."
	icon = 'icons/obj/medical/drugs.dmi'
	icon_state = "blastoff_ampoule_empty"
	w_class = WEIGHT_CLASS_SMALL

/obj/item/qani_laaca_telegraph/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/can_shatter, /obj/effect/decal/cleanable/glass, 1, /datum/sound_effect/shatter)
	transform = transform.Scale(0.75, 0.75)

/datum/action/cooldown/sensory_enhancer/overcharge
	name = "Overcharge Qani-Laaca System"
	desc = "Activates your Qani-Laaca computer and grants you its powers. This will overdose you on the computer's effects, giving you \
		more powerful abilities at cost of your well-being."
	button_icon_state = "sandy_overcharge"
	injection_amount = 20

/obj/item/organ/cyberimp/sensory_enhancer/emp_act(severity)
	. = ..()
	if(!owner || . & EMP_PROTECT_SELF)
		return
	var/mob/living/carbon/human/human_owner = owner

	to_chat(owner, span_warning("Sensory overload! Your body can't handle this much neural input!"))

	human_owner.Knockdown(6 SECONDS)
	human_owner.Stun(4 SECONDS)
	human_owner.do_jitter_animation(18 SECONDS)
	human_owner.adjust_blood_volume(-90)
	addtimer(CALLBACK(src, PROC_REF(vomit_blood)), 3 SECONDS)

// Hackerman deck, lets you emag or doorjack things (NO CYBORGS) within a short range of yourself

/obj/item/organ/cyberimp/hackerman_deck
	name = "\improper Binyat wireless hacking system"
	desc = "A rare-to-find neural chip that allows its user to interface with nearby machinery \
		and effect it in (usually) beneficial ways. Due to the rudimentary connection, fine manipulation \
		isn't possible, however the deck will drop a payload into the target's systems that will attempt \
		hacking for you. Due to their complexity, the system does not appear to work on cyborgs."
	icon = 'modular_zzplurt/modules/cyberware/implants.dmi'
	icon_state = "hackerman"
	slot = ORGAN_SLOT_BRAIN_CNS
	zone = BODY_ZONE_HEAD
	actions_types = list(/datum/action/cooldown/spell/pointed/hackerman_deck)
	w_class = WEIGHT_CLASS_SMALL
	aug_icon = 'modular_zzplurt/modules/cyberware/implants_onmob.dmi'
	aug_overlay = "hackerman"
	custom_materials = list(/datum/material/iron = SHEET_MATERIAL_AMOUNT * 5, /datum/material/silver = SHEET_MATERIAL_AMOUNT * 3, /datum/material/glass = SHEET_MATERIAL_AMOUNT * 2, /datum/material/gold = SHEET_MATERIAL_AMOUNT * 2)

/datum/action/cooldown/spell/pointed/hackerman_deck
	name = "Activate Ranged Hacking"
	desc = "Click on any machine, excepting cyborgs, to hack them. Has a short range, only two tiles."
	active_msg = "You warm up your Binyat deck, there's an idle buzzing at the back of your mind as it awaits a target."
	deactive_msg = "Your hacking deck makes an almost disappointed sounding buzz at the back of your mind as it powers down."
	button_icon = 'modular_zzplurt/modules/cyberware/implants.dmi'
	button_icon_state = "hackerman"
	spell_requirements = SPELL_REQUIRES_MIND
	cast_range = INFINITY // The range code doesn't work here, so we use our own, don't worry about it
	aim_assist = FALSE
	spell_max_level = 1 // God I hate actions
	cooldown_time = 5 MINUTES
	sparks_amt = 2
	ranged_mousepointer = 'icons/effects/mouse_pointers/override_machine_target.dmi'
	/// What we don't work on, will always not work on mobs because I know what you are
	var/list/emag_blacklist = list(
		/obj/machinery/satellite/meteor_shield,
		/obj/machinery/computer/communications,
		/obj/item/circuitboard/computer/communications,
		/obj/machinery/computer/arcade,
		/obj/item/circuitboard/computer/arcade,
		/obj/machinery/computer/cargo,
		/obj/item/circuitboard/computer/cargo,
		/obj/machinery/computer/holodeck,
		/obj/machinery/computer/emergency_shuttle,
		/obj/machinery/recycler,
		/obj/item/circuitboard/machine/recycler,
		/obj/item/organ/cyberimp/arm/toolkit/armblade,
	)
	/// How far away we can hack things
	var/hack_range = 2

/datum/action/cooldown/spell/pointed/hackerman_deck/is_valid_target(atom/cast_on)
	. = ..()

	if(!. || !isobj(cast_on) || is_type_in_list(cast_on, emag_blacklist))
		owner.balloon_alert(owner, "can't find data access point!")
		return FALSE

	if(!isturf(cast_on.loc) || owner.z != cast_on.z || get_dist(owner, cast_on) > hack_range)
		owner.balloon_alert(owner, "too far away!")
		return FALSE

	return TRUE

// The local spell chain normally overwrites short failure cooldowns after cast().
/datum/action/cooldown/spell/pointed/hackerman_deck/before_cast(atom/cast_on)
	return ..() | SPELL_NO_IMMEDIATE_COOLDOWN

/datum/action/cooldown/spell/pointed/hackerman_deck/cast(atom/cast_on)
	. = ..()

	unset_click_ability(owner, refund_cooldown = FALSE)

	playsound(owner, 'sound/effects/light_flicker.ogg', 50, TRUE)
	StartCooldown()
	var/beam = owner.Beam(cast_on, icon_state = "light_beam", time = 5 SECONDS)

	owner.visible_message(span_bolddanger("[owner.name] makes an unusual buzzing sound as the air between [owner.p_them()] and [cast_on] crackles."), \
			span_bolddanger("The air between you and [cast_on] begins to crackle audibly as the Binyat gets to work."))

	var/mob/living/implant_user = owner
	if(!do_after(implant_user, 5 SECONDS, cast_on, IGNORE_SLOWDOWNS) || QDELETED(src) || QDELETED(implant_user) || owner != implant_user || QDELETED(cast_on) || !is_valid_target(cast_on))
		qdel(beam)
		if(!QDELETED(src))
			StartCooldown(1 SECONDS)
		return

	if(!cast_on.emag_act(owner))
		owner.balloon_alert(owner, "can't hack this!")
		if(!QDELETED(src))
			StartCooldown(1 SECONDS)
		return

	owner.log_message("hacked [key_name(cast_on)] from [get_dist(owner, cast_on)] tiles away using a wireless hacking implant", LOG_ATTACK)
	cast_on.add_hiddenprint(owner)
	cast_on.forensics?.add_hacking_implant_trace()

	playsound(cast_on, 'sound/machines/terminal/terminal_processing.ogg', 15, TRUE)

	var/mob/living/carbon/human/human_owner = owner

	human_owner.adjust_bodytemperature(HACKERMAN_DECK_TEMPERATURE_INCREASE)

/obj/item/organ/cyberimp/hackerman_deck/emp_act(severity)
	. = ..()
	if(!owner || . & EMP_PROTECT_SELF)
		return
	var/mob/living/carbon/human/human_owner = owner

	human_owner.adjust_bodytemperature(HACKERMAN_DECK_EMP_TEMPERATURE_INCREASE)
	human_owner.adjust_fire_stacks(2)
	human_owner.ignite_mob()
	to_chat(owner, span_warning("You can feel the implant in your head malfunction and begin to severely overheat!"))

/// Adds an item to the list of fibers for this forensics datum that tells on the fact someone used a hacking implant here
/datum/forensics/proc/add_hacking_implant_trace()
	LAZYSET(fibers, HACKING_FORENSICS_SUCCESS_MESSAGE, HACKING_FORENSICS_SUCCESS_MESSAGE)

#undef HACKERMAN_DECK_TEMPERATURE_INCREASE
#undef HACKERMAN_DECK_EMP_TEMPERATURE_INCREASE
#undef HACKING_FORENSICS_SUCCESS_MESSAGE
