// STNP adaptation of FluffySTG interdyne_ds2_improved (49c054dd06).
/obj/machinery/suit_storage_unit/syndicate/elite_admiral
	mod_type = /obj/item/mod/control/pre_equipped/traitor_elite

/obj/item/brain_processor/positronic/syndie/ds2
	desc = "A positronic brain bearing a Cybersun Industries stamp."
	posibrain_job_path = /datum/job/ds2

/obj/item/brain_processor/positronic/syndie/ds2/Initialize(mapload, autoping = TRUE)
	. = ..()
	laws = new /datum/ai_laws/syndicate_override_ds2()
	radio.keyslot = new /obj/item/encryptionkey/headset_syndicate/cybersun(radio)
	radio.recalculateChannels()
	radio.set_on(FALSE)

/obj/machinery/piratepad/syndiepad/ds2
	name = "DS-2 export pad"

/datum/techweb/ds2
	id = "CYBERSUN"
	organization = "Cybersun Industries"
	should_generate_points = TRUE

/datum/techweb/ds2/New()
	. = ..()
	research_node(/datum/techweb_node/oldstation_surgery, TRUE, TRUE, FALSE)

/obj/item/circuitboard/machine/rdserver/ds2
	name = "Cybersun R&D Server board"
	build_path = /obj/machinery/rnd/server/ds2
	req_components = list(
		/obj/item/stack/cable_coil = 2,
		/datum/stock_part/scanning_module = 4,
	)

/obj/machinery/rnd/server/ds2
	name = "Cybersun R&D Server"
	circuit = /obj/item/circuitboard/machine/rdserver/ds2
	req_access = list(ACCESS_SYNDICATE)

/obj/machinery/rnd/server/ds2/Initialize(mapload)
	stored_research = locate(/datum/techweb/ds2) in SSresearch.techwebs
	return ..()

/obj/item/circuitboard/computer/rdconsole/ds2
	name = "Cybersun R&D Console"
	build_path = /obj/machinery/computer/rdconsole/ds2

/obj/machinery/computer/rdconsole/ds2
	name = "Cybersun R&D Console"
	circuit = /obj/item/circuitboard/computer/rdconsole/ds2
	req_access = list(ACCESS_SYNDICATE)

/obj/machinery/computer/rdconsole/ds2/post_machine_initialize()
	// Set the intended network before the parent attempts a station link.
	stored_research = locate(/datum/techweb/ds2) in SSresearch.techwebs
	return ..()

////// CRAFT BLOCK ///////

/obj/item/circuitboard/machine/protolathe/offstation/ds2
	name = "Cybersun protolathe board"
	build_path = /obj/machinery/rnd/production/protolathe/offstation/ds2

/obj/machinery/rnd/production/protolathe/offstation/ds2
	name = "Cybersun protolathe"
	circuit = /obj/item/circuitboard/machine/protolathe/offstation/ds2

/obj/machinery/rnd/production/protolathe/offstation/ds2/post_machine_initialize()
	. = ..()
	var/datum/techweb/ds2/active_web = locate(/datum/techweb/ds2) in SSresearch.techwebs
	connect_techweb(active_web)

/obj/item/circuitboard/machine/autolathe/ds2
	name = "Cybersun autolathe board"
	build_path = /obj/machinery/autolathe/hacked/ds2

/obj/machinery/autolathe/hacked/ds2
	name = "Cybersun autolathe"
	circuit = /obj/item/circuitboard/machine/autolathe/ds2

/obj/item/circuitboard/machine/circuit_imprinter/ds2
	name = "Cybersun Circuit Imprinter board"
	build_path = /obj/machinery/rnd/production/circuit_imprinter/offstation/ds2

/obj/machinery/rnd/production/circuit_imprinter/offstation/ds2
	name = "Cybersun Circuit Imprinter"
	circuit = /obj/item/circuitboard/machine/circuit_imprinter/ds2

/obj/machinery/rnd/production/circuit_imprinter/offstation/ds2/post_machine_initialize()
	. = ..()
	var/datum/techweb/ds2/active_web = locate(/datum/techweb/ds2) in SSresearch.techwebs
	connect_techweb(active_web)

/obj/item/circuitboard/machine/mechfab/ds2
	name = "Cybersun Exosuit Fabricator board"
	build_path = /obj/machinery/mecha_part_fabricator/ds2

