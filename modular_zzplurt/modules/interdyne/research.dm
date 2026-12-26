/obj/item/modular_computer/laptop/preset/syndicate/interdyne
	starting_programs = list(
		/datum/computer_file/program/ntnetdownload,
		/datum/computer_file/program/scipaper_program,
	)

/obj/item/circuitboard/computer/rdconsole/interdyne
	name = "Interdyne R&D Console"
	build_path = /obj/machinery/computer/rdconsole/interdyne

/obj/machinery/computer/rdconsole/interdyne
	name = "Interdyne R&D Console"
	circuit = /obj/item/circuitboard/computer/rdconsole/interdyne
	req_access = list(ACCESS_SYNDICATE)

/obj/machinery/computer/rdconsole/interdyne/post_machine_initialize()
	// Set the intended network before the parent attempts a station link.
	stored_research = locate(/datum/techweb/interdyne) in SSresearch.techwebs
	return ..()

////// CRAFT BLOCK ///////

/obj/item/circuitboard/machine/protolathe/offstation/interdyne
	name = "Interdyne protolathe board"
	build_path = /obj/machinery/rnd/production/protolathe/offstation/interdyne

/obj/machinery/rnd/production/protolathe/offstation/interdyne
	name = "Interdyne protolathe"
	circuit = /obj/item/circuitboard/machine/protolathe/offstation/interdyne

/obj/machinery/rnd/production/protolathe/offstation/interdyne/post_machine_initialize()
	. = ..()
	var/datum/techweb/interdyne/active_web = locate(/datum/techweb/interdyne) in SSresearch.techwebs
	connect_techweb(active_web)

/obj/item/circuitboard/machine/autolathe/interdyne
	name = "Interdyne autolathe board"
	build_path = /obj/machinery/autolathe/hacked/interdyne

/obj/machinery/autolathe/hacked/interdyne
	name = "Interdyne autolathe"
	circuit = /obj/item/circuitboard/machine/autolathe/interdyne

/obj/item/circuitboard/machine/circuit_imprinter/interdyne
	name = "Interdyne Circuit Imprinter board"
	build_path = /obj/machinery/rnd/production/circuit_imprinter/offstation/interdyne

/obj/machinery/rnd/production/circuit_imprinter/offstation/interdyne
	name = "Interdyne Circuit Imprinter"
	circuit = /obj/item/circuitboard/machine/circuit_imprinter/interdyne

/obj/machinery/rnd/production/circuit_imprinter/offstation/interdyne/post_machine_initialize()
	. = ..()
	var/datum/techweb/interdyne/active_web = locate(/datum/techweb/interdyne) in SSresearch.techwebs
	connect_techweb(active_web)

/obj/item/circuitboard/machine/mechfab/interdyne
	name = "Interdyne Exosuit Fabricator board"
	build_path = /obj/machinery/mecha_part_fabricator/interdyne

/obj/machinery/mecha_part_fabricator/interdyne
	name = "Interdyne Exosuit Fabricator"
	circuit = /obj/item/circuitboard/machine/mechfab/interdyne

/obj/machinery/mecha_part_fabricator/interdyne/post_machine_initialize()
	. = ..()
	var/datum/techweb/interdyne/active_web = locate(/datum/techweb/interdyne) in SSresearch.techwebs
	connect_techweb(active_web)

/obj/item/circuitboard/machine/destructive_analyzer/interdyne
	name = "Interdyne Destructive Analyzer board"
	build_path = /obj/machinery/rnd/destructive_analyzer/interdyne

/obj/machinery/rnd/destructive_analyzer/interdyne
	name = "Interdyne Destructive Analyzer"
	circuit = /obj/item/circuitboard/machine/destructive_analyzer/interdyne

/obj/machinery/rnd/destructive_analyzer/interdyne/post_machine_initialize()
	. = ..()
	var/datum/techweb/interdyne/active_web = locate(/datum/techweb/interdyne) in SSresearch.techwebs
	connect_techweb(active_web)

/obj/item/circuitboard/machine/component_printer/interdyne
	name = "Interdyne Component Printer board"
	build_path = /obj/machinery/component_printer/interdyne

/obj/machinery/component_printer/interdyne
	name = "Interdyne Component Printer"
	circuit = /obj/item/circuitboard/machine/component_printer/interdyne

/obj/item/circuitboard/machine/module_duplicator/interdyne
	name = "Interdyne Module Duplicator board"
	build_path = /obj/machinery/module_duplicator/interdyne

/obj/machinery/module_duplicator/interdyne
	name = "Interdyne Module Duplicator"
	circuit = /obj/item/circuitboard/machine/module_duplicator/interdyne
