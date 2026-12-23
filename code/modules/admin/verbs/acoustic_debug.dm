/// Per-client opt-in capture of actual spatial playback calculations. Disabled by default.
/client
	var/acoustic_playback_trace_enabled = FALSE

/// Temporary acoustic trace overlays are scoped to one admin client.

/// Stable diagnostic palette for every currently defined acoustic room profile.
/client/proc/get_acoustic_debug_profile_color(datum/acoustic_room_profile/profile)
	if(!profile)
		return "#777777"
	switch(profile.type)
		if(/datum/acoustic_room_profile/station)
			return "#4d91c6"
		if(/datum/acoustic_room_profile/general_room)
			return "#6b9eaa"
		if(/datum/acoustic_room_profile/corridor)
			return "#b58b55"
		if(/datum/acoustic_room_profile/large_hangar)
			return "#9a79bd"
		if(/datum/acoustic_room_profile/small_enclosed)
			return "#d47caa"
		if(/datum/acoustic_room_profile/open_space)
			return "#b7bd78"
		if(/datum/acoustic_room_profile/forest)
			return "#176b2c"
		if(/datum/acoustic_room_profile/forest_edge)
			return "#8a9b32"
		if(/datum/acoustic_room_profile/city)
			return "#b66b50"
		if(/datum/acoustic_room_profile/mountains)
			return "#6e9c91"
		if(/datum/acoustic_room_profile/alley)
			return "#947b62"
		if(/datum/acoustic_room_profile/plain)
			return "#d6c36a"
		if(/datum/acoustic_room_profile/space)
			return "#343b65"
		if(/datum/acoustic_room_profile/parking_lot)
			return "#858585"
		if(/datum/acoustic_room_profile/quarry)
			return "#a16e52"
		if(/datum/acoustic_room_profile/cave)
			return "#665b70"
		if(/datum/acoustic_room_profile/auditorium)
			return "#a45d83"
		if(/datum/acoustic_room_profile/concert_hall)
			return "#c05a6d"
		if(/datum/acoustic_room_profile/arena)
			return "#bb8748"
		if(/datum/acoustic_room_profile/sewer)
			return "#597b58"
		if(/datum/acoustic_room_profile/underwater)
			return "#438ca8"
		if(/datum/acoustic_room_profile/padded_cell)
			return "#b8a4d4"
		if(/datum/acoustic_room_profile/living_room)
			return "#d28b55"
		if(/datum/acoustic_room_profile/stone_room)
			return "#777b83"
		if(/datum/acoustic_room_profile/carpeted_hallway)
			return "#8b6b91"
		if(/datum/acoustic_room_profile/hallway)
			return "#a58c6c"
	return "#777777"

/client/proc/get_acoustic_debug_profile_label(datum/acoustic_room_profile/profile)
	if(!profile)
		return "unclassified"
	switch(profile.type)
		if(/datum/acoustic_room_profile/small_enclosed)
			return "small_enclosed (currently uses bathroom preset)"
	return replacetext("[profile.type]", "/datum/acoustic_room_profile/", "")
