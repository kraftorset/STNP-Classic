
/obj/item/reagent_containers/hypospray/medipen/prospacillin
	name = "Extra height shot"
	desc = "Made to quickly treat individuals catalogued as \"manlets\" and help them reach the station's shelves."
	icon = 'modular_zzplurt/icons/obj/syringe.dmi'
	lefthand_file = 'modular_zzplurt/icons/mob/inhands/equipment/medical_lefthand.dmi'
	righthand_file = 'modular_zzplurt/icons/mob/inhands/equipment/medical_righthand.dmi'
	icon_state = "prospen"
	inhand_icon_state = "prospen"
	base_icon_state = "prospen"
	volume = 30
	amount_per_transfer_from_this = 30
	list_reagents = list(/datum/reagent/growthchem = 30)

/obj/item/reagent_containers/hypospray/medipen/prospacillin/Initialize(mapload)
	. = ..()
	if(prob(50))
		desc = "Macro haters' worst enemy"

/// Box with LEWD medipens ///
