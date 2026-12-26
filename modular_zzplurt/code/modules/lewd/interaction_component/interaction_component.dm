/datum/component/interactable
	/// List of preferences that have been modified and need to be saved
	var/list/modified_preferences = list()
	/// List of preference paths mapped to their toggle types
	var/static/list/preference_paths = list(
		"favorite_interactions" = /datum/preference/blob/favorite_interactions, // Not a toggle but it shouldn't cause any issues
	)
	/// List of character preference paths mapped to their types
	var/static/list/character_preference_paths = list(
	)
	/// Cache of the user's preferences, used to avoid re-reading them from the client
	var/list/cached_preferences = list()

	/// A list of mobs that should be genderized.
	var/static/list/should_be_genderized = typecacheof(list(
		// /mob/living/basic/pet/cat // anuything soes here
	))

	/**
	 * A list of auto interaction data
	 *
	 * interaction_text - The ID of the interaction and target
	 * * speed - The speed of the interaction
	 * * target - The target of the interaction
	 * * target_name - The name of the target
	 * * next_interaction - The next time the interaction should be performed
	 */
	var/auto_interaction_info = list()

/datum/component/interactable/Initialize(...)
	. = ..()
	if(.) //Incompatible or redundant
		return

	ASSIGN_GAME_VERB(self, /mob/living, interact_with)


/datum/component/interactable/Destroy(force, silent)
	STOP_PROCESSING(SSinteractions, src)
	. = ..()

/datum/component/interactable/process(seconds_per_tick)
	if(!LAZYLEN(auto_interaction_info))
		return PROCESS_KILL

	for(var/interaction_text in auto_interaction_info)
		var/datum/interaction/interaction = SSinteractions.interactions[splittext(interaction_text, "_target_")[1]]
		var/interaction_speed = auto_interaction_info[interaction_text]["speed"] SECONDS
		var/mob/living/target = locate(auto_interaction_info[interaction_text]["target"])
		var/datum/component/interactable/target_interaction_component = target?.GetComponent(/datum/component/interactable)

		if(!interaction || QDELETED(target) || !target_interaction_component?.can_interact(interaction, self))
			auto_interaction_info -= interaction_text
			continue

		if(!(world.time >= auto_interaction_info[interaction_text]["next_interaction"]))
			continue

		interaction.act(self, target)
		auto_interaction_info[interaction_text]["next_interaction"] = world.time + interaction_speed

/datum/component/interactable/ui_data(mob/living/user)
	. = ..()

	if(!LAZYLEN(cached_preferences))
		update_cached_preferences(user)



	var/datum/component/interactable/user_interaction_component = user.GetComponent(/datum/component/interactable)

	// Character info - Reoriented to show from user's perspective
	//.["isTargetSelf"] = (user == self) //sent upstream
	.["interactingWith"] = user == self ? "Interacting with yourself..." : "Interacting with \the [self]..."

	.["selfAttributes"] = get_interaction_attributes(user)
	.["theirAttributes"] = user == self ? list() : get_interaction_attributes(self)

	// Content preferences - Always use user's preferences
	if(user.client?.prefs)

		// Character ERP prefs (status prefs)
		for(var/entry in character_preference_paths)
			var/datum/preference/choiced/pref = GLOB.preference_entries[character_preference_paths[entry]]
			.[entry] = cached_preferences[entry]
			.["[entry]_values"] = pref.get_choices()

		// Content toggle prefs
		for(var/entry in preference_paths)
			.[entry] = cached_preferences[entry]

	// Auto interaction stuff
	.["auto_interaction_speed_values"] = list(
		INTERACTION_SPEED_MIN * (1 / (1 SECONDS)),
		INTERACTION_SPEED_MAX * (1 / (1 SECONDS))
	)
	.["auto_interaction_info"] = user_interaction_component.auto_interaction_info


/datum/component/interactable/ui_close(mob/user)
	cached_preferences = list()
	if(length(modified_preferences) && self.client?.prefs)
		self.client.prefs.save_character()
		self.client.prefs.save_preferences()
		modified_preferences.Cut()

/**
 * Updates the cached preferences for the given user
 *
 * Created to avoid spamming the client for preferences since static data isn't the best option for this
 *
 * user - The user to update the cached preferences for
 */
/datum/component/interactable/proc/update_cached_preferences(mob/living/user, list/preferences)
	if(LAZYLEN(preferences))
		for(var/entry in preferences)
			cached_preferences[entry] = user.client?.prefs.read_preference(character_preference_paths[entry] || preference_paths[entry])
		return

	cached_preferences = list()
	for(var/entry in character_preference_paths)
		cached_preferences[entry] = user.client?.prefs.read_preference(character_preference_paths[entry])
	for(var/entry in preference_paths)
		cached_preferences[entry] = user.client?.prefs.read_preference(preference_paths[entry])

/// Returns a list of interaction-relevant attributes for the given mob
/datum/component/interactable/proc/get_interaction_attributes(mob/living/target)
	if(!istype(target))
		return list()

	var/list/attributes = list()

	// Basic attributes
	if(target.get_bodypart(BODY_ZONE_L_ARM) || target.get_bodypart(BODY_ZONE_R_ARM))
		attributes += "have hands"
	if(target.get_bodypart(BODY_ZONE_HEAD) || (!iscarbon(target) && target.simulated_interaction_requirements[INTERACTION_REQUIRE_SELF_MOUTH]))
		attributes += "have a mouth, which is [target.is_mouth_covered() ? "covered" : "uncovered"]"


	// Intent
	var/intent_name = resolve_intent_name(target)
	switch(intent_name)
		if("help")
			attributes += "are acting gentle"
		if("disarm")
			attributes += "are acting playful"
		if("grab")
			attributes += "are acting rough"
		if("harm")
			attributes += "are fighting anyone who comes near"

	// Clothing state
	var/is_topless = target.is_topless()
	var/is_bottomless = target.is_bottomless()
	if(is_topless && is_bottomless)
		attributes += "are naked"
	else if((is_topless && !is_bottomless) || (!is_topless && is_bottomless))
		attributes += "are partially clothed"
	else
		attributes += "are clothed"

	// Feet
	if(target.has_feet(REQUIRE_GENITAL_EXPOSED))
		switch(target.get_num_feet())
			if(2)
				attributes += "have a pair of feet"
			if(1)
				attributes += "have a single foot"

	// Tail
	var/mob/living/carbon/human/human_target = target
	if(ishuman(human_target) && human_target.has_tail(REQUIRE_GENITAL_ANY))
		attributes += "have a tail"

	return attributes

/**
 * Handles the inflation of genitalia during climax
 *
 * partner - The partner who is cumming and providing the fluid source
 * source_genital - The slot name of the genitalia that is being used as fluid source (text)
 * slot - The slot of the genitalia being inflated on self
 */

GAME_VERB_PROC_SRC_DESC(/mob/living, interact_with, view(), "Interact With", "Perform an interaction with someone.", "IC")
	var/datum/component/interactable/menu = GetComponent(/datum/component/interactable)
	if(!menu)
		to_chat(src, span_warning("You must have done something really bad to not have an interaction component."))
		return

	menu.open_interaction_menu(src, usr)
