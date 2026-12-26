/mob/living/carbon/add_context(atom/source, list/context, obj/item/held_item, mob/user)
	. = ..()

	if (!isnull(held_item))
		context[SCREENTIP_CONTEXT_CTRL_SHIFT_LMB] = stnp_player_ui_text(user, "Offer item")
		return CONTEXTUAL_SCREENTIP_SET

	if (!ishuman(user))
		return .

	var/mob/living/carbon/human/human_user = user

	if (human_user.combat_mode)
		context[SCREENTIP_CONTEXT_LMB] = stnp_player_ui_text(user, "Attack")
	else if (human_user == src)
		context[SCREENTIP_CONTEXT_LMB] = stnp_player_ui_text(user, "Check injuries")

		if (get_bodypart(human_user.zone_selected)?.cached_bleed_rate)
			context[SCREENTIP_CONTEXT_CTRL_LMB] = stnp_player_ui_text(user, "Grab limb")

	if (human_user != src)
		context[SCREENTIP_CONTEXT_RMB] = stnp_player_ui_text(user, "Shove")

		if (!human_user.combat_mode)
			if (body_position == STANDING_UP)
				if(check_zone(user.zone_selected) == BODY_ZONE_HEAD && get_bodypart(BODY_ZONE_HEAD))
					context[SCREENTIP_CONTEXT_LMB] = stnp_player_ui_text(user, "Headpat")
				else if(user.zone_selected == BODY_ZONE_PRECISE_GROIN && !isnull(get_organ_by_type(/obj/item/organ/tail)))
					context[SCREENTIP_CONTEXT_LMB] = stnp_player_ui_text(user, "Pull tail")
				else
					context[SCREENTIP_CONTEXT_LMB] = stnp_player_ui_text(user, "Hug")
			else if (health >= 0 && !HAS_TRAIT(src, TRAIT_FAKEDEATH))
				context[SCREENTIP_CONTEXT_LMB] = stnp_player_ui_text(user, "Shake")
			else
				context[SCREENTIP_CONTEXT_LMB] = stnp_player_ui_text(user, "CPR")

	return CONTEXTUAL_SCREENTIP_SET
