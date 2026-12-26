/// An info button that, when clicked, puts some text in the user's chat
/obj/effect/abstract/info
	name = "info"
	icon = 'icons/effects/effects.dmi'
	icon_state = "info"

	/// What should the info button display when clicked?
	var/info_text

	/// What theme should the tooltip use?
	var/tooltip_theme
	/// Original choice label for radial-menu info buttons.
	var/stock_radial_choice

/obj/effect/abstract/info/Initialize(mapload, info_text)
	. = ..()

	if (!isnull(info_text))
		src.info_text = info_text

/obj/effect/abstract/info/proc/stnp_info_title(mob/viewer)
	if(stock_radial_choice)
		return stnp_player_ui_text(viewer, "Info: {#1}", list(stock_radial_choice))
	return name

/obj/effect/abstract/info/Click()
	. = ..()
	to_chat(usr, boxed_message("[span_boldnotice(stnp_info_title(usr))]<br>[span_info(info_text)]"))

/obj/effect/abstract/info/MouseEntered(location, control, params)
	. = ..()
	icon_state = "info_hovered"
	openToolTip(usr, src, params, title = stnp_info_title(usr), content = info_text, theme = tooltip_theme)

/obj/effect/abstract/info/MouseExited()
	. = ..()
	icon_state = initial(icon_state)
