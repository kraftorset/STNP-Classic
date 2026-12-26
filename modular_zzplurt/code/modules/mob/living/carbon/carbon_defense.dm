#define ASS_SLAP_EXTRA_RANGE -1
#define BADTOUCH_RETALIATE_CHANCE 5
#define BADTOUCH_RETALIATE_DAMAGE 5
#define BADTOUCH_RETALIATE_KNOCKDOWN 20
#define BADTOUCH_RETALIATE_SADISM_MULT 2
#define ASS_JIGGLE_COOLDOWN 10 SECONDS
#define ASS_JIGGLE_STAMLOSS 25
#define ASS_JIGGLE_VERBS_1 pick("rippling","jiggling","sloshing","clapping","wobbling")
#define ASS_JIGGLE_VERBS_2 pick("ripples","jiggles","sloshes","claps","wobbles")

/mob/living/carbon/disarm(mob/living/carbon/target)
	// Check if targeting the groin
	if(!(zone_selected == BODY_ZONE_PRECISE_GROIN && target.dir == dir))
		// Nothing to do here!
		// Run original
		. = ..()
		return

	// Check for personal space
	if(HAS_TRAIT(target, TRAIT_PERSONALSPACE))
		// Attempt to retaliate
		// No check, because this is autonomous
		target.do_touch_retaliate(src)

		// Play reflect sound
		playsound(target.loc, get_sfx_skyrat(SFX_BULLET_IMPACT_METAL), 50, TRUE, ASS_SLAP_EXTRA_RANGE)

		// Display messages
		visible_message(
			span_danger("[src] tries to slap [target]'s ass, but [src.p_their()] hand bounces off it like solid steel!"),
			span_danger("You try to slap [target]'s ass, but your hand bounces off it like solid steel!"),
			"You hear a loud clang!",
			ignored_mobs = list(target)
		)
		to_chat(target, span_danger("[src] tries to slap your ass, but [src.p_their()] hand bounces off it!"))

		// End here
		return

	// Run original
	. = ..()

/mob/living/carbon/adjust_oxy_loss(amount, updating_health = TRUE, forced = FALSE, required_biotype = ALL)
	. = ..()

	// Check parent return
	if(!.)
		return


/mob/living/carbon/proc/can_touch_retaliate()
	// User must be conscious
	if(src.stat != STABLE)
		// Do nothing
		return FALSE

	// User cannot be handcuffed
	if(src.handcuffed)
		return FALSE

	// User cannot be a pacifist
	if(HAS_TRAIT(src, TRAIT_PACIFISM))
		return FALSE

	// User can retaliate
	return TRUE

/mob/living/carbon/proc/do_touch_retaliate(mob/living/carbon/toucher)
	toucher.emote("scream")

	// Damage amount to apply
	var/retaliate_damage = BADTOUCH_RETALIATE_DAMAGE

	// Check if target is a sadist
	if(HAS_TRAIT(src, TRAIT_SADISM))
		// Multiply retaliation damage
		retaliate_damage *= BADTOUCH_RETALIATE_SADISM_MULT

		// Add good mood event
		src.add_mood_event(QMOOD_BADTOUCH_ATTACKER, /datum/mood_event/badtouch_retaliate/attacker_good)

	// Target is not a sadist
	else
		// Add bad mood event
		src.add_mood_event(QMOOD_BADTOUCH_ATTACKER, /datum/mood_event/badtouch_retaliate/attacker_bad)

	// Determine toucher's hand
	var/which_hand = BODY_ZONE_PRECISE_L_HAND
	if(!(toucher.active_hand_index % 2))
		which_hand = BODY_ZONE_PRECISE_R_HAND

	// Apply damage to toucher's hand
	toucher.apply_damage(retaliate_damage, BRUTE, which_hand)

	// Log interaction
	log_combat(src, toucher, "retaliates against", "automatically due to a no-touching trait.")

	// Return success
	return TRUE

// Proc to recreate old Distant quirk
/mob/living/carbon/proc/badtouch_retaliate(mob/living/carbon/toucher)
	// Check for activation chance
	if(!prob(BADTOUCH_RETALIATE_CHANCE))
		// Do nothing!
		return

	// Check if this is allowed
	if(!can_touch_retaliate())
		// Do nothing
		return

	// Attempt to retaliate
	src.do_touch_retaliate(toucher)

	// Play attack sound
	playsound(get_turf(src), 'sound/effects/wounds/crack1.ogg', 50, 1, -1)

	// Display message
	toucher.visible_message(span_warning("[src] twists [toucher]\'s arm in retaliation for touching [p_them()]!"), \
		span_boldwarning("Your arm gets twisted in [src]\'s grasp!"))

	// Drop toucher's held item
	toucher.dropItemToGround(toucher.get_active_held_item())

	// Knock down toucher
	toucher.Knockdown(BADTOUCH_RETALIATE_KNOCKDOWN)

// Bad Touch retaliate mood events
/datum/mood_event/badtouch_retaliate/attacker_bad
	description = span_danger("Someone got hurt because of me.")
	mood_change = -2
	timeout = 2 MINUTES

/datum/mood_event/badtouch_retaliate/attacker_good
	description = span_purple("I taught someone a lesson.")
	mood_change = 2
	timeout = 2 MINUTES

/datum/mood_event/badtouch_retaliate/victim_bad
	description = span_danger("I shouldn't touch people without permission.")
	mood_change = -2
	timeout = 2 MINUTES

/datum/mood_event/badtouch_retaliate/victim_good
	description = span_purple("I deserved that for what I did.")
	mood_change = 2
	timeout = 2 MINUTES

#undef ASS_SLAP_EXTRA_RANGE
#undef BADTOUCH_RETALIATE_CHANCE
#undef BADTOUCH_RETALIATE_DAMAGE
#undef BADTOUCH_RETALIATE_KNOCKDOWN
#undef BADTOUCH_RETALIATE_SADISM_MULT
#undef ASS_JIGGLE_COOLDOWN
#undef ASS_JIGGLE_STAMLOSS
#undef ASS_JIGGLE_VERBS_1
#undef ASS_JIGGLE_VERBS_2
