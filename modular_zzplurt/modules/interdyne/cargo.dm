#define ACCOUNT_DYNE_FRONTIER "INT_FRONTIER"
/// Persistence already uses ACCOUNT_INT. Register the outpost only on maps where it exists.

/datum/controller/subsystem/economy/proc/ensure_frontier_account()
	if(get_dep_account(ACCOUNT_DYNE_FRONTIER))
		return
	var/initial_budget = round(budget_pool / length(department_accounts) - 1)
	department_accounts[ACCOUNT_DYNE_FRONTIER] = "Interdyne Frontier Budget"
	new /datum/bank_account/department(ACCOUNT_DYNE_FRONTIER, initial_budget, player_account = FALSE)

/obj/item/card/id/departmental_budget/interdyne/Initialize(mapload)
	SSeconomy.ensure_frontier_account()
	return ..()

/obj/machinery/computer/cargo/express/interdyne/planetary/Initialize(mapload)
	SSeconomy.ensure_frontier_account()
	return ..()

/obj/machinery/computer/piratepad_control/syndiepad/planetary
	credits_account = ACCOUNT_DYNE_FRONTIER
	circuit = /obj/item/circuitboard/computer/syndiepad/planetary

/obj/item/circuitboard/computer/syndiepad/planetary
	build_path = /obj/machinery/computer/piratepad_control/syndiepad/planetary

/obj/item/circuitboard/machine/powerator/interdyne/planetary
	build_path = /obj/machinery/powerator/interdyne/planetary

/obj/machinery/powerator/interdyne/planetary
	circuit = /obj/item/circuitboard/machine/powerator/interdyne/planetary
	credits_account = ACCOUNT_DYNE_FRONTIER

/obj/machinery/computer/cargo/express/interdyne/planetary
	cargo_account = ACCOUNT_DYNE_FRONTIER
	landingzone = /area/ruin/interdyne_planetary_base/cargo
	desc = "An Interdyne supply terminal linked to the planetary base cargo bay."
	circuit = /obj/item/circuitboard/computer/cargo/express/interdyne/planetary
	pod_type = /obj/structure/closet/supplypod/syndicate_cargo
	using_beacon = TRUE

/obj/item/card/id/departmental_budget/interdyne
	department_ID = ACCOUNT_DYNE_FRONTIER
	department_name = "Interdyne Frontier Budget"
	icon = 'modular_zzplurt/modules/interdyne/icons/budget_cards.dmi'
	icon_state = "int_budget"

/obj/structure/closet/supplypod/syndicate_cargo
	name = "Syndicate cargo pod"
	desc = "A Syndicate drop pod, used for supply deliveries to remote outposts."
	style = /datum/pod_style/syndicate
	bluespace = TRUE
	explosionSize = list(0,0,1,2)

/obj/item/circuitboard/computer/cargo/express/interdyne/planetary
	build_path = /obj/machinery/computer/cargo/express/interdyne/planetary

/obj/machinery/computer/cargo/express/interdyne/planetary/ui_act(action, params, datum/tgui/ui)
	if(action == "add" && (!beacon || !using_beacon))
		say("Link a delivery beacon and select beacon delivery first.")
		return TRUE
	if(action == "add" && ((!isturf(beacon.loc) && !ismob(beacon.loc)) || !get_turf(beacon)))
		say("Take the beacon out of storage and place it at the delivery site.")
		return TRUE
	return ..()
