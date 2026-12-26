/// Resolve a locale from the receiving player, independently of their current body.
/proc/stnp_uses_uk(recipient)
	var/datum/client_interface/receiving_client
	if(istype(recipient, /client) || istype(recipient, /datum/client_interface))
		receiving_client = recipient
	else if(ismob(recipient))
		var/mob/receiving_mob = recipient
		receiving_client = receiving_mob.client || receiving_mob.mock_client
	if(!receiving_client?.prefs)
		return FALSE
	var/language = receiving_client.prefs.stnp_interface_language
	return isnull(language) || language == "uk"

/// Insert already evaluated, already stringified DM values. Appended values are never parsed as templates.
/proc/stnp_format_localized(template, list/values)
	if(!length(values))
		return template
	var/list/parts = list()
	var/start = 1
	var/marker = findtextEx(template, "{#", start)
	while(marker)
		var/stop = findtextEx(template, "}", marker + 2)
		if(!stop)
			break
		var/index = text2num(copytext(template, marker + 2, stop))
		if(index >= 1 && index <= length(values))
			parts += copytext(template, start, marker)
			parts += values[index]
			start = stop + 1
		marker = findtextEx(template, "{#", stop + 1)
	parts += copytext(template, start)
	return parts.Join()

/// Localize an explicitly opted-in message. The dictionary and argument values are scoped to this call.
/proc/stnp_localized_text(recipient, list/catalog, id, fallback, list/values)
	var/template = fallback
	if(stnp_uses_uk(recipient))
		template = catalog[id] || fallback
	return stnp_format_localized(template, values)

/// Localize one of the quirk messages matched by the build-time tool.
/proc/stnp_quirk_text(recipient, id, fallback, list/values)
	return stnp_localized_text(recipient, GLOB.stnp_quirk_messages, id, fallback, values)

/// Localize a known quirk field at its display site, with the original value as the fallback.
/proc/stnp_quirk_field(recipient, field, value, source_type)
	if(!value || !stnp_uses_uk(recipient))
		return value
	var/list/catalog = GLOB.stnp_quirk_fields[field]
	var/key = source_type ? "[source_type]|[value]" : value
	return catalog?[key] || value

/// An explicit multi-recipient message, e.g. the visual or audible branch of visible_message().
/// Each rendering is cached for the lifetime of the event.
/datum/stnp_localized_message
	var/english
	var/uk_template
	var/list/values
	var/wrapper
	var/uk_rendering

/datum/stnp_localized_message/New(list/catalog, id, fallback, list/values, wrapper)
	english = stnp_format_localized(fallback, values)
	if(wrapper)
		english = stnp_format_localized(wrapper, list(english))
	uk_template = catalog[id]
	src.values = values
	src.wrapper = wrapper

/datum/stnp_localized_message/proc/render_uk()
	if(!uk_template)
		return english
	if(isnull(uk_rendering))
		uk_rendering = stnp_format_localized(uk_template, values)
		if(wrapper)
			uk_rendering = stnp_format_localized(wrapper, list(uk_rendering))
	return uk_rendering

/proc/stnp_quirk_message(id, fallback, list/values, wrapper)
	return new /datum/stnp_localized_message(GLOB.stnp_quirk_messages, id, fallback, values, wrapper)

/proc/stnp_render_message(recipient, message)
	if(!istype(message, /datum/stnp_localized_message))
		return message
	var/datum/stnp_localized_message/localized = message
	return stnp_uses_uk(recipient) ? localized.render_uk() : localized.english

/datum/record/crew
	/// Original, automatically generated quirk lines captured when the record was created.
	var/list/stnp_quirk_medical_sources

/datum/record/crew/proc/stnp_quirk_medical_text(mob/reader, category, original)
	if(!stnp_uses_uk(reader))
		return original
	var/list/source_lines = stnp_quirk_medical_sources?[category]
	if(!length(source_lines))
		return original
	var/list/english = list()
	for(var/source_line in source_lines)
		if(istype(source_line, /datum/stnp_localized_message))
			var/datum/stnp_localized_message/variant = source_line
			english += variant.english
		else
			english += source_line
	if(english.Join("<br>") != original)
		return original
	var/list/localized = list()
	for(var/source_line in source_lines)
		if(istype(source_line, /datum/stnp_localized_message))
			var/datum/stnp_localized_message/variant = source_line
			localized += variant.render_uk()
		else
			localized += stnp_quirk_field(reader, "medical_record_text", source_line)
	return localized.Join("<br>")