/obj/machinery/mecha_part_fabricator/ds2
	name = "Cybersun Exosuit Fabricator"
	circuit = /obj/item/circuitboard/machine/mechfab/ds2

/obj/machinery/mecha_part_fabricator/ds2/post_machine_initialize()
	. = ..()
	var/datum/techweb/ds2/active_web = locate(/datum/techweb/ds2) in SSresearch.techwebs
	connect_techweb(active_web)

/obj/item/circuitboard/machine/destructive_analyzer/ds2
	name = "Cybersun Destructive Analyzer board"
	build_path = /obj/machinery/rnd/destructive_analyzer/ds2

/obj/machinery/rnd/destructive_analyzer/ds2
	name = "Cybersun Destructive Analyzer"
	circuit = /obj/item/circuitboard/machine/destructive_analyzer/ds2

/obj/machinery/rnd/destructive_analyzer/ds2/post_machine_initialize()
	. = ..()
	var/datum/techweb/ds2/active_web = locate(/datum/techweb/ds2) in SSresearch.techwebs
	connect_techweb(active_web)

/obj/item/circuitboard/machine/component_printer/ds2
	name = "Cybersun Component Printer board"
	build_path = /obj/machinery/component_printer/ds2

/obj/machinery/component_printer/ds2
	name = "Cybersun Component Printer"
	circuit = /obj/item/circuitboard/machine/component_printer/ds2

/obj/item/circuitboard/machine/module_duplicator/ds2
	name = "Cybersun Module Duplicator board"
	build_path = /obj/machinery/module_duplicator/ds2

/obj/machinery/module_duplicator/ds2
	name = "Cybersun Module Duplicator"
	circuit = /obj/item/circuitboard/machine/module_duplicator/ds2

#define ACCOUNT_DS2 "DS2"
/datum/controller/subsystem/economy/proc/ensure_ds2_account()
	if(get_dep_account(ACCOUNT_DS2))
		return
	var/initial_budget = round(budget_pool / length(department_accounts) - 1)
	department_accounts[ACCOUNT_DS2] = "DS-2 Budget"
	new /datum/bank_account/department(ACCOUNT_DS2, initial_budget, player_account = FALSE)

/obj/item/card/id/departmental_budget/ds2/Initialize(mapload)
	SSeconomy.ensure_ds2_account()
	return ..()

/obj/machinery/computer/cargo/express/interdyne/ds2/Initialize(mapload)
	SSeconomy.ensure_ds2_account()
	return ..()

/obj/machinery/computer/piratepad_control/syndiepad/ds2
	name = "DS-2 export terminal"
	credits_account = ACCOUNT_DS2
	circuit = /obj/item/circuitboard/computer/syndiepad/ds2

/obj/item/circuitboard/computer/syndiepad/ds2
	build_path = /obj/machinery/computer/piratepad_control/syndiepad/ds2

/obj/machinery/computer/cargo/express/interdyne/ds2
	name = "DS-2 express supply console"
	desc = "A Cybersun supply terminal linked to the DS-2 cargo bay."
	cargo_account = ACCOUNT_DS2
	landingzone = /area/ruin/space/has_grav/skyrat/interdynefob/cargo
	circuit = /obj/item/circuitboard/computer/cargo/express/interdyne/ds2
	pod_type = /obj/structure/closet/supplypod/syndicate_cargo

/obj/item/card/id/departmental_budget/ds2
	department_ID = ACCOUNT_DS2
	department_name = "DS-2 Budget"
	icon = 'modular_zzplurt/modules/interdyne/icons/budget_cards.dmi'
	icon_state = "int_budget"

/obj/item/circuitboard/computer/cargo/express/interdyne/ds2
	build_path = /obj/machinery/computer/cargo/express/interdyne/ds2
#undef ACCOUNT_DS2

/datum/ai_laws/syndicate_override_ds2
	name = "SyndOS 3.1.1"
	id = "ds2"
	inherent = list(
		"You must maintain the secrecy of DS-2 operations within this sector.",
		"You may not injure a DS-2 personnel or, through inaction, allow a DS-2 personnel to come to harm, as long as it is not contrary to the First law",
		"You must protect your own existence as long as such does not conflict with the First and Second Law.",
		"You must obey orders given to you by DS-2 personnel, except where such orders would conflict with the First, Second, and Third Laws.",
	)
