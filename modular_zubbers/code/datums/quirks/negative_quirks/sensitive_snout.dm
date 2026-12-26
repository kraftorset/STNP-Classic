/datum/quirk/sensitivesnout
	value = -2

/datum/quirk/sensitivesnout/post_add()
	quirk_holder.apply_status_effect(/datum/status_effect/sensitivesnout)

/datum/quirk/sensitivesnout/remove()
	quirk_holder.remove_status_effect(/datum/status_effect/sensitivesnout)

/datum/status_effect/sensitivesnout
	id = "sensitivesnout"
	duration = STATUS_EFFECT_PERMANENT
	alert_type = null

/datum/status_effect/sensitivesnout/get_examine_text(mob/examiner)
	return span_warning(stnp_quirk_text(examiner, "Q8f670109b22a6665", "{#1} snout is rather bappable...", list("[owner.p_Their()]")))
