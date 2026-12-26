/datum/bounty/item/interdyne_med/heart
	name = "Heart"
	description = "Corporate needs a few new hearts for scientific study. They will allow cybernetic ones to be submitted, but won't accept any basic cybernetics."
	reward = CARGO_CRATE_VALUE * 10
	wanted_types = list(
		/obj/item/organ/heart = TRUE,
		/obj/item/organ/heart/synth = FALSE,
		/obj/item/organ/heart/cybernetic = FALSE,
		/obj/item/organ/heart/cybernetic/tier2 = TRUE,
		/obj/item/organ/heart/cybernetic/tier3 = TRUE,
	)

/datum/bounty/item/interdyne_med/lung
	name = "Lungs"
	description = "Corporate needs a few new lungs after an unfavorable event, the details of which do not matter. Organic lungs are preferred, but cybernetic are acceptable. Basic cybernetics won't be accepted."
	reward = CARGO_CRATE_VALUE * 10
	required_count = 3
	wanted_types = list(
		/obj/item/organ/lungs = TRUE,
		/obj/item/organ/lungs/synth = FALSE,
		/obj/item/organ/lungs/cybernetic = FALSE,
		/obj/item/organ/lungs/cybernetic/tier2 = TRUE,
		/obj/item/organ/lungs/cybernetic/tier3 = TRUE,
	)

/datum/bounty/item/interdyne_med/appendix
	name = "Appendix"
	description = "Some executives at a... cooperative company need a brand new appendix, get one and they'll pay."
	reward = CARGO_CRATE_VALUE * 5
	wanted_types = list(/obj/item/organ/appendix = TRUE)

/datum/bounty/item/interdyne_med/ears
	name = "Ears"
	description = "After a chemical incident at Interdyne Vessel 29 left them deaf, new ears need to be provided. Cybernetic ones are fine, but basic cybernetics will not be accepted."
	reward = CARGO_CRATE_VALUE * 10
	required_count = 3
	wanted_types = list(
		/obj/item/organ/ears = TRUE,
		/obj/item/organ/ears/synth = FALSE,
		/obj/item/organ/ears/cybernetic = FALSE,
		/obj/item/organ/ears/cybernetic/upgraded = TRUE,
		/obj/item/organ/ears/cybernetic/whisper = TRUE,
		/obj/item/organ/ears/cybernetic/xray = TRUE,
	)

/datum/bounty/item/interdyne_med/liver
	name = "Livers"
	description = "One of our facilities has recently been overwhelmed by many patients with liver failure. Send some organic ones preferably, but cybernetic ones will do. Basic cybernetics will not be accepted."
	reward = CARGO_CRATE_VALUE * 5
	required_count = 3
	wanted_types = list(
		/obj/item/organ/liver = TRUE,
		/obj/item/organ/liver/synth = FALSE,
		/obj/item/organ/liver/cybernetic = FALSE,
		/obj/item/organ/liver/cybernetic/tier2 = TRUE,
		/obj/item/organ/liver/cybernetic/tier3 = TRUE,
	)

/datum/bounty/item/interdyne_med/eye
	name = "Organic Eyes"
	description = "A leading researcher upon IPMV-113 ran out of corpses with organic eyes... Just supply them more, I'll spare you from the details. Cybernetics will not be accepted."
	reward = CARGO_CRATE_VALUE * 10
	required_count = 3
	wanted_types = list(
		/obj/item/organ/eyes = TRUE,
		/obj/item/organ/eyes/synth = FALSE,
		/obj/item/organ/eyes/robotic = FALSE,
	)

/datum/bounty/item/interdyne_med/tongue
	name = "Tongues"
	description = "IPMV-25 recently played a dare based game and decided to be stupid with sulfuric acid. They need some new tongues, so send some if you can. Synthetic tongues will not be accepted."
	reward = CARGO_CRATE_VALUE * 10
	required_count = 3
	wanted_types = list(
		/obj/item/organ/tongue = TRUE,
		/obj/item/organ/tongue/synth = FALSE,
	)

/datum/bounty/item/interdyne_med/lizard_tail
	name = "Lizard Tail"
	description = "A recent near fatal accident happened in a partner company, the patient needs a lizard tail. Supply it and we'll make it worth your while."
	reward = CARGO_CRATE_VALUE * 6
	wanted_types = list(/obj/item/organ/tail/lizard = TRUE)

/datum/bounty/item/interdyne_med/cat_tail
	name = "Cat Tail"
	description = "Due to a mixture of alcohol, unethical thoughts, and questioning if felinids are just humans with cat ears, one of our staff has lost their tail. Send a new cat tail ASAP."
	reward = CARGO_CRATE_VALUE * 6
	wanted_types = list(/obj/item/organ/tail/cat = TRUE)

