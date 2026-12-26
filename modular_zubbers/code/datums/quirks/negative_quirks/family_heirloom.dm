/// Typecache of types that cannot be marked as heirlooms.
GLOBAL_LIST_INIT(invalid_heirloom_types, typecacheof(list(
	/obj/item/card/id,
	/obj/item/disk/nuclear,
)))

/datum/quirk/item_quirk/family_heirloom
	/// The temporary mark action we give to users who have opted out of random items.
	var/datum/action/mark_family_heirloom/mark_action
	always_spawn_item = TRUE

/datum/quirk/item_quirk/family_heirloom/remove()
	. = ..()

	QDEL_NULL(mark_action)

/datum/quirk/item_quirk/family_heirloom/Destroy()
	. = ..()

	QDEL_NULL(mark_action)

/datum/quirk_constant_data/family_heirloom
	associated_typepath = /datum/quirk/item_quirk/family_heirloom
	customization_options = list(/datum/preference/toggle/random_heirloom)

/datum/preference/toggle/random_heirloom
	category = PREFERENCE_CATEGORY_MANUALLY_RENDERED
	savefile_key = "random_heirloom_toggle"
	savefile_identifier = PREFERENCE_CHARACTER
	can_randomize = FALSE
	default_value = TRUE

/datum/preference/toggle/random_heirloom/apply_to_human(mob/living/carbon/human/target, value, datum/preferences/preferences)
	return FALSE

/datum/action/mark_family_heirloom
	name = "Mark Held Item As Heirloom"
	desc = "Use to mark your held item as your family heirloom. Does not work on existing heirlooms."

/datum/action/mark_family_heirloom/Trigger(mob/clicker, trigger_flags)
	. = ..()

	if (!.)
		return FALSE

	if (!isliving(owner))
		return FALSE
	var/mob/living/living_owner = owner

	var/datum/quirk/item_quirk/family_heirloom/quirk = locate() in living_owner.quirks
	if (isnull(quirk))
		stack_trace("someone has the family heirloom action without the trait... wack. [owner]")
		owner.balloon_alert(owner, stnp_quirk_text(owner, "Q0d35b8520dadc644", "no quirk!"))
		return FALSE

	var/obj/item/held_item = living_owner.get_active_held_item()

	if (isnull(held_item))
		living_owner.balloon_alert(living_owner, stnp_quirk_text(living_owner, "Qa802dd1b3cc4b4de", "no held item!"))
		return FALSE

	if (HAS_TRAIT(held_item, TRAIT_NODROP))
		living_owner.balloon_alert(living_owner, stnp_quirk_text(living_owner, "Q59687dc2364d9c40", "item must be droppable!"))
		return FALSE

	if (GLOB.invalid_heirloom_types[held_item.type])
		living_owner.balloon_alert(living_owner, "invalid item type!")
		return FALSE

	if (held_item.GetComponent(/datum/component/heirloom))
		living_owner.balloon_alert(living_owner, stnp_quirk_text(living_owner, "Q6b550a10efc7eb5e", "already a heirloom!"))
		return FALSE

	// valid heirloom

	var/new_name = tgui_input_text(
		clicker,
		stnp_quirk_text(clicker, "Qd41754277550a9d4", "Enter the new name of {#1}. (Leave blank for default name)", list("[held_item]")),
		stnp_quirk_text(clicker, "Q9518384ddcef2b52", "New name"),
		max_length = 50,
		timeout = 60 SECONDS
	)

	var/new_desc = tgui_input_text(
		clicker,
		stnp_quirk_text(clicker, "Qcd424eb13f74bb68", "Enter the new description of this {#1}. (Leave blank for default desc)", list("[held_item]")),
		"New desc",
		max_length = 256,
		multiline = TRUE,
		timeout = 60 SECONDS,
	)

	var/list/names = splittext(living_owner.real_name, " ")
	var/family_name = names[names.len]

	if (new_name)
		held_item.name = "[new_name] ([held_item.name])"
		ADD_TRAIT(held_item, TRAIT_WAS_RENAMED, REF(quirk))
		held_item.AddElement(/datum/element/examined_when_worn)
		SEND_SIGNAL(held_item, COMSIG_NAME_CHANGED)
	if (new_desc)
		held_item.desc = "[new_desc]"

	held_item.AddComponent(/datum/component/heirloom, living_owner.mind, family_name)
	living_owner.add_mob_memory(/datum/memory/key/quirk_heirloom, protagonist = living_owner, heirloom_name = initial(held_item.name))

	owner.balloon_alert(owner, stnp_quirk_text(owner, "Q7b01997d187b623e", "heirloom set"))
	quirk.heirloom = WEAKREF(held_item)
	quirk.mark_action = null
	qdel(src)
