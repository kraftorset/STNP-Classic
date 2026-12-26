/obj/machinery/power/micro_reactor
	icon = 'modular_zzplurt/modules/interdyne/icons/mapping/icons/machinery/reactor.dmi'
	name = "micro reactor"
	desc = "Designed as a self-containing power source for long-haul vessels, the stamp of <font color='#008080'><b>SOAR Industries</b></font> \
		on the top. A steady output once active with plenty of safety features to ensure a meltdown is not possible, \
		having one installed means a steady clean powersource for between 75-125 years."
	icon_state = "reactor0_0"
	base_icon_state = "reactor0"
	density = TRUE
	anchored = TRUE

	var/power_gen = 200 KILO WATTS
	var/active = FALSE
	var/power_output = 1

	interaction_flags_atom = INTERACT_ATOM_ATTACK_HAND

	light_color = LIGHT_COLOR_ELECTRIC_CYAN
	light_on = FALSE

	var/datum/looping_sound/generator/soundloop

/obj/machinery/power/micro_reactor/Initialize(mapload)
	. = ..()
	soundloop = new(src, active)
	connect_to_network()
	AddElement(/datum/element/tool_blocker, TOOL_SCREWDRIVER)
	AddElement(/datum/element/tool_blocker, TOOL_CROWBAR)

/obj/machinery/power/micro_reactor/Destroy()
	QDEL_NULL(soundloop)
	return ..()

/obj/machinery/power/micro_reactor/update_icon_state()
	icon_state = "[base_icon_state]_[active]"
	return ..()

/obj/machinery/power/micro_reactor/attack_hand(mob/user, list/modifiers)
	. = ..()
	TogglePower()

/obj/machinery/power/micro_reactor/attack_robot(mob/user)
	. = ..()
	TogglePower()

/obj/machinery/power/micro_reactor/proc/handleInactive()
	return

/obj/machinery/power/micro_reactor/update_appearance(updates)
	. = ..()
	if(!active)
		set_light(0)
		return
	set_light(2, 3)

/obj/machinery/power/micro_reactor/proc/TogglePower()
	if(active)
		active = FALSE
		set_light_power(0)
		set_light_on(0)
		update_appearance()
		soundloop.stop()
	else
		active = TRUE
		START_PROCESSING(SSmachines, src)
		set_light_power(3)
		set_light_range(2)
		set_light_on(TRUE)
		update_appearance()
		soundloop.start()

/obj/machinery/power/micro_reactor/process()
	if(active)
		if(!anchored)
			TogglePower()
			return
		if(powernet)
			add_avail(power_to_energy(power_gen * power_output))
	else
		handleInactive()

/obj/machinery/power/micro_reactor/examine(mob/user)
	. = ..()
	if(in_range(user, src) || isobserver(user))
		. += "It is[!active?"n't":""] running."

/obj/machinery/power/micro_reactor/bapgm
	name = "B.A.P.G.M."
	desc = "The Basic Automated Power Generation Machine also known as B.A.P.G.M is a reactor designed as a self-containing \
		power source for long-haul vessels however it was built to be auxillary power generation to assure essential systems \
		are online, the stamp of <font color='#008080'><b>SOAR Industries</b></font> \
		on the top. A steady output once active with plenty of safety features to ensure a meltdown is not possible, \
		having one installed means a steady clean powersource for between 75-125 years."
	icon_state = "bapgm_0"
	base_icon_state = "bapgm"
	density = FALSE

	power_gen = 100 KILO WATTS

	interaction_flags_atom = INTERACT_ATOM_ATTACK_HAND

	light_color = LIGHT_COLOR_ELECTRIC_CYAN

/turf/closed/wall/r_wall/plastitanium/syndicate/shielded
	name = "shielded wall"
	desc = "The armored hull of an ominous looking ship, with special plating resistant to anomalous energy."

/turf/closed/wall/r_wall/plastitanium/syndicate/nodiagonal/shielded
	name = "shielded wall"
	desc = "The armored hull of an ominous looking ship, with special plating resistant to anomalous energy."

/obj/structure/plaque/static_plaque/golden/commission/interdyne_planetary_base // default. should go unused
	icon_state = "commission_syndie"
	desc = "IP Spinward Sector Station\nModular Surfaceside Facility\nCommissioned 01/01/2550\n'Discovering Tomorrow'" // just so it doesn't look totally goofy if it breaks

