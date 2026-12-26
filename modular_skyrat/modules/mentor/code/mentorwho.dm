GAME_VERB(/client, mentorwho, "Mentorwho", "Mentor")
	var/msg = "<b>[stnp_player_ui_text(src, "Current Mentors:")]</b>\n"
	for(var/X in GLOB.mentors)
		var/client/C = X
		if(!C)
			GLOB.mentors -= C
			continue // weird runtime that happens randomly
		var/suffix = ""
		if(holder)
			if(isobserver(C.mob))
				suffix += stnp_player_ui_text(src, " - Observing")
			else if(istype(C.mob,/mob/dead/new_player))
				suffix += stnp_player_ui_text(src, " - Lobby")
			else
				suffix += stnp_player_ui_text(src, " - Playing")

			if(C.is_afk())
				suffix += " (AFK)"
		msg += span_infoplain("\t[C][suffix]\n")
	to_chat(src, msg)