/client
	var/list/acoustic_debug_images
	var/list/acoustic_zone_debug_images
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
	var/panel_text = "<span style='font-size: 8pt'><b>LIVE ACOUSTIC COMPARTMENT INSPECTOR</b></span><br>"
	if(!current_turf)
		panel_text += "<span style='font-size: 7pt'><b>Player:</b> [html_encode(viewing_client.key)] | <b>Status:</b> no mob / turf</span><br>"
	else
		var/datum/acoustic_room_profile/profile = GLOB.acoustic_system.get_room_profile(current_turf)
		var/area/current_area = get_area(current_turf)
		var/datum/acoustic_compartment/compartment = GLOB.acoustic_system.compartment_by_turf[current_turf]
		var/area_environment = current_area ? current_area.sound_environment : SOUND_ENVIRONMENT_NONE
		var/is_physical_room_environment = area_environment >= SOUND_ENVIRONMENT_GENERIC && area_environment <= SOUND_ENVIRONMENT_UNDERWATER
		var/profile_origin = current_turf.acoustic_room_profile ? "manual turf override" : (current_area && current_area.acoustic_room_profile ? "manual area override" : (current_turf.acoustic_auto_profile || (current_area && current_area.acoustic_auto_profile) || (current_turf.turf_flags & RESERVATION_TURF) || area_environment == SOUND_ENVIRONMENT_NONE || is_physical_room_environment ? "geometry + semantic context" : "legacy fallback"))
		var/player_name = viewing_mob ? html_encode(viewing_mob.name) : "unknown"
		panel_text += "<span style='font-size: 7pt'><b>PLAYER</b> [player_name] ([html_encode(viewing_client.key)]) | <b>POS</b> [current_turf.Admin_Coordinates_Readable()]<br>"
		panel_text += "<b>AREA</b> [current_area ? html_encode(current_area.name) : "none"] | <b>SOURCE</b> [profile_origin]<br>"
		panel_text += "<b>PROFILE</b> [profile ? profile.type : "none"] | <b>REVERB</b> [profile ? GLOB.acoustic_system.get_sound_environment_label(profile.sound_environment) : "none"]<br>"
		if(profile)
			panel_text += "<b>GAIN</b> room [profile.room_level_gain] / reflection [profile.reflection_gain] | <b>TAIL CLASS</b> [profile.room_sound_tail ? profile.room_sound_tail : "undefined"]<br>"
			panel_text += "<b>TRANSMISSION L/M/H</b> [profile.low_band_transmission] / [profile.mid_band_transmission] / [profile.high_band_transmission]<br>"
		var/datum/acoustic_zone/current_zone = GLOB.acoustic_system.acoustic_zone_by_turf[current_turf]
		if(current_zone)
			panel_text += "<b>LOCAL ZONE</b> [html_encode(current_zone.zone_id)] | trees [current_zone.tree_count] | bushes [current_zone.bush_count] | vegetation/turf [round(current_zone.vegetation_density, 0.001)] | grass [round(current_zone.grass_coverage * 100, 0.1)]%<br>"
			panel_text += "<b>ZONE EVIDENCE</b> [html_encode(current_zone.classification_reason)]<br>"
		if(compartment)
			panel_text += "<b>PHYSICAL COMPARTMENT</b> [compartment.room_size] turfs | <b>IDENTITY</b> [compartment.compartment_id] | <b>GEOMETRY</b> wall [round(compartment.wall_ratio * 100, 0.1)]% / ceiling [round(compartment.open_ceiling_ratio * 100, 0.1)]% / aspect [round(compartment.aspect_ratio, 0.1)]<br>"
			panel_text += "<b>SURFACE G/C/W/Co/S</b> [round(compartment.grass_coverage * 100, 0.1)] / [round(compartment.carpet_coverage * 100, 0.1)] / [round(compartment.wood_coverage * 100, 0.1)] / [round(compartment.concrete_coverage * 100, 0.1)] / [round(compartment.stone_coverage * 100, 0.1)]%<br>"
			panel_text += "<b>CONTENTS</b> trees [compartment.tree_count], bushes [compartment.bush_count], vegetation [compartment.vegetation_score]<br>"
			panel_text += "<b>FURNITURE</b> score [compartment.furniture_score] | occupied turfs [compartment.furniture_turf_count] | categories [compartment.furniture_categories.Join(", ")]<br>"
			panel_text += "<b>FURNITURE FOOTPRINT</b> [round(compartment.furniture_cluster_area_ratio * 100, 0.1)]% | density [round(compartment.furniture_cluster_density * 100, 0.1)]% | cluster aspect [round(compartment.furniture_cluster_aspect_ratio, 0.1)]<br>"
			panel_text += "<b>DOMESTIC TEST</b> [compartment.furniture_classification_accepted ? "<font color='#8fda8f'>ACCEPTED</font>" : "<font color='#e5a060'>REJECTED</font>"] — [compartment.furniture_classification_reason]<br>"
			panel_text += "<b>DESIGNATION</b> [compartment.classification_reason]<br>"
		else
			panel_text += "<b>CLASSIFICATION</b> no compartment cached<br>"
		panel_text += "<b>AREA ENVIRONMENT</b> [GLOB.acoustic_system.get_sound_environment_label(area_environment)]"
		var/turf/current_portal_anchor = get_acoustic_portal_anchor_turf(current_turf)
		var/datum/acoustic_portal/current_portal = GLOB.acoustic_system.portal_by_turf[current_portal_anchor]
		if(current_portal)
			// Portal geometry is normalized by the host adapter; the core keeps no concrete door subtype fields.
			var/portal_footprint_label = length(current_portal.portal_footprint) > 1 ? "multi-tile" : "single-tile"
			var/list/footprint_coordinates = list()
			for(var/turf/footprint_turf as anything in current_portal.portal_footprint)
				footprint_coordinates += footprint_turf.Admin_Coordinates_Readable()
			panel_text += "<br><b>PORTAL</b> [current_portal.state] | [portal_footprint_label] | footprint [footprint_coordinates.Join(" + ")] | physical endpoints [length(current_portal.connected_compartments)] | aperture [round(current_portal.aperture_fraction * 100, 1)]% | clear area [round(current_portal.aperture_area * 100, 1)]% | obstruction [round(current_portal.obstruction_fraction * 100, 1)]% | transmission [current_portal.transmission[1]] / [current_portal.transmission[2]] / [current_portal.transmission[3]]"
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

ADMIN_VERB(trace_acoustic_path, R_DEBUG, "Trace Acoustic Path", "Inspect acoustic transmission between two turfs and visualize the selected path.", ADMIN_CATEGORY_DEBUG_ACOUSTICS)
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
		/datum/acoustic_event_profile/world_sound,
		/datum/acoustic_event_profile/item_interaction,
		/datum/acoustic_event_profile/projectile_impact,
		/datum/acoustic_event_profile/weapon_report,
		/datum/acoustic_event_profile/weapon_tail,
		/datum/acoustic_event_profile/explosion,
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
	var/datum/acoustic_compartment/source_compartment = GLOB.acoustic_system.compartment_by_turf[source_turf]
	var/datum/acoustic_compartment/listener_compartment = GLOB.acoustic_system.compartment_by_turf[listener_turf]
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
	to_chat(user, "Automatic room assignment: source env [source_turf.auto_acoustic_sound_environment] ([source_compartment ? source_compartment.room_size : 1] tiles); listener env [listener_turf.auto_acoustic_sound_environment] ([listener_compartment ? listener_compartment.room_size : 1] tiles).")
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