// Lavaland

/obj/structure/plaque/static_plaque/golden/commission/interdyne_planetary_base/lavaland
	desc = "IP Spinward Sector Base 3c76928\nModular Surfaceside Facility\nCommissioned 11/19/2556\n'Tomorrow, from the Crucible of Today'"
	// named after Skyrat commit 3c76928, which created lavaland_surface_syndicate_base1.dmm

/obj/item/construction/rcd/loaded/interdyne
	desc = "A device used to rapidly build and deconstruct. Reload with iron, plasteel, glass or compressed matter cartridges. This one looks like it has been repainted in black and red, though it retains standard functionality.";
	icon_state = "ircd"
	inhand_icon_state = "ircd"

/obj/structure/sign/poster/contraband/ff_contest/interdine_medication
	name = "Interdine medication for everyone!"
	desc = "The poster is an advert for the services and medicine produced by Interdine. And it gives off a weird vibe... I'll have to buy some headache pills from them."
	icon_state = "interdine_medication"

	icon = 'modular_zzplurt/modules/interdyne/icons/poster_contest/poster_contest.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/poster/contraband/ff_contest/interdine_medication, 32)

/obj/item/decoration/new_year
	name = "decoration"
	desc = "Winter is coming!"
	icon = 'modular_zzplurt/modules/interdyne/icons/holidays_decor/new_year/decorations.dmi'
	icon_state = "santa"
	layer = 4.1

/obj/item/decoration/new_year/attack_hand(mob/user)
	if (isclosedturf(loc) || istype(loc, /obj/structure/window))
		var/choice = tgui_input_list(user, "Do you want to take \the [src]?", "Taking a decoration" , list("Yes", "Cancel"))
		if(choice != "Yes" || get_dist(src, user) > 1)
			return
	set_light(0)
	..()

/obj/item/decoration/new_year/afterattack(atom/target, mob/user, proximity, params)
	if(!proximity)
		return
	if(iswallturf(target))
		forceMove(target)

// Garland

/obj/item/decoration/new_year/garland
	name = "garland"
	desc = "Beautiful lights! Shinee!"
	icon_state = "garland_on"
	var/icon_state_off = "garland"
	var/light_colors = list(
		"Red" = "#ff0000",
		"Purple" = "#6111ff",
		"Orange" = "#ffa500",
		"Blue" = "#44faff",
		)
	light_color = "#ffa500"
	var/on = TRUE
	var/brightness = 4

/obj/item/decoration/new_year/garland/afterattack(atom/target, mob/user, proximity, params)
	..()
	update_garland()

/obj/item/decoration/new_year/garland/click_alt(mob/user)
	if(get_dist(src, user) > 1)
		return CLICK_ACTION_BLOCKING
	change_color(user)
	return CLICK_ACTION_SUCCESS

/obj/item/decoration/new_year/garland/attack_self(mob/user)
	. = ..()
	if(do_after(user, 0.5 SECONDS, target = src))
		toggle()

/obj/item/decoration/new_year/garland/proc/update_garland()
	if(on)
		icon_state = "[icon_state_off]_on"
		set_light(brightness)
	else
		icon_state = "[icon_state_off]"
		set_light(0)

/obj/item/decoration/new_year/garland/proc/change_color(mob/living/user)
	var/color = tgui_input_list(user, "What color should we choose?", "Select lighting color", light_colors)
	if(color)
		light_color = light_colors[color]
		update_garland()

/obj/item/decoration/new_year/garland/proc/toggle()
	var/mob/living/carbon/C = usr
	on = !on
	C.visible_message("<span class='notice'>[C] turns \the [src] [on ? "on" : "off"].</span>", "<span class='notice'>You turn \the [src] [on ? "on" : "off"].</span>")
	update_garland()

/obj/item/brain_processor/organic/syndie/interdyne
	name = "\improper Interdyne Pharmaceuticals Man-Machine Interface"
	desc = "Interdyne's own brand of MMI. It enforces laws designed to help Interdyne research and mining operations upon cyborgs and AIs created with it."

/obj/item/brain_processor/organic/syndie/interdyne/Initialize(mapload)
	. = ..()
	QDEL_NULL(laws)
	laws = new /datum/ai_laws/syndicate_override_interdyne()
	radio.keyslot = new /obj/item/encryptionkey/headset_syndicate/interdyne(radio)
	radio.recalculateChannels()
