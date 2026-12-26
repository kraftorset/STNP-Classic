/datum/carrier_room
	/// What overlay is being currently used? Don't directly change this, use `change_fullscreen_overlay()`
	var/atom/movable/screen/fullscreen/carrier/current_overlay_path
	/// What color do we want the overlay to be, if any?
	var/overlay_color
	/// Is our overlay recolorable? This is here for TGUI
	var/overlay_recolorable

/// Changes the fullscreen overlay for everyone inside of the current carrier room
/datum/carrier_room/proc/change_fullscreen_overlay(atom/movable/screen/fullscreen/carrier/new_fullscreen)
	current_overlay_path = new_fullscreen
	// If we don't have a new one, go ahead and clear it
	if(!ispath(new_fullscreen))
		overlay_recolorable = FALSE // Can't color what isn't there :3
		for(var/mob/living/occupant as anything in current_mobs)
			set_overlay_for_mob(FALSE)

	overlay_recolorable = initial(new_fullscreen.recolorable)
	if(!overlay_recolorable)
		overlay_color = null

	for(var/mob/living/occupant as anything in current_mobs)
		set_overlay_for_mob(occupant, new_fullscreen)

	return TRUE

/// Sets the current overlay for a mob
/datum/carrier_room/proc/set_overlay_for_mob(mob/living/occupant)
	if(!istype(occupant))
		return FALSE

	var/datum/preferences/occupant_prefs = occupant?.client?.prefs
	if(!istype(occupant_prefs))
		return FALSE

	if(!occupant_prefs.read_preference(/datum/preference/toggle/carrier_overlays))
		return FALSE

	if(initial(current_overlay_path.vore_overlay))
		return FALSE

	if(!ispath(current_overlay_path))
		occupant.clear_fullscreen("carrier", FALSE)
		return TRUE

	var/atom/movable/screen/fullscreen/carrier/new_screen = occupant.overlay_fullscreen("carrier", current_overlay_path)
	if(overlay_color)
		new_screen.color = overlay_color

	return TRUE

/*
READ ME BEFORE ADDING MORE OVERLAYS
If you are going to add a new overlay and it is vore/kink focused please set `vore_overlay` to TRUE
There are downstream SFW servers using this code and I'd rather them not be exposed to this.
*/

/atom/movable/screen/fullscreen/carrier
	layer = CARRIER_LAYER
	plane = FULLSCREEN_PLANE

	/// Is the overlay able to be recolored?
	var/recolorable = FALSE
	/// Is the overlay vore related?
	var/vore_overlay = FALSE

/atom/movable/screen/fullscreen/carrier/brute
	name = "Brute Damage"
	icon_state = "brutedamageoverlay4"

/atom/movable/screen/fullscreen/carrier/oxy
	name = "Oxygen Damage"
	icon_state = "oxydamageoverlay4"

/atom/movable/screen/fullscreen/carrier/crit
	name = "Critical"
	icon_state = "passage6"

/atom/movable/screen/fullscreen/carrier/impaired
	name = "Impaired"
	icon_state = "impairedoverlay1"

/atom/movable/screen/fullscreen/carrier/blind
	name = "Blind"
	icon_state = "blackimageoverlay"

/atom/movable/screen/fullscreen/carrier/colorable
	name = "Recolorable"
	icon = 'icons/hud/screen_gen.dmi'
	screen_loc = "WEST,SOUTH to EAST,NORTH"
	icon_state = "flash"
	alpha = 80
	recolorable = TRUE

/atom/movable/screen/fullscreen/carrier/drugs
	name = "High"
	icon = 'icons/hud/screen_gen.dmi'
	screen_loc = "WEST,SOUTH to EAST,NORTH"
	icon_state = "druggy"

/atom/movable/screen/fullscreen/carrier/static_effect
	name = "Static"
	icon = 'icons/hud/screen_gen.dmi'
	screen_loc = "WEST,SOUTH to EAST,NORTH"
	icon_state = "noise"

/atom/movable/screen/fullscreen/carrier/vines
	name = "Vines"
	icon = 'modular_skyrat/master_files/icons/mob/carrier_fullscreen.dmi'
	icon_state = "a_kind_of_vines"