/datum/bounty/item/interdyne_med/chainsaw
	name = "Chainsaw"
	description = "Doctor Izazel on IPMV-2201 wants a chainsaw for... nevermind, just send one and they'll pay handsomely."
	reward = CARGO_CRATE_VALUE * 5
	wanted_types = list(/obj/item/chainsaw = TRUE)

/datum/bounty/item/interdyne_med/surgerycomp
	name = "Surgery Computer"
	description = "After a recent freak accident with bombs and alcohol, one of our surgical computers went full fubar. Send us one and you'll be paid nicely."
	reward = CARGO_CRATE_VALUE * 12
	wanted_types = list(/obj/machinery/computer/operating = TRUE)

/datum/bounty/item/interdyne_med/surgerytable
	name = "Operating Table"
	description = "After a recent influx of infected crew members, we've seen that masks just aren't cutting it alone. Silver operating tables might just do the trick though, send us one to use."
	reward = CARGO_CRATE_VALUE * 6
	wanted_types = list(/obj/structure/table/optable = TRUE)

/datum/bounty/item/interdyne_slime
	reward = CARGO_CRATE_VALUE * 6

/datum/bounty/item/interdyne_slime/New()
	..()
	description = "Our science leads are looking for [name]. A bounty has been offered for finding it, good luck."
	reward += rand(0, 4) * 500

/datum/bounty/item/interdyne_slime/green
	name = "Green Slime Extract"
	wanted_types = list(/obj/item/slime_extract/green = TRUE)

/datum/bounty/item/interdyne_slime/pink
	name = "Pink Slime Extract"
	wanted_types = list(/obj/item/slime_extract/pink = TRUE)

/datum/bounty/item/interdyne_slime/gold
	name = "Gold Slime Extract"
	wanted_types = list(/obj/item/slime_extract/gold = TRUE)

/datum/bounty/item/interdyne_slime/oil
	name = "Oil Slime Extract"
	wanted_types = list(/obj/item/slime_extract/oil = TRUE)

/datum/bounty/item/interdyne_slime/black
	name = "Black Slime Extract"
	wanted_types = list(/obj/item/slime_extract/black = TRUE)

/datum/bounty/item/interdyne_slime/lightpink
	name = "Light Pink Slime Extract"
	wanted_types = list(/obj/item/slime_extract/lightpink = TRUE)

/datum/bounty/item/interdyne_slime/adamantine
	name = "Adamantine Slime Extract"
	wanted_types = list(/obj/item/slime_extract/adamantine = TRUE)

/datum/bounty/item/interdyne_slime/rainbow
	name = "Rainbow Slime Extract"
	wanted_types = list(/obj/item/slime_extract/rainbow = TRUE)

/// You may be asking why we need copies of /datum/bounty/reagent, its because the main system is looking for SUBTYPES of reagent, and I want to avoid the system accidentally giving NT, Interdyne bounties.

/datum/bounty/interdyne_reagent
	/// How much of a reagent is needed complete the bounty.
	var/required_volume = 10
	/// How much the player has shipped in the bounty.
	var/shipped_volume = 0
	/// Which reagent is required for the bounty's completion.
	var/datum/reagent/wanted_reagent

/datum/bounty/interdyne_reagent/can_claim()
	return shipped_volume >= required_volume

/datum/bounty/interdyne_reagent/applies_to(obj/shipped)
	if(!is_reagent_container(shipped))
		return FALSE
	if(!shipped.reagents || !shipped.reagents.has_reagent(wanted_reagent.type))
		return FALSE
	if(shipped.flags_1 & HOLOGRAM_1)
		return FALSE
	return shipped_volume < required_volume

/datum/bounty/interdyne_reagent/ship(obj/shipped)
	if(!applies_to(shipped))
		return FALSE
	shipped_volume += shipped.reagents.get_reagent_amount(wanted_reagent.type)
	if(shipped_volume > required_volume)
		shipped_volume = required_volume
	return TRUE

/datum/bounty/interdyne_reagent/simple_drink
	name = "Simple Drink"
	reward = CARGO_CRATE_VALUE * 3

