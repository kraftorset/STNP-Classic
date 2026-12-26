#define VENOMOUS_BITE_DAMAGE 5
#define VENOMOUS_BITE_WOUND_CHANCE 20
#define VENOMOUS_BITE_WOUND_BONUS 40

/datum/action/cooldown/mob_cooldown/venomous_bite
	name = "Inject Venom"
	desc = "Sink your fangs into another and inject them with your venom. Ineffective against those wearing armor."

	button_icon = 'modular_zubbers/icons/mob/actions/quirks/venomous_bite.dmi'
	button_icon_state = "venom"

	ranged_mousepointer = 'icons/effects/mouse_pointers/supplypod_pickturf.dmi'

	check_flags = AB_CHECK_CONSCIOUS | AB_CHECK_INCAPACITATED | AB_CHECK_HANDS_BLOCKED // cant use it if cuffed

	/// The reagent we will inject.
	var/datum/reagent/reagent_typepath
	/// How much of [reagent_typepath] we will inject.
	var/to_inject = 0

/datum/action/cooldown/mob_cooldown/venomous_bite/New(Target, original, datum/reagent/our_reagent, quantity_override = null)
	. = ..()
	set_reagent(our_reagent, quantity_override)

/datum/action/cooldown/mob_cooldown/venomous_bite/proc/set_reagent(datum/reagent/new_reagent, quantity_override = null, cooldown_override = null)
	reagent_typepath = new_reagent
	var/list/reagent_spec = /datum/preference/choiced/venomous_bite_venom::venomous_bite_choice_specs[new_reagent]
	to_inject = quantity_override || reagent_spec[1]
	cooldown_time = cooldown_override || reagent_spec[2]

/datum/action/cooldown/mob_cooldown/venomous_bite/set_click_ability(mob/on_who)
	. = ..()
	if (!.)
		return
	owner.visible_message(stnp_quirk_message("Q1acae3a0f09d749a", "{#1} bares {#2} fangs...", list("[owner]", "[owner.p_their()]"), span_warning("{#1}")), stnp_quirk_message("Q51a8521ea8a3459a", "You bare your fangs...", null, span_notice("{#1}")))

/datum/action/cooldown/mob_cooldown/venomous_bite/Activate(atom/target_atom)
	if (!isliving(target_atom))
		return FALSE

	if (astype(owner, /mob/living/carbon)?.is_mouth_covered())
		owner.balloon_alert(owner, stnp_quirk_text(owner, "Q6a4fdd64e445e384", "mouth covered!"))
		return FALSE

	if (!owner.Adjacent(target_atom))
		owner.balloon_alert(owner, stnp_quirk_text(owner, "Qe04107307b7f8ddb", "too far!"))
		return FALSE

	if (target_atom == owner)
		owner.balloon_alert(owner, stnp_quirk_text(owner, "Q113756fb9d7b2c5b", "can't bite yourself!"))
		return FALSE

	log_combat(owner, target_atom, "started to bite", null, "with venom: [reagent_typepath::name]")
	owner.visible_message(stnp_quirk_message("Q9b93ecb33fbbff23", "{#1} starts to bite {#2}!", list("[owner]", "[target_atom]"), span_warning("{#1}")), stnp_quirk_message("Q057a2c3f98c55c1d", "You start to bite {#1}!", list("[target_atom]"), span_warning("{#1}")), ignored_mobs = target_atom)
	to_chat(target_atom, span_userdanger(stnp_quirk_text(target_atom, "Q216c156395b145bd", "{#1} starts to bite you!", list("[owner]"))))
	owner.balloon_alert_to_viewers(stnp_quirk_message("Qcaf298684414723f", "biting..."))
	if (!do_after(owner, 0.5 SECONDS, target_atom, IGNORE_HELD_ITEM))
		return FALSE

	. = ..()

	if (try_bite(target_atom))
		inject(target_atom)
	return TRUE

