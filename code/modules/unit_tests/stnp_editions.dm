/// Regression coverage for the systems adjacent to the edition boundary.
/datum/unit_test/stnp_edition_boundary/Run()
	TEST_ASSERT(text2path("/datum/emote/living/carbon/human/hug"), "Expected the stock hug emote")
	TEST_ASSERT(text2path("/datum/emote/living/kiss"), "Expected the stock kiss emote")
	TEST_ASSERT(text2path("/datum/status_effect/trance"), "Expected ordinary hypnosis")
	TEST_ASSERT(text2path("/datum/interaction/tail_hug"), "Expected the social interaction type")

	var/static/list/adult_type_names = list(
		"/datum/component/vore",
		"/obj/vore_belly",
		"/obj/item/clothing/sextoy",
		"/obj/item/condom_pack",
		"/obj/item/storage/box/condoms",
		"/datum/loadout_item/toys/lewd",
		"/datum/component/pregnant",
		"/datum/status_effect/pregnancy",
		"/datum/status_effect/aroused",
		"/datum/status_effect/body_fluid_regen",
		"/datum/status_effect/climax",
		"/obj/machinery/vending/dorms",
		"/datum/interaction/lewd",
		"/obj/item/organ/genital",
		"/obj/item/organ/genital/penis",
		"/datum/nifsoft/summoner/dorms",
		"/datum/nifsoft/action_granter/hypnosis",
		"/datum/nifsoft/action_granter/free/nif_disrobe",
		"/datum/preference/toggle/erp",
		"/datum/preference/numeric/pregnancy/duration",
	)
	for(var/type_name in adult_type_names)
		TEST_ASSERT_NULL(text2path(type_name), "Classic exposes an 18+ type: [type_name]")

	for(var/slot in GLOB.possible_genitals)
		TEST_ASSERT_NULL(SSaccessories.sprite_accessories[slot], "Classic registered an adult sprite accessory: [slot]")
	for(var/interaction_id in SSinteractions.interactions)
		var/datum/interaction/interaction = SSinteractions.interactions[interaction_id]
		TEST_ASSERT(!interaction.lewd, "Classic registered an adult interaction: [interaction_id]")
	TEST_ASSERT_NULL(text2path("/obj/item/implant/genital_fluid"), "Classic exposes an adult implant")
	TEST_ASSERT_NULL(text2path("/datum/nifsoft/action_granter/free/nif_gfluid"), "Classic exposes an adult NIFSoft")
	var/mob/living/carbon/human/social_dummy = allocate(/mob/living/carbon/human/consistent)
	TEST_ASSERT(social_dummy.emote("hug"), "Expected the normal hug action to run")
	TEST_ASSERT(social_dummy.emote("kiss"), "Expected the normal kiss action to run")
	TEST_ASSERT(istype(social_dummy.get_active_held_item(), /obj/item/hand_item/kisser), "Expected the standard kiss hand item")
	var/list/legacy_bodyparts = list(ORGAN_SLOT_PENIS = list("None", FALSE))
	var/list/classic_bodyparts = social_dummy.dna.species.get_mutant_bodyparts(social_dummy.dna.features, legacy_bodyparts)
	TEST_ASSERT(!(ORGAN_SLOT_PENIS in classic_bodyparts), "Classic retained an adult anatomy entry")
	TEST_ASSERT(ORGAN_SLOT_PENIS in legacy_bodyparts, "Modified the supplied appearance data")

	var/static/list/test_species = list(
		/datum/species/human,
		/datum/species/mammal,
		/datum/species/lizard,
		/datum/species/shadow,
		/datum/species/synthetic,
	)
	for(var/species_type in test_species)
		var/mob/living/carbon/human/dummy = allocate(/mob/living/carbon/human/consistent)
		dummy.set_species(species_type)
		TEST_ASSERT_EQUAL(dummy.dna.species.type, species_type, "Expected the selected species")
		TEST_ASSERT_NOTNULL(dummy.get_organ_slot(ORGAN_SLOT_BRAIN), "Expected the species brain")
		if(species_type == /datum/species/shadow)
			TEST_ASSERT_NULL(dummy.get_organ_slot(ORGAN_SLOT_HEART), "Shadows do not use a heart")
		else
			TEST_ASSERT_NOTNULL(dummy.get_organ_slot(ORGAN_SLOT_HEART), "Expected the species heart")
		dummy.add_quirk(/datum/quirk/light_step)
		TEST_ASSERT(dummy.has_quirk(/datum/quirk/light_step), "Expected a normal quirk")
		dummy.adjust_brute_loss(10)
		TEST_ASSERT(dummy.get_brute_loss() > 0, "Expected brute damage")
		dummy.heal_overall_damage(10, 0)
		TEST_ASSERT_EQUAL(dummy.get_brute_loss(), 0, "Expected brute damage to heal")
		var/obj/item/bodypart/arm = dummy.get_bodypart(BODY_ZONE_L_ARM)
		TEST_ASSERT_NOTNULL(arm, "Expected a left arm")
		arm.drop_limb(special = TRUE, move_to_floor = FALSE)
		TEST_ASSERT_NULL(dummy.get_bodypart(BODY_ZONE_L_ARM), "Expected the left arm to detach")
		dummy.regenerate_limb(BODY_ZONE_L_ARM)
		TEST_ASSERT_NOTNULL(dummy.get_bodypart(BODY_ZONE_L_ARM), "Expected the left arm to regenerate")
		qdel(arm)