ADMIN_VERB(report_acoustic_profile_stats, R_DEBUG, "Acoustic Search Stats", "Review acoustic graph-search workload before adjusting performance limits.", ADMIN_CATEGORY_DEBUG_ACOUSTICS)
	var/datum/acoustic_system/system = GLOB.acoustic_system
	var/average_expansions = system.transmission_searches ? system.transmission_nodes_expanded / system.transmission_searches : 0
	to_chat(user, span_notice("<b>Acoustic graph since round start</b> · [system.transmission_searches] searches · [round(average_expansions, 0.1)] average nodes · [system.transmission_max_nodes_expanded] peak · [system.transmission_expansion_limit_hits] reached the cap · [system.transmission_cache_hits] snapshot hits (up to 1 second)."))
	to_chat(user, span_notice("Listener-directed propagation: [system.transmission_targeted_searches] searches / [system.transmission_targeted_nodes_expanded] nodes / [system.transmission_targeted_early_terminations] completed target sets / [system.transmission_targeted_empty_skips] no-target searches skipped."))
	to_chat(user, span_notice("Direct rays · [system.direct_transmission_queries] misses / [system.direct_transmission_cache_hits] same-tick hits."))
	to_chat(user, span_notice("Listener discovery · [system.empty_listener_query_hits] empty searches reused / [system.generated_listener_scans] generated-map fallback scans."))
	to_chat(user, span_notice("Automatic room profiles assigned: [system.automatic_compartments_assigned] compartments / [system.automatic_room_turfs_assigned] turf assignments since round start."))
	to_chat(user, span_notice("Room-content cache: [system.room_content_summary_misses] builds / [system.room_content_summary_hits] hits / [system.room_content_objects_inspected] objects inspected; [system.room_content_vegetation_only_builds] vegetation-only builds / [system.room_content_full_builds] full builds / [system.room_content_furniture_cache_upgrades] furniture upgrades."))
	to_chat(user, span_notice("Furniture evaluation: [system.room_furniture_regions_evaluated] geometry-eligible regions evaluated / [system.room_furniture_regions_skipped] regions skipped; [system.room_content_furniture_objects_inspected] objects inspected during full/furniture scans. Cached turf summaries: [length(system.room_content_summary_by_turf)]."))

ADMIN_VERB(toggle_acoustic_zone_overlay, R_DEBUG, "Toggle Acoustic Zone Overlay", "Visualize all resolved acoustic room profiles in your current view. Use the room inspector for per-tile classification evidence.", ADMIN_CATEGORY_DEBUG_ACOUSTICS)
	if(user.acoustic_zone_debug_images)
		user.images -= user.acoustic_zone_debug_images
		user.acoustic_zone_debug_images = null
		to_chat(user, span_notice("Acoustic environment overlay disabled."))
		return
	var/turf/center_turf = get_turf(user.mob)
	if(!center_turf)
		return
	var/list/overlay_images = list()
	var/list/profile_counts = list()
	var/list/visible_turfs = view(user.mob, 12)
	// view() returns atoms on visible turfs. Keep typed filtering: only turf instances
	// may be passed to the acoustic resolver.
	for(var/turf/visible_turf in visible_turfs)
		if(!isturf(visible_turf))
			continue
		// The overlay is a room-volume diagnostic, not a per-turf fallback-profile
		// visualizer. Do not resolve solid walls/rock or other excluded boundaries:
		// doing so would create misleading colors and could trigger lazy discovery.
		var/turf/portal_anchor = get_acoustic_portal_anchor_turf(visible_turf)
		var/is_portal_tile = GLOB.acoustic_system.portal_by_turf[portal_anchor] != null
		if(!GLOB.acoustic_system.is_room_scan_turf(visible_turf) && !is_portal_tile)
			continue
		var/datum/acoustic_compartment/visible_compartment = GLOB.acoustic_system.compartment_by_turf[visible_turf]
		if(!visible_compartment && !is_portal_tile)
			continue
		var/datum/acoustic_room_profile/profile = GLOB.acoustic_system.get_room_profile(visible_turf)
		if(!profile)
			continue
		var/profile_label = user.get_acoustic_debug_profile_label(profile)
		var/profile_count = profile_counts[profile_label]
		profile_counts[profile_label] = (isnull(profile_count) ? 0 : profile_count) + 1
		var/image/zone_overlay = image('icons/turf/debug.dmi', visible_turf, "box_overlay", PATH_DEBUG_LAYER)
		SET_PLANE_EXPLICIT(zone_overlay, BALLOON_CHAT_PLANE, visible_turf)
		zone_overlay.color = user.get_acoustic_debug_profile_color(profile)
		// A slightly lighter alpha keeps terrain features readable under the diagnostic.
		zone_overlay.alpha = 82
		overlay_images += zone_overlay
	user.acoustic_zone_debug_images = overlay_images
	user.images += overlay_images
	to_chat(user, span_notice("Acoustic environment overlay enabled. Only actual room-volume turfs and registered portal tiles are colored. Solid walls, closed rock, and unassigned fallback turfs are excluded. Counts cover visible acoustic volume; use Inspect Acoustic Room for classification evidence."))
	var/list/profile_summary = list()
	for(var/profile_label in profile_counts)
		profile_summary += "[profile_label]: [profile_counts[profile_label]]"
	to_chat(user, "Visible profile distribution: [profile_summary.Join(" | ")].")
	to_chat(user, "Palette: forest dark green; forest edge olive; plain sand; bathroom/small-enclosed pink; living room orange; corridor tan; hangar purple; cave slate; sewer green; underwater blue; other profiles use distinct diagnostic colors.")
	to_chat(user, span_warning("Classification note: small_enclosed currently uses SOUND_ENVIRONMENT_BATHROOM. This is a known semantic conflation, not proof that the tile is a bathroom. Record bathroom fixtures/area context separately before the bathroom profile is split."))