/datum/bounty/interdyne_reagent/simple_drink/New()
	// Don't worry about making this comprehensive. It doesn't matter if some drinks are skipped.
	var/static/list/possible_reagents = list(
		/datum/reagent/consumable/ethanol/antifreeze,
		/datum/reagent/consumable/ethanol/andalusia,
		/datum/reagent/consumable/tea/arnold_palmer,
		/datum/reagent/consumable/ethanol/b52,
		/datum/reagent/consumable/ethanol/bananahonk,
		/datum/reagent/consumable/ethanol/beepsky_smash,
		/datum/reagent/consumable/ethanol/between_the_sheets,
		/datum/reagent/consumable/ethanol/bilk,
		/datum/reagent/consumable/ethanol/black_russian,
		/datum/reagent/consumable/ethanol/bloody_mary,
		/datum/reagent/consumable/ethanol/brave_bull,
		/datum/reagent/consumable/ethanol/martini,
		/datum/reagent/consumable/ethanol/cuba_libre,
		/datum/reagent/consumable/ethanol/eggnog,
		/datum/reagent/consumable/ethanol/erikasurprise,
		/datum/reagent/consumable/ethanol/ginfizz,
		/datum/reagent/consumable/ethanol/gintonic,
		/datum/reagent/consumable/ethanol/grappa,
		/datum/reagent/consumable/ethanol/grog,
		/datum/reagent/consumable/ethanol/hooch,
		/datum/reagent/consumable/ethanol/iced_beer,
		/datum/reagent/consumable/ethanol/irishcarbomb,
		/datum/reagent/consumable/ethanol/manhattan,
		/datum/reagent/consumable/ethanol/margarita,
		/datum/reagent/consumable/ethanol/gargle_blaster,
		/datum/reagent/consumable/ethanol/rum_coke,
		/datum/reagent/consumable/ethanol/screwdrivercocktail,
		/datum/reagent/consumable/ethanol/snowwhite,
		/datum/reagent/consumable/soy_latte,
		/datum/reagent/consumable/cafe_latte,
		/datum/reagent/consumable/ethanol/syndicatebomb,
		/datum/reagent/consumable/ethanol/tequila_sunrise,
		/datum/reagent/consumable/ethanol/manly_dorf,\
		/datum/reagent/consumable/ethanol/thirteenloko,\
		/datum/reagent/consumable/triple_citrus,\
		/datum/reagent/consumable/ethanol/vodkamartini,\
		/datum/reagent/consumable/ethanol/whiskeysoda,
		/datum/reagent/consumable/ethanol/beer/green,
		/datum/reagent/consumable/ethanol/demonsblood,
		/datum/reagent/consumable/ethanol/crevice_spike,
		/datum/reagent/consumable/ethanol/singulo,
		/datum/reagent/consumable/ethanol/whiskey_sour,
	)

	var/reagent_type = pick(possible_reagents)
	wanted_reagent = new reagent_type
	name = wanted_reagent.name
	description = "I'll be real, corporate is thirsty! Send a shipment of [name] to corporate to quench the company's thirst."
	reward += rand(0, 2) * 500

/datum/bounty/interdyne_reagent/complex_drink
	name = "Complex Drink"
	reward = CARGO_CRATE_VALUE * 8

/datum/bounty/interdyne_reagent/complex_drink/New()
	// Don't worry about making this comprehensive. It doesn't matter if some drinks are skipped.
	var/static/list/possible_reagents = list(
		/datum/reagent/consumable/ethanol/atomicbomb,
		/datum/reagent/consumable/ethanol/bacchus_blessing,
		/datum/reagent/consumable/ethanol/bastion_bourbon,
		/datum/reagent/consumable/ethanol/booger,
		/datum/reagent/consumable/ethanol/hippies_delight,
		/datum/reagent/consumable/ethanol/drunkenblumpkin,
		/datum/reagent/consumable/ethanol/fetching_fizz,
		/datum/reagent/consumable/ethanol/goldschlager,
		/datum/reagent/consumable/ethanol/manhattan_proj,
		/datum/reagent/consumable/ethanol/narsour,
		/datum/reagent/consumable/ethanol/neurotoxin,
		/datum/reagent/consumable/ethanol/patron,
		/datum/reagent/consumable/ethanol/quadruple_sec,
		/datum/reagent/consumable/bluecherryshake,
		/datum/reagent/consumable/doctor_delight,
		/datum/reagent/consumable/ethanol/silencer,
		/datum/reagent/consumable/ethanol/peppermint_patty,
		/datum/reagent/consumable/ethanol/aloe,
		/datum/reagent/consumable/pumpkin_latte,
	)

	var/reagent_type = pick(possible_reagents)
	wanted_reagent = new reagent_type
	name = wanted_reagent.name
	description = "Upper level staff want some more complex drinks, and this request must be fulfilled. Ship a container of [name] and you will be rewarded."
	reward += rand(0, 4) * 500

