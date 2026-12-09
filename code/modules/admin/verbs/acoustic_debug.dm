/// Temporary acoustic trace overlays are scoped to one admin client.
/client
	var/list/acoustic_debug_images
	var/atom/movable/screen/acoustic_debug_panel/acoustic_room_debug_panel

/atom/movable/screen/acoustic_debug_panel
	name = "Acoustic room inspector"
	desc = "Live acoustic room information for the invoking admin."
	var/client/inspector_client
	// Keep the panel clear of the left-side HUD and right-side admin/chat panels.
	screen_loc = "TOP-2,CENTER"
	plane = FULLSCREEN_PLANE
	layer = FLY_LAYER
	maptext_width = 380
	maptext_height = 210
	maptext_x = 0
	maptext_y = 0
	pixel_x = -190
	appearance_flags = APPEARANCE_UI_IGNORE_ALPHA
	mouse_opacity = MOUSE_OPACITY_OPAQUE

/atom/movable/screen/acoustic_debug_panel/proc/refresh_panel()
	if(QDELETED(src))
		return
	var/client/viewing_client = inspector_client
	if(!viewing_client)
		qdel(src)
		return
	var/mob/viewing_mob = viewing_client.mob
	var/turf/current_turf = viewing_mob ? get_turf(viewing_mob) : null
	var/panel_text = "<span style='font-size: 8pt'><b>LIVE ACOUSTIC ROOM INSPECTOR</b></span><br>"
	if(!current_turf)
		panel_text += "<span style='font-size: 7pt'><b>Player:</b> [html_encode(viewing_client.key)] | <b>Status:</b> no mob / turf</span><br>"
	else
		var/datum/acoustic_room_profile/profile = GLOB.acoustic_system.get_room_profile(current_turf)
		var/area/current_area = get_area(current_turf)
		var/datum/acoustic_room_region/region = GLOB.acoustic_system.room_region_by_turf[current_turf]
		var/profile_origin = current_turf.acoustic_room_profile ? "turf override" : (current_area && current_area.acoustic_room_profile ? "area override" : (current_turf.acoustic_auto_profile || (current_area && current_area.acoustic_auto_profile) || (current_turf.turf_flags & RESERVATION_TURF) ? "automatic" : "area preset"))
		var/area_environment = current_area ? current_area.sound_environment : SOUND_ENVIRONMENT_NONE
		var/player_name = viewing_mob ? html_encode(viewing_mob.name) : "unknown"
		panel_text += "<span style='font-size: 7pt'><b>PLAYER</b> [player_name] ([html_encode(viewing_client.key)]) | <b>POS</b> [current_turf.Admin_Coordinates_Readable()]<br>"
		panel_text += "<b>AREA</b> [current_area ? html_encode(current_area.name) : "none"] | <b>SOURCE</b> [profile_origin]<br>"
		panel_text += "<b>PROFILE</b> [profile ? profile.type : "none"] | <b>REVERB</b> [profile ? GLOB.acoustic_system.get_sound_environment_label(profile.sound_environment) : "none"]<br>"
		if(profile)
			panel_text += "<b>GAIN</b> room [profile.room_level_gain] / reflection [profile.reflection_gain] | <b>TAIL CLASS</b> [profile.room_sound_tail ? profile.room_sound_tail : "undefined"]<br>"
			panel_text += "<b>TRANSMISSION L/M/H</b> [profile.low_band_transmission] / [profile.mid_band_transmission] / [profile.high_band_transmission]<br>"
		if(region)
			panel_text += "<b>REGION</b> [region.room_size] turfs | <b>GEOMETRY</b> wall [round(region.wall_ratio * 100, 0.1)]% / ceiling [round(region.open_ceiling_ratio * 100, 0.1)]% / aspect [round(region.aspect_ratio, 0.1)]<br>"
			panel_text += "<b>SURFACE G/C/W/Co/S</b> [round(region.grass_coverage * 100, 0.1)] / [round(region.carpet_coverage * 100, 0.1)] / [round(region.wood_coverage * 100, 0.1)] / [round(region.concrete_coverage * 100, 0.1)] / [round(region.stone_coverage * 100, 0.1)]%<br>"
			panel_text += "<b>CONTENTS</b> trees [region.tree_count], bushes [region.bush_count], vegetation [region.vegetation_score]<br>"
			panel_text += "<b>FURNITURE</b> score [region.furniture_score] | occupied turfs [region.furniture_turf_count] | categories [region.furniture_categories.Join(", ")]<br>"
			panel_text += "<b>FURNITURE FOOTPRINT</b> [round(region.furniture_cluster_area_ratio * 100, 0.1)]% | density [round(region.furniture_cluster_density * 100, 0.1)]% | cluster aspect [round(region.furniture_cluster_aspect_ratio, 0.1)]<br>"
			panel_text += "<b>DOMESTIC TEST</b> [region.furniture_classification_accepted ? "<font color='#8fda8f'>ACCEPTED</font>" : "<font color='#e5a060'>REJECTED</font>"] — [region.furniture_classification_reason]<br>"
			panel_text += "<b>DESIGNATION</b> [region.classification_reason]<br>"
		else
			panel_text += "<b>CLASSIFICATION</b> no automatic region cached<br>"
		panel_text += "<b>AREA ENVIRONMENT</b> [GLOB.acoustic_system.get_sound_environment_label(area_environment)]"
		panel_text += "</span>"
	panel_text += "<br><span style='font-size: 6pt'>Live update: 1 second | Click panel or invoke verb to close</span>"
	maptext = MAPTEXT_PIXELLARI(panel_text)
	addtimer(CALLBACK(src, PROC_REF(refresh_panel)), 1 SECONDS)

