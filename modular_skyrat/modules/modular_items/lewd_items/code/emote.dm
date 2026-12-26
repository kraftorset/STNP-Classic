/datum/emote
	/// If we should check a preference for this emote
	var/pref_to_check


// Can we play this emote to viewers?
/datum/emote/proc/pref_check_emote(mob/user)
	if(isnull(pref_to_check))
		return TRUE
	if(!user.client?.prefs.read_preference(pref_to_check))
		return FALSE

