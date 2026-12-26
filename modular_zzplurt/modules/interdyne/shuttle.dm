/datum/map_template/shuttle/ruin/interdyne_cargo
	prefix = "_maps/shuttles/nova/"
	suffix = "interdyne_cargo"
	name = "Interdyne Cargo Shuttle"

/obj/machinery/computer/shuttle/interdyne_cargo
	name = "Interdyne Cargo Shuttle Console"
	desc = "Used to control the Interdyne cargo shuttle."
	circuit = /obj/item/circuitboard/computer/interdyne_cargo
	shuttleId = "interdyne_cargo"
	icon_screen = "syndishuttle"
	icon_keyboard = "syndie_key"
	possible_destinations = "interdyne_cargo_home;interdyne_cargo_away"

/obj/item/circuitboard/computer/interdyne_cargo
	name = "Interdyne Shuttle Control (Computer Board)"
	build_path = /obj/machinery/computer/shuttle/interdyne_cargo

/obj/item/shuttle_remote/interdyne
	name = "Interdyne Cargo Shuttle Remote"
	shuttle_away_id = "interdyne_cargo_away"
	shuttle_home_id = "interdyne_cargo_home"
