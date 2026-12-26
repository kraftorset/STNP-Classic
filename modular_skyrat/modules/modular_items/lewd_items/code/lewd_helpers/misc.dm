/*
*	Looping sound for vibrating stuff
*/

/datum/looping_sound/lewd/vibrator
	start_sound = 'modular_skyrat/modules/modular_items/lewd_items/sounds/bzzz-loop-1.ogg'
	start_length = 1
	mid_sounds = 'modular_skyrat/modules/modular_items/lewd_items/sounds/bzzz-loop-1.ogg'
	mid_length = 1
	end_sound = 'modular_skyrat/modules/modular_items/lewd_items/sounds/bzzz-loop-1.ogg'
	falloff_distance = 1
	falloff_exponent = 5
	extra_range = SILENCED_SOUND_EXTRARANGE
	ignore_walls = FALSE

/datum/looping_sound/lewd/vibrator/low
	volume = 80

/datum/looping_sound/lewd/vibrator/medium
	volume = 90

/datum/looping_sound/lewd/vibrator/high
	volume = 100

/// Used to add a cum decal to the floor while transferring viruses and DNA to it