/atom/movable/screen/acoustic_debug_panel/Click(location, control, params)
	var/client/closing_client = inspector_client
	if(closing_client)
		closing_client.screen -= src
		if(closing_client.acoustic_room_debug_panel == src)
			closing_client.acoustic_room_debug_panel = null
	inspector_client = null
	qdel(src)

ADMIN_VERB(trace_acoustic_path, R_DEBUG, "Trace Acoustic Path", "Inspect acoustic transmission between two turfs and visualize the selected path.", ADMIN_CATEGORY_DEBUG)
	var/list/candidate_turfs = list()
	for(var/turf/visible_turf in view(user.mob, 12))
		candidate_turfs += visible_turf
	if(!length(candidate_turfs))
		to_chat(user, span_warning("There are no turfs in view to trace."))
		return
	var/turf/source_turf = tgui_input_list(user, "Choose the sound source turf.", "Acoustic Trace: Source", candidate_turfs)
	if(!source_turf || !user)
		return
	var/turf/listener_turf = tgui_input_list(user, "Choose the listener turf.", "Acoustic Trace: Listener", candidate_turfs)
	if(!listener_turf || !user)
		return
	var/event_path = tgui_input_list(user, "Choose an event profile to calculate its weighted transmission.", "Acoustic Trace: Event", list(
		/datum/acoustic_event_profile/weapon_report,
		/datum/acoustic_event_profile/weapon_tail,
		/datum/acoustic_event_profile,
	))
	if(!event_path || !user)
		return
	var/list/path = list()
	var/list/distance_by_turf = list()
	var/acoustic_hearing_range = SOUND_RANGE * 1.5
	var/acoustic_path_limit = acoustic_hearing_range * 1.5
	var/list/bands = GLOB.acoustic_system.get_transmission(source_turf, listener_turf, acoustic_path_limit, path, null, distance_by_turf, event_path)
	if(!bands)
		to_chat(user, span_warning("No route found within [acoustic_path_limit] path tiles (bounded graph search)."))
		return
	var/datum/acoustic_event_profile/event_profile = GLOB.acoustic_system.get_event_profile(event_path)
	var/route_distance = distance_by_turf[listener_turf]
	var/weighted_gain = GLOB.acoustic_system.get_event_gain(event_profile, bands, source_turf, listener_turf)
	var/datum/acoustic_room_profile/source_profile = GLOB.acoustic_system.get_room_profile(source_turf)
	var/datum/acoustic_room_profile/listener_profile = GLOB.acoustic_system.get_room_profile(listener_turf)
	var/datum/acoustic_room_region/source_region = GLOB.acoustic_system.room_region_by_turf[source_turf]
	var/datum/acoustic_room_region/listener_region = GLOB.acoustic_system.room_region_by_turf[listener_turf]
	var/source_room_label = source_profile ? "[source_profile.type]" : "none"
	var/listener_room_label = listener_profile ? "[listener_profile.type]" : "none"
	var/source_sample = GLOB.acoustic_system.get_distance_sound(event_path, route_distance)
	to_chat(user, span_notice("<b>Acoustic trace</b>: [source_turf.Admin_Coordinates_Readable()] → [listener_turf.Admin_Coordinates_Readable()]"))
	to_chat(user, "Route distance: [round(route_distance, 0.1)] tiles across [length(path)] turfs; geometric distance [get_dist_euclidean(source_turf, listener_turf)]; listener radius [acoustic_hearing_range], corridor path limit [acoustic_path_limit].")
	to_chat(user, "Transmission: low [round(bands[1] * 100, 0.1)]%, mid [round(bands[2] * 100, 0.1)]%, high [round(bands[3] * 100, 0.1)]%.")
	to_chat(user, "Weighted [event_profile.type] event gain: [round(weighted_gain * 100, 0.1)]%.")
	to_chat(user, "Reflection gain: source [round(GLOB.acoustic_system.get_reflection_gain(source_turf) * 100, 0.1)]%, listener [round(GLOB.acoustic_system.get_reflection_gain(listener_turf) * 100, 0.1)]%.")
	to_chat(user, "Range tier: [GLOB.acoustic_system.get_distance_tier(event_path, route_distance)]; sample [source_sample || "main event sample"].")
	to_chat(user, "Room profiles: source [source_room_label] (reverb [source_profile ? source_profile.sound_environment : "none"]); listener [listener_room_label] (reverb [listener_profile ? listener_profile.sound_environment : "none"]).")
	to_chat(user, "Automatic room assignment: source env [source_turf.auto_acoustic_sound_environment] ([source_region ? source_region.room_size : 1] tiles); listener env [listener_turf.auto_acoustic_sound_environment] ([listener_region ? listener_region.room_size : 1] tiles).")
	to_chat(user, "Firing-room tail class: [source_profile && source_profile.room_sound_tail ? source_profile.room_sound_tail : "none"] (exact ammunition-bank entry required; no fallback).")
	to_chat(user, "Vertical-link flags: source [source_turf.acoustic_vertical_link], listener [listener_turf.acoustic_vertical_link]. Route overlays are shown on your map until you run this tool again.")
	user.images -= user.acoustic_debug_images
	user.acoustic_debug_images = list()
	user.acoustic_debug_images += SSpathfinder.render_path_images(path)
	var/image/start_marker = image('icons/turf/debug.dmi', source_turf, "start", PATH_DEBUG_LAYER)
	SET_PLANE_EXPLICIT(start_marker, BALLOON_CHAT_PLANE, source_turf)
	var/image/end_marker = image('icons/turf/debug.dmi', listener_turf, "end", PATH_DEBUG_LAYER)
	SET_PLANE_EXPLICIT(end_marker, BALLOON_CHAT_PLANE, listener_turf)
	user.acoustic_debug_images += start_marker
	user.acoustic_debug_images += end_marker
	user.images += user.acoustic_debug_images

