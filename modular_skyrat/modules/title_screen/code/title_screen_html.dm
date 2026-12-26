
GLOBAL_LIST_EMPTY(startup_messages)
// FOR MOR INFO ON HTML CUSTOMISATION, SEE: https://github.com/Skyrat-SS13/Skyrat-tg/pull/4783

#define MAX_STARTUP_MESSAGES 1

/mob/dead/new_player/proc/get_title_html()
	var/dat = SStitle.title_html
	if(SSticker.current_state == GAME_STATE_STARTUP)
		dat += {"<img src="loading_screen.gif" class="bg" alt="">"}
		dat += {"<div class="container_terminal" id="terminal"></div>"}
		dat += {"<div class="container_progress" id="progress_container"><div class="progress_bar" id="progress"><div class="sub_progress_bar" id="sub_progress"></div></div></div>"}

		dat += {"
		<script language="JavaScript">
			var terminal = document.getElementById("terminal");
			var terminal_lines = \[
		"}

		for(var/message in GLOB.startup_messages)
			dat += {""[replacetext(message, "\"", "\\\"")]","}

		dat += {"
			\];

			function append_terminal_text(text) {
				if(text) {
					terminal_lines.push(text);
				}
				while(terminal_lines.length > [MAX_STARTUP_MESSAGES]) {
					terminal_lines.shift();
				}

				terminal.innerHTML = terminal_lines.join("");
			}

			append_terminal_text();

			var progress_bar = document.getElementById("progress");
			var sub_progress_bar = document.getElementById("sub_progress");
			var progress_container = document.getElementById("progress_container");
			// milliseconds, the actual realtime tick number
			var previous_tick = new Date().getTime();
			// These times are all in 10ths of a second, like byond.
			var progress_current_time = [world.timeofday - SStitle.progress_reference_time];
			var progress_completion_time = [SStitle.average_completion_time];
			// Current progress bar position from 0-100
			var progress_current_position = 0;
			// Current start position from 0-100 of subprogress area. Zooming towards target_sub_start.
			var progress_sub_start = 0;
			// Target start position of progress area. A captured value of progress_current_position.
			var target_sub_start = 0;

			setInterval(function() {
				// Compensate for shakey execution.
				if(progress_current_time < progress_completion_time) {
					var current_tick = new Date().getTime();
					progress_current_time += (current_tick - previous_tick) / 100;
					previous_tick = current_tick;
				}

				// Bound the new position between the old pos and 100: only go forwards
				progress_current_position = Math.min(Math.max(progress_current_time / progress_completion_time * 100, progress_current_position), 100);

				if(progress_sub_start == 0) {
					// person just connected, jump to current real progress pos.
					progress_sub_start = target_sub_start = progress_current_position;
				} else {
					// Animate the sub-progress position; requires old and new progress bar pos to know speed.
					progress_sub_start = Math.min(progress_sub_start + 0.1, target_sub_start);
				}

				// Recalculate gap as a % within a % since they're nested.
				var progress_sub_current_position = (progress_current_position - progress_sub_start) / progress_current_position * 100;

				progress_bar.style.width = "" + progress_current_position + "%";
				sub_progress_bar.style.width = "" + progress_sub_current_position + "%";
			}, 16.666666667);

			function update_loading_progress(current_time, total_time) {
				progress_current_time = parseFloat(current_time);
				progress_completion_time = parseFloat(total_time);
				target_sub_start = progress_current_position;
			}

			function update_current_character() {}
		</script>
		"}

	else
		var/ukrainian = stnp_uses_uk(client)
		dat += {"
			<style>
				.journal .menu_button {
					white-space: normal;
					height: auto;
					min-height: 5.6vmin;
					line-height: 1.15;
					padding-top: 1.25vmin;
					padding-bottom: 1.25vmin;
					overflow-wrap: break-word;
					word-wrap: break-word;
				}
				.journal .menu_button:first-child:nth-last-child(n+8),
				.journal .menu_button:first-child:nth-last-child(n+8) ~ .menu_button {
					font-size: 3.75vmin;
					line-height: 1.15;
					min-height: 5.1vmin;
					padding-top: .45vmin;
					padding-bottom: .45vmin;
				}
				.journal .container_nav .menu_button:first-child:nth-last-child(n+8) {
					font-size: 5.2vmin;
				}
				.journal .character_slot_line {
					margin-left: 0.35em;
					overflow-wrap: break-word;
					word-wrap: break-word;
				}
				#ready_mark, #antag_mark {
					display: inline-block;
					margin-right: 1.5vmin;
				}
			</style>
		"}
		dat += {"<img src="loading_screen.gif" class="bg" alt="">"}

		if(SStitle.current_notice)
			dat += {"
			<div class="container_notice">
				<p class="menu_notice">[SStitle.current_notice]</p>
			</div>
		"}

		dat += {"<div class="journal">
			<div class="signature" aria-label="STNP">Social-Troieshchyna National Party</div>
			<div class="container_nav">"}

		if(!SSticker || SSticker.current_state <= GAME_STATE_PREGAME)
			dat += {"<a id="ready" class="menu_button" href='byond://?src=[text_ref(src)];toggle_ready=1'><span id="ready_mark">[ready == PLAYER_READY_TO_PLAY ? "<span class='checked'>☑</span>" : "<span class='unchecked'>☐</span>"]</span> <span id="ready_label" data-not-ready-uk="Не готовий">[stnp_lobby_label("Ready", "Готовий", ukrainian)]</span></a>"}
		else
			dat += {"
				<a class="menu_button" href='byond://?src=[text_ref(src)];late_join=1'>[stnp_lobby_label("Join Game", "Приєднатися", ukrainian)]</a>
				<a class="menu_button" href='byond://?src=[text_ref(src)];view_manifest=1'>[stnp_lobby_label("Crew Manifest", "Список екіпажу", ukrainian)]</a>
			"}
			dat += {"<a class="menu_button" href='byond://?src=[text_ref(src)];character_directory=1'>[stnp_lobby_label("Character Directory", "Каталог персонажів", ukrainian)]</a>"}

		dat += {"<a class="menu_button" href='byond://?src=[text_ref(src)];observe=1'>[stnp_lobby_label("Observe", "Спостерігати", ukrainian)]</a>"}

		dat += {"
			<hr>
			<a class="menu_button" href='byond://?src=[text_ref(src)];character_setup=1'>[stnp_lobby_label("Setup Character", "Персонаж", ukrainian)] <span class="character_slot_line">(<span id="character_slot">[html_encode(client.prefs.read_preference(/datum/preference/name/real_name))]</span>)</span></a>
			<a class="menu_button" href='byond://?src=[text_ref(src)];game_options=1'>[stnp_lobby_label("Game Options", "Налаштування гри", ukrainian)]</a>
			<a id="be_antag" class="menu_button" href='byond://?src=[text_ref(src)];toggle_antag=1'><span id="antag_mark">[client.prefs.read_preference(/datum/preference/toggle/be_antag) ? "<span class='checked'>☑</span>" : "<span class='unchecked'>☐</span>"]</span> [stnp_lobby_label("Be Antagonist", "Бути антагоністом", ukrainian)]</a>
			<!-- SPLURT STATION EDIT: Server swap button removed - not needed for single server setup -->
			<!-- <hr> -->
			<!--  <a class="menu_button" href='byond://?src=[text_ref(src)];server_swap=1'>SWAP SERVERS</a> -->
		"}

		if(length(GLOB.lobby_station_traits))
			dat += {"<a class="menu_button" href='byond://?src=[text_ref(src)];job_traits=1'>[stnp_lobby_label("Job Traits", "Особливості професій", ukrainian)]</a>"}

		if(!is_guest_key(src.key))
			dat += playerpolls(ukrainian)

		dat += "</div></div>"
		dat += {"
		<script language="JavaScript">
			var titleLanguage = "[ukrainian ? "uk" : "en"]";
			var titleReady = [ready == PLAYER_READY_TO_PLAY ? 1 : 0];
			var ready_label = document.getElementById("ready_label");
			var ready_mark = document.getElementById("ready_mark");
			var antag_mark = document.getElementById("antag_mark");

			function set_title_mark(element, checked) {
				if (!element) return;
				element.firstChild.className = checked ? "checked" : "unchecked";
				element.firstChild.textContent = checked ? "☑" : "☐";
			}

			function update_ready_label() {
				if (!ready_label) return;
				var attribute = titleLanguage === "uk" && !titleReady
					? "data-not-ready-uk"
					: "data-title-" + titleLanguage;
				ready_label.firstChild.textContent = ready_label.getAttribute(attribute)
					|| ready_label.firstChild.getAttribute(attribute);
			}

			function toggle_ready(setReady) {
				titleReady = String(setReady) === "[PLAYER_READY_TO_PLAY]";
				set_title_mark(ready_mark, titleReady);
				update_ready_label();
			}

			function toggle_antag(setAntag) {
				set_title_mark(antag_mark, String(setAntag) === "1");
			}

			function stnp_set_title_language(language) {
				titleLanguage = language === "en" ? "en" : "uk";
				document.documentElement.lang = titleLanguage;
				var labels = document.querySelectorAll("\[data-title-en]");
				for (var i = 0; i < labels.length; i++) {
					labels\[i].textContent = labels\[i].getAttribute("data-title-" + titleLanguage);
				}
				update_ready_label();
			}
			stnp_set_title_language(titleLanguage);

			var character_name_slot = document.getElementById("character_slot");
			function update_current_character(name) {
				if (character_name_slot) character_name_slot.textContent = name;
			}

			function append_terminal_text() {}
			function update_loading_progress() {}
		</script>
		"}

	// Tell the server this page loaded.
	if(!title_screen_is_ready)
		dat += {"
			<script>
				location.href = "byond://?src=[text_ref(src)];title_is_ready=1";
			</script>
		"}

	dat += "</body></html>"

	return dat

/// Keep both labels in the document so a language change does not rebuild the lobby.
/proc/stnp_lobby_label(english, ukrainian, use_ukrainian)
	return {"<span data-title-en="[html_encode(english)]" data-title-uk="[html_encode(ukrainian)]">[html_encode(use_ukrainian ? ukrainian : english)]</span>"}

#undef MAX_STARTUP_MESSAGES
