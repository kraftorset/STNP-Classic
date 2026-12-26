
/datum/component/interactable
	/// A hard reference to the parent
	var/mob/living/self = null 	// SPLURT EDIT - INTERACTIONS - All mobs should be interactable
	/// A list of interactions that the user can engage in.
	var/list/datum/interaction/interactions
	var/interact_last = 0
	var/interact_next = 0
	///Holds a reference to a relayed body if one exists
	var/obj/body_relay = null

/datum/component/interactable/Initialize(...)
	if(QDELETED(parent))
		qdel(src)
		return

	if(!isliving(parent)) // SPLURT EDIT - INTERACTIONS - All mobs should be interactable
		return COMPONENT_INCOMPATIBLE

	self = parent

	build_interactions_list()

/datum/component/interactable/proc/build_interactions_list()
	interactions = list()
	//SPLURT EDIT CHANGE BEGIN - INTERACTIONS SUBSYSTEM - Changed to use SSinteractions
	if(!SSinteractions)
		return // Can't continue, no subsystem
	for(var/iterating_interaction_id in SSinteractions.interactions)
		var/datum/interaction/interaction = SSinteractions.interactions[iterating_interaction_id]
	//SPLURT EDIT CHANGE END
		interactions.Add(interaction)

/datum/component/interactable/RegisterWithParent()
	RegisterSignal(parent, COMSIG_CLICK_CTRL_SHIFT, PROC_REF(open_interaction_menu))

/datum/component/interactable/UnregisterFromParent()
	UnregisterSignal(parent, COMSIG_CLICK_CTRL_SHIFT)

/datum/component/interactable/Destroy(force, silent)
	self = null
	interactions = null
	return ..()

/datum/component/interactable/proc/open_interaction_menu(datum/source, mob/user)
	if(!isliving(user)) // SPLURT EDIT - INTERACTIONS - All mobs should be interactable
		return
	build_interactions_list()
	ui_interact(user)

/datum/component/interactable/proc/can_interact(datum/interaction/interaction, mob/living/target) 	// SPLURT EDIT - INTERACTIONS - All mobs should be interactable
	if(!interaction.allow_act(target, self))
		return FALSE
	if(!interaction.distance_allowed && !target.Adjacent(self))
		if(target.loc != self.loc || isturf(target.loc)) //SPLURT ADDITION - Makes sure you can interact with other people in the same container.
			if(!body_relay || !target.Adjacent(body_relay))
				return FALSE
	if(interaction.category == INTERACTION_CAT_HIDE)
		return FALSE
	if(self == target && interaction.usage == INTERACTION_OTHER)
		return FALSE
	return TRUE

/// UI Control
/datum/component/interactable/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		//SPLURT EDIT CHANGE BEGIN - UI INTERFACE - New interaction menu interface
		//ui = new(user, src, "InteractionPanel") - SPLURT EDIT - ORIGINAL
		ui = new(user, src, "MobInteraction")
		//SPLURT EDIT CHANGE END
		ui.open()

/datum/component/interactable/ui_status(mob/user, datum/ui_state/state)
	if(!isliving(user)) // SPLURT EDIT - INTERACTIONS - All mobs should be interactable
		return UI_CLOSE

	return UI_INTERACTIVE // This UI is always interactive as we handle distance flags via can_interact

/datum/component/interactable/ui_static_data(mob/user)
	var/list/data = list()
	return data

