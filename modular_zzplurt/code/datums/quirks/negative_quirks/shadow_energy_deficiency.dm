/datum/quirk/shadow_energy_deficiency
	name = "Shadow Energy Deficiency"
	desc = "Darkness restores 40% less brute and burn damage. Light still hurts just as much."
	icon = FA_ICON_MOON
	value = -4
	hardcore_value = 4
	mob_trait = TRAIT_SHADOW_ENERGY_DEFICIENCY
	gain_text = span_warning("The shadows feel less soothing.")
	lose_text = span_notice("You can draw fully on the darkness again.")
	medical_record_text = "Patient recovers more slowly in darkness after physical injury or burns."

/datum/quirk/shadow_energy_deficiency/is_species_appropriate(datum/species/mob_species)
	// Preferences pass a type path. Nightmares share shadow limbs but are a separate species.
	return mob_species == /datum/species/shadow && ..()
