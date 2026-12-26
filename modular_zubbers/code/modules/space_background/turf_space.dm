#define SPACE_TEXT num2text(rand(1,25))

/turf/closed/wall/space
	icon_state = "0"
	icon = 'modular_zubbers/icons/space/space.dmi'

/turf/closed/wall/space/Initialize(mapload)
	. = ..()
	icon_state = SPACE_TEXT

/turf/open/floor/holofloor/space/Initialize(mapload)
	icon = 'modular_zubbers/icons/space/space.dmi'
	icon_state = SPACE_TEXT
	. = ..()

/turf/open/space
	icon = 'modular_zubbers/icons/space/space.dmi'

/turf/open/space/Initialize(mapload)
	. = ..()
	// Keep the same seeded draw without converting a number to text on every space turf.
	var/static/list/space_states = list("1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25")
	icon_state = space_states[rand(1, 25)]

/turf/open/floor/fakespace
	icon_state = "0"
	icon = 'modular_zubbers/icons/space/space.dmi'

/turf/open/floor/fakespace/Initialize(mapload)
	. = ..()
	icon_state = SPACE_TEXT

#undef SPACE_TEXT
