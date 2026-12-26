/datum/map_template/ruin/lavaland/interdyne
	name = "Interdyne Pharmaceutics Frontier Base 3c76928"
	id = "interdyne-base"
	description = "A planetside Interdyne research facility developing biological weapons; it is closely guarded by an elite team of agents."
	prefix = "_maps/RandomRuins/LavaRuins/fluffy/"
	suffix = "lavaland_interdyne_base_ff.dmm"
	allow_duplicates = FALSE
	always_place = TRUE

/turf/open/floor/plating/reinforced/lavaland
	initial_gas_mix = LAVALAND_DEFAULT_ATMOS

/turf/open/floor/engine/hull/reinforced/lavaland
	initial_gas_mix = LAVALAND_DEFAULT_ATMOS

/area/ruin/interdyne_planetary_base // used as parent type and for turret control
	name = "Interdyne Pharmaceuticals Spinward Sector Base"
	icon = 'icons/area/areas_centcom.dmi'
	icon_state = "syndie-control"
	ambience_index = AMBIENCE_DANGER
	ambient_buzz = 'sound/ambience/lavaland/magma.ogg'
	area_flags = BLOBS_ALLOWED

/area/ruin/interdyne_planetary_base/cargo
	name = "Interdyne Cargo Bay"
	icon = 'icons/area/areas_station.dmi'
	icon_state = "mining"

/area/ruin/interdyne_planetary_base/main
	name = "Interdyne Main Hall"
	icon = 'icons/area/areas_station.dmi'
	icon_state = "hall"

/area/ruin/interdyne_planetary_base/main/vault
	name = "Interdyne Vault"
	icon = 'icons/area/areas_centcom.dmi'
	icon_state = "syndie-control"

/area/ruin/interdyne_planetary_base/main/dorms
	name = "Interdyne Dormitories"
	icon_state = "crew_quarters"

/area/ruin/interdyne_planetary_base/med
	name = "Interdyne Medical Wing"
	icon = 'icons/area/areas_station.dmi'
	icon_state = "medbay"
	ambience_index = AMBIENCE_MEDICAL

/area/ruin/interdyne_planetary_base/science
	name = "Interdyne Science Wing"
	icon = 'icons/area/areas_station.dmi'
	icon_state = "science"

/area/ruin/interdyne_planetary_base/serv
	name = "Interdyne Service Wing"
	icon = 'icons/area/areas_station.dmi'
	icon_state = "hall_service"

/area/ruin/interdyne_planetary_base/serv/rstrm
	name = "Interdyne Unisex Restrooms"
	icon_state = "toilet"