ADMIN_VERB(report_acoustic_profile_stats, R_DEBUG, "Acoustic Search Stats", "Review acoustic graph-search workload before adjusting performance limits.", ADMIN_CATEGORY_DEBUG)
	var/datum/acoustic_system/system = GLOB.acoustic_system
	var/average_expansions = system.transmission_searches ? system.transmission_nodes_expanded / system.transmission_searches : 0
	to_chat(user, span_notice("<b>Acoustic graph workload</b> (since round start): [system.transmission_searches] searches; [round(average_expansions, 0.1)] average nodes expanded; [system.transmission_max_nodes_expanded] peak; [system.transmission_expansion_limit_hits] reached the search cap; [system.transmission_cache_hits] same-tick snapshot cache hits."))
	to_chat(user, span_notice("Listener-directed propagation: [system.transmission_targeted_searches] searches / [system.transmission_targeted_nodes_expanded] nodes / [system.transmission_targeted_early_terminations] completed target sets / [system.transmission_targeted_empty_skips] no-target searches skipped."))
	to_chat(user, span_notice("Everyday direct-ray calculations: [system.direct_transmission_queries] misses / [system.direct_transmission_cache_hits] same-tick cache hits. Listener discovery uses range-bounded spatial-grid queries; connected z-levels are queried at their linked coordinates."))
	to_chat(user, span_notice("Automatic room profiles assigned: [system.automatic_room_regions_assigned] regions / [system.automatic_room_turfs_assigned] turf assignments since round start."))

