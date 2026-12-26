/datum/preference/blob/favorite_interactions
	category = PREFERENCE_CATEGORY_MANUALLY_RENDERED
	savefile_identifier = PREFERENCE_CHARACTER
	savefile_key = "favorite_interactions"

/datum/preference/blob/favorite_interactions/is_accessible(datum/preferences/preferences)
	if (!..(preferences))
		return FALSE

	return TRUE

/datum/preference/blob/favorite_interactions/deserialize(input, datum/preferences/preferences)
	var/list/favorites = ..()
	var/list/available = list()
	for(var/interaction_id in favorites)
		if(istext(interaction_id) && SSinteractions.interactions[interaction_id])
			available |= interaction_id
	return available