/datum/component/interactable/ui_data(mob/user)
	var/list/data = list()
	var/list/descriptions = list()
	var/list/categories = list()
	var/list/display_categories = list()
	var/list/colors = list()
	// SPLURT EDIT START - INTERACTIONS


	var/datum/component/interactable/user_interaction_component = user.GetComponent(/datum/component/interactable)
	// SPLURT EDIT END

	for(var/datum/interaction/interaction in interactions)
		if(!can_interact(interaction, user))
			continue
		if(!categories[interaction.category])
			categories[interaction.category] = list(interaction.name)
		else
			categories[interaction.category] += interaction.name
			var/list/sorted_category = sort_list(categories[interaction.category])
			categories[interaction.category] = sorted_category
		descriptions[interaction.name] = interaction.description
		colors[interaction.name] = interaction.color
		// SPLURT EDIT START - INTERACTIONS
		// SPLURT EDIT END

	data["descriptions"] = descriptions
	data["colors"] = colors
	for(var/category in categories)
		display_categories += category
	data["categories"] = sort_list(display_categories)
	data["ref_user"] = REF(user)
	data["ref_self"] = REF(self)
	data["self"] = self.name
	data["block_interact"] = user_interaction_component?.interact_next >= world.time // SPLURT EDIT - INTERACTIONS - Original: interact_next >= world.time
	if(body_relay)
		if(!can_see(user, self))
			data["self"] = body_relay.name
	data["interactions"] = categories


	data["isTargetSelf"] = (user == self)


	return data


/datum/component/interactable/ui_act(action, list/params)
	. = ..()
	if(.)
		return
	// SPLURT EDIT START - INTERACTIONS - Fully reworked by us
	if(!isliving(usr)) 		// SPLURT EDIT - INTERACTIONS - All mobs should be interactable
		return

	var/mob/living/user = usr 	// SPLURT EDIT - INTERACTIONS - All mobs should be interactable
	var/datum/preferences/prefs = user.client?.prefs

	switch(action)
		if("interact")
			var/interaction_id = params["interaction"]
			var/mob/living/source = user
			var/mob/living/target = self
			if(!interaction_id || !source || !target)
				return FALSE

			// Find the interaction by name
			var/datum/interaction/selected_interaction
			for(var/datum/interaction/interaction in interactions)
				if(interaction.name == interaction_id)
					selected_interaction = interaction
					break

			if(!selected_interaction)
				return FALSE

			if(!can_interact(selected_interaction, source))
				return FALSE

			if(interact_next >= world.time)
				return FALSE

			if(body_relay && !can_see(user, self))
				selected_interaction.act(source, target, body_relay)
			else
				selected_interaction.act(source, target)
			var/datum/component/interactable/interaction_component = source.GetComponent(/datum/component/interactable)
			interaction_component.interact_last = world.time
			interaction_component.interact_next = interaction_component.interact_last + INTERACTION_COOLDOWN
			return TRUE

		if("favorite")
			if(!prefs)
				return FALSE

			var/interaction_id = params["interaction"]
			if(!interaction_id)
				return FALSE
			if(!istext(interaction_id) || !SSinteractions.interactions[interaction_id])
				return FALSE

			var/list/favorite_interactions = prefs.read_preference(/datum/preference/blob/favorite_interactions) || list()
			if(interaction_id in favorite_interactions)
				favorite_interactions -= interaction_id
			else
				favorite_interactions += interaction_id
			prefs.update_preference(GLOB.preference_entries[/datum/preference/blob/favorite_interactions], favorite_interactions)
			modified_preferences |= "favorite_interactions"
			update_cached_preferences(user, list("favorite_interactions"))
			return TRUE

		if("auto_interaction")
			var/datum/interaction/interaction = SSinteractions.interactions[splittext(params["interaction_text"], "_target_")[1]]
			var/datum/component/interactable/user_interaction_component = user.GetComponent(/datum/component/interactable)
			if(!interaction)
				return FALSE
			if(params["action"] == "stop")
				user_interaction_component.auto_interaction_info -= params["interaction_text"]
			else
				var/already_processing = LAZYLEN(user_interaction_component.auto_interaction_info)
				user_interaction_component.auto_interaction_info[params["interaction_text"]] = list(
					"speed" = clamp(round(params["speed"], 0.5), (INTERACTION_SPEED_MIN * (1 / (1 SECONDS))), (INTERACTION_SPEED_MAX * (1 / (1 SECONDS)))),
					"target" = params["selfref"],
					"target_name" = self.name,
				)
				if(!already_processing)
					START_PROCESSING(SSinteractions, user_interaction_component)
			return TRUE
	// SPLURT EDIT END

	message_admins("Unhandled interaction '[params["interaction"]]'. Inform coders.")

