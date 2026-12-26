/datum/preferences
	/// Multiple toggles can request the same status before the first SQL query returns.
	var/tmp/vetted_lookup_pending = FALSE

/datum/preferences/proc/prefetch_vetted_status()
	set waitfor = FALSE
	if(!parent || vetted_lookup_pending || !isnull(parent.is_vetted))
		return
	vetted_lookup_pending = TRUE
	SSplayer_ranks.is_vetted(parent, admin_bypass = FALSE)
	vetted_lookup_pending = FALSE

