/datum/mod_theme/interdyne/nerfed
	armor_type = /datum/armor/mod_theme_interdyne/nerfed
	slowdown_deployed = 0.25

/obj/item/mod/control/pre_equipped/interdyne/nerfed
	theme = /datum/mod_theme/interdyne/nerfed
	starting_frequency = MODLINK_FREQ_SYNDICATE
	applied_cell = /obj/item/stock_parts/power_store/cell/super
	applied_modules = list(
		/obj/item/mod/module/defibrillator,
		/obj/item/mod/module/injector,
		/obj/item/mod/module/surgical_processor/preloaded,
		/obj/item/mod/module/storage/large_capacity,
		/obj/item/mod/module/tether,
		/obj/item/mod/module/thread_ripper,
	)

/obj/machinery/suit_storage_unit/interdyne/nerfed
	mask_type = /obj/item/clothing/mask/primitive_catgirl_greyscale_gaiter/interdyne
	storage_type = /obj/item/tank/internals/oxygen
	mod_type = /obj/item/mod/control/pre_equipped/interdyne/nerfed