/// Does NOT inject reagents; represents the initial bite. Can end in your teeth being broken by armor. Dumbass.
/datum/action/cooldown/mob_cooldown/venomous_bite/proc/try_bite(mob/living/target)
	PRIVATE_PROC(TRUE)
	var/target_zone = check_zone(owner.zone_selected)
	var/armor = target.run_armor_check(target_zone, MELEE)
	var/obj/item/bodypart/part = target.get_bodypart(target_zone)

	var/text = "[owner] sinks [owner.p_their()] teeth into [target]'s [target.parse_zone_with_bodypart(target_zone)]!"
	var/self_message = "You sink your teeth into [target]'s [target.parse_zone_with_bodypart(target_zone)]!"
	var/victim_message = "[owner] sinks [owner.p_their()] teeth into your [target.parse_zone_with_bodypart(target_zone)]!"

	var/covered = FALSE
	if (ishuman(target))
		for (var/obj/item/clothing/iter_clothing as anything in astype(target, /mob/living/carbon/human).get_clothing_on_part(part))
			if (iter_clothing.clothing_flags & THICKMATERIAL)
				covered = TRUE
				text = "[owner] tries to bite [target], but breaks [owner.p_their()] teeth on [target]'s clothing! Ouch!"
				self_message = stnp_quirk_text(owner, "Q14c26e82850ae970", "You try to bite {#1}, but you break your teeth on {#2} clothing! Ouch!", list("[target]", "[target.p_their()]"))
				victim_message = stnp_quirk_text(target, "Q7c33e9557d85f1a0", "{#1} tries to bite you, but breaks {#2} teeth on your clothing! Ouch!", list("[owner]", "[owner.p_their()]"))
				owner.emote("scream")
				astype(owner, /mob/living)?.apply_damage(1, BRUTE, BODY_ZONE_HEAD)
				break

	owner.visible_message(span_warning(text), span_warning(self_message), ignored_mobs = list(target))
	to_chat(target, span_userdanger(victim_message))

	owner.do_attack_animation(target, ATTACK_EFFECT_BITE)
	playsound(owner, 'sound/items/weapons/bite.ogg', 60, TRUE)
	if (covered)
		return FALSE
	var/wound_bonus = prob(VENOMOUS_BITE_WOUND_CHANCE) ? VENOMOUS_BITE_WOUND_BONUS : 0
	target.apply_damage(VENOMOUS_BITE_DAMAGE, BRUTE, target_zone, armor, wound_bonus = wound_bonus, sharpness = SHARP_POINTY)
	log_combat(owner, target, "successfully bit", null, "with venom: [reagent_typepath::name]")
	if (iscarbon(owner))
		var/mob/living/carbon/carbon_owner = owner
		for (var/datum/disease/our_disease as anything in carbon_owner.diseases)
			if ((our_disease.spread_flags & DISEASE_SPREAD_CONTACT_FLUIDS) || (our_disease.spread_flags & DISEASE_SPREAD_CONTACT_SKIN))
				target.ContactContractDisease(our_disease, target_zone)

		if (iscarbon(target))
			var/mob/living/carbon/carbon_target = target
			for (var/datum/disease/their_disease as anything in carbon_target.diseases)
				if ((their_disease.spread_flags & DISEASE_SPREAD_CONTACT_FLUIDS) || (their_disease.spread_flags & DISEASE_SPREAD_CONTACT_SKIN))
					carbon_owner.ContactContractDisease(their_disease, target_zone)
	return TRUE

/datum/action/cooldown/mob_cooldown/venomous_bite/proc/inject(mob/living/target)
	if (!target.try_inject(owner, check_zone(owner.zone_selected)))
		return FALSE

	add_reagents(target.reagents)
	return TRUE

/datum/action/cooldown/mob_cooldown/venomous_bite/proc/add_reagents(datum/reagents/target)
	var/temp = astype(owner, /mob/living/carbon/human)?.coretemperature
	var/datum/reagent/local_typepath = reagent_typepath

	target.add_reagent(local_typepath, to_inject, reagtemp = temp)
	return TRUE

#undef VENOMOUS_BITE_DAMAGE
#undef VENOMOUS_BITE_WOUND_BONUS
#undef VENOMOUS_BITE_WOUND_CHANCE