/datum/bounty/interdyne_reagent/chemical_simple
	name = "Simple Chemical"
	reward = CARGO_CRATE_VALUE * 8
	required_volume = 30

/datum/bounty/interdyne_reagent/chemical_simple/New()
	// Chemicals that can be mixed by a single skilled Chemist.
	var/static/list/possible_reagents = list(
		/datum/reagent/medicine/leporazine,
		/datum/reagent/medicine/mine_salve,
		/datum/reagent/medicine/c2/convermol,
		/datum/reagent/medicine/ephedrine,
		/datum/reagent/medicine/diphenhydramine,
		/datum/reagent/drug/space_drugs,
		/datum/reagent/drug/blastoff,
		/datum/reagent/gunpowder,
		/datum/reagent/napalm,
		/datum/reagent/firefighting_foam,
		/datum/reagent/consumable/mayonnaise,
		/datum/reagent/toxin/itching_powder,
		/datum/reagent/toxin/cyanide,
		/datum/reagent/toxin/heparin,
		/datum/reagent/medicine/pen_acid,
		/datum/reagent/medicine/atropine,
		/datum/reagent/drug/aranesp,
		/datum/reagent/drug/krokodil,
		/datum/reagent/drug/methamphetamine,
		/datum/reagent/teslium,
		/datum/reagent/toxin/anacea,
		/datum/reagent/pax,
	)

	var/reagent_type = pick(possible_reagents)
	wanted_reagent = new reagent_type
	name = wanted_reagent.name
	description = "A hospital is in desperate need of the chemical [name]. Ship a container of it to be rewarded."
	reward += rand(0, 4) * 500 //4000 to 6000 credits

/datum/bounty/interdyne_reagent/chemical_complex
	name = "Rare Chemical"
	reward = CARGO_CRATE_VALUE * 12
	required_volume = 20

/datum/bounty/interdyne_reagent/chemical_complex/New()
	// Reagents that require interaction with multiple departments or are a pain to mix. Lower required_volume since acquiring 30u of some is unrealistic
	var/static/list/possible_reagents = list(
		/datum/reagent/medicine/pyroxadone,
		/datum/reagent/medicine/rezadone,
		/datum/reagent/medicine/regen_jelly,
		/datum/reagent/drug/bath_salts,
		/datum/reagent/hair_dye,
		/datum/reagent/consumable/honey,
		/datum/reagent/consumable/frostoil,
		/datum/reagent/toxin/slimejelly,
		/datum/reagent/teslium/energized_jelly,
		/datum/reagent/toxin/mimesbane,
		/datum/reagent/medicine/strange_reagent,
		/datum/reagent/nitroglycerin,
		/datum/reagent/medicine/rezadone,
		/datum/reagent/toxin/zombiepowder,
		/datum/reagent/toxin/ghoulpowder,
		/datum/reagent/mulligan,
	)

	var/reagent_type = pick(possible_reagents)
	wanted_reagent = new reagent_type
	name = wanted_reagent.name
	description = "A hospital is in need of a rare chemical, [name]. Ship a container of it to be rewarded."
	reward += (rand(0, 5) * (PAYCHECK_COMMAND * 7.5)) //6000 to 9750 credits

/datum/bounty/interdyne_pill
	/// quantity of the pills needed, this value acts as minimum, gets randomized on new()
	var/required_amount = 80
	/// counter for pills sent
	var/shipped_amount = 0
	/// reagent requested
	var/datum/reagent/wanted_reagent
	/// minimum volume of chemical needed, gets randomized on new()
	var/wanted_vol = 30

/datum/bounty/interdyne_pill/can_claim()
	return shipped_amount >= required_amount

/datum/bounty/interdyne_pill/applies_to(obj/shipped)
	if(!istype(shipped, /obj/item/reagent_containers/applicator/pill))
		return FALSE
	if(can_claim() || (shipped.flags_1 & HOLOGRAM_1) || !shipped.reagents)
		return FALSE
	return shipped.reagents.get_reagent_amount(wanted_reagent.type) >= wanted_vol

/datum/bounty/interdyne_pill/ship(obj/shipped)
	if(!applies_to(shipped))
		return FALSE
	shipped_amount += 1
	if(shipped_amount > required_amount)
		shipped_amount = required_amount
	return TRUE

/datum/bounty/interdyne_pill/simple_pill
	name = "Simple Pill"
	reward = CARGO_CRATE_VALUE * 20