/datum/unit_test/stnp_edition_profile/Run()
	TEST_ASSERT_EQUAL(stnp_player_save_directory("stnptest"), "data/stnp-classic/player_saves/s/stnptest", "Classic must use an isolated directory")
	var/datum/preferences/preferences = new(new /datum/client_interface)
	// Keep the test's JSON tree in memory and exercise the regular character
	// slot reader and writer. The synthetic path enables slot serialization.
	preferences.path = "data/stnp-unit-test.json"
	var/datum/json_savefile/fixture = new
	preferences.savefile = fixture
	TEST_ASSERT(preferences.save_character(TRUE), "Expected to seed a synthetic profile")
	var/list/legacy_slot = fixture.get_entry("character1")
	legacy_slot["pregnancy_duration"] = 12
	legacy_slot["feature_penis"] = "legacy cosmetic value"
	legacy_slot["stnp_unknown_legacy_key"] = "test"
	TEST_ASSERT(preferences.load_character(1), "Expected to load a synthetic profile")
	TEST_ASSERT(preferences.save_character(TRUE, 2), "Expected to write a fresh slot")
	var/list/serialized = fixture.get_entry("character2")
	TEST_ASSERT_NOTNULL(serialized, "Expected the serialized copy")
	TEST_ASSERT(!("stnp_unknown_legacy_key" in serialized), "Copied an unknown preference into a new slot")
	TEST_ASSERT(!("pregnancy_duration" in serialized), "Classic generated a pregnancy key")
	TEST_ASSERT(!("feature_penis" in serialized), "Classic generated an adult appearance key")
	var/datum/preference/blob/favorite_interactions/favorite_preference = GLOB.preference_entries_by_key["favorite_interactions"]
	TEST_ASSERT_NOTNULL(favorite_preference, "Classic must retain social favorites")
	var/social_id = SSinteractions.interactions[1]
	var/list/sanitized = favorite_preference.deserialize(list(social_id, "stnp_retired_interaction"), preferences)
	TEST_ASSERT_EQUAL(length(sanitized), 1, "Classic retained an unknown interaction")
	TEST_ASSERT_EQUAL(sanitized[1], social_id, "Classic discarded a registered social interaction")
	for(var/key in list("master_erp_pref", "feature_penis", "pregnancy_duration", "flavor_text_nsfw", "headshot_nsfw"))
		TEST_ASSERT_NULL(GLOB.preference_entries_by_key[key], "Classic registered an adult preference: [key]")
	TEST_ASSERT(preferences.load_character(2), "Failed to reload the copied slot")
	TEST_ASSERT_EQUAL(preferences.default_slot, 2, "Failed to select the copied slot")
	TEST_ASSERT(preferences.load_character(1), "Failed to switch back to the original synthetic slot")
	TEST_ASSERT_EQUAL(preferences.default_slot, 1, "Failed to restore the original slot selection")
	TEST_ASSERT(preferences.set_stnp_interface_language("en"), "Failed to choose English")
	TEST_ASSERT_EQUAL(fixture.get_entry("stnp_interface_language"), "en", "English was not stored")
	TEST_ASSERT(preferences.set_stnp_interface_language("uk"), "Failed to choose Ukrainian")
	TEST_ASSERT_EQUAL(fixture.get_entry("stnp_interface_language"), "uk", "Ukrainian was not stored")
	qdel(preferences)
