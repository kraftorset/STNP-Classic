GLOBAL_LIST_INIT(stnp_loadout_ui, list(
	"cannot_select" = "Цей предмет вибрати неможливо!",
	"donator_only" = "Цей предмет доступний лише донаторам.",
	"donator_tier" = "Потрібен рівень донатора {#1}.",
	"restricted_job" = "Спорядження «{#1}» недоступне для вашої професії.",
	"blacklisted_job" = "Ваша професія не може отримати спорядження «{#1}».",
	"restricted_species" = "Спорядження «{#1}» недоступне для вашого виду.",
	"blacklisted_species" = "Ваш вид не може отримати спорядження «{#1}».",
	"restricted_donator" = "Спорядження «{#1}» доступне лише донаторам.",
	"restricted_player" = "Спорядження «{#1}» доступне лише визначеним гравцям.",
	"species_head" = "Шолом зі спорядження покладено в сумку через особливості одягу вашого виду.",
	"species_uniform" = "Уніформу зі спорядження покладено в сумку через особливості одягу вашого виду.",
	"repaint_body" = "Виберіть колір. Суцільний чорний скидає поточний колір.",
	"repaint_title" = "Перефарбувати предмет",
	"choose_color_body" = "Виберіть колір для предмета «{#1}».",
	"choose_color_title" = "Вибір кольору",
	"rename_body" = "Як назвати предмет «{#1}»? Залиште поле порожнім, щоб скинути назву.",
	"rename_title" = "Назва предмета «{#1}»",
	"describe_body" = "Як описати предмет «{#1}»? Залиште поле порожнім, щоб скинути опис.",
	"describe_title" = "Опис предмета «{#1}»",
))

/proc/stnp_loadout_text(recipient, id, fallback, list/values)
	return stnp_localized_text(recipient, GLOB.stnp_loadout_ui, id, fallback, values)

/proc/stnp_loadout_item_name(recipient, obj/item/item_path, fallback)
	if(!stnp_uses_uk(recipient))
		return fallback
	return stnp_stock_item_field(item_path, "name", fallback) || fallback

/// Look up stock text by type. The caller supplies the current untranslated value.
/proc/stnp_stock_item_field(atom/item_path, field, source)
	var/list/fields = GLOB.stnp_loadout_examine[item_path]
	var/expected = fields?["[field]_source"]
	if(!isnull(expected) && expected != source)
		return null
	return fields?[field]

/// Preserve the native English article and localize the whole action for Ukrainian.
/proc/stnp_item_context(mob/viewer, template, obj/item/item, english_name)
	if(!item)
		return stnp_player_ui_text(viewer, template, list(english_name))
	var/uses_uk = stnp_uses_uk(viewer)
	if(uses_uk && template == "Remove {#1}" && item.type == /obj/item/pen/fountain/captain && item.name == initial(item.name) && !HAS_TRAIT(item, TRAIT_WAS_RENAMED) && stnp_stock_item_field(item.type, "name", item.name))
		return stnp_player_ui_text(viewer, "Remove the captain’s fountain pen")
	var/item_label = uses_uk ? stnp_examine_item_field(viewer, item, "name", item.name, initial(item.name)) : (english_name || "[item]")
	return stnp_player_ui_text(viewer, template, list(item_label))

/// Examines only stock text. Names and descriptions set by players or gameplay keep their exact values.
/proc/stnp_examine_item_field(mob/reader, atom/subject, field, current, original)
	if(!stnp_uses_uk(reader) || HAS_TRAIT(subject, TRAIT_WAS_RENAMED))
		return current
	if(field == "name" && istype(subject, /obj/item/card/id))
		var/obj/item/card/id/card = subject
		var/card_label = card.stnp_card_name(reader, current)
		if(card_label != current)
			return card_label
	if(isitem(subject) && current == original)
		var/translated = stnp_stock_item_field(subject.type, field, current)
		if(!isnull(translated))
			return translated
		// Device labels are presentation text, while identification and program keys remain data.
		if(istype(subject, /obj/item/modular_computer) || istype(subject, /obj/item/disk/computer) || istype(subject, /obj/item/radio) || istype(subject, /obj/item/circuit_component/modpc))
			return GLOB.stnp_player_ui_text[current] || stnp_quirk_field(reader, "atom-[field]", current, subject.type)
	if(field == "desc" && istype(subject, /obj/item/photo))
		var/obj/item/photo/photo = subject
		if(photo.picture?.stnp_digital_printout && current == photo.picture.picture_desc)
			return stnp_player_ui_text(reader, current)
	if(field == "desc" && current == original && istype(subject, /atom/movable/screen))
		return stnp_player_ui_text(reader, current)
	return stnp_quirk_field(reader, "atom-[field]", current, subject.type)

/proc/stnp_alert_loadout_restriction(recipient, obj/item/item_path, id, fallback)
	var/item_name = stnp_loadout_item_name(recipient, item_path, item_path::name)
	to_chat(recipient, span_warning(stnp_loadout_text(recipient, id, fallback, list(item_name))))