ADMIN_VERB(inspect_acoustic_room_profile, R_DEBUG, "Inspect Acoustic Room", "Toggle a live overlay showing the acoustic room profile at your current position.", ADMIN_CATEGORY_DEBUG)
	if(user.acoustic_room_debug_panel)
		var/atom/movable/screen/acoustic_debug_panel/old_panel = user.acoustic_room_debug_panel
		user.acoustic_room_debug_panel = null
		old_panel.inspector_client = null
		user.screen -= old_panel
		qdel(old_panel)
		return
	var/atom/movable/screen/acoustic_debug_panel/panel = new
	panel.inspector_client = user
	user.acoustic_room_debug_panel = panel
	user.screen += panel
	panel.refresh_panel()

ADMIN_VERB(inspect_acoustic_event_profile, R_DEBUG, "Inspect Acoustic Event", "Show the samples, distance tiers, and spectral weights configured for an acoustic event.", ADMIN_CATEGORY_DEBUG)
	var/event_path = tgui_input_list(user, "Choose an acoustic event profile.", "Acoustic Event Inspector", list(
		/datum/acoustic_event_profile/world_sound,
		/datum/acoustic_event_profile/item_interaction,
		/datum/acoustic_event_profile/weapon_report,
		/datum/acoustic_event_profile/weapon_tail,
		/datum/acoustic_event_profile/explosion,
	))
	if(!event_path || !user)
		return
	var/datum/acoustic_event_profile/profile = GLOB.acoustic_system.get_event_profile(event_path)
	to_chat(user, span_notice("<b>Acoustic event: [profile.type]</b>"))
	to_chat(user, "Propagation: [profile.use_full_propagation ? "full room graph" : "direct room-aware ray"]; weighted bands low/mid/high [profile.low_band_weight]/[profile.mid_band_weight]/[profile.high_band_weight]; transmission gain floor [profile.transmission_gain_floor].")
	to_chat(user, "Samples: near [profile.near_sound || "base sample"]; mid [profile.mid_sound || "base sample"]; far [profile.far_sound || "base sample"].")
	to_chat(user, "Context samples: occluded [profile.occluded_sound || "unset"]; indoor [profile.indoor_sound || "unset"]; outdoor [profile.outdoor_sound || "unset"].")
	to_chat(user, "Size tails: small [profile.small_size_tail || "unset"]; medium [profile.medium_size_tail || "unset"]; large [profile.large_size_tail || "unset"].")
	to_chat(user, "Distance cutoffs: near ≤ [profile.near_distance], mid ≤ [profile.mid_distance]; occlusion threshold [profile.occlusion_threshold]; range multiplier [profile.range_multiplier].")
	to_chat(user, "Spectral weights low/mid/high: [profile.low_band_weight] / [profile.mid_band_weight] / [profile.high_band_weight]; tier gains near/mid/far: [profile.near_level_gain] / [profile.mid_level_gain] / [profile.far_level_gain].")
	to_chat(user, "Size tails small/medium/large: [profile.small_size_tail || "unset"] / [profile.medium_size_tail || "unset"] / [profile.large_size_tail || "unset"].")
