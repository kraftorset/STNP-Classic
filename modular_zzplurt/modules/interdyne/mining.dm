/obj/structure/ore_box/boulder_collector //We want this to automatically grab boulders and desync them from the bluespace boulder grabbers
	name = "BSC Refinery Box"
	desc = "An improvement on the normal boxes drudged around by miners, The \"Boulder Storage Collector\" is capable of automatically picking up and safely storing ores or boulders in a set direction once established."
	icon = 'modular_zzplurt/modules/interdyne/icons/ghost_mining/icons/mining.dmi'
	icon_state = "orebox"
	resistance_flags = FIRE_PROOF|LAVA_PROOF
	/// The current direction of `input_turf`, in relation to the orebox.
	var/input_dir = NORTH
	/// The turf the orebox listens to for items to pick up. Calls the `pickup_item()` proc.
	var/turf/input_turf = null
	/// Determines if this orebox needs to pick up items yet
	var/needs_item_input = FALSE

/obj/structure/ore_box/boulder_collector/dump_box_contents()
	var/drop = drop_location()
	for(var/obj/item/weapon in src)
		weapon.forceMove(drop)

/obj/structure/ore_box/boulder_collector/proc/register_input_turf()
	input_turf = get_step(src, input_dir)
	if(input_turf) // make sure there is actually a turf
		RegisterSignals(input_turf, list(COMSIG_ATOM_AFTER_SUCCESSFUL_INITIALIZED_ON, COMSIG_ATOM_ENTERED), PROC_REF(pickup_item))

/obj/structure/ore_box/boulder_collector/proc/unregister_input_turf()
	if(input_turf)
		UnregisterSignal(input_turf, list(COMSIG_ATOM_ENTERED, COMSIG_ATOM_AFTER_SUCCESSFUL_INITIALIZED_ON))

/obj/structure/ore_box/boulder_collector/Moved(atom/old_loc, movement_dir, forced, list/old_locs, momentum_change = TRUE)
	. = ..()
	if(!needs_item_input || !anchored)
		return
	unregister_input_turf()
	register_input_turf()

/obj/structure/ore_box/boulder_collector/click_alt(mob/living/user)
	input_dir = turn(input_dir, -90)
	to_chat(user, span_notice("You change [src]'s I/O settings, setting the input to [dir2text(input_dir)]."))
	unregister_input_turf() // someone just rotated the input directions, unregister the old turf
	register_input_turf() // register the new one
	update_appearance(UPDATE_OVERLAYS)
	return CLICK_ACTION_SUCCESS

/obj/structure/ore_box/boulder_collector/update_overlays()
	. = ..()
	if(anchored == FALSE)
		return
	var/image/ore_input = image(icon='icons/obj/doors/airlocks/station/overlays.dmi', icon_state="unres_[input_dir]")

	switch(input_dir)
		if(NORTH)
			ore_input.pixel_y = 32
		if(SOUTH)
			ore_input.pixel_y = -32
		if(EAST)
			ore_input.pixel_x = 32
		if(WEST)
			ore_input.pixel_x = -32

	ore_input.color = COLOR_MODERATE_BLUE
	var/mutable_appearance/light_in = emissive_appearance(ore_input.icon, ore_input.icon_state, offset_spokesman = src, alpha = ore_input.alpha)
	light_in.pixel_y = ore_input.pixel_y
	light_in.pixel_x = ore_input.pixel_x
	. += ore_input
	. += light_in

/obj/structure/ore_box/boulder_collector/wrench_act(mob/living/user, obj/item/tool)
	. = ..()
	if(default_unfasten_wrench(user, tool))
		update_appearance()
	return ITEM_INTERACT_SUCCESS

/obj/structure/ore_box/boulder_collector/can_be_unfasten_wrench(mob/user, silent)
	if(!(isfloorturf(loc) || isindestructiblefloor(loc) || ismiscturf(loc)) && !anchored)
		to_chat(user, span_warning("[src] needs to be on the ground to be secured!"))
		return FAILED_UNFASTEN
	return SUCCESSFUL_UNFASTEN

/obj/structure/ore_box/boulder_collector/default_unfasten_wrench(mob/user, obj/item/wrench, time)
	. = ..()
	if(. != SUCCESSFUL_UNFASTEN)
		return
	if(anchored)
		register_input_turf() // someone just wrenched us down, re-register the turf
		needs_item_input = TRUE
	else
		unregister_input_turf() // someone just un-wrenched us, unregister the turf
		needs_item_input = FALSE

/obj/structure/ore_box/boulder_collector/proc/pickup_item(datum/source, atom/movable/target_boulder, atom/old_loc, list/atom/old_locs)
	SIGNAL_HANDLER

	if(QDELETED(target_boulder))
		return

	if(istype(target_boulder, /obj/item/boulder))
		target_boulder.forceMove(src)

/obj/structure/ore_box/boulder_collector/Destroy()
	unregister_input_turf()
	return ..()

/obj/structure/ore_box/boulder_collector/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(istype(tool, /obj/item/boulder))
		user.transferItemToLoc(tool, src)
		return ITEM_INTERACT_SUCCESS
	return ..()

/obj/machinery/computer/order_console/mining/interdyne
	order_categories = list(CATEGORY_MINING, CATEGORY_CONSUMABLES, CATEGORY_TOYS_DRONE, CATEGORY_PKA, "Interdyne")

/obj/machinery/computer/order_console/mining/interdyne/Initialize(mapload)
	. = ..()
	RemoveElement(/datum/element/voucher_redeemer, /obj/item/mining_voucher, /datum/voucher_set/mining)
	AddElement(/datum/element/voucher_redeemer/interdyne, /obj/item/mining_voucher, /datum/voucher_set/mining)

/datum/element/voucher_redeemer/interdyne/generate_sets()
	..()
	qdel(set_instances[/datum/voucher_set/mining/minebot_kit::name])
	set_instances[/datum/voucher_set/mining/minebot_kit::name] = new /datum/voucher_set/interdyne/minebot_kit

/datum/voucher_set/interdyne/minebot_kit
	name = "Minebot Kit"
	description = "Contains a little minebot companion that helps you in storing ore and hunting wildlife. Also comes with an upgraded industrial welding tool (80u), a welding mask and a KA modkit that allows shots to pass through the minebot."
	icon = 'icons/mob/silicon/aibots.dmi'
	icon_state = "mining_drone"
	set_items = list(
		/mob/living/basic/mining_drone/interdyne,
		/obj/item/weldingtool/hugetank,
		/obj/item/clothing/head/utility/welding,
		/obj/item/borg/upgrade/modkit/minebot_passthrough,
	)

/datum/orderable_item/interdyne
	category_index = "Interdyne"

/datum/orderable_item/interdyne/adv_plasmacutter
	purchase_path = /obj/item/gun/energy/plasmacutter/adv
	cost_per_order = 500

/datum/orderable_item/interdyne/mining_AoE
	purchase_path = /obj/item/borg/upgrade/modkit/cooldown/aoe/turfs
	cost_per_order = 750

/datum/orderable_item/interdyne/night_vision_health_meson
	purchase_path = /obj/item/clothing/glasses/hud/health/night/meson
	cost_per_order = 2000

/datum/orderable_item/interdyne/prescription_meson
	purchase_path = /obj/item/clothing/glasses/meson/prescription
	cost_per_order = 325
