GLOBAL_LIST_INIT(stnp_player_ui_text, stnp_build_player_ui_text())

/// Only stock templates opted in by the producer are looked up in this catalog.
/proc/stnp_player_ui_text(recipient, source, list/values, rendered_english)
	if(isnull(source))
		return null
	var/template = stnp_uses_uk(recipient) ? GLOB.stnp_player_ui_text[source] : null
	if(template)
		return stnp_format_localized(template, values)
	return isnull(rendered_english) ? stnp_format_localized(source, values) : rendered_english

/// Produce the UK and EN variants of shared player-facing rows in the subsystem.
/proc/stnp_player_ui_variant(source, list/values, ukrainian)
	if(isnull(source))
		return null
	return stnp_format_localized(ukrainian ? (GLOB.stnp_player_ui_text[source] || source) : source, values)

/// Build a localized event for visible_message, which renders it for each listener.
/proc/stnp_player_ui_message(source, wrapper, list/values, rendered_english)
	var/datum/stnp_localized_message/message = new(GLOB.stnp_player_ui_text, source, source, values, wrapper)
	if(!isnull(rendered_english))
		message.english = stnp_format_localized(wrapper, list(rendered_english))
	return message

/// Make a message whose substitutions have already been rendered in both languages.
/proc/stnp_bilingual_message(english, ukrainian)
	var/datum/stnp_localized_message/message = new(GLOB.stnp_player_ui_text, null, english)
	message.uk_template = ukrainian
	message.uk_rendering = ukrainian
	return message

GLOBAL_LIST_INIT(stnp_job_text, stnp_build_job_text())

/// Translate a stock assignment for display. Custom assignments fall back to the original.
/proc/stnp_job_text(viewer, assignment)
	if(!assignment || !stnp_uses_uk(viewer))
		return assignment
	return GLOB.stnp_job_text[assignment] || assignment

GLOBAL_LIST_INIT(stnp_cargo_text, stnp_build_cargo_text())

/// Supply packs may be generated at runtime. Match both the path and current source.
/proc/stnp_cargo_field(datum/supply_pack/pack, field, source)
	var/list/fields = GLOB.stnp_cargo_text[pack.type]
	return fields?["[field]_source"] == source ? fields?[field] : null

/// Translate the reviewed stock description and retain its current access restrictions.
/proc/stnp_cargo_description(datum/supply_pack/pack)
	var/translated = stnp_cargo_field(pack, "desc", pack.desc)
	if(translated || !pack.stnp_access_description)
		return translated

	var/suffix_start = length(pack.desc) - length(pack.stnp_access_description) + 1
	if(suffix_start < 1 || copytext(pack.desc, suffix_start) != pack.stnp_access_description)
		return null

	var/base_description = copytext(pack.desc, 1, suffix_start)
	translated = stnp_cargo_field(pack, "desc", base_description)
	return translated ? translated + pack.stnp_access_description_uk : null

/proc/stnp_cargo_name(datum/supply_pack/pack)
	var/translated_name = stnp_cargo_field(pack, "name", pack.name)
	if(translated_name || length(pack.contains) != 1)
		return translated_name
	var/obj/item/item_path = pack.contains[1]
	if(!ispath(item_path, /obj/item) || lowertext(pack.name) != lowertext("[item_path.name] Single-Pack"))
		return null
	var/item_name = stnp_stock_item_field(item_path, "name", item_path.name)
	return item_name ? stnp_player_ui_variant("{#1} Single-Pack", list(item_name), TRUE) : null