ADMIN_VERB(inspect_acoustic_room_profile, R_DEBUG, "Inspect Acoustic Room", "Toggle a live overlay showing the acoustic room profile at your current position.", ADMIN_CATEGORY_DEBUG_ACOUSTICS)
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

ADMIN_VERB(inspect_acoustic_event_profile, R_DEBUG, "Inspect Acoustic Event", "Show the samples, distance tiers, and spectral weights configured for an acoustic event.", ADMIN_CATEGORY_DEBUG_ACOUSTICS)
	var/event_path = tgui_input_list(user, "Choose an acoustic event profile.", "Acoustic Event Inspector", list(
		/datum/acoustic_event_profile/world_sound,
		/datum/acoustic_event_profile/item_interaction,
		/datum/acoustic_event_profile/projectile_impact,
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


/// Returns a compact HTML bar for the acoustic mix analyzer.
/datum/acoustic_system/proc/get_acoustic_debug_bar(value, bar_color = "#72b7e6")
	var/percent = clamp(round(value * 100), 0, 100)
	var/filled_segments = round(percent / 5)
	var/bar_text = ""
	for(var/segment in 1 to filled_segments)
		bar_text += "■"
	for(var/segment in 1 to (20 - filled_segments))
		bar_text += "·"
	return "<span style='color:[bar_color]'>[bar_text]</span> [percent]%"

ADMIN_VERB(report_acoustic_environment_registry, R_DEBUG, "Environment Registry", "Audit native sound environments, profile coverage, and legacy aliases.", ADMIN_CATEGORY_DEBUG_ACOUSTICS)
	var/list/environment_ids = list(
		SOUND_ENVIRONMENT_NONE,
		SOUND_ENVIRONMENT_GENERIC,
		SOUND_ENVIRONMENT_PADDED_CELL,
		SOUND_ENVIRONMENT_ROOM,
		SOUND_ENVIRONMENT_BATHROOM,
		SOUND_ENVIRONMENT_LIVINGROOM,
		SOUND_ENVIRONMENT_STONEROOM,
		SOUND_ENVIRONMENT_AUDITORIUM,
		SOUND_ENVIRONMENT_CONCERT_HALL,
		SOUND_ENVIRONMENT_CAVE,
		SOUND_ENVIRONMENT_ARENA,
		SOUND_ENVIRONMENT_HANGAR,
		SOUND_ENVIRONMENT_CARPETED_HALLWAY,
		SOUND_ENVIRONMENT_HALLWAY,
		SOUND_ENVIRONMENT_STONE_CORRIDOR,
		SOUND_ENVIRONMENT_ALLEY,
		SOUND_ENVIRONMENT_FOREST,
		SOUND_ENVIRONMENT_CITY,
		SOUND_ENVIRONMENT_MOUNTAINS,
		SOUND_ENVIRONMENT_QUARRY,
		SOUND_ENVIRONMENT_PLAIN,
		SOUND_ENVIRONMENT_PARKING_LOT,
		SOUND_ENVIRONMENT_SEWER_PIPE,
		SOUND_ENVIRONMENT_UNDERWATER,
		SOUND_ENVIRONMENT_DRUGGED,
		SOUND_ENVIRONMENT_DIZZY,
		SOUND_ENVIRONMENT_PSYCHOTIC,
	)
	to_chat(user, span_notice("<b>ACOUSTIC ENVIRONMENT REGISTRY</b> — [length(environment_ids)] native IDs"))
	for(var/environment_id in environment_ids)
		var/role = environment_id >= SOUND_ENVIRONMENT_DRUGGED ? "listener perception effect" : (environment_id == SOUND_ENVIRONMENT_NONE ? "unassigned / dry sentinel (currently overloaded)" : "room environment")
		var/datum/acoustic_room_profile/profile = GLOB.acoustic_system.room_profiles["environment_[environment_id]"]
		var/profile_status = profile ? "cached instance" : "lazy instance / not cached"
		to_chat(user, "ID [environment_id]: <b>[GLOB.acoustic_system.get_sound_environment_label(environment_id)]</b> — [role]; [profile_status]")
	to_chat(user, span_warning("Legacy aliases are not separate environments: STANDARD_STATION→PARKING_LOT; LARGE_ENCLOSED→QUARRY; SMALL_ENCLOSED→BATHROOM; TUNNEL_ENCLOSED→STONEROOM; LARGE_SOFTFLOOR→CARPETED_HALLWAY; MEDIUM_SOFTFLOOR→LIVINGROOM; SMALL_SOFTFLOOR→ROOM; ASTEROID→CAVE; SPACE→GENERIC; LAVALAND→MOUNTAINS; ICEMOON→FOREST; WOODFLOOR→CITY."))
	to_chat(user, span_notice("Important: DRUGGED, DIZZY, and PSYCHOTIC are listener-side effects, not physical room classes. NONE currently serves multiple meanings and needs a dedicated migration."))

ADMIN_VERB(analyze_acoustic_mix, R_DEBUG, "Acoustic EQ / Mix Analyzer", "Compare frequency-band weighting and room gain between two turfs without changing live profiles.", ADMIN_CATEGORY_DEBUG_ACOUSTICS)
	var/list/candidate_turfs = list()
	for(var/turf/visible_turf in view(user.mob, 12))
		candidate_turfs += visible_turf
	if(length(candidate_turfs) < 2)
		to_chat(user, span_warning("Need at least two visible turfs for a mix comparison."))
		return
	var/turf/source_turf = tgui_input_list(user, "Choose the source turf.", "Acoustic EQ / Mix Analyzer", candidate_turfs)
	if(!source_turf || !user)
		return
	var/turf/listener_turf = tgui_input_list(user, "Choose the listener turf.", "Acoustic EQ / Mix Analyzer", candidate_turfs)
	if(!listener_turf || !user)
		return
	var/event_path = tgui_input_list(user, "Choose the event profile. The route uses this profile's current weights.", "Acoustic EQ / Mix Analyzer", list(
		/datum/acoustic_event_profile/world_sound,
		/datum/acoustic_event_profile/item_interaction,
		/datum/acoustic_event_profile/projectile_impact,
		/datum/acoustic_event_profile/weapon_report,
		/datum/acoustic_event_profile/weapon_tail,
		/datum/acoustic_event_profile/explosion,
	))
	if(!event_path || !user)
		return
	var/datum/acoustic_event_profile/event_profile = GLOB.acoustic_system.get_event_profile(event_path)
	var/list/path = list()
	var/list/distance_by_turf = list()
	var/list/bands = GLOB.acoustic_system.get_transmission(source_turf, listener_turf, SOUND_RANGE * 2, path, null, distance_by_turf, event_profile)
	if(!bands)
		to_chat(user, span_warning("No route found within [SOUND_RANGE * 2] tiles."))
		return
	var/low_weight = tgui_input_number(user, "Low-band weight (0–100).", "Acoustic EQ / Low", event_profile.low_band_weight * 100, 100, 0)
	if(isnull(low_weight) || !user)
		return
	var/mid_weight = tgui_input_number(user, "Mid-band weight (0–100).", "Acoustic EQ / Mid", event_profile.mid_band_weight * 100, 100, 0)
	if(isnull(mid_weight) || !user)
		return
	var/high_weight = tgui_input_number(user, "High-band weight (0–100).", "Acoustic EQ / High", event_profile.high_band_weight * 100, 100, 0)
	if(isnull(high_weight) || !user)
		return
	var/weight_total = low_weight + mid_weight + high_weight
	if(weight_total <= 0)
		to_chat(user, span_warning("At least one EQ band must have a non-zero weight."))
		return
	var/current_gain = GLOB.acoustic_system.get_event_gain(event_profile, bands, source_turf, listener_turf)
	var/test_transmission = ((bands[1] * low_weight) + (bands[2] * mid_weight) + (bands[3] * high_weight)) / weight_total
	var/test_gain = max(test_transmission, event_profile.transmission_gain_floor)
	var/datum/acoustic_room_profile/source_room = GLOB.acoustic_system.get_room_profile(source_turf)
	var/datum/acoustic_room_profile/listener_room = GLOB.acoustic_system.get_room_profile(listener_turf)
	var/mean_room_gain = clamp(((source_room ? source_room.room_level_gain : 1) + (listener_room ? listener_room.room_level_gain : 1)) / 2, 0.95, 1.05)
	test_gain = clamp(test_gain * mean_room_gain, 0, 1.10)
	var/route_distance = distance_by_turf[listener_turf]
	to_chat(user, span_notice("<b>ACOUSTIC MIX ANALYSIS</b> — [event_profile.type]"))
	to_chat(user, "Route preview: [source_turf.Admin_Coordinates_Readable()] → [listener_turf.Admin_Coordinates_Readable()] | [round(route_distance, 0.1)] tiles | [length(path)] route turfs. Event playback policy: [event_profile.use_full_propagation ? "full graph" : "direct ray"].")
	to_chat(user, "Low [round(bands[1] * 100, 0.1)]% [GLOB.acoustic_system.get_acoustic_debug_bar(bands[1], "#65a9e8")]")
	to_chat(user, "Mid [round(bands[2] * 100, 0.1)]% [GLOB.acoustic_system.get_acoustic_debug_bar(bands[2], "#75c88a")]")
	to_chat(user, "High [round(bands[3] * 100, 0.1)]% [GLOB.acoustic_system.get_acoustic_debug_bar(bands[3], "#d7b56d")]")
	to_chat(user, "Current EQ weights: [event_profile.low_band_weight] / [event_profile.mid_band_weight] / [event_profile.high_band_weight] — current final gain [round(current_gain * 100, 0.1)]%.")
	to_chat(user, "Test EQ weights: [low_weight] / [mid_weight] / [high_weight] — test final gain [round(test_gain * 100, 0.1)]%.")
	to_chat(user, "Shared room factor: bounded room-level compensation [round(mean_room_gain * 100, 0.1)]%; event transmission floor [round(event_profile.transmission_gain_floor * 100, 0.1)]%.")
	to_chat(user, span_warning("This is a non-destructive numerical preview, not an audio render. The test EQ does not modify the event datum or recompute the selected route."))
	user.images -= user.acoustic_debug_images
	user.acoustic_debug_images = SSpathfinder.render_path_images(path)
	user.images += user.acoustic_debug_images


ADMIN_VERB(toggle_acoustic_playback_trace, R_DEBUG, "Toggle Acoustic Playback Trace", "Capture actual sound playback calculations for sounds heard by you.", ADMIN_CATEGORY_DEBUG_ACOUSTICS)
	user.acoustic_playback_trace_enabled = !user.acoustic_playback_trace_enabled
	to_chat(user, user.acoustic_playback_trace_enabled ? span_notice("Acoustic playback trace enabled. Each spatial sound you hear will report its actual distance, transmission, room gain, and final volume.") : span_notice("Acoustic playback trace disabled."))


/// Runs a bounded, zero-volume acoustic workload against real player/NPC positions.
/// It exercises the production playsound(), listener discovery, propagation, and per-client setup paths.
/proc/run_acoustic_stress_test(client/admin_client, test_mode, duration_seconds, interval_seconds)
	set waitfor = FALSE
	var/datum/acoustic_system/system = GLOB.acoustic_system
	if(!system || system.acoustic_stress_test_active)
		if(admin_client)
			to_chat(admin_client, span_warning("An acoustic stress test is already running, or the acoustic system is unavailable."))
		return

	var/list/source_mobs = list()
	if(test_mode == "NPC weapon reports + tails")
		for(var/mob/living/npc_source as anything in GLOB.alive_mob_list)
			if(npc_source.client || !get_turf(npc_source))
				continue
			source_mobs += npc_source
			if(length(source_mobs) >= 60)
				break
	else
		for(var/client/connected_client as anything in GLOB.clients)
			var/mob/player_source = connected_client.mob
			if(!player_source || !get_turf(player_source))
				continue
			source_mobs += player_source
			if(length(source_mobs) >= 60)
				break

	if(!length(source_mobs))
		if(admin_client)
			to_chat(admin_client, span_warning("No valid source mobs were found for this test mode."))
		return

	// Snapshot cumulative engine counters so this run can be compared with the next one.
	var/start_searches = system.transmission_searches
	var/start_nodes = system.transmission_nodes_expanded
	var/start_search_cap_hits = system.transmission_expansion_limit_hits
	var/start_targeted_searches = system.transmission_targeted_searches
	var/start_targeted_nodes = system.transmission_targeted_nodes_expanded
	var/start_targeted_early = system.transmission_targeted_early_terminations
	var/start_targeted_empty = system.transmission_targeted_empty_skips
	var/start_snapshot_hits = system.transmission_cache_hits
	var/start_direct_queries = system.direct_transmission_queries
	var/start_direct_cache_hits = system.direct_transmission_cache_hits

	system.acoustic_stress_test_events = 0
	system.acoustic_stress_test_listener_candidates = 0
	system.acoustic_stress_test_successful_deliveries = 0
	system.acoustic_stress_test_event_cpu_ms_total = 0
	system.acoustic_stress_test_event_cpu_ms_peak = 0
	system.acoustic_stress_test_listener_discovery_cpu_ms_total = 0
	system.acoustic_stress_test_listener_discovery_cpu_ms_peak = 0
	system.acoustic_stress_test_stop_requested = FALSE
	system.acoustic_stress_test_active = TRUE

	if(admin_client)
		to_chat(admin_client, span_notice("Starting zero-volume acoustic stress test: [test_mode], [length(source_mobs)] sources, [duration_seconds]s, [interval_seconds]s cycle delay. The test will not intentionally produce audible output."))
	var/admin_identifier = admin_client ? admin_client.ckey : "unknown"
	log_admin("[admin_identifier] started acoustic stress test ([test_mode], [length(source_mobs)] sources, [duration_seconds]s).")

	var/start_time = world.time
	var/end_time = start_time + (duration_seconds * 10)
	var/interval_ds = max(1, round(interval_seconds * 10))
	var/cycles_completed = 0
	var/tick_usage_samples = 0
	var/tick_usage_total = 0
	var/tick_usage_peak = 0
	var/sound_sample = 'sound/items/weapons/gun/pistol/shot.ogg'
	var/weapon_listener_range = SOUND_RANGE * 1.5

	while(world.time < end_time && !system.acoustic_stress_test_stop_requested)
		if(!admin_client || !admin_client.mob)
			break
		var/sources_processed = 0
		for(var/mob/source_mob as anything in source_mobs)
			if(world.time >= end_time || system.acoustic_stress_test_stop_requested)
				break
			if(!source_mob || QDELETED(source_mob))
				continue
			var/turf/source_turf = get_turf(source_mob)
			if(!source_turf)
				continue

			if(test_mode == "Player routine sounds")
				system.acoustic_stress_test_injected_event = TRUE
				playsound(source_mob, sound_sample, 0, FALSE, 0, acoustic_profile = /datum/acoustic_event_profile/world_sound, acoustic_stress_silent = TRUE)
				system.acoustic_stress_test_injected_event = FALSE
			else
				var/discovery_starting_tick_usage = TICK_USAGE
				var/list/precomputed_listeners = get_acoustic_sound_listener_candidates(source_turf, weapon_listener_range)
				var/discovery_cpu_ms = max(0, TICK_USAGE_TO_MS(discovery_starting_tick_usage))
				system.acoustic_stress_test_listener_discovery_cpu_ms_total += discovery_cpu_ms
				system.acoustic_stress_test_listener_discovery_cpu_ms_peak = max(system.acoustic_stress_test_listener_discovery_cpu_ms_peak, discovery_cpu_ms)

				system.acoustic_stress_test_injected_event = TRUE
				playsound(source_mob, sound_sample, 0, FALSE, 0, acoustic_profile = /datum/acoustic_event_profile/weapon_report, precomputed_listeners = precomputed_listeners, use_precomputed_listeners = TRUE, acoustic_stress_silent = TRUE)
				playsound(source_mob, sound_sample, 0, FALSE, 0, acoustic_profile = /datum/acoustic_event_profile/weapon_tail, precomputed_listeners = precomputed_listeners, use_precomputed_listeners = TRUE, acoustic_stress_silent = TRUE)
				if(test_mode == "Player mixed combat burst")
					playsound(source_mob, sound_sample, 0, FALSE, 0, acoustic_profile = /datum/acoustic_event_profile/projectile_impact, precomputed_listeners = precomputed_listeners, use_precomputed_listeners = TRUE, acoustic_stress_silent = TRUE)
					playsound(source_mob, sound_sample, 0, FALSE, 0, acoustic_profile = /datum/acoustic_event_profile/world_sound, precomputed_listeners = precomputed_listeners, use_precomputed_listeners = TRUE, acoustic_stress_silent = TRUE)
				system.acoustic_stress_test_injected_event = FALSE

			sources_processed++
			// Bound work per server tick. This still creates repeatable bursts, but avoids
			// one admin command synchronously processing all 60 sources in a single tick.
			if(sources_processed % 10 == 0)
				var/current_tick_usage = TICK_USAGE
				tick_usage_total += current_tick_usage
				tick_usage_samples++
				tick_usage_peak = max(tick_usage_peak, current_tick_usage)
				sleep(1)

		cycles_completed++
		var/batch_tick_usage = TICK_USAGE
		tick_usage_total += batch_tick_usage
		tick_usage_samples++
		tick_usage_peak = max(tick_usage_peak, batch_tick_usage)
		sleep(interval_ds)

	system.acoustic_stress_test_injected_event = FALSE
	system.acoustic_stress_test_active = FALSE
	var/elapsed_seconds = max(0.1, (world.time - start_time) / 10)
	var/search_delta = system.transmission_searches - start_searches
	var/node_delta = system.transmission_nodes_expanded - start_nodes
	var/targeted_search_delta = system.transmission_targeted_searches - start_targeted_searches
	var/targeted_node_delta = system.transmission_targeted_nodes_expanded - start_targeted_nodes
	var/direct_query_delta = system.direct_transmission_queries - start_direct_queries
	var/average_tick_usage = tick_usage_samples ? tick_usage_total / tick_usage_samples : 0
	var/average_nodes = search_delta ? node_delta / search_delta : 0
	var/average_event_cpu = system.acoustic_stress_test_events ? system.acoustic_stress_test_event_cpu_ms_total / system.acoustic_stress_test_events : 0
	var/average_candidates = system.acoustic_stress_test_events ? system.acoustic_stress_test_listener_candidates / system.acoustic_stress_test_events : 0
	var/stop_reason = system.acoustic_stress_test_stop_requested ? "stopped by admin" : (world.time >= end_time ? "duration completed" : "admin disconnected")

	if(admin_client)
		to_chat(admin_client, span_notice("<b>ACOUSTIC STRESS TEST COMPLETE</b> — [stop_reason]"))
		to_chat(admin_client, "Mode [test_mode] | sources [length(source_mobs)] | cycles [cycles_completed] | elapsed [round(elapsed_seconds, 0.1)]s | generated events [system.acoustic_stress_test_events] ([round(system.acoustic_stress_test_events / elapsed_seconds, 0.1)]/s).")
		to_chat(admin_client, "Listener candidates [system.acoustic_stress_test_listener_candidates] ([round(average_candidates, 1)]/event) | successful client deliveries [system.acoustic_stress_test_successful_deliveries].")
		to_chat(admin_client, "Event CPU [round(system.acoustic_stress_test_event_cpu_ms_total, 2)]ms total | [round(average_event_cpu, 3)]ms/event average | [round(system.acoustic_stress_test_event_cpu_ms_peak, 3)]ms peak. Listener discovery CPU [round(system.acoustic_stress_test_listener_discovery_cpu_ms_total, 2)]ms total | [round(system.acoustic_stress_test_listener_discovery_cpu_ms_peak, 3)]ms peak.")
		to_chat(admin_client, "Graph [search_delta] searches | [round(average_nodes, 1)] average nodes/search | [node_delta] nodes total | peak [system.transmission_max_nodes_expanded] since round start | cap hits +[system.transmission_expansion_limit_hits - start_search_cap_hits].")
		to_chat(admin_client, "Targeted graph [targeted_search_delta] searches / [targeted_node_delta] nodes / +[system.transmission_targeted_early_terminations - start_targeted_early] early terminations / +[system.transmission_targeted_empty_skips - start_targeted_empty].")
		to_chat(admin_client, "Cache deltas: snapshot hits +[system.transmission_cache_hits - start_snapshot_hits] | direct ray misses +[direct_query_delta] / hits +[system.direct_transmission_cache_hits - start_direct_cache_hits].")
		to_chat(admin_client, "Sampled tick usage: [round(average_tick_usage, 1)]% average / [round(tick_usage_peak, 1)]% peak. These samples include other server work occurring in the same ticks.")
		to_chat(admin_client, "Retained caches: boundary [length(system.boundary_cache)] | window edges [length(system.window_edge_cache_by_turf)] | room profiles [length(system.room_profile_by_turf)] | compartments [length(system.compartment_by_turf)] | portals [length(system.portal_by_turf)] | graph snapshots [system.transmission_cache_entries] | direct routes [system.direct_transmission_cache_entries].")
		to_chat(admin_client, span_warning("Zero-volume mode exercises server-side propagation and per-listener sound setup, but does not measure client audio decoding/rendering or projectile simulation/collision cost."))
	log_admin("Acoustic stress test ended: [test_mode], [system.acoustic_stress_test_events] events, [round(elapsed_seconds, 1)]s, [stop_reason].")
	system.acoustic_stress_test_stop_requested = FALSE

ADMIN_VERB(start_acoustic_stress_test, R_DEBUG, "Start Acoustic Stress Test", "Run a bounded, zero-volume workload through the production acoustic playback path.", ADMIN_CATEGORY_DEBUG_ACOUSTICS)
	var/datum/acoustic_system/system = GLOB.acoustic_system
	if(system.acoustic_stress_test_active)
		to_chat(user, span_warning("An acoustic stress test is already running."))
		return
	var/test_mode = tgui_input_list(user, "Choose the workload. Player modes use connected players as source and listener candidates; NPC mode uses clientless living mobs as sources.", "Acoustic Stress Test", list("Player routine sounds", "Player weapon reports + tails", "Player mixed combat burst", "NPC weapon reports + tails"))
	if(!test_mode || !user)
		return
	var/duration_seconds = tgui_input_number(user, "Test duration in seconds (5–60).", "Acoustic Stress Test Duration", 20, 60, 5)
	if(isnull(duration_seconds) || !user)
		return
	var/interval_seconds = tgui_input_number(user, "Delay between source batches in seconds (0.5–5). Smaller values create more load.", "Acoustic Stress Test Interval", 1, 5, 0.5, 0, FALSE)
	if(isnull(interval_seconds) || !user)
		return
	var/confirmation = tgui_alert(user, "This sends zero-volume sounds to connected clients for [duration_seconds] seconds. It can create substantial server load, but should not be audible. Continue?", "Confirm Acoustic Stress Test", list("Start", "Cancel"))
	if(confirmation != "Start" || !user)
		return
	run_acoustic_stress_test(user, test_mode, duration_seconds, interval_seconds)

ADMIN_VERB(stop_acoustic_stress_test, R_DEBUG, "Stop Acoustic Stress Test", "Stop the currently running acoustic stress test.", ADMIN_CATEGORY_DEBUG_ACOUSTICS)
	var/datum/acoustic_system/system = GLOB.acoustic_system
	if(!system.acoustic_stress_test_active)
		to_chat(user, span_warning("No acoustic stress test is running."))
		return
	system.acoustic_stress_test_stop_requested = TRUE
	to_chat(user, span_notice("Acoustic stress test stop requested. It will stop after the current source batch."))
