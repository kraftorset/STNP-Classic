/datum/preferences
	/// Null means Ukrainian by default and the legacy TGUI selection has not yet been imported.
	var/stnp_interface_language

/proc/stnp_valid_interface_language(value)
	return value == "uk" || value == "en"

/datum/preferences/proc/set_stnp_interface_language(value, legacy_import = FALSE)
	if(!stnp_valid_interface_language(value) || (legacy_import && !isnull(stnp_interface_language)))
		return FALSE
	if(stnp_interface_language == value)
		return TRUE
	stnp_interface_language = value
	if(savefile && path != DEV_PREFS_PATH)
		savefile.set_entry("stnp_interface_language", value)
		savefile.save()
	if(istype(parent, /client))
		var/mob/dead/new_player/lobby_player = parent.mob
		if(istype(lobby_player))
			parent << output(value, "title_browser:stnp_set_title_language")
		parent.stnp_update_native_labels()
		parent.mob?.hud_used?.activation?.update_status()
		for(var/window_id in parent.tgui_windows)
			var/datum/tgui_window/window = parent.tgui_windows[window_id]
			if(window.is_ready())
				window.stnp_send_interface_language()
		if(parent.stat_tab == "Status")
			SSstatpanels.immediate_send_stat_data(parent)
	return TRUE

/datum/tgui_window/proc/stnp_send_interface_language()
	if(client)
		send_message("stnp/interfaceLanguage", list("language" = stnp_uses_uk(client) ? "uk" : "en"))

/// Update button text in the DMF window while retaining its commands and control IDs.
/client/proc/stnp_update_native_labels()
	var/ukrainian = stnp_uses_uk(src)
	winset(src, null, {"\
		infobuttons.options.text="[ukrainian ? "Меню" : "Menu"]";\
		infobuttons.hotkeys.text="[ukrainian ? "Персонаж" : "Character"]";\
		infobuttons.settings.text="[ukrainian ? "Налаштування" : "Settings"]";\
		infobuttons.relays.text="[ukrainian ? "Ретранслятори" : "Relays"]";\
		infobuttons.wiki.text="[ukrainian ? "Вікі" : "Wiki"]";\
		infobuttons.fullscreen-toggle.text="[ukrainian ? "На весь екран" : "Fullscreen"]";\
		infobuttons.reconnect.text="[ukrainian ? "Перепідключитися" : "Reconnect"]";\
	"})