/datum/bounty/interdyne_pill/simple_pill/New()
	//reagent that are possible to be chem factory'd
	var/static/list/possible_reagents = list(\
		/datum/reagent/medicine/spaceacillin,\
		/datum/reagent/medicine/c2/synthflesh,\
		/datum/reagent/medicine/pen_acid,\
		/datum/reagent/medicine/atropine,\
		/datum/reagent/medicine/cryoxadone,\
		/datum/reagent/medicine/salbutamol,\
		/datum/reagent/medicine/c2/hercuri,\
		/datum/reagent/medicine/c2/probital,\
		/datum/reagent/drug/methamphetamine,\
		/datum/reagent/nitrous_oxide,\
		/datum/reagent/barbers_aid,\
		/datum/reagent/pax,\
		/datum/reagent/flash_powder,\
		/datum/reagent/phlogiston,\
		/datum/reagent/firefighting_foam)

	var/datum/reagent/reagent_type = pick(possible_reagents)
	wanted_reagent = new reagent_type
	name = "[wanted_reagent.name] pills"
	required_amount += rand(1,60)
	wanted_vol += rand(1,20)
	description = "Special Request from someone out of your paygrade, they need [required_amount] of [name] containing at least [wanted_vol] each. Place loose pills on the bounty pad. You can submit them in batches."
	reward += rand(1, 5) * (CARGO_CRATE_VALUE * 6)

/datum/bounty/interdyne_reagent/get_total()
	return shipped_volume

/datum/bounty/interdyne_reagent/get_max()
	return required_volume

/datum/bounty/interdyne_reagent/print_required()
	return "[shipped_volume]/[required_volume]"

/datum/bounty/interdyne_pill/get_total()
	return shipped_amount

/datum/bounty/interdyne_pill/get_max()
	return required_amount

/datum/bounty/interdyne_pill/print_required()
	return "[shipped_amount]/[required_amount]"

/datum/id_trim/interdyne/get_random_bounty_type(input_bounty_type)
	if(input_bounty_type == CIV_JOB_BASIC)
		return ..()
	return pick(subtypesof(/datum/bounty/item/interdyne_med) + subtypesof(/datum/bounty/item/interdyne_slime) + list(
		/datum/bounty/interdyne_pill/simple_pill,
		/datum/bounty/interdyne_reagent/chemical_simple,
		/datum/bounty/interdyne_reagent/chemical_complex,
	))

/datum/id_trim/interdyne/shaftminer/get_random_bounty_type(input_bounty_type)
	if(input_bounty_type == CIV_JOB_BASIC)
		return ..()
	return pick(subtypesof(/datum/bounty/item/mining) + subtypesof(/datum/bounty/item/interdyne_mining))

// Frontier equipment contracts adapted from BeeStation mining and science.
// Separate pools keep these out of station-wide NT bounties.
/datum/bounty/item/interdyne_mining/bow
	name = "Frontier Archery Trial"
	description = "The survey team needs a quiet hunting tool. Send one ashen bow crafted from bone and sinew."
	reward = CARGO_CRATE_VALUE * 10
	wanted_types = list(
		/obj/item/gun/ballistic/bow/tribalbow/ashen = TRUE,
		/obj/item/gun/ballistic/bow/ashenbow = TRUE,
	)

/datum/bounty/item/interdyne_mining/axe
	name = "Rescue Cache"
	description = "A rescue crew lost its equipment in an ash storm. Send one bone axe for the replacement cache."
	reward = CARGO_CRATE_VALUE * 10
	wanted_types = list(/obj/item/fireaxe/boneaxe = TRUE)

/datum/bounty/item/interdyne_mining/drill
	name = "Core Sampling"
	description = "Our prospectors need a handheld diamond mining drill for a deep core survey."
	reward = CARGO_CRATE_VALUE * 15
	wanted_types = list(/obj/item/pickaxe/drill/diamonddrill = TRUE)

/datum/bounty/item/interdyne_med/cryostasis
	name = "Cold Chain"
	description = "The orbital laboratory needs a cryostasis beaker for unstable samples. Send one empty beaker."
	reward = CARGO_CRATE_VALUE * 6
	wanted_types = list(/obj/item/reagent_containers/cup/beaker/noreact = TRUE)

/datum/bounty/item/interdyne_med/cryostasis/applies_to(obj/shipped)
	return ..() && !shipped.reagents?.total_volume

/datum/bounty/item/interdyne_med/bluespace_syringe
	name = "Field Sampling"
	description = "Supply the mobile lab with an empty bluespace syringe for the next sampling run."
	reward = CARGO_CRATE_VALUE * 6
	wanted_types = list(/obj/item/reagent_containers/syringe/bluespace = TRUE)

/datum/bounty/item/interdyne_med/bluespace_syringe/applies_to(obj/shipped)
	return ..() && !shipped.reagents?.total_volume
